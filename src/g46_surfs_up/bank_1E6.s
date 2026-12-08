; Surfs Up -- bank $1E6, file $3CC000-$3CDFFF, CPU $C000-$DFFF
; code 4828 bytes, CPU data 168, graphics 0, untouched 6785
.segment "BANK_1E6"

    .byte $0C
LC001:
    .byte $03
LC002:
    .byte $C0,$01,$02,$20,$0F,$00,$02,$00,$00,$00,$00,$0F,$C0,$02,$00,$02
    .byte $00,$21,$00,$01,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$11,$00,$2C
    .byte $00,$20,$00,$12,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$3C,$00,$16
    .byte $00,$0E,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC08F:
    LDA #$00                    ; C08F
    STA $7E                     ; C091
    LDA #$00                    ; C093
    STA $7F                     ; C095
    LDA #$80                    ; C097
    STA $87                     ; C099
    LDA PadHeld                 ; C09B
    AND #$01                    ; C09D
    BEQ LC0A5                   ; C09F
    LDA #$02                    ; C0A1
    STA $7F                     ; C0A3
LC0A5:
    LDA PadHeld                 ; C0A5
    AND #$02                    ; C0A7
    BEQ LC0AF                   ; C0A9
    LDA #$FE                    ; C0AB
    STA $7F                     ; C0AD
LC0AF:
    LDA PadHeld                 ; C0AF
    AND #$04                    ; C0B1
    BEQ LC0B9                   ; C0B3
    LDA #$02                    ; C0B5
    STA $7E                     ; C0B7
LC0B9:
    LDA PadHeld                 ; C0B9
    AND #$08                    ; C0BB
    BEQ LC0C3                   ; C0BD
    LDA #$FE                    ; C0BF
    STA $7E                     ; C0C1
LC0C3:
    RTS                         ; C0C3
RunStateMachine:
    LDA PadHeld                 ; C0C4
    AND #$03                    ; C0C6
    BEQ LC0CD                   ; C0C8
    JSR RandomNext              ; C0CA
LC0CD:
    LDA StateMajor              ; C0CD
    LSR A                       ; C0CF
    LSR A                       ; C0D0
    LSR A                       ; C0D1
    LSR A                       ; C0D2
    JSR JumpTableA              ; C0D3
    .word StateMajor0           ; C0D6
    .word StateMajor1           ; C0D8
    .word StateMajor2           ; C0DA
    .word StateMajor3           ; C0DC
    .word StateMajor4           ; C0DE
    .word StateMajor5           ; C0E0
    .word StateMajor6           ; C0E2
StateMajor0:
    LDA #$A0                    ; C0E4
    STA PPUCTRL_Shadow          ; C0E6
    LDA PPUMASK_Shadow          ; C0E8
    ORA #$1E                    ; C0EA
    STA PPUMASK_Shadow          ; C0EC
    LDA #$40                    ; C0EE
    STA Reg2010_Shadow          ; C0F0
    JSR ClearAllObjects         ; C0F2
    LDA #$10                    ; C0F5
    JSR SetStateMajor           ; C0F7
    LDA #$FE                    ; C0FA
    STA $0CDF                   ; C0FC
    RTS                         ; C0FF
StateMajor1:
    LDA #$20                    ; C100
LC102:
    JSR SetStateMajor           ; C102
    RTS                         ; C105
StateMajor2:
    LDA #$40                    ; C106
    JSR SetStateMajor           ; C108
    RTS                         ; C10B
StateMajor3:
    LDA StateMajor              ; C10C
    AND #$0F                    ; C10E
    JSR JumpTableA              ; C110
    .word State30               ; C113
    .word State31               ; C115
State30:
    LDA #$A0                    ; C117
    STA PPUCTRL_Shadow          ; C119
    LDA #$00                    ; C11B
    STA $55                     ; C11D
    LDA #$00                    ; C11F
    STA $58                     ; C121
    STA $59                     ; C123
    STA $52                     ; C125
    JSR LoadStage               ; C127
    LDA #$00                    ; C12A
    STA $00                     ; C12C
    LDA #$26                    ; C12E
    STA $02                     ; C130
    LDA #$05                    ; C132
    STA $03                     ; C134
    LDA #$00                    ; C136
    SEC                         ; C138
    SBC #$26                    ; C139
    STA $06                     ; C13B
    LDA #$20                    ; C13D
    SBC #$05                    ; C13F
    STA $07                     ; C141
    JSR FillMemory              ; C143
    LDA #$31                    ; C146
    JSR SetStateMajor           ; C148
    LDA #$00                    ; C14B
    STA $0500                   ; C14D
    STA $0C02                   ; C150
    LDA #$00                    ; C153
    STA $0C03                   ; C155
    LDA #$00                    ; C158
    STA $0C04                   ; C15A
    LDA #$00                    ; C15D
    STA $0C05                   ; C15F
    LDA #$8A                    ; C162
    STA $0C06                   ; C164
    LDA #$00                    ; C167
    STA $0C07                   ; C169
    LDA #$30                    ; C16C
    STA $0C08                   ; C16E
    LDA #$00                    ; C171
    STA $0C09                   ; C173
    LDA #$00                    ; C176
    STA $0C0A                   ; C178
    LDA #$00                    ; C17B
    STA $0C0B                   ; C17D
    LDA #$FF                    ; C180
    STA $0C0C                   ; C182
    LDA #$00                    ; C185
    STA $0C0D                   ; C187
    LDA #$02                    ; C18A
    STA $0C0E                   ; C18C
LC18F:
    LDA #$00                    ; C18F
    STA $0C0F                   ; C191
    LDA #$22                    ; C194
    STA $0C10                   ; C196
    LDA #$00                    ; C199
    STA $0C11                   ; C19B
    LDA #$02                    ; C19E
    STA $04                     ; C1A0
    LDA #$0C                    ; C1A2
    STA $05                     ; C1A4
    JSR EmptyRoutine            ; C1A6
    JSR SpawnObjectSlots1to13   ; C1A9
    LDA #$04                    ; C1AC
    STA $0CDF                   ; C1AE
    RTS                         ; C1B1
State31:
    RTS                         ; C1B2
StateMajor4:
    LDA #$08                    ; C1B3
    STA AddrA000Bank            ; C1B5
    JSR MapRomA000              ; C1B7
    JSR $A7E9                   ; C1BA
    RTS                         ; C1BD
StateMajor5:
    RTS                         ; C1BE
StateMajor6:
    RTS                         ; C1BF
LoadStage:
    LDA #$00                    ; C1C0
    STA $87                     ; C1C2
    LDA PPUCTRL_Shadow          ; C1C4
    AND #$7F                    ; C1C6
    STA PPUCTRL                 ; C1C8
    LDA PPUMASK_Shadow          ; C1CB
    AND #$F7                    ; C1CD
    AND #$EF                    ; C1CF
    STA PPUMASK                 ; C1D1
    JSR ClearPaletteBuffer      ; C1D4
    JSR WaitVBlankStart         ; C1D7
    JSR UploadPalette           ; C1DA
    LDA Reg4106_Shadow          ; C1DD
    STA VT_4106                 ; C1DF
    LDA $52                     ; C1E2
    ASL A                       ; C1E4
    TAY                         ; C1E5
    LDA LC001,Y                 ; C1E6
    STA $04                     ; C1E9
    LDA LC002,Y                 ; C1EB
    STA $05                     ; C1EE
    BCC LC1FC                   ; C1F0
    LDA $C101,Y                 ; C1F2
    STA $04                     ; C1F5
    LDA LC102,Y                 ; C1F7
    STA $05                     ; C1FA
LC1FC:
    LDY #$00                    ; C1FC
    LDA ($04),Y                 ; C1FE
    STA $4A                     ; C200
    INY                         ; C202
    LDA ($04),Y                 ; C203
    STA $4B                     ; C205
    INY                         ; C207
    LDA ($04),Y                 ; C208
    STA $57                     ; C20A
    INY                         ; C20C
    LDA ($04),Y                 ; C20D
    STA $56                     ; C20F
    INY                         ; C211
    LDA ($04),Y                 ; C212
    STA $4C                     ; C214
    INY                         ; C216
    LDA ($04),Y                 ; C217
    STA $4D                     ; C219
    INY                         ; C21B
    LDA ($04),Y                 ; C21C
    STA $53                     ; C21E
    INY                         ; C220
    LDA ($04),Y                 ; C221
    STA $54                     ; C223
    INY                         ; C225
    LDA ($04),Y                 ; C226
    STA $4E                     ; C228
    INY                         ; C22A
    LDA ($04),Y                 ; C22B
    STA $4F                     ; C22D
    INY                         ; C22F
    LDA ($04),Y                 ; C230
    STA $50                     ; C232
    INY                         ; C234
    LDA ($04),Y                 ; C235
    STA $51                     ; C237
    LDA Reg2010_Shadow          ; C239
    AND #$6D                    ; C23B
    ORA #$04                    ; C23D
    ORA $4B                     ; C23F
    STA Reg2010_Shadow          ; C241
    STA VT_GFXCTRL1             ; C243
    LDA Reg2010_Shadow          ; C246
    AND #$10                    ; C248
    BEQ LC262                   ; C24A
    LDA LaunchChrBase           ; C24C
    CLC                         ; C24E
    ADC #$00                    ; C24F
    ASL A                       ; C251
    CLC                         ; C252
    ADC $4C                     ; C253
    STA $4C                     ; C255
    LDA LaunchChrBase           ; C257
    CLC                         ; C259
    ADC #$00                    ; C25A
    ASL A                       ; C25C
    CLC                         ; C25D
    ADC $4D                     ; C25E
    STA $4D                     ; C260
LC262:
    LDA Reg2010_Shadow          ; C262
    AND #$10                    ; C264
    BNE LC284                   ; C266
    LDA LaunchChrBase           ; C268
    CLC                         ; C26A
    ADC #$00                    ; C26B
    ASL A                       ; C26D
    ASL A                       ; C26E
    ASL A                       ; C26F
    ASL A                       ; C270
    CLC                         ; C271
    ADC $4C                     ; C272
    STA $4C                     ; C274
    LDA LaunchChrBase           ; C276
    CLC                         ; C278
    ADC #$00                    ; C279
    ASL A                       ; C27B
    ASL A                       ; C27C
    ASL A                       ; C27D
    ASL A                       ; C27E
    CLC                         ; C27F
    ADC $4D                     ; C280
    STA $4D                     ; C282
LC284:
    LDA $4C                     ; C284
    STA ChrBank0000             ; C286
    LDA $4D                     ; C288
    STA ChrBank0800             ; C28A
    JSR WriteChrBanks           ; C28C
    LDA Reg2018_Shadow          ; C28F
    AND #$F7                    ; C291
    ORA $53                     ; C293
    STA Reg2018_Shadow          ; C295
    STA VT_CHR_VA18             ; C297
    JSR DrawStageNametables     ; C29A
    LDA $50                     ; C29D
    STA $04                     ; C29F
    LDA $51                     ; C2A1
    STA $05                     ; C2A3
    LDY #$00                    ; C2A5
    LDX #$00                    ; C2A7
LC2A9:
    LDA ($04),Y                 ; C2A9
    STA PaletteBuffer,X         ; C2AB
    INY                         ; C2AE
    LDA ($04),Y                 ; C2AF
    STA $0480,X                 ; C2B1
    INY                         ; C2B4
    INX                         ; C2B5
    CPX #$10                    ; C2B6
    BNE LC2A9                   ; C2B8
    LDX #$00                    ; C2BA
LC2BC:
    LDA ($04),Y                 ; C2BC
    STA $0420,X                 ; C2BE
    INY                         ; C2C1
    LDA ($04),Y                 ; C2C2
    STA $04A0,X                 ; C2C4
    INY                         ; C2C7
    INX                         ; C2C8
    CPX #$10                    ; C2C9
    BNE LC2BC                   ; C2CB
    LDX #$00                    ; C2CD
LC2CF:
    LDA ($04),Y                 ; C2CF
    STA $0440,X                 ; C2D1
    INY                         ; C2D4
    LDA ($04),Y                 ; C2D5
    STA $04C0,X                 ; C2D7
    INY                         ; C2DA
    INX                         ; C2DB
    CPX #$10                    ; C2DC
    BNE LC2CF                   ; C2DE
    LDX #$00                    ; C2E0
