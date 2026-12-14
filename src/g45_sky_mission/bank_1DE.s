; Sky Mission -- bank $1DE, file $3BC000-$3BDFFF, CPU $C000-$DFFF
; code 5233 bytes, CPU data 311, graphics 0, untouched 3740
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
    LDA $0698                   ; C126
    CMP #$01                    ; C129
    BEQ RunGame                 ; C12B
    LDA $0698                   ; C12D
    CMP #$02                    ; C130
    BEQ LC123                   ; C132
    JMP RunGame                 ; C134
    .byte $60
InitGameVariables:
; clears $0600-$0604, $0620-$062A, $0681; E counter $0680 = $32; ClearTable0D74, SetSprites8x16
    LDA #$00                    ; C138
    STA $0600                   ; C13A
    STA $0601                   ; C13D
    STA $0602                   ; C140
    STA $0604                   ; C143
    STA $0622                   ; C146
    STA $0620                   ; C149
    STA $0621                   ; C14C
    STA $0628                   ; C14F
    STA $062A                   ; C152
    LDA #$01                    ; C155
    STA $0606                   ; C157
    LDA #$00                    ; C15A
    STA $0681                   ; C15C
    LDA #$32                    ; C15F
    STA $0680                   ; C161
    LDA #$05                    ; C164
    STA AddrA000Bank            ; C166
    JSR MapRomA000              ; C168
    JSR ClearTable0D74          ; C16B
    JSR SetSprites8x16          ; C16E
    RTS                         ; C171
RunTitleScreen:
; LoadStageNumber 1, sprite CHR banks, palettes, then one frame per pass (CountFrames, sprites, palette swap) until a button is pressed; ScreenOff
    LDA #$00                    ; C172
    STA $5D                     ; C174
    STA $5E                     ; C176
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
    STA $B7                     ; C195
    JSR SetSpriteChrBanks       ; C197
    LDA #$CD                    ; C19A
    STA $04                     ; C19C
    LDA #$88                    ; C19E
    STA $05                     ; C1A0
    JSR LoadPaletteBlocks       ; C1A2
    JSR ScreenOn                ; C1A5
LC1A8:
    JSR JmpClrACTFun            ; C1A8
    JSR JmpReadPadsTwice        ; C1AB
    JSR CountFrames             ; C1AE
    LDA $0600                   ; C1B1
    AND #$03                    ; C1B4
    CMP #$00                    ; C1B6
    BNE LC1BE                   ; C1B8
    CLC                         ; C1BA
    INC $0628                   ; C1BB
LC1BE:
    LDA $0601                   ; C1BE
    AND #$04                    ; C1C1
    LSR A                       ; C1C3
    LSR A                       ; C1C4
    CMP #$00                    ; C1C5
    BNE LC1E2                   ; C1C7
    LDA $0628                   ; C1C9
    AND #$04                    ; C1CC
    LSR A                       ; C1CE
    LSR A                       ; C1CF
    CLC                         ; C1D0
    ADC #$06                    ; C1D1
    TAX                         ; C1D3
    LDA B1DD_B257,X             ; C1D4
    LDX $0628                   ; C1D7
    LDY #$C8                    ; C1DA
    JSR DrawSpriteAt            ; C1DC
    JMP LC1FC                   ; C1DF
LC1E2:
    LDA $0628                   ; C1E2
    AND #$04                    ; C1E5
    LSR A                       ; C1E7
    LSR A                       ; C1E8
    CLC                         ; C1E9
    ADC #$04                    ; C1EA
    TAY                         ; C1EC
    LDA #$FF                    ; C1ED
    SEC                         ; C1EF
    SBC $0628                   ; C1F0
    TAX                         ; C1F3
    LDA B1DD_B257,Y             ; C1F4
    LDY #$C8                    ; C1F7
    JSR DrawSpriteAt            ; C1F9
LC1FC:
    LDA $0628                   ; C1FC
    CLC                         ; C1FF
    ADC #$14                    ; C200
    TAX                         ; C202
    LDA $0628                   ; C203
    AND #$04                    ; C206
    LSR A                       ; C208
    LSR A                       ; C209
    TAY                         ; C20A
    LDA B1DD_B273,Y             ; C20B
    LDY #$C2                    ; C20E
    JSR DrawSpriteAt            ; C210
    LDA $0600                   ; C213
    AND #$1F                    ; C216
    CMP #$00                    ; C218
    BNE LC22E                   ; C21A
    LDA $0401                   ; C21C
    STA $060C                   ; C21F
    LDA $0402                   ; C222
    STA $0401                   ; C225
    LDA $060C                   ; C228
    STA $0402                   ; C22B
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
    STA $5D                     ; C243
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
    STA $B7                     ; C262
    JSR SetSpriteChrBanks       ; C264
    LDA #$CD                    ; C267
    STA $04                     ; C269
    LDA #$88                    ; C26B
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
    STA $0636                   ; C292
    STA $0638                   ; C295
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
    LDA $0698                   ; C2BF
    BEQ LC2C5                   ; C2C2
    RTS                         ; C2C4
LC2C5:
    LDA PadPressed              ; C2C5
    AND #$08                    ; C2C7
    BEQ LC2D0                   ; C2C9
    LDA #$00                    ; C2CB
    STA $061C                   ; C2CD
LC2D0:
    LDA PadHeld                 ; C2D0
    AND #$08                    ; C2D2
    BEQ LC2DE                   ; C2D4
    LDA #$00                    ; C2D6
    STA $061C                   ; C2D8
    JMP LC383                   ; C2DB
LC2DE:
    LDA PadPressed              ; C2DE
    AND #$04                    ; C2E0
    BEQ LC2E9                   ; C2E2
    LDA #$01                    ; C2E4
    STA $061C                   ; C2E6
LC2E9:
    LDA PadHeld                 ; C2E9
    AND #$04                    ; C2EB
    BEQ LC2F7                   ; C2ED
    LDA #$01                    ; C2EF
    STA $061C                   ; C2F1
    JMP LC383                   ; C2F4
LC2F7:
    LDA PadPressed              ; C2F7
    AND #$02                    ; C2F9
    BEQ LC302                   ; C2FB
    LDA #$02                    ; C2FD
    STA $061C                   ; C2FF
LC302:
    LDA PadPressed              ; C302
    AND #$01                    ; C304
    BEQ LC30D                   ; C306
    LDA #$03                    ; C308
    STA $061C                   ; C30A
LC30D:
    LDA PadHeld                 ; C30D
    AND #$02                    ; C30F
    BEQ LC348                   ; C311
    LDA #$02                    ; C313
    STA $061C                   ; C315
    LDA $0636                   ; C318
    CMP #$02                    ; C31B
    BEQ LC326                   ; C31D
    LDA $060A                   ; C31F
    CMP #$B0                    ; C322
    BCC LC383                   ; C324
LC326:
    LDA $0638                   ; C326
    CMP #$01                    ; C329
    BNE LC334                   ; C32B
    CLC                         ; C32D
    INC $0608                   ; C32E
    JMP LC383                   ; C331
LC334:
    LDA $062A                   ; C334
    CMP #$03                    ; C337
    BCS LC383                   ; C339
    LDA $0600                   ; C33B
    AND #$03                    ; C33E
    CMP #$00                    ; C340
    BNE LC383                   ; C342
    CLC                         ; C344
    DEC $0608                   ; C345
LC348:
    LDA PadHeld                 ; C348
    AND #$01                    ; C34A
    BEQ LC383                   ; C34C
    LDA #$03                    ; C34E
    STA $061C                   ; C350
    LDA $0636                   ; C353
    CMP #$02                    ; C356
    BEQ LC361                   ; C358
    LDA $060A                   ; C35A
    CMP #$B0                    ; C35D
    BCC LC383                   ; C35F
LC361:
    LDA $0638                   ; C361
    CMP #$02                    ; C364
    BNE LC36F                   ; C366
    CLC                         ; C368
    DEC $0608                   ; C369
    JMP LC383                   ; C36C
LC36F:
    LDA $062A                   ; C36F
    CMP #$03                    ; C372
    BCS LC383                   ; C374
    LDA $0600                   ; C376
    AND #$03                    ; C379
    CMP #$00                    ; C37B
    BNE LC383                   ; C37D
    CLC                         ; C37F
    INC $0608                   ; C380
LC383:
    LDA PadPressed              ; C383
    AND #$80                    ; C385
    BEQ LC3D2                   ; C387
    LDA $0682                   ; C389
    CMP #$A0                    ; C38C
    BNE LC3D2                   ; C38E
    LDA #$17                    ; C390
    JSR CountEntriesOfType      ; C392
    CMP #$03                    ; C395
    BCC LC39C                   ; C397
    JMP LC3D2                   ; C399
LC39C:
    LDA $067A                   ; C39C
    CLC                         ; C39F
    ADC #$01                    ; C3A0
    STA $067A                   ; C3A2
    LDA #$03                    ; C3A5
    STA $063A                   ; C3A7
    JSR ApplyShotRecoil         ; C3AA
    LDA #$17                    ; C3AD
    JSR CountEntriesOfType      ; C3AF
    TAX                         ; C3B2
    LDA $061C                   ; C3B3
    STA $0D5E,X                 ; C3B6
    LDA #$00                    ; C3B9
    STA $0D61,X                 ; C3BB
    LDA $060A                   ; C3BE
    SEC                         ; C3C1
    SBC #$07                    ; C3C2
    TAY                         ; C3C4
    LDX $0608                   ; C3C5
    LDA #$17                    ; C3C8
    JSR AppendEntry             ; C3CA
    LDA #$10                    ; C3CD
    STA $05CD                   ; C3CF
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
    LDA $0606                   ; C411
    CMP #$0A                    ; C414
    BCC LC41B                   ; C416
    JMP LC42B                   ; C418
LC41B:
    JSR ScreenOff               ; C41B
    CLC                         ; C41E
    INC $0606                   ; C41F
    JSR EndFrame                ; C422
    LDA #$02                    ; C425
    STA $0698                   ; C427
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
    STA $0698                   ; C448
    RTS                         ; C44B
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
    STA $0698                   ; C479
    RTS                         ; C47C
