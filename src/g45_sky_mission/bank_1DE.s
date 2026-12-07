; Sky Mission -- bank $1DE, file $3BC000-$3BDFFF, CPU $C000-$DFFF
; code 2912 bytes, CPU data 322, graphics 0, untouched 5312
.segment "BANK_1DE"

    .byte $06
LC001:
    .byte $05
LC002:
    .byte $C0,$91,$C0,$01,$02,$20,$0F,$00,$02,$00,$00,$00,$00,$11,$C0,$0E
    .byte $00,$39,$00,$27,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$38
    .byte $00,$20,$00,$2A,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0C
    .byte $00,$29,$00,$07,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$37
    .byte $00,$21,$00,$16,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$00
    .byte $02,$10,$0F,$04,$06,$00,$00,$02,$00,$9D,$C0,$0E,$00,$39,$00,$0E
    .byte $00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$25,$00,$0A,$00,$2A
    .byte $00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$16,$00,$3A,$00,$07
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
RunGame:
; InitGameVariables, RunTitleScreen, RunPlayScreen, repeated while $0698 = 1 or 2; the game's frame routine called by MainLoop
    JSR InitGameVariables       ; C11D
    JSR RunTitleScreen          ; C120
    JSR RunPlayScreen           ; C123
    LDA $0698                   ; C126
    CMP #$01                    ; C129
    BEQ RunGame                 ; C12B
    .byte $AD,$98,$06,$C9,$02,$F0,$EF,$4C,$1D,$C1,$60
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
    JSR $AB4C                   ; C16B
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
    JSR $AED1                   ; C1AE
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
    LDA $B257,X                 ; C1D4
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
    LDA $B257,Y                 ; C1F4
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
    LDA $B273,Y                 ; C20B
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
    JSR $A02F                   ; C272
    JSR $A26B                   ; C275
    JSR $A4FD                   ; C278
    JSR $A575                   ; C27B
    JSR $A643                   ; C27E
    JSR ScreenOn                ; C281
LC284:
    JSR JmpClrACTFun            ; C284
    JSR JmpReadPadsTwice        ; C287
    JSR $AED1                   ; C28A
    JSR $AB4C                   ; C28D
    LDA #$00                    ; C290
    STA $0636                   ; C292
    STA $0638                   ; C295
    JSR $AB73                   ; C298
    JSR $ACDF                   ; C29B
    JSR UpdateMovingEntries     ; C29E
    JSR UpdateHitEffects        ; C2A1
    JSR $B173                   ; C2A4
    JSR $A25F                   ; C2A7
    JSR $A795                   ; C2AA
    JSR CheckShotHits           ; C2AD
    JSR CheckType11Contacts     ; C2B0
    JSR CheckPlayerContacts     ; C2B3
    JSR $A0B9                   ; C2B6
    JSR $A091                   ; C2B9
    JSR $A001                   ; C2BC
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
    .byte $18,$EE,$08,$06,$4C,$83,$C3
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
    .byte $18,$CE,$08,$06,$4C,$83,$C3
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
    JSR $AE61                   ; C392
    CMP #$03                    ; C395
    BCC LC39C                   ; C397
    .byte $4C,$D2,$C3
LC39C:
    LDA $067A                   ; C39C
    CLC                         ; C39F
    ADC #$01                    ; C3A0
    STA $067A                   ; C3A2
    LDA #$03                    ; C3A5
    STA $063A                   ; C3A7
    JSR $AE94                   ; C3AA
    LDA #$17                    ; C3AD
    JSR $AE61                   ; C3AF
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
    JSR $AA8E                   ; C3CA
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
    JSR $AED1                   ; C3EA
    LDX #$00                    ; C3ED
    LDA $B290,X                 ; C3EF
    LDX #$80                    ; C3F2
    LDY #$5A                    ; C3F4
    JSR DrawSpriteAt            ; C3F6
    LDX #$02                    ; C3F9
    LDA $B290,X                 ; C3FB
    LDX #$80                    ; C3FE
    LDY #$6E                    ; C400
    JSR DrawSpriteAt            ; C402
    JSR EndFrame                ; C405
    LDA PadPressed              ; C408
    AND #$90                    ; C40A
    BEQ LC3E4                   ; C40C
    JMP LC284                   ; C40E
    .byte $AD,$06,$06,$C9,$0A,$90,$03,$4C,$2B,$C4,$20,$DB,$E9,$18,$EE,$06
    .byte $06,$20,$05,$EA,$A9,$02,$8D,$98,$06,$60,$20,$02,$EA,$20,$FF,$E9
    .byte $20,$D1,$AE,$A9,$45,$A2,$80,$A0,$5A,$20,$97,$E9,$20,$05,$EA,$A5
    .byte $39,$29,$90,$F0,$E5,$A9,$01,$8D,$98,$06,$60,$60