LC2E2:
    LDA ($04),Y                 ; C2E2
    STA $0460,X                 ; C2E4
    INY                         ; C2E7
    LDA ($04),Y                 ; C2E8
    STA $04E0,X                 ; C2EA
    INY                         ; C2ED
    INX                         ; C2EE
    CPX #$10                    ; C2EF
    BNE LC2E2                   ; C2F1
    LDA PaletteBuffer           ; C2F3
    STA $0408                   ; C2F6
    STA $0410                   ; C2F9
    STA $0418                   ; C2FC
    LDA $55                     ; C2FF
    AND #$03                    ; C301
    STA $0F                     ; C303
    LDA PPUCTRL_Shadow          ; C305
    AND #$FC                    ; C307
    ORA $0F                     ; C309
    STA PPUCTRL_Shadow          ; C30B
    LDA $58                     ; C30D
    AND #$0F                    ; C30F
    ASL A                       ; C311
    ASL A                       ; C312
    ASL A                       ; C313
    ASL A                       ; C314
    STA ScrollY                 ; C315
    LDA $59                     ; C317
    AND #$0F                    ; C319
    ASL A                       ; C31B
    ASL A                       ; C31C
    ASL A                       ; C31D
    ASL A                       ; C31E
    STA ScrollX                 ; C31F
    LDA $58                     ; C321
    AND #$10                    ; C323
    LSR A                       ; C325
    LSR A                       ; C326
    LSR A                       ; C327
    STA $0F                     ; C328
    LDA $59                     ; C32A
    AND #$10                    ; C32C
    LSR A                       ; C32E
    LSR A                       ; C32F
    LSR A                       ; C330
    LSR A                       ; C331
    ORA $0F                     ; C332
    CLC                         ; C334
    ADC #$00                    ; C335
    AND #$03                    ; C337
    STA $0F                     ; C339
    LDA PPUCTRL_Shadow          ; C33B
    AND #$FC                    ; C33D
    ORA $0F                     ; C33F
    STA PPUCTRL_Shadow          ; C341
    JSR WaitVBlankStart         ; C343
    JSR UploadPalette           ; C346
    LDA ScrollX                 ; C349
    STA PPUSCROLL               ; C34B
    LDA ScrollY                 ; C34E
    STA PPUSCROLL               ; C350
    LDA Reg2010_Shadow          ; C353
    STA VT_GFXCTRL1             ; C355
    LDA PPUCTRL_Shadow          ; C358
    STA PPUCTRL                 ; C35A
    LDA PPUMASK_Shadow          ; C35D
    STA PPUMASK                 ; C35F
    RTS                         ; C362
DrawStageNametables:
    LDA $4A                     ; C363
    AND #$03                    ; C365
    JSR JumpTableA              ; C367
    .word DrawNametablesLayout0 ; C36A
    .word DrawNametablesLayout1 ; C36C
    .word DrawNametablesLayout2 ; C36E
    .word DrawNametablesLayout3 ; C370
DrawNametablesLayout0:
    LDA #$00                    ; C372
    STA $17                     ; C374
    LDA #$00                    ; C376
    STA $00                     ; C378
    LDA #$20                    ; C37A
    STA $01                     ; C37C
    JSR DrawNametable           ; C37E
    RTS                         ; C381
DrawNametablesLayout1:
    LDA #$00                    ; C382
    STA $17                     ; C384
    LDA #$00                    ; C386
    STA $00                     ; C388
    LDA #$20                    ; C38A
    STA $01                     ; C38C
    JSR DrawNametable           ; C38E
    LDA #$01                    ; C391
    STA $17                     ; C393
    LDA #$00                    ; C395
    STA $00                     ; C397
    LDA #$2C                    ; C399
    STA $01                     ; C39B
    JSR DrawNametable           ; C39D
    RTS                         ; C3A0
DrawNametablesLayout2:
    LDA #$00                    ; C3A1
    STA $17                     ; C3A3
    LDA #$00                    ; C3A5
    STA $00                     ; C3A7
    LDA #$20                    ; C3A9
    STA $01                     ; C3AB
    JSR DrawNametable           ; C3AD
    LDA #$01                    ; C3B0
    STA $17                     ; C3B2
    LDA #$00                    ; C3B4
    STA $00                     ; C3B6
    LDA #$2C                    ; C3B8
    STA $01                     ; C3BA
    JSR DrawNametable           ; C3BC
    RTS                         ; C3BF
DrawNametablesLayout3:
    LDA #$00                    ; C3C0
    STA $17                     ; C3C2
    LDA #$00                    ; C3C4
    STA $00                     ; C3C6
    LDA #$20                    ; C3C8
    STA $01                     ; C3CA
    JSR DrawNametable           ; C3CC
    RTS                         ; C3CF
DrawNametable:
    LDA $4E                     ; C3D0
    CLC                         ; C3D2
    ADC $17                     ; C3D3
    STA $06                     ; C3D5
    LDA $4F                     ; C3D7
    ADC #$00                    ; C3D9
    STA $07                     ; C3DB
    LSR $06                     ; C3DD
    ROR $07                     ; C3DF
    LSR $06                     ; C3E1
    ROR $07                     ; C3E3
    LSR $06                     ; C3E5
    ROR $07                     ; C3E7
    LDA #$01                    ; C3E9
    CLC                         ; C3EB
    ADC $06                     ; C3EC
    STA $02                     ; C3EE
    LDA #$00                    ; C3F0
    CLC                         ; C3F2
    ADC $07                     ; C3F3
    STA $03                     ; C3F5
    LDA $02                     ; C3F7
    ASL A                       ; C3F9
    STA Addr8000Bank            ; C3FA
    JSR MapRom8000              ; C3FC
    LDA $4E                     ; C3FF
    CLC                         ; C401
    ADC $17                     ; C402
    AND #$07                    ; C404
    STA $07                     ; C406
    LDA $4F                     ; C408
    ADC #$00                    ; C40A
    STA $06                     ; C40C
    ASL $07                     ; C40E
    ASL $07                     ; C410
    LDA $07                     ; C412
    CLC                         ; C414
    ADC #$80                    ; C415
    STA $05                     ; C417
    LDA $06                     ; C419
    STA $04                     ; C41B
    LDA $01                     ; C41D
    STA PPUADDR                 ; C41F
    LDA $00                     ; C422
    STA PPUADDR                 ; C424
    LDA #$00                    ; C427
    STA $06                     ; C429
    LDA #$04                    ; C42B
    STA $07                     ; C42D
    LDY #$00                    ; C42F
LC431:
    LDA ($04),Y                 ; C431
    STA PPUDATA                 ; C433
    LDA $04                     ; C436
    CLC                         ; C438
    ADC #$01                    ; C439
    STA $04                     ; C43B
    LDA $05                     ; C43D
    ADC #$00                    ; C43F
    STA $05                     ; C441
    LDA $06                     ; C443
    SEC                         ; C445
    SBC #$01                    ; C446
    STA $06                     ; C448
    LDA $07                     ; C44A
    SBC #$00                    ; C44C
    STA $07                     ; C44E
    LDA $06                     ; C450
    ORA $07                     ; C452
    BNE LC431                   ; C454
    LDA $04                     ; C456
    SEC                         ; C458
    SBC #$40                    ; C459
    STA $04                     ; C45B
    LDA $05                     ; C45D
    SBC #$00                    ; C45F
    STA $05                     ; C461
    LDA $01                     ; C463
    AND #$04                    ; C465
    STA $00                     ; C467
    LDA $01                     ; C469
    AND #$08                    ; C46B
    LSR A                       ; C46D
    ORA $00                     ; C46E
    ASL A                       ; C470
    ASL A                       ; C471
    ASL A                       ; C472
    ASL A                       ; C473
    TAX                         ; C474
    LDY #$00                    ; C475
LC477:
    LDA ($04),Y                 ; C477
    STA $0140,X                 ; C479
    INX                         ; C47C
    INY                         ; C47D
    CPY #$40                    ; C47E
    BNE LC477                   ; C480
    RTS                         ; C482
QueueScreenBlockX2:
    TYA                         ; C483
    PHA                         ; C484
    TXA                         ; C485
    PHA                         ; C486
    LSR $05                     ; C487
    ROR $04                     ; C489
    LSR $03                     ; C48B
    ROR $02                     ; C48D
    LDA $05                     ; C48F
    LSR A                       ; C491
    LSR A                       ; C492
    CLC                         ; C493
    ADC $4E                     ; C494
    LSR A                       ; C496
    LSR A                       ; C497
    LSR A                       ; C498
    CLC                         ; C499
    ADC #$01                    ; C49A
    ASL A                       ; C49C
    STA Addr8000Bank            ; C49D
    JSR MapRom8000              ; C49F
    LDA $05                     ; C4A2
    AND #$03                    ; C4A4
    STA $01                     ; C4A6
    LDA $05                     ; C4A8
    LSR A                       ; C4AA
    LSR A                       ; C4AB
    CLC                         ; C4AC
    ADC $4E                     ; C4AD
    AND #$07                    ; C4AF
    ASL A                       ; C4B1
    ASL A                       ; C4B2
    CLC                         ; C4B3
    ADC $01                     ; C4B4
    CLC                         ; C4B6
    ADC #$80                    ; C4B7
    STA $05                     ; C4B9
    LDA $03                     ; C4BB
    CLC                         ; C4BD
    AND #$0F                    ; C4BE
    ADC #$20                    ; C4C0
    STA $03                     ; C4C2
    LDX #$00                    ; C4C4
LC4C6:
    LDY #$00                    ; C4C6
    TXA                         ; C4C8
    PHA                         ; C4C9
    LDX VramQueueWrite          ; C4CA
    LDA $03                     ; C4CC
    STA VramQueue,X             ; C4CE
    INX                         ; C4D1
    LDA $02                     ; C4D2
    STA VramQueue,X             ; C4D4
    INX                         ; C4D7
    LDA $06                     ; C4D8
    SEC                         ; C4DA
    SBC #$01                    ; C4DB
    ORA #$40                    ; C4DD
    STA VramQueue,X             ; C4DF
    INX                         ; C4E2
LC4E3:
    LDA ($04),Y                 ; C4E3
    STA VramQueue,X             ; C4E5
    INX                         ; C4E8
    INY                         ; C4E9
    CPY $06                     ; C4EA
    BNE LC4E3                   ; C4EC
    STX VramQueueWrite          ; C4EE
    PLA                         ; C4F0
    TAX                         ; C4F1
    LDA $04                     ; C4F2
    CLC                         ; C4F4
    ADC #$20                    ; C4F5
    STA $04                     ; C4F7
    LDA $05                     ; C4F9
    ADC #$00                    ; C4FB
    STA $05                     ; C4FD
    LDA $02                     ; C4FF
    CLC                         ; C501
    ADC #$20                    ; C502
    STA $02                     ; C504
    LDA $03                     ; C506
    ADC #$00                    ; C508
    STA $03                     ; C50A
    INX                         ; C50C
    CPX $07                     ; C50D
    BNE LC4C6                   ; C50F
    PLA                         ; C511
    TAX                         ; C512
    PLA                         ; C513
    TAY                         ; C514
    RTS                         ; C515
QueueScreenBlockX2_2:
    TYA                         ; C516
    PHA                         ; C517
    TXA                         ; C518
    PHA                         ; C519
    LSR $05                     ; C51A
    ROR $04                     ; C51C
    LSR $03                     ; C51E
    ROR $02                     ; C520
    LDA $05                     ; C522
    LSR A                       ; C524
    LSR A                       ; C525
    CLC                         ; C526
    ADC $4E                     ; C527
    LSR A                       ; C529
    LSR A                       ; C52A
    LSR A                       ; C52B
    CLC                         ; C52C
    ADC #$01                    ; C52D
    ASL A                       ; C52F
    STA Addr8000Bank            ; C530
    JSR MapRom8000              ; C532
    LDX #$00                    ; C535
CopyScreenAttributeRow:
    LDY #$00                    ; C537
