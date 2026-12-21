; Sub Hunter -- bank $1FE, file $3FC000-$3FDFFF, CPU $C000-$DFFF
; code 1907 bytes, CPU data 304, graphics 0, untouched 6720
.segment "BANK_1FE"

    .byte $0C
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $11,$00,$01,$00,$0E,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0A,$00,$19,$00,$2B,$00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $18,$00,$03,$00,$22,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$01,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $09,$00,$19,$00,$1C,$00,$1F,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $06,$00,$21,$00,$31,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $3C,$00,$38,$00,$27,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$16,$00
LC101:
    .byte $18
LC102:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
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
; maps bank $0A at $A000 and calls RunStateMachine ($AEC7); third game call in the main loop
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
; data region $3FC30B-$3FC30E (table): jump table of 4 words after JSR JumpTableA at $C304 (bank 1FE), entries 2,3 not taken in recorded play; their targets $C33E, $C35D decoded as code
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
; data region $3FC645-$3FC645 (table): bank 1FE $C645: entry 0 ($03) of the 4-entry attribute mask table ($03 $0C $30 $C0), read by AND $C645,Y at $C553 with Y = ((($04 + $17) AND $40) >> 5) + ((($04 + $17) AND $02) >> 1), 0-3 (computed at $C537-$C550); the rest of the table is counted as a copy of the same table in other games. No recording ran this copy of the routine (decoded statically)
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
; X and Y collided: $09E0 of each = partner | $40, HP $09B0 of each -= damage $09C0 of the other (unless HP is $FF)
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
CheckHitsSlots0to1With2to8:
; for objects 0-1 with $09D0 & $0F: HitCenterOfX, then objects 2-8 (alternate frames) with TestHitOverlap -> RecordHit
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
CheckHitsSlots0to1With9to13:
; same test, objects 0-1 against objects 9-13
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
CheckHitsSlots2to8With9to13:
; same test, objects 2-8 against objects 9-13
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
; data region $3FC8A5-$3FC8DF (unused): bank 1FE $C8A5-$C8DF: the collision loop at $C8A5 that nothing calls, decoded by hand from the byte after the RTS at $C8A4 to the BNE opcode at $C8DF (its operand and RTS are the next line): LDX #$00 / LDA $09D0,X / AND #$0F / BEQ $C8DC / LDA #$FF / STA $0BE0,X / JSR $C669 / LDY #$0F / LDA $09D0,Y / AND #$0F / BEQ / LDA #$FF / STA $0BE0,Y / JSR $C6C0 / JSR $C717 / BCC / JSR $C77A / TYA / STA $0BE0,X / TXA / STA $0BE0,Y / INY / CPY #$10 / BNE / INX / CPX #$02 / BNE: objects 0-1 against object 15. No operand, word or immediate pair in banks 1F8-1FF gives $C8A5. The read flags on $C8A5 and $C8DF are dummy reads (byte after the RTS at $C8A4; wrong-page read of the taken BNE $C7DF at $C80C)
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$E0,$0B,$20,$69
    .byte $C6,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$E0,$0B,$20
    .byte $C0,$C6,$20,$17,$C7,$90,$0B,$20,$7A,$C7,$98,$9D,$E0,$0B,$8A,$99
    .byte $E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$02,$D0
; data region $3FC8E0-$3FC8E1 (unused): bank 1FE $C8E0-$C8E1: end (BNE operand and RTS) of the collision loop at $C8A5, which nothing calls (docs/unused.md)
    .byte $C6,$60
ClearHitFlags:
; clear bit 6 of $09E0 for all 16 objects (main loop, after AllEVTActFun)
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
    .incbin "baserom.bin", $3FC8F9, $1707   ; 0% read by CPU
