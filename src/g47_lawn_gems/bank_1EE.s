; Lawn Gems -- bank $1EE, file $3DC000-$3DDFFF, CPU $C000-$DFFF
; code 5325 bytes, CPU data 1660, graphics 0, untouched 2484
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
    STA MapSpeedY               ; C11F
    LDA #$00                    ; C121
    STA MapSpeedX               ; C123
    LDA #$80                    ; C125
    STA MapScrollRequest        ; C127
    LDA PadHeld                 ; C129
    AND #$01                    ; C12B
    BEQ LC133                   ; C12D
    LDA #$02                    ; C12F
    STA MapSpeedX               ; C131
LC133:
    LDA PadHeld                 ; C133
    AND #$02                    ; C135
    BEQ LC13D                   ; C137
    LDA #$FE                    ; C139
    STA MapSpeedX               ; C13B
LC13D:
    LDA PadHeld                 ; C13D
    AND #$04                    ; C13F
    BEQ LC147                   ; C141
    LDA #$02                    ; C143
    STA MapSpeedY               ; C145
LC147:
    LDA PadHeld                 ; C147
    AND #$08                    ; C149
    BEQ LC151                   ; C14B
    LDA #$FE                    ; C14D
    STA MapSpeedY               ; C14F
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
    STA MapScrollRequest        ; C15F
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
    LDA StageNumber             ; C17F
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
    STA StageLayout             ; C19D
    INY                         ; C19F
    LDA ($04),Y                 ; C1A0
    STA StageGfxBits            ; C1A2
    INY                         ; C1A4
    LDA ($04),Y                 ; C1A5
    STA StageRecordByte2        ; C1A7
    INY                         ; C1A9
    LDA ($04),Y                 ; C1AA
    STA StageRecordByte3        ; C1AC
    INY                         ; C1AE
    LDA ($04),Y                 ; C1AF
    STA StageChrBank0           ; C1B1
    INY                         ; C1B3
    LDA ($04),Y                 ; C1B4
    STA StageChrBank1           ; C1B6
    INY                         ; C1B8
    LDA ($04),Y                 ; C1B9
    STA StageChrHiBits          ; C1BB
    INY                         ; C1BD
    LDA ($04),Y                 ; C1BE
    STA StageRecordByte7        ; C1C0
    INY                         ; C1C2
    LDA ($04),Y                 ; C1C3
    STA StageFirstScreen        ; C1C5
    INY                         ; C1C7
    LDA ($04),Y                 ; C1C8
    STA StageFirstScreen+1      ; C1CA
    INY                         ; C1CC
    LDA ($04),Y                 ; C1CD
    STA StagePalettePtr         ; C1CF
    INY                         ; C1D1
    LDA ($04),Y                 ; C1D2
    STA StagePalettePtr+1       ; C1D4
    LDA Reg2010_Shadow          ; C1D6
    AND #$6D                    ; C1D8
    ORA #$04                    ; C1DA
    ORA StageGfxBits            ; C1DC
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
    ADC StageChrBank0           ; C1F0
    STA StageChrBank0           ; C1F2
    LDA LaunchChrBase           ; C1F4
    CLC                         ; C1F6
    ADC #$00                    ; C1F7
    ASL A                       ; C1F9
    CLC                         ; C1FA
    ADC StageChrBank1           ; C1FB
    STA StageChrBank1           ; C1FD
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
    ADC StageChrBank0           ; C20F
    STA StageChrBank0           ; C211
    LDA LaunchChrBase           ; C213
    CLC                         ; C215
    ADC #$00                    ; C216
    ASL A                       ; C218
    ASL A                       ; C219
    ASL A                       ; C21A
    ASL A                       ; C21B
    CLC                         ; C21C
    ADC StageChrBank1           ; C21D
    STA StageChrBank1           ; C21F
LC221:
    LDA StageChrBank0           ; C221
    STA ChrBank0000             ; C223
    LDA StageChrBank1           ; C225
    STA ChrBank0800             ; C227
    JSR WriteChrBanks           ; C229
    LDA Reg2018_Shadow          ; C22C
    AND #$F7                    ; C22E
    ORA StageChrHiBits          ; C230
    STA Reg2018_Shadow          ; C232
    STA VT_CHR_VA18             ; C234
    JSR DrawStageNametables     ; C237
    LDA StagePalettePtr         ; C23A
    STA $04                     ; C23C
    LDA StagePalettePtr+1       ; C23E
    STA $05                     ; C240
    LDY #$00                    ; C242
    LDX #$00                    ; C244
LC246:
    LDA ($04),Y                 ; C246
    STA PaletteBuffer,X         ; C248
    INY                         ; C24B
    LDA ($04),Y                 ; C24C
    STA PaletteBytes+128,X      ; C24E
    INY                         ; C251
    INX                         ; C252
    CPX #$10                    ; C253
    BNE LC246                   ; C255
    LDX #$00                    ; C257
LC259:
    LDA ($04),Y                 ; C259
    STA PaletteBytes+32,X       ; C25B
    INY                         ; C25E
    LDA ($04),Y                 ; C25F
    STA PaletteBytes+160,X      ; C261
    INY                         ; C264
    INX                         ; C265
    CPX #$10                    ; C266
    BNE LC259                   ; C268
    LDX #$00                    ; C26A
LC26C:
    LDA ($04),Y                 ; C26C
    STA PaletteBytes+64,X       ; C26E
    INY                         ; C271
    LDA ($04),Y                 ; C272
    STA PaletteBytes+192,X      ; C274
    INY                         ; C277
    INX                         ; C278
    CPX #$10                    ; C279
    BNE LC26C                   ; C27B
    LDX #$00                    ; C27D
LC27F:
    LDA ($04),Y                 ; C27F
    STA PaletteBytes+96,X       ; C281
    INY                         ; C284
    LDA ($04),Y                 ; C285
    STA PaletteBytes+224,X      ; C287
    INY                         ; C28A
    INX                         ; C28B
    CPX #$10                    ; C28C
    BNE LC27F                   ; C28E
    LDA PaletteBuffer           ; C290
    STA PaletteBytes+8          ; C293
    STA PaletteBytes+16         ; C296
    STA PaletteBytes+24         ; C299
    LDA StageStartNametable     ; C29C
    AND #$03                    ; C29E
    STA $0F                     ; C2A0
    LDA PPUCTRL_Shadow          ; C2A2
    AND #$FC                    ; C2A4
    ORA $0F                     ; C2A6
    STA PPUCTRL_Shadow          ; C2A8
    LDA StageStartScrollY       ; C2AA
    AND #$0F                    ; C2AC
    ASL A                       ; C2AE
    ASL A                       ; C2AF
    ASL A                       ; C2B0
    ASL A                       ; C2B1
    STA ScrollY                 ; C2B2
    LDA StageStartScrollX       ; C2B4
    AND #$0F                    ; C2B6
    ASL A                       ; C2B8
    ASL A                       ; C2B9
    ASL A                       ; C2BA
    ASL A                       ; C2BB
    STA ScrollX                 ; C2BC
    LDA StageStartScrollY       ; C2BE
    AND #$10                    ; C2C0
    LSR A                       ; C2C2
    LSR A                       ; C2C3
    LSR A                       ; C2C4
    STA $0F                     ; C2C5
    LDA StageStartScrollX       ; C2C7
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
    LDA StageLayout             ; C300
    AND #$03                    ; C302
    JSR JumpTableA              ; C304
    .word DrawNametablesLayout0 ; C307
    .word DrawNametablesLayout1 ; C309
    .word DrawNametablesLayout2 ; C30B
    .word DrawNametablesLayout3 ; C30D
DrawNametablesLayout0:
    LDA #$00                    ; C30F
    STA ScreenOffset            ; C311
    LDA #$00                    ; C313
    STA $00                     ; C315
    LDA #$20                    ; C317
    STA $01                     ; C319
    JSR DrawNametable           ; C31B
    RTS                         ; C31E
DrawNametablesLayout1:
    LDA #$00                    ; C31F
    STA ScreenOffset            ; C321
    LDA #$00                    ; C323
    STA $00                     ; C325
    LDA #$20                    ; C327
    STA $01                     ; C329
    JSR DrawNametable           ; C32B
    LDA #$01                    ; C32E
    STA ScreenOffset            ; C330
    LDA #$00                    ; C332
    STA $00                     ; C334
    LDA #$2C                    ; C336
    STA $01                     ; C338
    JSR DrawNametable           ; C33A
    RTS                         ; C33D
DrawNametablesLayout2:
    LDA #$00                    ; C33E
    STA ScreenOffset            ; C340
    LDA #$00                    ; C342
    STA $00                     ; C344
    LDA #$20                    ; C346
    STA $01                     ; C348
    JSR DrawNametable           ; C34A
    LDA #$01                    ; C34D
    STA ScreenOffset            ; C34F
    LDA #$00                    ; C351
    STA $00                     ; C353
    LDA #$2C                    ; C355
    STA $01                     ; C357
    JSR DrawNametable           ; C359
    RTS                         ; C35C
DrawNametablesLayout3:
    LDA #$00                    ; C35D
    STA ScreenOffset            ; C35F
    LDA #$00                    ; C361
    STA $00                     ; C363
    LDA #$20                    ; C365
    STA $01                     ; C367
    JSR DrawNametable           ; C369
    RTS                         ; C36C
DrawNametable:
    LDA StageFirstScreen        ; C36D
    CLC                         ; C36F
    ADC ScreenOffset            ; C370
    STA $06                     ; C372
    LDA StageFirstScreen+1      ; C374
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
    LDA StageFirstScreen        ; C39C
    CLC                         ; C39E
    ADC ScreenOffset            ; C39F
    AND #$07                    ; C3A1
    STA $07                     ; C3A3
    LDA StageFirstScreen+1      ; C3A5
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
    STA AttrTableCopy,X         ; C416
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
    ADC StageFirstScreen        ; C431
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
    ADC StageFirstScreen        ; C44A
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
    ADC StageFirstScreen        ; C4C4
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
    STA ScreenOffset            ; C4D8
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
    ADC ScreenOffset            ; C50C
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
    ADC StageFirstScreen        ; C523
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
    ADC ScreenOffset            ; C53A
    AND #$40                    ; C53C
    LSR A                       ; C53E
    LSR A                       ; C53F
    LSR A                       ; C540
    LSR A                       ; C541
    LSR A                       ; C542
    STA $0F                     ; C543
    LDA $04                     ; C545
    CLC                         ; C547
    ADC ScreenOffset            ; C548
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
    ADC ScreenOffset            ; C59A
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
    ADC ScreenOffset            ; C5C7
    AND #$40                    ; C5C9
    LSR A                       ; C5CB
    LSR A                       ; C5CC
    LSR A                       ; C5CD
    LSR A                       ; C5CE
    LSR A                       ; C5CF
    STA $0E                     ; C5D0
    LDA $02                     ; C5D2
    CLC                         ; C5D4
    ADC ScreenOffset            ; C5D5
    AND #$02                    ; C5D7
    LSR A                       ; C5D9
    CLC                         ; C5DA
    ADC $0E                     ; C5DB
    ASL A                       ; C5DD
    ASL A                       ; C5DE
    CLC                         ; C5DF
    ADC $0F                     ; C5E0
    TAY                         ; C5E2
    LDA AttrTableCopy,X         ; C5E3
    AND LC659,Y                 ; C5E6
    ORA LC649,Y                 ; C5E9
    STA AttrTableCopy,X         ; C5EC
    LDA AttrTableCopy,X         ; C5EF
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
; data region $3DC645-$3DC645 (table): bank 1EE $C645: entry 0 ($03) of the 4-byte attribute mask table $C645 ($03,$0C,$30,$C0), read by AND $C645,Y at $C553 in CopyScreenAttribute with Y = 0-3 (two position bits: (v AND $40) >> 5 plus (v AND $02) >> 1, added into $0F and moved to Y by the TAY just before), so entry 0 is read when both bits are clear; the routine did not run in the recordings (entries 1-3 are counted as a copy of the same library table read in other games): no recording touches it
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
    LDA ObjHitBottom,X          ; C670
    CLC                         ; C673
    ADC ObjHitTop,X             ; C674
    LSR A                       ; C677
    STA $0E                     ; C678
    LDA EVTYPosiL,X             ; C67A
    SEC                         ; C67D
    SBC ObjHitTop,X             ; C67E
    STA HitCenterY              ; C681
    LDA ObjYHi,X                ; C683
    SBC #$00                    ; C686
    STA HitCenterY+1            ; C688
    LDA HitCenterY              ; C68A
    CLC                         ; C68C
    ADC $0E                     ; C68D
    STA HitCenterY              ; C68F
    LDA HitCenterY+1            ; C691
    ADC #$00                    ; C693
    STA HitCenterY+1            ; C695
    RTS                         ; C697
HitCenterXOfX:
    LDA ObjHitRight,X           ; C698
    CLC                         ; C69B
    ADC ObjHitLeft,X            ; C69C
    LSR A                       ; C69F
    STA HitHalfWidth            ; C6A0
    LDA EVTXPosiL,X             ; C6A2
    SEC                         ; C6A5
    SBC ObjHitLeft,X            ; C6A6
    STA HitCenterX              ; C6A9
    LDA ObjXHi,X                ; C6AB
    SBC #$00                    ; C6AE
    STA HitCenterX+1            ; C6B0
    LDA HitCenterX              ; C6B2
    CLC                         ; C6B4
    ADC HitHalfWidth            ; C6B5
    STA HitCenterX              ; C6B7
    LDA HitCenterX+1            ; C6B9
    ADC #$00                    ; C6BB
    STA HitCenterX+1            ; C6BD
    RTS                         ; C6BF