CopyScreenAttribute:
    TYA                         ; C539
    PHA                         ; C53A
    STA $17                     ; C53B
    CLC                         ; C53D
    ADC $04                     ; C53E
    STA $00                     ; C540
    LDA $05                     ; C542
    ADC #$00                    ; C544
    AND #$03                    ; C546
    STA $01                     ; C548
    LSR $01                     ; C54A
    ROR $00                     ; C54C
    LSR $01                     ; C54E
    ROR $00                     ; C550
    LSR $01                     ; C552
    ROR $00                     ; C554
    LSR $01                     ; C556
    ROR $00                     ; C558
    LSR $01                     ; C55A
    ROR $00                     ; C55C
    LSR $01                     ; C55E
    ROR $00                     ; C560
    LSR $01                     ; C562
    ROR $00                     ; C564
    ASL $00                     ; C566
    ASL $00                     ; C568
    ASL $00                     ; C56A
    LDA $04                     ; C56C
    CLC                         ; C56E
    ADC $17                     ; C56F
    AND #$1F                    ; C571
    LSR A                       ; C573
    LSR A                       ; C574
    CLC                         ; C575
    ADC $00                     ; C576
    CLC                         ; C578
    ADC #$C0                    ; C579
    STA $00                     ; C57B
    LDA #$03                    ; C57D
    STA $01                     ; C57F
    LDA $05                     ; C581
    LSR A                       ; C583
    LSR A                       ; C584
    CLC                         ; C585
    ADC $4E                     ; C586
    AND #$07                    ; C588
    ASL A                       ; C58A
    ASL A                       ; C58B
    CLC                         ; C58C
    ADC $01                     ; C58D
    CLC                         ; C58F
    ADC #$80                    ; C590
    STA $01                     ; C592
    LDY #$00                    ; C594
    LDA ($00),Y                 ; C596
    STA $0E                     ; C598
    LDA $04                     ; C59A
    CLC                         ; C59C
    ADC $17                     ; C59D
    AND #$40                    ; C59F
    LSR A                       ; C5A1
    LSR A                       ; C5A2
    LSR A                       ; C5A3
    LSR A                       ; C5A4
    LSR A                       ; C5A5
    STA $0F                     ; C5A6
    LDA $04                     ; C5A8
    CLC                         ; C5AA
    ADC $17                     ; C5AB
    AND #$02                    ; C5AD
    LSR A                       ; C5AF
    CLC                         ; C5B0
    ADC $0F                     ; C5B1
    TAY                         ; C5B3
    LDA $0E                     ; C5B4
    AND LC6A8,Y                 ; C5B6
CopyScreenAttributeShift:
    CPY #$00                    ; C5B9
    BEQ LC5C3                   ; C5BB
    LSR A                       ; C5BD
    LSR A                       ; C5BE
    DEY                         ; C5BF
    JMP CopyScreenAttributeShift; C5C0
LC5C3:
    STA $0F                     ; C5C3
    PLA                         ; C5C5
    .byte $A8,$18,$65,$02,$85,$00,$A5,$03,$69,$00,$29,$03,$85,$01,$8A,$48
    .byte $98,$48
SetSpriteChrBanks:
    LSR $01                     ; C5D8
    ROR $00                     ; C5DA
    LSR $01                     ; C5DC
    ROR $00                     ; C5DE
    LSR $01                     ; C5E0
    ROR $00                     ; C5E2
    LSR $01                     ; C5E4
    ROR $00                     ; C5E6
    LSR $01                     ; C5E8
    ROR $00                     ; C5EA
    LSR $01                     ; C5EC
    ROR $00                     ; C5EE
    LSR $01                     ; C5F0
    ROR $00                     ; C5F2
    ASL $00                     ; C5F4
    ASL $00                     ; C5F6
    ASL $00                     ; C5F8
    LDA $02                     ; C5FA
    CLC                         ; C5FC
    ADC $17                     ; C5FD
    AND #$1F                    ; C5FF
    LSR A                       ; C601
    LSR A                       ; C602
    CLC                         ; C603
    ADC $00                     ; C604
    STA $00                     ; C606
    LDA $03                     ; C608
    AND #$04                    ; C60A
    ASL A                       ; C60C
    ASL A                       ; C60D
    ASL A                       ; C60E
    ASL A                       ; C60F
    CLC                         ; C610
    ADC $00                     ; C611
    TAX                         ; C613
    LDA $03                     ; C614
    AND #$FC                    ; C616
    CLC                         ; C618
    ADC #$03                    ; C619
    CLC                         ; C61B
    ADC #$20                    ; C61C
    STA $01                     ; C61E
    LDA $00                     ; C620
    CLC                         ; C622
    ADC #$C0                    ; C623
    STA $00                     ; C625
    LDA $02                     ; C627
    CLC                         ; C629
    ADC $17                     ; C62A
    AND #$40                    ; C62C
    LSR A                       ; C62E
    LSR A                       ; C62F
    LSR A                       ; C630
    LSR A                       ; C631
    LSR A                       ; C632
    STA $0E                     ; C633
    LDA $02                     ; C635
    CLC                         ; C637
    ADC $17                     ; C638
    AND #$02                    ; C63A
    LSR A                       ; C63C
    CLC                         ; C63D
    ADC $0E                     ; C63E
    ASL A                       ; C640
    ASL A                       ; C641
    CLC                         ; C642
    ADC $0F                     ; C643
    TAY                         ; C645
    LDA $0140,X                 ; C646
    AND LC6BC,Y                 ; C649
    ORA LC6AC,Y                 ; C64C
    STA $0140,X                 ; C64F
    LDA $0140,X                 ; C652
    STA $0E                     ; C655
    LDX VramQueueWrite          ; C657
    LDA $01                     ; C659
    STA VramQueue,X             ; C65B
    INX                         ; C65E
    LDA $00                     ; C65F
    STA VramQueue,X             ; C661
    INX                         ; C664
    LDA #$40                    ; C665
    STA VramQueue,X             ; C667
    INX                         ; C66A
    LDA $0E                     ; C66B
    STA VramQueue,X             ; C66D
    INX                         ; C670
    STX VramQueueWrite          ; C671
    PLA                         ; C673
    TAY                         ; C674
    PLA                         ; C675
    TAX                         ; C676
    INY                         ; C677
    INY                         ; C678
    CPY $06                     ; C679
    BEQ LC680                   ; C67B
    JMP CopyScreenAttribute     ; C67D
LC680:
    LDA $04                     ; C680
    CLC                         ; C682
    ADC #$40                    ; C683
    STA $04                     ; C685
    LDA $05                     ; C687
    ADC #$00                    ; C689
    STA $05                     ; C68B
    LDA $02                     ; C68D
    CLC                         ; C68F
    ADC #$40                    ; C690
    STA $02                     ; C692
    LDA $03                     ; C694
    ADC #$00                    ; C696
    STA $03                     ; C698
    INX                         ; C69A
    INX                         ; C69B
    CPX $07                     ; C69C
    BEQ LC6A3                   ; C69E
    JMP CopyScreenAttributeRow  ; C6A0
LC6A3:
    PLA                         ; C6A3
    TAX                         ; C6A4
    PLA                         ; C6A5
    TAY                         ; C6A6
    RTS                         ; C6A7
LC6A8:
; data region $3CC6A8-$3CC6AB (table): attribute quadrant mask table, 4 entries, read by AND $C6A8,Y at $C5B6 with Y = quadrant 0-3 (bits $40 and $02 of the position)
    .byte $03,$0C,$30,$C0
LC6AC:
; data region $3CC6AC-$3CC6BB (table): attribute ORA mask table, 16 entries, read by ORA $C6AC,Y at $C64C with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LC6BC:
; data region $3CC6BC-$3CC6CB (table): attribute AND mask table, 16 entries, read by AND $C6BC,Y at $C649 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; C6CC
    AND #$7F                    ; C6CE
    STA PPUCTRL                 ; C6D0
    LDA PPUMASK_Shadow          ; C6D3
    AND #$F7                    ; C6D5
    AND #$EF                    ; C6D7
    STA PPUMASK                 ; C6D9
    JSR ClearPaletteBuffer      ; C6DC
    JSR WaitVBlankStart         ; C6DF
    JSR UploadPalette           ; C6E2
    LDA Reg4106_Shadow          ; C6E5
    STA VT_4106                 ; C6E7
    LDA $5C                     ; C6EA
    ASL A                       ; C6EC
    TAY                         ; C6ED
    LDA LC08F,Y                 ; C6EE
    STA $04                     ; C6F1
    LDA $C090,Y                 ; C6F3
    STA $05                     ; C6F6
    BCC LC704                   ; C6F8
    LDA LC18F,Y                 ; C6FA
    STA $04                     ; C6FD
    LDA $C190,Y                 ; C6FF
    STA $05                     ; C702
LC704:
    LDY #$00                    ; C704
    LDA ($04),Y                 ; C706
    STA $81                     ; C708
    INY                         ; C70A
    LDA ($04),Y                 ; C70B
    STA $82                     ; C70D
    INY                         ; C70F
    LDA ($04),Y                 ; C710
    STA $00                     ; C712
    INY                         ; C714
    LDA ($04),Y                 ; C715
    STA $01                     ; C717
    LDA $81                     ; C719
    STA Addr8000Bank            ; C71B
    JSR MapRom8000              ; C71D
    LDY #$00                    ; C720
    LDA ($00),Y                 ; C722
    STA $6E                     ; C724
    INY                         ; C726
    LDA ($00),Y                 ; C727
    STA $6F                     ; C729
    INY                         ; C72B
    LDA ($00),Y                 ; C72C
    STA $70                     ; C72E
    INY                         ; C730
    LDA ($00),Y                 ; C731
    STA $71                     ; C733
    INY                         ; C735
    LDA ($00),Y                 ; C736
    STA $90                     ; C738
    INY                         ; C73A
    LDA ($00),Y                 ; C73B
    STA $91                     ; C73D
    INY                         ; C73F
    LDA ($00),Y                 ; C740
    STA $83                     ; C742
    INY                         ; C744
    LDA ($00),Y                 ; C745
    STA $84                     ; C747
    INY                         ; C749
    LDA ($00),Y                 ; C74A
    STA $85                     ; C74C
    INY                         ; C74E
    LDA ($00),Y                 ; C74F
    STA $86                     ; C751
    INY                         ; C753
    LDA ($00),Y                 ; C754
    STA $72                     ; C756
    INY                         ; C758
    LDA ($00),Y                 ; C759
    STA $73                     ; C75B
    INY                         ; C75D
    LDA ($00),Y                 ; C75E
    STA $74                     ; C760
    INY                         ; C762
    LDA ($00),Y                 ; C763
    STA $75                     ; C765
    INY                         ; C767
    LDA ($00),Y                 ; C768
    STA $76                     ; C76A
    INY                         ; C76C
    LDA ($00),Y                 ; C76D
    STA $77                     ; C76F
    INY                         ; C771
    LDA ($00),Y                 ; C772
    STA $7A                     ; C774
    INY                         ; C776
    LDA ($00),Y                 ; C777
    STA $7B                     ; C779
    INY                         ; C77B
    LDA ($00),Y                 ; C77C
    STA $78                     ; C77E
    INY                         ; C780
    LDA ($00),Y                 ; C781
    STA $79                     ; C783
    INY                         ; C785
    LDA ($00),Y                 ; C786
    STA $7C                     ; C788
    INY                         ; C78A
    LDA ($00),Y                 ; C78B
    STA $7D                     ; C78D
    LDA #$00                    ; C78F
    STA ScrollY                 ; C791
    STA ScrollX                 ; C793
    STA $66                     ; C795
    STA $67                     ; C797
    LDA #$00                    ; C799
    STA $0C00                   ; C79B
    STA $0C01                   ; C79E
    STA $87                     ; C7A1
    LDA Reg2010_Shadow          ; C7A3
    AND #$6D                    ; C7A5
    ORA #$04                    ; C7A7
    ORA $82                     ; C7A9
    STA Reg2010_Shadow          ; C7AB
    STA VT_GFXCTRL1             ; C7AD
    LDA Reg2010_Shadow          ; C7B0
    AND #$10                    ; C7B2
    BEQ LC7CC                   ; C7B4
    LDA LaunchChrBase           ; C7B6
    CLC                         ; C7B8
    ADC #$02                    ; C7B9
    ASL A                       ; C7BB
    CLC                         ; C7BC
    ADC $83                     ; C7BD
    STA $83                     ; C7BF
    LDA LaunchChrBase           ; C7C1
    CLC                         ; C7C3
    ADC #$02                    ; C7C4
    ASL A                       ; C7C6
    CLC                         ; C7C7
    ADC $84                     ; C7C8
    STA $84                     ; C7CA
