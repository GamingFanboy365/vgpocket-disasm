; Lawn Gems -- bank $1EE, file $3DC000-$3DDFFF, CPU $C000-$DFFF
; code 4717 bytes, CPU data 1510, graphics 0, untouched 3854
.segment "BANK_1EE"

    .byte $0C
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$21,$00,$08,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $18,$00,$39,$00,$09,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $19,$00,$0B,$00,$00,$00,$3D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$29,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$07,$00,$08,$00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$27,$00,$19,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $3D,$00,$16,$00,$29,$00,$39,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $18,$00,$00,$00
LC101:
    .byte $21
LC102:
    .byte $00,$1D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    LDA #$00                    ; C11D
    STA $7E                     ; C11F
    LDA #$00                    ; C121
    STA $7F                     ; C123
    LDA #$80                    ; C125
    STA $87                     ; C127
    LDA PadHeld                 ; C129
    AND #$01                    ; C12B
    BEQ LC133                   ; C12D
    LDA #$02                    ; C12F
    STA $7F                     ; C131
LC133:
    LDA PadHeld                 ; C133
    AND #$02                    ; C135
    BEQ LC13D                   ; C137
    LDA #$FE                    ; C139
    STA $7F                     ; C13B
LC13D:
    LDA PadHeld                 ; C13D
    AND #$04                    ; C13F
    BEQ LC147                   ; C141
    LDA #$02                    ; C143
    STA $7E                     ; C145
LC147:
    LDA PadHeld                 ; C147
    AND #$08                    ; C149
    BEQ LC151                   ; C14B
    LDA #$FE                    ; C14D
    STA $7E                     ; C14F
LC151:
    RTS                         ; C151
RunStateMachineBanked:
; maps bank $0A at $A000 and calls RunStateMachine ($ABE2); called from the main loop
    LDA #$0A                    ; C152
    STA AddrA000Bank            ; C154
    JSR MapRomA000              ; C156
    JSR RunStateMachine         ; C159
    RTS                         ; C15C
LoadStage:
    LDA #$00                    ; C15D
    STA $87                     ; C15F
    LDA PPUCTRL_Shadow          ; C161
    AND #$7F                    ; C163
    STA PPUCTRL                 ; C165
    LDA PPUMASK_Shadow          ; C168
    AND #$F7                    ; C16A
    AND #$EF                    ; C16C
    STA PPUMASK                 ; C16E
    JSR ClearPaletteBuffer      ; C171
    JSR WaitVBlankStart         ; C174
    JSR UploadPalette           ; C177
    LDA Reg4106_Shadow          ; C17A
    STA VT_4106                 ; C17C
    LDA $52                     ; C17F
    ASL A                       ; C181
    TAY                         ; C182
    LDA LC001,Y                 ; C183
    STA $04                     ; C186
    LDA LC001+1,Y               ; C188
    STA $05                     ; C18B
    BCC LC199                   ; C18D
    LDA LC101,Y                 ; C18F
    STA $04                     ; C192
    LDA LC102,Y                 ; C194
    STA $05                     ; C197
LC199:
    LDY #$00                    ; C199
    LDA ($04),Y                 ; C19B
    STA $4A                     ; C19D
    INY                         ; C19F
    LDA ($04),Y                 ; C1A0
    STA $4B                     ; C1A2
    INY                         ; C1A4
    LDA ($04),Y                 ; C1A5
    STA $57                     ; C1A7
    INY                         ; C1A9
    LDA ($04),Y                 ; C1AA
    STA $56                     ; C1AC
    INY                         ; C1AE
    LDA ($04),Y                 ; C1AF
    STA $4C                     ; C1B1
    INY                         ; C1B3
    LDA ($04),Y                 ; C1B4
    STA $4D                     ; C1B6
    INY                         ; C1B8
    LDA ($04),Y                 ; C1B9
    STA $53                     ; C1BB
    INY                         ; C1BD
    LDA ($04),Y                 ; C1BE
    STA $54                     ; C1C0
    INY                         ; C1C2
    LDA ($04),Y                 ; C1C3
    STA $4E                     ; C1C5
    INY                         ; C1C7
    LDA ($04),Y                 ; C1C8
    STA $4F                     ; C1CA
    INY                         ; C1CC
    LDA ($04),Y                 ; C1CD
    STA $50                     ; C1CF
    INY                         ; C1D1
    LDA ($04),Y                 ; C1D2
    STA $51                     ; C1D4
    LDA Reg2010_Shadow          ; C1D6
    AND #$6D                    ; C1D8
    ORA #$04                    ; C1DA
    ORA $4B                     ; C1DC
    STA Reg2010_Shadow          ; C1DE
    STA VT_GFXCTRL1             ; C1E0
    LDA Reg2010_Shadow          ; C1E3
    AND #$10                    ; C1E5
    BEQ LC1FF                   ; C1E7
    LDA LaunchChrBase           ; C1E9
    CLC                         ; C1EB
    ADC #$00                    ; C1EC
    ASL A                       ; C1EE
    CLC                         ; C1EF
    ADC $4C                     ; C1F0
    STA $4C                     ; C1F2
    LDA LaunchChrBase           ; C1F4
    CLC                         ; C1F6
    ADC #$00                    ; C1F7
    ASL A                       ; C1F9
    CLC                         ; C1FA
    ADC $4D                     ; C1FB
    STA $4D                     ; C1FD
LC1FF:
    LDA Reg2010_Shadow          ; C1FF
    AND #$10                    ; C201
    BNE LC221                   ; C203
    LDA LaunchChrBase           ; C205
    CLC                         ; C207
    ADC #$00                    ; C208
    ASL A                       ; C20A
    ASL A                       ; C20B
    ASL A                       ; C20C
    ASL A                       ; C20D
    CLC                         ; C20E
    ADC $4C                     ; C20F
    STA $4C                     ; C211
    LDA LaunchChrBase           ; C213
    CLC                         ; C215
    ADC #$00                    ; C216
    ASL A                       ; C218
    ASL A                       ; C219
    ASL A                       ; C21A
    ASL A                       ; C21B
    CLC                         ; C21C
    ADC $4D                     ; C21D
    STA $4D                     ; C21F
LC221:
    LDA $4C                     ; C221
    STA ChrBank0000             ; C223
    LDA $4D                     ; C225
    STA ChrBank0800             ; C227
    JSR WriteChrBanks           ; C229
    LDA Reg2018_Shadow          ; C22C
    AND #$F7                    ; C22E
    ORA $53                     ; C230
    STA Reg2018_Shadow          ; C232
    STA VT_CHR_VA18             ; C234
    JSR DrawStageNametables     ; C237
    LDA $50                     ; C23A
    STA $04                     ; C23C
    LDA $51                     ; C23E
    STA $05                     ; C240
    LDY #$00                    ; C242
    LDX #$00                    ; C244
LC246:
    LDA ($04),Y                 ; C246
    STA PaletteBuffer,X         ; C248
    INY                         ; C24B
    LDA ($04),Y                 ; C24C
    STA $0480,X                 ; C24E
    INY                         ; C251
    INX                         ; C252
    CPX #$10                    ; C253
    BNE LC246                   ; C255
    LDX #$00                    ; C257
LC259:
    LDA ($04),Y                 ; C259
    STA $0420,X                 ; C25B
    INY                         ; C25E
    LDA ($04),Y                 ; C25F
    STA $04A0,X                 ; C261
    INY                         ; C264
    INX                         ; C265
    CPX #$10                    ; C266
    BNE LC259                   ; C268
    LDX #$00                    ; C26A
LC26C:
    LDA ($04),Y                 ; C26C
    STA $0440,X                 ; C26E
    INY                         ; C271
    LDA ($04),Y                 ; C272
    STA $04C0,X                 ; C274
    INY                         ; C277
    INX                         ; C278
    CPX #$10                    ; C279
    BNE LC26C                   ; C27B
    LDX #$00                    ; C27D
LC27F:
    LDA ($04),Y                 ; C27F
    STA $0460,X                 ; C281
    INY                         ; C284
    LDA ($04),Y                 ; C285
    STA $04E0,X                 ; C287
    INY                         ; C28A
    INX                         ; C28B
    CPX #$10                    ; C28C
    BNE LC27F                   ; C28E
    LDA PaletteBuffer           ; C290
    STA $0408                   ; C293
    STA $0410                   ; C296
    STA $0418                   ; C299
    LDA $55                     ; C29C
    AND #$03                    ; C29E
    STA $0F                     ; C2A0
    LDA PPUCTRL_Shadow          ; C2A2
    AND #$FC                    ; C2A4
    ORA $0F                     ; C2A6
    STA PPUCTRL_Shadow          ; C2A8
    LDA $58                     ; C2AA
    AND #$0F                    ; C2AC
    ASL A                       ; C2AE
    ASL A                       ; C2AF
    ASL A                       ; C2B0
    ASL A                       ; C2B1
    STA ScrollY                 ; C2B2
    LDA $59                     ; C2B4
    AND #$0F                    ; C2B6
    ASL A                       ; C2B8
    ASL A                       ; C2B9
    ASL A                       ; C2BA
    ASL A                       ; C2BB
    STA ScrollX                 ; C2BC
    LDA $58                     ; C2BE
    AND #$10                    ; C2C0
    LSR A                       ; C2C2
    LSR A                       ; C2C3
    LSR A                       ; C2C4
    STA $0F                     ; C2C5
    LDA $59                     ; C2C7
    AND #$10                    ; C2C9
    LSR A                       ; C2CB
    LSR A                       ; C2CC
    LSR A                       ; C2CD
    LSR A                       ; C2CE
    ORA $0F                     ; C2CF
    CLC                         ; C2D1
    ADC #$00                    ; C2D2
    AND #$03                    ; C2D4
    STA $0F                     ; C2D6
    LDA PPUCTRL_Shadow          ; C2D8
    AND #$FC                    ; C2DA
    ORA $0F                     ; C2DC
    STA PPUCTRL_Shadow          ; C2DE
    JSR WaitVBlankStart         ; C2E0
    JSR UploadPalette           ; C2E3
    LDA ScrollX                 ; C2E6
    STA PPUSCROLL               ; C2E8
    LDA ScrollY                 ; C2EB
    STA PPUSCROLL               ; C2ED
    LDA Reg2010_Shadow          ; C2F0
    STA VT_GFXCTRL1             ; C2F2
    LDA PPUCTRL_Shadow          ; C2F5
    STA PPUCTRL                 ; C2F7
    LDA PPUMASK_Shadow          ; C2FA
    STA PPUMASK                 ; C2FC
    RTS                         ; C2FF
DrawStageNametables:
    LDA $4A                     ; C300
    AND #$03                    ; C302
    JSR JumpTableA              ; C304
    .word DrawNametablesLayout0 ; C307
    .word DrawNametablesLayout1 ; C309
    .word DrawNametablesLayout2 ; C30B
    .word DrawNametablesLayout3 ; C30D
DrawNametablesLayout0:
    LDA #$00                    ; C30F
    STA $17                     ; C311
    LDA #$00                    ; C313
    STA $00                     ; C315
    LDA #$20                    ; C317
    STA $01                     ; C319
    JSR DrawNametable           ; C31B
    RTS                         ; C31E
DrawNametablesLayout1:
    LDA #$00                    ; C31F
    STA $17                     ; C321
    LDA #$00                    ; C323
    STA $00                     ; C325
    LDA #$20                    ; C327
    STA $01                     ; C329
    JSR DrawNametable           ; C32B
    LDA #$01                    ; C32E
    STA $17                     ; C330
    LDA #$00                    ; C332
    STA $00                     ; C334
    LDA #$2C                    ; C336
    STA $01                     ; C338
    JSR DrawNametable           ; C33A
    RTS                         ; C33D
DrawNametablesLayout2:
    LDA #$00                    ; C33E
    STA $17                     ; C340
    LDA #$00                    ; C342
    STA $00                     ; C344
    LDA #$20                    ; C346
    STA $01                     ; C348
    JSR DrawNametable           ; C34A
    LDA #$01                    ; C34D
    STA $17                     ; C34F
    LDA #$00                    ; C351
    STA $00                     ; C353
    LDA #$2C                    ; C355
    STA $01                     ; C357
    JSR DrawNametable           ; C359
    RTS                         ; C35C
DrawNametablesLayout3:
    LDA #$00                    ; C35D
    STA $17                     ; C35F
    LDA #$00                    ; C361
    STA $00                     ; C363
    LDA #$20                    ; C365
    STA $01                     ; C367
    JSR DrawNametable           ; C369
    RTS                         ; C36C
DrawNametable:
    LDA $4E                     ; C36D
    CLC                         ; C36F
    ADC $17                     ; C370
    STA $06                     ; C372
    LDA $4F                     ; C374
    ADC #$00                    ; C376
    STA $07                     ; C378
    LSR $06                     ; C37A
    ROR $07                     ; C37C
    LSR $06                     ; C37E
    ROR $07                     ; C380
    LSR $06                     ; C382
    ROR $07                     ; C384
    LDA #$04                    ; C386
    CLC                         ; C388
    ADC $06                     ; C389
    STA $02                     ; C38B
    LDA #$00                    ; C38D
    CLC                         ; C38F
    ADC $07                     ; C390
    STA $03                     ; C392
    LDA $02                     ; C394
    ASL A                       ; C396
    STA Addr8000Bank            ; C397
    JSR MapRom8000              ; C399
    LDA $4E                     ; C39C
    CLC                         ; C39E
    ADC $17                     ; C39F
    AND #$07                    ; C3A1
    STA $07                     ; C3A3
    LDA $4F                     ; C3A5
    ADC #$00                    ; C3A7
    STA $06                     ; C3A9
    ASL $07                     ; C3AB
    ASL $07                     ; C3AD
    LDA $07                     ; C3AF
    CLC                         ; C3B1
    ADC #$80                    ; C3B2
    STA $05                     ; C3B4
    LDA $06                     ; C3B6
    STA $04                     ; C3B8
    LDA $01                     ; C3BA
    STA PPUADDR                 ; C3BC
    LDA $00                     ; C3BF
    STA PPUADDR                 ; C3C1
    LDA #$00                    ; C3C4
    STA $06                     ; C3C6
    LDA #$04                    ; C3C8
    STA $07                     ; C3CA
    LDY #$00                    ; C3CC