HitCenterOfY:
    JSR HitCenterYOfY           ; C6C0
    JSR HitCenterXOfY           ; C6C3
    RTS                         ; C6C6
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; C6C7
    CLC                         ; C6CA
    ADC ObjHitTop,Y             ; C6CB
    LSR A                       ; C6CE
    STA $00                     ; C6CF
    LDA EVTYPosiL,Y             ; C6D1
    SEC                         ; C6D4
    SBC ObjHitTop,Y             ; C6D5
    STA $06                     ; C6D8
    LDA ObjYHi,Y                ; C6DA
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
    LDA ObjHitRight,Y           ; C6EF
    CLC                         ; C6F2
    ADC ObjHitLeft,Y            ; C6F3
    LSR A                       ; C6F6
    STA $04                     ; C6F7
    LDA EVTXPosiL,Y             ; C6F9
    SEC                         ; C6FC
    SBC ObjHitLeft,Y            ; C6FD
    STA $02                     ; C700
    LDA ObjXHi,Y                ; C702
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
    LDA HitHalfWidth            ; C71E
    CLC                         ; C720
    ADC $04                     ; C721
    STA $04                     ; C723
    LDA HitCenterY              ; C725
    SEC                         ; C727
    SBC $06                     ; C728
    STA $06                     ; C72A
    LDA HitCenterY+1            ; C72C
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
    LDA HitCenterX              ; C745
    SEC                         ; C747
    SBC $02                     ; C748
    STA $02                     ; C74A
    LDA HitCenterX+1            ; C74C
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
    STA ObjHitBy,Y              ; C77D
    TYA                         ; C780
    ORA #$40                    ; C781
    STA ObjHitBy,X              ; C783
    LDA ObjHealth,X             ; C786
    CMP #$FF                    ; C789
    BEQ LC798                   ; C78B
    SEC                         ; C78D
    SBC ObjDamage,Y             ; C78E
    BCS LC795                   ; C791
    LDA #$00                    ; C793
LC795:
    STA ObjHealth,X             ; C795
LC798:
    LDA ObjHealth,Y             ; C798
    CMP #$FF                    ; C79B
    BEQ LC7AA                   ; C79D
    SEC                         ; C79F
    SBC ObjDamage,X             ; C7A0
    BCS LC7A7                   ; C7A3
    LDA #$00                    ; C7A5
LC7A7:
    STA ObjHealth,Y             ; C7A7
LC7AA:
    RTS                         ; C7AA
    LDX #$00                    ; C7AB
LC7AD:
    LDA ObjHitClass,X           ; C7AD
    AND #$0F                    ; C7B0
    BEQ LC7D7                   ; C7B2
    JSR HitCenterOfX            ; C7B4
    LDY #$0F                    ; C7B7
LC7B9:
    TYA                         ; C7B9
    EOR FrameCounter            ; C7BA
    AND #$01                    ; C7BC
    BNE LC7D2                   ; C7BE
    LDA ObjHitClass,Y           ; C7C0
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
    LDA ObjHitClass,X           ; C7DF
    AND #$0F                    ; C7E2
    BEQ LC809                   ; C7E4
    JSR HitCenterOfX            ; C7E6
    LDY #$02                    ; C7E9
LC7EB:
    TYA                         ; C7EB
    EOR FrameCounter            ; C7EC
    AND #$01                    ; C7EE
    BNE LC804                   ; C7F0
    LDA ObjHitClass,Y           ; C7F2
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
    LDA ObjHitClass,X           ; C811
    AND #$0F                    ; C814
    BEQ LC83B                   ; C816
    JSR HitCenterOfX            ; C818
    LDY #$09                    ; C81B
LC81D:
    TYA                         ; C81D
    EOR FrameCounter            ; C81E
    AND #$01                    ; C820
    BNE LC836                   ; C822
    LDA ObjHitClass,Y           ; C824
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
    LDA ObjHitClass,X           ; C843
    AND #$0F                    ; C846
    BEQ LC86D                   ; C848
    JSR HitCenterOfX            ; C84A
    LDY #$0E                    ; C84D
LC84F:
    TYA                         ; C84F
    EOR FrameCounter            ; C850
    AND #$01                    ; C852
    BNE LC868                   ; C854
    LDA ObjHitClass,Y           ; C856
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
    LDA ObjHitClass,X           ; C875
    AND #$0F                    ; C878
    BEQ LC89F                   ; C87A
    JSR HitCenterOfX            ; C87C
    LDY #$09                    ; C87F
LC881:
    TYA                         ; C881
    EOR FrameCounter            ; C882
    AND #$01                    ; C884
    BNE LC89A                   ; C886
    LDA ObjHitClass,Y           ; C888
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
; data region $3DC8A5-$3DC8DF (unused): bank 1EE $C8A5-$C8DF: the kernel hit-check loop $C8A5 that nothing calls (LDX #$00, LDA $09D0,X, AND #$0F, BEQ $C8DC, LDA #$FF, STA $0BE0,X, JSR $C669, LDY #$0F, LDA $09D0,Y, AND #$0F, BEQ $C8D7, LDA #$FF, STA $0BE0,Y, JSR $C6C0, JSR $C717, BCC $C8D7, JSR $C77A, TYA, STA $0BE0,X, TXA, STA $0BE0,Y, INY, CPY #$10, BNE $C8B8, INX, CPX #$02, BNE $C8A7, RTS: objects 0-1 against object $0F, partners stored in $0BE0), whose last two instructions BNE $C8A7 / RTS are noted at $C8E0; every byte decodes in line from $C8A5 to that RTS; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 1E8-1EF gives $C8A5 and no branch targets it; no instruction in it ran in the recordings: the two flags are discarded reads, $C8A5 after the RTS at $C8A4 and $C8DF from the page-crossing branch at $C80C
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$E0,$0B,$20,$69
    .byte $C6,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$E0,$0B,$20
    .byte $C0,$C6,$20,$17,$C7,$90,$0B,$20,$7A,$C7,$98,$9D,$E0,$0B,$8A,$99
    .byte $E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$02,$D0
; data region $3DC8E0-$3DC8E1 (unused): bank 1EE: the end (BNE $C8A7 / RTS) of a hit-check loop routine at $C8A5 (objects 0-1 against the others, partners in $0BE0), like Fun Moves' $D6B8; its other bytes are the line for $3DC8A5; nothing calls $C8A5
    .byte $C6,$60
ClearHitFlags:
    LDX #$00                    ; C8E2
LC8E4:
    LDA ObjHitBy,X              ; C8E4
    AND #$40                    ; C8E7
    BEQ LC8F3                   ; C8E9
    LDA ObjHitBy,X              ; C8EB
    AND #$BF                    ; C8EE
    STA ObjHitBy,X              ; C8F0
LC8F3:
    INX                         ; C8F3
    CPX #$10                    ; C8F4
    BNE LC8E4                   ; C8F6
    RTS                         ; C8F8
StateMajor4:
    INC Level                   ; C8F9
    LDA Level                   ; C8FC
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
    STA GemsLeftDigits          ; C912
    LDA #$03                    ; C915
    STA GemsLeftDigits+1        ; C917
    LDA #$0B                    ; C91A
    STA ClockDigits             ; C91C
    LDA #$05                    ; C91F
    STA ClockDigits+1           ; C921
    LDA #$02                    ; C924
    STA ClockDigits+2           ; C926
    LDA #$98                    ; C929
    STA SpawnY                  ; C92B
    LDA #$18                    ; C92E
    STA SpawnX                  ; C930
    LDA #$00                    ; C933
    STA SpawnXHi                ; C935
    STA SpawnYHi                ; C938
    LDA #$00                    ; C93B
    STA SpawnType               ; C93D
    JSR SpawnPlayer             ; C940
    LDA #$D8                    ; C943
    STA SpawnY                  ; C945
    LDA #$D4                    ; C948
    STA SpawnX                  ; C94A
    LDA #$00                    ; C94D
    STA SpawnXHi                ; C94F
    STA SpawnYHi                ; C952
    JSR SpawnType3Slots2to8     ; C955
    LDA #$20                    ; C958
    JSR SetStateMajor           ; C95A
    RTS                         ; C95D
StartLevel1:
; StateMajor4 table entry 1, as StartLevel0 with other counters and player position
    LDA #$01                    ; C95E
    STA GemsLeftDigits          ; C960
    LDA #$03                    ; C963
    STA GemsLeftDigits+1        ; C965
    LDA #$0B                    ; C968
    STA ClockDigits             ; C96A
    LDA #$03                    ; C96D
    STA ClockDigits+1           ; C96F
    LDA #$02                    ; C972
    STA ClockDigits+2           ; C974
    LDA #$28                    ; C977
    STA SpawnY                  ; C979
    LDA #$18                    ; C97C
    STA SpawnX                  ; C97E
    LDA #$00                    ; C981
    STA SpawnXHi                ; C983
    STA SpawnYHi                ; C986
    LDA #$00                    ; C989
    STA SpawnType               ; C98B
    JSR SpawnPlayer             ; C98E
    LDA #$D8                    ; C991
    STA SpawnY                  ; C993
    LDA #$D4                    ; C996
    STA SpawnX                  ; C998
    LDA #$00                    ; C99B
    STA SpawnXHi                ; C99D
    STA SpawnYHi                ; C9A0
    JSR SpawnType3Slots2to8     ; C9A3
    LDA #$20                    ; C9A6
    JSR SetStateMajor           ; C9A8
    RTS                         ; C9AB
StartLevel2:
; StateMajor4 table entry 2
    LDA #$03                    ; C9AC
    STA GemsLeftDigits          ; C9AE
    LDA #$03                    ; C9B1
    STA GemsLeftDigits+1        ; C9B3
    LDA #$0B                    ; C9B6
    STA ClockDigits             ; C9B8
    LDA #$03                    ; C9BB
    STA ClockDigits+1           ; C9BD
    LDA #$02                    ; C9C0
    STA ClockDigits+2           ; C9C2
    LDA #$58                    ; C9C5
    STA SpawnY                  ; C9C7
    LDA #$38                    ; C9CA
    STA SpawnX                  ; C9CC
    LDA #$00                    ; C9CF
    STA SpawnXHi                ; C9D1
    STA SpawnYHi                ; C9D4
    LDA #$00                    ; C9D7
    STA SpawnType               ; C9D9
    JSR SpawnPlayer             ; C9DC
    LDA #$D8                    ; C9DF
    STA SpawnY                  ; C9E1
    LDA #$D4                    ; C9E4
    STA SpawnX                  ; C9E6
    LDA #$00                    ; C9E9
    STA SpawnXHi                ; C9EB
    STA SpawnYHi                ; C9EE
    JSR SpawnType3Slots2to8     ; C9F1
    LDA #$20                    ; C9F4
    JSR SetStateMajor           ; C9F6
    RTS                         ; C9F9
StartLevel3:
; StateMajor4 table entry 3
    LDA #$08                    ; C9FA
    STA GemsLeftDigits          ; C9FC
    LDA #$03                    ; C9FF
    STA GemsLeftDigits+1        ; CA01
    LDA #$0B                    ; CA04
    STA ClockDigits             ; CA06
    LDA #$03                    ; CA09
    STA ClockDigits+1           ; CA0B
    LDA #$02                    ; CA0E
    STA ClockDigits+2           ; CA10
    LDA #$38                    ; CA13
    STA SpawnY                  ; CA15
    LDA #$18                    ; CA18
    STA SpawnX                  ; CA1A
    LDA #$00                    ; CA1D
    STA SpawnXHi                ; CA1F
    STA SpawnYHi                ; CA22
    LDA #$00                    ; CA25
    STA SpawnType               ; CA27
    JSR SpawnPlayer             ; CA2A
    LDA #$D8                    ; CA2D
    STA SpawnY                  ; CA2F
    LDA #$D4                    ; CA32
    STA SpawnX                  ; CA34
    LDA #$00                    ; CA37
    STA SpawnXHi                ; CA39
    STA SpawnYHi                ; CA3C
    JSR SpawnType3Slots2to8     ; CA3F
    LDA #$20                    ; CA42
    JSR SetStateMajor           ; CA44
    RTS                         ; CA47
StartLevel4:
; StateMajor4 table entry 4
    LDA #$06                    ; CA48
    STA GemsLeftDigits          ; CA4A
    LDA #$03                    ; CA4D
    STA GemsLeftDigits+1        ; CA4F
    LDA #$0B                    ; CA52
    STA ClockDigits             ; CA54
    LDA #$03                    ; CA57
    STA ClockDigits+1           ; CA59
    LDA #$02                    ; CA5C
    STA ClockDigits+2           ; CA5E
    LDA #$28                    ; CA61
    STA SpawnY                  ; CA63
    LDA #$A8                    ; CA66
    STA SpawnX                  ; CA68
    LDA #$00                    ; CA6B
    STA SpawnXHi                ; CA6D
    STA SpawnYHi                ; CA70
    LDA #$00                    ; CA73
    STA SpawnType               ; CA75
    JSR SpawnPlayer             ; CA78
    LDA #$D8                    ; CA7B
    STA SpawnY                  ; CA7D
    LDA #$D4                    ; CA80
    STA SpawnX                  ; CA82
    LDA #$00                    ; CA85
    STA SpawnXHi                ; CA87
    STA SpawnYHi                ; CA8A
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
    LDA SecondsPlayed           ; CA9C
    CMP #$1E                    ; CA9F
    BCC LCAC3                   ; CAA1
    LDA PadHeld                 ; CAA3
    AND #$40                    ; CAA5
    BEQ LCAC3                   ; CAA7
    LDA #$15                    ; CAA9
    STA SndRequest              ; CAAB
    LDA #$02                    ; CAAE
    STA PlayerHitCount          ; CAB0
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
; data region $3DCAC4-$3DCAC4 (table): bank 1EE $CAC4: low byte of the word $CAC6 at $CAC4, entry 0 of the group list of object type $0A (entry 10, word at $A015, of the type table $A001 in bank 1ED), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 2 * (ObjAnimSet >> 4)) just before the high byte $CAC5 at $E97A; a type-$0A object is created by SpawnType10Slots2to8 (called at $BEEC); the high byte is noted at $CAC5; no such object was created in the recordings, and its only flag in the recordings is the discarded read after the RTS at $CAC3
    .addr LCAC6                 ; CAC4