CheckPlayerContacts:
; FindOverlappingEntry for the player; acts by the type touched ($0E-$16): removes it, adds effects, AddEnergy/AddScore or a pending drain $067A
    LDA #$00                    ; C47D
    LDX #$00                    ; C47F
    JSR FindOverlappingEntry    ; C481
    STA $0604                   ; C484
    STY $065A                   ; C487
    LDA $0604                   ; C48A
    CMP #$0E                    ; C48D
    BNE LC494                   ; C48F
    JMP LC497                   ; C491
LC494:
    JMP LC52C                   ; C494
LC497:
    LDA #$0E                    ; C497
    LDX $0674                   ; C499
    LDY $0676                   ; C49C
    JSR FindEntryOfTypeAt       ; C49F
    JSR RemoveType0EEntry       ; C4A2
    LDA $065A                   ; C4A5
    CMP #$00                    ; C4A8
    BNE LC4EB                   ; C4AA
    LDX $0D9F                   ; C4AC
    LDA #$01                    ; C4AF
    STA $0DA3,X                 ; C4B1
    LDA $0674                   ; C4B4
    STA $0DA7,X                 ; C4B7
    LDA $0676                   ; C4BA
    STA $0DAB,X                 ; C4BD
    CLC                         ; C4C0
    INC $0D9F                   ; C4C1
    LDA #$14                    ; C4C4
    STA $05CD                   ; C4C6
    LDA #$15                    ; C4C9
    JSR CountEntriesOfType      ; C4CB
    TAX                         ; C4CE
    LDA #$01                    ; C4CF
    STA $0D46,X                 ; C4D1
    LDA #$00                    ; C4D4
    STA $0D4C,X                 ; C4D6
    LDX $0674                   ; C4D9
    LDA $0676                   ; C4DC
    CLC                         ; C4DF
    ADC #$18                    ; C4E0
    TAY                         ; C4E2
; data region $3BC4E3-$3BC4EA (code): code reached by the fall-through of the instruction at $C4E2 (bank 1DE) (decoded code) at $C4E3; not decoded by disasm.py; single stray data read at $C4E4 (no reader known; a dummy read); target $AA8E outside view
    .byte $A9,$15,$20,$8E,$AA,$4C,$29,$C5
LC4EB:
    LDA #$0F                    ; C4EB
    JSR CountEntriesOfType      ; C4ED
    STA $060C                   ; C4F0
    TAX                         ; C4F3
    LDA $0676                   ; C4F4
    STA $0D0C,X                 ; C4F7
    LDA #$0E                    ; C4FA
    LDX $0674                   ; C4FC
    LDY $0676                   ; C4FF
    JSR FindEntryOfTypeAt       ; C502
    TAX                         ; C505
    LDA $0D06,X                 ; C506
    LDX $060C                   ; C509
    STA $0D12,X                 ; C50C
    LDX $0674                   ; C50F
    LDY $0676                   ; C512
    LDA #$0F                    ; C515
    JSR AppendEntry             ; C517
    LDA #$3C                    ; C51A
    JSR AddEnergy               ; C51C
    LDA #$13                    ; C51F
    STA $05CD                   ; C521
    LDA #$FA                    ; C524
    JSR AddScore                ; C526
    JMP LC66D                   ; C529
LC52C:
    LDA $0604                   ; C52C
    CMP #$0F                    ; C52F
    BNE LC561                   ; C531
    LDA #$0F                    ; C533
    LDX $0674                   ; C535
    LDY $0676                   ; C538
    JSR FindEntryOfTypeAt       ; C53B
    JSR RemoveType0FEntry       ; C53E
    LDX $0D9F                   ; C541
    LDA #$01                    ; C544
    STA $0DA3,X                 ; C546
    LDA $0674                   ; C549
    STA $0DA7,X                 ; C54C
    LDA $0676                   ; C54F
    STA $0DAB,X                 ; C552
    CLC                         ; C555
    INC $0D9F                   ; C556
    LDA #$14                    ; C559
    STA $05CD                   ; C55B
    JMP LC66D                   ; C55E
LC561:
    LDA $0604                   ; C561
    CMP #$10                    ; C564
    BNE LC585                   ; C566
    LDA $0678                   ; C568
    CMP #$00                    ; C56B
    BNE LC585                   ; C56D
    LDA #$28                    ; C56F
    CLC                         ; C571
    ADC $067A                   ; C572
    STA $067A                   ; C575
    LDA #$3C                    ; C578
    STA $0678                   ; C57A
    LDA #$15                    ; C57D
    STA $05CD                   ; C57F
    JMP LC66D                   ; C582
LC585:
    LDA $0604                   ; C585
    CMP #$12                    ; C588
    BNE LC5A9                   ; C58A
    LDA $0678                   ; C58C
    CMP #$00                    ; C58F
    BNE LC5A9                   ; C591
    LDA #$28                    ; C593
    CLC                         ; C595
    ADC $067A                   ; C596
    STA $067A                   ; C599
    LDA #$3C                    ; C59C
    STA $0678                   ; C59E
    LDA #$15                    ; C5A1
    STA $05CD                   ; C5A3
    JMP LC66D                   ; C5A6
LC5A9:
    LDA $0604                   ; C5A9
    CMP #$13                    ; C5AC
    BNE LC5E0                   ; C5AE
    LDA $0678                   ; C5B0
    CMP #$00                    ; C5B3
    BNE LC5E0                   ; C5B5
    LDA #$13                    ; C5B7
    LDX $0674                   ; C5B9
    LDY $0676                   ; C5BC
    JSR FindEntryOfTypeAt       ; C5BF
    TAX                         ; C5C2
    LDA $0D2D,X                 ; C5C3
    CMP #$01                    ; C5C6
    BEQ LC5E0                   ; C5C8
    LDA #$28                    ; C5CA
    CLC                         ; C5CC
    ADC $067A                   ; C5CD
    STA $067A                   ; C5D0
    LDA #$3C                    ; C5D3
    STA $0678                   ; C5D5
    LDA #$15                    ; C5D8
    STA $05CD                   ; C5DA
    JMP LC66D                   ; C5DD
LC5E0:
    LDA $0604                   ; C5E0
    CMP #$14                    ; C5E3
    BNE LC617                   ; C5E5
    LDA $0678                   ; C5E7
    CMP #$00                    ; C5EA
    BNE LC617                   ; C5EC
    LDA #$14                    ; C5EE
    LDX $0674                   ; C5F0
    LDY $0676                   ; C5F3
    JSR FindEntryOfTypeAt       ; C5F6
    TAX                         ; C5F9
    LDA $0D41,X                 ; C5FA
    CMP #$02                    ; C5FD
    BEQ LC617                   ; C5FF
    LDA #$28                    ; C601
    CLC                         ; C603
    ADC $067A                   ; C604
    STA $067A                   ; C607
    LDA #$3C                    ; C60A
    STA $0678                   ; C60C
    LDA #$15                    ; C60F
    STA $05CD                   ; C611
    JMP LC66D                   ; C614
LC617:
    LDA $0604                   ; C617
    CMP #$15                    ; C61A
    BNE LC63E                   ; C61C
    LDA #$15                    ; C61E
    LDX $0674                   ; C620
    LDY $0676                   ; C623
    JSR FindEntryOfTypeAt       ; C626
    JSR RemoveType15Entry       ; C629
    LDA #$3C                    ; C62C
    JSR AddEnergy               ; C62E
    .byte $A9
; data region $3BC632-$3BC63D (code): code reached by the fall-through of the instruction at $C62E (bank 1DE) (decoded code) at $C631; not decoded by disasm.py; single stray data read at $C631, $C634 (no reader known; a dummy read); target $B152 outside view
    .byte $13,$8D,$CD,$05,$A9,$FA,$20,$52,$B1,$4C,$6D,$C6
LC63E:
    LDA $0604                   ; C63E
    CMP #$16                    ; C641
    BNE LC66D                   ; C643
    LDA #$16                    ; C645
    LDX $0674                   ; C647
    LDY $0676                   ; C64A
    JSR FindEntryOfTypeAt       ; C64D
    JSR RemoveType16Entry       ; C650
    LDA $0678                   ; C653
    CMP #$00                    ; C656
    BNE LC66D                   ; C658
    LDA #$28                    ; C65A
    CLC                         ; C65C
    ADC $067A                   ; C65D
    STA $067A                   ; C660
    LDA #$3C                    ; C663
    STA $0678                   ; C665
    LDA #$15                    ; C668
    STA $05CD                   ; C66A
LC66D:
    RTS                         ; C66D
CheckType11Contacts:
; every 4 frames, FindOverlappingEntry for each type-$11 entry: the player ($18) takes a drain of 40 ($067A), types $0E/$0F are removed; the entry's direction $0D20 flips
    LDA $0600                   ; C66E
    AND #$03                    ; C671
    CMP #$00                    ; C673
    BEQ LC678                   ; C675
    RTS                         ; C677
LC678:
    LDA #$FF                    ; C678
    STA $0648                   ; C67A
    LDA #$11                    ; C67D
    JSR CountEntriesOfType      ; C67F
    CMP #$00                    ; C682
    BNE LC687                   ; C684
    RTS                         ; C686
LC687:
    CLC                         ; C687
    ADC #$01                    ; C688
    STA $064A                   ; C68A
LC68D:
    CLC                         ; C68D
    INC $0648                   ; C68E
    LDA #$11                    ; C691
    LDX $0648                   ; C693
    JSR FindOverlappingEntry    ; C696
    STA $0604                   ; C699
    STY $065A                   ; C69C
    LDA $0604                   ; C69F
    CMP #$18                    ; C6A2
    BNE LC6CE                   ; C6A4
    LDA $0678                   ; C6A6
    CMP #$00                    ; C6A9
    BNE LC6CB                   ; C6AB
    LDA #$28                    ; C6AD
    CLC                         ; C6AF
    ADC $067A                   ; C6B0
    STA $067A                   ; C6B3
    LDA #$15                    ; C6B6
    STA $05CD                   ; C6B8
    LDA #$3C                    ; C6BB
    STA $0678                   ; C6BD
    LDX $0648                   ; C6C0
    LDA $0D20,X                 ; C6C3
    EOR #$01                    ; C6C6
    STA $0D20,X                 ; C6C8
LC6CB:
    JMP LC76C                   ; C6CB