LC3CE:
    LDA ($04),Y                 ; C3CE
    STA PPUDATA                 ; C3D0
    LDA $04                     ; C3D3
    CLC                         ; C3D5
    ADC #$01                    ; C3D6
    STA $04                     ; C3D8
    LDA $05                     ; C3DA
    ADC #$00                    ; C3DC
    STA $05                     ; C3DE
    LDA $06                     ; C3E0
    SEC                         ; C3E2
    SBC #$01                    ; C3E3
    STA $06                     ; C3E5
    LDA $07                     ; C3E7
    SBC #$00                    ; C3E9
    STA $07                     ; C3EB
    LDA $06                     ; C3ED
    ORA $07                     ; C3EF
    BNE LC3CE                   ; C3F1
    LDA $04                     ; C3F3
    SEC                         ; C3F5
    SBC #$40                    ; C3F6
    STA $04                     ; C3F8
    LDA $05                     ; C3FA
    SBC #$00                    ; C3FC
    STA $05                     ; C3FE
    LDA $01                     ; C400
    AND #$04                    ; C402
    STA $00                     ; C404
    LDA $01                     ; C406
    AND #$08                    ; C408
    LSR A                       ; C40A
    ORA $00                     ; C40B
    ASL A                       ; C40D
    ASL A                       ; C40E
    ASL A                       ; C40F
    ASL A                       ; C410
    TAX                         ; C411
    LDY #$00                    ; C412
LC414:
    LDA ($04),Y                 ; C414
    STA $0140,X                 ; C416
    INX                         ; C419
    INY                         ; C41A
    CPY #$40                    ; C41B
    BNE LC414                   ; C41D
    RTS                         ; C41F
QueueScreenBlockX2:
    TYA                         ; C420
    PHA                         ; C421
    TXA                         ; C422
    PHA                         ; C423
    LSR $05                     ; C424
    ROR $04                     ; C426
    LSR $03                     ; C428
    ROR $02                     ; C42A
    LDA $05                     ; C42C
    LSR A                       ; C42E
    LSR A                       ; C42F
    CLC                         ; C430
    ADC $4E                     ; C431
    LSR A                       ; C433
    LSR A                       ; C434
    LSR A                       ; C435
    CLC                         ; C436
    ADC #$04                    ; C437
    ASL A                       ; C439
    STA Addr8000Bank            ; C43A
    JSR MapRom8000              ; C43C
    LDA $05                     ; C43F
    AND #$03                    ; C441
    STA $01                     ; C443
    LDA $05                     ; C445
    LSR A                       ; C447
    LSR A                       ; C448
    CLC                         ; C449
    ADC $4E                     ; C44A
    AND #$07                    ; C44C
    ASL A                       ; C44E
    ASL A                       ; C44F
    CLC                         ; C450
    ADC $01                     ; C451
    CLC                         ; C453
    ADC #$80                    ; C454
    STA $05                     ; C456
    LDA $03                     ; C458
    CLC                         ; C45A
    AND #$0F                    ; C45B
    ADC #$20                    ; C45D
    STA $03                     ; C45F
    LDX #$00                    ; C461
LC463:
    LDY #$00                    ; C463
    TXA                         ; C465
    PHA                         ; C466
    LDX VramQueueWrite          ; C467
    LDA $03                     ; C469
    STA VramQueue,X             ; C46B
    INX                         ; C46E
    LDA $02                     ; C46F
    STA VramQueue,X             ; C471
    INX                         ; C474
    LDA $06                     ; C475
    SEC                         ; C477
    SBC #$01                    ; C478
    ORA #$40                    ; C47A
    STA VramQueue,X             ; C47C
    INX                         ; C47F
LC480:
    LDA ($04),Y                 ; C480
    STA VramQueue,X             ; C482
    INX                         ; C485
    INY                         ; C486
    CPY $06                     ; C487
    BNE LC480                   ; C489
    STX VramQueueWrite          ; C48B
    PLA                         ; C48D
    TAX                         ; C48E
    LDA $04                     ; C48F
    CLC                         ; C491
    ADC #$20                    ; C492
    STA $04                     ; C494
    LDA $05                     ; C496
    ADC #$00                    ; C498
    STA $05                     ; C49A
    LDA $02                     ; C49C
    CLC                         ; C49E
    ADC #$20                    ; C49F
    STA $02                     ; C4A1
    LDA $03                     ; C4A3
    ADC #$00                    ; C4A5
    STA $03                     ; C4A7
    INX                         ; C4A9
    CPX $07                     ; C4AA
    BNE LC463                   ; C4AC
    PLA                         ; C4AE
    TAX                         ; C4AF
    PLA                         ; C4B0
    TAY                         ; C4B1
    RTS                         ; C4B2
QueueScreenBlockX2_2:
    TYA                         ; C4B3
    PHA                         ; C4B4
    TXA                         ; C4B5
    PHA                         ; C4B6
    LSR $05                     ; C4B7
    ROR $04                     ; C4B9
    LSR $03                     ; C4BB
    ROR $02                     ; C4BD
    LDA $05                     ; C4BF
    LSR A                       ; C4C1
    LSR A                       ; C4C2
    CLC                         ; C4C3
    ADC $4E                     ; C4C4
    LSR A                       ; C4C6
    LSR A                       ; C4C7
    LSR A                       ; C4C8
    CLC                         ; C4C9
    ADC #$04                    ; C4CA
    ASL A                       ; C4CC
    STA Addr8000Bank            ; C4CD
    JSR MapRom8000              ; C4CF
    LDX #$00                    ; C4D2
CopyScreenAttributeRow:
    LDY #$00                    ; C4D4
CopyScreenAttribute:
    TYA                         ; C4D6
    PHA                         ; C4D7
    STA $17                     ; C4D8
    CLC                         ; C4DA
    ADC $04                     ; C4DB
    STA $00                     ; C4DD
    LDA $05                     ; C4DF
    ADC #$00                    ; C4E1
    AND #$03                    ; C4E3
    STA $01                     ; C4E5
    LSR $01                     ; C4E7
    ROR $00                     ; C4E9
    LSR $01                     ; C4EB
    ROR $00                     ; C4ED
    LSR $01                     ; C4EF
    ROR $00                     ; C4F1
    LSR $01                     ; C4F3
    ROR $00                     ; C4F5
    LSR $01                     ; C4F7
    ROR $00                     ; C4F9
    LSR $01                     ; C4FB
    ROR $00                     ; C4FD
    LSR $01                     ; C4FF
    ROR $00                     ; C501
    ASL $00                     ; C503
    ASL $00                     ; C505
    ASL $00                     ; C507
    LDA $04                     ; C509
    CLC                         ; C50B
    ADC $17                     ; C50C
    AND #$1F                    ; C50E
    LSR A                       ; C510
    LSR A                       ; C511
    CLC                         ; C512
    ADC $00                     ; C513
    CLC                         ; C515
    ADC #$C0                    ; C516
    STA $00                     ; C518
    LDA #$03                    ; C51A
    STA $01                     ; C51C
    LDA $05                     ; C51E
    LSR A                       ; C520
    LSR A                       ; C521
    CLC                         ; C522
    ADC $4E                     ; C523
    AND #$07                    ; C525
    ASL A                       ; C527
    ASL A                       ; C528
    CLC                         ; C529
    ADC $01                     ; C52A
    CLC                         ; C52C
    ADC #$80                    ; C52D
    STA $01                     ; C52F
    LDY #$00                    ; C531
    LDA ($00),Y                 ; C533
    STA $0E                     ; C535
    LDA $04                     ; C537
    CLC                         ; C539
    ADC $17                     ; C53A
    AND #$40                    ; C53C
    LSR A                       ; C53E
    LSR A                       ; C53F
    LSR A                       ; C540
    LSR A                       ; C541
    LSR A                       ; C542
    STA $0F                     ; C543
    LDA $04                     ; C545
    CLC                         ; C547
    ADC $17                     ; C548
    AND #$02                    ; C54A
    LSR A                       ; C54C
    CLC                         ; C54D
    ADC $0F                     ; C54E
    TAY                         ; C550
    LDA $0E                     ; C551
    AND LC645,Y                 ; C553
CopyScreenAttributeShift:
    CPY #$00                    ; C556
    BEQ LC560                   ; C558
    LSR A                       ; C55A
    LSR A                       ; C55B
    DEY                         ; C55C
    JMP CopyScreenAttributeShift; C55D
LC560:
    STA $0F                     ; C560
    PLA                         ; C562
    TAY                         ; C563
    CLC                         ; C564
    ADC $02                     ; C565
    STA $00                     ; C567
    LDA $03                     ; C569
    ADC #$00                    ; C56B
    AND #$03                    ; C56D
    STA $01                     ; C56F
    TXA                         ; C571
    PHA                         ; C572
    TYA                         ; C573
    PHA                         ; C574
    LSR $01                     ; C575
    ROR $00                     ; C577
    LSR $01                     ; C579
    ROR $00                     ; C57B
    LSR $01                     ; C57D
    ROR $00                     ; C57F
    LSR $01                     ; C581
    ROR $00                     ; C583
    LSR $01                     ; C585
    ROR $00                     ; C587
    LSR $01                     ; C589
    ROR $00                     ; C58B
    LSR $01                     ; C58D
    ROR $00                     ; C58F
    ASL $00                     ; C591
    ASL $00                     ; C593
    ASL $00                     ; C595
    LDA $02                     ; C597
    CLC                         ; C599
    ADC $17                     ; C59A
    AND #$1F                    ; C59C
    LSR A                       ; C59E
    LSR A                       ; C59F
    CLC                         ; C5A0
    ADC $00                     ; C5A1
    STA $00                     ; C5A3
    LDA $03                     ; C5A5
    AND #$04                    ; C5A7
    ASL A                       ; C5A9
    ASL A                       ; C5AA
    ASL A                       ; C5AB
    ASL A                       ; C5AC
    CLC                         ; C5AD
    ADC $00                     ; C5AE
    TAX                         ; C5B0
    LDA $03                     ; C5B1
    AND #$FC                    ; C5B3
    CLC                         ; C5B5
    ADC #$03                    ; C5B6
    CLC                         ; C5B8
    ADC #$20                    ; C5B9
    STA $01                     ; C5BB
    LDA $00                     ; C5BD
    CLC                         ; C5BF
    ADC #$C0                    ; C5C0
    STA $00                     ; C5C2
    LDA $02                     ; C5C4
    CLC                         ; C5C6
    ADC $17                     ; C5C7
    AND #$40                    ; C5C9
    LSR A                       ; C5CB
    LSR A                       ; C5CC
    LSR A                       ; C5CD
    LSR A                       ; C5CE
    LSR A                       ; C5CF
    STA $0E                     ; C5D0
    LDA $02                     ; C5D2
    CLC                         ; C5D4
    ADC $17                     ; C5D5
    AND #$02                    ; C5D7
    LSR A                       ; C5D9
    CLC                         ; C5DA
    ADC $0E                     ; C5DB
    ASL A                       ; C5DD
    ASL A                       ; C5DE
    CLC                         ; C5DF
    ADC $0F                     ; C5E0
    TAY                         ; C5E2
    LDA $0140,X                 ; C5E3
    AND LC659,Y                 ; C5E6
    ORA LC649,Y                 ; C5E9
    STA $0140,X                 ; C5EC
    LDA $0140,X                 ; C5EF
    STA $0E                     ; C5F2
    LDX VramQueueWrite          ; C5F4
    LDA $01                     ; C5F6
    STA VramQueue,X             ; C5F8
    INX                         ; C5FB
    LDA $00                     ; C5FC
    STA VramQueue,X             ; C5FE
    INX                         ; C601
    LDA #$40                    ; C602
    STA VramQueue,X             ; C604
    INX                         ; C607
    LDA $0E                     ; C608
    STA VramQueue,X             ; C60A
    INX                         ; C60D
    STX VramQueueWrite          ; C60E
    PLA                         ; C610
    TAY                         ; C611
    PLA                         ; C612
    TAX                         ; C613
    INY                         ; C614
    INY                         ; C615
    CPY $06                     ; C616
    BEQ LC61D                   ; C618
    JMP CopyScreenAttribute     ; C61A
LC61D:
    LDA $04                     ; C61D
    CLC                         ; C61F
    ADC #$40                    ; C620
    STA $04                     ; C622
    LDA $05                     ; C624
    ADC #$00                    ; C626
    STA $05                     ; C628
    LDA $02                     ; C62A
    CLC                         ; C62C
    ADC #$40                    ; C62D
    STA $02                     ; C62F
    LDA $03                     ; C631
    ADC #$00                    ; C633
    STA $03                     ; C635
    INX                         ; C637
    INX                         ; C638
    CPX $07                     ; C639
    BEQ LC640                   ; C63B
    JMP CopyScreenAttributeRow  ; C63D
LC640:
    PLA                         ; C640
    TAX                         ; C641
    PLA                         ; C642
    TAY                         ; C643
    RTS                         ; C644
LC645:
    .byte $03,$0C,$30,$C0
LC649:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LC659:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
HitCenterOfX:
    JSR HitCenterYOfX           ; C669
    JSR HitCenterXOfX           ; C66C
    RTS                         ; C66F
HitCenterYOfX:
    LDA $0A80,X                 ; C670
    CLC                         ; C673
    ADC $0A60,X                 ; C674
    LSR A                       ; C677
    STA $0E                     ; C678
    LDA EVTYPosiL,X             ; C67A
    SEC                         ; C67D
    SBC $0A60,X                 ; C67E
    STA $12                     ; C681
    LDA $0850,X                 ; C683
    SBC #$00                    ; C686
    STA $13                     ; C688
    LDA $12                     ; C68A
    CLC                         ; C68C
    ADC $0E                     ; C68D
    STA $12                     ; C68F
    LDA $13                     ; C691
    ADC #$00                    ; C693
    STA $13                     ; C695
    RTS                         ; C697