LCAC6:
; data region $3DCAC6-$3DCAC7 (table): bank 1EE: entry 0 of the set table at $CAC6 (entry 0 of the group table at $CAC4) (1 word up to $CAC8), read by EVTCVTFun with (ObjAnimSet & $0F) * 2
    .addr LCAC8                 ; CAC6
LCAC8:
; data region $3DCAC8-$3DCAC9 (table): bank 1EE: entry 0 of the action table at $CAC8 (entry 0 of the set table at $CAC6) (1 word up to $CACA), read by EVTCVTFun with EVTAction * 2
    .addr LCACA                 ; CAC8
LCACA:
; data region $3DCACA-$3DCAD2 (table): bank 1EE: bytes +0-+8 of action record $CACA (entry 0 of the action table at $CAC8): handler word, ticks, frame count 1, speeds (+4-+7, SetObjectSpeed), 1 frame number (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LCAD3                 ; CACA
    .byte $C0,$01,$00,$00,$00,$00,$52
LCAD3:
; data region $3DCAD3-$3DCAF3 (code): bank 1EE: handler $CAD3 of action record $CACA (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $CAD3-$CAF3)
    LDA EVTSpeed,X              ; CAD3
    ORA #$80                    ; CAD6
    STA EVTSpeed,X              ; CAD8
    LDA #$58                    ; CADB
    STA EVTDispY,X              ; CADD
    LDA #$80                    ; CAE0
    STA EVTDispX,X              ; CAE2
    JSR CheckAnimLastTick       ; CAE5
    BNE LCAF3                   ; CAE8
    JSR ClearAllObjects         ; CAEA
    LDA #$40                    ; CAED
    JSR SetStateMajor           ; CAEF
    RTS                         ; CAF2
LCAF3:
    RTS                         ; CAF3
HandleHitByClass4:
; if the object was hit (bit 6 of $09E0) by a hit-class-4 object: clear its class, $0C0A,Y = 1, partner action 1
    LDA ObjHitBy,X              ; CAF4
    AND #$40                    ; CAF7
    BEQ LCB22                   ; CAF9
    LDA ObjHitBy,X              ; CAFB
    AND #$3F                    ; CAFE
    TAY                         ; CB00
    LDA ObjHitClass,Y           ; CB01
    CMP #$04                    ; CB04
    BNE LCB22                   ; CB06
    LDA #$00                    ; CB08
    STA ObjHitClass,Y           ; CB0A
    LDA #$01                    ; CB0D
    STA SpawnHitClass,Y         ; CB0F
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
; data region $3DCB23-$3DCB23 (table): bank 1EE $CB23: low byte of entry 0 (word $CB25, the set list) of the group list $CB23 of object type 11 (type table $A001 entry 11), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $CB24 at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $CB22, so its own flag proves nothing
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
; data region $3DCB3C-$3DCB3C (table): bank 1EE $CB3C: low byte of the handler word $CB48 at +0 of action record $CB3C (object type 11, group 0, set 0, action 1: entry 1 of action list $CB27), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $CB3D at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $CB48 runs), so this byte is really read; it is also the discarded read after the RTS at $CB3B, which is why its own flag proves nothing
    .addr LCB48                 ; CB3C
    .byte $08,$04,$00,$00,$00,$00,$55,$56,$57,$58
LCB48:
    JSR CheckAnimLastTick       ; CB48
    BNE LCBA5                   ; CB4B
    JSR ClearObject             ; CB4D
    INC Type11SpawnCount        ; CB50
    LDA Type11SpawnCount        ; CB53
    CMP #$01                    ; CB56
    BEQ LCB63                   ; CB58
    CMP #$02                    ; CB5A
    BEQ LCB79                   ; CB5C
    CMP #$03                    ; CB5E
    BEQ LCB8F                   ; CB60
    RTS                         ; CB62
LCB63:
    LDA #$C8                    ; CB63
    STA SpawnY                  ; CB65
    LDA #$00                    ; CB68
    STA SpawnYHi                ; CB6A
    STA SpawnXHi                ; CB6D
    LDA #$78                    ; CB70
    STA SpawnX                  ; CB72
    JSR SpawnType11Slots2to8    ; CB75
    RTS                         ; CB78
LCB79:
    LDA #$C8                    ; CB79
    STA SpawnY                  ; CB7B
    LDA #$00                    ; CB7E
    STA SpawnYHi                ; CB80
    STA SpawnXHi                ; CB83
    LDA #$B8                    ; CB86
    STA SpawnX                  ; CB88
    JSR SpawnType11Slots2to8    ; CB8B
    RTS                         ; CB8E
LCB8F:
    LDA #$C8                    ; CB8F
    STA SpawnY                  ; CB91
    LDA #$00                    ; CB94
    STA SpawnYHi                ; CB96
    STA SpawnXHi                ; CB99
    LDA #$F0                    ; CB9C
    STA SpawnX                  ; CB9E
    JSR SpawnType11Slots2to8    ; CBA1
    RTS                         ; CBA4
LCBA5:
    RTS                         ; CBA5
LCBA6:
; data region $3DCBA6-$3DCBA6 (table): bank 1EE $CBA6: low byte of entry 0 (word $CBA8, the set list) of the group list $CBA6 of object type 9 (type table $A001 entry 9), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $CBA7 at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $CBA5, so its own flag proves nothing
    .addr LCBA8                 ; CBA6
LCBA8:
    .addr LCBAA                 ; CBA8
LCBAA:
    .addr LCBAE                 ; CBAA
; data region $3DCBAC-$3DCBAD (unused): bank 1EE: entry 1 (word $CBEB) of object type 9's action table at $CBAA (entry 0 of the set table at $CBA8; 2 words up to $CBAE), which EVTCVTFun indexes with EVTAction * 2; never read: no type 9 object gets action 1 (the line for $3DCBEB has the trace)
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
    DEC LivesLeft               ; CBCE
    LDA LivesLeft               ; CBD1
    CMP #$00                    ; CBD4
    BEQ LCBE4                   ; CBD6
    JSR ClearAllObjects         ; CBD8
    DEC Level                   ; CBDB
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
; data region $3DCBEB-$3DCBEB (unused): bank 1EE $CBEB: the low byte of the handler word ($CBF4) of action record $CBEB, entry 1 of object type 9's action table $CBAA; the rest of the record is the next line. No type 9 object gets action 1: EVTAction ($0810,X) is written only by InitObject ($ED7A, the spawn record's action byte) and by immediate stores; type 9 (the GAME OVER lettering, frame $53) is spawned only by SpawnType9 $B915 (called at $A16D and $BB08) with action 0 and hit class 0; its two handlers ($CBB7, $CBF4) store no action; every LDA #$01 / STA EVTAction,X is in the handler code of another type, and the STA EVTAction,Y stores of 1 ($CB14, $D9C4, $DAF6) change the hit partner of the running object only after its hit class tested as 4 ($CB04), 7 ($D9B4) or 8 ($DB1B). So the record (ticks $C0, one frame $54: the PAUSE lettering, which the pause object, type 8, shows through its own record $CC12) and its handler (keeps the object at Y $70, X $80) are never used. Its only read flag is the dummy read after the RTS at $CBEA
    .addr LCBF4                 ; CBEB
    .byte $C0,$01,$00,$00,$00,$00,$54
LCBF4:
; data region $3DCBF4-$3DCBFF (unused): bank 1EE: handler $CBF4 of action record $CBEB (word +0): LDA EVTSpeed,X / ORA #$80 / STA EVTSpeed,X / LDA #$70 / STA EVTDispY,X / LDA #$80 / STA EVTDispX,X / JSR CheckAnimLastTick / BNE +0 / RTS (bytes $CBF4-$CBFF), which keeps the object at Y $70, X $80; EVTRunFun's JMP ($0004) would enter it, but no type 9 object gets action 1 (the line for $3DCBEB has the trace); the only word giving $CBF4 is that record's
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
    LDA PauseState              ; CC2A
    BNE LCC32                   ; CC2C
; data region $3DCC2E-$3DCC31 (code): bank 1EE $CC2E-$CC31: JSR ClearObject ($EA16) / RTS, the fall-through of the executed BNE $CC32 at $CC2C (LDA $3F at $CC2A), in the handler $CC1B of the pause object (type 8, record $CC12), run when PauseState $3F is 0: the object removes itself once the pause is over, and no recording ended a pause. The read flags are not table reads: $CC2E has the opcode read after the taken branch, and $CC2F-$CC31 fit the wrong-page dummy reads of the indexed reads of the cell list $CCF9, whose bytes $CD2F-$CD31 lie across the page (the same holds for the read flag on the RTS at $CC29)
    JSR ClearObject             ; CC2E
    RTS                         ; CC31
LCC32:
    LDA ObjFrame,X              ; CC32
    CMP #$FF                    ; CC35
    BEQ LCC3E                   ; CC37
    LDA #$80                    ; CC39
    STA PauseState              ; CC3B
    RTS                         ; CC3D
LCC3E:
    RTS                         ; CC3E
LCC3F:
; data region $3DCC3F-$3DCC3F (table): bank 1EE $CC3F: low byte of the word $CC41 at $CC3F, entry 0 of the group list of object type 7 (entry 7, word at $A00F, of the type table $A001 in bank 1ED), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 2 * (ObjAnimSet >> 4)) just before the high byte $CC40 at $E97A; a type-7 object is created by SpawnType7Slots2to8 (called at $BE29, at a random mowed cell once both gems-left digits are $0A); the high byte is noted at $CC40; no such object was created in the recordings, and its only flag in the recordings is the discarded read after the RTS at $CC3E
    .addr LCC41                 ; CC3F
LCC41:
; data region $3DCC41-$3DCC42 (table): bank 1EE: entry 0 of the set table at $CC41 (entry 0 of the group table at $CC3F) (1 word up to $CC43), read by EVTCVTFun with (ObjAnimSet & $0F) * 2
    .addr LCC43                 ; CC41
LCC43:
; data region $3DCC43-$3DCC46 (table): bank 1EE: entries 0-1 of the action table at $CC43 (entry 0 of the set table at $CC41) (2 words up to $CC47), read by EVTCVTFun with EVTAction * 2
    .addr LCC47                 ; CC43
    .addr LCC68                 ; CC45
LCC47:
; data region $3DCC47-$3DCC51 (table): bank 1EE: bytes +0-+10 of action record $CC47 (entry 0 of the action table at $CC43): handler word, ticks, frame count 3, speeds (+4-+7, SetObjectSpeed), 3 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LCC52                 ; CC47
    .byte $20,$03,$00,$00,$00,$00,$47,$48,$49
LCC52:
; data region $3DCC52-$3DCC67 (code): bank 1EE: handler $CC52 of action record $CC47 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $CC52-$CC67)
    JSR CheckAnimLastTick       ; CC52
    BNE LCC67                   ; CC55
    LDA #$01                    ; CC57
    STA EVTAction,X             ; CC59
    LDA EVTConvert,X            ; CC5C
    AND #$8F                    ; CC5F
    ORA #$80                    ; CC61
    STA EVTConvert,X            ; CC63
    RTS                         ; CC66
LCC67:
    RTS                         ; CC67
LCC68:
; data region $3DCC68-$3DCC70 (table): bank 1EE: bytes +0-+8 of action record $CC68 (entry 1 of the action table at $CC43): handler word, ticks, frame count 1, speeds (+4-+7, SetObjectSpeed), 1 frame number (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LCC71                 ; CC68
    .byte $20,$01,$00,$00,$00,$00,$49
LCC71:
; data region $3DCC71-$3DCC71 (code): bank 1EE: handler $CC71 of action record $CC68 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $CC71-$CC71)
    RTS                         ; CC71
; data region $3DCC72-$3DCC72 (unused): bank 1EE: a lone RTS ($60) after handler $CC71 (itself an RTS); no branch, jump or pointer reaches $CC72
    .byte $60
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
; data region $3DCD79-$3DCD7E (table): bank 1EE: the type-3 cell list of level 1 ($CD79, three Y/X pairs up to the next list $CD7F), entry 1 of the per-level table $CD69, read by DrawCellsType3 $B3C7 and MarkCellsType3 $B408 (LDA $CD69,Y with Level * 2, then pairs up to CellListCount)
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
; data region $3DCF77-$3DCF78 (table): bank 1EE: the type-8 cell list of level 1 ($CF77, one Y/X pair up to the next list $CF79), entry 1 of the per-level table $CF6B, read by MarkCellsType8 $BA2C (LDA $CF6B,Y with Level * 2)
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
    .byte $88,$B8,$98,$B8,$A8,$B8,$B8,$B8,$28,$A8
