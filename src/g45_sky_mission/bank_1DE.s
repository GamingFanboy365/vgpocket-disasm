; Sky Mission -- bank $1DE, file $3BC000-$3BDFFF, CPU $C000-$DFFF
; code 5315 bytes, CPU data 292, graphics 0, untouched 2825
.segment "BANK_1DE"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$39,$00,$27,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $38,$00,$20,$00,$2A,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0C,$00,$29,$00,$07,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$21,$00,$16,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC091:
    .byte $00,$02,$10,$0F,$04,$06,$00,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$39,$00,$0E,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $25,$00,$0A,$00,$2A,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$3A,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00
LC101:
    .byte $0E
LC102:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
RunGame:
; InitGameVariables, RunTitleScreen, RunPlayScreen, repeated while $0698 = 1 or 2; the game's frame routine called by MainLoop
    JSR InitGameVariables       ; C11D
    JSR RunTitleScreen          ; C120
LC123:
    JSR RunPlayScreen           ; C123
    LDA GameState               ; C126
    CMP #$01                    ; C129
    BEQ RunGame                 ; C12B
    LDA GameState               ; C12D
    CMP #$02                    ; C130
    BEQ LC123                   ; C132
    JMP RunGame                 ; C134
; data region $3BC137-$3BC137 (unused): RTS byte after the JMP RunGame at $C134 that ends the routine before it; no branch, jump or call reaches $C137
    .byte $60
InitGameVariables:
; clears $0600-$0604, $0620-$062A, $0681; E counter $0680 = $32; ClearTable0D74, SetSprites8x16
    LDA #$00                    ; C138
    STA FrameCount              ; C13A
    STA FrameCount+1            ; C13D
    STA LoopIndex               ; C140
    STA CurType                 ; C143
    STA Score+2                 ; C146
    STA Score                   ; C149
    STA Score+1                 ; C14C
    STA PlayerSpeedX            ; C14F
    STA PlayerSpeedY            ; C152
    LDA #$01                    ; C155
    STA CurrentStage            ; C157
    LDA #$00                    ; C15A
    STA Energy+1                ; C15C
    LDA #$32                    ; C15F
    STA Energy                  ; C161
    LDA #$05                    ; C164
    STA AddrA000Bank            ; C166
    JSR MapRomA000              ; C168
    JSR ClearTable0D74          ; C16B
    JSR SetSprites8x16          ; C16E
    RTS                         ; C171
RunTitleScreen:
; LoadStageNumber 1, sprite CHR banks, palettes, then one frame per pass (CountFrames, sprites, palette swap) until a button is pressed; ScreenOff
    LDA #$00                    ; C172
    STA StageStartScrollY       ; C174
    STA StageStartScrollX       ; C176
    LDA #$01                    ; C178
    JSR LoadStageNumber         ; C17A
    LDA #$04                    ; C17D
    STA Addr8000Bank            ; C17F
    JSR MapRom8000              ; C181
    LDA #$04                    ; C184
    STA Addr8000Bank            ; C186
    JSR MapRom8000              ; C188
    LDA #$00                    ; C18B
    STA $00                     ; C18D
    LDA #$00                    ; C18F
    STA $01                     ; C191
    LDA #$0C                    ; C193
    STA SprChrSetup             ; C195
    JSR SetSpriteChrBanks       ; C197
    LDA #<B1DC_88CD             ; C19A
    STA $04                     ; C19C
    LDA #>B1DC_88CD             ; C19E
    STA $05                     ; C1A0
    JSR LoadPaletteBlocks       ; C1A2
    JSR ScreenOn                ; C1A5
LC1A8:
    JSR JmpClrACTFun            ; C1A8
    JSR JmpReadPadsTwice        ; C1AB
    JSR CountFrames             ; C1AE
    LDA FrameCount              ; C1B1
    AND #$03                    ; C1B4
    CMP #$00                    ; C1B6
    BNE LC1BE                   ; C1B8
    CLC                         ; C1BA
    INC PlayerSpeedX            ; C1BB
LC1BE:
    LDA FrameCount+1            ; C1BE
    AND #$04                    ; C1C1
    LSR A                       ; C1C3
    LSR A                       ; C1C4
    CMP #$00                    ; C1C5
    BNE LC1E2                   ; C1C7
    LDA PlayerSpeedX            ; C1C9
    AND #$04                    ; C1CC
    LSR A                       ; C1CE
    LSR A                       ; C1CF
    CLC                         ; C1D0
    ADC #$06                    ; C1D1
    TAX                         ; C1D3
    LDA B1DD_B257,X             ; C1D4
    LDX PlayerSpeedX            ; C1D7
    LDY #$C8                    ; C1DA
    JSR DrawSpriteAt            ; C1DC
    JMP LC1FC                   ; C1DF
LC1E2:
    LDA PlayerSpeedX            ; C1E2
    AND #$04                    ; C1E5
    LSR A                       ; C1E7
    LSR A                       ; C1E8
    CLC                         ; C1E9
    ADC #$04                    ; C1EA
    TAY                         ; C1EC
    LDA #$FF                    ; C1ED
    SEC                         ; C1EF
    SBC PlayerSpeedX            ; C1F0
    TAX                         ; C1F3
    LDA B1DD_B257,Y             ; C1F4
    LDY #$C8                    ; C1F7
    JSR DrawSpriteAt            ; C1F9
LC1FC:
    LDA PlayerSpeedX            ; C1FC
    CLC                         ; C1FF
    ADC #$14                    ; C200
    TAX                         ; C202
    LDA PlayerSpeedX            ; C203
    AND #$04                    ; C206
    LSR A                       ; C208
    LSR A                       ; C209
    TAY                         ; C20A
    LDA B1DD_B273,Y             ; C20B
    LDY #$C2                    ; C20E
    JSR DrawSpriteAt            ; C210
    LDA FrameCount              ; C213
    AND #$1F                    ; C216
    CMP #$00                    ; C218
    BNE LC22E                   ; C21A
    LDA PaletteBytes+1          ; C21C
    STA WorkWord                ; C21F
    LDA PaletteBytes+2          ; C222
    STA PaletteBytes+1          ; C225
    LDA WorkWord                ; C228
    STA PaletteBytes+2          ; C22B
LC22E:
    JSR EndFrame                ; C22E
    LDA PadPressed              ; C231
    AND #$80                    ; C233
    BNE LC23A                   ; C235
    JMP LC1A8                   ; C237
LC23A:
    JSR JmpClrACTFun            ; C23A
    JSR ScreenOff               ; C23D
    RTS                         ; C240
RunPlayScreen:
; LoadStageNumber 0, sprite CHR banks and palettes, then the play frame loop at $C284
    LDA #$02                    ; C241
    STA StageStartScrollY       ; C243
    LDA #$00                    ; C245
    JSR LoadStageNumber         ; C247
    LDA #$04                    ; C24A
    STA Addr8000Bank            ; C24C
    JSR MapRom8000              ; C24E
    LDA #$04                    ; C251
    STA Addr8000Bank            ; C253
    JSR MapRom8000              ; C255
    LDA #$00                    ; C258
    STA $00                     ; C25A
    LDA #$00                    ; C25C
    STA $01                     ; C25E
    LDA #$0C                    ; C260
    STA SprChrSetup             ; C262
    JSR SetSpriteChrBanks       ; C264
    LDA #<B1DC_88CD             ; C267
    STA $04                     ; C269
    LDA #>B1DC_88CD             ; C26B
    STA $05                     ; C26D
    JSR LoadPaletteBlocks       ; C26F
    JSR InitPlayVariables       ; C272
    JSR LoadStageLayout         ; C275
    JSR DrawStageNumber         ; C278
    JSR DrawEnergyCounter       ; C27B
    JSR DrawScore               ; C27E
    JSR ScreenOn                ; C281
LC284:
    JSR JmpClrACTFun            ; C284
    JSR JmpReadPadsTwice        ; C287
    JSR CountFrames             ; C28A
    JSR ClearTable0D74          ; C28D
    LDA #$00                    ; C290
    STA ContactY                ; C292
    STA ContactX                ; C295
    JSR CheckPlayerBlockCollision; C298
    JSR UpdatePlayerMotion      ; C29B
    JSR UpdateMovingEntries     ; C29E
    JSR UpdateHitEffects        ; C2A1
    JSR UpdateRemovalEffects    ; C2A4
    JSR SetPlayerEntryPosition  ; C2A7
    JSR DrawSpriteEntries       ; C2AA
    JSR CheckShotHits           ; C2AD
    JSR CheckType11Contacts     ; C2B0
    JSR CheckPlayerContacts     ; C2B3
    JSR DrainEnergy             ; C2B6
    JSR CheckStageClear         ; C2B9
    JSR CheckEnergyOut          ; C2BC
    LDA GameState               ; C2BF
    BEQ LC2C5                   ; C2C2
    RTS                         ; C2C4
LC2C5:
    LDA PadPressed              ; C2C5
    AND #$08                    ; C2C7
    BEQ LC2D0                   ; C2C9
    LDA #$00                    ; C2CB
    STA FireDirection           ; C2CD
LC2D0:
    LDA PadHeld                 ; C2D0
    AND #$08                    ; C2D2
    BEQ LC2DE                   ; C2D4
    LDA #$00                    ; C2D6
    STA FireDirection           ; C2D8
    JMP LC383                   ; C2DB
LC2DE:
    LDA PadPressed              ; C2DE
    AND #$04                    ; C2E0
    BEQ LC2E9                   ; C2E2
    LDA #$01                    ; C2E4
    STA FireDirection           ; C2E6
LC2E9:
    LDA PadHeld                 ; C2E9
    AND #$04                    ; C2EB
    BEQ LC2F7                   ; C2ED
    LDA #$01                    ; C2EF
    STA FireDirection           ; C2F1
    JMP LC383                   ; C2F4
LC2F7:
    LDA PadPressed              ; C2F7
    AND #$02                    ; C2F9
    BEQ LC302                   ; C2FB
    LDA #$02                    ; C2FD
    STA FireDirection           ; C2FF
LC302:
    LDA PadPressed              ; C302
    AND #$01                    ; C304
    BEQ LC30D                   ; C306
    LDA #$03                    ; C308
    STA FireDirection           ; C30A
LC30D:
    LDA PadHeld                 ; C30D
    AND #$02                    ; C30F
    BEQ LC348                   ; C311
    LDA #$02                    ; C313
    STA FireDirection           ; C315
    LDA ContactY                ; C318
    CMP #$02                    ; C31B
    BEQ LC326                   ; C31D
    LDA PlayerY                 ; C31F
    CMP #$B0                    ; C322
    BCC LC383                   ; C324
LC326:
    LDA ContactX                ; C326
    CMP #$01                    ; C329
    BNE LC334                   ; C32B
    CLC                         ; C32D
    INC PlayerX                 ; C32E
    JMP LC383                   ; C331
LC334:
    LDA PlayerSpeedY            ; C334
    CMP #$03                    ; C337
    BCS LC383                   ; C339
    LDA FrameCount              ; C33B
    AND #$03                    ; C33E
    CMP #$00                    ; C340
    BNE LC383                   ; C342
    CLC                         ; C344
    DEC PlayerX                 ; C345
LC348:
    LDA PadHeld                 ; C348
    AND #$01                    ; C34A
    BEQ LC383                   ; C34C
    LDA #$03                    ; C34E
    STA FireDirection           ; C350
    LDA ContactY                ; C353
    CMP #$02                    ; C356
    BEQ LC361                   ; C358
    LDA PlayerY                 ; C35A
    CMP #$B0                    ; C35D
    BCC LC383                   ; C35F
LC361:
    LDA ContactX                ; C361
    CMP #$02                    ; C364
    BNE LC36F                   ; C366
    CLC                         ; C368
    DEC PlayerX                 ; C369
    JMP LC383                   ; C36C