LC6CE:
    LDA $0604                   ; C6CE
    CMP #$0E                    ; C6D1
    BNE LC734                   ; C6D3
    LDX $0648                   ; C6D5
    LDA $0D20,X                 ; C6D8
    EOR #$01                    ; C6DB
    STA $0D20,X                 ; C6DD
    LDA $065A                   ; C6E0
    CMP #$00                    ; C6E3
    BNE LC731                   ; C6E5
    LDA #$0E                    ; C6E7
    LDX $0674                   ; C6E9
    LDY $0676                   ; C6EC
    JSR FindEntryOfTypeAt       ; C6EF
    JSR RemoveType0EEntry       ; C6F2
    LDX $0D9F                   ; C6F5
    LDA #$01                    ; C6F8
    STA $0DA3,X                 ; C6FA
    LDA $0674                   ; C6FD
    STA $0DA7,X                 ; C700
    LDA $0676                   ; C703
    STA $0DAB,X                 ; C706
    CLC                         ; C709
    INC $0D9F                   ; C70A
    LDA #$14                    ; C70D
    STA $05CD                   ; C70F
    LDA #$15                    ; C712
    JSR CountEntriesOfType      ; C714
    TAX                         ; C717
    LDA #$01                    ; C718
    STA $0D46,X                 ; C71A
    LDA #$00                    ; C71D
    STA $0D4C,X                 ; C71F
    LDX $0674                   ; C722
    LDA $0676                   ; C725
    CLC                         ; C728
    ADC #$18                    ; C729
    TAY                         ; C72B
    LDA #$15                    ; C72C
    JSR AppendEntry             ; C72E
LC731:
    JMP LC76C                   ; C731
LC734:
    LDA $0604                   ; C734
    CMP #$0F                    ; C737
    BNE LC76C                   ; C739
    LDX $0648                   ; C73B
    LDA $0D20,X                 ; C73E
    EOR #$01                    ; C741
    STA $0D20,X                 ; C743
    LDA #$0F                    ; C746
    LDX $0674                   ; C748
    LDY $0676                   ; C74B
    JSR FindEntryOfTypeAt       ; C74E
    JSR RemoveType0FEntry       ; C751
    LDX $0D9F                   ; C754
    LDA #$01                    ; C757
    STA $0DA3,X                 ; C759
    LDA $0674                   ; C75C
    STA $0DA7,X                 ; C75F
    LDA $0676                   ; C762
    STA $0DAB,X                 ; C765
    CLC                         ; C768
    INC $0D9F                   ; C769
LC76C:
    LDA $0648                   ; C76C
    CMP $064A                   ; C76F
    BCS LC777                   ; C772
    JMP LC68D                   ; C774
LC777:
    RTS                         ; C777
CheckShotHits:
; FindOverlappingEntry for each shot (type $17): acts by the type hit (blocks 4/7 count down $0D64/$0D6C, $0E-$16 removed or changed, sounds, AddScore)
    LDA #$FF                    ; C778
    STA $0648                   ; C77A
    LDA #$17                    ; C77D
    JSR CountEntriesOfType      ; C77F
    CMP #$00                    ; C782
    BNE LC787                   ; C784
    RTS                         ; C786
LC787:
    CLC                         ; C787
    ADC #$01                    ; C788
    STA $064A                   ; C78A
CheckShotHitsLoop:
; CheckShotHits: next shot $0648, FindOverlappingEntry type $17
    CLC                         ; C78D
    INC $0648                   ; C78E
    LDA #$17                    ; C791
    LDX $0648                   ; C793
    JSR FindOverlappingEntry    ; C796
    STA $0604                   ; C799
    STY $065A                   ; C79C
    LDA $0604                   ; C79F
    CMP #$00                    ; C7A2
    BNE LC7A9                   ; C7A4
    JMP CheckShotHitsNext       ; C7A6
LC7A9:
    LDA $0604                   ; C7A9
    CMP #$04                    ; C7AC
    BNE LC7B3                   ; C7AE
    JMP LC7B6                   ; C7B0
LC7B3:
    JMP LC86D                   ; C7B3
LC7B6:
    LDA #$04                    ; C7B6
    LDX $0674                   ; C7B8
    LDY $0676                   ; C7BB
    JSR FindEntryOfTypeAt       ; C7BE
    STA $060E                   ; C7C1
    TAX                         ; C7C4
    LDA $0D64,X                 ; C7C5
    CMP #$00                    ; C7C8
    BNE LC7CF                   ; C7CA
    JMP CheckShotHitsNext       ; C7CC
LC7CF:
    LDA #$16                    ; C7CF
    STA $05CD                   ; C7D1
    LDX $060E                   ; C7D4
    LDA $0D64,X                 ; C7D7
    SEC                         ; C7DA
    SBC #$01                    ; C7DB
    STA $0D64,X                 ; C7DD
    STA $060C                   ; C7E0
    CMP #$00                    ; C7E3
    BNE LC810                   ; C7E5
    LDA #$18                    ; C7E7
    STA $04                     ; C7E9
    LDA #$07                    ; C7EB
    STA $05                     ; C7ED
    LDX $0674                   ; C7EF
    LDY $0676                   ; C7F2
    JSR PixelToScreenOffset     ; C7F5
    STA $02                     ; C7F8
    STX $03                     ; C7FA
    LDA #$02                    ; C7FC
    STA $06                     ; C7FE
    STA $07                     ; C800
    JSR QueueScreenBlockBoth    ; C802
    LDA #$04                    ; C805
    LDX $060E                   ; C807
    JSR RemoveNthEntryOfType    ; C80A
    JMP LC860                   ; C80D
LC810:
    LDA $060C                   ; C810
    CMP #$14                    ; C813
    BCC LC81A                   ; C815
    JMP LC860                   ; C817
LC81A:
    LDA $060C                   ; C81A
    CMP #$0A                    ; C81D
    BCC LC842                   ; C81F
    LDA #$08                    ; C821
    STA $04                     ; C823
    LDA #$07                    ; C825
    STA $05                     ; C827
    LDX $0674                   ; C829
    LDY $0676                   ; C82C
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
    LDX $0674                   ; C84A
    LDY $0676                   ; C84D
    JSR PixelToScreenOffset     ; C850
    STA $02                     ; C853
    STX $03                     ; C855
    LDA #$02                    ; C857
    STA $06                     ; C859
    STA $07                     ; C85B
    JSR QueueScreenBlockBoth    ; C85D
LC860:
    LDA $0648                   ; C860
    JSR RemoveShotEntry         ; C863
    CLC                         ; C866
    DEC $0648                   ; C867
    JMP CheckShotHitsNext       ; C86A
LC86D:
    LDA $0604                   ; C86D
    CMP #$07                    ; C870
    BNE LC877                   ; C872
    JMP LC87A                   ; C874
LC877:
    JMP LC931                   ; C877
LC87A:
    LDA #$07                    ; C87A
    LDX $0674                   ; C87C
    LDY $0676                   ; C87F
    JSR FindEntryOfTypeAt       ; C882
    STA $060E                   ; C885
    TAX                         ; C888
    LDA $0D6C,X                 ; C889
    CMP #$00                    ; C88C
    BNE LC893                   ; C88E
    JMP CheckShotHitsNext       ; C890
LC893:
    LDA #$16                    ; C893
    STA $05CD                   ; C895
    LDX $060E                   ; C898
    LDA $0D6C,X                 ; C89B
    SEC                         ; C89E
    SBC #$01                    ; C89F
    STA $0D6C,X                 ; C8A1
    STA $060C                   ; C8A4
    CMP #$00                    ; C8A7
    BNE LC8D4                   ; C8A9
    LDA #$18                    ; C8AB
    STA $04                     ; C8AD
    LDA #$07                    ; C8AF
    STA $05                     ; C8B1
    LDX $0674                   ; C8B3
    LDY $0676                   ; C8B6
    JSR PixelToScreenOffset     ; C8B9
    STA $02                     ; C8BC
    STX $03                     ; C8BE
    LDA #$02                    ; C8C0
    STA $06                     ; C8C2
    STA $07                     ; C8C4
    JSR QueueScreenBlockBoth    ; C8C6
    LDA #$07                    ; C8C9
    LDX $060E                   ; C8CB
    JSR RemoveNthEntryOfType    ; C8CE
    JMP LC924                   ; C8D1
LC8D4:
    LDA $060C                   ; C8D4
    CMP #$14                    ; C8D7
    BCC LC8DE                   ; C8D9
    JMP LC924                   ; C8DB
LC8DE:
    LDA $060C                   ; C8DE
    CMP #$0A                    ; C8E1
    BCC LC906                   ; C8E3
    LDA #$0E                    ; C8E5
    STA $04                     ; C8E7
    LDA #$07                    ; C8E9
    STA $05                     ; C8EB
    LDX $0674                   ; C8ED
    LDY $0676                   ; C8F0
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
    LDX $0674                   ; C90E
    LDY $0676                   ; C911
    JSR PixelToScreenOffset     ; C914
    STA $02                     ; C917
    STX $03                     ; C919
    LDA #$02                    ; C91B
    STA $06                     ; C91D
    STA $07                     ; C91F
    JSR QueueScreenBlockBoth    ; C921
LC924:
    LDA $0648                   ; C924
    JSR RemoveShotEntry         ; C927
    CLC                         ; C92A
    DEC $0648                   ; C92B
    JMP CheckShotHitsNext       ; C92E
LC931:
    LDA $0604                   ; C931
    CMP #$0D                    ; C934
    BCS LC94A                   ; C936
    LDA #$12                    ; C938
    STA $05CD                   ; C93A
    LDA $0648                   ; C93D
    JSR RemoveShotEntry         ; C940
    CLC                         ; C943
    DEC $0648                   ; C944
    JMP CheckShotHitsNext       ; C947
LC94A:
    LDA $0604                   ; C94A
    CMP #$0E                    ; C94D
    BNE LC954                   ; C94F
    JMP LC957                   ; C951
LC954:
    JMP LCA06                   ; C954