; data region $3DD007-$3DD01A (unused): bank 1EE: a per-level cell list set in the format of $CD69, $CF6B and $CF91 (4 words $D00F, $D011, $D013, $D015, then their Y/X pair lists), read only by the unused routines $D6EE/$D734 (LDA $D007,Y / $D008,Y with $05E5 * 2)
    .byte $0F,$D0,$11,$D0,$13,$D0,$15,$D0,$78,$D8,$68,$E8,$28,$68,$78,$58
    .byte $A8,$48,$98,$78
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
    INC CellScanIndex           ; D04E
    LDA CellScanIndex           ; D051
    CMP #$08                    ; D054
    BNE LD03D                   ; D056
    LDA #$00                    ; D058
    STA CellScanIndex           ; D05A
    INC CellLoopIndex           ; D05D
    LDA CellLoopIndex           ; D060
    CMP #$20                    ; D063
    BEQ LD03D                   ; D065
    ASL A                       ; D067
    TAY                         ; D068
    LDA LD09E,Y                 ; D069
    STA $02                     ; D06C
    LDA LD09F,Y                 ; D06E
    STA $03                     ; D071
    LDA CellIndex               ; D073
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
    INC CellIndex               ; D08D
    LDA CellIndex               ; D090
    CMP #$04                    ; D093
    BEQ LD098                   ; D095
    RTS                         ; D097
LD098:
    LDA #$00                    ; D098
    STA CellIndex               ; D09A
    RTS                         ; D09D
LD09E:
; data region $3DD09E-$3DD09E (unused): bank 1EE $D09E: the low byte of entry 0 ($05C0) of the word table $D09E, read only by LDA $D09E,Y / LDA $D09F,Y at $D069/$D06E in the title object's handler $D03E with Y = CellLoopIndex * 2; entries 0 and 1 are never read (the next line has the evidence); no other operand, pointer word or lo/hi immediate pair in banks 1E8-1EF gives $D09E. Its only read flag is the dummy read after the RTS at $D09D
    .byte $C0
LD09F:
; data region $3DD09F-$3DD0A1 (unused): bank 1EE: the high byte of entry 0 and entry 1 ($05C2) of the word table $D09E ($05C0, $05C2 ... one RAM address per entry), read at $D069/$D06E with Y = CellLoopIndex * 2 in the handler $D03E of the title screen's object (type 4, spawned only by StateMajor1 at $AC55); never read: StateMajor1 stores CellLoopIndex = 1 ($AC36) before it spawns the object, the handler adds 1 every 8 frames (INC at $D05D) before it reads the table and returns without reading at $20 (CMP #$20 / BEQ at $D063), and when the object reaches X = $FF (CMP #$FF / BEQ $D02B at $D04A) it restarts the title, which stores 1 again; so the index runs 2-$1F, as a trace of the title screen in the emulator shows ($D0A2 first, $D0DC last, then $D02B)
    .byte $05,$C2,$05,$C4,$05,$C6,$05,$C8,$05,$CA,$05,$CC,$05,$CE,$05,$D0
    .byte $05,$D2,$05,$D4,$05,$D6,$05,$D8,$05,$DA,$05,$DC,$05,$DE,$05,$E0
    .byte $05,$E2,$05,$E4,$05,$E6,$05,$E8,$05,$EA,$05,$EC,$05,$EE,$05,$F0
    .byte $05,$F2,$05,$F4,$05,$F6,$05,$F8,$05,$FA,$05,$FC,$05,$FE,$05
LD0DE:
    .byte $00
LD0DF:
    .byte $08,$02,$08,$04,$08,$06,$08
LD0E6:
; data region $3DD0E6-$3DD0E7 (table): bank 1EE: entry 0 of the group table at $D0E6 (entry 6 of the object type table at $A001) (1 word up to $D0E8), read by EVTCVTFun with (ObjAnimSet >> 4) * 2
    .addr LD0E8                 ; D0E6
LD0E8:
; data region $3DD0E8-$3DD0E9 (table): bank 1EE: entry 0 of the set table at $D0E8 (entry 0 of the group table at $D0E6) (1 word up to $D0EA), read by EVTCVTFun with (ObjAnimSet & $0F) * 2
    .addr LD0EA                 ; D0E8
LD0EA:
; data region $3DD0EA-$3DD0F1 (table): bank 1EE: entries 0-3 of the action table at $D0EA (entry 0 of the set table at $D0E8) (4 words up to $D0F2), read by EVTCVTFun with EVTAction * 2
    .addr LD0F2                 ; D0EA
    .addr LD107                 ; D0EC
    .addr LD11C                 ; D0EE
    .addr LD131                 ; D0F0
LD0F2:
; data region $3DD0F2-$3DD0FD (table): bank 1EE: bytes +0-+11 of action record $D0F2 (entry 0 of the action table at $D0EA): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD0FE                 ; D0F2
    .byte $08,$04,$00,$00,$00,$00,$30,$31,$32,$33
LD0FE:
; data region $3DD0FE-$3DD106 (code): bank 1EE: handler $D0FE of action record $D0F2 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D0FE-$D106)
    JSR CheckAnimLastTick       ; D0FE
    BNE LD106                   ; D101
    JSR ClearObject             ; D103
LD106:
    RTS                         ; D106
LD107:
; data region $3DD107-$3DD112 (table): bank 1EE: bytes +0-+11 of action record $D107 (entry 1 of the action table at $D0EA): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD113                 ; D107
    .byte $08,$04,$00,$00,$00,$00,$36,$37,$38,$39
LD113:
; data region $3DD113-$3DD11B (code): bank 1EE: handler $D113 of action records $D107, $D11C (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D113-$D11B)
    JSR CheckAnimLastTick       ; D113
    BNE LD11B                   ; D116
    JSR ClearObject             ; D118
LD11B:
    RTS                         ; D11B
LD11C:
; data region $3DD11C-$3DD127 (table): bank 1EE: bytes +0-+11 of action record $D11C (entry 2 of the action table at $D0EA): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD113                 ; D11C
    .byte $08,$04,$00,$00,$00,$00,$24,$25,$26,$27
; data region $3DD128-$3DD130 (unused): bank 1EE: a routine identical to handler $D113 (JSR $EDEB / BNE / JSR $EA16 / RTS), right after action record $D11C, whose handler word points to $D113 instead; nothing refers to $D128
    .byte $20,$EB,$ED,$D0,$03,$20,$16,$EA,$60
LD131:
; data region $3DD131-$3DD13C (table): bank 1EE: bytes +0-+11 of action record $D131 (entry 3 of the action table at $D0EA): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD13D                 ; D131
    .byte $08,$04,$00,$00,$00,$00,$2A,$2B,$2C,$2D
LD13D:
; data region $3DD13D-$3DD145 (code): bank 1EE: handler $D13D of action record $D131 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D13D-$D145)
    JSR CheckAnimLastTick       ; D13D
    BNE LD145                   ; D140
    JSR ClearObject             ; D142
LD145:
    RTS                         ; D145
DrawLevelNumber:
; 2x2 block chosen from a table by the level $05E5, queued at screen offset $0694 (status bar)
    LDA Level                   ; D146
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
; data region $3DD169-$3DD169 (table): bank 1EE $D169: low byte of entry 0 (level 0) of the level number block table $D169, read by LDA $D169,Y at $D150 (to $04) in DrawLevelNumber with Y = Level * 2 (ASL A, TAY at $D149), right after LDA $D16A,Y at $D14B with the same Y; $D16A of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 (the first level) occurred there; $D169 itself is also the discarded read after the RTS at $D168, so its own flag is not the evidence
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
; data region $3DD17B-$3DD17E (table): bank 1EE: entries 2-3 of the action table at $D177 (entry 0 of the set table at $D175) (4 words up to $D17F), read by EVTCVTFun with EVTAction * 2
    .addr LD260                 ; D17B
    .addr LD26D                 ; D17D
LD17F:
    .addr LD188                 ; D17F
    .byte $20,$01,$00,$00,$00,$00,$04
LD188:
    LDA #$00                    ; D188
    STA MowerDirection          ; D18A
    JSR CheckHitByClass3        ; D18D
    JSR CheckHitByClass2        ; D190
    INC MowerStepTimer          ; D193
    LDA MowerStepTimer          ; D196
    CMP #$11                    ; D199
    BEQ LD1AD                   ; D19B
    LDA #$00                    ; D19D
    STA ObjSpeedYFrac,X         ; D19F
    LDA #$FF                    ; D1A2
    STA ObjSpeedYLo,X           ; D1A4
    LDA #$FF                    ; D1A7
    STA ObjSpeedYHi,X           ; D1A9
    RTS                         ; D1AC
LD1AD:
    LDA #$00                    ; D1AD
    STA MowerDirection          ; D1AF
    JSR CheckHitByClass3        ; D1B2
    JSR CheckHitByClass2        ; D1B5
    LDA #$00                    ; D1B8
    STA MowerStepTimer          ; D1BA
    LDA MowerCell               ; D1BD
    SEC                         ; D1C0
    SBC #$0E                    ; D1C1
    STA MowerCell               ; D1C3
    CMP #$00                    ; D1C6
    BCC LD247                   ; D1C8
    LDY MowerCell               ; D1CA
    LDA CellTypes,Y             ; D1CD
    CMP #$02                    ; D1D0
    BNE LD1D5                   ; D1D2
    RTS                         ; D1D4
LD1D5:
    LDA MowerCell               ; D1D5
    CLC                         ; D1D8
    ADC #$1C                    ; D1D9
    STA MowerCell               ; D1DB
    LDA #$01                    ; D1DE
    STA EVTAction,X             ; D1E0
    LDA EVTConvert,X            ; D1E3
    AND #$8F                    ; D1E6
    ORA #$80                    ; D1E8
    STA EVTConvert,X            ; D1EA
    RTS                         ; D1ED
LD1EE:
; data region $3DD1EE-$3DD1EE (table): bank 1EE $D1EE: low byte of the handler word $D1F7 at +0 of action record $D1EE (object type 5, group 0, set 0, action 1: entry 1 of action list $D177), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $D1EF at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $D1F7 runs), so this byte is really read; it is also the discarded read after the RTS at $D1ED, which is why its own flag proves nothing
    .addr LD1F7                 ; D1EE
    .byte $20,$01,$00,$00,$00,$00,$0A
LD1F7:
    LDA #$01                    ; D1F7
    STA MowerDirection          ; D1F9
    JSR CheckHitByClass3        ; D1FC
    JSR CheckHitByClass2        ; D1FF
    INC MowerStepTimer          ; D202
    LDA MowerStepTimer          ; D205
    CMP #$11                    ; D208
    BEQ LD21C                   ; D20A
    LDA #$00                    ; D20C
    STA ObjSpeedYFrac,X         ; D20E
    LDA #$01                    ; D211
    STA ObjSpeedYLo,X           ; D213
    LDA #$00                    ; D216
    STA ObjSpeedYHi,X           ; D218
    RTS                         ; D21B
LD21C:
    LDA #$01                    ; D21C
    STA MowerDirection          ; D21E
    JSR CheckHitByClass3        ; D221
    JSR CheckHitByClass2        ; D224
    LDA #$00                    ; D227
    STA MowerStepTimer          ; D229
    LDA MowerCell               ; D22C
    CLC                         ; D22F
    ADC #$0E                    ; D230
    STA MowerCell               ; D232
    LDA MowerCell               ; D235
    CMP #$8C                    ; D238
    BCS LD247                   ; D23A
    LDY MowerCell               ; D23C
    LDA CellTypes,Y             ; D23F
    CMP #$02                    ; D242
    BNE LD247                   ; D244
    RTS                         ; D246
LD247:
    LDA MowerCell               ; D247
    SEC                         ; D24A
    SBC #$1C                    ; D24B
    STA MowerCell               ; D24D
    LDA #$00                    ; D250
    STA EVTAction,X             ; D252
    LDA EVTConvert,X            ; D255
    AND #$8F                    ; D258
    ORA #$80                    ; D25A
    STA EVTConvert,X            ; D25C
    RTS                         ; D25F
LD260:
; data region $3DD260-$3DD260 (table): bank 1EE $D260: first byte (low byte of the handler word $D269) of the action-2 record $D260 of object type 5, entry 2 of its action list $D177, read by EVTCVTFun (LDA ($04),Y with Y = 0, stored to the handler pointer) just before the high byte $D261; action 2 is given to a type-5 object by SetPlayerHitPartnerAction2 ($DABD: LDA #$02 / STA EVTAction,Y at $DACC/$DACE, Y = the object that hit the player), reached from CheckPlayerHitByClass4 for a partner of hit class 4, the class type 5 is spawned with; the rest of the record is noted at $D261; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $D25F
    .addr LD269                 ; D260
    .byte $10,$01,$00,$00,$00,$00,$FF
LD269:
; data region $3DD269-$3DD26C (code): bank 1EE: handler $D269 of action record $D260 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D269-$D26C)
    JSR ClearObject             ; D269
    RTS                         ; D26C
LD26D:
; data region $3DD26D-$3DD278 (table): bank 1EE: bytes +0-+11 of action record $D26D (entry 3 of the action table at $D177): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD279                 ; D26D
    .byte $08,$04,$00,$00,$00,$00,$2E,$2F,$34,$35
LD279:
; data region $3DD279-$3DD281 (code): bank 1EE: handler $D279 of action record $D26D (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D279-$D281)
    JSR CheckAnimLastTick       ; D279
    BNE LD282                   ; D27C
    JSR ClearObject             ; D27E
    RTS                         ; D281
LD282:
    RTS                         ; D282