ShowGameOver:
; reached by JMP from CheckEnergyOut/DrainEnergy: draws sprite frames 0 and 1 of table $B290 (the pause screen draws 0 and 2) until A or Start, then $0698 = 1
    JSR JmpReadPadsTwice        ; C44D
    JSR JmpClrACTFun            ; C450
    JSR $AED1                   ; C453
    LDX #$00                    ; C456
    LDA $B290,X                 ; C458
    LDX #$80                    ; C45B
    LDY #$5A                    ; C45D
    JSR DrawSpriteAt            ; C45F
    LDX #$01                    ; C462
    LDA $B290,X                 ; C464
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
    JSR $A1BC                   ; C49F
    JSR $A236                   ; C4A2
    LDA $065A                   ; C4A5
    CMP #$00                    ; C4A8
    BNE LC4EB                   ; C4AA
    .byte $AE,$9F,$0D,$A9,$01,$9D,$A3,$0D,$AD,$74,$06,$9D,$A7,$0D,$AD,$76
    .byte $06,$9D,$AB,$0D,$18,$EE,$9F,$0D,$A9,$14,$8D,$CD,$05,$A9,$15,$20
    .byte $61,$AE,$AA,$A9,$01,$9D,$46,$0D,$A9,$00,$9D,$4C,$0D,$AE,$74,$06
    .byte $AD,$76,$06,$18,$69,$18,$A8,$A9,$15,$20,$8E,$AA,$4C,$29,$C5
LC4EB:
    LDA #$0F                    ; C4EB
    JSR $AE61                   ; C4ED
    STA $060C                   ; C4F0
    TAX                         ; C4F3
    LDA $0676                   ; C4F4
    STA $0D0C,X                 ; C4F7
    LDA #$0E                    ; C4FA
    LDX $0674                   ; C4FC
    LDY $0676                   ; C4FF
    JSR $A1BC                   ; C502
    TAX                         ; C505
    LDA $0D06,X                 ; C506
    LDX $060C                   ; C509
    STA $0D12,X                 ; C50C
    LDX $0674                   ; C50F
    LDY $0676                   ; C512
    LDA #$0F                    ; C515
    JSR $AA8E                   ; C517
    LDA #$3C                    ; C51A
    JSR $A0F6                   ; C51C
    LDA #$13                    ; C51F
    STA $05CD                   ; C521
    LDA #$FA                    ; C524
    JSR $B152                   ; C526
    JMP LC66D                   ; C529
LC52C:
    LDA $0604                   ; C52C
    CMP #$0F                    ; C52F
    BNE LC561                   ; C531
    LDA #$0F                    ; C533
    LDX $0674                   ; C535
    LDY $0676                   ; C538
    JSR $A1BC                   ; C53B
    JSR $A193                   ; C53E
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
    .byte $AD,$78,$06,$C9,$00,$D0,$16,$A9,$28,$18,$6D,$7A,$06,$8D,$7A,$06
    .byte $A9,$3C,$8D,$78,$06,$A9,$15,$8D,$CD,$05,$4C,$6D,$C6
LC585:
    LDA $0604                   ; C585
    CMP #$12                    ; C588
    BNE LC5A9                   ; C58A
    .byte $AD,$78,$06,$C9,$00,$D0,$16,$A9,$28,$18,$6D,$7A,$06,$8D,$7A,$06
    .byte $A9,$3C,$8D,$78,$06,$A9,$15,$8D,$CD,$05,$4C,$6D,$C6
LC5A9:
    LDA $0604                   ; C5A9
    CMP #$13                    ; C5AC
    BNE LC5E0                   ; C5AE
    .byte $AD,$78,$06,$C9,$00,$D0,$29,$A9,$13,$AE,$74,$06,$AC,$76,$06,$20
    .byte $BC,$A1,$AA,$BD,$2D,$0D,$C9,$01,$F0,$16,$A9,$28,$18,$6D,$7A,$06
    .byte $8D,$7A,$06,$A9,$3C,$8D,$78,$06,$A9,$15,$8D,$CD,$05,$4C,$6D,$C6
LC5E0:
    LDA $0604                   ; C5E0
    CMP #$14                    ; C5E3
    BNE LC617                   ; C5E5
    .byte $AD,$78,$06,$C9,$00,$D0,$29,$A9,$14,$AE,$74,$06,$AC,$76,$06,$20
    .byte $BC,$A1,$AA,$BD,$41,$0D,$C9,$02,$F0,$16,$A9,$28,$18,$6D,$7A,$06
    .byte $8D,$7A,$06,$A9,$3C,$8D,$78,$06,$A9,$15,$8D,$CD,$05,$4C,$6D,$C6