HitCenterXOfX:
    LDA $0A90,X                 ; C698
    CLC                         ; C69B
    ADC $0A70,X                 ; C69C
    LSR A                       ; C69F
    STA $10                     ; C6A0
    LDA EVTXPosiL,X             ; C6A2
    SEC                         ; C6A5
    SBC $0A70,X                 ; C6A6
    STA $14                     ; C6A9
    LDA $0880,X                 ; C6AB
    SBC #$00                    ; C6AE
    STA $15                     ; C6B0
    LDA $14                     ; C6B2
    CLC                         ; C6B4
    ADC $10                     ; C6B5
    STA $14                     ; C6B7
    LDA $15                     ; C6B9
    ADC #$00                    ; C6BB
    STA $15                     ; C6BD
    RTS                         ; C6BF
HitCenterOfY:
    JSR HitCenterYOfY           ; C6C0
    JSR HitCenterXOfY           ; C6C3
    RTS                         ; C6C6
HitCenterYOfY:
    LDA $0A80,Y                 ; C6C7
    CLC                         ; C6CA
    ADC $0A60,Y                 ; C6CB
    LSR A                       ; C6CE
    STA $00                     ; C6CF
    LDA EVTYPosiL,Y             ; C6D1
    SEC                         ; C6D4
    SBC $0A60,Y                 ; C6D5
    STA $06                     ; C6D8
    LDA $0850,Y                 ; C6DA
    SBC #$00                    ; C6DD
    STA $07                     ; C6DF
    LDA $06                     ; C6E1
    CLC                         ; C6E3
    ADC $00                     ; C6E4
    STA $06                     ; C6E6
    LDA $07                     ; C6E8
    ADC #$00                    ; C6EA
    STA $07                     ; C6EC
    RTS                         ; C6EE
HitCenterXOfY:
    LDA $0A90,Y                 ; C6EF
    CLC                         ; C6F2
    ADC $0A70,Y                 ; C6F3
    LSR A                       ; C6F6
    STA $04                     ; C6F7
    LDA EVTXPosiL,Y             ; C6F9
    SEC                         ; C6FC
    SBC $0A70,Y                 ; C6FD
    STA $02                     ; C700
    LDA $0880,Y                 ; C702
    SBC #$00                    ; C705
    STA $03                     ; C707
    LDA $02                     ; C709
    CLC                         ; C70B
    ADC $04                     ; C70C
    STA $02                     ; C70E
    LDA $03                     ; C710
    ADC #$00                    ; C712
    STA $03                     ; C714
    RTS                         ; C716
TestHitOverlap:
    LDA $0E                     ; C717
    CLC                         ; C719
    ADC $00                     ; C71A
    STA $00                     ; C71C
    LDA $10                     ; C71E
    CLC                         ; C720
    ADC $04                     ; C721
    STA $04                     ; C723
    LDA $12                     ; C725
    SEC                         ; C727
    SBC $06                     ; C728
    STA $06                     ; C72A
    LDA $13                     ; C72C
    SBC $07                     ; C72E
    STA $07                     ; C730
    BPL LC745                   ; C732
    LDA $06                     ; C734
    EOR #$FF                    ; C736
    CLC                         ; C738
    ADC #$01                    ; C739
    STA $06                     ; C73B
    LDA $07                     ; C73D
    EOR #$FF                    ; C73F
    ADC #$00                    ; C741
    STA $07                     ; C743
LC745:
    LDA $14                     ; C745
    SEC                         ; C747
    SBC $02                     ; C748
    STA $02                     ; C74A
    LDA $15                     ; C74C
    SBC $03                     ; C74E
    STA $03                     ; C750
    BPL LC765                   ; C752
    LDA $02                     ; C754
    EOR #$FF                    ; C756
    CLC                         ; C758
    ADC #$01                    ; C759
    STA $02                     ; C75B
    LDA $03                     ; C75D
    EOR #$FF                    ; C75F
    ADC #$00                    ; C761
    STA $03                     ; C763
LC765:
    LDA $07                     ; C765
    BNE LC778                   ; C767
    LDA $03                     ; C769
    BNE LC778                   ; C76B
    LDA $00                     ; C76D
    CMP $06                     ; C76F
    BCC LC779                   ; C771
    LDA $04                     ; C773
    CMP $02                     ; C775
    RTS                         ; C777
LC778:
    CLC                         ; C778
LC779:
    RTS                         ; C779
RecordHit:
    TXA                         ; C77A
    ORA #$40                    ; C77B
    STA $09E0,Y                 ; C77D
    TYA                         ; C780
    ORA #$40                    ; C781
    STA $09E0,X                 ; C783
    LDA $09B0,X                 ; C786
    CMP #$FF                    ; C789
    BEQ LC798                   ; C78B
    SEC                         ; C78D
    SBC $09C0,Y                 ; C78E
    BCS LC795                   ; C791
    LDA #$00                    ; C793
LC795:
    STA $09B0,X                 ; C795
LC798:
    LDA $09B0,Y                 ; C798
    CMP #$FF                    ; C79B
    BEQ LC7AA                   ; C79D
    SEC                         ; C79F
    SBC $09C0,X                 ; C7A0
    BCS LC7A7                   ; C7A3
    LDA #$00                    ; C7A5
LC7A7:
    STA $09B0,Y                 ; C7A7
LC7AA:
    RTS                         ; C7AA
    LDX #$00                    ; C7AB
LC7AD:
    LDA $09D0,X                 ; C7AD
    AND #$0F                    ; C7B0
    BEQ LC7D7                   ; C7B2
    JSR HitCenterOfX            ; C7B4
    LDY #$0F                    ; C7B7
LC7B9:
    TYA                         ; C7B9
    EOR FrameCounter            ; C7BA
    AND #$01                    ; C7BC
    BNE LC7D2                   ; C7BE
    LDA $09D0,Y                 ; C7C0
    AND #$0F                    ; C7C3
    BEQ LC7D2                   ; C7C5
    JSR HitCenterOfY            ; C7C7
    JSR TestHitOverlap          ; C7CA
    BCC LC7D2                   ; C7CD
    JSR RecordHit               ; C7CF
LC7D2:
    INY                         ; C7D2
    CPY #$0F                    ; C7D3
    BNE LC7B9                   ; C7D5
LC7D7:
    INX                         ; C7D7
    CPX #$02                    ; C7D8
    BNE LC7AD                   ; C7DA
    RTS                         ; C7DC
CheckHitsSlots0to1vs2to8:
; objects 0-1 with a hit class ($09D0) against objects 2-8 (alternate frames): HitCenterOfX/Y, TestHitOverlap, RecordHit
    LDX #$00                    ; C7DD
LC7DF:
    LDA $09D0,X                 ; C7DF
    AND #$0F                    ; C7E2
    BEQ LC809                   ; C7E4
    JSR HitCenterOfX            ; C7E6
    LDY #$02                    ; C7E9
LC7EB:
    TYA                         ; C7EB
    EOR FrameCounter            ; C7EC
    AND #$01                    ; C7EE
    BNE LC804                   ; C7F0
    LDA $09D0,Y                 ; C7F2
    AND #$0F                    ; C7F5
    BEQ LC804                   ; C7F7
    JSR HitCenterOfY            ; C7F9
    JSR TestHitOverlap          ; C7FC
    BCC LC804                   ; C7FF
    JSR RecordHit               ; C801
LC804:
    INY                         ; C804
    CPY #$09                    ; C805
    BNE LC7EB                   ; C807
LC809:
    INX                         ; C809
    CPX #$02                    ; C80A
    BNE LC7DF                   ; C80C
    RTS                         ; C80E
CheckHitsSlots0to1vs9to13:
; objects 0-1 against objects 9-13, same test as CheckHitsSlots0to1vs2to8
    LDX #$00                    ; C80F
LC811:
    LDA $09D0,X                 ; C811
    AND #$0F                    ; C814
    BEQ LC83B                   ; C816
    JSR HitCenterOfX            ; C818
    LDY #$09                    ; C81B
LC81D:
    TYA                         ; C81D
    EOR FrameCounter            ; C81E
    AND #$01                    ; C820
    BNE LC836                   ; C822
    LDA $09D0,Y                 ; C824
    AND #$0F                    ; C827
    BEQ LC836                   ; C829
    JSR HitCenterOfY            ; C82B
    JSR TestHitOverlap          ; C82E
    BCC LC836                   ; C831
    JSR RecordHit               ; C833
LC836:
    INY                         ; C836
    CPY #$0E                    ; C837
    BNE LC81D                   ; C839
LC83B:
    INX                         ; C83B
    CPX #$02                    ; C83C
    BNE LC811                   ; C83E
    RTS                         ; C840
    LDX #$02                    ; C841
LC843:
    LDA $09D0,X                 ; C843
    AND #$0F                    ; C846
    BEQ LC86D                   ; C848
    JSR HitCenterOfX            ; C84A
    LDY #$0E                    ; C84D
LC84F:
    TYA                         ; C84F
    EOR FrameCounter            ; C850
    AND #$01                    ; C852
    BNE LC868                   ; C854
    LDA $09D0,Y                 ; C856
    AND #$0F                    ; C859
    BEQ LC868                   ; C85B
    JSR HitCenterOfY            ; C85D
    JSR TestHitOverlap          ; C860
    BCC LC868                   ; C863
    JSR RecordHit               ; C865
LC868:
    INY                         ; C868
    CPY #$0F                    ; C869
    BNE LC84F                   ; C86B
LC86D:
    INX                         ; C86D
    CPX #$09                    ; C86E
    BNE LC843                   ; C870
    RTS                         ; C872
CheckHitsSlots2to8vs9to13:
; objects 2-8 against objects 9-13, same test
    LDX #$02                    ; C873
LC875:
    LDA $09D0,X                 ; C875
    AND #$0F                    ; C878
    BEQ LC89F                   ; C87A
    JSR HitCenterOfX            ; C87C
    LDY #$09                    ; C87F
LC881:
    TYA                         ; C881
    EOR FrameCounter            ; C882
    AND #$01                    ; C884
    BNE LC89A                   ; C886
    LDA $09D0,Y                 ; C888
    AND #$0F                    ; C88B
    BEQ LC89A                   ; C88D
    JSR HitCenterOfY            ; C88F
    JSR TestHitOverlap          ; C892
    BCC LC89A                   ; C895
    JSR RecordHit               ; C897
LC89A:
    INY                         ; C89A
    CPY #$0E                    ; C89B
    BNE LC881                   ; C89D
LC89F:
    INX                         ; C89F
    CPX #$09                    ; C8A0
    BNE LC875                   ; C8A2
    RTS                         ; C8A4
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$E0,$0B,$20,$69
    .byte $C6,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$E0,$0B,$20
    .byte $C0,$C6,$20,$17,$C7,$90,$0B,$20,$7A,$C7,$98,$9D,$E0,$0B,$8A,$99
    .byte $E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$02,$D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; C8E2
LC8E4:
    LDA $09E0,X                 ; C8E4
    AND #$40                    ; C8E7
    BEQ LC8F3                   ; C8E9
    LDA $09E0,X                 ; C8EB
    AND #$BF                    ; C8EE
    STA $09E0,X                 ; C8F0
LC8F3:
    INX                         ; C8F3
    CPX #$10                    ; C8F4
    BNE LC8E4                   ; C8F6
    RTS                         ; C8F8
StateMajor4:
    INC $05E5                   ; C8F9
    LDA $05E5                   ; C8FC
    AND #$07                    ; C8FF
    JSR JumpTableA              ; C901
    .word StartLevel0           ; C904
    .word StartLevel1           ; C906
    .word StartLevel2           ; C908
    .word StartLevel3           ; C90A
    .word StartLevel4           ; C90C
    .word RestartAfterLastLevel ; C90E
StartLevel0:
; StateMajor4 table entry 0 ($05E5 & 7): counters $05D1-$05D5, SpawnPlayer at $0C06/$0C08, spawns type 3, state $20
    LDA #$0A                    ; C910
    STA $05D4                   ; C912
    LDA #$03                    ; C915
    STA $05D5                   ; C917
    LDA #$0B                    ; C91A
    STA $05D1                   ; C91C
    LDA #$05                    ; C91F
    STA $05D2                   ; C921
    LDA #$02                    ; C924
    STA $05D3                   ; C926
    LDA #$98                    ; C929
    STA $0C06                   ; C92B
    LDA #$18                    ; C92E
    STA $0C08                   ; C930
    LDA #$00                    ; C933
    STA $0C09                   ; C935
    STA $0C07                   ; C938
    LDA #$00                    ; C93B
    STA $0C02                   ; C93D
    JSR SpawnPlayer             ; C940
    LDA #$D8                    ; C943
    STA $0C06                   ; C945
    LDA #$D4                    ; C948
    STA $0C08                   ; C94A
    LDA #$00                    ; C94D
    STA $0C09                   ; C94F
    STA $0C07                   ; C952
    JSR SpawnType3Slots2to8     ; C955
    LDA #$20                    ; C958
    JSR SetStateMajor           ; C95A
    RTS                         ; C95D
StartLevel1:
; StateMajor4 table entry 1, as StartLevel0 with other counters and player position
    LDA #$01                    ; C95E
    STA $05D4                   ; C960
    LDA #$03                    ; C963
    STA $05D5                   ; C965
    LDA #$0B                    ; C968
    STA $05D1                   ; C96A
    LDA #$03                    ; C96D
    STA $05D2                   ; C96F
    LDA #$02                    ; C972
    STA $05D3                   ; C974
    LDA #$28                    ; C977
    STA $0C06                   ; C979
    LDA #$18                    ; C97C
    STA $0C08                   ; C97E
    LDA #$00                    ; C981
    STA $0C09                   ; C983
    STA $0C07                   ; C986
    LDA #$00                    ; C989
    STA $0C02                   ; C98B
    JSR SpawnPlayer             ; C98E
    LDA #$D8                    ; C991
    STA $0C06                   ; C993
    LDA #$D4                    ; C996
    STA $0C08                   ; C998
    LDA #$00                    ; C99B
    STA $0C09                   ; C99D
    STA $0C07                   ; C9A0
    JSR SpawnType3Slots2to8     ; C9A3
    LDA #$20                    ; C9A6
    JSR SetStateMajor           ; C9A8
    RTS                         ; C9AB