LC7CC:
    LDA Reg2010_Shadow          ; C7CC
    AND #$10                    ; C7CE
    BNE LC7EE                   ; C7D0
    LDA LaunchChrBase           ; C7D2
    CLC                         ; C7D4
    ADC #$02                    ; C7D5
    ASL A                       ; C7D7
    ASL A                       ; C7D8
    ASL A                       ; C7D9
    ASL A                       ; C7DA
    CLC                         ; C7DB
    ADC $83                     ; C7DC
    STA $83                     ; C7DE
    LDA LaunchChrBase           ; C7E0
    CLC                         ; C7E2
    ADC #$02                    ; C7E3
    ASL A                       ; C7E5
    ASL A                       ; C7E6
    ASL A                       ; C7E7
    ASL A                       ; C7E8
    CLC                         ; C7E9
    ADC $84                     ; C7EA
    STA $84                     ; C7EC
LC7EE:
    LDA $83                     ; C7EE
    STA ChrBank0000             ; C7F0
    LDA $84                     ; C7F2
    STA ChrBank0800             ; C7F4
    JSR WriteChrBanks           ; C7F6
    LDA Reg2018_Shadow          ; C7F9
    AND #$F7                    ; C7FB
    ORA $85                     ; C7FD
    STA Reg2018_Shadow          ; C7FF
    STA VT_CHR_VA18             ; C801
    JSR DrawMapScreen           ; C804
    LDA $5E                     ; C807
    STA $60                     ; C809
    LDA $5F                     ; C80B
    STA $61                     ; C80D
    LDA $62                     ; C80F
    STA $64                     ; C811
    LDA $63                     ; C813
    STA $65                     ; C815
    LDA $66                     ; C817
    STA $68                     ; C819
    LDA $67                     ; C81B
    STA $69                     ; C81D
    JSR GetMapScreenInfo        ; C81F
    STA $80                     ; C822
    LDA $76                     ; C824
    STA $04                     ; C826
    LDA $77                     ; C828
    STA $05                     ; C82A
    LDY #$00                    ; C82C
    LDX #$00                    ; C82E
LC830:
    LDA ($04),Y                 ; C830
    STA PaletteBuffer,X         ; C832
    INY                         ; C835
    LDA ($04),Y                 ; C836
    STA $0480,X                 ; C838
    INY                         ; C83B
    INX                         ; C83C
    CPX #$10                    ; C83D
    BNE LC830                   ; C83F
    LDX #$00                    ; C841
LC843:
    LDA ($04),Y                 ; C843
    STA $0420,X                 ; C845
    INY                         ; C848
    LDA ($04),Y                 ; C849
    STA $04A0,X                 ; C84B
    INY                         ; C84E
    INX                         ; C84F
    CPX #$10                    ; C850
    BNE LC843                   ; C852
    LDX #$00                    ; C854
LC856:
    LDA ($04),Y                 ; C856
    STA $0440,X                 ; C858
    INY                         ; C85B
    LDA ($04),Y                 ; C85C
    STA $04C0,X                 ; C85E
    INY                         ; C861
    INX                         ; C862
    CPX #$10                    ; C863
    BNE LC856                   ; C865
    LDX #$00                    ; C867
LC869:
    LDA ($04),Y                 ; C869
    STA $0460,X                 ; C86B
    INY                         ; C86E
    LDA ($04),Y                 ; C86F
    STA $04E0,X                 ; C871
    INY                         ; C874
    INX                         ; C875
    CPX #$10                    ; C876
    BNE LC869                   ; C878
    LDA PaletteBuffer           ; C87A
    STA $0408                   ; C87D
    STA $0410                   ; C880
    STA $0418                   ; C883
    JSR WaitVBlankStart         ; C886
    JSR UploadPalette           ; C889
    LDA ScrollX                 ; C88C
    STA PPUSCROLL               ; C88E
    LDA ScrollY                 ; C891
    STA PPUSCROLL               ; C893
    LDA Reg2010_Shadow          ; C896
    STA VT_GFXCTRL1             ; C898
    LDA PPUCTRL_Shadow          ; C89B
    STA PPUCTRL                 ; C89D
    LDA PPUMASK_Shadow          ; C8A0
    STA PPUMASK                 ; C8A2
    RTS                         ; C8A5
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LC8B4:
    PHA                         ; C8B4
    LDA $5F                     ; C8B5
    STA $61                     ; C8B7
    LDA $63                     ; C8B9
    STA $65                     ; C8BB
    LDA $67                     ; C8BD
    STA $69                     ; C8BF
    JSR BuildMapRow             ; C8C1
    JSR WaitVBlankStart         ; C8C4
    JSR NmiVramBurst            ; C8C7
    INC $68                     ; C8CA
    LDA $68                     ; C8CC
    CMP #$1E                    ; C8CE
    BNE LC8D4                   ; C8D0
    LDA #$00                    ; C8D2
LC8D4:
    STA $68                     ; C8D4
    AND #$01                    ; C8D6
    BNE LC8E8                   ; C8D8
    INC $64                     ; C8DA
    LDA $64                     ; C8DC
    CMP #$10                    ; C8DE
    BCC LC8E8                   ; C8E0
    LDA #$00                    ; C8E2
    STA $64                     ; C8E4
    INC $60                     ; C8E6
LC8E8:
    PLA                         ; C8E8
    SEC                         ; C8E9
    SBC #$01                    ; C8EA
    BNE LC8B4                   ; C8EC
    RTS                         ; C8EE
DrawMapScreen:
    LDA $5F                     ; C8EF
    STA $61                     ; C8F1
    LDA $63                     ; C8F3
    STA $65                     ; C8F5
    LDA $67                     ; C8F7
    STA $69                     ; C8F9
    LDA #$20                    ; C8FB
LC8FD:
    PHA                         ; C8FD
    LDA $5E                     ; C8FE
    STA $60                     ; C900
    LDA $62                     ; C902
    STA $64                     ; C904
    LDA $66                     ; C906
    STA $68                     ; C908
    JSR BuildMapColumn          ; C90A
    JSR WaitVBlankStart         ; C90D
    JSR UploadMapColumn         ; C910
    JSR FlushVramQueue          ; C913
    INC $69                     ; C916
    LDA $69                     ; C918
    AND #$3F                    ; C91A
    STA $69                     ; C91C
    AND #$01                    ; C91E
    BNE LC930                   ; C920
    INC $65                     ; C922
    LDA $65                     ; C924
    CMP #$10                    ; C926
    BCC LC930                   ; C928
    LDA #$00                    ; C92A
    STA $65                     ; C92C
    INC $61                     ; C92E
LC930:
    PLA                         ; C930
    SEC                         ; C931
    SBC #$01                    ; C932
    BNE LC8FD                   ; C934
    RTS                         ; C936
BuildMapRow:
    JSR MapRowOffset            ; C937
    LDA #$10                    ; C93A
    STA $10                     ; C93C
LC93E:
    JSR MapScreenIndex          ; C93E
    JSR MapMetatileOffset       ; C941
    JSR GetMapMetatile          ; C944
    LDA $69                     ; C947
    AND #$1F                    ; C949
    TAX                         ; C94B
    LDA ($04),Y                 ; C94C
    STA $0100,X                 ; C94E
    INY                         ; C951
    INX                         ; C952
    LDA ($04),Y                 ; C953
    STA $0100,X                 ; C955
    JSR SetMetatileAttribute    ; C958
    INC $69                     ; C95B
    INC $69                     ; C95D
    LDA $69                     ; C95F
    AND #$1F                    ; C961
    STA $69                     ; C963
    AND #$01                    ; C965
    BNE LC977                   ; C967
    INC $65                     ; C969
    LDA $65                     ; C96B
    CMP #$10                    ; C96D
    BCC LC977                   ; C96F
    LDA #$00                    ; C971
    STA $65                     ; C973
    INC $61                     ; C975
LC977:
    DEC $10                     ; C977
    BNE LC93E                   ; C979
    LDA $87                     ; C97B
    ORA #$10                    ; C97D
    STA $87                     ; C97F
    LDA $68                     ; C981
    STA $88                     ; C983
    LDA #$00                    ; C985
    STA $89                     ; C987
    ASL $88                     ; C989
    ROL $89                     ; C98B
    ASL $88                     ; C98D
    ROL $89                     ; C98F
    ASL $88                     ; C991
    ROL $89                     ; C993
    ASL $88                     ; C995
    ROL $89                     ; C997
    ASL $88                     ; C999
    ROL $89                     ; C99B
    LDA $89                     ; C99D
    CLC                         ; C99F
    ADC #$20                    ; C9A0
    STA $89                     ; C9A2
    LDA #$23                    ; C9A4
    STA $01                     ; C9A6
    LDA $69                     ; C9A8
    LSR A                       ; C9AA
    LSR A                       ; C9AB
    CLC                         ; C9AC
    ADC #$C0                    ; C9AD
    STA $00                     ; C9AF
    LDA $68                     ; C9B1
    AND #$1C                    ; C9B3
    ASL A                       ; C9B5
    CLC                         ; C9B6
    ADC $00                     ; C9B7
    STA $00                     ; C9B9
    LDA #$08                    ; C9BB
    STA $0F                     ; C9BD
    LDA $00                     ; C9BF
    AND #$3F                    ; C9C1
    TAY                         ; C9C3
    LDX VramQueueWrite          ; C9C4
LC9C6:
    LDA $01                     ; C9C6
    STA VramQueue,X             ; C9C8
    INX                         ; C9CB
    LDA $00                     ; C9CC
    STA VramQueue,X             ; C9CE
    INX                         ; C9D1
    LDA #$00                    ; C9D2
    STA VramQueue,X             ; C9D4
    INX                         ; C9D7
    LDA $0140,Y                 ; C9D8
    STA VramQueue,X             ; C9DB
    INX                         ; C9DE
    LDA $00                     ; C9DF
    CLC                         ; C9E1
    ADC #$01                    ; C9E2
    STA $00                     ; C9E4
    TYA                         ; C9E6
    CLC                         ; C9E7
    ADC #$01                    ; C9E8
    TAY                         ; C9EA
    DEC $0F                     ; C9EB
    BNE LC9C6                   ; C9ED
    STX VramQueueWrite          ; C9EF
    RTS                         ; C9F1
BuildMapColumn:
    JSR MapRowOffset            ; C9F2
    LDA #$0F                    ; C9F5
    STA $10                     ; C9F7
LC9F9:
    JSR MapScreenIndex          ; C9F9
    JSR MapMetatileOffset       ; C9FC
    JSR GetMapMetatile          ; C9FF
    LDA $68                     ; CA02
    AND #$1F                    ; CA04
    TAX                         ; CA06
    LDA ($04),Y                 ; CA07
    STA $0120,X                 ; CA09
    INY                         ; CA0C
    INY                         ; CA0D
    INX                         ; CA0E
    LDA ($04),Y                 ; CA0F
    STA $0120,X                 ; CA11
    JSR SetMetatileAttribute_2  ; CA14
    INC $68                     ; CA17
    INC $68                     ; CA19
    LDA $68                     ; CA1B
    CMP #$1E                    ; CA1D
    BNE LCA23                   ; CA1F
    LDA #$00                    ; CA21
LCA23:
    STA $68                     ; CA23
    AND #$01                    ; CA25
    BNE LCA37                   ; CA27
    INC $64                     ; CA29
    LDA $64                     ; CA2B
    CMP #$10                    ; CA2D
    BCC LCA37                   ; CA2F
    LDA #$00                    ; CA31
    STA $64                     ; CA33
    INC $60                     ; CA35
LCA37:
    DEC $10                     ; CA37
    BNE LC9F9                   ; CA39
    LDA $87                     ; CA3B
    ORA #$20                    ; CA3D
    STA $87                     ; CA3F
    LDA $69                     ; CA41
    STA $8A                     ; CA43
    LDA #$20                    ; CA45
    STA $8B                     ; CA47
    LDA #$23                    ; CA49
    STA $01                     ; CA4B
    LDA $69                     ; CA4D
    LSR A                       ; CA4F
    LSR A                       ; CA50
    CLC                         ; CA51
    ADC #$C0                    ; CA52
    STA $00                     ; CA54
    LDA #$08                    ; CA56
    STA $0F                     ; CA58
    LDA $69                     ; CA5A
    LSR A                       ; CA5C
    LSR A                       ; CA5D
    TAY                         ; CA5E
    LDX VramQueueWrite          ; CA5F