LC617:
    LDA $0604                   ; C617
    CMP #$15                    ; C61A
    BNE LC63E                   ; C61C
    .byte $A9,$15,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1,$20,$6A,$A1,$A9,$3C
    .byte $20,$F6,$A0,$A9,$13,$8D,$CD,$05,$A9,$FA,$20,$52,$B1,$4C,$6D,$C6
LC63E:
    LDA $0604                   ; C63E
    CMP #$16                    ; C641
    BNE LC66D                   ; C643
    .byte $A9,$16,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1,$20,$41,$A1,$AD,$78
    .byte $06,$C9,$00,$D0,$13,$A9,$28,$18,$6D,$7A,$06,$8D,$7A,$06,$A9,$3C
    .byte $8D,$78,$06,$A9,$15,$8D,$CD,$05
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
    JSR $AE61                   ; C67F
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
    JSR $A1BC                   ; C6EF
    JSR $A236                   ; C6F2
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
    JSR $AE61                   ; C714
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
    JSR $AA8E                   ; C72E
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
    JSR $A1BC                   ; C74E
    JSR $A193                   ; C751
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
    JSR $AE61                   ; C77F
    CMP #$00                    ; C782
    BNE LC787                   ; C784
    RTS                         ; C786
LC787:
    CLC                         ; C787
    ADC #$01                    ; C788
    STA $064A                   ; C78A
LC78D:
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
    JMP LCBD2                   ; C7A6
LC7A9:
    LDA $0604                   ; C7A9
    CMP #$04                    ; C7AC
    BNE LC7B3                   ; C7AE
    .byte $4C,$B6,$C7
LC7B3:
    JMP LC86D                   ; C7B3
    .byte $A9,$04,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1,$8D,$0E,$06,$AA,$BD
    .byte $64,$0D,$C9,$00,$D0,$03,$4C,$D2,$CB,$A9,$16,$8D,$CD,$05,$AE,$0E
    .byte $06,$BD,$64,$0D,$38,$E9,$01,$9D,$64,$0D,$8D,$0C,$06,$C9,$00,$D0
    .byte $29,$A9,$18,$85,$04,$A9,$07,$85,$05,$AE,$74,$06,$AC,$76,$06,$20
    .byte $21,$AE,$85,$02,$86,$03,$A9,$02,$85,$06,$85,$07,$20,$1F,$EA,$A9
    .byte $04,$AE,$0E,$06,$20,$F0,$A9,$4C,$60,$C8,$AD,$0C,$06,$C9,$14,$90
    .byte $03,$4C,$60,$C8,$AD,$0C,$06,$C9,$0A,$90,$21,$A9,$08,$85,$04,$A9
    .byte $07,$85,$05,$AE,$74,$06,$AC,$76,$06,$20,$21,$AE,$85,$02,$86,$03
    .byte $A9,$02,$85,$06,$85,$07,$20,$1F,$EA,$4C,$60,$C8,$A9,$0A,$85,$04
    .byte $A9,$07,$85,$05,$AE,$74,$06,$AC,$76,$06,$20,$21,$AE,$85,$02,$86
    .byte $03,$A9,$02,$85,$06,$85,$07,$20,$1F,$EA,$AD,$48,$06,$20,$0D,$A2
    .byte $18,$CE,$48,$06,$4C,$D2,$CB
LC86D:
    LDA $0604                   ; C86D
    CMP #$07                    ; C870
    BNE LC877                   ; C872
    .byte $4C,$7A,$C8
LC877:
    JMP LC931                   ; C877
    .byte $A9,$07,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1,$8D,$0E,$06,$AA,$BD
    .byte $6C,$0D,$C9,$00,$D0,$03,$4C,$D2,$CB,$A9,$16,$8D,$CD,$05,$AE,$0E
    .byte $06,$BD,$6C,$0D,$38,$E9,$01,$9D,$6C,$0D,$8D,$0C,$06,$C9,$00,$D0
    .byte $29,$A9,$18,$85,$04,$A9,$07,$85,$05,$AE,$74,$06,$AC,$76,$06,$20
    .byte $21,$AE,$85,$02,$86,$03,$A9,$02,$85,$06,$85,$07,$20,$1F,$EA,$A9
    .byte $07,$AE,$0E,$06,$20,$F0,$A9,$4C,$24,$C9,$AD,$0C,$06,$C9,$14,$90
    .byte $03,$4C,$24,$C9,$AD,$0C,$06,$C9,$0A,$90,$21,$A9,$0E,$85,$04,$A9
    .byte $07,$85,$05,$AE,$74,$06,$AC,$76,$06,$20,$21,$AE,$85,$02,$86,$03
    .byte $A9,$02,$85,$06,$85,$07,$20,$1F,$EA,$4C,$24,$C9,$A9,$10,$85,$04
    .byte $A9,$07,$85,$05,$AE,$74,$06,$AC,$76,$06,$20,$21,$AE,$85,$02,$86
    .byte $03,$A9,$02,$85,$06,$85,$07,$20,$1F,$EA,$AD,$48,$06,$20,$0D,$A2
    .byte $18,$CE,$48,$06,$4C,$D2,$CB