StartLevel2:
; StateMajor4 table entry 2
    LDA #$03                    ; C9AC
    STA $05D4                   ; C9AE
    LDA #$03                    ; C9B1
    STA $05D5                   ; C9B3
    LDA #$0B                    ; C9B6
    STA $05D1                   ; C9B8
    LDA #$03                    ; C9BB
    STA $05D2                   ; C9BD
    LDA #$02                    ; C9C0
    STA $05D3                   ; C9C2
    LDA #$58                    ; C9C5
    STA $0C06                   ; C9C7
    LDA #$38                    ; C9CA
    STA $0C08                   ; C9CC
    LDA #$00                    ; C9CF
    STA $0C09                   ; C9D1
    STA $0C07                   ; C9D4
    LDA #$00                    ; C9D7
    STA $0C02                   ; C9D9
    JSR SpawnPlayer             ; C9DC
    LDA #$D8                    ; C9DF
    STA $0C06                   ; C9E1
    LDA #$D4                    ; C9E4
    STA $0C08                   ; C9E6
    LDA #$00                    ; C9E9
    STA $0C09                   ; C9EB
    STA $0C07                   ; C9EE
    JSR SpawnType3Slots2to8     ; C9F1
    LDA #$20                    ; C9F4
    JSR SetStateMajor           ; C9F6
    RTS                         ; C9F9
StartLevel3:
; StateMajor4 table entry 3 (its second half was never run in testing)
    LDA #$08                    ; C9FA
    STA $05D4                   ; C9FC
    LDA #$03                    ; C9FF
    STA $05D5                   ; CA01
    LDA #$0B                    ; CA04
    STA $05D1                   ; CA06
    LDA #$03                    ; CA09
    STA $05D2                   ; CA0B
    LDA #$02                    ; CA0E
    STA $05D3                   ; CA10
    LDA #$38                    ; CA13
    STA $0C06                   ; CA15
    LDA #$18                    ; CA18
    STA $0C08                   ; CA1A
    LDA #$00                    ; CA1D
    STA $0C09                   ; CA1F
    STA $0C07                   ; CA22
    LDA #$00                    ; CA25
    STA $0C02                   ; CA27
    JSR SpawnPlayer             ; CA2A
    LDA #$D8                    ; CA2D
    STA $0C06                   ; CA2F
    LDA #$D4                    ; CA32
    STA $0C08                   ; CA34
    LDA #$00                    ; CA37
    STA $0C09                   ; CA39
    STA $0C07                   ; CA3C
    JSR SpawnType3Slots2to8     ; CA3F
    LDA #$20                    ; CA42
    JSR SetStateMajor           ; CA44
    RTS                         ; CA47
StartLevel4:
; StateMajor4 table entry 4
    LDA #$06                    ; CA48
    STA $05D4                   ; CA4A
    LDA #$03                    ; CA4D
    STA $05D5                   ; CA4F
    LDA #$0B                    ; CA52
    STA $05D1                   ; CA54
    LDA #$03                    ; CA57
    STA $05D2                   ; CA59
    LDA #$02                    ; CA5C
    STA $05D3                   ; CA5E
    LDA #$28                    ; CA61
    STA $0C06                   ; CA63
    LDA #$A8                    ; CA66
    STA $0C08                   ; CA68
    LDA #$00                    ; CA6B
    STA $0C09                   ; CA6D
    STA $0C07                   ; CA70
    LDA #$00                    ; CA73
    STA $0C02                   ; CA75
    JSR SpawnPlayer             ; CA78
    LDA #$D8                    ; CA7B
    STA $0C06                   ; CA7D
    LDA #$D4                    ; CA80
    STA $0C08                   ; CA82
    LDA #$00                    ; CA85
    STA $0C09                   ; CA87
    STA $0C07                   ; CA8A
    JSR SpawnType3Slots2to8     ; CA8D
    LDA #$20                    ; CA90
    JSR SetStateMajor           ; CA92
    RTS                         ; CA95
RestartAfterLastLevel:
; StateMajor4 table entry 5: SetStateMajor 0
    LDA #$00                    ; CA96
    JSR SetStateMajor           ; CA98
    RTS                         ; CA9B
CheckPlayerBButton:
; from the player handler: B held once $05DD >= $1E: sound $15, $05C8 = 2, player action 1 (the action that ends in the game-over path when $05C8 = 2)
    LDA $05DD                   ; CA9C
    CMP #$1E                    ; CA9F
    BCC LCAC3                   ; CAA1
    LDA PadHeld                 ; CAA3
    AND #$40                    ; CAA5
    BEQ LCAC3                   ; CAA7
    LDA #$15                    ; CAA9
    STA $0CDF                   ; CAAB
    LDA #$02                    ; CAAE
    STA $05C8                   ; CAB0
    LDA #$01                    ; CAB3
    STA EVTAction,X             ; CAB5
    LDA EVTConvert,X            ; CAB8
    AND #$8F                    ; CABB
    ORA #$80                    ; CABD
    STA EVTConvert,X            ; CABF
    RTS                         ; CAC2
LCAC3:
    RTS                         ; CAC3
LCAC4:
    .byte $C6,$CA,$C8,$CA,$CA,$CA,$D3,$CA,$C0,$01,$00,$00,$00,$00,$52,$BD
    .byte $90,$09,$09,$80,$9D,$90,$09,$A9,$58,$9D,$90,$08,$A9,$80,$9D,$A0
    .byte $08,$20,$EB,$ED,$D0,$09,$20,$D4,$EC,$A9,$40,$20,$5E,$E1,$60,$60
HandleHitByClass4:
; if the object was hit (bit 6 of $09E0) by a hit-class-4 object: clear its class, $0C0A,Y = 1, partner action 1
    LDA $09E0,X                 ; CAF4
    AND #$40                    ; CAF7
    BEQ LCB22                   ; CAF9
    LDA $09E0,X                 ; CAFB
    AND #$3F                    ; CAFE
    TAY                         ; CB00
    LDA $09D0,Y                 ; CB01
    CMP #$04                    ; CB04
    BNE LCB22                   ; CB06
    LDA #$00                    ; CB08
    STA $09D0,Y                 ; CB0A
    LDA #$01                    ; CB0D
    STA $0C0A,Y                 ; CB0F
    LDA #$01                    ; CB12
    STA EVTAction,Y             ; CB14
    LDA EVTConvert,Y            ; CB17
    AND #$8F                    ; CB1A
    ORA #$80                    ; CB1C
    STA EVTConvert,Y            ; CB1E
    RTS                         ; CB21
LCB22:
    RTS                         ; CB22
LCB23:
    .addr LCB25                 ; CB23
LCB25:
    .addr LCB27                 ; CB25
LCB27:
    .addr LCB2B                 ; CB27
    .addr LCB3C                 ; CB29
LCB2B:
    .addr LCB35                 ; CB2B
    .byte $0A,$02,$00,$00,$00,$00,$0B,$11
LCB35:
    JSR CheckAnimLastTick       ; CB35
    BNE LCB3B                   ; CB38
    RTS                         ; CB3A
LCB3B:
    RTS                         ; CB3B
LCB3C:
    .addr LCB48                 ; CB3C
    .byte $08,$04,$00,$00,$00,$00,$55,$56,$57,$58
LCB48:
    JSR CheckAnimLastTick       ; CB48
    BNE LCBA5                   ; CB4B
    JSR ClearObject             ; CB4D
    INC $05E0                   ; CB50
    LDA $05E0                   ; CB53
    CMP #$01                    ; CB56
    BEQ LCB63                   ; CB58
    CMP #$02                    ; CB5A
    BEQ LCB79                   ; CB5C
    CMP #$03                    ; CB5E
    BEQ LCB8F                   ; CB60
    RTS                         ; CB62
LCB63:
    LDA #$C8                    ; CB63
    STA $0C06                   ; CB65
    LDA #$00                    ; CB68
    STA $0C07                   ; CB6A
    STA $0C09                   ; CB6D
    LDA #$78                    ; CB70
    STA $0C08                   ; CB72
    JSR SpawnType11Slots2to8    ; CB75
    RTS                         ; CB78
LCB79:
    LDA #$C8                    ; CB79
    STA $0C06                   ; CB7B
    LDA #$00                    ; CB7E
    STA $0C07                   ; CB80
    STA $0C09                   ; CB83
    LDA #$B8                    ; CB86
    STA $0C08                   ; CB88
    JSR SpawnType11Slots2to8    ; CB8B
    RTS                         ; CB8E
LCB8F:
    LDA #$C8                    ; CB8F
    STA $0C06                   ; CB91
    LDA #$00                    ; CB94
    STA $0C07                   ; CB96
    STA $0C09                   ; CB99
    LDA #$F0                    ; CB9C
    STA $0C08                   ; CB9E
    JSR SpawnType11Slots2to8    ; CBA1
    RTS                         ; CBA4
LCBA5:
    RTS                         ; CBA5
LCBA6:
    .addr LCBA8                 ; CBA6
LCBA8:
    .addr LCBAA                 ; CBA8
LCBAA:
    .addr LCBAE                 ; CBAA
    .addr LCBEB                 ; CBAC
LCBAE:
    .addr LCBB7                 ; CBAE
    .byte $C0,$01,$00,$00,$00,$00,$53
LCBB7:
    LDA EVTSpeed,X              ; CBB7
    ORA #$80                    ; CBBA
    STA EVTSpeed,X              ; CBBC
    LDA #$50                    ; CBBF
    STA EVTDispY,X              ; CBC1
    LDA #$84                    ; CBC4
    STA EVTDispX,X              ; CBC6
    JSR CheckAnimLastTick       ; CBC9
    BNE LCBEA                   ; CBCC
    DEC $061E                   ; CBCE
    LDA $061E                   ; CBD1
    CMP #$00                    ; CBD4
    BEQ LCBE4                   ; CBD6
    JSR ClearAllObjects         ; CBD8
    DEC $05E5                   ; CBDB
    LDA #$40                    ; CBDE
    JSR SetStateMajor           ; CBE0
    RTS                         ; CBE3
LCBE4:
    LDA #$50                    ; CBE4
    JSR SetStateMajor           ; CBE6
    RTS                         ; CBE9
LCBEA:
    RTS                         ; CBEA
LCBEB:
    .addr LCBF4                 ; CBEB
    .byte $C0,$01,$00,$00,$00,$00,$54
LCBF4:
    .byte $BD,$90,$09,$09,$80,$9D,$90,$09,$A9,$70,$9D,$90,$08,$A9,$80,$9D
    .byte $A0,$08,$20,$EB,$ED,$D0,$00,$60
LCC0C:
    .addr LCC0E                 ; CC0C
LCC0E:
    .addr LCC10                 ; CC0E
LCC10:
    .addr LCC12                 ; CC10
LCC12:
    .addr LCC1B                 ; CC12
    .byte $10,$01,$00,$F0,$00,$00,$54
LCC1B:
    LDA EVTYPosiL,X             ; CC1B
    CMP #$7D                    ; CC1E
    BCS LCC2A                   ; CC20
    LDA EVTYPosiL,X             ; CC22
    CMP #$7E                    ; CC25
    BCC LCC2A                   ; CC27
    RTS                         ; CC29
LCC2A:
    LDA $3F                     ; CC2A
    BNE LCC32                   ; CC2C
    .byte $20,$16,$EA,$60
LCC32:
    LDA $08B0,X                 ; CC32
    CMP #$FF                    ; CC35
    BEQ LCC3E                   ; CC37
    LDA #$80                    ; CC39
    STA $3F                     ; CC3B
    RTS                         ; CC3D
LCC3E:
    RTS                         ; CC3E
LCC3F:
    .byte $41,$CC,$43,$CC,$47,$CC,$68,$CC,$52,$CC,$20,$03,$00,$00,$00,$00
    .byte $47,$48,$49,$20,$EB,$ED,$D0,$10,$A9,$01,$9D,$10,$08,$BD,$70,$09
    .byte $29,$8F,$09,$80,$9D,$70,$09,$60,$60,$71,$CC,$20,$01,$00,$00,$00
    .byte $00,$49,$60,$60
LCC73:
    .addr LCC7D                 ; CC73
    .addr LCCC3                 ; CC75
    .addr LCCF9                 ; CC77
    .addr LCD3B                 ; CC79
    .addr LCD49                 ; CC7B
LCC7D:
    .byte $28,$88,$38,$88,$48,$88,$48,$98,$48,$A8,$48,$18,$48,$28,$48,$38
    .byte $48,$48,$48,$58,$68,$58,$78,$58,$88,$58,$98,$58,$A8,$58,$B8,$58
    .byte $78,$18,$78,$28,$78,$38,$98,$A8,$68,$C8,$68,$D8,$68,$E8,$78,$88
    .byte $78,$98,$78,$A8,$78,$B8,$78,$C8,$88,$A8,$A8,$38,$B8,$78,$A8,$78
    .byte $A8,$88,$88,$38,$98,$38
LCCC3:
    .byte $28,$C8,$38,$C8,$58,$18,$58,$28,$58,$38,$58,$48,$58,$58,$58,$68
    .byte $58,$78,$58,$A8,$58,$B8,$58,$C8,$58,$D8,$58,$E8,$68,$A8,$78,$A8
    .byte $78,$D8,$88,$A8,$88,$D8,$98,$68,$98,$78,$98,$A8,$98,$D8,$A8,$78
    .byte $A8,$D8,$A8,$E8,$B8,$78
LCCF9:
    .byte $38,$28,$38,$38,$38,$48,$38,$58,$48,$58,$38,$A8,$38,$B8,$38,$C8
    .byte $48,$C8,$58,$58,$58,$C8,$68,$18,$68,$28,$68,$38,$68,$48,$68,$58
    .byte $68,$78,$68,$88,$68,$98,$68,$A8,$68,$B8,$68,$C8,$78,$B8,$88,$B8
    .byte $88,$C8,$88,$98,$98,$98,$A8,$98,$A8,$B8,$B8,$98,$B8,$B8,$A8,$C8
    .byte $68,$68
LCD3B:
    .byte $58,$38,$68,$38,$78,$38,$88,$38,$98,$38,$A8,$38,$B8,$38
LCD49:
    .byte $38,$48,$38,$58,$38,$68,$38,$78,$38,$88,$38,$98,$38,$A8,$38,$B8
    .byte $38,$C8,$28,$C8,$48,$88,$58,$88,$68,$88,$78,$88,$88,$88,$98,$88
LCD69:
    .addr LCD73                 ; CD69
    .addr LCD79                 ; CD6B
    .addr LCD7F                 ; CD6D
    .addr LCD87                 ; CD6F
    .addr LCDB9                 ; CD71