LC36F:
    LDA PlayerSpeedY            ; C36F
    CMP #$03                    ; C372
    BCS LC383                   ; C374
    LDA FrameCount              ; C376
    AND #$03                    ; C379
    CMP #$00                    ; C37B
    BNE LC383                   ; C37D
    CLC                         ; C37F
    INC PlayerX                 ; C380
LC383:
    LDA PadPressed              ; C383
    AND #$80                    ; C385
    BEQ LC3D2                   ; C387
    LDA GameOverDelay           ; C389
    CMP #$A0                    ; C38C
    BNE LC3D2                   ; C38E
    LDA #$17                    ; C390
    JSR CountEntriesOfType      ; C392
    CMP #$03                    ; C395
    BCC LC39C                   ; C397
    JMP LC3D2                   ; C399
LC39C:
    LDA PendingDrain            ; C39C
    CLC                         ; C39F
    ADC #$01                    ; C3A0
    STA PendingDrain            ; C3A2
    LDA #$03                    ; C3A5
    STA FireFrames              ; C3A7
    JSR ApplyShotRecoil         ; C3AA
    LDA #$17                    ; C3AD
    JSR CountEntriesOfType      ; C3AF
    TAX                         ; C3B2
    LDA FireDirection           ; C3B3
    STA ShotDir,X               ; C3B6
    LDA #$00                    ; C3B9
    STA ShotDistance,X          ; C3BB
    LDA PlayerY                 ; C3BE
    SEC                         ; C3C1
    SBC #$07                    ; C3C2
    TAY                         ; C3C4
    LDX PlayerX                 ; C3C5
    LDA #$17                    ; C3C8
    JSR AppendEntry             ; C3CA
    LDA #$10                    ; C3CD
    STA SndRequest              ; C3CF
LC3D2:
    LDA PadPressed              ; C3D2
    AND #$40                    ; C3D4
    BEQ LC3D8                   ; C3D6
LC3D8:
    LDA PadPressed              ; C3D8
    AND #$10                    ; C3DA
    BNE LC3E4                   ; C3DC
    JSR EndFrame                ; C3DE
    JMP LC284                   ; C3E1
LC3E4:
    JSR JmpReadPadsTwice        ; C3E4
    JSR JmpClrACTFun            ; C3E7
    JSR CountFrames             ; C3EA
    LDX #$00                    ; C3ED
    LDA B1DD_B290,X             ; C3EF
    LDX #$80                    ; C3F2
    LDY #$5A                    ; C3F4
    JSR DrawSpriteAt            ; C3F6
    LDX #$02                    ; C3F9
    LDA B1DD_B290,X             ; C3FB
    LDX #$80                    ; C3FE
    LDY #$6E                    ; C400
    JSR DrawSpriteAt            ; C402
    JSR EndFrame                ; C405
    LDA PadPressed              ; C408
    AND #$90                    ; C40A
    BEQ LC3E4                   ; C40C
    JMP LC284                   ; C40E
AdvanceToNextStage:
; JMP from CheckStageClear: below stage 10 ScreenOff, stage $0606 + 1, $0698 = 2 (RunGame plays the next stage); from stage 10 sprite $45 at ($80,$5A) each frame until A or Start, then $0698 = 1
    LDA CurrentStage            ; C411
    CMP #$0A                    ; C414
    BCC LC41B                   ; C416
    JMP LC42B                   ; C418
LC41B:
    JSR ScreenOff               ; C41B
    CLC                         ; C41E
    INC CurrentStage            ; C41F
    JSR EndFrame                ; C422
    LDA #$02                    ; C425
    STA GameState               ; C427
    RTS                         ; C42A
LC42B:
    JSR JmpReadPadsTwice        ; C42B
    JSR JmpClrACTFun            ; C42E
    JSR CountFrames             ; C431
    LDA #$45                    ; C434
    LDX #$80                    ; C436
    LDY #$5A                    ; C438
    JSR DrawSpriteAt            ; C43A
    JSR EndFrame                ; C43D
    LDA PadPressed              ; C440
    AND #$90                    ; C442
    BEQ LC42B                   ; C444
    LDA #$01                    ; C446
    STA GameState               ; C448
    RTS                         ; C44B
; data region $3BC44C-$3BC44C (unused): second RTS after the RTS at $C44B; no branch, jump or call reaches $C44C
    .byte $60
ShowGameOver:
; reached by JMP from CheckEnergyOut/DrainEnergy: draws sprite frames 0 and 1 of table $B290 (the pause screen draws 0 and 2) until A or Start, then $0698 = 1
    JSR JmpReadPadsTwice        ; C44D
    JSR JmpClrACTFun            ; C450
    JSR CountFrames             ; C453
    LDX #$00                    ; C456
    LDA B1DD_B290,X             ; C458
    LDX #$80                    ; C45B
    LDY #$5A                    ; C45D
    JSR DrawSpriteAt            ; C45F
    LDX #$01                    ; C462
    LDA B1DD_B290,X             ; C464
    LDX #$80                    ; C467
    LDY #$6E                    ; C469
    JSR DrawSpriteAt            ; C46B
    JSR EndFrame                ; C46E
    LDA PadPressed              ; C471
    AND #$90                    ; C473
    BEQ ShowGameOver            ; C475
    LDA #$01                    ; C477
    STA GameState               ; C479
    RTS                         ; C47C
CheckPlayerContacts:
; FindOverlappingEntry for the player; acts by the type touched ($0E-$16): removes it, adds effects, AddEnergy/AddScore or a pending drain $067A
    LDA #$00                    ; C47D
    LDX #$00                    ; C47F
    JSR FindOverlappingEntry    ; C481
    STA CurType                 ; C484
    STY OverlapAbove            ; C487
    LDA CurType                 ; C48A
    CMP #$0E                    ; C48D
    BNE LC494                   ; C48F
    JMP LC497                   ; C491
LC494:
    JMP LC52C                   ; C494
LC497:
    LDA #$0E                    ; C497
    LDX HitX                    ; C499
    LDY HitY                    ; C49C
    JSR FindEntryOfTypeAt       ; C49F
    JSR RemoveType0EEntry       ; C4A2
    LDA OverlapAbove            ; C4A5
    CMP #$00                    ; C4A8
    BNE LC4EB                   ; C4AA
    LDX RemovalCount            ; C4AC
    LDA #$01                    ; C4AF
    STA RemovalTimer,X          ; C4B1
    LDA HitX                    ; C4B4
    STA RemovalX,X              ; C4B7
    LDA HitY                    ; C4BA
    STA RemovalY,X              ; C4BD
    CLC                         ; C4C0
    INC RemovalCount            ; C4C1
    LDA #$14                    ; C4C4
    STA SndRequest              ; C4C6
    LDA #$15                    ; C4C9
    JSR CountEntriesOfType      ; C4CB
    TAX                         ; C4CE
    LDA #$01                    ; C4CF
    STA Type15Falling,X         ; C4D1
    LDA #$00                    ; C4D4
    STA Type15Speed,X           ; C4D6
    LDX HitX                    ; C4D9
    LDA HitY                    ; C4DC
    CLC                         ; C4DF
    ADC #$18                    ; C4E0
    TAY                         ; C4E2
; data region $3BC4E3-$3BC4EA (code): code reached by the fall-through of the instruction at $C4E2 (bank 1DE) (decoded code) at $C4E3; not decoded by disasm.py; single stray data read at $C4E4 (no reader known; a dummy read); target $AA8E outside view
    LDA #$15                    ; C4E3
    JSR AppendEntry             ; C4E5
    JMP LC529                   ; C4E8
LC4EB:
    LDA #$0F                    ; C4EB
    JSR CountEntriesOfType      ; C4ED
    STA WorkWord                ; C4F0
    TAX                         ; C4F3
    LDA HitY                    ; C4F4
    STA Type0FBaseY,X           ; C4F7
    LDA #$0E                    ; C4FA
    LDX HitX                    ; C4FC
    LDY HitY                    ; C4FF
    JSR FindEntryOfTypeAt       ; C502
    TAX                         ; C505
    LDA Type0EPhase,X           ; C506
    LDX WorkWord                ; C509
    STA Type0FPhase,X           ; C50C
    LDX HitX                    ; C50F
    LDY HitY                    ; C512
    LDA #$0F                    ; C515
    JSR AppendEntry             ; C517
    LDA #$3C                    ; C51A
    JSR AddEnergy               ; C51C
    LDA #$13                    ; C51F
    STA SndRequest              ; C521
    LDA #$FA                    ; C524
    JSR AddScore                ; C526
LC529:
    JMP LC66D                   ; C529
LC52C:
    LDA CurType                 ; C52C
    CMP #$0F                    ; C52F
    BNE LC561                   ; C531
    LDA #$0F                    ; C533
    LDX HitX                    ; C535
    LDY HitY                    ; C538
    JSR FindEntryOfTypeAt       ; C53B
    JSR RemoveType0FEntry       ; C53E
    LDX RemovalCount            ; C541
    LDA #$01                    ; C544
    STA RemovalTimer,X          ; C546
    LDA HitX                    ; C549
    STA RemovalX,X              ; C54C
    LDA HitY                    ; C54F
    STA RemovalY,X              ; C552
    CLC                         ; C555
    INC RemovalCount            ; C556
    LDA #$14                    ; C559
    STA SndRequest              ; C55B
    JMP LC66D                   ; C55E
LC561:
    LDA CurType                 ; C561
    CMP #$10                    ; C564
    BNE LC585                   ; C566
    LDA HurtTimer               ; C568
    CMP #$00                    ; C56B
    BNE LC585                   ; C56D
    LDA #$28                    ; C56F
    CLC                         ; C571
    ADC PendingDrain            ; C572
    STA PendingDrain            ; C575
    LDA #$3C                    ; C578
    STA HurtTimer               ; C57A
    LDA #$15                    ; C57D
    STA SndRequest              ; C57F
    JMP LC66D                   ; C582
LC585:
    LDA CurType                 ; C585
    CMP #$12                    ; C588
    BNE LC5A9                   ; C58A
    LDA HurtTimer               ; C58C
    CMP #$00                    ; C58F
    BNE LC5A9                   ; C591
    LDA #$28                    ; C593
    CLC                         ; C595
    ADC PendingDrain            ; C596
    STA PendingDrain            ; C599
    LDA #$3C                    ; C59C
    STA HurtTimer               ; C59E
    LDA #$15                    ; C5A1
    STA SndRequest              ; C5A3
    JMP LC66D                   ; C5A6
LC5A9:
    LDA CurType                 ; C5A9
    CMP #$13                    ; C5AC
    BNE LC5E0                   ; C5AE
    LDA HurtTimer               ; C5B0
    CMP #$00                    ; C5B3
    BNE LC5E0                   ; C5B5
    LDA #$13                    ; C5B7
    LDX HitX                    ; C5B9
    LDY HitY                    ; C5BC
    JSR FindEntryOfTypeAt       ; C5BF
    TAX                         ; C5C2
    LDA Type13Mode,X            ; C5C3
    CMP #$01                    ; C5C6
    BEQ LC5E0                   ; C5C8
    LDA #$28                    ; C5CA
    CLC                         ; C5CC
    ADC PendingDrain            ; C5CD
    STA PendingDrain            ; C5D0
    LDA #$3C                    ; C5D3
    STA HurtTimer               ; C5D5
    LDA #$15                    ; C5D8
    STA SndRequest              ; C5DA
    JMP LC66D                   ; C5DD
LC5E0:
    LDA CurType                 ; C5E0
    CMP #$14                    ; C5E3
    BNE LC617                   ; C5E5
    LDA HurtTimer               ; C5E7
    CMP #$00                    ; C5EA
    BNE LC617                   ; C5EC
    LDA #$14                    ; C5EE
    LDX HitX                    ; C5F0
    LDY HitY                    ; C5F3
    JSR FindEntryOfTypeAt       ; C5F6
    TAX                         ; C5F9
    LDA Type14Mode,X            ; C5FA
    CMP #$02                    ; C5FD
    BEQ LC617                   ; C5FF
    LDA #$28                    ; C601
    CLC                         ; C603
    ADC PendingDrain            ; C604
    STA PendingDrain            ; C607
    LDA #$3C                    ; C60A
    STA HurtTimer               ; C60C
    LDA #$15                    ; C60F
    STA SndRequest              ; C611
    JMP LC66D                   ; C614