LC931:
    LDA $0604                   ; C931
    CMP #$0D                    ; C934
    BCS LC94A                   ; C936
    .byte $A9,$12,$8D,$CD,$05,$AD,$48,$06,$20,$0D,$A2,$18,$CE,$48,$06,$4C
    .byte $D2,$CB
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
    JSR $A1BC                   ; C95F
    JSR $A236                   ; C962
    LDA $0648                   ; C965
    JSR $A20D                   ; C968
    LDA $065A                   ; C96B
    CMP #$00                    ; C96E
    BNE LC9B1                   ; C970
    .byte $AE,$9F,$0D,$A9,$01,$9D,$A3,$0D,$AD,$74,$06,$9D,$A7,$0D,$AD,$76
    .byte $06,$9D,$AB,$0D,$18,$EE,$9F,$0D,$A9,$14,$8D,$CD,$05,$A9,$15,$20
    .byte $61,$AE,$AA,$A9,$01,$9D,$46,$0D,$A9,$00,$9D,$4C,$0D,$AE,$74,$06
    .byte $AD,$76,$06,$18,$69,$18,$A8,$A9,$15,$20,$8E,$AA,$4C,$FF,$C9
LC9B1:
    LDA #$0F                    ; C9B1
    JSR $AE61                   ; C9B3
    STA $060C                   ; C9B6
    TAX                         ; C9B9
    LDA $0676                   ; C9BA
    STA $0D0C,X                 ; C9BD
    LDA #$0E                    ; C9C0
    LDX $0674                   ; C9C2
    LDY $0676                   ; C9C5
    JSR $A1BC                   ; C9C8
    TAX                         ; C9CB
    LDA $0D06,X                 ; C9CC
    LDX $060C                   ; C9CF
    STA $0D12,X                 ; C9D2
    LDX $0674                   ; C9D5
    LDY $0676                   ; C9D8
    LDA #$0F                    ; C9DB
    JSR $AA8E                   ; C9DD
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
    CLC                         ; C9FF
    DEC $0648                   ; CA00
    JMP LCBD2                   ; CA03
LCA06:
    LDA $0604                   ; CA06
    CMP #$0F                    ; CA09
    BNE LCA45                   ; CA0B
    .byte $AD,$48,$06,$20,$0D,$A2,$A9,$0F,$AE,$74,$06,$AC,$76,$06,$20,$BC
    .byte $A1,$20,$93,$A1,$AE,$9F,$0D,$A9,$01,$9D,$A3,$0D,$AD,$74,$06,$9D
    .byte $A7,$0D,$AD,$76,$06,$9D,$AB,$0D,$18,$EE,$9F,$0D,$A9,$14,$8D,$CD
    .byte $05,$18,$CE,$48,$06,$4C,$D2,$CB
LCA45:
    LDA $0604                   ; CA45
    CMP #$10                    ; CA48
    BNE LCA74                   ; CA4A
    .byte $A9,$12,$8D,$CD,$05,$AD,$48,$06,$20,$0D,$A2,$A9,$10,$AE,$74,$06
    .byte $AC,$76,$06,$20,$BC,$A1,$AA,$A9,$78,$9D,$1E,$0D,$A9,$02,$9D,$1A
    .byte $0D,$18,$CE,$48,$06,$4C,$D2,$CB
LCA74:
    LDA $0604                   ; CA74
    CMP #$11                    ; CA77
    BNE LCA8D                   ; CA79
    .byte $A9,$12,$8D,$CD,$05,$AD,$48,$06,$20,$0D,$A2,$18,$CE,$48,$06,$4C
    .byte $D2,$CB
LCA8D:
    LDA $0604                   ; CA8D
    CMP #$12                    ; CA90
    BNE LCAA6                   ; CA92
    .byte $A9,$12,$8D,$CD,$05,$AD,$48,$06,$20,$0D,$A2,$18,$CE,$48,$06,$4C
    .byte $D2,$CB
LCAA6:
    LDA $0604                   ; CAA6
    CMP #$13                    ; CAA9
    BNE LCAFC                   ; CAAB
    .byte $A9,$13,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1,$AA,$BD,$2D,$0D,$C9
    .byte $00,$F0,$03,$4C,$D2,$CB,$A9,$F0,$9D,$32,$0D,$A9,$01,$9D,$2D,$0D
    .byte $AE,$80,$0D,$A9,$06,$9D,$81,$0D,$AD,$74,$06,$9D,$8B,$0D,$AD,$76
    .byte $06,$9D,$95,$0D,$18,$EE,$80,$0D,$AD,$48,$06,$20,$0D,$A2,$A9,$16
    .byte $8D,$CD,$05,$A9,$64,$20,$52,$B1,$18,$CE,$48,$06,$4C,$D2,$CB