LCD73:
    .byte $98,$C8,$A8,$C8,$B8,$C8
LCD79:
    .byte $98,$C8,$A8,$C8,$B8,$C8
LCD7F:
    .byte $88,$28,$98,$28,$A8,$28,$B8,$28
LCD87:
    .byte $38,$38,$48,$18,$48,$28,$48,$38,$48,$48,$48,$58,$48,$68,$48,$78
    .byte $48,$88,$48,$98,$48,$B8,$58,$B8,$68,$88,$78,$88,$68,$B8,$78,$B8
    .byte $68,$A8,$A8,$88,$A8,$98,$A8,$A8,$A8,$B8,$A8,$C8,$A8,$D8,$A8,$E8
    .byte $68,$98
LCDB9:
    .byte $28,$28,$38,$28,$78,$28,$88,$28,$98,$28,$A8,$28,$B8,$28,$68,$D8
    .byte $68,$E8,$48,$28,$68,$28
LCDCF:
    .addr LCDD9                 ; CDCF
    .addr LCDF3                 ; CDD1
    .addr LCE1D                 ; CDD3
    .addr LCE37                 ; CDD5
    .addr LCE61                 ; CDD7
LCDD9:
    .byte $28,$58,$28,$68,$28,$D8,$38,$A8,$38,$C8,$68,$88,$88,$28,$48,$E8
    .byte $88,$78,$A8,$A8,$88,$C8,$88,$E8,$B8,$88
LCDF3:
    .byte $28,$28,$28,$68,$28,$B8,$38,$38,$38,$58,$38,$D8,$48,$98,$68,$68
    .byte $68,$78,$68,$C8,$68,$D8,$78,$18,$78,$38,$78,$58,$88,$28,$88,$78
    .byte $B8,$58,$98,$A8,$98,$B8,$A8,$28,$B8,$D8
LCE1D:
    .byte $28,$88,$38,$88,$48,$28,$48,$B8,$48,$D8,$78,$28,$78,$58,$78,$88
    .byte $88,$48,$88,$88,$98,$78,$B8,$58,$A8,$E8
LCE37:
    .byte $28,$28,$28,$58,$28,$68,$38,$78,$38,$98,$38,$A8,$28,$C8,$58,$58
    .byte $58,$78,$58,$C8,$68,$18,$68,$C8,$68,$D8,$78,$48,$78,$A8,$88,$28
    .byte $98,$78,$98,$98,$98,$C8,$98,$D8,$A8,$78
LCE61:
    .byte $28,$48,$28,$E8,$38,$D8,$48,$68,$48,$B8,$48,$A8,$68,$68,$78,$D8
    .byte $88,$58,$98,$78,$98,$98,$98,$C8,$A8,$38,$A8,$58,$B8,$A8,$B8,$B8
    .byte $B8,$C8
LCE83:
    .addr LCE8D                 ; CE83
    .addr LCEA1                 ; CE85
    .addr LCEB5                 ; CE87
    .addr LCEC9                 ; CE89
    .addr LCEDF                 ; CE8B
LCE8D:
    .byte $28,$28,$28,$48,$28,$E8,$28,$C8,$58,$38,$58,$58,$78,$48,$88,$B8
    .byte $98,$E8,$B8,$68
LCEA1:
    .byte $28,$78,$28,$D8,$38,$78,$48,$E8,$68,$18,$68,$28,$78,$C8,$A8,$C8
    .byte $B8,$48,$B8,$E8
LCEB5:
    .byte $48,$38,$48,$48,$58,$78,$48,$E8,$78,$38,$78,$48,$98,$68,$98,$B8
    .byte $A8,$88,$B8,$18
LCEC9:
    .byte $28,$38,$28,$98,$28,$A8,$38,$E8,$58,$18,$58,$48,$58,$98,$58,$D8
    .byte $88,$A8,$98,$88,$B8,$C8
LCEDF:
    .byte $28,$18,$28,$58,$38,$E8,$48,$48,$48,$58,$58,$78,$58,$E8,$78,$98
    .byte $88,$78,$A8,$48,$88,$98
LCEF5:
    .addr LCEFF                 ; CEF5
    .addr LCF09                 ; CEF7
    .addr LCF15                 ; CEF9
    .addr LCF1F                 ; CEFB
    .addr LCF2B                 ; CEFD
LCEFF:
    .byte $28,$38,$28,$A8,$28,$98,$58,$C8,$58,$68
LCF09:
    .byte $28,$A8,$28,$E8,$38,$28,$88,$18,$88,$B8,$B8,$18
LCF15:
    .byte $28,$C8,$58,$B8,$B8,$38,$B8,$E8,$B8,$88
LCF1F:
    .byte $28,$88,$48,$E8,$58,$A8,$68,$28,$68,$48,$B8,$18
LCF2B:
    .byte $28,$78,$38,$18,$48,$98,$58,$98,$68,$78,$88,$48
LCF37:
    .addr LCF41                 ; CF37
    .addr LCF47                 ; CF39
    .addr LCF4F                 ; CF3B
    .addr LCF55                 ; CF3D
    .addr LCF61                 ; CF3F
LCF41:
    .byte $28,$B8,$38,$E8,$58,$78
LCF47:
    .byte $48,$88,$78,$48,$B8,$68,$B8,$88
LCF4F:
    .byte $58,$A8,$58,$E8,$B8,$C8
LCF55:
    .byte $38,$68,$98,$E8,$98,$58,$B8,$E8,$98,$58,$48,$C8
LCF61:
    .byte $28,$68,$68,$98,$B8,$58,$B8,$38,$78,$E8
LCF6B:
    .addr LCF75                 ; CF6B
    .addr LCF77                 ; CF6D
    .addr LCF79                 ; CF6F
    .addr LCF81                 ; CF71
    .addr LCF8B                 ; CF73
LCF75:
    .byte $58,$A8
LCF77:
    .byte $58,$A8
LCF79:
    .byte $28,$28,$28,$48,$78,$C8,$98,$C8
LCF81:
    .byte $88,$98,$B8,$D8,$A8,$18,$88,$C8,$58,$28
LCF8B:
    .byte $88,$68,$78,$78,$B8,$E8
LCF91:
    .addr LCF9B                 ; CF91
    .addr LCFA7                 ; CF93
    .addr LCFB3                 ; CF95
    .addr LCFC7                 ; CF97
    .addr LCFDD                 ; CF99
LCF9B:
    .byte $78,$D8,$88,$D8,$98,$D8,$A8,$D8,$B8,$D8,$98,$18
LCFA7:
    .byte $68,$E8,$78,$E8,$88,$E8,$98,$E8,$A8,$E8,$28,$18
LCFB3:
    .byte $78,$78,$88,$A8,$98,$A8,$A8,$A8,$B8,$A8,$78,$18,$88,$18,$98,$18
    .byte $A8,$18,$58,$38
LCFC7:
    .byte $28,$78,$58,$88,$68,$E8,$88,$E8,$88,$D8,$78,$E8,$98,$68,$38,$18
    .byte $B8,$48,$A8,$48,$98,$48
LCFDD:
    .byte $28,$38,$38,$38,$48,$38,$58,$38,$68,$38,$78,$38,$88,$38,$98,$38
    .byte $68,$18,$78,$18,$88,$18,$98,$18,$A8,$18,$B8,$18,$68,$B8,$78,$B8
    .byte $88,$B8,$98,$B8,$A8,$B8,$B8,$B8,$28,$A8,$0F,$D0,$11,$D0,$13,$D0
    .byte $15,$D0,$78,$D8,$68,$E8,$28,$68,$78,$58,$A8,$48,$98,$78
LD01B:
    .addr LD01D                 ; D01B
LD01D:
    .addr LD01F                 ; D01D
LD01F:
    .addr LD021                 ; D01F
LD021:
    .addr LD03E                 ; D021
    .byte $10,$02,$00,$00,$00,$01,$50,$51
LD02B:
    JSR ClearAllObjects         ; D02B
    LDA #$10                    ; D02E
    JSR SetStateMajor           ; D030
    RTS                         ; D033
LD034:
    JSR ClearAllObjects         ; D034
    LDA #$40                    ; D037
    JSR SetStateMajor           ; D039
    RTS                         ; D03C
LD03D:
    RTS                         ; D03D
LD03E:
    LDA PadHeld                 ; D03E
    AND #$80                    ; D040
    BNE LD034                   ; D042
    JSR HandleHitByClass4       ; D044
    LDA EVTXPosiL,X             ; D047
    CMP #$FF                    ; D04A
    BEQ LD02B                   ; D04C
    INC $0583                   ; D04E
    LDA $0583                   ; D051
    CMP #$08                    ; D054
    BNE LD03D                   ; D056
    LDA #$00                    ; D058
    STA $0583                   ; D05A
    INC $0579                   ; D05D
    LDA $0579                   ; D060
    CMP #$20                    ; D063
    BEQ LD03D                   ; D065
    ASL A                       ; D067
    TAY                         ; D068
    LDA LD09E,Y                 ; D069
    STA $02                     ; D06C
    LDA LD09F,Y                 ; D06E
    STA $03                     ; D071
    LDA $057B                   ; D073
    ASL A                       ; D076
    TAY                         ; D077
    LDA LD0DF,Y                 ; D078
    STA $05                     ; D07B
    LDA LD0DE,Y                 ; D07D
    STA $04                     ; D080
    LDA #$01                    ; D082
    STA $06                     ; D084
    LDA #$03                    ; D086
    STA $07                     ; D088
    JSR QueueScreenBlockX2      ; D08A
    INC $057B                   ; D08D
    LDA $057B                   ; D090
    CMP #$04                    ; D093
    BEQ LD098                   ; D095
    RTS                         ; D097
LD098:
    LDA #$00                    ; D098
    STA $057B                   ; D09A
    RTS                         ; D09D
LD09E:
    .byte $C0
LD09F:
    .byte $05,$C2,$05,$C4,$05,$C6,$05,$C8,$05,$CA,$05,$CC,$05,$CE,$05,$D0
    .byte $05,$D2,$05,$D4,$05,$D6,$05,$D8,$05,$DA,$05,$DC,$05,$DE,$05,$E0
    .byte $05,$E2,$05,$E4,$05,$E6,$05,$E8,$05,$EA,$05,$EC,$05,$EE,$05,$F0
    .byte $05,$F2,$05,$F4,$05,$F6,$05,$F8,$05,$FA,$05,$FC,$05,$FE,$05
LD0DE:
    .byte $00
LD0DF:
    .byte $08,$02,$08,$04,$08,$06,$08
LD0E6:
    .addr LD0E8                 ; D0E6
LD0E8:
    .addr LD0EA                 ; D0E8
LD0EA:
    .addr LD0F2                 ; D0EA
    .addr LD107                 ; D0EC
    .addr LD11C                 ; D0EE
    .addr LD131                 ; D0F0
LD0F2:
    .addr LD0FE                 ; D0F2
    .byte $08,$04,$00,$00,$00,$00,$30,$31,$32,$33
LD0FE:
    .byte $20,$EB,$ED,$D0,$03,$20,$16,$EA,$60
LD107:
    .addr LD113                 ; D107
    .byte $08,$04,$00,$00,$00,$00,$36,$37,$38,$39
LD113:
    .byte $20,$EB,$ED,$D0,$03,$20,$16,$EA,$60
LD11C:
    .addr LD113                 ; D11C
    .byte $08,$04,$00,$00,$00,$00,$24,$25,$26,$27,$20,$EB,$ED,$D0,$03,$20
    .byte $16,$EA,$60
LD131:
    .addr LD13D                 ; D131
    .byte $08,$04,$00,$00,$00,$00,$2A,$2B,$2C,$2D
LD13D:
    .byte $20,$EB,$ED,$D0,$03,$20,$16,$EA,$60
DrawLevelNumber:
; 2x2 block chosen from a table by the level $05E5, queued at screen offset $0694 (status bar)
    LDA $05E5                   ; D146
    ASL A                       ; D149
    TAY                         ; D14A
    LDA LD16A,Y                 ; D14B
    STA $05                     ; D14E
    LDA LD169,Y                 ; D150
    STA $04                     ; D153
    LDA #$06                    ; D155
    STA $03                     ; D157
    LDA #$94                    ; D159
    STA $02                     ; D15B
    LDA #$02                    ; D15D
    STA $06                     ; D15F
    LDA #$02                    ; D161
    STA $07                     ; D163
    JSR QueueScreenBlockX2      ; D165
    RTS                         ; D168
LD169:
    .byte $10
LD16A:
    .byte $09,$94,$08,$98,$08,$14,$09,$18,$09
LD173:
    .addr LD175                 ; D173
LD175:
    .addr LD177                 ; D175
LD177:
    .addr LD17F                 ; D177
    .addr LD1EE                 ; D179
    .addr LD260                 ; D17B
    .addr LD26D                 ; D17D
LD17F:
    .addr LD188                 ; D17F
    .byte $20,$01,$00,$00,$00,$00,$04
LD188:
    LDA #$00                    ; D188
    STA $05CF                   ; D18A
    JSR CheckHitByClass3        ; D18D
    JSR CheckHitByClass2        ; D190
    INC $0573                   ; D193
    LDA $0573                   ; D196
    CMP #$11                    ; D199
    BEQ LD1AD                   ; D19B
    LDA #$00                    ; D19D
    STA $0910,X                 ; D19F
    LDA #$FF                    ; D1A2
    STA $0920,X                 ; D1A4
    LDA #$FF                    ; D1A7
    STA $0930,X                 ; D1A9
    RTS                         ; D1AC
LD1AD:
    LDA #$00                    ; D1AD
    STA $05CF                   ; D1AF
    JSR CheckHitByClass3        ; D1B2
    JSR CheckHitByClass2        ; D1B5
    LDA #$00                    ; D1B8
    STA $0573                   ; D1BA
    LDA $0572                   ; D1BD
    SEC                         ; D1C0
    SBC #$0E                    ; D1C1
    STA $0572                   ; D1C3
    CMP #$00                    ; D1C6
    BCC LD247                   ; D1C8
    LDY $0572                   ; D1CA
    LDA $066D,Y                 ; D1CD
    CMP #$02                    ; D1D0
    BNE LD1D5                   ; D1D2
    RTS                         ; D1D4