LC617:
    LDA CurType                 ; C617
    CMP #$15                    ; C61A
    BNE LC63E                   ; C61C
    LDA #$15                    ; C61E
    LDX HitX                    ; C620
    LDY HitY                    ; C623
    JSR FindEntryOfTypeAt       ; C626
    JSR RemoveType15Entry       ; C629
    LDA #$3C                    ; C62C
    JSR AddEnergy               ; C62E
; data region $3BC631-$3BC631 (code): bank 1DE $C631: opcode of LDA #$13 at $C631, straight-line code after JSR $A0F6 at $C62E (decoded code): the return address of that JSR; not run in the recordings; the read flag in the log is only the discarded read of the page-crossing BNE at $C6E5; the bytes after it are noted at $C632
    LDA #$13                    ; C631
    STA SndRequest              ; C633
    LDA #$FA                    ; C636
    JSR AddScore                ; C638
    JMP LC66D                   ; C63B
LC63E:
    LDA CurType                 ; C63E
    CMP #$16                    ; C641
    BNE LC66D                   ; C643
    LDA #$16                    ; C645
    LDX HitX                    ; C647
    LDY HitY                    ; C64A
    JSR FindEntryOfTypeAt       ; C64D
    JSR RemoveType16Entry       ; C650
    LDA HurtTimer               ; C653
    CMP #$00                    ; C656
    BNE LC66D                   ; C658
    LDA #$28                    ; C65A
    CLC                         ; C65C
    ADC PendingDrain            ; C65D
    STA PendingDrain            ; C660
    LDA #$3C                    ; C663
    STA HurtTimer               ; C665
    LDA #$15                    ; C668
    STA SndRequest              ; C66A
LC66D:
    RTS                         ; C66D
CheckType11Contacts:
; every 4 frames, FindOverlappingEntry for each type-$11 entry: the player ($18) takes a drain of 40 ($067A), types $0E/$0F are removed; the entry's direction $0D20 flips
    LDA FrameCount              ; C66E
    AND #$03                    ; C671
    CMP #$00                    ; C673
    BEQ LC678                   ; C675
    RTS                         ; C677
LC678:
    LDA #$FF                    ; C678
    STA WalkIndex               ; C67A
    LDA #$11                    ; C67D
    JSR CountEntriesOfType      ; C67F
    CMP #$00                    ; C682
    BNE LC687                   ; C684
    RTS                         ; C686
LC687:
    CLC                         ; C687
    ADC #$01                    ; C688
    STA WalkEnd                 ; C68A
LC68D:
    CLC                         ; C68D
    INC WalkIndex               ; C68E
    LDA #$11                    ; C691
    LDX WalkIndex               ; C693
    JSR FindOverlappingEntry    ; C696
    STA CurType                 ; C699
    STY OverlapAbove            ; C69C
    LDA CurType                 ; C69F
    CMP #$18                    ; C6A2
    BNE LC6CE                   ; C6A4
    LDA HurtTimer               ; C6A6
    CMP #$00                    ; C6A9
    BNE LC6CB                   ; C6AB
    LDA #$28                    ; C6AD
    CLC                         ; C6AF
    ADC PendingDrain            ; C6B0
    STA PendingDrain            ; C6B3
    LDA #$15                    ; C6B6
    STA SndRequest              ; C6B8
    LDA #$3C                    ; C6BB
    STA HurtTimer               ; C6BD
    LDX WalkIndex               ; C6C0
    LDA Type11Dir,X             ; C6C3
    EOR #$01                    ; C6C6
    STA Type11Dir,X             ; C6C8
LC6CB:
    JMP LC76C                   ; C6CB
LC6CE:
    LDA CurType                 ; C6CE
    CMP #$0E                    ; C6D1
    BNE LC734                   ; C6D3
    LDX WalkIndex               ; C6D5
    LDA Type11Dir,X             ; C6D8
    EOR #$01                    ; C6DB
    STA Type11Dir,X             ; C6DD
    LDA OverlapAbove            ; C6E0
    CMP #$00                    ; C6E3
    BNE LC731                   ; C6E5
    LDA #$0E                    ; C6E7
    LDX HitX                    ; C6E9
    LDY HitY                    ; C6EC
    JSR FindEntryOfTypeAt       ; C6EF
    JSR RemoveType0EEntry       ; C6F2
    LDX RemovalCount            ; C6F5
    LDA #$01                    ; C6F8
    STA RemovalTimer,X          ; C6FA
    LDA HitX                    ; C6FD
    STA RemovalX,X              ; C700
    LDA HitY                    ; C703
    STA RemovalY,X              ; C706
    CLC                         ; C709
    INC RemovalCount            ; C70A
    LDA #$14                    ; C70D
    STA SndRequest              ; C70F
    LDA #$15                    ; C712
    JSR CountEntriesOfType      ; C714
    TAX                         ; C717
    LDA #$01                    ; C718
    STA Type15Falling,X         ; C71A
    LDA #$00                    ; C71D
    STA Type15Speed,X           ; C71F
    LDX HitX                    ; C722
    LDA HitY                    ; C725
    CLC                         ; C728
    ADC #$18                    ; C729
    TAY                         ; C72B
    LDA #$15                    ; C72C
    JSR AppendEntry             ; C72E
LC731:
    JMP LC76C                   ; C731
LC734:
    LDA CurType                 ; C734
    CMP #$0F                    ; C737
    BNE LC76C                   ; C739
    LDX WalkIndex               ; C73B
    LDA Type11Dir,X             ; C73E
    EOR #$01                    ; C741
    STA Type11Dir,X             ; C743
    LDA #$0F                    ; C746
    LDX HitX                    ; C748
    LDY HitY                    ; C74B
    JSR FindEntryOfTypeAt       ; C74E
    JSR RemoveType0FEntry       ; C751
    LDX RemovalCount            ; C754
    LDA #$01                    ; C757
    STA RemovalTimer,X          ; C759
    LDA HitX                    ; C75C
    STA RemovalX,X              ; C75F
    LDA HitY                    ; C762
    STA RemovalY,X              ; C765
    CLC                         ; C768
    INC RemovalCount            ; C769
LC76C:
    LDA WalkIndex               ; C76C
    CMP WalkEnd                 ; C76F
    BCS LC777                   ; C772
    JMP LC68D                   ; C774
LC777:
    RTS                         ; C777
CheckShotHits:
; FindOverlappingEntry for each shot (type $17): acts by the type hit (blocks 4/7 count down $0D64/$0D6C, $0E-$16 removed or changed, sounds, AddScore)
    LDA #$FF                    ; C778
    STA WalkIndex               ; C77A
    LDA #$17                    ; C77D
    JSR CountEntriesOfType      ; C77F
    CMP #$00                    ; C782
    BNE LC787                   ; C784
    RTS                         ; C786
LC787:
    CLC                         ; C787
    ADC #$01                    ; C788
    STA WalkEnd                 ; C78A
CheckShotHitsLoop:
; CheckShotHits: next shot $0648, FindOverlappingEntry type $17
    CLC                         ; C78D
    INC WalkIndex               ; C78E
    LDA #$17                    ; C791
    LDX WalkIndex               ; C793
    JSR FindOverlappingEntry    ; C796
    STA CurType                 ; C799
    STY OverlapAbove            ; C79C
    LDA CurType                 ; C79F
    CMP #$00                    ; C7A2
    BNE LC7A9                   ; C7A4
    JMP CheckShotHitsNext       ; C7A6
LC7A9:
    LDA CurType                 ; C7A9
    CMP #$04                    ; C7AC
    BNE LC7B3                   ; C7AE
    JMP LC7B6                   ; C7B0
LC7B3:
    JMP LC86D                   ; C7B3
LC7B6:
    LDA #$04                    ; C7B6
    LDX HitX                    ; C7B8
    LDY HitY                    ; C7BB
    JSR FindEntryOfTypeAt       ; C7BE
    STA Work2                   ; C7C1
    TAX                         ; C7C4
    LDA Type04Hits,X            ; C7C5
    CMP #$00                    ; C7C8
    BNE LC7CF                   ; C7CA
    JMP CheckShotHitsNext       ; C7CC
LC7CF:
    LDA #$16                    ; C7CF
    STA SndRequest              ; C7D1
    LDX Work2                   ; C7D4
    LDA Type04Hits,X            ; C7D7
    SEC                         ; C7DA
    SBC #$01                    ; C7DB
    STA Type04Hits,X            ; C7DD
    STA WorkWord                ; C7E0
    CMP #$00                    ; C7E3
    BNE LC810                   ; C7E5
    LDA #$18                    ; C7E7
    STA $04                     ; C7E9
    LDA #$07                    ; C7EB
    STA $05                     ; C7ED
    LDX HitX                    ; C7EF
    LDY HitY                    ; C7F2
    JSR PixelToScreenOffset     ; C7F5
    STA $02                     ; C7F8
    STX $03                     ; C7FA
    LDA #$02                    ; C7FC
    STA $06                     ; C7FE
    STA $07                     ; C800
    JSR QueueScreenBlockBoth    ; C802
    LDA #$04                    ; C805
    LDX Work2                   ; C807
    JSR RemoveNthEntryOfType    ; C80A
    JMP LC860                   ; C80D
LC810:
    LDA WorkWord                ; C810
    CMP #$14                    ; C813
    BCC LC81A                   ; C815
    JMP LC860                   ; C817
LC81A:
    LDA WorkWord                ; C81A
    CMP #$0A                    ; C81D
    BCC LC842                   ; C81F
    LDA #$08                    ; C821
    STA $04                     ; C823
    LDA #$07                    ; C825
    STA $05                     ; C827
    LDX HitX                    ; C829
    LDY HitY                    ; C82C
    JSR PixelToScreenOffset     ; C82F
    STA $02                     ; C832
    STX $03                     ; C834
    LDA #$02                    ; C836
    STA $06                     ; C838
    STA $07                     ; C83A
    JSR QueueScreenBlockBoth    ; C83C
    JMP LC860                   ; C83F
LC842:
    LDA #$0A                    ; C842
    STA $04                     ; C844
    LDA #$07                    ; C846
    STA $05                     ; C848
    LDX HitX                    ; C84A
    LDY HitY                    ; C84D
    JSR PixelToScreenOffset     ; C850
    STA $02                     ; C853
    STX $03                     ; C855
    LDA #$02                    ; C857
    STA $06                     ; C859
    STA $07                     ; C85B
    JSR QueueScreenBlockBoth    ; C85D
LC860:
    LDA WalkIndex               ; C860
    JSR RemoveShotEntry         ; C863
    CLC                         ; C866
    DEC WalkIndex               ; C867
    JMP CheckShotHitsNext       ; C86A
LC86D:
    LDA CurType                 ; C86D
    CMP #$07                    ; C870
    BNE LC877                   ; C872
    JMP LC87A                   ; C874
LC877:
    JMP LC931                   ; C877
LC87A:
    LDA #$07                    ; C87A
    LDX HitX                    ; C87C
    LDY HitY                    ; C87F
    JSR FindEntryOfTypeAt       ; C882
    STA Work2                   ; C885
    TAX                         ; C888
    LDA Type07Hits,X            ; C889
    CMP #$00                    ; C88C
    BNE LC893                   ; C88E
    JMP CheckShotHitsNext       ; C890