LCAFC:
    LDA $0604                   ; CAFC
    CMP #$14                    ; CAFF
    BNE LCB52                   ; CB01
    .byte $A9,$14,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1,$AA,$BD,$41,$0D,$C9
    .byte $02,$D0,$03,$4C,$4F,$CB,$A9,$02,$9D,$41,$0D,$A9,$F0,$9D,$3C,$0D
    .byte $AE,$80,$0D,$A9,$06,$9D,$81,$0D,$AD,$74,$06,$9D,$8B,$0D,$AD,$76
    .byte $06,$9D,$95,$0D,$18,$EE,$80,$0D,$A9,$16,$8D,$CD,$05,$A9,$64,$20
    .byte $52,$B1,$AD,$48,$06,$20,$0D,$A2,$18,$CE,$48,$06,$4C,$D2,$CB
LCB52:
    LDA $0604                   ; CB52
    CMP #$15                    ; CB55
    BNE LCB91                   ; CB57
    .byte $A9,$15,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1,$20,$6A,$A1,$AE,$80
    .byte $0D,$A9,$06,$9D,$81,$0D,$AD,$74,$06,$9D,$8B,$0D,$AD,$76,$06,$9D
    .byte $95,$0D,$AD,$48,$06,$20,$0D,$A2,$18,$EE,$80,$0D,$A9,$11,$8D,$CD
    .byte $05,$18,$CE,$48,$06,$4C,$D2,$CB
LCB91:
    LDA $0604                   ; CB91
    CMP #$16                    ; CB94
    BNE LCBD2                   ; CB96
    .byte $A9,$64,$20,$52,$B1,$A9,$16,$AE,$74,$06,$AC,$76,$06,$20,$BC,$A1
    .byte $20,$41,$A1,$AE,$80,$0D,$A9,$01,$9D,$81,$0D,$AD,$74,$06,$9D,$8B
    .byte $0D,$AD,$76,$06,$9D,$95,$0D,$18,$EE,$80,$0D,$A9,$12,$8D,$CD,$05
    .byte $AD,$48,$06,$20,$0D,$A2,$18,$CE,$48,$06
LCBD2:
    LDA $0648                   ; CBD2
    CMP $064A                   ; CBD5
    BCS LCBDD                   ; CBD8
    JMP LC78D                   ; CBDA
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
    LDA $B2A5,X                 ; CC42
    CLC                         ; CC45
    ADC $0660                   ; CC46
    STA $0662                   ; CC49
    DEX                         ; CC4C
    LDA $B2A5,X                 ; CC4D
    CLC                         ; CC50
    ADC $0660                   ; CC51
    STA $0660                   ; CC54
    INX                         ; CC57
    LDA $B2D5,X                 ; CC58
    CLC                         ; CC5B
    ADC $065C                   ; CC5C
    STA $065E                   ; CC5F
    DEX                         ; CC62
    LDA $B2D5,X                 ; CC63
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
    LDA $B2A5,X                 ; CC78
    CLC                         ; CC7B
    ADC $0660                   ; CC7C
    STA $0662                   ; CC7F
    DEX                         ; CC82
    LDA $B2A5,X                 ; CC83
    STA $0664                   ; CC86
    LDA $0660                   ; CC89
    SEC                         ; CC8C
    SBC $0664                   ; CC8D
    STA $0660                   ; CC90
    INX                         ; CC93
    LDA $B2D5,X                 ; CC94
    CLC                         ; CC97
    ADC $065C                   ; CC98
    STA $065E                   ; CC9B
    DEX                         ; CC9E
    LDA $B2D5,X                 ; CC9F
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
    LDA $B2A5,X                 ; CD1E
    CLC                         ; CD21
    ADC $066A                   ; CD22
    STA $066C                   ; CD25
    DEX                         ; CD28
    LDA $B2A5,X                 ; CD29
    CLC                         ; CD2C
    ADC $066A                   ; CD2D
    STA $066A                   ; CD30
    INX                         ; CD33
    LDA $B2D5,X                 ; CD34
    CLC                         ; CD37
    ADC $0666                   ; CD38
    STA $0668                   ; CD3B
    DEX                         ; CD3E
    LDA $B2D5,X                 ; CD3F
    CLC                         ; CD42
    ADC $0666                   ; CD43
    STA $0666                   ; CD46
    JMP LCD86                   ; CD49