LD1D5:
    LDA $0572                   ; D1D5
    CLC                         ; D1D8
    ADC #$1C                    ; D1D9
    STA $0572                   ; D1DB
    LDA #$01                    ; D1DE
    STA EVTAction,X             ; D1E0
    LDA EVTConvert,X            ; D1E3
    AND #$8F                    ; D1E6
    ORA #$80                    ; D1E8
    STA EVTConvert,X            ; D1EA
    RTS                         ; D1ED
LD1EE:
    .addr LD1F7                 ; D1EE
    .byte $20,$01,$00,$00,$00,$00,$0A
LD1F7:
    LDA #$01                    ; D1F7
    STA $05CF                   ; D1F9
    JSR CheckHitByClass3        ; D1FC
    JSR CheckHitByClass2        ; D1FF
    INC $0573                   ; D202
    LDA $0573                   ; D205
    CMP #$11                    ; D208
    BEQ LD21C                   ; D20A
    LDA #$00                    ; D20C
    STA $0910,X                 ; D20E
    LDA #$01                    ; D211
    STA $0920,X                 ; D213
    LDA #$00                    ; D216
    STA $0930,X                 ; D218
    RTS                         ; D21B
LD21C:
    LDA #$01                    ; D21C
    STA $05CF                   ; D21E
    JSR CheckHitByClass3        ; D221
    JSR CheckHitByClass2        ; D224
    LDA #$00                    ; D227
    STA $0573                   ; D229
    LDA $0572                   ; D22C
    CLC                         ; D22F
    ADC #$0E                    ; D230
    STA $0572                   ; D232
    LDA $0572                   ; D235
    CMP #$8C                    ; D238
    BCS LD247                   ; D23A
    LDY $0572                   ; D23C
    LDA $066D,Y                 ; D23F
    CMP #$02                    ; D242
    BNE LD247                   ; D244
    RTS                         ; D246
LD247:
    LDA $0572                   ; D247
    SEC                         ; D24A
    SBC #$1C                    ; D24B
    STA $0572                   ; D24D
    LDA #$00                    ; D250
    STA EVTAction,X             ; D252
    LDA EVTConvert,X            ; D255
    AND #$8F                    ; D258
    ORA #$80                    ; D25A
    STA EVTConvert,X            ; D25C
    RTS                         ; D25F
LD260:
    .addr LD269                 ; D260
    .byte $10,$01,$00,$00,$00,$00,$FF
LD269:
    .byte $20,$16,$EA,$60
LD26D:
    .addr LD279                 ; D26D
    .byte $08,$04,$00,$00,$00,$00,$2E,$2F,$34,$35
LD279:
    .byte $20,$EB,$ED,$D0,$04,$20,$16,$EA,$60
LD282:
    RTS                         ; D282
MowCellBelow:
; cell $061C+14 (not past the bottom row): unless type 3, set it to 2, spawn an object 16 px lower with direction 3 ($B8E1), draw the mowed block there (DrawMowedCellAt)
    LDA $05CC                   ; D283
    CLC                         ; D286
    ADC #$10                    ; D287
    STA $05CD                   ; D289
    CMP #$C8                    ; D28C
    BEQ LD282                   ; D28E
    LDA $061C                   ; D290
    CLC                         ; D293
    ADC #$0E                    ; D294
    STA $05AD                   ; D296
    LDA $05AD                   ; D299
    CMP #$8C                    ; D29C
    BCS LD2E5                   ; D29E
    LDA $05AD                   ; D2A0
    TAY                         ; D2A3
    LDA $066D,Y                 ; D2A4
    CMP #$03                    ; D2A7
    BEQ LD2E5                   ; D2A9
    LDA #$02                    ; D2AB
    STA $066D,Y                 ; D2AD
    LDA EVTXPosiL,X             ; D2B0
    STA $0C08                   ; D2B3
    LDA EVTYPosiL,X             ; D2B6
    CLC                         ; D2B9
    ADC #$10                    ; D2BA
    STA $0C06                   ; D2BC
    LDA #$00                    ; D2BF
    STA $0C07                   ; D2C1
    STA $0C09                   ; D2C4
    LDA #$03                    ; D2C7
    STA $0C03                   ; D2C9
    JSR SpawnType6Slots2to8     ; D2CC
    LDA $05CB                   ; D2CF
    SEC                         ; D2D2
    SBC #$08                    ; D2D3
    STA $05CD                   ; D2D5
    LDA $05CC                   ; D2D8
    CLC                         ; D2DB
    ADC #$08                    ; D2DC
    STA $05CE                   ; D2DE
    JSR DrawMowedCellAt         ; D2E1
    RTS                         ; D2E4
LD2E5:
    RTS                         ; D2E5
MowCellLeft:
; cell $061C-1: as MowCellBelow, 16 px to the left, direction 0; then $D78E
    LDA $05CB                   ; D2E6
    SEC                         ; D2E9
    SBC #$10                    ; D2EA
    STA $05CD                   ; D2EC
    CMP #$08                    ; D2EF
    BEQ LD2E5                   ; D2F1
    LDA $061C                   ; D2F3
    SEC                         ; D2F6
    SBC #$01                    ; D2F7
    STA $05AD                   ; D2F9
    TAY                         ; D2FC
    LDA $066D,Y                 ; D2FD
    CMP #$03                    ; D300
    BEQ LD2E5                   ; D302
    LDA #$02                    ; D304
    STA $066D,Y                 ; D306
    LDA EVTXPosiL,X             ; D309
    SEC                         ; D30C
    SBC #$10                    ; D30D
    STA $0C08                   ; D30F
    LDA EVTYPosiL,X             ; D312
    STA $0C06                   ; D315
    LDA #$00                    ; D318
    STA $0C07                   ; D31A
    STA $0C09                   ; D31D
    LDA #$00                    ; D320
    STA $0C03                   ; D322
    JSR SpawnType6Slots2to8     ; D325
    LDA $05CB                   ; D328
    SEC                         ; D32B
    SBC #$18                    ; D32C
    STA $05CD                   ; D32E
    LDA $05CC                   ; D331
    SEC                         ; D334
    SBC #$08                    ; D335
    STA $05CE                   ; D337
    JSR DrawMowedCellAt         ; D33A
    JSR ReleaseType4AboveLeft   ; D33D
    RTS                         ; D340
MowCellRight:
; cell $061C+1: as MowCellBelow, 16 px to the right, direction 1; then $D7F4
    LDA $05CB                   ; D341
    CLC                         ; D344
    ADC #$10                    ; D345
    STA $05CD                   ; D347
    CMP #$F8                    ; D34A
    BEQ LD39B                   ; D34C
    LDA $061C                   ; D34E
    CLC                         ; D351
    ADC #$01                    ; D352
    STA $05AD                   ; D354
    TAY                         ; D357
    LDA $066D,Y                 ; D358
    CMP #$03                    ; D35B
    BEQ LD39B                   ; D35D
    LDA #$02                    ; D35F
    STA $066D,Y                 ; D361
    LDA EVTXPosiL,X             ; D364
    CLC                         ; D367
    ADC #$10                    ; D368
    STA $0C08                   ; D36A
    LDA EVTYPosiL,X             ; D36D
    STA $0C06                   ; D370
    LDA #$00                    ; D373
    STA $0C07                   ; D375
    STA $0C09                   ; D378
    LDA #$01                    ; D37B
    STA $0C03                   ; D37D
    JSR SpawnType6Slots2to8     ; D380
    LDA $05CB                   ; D383
    CLC                         ; D386
    ADC #$08                    ; D387
    STA $05CD                   ; D389
    LDA $05CC                   ; D38C
    SEC                         ; D38F
    SBC #$08                    ; D390
    STA $05CE                   ; D392
    JSR DrawMowedCellAt         ; D395
    JSR ReleaseType4AboveRight  ; D398
LD39B:
    RTS                         ; D39B
MowCellAbove:
; cell $061C-14: as MowCellBelow, 16 px up, direction 2
    LDA $05CC                   ; D39C
    SEC                         ; D39F
    SBC #$10                    ; D3A0
    STA $05CD                   ; D3A2
    CMP #$18                    ; D3A5
    BEQ LD39B                   ; D3A7
    LDA $061C                   ; D3A9
    SEC                         ; D3AC
    SBC #$0E                    ; D3AD
    STA $05AD                   ; D3AF
    TAY                         ; D3B2
    LDA $066D,Y                 ; D3B3
    CMP #$03                    ; D3B6
    BEQ LD39B                   ; D3B8
    LDA #$02                    ; D3BA
    STA $066D,Y                 ; D3BC
    LDY $05AD                   ; D3BF
    LDA #$02                    ; D3C2
    STA $066D,Y                 ; D3C4
    LDA EVTXPosiL,X             ; D3C7
    STA $0C08                   ; D3CA
    LDA EVTYPosiL,X             ; D3CD
    SEC                         ; D3D0
    SBC #$10                    ; D3D1
    STA $0C06                   ; D3D3
    LDA #$00                    ; D3D6
    STA $0C07                   ; D3D8
    STA $0C09                   ; D3DB
    LDA #$02                    ; D3DE
    STA $0C03                   ; D3E0
    JSR SpawnType6Slots2to8     ; D3E3
    LDA $05CB                   ; D3E6
    SEC                         ; D3E9
    SBC #$08                    ; D3EA
    STA $05CD                   ; D3EC
    LDA $05CC                   ; D3EF
    SEC                         ; D3F2
    SBC #$18                    ; D3F3
    STA $05CE                   ; D3F5
    JSR DrawMowedCellAt         ; D3F8
    RTS                         ; D3FB
DrawMowedCellAt:
; queues the 2x2 block at offset $0908 (mowed lawn) at pixel ($05CD,$05CE)
    LDA $05CE                   ; D3FC
    LSR A                       ; D3FF
    LSR A                       ; D400
    LSR A                       ; D401
    LSR A                       ; D402
    LSR A                       ; D403
    STA $03                     ; D404
    LDA $05CE                   ; D406
    .byte $4A
; data region $3DD40A-$3DD437 (code): code that decoded code at $D406 (bank 1EE) branches, falls or calls into; not decoded by disasm.py
    .byte $29,$0F,$0A,$0A,$0A,$0A,$8D,$CE,$05,$AD,$CD,$05,$4A,$4A,$8D,$CD
    .byte $05,$AD,$CD,$05,$18,$6D,$CE,$05,$85,$02,$A9,$09,$85,$05,$A9,$08
    .byte $85,$04,$A9,$02,$85,$06,$A9,$02,$85,$07,$20,$20,$C4,$60
StepCell0572:
; moves cell index $0572 one row (14) down or up by $05CF while $0573 < 8, then LookupCellXY0572
    LDA $05CF                   ; D438
    CMP #$01                    ; D43B
    BEQ LD453                   ; D43D
    LDA $0573                   ; D43F
    CMP #$08                    ; D442
    BCS LD44F                   ; D444
    LDA $0572                   ; D446
    CLC                         ; D449
    ADC #$0E                    ; D44A
    STA $0572                   ; D44C
LD44F:
    JSR LookupCellXY0572        ; D44F
    RTS                         ; D452
LD453:
    LDA $0573                   ; D453
    CMP #$08                    ; D456
    BCS LD463                   ; D458
    LDA $0572                   ; D45A
    SEC                         ; D45D
    SBC #$0E                    ; D45E
    STA $0572                   ; D460
LD463:
    JSR LookupCellXY0572        ; D463
    RTS                         ; D466
LookupCellXY0572:
; X/Y of cell $0572 from the cell coordinate tables ($B2AF, $B3AB past 126) into $05CB/$05CC
    LDA $0572                   ; D467
    CMP #$7E                    ; D46A
    BCS LD480                   ; D46C
    LDA $0572                   ; D46E
    ASL A                       ; D471
    TAY                         ; D472
    LDA B1ED_B2B0,Y             ; D473
    STA $05CB                   ; D476
    LDA B1ED_B2AF,Y             ; D479
    STA $05CC                   ; D47C
    RTS                         ; D47F
LD480:
    LDA $0572                   ; D480
    SEC                         ; D483
    SBC #$7E                    ; D484
    STA $05AD                   ; D486
    LDA $05AD                   ; D489
    ASL A                       ; D48C
    TAY                         ; D48D
    LDA B1ED_B3AC,Y             ; D48E
    STA $05CB                   ; D491
    LDA B1ED_B3AB,Y             ; D494
    STA $05CC                   ; D497
    RTS                         ; D49A
CheckHitByClass3:
; hit by a hit-class-3 object: starts the four-way mow (MowCellBelow ... MowCellAbove)
    LDA $09E0,X                 ; D49B
    AND #$40                    ; D49E
    BEQ LD509                   ; D4A0
    LDA $09E0,X                 ; D4A2
    AND #$3F                    ; D4A5
    TAY                         ; D4A7
    LDA $09D0,Y                 ; D4A8
    CMP #$03                    ; D4AB
    BNE LD509                   ; D4AD
    JSR MowAroundCell0572       ; D4AF
    RTS                         ; D4B2
CheckHitByClass2:
; hit by a hit-class-2 object: the same four-way mow
    LDA $09E0,X                 ; D4B3
    AND #$40                    ; D4B6
    BEQ LD509                   ; D4B8
    LDA $09E0,X                 ; D4BA
    AND #$3F                    ; D4BD
    TAY                         ; D4BF
    LDA $09D0,Y                 ; D4C0
    CMP #$02                    ; D4C3
    BNE LD509                   ; D4C5
    JSR MowAroundCell0572       ; D4C7
    RTS                         ; D4CA
MowAroundCell0572:
; sound $15, partner and self action 3 (partner hit class 0), StepCell0572, $061C = $0572, then MowCellLeft/Right/Above/Below
    LDA #$15                    ; D4CB
    STA $0CDF                   ; D4CD
    LDA #$03                    ; D4D0
    STA EVTAction,Y             ; D4D2
    LDA EVTConvert,Y            ; D4D5
    AND #$8F                    ; D4D8
    ORA #$80                    ; D4DA
    STA EVTConvert,Y            ; D4DC
    LDA #$00                    ; D4DF
    STA $09D0,Y                 ; D4E1
    LDA #$03                    ; D4E4
    STA EVTAction,X             ; D4E6
    LDA EVTConvert,X            ; D4E9
    AND #$8F                    ; D4EC
    ORA #$80                    ; D4EE
    STA EVTConvert,X            ; D4F0
    JSR StepCell0572            ; D4F3
    LDA $0572                   ; D4F6
    STA $061C                   ; D4F9
    JSR MowCellLeft             ; D4FC
    JSR MowCellRight            ; D4FF
    JSR MowCellAbove            ; D502
    JSR MowCellBelow            ; D505
    RTS                         ; D508