MowCellBelow:
; cell $061C+14 (not past the bottom row): unless type 3, set it to 2, spawn an object 16 px lower with direction 3 ($B8E1), draw the mowed block there (DrawMowedCellAt)
    LDA MowerCellY              ; D283
    CLC                         ; D286
    ADC #$10                    ; D287
    STA MowBlockX               ; D289
    CMP #$C8                    ; D28C
    BEQ LD282                   ; D28E
    LDA MowCenterCell           ; D290
    CLC                         ; D293
    ADC #$0E                    ; D294
    STA ScratchCell             ; D296
    LDA ScratchCell             ; D299
    CMP #$8C                    ; D29C
    BCS LD2E5                   ; D29E
    LDA ScratchCell             ; D2A0
    TAY                         ; D2A3
    LDA CellTypes,Y             ; D2A4
    CMP #$03                    ; D2A7
    BEQ LD2E5                   ; D2A9
    LDA #$02                    ; D2AB
    STA CellTypes,Y             ; D2AD
    LDA EVTXPosiL,X             ; D2B0
    STA SpawnX                  ; D2B3
    LDA EVTYPosiL,X             ; D2B6
    CLC                         ; D2B9
    ADC #$10                    ; D2BA
    STA SpawnY                  ; D2BC
    LDA #$00                    ; D2BF
    STA SpawnYHi                ; D2C1
    STA SpawnXHi                ; D2C4
    LDA #$03                    ; D2C7
    STA SpawnAction             ; D2C9
    JSR SpawnType6Slots2to8     ; D2CC
    LDA MowerCellX              ; D2CF
    SEC                         ; D2D2
    SBC #$08                    ; D2D3
    STA MowBlockX               ; D2D5
    LDA MowerCellY              ; D2D8
    CLC                         ; D2DB
    ADC #$08                    ; D2DC
    STA MowBlockY               ; D2DE
    JSR DrawMowedCellAt         ; D2E1
    RTS                         ; D2E4
LD2E5:
    RTS                         ; D2E5
MowCellLeft:
; cell $061C-1: as MowCellBelow, 16 px to the left, direction 0; then $D78E
    LDA MowerCellX              ; D2E6
    SEC                         ; D2E9
    SBC #$10                    ; D2EA
    STA MowBlockX               ; D2EC
    CMP #$08                    ; D2EF
    BEQ LD2E5                   ; D2F1
    LDA MowCenterCell           ; D2F3
    SEC                         ; D2F6
    SBC #$01                    ; D2F7
    STA ScratchCell             ; D2F9
    TAY                         ; D2FC
    LDA CellTypes,Y             ; D2FD
    CMP #$03                    ; D300
    BEQ LD2E5                   ; D302
    LDA #$02                    ; D304
    STA CellTypes,Y             ; D306
    LDA EVTXPosiL,X             ; D309
    SEC                         ; D30C
    SBC #$10                    ; D30D
    STA SpawnX                  ; D30F
    LDA EVTYPosiL,X             ; D312
    STA SpawnY                  ; D315
    LDA #$00                    ; D318
    STA SpawnYHi                ; D31A
    STA SpawnXHi                ; D31D
    LDA #$00                    ; D320
    STA SpawnAction             ; D322
    JSR SpawnType6Slots2to8     ; D325
    LDA MowerCellX              ; D328
    SEC                         ; D32B
    SBC #$18                    ; D32C
    STA MowBlockX               ; D32E
    LDA MowerCellY              ; D331
    SEC                         ; D334
    SBC #$08                    ; D335
    STA MowBlockY               ; D337
    JSR DrawMowedCellAt         ; D33A
    JSR ReleaseType4AboveLeft   ; D33D
    RTS                         ; D340
MowCellRight:
; cell $061C+1: as MowCellBelow, 16 px to the right, direction 1; then $D7F4
    LDA MowerCellX              ; D341
    CLC                         ; D344
    ADC #$10                    ; D345
    STA MowBlockX               ; D347
    CMP #$F8                    ; D34A
    BEQ LD39B                   ; D34C
    LDA MowCenterCell           ; D34E
    CLC                         ; D351
    ADC #$01                    ; D352
    STA ScratchCell             ; D354
    TAY                         ; D357
    LDA CellTypes,Y             ; D358
    CMP #$03                    ; D35B
    BEQ LD39B                   ; D35D
    LDA #$02                    ; D35F
    STA CellTypes,Y             ; D361
    LDA EVTXPosiL,X             ; D364
    CLC                         ; D367
    ADC #$10                    ; D368
    STA SpawnX                  ; D36A
    LDA EVTYPosiL,X             ; D36D
    STA SpawnY                  ; D370
    LDA #$00                    ; D373
    STA SpawnYHi                ; D375
    STA SpawnXHi                ; D378
    LDA #$01                    ; D37B
    STA SpawnAction             ; D37D
    JSR SpawnType6Slots2to8     ; D380
    LDA MowerCellX              ; D383
    CLC                         ; D386
    ADC #$08                    ; D387
    STA MowBlockX               ; D389
    LDA MowerCellY              ; D38C
    SEC                         ; D38F
    SBC #$08                    ; D390
    STA MowBlockY               ; D392
    JSR DrawMowedCellAt         ; D395
    JSR ReleaseType4AboveRight  ; D398
LD39B:
    RTS                         ; D39B
MowCellAbove:
; cell $061C-14: as MowCellBelow, 16 px up, direction 2
    LDA MowerCellY              ; D39C
    SEC                         ; D39F
    SBC #$10                    ; D3A0
    STA MowBlockX               ; D3A2
    CMP #$18                    ; D3A5
    BEQ LD39B                   ; D3A7
    LDA MowCenterCell           ; D3A9
    SEC                         ; D3AC
    SBC #$0E                    ; D3AD
    STA ScratchCell             ; D3AF
    TAY                         ; D3B2
    LDA CellTypes,Y             ; D3B3
    CMP #$03                    ; D3B6
    BEQ LD39B                   ; D3B8
    LDA #$02                    ; D3BA
    STA CellTypes,Y             ; D3BC
    LDY ScratchCell             ; D3BF
    LDA #$02                    ; D3C2
    STA CellTypes,Y             ; D3C4
    LDA EVTXPosiL,X             ; D3C7
    STA SpawnX                  ; D3CA
    LDA EVTYPosiL,X             ; D3CD
    SEC                         ; D3D0
    SBC #$10                    ; D3D1
    STA SpawnY                  ; D3D3
    LDA #$00                    ; D3D6
    STA SpawnYHi                ; D3D8
    STA SpawnXHi                ; D3DB
    LDA #$02                    ; D3DE
    STA SpawnAction             ; D3E0
    JSR SpawnType6Slots2to8     ; D3E3
    LDA MowerCellX              ; D3E6
    SEC                         ; D3E9
    SBC #$08                    ; D3EA
    STA MowBlockX               ; D3EC
    LDA MowerCellY              ; D3EF
    SEC                         ; D3F2
    SBC #$18                    ; D3F3
    STA MowBlockY               ; D3F5
    JSR DrawMowedCellAt         ; D3F8
    RTS                         ; D3FB
DrawMowedCellAt:
; queues the 2x2 block at offset $0908 (mowed lawn) at pixel ($05CD,$05CE)
    LDA MowBlockY               ; D3FC
    LSR A                       ; D3FF
    LSR A                       ; D400
    LSR A                       ; D401
    LSR A                       ; D402
    LSR A                       ; D403
    STA $03                     ; D404
    LDA MowBlockY               ; D406
; data region $3DD409-$3DD409 (code): bank 1EE $D409: opcode byte ($4A) of LSR A at $D409, the instruction after the decoded LDA $05CE at $D406, which falls into it; the rest of this code is noted at $D40A (reachable from decoded code, not run in the recordings); its only flag in the recordings is the discarded read of the page-crossing branch at $D4B8
    LSR A                       ; D409
; data region $3DD40A-$3DD437 (code): code that decoded code at $D406 (bank 1EE) branches, falls or calls into; not decoded by disasm.py
    AND #$0F                    ; D40A
    ASL A                       ; D40C
    ASL A                       ; D40D
    ASL A                       ; D40E
    ASL A                       ; D40F
    STA MowBlockY               ; D410
    LDA MowBlockX               ; D413
    LSR A                       ; D416
    LSR A                       ; D417
    STA MowBlockX               ; D418
    LDA MowBlockX               ; D41B
    CLC                         ; D41E
    ADC MowBlockY               ; D41F
    STA $02                     ; D422
    LDA #$09                    ; D424
    STA $05                     ; D426
    LDA #$08                    ; D428
    STA $04                     ; D42A
    LDA #$02                    ; D42C
    STA $06                     ; D42E
    LDA #$02                    ; D430
    STA $07                     ; D432
    JSR QueueScreenBlockX2      ; D434
    RTS                         ; D437
StepCell0572:
; moves cell index $0572 one row (14) down or up by $05CF while $0573 < 8, then LookupCellXY0572
    LDA MowerDirection          ; D438
    CMP #$01                    ; D43B
    BEQ LD453                   ; D43D
    LDA MowerStepTimer          ; D43F
    CMP #$08                    ; D442
    BCS LD44F                   ; D444
    LDA MowerCell               ; D446
    CLC                         ; D449
    ADC #$0E                    ; D44A
    STA MowerCell               ; D44C
LD44F:
    JSR LookupCellXY0572        ; D44F
    RTS                         ; D452
LD453:
    LDA MowerStepTimer          ; D453
    CMP #$08                    ; D456
    BCS LD463                   ; D458
    LDA MowerCell               ; D45A
    SEC                         ; D45D
    SBC #$0E                    ; D45E
    STA MowerCell               ; D460
LD463:
    JSR LookupCellXY0572        ; D463
    RTS                         ; D466
LookupCellXY0572:
; X/Y of cell $0572 from the cell coordinate tables ($B2AF, $B3AB past 126) into $05CB/$05CC
    LDA MowerCell               ; D467
    CMP #$7E                    ; D46A
    BCS LD480                   ; D46C
    LDA MowerCell               ; D46E
    ASL A                       ; D471
    TAY                         ; D472
    LDA B1ED_B2B0,Y             ; D473
    STA MowerCellX              ; D476
    LDA B1ED_B2AF,Y             ; D479
    STA MowerCellY              ; D47C
    RTS                         ; D47F
LD480:
    LDA MowerCell               ; D480
    SEC                         ; D483
    SBC #$7E                    ; D484
    STA ScratchCell             ; D486
    LDA ScratchCell             ; D489
    ASL A                       ; D48C
    TAY                         ; D48D
    LDA B1ED_B3AC,Y             ; D48E
    STA MowerCellX              ; D491
    LDA B1ED_B3AB,Y             ; D494
    STA MowerCellY              ; D497
    RTS                         ; D49A
CheckHitByClass3:
; hit by a hit-class-3 object: starts the four-way mow (MowCellBelow ... MowCellAbove)
    LDA ObjHitBy,X              ; D49B
    AND #$40                    ; D49E
    BEQ LD509                   ; D4A0
    LDA ObjHitBy,X              ; D4A2
    AND #$3F                    ; D4A5
    TAY                         ; D4A7
    LDA ObjHitClass,Y           ; D4A8
    CMP #$03                    ; D4AB
    BNE LD509                   ; D4AD
    JSR MowAroundCell0572       ; D4AF
    RTS                         ; D4B2
CheckHitByClass2:
; hit by a hit-class-2 object: the same four-way mow
    LDA ObjHitBy,X              ; D4B3
    AND #$40                    ; D4B6
    BEQ LD509                   ; D4B8
    LDA ObjHitBy,X              ; D4BA
    AND #$3F                    ; D4BD
    TAY                         ; D4BF
    LDA ObjHitClass,Y           ; D4C0
    CMP #$02                    ; D4C3
    BNE LD509                   ; D4C5
    JSR MowAroundCell0572       ; D4C7
    RTS                         ; D4CA
MowAroundCell0572:
; sound $15, partner and self action 3 (partner hit class 0), StepCell0572, $061C = $0572, then MowCellLeft/Right/Above/Below
    LDA #$15                    ; D4CB
    STA SndRequest              ; D4CD
    LDA #$03                    ; D4D0
    STA EVTAction,Y             ; D4D2
    LDA EVTConvert,Y            ; D4D5
    AND #$8F                    ; D4D8
    ORA #$80                    ; D4DA
    STA EVTConvert,Y            ; D4DC
    LDA #$00                    ; D4DF
    STA ObjHitClass,Y           ; D4E1
    LDA #$03                    ; D4E4
    STA EVTAction,X             ; D4E6
    LDA EVTConvert,X            ; D4E9
    AND #$8F                    ; D4EC
    ORA #$80                    ; D4EE
    STA EVTConvert,X            ; D4F0
    JSR StepCell0572            ; D4F3
    LDA MowerCell               ; D4F6
    STA MowCenterCell           ; D4F9
    JSR MowCellLeft             ; D4FC
    JSR MowCellRight            ; D4FF
    JSR MowCellAbove            ; D502
    JSR MowCellBelow            ; D505
    RTS                         ; D508
LD509:
    RTS                         ; D509
LD50A:
; data region $3DD50A-$3DD50A (table): bank 1EE $D50A: low byte of entry 0 (word $D50C, the set list) of the group list $D50A of object type 12 (type table $A001 entry 12), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $D50B at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $D509, so its own flag proves nothing
    .addr LD50C                 ; D50A
LD50C:
    .addr LD50E                 ; D50C
LD50E:
    .addr LD516                 ; D50E
    .addr LD583                 ; D510
; data region $3DD512-$3DD515 (table): bank 1EE: entries 2-3 of the action table at $D50E (entry 0 of the set table at $D50C) (4 words up to $D516), read by EVTCVTFun with EVTAction * 2
    .addr LD5F9                 ; D512
    .addr LD606                 ; D514