LC957:
    LDA #$0E                    ; C957
    LDX $0674                   ; C959
    LDY $0676                   ; C95C
    JSR FindEntryOfTypeAt       ; C95F
    JSR RemoveType0EEntry       ; C962
    LDA $0648                   ; C965
    JSR RemoveShotEntry         ; C968
    LDA $065A                   ; C96B
    CMP #$00                    ; C96E
    BNE LC9B1                   ; C970
    LDX $0D9F                   ; C972
    LDA #$01                    ; C975
    STA $0DA3,X                 ; C977
    LDA $0674                   ; C97A
    STA $0DA7,X                 ; C97D
    LDA $0676                   ; C980
    STA $0DAB,X                 ; C983
    CLC                         ; C986
    INC $0D9F                   ; C987
    LDA #$14                    ; C98A
    STA $05CD                   ; C98C
    LDA #$15                    ; C98F
    JSR CountEntriesOfType      ; C991
    TAX                         ; C994
    LDA #$01                    ; C995
    STA $0D46,X                 ; C997
    LDA #$00                    ; C99A
    STA $0D4C,X                 ; C99C
    LDX $0674                   ; C99F
    LDA $0676                   ; C9A2
    CLC                         ; C9A5
    ADC #$18                    ; C9A6
    TAY                         ; C9A8
    LDA #$15                    ; C9A9
    JSR AppendEntry             ; C9AB
    JMP LC9FF                   ; C9AE
LC9B1:
    LDA #$0F                    ; C9B1
    JSR CountEntriesOfType      ; C9B3
    STA $060C                   ; C9B6
    TAX                         ; C9B9
    LDA $0676                   ; C9BA
    STA $0D0C,X                 ; C9BD
    LDA #$0E                    ; C9C0
    LDX $0674                   ; C9C2
    LDY $0676                   ; C9C5
    JSR FindEntryOfTypeAt       ; C9C8
    TAX                         ; C9CB
    LDA $0D06,X                 ; C9CC
    LDX $060C                   ; C9CF
    STA $0D12,X                 ; C9D2
    LDX $0674                   ; C9D5
    LDY $0676                   ; C9D8
    LDA #$0F                    ; C9DB
    JSR AppendEntry             ; C9DD
    LDX $0D9F                   ; C9E0
    LDA #$06                    ; C9E3
    STA $0D81,X                 ; C9E5
    LDA $0674                   ; C9E8
    STA $0D8B,X                 ; C9EB
    LDA $0676                   ; C9EE
    CLC                         ; C9F1
    ADC #$18                    ; C9F2
    STA $0D95,X                 ; C9F4
    INC $0D80                   ; C9F7
    LDA #$11                    ; C9FA
    STA $05CD                   ; C9FC
LC9FF:
    CLC                         ; C9FF
    DEC $0648                   ; CA00
    JMP CheckShotHitsNext       ; CA03
LCA06:
    LDA $0604                   ; CA06
    CMP #$0F                    ; CA09
    BNE LCA45                   ; CA0B
    LDA $0648                   ; CA0D
    JSR RemoveShotEntry         ; CA10
    LDA #$0F                    ; CA13
    LDX $0674                   ; CA15
    LDY $0676                   ; CA18
    JSR FindEntryOfTypeAt       ; CA1B
    JSR RemoveType0FEntry       ; CA1E
    LDX $0D9F                   ; CA21
    LDA #$01                    ; CA24
    STA $0DA3,X                 ; CA26
    LDA $0674                   ; CA29
    STA $0DA7,X                 ; CA2C
    LDA $0676                   ; CA2F
    STA $0DAB,X                 ; CA32
    CLC                         ; CA35
    INC $0D9F                   ; CA36
    LDA #$14                    ; CA39
    STA $05CD                   ; CA3B
    CLC                         ; CA3E
    DEC $0648                   ; CA3F
    JMP CheckShotHitsNext       ; CA42
LCA45:
    LDA $0604                   ; CA45
    CMP #$10                    ; CA48
    BNE LCA74                   ; CA4A
    LDA #$12                    ; CA4C
    STA $05CD                   ; CA4E
    LDA $0648                   ; CA51
    JSR RemoveShotEntry         ; CA54
    LDA #$10                    ; CA57
    LDX $0674                   ; CA59
    LDY $0676                   ; CA5C
    JSR FindEntryOfTypeAt       ; CA5F
    TAX                         ; CA62
    LDA #$78                    ; CA63
    STA $0D1E,X                 ; CA65
    LDA #$02                    ; CA68
    STA $0D1A,X                 ; CA6A
    CLC                         ; CA6D
    DEC $0648                   ; CA6E
    JMP CheckShotHitsNext       ; CA71
LCA74:
    LDA $0604                   ; CA74
    CMP #$11                    ; CA77
    BNE LCA8D                   ; CA79
    LDA #$12                    ; CA7B
    STA $05CD                   ; CA7D
    LDA $0648                   ; CA80
    JSR RemoveShotEntry         ; CA83
    CLC                         ; CA86
    DEC $0648                   ; CA87
    JMP CheckShotHitsNext       ; CA8A
LCA8D:
    LDA $0604                   ; CA8D
    CMP #$12                    ; CA90
    BNE LCAA6                   ; CA92
    LDA #$12                    ; CA94
    STA $05CD                   ; CA96
    LDA $0648                   ; CA99
    JSR RemoveShotEntry         ; CA9C
    CLC                         ; CA9F
    DEC $0648                   ; CAA0
    JMP CheckShotHitsNext       ; CAA3
LCAA6:
    LDA $0604                   ; CAA6
    CMP #$13                    ; CAA9
    BNE LCAFC                   ; CAAB
    LDA #$13                    ; CAAD
    LDX $0674                   ; CAAF
    LDY $0676                   ; CAB2
    JSR FindEntryOfTypeAt       ; CAB5
    TAX                         ; CAB8
    LDA $0D2D,X                 ; CAB9
    CMP #$00                    ; CABC
    BEQ LCAC3                   ; CABE
    JMP CheckShotHitsNext       ; CAC0
LCAC3:
    LDA #$F0                    ; CAC3
    STA $0D32,X                 ; CAC5
    LDA #$01                    ; CAC8
    STA $0D2D,X                 ; CACA
    LDX $0D80                   ; CACD
    LDA #$06                    ; CAD0
    STA $0D81,X                 ; CAD2
    LDA $0674                   ; CAD5
    STA $0D8B,X                 ; CAD8
    LDA $0676                   ; CADB
    STA $0D95,X                 ; CADE
    CLC                         ; CAE1
    INC $0D80                   ; CAE2
    LDA $0648                   ; CAE5
    JSR RemoveShotEntry         ; CAE8
    LDA #$16                    ; CAEB
    STA $05CD                   ; CAED
    LDA #$64                    ; CAF0
    JSR AddScore                ; CAF2
    CLC                         ; CAF5
    DEC $0648                   ; CAF6
    JMP CheckShotHitsNext       ; CAF9
LCAFC:
    LDA $0604                   ; CAFC
    CMP #$14                    ; CAFF
    BNE LCB52                   ; CB01
    LDA #$14                    ; CB03
    LDX $0674                   ; CB05
    .byte $AC
; data region $3BCB09-$3BCB44 (code): code reached by the fall-through of the instruction at $CB05 (bank 1DE) (decoded code) at $CB08; not decoded by disasm.py; single stray data read at $CB08 (no reader known; a dummy read); target $A1BC outside view; target $B152 outside view
    .byte $76,$06,$20,$BC,$A1,$AA,$BD,$41,$0D,$C9,$02,$D0,$03,$4C,$4F,$CB
    .byte $A9,$02,$9D,$41,$0D,$A9,$F0,$9D,$3C,$0D,$AE,$80,$0D,$A9,$06,$9D
    .byte $81,$0D,$AD,$74,$06,$9D,$8B,$0D,$AD,$76,$06,$9D,$95,$0D,$18,$EE
    .byte $80,$0D,$A9,$16,$8D,$CD,$05,$A9,$64,$20,$52,$B1
    LDA $0648                   ; CB45
    JSR RemoveShotEntry         ; CB48
    CLC                         ; CB4B
    DEC $0648                   ; CB4C
    JMP CheckShotHitsNext       ; CB4F
LCB52:
    LDA $0604                   ; CB52
    CMP #$15                    ; CB55
    BNE LCB91                   ; CB57
    LDA #$15                    ; CB59
    LDX $0674                   ; CB5B
    LDY $0676                   ; CB5E
    JSR FindEntryOfTypeAt       ; CB61
    JSR RemoveType15Entry       ; CB64
    LDX $0D80                   ; CB67
    LDA #$06                    ; CB6A
    STA $0D81,X                 ; CB6C
    LDA $0674                   ; CB6F
    STA $0D8B,X                 ; CB72
    LDA $0676                   ; CB75
    STA $0D95,X                 ; CB78
    LDA $0648                   ; CB7B
    JSR RemoveShotEntry         ; CB7E
    CLC                         ; CB81
    INC $0D80                   ; CB82
    LDA #$11                    ; CB85
    STA $05CD                   ; CB87
    CLC                         ; CB8A
    DEC $0648                   ; CB8B
    JMP CheckShotHitsNext       ; CB8E
LCB91:
    LDA $0604                   ; CB91
    CMP #$16                    ; CB94
    BNE CheckShotHitsNext       ; CB96
    LDA #$64                    ; CB98
    JSR AddScore                ; CB9A
    LDA #$16                    ; CB9D
    LDX $0674                   ; CB9F
    LDY $0676                   ; CBA2
    JSR FindEntryOfTypeAt       ; CBA5
    JSR RemoveType16Entry       ; CBA8
    LDX $0D80                   ; CBAB
    LDA #$01                    ; CBAE
    STA $0D81,X                 ; CBB0
    LDA $0674                   ; CBB3
    STA $0D8B,X                 ; CBB6
    LDA $0676                   ; CBB9
    STA $0D95,X                 ; CBBC
    CLC                         ; CBBF
    INC $0D80                   ; CBC0
    LDA #$12                    ; CBC3
    STA $05CD                   ; CBC5
    LDA $0648                   ; CBC8
    JSR RemoveShotEntry         ; CBCB
    CLC                         ; CBCE
    DEC $0648                   ; CBCF
CheckShotHitsNext:
; CheckShotHits: loops back to CheckShotHitsLoop while $0648 < $064A (shot count + 1)
    LDA $0648                   ; CBD2
    CMP $064A                   ; CBD5
    BCS LCBDD                   ; CBD8
    JMP CheckShotHitsLoop       ; CBDA
LCBDD:
    RTS                         ; CBDD