LCA61:
    LDA $01                     ; CA61
    STA VramQueue,X             ; CA63
    INX                         ; CA66
    LDA $00                     ; CA67
    STA VramQueue,X             ; CA69
    INX                         ; CA6C
    LDA #$00                    ; CA6D
    STA VramQueue,X             ; CA6F
    INX                         ; CA72
    LDA $0140,Y                 ; CA73
    STA VramQueue,X             ; CA76
    INX                         ; CA79
    LDA $00                     ; CA7A
    CLC                         ; CA7C
    ADC #$08                    ; CA7D
    STA $00                     ; CA7F
    TYA                         ; CA81
    CLC                         ; CA82
    ADC #$08                    ; CA83
    TAY                         ; CA85
    DEC $0F                     ; CA86
    BNE LCA61                   ; CA88
    STX VramQueueWrite          ; CA8A
    RTS                         ; CA8C
MapRowOffset:
    LDA $60                     ; CA8D
    STA $00                     ; CA8F
    LDA $6F                     ; CA91
    ASL A                       ; CA93
    STA $01                     ; CA94
    JSR Multiply8x8             ; CA96
    LDA $60                     ; CA99
    STA $03                     ; CA9B
    RTS                         ; CA9D
MapScreenIndex:
    LDA $02                     ; CA9E
    STA $17                     ; CAA0
    LDA $60                     ; CAA2
    CMP $03                     ; CAA4
    BEQ MapScreenIndexAddX      ; CAA6
    BCC LCAB8                   ; CAA8
    LDA $17                     ; CAAA
    CLC                         ; CAAC
    ADC $6F                     ; CAAD
    CLC                         ; CAAF
    ADC $6F                     ; CAB0
    STA $17                     ; CAB2
    JSR MapScreenIndexAddX      ; CAB4
    RTS                         ; CAB7
LCAB8:
    LDA $17                     ; CAB8
    SEC                         ; CABA
    SBC $6F                     ; CABB
    SEC                         ; CABD
    SBC $6F                     ; CABE
    STA $17                     ; CAC0
    JSR MapScreenIndexAddX      ; CAC2
    RTS                         ; CAC5
MapScreenIndexAddX:
    LDA $61                     ; CAC6
    ASL A                       ; CAC8
    CLC                         ; CAC9
    ADC $17                     ; CACA
    STA $17                     ; CACC
    RTS                         ; CACE
MapMetatileOffset:
    LDA $64                     ; CACF
    ASL A                       ; CAD1
    ASL A                       ; CAD2
    ASL A                       ; CAD3
    ASL A                       ; CAD4
    CLC                         ; CAD5
    ADC $65                     ; CAD6
    STA $16                     ; CAD8
    RTS                         ; CADA
GetMapMetatile:
    LDA $17                     ; CADB
    TAY                         ; CADD
    LDA ($72),Y                 ; CADE
    STA $04                     ; CAE0
    INY                         ; CAE2
    LDA ($72),Y                 ; CAE3
    STA $05                     ; CAE5
    LDY $16                     ; CAE7
    LDA ($04),Y                 ; CAE9
    STA $04                     ; CAEB
    STA $00                     ; CAED
    LDA #$00                    ; CAEF
    STA $05                     ; CAF1
    STA $01                     ; CAF3
    ASL $04                     ; CAF5
    ROL $05                     ; CAF7
    ASL $04                     ; CAF9
    ROL $05                     ; CAFB
    LDA $04                     ; CAFD
    CLC                         ; CAFF
    ADC $00                     ; CB00
    STA $04                     ; CB02
    LDA $05                     ; CB04
    ADC $01                     ; CB06
    STA $05                     ; CB08
    LDA $04                     ; CB0A
    CLC                         ; CB0C
    ADC $74                     ; CB0D
    STA $04                     ; CB0F
    LDA $05                     ; CB11
    ADC $75                     ; CB13
    STA $05                     ; CB15
    LDA $68                     ; CB17
    AND #$01                    ; CB19
    ASL A                       ; CB1B
    TAY                         ; CB1C
    LDA $69                     ; CB1D
    AND #$01                    ; CB1F
    BEQ LCB24                   ; CB21
    INY                         ; CB23
LCB24:
    RTS                         ; CB24
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5,$68,$29,$01,$0A
    .byte $A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8,$B1,$04,$48,$A5
    .byte $68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$69
    .byte $85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00,$91,$04,$68,$A0
    .byte $01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05
    .byte $A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 is $80: maps the map bank $81, runs the map scroller steps (ApplyMapScroll ...) and adds the speeds $7E/$7F to the camera $8C-$8F
    LDA $87                     ; CC0E
    CMP #$00                    ; CC10
    BEQ LCC70                   ; CC12
    CMP #$FF                    ; CC14
    BEQ LCC70                   ; CC16
    CMP #$80                    ; CC18
    BNE LCC70                   ; CC1A
    LDA $81                     ; CC1C
    STA Addr8000Bank            ; CC1E
    JSR MapRom8000              ; CC20
    JSR UpdateScreenScrollFlags ; CC23
    JSR LCE97                   ; CC26
    JSR LCF34                   ; CC29
    JSR ApplyMapScroll          ; CC2C
    JSR DrawMapEdgeRight        ; CC2F
    JSR DrawMapEdgeLeft         ; CC32
    JSR DrawMapEdgeBottom       ; CC35
    JSR DrawMapEdgeTop          ; CC38
    JSR MoveMapCamera           ; CC3B
    LDA #$00                    ; CC3E
    STA $01                     ; CC40
    LDA $7E                     ; CC42
    BPL LCC4A                   ; CC44
    LDA #$FF                    ; CC46
    STA $01                     ; CC48
LCC4A:
    LDA $8C                     ; CC4A
    CLC                         ; CC4C
    ADC $7E                     ; CC4D
    STA $8C                     ; CC4F
    LDA $8D                     ; CC51
    ADC $01                     ; CC53
    STA $8D                     ; CC55
    LDA #$00                    ; CC57
    STA $01                     ; CC59
    LDA $7F                     ; CC5B
    BPL LCC63                   ; CC5D
    LDA #$FF                    ; CC5F
    STA $01                     ; CC61
LCC63:
    LDA $8E                     ; CC63
    CLC                         ; CC65
    ADC $7F                     ; CC66
    STA $8E                     ; CC68
    LDA $8F                     ; CC6A
    ADC $01                     ; CC6C
    STA $8F                     ; CC6E
LCC70:
    RTS                         ; CC70
ApplyMapScroll:
    LDA $80                     ; CC71
    AND #$01                    ; CC73
    BEQ LCC91                   ; CC75
    LDA $7F                     ; CC77
    CMP #$80                    ; CC79
    BCS LCC91                   ; CC7B
    LDA ScrollX                 ; CC7D
    CLC                         ; CC7F
    ADC $7F                     ; CC80
    STA ScrollX                 ; CC82
    LSR A                       ; CC84
    LSR A                       ; CC85
    LSR A                       ; CC86
    CMP $67                     ; CC87
    BEQ LCC91                   ; CC89
    LDA $87                     ; CC8B
    ORA #$01                    ; CC8D
    STA $87                     ; CC8F
LCC91:
    LDA $80                     ; CC91
    AND #$02                    ; CC93
    BEQ LCCB1                   ; CC95
    LDA $7F                     ; CC97
    CMP #$80                    ; CC99
    BCC LCCB1                   ; CC9B
    LDA ScrollX                 ; CC9D
    CLC                         ; CC9F
    ADC $7F                     ; CCA0
    STA ScrollX                 ; CCA2
    LSR A                       ; CCA4
    LSR A                       ; CCA5
    LSR A                       ; CCA6
    CMP $67                     ; CCA7
    BEQ LCCB1                   ; CCA9
    LDA $87                     ; CCAB
    ORA #$02                    ; CCAD
    STA $87                     ; CCAF
LCCB1:
    LDA $80                     ; CCB1
    AND #$04                    ; CCB3
    BEQ LCCD7                   ; CCB5
    LDA $7E                     ; CCB7
    CMP #$80                    ; CCB9
    BCS LCCD7                   ; CCBB
    LDA ScrollY                 ; CCBD
    CLC                         ; CCBF
    ADC $7E                     ; CCC0
    CMP #$F0                    ; CCC2
    BCC LCCC8                   ; CCC4
    LDA #$00                    ; CCC6
LCCC8:
    STA ScrollY                 ; CCC8
    LSR A                       ; CCCA
    LSR A                       ; CCCB
    LSR A                       ; CCCC
    CMP $66                     ; CCCD
    BEQ LCCD7                   ; CCCF
    LDA $87                     ; CCD1
    ORA #$04                    ; CCD3
    STA $87                     ; CCD5
LCCD7:
    LDA $80                     ; CCD7
    AND #$08                    ; CCD9
    BEQ LCCFC                   ; CCDB
    LDA $7E                     ; CCDD
    CMP #$80                    ; CCDF
    BCC LCCFC                   ; CCE1
    LDA ScrollY                 ; CCE3
    CLC                         ; CCE5
    ADC $7E                     ; CCE6
    BCS LCCED                   ; CCE8
    SEC                         ; CCEA
    SBC #$10                    ; CCEB
LCCED:
    STA ScrollY                 ; CCED
    LSR A                       ; CCEF
    LSR A                       ; CCF0
    LSR A                       ; CCF1
    CMP $66                     ; CCF2
    BEQ LCCFC                   ; CCF4
    LDA $87                     ; CCF6
    ORA #$08                    ; CCF8
    STA $87                     ; CCFA
LCCFC:
    RTS                         ; CCFC
MoveMapCamera:
    LDA $87                     ; CCFD
    AND #$01                    ; CCFF
    BEQ LCD2E                   ; CD01
    INC $67                     ; CD03
    LDA $67                     ; CD05
    AND #$1F                    ; CD07
    STA $67                     ; CD09
    AND #$01                    ; CD0B
    BNE LCD2E                   ; CD0D
    INC $63                     ; CD0F
    LDA $63                     ; CD11
    CMP #$10                    ; CD13
    BCC LCD2E                   ; CD15
    LDA #$00                    ; CD17
    STA $63                     ; CD19
    INC $5F                     ; CD1B
    LDA $0500                   ; CD1D
    AND #$40                    ; CD20
    BEQ LCD2E                   ; CD22
    LDA $5F                     ; CD24
    CMP $6F                     ; CD26
    BNE LCD2E                   ; CD28
    LDA #$00                    ; CD2A
    STA $5F                     ; CD2C
LCD2E:
    LDA $87                     ; CD2E
    AND #$02                    ; CD30
    BEQ LCD62                   ; CD32
    DEC $67                     ; CD34
    LDA $67                     ; CD36
    AND #$1F                    ; CD38
    STA $67                     ; CD3A
    AND #$01                    ; CD3C
    BEQ LCD62                   ; CD3E
    DEC $63                     ; CD40
    LDA $63                     ; CD42
    CMP #$FF                    ; CD44
    BCC LCD62                   ; CD46
    LDA #$0F                    ; CD48
    STA $63                     ; CD4A
    DEC $5F                     ; CD4C
    LDA $0500                   ; CD4E
    AND #$40                    ; CD51
    BEQ LCD62                   ; CD53
    LDA $5F                     ; CD55
    CMP #$FF                    ; CD57
    BNE LCD62                   ; CD59
    LDA $6F                     ; CD5B
    SEC                         ; CD5D
    SBC #$01                    ; CD5E
    STA $5F                     ; CD60
LCD62:
    LDA $87                     ; CD62
    AND #$04                    ; CD64
    BEQ LCD97                   ; CD66
    INC $66                     ; CD68
    LDA $66                     ; CD6A
    CMP #$1E                    ; CD6C
    BNE LCD72                   ; CD6E
    LDA #$00                    ; CD70
LCD72:
    STA $66                     ; CD72
    AND #$01                    ; CD74
    BNE LCD97                   ; CD76
    INC $62                     ; CD78
    LDA $62                     ; CD7A
    CMP #$10                    ; CD7C
    BCC LCD97                   ; CD7E
    LDA #$00                    ; CD80
    STA $62                     ; CD82
    INC $5E                     ; CD84
    LDA $0500                   ; CD86
    AND #$80                    ; CD89
    BEQ LCD97                   ; CD8B
    LDA $5E                     ; CD8D
    CMP $6E                     ; CD8F
    BNE LCD97                   ; CD91
    LDA #$00                    ; CD93
    STA $5E                     ; CD95
LCD97:
    LDA $87                     ; CD97
    AND #$08                    ; CD99
    BEQ LCDCF                   ; CD9B
    DEC $66                     ; CD9D
    LDA $66                     ; CD9F
    CMP #$FF                    ; CDA1
    BNE LCDA7                   ; CDA3
    LDA #$1D                    ; CDA5