LC893:
    LDA #$16                    ; C893
    STA SndRequest              ; C895
    LDX Work2                   ; C898
    LDA Type07Hits,X            ; C89B
    SEC                         ; C89E
    SBC #$01                    ; C89F
    STA Type07Hits,X            ; C8A1
    STA WorkWord                ; C8A4
    CMP #$00                    ; C8A7
    BNE LC8D4                   ; C8A9
    LDA #$18                    ; C8AB
    STA $04                     ; C8AD
    LDA #$07                    ; C8AF
    STA $05                     ; C8B1
    LDX HitX                    ; C8B3
    LDY HitY                    ; C8B6
    JSR PixelToScreenOffset     ; C8B9
    STA $02                     ; C8BC
    STX $03                     ; C8BE
    LDA #$02                    ; C8C0
    STA $06                     ; C8C2
    STA $07                     ; C8C4
    JSR QueueScreenBlockBoth    ; C8C6
    LDA #$07                    ; C8C9
    LDX Work2                   ; C8CB
    JSR RemoveNthEntryOfType    ; C8CE
    JMP LC924                   ; C8D1
LC8D4:
    LDA WorkWord                ; C8D4
    CMP #$14                    ; C8D7
    BCC LC8DE                   ; C8D9
    JMP LC924                   ; C8DB
LC8DE:
    LDA WorkWord                ; C8DE
    CMP #$0A                    ; C8E1
    BCC LC906                   ; C8E3
    LDA #$0E                    ; C8E5
    STA $04                     ; C8E7
    LDA #$07                    ; C8E9
    STA $05                     ; C8EB
    LDX HitX                    ; C8ED
    LDY HitY                    ; C8F0
    JSR PixelToScreenOffset     ; C8F3
    STA $02                     ; C8F6
    STX $03                     ; C8F8
    LDA #$02                    ; C8FA
    STA $06                     ; C8FC
    STA $07                     ; C8FE
    JSR QueueScreenBlockBoth    ; C900
    JMP LC924                   ; C903
LC906:
    LDA #$10                    ; C906
    STA $04                     ; C908
    LDA #$07                    ; C90A
    STA $05                     ; C90C
    LDX HitX                    ; C90E
    LDY HitY                    ; C911
    JSR PixelToScreenOffset     ; C914
    STA $02                     ; C917
    STX $03                     ; C919
    LDA #$02                    ; C91B
    STA $06                     ; C91D
    STA $07                     ; C91F
    JSR QueueScreenBlockBoth    ; C921
LC924:
    LDA WalkIndex               ; C924
    JSR RemoveShotEntry         ; C927
    CLC                         ; C92A
    DEC WalkIndex               ; C92B
    JMP CheckShotHitsNext       ; C92E
LC931:
    LDA CurType                 ; C931
    CMP #$0D                    ; C934
    BCS LC94A                   ; C936
    LDA #$12                    ; C938
    STA SndRequest              ; C93A
    LDA WalkIndex               ; C93D
    JSR RemoveShotEntry         ; C940
    CLC                         ; C943
    DEC WalkIndex               ; C944
    JMP CheckShotHitsNext       ; C947
LC94A:
    LDA CurType                 ; C94A
    CMP #$0E                    ; C94D
    BNE LC954                   ; C94F
    JMP LC957                   ; C951
LC954:
    JMP LCA06                   ; C954
LC957:
    LDA #$0E                    ; C957
    LDX HitX                    ; C959
    LDY HitY                    ; C95C
    JSR FindEntryOfTypeAt       ; C95F
    JSR RemoveType0EEntry       ; C962
    LDA WalkIndex               ; C965
    JSR RemoveShotEntry         ; C968
    LDA OverlapAbove            ; C96B
    CMP #$00                    ; C96E
    BNE LC9B1                   ; C970
    LDX RemovalCount            ; C972
    LDA #$01                    ; C975
    STA RemovalTimer,X          ; C977
    LDA HitX                    ; C97A
    STA RemovalX,X              ; C97D
    LDA HitY                    ; C980
    STA RemovalY,X              ; C983
    CLC                         ; C986
    INC RemovalCount            ; C987
    LDA #$14                    ; C98A
    STA SndRequest              ; C98C
    LDA #$15                    ; C98F
    JSR CountEntriesOfType      ; C991
    TAX                         ; C994
    LDA #$01                    ; C995
    STA Type15Falling,X         ; C997
    LDA #$00                    ; C99A
    STA Type15Speed,X           ; C99C
    LDX HitX                    ; C99F
    LDA HitY                    ; C9A2
    CLC                         ; C9A5
    ADC #$18                    ; C9A6
    TAY                         ; C9A8
    LDA #$15                    ; C9A9
    JSR AppendEntry             ; C9AB
    JMP LC9FF                   ; C9AE
LC9B1:
    LDA #$0F                    ; C9B1
    JSR CountEntriesOfType      ; C9B3
    STA WorkWord                ; C9B6
    TAX                         ; C9B9
    LDA HitY                    ; C9BA
    STA Type0FBaseY,X           ; C9BD
    LDA #$0E                    ; C9C0
    LDX HitX                    ; C9C2
    LDY HitY                    ; C9C5
    JSR FindEntryOfTypeAt       ; C9C8
    TAX                         ; C9CB
    LDA Type0EPhase,X           ; C9CC
    LDX WorkWord                ; C9CF
    STA Type0FPhase,X           ; C9D2
    LDX HitX                    ; C9D5
    LDY HitY                    ; C9D8
    LDA #$0F                    ; C9DB
    JSR AppendEntry             ; C9DD
    LDX RemovalCount            ; C9E0
    LDA #$06                    ; C9E3
    STA HitEffectTimer,X        ; C9E5
    LDA HitX                    ; C9E8
    STA HitEffectX,X            ; C9EB
    LDA HitY                    ; C9EE
    CLC                         ; C9F1
    ADC #$18                    ; C9F2
    STA HitEffectY,X            ; C9F4
    INC HitEffectCount          ; C9F7
    LDA #$11                    ; C9FA
    STA SndRequest              ; C9FC
LC9FF:
    CLC                         ; C9FF
    DEC WalkIndex               ; CA00
    JMP CheckShotHitsNext       ; CA03
LCA06:
    LDA CurType                 ; CA06
    CMP #$0F                    ; CA09
    BNE LCA45                   ; CA0B
    LDA WalkIndex               ; CA0D
    JSR RemoveShotEntry         ; CA10
    LDA #$0F                    ; CA13
    LDX HitX                    ; CA15
    LDY HitY                    ; CA18
    JSR FindEntryOfTypeAt       ; CA1B
    JSR RemoveType0FEntry       ; CA1E
    LDX RemovalCount            ; CA21
    LDA #$01                    ; CA24
    STA RemovalTimer,X          ; CA26
    LDA HitX                    ; CA29
    STA RemovalX,X              ; CA2C
    LDA HitY                    ; CA2F
    STA RemovalY,X              ; CA32
    CLC                         ; CA35
    INC RemovalCount            ; CA36
    LDA #$14                    ; CA39
    STA SndRequest              ; CA3B
    CLC                         ; CA3E
    DEC WalkIndex               ; CA3F
    JMP CheckShotHitsNext       ; CA42
LCA45:
    LDA CurType                 ; CA45
    CMP #$10                    ; CA48
    BNE LCA74                   ; CA4A
    LDA #$12                    ; CA4C
    STA SndRequest              ; CA4E
    LDA WalkIndex               ; CA51
    JSR RemoveShotEntry         ; CA54
    LDA #$10                    ; CA57
    LDX HitX                    ; CA59
    LDY HitY                    ; CA5C
    JSR FindEntryOfTypeAt       ; CA5F
    TAX                         ; CA62
    LDA #$78                    ; CA63
    STA Type10StopTimer,X       ; CA65
    LDA #$02                    ; CA68
    STA Type10Mode,X            ; CA6A
    CLC                         ; CA6D
    DEC WalkIndex               ; CA6E
    JMP CheckShotHitsNext       ; CA71
LCA74:
    LDA CurType                 ; CA74
    CMP #$11                    ; CA77
    BNE LCA8D                   ; CA79
    LDA #$12                    ; CA7B
    STA SndRequest              ; CA7D
    LDA WalkIndex               ; CA80
    JSR RemoveShotEntry         ; CA83
    CLC                         ; CA86
    DEC WalkIndex               ; CA87
    JMP CheckShotHitsNext       ; CA8A
LCA8D:
    LDA CurType                 ; CA8D
    CMP #$12                    ; CA90
    BNE LCAA6                   ; CA92
    LDA #$12                    ; CA94
    STA SndRequest              ; CA96
    LDA WalkIndex               ; CA99
    JSR RemoveShotEntry         ; CA9C
    CLC                         ; CA9F
    DEC WalkIndex               ; CAA0
    JMP CheckShotHitsNext       ; CAA3
LCAA6:
    LDA CurType                 ; CAA6
    CMP #$13                    ; CAA9
    BNE LCAFC                   ; CAAB
    LDA #$13                    ; CAAD
    LDX HitX                    ; CAAF
    LDY HitY                    ; CAB2
    JSR FindEntryOfTypeAt       ; CAB5
    TAX                         ; CAB8
    LDA Type13Mode,X            ; CAB9
    CMP #$00                    ; CABC
    BEQ LCAC3                   ; CABE
    JMP CheckShotHitsNext       ; CAC0
LCAC3:
    LDA #$F0                    ; CAC3
    STA Type13Timer,X           ; CAC5
    LDA #$01                    ; CAC8
    STA Type13Mode,X            ; CACA
    LDX HitEffectCount          ; CACD
    LDA #$06                    ; CAD0
    STA HitEffectTimer,X        ; CAD2
    LDA HitX                    ; CAD5
    STA HitEffectX,X            ; CAD8
    LDA HitY                    ; CADB
    STA HitEffectY,X            ; CADE
    CLC                         ; CAE1
    INC HitEffectCount          ; CAE2
    LDA WalkIndex               ; CAE5
    JSR RemoveShotEntry         ; CAE8
    LDA #$16                    ; CAEB
    STA SndRequest              ; CAED
    LDA #$64                    ; CAF0
    JSR AddScore                ; CAF2
    CLC                         ; CAF5
    DEC WalkIndex               ; CAF6
    JMP CheckShotHitsNext       ; CAF9
LCAFC:
    LDA CurType                 ; CAFC
    CMP #$14                    ; CAFF
    BNE LCB52                   ; CB01
    LDA #$14                    ; CB03
    LDX HitX                    ; CB05