LD509:
    RTS                         ; D509
LD50A:
    .addr LD50C                 ; D50A
LD50C:
    .addr LD50E                 ; D50C
LD50E:
    .addr LD516                 ; D50E
    .addr LD583                 ; D510
    .addr LD5F9                 ; D512
    .addr LD606                 ; D514
LD516:
    .addr LD522                 ; D516
    .byte $10,$04,$00,$00,$00,$00,$00,$01,$02,$01
LD522:
    LDA #$00                    ; D522
    STA $061A                   ; D524
    JSR CheckHitByClass3Cell061B; D527
    JSR CheckHitByClass2Cell061B; D52A
    INC $0619                   ; D52D
    LDA $0619                   ; D530
    CMP #$11                    ; D533
    BEQ LD547                   ; D535
    LDA #$00                    ; D537
    STA $0910,X                 ; D539
    LDA #$FF                    ; D53C
    STA $0920,X                 ; D53E
    LDA #$FF                    ; D541
    STA $0930,X                 ; D543
    RTS                         ; D546
LD547:
    JSR CheckHitByClass3Cell061B; D547
    JSR CheckHitByClass2Cell061B; D54A
    LDA #$00                    ; D54D
    STA $0619                   ; D54F
    LDA $061B                   ; D552
    SEC                         ; D555
    SBC #$0E                    ; D556
    STA $061B                   ; D558
    CMP #$00                    ; D55B
    BCC LD5DA                   ; D55D
    LDY $061B                   ; D55F
    LDA $066D,Y                 ; D562
    CMP #$02                    ; D565
    BNE LD56A                   ; D567
    RTS                         ; D569
LD56A:
    LDA $061B                   ; D56A
    CLC                         ; D56D
    ADC #$1C                    ; D56E
    STA $061B                   ; D570
    LDA #$01                    ; D573
    STA EVTAction,X             ; D575
    LDA EVTConvert,X            ; D578
    AND #$8F                    ; D57B
    ORA #$80                    ; D57D
    STA EVTConvert,X            ; D57F
    RTS                         ; D582
LD583:
    .addr LD58F                 ; D583
    .byte $10,$04,$00,$00,$00,$00,$0C,$0D,$0E,$0D
LD58F:
    LDA #$01                    ; D58F
    STA $061A                   ; D591
    JSR CheckHitByClass3Cell061B; D594
    JSR CheckHitByClass2Cell061B; D597
    INC $0619                   ; D59A
    LDA $0619                   ; D59D
    CMP #$11                    ; D5A0
    BEQ LD5B4                   ; D5A2
    LDA #$00                    ; D5A4
    STA $0910,X                 ; D5A6
    LDA #$01                    ; D5A9
    STA $0920,X                 ; D5AB
    LDA #$00                    ; D5AE
    STA $0930,X                 ; D5B0
    RTS                         ; D5B3
LD5B4:
    JSR CheckHitByClass3Cell061B; D5B4
    JSR CheckHitByClass2Cell061B; D5B7
    LDA #$00                    ; D5BA
    STA $0619                   ; D5BC
    LDA $061B                   ; D5BF
    CLC                         ; D5C2
    ADC #$0E                    ; D5C3
    STA $061B                   ; D5C5
    LDA $061B                   ; D5C8
    CMP #$8C                    ; D5CB
    BCS LD5DA                   ; D5CD
    LDY $061B                   ; D5CF
    LDA $066D,Y                 ; D5D2
    CMP #$02                    ; D5D5
    BNE LD5DA                   ; D5D7
    RTS                         ; D5D9
LD5DA:
    JSR CheckHitByClass3Cell061B; D5DA
    JSR CheckHitByClass2Cell061B; D5DD
    LDA $061B                   ; D5E0
    SEC                         ; D5E3
    SBC #$1C                    ; D5E4
    STA $061B                   ; D5E6
    LDA #$00                    ; D5E9
    STA EVTAction,X             ; D5EB
    LDA EVTConvert,X            ; D5EE
    AND #$8F                    ; D5F1
    ORA #$80                    ; D5F3
    STA EVTConvert,X            ; D5F5
    RTS                         ; D5F8
LD5F9:
    .addr LD602                 ; D5F9
    .byte $10,$01,$00,$00,$00,$00,$FF
LD602:
    .byte $20,$16,$EA,$60
LD606:
    .addr LD612                 ; D606
    .byte $08,$04,$00,$00,$00,$00,$2E,$2F,$34,$35
LD612:
    .byte $20,$EB,$ED,$D0,$04,$20,$16,$EA,$60,$60
CheckHitByClass3Cell061B:
; hit (bit 6 of $09E0) by a hit-class-3 object: MowAroundCell061B (twin of CheckHitByClass3 for cell $061B)
    LDA $09E0,X                 ; D61C
    AND #$40                    ; D61F
    BEQ LD68A                   ; D621
    LDA $09E0,X                 ; D623
    AND #$3F                    ; D626
    TAY                         ; D628
    LDA $09D0,Y                 ; D629
    CMP #$03                    ; D62C
    BNE LD68A                   ; D62E
    JSR MowAroundCell061B       ; D630
    RTS                         ; D633
CheckHitByClass2Cell061B:
; the same for a hit-class-2 object (twin of CheckHitByClass2)
    LDA $09E0,X                 ; D634
    AND #$40                    ; D637
    BEQ LD68A                   ; D639
    LDA $09E0,X                 ; D63B
    AND #$3F                    ; D63E
    TAY                         ; D640
    LDA $09D0,Y                 ; D641
    CMP #$02                    ; D644
    BNE LD68A                   ; D646
    JSR MowAroundCell061B       ; D648
    RTS                         ; D64B
MowAroundCell061B:
; sound $15, partner and self action 3, StepCell061B, then MowCellLeft/Right/Above/Below around $061B
    LDA #$15                    ; D64C
    STA $0CDF                   ; D64E
    LDA #$03                    ; D651
    STA EVTAction,Y             ; D653
    LDA EVTConvert,Y            ; D656
    AND #$8F                    ; D659
    ORA #$80                    ; D65B
    STA EVTConvert,Y            ; D65D
    LDA #$00                    ; D660
    STA $09D0,Y                 ; D662
    LDA #$03                    ; D665
    STA EVTAction,X             ; D667
    LDA EVTConvert,X            ; D66A
    AND #$8F                    ; D66D
    ORA #$80                    ; D66F
    STA EVTConvert,X            ; D671
    JSR StepCell061B            ; D674
    LDA $061B                   ; D677
    STA $061C                   ; D67A
    JSR MowCellLeft             ; D67D
    JSR MowCellRight            ; D680
    JSR MowCellAbove            ; D683
    JSR MowCellBelow            ; D686
    RTS                         ; D689
LD68A:
    RTS                         ; D68A
StepCell061B:
; as StepCell0572 for cell $061B ($061A direction, $0619 counter)
    LDA $061A                   ; D68B
    CMP #$01                    ; D68E
    BEQ LD6A6                   ; D690
    LDA $0619                   ; D692
    CMP #$08                    ; D695
    BCS LD6A2                   ; D697
    LDA $061B                   ; D699
    CLC                         ; D69C
    ADC #$0E                    ; D69D
    STA $061B                   ; D69F
LD6A2:
    JSR LookupCellXY061B        ; D6A2
    RTS                         ; D6A5
LD6A6:
    LDA $0619                   ; D6A6
    CMP #$08                    ; D6A9
    BCS LD6B6                   ; D6AB
    LDA $061B                   ; D6AD
    SEC                         ; D6B0
    SBC #$0E                    ; D6B1
    STA $061B                   ; D6B3
LD6B6:
    JSR LookupCellXY061B        ; D6B6
    RTS                         ; D6B9
LookupCellXY061B:
; as LookupCellXY0572 for cell $061B
    LDA $061B                   ; D6BA
    CMP #$7E                    ; D6BD
    BCS LD6D3                   ; D6BF
    LDA $061B                   ; D6C1
    ASL A                       ; D6C4
    TAY                         ; D6C5
    LDA B1ED_B2B0,Y             ; D6C6
    STA $05CB                   ; D6C9
    LDA B1ED_B2AF,Y             ; D6CC
    STA $05CC                   ; D6CF
    RTS                         ; D6D2
LD6D3:
    LDA $061B                   ; D6D3
    SEC                         ; D6D6
    SBC #$7E                    ; D6D7
    STA $05AD                   ; D6D9
    LDA $05AD                   ; D6DC
    ASL A                       ; D6DF
    TAY                         ; D6E0
    LDA B1ED_B3AC,Y             ; D6E1
    STA $05CB                   ; D6E4
    LDA B1ED_B3AB,Y             ; D6E7
    STA $05CC                   ; D6EA
    RTS                         ; D6ED
    .byte $A9,$00,$8D,$79,$05,$A9,$FF,$8D,$7B,$05,$A9,$0A,$8D,$84,$05,$AD
    .byte $E5,$05,$0A,$A8,$B9,$07,$D0,$85,$00,$B9,$08,$D0,$85,$01,$AD,$79
    .byte $05,$0A,$A8,$B1,$00,$8D,$7D,$05,$C8,$B1,$00,$8D,$7C,$05,$20,$42
    .byte $B4,$AD,$79,$05,$CD,$14,$06,$D0,$D1,$60,$EE,$79,$05,$AD,$79,$05
    .byte $CD,$7B,$05,$D0,$0C,$60,$A9,$00,$8D,$79,$05,$AD,$1D,$06,$8D,$7B
    .byte $05,$AD,$E5,$05,$0A,$A8,$B9,$07,$D0,$85,$00,$B9,$08,$D0,$85,$01
    .byte $AD,$79,$05,$0A,$A8,$B1,$00,$8D,$7D,$05,$C8,$B1,$00,$8D,$7C,$05
    .byte $20,$9E,$B9,$AD,$89,$05,$C9,$00,$D0,$C0,$A9,$0B,$85,$05,$A9,$00
    .byte $85,$04,$AD,$87,$05,$C9,$01,$F0,$08,$A9,$0B,$85,$05,$A9,$80,$85
    .byte $04,$20,$D1,$B7,$EE,$79,$05,$AD,$79,$05,$CD,$7B,$05,$D0,$B2,$60
ReleaseType4AboveLeft:
; cell $05AD - 14: if type 4 it becomes 2 and an object type 1, action 4 (SpawnType1Slots2to8) appears at ($05CB-16,$05CC-16); mowed block drawn there; FindType4AtPosition index to $0620
    LDA $05AD                   ; D78E
    SEC                         ; D791
    SBC #$0E                    ; D792
    STA $061F                   ; D794
    TAY                         ; D797
    LDA $066D,Y                 ; D798
    CMP #$04                    ; D79B
    BNE LD7F3                   ; D79D
    LDA #$02                    ; D79F
    STA $066D,Y                 ; D7A1
    LDA $05CB                   ; D7A4
    SEC                         ; D7A7
    SBC #$10                    ; D7A8
    STA $0C08                   ; D7AA
    STA $05C2                   ; D7AD
    LDA $05CC                   ; D7B0
    SEC                         ; D7B3
    SBC #$10                    ; D7B4
    STA $0C06                   ; D7B6
    STA $05C3                   ; D7B9
    LDA #$00                    ; D7BC
    STA $0C07                   ; D7BE
    STA $0C09                   ; D7C1
    LDA #$04                    ; D7C4
    STA $0C03                   ; D7C6
    JSR SpawnType1Slots2to8     ; D7C9
    LDA $05CB                   ; D7CC
    SEC                         ; D7CF
    SBC #$18                    ; D7D0
    STA $058E                   ; D7D2
    LDA $05CC                   ; D7D5
    SEC                         ; D7D8
    SBC #$18                    ; D7D9
    STA $058D                   ; D7DB
    LDA #$09                    ; D7DE
    STA $05                     ; D7E0
    LDA #$08                    ; D7E2
    STA $04                     ; D7E4
    JSR QueueBlockAtPixel       ; D7E6
    JSR FindType4AtPosition     ; D7E9
    LDA $05C6                   ; D7EC
    STA $0620                   ; D7EF
    RTS                         ; D7F2
LD7F3:
    RTS                         ; D7F3
ReleaseType4AboveRight:
; as ReleaseType4AboveLeft at ($05CB+16,$05CC-16)
    LDA $05AD                   ; D7F4
    SEC                         ; D7F7
    SBC #$0E                    ; D7F8
    STA $061F                   ; D7FA
    TAY                         ; D7FD
    LDA $066D,Y                 ; D7FE
    CMP #$04                    ; D801
    BNE LD859                   ; D803
    LDA #$02                    ; D805
    STA $066D,Y                 ; D807
    LDA $05CB                   ; D80A
    CLC                         ; D80D
    ADC #$10                    ; D80E
    STA $0C08                   ; D810
    STA $05C2                   ; D813
    LDA $05CC                   ; D816
    SEC                         ; D819
    SBC #$10                    ; D81A
    STA $0C06                   ; D81C
    STA $05C3                   ; D81F
    LDA #$00                    ; D822
    STA $0C07                   ; D824
    STA $0C09                   ; D827
    LDA #$04                    ; D82A
    STA $0C03                   ; D82C
    JSR SpawnType1Slots2to8     ; D82F
    LDA $05CB                   ; D832
    CLC                         ; D835
    ADC #$08                    ; D836
    STA $058E                   ; D838
    LDA $05CC                   ; D83B
    SEC                         ; D83E
    SBC #$18                    ; D83F
    STA $058D                   ; D841
    LDA #$09                    ; D844
    STA $05                     ; D846
    LDA #$08                    ; D848
    STA $04                     ; D84A
    JSR QueueBlockAtPixel       ; D84C
    JSR FindType4AtPosition     ; D84F
    LDA $05C6                   ; D852
    STA $0620                   ; D855
    RTS                         ; D858