LD516:
    .addr LD522                 ; D516
    .byte $10,$04,$00,$00,$00,$00,$00,$01,$02,$01
LD522:
    LDA #$00                    ; D522
    STA Mower2Direction         ; D524
    JSR CheckHitByClass3Cell061B; D527
    JSR CheckHitByClass2Cell061B; D52A
    INC Mower2StepTimer         ; D52D
    LDA Mower2StepTimer         ; D530
    CMP #$11                    ; D533
    BEQ LD547                   ; D535
    LDA #$00                    ; D537
    STA ObjSpeedYFrac,X         ; D539
    LDA #$FF                    ; D53C
    STA ObjSpeedYLo,X           ; D53E
    LDA #$FF                    ; D541
    STA ObjSpeedYHi,X           ; D543
    RTS                         ; D546
LD547:
    JSR CheckHitByClass3Cell061B; D547
    JSR CheckHitByClass2Cell061B; D54A
    LDA #$00                    ; D54D
    STA Mower2StepTimer         ; D54F
    LDA Mower2Cell              ; D552
    SEC                         ; D555
    SBC #$0E                    ; D556
    STA Mower2Cell              ; D558
    CMP #$00                    ; D55B
    BCC LD5DA                   ; D55D
    LDY Mower2Cell              ; D55F
    LDA CellTypes,Y             ; D562
    CMP #$02                    ; D565
    BNE LD56A                   ; D567
    RTS                         ; D569
LD56A:
    LDA Mower2Cell              ; D56A
    CLC                         ; D56D
    ADC #$1C                    ; D56E
    STA Mower2Cell              ; D570
    LDA #$01                    ; D573
    STA EVTAction,X             ; D575
    LDA EVTConvert,X            ; D578
    AND #$8F                    ; D57B
    ORA #$80                    ; D57D
    STA EVTConvert,X            ; D57F
    RTS                         ; D582
LD583:
; data region $3DD583-$3DD583 (table): bank 1EE $D583: low byte of the handler word $D58F at +0 of action record $D583 (object type 12, group 0, set 0, action 1: entry 1 of action list $D50E), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $D584 at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $D58F runs), so this byte is really read; it is also the discarded read after the RTS at $D582, which is why its own flag proves nothing
    .addr LD58F                 ; D583
    .byte $10,$04,$00,$00,$00,$00,$0C,$0D,$0E,$0D
LD58F:
    LDA #$01                    ; D58F
    STA Mower2Direction         ; D591
    JSR CheckHitByClass3Cell061B; D594
    JSR CheckHitByClass2Cell061B; D597
    INC Mower2StepTimer         ; D59A
    LDA Mower2StepTimer         ; D59D
    CMP #$11                    ; D5A0
    BEQ LD5B4                   ; D5A2
    LDA #$00                    ; D5A4
    STA ObjSpeedYFrac,X         ; D5A6
    LDA #$01                    ; D5A9
    STA ObjSpeedYLo,X           ; D5AB
    LDA #$00                    ; D5AE
    STA ObjSpeedYHi,X           ; D5B0
    RTS                         ; D5B3
LD5B4:
    JSR CheckHitByClass3Cell061B; D5B4
    JSR CheckHitByClass2Cell061B; D5B7
    LDA #$00                    ; D5BA
    STA Mower2StepTimer         ; D5BC
    LDA Mower2Cell              ; D5BF
    CLC                         ; D5C2
    ADC #$0E                    ; D5C3
    STA Mower2Cell              ; D5C5
    LDA Mower2Cell              ; D5C8
    CMP #$8C                    ; D5CB
    BCS LD5DA                   ; D5CD
    LDY Mower2Cell              ; D5CF
    LDA CellTypes,Y             ; D5D2
    CMP #$02                    ; D5D5
    BNE LD5DA                   ; D5D7
    RTS                         ; D5D9
LD5DA:
    JSR CheckHitByClass3Cell061B; D5DA
    JSR CheckHitByClass2Cell061B; D5DD
    LDA Mower2Cell              ; D5E0
    SEC                         ; D5E3
    SBC #$1C                    ; D5E4
    STA Mower2Cell              ; D5E6
    LDA #$00                    ; D5E9
    STA EVTAction,X             ; D5EB
    LDA EVTConvert,X            ; D5EE
    AND #$8F                    ; D5F1
    ORA #$80                    ; D5F3
    STA EVTConvert,X            ; D5F5
    RTS                         ; D5F8
LD5F9:
; data region $3DD5F9-$3DD5F9 (table): bank 1EE $D5F9: first byte (low byte of the handler word $D602) of the action-2 record $D5F9 of object type $0C, entry 2 of its action list $D50E, read by EVTCVTFun (LDA ($04),Y with Y = 0, stored to the handler pointer) just before the high byte $D5FA; action 2 is given to a type-$0C object by SetPlayerHitPartnerAction2 ($DABD: LDA #$02 / STA EVTAction,Y at $DACC/$DACE), reached from CheckPlayerHitByClass6 for a partner of hit class 6, the class type $0C is spawned with (SpawnType12Slots9to13); the rest of the record is noted at $D5FA; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $D5F8
    .addr LD602                 ; D5F9
    .byte $10,$01,$00,$00,$00,$00,$FF
LD602:
; data region $3DD602-$3DD605 (code): bank 1EE: handler $D602 of action record $D5F9 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D602-$D605)
    JSR ClearObject             ; D602
    RTS                         ; D605
LD606:
; data region $3DD606-$3DD611 (table): bank 1EE: bytes +0-+11 of action record $D606 (entry 3 of the action table at $D50E): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD612                 ; D606
    .byte $08,$04,$00,$00,$00,$00,$2E,$2F,$34,$35
LD612:
; data region $3DD612-$3DD61B (code): bank 1EE: handler $D612 of action record $D606 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D612-$D61B)
    JSR CheckAnimLastTick       ; D612
    BNE LD61B                   ; D615
    JSR ClearObject             ; D617
    RTS                         ; D61A
LD61B:
    RTS                         ; D61B
CheckHitByClass3Cell061B:
; hit (bit 6 of $09E0) by a hit-class-3 object: MowAroundCell061B (twin of CheckHitByClass3 for cell $061B)
    LDA ObjHitBy,X              ; D61C
    AND #$40                    ; D61F
    BEQ LD68A                   ; D621
    LDA ObjHitBy,X              ; D623
    AND #$3F                    ; D626
    TAY                         ; D628
    LDA ObjHitClass,Y           ; D629
    CMP #$03                    ; D62C
    BNE LD68A                   ; D62E
    JSR MowAroundCell061B       ; D630
    RTS                         ; D633
CheckHitByClass2Cell061B:
; the same for a hit-class-2 object (twin of CheckHitByClass2)
    LDA ObjHitBy,X              ; D634
    AND #$40                    ; D637
    BEQ LD68A                   ; D639
    LDA ObjHitBy,X              ; D63B
    AND #$3F                    ; D63E
    TAY                         ; D640
    LDA ObjHitClass,Y           ; D641
    CMP #$02                    ; D644
    BNE LD68A                   ; D646
    JSR MowAroundCell061B       ; D648
    RTS                         ; D64B
MowAroundCell061B:
; sound $15, partner and self action 3, StepCell061B, then MowCellLeft/Right/Above/Below around $061B
    LDA #$15                    ; D64C
    STA SndRequest              ; D64E
    LDA #$03                    ; D651
    STA EVTAction,Y             ; D653
    LDA EVTConvert,Y            ; D656
    AND #$8F                    ; D659
    ORA #$80                    ; D65B
    STA EVTConvert,Y            ; D65D
    LDA #$00                    ; D660
    STA ObjHitClass,Y           ; D662
    LDA #$03                    ; D665
    STA EVTAction,X             ; D667
    LDA EVTConvert,X            ; D66A
    AND #$8F                    ; D66D
    ORA #$80                    ; D66F
    STA EVTConvert,X            ; D671
    JSR StepCell061B            ; D674
    LDA Mower2Cell              ; D677
    STA MowCenterCell           ; D67A
    JSR MowCellLeft             ; D67D
    JSR MowCellRight            ; D680
    JSR MowCellAbove            ; D683
    JSR MowCellBelow            ; D686
    RTS                         ; D689
LD68A:
    RTS                         ; D68A
StepCell061B:
; as StepCell0572 for cell $061B ($061A direction, $0619 counter)
    LDA Mower2Direction         ; D68B
    CMP #$01                    ; D68E
    BEQ LD6A6                   ; D690
    LDA Mower2StepTimer         ; D692
    CMP #$08                    ; D695
    BCS LD6A2                   ; D697
    LDA Mower2Cell              ; D699
    CLC                         ; D69C
    ADC #$0E                    ; D69D
    STA Mower2Cell              ; D69F
LD6A2:
    JSR LookupCellXY061B        ; D6A2
    RTS                         ; D6A5
LD6A6:
    LDA Mower2StepTimer         ; D6A6
    CMP #$08                    ; D6A9
    BCS LD6B6                   ; D6AB
    LDA Mower2Cell              ; D6AD
    SEC                         ; D6B0
    SBC #$0E                    ; D6B1
    STA Mower2Cell              ; D6B3
LD6B6:
    JSR LookupCellXY061B        ; D6B6
    RTS                         ; D6B9
LookupCellXY061B:
; as LookupCellXY0572 for cell $061B
    LDA Mower2Cell              ; D6BA
    CMP #$7E                    ; D6BD
    BCS LD6D3                   ; D6BF
    LDA Mower2Cell              ; D6C1
    ASL A                       ; D6C4
    TAY                         ; D6C5
    LDA B1ED_B2B0,Y             ; D6C6
    STA MowerCellX              ; D6C9
    LDA B1ED_B2AF,Y             ; D6CC
    STA MowerCellY              ; D6CF
    RTS                         ; D6D2
LD6D3:
    LDA Mower2Cell              ; D6D3
    SEC                         ; D6D6
    SBC #$7E                    ; D6D7
    STA ScratchCell             ; D6D9
    LDA ScratchCell             ; D6DC
    ASL A                       ; D6DF
    TAY                         ; D6E0
    LDA B1ED_B3AC,Y             ; D6E1
    STA MowerCellX              ; D6E4
    LDA B1ED_B3AB,Y             ; D6E7
    STA MowerCellY              ; D6EA
    RTS                         ; D6ED
; data region $3DD6EE-$3DD709 (unused): bank 1EE: routine $D6EE (marks cell type $0A at the positions of the list set $D007, picked by $05E5, through MarkCellAtPosition $B442, like MarkCellsType5); decodes cleanly to RTS at $D727; no JSR/JMP or pointer to it in the module
    .byte $A9,$00,$8D,$79,$05,$A9,$FF,$8D,$7B,$05,$A9,$0A,$8D,$84,$05,$AD
    .byte $E5,$05,$0A,$A8,$B9,$07,$D0,$85,$00,$B9,$08,$D0,$85,$01,$AD,$79
    .byte $05,$0A,$A8,$B1,$00,$8D,$7D,$05,$C8,$B1,$00,$8D,$7C,$05,$20,$42
    .byte $B4,$AD,$79,$05,$CD,$14,$06,$D0,$D1,$60
; data region $3DD728-$3DD74B (unused): bank 1EE: the loop step $D728 of routine $D734 and the start of $D734 (draws the cells of the list set $D007 with JSR $B7D1, like DrawCellsType5), called only by the unused $B1D1
    .byte $EE,$79,$05,$AD,$79,$05,$CD,$7B,$05,$D0,$0C,$60,$A9,$00,$8D,$79
    .byte $05,$AD,$1D,$06,$8D,$7B,$05,$AD,$E5,$05,$0A,$A8,$B9,$07,$D0,$85
    .byte $00,$B9,$08,$D0,$85,$01,$AD,$79,$05,$0A,$A8,$B1,$00,$8D,$7D,$05
    .byte $C8,$B1,$00,$8D,$7C,$05,$20,$9E,$B9,$AD,$89,$05,$C9,$00,$D0
; data region $3DD767-$3DD78C (unused): bank 1EE: the rest of the unused routine $D734 (block $0B00 or $0B80 by $0587, JSR $B7D1, RTS at $D78D)
    .byte $C0,$A9,$0B,$85,$05,$A9,$00,$85,$04,$AD,$87,$05,$C9,$01,$F0,$08
    .byte $A9,$0B,$85,$05,$A9,$80,$85,$04,$20,$D1,$B7,$EE,$79,$05,$AD,$79
    .byte $05,$CD,$7B,$05,$D0,$B2,$60
ReleaseType4AboveLeft:
; cell $05AD - 14: if type 4 it becomes 2 and an object type 1, action 4 (SpawnType1Slots2to8) appears at ($05CB-16,$05CC-16); mowed block drawn there; FindType4AtPosition index to $0620
    LDA ScratchCell             ; D78E
    SEC                         ; D791
    SBC #$0E                    ; D792
    STA ReleaseAboveCell        ; D794
    TAY                         ; D797
    LDA CellTypes,Y             ; D798
    CMP #$04                    ; D79B
    BNE LD7F3                   ; D79D
    LDA #$02                    ; D79F
    STA CellTypes,Y             ; D7A1
    LDA MowerCellX              ; D7A4
    SEC                         ; D7A7
    SBC #$10                    ; D7A8
    STA SpawnX                  ; D7AA
    STA SpawnedBlockX           ; D7AD
    LDA MowerCellY              ; D7B0
    SEC                         ; D7B3
    SBC #$10                    ; D7B4
    STA SpawnY                  ; D7B6
    STA SpawnedBlockY           ; D7B9
    LDA #$00                    ; D7BC
    STA SpawnYHi                ; D7BE
    STA SpawnXHi                ; D7C1
    LDA #$04                    ; D7C4
    STA SpawnAction             ; D7C6
    JSR SpawnType1Slots2to8     ; D7C9
    LDA MowerCellX              ; D7CC
    SEC                         ; D7CF
    SBC #$18                    ; D7D0
    STA BlockPixelX             ; D7D2
    LDA MowerCellY              ; D7D5
    SEC                         ; D7D8
    SBC #$18                    ; D7D9
    STA BlockPixelY             ; D7DB
    LDA #$09                    ; D7DE
    STA $05                     ; D7E0
    LDA #$08                    ; D7E2
    STA $04                     ; D7E4
    JSR QueueBlockAtPixel       ; D7E6
    JSR FindType4AtPosition     ; D7E9
    LDA FindResult              ; D7EC
    STA ReleaseAboveIndex       ; D7EF
    RTS                         ; D7F2