; data region $3BCB08-$3BCB08 (code): bank 1DE $CB08: opcode of LDY $0676 at $CB08, straight-line code after LDX $0674 at $CB05 (decoded code), on the not-taken side of BNE $CB52 at $CB01 (LDA $0604 / CMP #$14; taken in every recording); the read flag in the log is only the discarded read of the page-crossing BNE at $CBF1; the bytes after it are noted at $CB09
    LDY HitY                    ; CB08
    JSR FindEntryOfTypeAt       ; CB0B
    TAX                         ; CB0E
    LDA Type14Mode,X            ; CB0F
    CMP #$02                    ; CB12
    BNE LCB19                   ; CB14
    JMP LCB4F                   ; CB16
LCB19:
    LDA #$02                    ; CB19
    STA Type14Mode,X            ; CB1B
    LDA #$F0                    ; CB1E
    STA Type14Timer,X           ; CB20
    LDX HitEffectCount          ; CB23
    LDA #$06                    ; CB26
    STA HitEffectTimer,X        ; CB28
    LDA HitX                    ; CB2B
    STA HitEffectX,X            ; CB2E
    LDA HitY                    ; CB31
    STA HitEffectY,X            ; CB34
    CLC                         ; CB37
    INC HitEffectCount          ; CB38
    LDA #$16                    ; CB3B
    STA SndRequest              ; CB3D
    LDA #$64                    ; CB40
    JSR AddScore                ; CB42
    LDA WalkIndex               ; CB45
    JSR RemoveShotEntry         ; CB48
    CLC                         ; CB4B
    DEC WalkIndex               ; CB4C
LCB4F:
    JMP CheckShotHitsNext       ; CB4F
LCB52:
    LDA CurType                 ; CB52
    CMP #$15                    ; CB55
    BNE LCB91                   ; CB57
    LDA #$15                    ; CB59
    LDX HitX                    ; CB5B
    LDY HitY                    ; CB5E
    JSR FindEntryOfTypeAt       ; CB61
    JSR RemoveType15Entry       ; CB64
    LDX HitEffectCount          ; CB67
    LDA #$06                    ; CB6A
    STA HitEffectTimer,X        ; CB6C
    LDA HitX                    ; CB6F
    STA HitEffectX,X            ; CB72
    LDA HitY                    ; CB75
    STA HitEffectY,X            ; CB78
    LDA WalkIndex               ; CB7B
    JSR RemoveShotEntry         ; CB7E
    CLC                         ; CB81
    INC HitEffectCount          ; CB82
    LDA #$11                    ; CB85
    STA SndRequest              ; CB87
    CLC                         ; CB8A
    DEC WalkIndex               ; CB8B
    JMP CheckShotHitsNext       ; CB8E
LCB91:
    LDA CurType                 ; CB91
    CMP #$16                    ; CB94
    BNE CheckShotHitsNext       ; CB96
    LDA #$64                    ; CB98
    JSR AddScore                ; CB9A
    LDA #$16                    ; CB9D
    LDX HitX                    ; CB9F
    LDY HitY                    ; CBA2
    JSR FindEntryOfTypeAt       ; CBA5
    JSR RemoveType16Entry       ; CBA8
    LDX HitEffectCount          ; CBAB
    LDA #$01                    ; CBAE
    STA HitEffectTimer,X        ; CBB0
    LDA HitX                    ; CBB3
    STA HitEffectX,X            ; CBB6
    LDA HitY                    ; CBB9
    STA HitEffectY,X            ; CBBC
    CLC                         ; CBBF
    INC HitEffectCount          ; CBC0
    LDA #$12                    ; CBC3
    STA SndRequest              ; CBC5
    LDA WalkIndex               ; CBC8
    JSR RemoveShotEntry         ; CBCB
    CLC                         ; CBCE
    DEC WalkIndex               ; CBCF
CheckShotHitsNext:
; CheckShotHits: loops back to CheckShotHitsLoop while $0648 < $064A (shot count + 1)
    LDA WalkIndex               ; CBD2
    CMP WalkEnd                 ; CBD5
    BCS LCBDD                   ; CBD8
    JMP CheckShotHitsLoop       ; CBDA
LCBDD:
    RTS                         ; CBDD
FindOverlappingEntry:
; A = type, X = n: box of the n-th entry of that type (player for 0) against all other entries; A = type of the first overlap ($18 = player, 0 = none), position in $0674/$0676
    STA FindType                ; CBDE
    STX BoxRight                ; CBE1
    LDA #$00                    ; CBE4
    STA FoundType               ; CBE6
    LDA #$FF                    ; CBE9
    STA FindIndex               ; CBEB
    LDA FindType                ; CBEE
    BNE LCC08                   ; CBF1
    LDA PlayerX                 ; CBF3
    SEC                         ; CBF6
    SBC #$07                    ; CBF7
    STA BoxLeft                 ; CBF9
    LDA PlayerY                 ; CBFC
    SEC                         ; CBFF
    SBC #$0F                    ; CC00
    STA BoxTop                  ; CC02
    JMP LCC38                   ; CC05
LCC08:
    CLC                         ; CC08
    INC FindIndex               ; CC09
    LDA FindIndex               ; CC0C
    ADC FindIndex               ; CC0F
    ADC FindIndex               ; CC12
    TAX                         ; CC15
    LDA EVTType,X               ; CC16
    CMP FindType                ; CC19
    BNE LCC08                   ; CC1C
    LDA BoxRight                ; CC1E
    BEQ LCC2A                   ; CC21
    CLC                         ; CC23
    DEC BoxRight                ; CC24
    JMP LCC08                   ; CC27
LCC2A:
    INX                         ; CC2A
    LDA EVTType,X               ; CC2B
    STA BoxLeft                 ; CC2E
    INX                         ; CC31
    LDA EVTType,X               ; CC32
    STA BoxTop                  ; CC35
LCC38:
    LDA FindType                ; CC38
    CMP #$0E                    ; CC3B
    BCS LCC75                   ; CC3D
    ASL A                       ; CC3F
    TAX                         ; CC40
    INX                         ; CC41
    LDA B1DD_B2A5,X             ; CC42
    CLC                         ; CC45
    ADC BoxLeft                 ; CC46
    STA BoxRight                ; CC49
    DEX                         ; CC4C
    LDA B1DD_B2A5,X             ; CC4D
    CLC                         ; CC50
    ADC BoxLeft                 ; CC51
    STA BoxLeft                 ; CC54
    INX                         ; CC57
    LDA B1DD_B2D5,X             ; CC58
    CLC                         ; CC5B
    ADC BoxTop                  ; CC5C
    STA BoxBottom               ; CC5F
    DEX                         ; CC62
    LDA B1DD_B2D5,X             ; CC63
    CLC                         ; CC66
    ADC BoxTop                  ; CC67
    STA BoxTop                  ; CC6A
    LDA #$FF                    ; CC6D
    STA FindIndex               ; CC6F
    JMP LCCB4                   ; CC72
LCC75:
    ASL A                       ; CC75
    TAX                         ; CC76
    INX                         ; CC77
    LDA B1DD_B2A5,X             ; CC78
    CLC                         ; CC7B
    ADC BoxLeft                 ; CC7C
    STA BoxRight                ; CC7F
    DEX                         ; CC82
    LDA B1DD_B2A5,X             ; CC83
    STA MiscTemp                ; CC86
    LDA BoxLeft                 ; CC89
    SEC                         ; CC8C
    SBC MiscTemp                ; CC8D
    STA BoxLeft                 ; CC90
    INX                         ; CC93
    LDA B1DD_B2D5,X             ; CC94
    CLC                         ; CC97
    ADC BoxTop                  ; CC98
    STA BoxBottom               ; CC9B
    DEX                         ; CC9E
    LDA B1DD_B2D5,X             ; CC9F
    STA MiscTemp                ; CCA2
    LDA BoxTop                  ; CCA5
    SEC                         ; CCA8
    SBC MiscTemp                ; CCA9
    STA BoxTop                  ; CCAC
    LDA #$FF                    ; CCAF
    STA FindIndex               ; CCB1
LCCB4:
    CLC                         ; CCB4
    INC FindIndex               ; CCB5
    LDA FindIndex               ; CCB8
    ADC FindIndex               ; CCBB
    ADC FindIndex               ; CCBE
    TAX                         ; CCC1
    LDA EVTType,X               ; CCC2
    STA OtherType               ; CCC5
    CMP #$FF                    ; CCC8
    BNE LCCD5                   ; CCCA
    LDA #$00                    ; CCCC
    STA FoundType               ; CCCE
    TAY                         ; CCD1
    JMP LCDFC                   ; CCD2
LCCD5:
    LDA OtherType               ; CCD5
    CMP FindType                ; CCD8
    BNE LCCE0                   ; CCDB
    JMP LCDF9                   ; CCDD
LCCE0:
    LDA OtherType               ; CCE0
    BNE LCD00                   ; CCE3
    LDA PlayerX                 ; CCE5
    SEC                         ; CCE8
    SBC #$07                    ; CCE9
    STA OtherLeft               ; CCEB
    STA OtherX                  ; CCEE
    LDA PlayerY                 ; CCF1
    SEC                         ; CCF4
    SBC #$0F                    ; CCF5
    STA OtherTop                ; CCF7
    STA OtherY                  ; CCFA
    JMP LCD14                   ; CCFD
LCD00:
    INX                         ; CD00
    LDA EVTType,X               ; CD01
    STA OtherLeft               ; CD04
    STA OtherX                  ; CD07
    INX                         ; CD0A
    LDA EVTType,X               ; CD0B
    STA OtherTop                ; CD0E
    STA OtherY                  ; CD11
LCD14:
    LDA OtherType               ; CD14
    CMP #$0E                    ; CD17
    BCS LCD4C                   ; CD19
    ASL A                       ; CD1B
    TAX                         ; CD1C
    INX                         ; CD1D
    LDA B1DD_B2A5,X             ; CD1E
    CLC                         ; CD21
    ADC OtherLeft               ; CD22
    STA OtherRight              ; CD25
    DEX                         ; CD28
    LDA B1DD_B2A5,X             ; CD29
    CLC                         ; CD2C
    ADC OtherLeft               ; CD2D
    STA OtherLeft               ; CD30
    INX                         ; CD33
    LDA B1DD_B2D5,X             ; CD34
    CLC                         ; CD37
    ADC OtherTop                ; CD38
    STA OtherBottom             ; CD3B
    DEX                         ; CD3E
    LDA B1DD_B2D5,X             ; CD3F
    CLC                         ; CD42
    ADC OtherTop                ; CD43
    STA OtherTop                ; CD46
    JMP LCD86                   ; CD49
LCD4C:
    ASL A                       ; CD4C
    TAX                         ; CD4D
    INX                         ; CD4E
    LDA B1DD_B2A5,X             ; CD4F
    CLC                         ; CD52
    ADC OtherLeft               ; CD53
    STA OtherRight              ; CD56
    DEX                         ; CD59
    LDA B1DD_B2A5,X             ; CD5A
    STA MiscTemp                ; CD5D
    LDA OtherLeft               ; CD60
    SEC                         ; CD63
    SBC MiscTemp                ; CD64
    STA OtherLeft               ; CD67
    INX                         ; CD6A
    LDA B1DD_B2D5,X             ; CD6B
    CLC                         ; CD6E
    ADC OtherTop                ; CD6F
    STA OtherBottom             ; CD72
    DEX                         ; CD75
    LDA B1DD_B2D5,X             ; CD76
    STA MiscTemp                ; CD79
    LDA OtherTop                ; CD7C
    SEC                         ; CD7F
    SBC MiscTemp                ; CD80
    STA OtherTop                ; CD83
LCD86:
    LDA BoxBottom               ; CD86
    SEC                         ; CD89
    SBC BoxTop                  ; CD8A
    LDA BoxBottom               ; CD8D
    CMP OtherTop                ; CD90
    BCC LCDF9                   ; CD93
    LDA BoxTop                  ; CD95
    CMP OtherBottom             ; CD98
    BCS LCDF9                   ; CD9B
    LDA BoxRight                ; CD9D
    CMP OtherLeft               ; CDA0
    BCC LCDF9                   ; CDA3
    LDA BoxLeft                 ; CDA5
    CMP OtherRight              ; CDA8
    BCS LCDF9                   ; CDAB
    LDA OtherType               ; CDAD
    CMP #$00                    ; CDB0
    BNE LCDB9                   ; CDB2
    LDA #$18                    ; CDB4
    STA OtherType               ; CDB6
LCDB9:
    LDA OtherX                  ; CDB9
    STA HitX                    ; CDBC
    LDA OtherY                  ; CDBF
    STA HitY                    ; CDC2
    LDA OtherType               ; CDC5
    STA FoundType               ; CDC8
    CMP #$0E                    ; CDCB
    BNE LCDFC                   ; CDCD
    LDA BoxBottom               ; CDCF
    SEC                         ; CDD2
    SBC BoxTop                  ; CDD3
    LSR A                       ; CDD6
    CLC                         ; CDD7
    ADC BoxTop                  ; CDD8
    STA CountBefore             ; CDDB
    LDA OtherBottom             ; CDDE
    SEC                         ; CDE1
    SBC OtherTop                ; CDE2
    LSR A                       ; CDE5
    CLC                         ; CDE6
    ADC OtherTop                ; CDE7
    CMP CountBefore             ; CDEA
    BCC LCDF4                   ; CDED
    LDY #$00                    ; CDEF
    JMP LCDFC                   ; CDF1
LCDF4:
    LDY #$01                    ; CDF4
    JMP LCDFC                   ; CDF6
LCDF9:
    JMP LCCB4                   ; CDF9
LCDFC:
    LDA FoundType               ; CDFC
    RTS                         ; CDFF
UpdateMovingEntries:
; per entry of type $0E and up: type $0E/$0F bob up and down around a base Y (phase $0D06/$0D12), shots ($17) move 7 pixels by direction $0D5E up to distance $32 and are removed
    LDA #$FF                    ; CE00
    STA LoopIndex               ; CE02
UpdateMovingEntriesLoop:
; UpdateMovingEntries: next 3-byte entry of the $0800 list; $FF ends it (UpdateMovingEntriesDone)
    CLC                         ; CE05
    INC LoopIndex               ; CE06
    LDA LoopIndex               ; CE09
    CLC                         ; CE0C
    ADC LoopIndex               ; CE0D
    ADC LoopIndex               ; CE10
    TAX                         ; CE13
    LDA EVTType,X               ; CE14
    CMP #$FF                    ; CE17
    BNE LCE1E                   ; CE19
    JMP UpdateMovingEntriesDone ; CE1B
LCE1E:
    CMP #$0E                    ; CE1E
    BCS LCE25                   ; CE20
    JMP UpdateMovingEntriesNext ; CE22
LCE25:
    STA CurType                 ; CE25
    INX                         ; CE28
    LDA EVTType,X               ; CE29
    STA EntryX                  ; CE2C
    INX                         ; CE2F
    LDA EVTType,X               ; CE30
    STA EntryY                  ; CE33
    LDA CurType                 ; CE36
    CMP #$0E                    ; CE39
    BNE LCE99                   ; CE3B
    LDX TypeIndex               ; CE3D
    LDA Type0EPhase,X           ; CE40
    CLC                         ; CE43
    ADC #$01                    ; CE44
    STA Type0EPhase,X           ; CE46
    CMP #$80                    ; CE49
    BCC LCE71                   ; CE4B
    LDX TypeIndex               ; CE4D
    LDA Type0EPhase,X           ; CE50
    STA WorkWord                ; CE53
    LDA #$FF                    ; CE56
    SEC                         ; CE58
    SBC WorkWord                ; CE59
    LSR A                       ; CE5C
    LSR A                       ; CE5D
    STA WorkWord                ; CE5E
    LDX TypeIndex               ; CE61
    LDA Type0EBaseY,X           ; CE64
    CLC                         ; CE67
    ADC WorkWord                ; CE68
    STA EntryY                  ; CE6B
    JMP LCE89                   ; CE6E
LCE71:
    LDX TypeIndex               ; CE71
    LDA Type0EPhase,X           ; CE74
    LSR A                       ; CE77
    LSR A                       ; CE78
    STA WorkWord                ; CE79
    LDX TypeIndex               ; CE7C
    LDA Type0EBaseY,X           ; CE7F
    CLC                         ; CE82
    ADC WorkWord                ; CE83
    STA EntryY                  ; CE86
LCE89:
    LDA #$0E                    ; CE89
    LDX #$00                    ; CE8B
    LDY EntryY                  ; CE8D
    JSR SetNthEntryPosition     ; CE90
    INC TypeIndex               ; CE93
    JMP UpdateMovingEntriesNext ; CE96
LCE99:
    LDA CurType                 ; CE99
    CMP #$0F                    ; CE9C
    BNE LCEFC                   ; CE9E
    LDX TypeIndex+1             ; CEA0
    LDA Type0FPhase,X           ; CEA3
    CLC                         ; CEA6
    ADC #$01                    ; CEA7
    STA Type0FPhase,X           ; CEA9
    CMP #$80                    ; CEAC
    BCC LCED4                   ; CEAE
    LDX TypeIndex+1             ; CEB0
    LDA Type0FPhase,X           ; CEB3
    STA WorkWord                ; CEB6
    LDA #$FF                    ; CEB9
    SEC                         ; CEBB
    SBC WorkWord                ; CEBC
    LSR A                       ; CEBF
    LSR A                       ; CEC0
    STA WorkWord                ; CEC1
    LDX TypeIndex+1             ; CEC4
    LDA Type0FBaseY,X           ; CEC7
    CLC                         ; CECA
    ADC WorkWord                ; CECB
    STA EntryY                  ; CECE
    JMP LCEEC                   ; CED1
LCED4:
    LDX TypeIndex+1             ; CED4
    LDA Type0FPhase,X           ; CED7
    LSR A                       ; CEDA
    LSR A                       ; CEDB
    STA WorkWord                ; CEDC
    LDX TypeIndex+1             ; CEDF
    LDA Type0FBaseY,X           ; CEE2
    CLC                         ; CEE5
    ADC WorkWord                ; CEE6
    STA EntryY                  ; CEE9
LCEEC:
    LDA #$0F                    ; CEEC
    LDX #$00                    ; CEEE
    LDY EntryY                  ; CEF0
    JSR SetNthEntryPosition     ; CEF3
    INC TypeIndex+1             ; CEF6
    JMP UpdateMovingEntriesNext ; CEF9
LCEFC:
    LDA CurType                 ; CEFC
    CMP #$10                    ; CEFF
    BNE LCF06                   ; CF01
    JMP LCF09                   ; CF03
LCF06:
    JMP LD01E                   ; CF06
LCF09:
    LDX TypeIndex+2             ; CF09
    LDA Type10Mode,X            ; CF0C
    CMP #$02                    ; CF0F
    BNE LCF2B                   ; CF11
    LDA Type10StopTimer,X       ; CF13
    CMP #$00                    ; CF16
    BNE LCF22                   ; CF18
    LDA #$00                    ; CF1A
    STA Type10Mode,X            ; CF1C
    JMP LCF2B                   ; CF1F
LCF22:
    SEC                         ; CF22
    SBC #$01                    ; CF23
    STA Type10StopTimer,X       ; CF25
    JMP LD00E                   ; CF28
LCF2B:
    LDA PlayerY                 ; CF2B
    CLC                         ; CF2E
    ADC #$12                    ; CF2F
    CMP #$B0                    ; CF31
    BCC LCF40                   ; CF33
    LDA #$01                    ; CF35
    LDX TypeIndex+2             ; CF37
    STA Type10Mode,X            ; CF3A
    JMP LCF48                   ; CF3D
LCF40:
    LDA #$00                    ; CF40
    LDX TypeIndex+2             ; CF42
    STA Type10Mode,X            ; CF45
LCF48:
    JMP LCF4E                   ; CF48
; data region $3BCF4B-$3BCF4D (unused): code: JMP $D00E right after JMP $CF4E at $CF48; no branch, jump or call reaches $CF4B
    .byte $4C,$0E,$D0
LCF4E:
    LDX TypeIndex+2             ; CF4E
    LDA Type10Mode,X            ; CF51
    CMP #$01                    ; CF54
    BEQ LCF5B                   ; CF56
    JMP LCF5E                   ; CF58
LCF5B:
    JMP LCFE2                   ; CF5B
LCF5E:
    LDX TypeIndex+2             ; CF5E
    LDA Type10TargetX,X         ; CF61
    CMP #$0A                    ; CF64
    BCC LCF74                   ; CF66
    CMP #$F5                    ; CF68
    BCS LCF74                   ; CF6A
    CMP EntryX                  ; CF6C
    BEQ LCF74                   ; CF6F
    JMP LCFAD                   ; CF71
LCF74:
    LDA FrameCount              ; CF74
    STA WorkWord                ; CF77
    LDX TypeIndex+2             ; CF7A
    ROL WorkWord,X              ; CF7D
    CMP #$0A                    ; CF80
    BCS LCF8C                   ; CF82
    LDA #$0A                    ; CF84
    STA WorkWord                ; CF86
    JMP LCFA4                   ; CF89
LCF8C:
    LDA FrameCount              ; CF8C
    STA ScanIndex               ; CF8F
    LDX TypeIndex+2             ; CF92
    ROL ScanIndex,X             ; CF95
    LDA ScanIndex               ; CF98
    CMP #$F5                    ; CF9B
    BCC LCFA4                   ; CF9D
    LDA #$F5                    ; CF9F
    STA WorkWord                ; CFA1
LCFA4:
    LDX TypeIndex+2             ; CFA4
    LDA WorkWord                ; CFA7
    STA Type10TargetX,X         ; CFAA
LCFAD:
    LDA FrameCount              ; CFAD
    AND #$03                    ; CFB0
    CMP #$00                    ; CFB2
    BEQ LCFB9                   ; CFB4
    JMP LD00E                   ; CFB6
LCFB9:
    LDX TypeIndex+2             ; CFB9
    LDA Type10TargetX,X         ; CFBC
    CMP EntryX                  ; CFBF
    BCC LCFD3                   ; CFC2
    LDA #$00                    ; CFC4
    LDX TypeIndex+2             ; CFC6
    STA Type10Facing,X          ; CFC9
    CLC                         ; CFCC
    INC EntryX                  ; CFCD
    JMP LD00E                   ; CFD0
LCFD3:
    LDA #$01                    ; CFD3
    LDX TypeIndex+2             ; CFD5
    STA Type10Facing,X          ; CFD8
    CLC                         ; CFDB
    DEC EntryX                  ; CFDC
    JMP LD00E                   ; CFDF
LCFE2:
    LDA PlayerX                 ; CFE2
    LDX TypeIndex+2             ; CFE5
    STA Type10TargetX,X         ; CFE8
    LDA PlayerX                 ; CFEB
    CMP EntryX                  ; CFEE
    BCC LD002                   ; CFF1
    LDA #$00                    ; CFF3
    LDX TypeIndex+2             ; CFF5
    STA Type10Facing,X          ; CFF8
    CLC                         ; CFFB
    INC EntryX                  ; CFFC
    JMP LD00E                   ; CFFF
LD002:
    LDA #$01                    ; D002
    LDX TypeIndex+2             ; D004
    STA Type10Facing,X          ; D007
    CLC                         ; D00A
    DEC EntryX                  ; D00B
LD00E:
    LDA #$10                    ; D00E
    LDX EntryX                  ; D010
    LDY #$00                    ; D013
    JSR SetNthEntryPosition     ; D015
    INC TypeIndex+2             ; D018
    JMP UpdateMovingEntriesNext ; D01B
LD01E:
    LDA CurType                 ; D01E
    CMP #$11                    ; D021
    BNE LD076                   ; D023
    LDX TypeIndex+3             ; D025
    LDA Type11Dir,X             ; D028
    CMP #$00                    ; D02B
    BEQ LD04C                   ; D02D
    LDA FrameCount              ; D02F
    AND #$01                    ; D032
    BEQ LD039                   ; D034
    JMP LD066                   ; D036
LD039:
    LDA EntryX                  ; D039
    CMP #$FF                    ; D03C
    BNE LD045                   ; D03E
    LDA #$00                    ; D040
    STA EntryX                  ; D042
LD045:
    CLC                         ; D045
    INC EntryX                  ; D046
    JMP LD066                   ; D049
LD04C:
    LDA FrameCount              ; D04C
    AND #$01                    ; D04F
    BEQ LD056                   ; D051
    JMP LD066                   ; D053
LD056:
    LDA EntryX                  ; D056
    CMP #$01                    ; D059
    BNE LD062                   ; D05B
    LDA #$FF                    ; D05D
    STA EntryX                  ; D05F
LD062:
    CLC                         ; D062
    DEC EntryX                  ; D063
LD066:
    LDA #$11                    ; D066
    LDX EntryX                  ; D068
    LDY #$00                    ; D06B
    JSR SetNthEntryPosition     ; D06D
    INC TypeIndex+3             ; D070
    JMP UpdateMovingEntriesNext ; D073
LD076:
    LDA CurType                 ; D076
    CMP #$12                    ; D079
    BNE LD0C3                   ; D07B
    LDA EntryX                  ; D07D
    CMP #$11                    ; D080
    BCS LD08F                   ; D082
    LDX TypeIndex+4             ; D084
    LDA #$01                    ; D087
    STA Type12Dir,X             ; D089
    JMP LD09E                   ; D08C
LD08F:
    LDA EntryX                  ; D08F
    CMP #$F1                    ; D092
    BCC LD09E                   ; D094
    LDX TypeIndex+4             ; D096
    LDA #$00                    ; D099
    STA Type12Dir,X             ; D09B
LD09E:
    LDX TypeIndex+4             ; D09E
    LDA Type12Dir,X             ; D0A1
    CMP #$00                    ; D0A4
    BEQ LD0AF                   ; D0A6
    CLC                         ; D0A8
    INC EntryX                  ; D0A9
    JMP LD0B3                   ; D0AC
LD0AF:
    CLC                         ; D0AF
    DEC EntryX                  ; D0B0
LD0B3:
    LDA #$12                    ; D0B3
    LDX EntryX                  ; D0B5
    LDY #$00                    ; D0B8
    JSR SetNthEntryPosition     ; D0BA
    INC TypeIndex+4             ; D0BD
    JMP UpdateMovingEntriesNext ; D0C0
LD0C3:
    LDA CurType                 ; D0C3
    CMP #$13                    ; D0C6
    BNE LD0CD                   ; D0C8
    JMP LD0D0                   ; D0CA
LD0CD:
    JMP LD167                   ; D0CD
LD0D0:
    LDX TypeIndex+5             ; D0D0
    LDA Type13Mode,X            ; D0D3
    CMP #$01                    ; D0D6
    BNE LD11E                   ; D0D8
    LDX TypeIndex+5             ; D0DA
    LDA Type13Timer,X           ; D0DD
    CMP #$00                    ; D0E0
    BEQ LD0F0                   ; D0E2
    SEC                         ; D0E4
    SBC #$01                    ; D0E5
    STA Type13Timer,X           ; D0E7
    INC TypeIndex+5             ; D0EA
    JMP UpdateMovingEntriesNext ; D0ED
LD0F0:
    LDA #$00                    ; D0F0
    STA Type13Mode,X            ; D0F2
    LDA FrameCount              ; D0F5
    AND #$01                    ; D0F8
    CMP #$00                    ; D0FA
    BEQ LD10E                   ; D0FC
    LDX TypeIndex+5             ; D0FE
    LDA #$01                    ; D101
    STA EntryX                  ; D103
    LDA #$01                    ; D106
    STA Type13Dir,X             ; D108
    JMP LD157                   ; D10B
LD10E:
    LDX TypeIndex+5             ; D10E
    LDA #$FE                    ; D111
    STA EntryX                  ; D113
    LDA #$00                    ; D116
    STA Type13Dir,X             ; D118
    JMP LD157                   ; D11B
LD11E:
    LDA FrameCount              ; D11E
    AND #$01                    ; D121
    CMP #$00                    ; D123
    BEQ LD12A                   ; D125
    JMP LD157                   ; D127
LD12A:
    LDX TypeIndex+5             ; D12A
    LDA Type13Dir,X             ; D12D
    CMP #$00                    ; D130
    BNE LD147                   ; D132
    LDA EntryX                  ; D134
    CMP #$01                    ; D137
    BNE LD140                   ; D139
    LDA #$FE                    ; D13B
    STA EntryX                  ; D13D
LD140:
    CLC                         ; D140
    DEC EntryX                  ; D141
    JMP LD157                   ; D144
LD147:
    LDA EntryX                  ; D147
    CMP #$FF                    ; D14A
    BNE LD153                   ; D14C
    LDA #$01                    ; D14E
    STA EntryX                  ; D150
LD153:
    CLC                         ; D153
    INC EntryX                  ; D154
LD157:
    LDA #$13                    ; D157
    LDX EntryX                  ; D159
    LDY #$00                    ; D15C
    JSR SetNthEntryPosition     ; D15E
    INC TypeIndex+5             ; D161
    JMP UpdateMovingEntriesNext ; D164
LD167:
    LDA CurType                 ; D167
    CMP #$14                    ; D16A
    BNE LD171                   ; D16C
    JMP LD174                   ; D16E
LD171:
    JMP LD284                   ; D171
LD174:
    LDX TypeIndex+6             ; D174
    LDA Type14Mode,X            ; D177
    CMP #$02                    ; D17A
    BNE LD1BE                   ; D17C
    LDA Type14Timer,X           ; D17E
    CMP #$00                    ; D181
    BEQ LD18E                   ; D183
    SEC                         ; D185
    SBC #$01                    ; D186
    STA Type14Timer,X           ; D188
    JMP LD274                   ; D18B
LD18E:
    LDA #$00                    ; D18E
    STA Type14Mode,X            ; D190
    LDA FrameCount              ; D193
    AND #$01                    ; D196
    CMP #$00                    ; D198
    BNE LD1AD                   ; D19A
    LDA #$FE                    ; D19C
    STA EntryX                  ; D19E
    LDA FrameCount              ; D1A1
    AND #$02                    ; D1A4
    LSR A                       ; D1A6
    STA Type14Dir,X             ; D1A7
    JMP LD274                   ; D1AA
LD1AD:
    LDA #$01                    ; D1AD
    STA EntryX                  ; D1AF
    LDA FrameCount              ; D1B2
    AND #$02                    ; D1B5
    LSR A                       ; D1B7
    STA Type14Dir,X             ; D1B8
    JMP LD274                   ; D1BB
LD1BE:
    LDA TypeIndex+6             ; D1BE
    ASL A                       ; D1C1
    ASL A                       ; D1C2
    ASL A                       ; D1C3
    CLC                         ; D1C4
    ADC FrameCount              ; D1C5
    AND #$3F                    ; D1C8
    CMP #$00                    ; D1CA
    BNE LD1DB                   ; D1CC
    LDX TypeIndex+6             ; D1CE
    LDA #$01                    ; D1D1
    STA Type14Mode,X            ; D1D3
    LDA #$0A                    ; D1D6
    STA Type14Timer,X           ; D1D8
LD1DB:
    LDX TypeIndex+6             ; D1DB
    LDA Type14Mode,X            ; D1DE
    CMP #$00                    ; D1E1
    BEQ LD23B                   ; D1E3
    CMP #$01                    ; D1E5
    BNE LD238                   ; D1E7
    LDX TypeIndex+6             ; D1E9
    LDA Type14Timer,X           ; D1EC
    CMP #$00                    ; D1EF
    BNE LD229                   ; D1F1
    LDA #$00                    ; D1F3
    STA Type14Mode,X            ; D1F5
    LDA #$16                    ; D1F8
    JSR CountEntriesOfType      ; D1FA
    STA Remainder               ; D1FD
    CMP #$06                    ; D200
    BCS LD226                   ; D202
    LDX TypeIndex+6             ; D204
    LDA Type14Dir,X             ; D207
    EOR #$01                    ; D20A
    LDX Remainder               ; D20C
    STA Type16Dir,X             ; D20F
    LDA #$50                    ; D212
    STA Type16Speed,X           ; D214
    LDA EntryY                  ; D217
    CLC                         ; D21A
    ADC #$05                    ; D21B
    TAY                         ; D21D
    LDX EntryX                  ; D21E
    LDA #$16                    ; D221
    JSR AppendEntry             ; D223
LD226:
    JMP LD274                   ; D226
LD229:
    LDX TypeIndex+6             ; D229
    LDA Type14Timer,X           ; D22C
    SEC                         ; D22F
    SBC #$01                    ; D230
    STA Type14Timer,X           ; D232
    JMP LD274                   ; D235
LD238:
    JMP LD274                   ; D238
LD23B:
    LDA FrameCount              ; D23B
    AND #$01                    ; D23E
    CMP #$00                    ; D240
    BEQ LD247                   ; D242
    JMP LD274                   ; D244
LD247:
    LDX TypeIndex+6             ; D247
    LDA Type14Dir,X             ; D24A
    CMP #$00                    ; D24D
    BNE LD264                   ; D24F
    LDA EntryX                  ; D251
    CMP #$01                    ; D254
    BNE LD25D                   ; D256
    LDA #$FE                    ; D258
    STA EntryX                  ; D25A
LD25D:
    CLC                         ; D25D
    DEC EntryX                  ; D25E
    JMP LD274                   ; D261
LD264:
    LDA EntryX                  ; D264
    CMP #$FF                    ; D267
    BNE LD270                   ; D269
    LDA #$01                    ; D26B
    STA EntryX                  ; D26D
LD270:
    CLC                         ; D270
    INC EntryX                  ; D271
LD274:
    LDA #$14                    ; D274
    LDX EntryX                  ; D276
    LDY #$00                    ; D279
    JSR SetNthEntryPosition     ; D27B
    INC TypeIndex+6             ; D27E
    JMP UpdateMovingEntriesNext ; D281
LD284:
    LDA CurType                 ; D284
    CMP #$15                    ; D287
    BNE LD28E                   ; D289
    JMP LD291                   ; D28B
LD28E:
    JMP LD319                   ; D28E
LD291:
    LDX TypeIndex+7             ; D291
    LDA Type15Falling,X         ; D294
    CMP #$00                    ; D297
    BEQ LD309                   ; D299
    LDA EntryY                  ; D29B
    CMP #$A8                    ; D29E
    BCC LD2F6                   ; D2A0
    LDX HitEffectCount          ; D2A2
    LDA #$06                    ; D2A5
    STA HitEffectTimer,X        ; D2A7
    LDA EntryX                  ; D2AA
    STA HitEffectX,X            ; D2AD
    LDA EntryY                  ; D2B0
    STA HitEffectY,X            ; D2B3
    CLC                         ; D2B6
    INC HitEffectCount          ; D2B7
    LDA #$15                    ; D2BA
    JSR RemoveNthEntryOfType    ; D2BC
    LDA TypeIndex+7             ; D2BF
    STA WalkEnd                 ; D2C2
    CMP #$06                    ; D2C5
    BCC LD2D0                   ; D2C7
    CLC                         ; D2C9
    DEC LoopIndex               ; D2CA
    JMP LD316                   ; D2CD
LD2D0:
    LDA WalkEnd                 ; D2D0
    STA WorkWord                ; D2D3
    CLC                         ; D2D6
    INC WalkEnd                 ; D2D7
    LDX WalkEnd                 ; D2DA
    LDA Type15Falling,X         ; D2DD
    DEX                         ; D2E0
    STA Type15Falling,X         ; D2E1
    INX                         ; D2E4
    LDA Type15Speed,X           ; D2E5
    DEX                         ; D2E8
    STA Type15Speed,X           ; D2E9
    LDA WalkEnd                 ; D2EC
    CMP #$06                    ; D2EF
    BCC LD2D0                   ; D2F1
    JMP LD316                   ; D2F3
LD2F6:
    LDA Type15Speed,X           ; D2F6
    CLC                         ; D2F9
    ADC #$01                    ; D2FA
    STA Type15Speed,X           ; D2FC
    JSR SpeedToPixelStep        ; D2FF
    CLC                         ; D302
    ADC EntryY                  ; D303
    STA EntryY                  ; D306
LD309:
    LDA #$15                    ; D309
    LDX #$00                    ; D30B
    LDY EntryY                  ; D30D
    JSR SetNthEntryPosition     ; D310
    INC TypeIndex+7             ; D313
LD316:
    JMP UpdateMovingEntriesNext ; D316
LD319:
    LDA CurType                 ; D319
    CMP #$16                    ; D31C
    BNE LD323                   ; D31E
    JMP LD326                   ; D320
LD323:
    JMP LD3CD                   ; D323
LD326:
    LDA EntryX                  ; D326
    CMP #$04                    ; D329
    BCC LD38D                   ; D32B
    CMP #$FB                    ; D32D
    BCS LD38D                   ; D32F
    LDX TypeIndex+8             ; D331
    LDA Type16Dir,X             ; D334
    CMP #$00                    ; D337
    BEQ LD367                   ; D339
    LDA Type16Speed,X           ; D33B
    JSR SpeedToPixelStep        ; D33E
    STA WorkWord                ; D341
    LDA EntryX                  ; D344
    SEC                         ; D347
    SBC WorkWord                ; D348
    STA EntryX                  ; D34B
    LDA PlayerY                 ; D34E
    SEC                         ; D351
    SBC #$07                    ; D352
    CMP EntryY                  ; D354
    BCC LD360                   ; D357
    CLC                         ; D359
    INC EntryY                  ; D35A
    JMP LD364                   ; D35D
LD360:
    CLC                         ; D360
    DEC EntryY                  ; D361
LD364:
    JMP LD3BC                   ; D364
LD367:
    LDA Type16Speed,X           ; D367
    JSR SpeedToPixelStep        ; D36A
    CLC                         ; D36D
    ADC EntryX                  ; D36E
    STA EntryX                  ; D371
    LDA PlayerY                 ; D374
    SEC                         ; D377
    SBC #$07                    ; D378
    CMP EntryY                  ; D37A
    BCC LD386                   ; D37D
    CLC                         ; D37F
    INC EntryY                  ; D380
    JMP LD38A                   ; D383
LD386:
    CLC                         ; D386
    DEC EntryY                  ; D387
LD38A:
    JMP LD3BC                   ; D38A
LD38D:
    LDA TypeIndex+8             ; D38D
    STA WalkEnd                 ; D390
LD393:
    CLC                         ; D393
    INC WalkEnd                 ; D394
    LDX WalkEnd                 ; D397
    LDA Type16Dir,X             ; D39A
    DEX                         ; D39D
    STA Type16Dir,X             ; D39E
    INX                         ; D3A1
    LDA Type16Speed,X           ; D3A2
    DEX                         ; D3A5
    STA Type16Speed,X           ; D3A6
    LDA WalkEnd                 ; D3A9
    CMP #$06                    ; D3AC
    BCC LD393                   ; D3AE
    LDA #$16                    ; D3B0
    JSR RemoveNthEntryOfType    ; D3B2
    CLC                         ; D3B5
    DEC LoopIndex               ; D3B6
    JMP LD3CA                   ; D3B9
LD3BC:
    LDA #$16                    ; D3BC
    LDX EntryX                  ; D3BE
    LDY EntryY                  ; D3C1
    JSR SetNthEntryPosition     ; D3C4
    INC TypeIndex+8             ; D3C7
LD3CA:
    JMP UpdateMovingEntriesNext ; D3CA
LD3CD:
    LDA CurType                 ; D3CD
    CMP #$17                    ; D3D0
    BNE LD3D7                   ; D3D2
    JMP LD3DA                   ; D3D4
LD3D7:
    JMP UpdateMovingEntriesNext ; D3D7
LD3DA:
    LDX TypeIndex+9             ; D3DA
    LDA ShotDistance,X          ; D3DD
    CMP #$32                    ; D3E0
    BCS LD44E                   ; D3E2
    LDA ShotDistance,X          ; D3E4
    CLC                         ; D3E7
    ADC #$07                    ; D3E8
    STA ShotDistance,X          ; D3EA
    LDA ShotDir,X               ; D3ED
    CMP #$00                    ; D3F0
    BNE LD407                   ; D3F2
    LDA EntryY                  ; D3F4
    CMP #$07                    ; D3F7
    BCC LD44E                   ; D3F9
    LDA EntryY                  ; D3FB
    SEC                         ; D3FE
    SBC #$07                    ; D3FF
    STA EntryY                  ; D401
    JMP LD47D                   ; D404
LD407:
    LDA ShotDir,X               ; D407
    CMP #$01                    ; D40A
    BNE LD421                   ; D40C
    LDA EntryY                  ; D40E
    CMP #$B0                    ; D411
    BCS LD44E                   ; D413
    LDA EntryY                  ; D415
    CLC                         ; D418
    ADC #$07                    ; D419
    STA EntryY                  ; D41B
    JMP LD47D                   ; D41E
LD421:
    LDA ShotDir,X               ; D421
    CMP #$02                    ; D424
    BNE LD43B                   ; D426
    LDA EntryX                  ; D428
    CMP #$07                    ; D42B
    BCC LD44E                   ; D42D
    LDA EntryX                  ; D42F
    SEC                         ; D432
    SBC #$07                    ; D433
    STA EntryX                  ; D435
    JMP LD47D                   ; D438
LD43B:
    LDA EntryX                  ; D43B
    CMP #$FC                    ; D43E
    BCS LD44E                   ; D440
    LDA EntryX                  ; D442
    CLC                         ; D445
    ADC #$07                    ; D446
    STA EntryX                  ; D448
    JMP LD47D                   ; D44B
LD44E:
    LDA TypeIndex+9             ; D44E
    STA WalkEnd                 ; D451
LD454:
    CLC                         ; D454
    INC WalkEnd                 ; D455
    LDX WalkEnd                 ; D458
    LDA ShotDir,X               ; D45B
    DEX                         ; D45E
    STA ShotDir,X               ; D45F
    INX                         ; D462
    LDA ShotDistance,X          ; D463
    DEX                         ; D466
    STA ShotDistance,X          ; D467
    LDA WalkEnd                 ; D46A
    CMP #$03                    ; D46D
    BCC LD454                   ; D46F
    LDA #$17                    ; D471
    JSR RemoveNthEntryOfType    ; D473
    CLC                         ; D476
    DEC LoopIndex               ; D477
    JMP UpdateMovingEntriesNext ; D47A
LD47D:
    LDA #$17                    ; D47D
    LDX EntryX                  ; D47F
    LDY EntryY                  ; D482
    JSR SetNthEntryPosition     ; D485
    CLC                         ; D488
    INC TypeIndex+9             ; D489
UpdateMovingEntriesNext:
; UpdateMovingEntries: JMP back to UpdateMovingEntriesLoop after each entry
    JMP UpdateMovingEntriesLoop ; D48C
UpdateMovingEntriesDone:
; UpdateMovingEntries end: ClearTable0D74, RTS
    JSR ClearTable0D74          ; D48F
    RTS                         ; D492
UpdateHitEffects:
; list $0D80 (timer $0D81 from 6, X $0D8B, Y $0D95): sprite from $B284 by timer; every 8 frames counts the timer down and drops finished ones
    LDA HitEffectCount          ; D493
    CMP #$00                    ; D496
    BNE LD49D                   ; D498
    JMP LD576                   ; D49A
LD49D:
    LDA #$FF                    ; D49D
    STA WalkIndex               ; D49F
    LDA FrameCount              ; D4A2
    AND #$07                    ; D4A5
    CMP #$00                    ; D4A7
    BEQ LD4EE                   ; D4A9
LD4AB:
    CLC                         ; D4AB
    INC WalkIndex               ; D4AC
    LDX WalkIndex               ; D4AF
    LDA HitEffectTimer,X        ; D4B2
    STA WorkWord                ; D4B5
    LDA #$06                    ; D4B8
    SEC                         ; D4BA
    SBC WorkWord                ; D4BB
    TAX                         ; D4BE
    LDA B1DD_B284,X             ; D4BF
    STA WorkWord                ; D4C2
    LDX WalkIndex               ; D4C5
    LDA HitEffectX,X            ; D4C8
    STA Work2                   ; D4CB
    LDA HitEffectY,X            ; D4CE
    STA ArgX                    ; D4D1
    LDA WorkWord                ; D4D4
    LDX Work2                   ; D4D7
    LDY ArgX                    ; D4DA
    JSR DrawSpriteAt            ; D4DD
    LDA WalkIndex               ; D4E0
    CLC                         ; D4E3
    ADC #$01                    ; D4E4
    CMP HitEffectCount          ; D4E6
    BCC LD4AB                   ; D4E9
    JMP LD576                   ; D4EB
LD4EE:
    CLC                         ; D4EE
    INC WalkIndex               ; D4EF
    LDX WalkIndex               ; D4F2
    LDA HitEffectTimer,X        ; D4F5
    CMP #$00                    ; D4F8
    BEQ LD53E                   ; D4FA
    SEC                         ; D4FC
    SBC #$01                    ; D4FD
    LDX WalkIndex               ; D4FF
    STA HitEffectTimer,X        ; D502
    STA DivRemainder            ; D505
    LDA #$06                    ; D508
    SEC                         ; D50A
    SBC DivRemainder            ; D50B
    TAX                         ; D50E
    LDA B1DD_B284,X             ; D50F
    STA DivRemainder            ; D512
    LDX WalkIndex               ; D515
    LDA HitEffectX,X            ; D518
    STA Work2                   ; D51B
    LDA HitEffectY,X            ; D51E
    STA ArgX                    ; D521
    LDA DivRemainder            ; D524
    LDX Work2                   ; D527
    LDY ArgX                    ; D52A
    JSR DrawSpriteAt            ; D52D
LD530:
    LDA WalkIndex               ; D530
    CLC                         ; D533
    ADC #$01                    ; D534
    CMP HitEffectCount          ; D536
    BCC LD4EE                   ; D539
    JMP LD576                   ; D53B
LD53E:
    CLC                         ; D53E
    DEC HitEffectCount          ; D53F
    LDA WalkIndex               ; D542
    STA LoopIndex               ; D545
LD548:
    LDA LoopIndex               ; D548
    STA WorkWord                ; D54B
    CLC                         ; D54E
    INC LoopIndex               ; D54F
    LDX LoopIndex               ; D552
    LDA HitEffectTimer,X        ; D555
    DEX                         ; D558
    STA HitEffectTimer,X        ; D559
    INX                         ; D55C
    LDA HitEffectX,X            ; D55D
    DEX                         ; D560
    STA HitEffectX,X            ; D561
    INX                         ; D564
    LDA HitEffectY,X            ; D565
    DEX                         ; D568
    STA HitEffectY,X            ; D569
    LDA LoopIndex               ; D56C
    CMP #$0A                    ; D56F
    BEQ LD530                   ; D571
    JMP LD548                   ; D573
LD576:
    RTS                         ; D576
LD577:
    .byte $00
LD578:
    .byte $00
LD579:
    .byte $00
LD57A:
    .byte $00
LD57B:
    .byte $00
LD57C:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; D57D
    CLD                         ; D57F
    SEI                         ; D580
    LDX #$FF                    ; D581
    TXS                         ; D583
    LDA #$00                    ; D584
    STA PPUCTRL                 ; D586
    STA PPUMASK                 ; D589
    STA PPUSCROLL               ; D58C
    STA PPUSCROLL               ; D58F
    STA VT_TIMER_IRQOFF         ; D592
    LDA #$00                    ; D595
    STA SND_CHN                 ; D597
    LDA #$C0                    ; D59A
    STA JOY2                    ; D59C
LD59F:
    LDA PPUSTATUS               ; D59F
    BMI LD59F                   ; D5A2
LD5A4:
    LDA PPUSTATUS               ; D5A4
    BPL LD5A4                   ; D5A7
    LDA #$3F                    ; D5A9
    STA PPUADDR                 ; D5AB
    LDA #$00                    ; D5AE
    STA PPUADDR                 ; D5B0
    LDX #$00                    ; D5B3
LD5B5:
    LDA #$0E                    ; D5B5
    STA PPUDATA                 ; D5B7
    INX                         ; D5BA
    BNE LD5B5                   ; D5BB
    TYA                         ; D5BD
    PHA                         ; D5BE
    LDA LD577,Y                 ; D5BF
    PHA                         ; D5C2
    LDA LD578,Y                 ; D5C3
    PHA                         ; D5C6
    LDA LD579,Y                 ; D5C7
    PHA                         ; D5CA
    LDA LD57A,Y                 ; D5CB
    PHA                         ; D5CE
    LDA LD57B,Y                 ; D5CF
    PHA                         ; D5D2
    LDA LD57C,Y                 ; D5D3
    PHA                         ; D5D6
    LDX #$00                    ; D5D7
LD5D9:
    LDA LD5EB,X                 ; D5D9
    STA MapRowStrip,X           ; D5DC
    INX                         ; D5DF
    TXA                         ; D5E0
    CLC                         ; D5E1
    ADC #$EB                    ; D5E2
    CMP #$17                    ; D5E4
    BNE LD5D9                   ; D5E6
    JMP MapRowStrip             ; D5E8
LD5EB:
    .incbin "baserom.bin", $3BD5EB, $0A15   ; 0% read by CPU