LCDA7:
    STA $66                     ; CDA7
    AND #$01                    ; CDA9
    BEQ LCDCF                   ; CDAB
    DEC $62                     ; CDAD
    LDA $62                     ; CDAF
    CMP #$FF                    ; CDB1
    BCC LCDCF                   ; CDB3
    LDA #$0F                    ; CDB5
    STA $62                     ; CDB7
    DEC $5E                     ; CDB9
    LDA $0500                   ; CDBB
    AND #$80                    ; CDBE
    BEQ LCDCF                   ; CDC0
    LDA $5E                     ; CDC2
    CMP #$FF                    ; CDC4
    BNE LCDCF                   ; CDC6
    LDA $6E                     ; CDC8
    SEC                         ; CDCA
    SBC #$01                    ; CDCB
    STA $5E                     ; CDCD
LCDCF:
    RTS                         ; CDCF
DrawMapEdgeRight:
    LDA $87                     ; CDD0
    AND #$01                    ; CDD2
    BEQ LCE0E                   ; CDD4
    LDA $5E                     ; CDD6
    STA $60                     ; CDD8
    LDA $5F                     ; CDDA
    STA $61                     ; CDDC
    LDA $62                     ; CDDE
    STA $64                     ; CDE0
    LDA $63                     ; CDE2
    CLC                         ; CDE4
    ADC #$10                    ; CDE5
    CMP #$10                    ; CDE7
    BCC LCDFC                   ; CDE9
    INC $61                     ; CDEB
    PHA                         ; CDED
    LDA $61                     ; CDEE
    CMP $6F                     ; CDF0
    BNE LCDF8                   ; CDF2
    LDA #$00                    ; CDF4
    STA $61                     ; CDF6
LCDF8:
    PLA                         ; CDF8
    SEC                         ; CDF9
    SBC #$10                    ; CDFA
LCDFC:
    STA $65                     ; CDFC
    LDA $66                     ; CDFE
    STA $68                     ; CE00
    LDA $67                     ; CE02
    CLC                         ; CE04
    ADC #$20                    ; CE05
    AND #$1F                    ; CE07
    STA $69                     ; CE09
    JSR BuildMapColumn          ; CE0B
LCE0E:
    RTS                         ; CE0E
DrawMapEdgeLeft:
    LDA $87                     ; CE0F
    AND #$02                    ; CE11
    BEQ LCE30                   ; CE13
    LDA $5E                     ; CE15
    STA $60                     ; CE17
    LDA $5F                     ; CE19
    STA $61                     ; CE1B
    LDA $62                     ; CE1D
    STA $64                     ; CE1F
    LDA $63                     ; CE21
    STA $65                     ; CE23
    LDA $66                     ; CE25
    STA $68                     ; CE27
    LDA $67                     ; CE29
    STA $69                     ; CE2B
    JSR BuildMapColumn          ; CE2D
LCE30:
    RTS                         ; CE30
DrawMapEdgeBottom:
    LDA $87                     ; CE31
    AND #$04                    ; CE33
    BEQ LCE74                   ; CE35
    LDA $5E                     ; CE37
    STA $60                     ; CE39
    LDA $5F                     ; CE3B
    STA $61                     ; CE3D
    LDA $62                     ; CE3F
    CLC                         ; CE41
    ADC #$0F                    ; CE42
    CMP #$10                    ; CE44
    BCC LCE59                   ; CE46
    INC $60                     ; CE48
    PHA                         ; CE4A
    LDA $60                     ; CE4B
    CMP $6E                     ; CE4D
    BNE LCE55                   ; CE4F
    LDA #$00                    ; CE51
    STA $60                     ; CE53
LCE55:
    PLA                         ; CE55
    SEC                         ; CE56
    SBC #$10                    ; CE57
LCE59:
    STA $64                     ; CE59
    LDA $63                     ; CE5B
    STA $65                     ; CE5D
    LDA $66                     ; CE5F
    CLC                         ; CE61
    ADC #$1E                    ; CE62
    CMP #$1E                    ; CE64
    BCC LCE6B                   ; CE66
    SEC                         ; CE68
    SBC #$1E                    ; CE69
LCE6B:
    STA $68                     ; CE6B
    LDA $67                     ; CE6D
    STA $69                     ; CE6F
    JSR BuildMapRow             ; CE71
LCE74:
    RTS                         ; CE74
DrawMapEdgeTop:
    LDA $87                     ; CE75
    AND #$08                    ; CE77
    BEQ LCE96                   ; CE79
    LDA $5E                     ; CE7B
    STA $60                     ; CE7D
    LDA $5F                     ; CE7F
    STA $61                     ; CE81
    LDA $62                     ; CE83
    STA $64                     ; CE85
    LDA $63                     ; CE87
    STA $65                     ; CE89
    LDA $66                     ; CE8B
    STA $68                     ; CE8D
    LDA $67                     ; CE8F
    STA $69                     ; CE91
    JSR BuildMapRow             ; CE93
LCE96:
    RTS                         ; CE96
LCE97:
    LDA $0500                   ; CE97
    AND #$40                    ; CE9A
    BNE LCEDB                   ; CE9C
    LDA $7F                     ; CE9E
    CMP #$80                    ; CEA0
    BCS LCEBD                   ; CEA2
    LDA #$10                    ; CEA4
    STA $0F                     ; CEA6
    JSR CheckMapRightEdge       ; CEA8
    BCC LCEBD                   ; CEAB
    LDA ScrollX                 ; CEAD
    AND #$0F                    ; CEAF
    BEQ LCEB9                   ; CEB1
    LDA $80                     ; CEB3
    AND #$01                    ; CEB5
    BNE LCEBD                   ; CEB7
LCEB9:
    LDA #$00                    ; CEB9
    STA $7F                     ; CEBB
LCEBD:
    LDA $7F                     ; CEBD
    CMP #$80                    ; CEBF
    BCC LCEDB                   ; CEC1
    LDA $5F                     ; CEC3
    BNE LCEDB                   ; CEC5
    LDA $63                     ; CEC7
    BNE LCEDB                   ; CEC9
    LDA ScrollX                 ; CECB
    AND #$0F                    ; CECD
    BEQ LCED7                   ; CECF
    LDA $80                     ; CED1
    AND #$02                    ; CED3
    BNE LCEDB                   ; CED5
LCED7:
    LDA #$00                    ; CED7
    STA $7F                     ; CED9
LCEDB:
    LDA $0500                   ; CEDB
    AND #$80                    ; CEDE
    BNE LCF1F                   ; CEE0
    LDA $7E                     ; CEE2
    CMP #$80                    ; CEE4
    BCS LCF01                   ; CEE6
    LDA #$0F                    ; CEE8
    STA $0F                     ; CEEA
    JSR CheckMapBottomEdge      ; CEEC
    BCC LCF01                   ; CEEF
    LDA ScrollY                 ; CEF1
    AND #$0F                    ; CEF3
    BEQ LCEFD                   ; CEF5
    LDA $80                     ; CEF7
    AND #$04                    ; CEF9
    BNE LCF01                   ; CEFB
LCEFD:
    LDA #$00                    ; CEFD
    STA $7E                     ; CEFF
LCF01:
    LDA $7E                     ; CF01
    CMP #$80                    ; CF03
    BCC LCF1F                   ; CF05
    LDA $5E                     ; CF07
    BNE LCF1F                   ; CF09
    LDA $62                     ; CF0B
    BNE LCF1F                   ; CF0D
    LDA ScrollY                 ; CF0F
    AND #$0F                    ; CF11
    BEQ LCF1B                   ; CF13
    LDA $80                     ; CF15
    AND #$08                    ; CF17
    BNE LCF1F                   ; CF19
LCF1B:
    LDA #$00                    ; CF1B
    STA $7E                     ; CF1D
LCF1F:
    RTS                         ; CF1F
GetMapScreenInfo:
    LDA $60                     ; CF20
    STA $00                     ; CF22
    LDA $6F                     ; CF24
    STA $01                     ; CF26
    JSR Multiply8x8             ; CF28
    LDA $02                     ; CF2B
    CLC                         ; CF2D
    ADC $61                     ; CF2E
    TAY                         ; CF30
    LDA ($7A),Y                 ; CF31
    RTS                         ; CF33
LCF34:
    LDA $0500                   ; CF34
    AND #$40                    ; CF37
    BNE LCFAA                   ; CF39
    LDA $7F                     ; CF3B
    CMP #$80                    ; CF3D
    BCS LCF74                   ; CF3F
    LDA $69                     ; CF41
    AND #$01                    ; CF43
    BEQ LCF74                   ; CF45
    LDA ScrollX                 ; CF47
    CLC                         ; CF49
    ADC $7F                     ; CF4A
    LSR A                       ; CF4C
    LSR A                       ; CF4D
    LSR A                       ; CF4E
    CMP $69                     ; CF4F
    BEQ LCF74                   ; CF51
    LDA #$11                    ; CF53
    STA $0F                     ; CF55
    JSR CheckMapRightEdge       ; CF57
    BCS LCF6B                   ; CF5A
    LDA $65                     ; CF5C
    CMP #$0F                    ; CF5E
    BCC LCF74                   ; CF60
    INC $61                     ; CF62
    JSR GetMapScreenInfo        ; CF64
    AND #$01                    ; CF67
    BNE LCF74                   ; CF69
LCF6B:
    LDA #$08                    ; CF6B
    SEC                         ; CF6D
    SBC ScrollX                 ; CF6E
    AND #$07                    ; CF70
    STA $7F                     ; CF72
LCF74:
    LDA $7F                     ; CF74
    CMP #$80                    ; CF76
    BCC LCFAA                   ; CF78
    LDA $69                     ; CF7A
    AND #$01                    ; CF7C
    BNE LCFAA                   ; CF7E
    LDA ScrollX                 ; CF80
    CLC                         ; CF82
    ADC $7F                     ; CF83
    LSR A                       ; CF85
    LSR A                       ; CF86
    LSR A                       ; CF87
    CMP $69                     ; CF88
    BEQ LCFAA                   ; CF8A
    LDA $61                     ; CF8C
    ORA $65                     ; CF8E
    BEQ LCF9F                   ; CF90
    LDA $65                     ; CF92
    BNE LCFAA                   ; CF94
    DEC $61                     ; CF96
    JSR GetMapScreenInfo        ; CF98
    AND #$02                    ; CF9B
    BNE LCFAA                   ; CF9D
LCF9F:
    LDA ScrollX                 ; CF9F
    AND #$07                    ; CFA1
    EOR #$FF                    ; CFA3
    CLC                         ; CFA5
    ADC #$01                    ; CFA6
    STA $7F                     ; CFA8
LCFAA:
    LDA $0500                   ; CFAA
    AND #$80                    ; CFAD
    BNE LD020                   ; CFAF
    LDA $7E                     ; CFB1
    CMP #$80                    ; CFB3
    BCS LCFEA                   ; CFB5
    LDA $68                     ; CFB7
    AND #$01                    ; CFB9
    BEQ LCFEA                   ; CFBB
    LDA ScrollY                 ; CFBD
    CLC                         ; CFBF
    ADC $7E                     ; CFC0
    LSR A                       ; CFC2
    LSR A                       ; CFC3
    LSR A                       ; CFC4
    CMP $68                     ; CFC5
    BEQ LCFEA                   ; CFC7
    LDA #$10                    ; CFC9
    STA $0F                     ; CFCB
    JSR CheckMapBottomEdge      ; CFCD
    BCS LCFE1                   ; CFD0
    LDA $64                     ; CFD2
    CMP #$0E                    ; CFD4
    BCC LCFEA                   ; CFD6
    INC $60                     ; CFD8
    JSR GetMapScreenInfo        ; CFDA
    AND #$04                    ; CFDD
    BNE LCFEA                   ; CFDF
LCFE1:
    LDA #$08                    ; CFE1
    SEC                         ; CFE3
    SBC ScrollY                 ; CFE4
    AND #$07                    ; CFE6
    STA $7E                     ; CFE8
LCFEA:
    LDA $7E                     ; CFEA
    CMP #$80                    ; CFEC
    BCC LD020                   ; CFEE
    LDA $68                     ; CFF0
    AND #$01                    ; CFF2
    BNE LD020                   ; CFF4
    LDA ScrollY                 ; CFF6
    CLC                         ; CFF8
    ADC $7E                     ; CFF9
    LSR A                       ; CFFB
    LSR A                       ; CFFC
    LSR A                       ; CFFD
    CMP $68                     ; CFFE
    BEQ LD020                   ; D000
    LDA $60                     ; D002
    ORA $64                     ; D004
    BEQ LD015                   ; D006
    LDA $64                     ; D008
    BNE LD020                   ; D00A
    DEC $60                     ; D00C
    JSR GetMapScreenInfo        ; D00E
    AND #$08                    ; D011
    BNE LD020                   ; D013
