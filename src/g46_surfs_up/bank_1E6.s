; Surfs Up -- bank $1E6, file $3CC000-$3CDFFF, CPU $C000-$DFFF
; code 1468 bytes, CPU data 168, graphics 0, untouched 6785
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
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$A9,$00,$85
    .byte $7E,$A9,$00,$85,$7F,$A9,$80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9
    .byte $02,$85,$7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29
    .byte $04,$F0,$04,$A9,$02,$85,$7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85
    .byte $7E,$60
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
    JSR LEE13                   ; C1A6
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
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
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
    .byte $A5,$48,$18,$69,$00,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00
    .byte $0A,$18,$65,$4D,$85,$4D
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
    .incbin "baserom.bin", $3CC516, $06F8   ; 0% read by CPU
LCC0E:
    LDA $87                     ; CC0E
    CMP #$00                    ; CC10
    BEQ LCC70                   ; CC12
    .byte $C9,$FF,$F0,$58,$C9,$80,$D0,$54,$A5,$81,$85,$30,$20,$8A,$E1,$20
    .byte $21,$D0,$20,$97,$CE,$20,$34,$CF,$20,$71,$CC,$20,$D0,$CD,$20,$0F
    .byte $CE,$20,$31,$CE,$20,$75,$CE,$20,$FD,$CC,$A9,$00,$85,$01,$A5,$7E
    .byte $10,$04,$A9,$FF,$85,$01,$A5,$8C,$18,$65,$7E,$85,$8C,$A5,$8D,$65
    .byte $01,$85,$8D,$A9,$00,$85,$01,$A5,$7F,$10,$04,$A9,$FF,$85,$01,$A5
    .byte $8E,$18,$65,$7F,$85,$8E,$A5,$8F,$65,$01,$85,$8F
LCC70:
    RTS                         ; CC70
    .incbin "baserom.bin", $3CCC71, $0503   ; 0% read by CPU
LD174:
    RTS                         ; D174
LD175:
    LDA $87                     ; D175
    CMP #$80                    ; D177
    BNE LD174                   ; D179
    .byte $A5,$81,$85,$30,$20,$8A,$E1,$A5,$5C,$0A,$A8,$B9,$8F,$C0,$85,$02
    .byte $B9,$90,$C0,$85,$03,$90,$0A,$B9,$8F,$C1,$85,$02,$B9,$90,$C1,$85
    .byte $03,$A0,$04,$B1,$02,$85,$04,$C8,$B1,$02,$85,$05,$AD,$00,$0C,$85
    .byte $00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26
    .byte $01,$06,$00,$26,$01,$A5,$04,$18,$65,$00,$85,$02,$A5,$05,$65,$01
    .byte $85,$03,$A0,$00,$B1,$02,$C9,$FF,$D0,$01,$60,$8D,$02,$0C,$C8,$B1
    .byte $02,$8D,$03,$0C,$C8,$B1,$02,$8D,$04,$0C,$C8,$B1,$02,$8D,$05,$0C
    .byte $C8,$B1,$02,$8D,$06,$0C,$C8,$B1,$02,$8D,$07,$0C,$C8,$B1,$02,$8D
    .byte $08,$0C,$C8,$B1,$02,$8D,$09,$0C,$C8,$B1,$02,$8D,$0A,$0C,$C8,$B1
    .byte $02,$8D,$0B,$0C,$C8,$B1,$02,$8D,$0C,$0C,$C8,$B1,$02,$8D,$0D,$0C
    .byte $C8,$B1,$02,$8D,$0E,$0C,$C8,$B1,$02,$8D,$0F,$0C,$C8,$B1,$02,$8D
    .byte $10,$0C,$C8,$B1,$02,$8D,$11,$0C,$AD,$06,$0C,$38,$E5,$8C,$AD,$07
    .byte $0C,$E5,$8D,$D0,$1E,$AD,$08,$0C,$38,$E5,$8E,$AD,$09,$0C,$E5,$8F
    .byte $D0,$11,$AD,$0A,$0C,$29,$3F,$8D,$0A,$0C,$20,$5F,$D2,$EE,$00,$0C
    .byte $4C,$82,$D1,$60,$AD,$0A,$0C,$29,$30,$4A,$4A,$4A,$4A,$20,$49,$E1
    .byte $73,$D2,$8A,$D2,$8A,$D2,$A1,$D2,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C
    .byte $A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$13,$EE,$20,$19,$ED,$60,$AD
    .byte $0A,$0C,$29,$3F,$8D,$0A,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20
    .byte $13,$EE,$20,$49,$ED,$60,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C,$A9,$02
    .byte $85,$04,$A9,$0C,$85,$05,$20,$13,$EE,$20,$25,$ED,$60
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
    .byte $38,$F9,$C0,$09,$B0,$02,$A9,$00,$9D,$B0,$09
LD3E7:
    LDA $09B0,Y                 ; D3E7
    CMP #$FF                    ; D3EA
    BEQ LD3F9                   ; D3EC
    .byte $38,$FD,$C0,$09,$B0,$02,$A9,$00,$99,$B0,$09
LD3F9:
    RTS                         ; D3F9
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2,$A0,$0F,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$0F,$D3,$20
    .byte $66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60
LD42C:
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
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2,$A0,$0E,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$0F,$D3,$20
    .byte $66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2,$A0,$0F
    .byte $98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$0F
    .byte $D3,$20,$66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2,$E8,$E0
    .byte $0E,$D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2
    .byte $A0,$0E,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B
    .byte $20,$0F,$D3,$20,$66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2
    .byte $E8,$E0,$0E,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9
    .byte $FF,$9D,$E0,$0B,$20,$B8,$D2,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18
    .byte $A9,$FF,$99,$E0,$0B,$20,$0F,$D3,$20,$66,$D3,$90,$0B,$20,$C9,$D3
    .byte $98,$9D,$E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
    .byte $D0,$C6,$60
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
    .incbin "baserom.bin", $3CD569, $0A97   ; 0% read by CPU