FindOverlappingEntry:
; A = type, X = n: box of the n-th entry of that type (player for 0) against all other entries; A = type of the first overlap ($18 = player, 0 = none), position in $0674/$0676
    STA $064C                   ; CBDE
    STX $0662                   ; CBE1
    LDA #$00                    ; CBE4
    STA $0658                   ; CBE6
    LDA #$FF                    ; CBE9
    STA $0656                   ; CBEB
    LDA $064C                   ; CBEE
    BNE LCC08                   ; CBF1
    LDA $0608                   ; CBF3
    SEC                         ; CBF6
    SBC #$07                    ; CBF7
    STA $0660                   ; CBF9
    LDA $060A                   ; CBFC
    SEC                         ; CBFF
    SBC #$0F                    ; CC00
    STA $065C                   ; CC02
    JMP LCC38                   ; CC05
LCC08:
    CLC                         ; CC08
    INC $0656                   ; CC09
    LDA $0656                   ; CC0C
    ADC $0656                   ; CC0F
    ADC $0656                   ; CC12
    TAX                         ; CC15
    LDA EVTType,X               ; CC16
    CMP $064C                   ; CC19
    BNE LCC08                   ; CC1C
    LDA $0662                   ; CC1E
    BEQ LCC2A                   ; CC21
    CLC                         ; CC23
    DEC $0662                   ; CC24
    JMP LCC08                   ; CC27
LCC2A:
    INX                         ; CC2A
    LDA EVTType,X               ; CC2B
    STA $0660                   ; CC2E
    INX                         ; CC31
    LDA EVTType,X               ; CC32
    STA $065C                   ; CC35
LCC38:
    LDA $064C                   ; CC38
    CMP #$0E                    ; CC3B
    BCS LCC75                   ; CC3D
    ASL A                       ; CC3F
    TAX                         ; CC40
    INX                         ; CC41
    LDA B1DD_B2A5,X             ; CC42
    CLC                         ; CC45
    ADC $0660                   ; CC46
    STA $0662                   ; CC49
    DEX                         ; CC4C
    LDA B1DD_B2A5,X             ; CC4D
    CLC                         ; CC50
    ADC $0660                   ; CC51
    STA $0660                   ; CC54
    INX                         ; CC57
    LDA B1DD_B2D5,X             ; CC58
    CLC                         ; CC5B
    ADC $065C                   ; CC5C
    STA $065E                   ; CC5F
    DEX                         ; CC62
    LDA B1DD_B2D5,X             ; CC63
    CLC                         ; CC66
    ADC $065C                   ; CC67
    STA $065C                   ; CC6A
    LDA #$FF                    ; CC6D
    STA $0656                   ; CC6F
    JMP LCCB4                   ; CC72
LCC75:
    ASL A                       ; CC75
    TAX                         ; CC76
    INX                         ; CC77
    LDA B1DD_B2A5,X             ; CC78
    CLC                         ; CC7B
    ADC $0660                   ; CC7C
    STA $0662                   ; CC7F
    DEX                         ; CC82
    LDA B1DD_B2A5,X             ; CC83
    STA $0664                   ; CC86
    LDA $0660                   ; CC89
    SEC                         ; CC8C
    SBC $0664                   ; CC8D
    STA $0660                   ; CC90
    INX                         ; CC93
    LDA B1DD_B2D5,X             ; CC94
    CLC                         ; CC97
    ADC $065C                   ; CC98
    STA $065E                   ; CC9B
    DEX                         ; CC9E
    LDA B1DD_B2D5,X             ; CC9F
    STA $0664                   ; CCA2
    LDA $065C                   ; CCA5
    SEC                         ; CCA8
    SBC $0664                   ; CCA9
    STA $065C                   ; CCAC
    LDA #$FF                    ; CCAF
    STA $0656                   ; CCB1
LCCB4:
    CLC                         ; CCB4
    INC $0656                   ; CCB5
    LDA $0656                   ; CCB8
    ADC $0656                   ; CCBB
    ADC $0656                   ; CCBE
    TAX                         ; CCC1
    LDA EVTType,X               ; CCC2
    STA $0650                   ; CCC5
    CMP #$FF                    ; CCC8
    BNE LCCD5                   ; CCCA
    LDA #$00                    ; CCCC
    STA $0658                   ; CCCE
    TAY                         ; CCD1
    JMP LCDFC                   ; CCD2
LCCD5:
    LDA $0650                   ; CCD5
    CMP $064C                   ; CCD8
    BNE LCCE0                   ; CCDB
    JMP LCDF9                   ; CCDD
LCCE0:
    LDA $0650                   ; CCE0
    BNE LCD00                   ; CCE3
    LDA $0608                   ; CCE5
    SEC                         ; CCE8
    SBC #$07                    ; CCE9
    STA $066A                   ; CCEB
    STA $0670                   ; CCEE
    LDA $060A                   ; CCF1
    SEC                         ; CCF4
    SBC #$0F                    ; CCF5
    STA $0666                   ; CCF7
    STA $0672                   ; CCFA
    JMP LCD14                   ; CCFD
LCD00:
    INX                         ; CD00
    LDA EVTType,X               ; CD01
    STA $066A                   ; CD04
    STA $0670                   ; CD07
    INX                         ; CD0A
    LDA EVTType,X               ; CD0B
    STA $0666                   ; CD0E
    STA $0672                   ; CD11
LCD14:
    LDA $0650                   ; CD14
    CMP #$0E                    ; CD17
    BCS LCD4C                   ; CD19
    ASL A                       ; CD1B
    TAX                         ; CD1C
    INX                         ; CD1D
    LDA B1DD_B2A5,X             ; CD1E
    CLC                         ; CD21
    ADC $066A                   ; CD22
    STA $066C                   ; CD25
    DEX                         ; CD28
    LDA B1DD_B2A5,X             ; CD29
    CLC                         ; CD2C
    ADC $066A                   ; CD2D
    STA $066A                   ; CD30
    INX                         ; CD33
    LDA B1DD_B2D5,X             ; CD34
    CLC                         ; CD37
    ADC $0666                   ; CD38
    STA $0668                   ; CD3B
    DEX                         ; CD3E
    LDA B1DD_B2D5,X             ; CD3F
    CLC                         ; CD42
    ADC $0666                   ; CD43
    STA $0666                   ; CD46
    JMP LCD86                   ; CD49
LCD4C:
    ASL A                       ; CD4C
    TAX                         ; CD4D
    INX                         ; CD4E
    LDA B1DD_B2A5,X             ; CD4F
    CLC                         ; CD52
    ADC $066A                   ; CD53
    STA $066C                   ; CD56
    DEX                         ; CD59
    LDA B1DD_B2A5,X             ; CD5A
    STA $0664                   ; CD5D
    LDA $066A                   ; CD60
    SEC                         ; CD63
    SBC $0664                   ; CD64
    STA $066A                   ; CD67
    INX                         ; CD6A
    LDA B1DD_B2D5,X             ; CD6B
    CLC                         ; CD6E
    ADC $0666                   ; CD6F
    STA $0668                   ; CD72
    DEX                         ; CD75
    LDA B1DD_B2D5,X             ; CD76
    STA $0664                   ; CD79
    LDA $0666                   ; CD7C
    SEC                         ; CD7F
    SBC $0664                   ; CD80
    STA $0666                   ; CD83
LCD86:
    LDA $065E                   ; CD86
    SEC                         ; CD89
    SBC $065C                   ; CD8A
    LDA $065E                   ; CD8D
    CMP $0666                   ; CD90
    BCC LCDF9                   ; CD93
    LDA $065C                   ; CD95
    CMP $0668                   ; CD98
    BCS LCDF9                   ; CD9B
    LDA $0662                   ; CD9D
    CMP $066A                   ; CDA0
    BCC LCDF9                   ; CDA3
    LDA $0660                   ; CDA5
    CMP $066C                   ; CDA8
    BCS LCDF9                   ; CDAB
    LDA $0650                   ; CDAD
    CMP #$00                    ; CDB0
    BNE LCDB9                   ; CDB2
    LDA #$18                    ; CDB4
    STA $0650                   ; CDB6
LCDB9:
    LDA $0670                   ; CDB9
    STA $0674                   ; CDBC
    LDA $0672                   ; CDBF
    STA $0676                   ; CDC2
    LDA $0650                   ; CDC5
    STA $0658                   ; CDC8
    CMP #$0E                    ; CDCB
    BNE LCDFC                   ; CDCD
    LDA $065E                   ; CDCF
    SEC                         ; CDD2
    SBC $065C                   ; CDD3
    LSR A                       ; CDD6
    CLC                         ; CDD7
    ADC $065C                   ; CDD8
    STA $066E                   ; CDDB
    LDA $0668                   ; CDDE
    SEC                         ; CDE1
    SBC $0666                   ; CDE2
    LSR A                       ; CDE5
    CLC                         ; CDE6
    ADC $0666                   ; CDE7
    CMP $066E                   ; CDEA
    BCC LCDF4                   ; CDED
    LDY #$00                    ; CDEF
    JMP LCDFC                   ; CDF1
LCDF4:
    LDY #$01                    ; CDF4
    JMP LCDFC                   ; CDF6
LCDF9:
    JMP LCCB4                   ; CDF9
LCDFC:
    LDA $0658                   ; CDFC
    RTS                         ; CDFF
UpdateMovingEntries:
; per entry of type $0E and up: type $0E/$0F bob up and down around a base Y (phase $0D06/$0D12), shots ($17) move 7 pixels by direction $0D5E up to distance $32 and are removed
    LDA #$FF                    ; CE00
    STA $0602                   ; CE02
UpdateMovingEntriesLoop:
; UpdateMovingEntries: next 3-byte entry of the $0800 list; $FF ends it (UpdateMovingEntriesDone)
    CLC                         ; CE05
    INC $0602                   ; CE06
    LDA $0602                   ; CE09
    CLC                         ; CE0C
    ADC $0602                   ; CE0D
    ADC $0602                   ; CE10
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
    STA $0604                   ; CE25
    INX                         ; CE28
    LDA EVTType,X               ; CE29
    STA $0623                   ; CE2C
    INX                         ; CE2F
    LDA EVTType,X               ; CE30
    STA $0625                   ; CE33
    LDA $0604                   ; CE36
    CMP #$0E                    ; CE39
    BNE LCE99                   ; CE3B
    LDX $0D74                   ; CE3D
    LDA $0D06,X                 ; CE40
    CLC                         ; CE43
    ADC #$01                    ; CE44
    STA $0D06,X                 ; CE46
    CMP #$80                    ; CE49
    BCC LCE71                   ; CE4B
    LDX $0D74                   ; CE4D
    LDA $0D06,X                 ; CE50
    STA $060C                   ; CE53
    LDA #$FF                    ; CE56
    SEC                         ; CE58
    SBC $060C                   ; CE59
    LSR A                       ; CE5C
    LSR A                       ; CE5D
    STA $060C                   ; CE5E
    LDX $0D74                   ; CE61
    LDA $0D00,X                 ; CE64
    CLC                         ; CE67
    ADC $060C                   ; CE68
    STA $0625                   ; CE6B
    JMP LCE89                   ; CE6E