LD7F3:
    RTS                         ; D7F3
ReleaseType4AboveRight:
; as ReleaseType4AboveLeft at ($05CB+16,$05CC-16)
    LDA ScratchCell             ; D7F4
    SEC                         ; D7F7
    SBC #$0E                    ; D7F8
    STA ReleaseAboveCell        ; D7FA
    TAY                         ; D7FD
    LDA CellTypes,Y             ; D7FE
    CMP #$04                    ; D801
    BNE LD859                   ; D803
    LDA #$02                    ; D805
    STA CellTypes,Y             ; D807
    LDA MowerCellX              ; D80A
    CLC                         ; D80D
    ADC #$10                    ; D80E
    STA SpawnX                  ; D810
    STA SpawnedBlockX           ; D813
    LDA MowerCellY              ; D816
    SEC                         ; D819
    SBC #$10                    ; D81A
    STA SpawnY                  ; D81C
    STA SpawnedBlockY           ; D81F
    LDA #$00                    ; D822
    STA SpawnYHi                ; D824
    STA SpawnXHi                ; D827
    LDA #$04                    ; D82A
    STA SpawnAction             ; D82C
    JSR SpawnType1Slots2to8     ; D82F
    LDA MowerCellX              ; D832
    CLC                         ; D835
    ADC #$08                    ; D836
    STA BlockPixelX             ; D838
    LDA MowerCellY              ; D83B
    SEC                         ; D83E
    SBC #$18                    ; D83F
    STA BlockPixelY             ; D841
    LDA #$09                    ; D844
    STA $05                     ; D846
    LDA #$08                    ; D848
    STA $04                     ; D84A
    JSR QueueBlockAtPixel       ; D84C
    JSR FindType4AtPosition     ; D84F
    LDA FindResult              ; D852
    STA ReleaseAboveIndex       ; D855
    RTS                         ; D858
LD859:
    RTS                         ; D859
LD85A:
; data region $3DD85A-$3DD85A (table): first byte of a data block right after an RTS: the word at file $3DA01B points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr LD85C                 ; D85A
LD85C:
    .addr LD85E                 ; D85C
LD85E:
; data region $3DD85E-$3DD85F (table): bank 1EE: entry 0 of the action table at $D85E (entry 0 of the set table at $D85C) (4 words up to $D866), read by EVTCVTFun with EVTAction * 2
    .addr LD866                 ; D85E
    .addr LD870                 ; D860
    .addr LD91B                 ; D862
    .addr LD8CA                 ; D864
LD866:
; data region $3DD866-$3DD86E (table): bank 1EE: bytes +0-+8 of action record $D866 (entry 0 of the action table at $D85E): handler word, ticks, frame count 1, speeds (+4-+7, SetObjectSpeed), 1 frame number (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD86F                 ; D866
    .byte $06,$01,$00,$00,$00,$00,$FF
LD86F:
; data region $3DD86F-$3DD86F (code): bank 1EE: handler $D86F of action record $D866 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D86F-$D86F)
    RTS                         ; D86F
LD870:
    .addr LD87D                 ; D870
    .byte $06,$04,$00,$00,$00,$00,$03,$09,$0F
; data region $3DD87B-$3DD87B (table): bank 1EE: byte +11 of action record $D870 (entry 1 of the action table at $D85E): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .byte $15
LD87C:
    RTS                         ; D87C
LD87D:
    LDA Type13Released          ; D87D
    CMP #$01                    ; D880
    BNE LD8A6                   ; D882
    LDA PlayerStepDir           ; D884
    CMP #$04                    ; D887
    BNE LD89A                   ; D889
    LDA StepFrameCount          ; D88B
    CMP #$04                    ; D88E
    BCC LD87C                   ; D890
    LDA #$00                    ; D892
    STA Type13Released          ; D894
    JMP LD8A6                   ; D897
LD89A:
    LDA StepFrameCount          ; D89A
    CMP #$09                    ; D89D
    BCC LD87C                   ; D89F
    LDA #$00                    ; D8A1
    STA Type13Released          ; D8A3
LD8A6:
    INC Type13FallTimer         ; D8A6
    LDA Type13FallTimer         ; D8A9
    CMP #$09                    ; D8AC
    BCS LD8C6                   ; D8AE
    LDA #$00                    ; D8B0
    STA ObjSpeedYFrac,X         ; D8B2
    LDA #$02                    ; D8B5
    STA ObjSpeedYLo,X           ; D8B7
    LDA #$00                    ; D8BA
    STA ObjSpeedYHi,X           ; D8BC
    LDA Type13ListIndex         ; D8BF
    STA FallListIndexCopy       ; D8C2
    RTS                         ; D8C5
LD8C6:
    JSR SettleOrDropType13Object; D8C6
    RTS                         ; D8C9
LD8CA:
; data region $3DD8CA-$3DD8CA (table): bank 1EE $D8CA: low byte of the handler word $D8D3 at +0 of action record $D8CA (object type 13, group 0, set 0, action 3: entry 3 of action list $D85E), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $D8CB at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $D8D3 runs), so this byte is really read; it is also the discarded read after the RTS at $D8C9, which is why its own flag proves nothing
    .addr LD8D3                 ; D8CA
    .byte $08,$04,$00,$00,$00,$00
; data region $3DD8D2-$3DD8D2 (table): bank 1EE: byte +8 of action record $D8CA (entry 3 of the action table at $D85E): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .byte $FF
LD8D3:
    LDA #$00                    ; D8D3
    STA Type1FallTimer          ; D8D5
    STA Type13FallTimer         ; D8D8
    LDA #$01                    ; D8DB
    STA BlockBelowRemoved       ; D8DD
    LDA ReleaseAsType13         ; D8E0
    CMP #$01                    ; D8E3
    BNE LD901                   ; D8E5
    LDA #$02                    ; D8E7
    LDY Type13OldCell           ; D8E9
    STA CellTypes,Y             ; D8EC
    LDY Type13ListIndex         ; D8EF
    LDA #$00                    ; D8F2
    STA BlockListX,Y            ; D8F4
    STA BlockListY,Y            ; D8F7
    STA Type13FallTimer         ; D8FA
    JSR ClearObject             ; D8FD
    RTS                         ; D900
LD901:
    LDA #$02                    ; D901
    LDY Type1OldCell            ; D903
    STA CellTypes,Y             ; D906
    LDY Type1ListIndex          ; D909
    LDA #$00                    ; D90C
    STA BlockListX,Y            ; D90E
    STA BlockListY,Y            ; D911
    STA Type1FallTimer          ; D914
    JSR ClearObject             ; D917
    RTS                         ; D91A
LD91B:
; data region $3DD91B-$3DD923 (table): bank 1EE: bytes +0-+9 of action record $D91B (entry 2 of the action table at $D85E): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LD924                 ; D91B
    .byte $06,$04,$00,$00,$00,$00,$FF
LD924:
; data region $3DD924-$3DD924 (code): bank 1EE: handler $D924 of action record $D91B (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D924-$D924)
    RTS                         ; D924
DrawStatusIcon06AC:
; one 1x1 block ($0840, or $0842 when $061E = 2) queued at screen offset $06AC
    LDA LivesLeft               ; D925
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
; data region $3DD964-$3DD964 (table): bank 1EE $D964: low byte of entry 0 (word $D966, the set list) of the group list $D964 of object type 14 (type table $A001 entry 14), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $D965 at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $D963, so its own flag proves nothing
    .addr LD966                 ; D964
LD966:
    .addr LD968                 ; D966
LD968:
    .addr LD96C                 ; D968
; data region $3DD96A-$3DD96B (table): bank 1EE: entry 1 of the action table at $D968 (entry 0 of the set table at $D966) (2 words up to $D96C), read by EVTCVTFun with EVTAction * 2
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
; data region $3DD97C-$3DD97C (table): bank 1EE $D97C: first byte (low byte of the handler word $D985) of the action-1 record $D97C of object type $0E, entry 1 of its action list $D968, read by EVTCVTFun (LDA ($04),Y with Y = 0, stored to the handler pointer) just before the high byte $D97D; action 1 is given to a type-$0E object by CheckPlayerHitByClass7 ($D9A4: LDA #$01 / STA EVTAction,Y at $D9C2/$D9C4, Y = the object that hit the player) for a partner of hit class 7, the class type $0E is spawned with (SpawnType14Slots2to8); the rest of the record is noted at $D97D; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $D97B
    .addr LD985                 ; D97C
    .byte $10,$01,$00,$00,$00,$00,$FF
LD985:
; data region $3DD985-$3DD9A3 (code): bank 1EE: handler $D985 of action record $D97C (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $D985-$D9A3)
    JSR ClearObject             ; D985
    LDA #$02                    ; D988
    STA $03                     ; D98A
    LDA #$28                    ; D98C
    STA $02                     ; D98E
    LDA #$09                    ; D990
    STA $05                     ; D992
    LDA #$08                    ; D994
    STA $04                     ; D996
    LDA #$02                    ; D998
    STA $06                     ; D99A
    LDA #$02                    ; D99C
    STA $07                     ; D99E
    JSR QueueScreenBlockX2      ; D9A0
    RTS                         ; D9A3
CheckPlayerHitByClass7:
; player hit (bit 6 of $09E0) by a hit-class-7 object
    LDA ObjHitBy,X              ; D9A4
    AND #$40                    ; D9A7
    BEQ LD9F2                   ; D9A9
    LDA ObjHitBy,X              ; D9AB
    AND #$3F                    ; D9AE
    TAY                         ; D9B0
    LDA ObjHitClass,Y           ; D9B1
    CMP #$07                    ; D9B4
    BNE LD9F2                   ; D9B6
    LDA #$12                    ; D9B8
    STA SndRequest              ; D9BA
    LDA #$00                    ; D9BD
    STA PlayerHitCount          ; D9BF
    LDA #$01                    ; D9C2
    STA EVTAction,Y             ; D9C4
    LDA EVTConvert,Y            ; D9C7
    AND #$8F                    ; D9CA
    ORA #$80                    ; D9CC
    STA EVTConvert,Y            ; D9CE
    LDA #$00                    ; D9D1
    STA ObjHitClass,Y           ; D9D3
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
; data region $3DD9F7-$3DD9F7 (table): bank 1EE $D9F7: first byte (low byte of the handler word $DA03) of the action-4 record $D9F7 of object type 1, entry 4 of its action list $A5FA, read by EVTCVTFun (LDA ($04),Y with Y = 0, stored to the handler pointer) just before the high byte $D9F8; action 4 is given to a type-1 object by its spawn record: LDA #$04 / STA SpawnAction at $D7C4/$D7C6 and $D82A/$D82C right before JSR SpawnType1Slots2to8 ($D7C9, $D82F), and InitObject copies SpawnAction to EVTAction ($ED78/$ED7A); the rest of the record is noted at $D9F8; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $D9F6
    .addr LDA03                 ; D9F7
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
LDA03:
; data region $3DDA03-$3DDA20 (code): bank 1EE: handler $DA03 of action record $D9F7 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $DA03-$DA20)
    INC ReleaseAboveTimer       ; DA03
    LDA ReleaseAboveTimer       ; DA06
    CMP #$09                    ; DA09
    BCS LDA1D                   ; DA0B
    LDA #$00                    ; DA0D
    STA ObjSpeedYFrac,X         ; DA0F
    LDA #$02                    ; DA12
    STA ObjSpeedYLo,X           ; DA14
    LDA #$00                    ; DA17
    STA ObjSpeedYHi,X           ; DA19
    RTS                         ; DA1C
LDA1D:
    JSR SettleOrDropReleasedAbove; DA1D
    RTS                         ; DA20
SettleOrDropReleasedAbove:
; object type 1, action 4 (block released by ReleaseType4AboveLeft/Right) after a 16 px fall: cell $061F + 14 mowed: the cell after that is made mowed, $061F + 42 in all, and it falls again; else sound $16, cell $061F - 14 = type 4, list entry $0620 = its X/Y, DrawType4BlockAtObject, ClearObject
; data region $3DDA21-$3DDA93 (code): bank 1EE: routine $DA21, called by JSR $DA21 at $DA1D in handler $DA03 of action record $D9F7 (entry 4 of the action table $A5FA); decodes cleanly to RTS at $DA64 and $DA93
    LDA ReleaseAboveCell        ; DA21
    CLC                         ; DA24
    ADC #$0E                    ; DA25
    STA ReleaseAboveCell        ; DA27
    LDY ReleaseAboveCell        ; DA2A
    LDA CellTypes,Y             ; DA2D
    CMP #$02                    ; DA30
    BEQ LDA65                   ; DA32
    LDA ReleaseAboveCell        ; DA34
    SEC                         ; DA37
    SBC #$1C                    ; DA38
    STA ReleaseAboveCell        ; DA3A
    LDA #$04                    ; DA3D
    LDY ReleaseAboveCell        ; DA3F
    STA CellTypes,Y             ; DA42
    LDA #$16                    ; DA45
    STA SndRequest              ; DA47
    LDY ReleaseAboveIndex       ; DA4A
    LDA EVTXPosiL,X             ; DA4D
    STA BlockListX,Y            ; DA50
    LDA EVTYPosiL,X             ; DA53
    STA BlockListY,Y            ; DA56
    JSR DrawType4BlockAtObject  ; DA59
    JSR ClearObject             ; DA5C
    LDA #$00                    ; DA5F
    STA ReleaseAboveTimer       ; DA61
    RTS                         ; DA64
