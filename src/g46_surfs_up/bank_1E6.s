; Surfs Up -- bank $1E6, file $3CC000-$3CDFFF, CPU $C000-$DFFF
; code 4828 bytes, CPU data 168, graphics 0, untouched 6785
.segment "BANK_1E6"

; data region $3CC000-$3CC000 (unused): bank number byte $0C (twice the bank's place in the program block, like $08 at $1E4:$A000 and $0A at $1E5:$8000); no code reads $C000 (no operand or word for it in banks 1E4-1E7)
    .byte $0C
LC001:
    .addr LC003                 ; C001
LC003:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC00F                 ; C00D
LC00F:
    .byte $02,$00,$02,$00,$21,$00,$01,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $11,$00,$2C,$00,$20,$00,$12,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $3C,$00,$16,$00,$0E,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC08F:
    LDA #$00                    ; C08F
    STA MapSpeedY               ; C091
    LDA #$00                    ; C093
    STA MapSpeedX               ; C095
    LDA #$80                    ; C097
    STA MapScrollRequest        ; C099
    LDA PadHeld                 ; C09B
    AND #$01                    ; C09D
    BEQ LC0A5                   ; C09F
    LDA #$02                    ; C0A1
    STA MapSpeedX               ; C0A3
LC0A5:
    LDA PadHeld                 ; C0A5
    AND #$02                    ; C0A7
    BEQ LC0AF                   ; C0A9
    LDA #$FE                    ; C0AB
    STA MapSpeedX               ; C0AD
LC0AF:
    LDA PadHeld                 ; C0AF
    AND #$04                    ; C0B1
    BEQ LC0B9                   ; C0B3
    LDA #$02                    ; C0B5
    STA MapSpeedY               ; C0B7
LC0B9:
    LDA PadHeld                 ; C0B9
    AND #$08                    ; C0BB
    BEQ LC0C3                   ; C0BD
    LDA #$FE                    ; C0BF
    STA MapSpeedY               ; C0C1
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
; data region $3CC0E0-$3CC0E3 (table): entries 5 and 6 (words StateMajor5 $C1BE and StateMajor6 $C1BF, each an RTS) of the jump table after JSR JumpTableA at $C0D3, indexed by StateMajor >> 4 (0-6); states 5 and 6 did not occur in recorded play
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
    STA SndRequest              ; C0FC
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
; data region $3CC113-$3CC116 (table): entries 0 and 1 (words State30 $C117 and State31 $C1B2) of the jump table after JSR JumpTableA at $C110 in StateMajor3, indexed by StateMajor & $0F (State30 sets $31 at $C146); state $3x did not occur in recorded play
    .word State30               ; C113
    .word State31               ; C115
State30:
    LDA #$A0                    ; C117
    STA PPUCTRL_Shadow          ; C119
    LDA #$00                    ; C11B
    STA StageStartNametable     ; C11D
    LDA #$00                    ; C11F
    STA StageStartScrollY       ; C121
    STA StageStartScrollX       ; C123
    STA StageNumber             ; C125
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
    STA MapWrap                 ; C14D
    STA SpawnType               ; C150
    LDA #$00                    ; C153
    STA SpawnAction             ; C155
    LDA #$00                    ; C158
    STA SpawnAnimSet            ; C15A
    LDA #$00                    ; C15D
    STA SpawnAngle              ; C15F
    LDA #$8A                    ; C162
    STA SpawnY                  ; C164
    LDA #$00                    ; C167
    STA SpawnYHi                ; C169
    LDA #$30                    ; C16C
    STA SpawnX                  ; C16E
    LDA #$00                    ; C171
    STA SpawnXHi                ; C173
    LDA #$00                    ; C176
    STA SpawnHitClass           ; C178
    LDA #$00                    ; C17B
    STA SpawnFlags              ; C17D
    LDA #$FF                    ; C180
    STA SpawnHealth             ; C182
    LDA #$00                    ; C185
    STA SpawnDamage             ; C187
    LDA #$02                    ; C18A
    STA SpawnProBank            ; C18C
LC18F:
    LDA #$00                    ; C18F
    STA SpawnFrameBank          ; C191
    LDA #$22                    ; C194
    STA SpawnSpriteAttr         ; C196
    LDA #$00                    ; C199
    STA SpawnByte15             ; C19B
    LDA #$02                    ; C19E
    STA $04                     ; C1A0
    LDA #$0C                    ; C1A2
    STA $05                     ; C1A4
    JSR EmptyRoutine            ; C1A6
    JSR SpawnObjectSlots1to13   ; C1A9
    LDA #$04                    ; C1AC
    STA SndRequest              ; C1AE
    RTS                         ; C1B1
State31:
    RTS                         ; C1B2
StateMajor4:
    LDA #$08                    ; C1B3
    STA AddrA000Bank            ; C1B5
    JSR MapRomA000              ; C1B7
    JSR DispatchGameState       ; C1BA
    RTS                         ; C1BD
StateMajor5:
    RTS                         ; C1BE
StateMajor6:
    RTS                         ; C1BF
LoadStage:
    LDA #$00                    ; C1C0
    STA MapScrollRequest        ; C1C2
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
    LDA StageNumber             ; C1E2
    ASL A                       ; C1E4
    TAY                         ; C1E5
    LDA LC001,Y                 ; C1E6
    STA $04                     ; C1E9
    LDA LC001+1,Y               ; C1EB
    STA $05                     ; C1EE
    BCC LC1FC                   ; C1F0
    LDA StateMajor1+1,Y         ; C1F2
    STA $04                     ; C1F5
    LDA LC102,Y                 ; C1F7
    STA $05                     ; C1FA
LC1FC:
    LDY #$00                    ; C1FC
    LDA ($04),Y                 ; C1FE
    STA StageLayout             ; C200
    INY                         ; C202
    LDA ($04),Y                 ; C203
    STA StageGfxBits            ; C205
    INY                         ; C207
    LDA ($04),Y                 ; C208
    STA StageRecordByte2        ; C20A
    INY                         ; C20C
    LDA ($04),Y                 ; C20D
    STA StageRecordByte3        ; C20F
    INY                         ; C211
    LDA ($04),Y                 ; C212
    STA StageChrBank0           ; C214
    INY                         ; C216
    LDA ($04),Y                 ; C217
    STA StageChrBank1           ; C219
    INY                         ; C21B
    LDA ($04),Y                 ; C21C
    STA StageChrHiBits          ; C21E
    INY                         ; C220
    LDA ($04),Y                 ; C221
    STA StageRecordByte7        ; C223
    INY                         ; C225
    LDA ($04),Y                 ; C226
    STA StageFirstScreen        ; C228
    INY                         ; C22A
    LDA ($04),Y                 ; C22B
    STA StageFirstScreen+1      ; C22D
    INY                         ; C22F
    LDA ($04),Y                 ; C230
    STA StagePalettePtr         ; C232
    INY                         ; C234
    LDA ($04),Y                 ; C235
    STA StagePalettePtr+1       ; C237
    LDA Reg2010_Shadow          ; C239
    AND #$6D                    ; C23B
    ORA #$04                    ; C23D
    ORA StageGfxBits            ; C23F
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
    ADC StageChrBank0           ; C253
    STA StageChrBank0           ; C255
    LDA LaunchChrBase           ; C257
    CLC                         ; C259
    ADC #$00                    ; C25A
    ASL A                       ; C25C
    CLC                         ; C25D
    ADC StageChrBank1           ; C25E
    STA StageChrBank1           ; C260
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
    ADC StageChrBank0           ; C272
    STA StageChrBank0           ; C274
    LDA LaunchChrBase           ; C276
    CLC                         ; C278
    ADC #$00                    ; C279
    ASL A                       ; C27B
    ASL A                       ; C27C
    ASL A                       ; C27D
    ASL A                       ; C27E
    CLC                         ; C27F
    ADC StageChrBank1           ; C280
    STA StageChrBank1           ; C282
LC284:
    LDA StageChrBank0           ; C284
    STA ChrBank0000             ; C286
    LDA StageChrBank1           ; C288
    STA ChrBank0800             ; C28A
    JSR WriteChrBanks           ; C28C
    LDA Reg2018_Shadow          ; C28F
    AND #$F7                    ; C291
    ORA StageChrHiBits          ; C293
    STA Reg2018_Shadow          ; C295
    STA VT_CHR_VA18             ; C297
    JSR DrawStageNametables     ; C29A
    LDA StagePalettePtr         ; C29D
    STA $04                     ; C29F
    LDA StagePalettePtr+1       ; C2A1
    STA $05                     ; C2A3
    LDY #$00                    ; C2A5
    LDX #$00                    ; C2A7
LC2A9:
    LDA ($04),Y                 ; C2A9
    STA PaletteBuffer,X         ; C2AB
    INY                         ; C2AE
    LDA ($04),Y                 ; C2AF
    STA PaletteBytes+128,X      ; C2B1
    INY                         ; C2B4
    INX                         ; C2B5
    CPX #$10                    ; C2B6
    BNE LC2A9                   ; C2B8
    LDX #$00                    ; C2BA
LC2BC:
    LDA ($04),Y                 ; C2BC
    STA PaletteBytes+32,X       ; C2BE
    INY                         ; C2C1
    LDA ($04),Y                 ; C2C2
    STA PaletteBytes+160,X      ; C2C4
    INY                         ; C2C7
    INX                         ; C2C8
    CPX #$10                    ; C2C9
    BNE LC2BC                   ; C2CB
    LDX #$00                    ; C2CD
LC2CF:
    LDA ($04),Y                 ; C2CF
    STA PaletteBytes+64,X       ; C2D1
    INY                         ; C2D4
    LDA ($04),Y                 ; C2D5
    STA PaletteBytes+192,X      ; C2D7
    INY                         ; C2DA
    INX                         ; C2DB
    CPX #$10                    ; C2DC
    BNE LC2CF                   ; C2DE
    LDX #$00                    ; C2E0
LC2E2:
    LDA ($04),Y                 ; C2E2
    STA PaletteBytes+96,X       ; C2E4
    INY                         ; C2E7
    LDA ($04),Y                 ; C2E8
    STA PaletteBytes+224,X      ; C2EA
    INY                         ; C2ED
    INX                         ; C2EE
    CPX #$10                    ; C2EF
    BNE LC2E2                   ; C2F1
    LDA PaletteBuffer           ; C2F3
    STA PaletteBytes+8          ; C2F6
    STA PaletteBytes+16         ; C2F9
    STA PaletteBytes+24         ; C2FC
    LDA StageStartNametable     ; C2FF
    AND #$03                    ; C301
    STA $0F                     ; C303
    LDA PPUCTRL_Shadow          ; C305
    AND #$FC                    ; C307
    ORA $0F                     ; C309
    STA PPUCTRL_Shadow          ; C30B
    LDA StageStartScrollY       ; C30D
    AND #$0F                    ; C30F
    ASL A                       ; C311
    ASL A                       ; C312
    ASL A                       ; C313
    ASL A                       ; C314
    STA ScrollY                 ; C315
    LDA StageStartScrollX       ; C317
    AND #$0F                    ; C319
    ASL A                       ; C31B
    ASL A                       ; C31C
    ASL A                       ; C31D
    ASL A                       ; C31E
    STA ScrollX                 ; C31F
    LDA StageStartScrollY       ; C321
    AND #$10                    ; C323
    LSR A                       ; C325
    LSR A                       ; C326
    LSR A                       ; C327
    STA $0F                     ; C328
    LDA StageStartScrollX       ; C32A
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
    LDA StageLayout             ; C363
    AND #$03                    ; C365
    JSR JumpTableA              ; C367
; data region $3CC36A-$3CC36B (table): entry 0 (word DrawNametablesLayout0 $C372) of the jump table after JSR JumpTableA at $C367 in DrawStageNametables, indexed by StageLayout & 3 (StageLayout is byte +0 of the stage record, $C1FE); layout 0 did not occur in recorded play
    .word DrawNametablesLayout0 ; C36A
    .word DrawNametablesLayout1 ; C36C
; data region $3CC36E-$3CC371 (table): entries 2 and 3 (words DrawNametablesLayout2 $C3A1 and DrawNametablesLayout3 $C3C0) of the jump table after JSR JumpTableA at $C367 in DrawStageNametables, indexed by StageLayout & 3; layouts 2 and 3 did not occur in recorded play
    .word DrawNametablesLayout2 ; C36E
    .word DrawNametablesLayout3 ; C370
DrawNametablesLayout0:
    LDA #$00                    ; C372
    STA ScreenOffset            ; C374
    LDA #$00                    ; C376
    STA $00                     ; C378
    LDA #$20                    ; C37A
    STA $01                     ; C37C
    JSR DrawNametable           ; C37E
    RTS                         ; C381
DrawNametablesLayout1:
    LDA #$00                    ; C382
    STA ScreenOffset            ; C384
    LDA #$00                    ; C386
    STA $00                     ; C388
    LDA #$20                    ; C38A
    STA $01                     ; C38C
    JSR DrawNametable           ; C38E
    LDA #$01                    ; C391
    STA ScreenOffset            ; C393
    LDA #$00                    ; C395
    STA $00                     ; C397
    LDA #$2C                    ; C399
    STA $01                     ; C39B
    JSR DrawNametable           ; C39D
    RTS                         ; C3A0
DrawNametablesLayout2:
    LDA #$00                    ; C3A1
    STA ScreenOffset            ; C3A3
    LDA #$00                    ; C3A5
    STA $00                     ; C3A7
    LDA #$20                    ; C3A9
    STA $01                     ; C3AB
    JSR DrawNametable           ; C3AD
    LDA #$01                    ; C3B0
    STA ScreenOffset            ; C3B2
    LDA #$00                    ; C3B4
    STA $00                     ; C3B6
    LDA #$2C                    ; C3B8
    STA $01                     ; C3BA
    JSR DrawNametable           ; C3BC
    RTS                         ; C3BF
DrawNametablesLayout3:
    LDA #$00                    ; C3C0
    STA ScreenOffset            ; C3C2
    LDA #$00                    ; C3C4
    STA $00                     ; C3C6
    LDA #$20                    ; C3C8
    STA $01                     ; C3CA
    JSR DrawNametable           ; C3CC
    RTS                         ; C3CF
DrawNametable:
    LDA StageFirstScreen        ; C3D0
    CLC                         ; C3D2
    ADC ScreenOffset            ; C3D3
    STA $06                     ; C3D5
    LDA StageFirstScreen+1      ; C3D7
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
    LDA StageFirstScreen        ; C3FF
    CLC                         ; C401
    ADC ScreenOffset            ; C402
    AND #$07                    ; C404
    STA $07                     ; C406
    LDA StageFirstScreen+1      ; C408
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
    STA AttrTableCopy,X         ; C479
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
    ADC StageFirstScreen        ; C494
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
    ADC StageFirstScreen        ; C4AD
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
    ADC StageFirstScreen        ; C527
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
    STA ScreenOffset            ; C53B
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
    ADC ScreenOffset            ; C56F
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
    ADC StageFirstScreen        ; C586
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
    ADC ScreenOffset            ; C59D
    AND #$40                    ; C59F
    LSR A                       ; C5A1
    LSR A                       ; C5A2
    LSR A                       ; C5A3
    LSR A                       ; C5A4
    LSR A                       ; C5A5
    STA $0F                     ; C5A6
    LDA $04                     ; C5A8
    CLC                         ; C5AA
    ADC ScreenOffset            ; C5AB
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
    ADC ScreenOffset            ; C5FD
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
    ADC ScreenOffset            ; C62A
    AND #$40                    ; C62C
    LSR A                       ; C62E
    LSR A                       ; C62F
    LSR A                       ; C630
    LSR A                       ; C631
    LSR A                       ; C632
    STA $0E                     ; C633
    LDA $02                     ; C635
    CLC                         ; C637
    ADC ScreenOffset            ; C638
    AND #$02                    ; C63A
    LSR A                       ; C63C
    CLC                         ; C63D
    ADC $0E                     ; C63E
    ASL A                       ; C640
    ASL A                       ; C641
    CLC                         ; C642
    ADC $0F                     ; C643
    TAY                         ; C645
    LDA AttrTableCopy,X         ; C646
    AND LC6BC,Y                 ; C649
    ORA LC6AC,Y                 ; C64C
    STA AttrTableCopy,X         ; C64F
    LDA AttrTableCopy,X         ; C652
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
    LDA MapNumber               ; C6EA
    ASL A                       ; C6EC
    TAY                         ; C6ED
    LDA LC08F,Y                 ; C6EE
    STA $04                     ; C6F1
    LDA LC08F+1,Y               ; C6F3
    STA $05                     ; C6F6
    BCC LC704                   ; C6F8
    LDA LC18F,Y                 ; C6FA
    STA $04                     ; C6FD
    LDA LC18F+1,Y               ; C6FF
    STA $05                     ; C702
LC704:
    LDY #$00                    ; C704
    LDA ($04),Y                 ; C706
    STA MapBank                 ; C708
    INY                         ; C70A
    LDA ($04),Y                 ; C70B
    STA MapGfxBits              ; C70D
    INY                         ; C70F
    LDA ($04),Y                 ; C710
    STA $00                     ; C712
    INY                         ; C714
    LDA ($04),Y                 ; C715
    STA $01                     ; C717
    LDA MapBank                 ; C719
    STA Addr8000Bank            ; C71B
    JSR MapRom8000              ; C71D
    LDY #$00                    ; C720
    LDA ($00),Y                 ; C722
    STA MapHeight               ; C724
    INY                         ; C726
    LDA ($00),Y                 ; C727
    STA MapWidth                ; C729
    INY                         ; C72B
    LDA ($00),Y                 ; C72C
    STA MapBottomLimit          ; C72E
    INY                         ; C730
    LDA ($00),Y                 ; C731
    STA MapBottomLimit+1        ; C733
    INY                         ; C735
    LDA ($00),Y                 ; C736
    STA MapRightLimit           ; C738
    INY                         ; C73A
    LDA ($00),Y                 ; C73B
    STA MapRightLimit+1         ; C73D
    INY                         ; C73F
    LDA ($00),Y                 ; C740
    STA MapChrBank0             ; C742
    INY                         ; C744
    LDA ($00),Y                 ; C745
    STA MapChrBank1             ; C747
    INY                         ; C749
    LDA ($00),Y                 ; C74A
    STA MapChrHiBits            ; C74C
    INY                         ; C74E
    LDA ($00),Y                 ; C74F
    STA MapHeaderByte           ; C751
    INY                         ; C753
    LDA ($00),Y                 ; C754
    STA MapScreenTable          ; C756
    INY                         ; C758
    LDA ($00),Y                 ; C759
    STA MapScreenTable+1        ; C75B
    INY                         ; C75D
    LDA ($00),Y                 ; C75E
    STA MapMetatileTable        ; C760
    INY                         ; C762
    LDA ($00),Y                 ; C763
    STA MapMetatileTable+1      ; C765
    INY                         ; C767
    LDA ($00),Y                 ; C768
    STA MapPalettePtr           ; C76A
    INY                         ; C76C
    LDA ($00),Y                 ; C76D
    STA MapPalettePtr+1         ; C76F
    INY                         ; C771
    LDA ($00),Y                 ; C772
    STA MapScreenInfoTable      ; C774
    INY                         ; C776
    LDA ($00),Y                 ; C777
    STA MapScreenInfoTable+1    ; C779
    INY                         ; C77B
    LDA ($00),Y                 ; C77C
    STA MapHeaderWord78         ; C77E
    INY                         ; C780
    LDA ($00),Y                 ; C781
    STA MapHeaderWord78+1       ; C783
    INY                         ; C785
    LDA ($00),Y                 ; C786
    STA MapHeaderWord7C         ; C788
    INY                         ; C78A
    LDA ($00),Y                 ; C78B
    STA MapHeaderWord7C+1       ; C78D
    LDA #$00                    ; C78F
    STA ScrollY                 ; C791
    STA ScrollX                 ; C793
    STA CamTileRow              ; C795
    STA CamTileCol              ; C797
    LDA #$00                    ; C799
    STA MapObjectIndex          ; C79B
    STA MapObjectIndexHi        ; C79E
    STA MapScrollRequest        ; C7A1
    LDA Reg2010_Shadow          ; C7A3
    AND #$6D                    ; C7A5
    ORA #$04                    ; C7A7
    ORA MapGfxBits              ; C7A9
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
    ADC MapChrBank0             ; C7BD
    STA MapChrBank0             ; C7BF
    LDA LaunchChrBase           ; C7C1
    CLC                         ; C7C3
    ADC #$02                    ; C7C4
    ASL A                       ; C7C6
    CLC                         ; C7C7
    ADC MapChrBank1             ; C7C8
    STA MapChrBank1             ; C7CA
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
    ADC MapChrBank0             ; C7DC
    STA MapChrBank0             ; C7DE
    LDA LaunchChrBase           ; C7E0
    CLC                         ; C7E2
    ADC #$02                    ; C7E3
    ASL A                       ; C7E5
    ASL A                       ; C7E6
    ASL A                       ; C7E7
    ASL A                       ; C7E8
    CLC                         ; C7E9
    ADC MapChrBank1             ; C7EA
    STA MapChrBank1             ; C7EC
LC7EE:
    LDA MapChrBank0             ; C7EE
    STA ChrBank0000             ; C7F0
    LDA MapChrBank1             ; C7F2
    STA ChrBank0800             ; C7F4
    JSR WriteChrBanks           ; C7F6
    LDA Reg2018_Shadow          ; C7F9
    AND #$F7                    ; C7FB
    ORA MapChrHiBits            ; C7FD
    STA Reg2018_Shadow          ; C7FF
    STA VT_CHR_VA18             ; C801
    JSR DrawMapScreen           ; C804
    LDA CamScreenRow            ; C807
    STA MapScreenRow            ; C809
    LDA CamScreenCol            ; C80B
    STA MapScreenCol            ; C80D
    LDA CamMetaRow              ; C80F
    STA MapMetaRow              ; C811
    LDA CamMetaCol              ; C813
    STA MapMetaCol              ; C815
    LDA CamTileRow              ; C817
    STA MapTileRow              ; C819
    LDA CamTileCol              ; C81B
    STA MapTileCol              ; C81D
    JSR GetMapScreenInfo        ; C81F
    STA MapScrollFlags          ; C822
    LDA MapPalettePtr           ; C824
    STA $04                     ; C826
    LDA MapPalettePtr+1         ; C828
    STA $05                     ; C82A
    LDY #$00                    ; C82C
    LDX #$00                    ; C82E
LC830:
    LDA ($04),Y                 ; C830
    STA PaletteBuffer,X         ; C832
    INY                         ; C835
    LDA ($04),Y                 ; C836
    STA PaletteBytes+128,X      ; C838
    INY                         ; C83B
    INX                         ; C83C
    CPX #$10                    ; C83D
    BNE LC830                   ; C83F
    LDX #$00                    ; C841
LC843:
    LDA ($04),Y                 ; C843
    STA PaletteBytes+32,X       ; C845
    INY                         ; C848
    LDA ($04),Y                 ; C849
    STA PaletteBytes+160,X      ; C84B
    INY                         ; C84E
    INX                         ; C84F
    CPX #$10                    ; C850
    BNE LC843                   ; C852
    LDX #$00                    ; C854
LC856:
    LDA ($04),Y                 ; C856
    STA PaletteBytes+64,X       ; C858
    INY                         ; C85B
    LDA ($04),Y                 ; C85C
    STA PaletteBytes+192,X      ; C85E
    INY                         ; C861
    INX                         ; C862
    CPX #$10                    ; C863
    BNE LC856                   ; C865
    LDX #$00                    ; C867
LC869:
    LDA ($04),Y                 ; C869
    STA PaletteBytes+96,X       ; C86B
    INY                         ; C86E
    LDA ($04),Y                 ; C86F
    STA PaletteBytes+224,X      ; C871
    INY                         ; C874
    INX                         ; C875
    CPX #$10                    ; C876
    BNE LC869                   ; C878
    LDA PaletteBuffer           ; C87A
    STA PaletteBytes+8          ; C87D
    STA PaletteBytes+16         ; C880
    STA PaletteBytes+24         ; C883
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
; data region $3CC8A6-$3CC8B3 (unused): bank 1E6 $C8A6-$C8B3: the first 14 bytes of a library map routine that nothing calls (LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, then from $C8B4, decoded as library code: PHA and $1E times the map row build, the vblank wait, the VRAM upload and a step to the next row), the same routine as Fungi's $EF43; they decode as code from the byte after the RTS at $C8A5. No operand or immediate pair in banks 1E0-1E7 gives $C8A6; the one byte pair $A6 $C8, at $AC62 of bank 1E4, is bytes 2-3 of entry 1 of the difficulty table $AC58, read as two interval bytes
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LC8B4:
    PHA                         ; C8B4
    LDA CamScreenCol            ; C8B5
    STA MapScreenCol            ; C8B7
    LDA CamMetaCol              ; C8B9
    STA MapMetaCol              ; C8BB
    LDA CamTileCol              ; C8BD
    STA MapTileCol              ; C8BF
    JSR BuildMapRow             ; C8C1
    JSR WaitVBlankStart         ; C8C4
    JSR NmiVramBurst            ; C8C7
    INC MapTileRow              ; C8CA
    LDA MapTileRow              ; C8CC
    CMP #$1E                    ; C8CE
    BNE LC8D4                   ; C8D0
    LDA #$00                    ; C8D2
LC8D4:
    STA MapTileRow              ; C8D4
    AND #$01                    ; C8D6
    BNE LC8E8                   ; C8D8
    INC MapMetaRow              ; C8DA
    LDA MapMetaRow              ; C8DC
    CMP #$10                    ; C8DE
    BCC LC8E8                   ; C8E0
    LDA #$00                    ; C8E2
    STA MapMetaRow              ; C8E4
    INC MapScreenRow            ; C8E6
LC8E8:
    PLA                         ; C8E8
    SEC                         ; C8E9
    SBC #$01                    ; C8EA
    BNE LC8B4                   ; C8EC
    RTS                         ; C8EE
DrawMapScreen:
    LDA CamScreenCol            ; C8EF
    STA MapScreenCol            ; C8F1
    LDA CamMetaCol              ; C8F3
    STA MapMetaCol              ; C8F5
    LDA CamTileCol              ; C8F7
    STA MapTileCol              ; C8F9
    LDA #$20                    ; C8FB
LC8FD:
    PHA                         ; C8FD
    LDA CamScreenRow            ; C8FE
    STA MapScreenRow            ; C900
    LDA CamMetaRow              ; C902
    STA MapMetaRow              ; C904
    LDA CamTileRow              ; C906
    STA MapTileRow              ; C908
    JSR BuildMapColumn          ; C90A
    JSR WaitVBlankStart         ; C90D
    JSR UploadMapColumn         ; C910
    JSR FlushVramQueue          ; C913
    INC MapTileCol              ; C916
    LDA MapTileCol              ; C918
    AND #$3F                    ; C91A
    STA MapTileCol              ; C91C
    AND #$01                    ; C91E
    BNE LC930                   ; C920
    INC MapMetaCol              ; C922
    LDA MapMetaCol              ; C924
    CMP #$10                    ; C926
    BCC LC930                   ; C928
    LDA #$00                    ; C92A
    STA MapMetaCol              ; C92C
    INC MapScreenCol            ; C92E
LC930:
    PLA                         ; C930
    SEC                         ; C931
    SBC #$01                    ; C932
    BNE LC8FD                   ; C934
    RTS                         ; C936
BuildMapRow:
    JSR MapRowOffset            ; C937
    LDA #$10                    ; C93A
    STA HitHalfWidth            ; C93C
LC93E:
    JSR MapScreenIndex          ; C93E
    JSR MapMetatileOffset       ; C941
    JSR GetMapMetatile          ; C944
    LDA MapTileCol              ; C947
    AND #$1F                    ; C949
    TAX                         ; C94B
    LDA ($04),Y                 ; C94C
    STA MapRowStrip,X           ; C94E
    INY                         ; C951
    INX                         ; C952
    LDA ($04),Y                 ; C953
    STA MapRowStrip,X           ; C955
    JSR SetMetatileAttribute    ; C958
    INC MapTileCol              ; C95B
    INC MapTileCol              ; C95D
    LDA MapTileCol              ; C95F
    AND #$1F                    ; C961
    STA MapTileCol              ; C963
    AND #$01                    ; C965
    BNE LC977                   ; C967
    INC MapMetaCol              ; C969
    LDA MapMetaCol              ; C96B
    CMP #$10                    ; C96D
    BCC LC977                   ; C96F
    LDA #$00                    ; C971
    STA MapMetaCol              ; C973
    INC MapScreenCol            ; C975
LC977:
    DEC HitHalfWidth            ; C977
    BNE LC93E                   ; C979
    LDA MapScrollRequest        ; C97B
    ORA #$10                    ; C97D
    STA MapScrollRequest        ; C97F
    LDA MapTileRow              ; C981
    STA MapRowPpuAddr           ; C983
    LDA #$00                    ; C985
    STA MapRowPpuAddr+1         ; C987
    ASL MapRowPpuAddr           ; C989
    ROL MapRowPpuAddr+1         ; C98B
    ASL MapRowPpuAddr           ; C98D
    ROL MapRowPpuAddr+1         ; C98F
    ASL MapRowPpuAddr           ; C991
    ROL MapRowPpuAddr+1         ; C993
    ASL MapRowPpuAddr           ; C995
    ROL MapRowPpuAddr+1         ; C997
    ASL MapRowPpuAddr           ; C999
    ROL MapRowPpuAddr+1         ; C99B
    LDA MapRowPpuAddr+1         ; C99D
    CLC                         ; C99F
    ADC #$20                    ; C9A0
    STA MapRowPpuAddr+1         ; C9A2
    LDA #$23                    ; C9A4
    STA $01                     ; C9A6
    LDA MapTileCol              ; C9A8
    LSR A                       ; C9AA
    LSR A                       ; C9AB
    CLC                         ; C9AC
    ADC #$C0                    ; C9AD
    STA $00                     ; C9AF
    LDA MapTileRow              ; C9B1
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
    LDA AttrTableCopy,Y         ; C9D8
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
    STA HitHalfWidth            ; C9F7
LC9F9:
    JSR MapScreenIndex          ; C9F9
    JSR MapMetatileOffset       ; C9FC
    JSR GetMapMetatile          ; C9FF
    LDA MapTileRow              ; CA02
    AND #$1F                    ; CA04
    TAX                         ; CA06
    LDA ($04),Y                 ; CA07
    STA MapColumnStrip,X        ; CA09
    INY                         ; CA0C
    INY                         ; CA0D
    INX                         ; CA0E
    LDA ($04),Y                 ; CA0F
    STA MapColumnStrip,X        ; CA11
    JSR SetMetatileAttribute_2  ; CA14
    INC MapTileRow              ; CA17
    INC MapTileRow              ; CA19
    LDA MapTileRow              ; CA1B
    CMP #$1E                    ; CA1D
    BNE LCA23                   ; CA1F
    LDA #$00                    ; CA21
LCA23:
    STA MapTileRow              ; CA23
    AND #$01                    ; CA25
    BNE LCA37                   ; CA27
    INC MapMetaRow              ; CA29
    LDA MapMetaRow              ; CA2B
    CMP #$10                    ; CA2D
    BCC LCA37                   ; CA2F
    LDA #$00                    ; CA31
    STA MapMetaRow              ; CA33
    INC MapScreenRow            ; CA35
LCA37:
    DEC HitHalfWidth            ; CA37
    BNE LC9F9                   ; CA39
    LDA MapScrollRequest        ; CA3B
    ORA #$20                    ; CA3D
    STA MapScrollRequest        ; CA3F
    LDA MapTileCol              ; CA41
    STA MapColPpuAddr           ; CA43
    LDA #$20                    ; CA45
    STA MapColPpuAddr+1         ; CA47
    LDA #$23                    ; CA49
    STA $01                     ; CA4B
    LDA MapTileCol              ; CA4D
    LSR A                       ; CA4F
    LSR A                       ; CA50
    CLC                         ; CA51
    ADC #$C0                    ; CA52
    STA $00                     ; CA54
    LDA #$08                    ; CA56
    STA $0F                     ; CA58
    LDA MapTileCol              ; CA5A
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
    LDA AttrTableCopy,Y         ; CA73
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
    LDA MapScreenRow            ; CA8D
    STA $00                     ; CA8F
    LDA MapWidth                ; CA91
    ASL A                       ; CA93
    STA $01                     ; CA94
    JSR Multiply8x8             ; CA96
    LDA MapScreenRow            ; CA99
    STA $03                     ; CA9B
    RTS                         ; CA9D
MapScreenIndex:
    LDA $02                     ; CA9E
    STA ScreenOffset            ; CAA0
    LDA MapScreenRow            ; CAA2
    CMP $03                     ; CAA4
    BEQ MapScreenIndexAddX      ; CAA6
    BCC LCAB8                   ; CAA8
    LDA ScreenOffset            ; CAAA
    CLC                         ; CAAC
    ADC MapWidth                ; CAAD
    CLC                         ; CAAF
    ADC MapWidth                ; CAB0
    STA ScreenOffset            ; CAB2
    JSR MapScreenIndexAddX      ; CAB4
    RTS                         ; CAB7
LCAB8:
    LDA ScreenOffset            ; CAB8
    SEC                         ; CABA
    SBC MapWidth                ; CABB
    SEC                         ; CABD
    SBC MapWidth                ; CABE
    STA ScreenOffset            ; CAC0
    JSR MapScreenIndexAddX      ; CAC2
    RTS                         ; CAC5
MapScreenIndexAddX:
    LDA MapScreenCol            ; CAC6
    ASL A                       ; CAC8
    CLC                         ; CAC9
    ADC ScreenOffset            ; CACA
    STA ScreenOffset            ; CACC
    RTS                         ; CACE
MapMetatileOffset:
    LDA MapMetaRow              ; CACF
    ASL A                       ; CAD1
    ASL A                       ; CAD2
    ASL A                       ; CAD3
    ASL A                       ; CAD4
    CLC                         ; CAD5
    ADC MapMetaCol              ; CAD6
    STA CurObjSlot              ; CAD8
    RTS                         ; CADA
GetMapMetatile:
    LDA ScreenOffset            ; CADB
    TAY                         ; CADD
    LDA (MapScreenTable),Y      ; CADE
    STA $04                     ; CAE0
    INY                         ; CAE2
    LDA (MapScreenTable),Y      ; CAE3
    STA $05                     ; CAE5
    LDY CurObjSlot              ; CAE7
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
    ADC MapMetatileTable        ; CB0D
    STA $04                     ; CB0F
    LDA $05                     ; CB11
    ADC MapMetatileTable+1      ; CB13
    STA $05                     ; CB15
    LDA MapTileRow              ; CB17
    AND #$01                    ; CB19
    ASL A                       ; CB1B
    TAY                         ; CB1C
    LDA MapTileCol              ; CB1D
    AND #$01                    ; CB1F
    BEQ LCB24                   ; CB21
    INY                         ; CB23
LCB24:
    RTS                         ; CB24
; data region $3CCB25-$3CCB32 (unused): never-run code from $CB25 (after the RTS at $CB24): LDA $17, TAY, LDA ($78),Y, STA $04, INY, LDA ($78),Y, STA $05, LDY $16 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives $CB25, and no decoded code branches into it
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $3CCB51-$3CCBA6 (unused): never-run code inside a routine whose bytes before $CB51 are identified: (operand of LDA $68), AND #$01, ASL, TAY, LDA $69, AND #$01, BEQ $CB5D, INY, LDA ($04),Y, PHA, INY, LDA ($04),Y, PHA, LDA $68, STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives $CB99, and no decoded code branches into it
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $3CCBC5-$3CCC0D (unused): never-run code inside a routine whose bytes before $CBC5 are identified: (operand of LDA $68), AND #$01, ASL, TAY, LDA $69, AND #$01, BEQ $CBD1, INY, LDA ($04),Y, PHA, INY, INY, LDA ($04),Y, PHA, LDA $68, STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04 ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives an address in it, and no decoded code branches into it
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 is $80: maps the map bank $81, runs the map scroller steps (ApplyMapScroll ...) and adds the speeds $7E/$7F to the camera $8C-$8F
    LDA MapScrollRequest        ; CC0E
    CMP #$00                    ; CC10
    BEQ LCC70                   ; CC12
    CMP #$FF                    ; CC14
    BEQ LCC70                   ; CC16
    CMP #$80                    ; CC18
    BNE LCC70                   ; CC1A
    LDA MapBank                 ; CC1C
    STA Addr8000Bank            ; CC1E
    JSR MapRom8000              ; CC20
    JSR UpdateScreenScrollFlags ; CC23
    JSR LimitMapScrollX         ; CC26
    JSR LimitMapScrollX_2       ; CC29
    JSR ApplyMapScroll          ; CC2C
    JSR DrawMapEdgeRight        ; CC2F
    JSR DrawMapEdgeLeft         ; CC32
    JSR DrawMapEdgeBottom       ; CC35
    JSR DrawMapEdgeTop          ; CC38
    JSR MoveMapCamera           ; CC3B
    LDA #$00                    ; CC3E
    STA $01                     ; CC40
    LDA MapSpeedY               ; CC42
    BPL LCC4A                   ; CC44
    LDA #$FF                    ; CC46
    STA $01                     ; CC48
LCC4A:
    LDA CameraY                 ; CC4A
    CLC                         ; CC4C
    ADC MapSpeedY               ; CC4D
    STA CameraY                 ; CC4F
    LDA CameraY+1               ; CC51
    ADC $01                     ; CC53
    STA CameraY+1               ; CC55
    LDA #$00                    ; CC57
    STA $01                     ; CC59
    LDA MapSpeedX               ; CC5B
    BPL LCC63                   ; CC5D
    LDA #$FF                    ; CC5F
    STA $01                     ; CC61
LCC63:
    LDA CameraX                 ; CC63
    CLC                         ; CC65
    ADC MapSpeedX               ; CC66
    STA CameraX                 ; CC68
    LDA CameraX+1               ; CC6A
    ADC $01                     ; CC6C
    STA CameraX+1               ; CC6E
LCC70:
    RTS                         ; CC70
ApplyMapScroll:
    LDA MapScrollFlags          ; CC71
    AND #$01                    ; CC73
    BEQ LCC91                   ; CC75
    LDA MapSpeedX               ; CC77
    CMP #$80                    ; CC79
    BCS LCC91                   ; CC7B
    LDA ScrollX                 ; CC7D
    CLC                         ; CC7F
    ADC MapSpeedX               ; CC80
    STA ScrollX                 ; CC82
    LSR A                       ; CC84
    LSR A                       ; CC85
    LSR A                       ; CC86
    CMP CamTileCol              ; CC87
    BEQ LCC91                   ; CC89
    LDA MapScrollRequest        ; CC8B
    ORA #$01                    ; CC8D
    STA MapScrollRequest        ; CC8F
LCC91:
    LDA MapScrollFlags          ; CC91
    AND #$02                    ; CC93
    BEQ LCCB1                   ; CC95
    LDA MapSpeedX               ; CC97
    CMP #$80                    ; CC99
    BCC LCCB1                   ; CC9B
    LDA ScrollX                 ; CC9D
    CLC                         ; CC9F
    ADC MapSpeedX               ; CCA0
    STA ScrollX                 ; CCA2
    LSR A                       ; CCA4
    LSR A                       ; CCA5
    LSR A                       ; CCA6
    CMP CamTileCol              ; CCA7
    BEQ LCCB1                   ; CCA9
    LDA MapScrollRequest        ; CCAB
    ORA #$02                    ; CCAD
    STA MapScrollRequest        ; CCAF
LCCB1:
    LDA MapScrollFlags          ; CCB1
    AND #$04                    ; CCB3
    BEQ LCCD7                   ; CCB5
    LDA MapSpeedY               ; CCB7
    CMP #$80                    ; CCB9
    BCS LCCD7                   ; CCBB
    LDA ScrollY                 ; CCBD
    CLC                         ; CCBF
    ADC MapSpeedY               ; CCC0
    CMP #$F0                    ; CCC2
    BCC LCCC8                   ; CCC4
    LDA #$00                    ; CCC6
LCCC8:
    STA ScrollY                 ; CCC8
    LSR A                       ; CCCA
    LSR A                       ; CCCB
    LSR A                       ; CCCC
    CMP CamTileRow              ; CCCD
    BEQ LCCD7                   ; CCCF
    LDA MapScrollRequest        ; CCD1
    ORA #$04                    ; CCD3
    STA MapScrollRequest        ; CCD5
LCCD7:
    LDA MapScrollFlags          ; CCD7
    AND #$08                    ; CCD9
    BEQ LCCFC                   ; CCDB
    LDA MapSpeedY               ; CCDD
    CMP #$80                    ; CCDF
    BCC LCCFC                   ; CCE1
    LDA ScrollY                 ; CCE3
    CLC                         ; CCE5
    ADC MapSpeedY               ; CCE6
    BCS LCCED                   ; CCE8
    SEC                         ; CCEA
    SBC #$10                    ; CCEB
LCCED:
    STA ScrollY                 ; CCED
    LSR A                       ; CCEF
    LSR A                       ; CCF0
    LSR A                       ; CCF1
    CMP CamTileRow              ; CCF2
    BEQ LCCFC                   ; CCF4
    LDA MapScrollRequest        ; CCF6
    ORA #$08                    ; CCF8
    STA MapScrollRequest        ; CCFA
LCCFC:
    RTS                         ; CCFC
MoveMapCamera:
    LDA MapScrollRequest        ; CCFD
    AND #$01                    ; CCFF
    BEQ LCD2E                   ; CD01
    INC CamTileCol              ; CD03
    LDA CamTileCol              ; CD05
    AND #$1F                    ; CD07
    STA CamTileCol              ; CD09
    AND #$01                    ; CD0B
    BNE LCD2E                   ; CD0D
    INC CamMetaCol              ; CD0F
    LDA CamMetaCol              ; CD11
    CMP #$10                    ; CD13
    BCC LCD2E                   ; CD15
    LDA #$00                    ; CD17
    STA CamMetaCol              ; CD19
    INC CamScreenCol            ; CD1B
    LDA MapWrap                 ; CD1D
    AND #$40                    ; CD20
    BEQ LCD2E                   ; CD22
    LDA CamScreenCol            ; CD24
    CMP MapWidth                ; CD26
    BNE LCD2E                   ; CD28
    LDA #$00                    ; CD2A
    STA CamScreenCol            ; CD2C
LCD2E:
    LDA MapScrollRequest        ; CD2E
    AND #$02                    ; CD30
    BEQ LCD62                   ; CD32
    DEC CamTileCol              ; CD34
    LDA CamTileCol              ; CD36
    AND #$1F                    ; CD38
    STA CamTileCol              ; CD3A
    AND #$01                    ; CD3C
    BEQ LCD62                   ; CD3E
    DEC CamMetaCol              ; CD40
    LDA CamMetaCol              ; CD42
    CMP #$FF                    ; CD44
    BCC LCD62                   ; CD46
    LDA #$0F                    ; CD48
    STA CamMetaCol              ; CD4A
    DEC CamScreenCol            ; CD4C
    LDA MapWrap                 ; CD4E
    AND #$40                    ; CD51
    BEQ LCD62                   ; CD53
    LDA CamScreenCol            ; CD55
    CMP #$FF                    ; CD57
    BNE LCD62                   ; CD59
    LDA MapWidth                ; CD5B
    SEC                         ; CD5D
    SBC #$01                    ; CD5E
    STA CamScreenCol            ; CD60
LCD62:
    LDA MapScrollRequest        ; CD62
    AND #$04                    ; CD64
    BEQ LCD97                   ; CD66
    INC CamTileRow              ; CD68
    LDA CamTileRow              ; CD6A
    CMP #$1E                    ; CD6C
    BNE LCD72                   ; CD6E
    LDA #$00                    ; CD70
LCD72:
    STA CamTileRow              ; CD72
    AND #$01                    ; CD74
    BNE LCD97                   ; CD76
    INC CamMetaRow              ; CD78
    LDA CamMetaRow              ; CD7A
    CMP #$10                    ; CD7C
    BCC LCD97                   ; CD7E
    LDA #$00                    ; CD80
    STA CamMetaRow              ; CD82
    INC CamScreenRow            ; CD84
    LDA MapWrap                 ; CD86
    AND #$80                    ; CD89
    BEQ LCD97                   ; CD8B
    LDA CamScreenRow            ; CD8D
    CMP MapHeight               ; CD8F
    BNE LCD97                   ; CD91
    LDA #$00                    ; CD93
    STA CamScreenRow            ; CD95
LCD97:
    LDA MapScrollRequest        ; CD97
    AND #$08                    ; CD99
    BEQ LCDCF                   ; CD9B
    DEC CamTileRow              ; CD9D
    LDA CamTileRow              ; CD9F
    CMP #$FF                    ; CDA1
    BNE LCDA7                   ; CDA3
    LDA #$1D                    ; CDA5
LCDA7:
    STA CamTileRow              ; CDA7
    AND #$01                    ; CDA9
    BEQ LCDCF                   ; CDAB
    DEC CamMetaRow              ; CDAD
    LDA CamMetaRow              ; CDAF
    CMP #$FF                    ; CDB1
    BCC LCDCF                   ; CDB3
    LDA #$0F                    ; CDB5
    STA CamMetaRow              ; CDB7
    DEC CamScreenRow            ; CDB9
    LDA MapWrap                 ; CDBB
    AND #$80                    ; CDBE
    BEQ LCDCF                   ; CDC0
    LDA CamScreenRow            ; CDC2
    CMP #$FF                    ; CDC4
    BNE LCDCF                   ; CDC6
    LDA MapHeight               ; CDC8
    SEC                         ; CDCA
    SBC #$01                    ; CDCB
    STA CamScreenRow            ; CDCD
LCDCF:
    RTS                         ; CDCF
DrawMapEdgeRight:
    LDA MapScrollRequest        ; CDD0
    AND #$01                    ; CDD2
    BEQ LCE0E                   ; CDD4
    LDA CamScreenRow            ; CDD6
    STA MapScreenRow            ; CDD8
    LDA CamScreenCol            ; CDDA
    STA MapScreenCol            ; CDDC
    LDA CamMetaRow              ; CDDE
    STA MapMetaRow              ; CDE0
    LDA CamMetaCol              ; CDE2
    CLC                         ; CDE4
    ADC #$10                    ; CDE5
    CMP #$10                    ; CDE7
    BCC LCDFC                   ; CDE9
    INC MapScreenCol            ; CDEB
    PHA                         ; CDED
    LDA MapScreenCol            ; CDEE
    CMP MapWidth                ; CDF0
    BNE LCDF8                   ; CDF2
    LDA #$00                    ; CDF4
    STA MapScreenCol            ; CDF6
LCDF8:
    PLA                         ; CDF8
    SEC                         ; CDF9
    SBC #$10                    ; CDFA
LCDFC:
    STA MapMetaCol              ; CDFC
    LDA CamTileRow              ; CDFE
    STA MapTileRow              ; CE00
    LDA CamTileCol              ; CE02
    CLC                         ; CE04
    ADC #$20                    ; CE05
    AND #$1F                    ; CE07
    STA MapTileCol              ; CE09
    JSR BuildMapColumn          ; CE0B
LCE0E:
    RTS                         ; CE0E
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; CE0F
    AND #$02                    ; CE11
    BEQ LCE30                   ; CE13
    LDA CamScreenRow            ; CE15
    STA MapScreenRow            ; CE17
    LDA CamScreenCol            ; CE19
    STA MapScreenCol            ; CE1B
    LDA CamMetaRow              ; CE1D
    STA MapMetaRow              ; CE1F
    LDA CamMetaCol              ; CE21
    STA MapMetaCol              ; CE23
    LDA CamTileRow              ; CE25
    STA MapTileRow              ; CE27
    LDA CamTileCol              ; CE29
    STA MapTileCol              ; CE2B
    JSR BuildMapColumn          ; CE2D
LCE30:
    RTS                         ; CE30
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; CE31
    AND #$04                    ; CE33
    BEQ LCE74                   ; CE35
    LDA CamScreenRow            ; CE37
    STA MapScreenRow            ; CE39
    LDA CamScreenCol            ; CE3B
    STA MapScreenCol            ; CE3D
    LDA CamMetaRow              ; CE3F
    CLC                         ; CE41
    ADC #$0F                    ; CE42
    CMP #$10                    ; CE44
    BCC LCE59                   ; CE46
    INC MapScreenRow            ; CE48
    PHA                         ; CE4A
    LDA MapScreenRow            ; CE4B
    CMP MapHeight               ; CE4D
    BNE LCE55                   ; CE4F
    LDA #$00                    ; CE51
    STA MapScreenRow            ; CE53
LCE55:
    PLA                         ; CE55
    SEC                         ; CE56
    SBC #$10                    ; CE57
LCE59:
    STA MapMetaRow              ; CE59
    LDA CamMetaCol              ; CE5B
    STA MapMetaCol              ; CE5D
    LDA CamTileRow              ; CE5F
    CLC                         ; CE61
    ADC #$1E                    ; CE62
    CMP #$1E                    ; CE64
    BCC LCE6B                   ; CE66
    SEC                         ; CE68
    SBC #$1E                    ; CE69
LCE6B:
    STA MapTileRow              ; CE6B
    LDA CamTileCol              ; CE6D
    STA MapTileCol              ; CE6F
    JSR BuildMapRow             ; CE71
LCE74:
    RTS                         ; CE74
DrawMapEdgeTop:
    LDA MapScrollRequest        ; CE75
    AND #$08                    ; CE77
    BEQ LCE96                   ; CE79
    LDA CamScreenRow            ; CE7B
    STA MapScreenRow            ; CE7D
    LDA CamScreenCol            ; CE7F
    STA MapScreenCol            ; CE81
    LDA CamMetaRow              ; CE83
    STA MapMetaRow              ; CE85
    LDA CamMetaCol              ; CE87
    STA MapMetaCol              ; CE89
    LDA CamTileRow              ; CE8B
    STA MapTileRow              ; CE8D
    LDA CamTileCol              ; CE8F
    STA MapTileCol              ; CE91
    JSR BuildMapRow             ; CE93
LCE96:
    RTS                         ; CE96
LimitMapScrollX:
; with CheckMapRightEdge, stops the X scroll speed $7F at the map's edge (same code as LimitMapScrollX in other games)
    LDA MapWrap                 ; CE97
    AND #$40                    ; CE9A
    BNE LCEDB                   ; CE9C
    LDA MapSpeedX               ; CE9E
    CMP #$80                    ; CEA0
    BCS LCEBD                   ; CEA2
    LDA #$10                    ; CEA4
    STA $0F                     ; CEA6
    JSR CheckMapRightEdge       ; CEA8
    BCC LCEBD                   ; CEAB
    LDA ScrollX                 ; CEAD
    AND #$0F                    ; CEAF
    BEQ LCEB9                   ; CEB1
    LDA MapScrollFlags          ; CEB3
    AND #$01                    ; CEB5
    BNE LCEBD                   ; CEB7
LCEB9:
    LDA #$00                    ; CEB9
    STA MapSpeedX               ; CEBB
LCEBD:
    LDA MapSpeedX               ; CEBD
    CMP #$80                    ; CEBF
    BCC LCEDB                   ; CEC1
    LDA CamScreenCol            ; CEC3
    BNE LCEDB                   ; CEC5
    LDA CamMetaCol              ; CEC7
    BNE LCEDB                   ; CEC9
    LDA ScrollX                 ; CECB
    AND #$0F                    ; CECD
    BEQ LCED7                   ; CECF
    LDA MapScrollFlags          ; CED1
    AND #$02                    ; CED3
    BNE LCEDB                   ; CED5
LCED7:
    LDA #$00                    ; CED7
    STA MapSpeedX               ; CED9
LCEDB:
    LDA MapWrap                 ; CEDB
    AND #$80                    ; CEDE
    BNE LCF1F                   ; CEE0
    LDA MapSpeedY               ; CEE2
    CMP #$80                    ; CEE4
    BCS LCF01                   ; CEE6
    LDA #$0F                    ; CEE8
    STA $0F                     ; CEEA
    JSR CheckMapBottomEdge      ; CEEC
    BCC LCF01                   ; CEEF
    LDA ScrollY                 ; CEF1
    AND #$0F                    ; CEF3
    BEQ LCEFD                   ; CEF5
    LDA MapScrollFlags          ; CEF7
    AND #$04                    ; CEF9
    BNE LCF01                   ; CEFB
LCEFD:
    LDA #$00                    ; CEFD
    STA MapSpeedY               ; CEFF
LCF01:
    LDA MapSpeedY               ; CF01
    CMP #$80                    ; CF03
    BCC LCF1F                   ; CF05
    LDA CamScreenRow            ; CF07
    BNE LCF1F                   ; CF09
    LDA CamMetaRow              ; CF0B
    BNE LCF1F                   ; CF0D
    LDA ScrollY                 ; CF0F
    AND #$0F                    ; CF11
    BEQ LCF1B                   ; CF13
    LDA MapScrollFlags          ; CF15
    AND #$08                    ; CF17
    BNE LCF1F                   ; CF19
LCF1B:
    LDA #$00                    ; CF1B
    STA MapSpeedY               ; CF1D
LCF1F:
    RTS                         ; CF1F
GetMapScreenInfo:
    LDA MapScreenRow            ; CF20
    STA $00                     ; CF22
    LDA MapWidth                ; CF24
    STA $01                     ; CF26
    JSR Multiply8x8             ; CF28
    LDA $02                     ; CF2B
    CLC                         ; CF2D
    ADC MapScreenCol            ; CF2E
    TAY                         ; CF30
    LDA (MapScreenInfoTable),Y  ; CF31
    RTS                         ; CF33
LimitMapScrollX_2:
; the second copy of the X scroll limit code (same code as LimitMapScrollX_2 in other games)
    LDA MapWrap                 ; CF34
    AND #$40                    ; CF37
    BNE LCFAA                   ; CF39
    LDA MapSpeedX               ; CF3B
    CMP #$80                    ; CF3D
    BCS LCF74                   ; CF3F
    LDA MapTileCol              ; CF41
    AND #$01                    ; CF43
    BEQ LCF74                   ; CF45
    LDA ScrollX                 ; CF47
    CLC                         ; CF49
    ADC MapSpeedX               ; CF4A
    LSR A                       ; CF4C
    LSR A                       ; CF4D
    LSR A                       ; CF4E
    CMP MapTileCol              ; CF4F
    BEQ LCF74                   ; CF51
    LDA #$11                    ; CF53
    STA $0F                     ; CF55
    JSR CheckMapRightEdge       ; CF57
    BCS LCF6B                   ; CF5A
    LDA MapMetaCol              ; CF5C
    CMP #$0F                    ; CF5E
    BCC LCF74                   ; CF60
    INC MapScreenCol            ; CF62
    JSR GetMapScreenInfo        ; CF64
    AND #$01                    ; CF67
    BNE LCF74                   ; CF69
LCF6B:
    LDA #$08                    ; CF6B
    SEC                         ; CF6D
    SBC ScrollX                 ; CF6E
    AND #$07                    ; CF70
    STA MapSpeedX               ; CF72
LCF74:
    LDA MapSpeedX               ; CF74
    CMP #$80                    ; CF76
    BCC LCFAA                   ; CF78
    LDA MapTileCol              ; CF7A
    AND #$01                    ; CF7C
    BNE LCFAA                   ; CF7E
    LDA ScrollX                 ; CF80
    CLC                         ; CF82
    ADC MapSpeedX               ; CF83
    LSR A                       ; CF85
    LSR A                       ; CF86
    LSR A                       ; CF87
    CMP MapTileCol              ; CF88
    BEQ LCFAA                   ; CF8A
    LDA MapScreenCol            ; CF8C
    ORA MapMetaCol              ; CF8E
    BEQ LCF9F                   ; CF90
    LDA MapMetaCol              ; CF92
    BNE LCFAA                   ; CF94
    DEC MapScreenCol            ; CF96
    JSR GetMapScreenInfo        ; CF98
    AND #$02                    ; CF9B
    BNE LCFAA                   ; CF9D
LCF9F:
    LDA ScrollX                 ; CF9F
    AND #$07                    ; CFA1
    EOR #$FF                    ; CFA3
    CLC                         ; CFA5
    ADC #$01                    ; CFA6
    STA MapSpeedX               ; CFA8
LCFAA:
    LDA MapWrap                 ; CFAA
    AND #$80                    ; CFAD
    BNE LD020                   ; CFAF
    LDA MapSpeedY               ; CFB1
    CMP #$80                    ; CFB3
    BCS LCFEA                   ; CFB5
    LDA MapTileRow              ; CFB7
    AND #$01                    ; CFB9
    BEQ LCFEA                   ; CFBB
    LDA ScrollY                 ; CFBD
    CLC                         ; CFBF
    ADC MapSpeedY               ; CFC0
    LSR A                       ; CFC2
    LSR A                       ; CFC3
    LSR A                       ; CFC4
    CMP MapTileRow              ; CFC5
    BEQ LCFEA                   ; CFC7
    LDA #$10                    ; CFC9
    STA $0F                     ; CFCB
    JSR CheckMapBottomEdge      ; CFCD
    BCS LCFE1                   ; CFD0
    LDA MapMetaRow              ; CFD2
    CMP #$0E                    ; CFD4
    BCC LCFEA                   ; CFD6
    INC MapScreenRow            ; CFD8
    JSR GetMapScreenInfo        ; CFDA
    AND #$04                    ; CFDD
    BNE LCFEA                   ; CFDF
LCFE1:
    LDA #$08                    ; CFE1
    SEC                         ; CFE3
    SBC ScrollY                 ; CFE4
    AND #$07                    ; CFE6
    STA MapSpeedY               ; CFE8
LCFEA:
    LDA MapSpeedY               ; CFEA
    CMP #$80                    ; CFEC
    BCC LD020                   ; CFEE
    LDA MapTileRow              ; CFF0
    AND #$01                    ; CFF2
    BNE LD020                   ; CFF4
    LDA ScrollY                 ; CFF6
    CLC                         ; CFF8
    ADC MapSpeedY               ; CFF9
    LSR A                       ; CFFB
    LSR A                       ; CFFC
    LSR A                       ; CFFD
    CMP MapTileRow              ; CFFE
    BEQ LD020                   ; D000
    LDA MapScreenRow            ; D002
    ORA MapMetaRow              ; D004
    BEQ LD015                   ; D006
    LDA MapMetaRow              ; D008
    BNE LD020                   ; D00A
    DEC MapScreenRow            ; D00C
    JSR GetMapScreenInfo        ; D00E
    AND #$08                    ; D011
    BNE LD020                   ; D013
LD015:
    LDA ScrollY                 ; D015
    AND #$07                    ; D017
    EOR #$FF                    ; D019
    CLC                         ; D01B
    ADC #$01                    ; D01C
    STA MapSpeedY               ; D01E
LD020:
    RTS                         ; D020
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D021
    STA MapScreenRow            ; D023
    LDA CamScreenCol            ; D025
    STA MapScreenCol            ; D027
    LDA CamMetaRow              ; D029
    STA MapMetaRow              ; D02B
    LDA CamMetaCol              ; D02D
    STA MapMetaCol              ; D02F
    LDA CamTileRow              ; D031
    STA MapTileRow              ; D033
    LDA CamTileCol              ; D035
    STA MapTileCol              ; D037
    LDA MapScrollFlags          ; D039
    AND #$50                    ; D03B
    BNE LD07D                   ; D03D
    LDA MapMetaRow              ; D03F
    BNE LD05E                   ; D041
    LDA MapTileRow              ; D043
    AND #$01                    ; D045
    BNE LD05E                   ; D047
    LDA ScrollY                 ; D049
    AND #$07                    ; D04B
    BNE LD05E                   ; D04D
    LDA MapScrollFlags          ; D04F
    AND #$03                    ; D051
    STA MapScrollFlags          ; D053
    JSR GetMapScreenInfo        ; D055
    AND #$0C                    ; D058
    ORA MapScrollFlags          ; D05A
    STA MapScrollFlags          ; D05C
LD05E:
    LDA MapMetaCol              ; D05E
    BNE LD07D                   ; D060
    LDA MapTileCol              ; D062
    AND #$01                    ; D064
    BNE LD07D                   ; D066
    LDA ScrollX                 ; D068
    AND #$07                    ; D06A
    BNE LD07D                   ; D06C
    LDA MapScrollFlags          ; D06E
    AND #$0C                    ; D070
    STA MapScrollFlags          ; D072
    JSR GetMapScreenInfo        ; D074
    AND #$03                    ; D077
    ORA MapScrollFlags          ; D079
    STA MapScrollFlags          ; D07B
LD07D:
    RTS                         ; D07D
CheckMapRightEdge:
    LDA CamScreenCol            ; D07E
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
    ADC CamMetaCol              ; D099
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
    SBC MapRightLimit           ; D0B3
    LDA $01                     ; D0B5
    SBC MapRightLimit+1         ; D0B7
    RTS                         ; D0B9
CheckMapBottomEdge:
    LDA CamScreenRow            ; D0BA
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
    ADC CamMetaRow              ; D0D5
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
    SBC MapBottomLimit          ; D0EF
    LDA $01                     ; D0F1
    SBC MapBottomLimit+1        ; D0F3
    RTS                         ; D0F5
SetMetatileAttribute:
    LDA MapTileRow              ; D0F6
    AND #$1C                    ; D0F8
    ASL A                       ; D0FA
    ASL A                       ; D0FB
    ASL A                       ; D0FC
    ORA MapTileCol              ; D0FD
    LSR A                       ; D0FF
    LSR A                       ; D100
    TAX                         ; D101
    LDA MapTileCol              ; D102
    AND #$02                    ; D104
    LSR A                       ; D106
    LSR A                       ; D107
    PHP                         ; D108
    LDA MapTileRow              ; D109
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
    LDA AttrTableCopy,X         ; D118
    AND LD164,Y                 ; D11B
    ORA LD154,Y                 ; D11E
    STA AttrTableCopy,X         ; D121
    RTS                         ; D124
SetMetatileAttribute_2:
    LDA MapTileRow              ; D125
    AND #$1C                    ; D127
    ASL A                       ; D129
    ASL A                       ; D12A
    ASL A                       ; D12B
    ORA MapTileCol              ; D12C
    LSR A                       ; D12E
    LSR A                       ; D12F
    TAX                         ; D130
    LDA MapTileCol              ; D131
    AND #$02                    ; D133
    LSR A                       ; D135
    LSR A                       ; D136
    PHP                         ; D137
    LDA MapTileRow              ; D138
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
    LDA AttrTableCopy,X         ; D147
    AND LD164,Y                 ; D14A
    ORA LD154,Y                 ; D14D
    STA AttrTableCopy,X         ; D150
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
    LDA MapScrollRequest        ; D175
    CMP #$80                    ; D177
    BNE LD174                   ; D179
    LDA MapBank                 ; D17B
    STA Addr8000Bank            ; D17D
    JSR MapRom8000              ; D17F
LD182:
    LDA MapNumber               ; D182
    ASL A                       ; D184
    TAY                         ; D185
    LDA LC08F,Y                 ; D186
    STA $02                     ; D189
    LDA LC08F+1,Y               ; D18B
    STA $03                     ; D18E
    BCC LD19C                   ; D190
    LDA LC18F,Y                 ; D192
    STA $02                     ; D195
    LDA LC18F+1,Y               ; D197
    STA $03                     ; D19A
LD19C:
    LDY #$04                    ; D19C
    LDA ($02),Y                 ; D19E
    STA $04                     ; D1A0
    INY                         ; D1A2
    LDA ($02),Y                 ; D1A3
    STA $05                     ; D1A5
    LDA MapObjectIndex          ; D1A7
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
    STA SpawnType               ; D1D6
    INY                         ; D1D9
    LDA ($02),Y                 ; D1DA
    STA SpawnAction             ; D1DC
    INY                         ; D1DF
    LDA ($02),Y                 ; D1E0
    STA SpawnAnimSet            ; D1E2
    INY                         ; D1E5
    LDA ($02),Y                 ; D1E6
    STA SpawnAngle              ; D1E8
    INY                         ; D1EB
    LDA ($02),Y                 ; D1EC
    STA SpawnY                  ; D1EE
    INY                         ; D1F1
    LDA ($02),Y                 ; D1F2
    STA SpawnYHi                ; D1F4
    INY                         ; D1F7
    LDA ($02),Y                 ; D1F8
    STA SpawnX                  ; D1FA
    INY                         ; D1FD
    LDA ($02),Y                 ; D1FE
    STA SpawnXHi                ; D200
    INY                         ; D203
    LDA ($02),Y                 ; D204
    STA SpawnHitClass           ; D206
    INY                         ; D209
    LDA ($02),Y                 ; D20A
    STA SpawnFlags              ; D20C
    INY                         ; D20F
    LDA ($02),Y                 ; D210
    STA SpawnHealth             ; D212
    INY                         ; D215
    LDA ($02),Y                 ; D216
    STA SpawnDamage             ; D218
    INY                         ; D21B
    LDA ($02),Y                 ; D21C
    STA SpawnProBank            ; D21E
    INY                         ; D221
    LDA ($02),Y                 ; D222
    STA SpawnFrameBank          ; D224
    INY                         ; D227
    LDA ($02),Y                 ; D228
    STA SpawnSpriteAttr         ; D22A
    INY                         ; D22D
    LDA ($02),Y                 ; D22E
    STA SpawnByte15             ; D230
    LDA SpawnY                  ; D233
    SEC                         ; D236
    SBC CameraY                 ; D237
    LDA SpawnYHi                ; D239
    SBC CameraY+1               ; D23C
    BNE LD25E                   ; D23E
    LDA SpawnX                  ; D240
    SEC                         ; D243
    SBC CameraX                 ; D244
    LDA SpawnXHi                ; D246
    SBC CameraX+1               ; D249
    BNE LD25E                   ; D24B
    LDA SpawnHitClass           ; D24D
    AND #$3F                    ; D250
    STA SpawnHitClass           ; D252
    JSR SpawnMapRecord          ; D255
    INC MapObjectIndex          ; D258
    JMP LD182                   ; D25B
LD25E:
    RTS                         ; D25E
SpawnMapRecord:
; JumpTableA on bits 4-5 of the record's $0C0A to one of the three slot-range spawners below
    LDA SpawnHitClass           ; D25F
    AND #$30                    ; D262
    LSR A                       ; D264
    LSR A                       ; D265
    LSR A                       ; D266
    LSR A                       ; D267
    JSR JumpTableA              ; D268
; data region $3CD26B-$3CD272 (unused): the four words $D273, $D28A, $D28A, $D2A1 (SpawnMapRecordSlots1to13, SpawnMapRecordSlot15 twice, SpawnMapRecordSlot14) after JSR JumpTableA at $D268 in the library routine SpawnMapRecord ($D25F, index bits 4-5 of SpawnHitClass); SpawnMapRecord is called only at $D255 in the kernel's map-object loop, which never runs in Surf's Up (no byte of $D1E0-$D25E was executed in recorded play)
    .word SpawnMapRecordSlots1to13; D26B
    .word SpawnMapRecordSlot15  ; D26D
    .word SpawnMapRecordSlot15  ; D26F
    .word SpawnMapRecordSlot14  ; D271
SpawnMapRecordSlots1to13:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlots1to13
    LDA SpawnHitClass           ; D273
    AND #$0F                    ; D276
    STA SpawnHitClass           ; D278
    LDA #$02                    ; D27B
    STA $04                     ; D27D
    LDA #$0C                    ; D27F
    STA $05                     ; D281
    JSR EmptyRoutine            ; D283
    JSR SpawnObjectSlots1to13   ; D286
    RTS                         ; D289
SpawnMapRecordSlot15:
; keeps the low 6 bits of $0C0A, record at $0C02, SpawnObjectSlot15
    LDA SpawnHitClass           ; D28A
    AND #$3F                    ; D28D
    STA SpawnHitClass           ; D28F
    LDA #$02                    ; D292
    STA $04                     ; D294
    LDA #$0C                    ; D296
    STA $05                     ; D298
    JSR EmptyRoutine            ; D29A
    JSR SpawnObjectSlot15       ; D29D
    RTS                         ; D2A0
SpawnMapRecordSlot14:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlot14
    LDA SpawnHitClass           ; D2A1
    AND #$0F                    ; D2A4
    STA SpawnHitClass           ; D2A6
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
    LDA ObjHitBottom,X          ; D2BF
    CLC                         ; D2C2
    ADC ObjHitTop,X             ; D2C3
    LSR A                       ; D2C6
    STA $0E                     ; D2C7
    LDA EVTYPosiL,X             ; D2C9
    SEC                         ; D2CC
    SBC ObjHitTop,X             ; D2CD
    STA HitCenterY              ; D2D0
    LDA ObjYHi,X                ; D2D2
    SBC #$00                    ; D2D5
    STA HitCenterY+1            ; D2D7
    LDA HitCenterY              ; D2D9
    CLC                         ; D2DB
    ADC $0E                     ; D2DC
    STA HitCenterY              ; D2DE
    LDA HitCenterY+1            ; D2E0
    ADC #$00                    ; D2E2
    STA HitCenterY+1            ; D2E4
    RTS                         ; D2E6
HitCenterXOfX:
    LDA ObjHitRight,X           ; D2E7
    CLC                         ; D2EA
    ADC ObjHitLeft,X            ; D2EB
    LSR A                       ; D2EE
    STA HitHalfWidth            ; D2EF
    LDA EVTXPosiL,X             ; D2F1
    SEC                         ; D2F4
    SBC ObjHitLeft,X            ; D2F5
    STA HitCenterX              ; D2F8
    LDA ObjXHi,X                ; D2FA
    SBC #$00                    ; D2FD
    STA HitCenterX+1            ; D2FF
    LDA HitCenterX              ; D301
    CLC                         ; D303
    ADC HitHalfWidth            ; D304
    STA HitCenterX              ; D306
    LDA HitCenterX+1            ; D308
    ADC #$00                    ; D30A
    STA HitCenterX+1            ; D30C
    RTS                         ; D30E
HitCenterOfY:
    JSR HitCenterYOfY           ; D30F
    JSR HitCenterXOfY           ; D312
    RTS                         ; D315
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; D316
    CLC                         ; D319
    ADC ObjHitTop,Y             ; D31A
    LSR A                       ; D31D
    STA $00                     ; D31E
    LDA EVTYPosiL,Y             ; D320
    SEC                         ; D323
    SBC ObjHitTop,Y             ; D324
    STA $06                     ; D327
    LDA ObjYHi,Y                ; D329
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
    LDA ObjHitRight,Y           ; D33E
    CLC                         ; D341
    ADC ObjHitLeft,Y            ; D342
    LSR A                       ; D345
    STA $04                     ; D346
    LDA EVTXPosiL,Y             ; D348
    SEC                         ; D34B
    SBC ObjHitLeft,Y            ; D34C
    STA $02                     ; D34F
    LDA ObjXHi,Y                ; D351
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
    LDA HitHalfWidth            ; D36D
    CLC                         ; D36F
    ADC $04                     ; D370
    STA $04                     ; D372
    LDA HitCenterY              ; D374
    SEC                         ; D376
    SBC $06                     ; D377
    STA $06                     ; D379
    LDA HitCenterY+1            ; D37B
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
    LDA HitCenterX              ; D394
    SEC                         ; D396
    SBC $02                     ; D397
    STA $02                     ; D399
    LDA HitCenterX+1            ; D39B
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
    STA ObjHitBy,Y              ; D3CC
    TYA                         ; D3CF
    ORA #$40                    ; D3D0
    STA ObjHitBy,X              ; D3D2
    LDA ObjHealth,X             ; D3D5
    CMP #$FF                    ; D3D8
    BEQ LD3E7                   ; D3DA
    SEC                         ; D3DC
    SBC ObjDamage,Y             ; D3DD
    BCS LD3E4                   ; D3E0
    LDA #$00                    ; D3E2
LD3E4:
    STA ObjHealth,X             ; D3E4
LD3E7:
    LDA ObjHealth,Y             ; D3E7
    CMP #$FF                    ; D3EA
    BEQ LD3F9                   ; D3EC
    SEC                         ; D3EE
    SBC ObjDamage,X             ; D3EF
    BCS LD3F6                   ; D3F2
    LDA #$00                    ; D3F4
LD3F6:
    STA ObjHealth,Y             ; D3F6
LD3F9:
    RTS                         ; D3F9
    LDX #$00                    ; D3FA
LD3FC:
    LDA ObjHitClass,X           ; D3FC
    AND #$0F                    ; D3FF
    BEQ LD426                   ; D401
    JSR HitCenterOfX            ; D403
    LDY #$0F                    ; D406
LD408:
    TYA                         ; D408
    EOR FrameCounter            ; D409
    AND #$01                    ; D40B
    BNE LD421                   ; D40D
    LDA ObjHitClass,Y           ; D40F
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
    LDA ObjHitClass,X           ; D42E
    AND #$0F                    ; D431
    BEQ LD458                   ; D433
    JSR HitCenterOfX            ; D435
    LDY #$01                    ; D438
LD43A:
    TYA                         ; D43A
    EOR FrameCounter            ; D43B
    AND #$01                    ; D43D
    BNE LD453                   ; D43F
    LDA ObjHitClass,Y           ; D441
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
    LDA ObjHitClass,X           ; D460
    AND #$0F                    ; D463
    BEQ LD48A                   ; D465
    JSR HitCenterOfX            ; D467
    LDY #$0E                    ; D46A
LD46C:
    TYA                         ; D46C
    EOR FrameCounter            ; D46D
    AND #$01                    ; D46F
    BNE LD485                   ; D471
    LDA ObjHitClass,Y           ; D473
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
; data region $3CD490-$3CD491 (unused): never-run code from $D490 (after the RTS at $D48F): LDX #$01 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives $D490, and no decoded code branches into it
    .byte $A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2,$A0,$0F,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$0F,$D3,$20
    .byte $66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2,$E8,$E0
; data region $3CD4BE-$3CD4C3 (unused): never-run code inside a routine whose bytes before $D4BE are identified: (operand of CPX #$0E), BNE $D492, RTS, LDX #$01 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives $D4C2, and no decoded code branches into it
    .byte $0E,$D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$B8,$D2
    .byte $A0,$0E,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B
    .byte $20,$0F,$D3,$20,$66,$D3,$90,$03,$20,$C9,$D3,$C8,$C0,$0F,$D0,$E2
    .byte $E8,$E0
; data region $3CD4F0-$3CD52D (unused): never-run code inside a routine whose bytes before $D4F0 are identified: (operand of CPX #$0E), BNE $D4C4, RTS, LDX #$00, LDA $09D0,X, AND #$0F, BEQ $D52B, LDA #$FF, STA $0BE0,X, JSR $D2B8, LDY #$0F, LDA $09D0,Y, AND #$0F, BEQ $D526, LDA #$FF, STA $0BE0,Y, JSR $D30F, JSR $D366, BCC $D526, JSR $D3C9 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives $D4F4, and no decoded code branches into it
    .byte $0E,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D
    .byte $E0,$0B,$20,$B8,$D2,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF
    .byte $99,$E0,$0B,$20,$0F,$D3,$20,$66,$D3,$90,$0B,$20,$C9,$D3,$98,$9D
    .byte $E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
; data region $3CD52E-$3CD530 (unused): bank 1E6 $D52E-$D530: BNE $D4F6 / RTS, the last 3 bytes of the never-run hit-check loop that the line before identifies (LDX #$00 at $D4F4 ... CPX #$01); they follow CPX #$01 at $D52C on its instruction boundary, and no operand, word or immediate pair in banks 1E0-1E7 gives $D52E or $D530
    .byte $D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; D531
LD533:
    LDA ObjHitBy,X              ; D533
    AND #$40                    ; D536
    BEQ LD542                   ; D538
    LDA ObjHitBy,X              ; D53A
    AND #$BF                    ; D53D
    STA ObjHitBy,X              ; D53F
LD542:
    INX                         ; D542
    CPX #$10                    ; D543
    BNE LD533                   ; D545
    RTS                         ; D547
SilenceSquare1:
    LDA #$30                    ; D548
    STA SQ1_VOL                 ; D54A
    STA Sq1VolCopy              ; D54D
    LDA #$7F                    ; D550
    STA SQ1_SWEEP               ; D552
    STA Sq1SweepCopy            ; D555
    LDA #$00                    ; D558
    STA SQ1_LO                  ; D55A
    STA Sq1LoCopy               ; D55D
    LDA #$00                    ; D560
    STA SQ1_HI                  ; D562
    STA Sq1HiCopy               ; D565
    RTS                         ; D568
; data region $3CD569-$3CD569 (unused): bank 1E6 $D569: the opcode of LDA $0550 that begins the routine at $D569 (copies $0550 to $054F, then negates the speed of object 0), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1E0-1E7 gives $D569. Its only read flag is the dummy read after the RTS at $D568
    .byte $AD
; data region $3CD56A-$3CD583 (unused): never-run code inside a routine whose bytes before $D56A are identified: (operand of LDA $0550), STA $054F, LDX #$00, LDA $0920,X, EOR #$FF, CLC, ADC #$01, STA $01, LDA $0910,X, EOR #$FF, ADC #$00, STA $00 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives an address in it, and no decoded code branches into it
    .byte $50,$05,$8D,$4F,$05,$A2,$00,$BD,$20,$09,$49,$FF,$18,$69,$01,$85
    .byte $01,$BD,$10,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D584
    ROR $00                     ; D586
    LSR $01                     ; D588
    ROR $00                     ; D58A
    LSR $01                     ; D58C
    ROR $00                     ; D58E
    LDA $00                     ; D590
    STA NegSpeedEighth          ; D592
    RTS                         ; D595
; data region $3CD596-$3CD5A6 (unused): never-run code from $D596 (after the RTS at $D595): LDY #$00, LDA $0840,X, SEC, SBC $0840,Y, STA $00, LDA $0850,X, SBC $0850,Y (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 1E0-1E7 outside this run gives $D596, and no decoded code branches into it
    .byte $A0,$00,$BD,$40,$08,$38,$F9,$40,$08,$85,$00,$BD,$50,$08,$F9,$50
    .byte $08,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00,$A5,$01
    .byte $49,$FF,$69,$00,$85,$01,$A5,$01,$D0
; data region $3CD5BF-$3CD644 (unused): never-run code (a small sound-effect engine that writes $4000-$4003 directly, with its variables at $0550-$056B, like the one in Free Throws $13E:$D967): the operand of BNE at $D5BE, LDA $00, CMP #$48, BCS, STA $0551, JSR $D5CD, RTS; routines that set flags in $0555 and call $D90E with effect numbers 1, 1, 3, 4, 5, 6 ($D5CD, $D5DB, $D5E9, $D5FD, $D60B, $D611, $D61F; RTS at $D5CC, $D5DA, $D5E8, $D5FC, $D60A, $D610, $D61E, $D62C, $D62D) and the dispatcher $D62E (JSR $D935; unless $056B or bit 7 of $0555 is set, JSR JumpTableA on $0555 & $7F); decodes with legal opcodes; the only words or JSR operands for these entries are inside the engine
    .byte $0C,$A5,$00,$C9,$48,$B0,$06,$8D,$51,$05,$20,$CD,$D5,$60,$AD,$6B
    .byte $05,$D0,$08,$AD,$55,$05,$09,$01,$8D,$55,$05,$60,$AD,$55,$05,$09
    .byte $80,$8D,$55,$05,$A9,$01,$20,$0E,$D9,$60,$AD,$55,$05,$09,$80,$8D
    .byte $55,$05,$A5,$26,$29,$0F,$D0,$05,$A9,$01,$20,$0E,$D9,$60,$AD,$55
    .byte $05,$09,$80,$8D,$55,$05,$A9,$03,$20,$0E,$D9,$60,$A9,$04,$20,$0E
    .byte $D9,$60,$AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$05,$20,$0E,$D9,$60
    .byte $AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$06,$20,$0E,$D9,$60,$60,$20
    .byte $35,$D9,$AD,$6B,$05,$D0,$F7,$AD,$55,$05,$29,$80,$D0,$F0,$AD,$55
    .byte $05,$29,$7F,$20,$49,$E1
; data region $3CD645-$3CD648 (unused): the two words $D649 and $D89C after JSR JumpTableA at $D642 in the never-run effect dispatcher $D62E (index $0555 & $7F)
    .byte $49,$D6,$9C,$D8
; data region $3CD649-$3CD69A (unused): never-run code of the same effect engine: $D649 (entry 0 of the dispatcher: square 1 sweep tone from the tables $D69C/$D79C indexed by $054F / 2, scaled by $D67D: $4000 = $BF, $4001 = $7F, $4002/$4003; RTS $D67C) and $D67D (A / 4 times ($0550 & 3) + 1 into $0554; its RTS at $D69B is identified)
    .byte $AD,$4F,$05,$4A,$AA,$BD,$9C,$D6,$38,$FD,$9D,$D6,$20,$7D,$D6,$A9
    .byte $BF,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$BD,$9C,$D6,$38,$ED,$54,$05
    .byte $8D,$02,$40,$BD,$9C,$D7,$E9,$00,$CD,$59,$05,$F0,$06,$8D,$03,$40
    .byte $8D,$59,$05,$60,$8D,$54,$05,$AD,$50,$05,$29,$03,$A8,$4E,$54,$05
    .byte $4E,$54,$05,$AD,$54,$05,$88,$30,$06,$18,$6D,$54,$05,$90,$F7,$8D
    .byte $54,$05,$60,$7E,$63,$48,$2D,$12,$F8,$DF,$C6,$AD,$94,$7C,$64,$4D
    .byte $36,$1F,$08,$F2,$DC,$C7,$B2,$9D,$88,$74,$60,$4C,$38,$25,$12,$00
    .byte $ED,$DB,$C9,$B8,$A6,$95,$85,$74,$64,$53,$44,$34,$24,$15,$06,$F7
    .byte $E9,$DA,$CC,$BE,$B1,$A3,$96,$88,$7B,$6F,$62,$56,$49,$3D,$31,$26
    .byte $1A,$0F,$03,$F8,$ED,$E3,$D8,$CE,$C3,$B9,$AF,$A5,$9B,$92,$88,$7F
    .byte $76,$6D,$64,$5B,$52,$4A,$42,$39,$31,$29,$21,$19,$11,$0A,$02,$FB
    .byte $F4,$EC,$E5,$DE,$D8,$D1,$CA,$C3,$BD,$B7,$B0,$AA,$A4,$9E,$98,$92
    .byte $8C,$87,$81,$7B,$76,$71,$6B,$66,$61,$5C,$57,$52,$4D,$48,$43,$3F
    .byte $3A,$36,$31,$2D,$28,$24,$20,$1C,$18,$14,$10,$0C,$08,$04,$00,$FD
    .byte $F9,$F5,$F2,$EE,$EB,$E8,$E4,$E1,$DE,$DB,$D7,$D4,$D1,$CE,$CB,$C8
    .byte $C5,$C3,$C0,$BD,$BA,$B8,$B5,$B2,$B0,$AD,$AB,$A8,$A6,$A3,$A1,$9F
    .byte $9C,$9A,$98,$96,$93,$91,$8F,$8D,$8B,$89,$87,$85,$83,$81,$7F,$7E
    .byte $7C,$7A,$78,$76,$75,$73,$71,$70,$6E,$6D,$6B,$69,$68,$66,$65,$63
    .byte $62,$61,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$07,$07,$07,$07,$07,$06,$06,$06,$06,$06,$06,$06,$06
    .byte $06,$06,$06,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
; data region $3CD89C-$3CD8C4 (unused): never-run code: entry 1 of the effect dispatcher $D62E (word at $D647): LDX $0551, $4000 from the table $D8C6,X, $4001 = $7F, $4002 = $48 - $0551 + $AC, $4003 = 1 unless $0559 is already 1; RTS at $D8C5 identified
    .byte $AE,$51,$05,$BD,$C6,$D8,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$A9,$48
    .byte $38,$ED,$51,$05,$18,$69,$AC,$8D,$02,$40,$AD,$59,$05,$C9,$01,$F0
    .byte $08,$A9,$01,$8D,$03,$40,$8D,$59,$05,$60,$B1,$B1,$B2,$B2,$B3,$B3
    .byte $B4,$B4,$B5,$B5,$B6,$B6,$B7,$B7,$B8,$B8,$B9,$B9,$BA,$BA,$BB,$BB
    .byte $BC,$BC,$BD,$BD,$BE,$BE,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BC,$B8
    .byte $B4,$B0,$48
; data region $3CD90F-$3CD9BD (unused): never-run code of the same effect engine: the rest of $D90E (PHA; unless an effect plays ($056B), start effect A: pointer from the table $D9BE into $0552/$0553, $056A = 1; RTS $D932/$D934), $D935 (step the effect: each byte from ($04) either sets a square period from the table $DA32/$DA33, a wait, or a register value for $4000,X; RTS $D94E/$D990/$D9AA/$D9B0) and $D9B1 (advance the pointer; RTS $D9BD); called only from the never-run code above (JSR $D90E at $D5E5 ... $D629, JSR $D935 at $D62E)
    .byte $AD,$6B,$05,$D0,$1F,$68,$8D,$6B,$05,$98,$48,$AD,$6B,$05,$0A,$A8
    .byte $B9,$BE,$D9,$8D,$52,$05,$B9,$BF,$D9,$8D,$53,$05,$A9,$01,$8D,$6A
    .byte $05,$68,$A8,$60,$68,$60,$AD,$52,$05,$85,$04,$AD,$53,$05,$85,$05
    .byte $AD,$6B,$05,$F0,$6C,$AD,$6A,$05,$F0,$62,$CE,$6A,$05,$F0,$04,$60
    .byte $20,$B1,$D9,$A0,$00,$B1,$04,$29,$C0,$F0,$28,$38,$E9,$40,$4A,$4A
    .byte $4A,$4A,$AA,$B1,$04,$29,$3F,$0A,$A8,$B9,$33,$DA,$9D,$02,$40,$9D
    .byte $58,$05,$B9,$32,$DA,$DD,$59,$05,$F0,$D6,$9D,$03,$40,$9D,$59,$05
    .byte $4C,$4F,$D9,$B1,$04,$29,$20,$D0,$09,$B1,$04,$8D,$6A,$05,$20,$B1
    .byte $D9,$60,$B1,$04,$29,$10,$D0,$13,$B1,$04,$29,$0F,$AA,$20,$B1,$D9
    .byte $B1,$04,$9D,$00,$40,$9D,$56,$05,$4C,$4F,$D9,$60,$A9,$00,$8D,$6B
    .byte $05,$60,$EE,$52,$05,$E6,$04,$D0,$05,$EE,$53,$05,$E6,$05,$60
; data region $3CD9BE-$3CD9DA (unused): the effect pointer table of the never-run effect engine: 8 words ($D9CE, $D9CF, $D9E1, $D9F2, $D9FF, $DA0C, $DA25, $DA18) read by $D91F/$D925 (LDA $D9BE,Y / $D9BF,Y, Y = effect*2), then the first bytes of effects 0 and 1 at $D9CE-$D9DA (the rest of the effect data after them is a copy of data read in the shared engine)
    .incbin "baserom.bin", $3CD9BE, $0642   ; never accessed in recorded play