LCE71:
    LDX $0D74                   ; CE71
    LDA $0D06,X                 ; CE74
    LSR A                       ; CE77
    LSR A                       ; CE78
    STA $060C                   ; CE79
    LDX $0D74                   ; CE7C
    LDA $0D00,X                 ; CE7F
    CLC                         ; CE82
    ADC $060C                   ; CE83
    STA $0625                   ; CE86
LCE89:
    LDA #$0E                    ; CE89
    LDX #$00                    ; CE8B
    LDY $0625                   ; CE8D
    JSR SetNthEntryPosition     ; CE90
    INC $0D74                   ; CE93
    JMP UpdateMovingEntriesNext ; CE96
LCE99:
    LDA $0604                   ; CE99
    CMP #$0F                    ; CE9C
    BNE LCEFC                   ; CE9E
    LDX $0D75                   ; CEA0
    LDA $0D12,X                 ; CEA3
    CLC                         ; CEA6
    ADC #$01                    ; CEA7
    STA $0D12,X                 ; CEA9
    CMP #$80                    ; CEAC
    BCC LCED4                   ; CEAE
    LDX $0D75                   ; CEB0
    LDA $0D12,X                 ; CEB3
    STA $060C                   ; CEB6
    LDA #$FF                    ; CEB9
    SEC                         ; CEBB
    SBC $060C                   ; CEBC
    LSR A                       ; CEBF
    LSR A                       ; CEC0
    STA $060C                   ; CEC1
    LDX $0D75                   ; CEC4
    LDA $0D0C,X                 ; CEC7
    CLC                         ; CECA
    ADC $060C                   ; CECB
    STA $0625                   ; CECE
    JMP LCEEC                   ; CED1
LCED4:
    LDX $0D75                   ; CED4
    LDA $0D12,X                 ; CED7
    LSR A                       ; CEDA
    LSR A                       ; CEDB
    STA $060C                   ; CEDC
    LDX $0D75                   ; CEDF
    LDA $0D0C,X                 ; CEE2
    CLC                         ; CEE5
    ADC $060C                   ; CEE6
    STA $0625                   ; CEE9
LCEEC:
    LDA #$0F                    ; CEEC
    LDX #$00                    ; CEEE
    LDY $0625                   ; CEF0
    JSR SetNthEntryPosition     ; CEF3
    INC $0D75                   ; CEF6
    JMP UpdateMovingEntriesNext ; CEF9
LCEFC:
    LDA $0604                   ; CEFC
    CMP #$10                    ; CEFF
    BNE LCF06                   ; CF01
    JMP LCF09                   ; CF03
LCF06:
    JMP LD01E                   ; CF06
LCF09:
    LDX $0D76                   ; CF09
    LDA $0D1A,X                 ; CF0C
    CMP #$02                    ; CF0F
    BNE LCF2B                   ; CF11
    LDA $0D1E,X                 ; CF13
    CMP #$00                    ; CF16
    BNE LCF22                   ; CF18
    LDA #$00                    ; CF1A
    STA $0D1A,X                 ; CF1C
    JMP LCF2B                   ; CF1F
LCF22:
    SEC                         ; CF22
    SBC #$01                    ; CF23
    STA $0D1E,X                 ; CF25
    JMP LD00E                   ; CF28
LCF2B:
    LDA $060A                   ; CF2B
    CLC                         ; CF2E
    ADC #$12                    ; CF2F
    CMP #$B0                    ; CF31
    BCC LCF40                   ; CF33
    LDA #$01                    ; CF35
    LDX $0D76                   ; CF37
    STA $0D1A,X                 ; CF3A
    JMP LCF48                   ; CF3D
LCF40:
    LDA #$00                    ; CF40
    LDX $0D76                   ; CF42
    STA $0D1A,X                 ; CF45
LCF48:
    JMP LCF4E                   ; CF48
    .byte $4C,$0E,$D0
LCF4E:
    LDX $0D76                   ; CF4E
    LDA $0D1A,X                 ; CF51
    CMP #$01                    ; CF54
    BEQ LCF5B                   ; CF56
    JMP LCF5E                   ; CF58
LCF5B:
    JMP LCFE2                   ; CF5B
LCF5E:
    LDX $0D76                   ; CF5E
    LDA $0D1C,X                 ; CF61
    CMP #$0A                    ; CF64
    BCC LCF74                   ; CF66
    CMP #$F5                    ; CF68
    BCS LCF74                   ; CF6A
    CMP $0623                   ; CF6C
    BEQ LCF74                   ; CF6F
    JMP LCFAD                   ; CF71
LCF74:
    LDA $0600                   ; CF74
    STA $060C                   ; CF77
    LDX $0D76                   ; CF7A
    ROL $060C,X                 ; CF7D
    CMP #$0A                    ; CF80
    BCS LCF8C                   ; CF82
    LDA #$0A                    ; CF84
    STA $060C                   ; CF86
    JMP LCFA4                   ; CF89
LCF8C:
    LDA $0600                   ; CF8C
    STA $0614                   ; CF8F
    LDX $0D76                   ; CF92
    ROL $0614,X                 ; CF95
    LDA $0614                   ; CF98
    CMP #$F5                    ; CF9B
    BCC LCFA4                   ; CF9D
    LDA #$F5                    ; CF9F
    STA $060C                   ; CFA1
LCFA4:
    LDX $0D76                   ; CFA4
    LDA $060C                   ; CFA7
    STA $0D1C,X                 ; CFAA
LCFAD:
    LDA $0600                   ; CFAD
    AND #$03                    ; CFB0
    CMP #$00                    ; CFB2
    BEQ LCFB9                   ; CFB4
    JMP LD00E                   ; CFB6
LCFB9:
    LDX $0D76                   ; CFB9
    LDA $0D1C,X                 ; CFBC
    CMP $0623                   ; CFBF
    BCC LCFD3                   ; CFC2
    LDA #$00                    ; CFC4
    LDX $0D76                   ; CFC6
    STA $0D18,X                 ; CFC9
    CLC                         ; CFCC
    INC $0623                   ; CFCD
    JMP LD00E                   ; CFD0
LCFD3:
    LDA #$01                    ; CFD3
    LDX $0D76                   ; CFD5
    STA $0D18,X                 ; CFD8
    CLC                         ; CFDB
    DEC $0623                   ; CFDC
    JMP LD00E                   ; CFDF
LCFE2:
    LDA $0608                   ; CFE2
    LDX $0D76                   ; CFE5
    STA $0D1C,X                 ; CFE8
    LDA $0608                   ; CFEB
    CMP $0623                   ; CFEE
    BCC LD002                   ; CFF1
    LDA #$00                    ; CFF3
    LDX $0D76                   ; CFF5
    STA $0D18,X                 ; CFF8
    CLC                         ; CFFB
    INC $0623                   ; CFFC
    JMP LD00E                   ; CFFF
LD002:
    LDA #$01                    ; D002
    LDX $0D76                   ; D004
    STA $0D18,X                 ; D007
    CLC                         ; D00A
    DEC $0623                   ; D00B
LD00E:
    LDA #$10                    ; D00E
    LDX $0623                   ; D010
    LDY #$00                    ; D013
    JSR SetNthEntryPosition     ; D015
    INC $0D76                   ; D018
    JMP UpdateMovingEntriesNext ; D01B
LD01E:
    LDA $0604                   ; D01E
    CMP #$11                    ; D021
    BNE LD076                   ; D023
    LDX $0D77                   ; D025
    LDA $0D20,X                 ; D028
    CMP #$00                    ; D02B
    BEQ LD04C                   ; D02D
    LDA $0600                   ; D02F
    AND #$01                    ; D032
    BEQ LD039                   ; D034
    JMP LD066                   ; D036
LD039:
    LDA $0623                   ; D039
    CMP #$FF                    ; D03C
    BNE LD045                   ; D03E
    LDA #$00                    ; D040
    STA $0623                   ; D042
LD045:
    CLC                         ; D045
    INC $0623                   ; D046
    JMP LD066                   ; D049
LD04C:
    LDA $0600                   ; D04C
    AND #$01                    ; D04F
    BEQ LD056                   ; D051
    JMP LD066                   ; D053
LD056:
    LDA $0623                   ; D056
    CMP #$01                    ; D059
    BNE LD062                   ; D05B
    LDA #$FF                    ; D05D
    STA $0623                   ; D05F
LD062:
    CLC                         ; D062
    DEC $0623                   ; D063
LD066:
    LDA #$11                    ; D066
    LDX $0623                   ; D068
    LDY #$00                    ; D06B
    JSR SetNthEntryPosition     ; D06D
    INC $0D77                   ; D070
    JMP UpdateMovingEntriesNext ; D073
LD076:
    LDA $0604                   ; D076
    CMP #$12                    ; D079
    BNE LD0C3                   ; D07B
    LDA $0623                   ; D07D
    CMP #$11                    ; D080
    BCS LD08F                   ; D082
    LDX $0D78                   ; D084
    LDA #$01                    ; D087
    STA $0D23,X                 ; D089
    JMP LD09E                   ; D08C
LD08F:
    LDA $0623                   ; D08F
    CMP #$F1                    ; D092
    BCC LD09E                   ; D094
    LDX $0D78                   ; D096
    LDA #$00                    ; D099
    STA $0D23,X                 ; D09B
LD09E:
    LDX $0D78                   ; D09E
    LDA $0D23,X                 ; D0A1
    CMP #$00                    ; D0A4
    BEQ LD0AF                   ; D0A6
    CLC                         ; D0A8
    INC $0623                   ; D0A9
    JMP LD0B3                   ; D0AC
LD0AF:
    CLC                         ; D0AF
    DEC $0623                   ; D0B0