LD859:
    RTS                         ; D859
LD85A:
    .addr LD85C                 ; D85A
LD85C:
    .addr LD85E                 ; D85C
LD85E:
    .addr LD866                 ; D85E
    .addr LD870                 ; D860
    .addr LD91B                 ; D862
    .addr LD8CA                 ; D864
LD866:
    .addr LD86F                 ; D866
    .byte $06,$01,$00,$00,$00,$00,$FF
LD86F:
    .byte $60
LD870:
    .addr LD87D                 ; D870
    .byte $06,$04,$00,$00,$00,$00,$03,$09,$0F,$15
LD87C:
    RTS                         ; D87C
LD87D:
    LDA $05E2                   ; D87D
    CMP #$01                    ; D880
    BNE LD8A6                   ; D882
    LDA $057A                   ; D884
    CMP #$04                    ; D887
    BNE LD89A                   ; D889
    LDA $0582                   ; D88B
    CMP #$04                    ; D88E
    BCC LD87C                   ; D890
    LDA #$00                    ; D892
    STA $05E2                   ; D894
    JMP LD8A6                   ; D897
LD89A:
    LDA $0582                   ; D89A
    CMP #$09                    ; D89D
    BCC LD87C                   ; D89F
    LDA #$00                    ; D8A1
    STA $05E2                   ; D8A3
LD8A6:
    INC $05B9                   ; D8A6
    LDA $05B9                   ; D8A9
    CMP #$09                    ; D8AC
    BCS LD8C6                   ; D8AE
    LDA #$00                    ; D8B0
    STA $0910,X                 ; D8B2
    LDA #$02                    ; D8B5
    STA $0920,X                 ; D8B7
    LDA #$00                    ; D8BA
    STA $0930,X                 ; D8BC
    LDA $05BE                   ; D8BF
    STA $05C9                   ; D8C2
    RTS                         ; D8C5
LD8C6:
    JSR SettleOrDropType13Object; D8C6
    RTS                         ; D8C9
LD8CA:
    .addr LD8D3                 ; D8CA
    .byte $08,$04,$00,$00,$00,$00,$FF
LD8D3:
    LDA #$00                    ; D8D3
    STA $05B4                   ; D8D5
    STA $05B9                   ; D8D8
    LDA #$01                    ; D8DB
    STA $0571                   ; D8DD
    LDA $05BA                   ; D8E0
    CMP #$01                    ; D8E3
    BNE LD901                   ; D8E5
    LDA #$02                    ; D8E7
    LDY $05BC                   ; D8E9
    STA $066D,Y                 ; D8EC
    LDY $05BE                   ; D8EF
    LDA #$00                    ; D8F2
    STA $05E8,Y                 ; D8F4
    STA $05FE,Y                 ; D8F7
    STA $05B9                   ; D8FA
    JSR ClearObject             ; D8FD
    RTS                         ; D900
LD901:
    LDA #$02                    ; D901
    LDY $05B6                   ; D903
    STA $066D,Y                 ; D906
    LDY $05B8                   ; D909
    LDA #$00                    ; D90C
    STA $05E8,Y                 ; D90E
    STA $05FE,Y                 ; D911
    STA $05B4                   ; D914
    JSR ClearObject             ; D917
    RTS                         ; D91A
LD91B:
    .addr LD924                 ; D91B
    .byte $06,$04,$00,$00,$00,$00,$FF
LD924:
    .byte $60
DrawStatusIcon06AC:
; one 1x1 block ($0840, or $0842 when $061E = 2) queued at screen offset $06AC
    LDA $061E                   ; D925
    CMP #$02                    ; D928
    BEQ LD948                   ; D92A
    LDA #$06                    ; D92C
    STA $03                     ; D92E
    LDA #$AC                    ; D930
    STA $02                     ; D932
    LDA #$08                    ; D934
    STA $05                     ; D936
    LDA #$40                    ; D938
    STA $04                     ; D93A
    LDA #$01                    ; D93C
    STA $06                     ; D93E
    LDA #$01                    ; D940
    STA $07                     ; D942
    JSR QueueScreenBlockX2      ; D944
    RTS                         ; D947
LD948:
    LDA #$06                    ; D948
    STA $03                     ; D94A
    LDA #$AC                    ; D94C
    STA $02                     ; D94E
    LDA #$08                    ; D950
    STA $05                     ; D952
    LDA #$42                    ; D954
    STA $04                     ; D956
    LDA #$01                    ; D958
    STA $06                     ; D95A
    LDA #$01                    ; D95C
    STA $07                     ; D95E
    JSR QueueScreenBlockX2      ; D960
    RTS                         ; D963
LD964:
    .addr LD966                 ; D964
LD966:
    .addr LD968                 ; D966
LD968:
    .addr LD96C                 ; D968
    .addr LD97C                 ; D96A
LD96C:
    .addr LD976                 ; D96C
    .byte $06,$02,$00,$00,$00,$00,$28,$29
LD976:
    JSR CheckAnimLastTick       ; D976
    BNE LD97B                   ; D979
LD97B:
    RTS                         ; D97B
LD97C:
    .addr LD985                 ; D97C
    .byte $10,$01,$00,$00,$00,$00,$FF
LD985:
    .byte $20,$16,$EA,$A9,$02,$85,$03,$A9,$28,$85,$02,$A9,$09,$85,$05,$A9
    .byte $08,$85,$04,$A9,$02,$85,$06,$A9,$02,$85,$07,$20,$20,$C4,$60
CheckPlayerHitByClass7:
; player hit (bit 6 of $09E0) by a hit-class-7 object
    LDA $09E0,X                 ; D9A4
    AND #$40                    ; D9A7
    BEQ LD9F2                   ; D9A9
    LDA $09E0,X                 ; D9AB
    AND #$3F                    ; D9AE
    TAY                         ; D9B0
    LDA $09D0,Y                 ; D9B1
    CMP #$07                    ; D9B4
    BNE LD9F2                   ; D9B6
    LDA #$12                    ; D9B8
    STA $0CDF                   ; D9BA
    LDA #$00                    ; D9BD
    STA $05C8                   ; D9BF
    LDA #$01                    ; D9C2
    STA EVTAction,Y             ; D9C4
    LDA EVTConvert,Y            ; D9C7
    AND #$8F                    ; D9CA
    ORA #$80                    ; D9CC
    STA EVTConvert,Y            ; D9CE
    LDA #$00                    ; D9D1
    STA $09D0,Y                 ; D9D3
    LDA #$06                    ; D9D6
    STA $03                     ; D9D8
    LDA #$2A                    ; D9DA
    STA $02                     ; D9DC
    LDA #$08                    ; D9DE
    STA $05                     ; D9E0
    LDA #$1C                    ; D9E2
    STA $04                     ; D9E4
    LDA #$02                    ; D9E6
    STA $06                     ; D9E8
    LDA #$01                    ; D9EA
    STA $07                     ; D9EC
    JSR QueueScreenBlockX2      ; D9EE
    RTS                         ; D9F1
LD9F2:
    RTS                         ; D9F2
SpawnPauseObject:
; JSR $B876 (type 8 at X $84, Y $78, slots 9-13); called by HandlePause when Start is pressed
    JSR SpawnType8Slots9to13    ; D9F3
    RTS                         ; D9F6
LD9F7:
    .addr LDA03                 ; D9F7
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
LDA03:
    .byte $EE,$21,$06,$AD,$21,$06,$C9,$09,$B0,$10,$A9,$00,$9D,$10,$09,$A9
    .byte $02,$9D,$20,$09,$A9,$00,$9D,$30,$09,$60,$20,$21,$DA,$60,$AD,$1F
    .byte $06,$18,$69,$0E,$8D,$1F,$06,$AC,$1F,$06,$B9,$6D,$06,$C9,$02,$F0
    .byte $31,$AD,$1F,$06,$38,$E9,$1C,$8D,$1F,$06,$A9,$04,$AC,$1F,$06,$99
    .byte $6D,$06,$A9,$16,$8D,$DF,$0C,$AC,$20,$06,$BD,$70,$08,$99,$E8,$05
    .byte $BD,$40,$08,$99,$FE,$05,$20,$5E,$A6,$20,$16,$EA,$A9,$00,$8D,$21
    .byte $06,$60,$AD,$1F,$06,$18,$69,$0E,$8D,$1F,$06,$A9,$02,$AC,$1F,$06
    .byte $99,$6D,$06,$AD,$1F,$06,$18,$69,$0E,$8D,$1F,$06,$A9,$00,$8D,$21
    .byte $06,$A9,$04,$9D,$10,$08,$BD,$70,$09,$29,$8F,$09,$80,$9D,$70,$09
    .byte $60
CheckPlayerHitByClass4:
; player hit by a hit-class-4 object: sound $15, $05C8 = 2, partner action 2, player action 1
    LDA $09E0,X                 ; DA94
    AND #$40                    ; DA97
    BEQ LDAEB                   ; DA99
    LDA $09E0,X                 ; DA9B
    AND #$3F                    ; DA9E
    TAY                         ; DAA0
    LDA $09D0,Y                 ; DAA1
    CMP #$04                    ; DAA4
    BNE LDAEB                   ; DAA6
    JSR SetPlayerHitPartnerAction2; DAA8
    RTS                         ; DAAB
CheckPlayerHitByClass6:
; as CheckPlayerHitByClass4 for class 6, but without the bit-6 (hit this frame) test
    LDA $09E0,X                 ; DAAC
    AND #$3F                    ; DAAF
    TAY                         ; DAB1
    LDA $09D0,Y                 ; DAB2
    CMP #$06                    ; DAB5
    BNE LDAEB                   ; DAB7
    JSR SetPlayerHitPartnerAction2; DAB9
    RTS                         ; DABC
SetPlayerHitPartnerAction2:
; sound $15, $05C8 = 2, partner hit class 0 and action 2, player action 1 (tail of CheckPlayerHitByClass4 and CheckPlayerHitByClass6)
    LDA #$15                    ; DABD
    STA $0CDF                   ; DABF
    LDA #$02                    ; DAC2
    STA $05C8                   ; DAC4
    LDA #$00                    ; DAC7
    STA $09D0,Y                 ; DAC9
    LDA #$02                    ; DACC
    STA EVTAction,Y             ; DACE
    LDA EVTConvert,Y            ; DAD1
    AND #$8F                    ; DAD4
    ORA #$80                    ; DAD6
    STA EVTConvert,Y            ; DAD8
    LDA #$01                    ; DADB
    STA EVTAction,X             ; DADD
    LDA EVTConvert,X            ; DAE0
    AND #$8F                    ; DAE3
    ORA #$80                    ; DAE5
    STA EVTConvert,X            ; DAE7
    RTS                         ; DAEA
LDAEB:
    RTS                         ; DAEB
SetPlayerHitPartnerAction1:
; $05E4 = 1, $05C8 + 1, partner action 1 and hit class 0, player action 1
    LDA #$01                    ; DAEC
    STA $05E4                   ; DAEE
    INC $05C8                   ; DAF1
    LDA #$01                    ; DAF4
    STA EVTAction,Y             ; DAF6
    LDA EVTConvert,Y            ; DAF9
    AND #$8F                    ; DAFC
    ORA #$80                    ; DAFE
    STA EVTConvert,Y            ; DB00
    LDA #$00                    ; DB03
    STA $09D0,Y                 ; DB05
    LDA #$01                    ; DB08
    STA EVTAction,X             ; DB0A
    LDA EVTConvert,X            ; DB0D
    AND #$8F                    ; DB10
    ORA #$80                    ; DB12
    STA EVTConvert,X            ; DB14
    RTS                         ; DB17
LDB18:
    LDA $09D0,Y                 ; DB18
    CMP #$08                    ; DB1B
    BNE LDB91                   ; DB1D
    LDA $05C8                   ; DB1F
    CMP #$01                    ; DB22
    BNE LDB2F                   ; DB24
    LDA #$15                    ; DB26
    STA $0CDF                   ; DB28
    JSR SetPlayerHitPartnerAction1; DB2B
    RTS                         ; DB2E
LDB2F:
    LDA #$13                    ; DB2F
    STA $0CDF                   ; DB31
    JSR SetPlayerHitPartnerAction1; DB34
    RTS                         ; DB37
CheckPlayerHitByClass2or8:
; player hit by a class-2 object (SetPlayerHitPartnerAction3) or a class-8 object (SetPlayerHitPartnerAction1); sound $15 if $05C8 = 1, else $13
    LDA $09E0,X                 ; DB38
    AND #$40                    ; DB3B
    BEQ LDB91                   ; DB3D
    LDA $09E0,X                 ; DB3F
    AND #$3F                    ; DB42
    TAY                         ; DB44
    LDA $09D0,Y                 ; DB45
    CMP #$02                    ; DB48
    BNE LDB18                   ; DB4A
    LDA $05C8                   ; DB4C
    CMP #$01                    ; DB4F
    BNE LDB5C                   ; DB51
    LDA #$15                    ; DB53
    STA $0CDF                   ; DB55
    JSR SetPlayerHitPartnerAction3; DB58
    RTS                         ; DB5B
LDB5C:
    LDA #$13                    ; DB5C
    STA $0CDF                   ; DB5E
    JSR SetPlayerHitPartnerAction3; DB61
    RTS                         ; DB64
SetPlayerHitPartnerAction3:
; as SetPlayerHitPartnerAction1 with partner action 3
    LDA #$01                    ; DB65
    STA $05E4                   ; DB67
    INC $05C8                   ; DB6A
    LDA #$03                    ; DB6D
    STA EVTAction,Y             ; DB6F
    LDA EVTConvert,Y            ; DB72
    AND #$8F                    ; DB75
    ORA #$80                    ; DB77
    STA EVTConvert,Y            ; DB79
    LDA #$00                    ; DB7C
    STA $09D0,Y                 ; DB7E
    LDA #$01                    ; DB81
    STA EVTAction,X             ; DB83
    LDA EVTConvert,X            ; DB86
    AND #$8F                    ; DB89
    ORA #$80                    ; DB8B
    STA EVTConvert,X            ; DB8D
    RTS                         ; DB90
LDB91:
    RTS                         ; DB91
LDB92:
    .incbin "baserom.bin", $3DDB92, $046E   ; 0% read by CPU