LD015:
    LDA ScrollY                 ; D015
    AND #$07                    ; D017
    EOR #$FF                    ; D019
    CLC                         ; D01B
    ADC #$01                    ; D01C
    STA $7E                     ; D01E
LD020:
    RTS                         ; D020
UpdateScreenScrollFlags:
    LDA $5E                     ; D021
    STA $60                     ; D023
    LDA $5F                     ; D025
    STA $61                     ; D027
    LDA $62                     ; D029
    STA $64                     ; D02B
    LDA $63                     ; D02D
    STA $65                     ; D02F
    LDA $66                     ; D031
    STA $68                     ; D033
    LDA $67                     ; D035
    STA $69                     ; D037
    LDA $80                     ; D039
    AND #$50                    ; D03B
    BNE LD07D                   ; D03D
    LDA $64                     ; D03F
    BNE LD05E                   ; D041
    LDA $68                     ; D043
    AND #$01                    ; D045
    BNE LD05E                   ; D047
    LDA ScrollY                 ; D049
    AND #$07                    ; D04B
    BNE LD05E                   ; D04D
    LDA $80                     ; D04F
    AND #$03                    ; D051
    STA $80                     ; D053
    JSR GetMapScreenInfo        ; D055
    AND #$0C                    ; D058
    ORA $80                     ; D05A
    STA $80                     ; D05C
LD05E:
    LDA $65                     ; D05E
    BNE LD07D                   ; D060
    LDA $69                     ; D062
    AND #$01                    ; D064
    BNE LD07D                   ; D066
    LDA ScrollX                 ; D068
    AND #$07                    ; D06A
    BNE LD07D                   ; D06C
    LDA $80                     ; D06E
    AND #$0C                    ; D070
    STA $80                     ; D072
    JSR GetMapScreenInfo        ; D074
    AND #$03                    ; D077
    ORA $80                     ; D079
    STA $80                     ; D07B
LD07D:
    RTS                         ; D07D
CheckMapRightEdge:
    LDA $5F                     ; D07E
    STA $00                     ; D080
    LDA #$00                    ; D082
    STA $01                     ; D084
    ASL $00                     ; D086
    ROL $01                     ; D088
    ASL $00                     ; D08A
    ROL $01                     ; D08C
    ASL $00                     ; D08E
    ROL $01                     ; D090
    ASL $00                     ; D092
    ROL $01                     ; D094
    LDA $00                     ; D096
    CLC                         ; D098
    ADC $63                     ; D099
    STA $00                     ; D09B
    LDA $01                     ; D09D
    ADC #$00                    ; D09F
    STA $01                     ; D0A1
    LDA $00                     ; D0A3
    CLC                         ; D0A5
    ADC $0F                     ; D0A6
    STA $00                     ; D0A8
    LDA $01                     ; D0AA
    ADC #$00                    ; D0AC
    STA $01                     ; D0AE
    LDA $00                     ; D0B0
    SEC                         ; D0B2
    SBC $90                     ; D0B3
    LDA $01                     ; D0B5
    SBC $91                     ; D0B7
    RTS                         ; D0B9
CheckMapBottomEdge:
    LDA $5E                     ; D0BA
    STA $00                     ; D0BC
    LDA #$00                    ; D0BE
    STA $01                     ; D0C0
    ASL $00                     ; D0C2
    ROL $01                     ; D0C4
    ASL $00                     ; D0C6
    ROL $01                     ; D0C8
    ASL $00                     ; D0CA
    ROL $01                     ; D0CC
    ASL $00                     ; D0CE
    ROL $01                     ; D0D0
    LDA $00                     ; D0D2
    CLC                         ; D0D4
    ADC $62                     ; D0D5
    STA $00                     ; D0D7
    LDA $01                     ; D0D9
    ADC #$00                    ; D0DB
    STA $01                     ; D0DD
    LDA $00                     ; D0DF
    CLC                         ; D0E1
    ADC $0F                     ; D0E2
    STA $00                     ; D0E4
    LDA $01                     ; D0E6
    ADC #$00                    ; D0E8
    STA $01                     ; D0EA
    LDA $00                     ; D0EC
    SEC                         ; D0EE
    SBC $70                     ; D0EF
    LDA $01                     ; D0F1
    SBC $71                     ; D0F3
    RTS                         ; D0F5
SetMetatileAttribute:
    LDA $68                     ; D0F6
    AND #$1C                    ; D0F8
    ASL A                       ; D0FA
    ASL A                       ; D0FB
    ASL A                       ; D0FC
    ORA $69                     ; D0FD
    LSR A                       ; D0FF
    LSR A                       ; D100
    TAX                         ; D101
    LDA $69                     ; D102
    AND #$02                    ; D104
    LSR A                       ; D106
    LSR A                       ; D107
    PHP                         ; D108
    LDA $68                     ; D109
    AND #$02                    ; D10B
    LSR A                       ; D10D
    PLP                         ; D10E
    ROL A                       ; D10F
    ASL A                       ; D110
    ASL A                       ; D111
    LDY #$04                    ; D112
    CLC                         ; D114
    ADC ($04),Y                 ; D115
    TAY                         ; D117
    LDA $0140,X                 ; D118
    AND LD164,Y                 ; D11B
    ORA LD154,Y                 ; D11E
    STA $0140,X                 ; D121
    RTS                         ; D124
SetMetatileAttribute_2:
    LDA $68                     ; D125
    AND #$1C                    ; D127
    ASL A                       ; D129
    ASL A                       ; D12A
    ASL A                       ; D12B
    ORA $69                     ; D12C
    LSR A                       ; D12E
    LSR A                       ; D12F
    TAX                         ; D130
    LDA $69                     ; D131
    AND #$02                    ; D133
    LSR A                       ; D135
    LSR A                       ; D136
    PHP                         ; D137
    LDA $68                     ; D138
    AND #$02                    ; D13A
    LSR A                       ; D13C
    PLP                         ; D13D
    ROL A                       ; D13E
    ASL A                       ; D13F
    ASL A                       ; D140
    LDY #$04                    ; D141
    CLC                         ; D143
    ADC ($04),Y                 ; D144
    TAY                         ; D146
    LDA $0140,X                 ; D147
    AND LD164,Y                 ; D14A
    ORA LD154,Y                 ; D14D
    STA $0140,X                 ; D150
    RTS                         ; D153
LD154:
; data region $3CD154-$3CD163 (table): attribute ORA mask table, 16 entries, read by ORA $D154,Y at $D11E with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD164:
; data region $3CD164-$3CD173 (table): attribute AND mask table, 16 entries, read by AND $D164,Y at $D11B with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD174:
    RTS                         ; D174
SpawnMapObjects:
; when $87 is $80: walks the 16-byte object records of map $5C (index $0C00), copies each to $0C02-$0C11 and spawns it once the camera $8C/$8E reaches its position
    LDA $87                     ; D175
    CMP #$80                    ; D177
    BNE LD174                   ; D179
    LDA $81                     ; D17B
    STA Addr8000Bank            ; D17D
    JSR MapRom8000              ; D17F
LD182:
    LDA $5C                     ; D182
    ASL A                       ; D184
    TAY                         ; D185
    LDA LC08F,Y                 ; D186
    STA $02                     ; D189
    LDA $C090,Y                 ; D18B
    STA $03                     ; D18E
    BCC LD19C                   ; D190
    LDA LC18F,Y                 ; D192
    STA $02                     ; D195
    LDA $C190,Y                 ; D197
    STA $03                     ; D19A
LD19C:
    LDY #$04                    ; D19C
    LDA ($02),Y                 ; D19E
    STA $04                     ; D1A0
    INY                         ; D1A2
    LDA ($02),Y                 ; D1A3
    STA $05                     ; D1A5
    LDA $0C00                   ; D1A7
    STA $00                     ; D1AA
    LDA #$00                    ; D1AC
    STA $01                     ; D1AE
    ASL $00                     ; D1B0
    ROL $01                     ; D1B2
    ASL $00                     ; D1B4
    ROL $01                     ; D1B6
    ASL $00                     ; D1B8
    ROL $01                     ; D1BA
    ASL $00                     ; D1BC
    ROL $01                     ; D1BE
    LDA $04                     ; D1C0
    CLC                         ; D1C2
    ADC $00                     ; D1C3
    STA $02                     ; D1C5
    LDA $05                     ; D1C7
    ADC $01                     ; D1C9
    STA $03                     ; D1CB
    LDY #$00                    ; D1CD
    LDA ($02),Y                 ; D1CF
    CMP #$FF                    ; D1D1
    BNE LD1D6                   ; D1D3
    RTS                         ; D1D5
LD1D6:
    STA $0C02                   ; D1D6
    INY                         ; D1D9
    LDA ($02),Y                 ; D1DA
    STA $0C03                   ; D1DC
    INY                         ; D1DF
    LDA ($02),Y                 ; D1E0
    STA $0C04                   ; D1E2
    INY                         ; D1E5
    LDA ($02),Y                 ; D1E6
    STA $0C05                   ; D1E8
    INY                         ; D1EB
    LDA ($02),Y                 ; D1EC
    STA $0C06                   ; D1EE
    INY                         ; D1F1
    LDA ($02),Y                 ; D1F2
    STA $0C07                   ; D1F4
    INY                         ; D1F7
    LDA ($02),Y                 ; D1F8
    STA $0C08                   ; D1FA
    INY                         ; D1FD
    LDA ($02),Y                 ; D1FE
    STA $0C09                   ; D200
    INY                         ; D203
    LDA ($02),Y                 ; D204
    STA $0C0A                   ; D206
    INY                         ; D209
    LDA ($02),Y                 ; D20A
    STA $0C0B                   ; D20C
    INY                         ; D20F
    LDA ($02),Y                 ; D210
    STA $0C0C                   ; D212
    INY                         ; D215
    LDA ($02),Y                 ; D216
    STA $0C0D                   ; D218
    INY                         ; D21B
    LDA ($02),Y                 ; D21C
    STA $0C0E                   ; D21E
    INY                         ; D221
    LDA ($02),Y                 ; D222
    STA $0C0F                   ; D224
    INY                         ; D227
    LDA ($02),Y                 ; D228
    STA $0C10                   ; D22A
    INY                         ; D22D
    LDA ($02),Y                 ; D22E
    STA $0C11                   ; D230
    LDA $0C06                   ; D233
    SEC                         ; D236
    SBC $8C                     ; D237
    LDA $0C07                   ; D239
    SBC $8D                     ; D23C
    BNE LD25E                   ; D23E
    LDA $0C08                   ; D240
    SEC                         ; D243
    SBC $8E                     ; D244
    LDA $0C09                   ; D246
    SBC $8F                     ; D249
    BNE LD25E                   ; D24B
    LDA $0C0A                   ; D24D
    AND #$3F                    ; D250
    STA $0C0A                   ; D252
    JSR SpawnMapRecord          ; D255
    INC $0C00                   ; D258
    JMP LD182                   ; D25B
LD25E:
    RTS                         ; D25E
SpawnMapRecord:
; JumpTableA on bits 4-5 of the record's $0C0A to one of the three slot-range spawners below
    LDA $0C0A                   ; D25F
    AND #$30                    ; D262
    LSR A                       ; D264
    LSR A                       ; D265
    LSR A                       ; D266
    LSR A                       ; D267
    JSR JumpTableA              ; D268
    .word SpawnMapRecordSlots1to13; D26B
    .word SpawnMapRecordSlot15  ; D26D
    .word SpawnMapRecordSlot15  ; D26F
    .word SpawnMapRecordSlot14  ; D271
SpawnMapRecordSlots1to13:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlots1to13
    LDA $0C0A                   ; D273
    AND #$0F                    ; D276
    STA $0C0A                   ; D278
    LDA #$02                    ; D27B
    STA $04                     ; D27D
    LDA #$0C                    ; D27F
    STA $05                     ; D281
    JSR EmptyRoutine            ; D283
    JSR SpawnObjectSlots1to13   ; D286
    RTS                         ; D289