LD0B3:
    LDA #$12                    ; D0B3
    LDX $0623                   ; D0B5
    LDY #$00                    ; D0B8
    JSR SetNthEntryPosition     ; D0BA
    INC $0D78                   ; D0BD
    JMP UpdateMovingEntriesNext ; D0C0
LD0C3:
    LDA $0604                   ; D0C3
    CMP #$13                    ; D0C6
    BNE LD0CD                   ; D0C8
    JMP LD0D0                   ; D0CA
LD0CD:
    JMP LD167                   ; D0CD
LD0D0:
    LDX $0D79                   ; D0D0
    LDA $0D2D,X                 ; D0D3
    CMP #$01                    ; D0D6
    BNE LD11E                   ; D0D8
    LDX $0D79                   ; D0DA
    LDA $0D32,X                 ; D0DD
    CMP #$00                    ; D0E0
    BEQ LD0F0                   ; D0E2
    SEC                         ; D0E4
    SBC #$01                    ; D0E5
    STA $0D32,X                 ; D0E7
    INC $0D79                   ; D0EA
    JMP UpdateMovingEntriesNext ; D0ED
LD0F0:
    LDA #$00                    ; D0F0
    STA $0D2D,X                 ; D0F2
    LDA $0600                   ; D0F5
    AND #$01                    ; D0F8
    CMP #$00                    ; D0FA
    BEQ LD10E                   ; D0FC
    LDX $0D79                   ; D0FE
    LDA #$01                    ; D101
    STA $0623                   ; D103
    LDA #$01                    ; D106
    STA $0D28,X                 ; D108
    JMP LD157                   ; D10B
LD10E:
    LDX $0D79                   ; D10E
    LDA #$FE                    ; D111
    STA $0623                   ; D113
    LDA #$00                    ; D116
    STA $0D28,X                 ; D118
    JMP LD157                   ; D11B
LD11E:
    LDA $0600                   ; D11E
    AND #$01                    ; D121
    CMP #$00                    ; D123
    BEQ LD12A                   ; D125
    JMP LD157                   ; D127
LD12A:
    LDX $0D79                   ; D12A
    LDA $0D28,X                 ; D12D
    CMP #$00                    ; D130
    BNE LD147                   ; D132
    LDA $0623                   ; D134
    CMP #$01                    ; D137
    BNE LD140                   ; D139
    LDA #$FE                    ; D13B
    STA $0623                   ; D13D
LD140:
    CLC                         ; D140
    DEC $0623                   ; D141
    JMP LD157                   ; D144
LD147:
    LDA $0623                   ; D147
    CMP #$FF                    ; D14A
    BNE LD153                   ; D14C
    LDA #$01                    ; D14E
    STA $0623                   ; D150
LD153:
    CLC                         ; D153
    INC $0623                   ; D154
LD157:
    LDA #$13                    ; D157
    LDX $0623                   ; D159
    LDY #$00                    ; D15C
    JSR SetNthEntryPosition     ; D15E
    INC $0D79                   ; D161
    JMP UpdateMovingEntriesNext ; D164
LD167:
    LDA $0604                   ; D167
    CMP #$14                    ; D16A
    BNE LD171                   ; D16C
    JMP LD174                   ; D16E
LD171:
    JMP LD284                   ; D171
LD174:
    LDX $0D7A                   ; D174
    LDA $0D41,X                 ; D177
    CMP #$02                    ; D17A
    BNE LD1BE                   ; D17C
    LDA $0D3C,X                 ; D17E
    CMP #$00                    ; D181
    BEQ LD18E                   ; D183
    SEC                         ; D185
    SBC #$01                    ; D186
    STA $0D3C,X                 ; D188
    JMP LD274                   ; D18B
LD18E:
    LDA #$00                    ; D18E
    STA $0D41,X                 ; D190
    LDA $0600                   ; D193
    AND #$01                    ; D196
    CMP #$00                    ; D198
    BNE LD1AD                   ; D19A
    LDA #$FE                    ; D19C
    STA $0623                   ; D19E
    LDA $0600                   ; D1A1
    AND #$02                    ; D1A4
    LSR A                       ; D1A6
    STA $0D37,X                 ; D1A7
    JMP LD274                   ; D1AA
LD1AD:
    LDA #$01                    ; D1AD
    STA $0623                   ; D1AF
    LDA $0600                   ; D1B2
    AND #$02                    ; D1B5
    LSR A                       ; D1B7
    STA $0D37,X                 ; D1B8
    JMP LD274                   ; D1BB
LD1BE:
    LDA $0D7A                   ; D1BE
    ASL A                       ; D1C1
    ASL A                       ; D1C2
    ASL A                       ; D1C3
    CLC                         ; D1C4
    ADC $0600                   ; D1C5
    AND #$3F                    ; D1C8
    CMP #$00                    ; D1CA
    BNE LD1DB                   ; D1CC
    LDX $0D7A                   ; D1CE
    LDA #$01                    ; D1D1
    STA $0D41,X                 ; D1D3
    LDA #$0A                    ; D1D6
    STA $0D3C,X                 ; D1D8
LD1DB:
    LDX $0D7A                   ; D1DB
    LDA $0D41,X                 ; D1DE
    CMP #$00                    ; D1E1
    BEQ LD23B                   ; D1E3
    CMP #$01                    ; D1E5
    BNE LD238                   ; D1E7
    LDX $0D7A                   ; D1E9
    LDA $0D3C,X                 ; D1EC
    CMP #$00                    ; D1EF
    BNE LD229                   ; D1F1
    LDA #$00                    ; D1F3
    STA $0D41,X                 ; D1F5
    LDA #$16                    ; D1F8
    JSR CountEntriesOfType      ; D1FA
    STA $061A                   ; D1FD
    CMP #$06                    ; D200
    BCS LD226                   ; D202
    LDX $0D7A                   ; D204
    LDA $0D37,X                 ; D207
    EOR #$01                    ; D20A
    LDX $061A                   ; D20C
    STA $0D52,X                 ; D20F
    LDA #$50                    ; D212
    STA $0D58,X                 ; D214
    LDA $0625                   ; D217
    CLC                         ; D21A
    ADC #$05                    ; D21B
    TAY                         ; D21D
    LDX $0623                   ; D21E
    LDA #$16                    ; D221
    JSR AppendEntry             ; D223
LD226:
    JMP LD274                   ; D226
LD229:
    LDX $0D7A                   ; D229
    LDA $0D3C,X                 ; D22C
    SEC                         ; D22F
    SBC #$01                    ; D230
    STA $0D3C,X                 ; D232
    JMP LD274                   ; D235
LD238:
    JMP LD274                   ; D238
LD23B:
    LDA $0600                   ; D23B
    AND #$01                    ; D23E
    CMP #$00                    ; D240
    BEQ LD247                   ; D242
    JMP LD274                   ; D244
LD247:
    LDX $0D7A                   ; D247
    LDA $0D37,X                 ; D24A
    CMP #$00                    ; D24D
    BNE LD264                   ; D24F
    LDA $0623                   ; D251
    CMP #$01                    ; D254
    BNE LD25D                   ; D256
    LDA #$FE                    ; D258
    STA $0623                   ; D25A
LD25D:
    CLC                         ; D25D
    DEC $0623                   ; D25E
    JMP LD274                   ; D261
LD264:
    LDA $0623                   ; D264
    CMP #$FF                    ; D267
    BNE LD270                   ; D269
    LDA #$01                    ; D26B
    STA $0623                   ; D26D
LD270:
    CLC                         ; D270
    INC $0623                   ; D271
LD274:
    LDA #$14                    ; D274
    LDX $0623                   ; D276
    LDY #$00                    ; D279
    JSR SetNthEntryPosition     ; D27B
    INC $0D7A                   ; D27E
    JMP UpdateMovingEntriesNext ; D281
LD284:
    LDA $0604                   ; D284
    CMP #$15                    ; D287
    BNE LD28E                   ; D289
    JMP LD291                   ; D28B
LD28E:
    JMP LD319                   ; D28E
LD291:
    LDX $0D7B                   ; D291
    LDA $0D46,X                 ; D294
    CMP #$00                    ; D297
    BEQ LD309                   ; D299
    LDA $0625                   ; D29B
    CMP #$A8                    ; D29E
    BCC LD2F6                   ; D2A0
    LDX $0D80                   ; D2A2
    LDA #$06                    ; D2A5
    STA $0D81,X                 ; D2A7
    LDA $0623                   ; D2AA
    STA $0D8B,X                 ; D2AD
    LDA $0625                   ; D2B0
    STA $0D95,X                 ; D2B3
    CLC                         ; D2B6
    INC $0D80                   ; D2B7
    LDA #$15                    ; D2BA
    JSR RemoveNthEntryOfType    ; D2BC
    LDA $0D7B                   ; D2BF
    STA $064A                   ; D2C2
    CMP #$06                    ; D2C5
    BCC LD2D0                   ; D2C7
    CLC                         ; D2C9
    DEC $0602                   ; D2CA
    JMP LD316                   ; D2CD
LD2D0:
    LDA $064A                   ; D2D0
    STA $060C                   ; D2D3
    CLC                         ; D2D6
    INC $064A                   ; D2D7
    LDX $064A                   ; D2DA
    LDA $0D46,X                 ; D2DD
    DEX                         ; D2E0
    STA $0D46,X                 ; D2E1
    INX                         ; D2E4
    LDA $0D4C,X                 ; D2E5
    DEX                         ; D2E8
    STA $0D4C,X                 ; D2E9
    LDA $064A                   ; D2EC
    CMP #$06                    ; D2EF
    BCC LD2D0                   ; D2F1
    JMP LD316                   ; D2F3
LD2F6:
    LDA $0D4C,X                 ; D2F6
    CLC                         ; D2F9
    ADC #$01                    ; D2FA
    STA $0D4C,X                 ; D2FC
    JSR SpeedToPixelStep        ; D2FF
    CLC                         ; D302
    ADC $0625                   ; D303
    STA $0625                   ; D306
LD309:
    LDA #$15                    ; D309
    LDX #$00                    ; D30B
    LDY $0625                   ; D30D
    JSR SetNthEntryPosition     ; D310
    INC $0D7B                   ; D313
LD316:
    JMP UpdateMovingEntriesNext ; D316
LD319:
    LDA $0604                   ; D319
    CMP #$16                    ; D31C
    BNE LD323                   ; D31E
    JMP LD326                   ; D320