LCD4C:
    ASL A                       ; CD4C
    TAX                         ; CD4D
    INX                         ; CD4E
    LDA $B2A5,X                 ; CD4F
    CLC                         ; CD52
    ADC $066A                   ; CD53
    STA $066C                   ; CD56
    DEX                         ; CD59
    LDA $B2A5,X                 ; CD5A
    STA $0664                   ; CD5D
    LDA $066A                   ; CD60
    SEC                         ; CD63
    SBC $0664                   ; CD64
    STA $066A                   ; CD67
    INX                         ; CD6A
    LDA $B2D5,X                 ; CD6B
    CLC                         ; CD6E
    ADC $0666                   ; CD6F
    STA $0668                   ; CD72
    DEX                         ; CD75
    LDA $B2D5,X                 ; CD76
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
    .byte $A0,$00,$4C,$FC,$CD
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
LCE05:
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
    JMP LD48F                   ; CE1B
LCE1E:
    CMP #$0E                    ; CE1E
    BCS LCE25                   ; CE20
    JMP LD48C                   ; CE22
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
    JSR $AACD                   ; CE90
    INC $0D74                   ; CE93
    JMP LD48C                   ; CE96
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
    JSR $AACD                   ; CEF3
    INC $0D75                   ; CEF6
    JMP LD48C                   ; CEF9
LCEFC:
    LDA $0604                   ; CEFC
    CMP #$10                    ; CEFF
    BNE LCF06                   ; CF01
    .byte $4C,$09,$CF
LCF06:
    JMP LD01E                   ; CF06
    .byte $AE,$76,$0D,$BD,$1A,$0D,$C9,$02,$D0,$18,$BD,$1E,$0D,$C9,$00,$D0
    .byte $08,$A9,$00,$9D,$1A,$0D,$4C,$2B,$CF,$38,$E9,$01,$9D,$1E,$0D,$4C
    .byte $0E,$D0,$AD,$0A,$06,$18,$69,$12,$C9,$B0,$90,$0B,$A9,$01,$AE,$76
    .byte $0D,$9D,$1A,$0D,$4C,$48,$CF,$A9,$00,$AE,$76,$0D,$9D,$1A,$0D,$4C
    .byte $4E,$CF,$4C,$0E,$D0,$AE,$76,$0D,$BD,$1A,$0D,$C9,$01,$F0,$03,$4C
    .byte $5E,$CF,$4C,$E2,$CF,$AE,$76,$0D,$BD,$1C,$0D,$C9,$0A,$90,$0C,$C9
    .byte $F5,$B0,$08,$CD,$23,$06,$F0,$03,$4C,$AD,$CF,$AD,$00,$06,$8D,$0C
    .byte $06,$AE,$76,$0D,$3E,$0C,$06,$C9,$0A,$B0,$08,$A9,$0A,$8D,$0C,$06
    .byte $4C,$A4,$CF,$AD,$00,$06,$8D,$14,$06,$AE,$76,$0D,$3E,$14,$06,$AD
    .byte $14,$06,$C9,$F5,$90,$05,$A9,$F5,$8D,$0C,$06,$AE,$76,$0D,$AD,$0C
    .byte $06,$9D,$1C,$0D,$AD,$00,$06,$29,$03,$C9,$00,$F0,$03,$4C,$0E,$D0
    .byte $AE,$76,$0D,$BD,$1C,$0D,$CD,$23,$06,$90,$0F,$A9,$00,$AE,$76,$0D
    .byte $9D,$18,$0D,$18,$EE,$23,$06,$4C,$0E,$D0,$A9,$01,$AE,$76,$0D,$9D
    .byte $18,$0D,$18,$CE,$23,$06,$4C,$0E,$D0,$AD,$08,$06,$AE,$76,$0D,$9D
    .byte $1C,$0D,$AD,$08,$06,$CD,$23,$06,$90,$0F,$A9,$00,$AE,$76,$0D,$9D
    .byte $18,$0D,$18,$EE,$23,$06,$4C,$0E,$D0,$A9,$01,$AE,$76,$0D,$9D,$18
    .byte $0D,$18,$CE,$23,$06,$A9,$10,$AE,$23,$06,$A0,$00,$20,$CD,$AA,$EE
    .byte $76,$0D,$4C,$8C,$D4
LD01E:
    LDA $0604                   ; D01E
    CMP #$11                    ; D021
    BNE LD076                   ; D023
    .byte $AE,$77,$0D,$BD,$20,$0D,$C9,$00,$F0,$1D,$AD,$00,$06,$29,$01,$F0
    .byte $03,$4C,$66,$D0,$AD,$23,$06,$C9,$FF,$D0,$05,$A9,$00,$8D,$23,$06
    .byte $18,$EE,$23,$06,$4C,$66,$D0,$AD,$00,$06,$29,$01,$F0,$03,$4C,$66
    .byte $D0,$AD,$23,$06,$C9,$01,$D0,$05,$A9,$FF,$8D,$23,$06,$18,$CE,$23
    .byte $06,$A9,$11,$AE,$23,$06,$A0,$00,$20,$CD,$AA,$EE,$77,$0D,$4C,$8C
    .byte $D4