SpawnMapRecordSlot15:
; keeps the low 6 bits of $0C0A, record at $0C02, SpawnObjectSlot15
    LDA $0C0A                   ; D28A
    AND #$3F                    ; D28D
    STA $0C0A                   ; D28F
    LDA #$02                    ; D292
    STA $04                     ; D294
    LDA #$0C                    ; D296
    STA $05                     ; D298
    JSR EmptyRoutine            ; D29A
    JSR SpawnObjectSlot15       ; D29D
    RTS                         ; D2A0
SpawnMapRecordSlot14:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlot14
    LDA $0C0A                   ; D2A1
    AND #$0F                    ; D2A4
    STA $0C0A                   ; D2A6
    LDA #$02                    ; D2A9
    STA $04                     ; D2AB
    LDA #$0C                    ; D2AD
    STA $05                     ; D2AF
    JSR EmptyRoutine            ; D2B1
    JSR SpawnObjectSlot14       ; D2B4
    RTS                         ; D2B7
HitCenterOfX:
    JSR HitCenterYOfX           ; D2B8
    JSR HitCenterXOfX           ; D2BB
    RTS                         ; D2BE
HitCenterYOfX:
    LDA $0A80,X                 ; D2BF
    CLC                         ; D2C2
    ADC $0A60,X                 ; D2C3
    LSR A                       ; D2C6
    STA $0E                     ; D2C7
    LDA EVTYPosiL,X             ; D2C9
    SEC                         ; D2CC
    SBC $0A60,X                 ; D2CD
    STA $12                     ; D2D0
    LDA $0850,X                 ; D2D2
    SBC #$00                    ; D2D5
    STA $13                     ; D2D7
    LDA $12                     ; D2D9
    CLC                         ; D2DB
    ADC $0E                     ; D2DC
    STA $12                     ; D2DE
    LDA $13                     ; D2E0
    ADC #$00                    ; D2E2
    STA $13                     ; D2E4
    RTS                         ; D2E6
HitCenterXOfX:
    LDA $0A90,X                 ; D2E7
    CLC                         ; D2EA
    ADC $0A70,X                 ; D2EB
    LSR A                       ; D2EE
    STA $10                     ; D2EF
    LDA EVTXPosiL,X             ; D2F1
    SEC                         ; D2F4
    SBC $0A70,X                 ; D2F5
    STA $14                     ; D2F8
    LDA $0880,X                 ; D2FA
    SBC #$00                    ; D2FD
    STA $15                     ; D2FF
    LDA $14                     ; D301
    CLC                         ; D303
    ADC $10                     ; D304
    STA $14                     ; D306
    LDA $15                     ; D308
    ADC #$00                    ; D30A
    STA $15                     ; D30C
    RTS                         ; D30E
HitCenterOfY:
    JSR HitCenterYOfY           ; D30F
    JSR HitCenterXOfY           ; D312
    RTS                         ; D315
HitCenterYOfY:
    LDA $0A80,Y                 ; D316
    CLC                         ; D319
    ADC $0A60,Y                 ; D31A
    LSR A                       ; D31D
    STA $00                     ; D31E
    LDA EVTYPosiL,Y             ; D320
    SEC                         ; D323
    SBC $0A60,Y                 ; D324
    STA $06                     ; D327
    LDA $0850,Y                 ; D329
    SBC #$00                    ; D32C
    STA $07                     ; D32E
    LDA $06                     ; D330
    CLC                         ; D332
    ADC $00                     ; D333
    STA $06                     ; D335
    LDA $07                     ; D337
    ADC #$00                    ; D339
    STA $07                     ; D33B
    RTS                         ; D33D
HitCenterXOfY:
    LDA $0A90,Y                 ; D33E
    CLC                         ; D341
    ADC $0A70,Y                 ; D342
    LSR A                       ; D345
    STA $04                     ; D346
    LDA EVTXPosiL,Y             ; D348
    SEC                         ; D34B
    SBC $0A70,Y                 ; D34C
    STA $02                     ; D34F
    LDA $0880,Y                 ; D351
    SBC #$00                    ; D354
    STA $03                     ; D356
    LDA $02                     ; D358
    CLC                         ; D35A
    ADC $04                     ; D35B
    STA $02                     ; D35D
    LDA $03                     ; D35F
    ADC #$00                    ; D361
    STA $03                     ; D363
    RTS                         ; D365
TestHitOverlap:
    LDA $0E                     ; D366
    CLC                         ; D368
    ADC $00                     ; D369
    STA $00                     ; D36B
    LDA $10                     ; D36D
    CLC                         ; D36F
    ADC $04                     ; D370
    STA $04                     ; D372
    LDA $12                     ; D374
    SEC                         ; D376
    SBC $06                     ; D377
    STA $06                     ; D379
    LDA $13                     ; D37B
    SBC $07                     ; D37D
    STA $07                     ; D37F
    BPL LD394                   ; D381
    LDA $06                     ; D383
    EOR #$FF                    ; D385
    CLC                         ; D387
    ADC #$01                    ; D388
    STA $06                     ; D38A
    LDA $07                     ; D38C
    EOR #$FF                    ; D38E
    ADC #$00                    ; D390
    STA $07                     ; D392
LD394:
    LDA $14                     ; D394
    SEC                         ; D396
    SBC $02                     ; D397
    STA $02                     ; D399
    LDA $15                     ; D39B
    SBC $03                     ; D39D
    STA $03                     ; D39F
    BPL LD3B4                   ; D3A1
    LDA $02                     ; D3A3
    EOR #$FF                    ; D3A5
    CLC                         ; D3A7
    ADC #$01                    ; D3A8
    STA $02                     ; D3AA
    LDA $03                     ; D3AC
    EOR #$FF                    ; D3AE
    ADC #$00                    ; D3B0
    STA $03                     ; D3B2
LD3B4:
    LDA $07                     ; D3B4
    BNE LD3C7                   ; D3B6
    LDA $03                     ; D3B8
    BNE LD3C7                   ; D3BA
    LDA $00                     ; D3BC
    CMP $06                     ; D3BE
    BCC LD3C8                   ; D3C0
    LDA $04                     ; D3C2
    CMP $02                     ; D3C4
    RTS                         ; D3C6
LD3C7:
    CLC                         ; D3C7
LD3C8:
    RTS                         ; D3C8
RecordHit:
    TXA                         ; D3C9
    ORA #$40                    ; D3CA
    STA $09E0,Y                 ; D3CC
    TYA                         ; D3CF
    ORA #$40                    ; D3D0
    STA $09E0,X                 ; D3D2
    LDA $09B0,X                 ; D3D5
    CMP #$FF                    ; D3D8
    BEQ LD3E7                   ; D3DA
    SEC                         ; D3DC
; data region $3CD3DD-$3CD3E6 (code): code reachable from executed code but not decoded: SEC fall-through at $D3DC, reached by BEQ fall-through at $D3DA
    SBC $09C0,Y                 ; D3DD
    BCS LD3E4                   ; D3E0
    LDA #$00                    ; D3E2
LD3E4:
    STA $09B0,X                 ; D3E4
LD3E7:
    LDA $09B0,Y                 ; D3E7
    CMP #$FF                    ; D3EA
    BEQ LD3F9                   ; D3EC
    SEC                         ; D3EE
; data region $3CD3EF-$3CD3F8 (code): code reachable from executed code but not decoded: SEC fall-through at $D3EE, reached by BEQ fall-through at $D3EC
    SBC $09C0,X                 ; D3EF
    BCS LD3F6                   ; D3F2
    LDA #$00                    ; D3F4
LD3F6:
    STA $09B0,Y                 ; D3F6
LD3F9:
    RTS                         ; D3F9
    LDX #$00                    ; D3FA
LD3FC:
    LDA $09D0,X                 ; D3FC
    AND #$0F                    ; D3FF
    BEQ LD426                   ; D401
    JSR HitCenterOfX            ; D403
    LDY #$0F                    ; D406
LD408:
    TYA                         ; D408
    EOR FrameCounter            ; D409
    AND #$01                    ; D40B
    BNE LD421                   ; D40D
    LDA $09D0,Y                 ; D40F
    AND #$0F                    ; D412
    BEQ LD421                   ; D414
    JSR HitCenterOfY            ; D416
    JSR TestHitOverlap          ; D419
    BCC LD421                   ; D41C
    JSR RecordHit               ; D41E
LD421:
    INY                         ; D421
    CPY #$0F                    ; D422
    BNE LD408                   ; D424
LD426:
    INX                         ; D426
    CPX #$01                    ; D427
    BNE LD3FC                   ; D429
    RTS                         ; D42B
CheckPlayerHits:
; object 0 against objects 1-11 (hit flags $09D0, alternate objects on odd/even frames): HitCenterOfX/OfY, TestHitOverlap, RecordHit
    LDX #$00                    ; D42C
LD42E:
    LDA $09D0,X                 ; D42E
    AND #$0F                    ; D431
    BEQ LD458                   ; D433
    JSR HitCenterOfX            ; D435
    LDY #$01                    ; D438
LD43A:
    TYA                         ; D43A
    EOR FrameCounter            ; D43B
    AND #$01                    ; D43D
    BNE LD453                   ; D43F
    LDA $09D0,Y                 ; D441
    AND #$0F                    ; D444
    BEQ LD453                   ; D446
    JSR HitCenterOfY            ; D448
    JSR TestHitOverlap          ; D44B
    BCC LD453                   ; D44E
    JSR RecordHit               ; D450
LD453:
    INY                         ; D453
    CPY #$0E                    ; D454
    BNE LD43A                   ; D456
LD458:
    INX                         ; D458
    CPX #$01                    ; D459
    BNE LD42E                   ; D45B
    RTS                         ; D45D
    LDX #$00                    ; D45E
LD460:
    LDA $09D0,X                 ; D460
    AND #$0F                    ; D463
    BEQ LD48A                   ; D465
    JSR HitCenterOfX            ; D467
    LDY #$0E                    ; D46A
LD46C:
    TYA                         ; D46C
    EOR FrameCounter            ; D46D
    AND #$01                    ; D46F
    BNE LD485                   ; D471
    LDA $09D0,Y                 ; D473
    AND #$0F                    ; D476
    BEQ LD485                   ; D478
    JSR HitCenterOfY            ; D47A
    JSR TestHitOverlap          ; D47D
    BCC LD485                   ; D480
    JSR RecordHit               ; D482
LD485:
    INY                         ; D485
    CPY #$0F                    ; D486
    BNE LD46C                   ; D488
LD48A:
    INX                         ; D48A
    CPX #$01                    ; D48B
    BNE LD460                   ; D48D
    RTS                         ; D48F
    .byte $A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2,$A0,$0F,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$0F,$D3,$20
    .byte $66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$0E,$D0
    .byte $D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2,$A0,$0E
    .byte $98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$0F
    .byte $D3,$20,$66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2,$E8,$E0
    .byte $0E,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D
    .byte $E0,$0B,$20,$B8,$D2,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF
    .byte $99,$E0,$0B,$20,$0F,$D3,$20,$66,$D3,$90,$0B,$20,$C9,$D3,$98,$9D
    .byte $E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01,$D0,$C6
    .byte $60
ClearHitFlags:
    LDX #$00                    ; D531
LD533:
    LDA $09E0,X                 ; D533
    AND #$40                    ; D536
    BEQ LD542                   ; D538
    LDA $09E0,X                 ; D53A
    AND #$BF                    ; D53D
    STA $09E0,X                 ; D53F
LD542:
    INX                         ; D542
    CPX #$10                    ; D543
    BNE LD533                   ; D545
    RTS                         ; D547
SilenceSquare1:
    LDA #$30                    ; D548
    STA SQ1_VOL                 ; D54A
    STA $0556                   ; D54D
    LDA #$7F                    ; D550
    STA SQ1_SWEEP               ; D552
    STA $0557                   ; D555
    LDA #$00                    ; D558
    STA SQ1_LO                  ; D55A
    STA $0558                   ; D55D
    LDA #$00                    ; D560
    STA SQ1_HI                  ; D562
    STA $0559                   ; D565
    RTS                         ; D568
    .byte $AD,$50,$05,$8D,$4F,$05,$A2,$00,$BD,$20,$09,$49,$FF,$18,$69,$01
    .byte $85,$01,$BD,$10,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D584
    ROR $00                     ; D586
    LSR $01                     ; D588
    ROR $00                     ; D58A
    LSR $01                     ; D58C
    ROR $00                     ; D58E
    LDA $00                     ; D590
    STA $0550                   ; D592
    RTS                         ; D595
    .incbin "baserom.bin", $3CD596, $0A6A   ; never accessed in recorded play