LDA65:
    LDA ReleaseAboveCell        ; DA65
    CLC                         ; DA68
    ADC #$0E                    ; DA69
    STA ReleaseAboveCell        ; DA6B
    LDA #$02                    ; DA6E
    LDY ReleaseAboveCell        ; DA70
    STA CellTypes,Y             ; DA73
    LDA ReleaseAboveCell        ; DA76
    CLC                         ; DA79
    ADC #$0E                    ; DA7A
    STA ReleaseAboveCell        ; DA7C
    LDA #$00                    ; DA7F
    STA ReleaseAboveTimer       ; DA81
    LDA #$04                    ; DA84
    STA EVTAction,X             ; DA86
    LDA EVTConvert,X            ; DA89
    AND #$8F                    ; DA8C
    ORA #$80                    ; DA8E
    STA EVTConvert,X            ; DA90
    RTS                         ; DA93
CheckPlayerHitByClass4:
; player hit by a hit-class-4 object: sound $15, $05C8 = 2, partner action 2, player action 1
    LDA ObjHitBy,X              ; DA94
    AND #$40                    ; DA97
    BEQ LDAEB                   ; DA99
    LDA ObjHitBy,X              ; DA9B
    AND #$3F                    ; DA9E
    TAY                         ; DAA0
    LDA ObjHitClass,Y           ; DAA1
    CMP #$04                    ; DAA4
    BNE LDAEB                   ; DAA6
    JSR SetPlayerHitPartnerAction2; DAA8
    RTS                         ; DAAB
CheckPlayerHitByClass6:
; as CheckPlayerHitByClass4 for class 6, but without the bit-6 (hit this frame) test
    LDA ObjHitBy,X              ; DAAC
    AND #$3F                    ; DAAF
    TAY                         ; DAB1
    LDA ObjHitClass,Y           ; DAB2
    CMP #$06                    ; DAB5
    BNE LDAEB                   ; DAB7
    JSR SetPlayerHitPartnerAction2; DAB9
    RTS                         ; DABC
SetPlayerHitPartnerAction2:
; sound $15, $05C8 = 2, partner hit class 0 and action 2, player action 1 (tail of CheckPlayerHitByClass4 and CheckPlayerHitByClass6)
    LDA #$15                    ; DABD
    STA SndRequest              ; DABF
    LDA #$02                    ; DAC2
    STA PlayerHitCount          ; DAC4
    LDA #$00                    ; DAC7
    STA ObjHitClass,Y           ; DAC9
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
    STA PlayerHitFlag           ; DAEE
    INC PlayerHitCount          ; DAF1
    LDA #$01                    ; DAF4
    STA EVTAction,Y             ; DAF6
    LDA EVTConvert,Y            ; DAF9
    AND #$8F                    ; DAFC
    ORA #$80                    ; DAFE
    STA EVTConvert,Y            ; DB00
    LDA #$00                    ; DB03
    STA ObjHitClass,Y           ; DB05
    LDA #$01                    ; DB08
    STA EVTAction,X             ; DB0A
    LDA EVTConvert,X            ; DB0D
    AND #$8F                    ; DB10
    ORA #$80                    ; DB12
    STA EVTConvert,X            ; DB14
    RTS                         ; DB17
LDB18:
    LDA ObjHitClass,Y           ; DB18
    CMP #$08                    ; DB1B
    BNE LDB91                   ; DB1D
    LDA PlayerHitCount          ; DB1F
    CMP #$01                    ; DB22
    BNE LDB2F                   ; DB24
    LDA #$15                    ; DB26
    STA SndRequest              ; DB28
    JSR SetPlayerHitPartnerAction1; DB2B
    RTS                         ; DB2E
LDB2F:
    LDA #$13                    ; DB2F
    STA SndRequest              ; DB31
    JSR SetPlayerHitPartnerAction1; DB34
    RTS                         ; DB37
CheckPlayerHitByClass2or8:
; player hit by a class-2 object (SetPlayerHitPartnerAction3) or a class-8 object (SetPlayerHitPartnerAction1); sound $15 if $05C8 = 1, else $13
    LDA ObjHitBy,X              ; DB38
    AND #$40                    ; DB3B
    BEQ LDB91                   ; DB3D
    LDA ObjHitBy,X              ; DB3F
    AND #$3F                    ; DB42
    TAY                         ; DB44
    LDA ObjHitClass,Y           ; DB45
    CMP #$02                    ; DB48
    BNE LDB18                   ; DB4A
    LDA PlayerHitCount          ; DB4C
    CMP #$01                    ; DB4F
    BNE LDB5C                   ; DB51
    LDA #$15                    ; DB53
    STA SndRequest              ; DB55
    JSR SetPlayerHitPartnerAction3; DB58
    RTS                         ; DB5B
LDB5C:
    LDA #$13                    ; DB5C
    STA SndRequest              ; DB5E
    JSR SetPlayerHitPartnerAction3; DB61
    RTS                         ; DB64
SetPlayerHitPartnerAction3:
; as SetPlayerHitPartnerAction1 with partner action 3
    LDA #$01                    ; DB65
    STA PlayerHitFlag           ; DB67
    INC PlayerHitCount          ; DB6A
    LDA #$03                    ; DB6D
    STA EVTAction,Y             ; DB6F
    LDA EVTConvert,Y            ; DB72
    AND #$8F                    ; DB75
    ORA #$80                    ; DB77
    STA EVTConvert,Y            ; DB79
    LDA #$00                    ; DB7C
    STA ObjHitClass,Y           ; DB7E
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
; data region $3DDB92-$3DDB92 (table): bank 1EE $DB92: low byte of the word $DB94 at $DB92, entry 0 of the group list of object type $0F (entry 15, word at $A01F, of the type table $A001 in bank 1ED), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 2 * (ObjAnimSet >> 4)) just before the high byte $DB93 at $E97A; a type-$0F object is created by SpawnType15Slots2to8 (called at $ABBD by ReleaseType4AsType15Object); the high byte is noted at $DB93; no such object was created in the recordings, and its only flag in the recordings is the discarded read after the RTS at $DB91
    .addr LDB94                 ; DB92
LDB94:
; data region $3DDB94-$3DDB95 (table): bank 1EE: entry 0 of the set table at $DB94 (entry 0 of the group table at $DB92) (1 word up to $DB96), read by EVTCVTFun with (ObjAnimSet & $0F) * 2
    .addr LDB96                 ; DB94
LDB96:
; data region $3DDB96-$3DDB99 (table): bank 1EE: entries 0-1 of the action table at $DB96 (entry 0 of the set table at $DB94) (2 words up to $DB9A), read by EVTCVTFun with EVTAction * 2
    .addr LDB9A                 ; DB96
    .addr LDC92                 ; DB98
LDB9A:
; data region $3DDB9A-$3DDBA5 (table): bank 1EE: bytes +0-+11 of action record $DB9A (entry 0 of the action table at $DB96): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LDBA7                 ; DB9A
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
LDBA6:
; data region $3DDBA6-$3DDC5C (code): bank 1EE: handler $DBA7 of action record $DB9A (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $DBA6-$DC5C)
    RTS                         ; DBA6
LDBA7:
    LDA Type15Released          ; DBA7
    CMP #$01                    ; DBAA
    BNE LDBD0                   ; DBAC
    LDA PlayerStepDir           ; DBAE
    CMP #$04                    ; DBB1
    BNE LDBC4                   ; DBB3
    LDA StepFrameCount          ; DBB5
    CMP #$04                    ; DBB8
    BCC LDBA6                   ; DBBA
    LDA #$00                    ; DBBC
    STA Type15Released          ; DBBE
    JMP LDBD0                   ; DBC1
LDBC4:
    LDA StepFrameCount          ; DBC4
    CMP #$09                    ; DBC7
    BCC LDBA6                   ; DBC9
    LDA #$00                    ; DBCB
    STA Type15Released          ; DBCD
LDBD0:
    INC Type15FallTimer         ; DBD0
    LDA Type15FallTimer         ; DBD3
    CMP #$09                    ; DBD6
    BEQ LDBEA                   ; DBD8
    LDA #$00                    ; DBDA
    STA ObjSpeedYFrac,X         ; DBDC
    LDA #$02                    ; DBDF
    STA ObjSpeedYLo,X           ; DBE1
    LDA #$00                    ; DBE4
    STA ObjSpeedYHi,X           ; DBE6
    RTS                         ; DBE9
LDBEA:
    LDA TwoAboveMowCell         ; DBEA
    CLC                         ; DBED
    ADC #$0E                    ; DBEE
    STA TwoAboveMowCell         ; DBF0
    LDA PlayerStepEnded         ; DBF3
    CMP #$01                    ; DBF6
    BEQ LDC22                   ; DBF8
    LDA Type15RowBehind         ; DBFA
    CMP #$01                    ; DBFD
    BEQ LDC3A                   ; DBFF
    LDA BlockBelowRemoved       ; DC01
    CMP #$01                    ; DC04
    BEQ LDC3A                   ; DC06
    LDA TwoAboveMowCell         ; DC08
    CLC                         ; DC0B
    ADC #$1C                    ; DC0C
    STA Type15FallTimer         ; DC0E
LDC11:
    LDA Type15FallTimer         ; DC11
    CMP #$8D                    ; DC14
    BCS LDC50                   ; DC16
    LDY Type15FallTimer         ; DC18
    LDA CellTypes,Y             ; DC1B
    CMP #$02                    ; DC1E
    BNE LDC50                   ; DC20
LDC22:
    LDA #$00                    ; DC22
    STA Type15FallTimer         ; DC24
    STA PlayerStepEnded         ; DC27
    LDA #$00                    ; DC2A
    STA EVTAction,X             ; DC2C
    LDA EVTConvert,X            ; DC2F
    AND #$8F                    ; DC32
    ORA #$80                    ; DC34
    STA EVTConvert,X            ; DC36
    RTS                         ; DC39
LDC3A:
    LDA #$00                    ; DC3A
    STA BlockBelowRemoved       ; DC3C
    LDA #$01                    ; DC3F
    STA Type15RowBehind         ; DC41
    LDA TwoAboveMowCell         ; DC44
    CLC                         ; DC47
    ADC #$0E                    ; DC48
    STA Type15FallTimer         ; DC4A
    JMP LDC11                   ; DC4D
LDC50:
    LDA #$00                    ; DC50
    STA Type15RowBehind         ; DC52
    LDY TwoAboveMowCell         ; DC55
    LDA #$04                    ; DC58
    STA CellTypes,Y             ; DC5A
    LDA EVTXPosiL,X             ; DC5D
    SEC                         ; DC60
    SBC #$08                    ; DC61
    STA BlockPixelX             ; DC63
    LDA EVTYPosiL,X             ; DC66
    SEC                         ; DC69
    SBC #$08                    ; DC6A
    STA BlockPixelY             ; DC6C
    LDA #$09                    ; DC6F
    STA $05                     ; DC71
    LDA #$8C                    ; DC73
    STA $04                     ; DC75
    JSR QueueBlockAtPixel       ; DC77
; data region $3DDC7A-$3DDC91 (code): bank 1EE: handler $DBA7 of action record $DB9A (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $DC7A-$DC91)
    LDY BlockListIndex2         ; DC7A
    LDA EVTXPosiL,X             ; DC7D
    STA BlockListX,Y            ; DC80
    LDA EVTYPosiL,X             ; DC83
    STA BlockListY,Y            ; DC86
    LDA #$00                    ; DC89
    STA Type15FallTimer         ; DC8B
    JSR ClearObject             ; DC8E
    RTS                         ; DC91
LDC92:
; data region $3DDC92-$3DDC9A (table): bank 1EE: bytes +0-+8 of action record $DC92 (entry 1 of the action table at $DB96): handler word, ticks, frame count 1, speeds (+4-+7, SetObjectSpeed), 1 frame number (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr LDC9B                 ; DC92
    .byte $03,$01,$00,$00,$00,$00,$FF
LDC9B:
; data region $3DDC9B-$3DDCBB (code): bank 1EE: handler $DC9B of action record $DC92 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $DC9B-$DCBB)
    LDA #$00                    ; DC9B
    STA Type15RowBehind         ; DC9D
    LDY TwoAboveMowCell         ; DCA0
    LDA #$02                    ; DCA3
    STA CellTypes,Y             ; DCA5
    LDY BlockListIndex2         ; DCA8
    LDA #$00                    ; DCAB
    STA BlockListX,Y            ; DCAD
    STA BlockListY,Y            ; DCB0
    LDA #$00                    ; DCB3
    STA Type15FallTimer         ; DCB5
    JSR ClearObject             ; DCB8
    RTS                         ; DCBB
; data region $3DDCBC-$3DDCBF (unused): bank 1EE: four bytes that decode as LDA $057E / SEC, followed directly by the $00 fill that runs to the end of the bank: the start of a routine cut off where the bank's contents end; nothing refers to $DCBC
    .byte $AD,$7E,$05,$38,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