LD076:
    LDA $0604                   ; D076
    CMP #$12                    ; D079
    BNE LD0C3                   ; D07B
    .byte $AD,$23,$06,$C9,$11,$B0,$0B,$AE,$78,$0D,$A9,$01,$9D,$23,$0D,$4C
    .byte $9E,$D0,$AD,$23,$06,$C9,$F1,$90,$08,$AE,$78,$0D,$A9,$00,$9D,$23
    .byte $0D,$AE,$78,$0D,$BD,$23,$0D,$C9,$00,$F0,$07,$18,$EE,$23,$06,$4C
    .byte $B3,$D0,$18,$CE,$23,$06,$A9,$12,$AE,$23,$06,$A0,$00,$20,$CD,$AA
    .byte $EE,$78,$0D,$4C,$8C,$D4
LD0C3:
    LDA $0604                   ; D0C3
    CMP #$13                    ; D0C6
    BNE LD0CD                   ; D0C8
    .byte $4C,$D0,$D0
LD0CD:
    JMP LD167                   ; D0CD
    .byte $AE,$79,$0D,$BD,$2D,$0D,$C9,$01,$D0,$44,$AE,$79,$0D,$BD,$32,$0D
    .byte $C9,$00,$F0,$0C,$38,$E9,$01,$9D,$32,$0D,$EE,$79,$0D,$4C,$8C,$D4
    .byte $A9,$00,$9D,$2D,$0D,$AD,$00,$06,$29,$01,$C9,$00,$F0,$10,$AE,$79
    .byte $0D,$A9,$01,$8D,$23,$06,$A9,$01,$9D,$28,$0D,$4C,$57,$D1,$AE,$79
    .byte $0D,$A9,$FE,$8D,$23,$06,$A9,$00,$9D,$28,$0D,$4C,$57,$D1,$AD,$00
    .byte $06,$29,$01,$C9,$00,$F0,$03,$4C,$57,$D1,$AE,$79,$0D,$BD,$28,$0D
    .byte $C9,$00,$D0,$13,$AD,$23,$06,$C9,$01,$D0,$05,$A9,$FE,$8D,$23,$06
    .byte $18,$CE,$23,$06,$4C,$57,$D1,$AD,$23,$06,$C9,$FF,$D0,$05,$A9,$01
    .byte $8D,$23,$06,$18,$EE,$23,$06,$A9,$13,$AE,$23,$06,$A0,$00,$20,$CD
    .byte $AA,$EE,$79,$0D,$4C,$8C,$D4
LD167:
    LDA $0604                   ; D167
    CMP #$14                    ; D16A
    BNE LD171                   ; D16C
    .byte $4C,$74,$D1
LD171:
    JMP LD284                   ; D171
    .byte $AE,$7A,$0D,$BD,$41,$0D,$C9,$02,$D0,$40,$BD,$3C,$0D,$C9,$00,$F0
    .byte $09,$38,$E9,$01,$9D,$3C,$0D,$4C,$74,$D2,$A9,$00,$9D,$41,$0D,$AD
    .byte $00,$06,$29,$01,$C9,$00,$D0,$11,$A9,$FE,$8D,$23,$06,$AD,$00,$06
    .byte $29,$02,$4A,$9D,$37,$0D,$4C,$74,$D2,$A9,$01,$8D,$23,$06,$AD,$00
    .byte $06,$29,$02,$4A,$9D,$37,$0D,$4C,$74,$D2,$AD,$7A,$0D,$0A,$0A,$0A
    .byte $18,$6D,$00,$06,$29,$3F,$C9,$00,$D0,$0D,$AE,$7A,$0D,$A9,$01,$9D
    .byte $41,$0D,$A9,$0A,$9D,$3C,$0D,$AE,$7A,$0D,$BD,$41,$0D,$C9,$00,$F0
    .byte $56,$C9,$01,$D0,$4F,$AE,$7A,$0D,$BD,$3C,$0D,$C9,$00,$D0,$36,$A9
    .byte $00,$9D,$41,$0D,$A9,$16,$20,$61,$AE,$8D,$1A,$06,$C9,$06,$B0,$22
    .byte $AE,$7A,$0D,$BD,$37,$0D,$49,$01,$AE,$1A,$06,$9D,$52,$0D,$A9,$50
    .byte $9D,$58,$0D,$AD,$25,$06,$18,$69,$05,$A8,$AE,$23,$06,$A9,$16,$20
    .byte $8E,$AA,$4C,$74,$D2,$AE,$7A,$0D,$BD,$3C,$0D,$38,$E9,$01,$9D,$3C
    .byte $0D,$4C,$74,$D2,$4C,$74,$D2,$AD,$00,$06,$29,$01,$C9,$00,$F0,$03
    .byte $4C,$74,$D2,$AE,$7A,$0D,$BD,$37,$0D,$C9,$00,$D0,$13,$AD,$23,$06
    .byte $C9,$01,$D0,$05,$A9,$FE,$8D,$23,$06,$18,$CE,$23,$06,$4C,$74,$D2
    .byte $AD,$23,$06,$C9,$FF,$D0,$05,$A9,$01,$8D,$23,$06,$18,$EE,$23,$06
    .byte $A9,$14,$AE,$23,$06,$A0,$00,$20,$CD,$AA,$EE,$7A,$0D,$4C,$8C,$D4