LD323:
    JMP LD3CD                   ; D323
LD326:
    LDA $0623                   ; D326
    CMP #$04                    ; D329
    BCC LD38D                   ; D32B
    CMP #$FB                    ; D32D
    BCS LD38D                   ; D32F
    LDX $0D7C                   ; D331
    LDA $0D52,X                 ; D334
    CMP #$00                    ; D337
    BEQ LD367                   ; D339
    LDA $0D58,X                 ; D33B
    JSR SpeedToPixelStep        ; D33E
    STA $060C                   ; D341
    LDA $0623                   ; D344
    SEC                         ; D347
    SBC $060C                   ; D348
    STA $0623                   ; D34B
    LDA $060A                   ; D34E
    SEC                         ; D351
    SBC #$07                    ; D352
    CMP $0625                   ; D354
    BCC LD360                   ; D357
    CLC                         ; D359
    INC $0625                   ; D35A
    JMP LD364                   ; D35D
LD360:
    CLC                         ; D360
    DEC $0625                   ; D361
LD364:
    JMP LD3BC                   ; D364
LD367:
    LDA $0D58,X                 ; D367
    JSR SpeedToPixelStep        ; D36A
    CLC                         ; D36D
    ADC $0623                   ; D36E
    STA $0623                   ; D371
    LDA $060A                   ; D374
    SEC                         ; D377
    SBC #$07                    ; D378
    CMP $0625                   ; D37A
    BCC LD386                   ; D37D
    CLC                         ; D37F
    INC $0625                   ; D380
    JMP LD38A                   ; D383
LD386:
    CLC                         ; D386
    DEC $0625                   ; D387
LD38A:
    JMP LD3BC                   ; D38A
LD38D:
    LDA $0D7C                   ; D38D
    STA $064A                   ; D390
LD393:
    CLC                         ; D393
    INC $064A                   ; D394
    LDX $064A                   ; D397
    LDA $0D52,X                 ; D39A
    DEX                         ; D39D
    STA $0D52,X                 ; D39E
    INX                         ; D3A1
    LDA $0D58,X                 ; D3A2
    DEX                         ; D3A5
    STA $0D58,X                 ; D3A6
    LDA $064A                   ; D3A9
    CMP #$06                    ; D3AC
    BCC LD393                   ; D3AE
    LDA #$16                    ; D3B0
    JSR RemoveNthEntryOfType    ; D3B2
    CLC                         ; D3B5
    DEC $0602                   ; D3B6
    JMP LD3CA                   ; D3B9
LD3BC:
    LDA #$16                    ; D3BC
    LDX $0623                   ; D3BE
    LDY $0625                   ; D3C1
    JSR SetNthEntryPosition     ; D3C4
    INC $0D7C                   ; D3C7
LD3CA:
    JMP UpdateMovingEntriesNext ; D3CA
LD3CD:
    LDA $0604                   ; D3CD
    CMP #$17                    ; D3D0
    BNE LD3D7                   ; D3D2
    JMP LD3DA                   ; D3D4
LD3D7:
    JMP UpdateMovingEntriesNext ; D3D7
LD3DA:
    LDX $0D7D                   ; D3DA
    LDA $0D61,X                 ; D3DD
    CMP #$32                    ; D3E0
    BCS LD44E                   ; D3E2
    LDA $0D61,X                 ; D3E4
    CLC                         ; D3E7
    ADC #$07                    ; D3E8
    STA $0D61,X                 ; D3EA
    LDA $0D5E,X                 ; D3ED
    CMP #$00                    ; D3F0
    BNE LD407                   ; D3F2
    LDA $0625                   ; D3F4
    CMP #$07                    ; D3F7
    BCC LD44E                   ; D3F9
    LDA $0625                   ; D3FB
    SEC                         ; D3FE
    SBC #$07                    ; D3FF
    STA $0625                   ; D401
    JMP LD47D                   ; D404
LD407:
    LDA $0D5E,X                 ; D407
    CMP #$01                    ; D40A
    BNE LD421                   ; D40C
    LDA $0625                   ; D40E
    CMP #$B0                    ; D411
    BCS LD44E                   ; D413
    LDA $0625                   ; D415
    CLC                         ; D418
    ADC #$07                    ; D419
    STA $0625                   ; D41B
    JMP LD47D                   ; D41E
LD421:
    LDA $0D5E,X                 ; D421
    CMP #$02                    ; D424
    BNE LD43B                   ; D426
    LDA $0623                   ; D428
    CMP #$07                    ; D42B
    BCC LD44E                   ; D42D
    LDA $0623                   ; D42F
    SEC                         ; D432
    SBC #$07                    ; D433
    STA $0623                   ; D435
    JMP LD47D                   ; D438
LD43B:
    LDA $0623                   ; D43B
    CMP #$FC                    ; D43E
    BCS LD44E                   ; D440
    LDA $0623                   ; D442
    CLC                         ; D445
    ADC #$07                    ; D446
    STA $0623                   ; D448
    JMP LD47D                   ; D44B
LD44E:
    LDA $0D7D                   ; D44E
    STA $064A                   ; D451
LD454:
    CLC                         ; D454
    INC $064A                   ; D455
    LDX $064A                   ; D458
    LDA $0D5E,X                 ; D45B
    DEX                         ; D45E
    STA $0D5E,X                 ; D45F
    INX                         ; D462
    LDA $0D61,X                 ; D463
    DEX                         ; D466
    STA $0D61,X                 ; D467
    LDA $064A                   ; D46A
    CMP #$03                    ; D46D
    BCC LD454                   ; D46F
    LDA #$17                    ; D471
    JSR RemoveNthEntryOfType    ; D473
    CLC                         ; D476
    DEC $0602                   ; D477
    JMP UpdateMovingEntriesNext ; D47A
LD47D:
    LDA #$17                    ; D47D
    LDX $0623                   ; D47F
    LDY $0625                   ; D482
    JSR SetNthEntryPosition     ; D485
    CLC                         ; D488
    INC $0D7D                   ; D489
UpdateMovingEntriesNext:
; UpdateMovingEntries: JMP back to UpdateMovingEntriesLoop after each entry
    JMP UpdateMovingEntriesLoop ; D48C
UpdateMovingEntriesDone:
; UpdateMovingEntries end: ClearTable0D74, RTS
    JSR ClearTable0D74          ; D48F
    RTS                         ; D492
UpdateHitEffects:
; list $0D80 (timer $0D81 from 6, X $0D8B, Y $0D95): sprite from $B284 by timer; every 8 frames counts the timer down and drops finished ones
    LDA $0D80                   ; D493
    CMP #$00                    ; D496
    BNE LD49D                   ; D498
    JMP LD576                   ; D49A
LD49D:
    LDA #$FF                    ; D49D
    STA $0648                   ; D49F
    LDA $0600                   ; D4A2
    AND #$07                    ; D4A5
    CMP #$00                    ; D4A7
    BEQ LD4EE                   ; D4A9
LD4AB:
    CLC                         ; D4AB
    INC $0648                   ; D4AC
    LDX $0648                   ; D4AF
    LDA $0D81,X                 ; D4B2
    STA $060C                   ; D4B5
    LDA #$06                    ; D4B8
    SEC                         ; D4BA
    SBC $060C                   ; D4BB
    TAX                         ; D4BE
    LDA B1DD_B284,X             ; D4BF
    STA $060C                   ; D4C2
    LDX $0648                   ; D4C5
    LDA $0D8B,X                 ; D4C8
    STA $060E                   ; D4CB
    LDA $0D95,X                 ; D4CE
    STA $0632                   ; D4D1
    LDA $060C                   ; D4D4
    LDX $060E                   ; D4D7
    LDY $0632                   ; D4DA
    JSR DrawSpriteAt            ; D4DD
    LDA $0648                   ; D4E0
    CLC                         ; D4E3
    ADC #$01                    ; D4E4
    CMP $0D80                   ; D4E6
    BCC LD4AB                   ; D4E9
    JMP LD576                   ; D4EB
LD4EE:
    CLC                         ; D4EE
    INC $0648                   ; D4EF
    LDX $0648                   ; D4F2
    LDA $0D81,X                 ; D4F5
    CMP #$00                    ; D4F8
    BEQ LD53E                   ; D4FA
    SEC                         ; D4FC
    SBC #$01                    ; D4FD
    LDX $0648                   ; D4FF
    STA $0D81,X                 ; D502
    STA $0616                   ; D505
    LDA #$06                    ; D508
    SEC                         ; D50A
    SBC $0616                   ; D50B
    TAX                         ; D50E
    LDA B1DD_B284,X             ; D50F
    STA $0616                   ; D512
    LDX $0648                   ; D515
    LDA $0D8B,X                 ; D518
    STA $060E                   ; D51B
    LDA $0D95,X                 ; D51E
    STA $0632                   ; D521
    LDA $0616                   ; D524
    LDX $060E                   ; D527
    LDY $0632                   ; D52A
    JSR DrawSpriteAt            ; D52D
LD530:
    LDA $0648                   ; D530
    CLC                         ; D533
    ADC #$01                    ; D534
    CMP $0D80                   ; D536
    BCC LD4EE                   ; D539
    JMP LD576                   ; D53B
LD53E:
    CLC                         ; D53E
    DEC $0D80                   ; D53F
    LDA $0648                   ; D542
    STA $0602                   ; D545
LD548:
    LDA $0602                   ; D548
    STA $060C                   ; D54B
    CLC                         ; D54E
    INC $0602                   ; D54F
    LDX $0602                   ; D552
    LDA $0D81,X                 ; D555
    DEX                         ; D558
    STA $0D81,X                 ; D559
    INX                         ; D55C
    LDA $0D8B,X                 ; D55D
    DEX                         ; D560
    STA $0D8B,X                 ; D561
    INX                         ; D564
    LDA $0D95,X                 ; D565
    DEX                         ; D568
    STA $0D95,X                 ; D569
    LDA $0602                   ; D56C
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
    STA $0100,X                 ; D5DC
    INX                         ; D5DF
    TXA                         ; D5E0
    CLC                         ; D5E1
    ADC #$EB                    ; D5E2
    CMP #$17                    ; D5E4
    BNE LD5D9                   ; D5E6
    JMP $0100                   ; D5E8
LD5EB:
    .incbin "baserom.bin", $3BD5EB, $0A15   ; 0% read by CPU