LD284:
    LDA $0604                   ; D284
    CMP #$15                    ; D287
    BNE LD28E                   ; D289
    .byte $4C,$91,$D2
LD28E:
    JMP LD319                   ; D28E
    .byte $AE,$7B,$0D,$BD,$46,$0D,$C9,$00,$F0,$6E,$AD,$25,$06,$C9,$A8,$90
    .byte $54,$AE,$80,$0D,$A9,$06,$9D,$81,$0D,$AD,$23,$06,$9D,$8B,$0D,$AD
    .byte $25,$06,$9D,$95,$0D,$18,$EE,$80,$0D,$A9,$15,$20,$F0,$A9,$AD,$7B
    .byte $0D,$8D,$4A,$06,$C9,$06,$90,$07,$18,$CE,$02,$06,$4C,$16,$D3,$AD
    .byte $4A,$06,$8D,$0C,$06,$18,$EE,$4A,$06,$AE,$4A,$06,$BD,$46,$0D,$CA
    .byte $9D,$46,$0D,$E8,$BD,$4C,$0D,$CA,$9D,$4C,$0D,$AD,$4A,$06,$C9,$06
    .byte $90,$DD,$4C,$16,$D3,$BD,$4C,$0D,$18,$69,$01,$9D,$4C,$0D,$20,$F9
    .byte $AF,$18,$6D,$25,$06,$8D,$25,$06,$A9,$15,$A2,$00,$AC,$25,$06,$20
    .byte $CD,$AA,$EE,$7B,$0D,$4C,$8C,$D4
LD319:
    LDA $0604                   ; D319
    CMP #$16                    ; D31C
    BNE LD323                   ; D31E
    .byte $4C,$26,$D3
LD323:
    JMP LD3CD                   ; D323
    .byte $AD,$23,$06,$C9,$04,$90,$60,$C9,$FB,$B0,$5C,$AE,$7C,$0D,$BD,$52
    .byte $0D,$C9,$00,$F0,$2C,$BD,$58,$0D,$20,$F9,$AF,$8D,$0C,$06,$AD,$23
    .byte $06,$38,$ED,$0C,$06,$8D,$23,$06,$AD,$0A,$06,$38,$E9,$07,$CD,$25
    .byte $06,$90,$07,$18,$EE,$25,$06,$4C,$64,$D3,$18,$CE,$25,$06,$4C,$BC
    .byte $D3,$BD,$58,$0D,$20,$F9,$AF,$18,$6D,$23,$06,$8D,$23,$06,$AD,$0A
    .byte $06,$38,$E9,$07,$CD,$25,$06,$90,$07,$18,$EE,$25,$06,$4C,$8A,$D3
    .byte $18,$CE,$25,$06,$4C,$BC,$D3,$AD,$7C,$0D,$8D,$4A,$06,$18,$EE,$4A
    .byte $06,$AE,$4A,$06,$BD,$52,$0D,$CA,$9D,$52,$0D,$E8,$BD,$58,$0D,$CA
    .byte $9D,$58,$0D,$AD,$4A,$06,$C9,$06,$90,$E3,$A9,$16,$20,$F0,$A9,$18
    .byte $CE,$02,$06,$4C,$CA,$D3,$A9,$16,$AE,$23,$06,$AC,$25,$06,$20,$CD
    .byte $AA,$EE,$7C,$0D,$4C,$8C,$D4
LD3CD:
    LDA $0604                   ; D3CD
    CMP #$17                    ; D3D0
    BNE LD3D7                   ; D3D2
    JMP LD3DA                   ; D3D4
LD3D7:
    JMP LD48C                   ; D3D7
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
    JSR $A9F0                   ; D473
    CLC                         ; D476
    DEC $0602                   ; D477
    JMP LD48C                   ; D47A
LD47D:
    LDA #$17                    ; D47D
    LDX $0623                   ; D47F
    LDY $0625                   ; D482
    JSR $AACD                   ; D485
    CLC                         ; D488
    INC $0D7D                   ; D489
LD48C:
    JMP LCE05                   ; D48C
LD48F:
    JSR $AB4C                   ; D48F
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
    LDA $B284,X                 ; D4BF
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
    LDA $B284,X                 ; D50F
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
    .incbin "baserom.bin", $3BD5EB, $0A15   ; never accessed in recorded play
