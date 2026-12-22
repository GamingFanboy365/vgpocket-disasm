; Fun Moves -- bank $0FE, file $1FC000-$1FDFFF, CPU $C000-$DFFF
; code 4872 bytes, CPU data 633, graphics 0, untouched 6252
.segment "BANK_0FE"

    .byte $1C
LC001:
    .addr LC009                 ; C001
    .addr LC095                 ; C003
    .addr LC121                 ; C005
    .addr LC1AD                 ; C007
LC009:
    .byte $01,$12,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC015                 ; C013
LC015:
    .byte $0E,$00,$03,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0A,$00,$19,$00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $16,$00,$35,$00,$24,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0E,$00,$28,$00,$0E,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC095:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$02,$00
    .addr LC0A1                 ; C09F
LC0A1:
    .byte $03,$00,$12,$00,$0E,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$28,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $35,$00,$24,$00,$37,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC101:
    .byte $38
LC102:
    .byte $00,$3B,$00,$0A,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC121:
    .byte $00,$02,$10,$0F,$0C,$0E,$00,$00,$04,$00
    .addr LC12D                 ; C12B
LC12D:
    .byte $0E,$00,$0E,$00,$0E,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0A,$00,$19,$00,$0E,$00,$3B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0E,$00,$35,$00,$24,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $27,$00,$28,$00,$38,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC1AD:
    .byte $01,$02,$20,$0F,$14,$16,$00,$00,$05,$00
    .addr LC1B9                 ; C1B7
LC1B9:
    .byte $0E,$00,$03,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0A,$00,$19,$00,$2A,$00,$3B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$35,$00,$24,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$28,$00,$38,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC239:
    LDA #$00                    ; C239
    STA MapSpeedY               ; C23B
    LDA #$00                    ; C23D
    STA MapSpeedX               ; C23F
    LDA #$80                    ; C241
    STA MapScrollRequest        ; C243
    LDA PadHeld                 ; C245
    AND #$01                    ; C247
    BEQ LC24F                   ; C249
    LDA #$02                    ; C24B
    STA MapSpeedX               ; C24D
LC24F:
    LDA PadHeld                 ; C24F
    AND #$02                    ; C251
    BEQ LC259                   ; C253
    LDA #$FE                    ; C255
    STA MapSpeedX               ; C257
LC259:
    LDA PadHeld                 ; C259
    AND #$04                    ; C25B
    BEQ LC263                   ; C25D
    LDA #$02                    ; C25F
    STA MapSpeedY               ; C261
LC263:
    LDA PadHeld                 ; C263
    AND #$08                    ; C265
    BEQ LC26D                   ; C267
    LDA #$FE                    ; C269
    STA MapSpeedY               ; C26B
LC26D:
    RTS                         ; C26D
RunStateMachine:
; JumpTableA on StateMajor >> 4 (StateMajor0-6); first an unused read of $8000 and RandomNext while PadHeld bits 0-1 are set
    LDA $8000                   ; C26E
    LDA PadHeld                 ; C271
    AND #$03                    ; C273
    BEQ LC27A                   ; C275
    JSR RandomNext              ; C277
LC27A:
    LDA StateMajor              ; C27A
    LSR A                       ; C27C
    LSR A                       ; C27D
    LSR A                       ; C27E
    LSR A                       ; C27F
    JSR JumpTableA              ; C280
    .word StateMajor0           ; C283
    .word StateMajor1           ; C285
    .word StateMajor2           ; C287
    .word StateMajor3           ; C289
    .word StateMajor4           ; C28B
; data region $1FC28D-$1FC290 (table): bank 0FE: entries 5-6 (StateMajor5 $C3xx, StateMajor6) of the JumpTableA table at $C283 (7 words up to StateMajor0 $C291), read by JumpTableA with StateMajor >> 4
    .word StateMajor5           ; C28D
    .word StateMajor6           ; C28F
StateMajor0:
    LDA #$A0                    ; C291
    STA PPUCTRL_Shadow          ; C293
    LDA PPUMASK_Shadow          ; C295
    ORA #$1E                    ; C297
    STA PPUMASK_Shadow          ; C299
    LDA #$40                    ; C29B
    STA Reg2010_Shadow          ; C29D
    JSR ClearAllObjects         ; C29F
    LDA #$10                    ; C2A2
    JSR SetStateMajor           ; C2A4
    LDA #$FE                    ; C2A7
    STA SndRequest              ; C2A9
    RTS                         ; C2AC
StateMajor1:
    LDA #$20                    ; C2AD
    JSR SetStateMajor           ; C2AF
    RTS                         ; C2B2
StateMajor2:
    LDA #$40                    ; C2B3
    JSR SetStateMajor           ; C2B5
    RTS                         ; C2B8
StateMajor3:
    LDA StateMajor              ; C2B9
    AND #$0F                    ; C2BB
    JSR JumpTableA              ; C2BD
; data region $1FC2C0-$1FC2C3 (table): bank 0FE: the JumpTableA table of StateMajor3 at $C2C0 (2 words, State30 and State31, up to State30 at $C2C4), read with StateMajor & $0F
    .word State30               ; C2C0
    .word State31               ; C2C2
State30:
    LDA #$A0                    ; C2C4
    STA PPUCTRL_Shadow          ; C2C6
    LDA #$00                    ; C2C8
    STA StageStartNametable     ; C2CA
    LDA #$00                    ; C2CC
    STA StageStartScrollY       ; C2CE
    STA StageStartScrollX       ; C2D0
    STA StageNumber             ; C2D2
    JSR LoadStage               ; C2D4
    LDA #$00                    ; C2D7
    STA $00                     ; C2D9
    LDA #$26                    ; C2DB
    STA $02                     ; C2DD
    LDA #$05                    ; C2DF
    STA $03                     ; C2E1
    LDA #$00                    ; C2E3
    SEC                         ; C2E5
    SBC #$26                    ; C2E6
    STA $06                     ; C2E8
    LDA #$20                    ; C2EA
    SBC #$05                    ; C2EC
    STA $07                     ; C2EE
    JSR FillMemory              ; C2F0
    LDA #$31                    ; C2F3
    JSR SetStateMajor           ; C2F5
    LDA #$00                    ; C2F8
    STA MapWrapFlags            ; C2FA
    STA SpawnType               ; C2FD
    LDA #$00                    ; C300
    STA SpawnAction             ; C302
    LDA #$00                    ; C305
    STA SpawnAnimSet            ; C307
    LDA #$00                    ; C30A
    STA SpawnAngle              ; C30C
    LDA #$8A                    ; C30F
    STA SpawnY                  ; C311
    LDA #$00                    ; C314
    STA SpawnYHi                ; C316
    LDA #$30                    ; C319
    STA SpawnX                  ; C31B
    LDA #$00                    ; C31E
    STA SpawnXHi                ; C320
    LDA #$00                    ; C323
    STA SpawnHitClass           ; C325
    LDA #$00                    ; C328
    STA SpawnFlags              ; C32A
    LDA #$FF                    ; C32D
    STA SpawnHealth             ; C32F
    LDA #$00                    ; C332
    STA SpawnDamage             ; C334
    LDA #$02                    ; C337
LC339:
    STA SpawnProBank            ; C339
    LDA #$00                    ; C33C
    STA SpawnFrameBank          ; C33E
    LDA #$22                    ; C341
    STA SpawnSpriteAttr         ; C343
    LDA #$00                    ; C346
    STA SpawnByte15             ; C348
    LDA #$02                    ; C34B
    STA $04                     ; C34D
    LDA #$0C                    ; C34F
    STA $05                     ; C351
    JSR EmptyRoutine            ; C353
    JSR SpawnObjectSlots1to13   ; C356
    LDA #$04                    ; C359
    STA SndRequest              ; C35B
    RTS                         ; C35E
State31:
    RTS                         ; C35F
StateMajor4:
    LDA #$18                    ; C360
    STA AddrA000Bank            ; C362
    JSR MapRomA000              ; C364
    JSR DispatchGameState       ; C367
    RTS                         ; C36A
StateMajor5:
    RTS                         ; C36B
StateMajor6:
    RTS                         ; C36C
LoadStage:
    LDA #$00                    ; C36D
    STA MapScrollRequest        ; C36F
    LDA PPUCTRL_Shadow          ; C371
    AND #$7F                    ; C373
    STA PPUCTRL                 ; C375
    LDA PPUMASK_Shadow          ; C378
    AND #$F7                    ; C37A
    AND #$EF                    ; C37C
    STA PPUMASK                 ; C37E
    JSR ClearPaletteBuffer      ; C381
    JSR WaitVBlankStart         ; C384
    JSR UploadPalette           ; C387
    LDA Reg4106_Shadow          ; C38A
    STA VT_4106                 ; C38C
    LDA StageNumber             ; C38F
    ASL A                       ; C391
    TAY                         ; C392
    LDA LC001,Y                 ; C393
    STA $04                     ; C396
    LDA LC001+1,Y               ; C398
    STA $05                     ; C39B
    BCC LC3A9                   ; C39D
    LDA LC101,Y                 ; C39F
    STA $04                     ; C3A2
    LDA LC102,Y                 ; C3A4
    STA $05                     ; C3A7
LC3A9:
    LDY #$00                    ; C3A9
    LDA ($04),Y                 ; C3AB
    STA StageLayout             ; C3AD
    INY                         ; C3AF
    LDA ($04),Y                 ; C3B0
    STA StageGfxBits            ; C3B2
    INY                         ; C3B4
    LDA ($04),Y                 ; C3B5
    STA StageRecordByte2        ; C3B7
    INY                         ; C3B9
    LDA ($04),Y                 ; C3BA
    STA StageRecordByte3        ; C3BC
    INY                         ; C3BE
    LDA ($04),Y                 ; C3BF
    STA StageChrBank0           ; C3C1
    INY                         ; C3C3
    LDA ($04),Y                 ; C3C4
    STA StageChrBank1           ; C3C6
    INY                         ; C3C8
    LDA ($04),Y                 ; C3C9
    STA StageChrHiBits          ; C3CB
    INY                         ; C3CD
    LDA ($04),Y                 ; C3CE
    STA StageRecordByte7        ; C3D0
    INY                         ; C3D2
    LDA ($04),Y                 ; C3D3
    STA StageFirstScreen        ; C3D5
    INY                         ; C3D7
    LDA ($04),Y                 ; C3D8
    STA StageFirstScreen+1      ; C3DA
    INY                         ; C3DC
    LDA ($04),Y                 ; C3DD
    STA StagePalettePtr         ; C3DF
    INY                         ; C3E1
    LDA ($04),Y                 ; C3E2
    STA StagePalettePtr+1       ; C3E4
    LDA Reg2010_Shadow          ; C3E6
    AND #$6D                    ; C3E8
    ORA #$04                    ; C3EA
    ORA StageGfxBits            ; C3EC
    STA Reg2010_Shadow          ; C3EE
    STA VT_GFXCTRL1             ; C3F0
    LDA Reg2010_Shadow          ; C3F3
    AND #$10                    ; C3F5
    BEQ LC40F                   ; C3F7
    LDA LaunchChrBase           ; C3F9
    CLC                         ; C3FB
    ADC #$00                    ; C3FC
    ASL A                       ; C3FE
    CLC                         ; C3FF
    ADC StageChrBank0           ; C400
    STA StageChrBank0           ; C402
    LDA LaunchChrBase           ; C404
    CLC                         ; C406
    ADC #$00                    ; C407
    ASL A                       ; C409
    CLC                         ; C40A
    ADC StageChrBank1           ; C40B
    STA StageChrBank1           ; C40D
LC40F:
    LDA Reg2010_Shadow          ; C40F
    AND #$10                    ; C411
    BNE LC431                   ; C413
    LDA LaunchChrBase           ; C415
    CLC                         ; C417
    ADC #$00                    ; C418
    ASL A                       ; C41A
    ASL A                       ; C41B
    ASL A                       ; C41C
    ASL A                       ; C41D
    CLC                         ; C41E
    ADC StageChrBank0           ; C41F
    STA StageChrBank0           ; C421
    LDA LaunchChrBase           ; C423
    CLC                         ; C425
    ADC #$00                    ; C426
    ASL A                       ; C428
    ASL A                       ; C429
    ASL A                       ; C42A
    ASL A                       ; C42B
    CLC                         ; C42C
    ADC StageChrBank1           ; C42D
    STA StageChrBank1           ; C42F
LC431:
    LDA StageChrBank0           ; C431
    STA ChrBank0000             ; C433
    LDA StageChrBank1           ; C435
    STA ChrBank0800             ; C437
    JSR WriteChrBanks           ; C439
    LDA Reg2018_Shadow          ; C43C
    AND #$F7                    ; C43E
    ORA StageChrHiBits          ; C440
    STA Reg2018_Shadow          ; C442
    STA VT_CHR_VA18             ; C444
    JSR DrawStageNametables     ; C447
    LDA StagePalettePtr         ; C44A
    STA $04                     ; C44C
    LDA StagePalettePtr+1       ; C44E
    STA $05                     ; C450
    LDY #$00                    ; C452
    LDX #$00                    ; C454
LC456:
    LDA ($04),Y                 ; C456
    STA PaletteBuffer,X         ; C458
    INY                         ; C45B
    LDA ($04),Y                 ; C45C
    STA PaletteBytes+128,X      ; C45E
    INY                         ; C461
    INX                         ; C462
    CPX #$10                    ; C463
    BNE LC456                   ; C465
    LDX #$00                    ; C467
LC469:
    LDA ($04),Y                 ; C469
    STA PaletteBytes+32,X       ; C46B
    INY                         ; C46E
    LDA ($04),Y                 ; C46F
    STA PaletteBytes+160,X      ; C471
    INY                         ; C474
    INX                         ; C475
    CPX #$10                    ; C476
    BNE LC469                   ; C478
    LDX #$00                    ; C47A
LC47C:
    LDA ($04),Y                 ; C47C
    STA PaletteBytes+64,X       ; C47E
    INY                         ; C481
    LDA ($04),Y                 ; C482
    STA PaletteBytes+192,X      ; C484
    INY                         ; C487
    INX                         ; C488
    CPX #$10                    ; C489
    BNE LC47C                   ; C48B
    LDX #$00                    ; C48D
LC48F:
    LDA ($04),Y                 ; C48F
    STA PaletteBytes+96,X       ; C491
    INY                         ; C494
    LDA ($04),Y                 ; C495
    STA PaletteBytes+224,X      ; C497
    INY                         ; C49A
    INX                         ; C49B
    CPX #$10                    ; C49C
    BNE LC48F                   ; C49E
    LDA PaletteBuffer           ; C4A0
    STA PaletteBytes+8          ; C4A3
    STA PaletteBytes+16         ; C4A6
    STA PaletteBytes+24         ; C4A9
    LDA StageStartNametable     ; C4AC
    AND #$03                    ; C4AE
    STA $0F                     ; C4B0
    LDA PPUCTRL_Shadow          ; C4B2
    AND #$FC                    ; C4B4
    ORA $0F                     ; C4B6
    STA PPUCTRL_Shadow          ; C4B8
    LDA StageStartScrollY       ; C4BA
    AND #$0F                    ; C4BC
    ASL A                       ; C4BE
    ASL A                       ; C4BF
    ASL A                       ; C4C0
    ASL A                       ; C4C1
    STA ScrollY                 ; C4C2
    LDA StageStartScrollX       ; C4C4
    AND #$0F                    ; C4C6
    ASL A                       ; C4C8
    ASL A                       ; C4C9
    ASL A                       ; C4CA
    ASL A                       ; C4CB
    STA ScrollX                 ; C4CC
    LDA StageStartScrollY       ; C4CE
    AND #$10                    ; C4D0
    LSR A                       ; C4D2
    LSR A                       ; C4D3
    LSR A                       ; C4D4
    STA $0F                     ; C4D5
    LDA StageStartScrollX       ; C4D7
    AND #$10                    ; C4D9
    LSR A                       ; C4DB
    LSR A                       ; C4DC
    LSR A                       ; C4DD
    LSR A                       ; C4DE
    ORA $0F                     ; C4DF
    CLC                         ; C4E1
    ADC #$00                    ; C4E2
    AND #$03                    ; C4E4
    STA $0F                     ; C4E6
    LDA PPUCTRL_Shadow          ; C4E8
    AND #$FC                    ; C4EA
    ORA $0F                     ; C4EC
    STA PPUCTRL_Shadow          ; C4EE
    JSR WaitVBlankStart         ; C4F0
    JSR UploadPalette           ; C4F3
    LDA ScrollX                 ; C4F6
    STA PPUSCROLL               ; C4F8
    LDA ScrollY                 ; C4FB
    STA PPUSCROLL               ; C4FD
    LDA Reg2010_Shadow          ; C500
    STA VT_GFXCTRL1             ; C502
    LDA PPUCTRL_Shadow          ; C505
    STA PPUCTRL                 ; C507
    LDA PPUMASK_Shadow          ; C50A
    STA PPUMASK                 ; C50C
    RTS                         ; C50F
DrawStageNametables:
    LDA StageLayout             ; C510
    AND #$03                    ; C512
    JSR JumpTableA              ; C514
    .word DrawNametablesLayout0 ; C517
    .word DrawNametablesLayout1 ; C519
; data region $1FC51B-$1FC51E (table): bank 0FE: entries 2-3 (DrawNametablesLayout2, DrawNametablesLayout3) of the JumpTableA table at $C517 (4 words up to DrawNametablesLayout0 $C51F), read with the stage layout & 3
    .word DrawNametablesLayout2 ; C51B
    .word DrawNametablesLayout3 ; C51D
DrawNametablesLayout0:
    LDA #$00                    ; C51F
    STA ScreenOffset            ; C521
    LDA #$00                    ; C523
    STA $00                     ; C525
    LDA #$20                    ; C527
    STA $01                     ; C529
    JSR DrawNametable           ; C52B
    RTS                         ; C52E
DrawNametablesLayout1:
    LDA #$00                    ; C52F
    STA ScreenOffset            ; C531
    LDA #$00                    ; C533
    STA $00                     ; C535
    LDA #$20                    ; C537
    STA $01                     ; C539
    JSR DrawNametable           ; C53B
    LDA #$01                    ; C53E
    STA ScreenOffset            ; C540
    LDA #$00                    ; C542
    STA $00                     ; C544
    LDA #$2C                    ; C546
    STA $01                     ; C548
    JSR DrawNametable           ; C54A
    RTS                         ; C54D
DrawNametablesLayout2:
    LDA #$00                    ; C54E
    STA ScreenOffset            ; C550
    LDA #$00                    ; C552
    STA $00                     ; C554
    LDA #$20                    ; C556
    STA $01                     ; C558
    JSR DrawNametable           ; C55A
    LDA #$01                    ; C55D
    STA ScreenOffset            ; C55F
    LDA #$00                    ; C561
    STA $00                     ; C563
    LDA #$2C                    ; C565
    STA $01                     ; C567
    JSR DrawNametable           ; C569
    RTS                         ; C56C
DrawNametablesLayout3:
    LDA #$00                    ; C56D
    STA ScreenOffset            ; C56F
    LDA #$00                    ; C571
    STA $00                     ; C573
    LDA #$20                    ; C575
    STA $01                     ; C577
    JSR DrawNametable           ; C579
    RTS                         ; C57C
DrawNametable:
    LDA StageFirstScreen        ; C57D
    CLC                         ; C57F
    ADC ScreenOffset            ; C580
    STA $06                     ; C582
    LDA StageFirstScreen+1      ; C584
    ADC #$00                    ; C586
    STA $07                     ; C588
    LSR $06                     ; C58A
    ROR $07                     ; C58C
    LSR $06                     ; C58E
    ROR $07                     ; C590
    LSR $06                     ; C592
    ROR $07                     ; C594
    LDA #$07                    ; C596
    CLC                         ; C598
    ADC $06                     ; C599
    STA $02                     ; C59B
    LDA #$00                    ; C59D
    CLC                         ; C59F
    ADC $07                     ; C5A0
    STA $03                     ; C5A2
    LDA $02                     ; C5A4
    ASL A                       ; C5A6
    STA Addr8000Bank            ; C5A7
    JSR MapRom8000              ; C5A9
    LDA StageFirstScreen        ; C5AC
    CLC                         ; C5AE
    ADC ScreenOffset            ; C5AF
    AND #$07                    ; C5B1
    STA $07                     ; C5B3
    LDA StageFirstScreen+1      ; C5B5
    ADC #$00                    ; C5B7
    STA $06                     ; C5B9
    ASL $07                     ; C5BB
    ASL $07                     ; C5BD
    LDA $07                     ; C5BF
    CLC                         ; C5C1
    ADC #$80                    ; C5C2
    STA $05                     ; C5C4
    LDA $06                     ; C5C6
    STA $04                     ; C5C8
    LDA $01                     ; C5CA
    STA PPUADDR                 ; C5CC
    LDA $00                     ; C5CF
    STA PPUADDR                 ; C5D1
    LDA #$00                    ; C5D4
    STA $06                     ; C5D6
    LDA #$04                    ; C5D8
    STA $07                     ; C5DA
    LDY #$00                    ; C5DC
LC5DE:
    LDA ($04),Y                 ; C5DE
    STA PPUDATA                 ; C5E0
    LDA $04                     ; C5E3
    CLC                         ; C5E5
    ADC #$01                    ; C5E6
    STA $04                     ; C5E8
    LDA $05                     ; C5EA
    ADC #$00                    ; C5EC
    STA $05                     ; C5EE
    LDA $06                     ; C5F0
    SEC                         ; C5F2
    SBC #$01                    ; C5F3
    STA $06                     ; C5F5
    LDA $07                     ; C5F7
    SBC #$00                    ; C5F9
    STA $07                     ; C5FB
    LDA $06                     ; C5FD
    ORA $07                     ; C5FF
    BNE LC5DE                   ; C601
    LDA $04                     ; C603
    SEC                         ; C605
    SBC #$40                    ; C606
    STA $04                     ; C608
    LDA $05                     ; C60A
    SBC #$00                    ; C60C
    STA $05                     ; C60E
    LDA $01                     ; C610
    AND #$04                    ; C612
    STA $00                     ; C614
    LDA $01                     ; C616
    AND #$08                    ; C618
    LSR A                       ; C61A
    ORA $00                     ; C61B
    ASL A                       ; C61D
    ASL A                       ; C61E
    ASL A                       ; C61F
    ASL A                       ; C620
    TAX                         ; C621
    LDY #$00                    ; C622
LC624:
    LDA ($04),Y                 ; C624
    STA AttrTableCopy,X         ; C626
    INX                         ; C629
    INY                         ; C62A
    CPY #$40                    ; C62B
    BNE LC624                   ; C62D
    RTS                         ; C62F
QueueScreenBlockX2:
    TYA                         ; C630
    PHA                         ; C631
    TXA                         ; C632
    PHA                         ; C633
    LSR $05                     ; C634
    ROR $04                     ; C636
    LSR $03                     ; C638
    ROR $02                     ; C63A
    LDA $05                     ; C63C
    LSR A                       ; C63E
    LSR A                       ; C63F
    CLC                         ; C640
    ADC StageFirstScreen        ; C641
    LSR A                       ; C643
    LSR A                       ; C644
    LSR A                       ; C645
    CLC                         ; C646
    ADC #$07                    ; C647
    ASL A                       ; C649
    STA Addr8000Bank            ; C64A
    JSR MapRom8000              ; C64C
    LDA $05                     ; C64F
    AND #$03                    ; C651
    STA $01                     ; C653
    LDA $05                     ; C655
    LSR A                       ; C657
    LSR A                       ; C658
    CLC                         ; C659
    ADC StageFirstScreen        ; C65A
    AND #$07                    ; C65C
    ASL A                       ; C65E
    ASL A                       ; C65F
    CLC                         ; C660
    ADC $01                     ; C661
    CLC                         ; C663
    ADC #$80                    ; C664
    STA $05                     ; C666
    LDA $03                     ; C668
    CLC                         ; C66A
    AND #$0F                    ; C66B
    ADC #$20                    ; C66D
    STA $03                     ; C66F
    LDX #$00                    ; C671
LC673:
    LDY #$00                    ; C673
    TXA                         ; C675
    PHA                         ; C676
    LDX VramQueueWrite          ; C677
    LDA $03                     ; C679
    STA VramQueue,X             ; C67B
    INX                         ; C67E
    LDA $02                     ; C67F
    STA VramQueue,X             ; C681
    INX                         ; C684
    LDA $06                     ; C685
    SEC                         ; C687
    SBC #$01                    ; C688
    ORA #$40                    ; C68A
    STA VramQueue,X             ; C68C
    INX                         ; C68F
LC690:
    LDA ($04),Y                 ; C690
    STA VramQueue,X             ; C692
    INX                         ; C695
    INY                         ; C696
    CPY $06                     ; C697
    BNE LC690                   ; C699
    STX VramQueueWrite          ; C69B
    PLA                         ; C69D
    TAX                         ; C69E
    LDA $04                     ; C69F
    CLC                         ; C6A1
    ADC #$20                    ; C6A2
    STA $04                     ; C6A4
    LDA $05                     ; C6A6
    ADC #$00                    ; C6A8
    STA $05                     ; C6AA
    LDA $02                     ; C6AC
    CLC                         ; C6AE
    ADC #$20                    ; C6AF
    STA $02                     ; C6B1
    LDA $03                     ; C6B3
    ADC #$00                    ; C6B5
    STA $03                     ; C6B7
    INX                         ; C6B9
    CPX $07                     ; C6BA
    BNE LC673                   ; C6BC
    PLA                         ; C6BE
    TAX                         ; C6BF
    PLA                         ; C6C0
    TAY                         ; C6C1
    RTS                         ; C6C2
QueueScreenBlockX2_2:
    TYA                         ; C6C3
    PHA                         ; C6C4
    TXA                         ; C6C5
    PHA                         ; C6C6
    LSR $05                     ; C6C7
    ROR $04                     ; C6C9
    LSR $03                     ; C6CB
    ROR $02                     ; C6CD
    LDA $05                     ; C6CF
    LSR A                       ; C6D1
    LSR A                       ; C6D2
    CLC                         ; C6D3
    ADC StageFirstScreen        ; C6D4
    LSR A                       ; C6D6
    LSR A                       ; C6D7
    LSR A                       ; C6D8
    CLC                         ; C6D9
    ADC #$07                    ; C6DA
    ASL A                       ; C6DC
    STA Addr8000Bank            ; C6DD
    JSR MapRom8000              ; C6DF
    LDX #$00                    ; C6E2
CopyScreenAttributeRow:
    LDY #$00                    ; C6E4
CopyScreenAttribute:
    TYA                         ; C6E6
    PHA                         ; C6E7
    STA ScreenOffset            ; C6E8
    CLC                         ; C6EA
    ADC $04                     ; C6EB
    STA $00                     ; C6ED
    LDA $05                     ; C6EF
    ADC #$00                    ; C6F1
    AND #$03                    ; C6F3
    STA $01                     ; C6F5
    LSR $01                     ; C6F7
    ROR $00                     ; C6F9
    LSR $01                     ; C6FB
    ROR $00                     ; C6FD
    LSR $01                     ; C6FF
    ROR $00                     ; C701
    LSR $01                     ; C703
    ROR $00                     ; C705
    LSR $01                     ; C707
    ROR $00                     ; C709
    LSR $01                     ; C70B
    ROR $00                     ; C70D
    LSR $01                     ; C70F
    ROR $00                     ; C711
    ASL $00                     ; C713
    ASL $00                     ; C715
    ASL $00                     ; C717
    LDA $04                     ; C719
    CLC                         ; C71B
    ADC ScreenOffset            ; C71C
    AND #$1F                    ; C71E
    LSR A                       ; C720
    LSR A                       ; C721
    CLC                         ; C722
    ADC $00                     ; C723
    CLC                         ; C725
    ADC #$C0                    ; C726
    STA $00                     ; C728
    LDA #$03                    ; C72A
    STA $01                     ; C72C
    LDA $05                     ; C72E
    LSR A                       ; C730
    LSR A                       ; C731
    CLC                         ; C732
    ADC StageFirstScreen        ; C733
    AND #$07                    ; C735
    ASL A                       ; C737
    ASL A                       ; C738
    CLC                         ; C739
    ADC $01                     ; C73A
    CLC                         ; C73C
    ADC #$80                    ; C73D
    STA $01                     ; C73F
    LDY #$00                    ; C741
    LDA ($00),Y                 ; C743
    STA $0E                     ; C745
    LDA $04                     ; C747
    CLC                         ; C749
    ADC ScreenOffset            ; C74A
    AND #$40                    ; C74C
    LSR A                       ; C74E
    LSR A                       ; C74F
    LSR A                       ; C750
    LSR A                       ; C751
    LSR A                       ; C752
    STA $0F                     ; C753
    LDA $04                     ; C755
    CLC                         ; C757
    ADC ScreenOffset            ; C758
    AND #$02                    ; C75A
    LSR A                       ; C75C
    CLC                         ; C75D
    ADC $0F                     ; C75E
    TAY                         ; C760
    LDA $0E                     ; C761
    AND LC855,Y                 ; C763
CopyScreenAttributeShift:
    CPY #$00                    ; C766
    BEQ LC770                   ; C768
    LSR A                       ; C76A
    LSR A                       ; C76B
    DEY                         ; C76C
    JMP CopyScreenAttributeShift; C76D
LC770:
    STA $0F                     ; C770
    PLA                         ; C772
    TAY                         ; C773
    CLC                         ; C774
    ADC $02                     ; C775
    STA $00                     ; C777
    LDA $03                     ; C779
    ADC #$00                    ; C77B
    AND #$03                    ; C77D
    STA $01                     ; C77F
    TXA                         ; C781
    PHA                         ; C782
    TYA                         ; C783
    PHA                         ; C784
    LSR $01                     ; C785
    ROR $00                     ; C787
    LSR $01                     ; C789
    ROR $00                     ; C78B
    LSR $01                     ; C78D
    ROR $00                     ; C78F
    LSR $01                     ; C791
    ROR $00                     ; C793
    LSR $01                     ; C795
    ROR $00                     ; C797
    LSR $01                     ; C799
    ROR $00                     ; C79B
    LSR $01                     ; C79D
    ROR $00                     ; C79F
    ASL $00                     ; C7A1
    ASL $00                     ; C7A3
    ASL $00                     ; C7A5
    LDA $02                     ; C7A7
    CLC                         ; C7A9
    ADC ScreenOffset            ; C7AA
    AND #$1F                    ; C7AC
    LSR A                       ; C7AE
    LSR A                       ; C7AF
    CLC                         ; C7B0
    ADC $00                     ; C7B1
    STA $00                     ; C7B3
    LDA $03                     ; C7B5
    AND #$04                    ; C7B7
    ASL A                       ; C7B9
    ASL A                       ; C7BA
    ASL A                       ; C7BB
    ASL A                       ; C7BC
    CLC                         ; C7BD
    ADC $00                     ; C7BE
    TAX                         ; C7C0
    LDA $03                     ; C7C1
    AND #$FC                    ; C7C3
    CLC                         ; C7C5
    ADC #$03                    ; C7C6
    CLC                         ; C7C8
    ADC #$20                    ; C7C9
    STA $01                     ; C7CB
    LDA $00                     ; C7CD
    CLC                         ; C7CF
    ADC #$C0                    ; C7D0
    STA $00                     ; C7D2
    LDA $02                     ; C7D4
    CLC                         ; C7D6
    ADC ScreenOffset            ; C7D7
    AND #$40                    ; C7D9
    LSR A                       ; C7DB
    LSR A                       ; C7DC
    LSR A                       ; C7DD
    LSR A                       ; C7DE
    LSR A                       ; C7DF
    STA $0E                     ; C7E0
    LDA $02                     ; C7E2
    CLC                         ; C7E4
    ADC ScreenOffset            ; C7E5
    AND #$02                    ; C7E7
    LSR A                       ; C7E9
    CLC                         ; C7EA
    ADC $0E                     ; C7EB
    ASL A                       ; C7ED
    ASL A                       ; C7EE
    CLC                         ; C7EF
    ADC $0F                     ; C7F0
    TAY                         ; C7F2
    LDA AttrTableCopy,X         ; C7F3
    AND LC869,Y                 ; C7F6
    ORA LC859,Y                 ; C7F9
    STA AttrTableCopy,X         ; C7FC
    LDA AttrTableCopy,X         ; C7FF
    STA $0E                     ; C802
    LDX VramQueueWrite          ; C804
    LDA $01                     ; C806
    STA VramQueue,X             ; C808
    INX                         ; C80B
    LDA $00                     ; C80C
    STA VramQueue,X             ; C80E
    INX                         ; C811
    LDA #$40                    ; C812
    STA VramQueue,X             ; C814
    INX                         ; C817
    LDA $0E                     ; C818
    STA VramQueue,X             ; C81A
    INX                         ; C81D
    STX VramQueueWrite          ; C81E
    PLA                         ; C820
    TAY                         ; C821
    PLA                         ; C822
    TAX                         ; C823
    INY                         ; C824
    INY                         ; C825
    CPY $06                     ; C826
    BEQ LC82D                   ; C828
    JMP CopyScreenAttribute     ; C82A
LC82D:
    LDA $04                     ; C82D
    CLC                         ; C82F
    ADC #$40                    ; C830
    STA $04                     ; C832
    LDA $05                     ; C834
    ADC #$00                    ; C836
    STA $05                     ; C838
    LDA $02                     ; C83A
    CLC                         ; C83C
    ADC #$40                    ; C83D
    STA $02                     ; C83F
    LDA $03                     ; C841
    ADC #$00                    ; C843
    STA $03                     ; C845
    INX                         ; C847
    INX                         ; C848
    CPX $07                     ; C849
    BEQ LC850                   ; C84B
    JMP CopyScreenAttributeRow  ; C84D
LC850:
    PLA                         ; C850
    TAX                         ; C851
    PLA                         ; C852
    TAY                         ; C853
    RTS                         ; C854
LC855:
; data region $1FC855-$1FC855 (table): bank 0FE $C855: entry 0 ($03) of the 4-entry attribute mask table ($03 $0C $30 $C0), read by AND $C855,Y at $C763 with Y = ((($04 + $17) AND $40) >> 5) + ((($04 + $17) AND $02) >> 1), 0-3 (computed at $C747-$C760); entries 1-3 were read in recordings. Entry 0's own read flag is also the dummy read after the RTS at $C854
    .byte $03,$0C,$30,$C0
LC859:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LC869:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; C879
    AND #$7F                    ; C87B
    STA PPUCTRL                 ; C87D
    LDA PPUMASK_Shadow          ; C880
    AND #$F7                    ; C882
    AND #$EF                    ; C884
    STA PPUMASK                 ; C886
    JSR ClearPaletteBuffer      ; C889
    JSR WaitVBlankStart         ; C88C
    JSR UploadPalette           ; C88F
    LDA Reg4106_Shadow          ; C892
    STA VT_4106                 ; C894
    LDA MapNumber               ; C897
    ASL A                       ; C899
    TAY                         ; C89A
    LDA LC239,Y                 ; C89B
    STA $04                     ; C89E
    LDA LC239+1,Y               ; C8A0
    STA $05                     ; C8A3
    BCC LC8B1                   ; C8A5
    LDA LC339,Y                 ; C8A7
    STA $04                     ; C8AA
    LDA LC339+1,Y               ; C8AC
    STA $05                     ; C8AF
LC8B1:
    LDY #$00                    ; C8B1
    LDA ($04),Y                 ; C8B3
    STA MapBank                 ; C8B5
    INY                         ; C8B7
    LDA ($04),Y                 ; C8B8
    STA MapGfxBits              ; C8BA
    INY                         ; C8BC
    LDA ($04),Y                 ; C8BD
    STA $00                     ; C8BF
    INY                         ; C8C1
    LDA ($04),Y                 ; C8C2
    STA $01                     ; C8C4
    LDA MapBank                 ; C8C6
    STA Addr8000Bank            ; C8C8
    JSR MapRom8000              ; C8CA
    LDY #$00                    ; C8CD
    LDA ($00),Y                 ; C8CF
    STA MapHeight               ; C8D1
    INY                         ; C8D3
    LDA ($00),Y                 ; C8D4
    STA MapWidth                ; C8D6
    INY                         ; C8D8
    LDA ($00),Y                 ; C8D9
    STA MapBottomLimit          ; C8DB
    INY                         ; C8DD
    LDA ($00),Y                 ; C8DE
    STA MapBottomLimit+1        ; C8E0
    INY                         ; C8E2
    LDA ($00),Y                 ; C8E3
    STA MapRightLimit           ; C8E5
    INY                         ; C8E7
    LDA ($00),Y                 ; C8E8
    STA MapRightLimit+1         ; C8EA
    INY                         ; C8EC
    LDA ($00),Y                 ; C8ED
    STA MapChrBank0             ; C8EF
    INY                         ; C8F1
    LDA ($00),Y                 ; C8F2
    STA MapChrBank1             ; C8F4
    INY                         ; C8F6
    LDA ($00),Y                 ; C8F7
    STA MapChrHiBits            ; C8F9
    INY                         ; C8FB
    LDA ($00),Y                 ; C8FC
    STA MapHeaderByte           ; C8FE
    INY                         ; C900
    LDA ($00),Y                 ; C901
    STA MapScreenTable          ; C903
    INY                         ; C905
    LDA ($00),Y                 ; C906
    STA MapScreenTable+1        ; C908
    INY                         ; C90A
    LDA ($00),Y                 ; C90B
    STA MapMetatileTable        ; C90D
    INY                         ; C90F
    LDA ($00),Y                 ; C910
    STA MapMetatileTable+1      ; C912
    INY                         ; C914
    LDA ($00),Y                 ; C915
    STA MapPalettePtr           ; C917
    INY                         ; C919
    LDA ($00),Y                 ; C91A
    STA MapPalettePtr+1         ; C91C
    INY                         ; C91E
    LDA ($00),Y                 ; C91F
    STA MapScreenInfoTable      ; C921
    INY                         ; C923
    LDA ($00),Y                 ; C924
    STA MapScreenInfoTable+1    ; C926
    INY                         ; C928
    LDA ($00),Y                 ; C929
    STA MapHeaderWord78         ; C92B
    INY                         ; C92D
    LDA ($00),Y                 ; C92E
    STA MapHeaderWord78+1       ; C930
    INY                         ; C932
    LDA ($00),Y                 ; C933
    STA MapHeaderWord7C         ; C935
    INY                         ; C937
    LDA ($00),Y                 ; C938
    STA MapHeaderWord7C+1       ; C93A
    LDA #$00                    ; C93C
    STA ScrollY                 ; C93E
    STA ScrollX                 ; C940
    STA CamTileRow              ; C942
    STA CamTileCol              ; C944
    LDA #$00                    ; C946
    STA $00                     ; C948
    LDA #$00                    ; C94A
    STA $02                     ; C94C
    LDA #$7C                    ; C94E
    STA $03                     ; C950
    LDA #$00                    ; C952
    STA $06                     ; C954
    LDA #$04                    ; C956
    STA $07                     ; C958
    JSR FillMemory              ; C95A
    LDA #$00                    ; C95D
    STA SpawnListPos            ; C95F
    STA Unused0C01              ; C962
    STA MapScrollRequest        ; C965
    LDA Reg2010_Shadow          ; C967
    AND #$6D                    ; C969
    ORA #$04                    ; C96B
    ORA MapGfxBits              ; C96D
    STA Reg2010_Shadow          ; C96F
    STA VT_GFXCTRL1             ; C971
    LDA Reg2010_Shadow          ; C974
    AND #$10                    ; C976
    BEQ LC990                   ; C978
    LDA LaunchChrBase           ; C97A
    CLC                         ; C97C
    ADC #$02                    ; C97D
    ASL A                       ; C97F
    CLC                         ; C980
    ADC MapChrBank0             ; C981
    STA MapChrBank0             ; C983
    LDA LaunchChrBase           ; C985
    CLC                         ; C987
    ADC #$02                    ; C988
    ASL A                       ; C98A
    CLC                         ; C98B
    ADC MapChrBank1             ; C98C
    STA MapChrBank1             ; C98E
LC990:
    LDA Reg2010_Shadow          ; C990
    AND #$10                    ; C992
    BNE LC9B2                   ; C994
    LDA LaunchChrBase           ; C996
    CLC                         ; C998
    ADC #$02                    ; C999
    ASL A                       ; C99B
    ASL A                       ; C99C
    ASL A                       ; C99D
    ASL A                       ; C99E
    CLC                         ; C99F
    ADC MapChrBank0             ; C9A0
    STA MapChrBank0             ; C9A2
    LDA LaunchChrBase           ; C9A4
    CLC                         ; C9A6
    ADC #$02                    ; C9A7
    ASL A                       ; C9A9
    ASL A                       ; C9AA
    ASL A                       ; C9AB
    ASL A                       ; C9AC
    CLC                         ; C9AD
    ADC MapChrBank1             ; C9AE
    STA MapChrBank1             ; C9B0
LC9B2:
    LDA MapChrBank0             ; C9B2
    STA ChrBank0000             ; C9B4
    LDA MapChrBank1             ; C9B6
    STA ChrBank0800             ; C9B8
    JSR WriteChrBanks           ; C9BA
    LDA Reg2018_Shadow          ; C9BD
    AND #$F7                    ; C9BF
    ORA MapChrHiBits            ; C9C1
    STA Reg2018_Shadow          ; C9C3
    STA VT_CHR_VA18             ; C9C5
    JSR DrawMapScreen           ; C9C8
    LDA CamScreenRow            ; C9CB
    STA MapScreenRow            ; C9CD
    LDA CamScreenCol            ; C9CF
    STA MapScreenCol            ; C9D1
    LDA CamMetaRow              ; C9D3
    STA MapMetaRow              ; C9D5
    LDA CamMetaCol              ; C9D7
    STA MapMetaCol              ; C9D9
    LDA CamTileRow              ; C9DB
    STA MapTileRow              ; C9DD
    LDA CamTileCol              ; C9DF
    STA MapTileCol              ; C9E1
    JSR GetMapScreenInfo        ; C9E3
    STA MapScrollFlags          ; C9E6
    LDA MapPalettePtr           ; C9E8
    STA $04                     ; C9EA
    LDA MapPalettePtr+1         ; C9EC
    STA $05                     ; C9EE
    LDY #$00                    ; C9F0
    LDX #$00                    ; C9F2
LC9F4:
    LDA ($04),Y                 ; C9F4
    STA PaletteBuffer,X         ; C9F6
    INY                         ; C9F9
    LDA ($04),Y                 ; C9FA
    STA PaletteBytes+128,X      ; C9FC
    INY                         ; C9FF
    INX                         ; CA00
    CPX #$10                    ; CA01
    BNE LC9F4                   ; CA03
    LDX #$00                    ; CA05
LCA07:
    LDA ($04),Y                 ; CA07
    STA PaletteBytes+32,X       ; CA09
    INY                         ; CA0C
    LDA ($04),Y                 ; CA0D
    STA PaletteBytes+160,X      ; CA0F
    INY                         ; CA12
    INX                         ; CA13
    CPX #$10                    ; CA14
    BNE LCA07                   ; CA16
    LDX #$00                    ; CA18
LCA1A:
    LDA ($04),Y                 ; CA1A
    STA PaletteBytes+64,X       ; CA1C
    INY                         ; CA1F
    LDA ($04),Y                 ; CA20
    STA PaletteBytes+192,X      ; CA22
    INY                         ; CA25
    INX                         ; CA26
    CPX #$10                    ; CA27
    BNE LCA1A                   ; CA29
    LDX #$00                    ; CA2B
LCA2D:
    LDA ($04),Y                 ; CA2D
    STA PaletteBytes+96,X       ; CA2F
    INY                         ; CA32
    LDA ($04),Y                 ; CA33
    STA PaletteBytes+224,X      ; CA35
    INY                         ; CA38
    INX                         ; CA39
    CPX #$10                    ; CA3A
    BNE LCA2D                   ; CA3C
    LDA PaletteBuffer           ; CA3E
    STA PaletteBytes+8          ; CA41
    STA PaletteBytes+16         ; CA44
    STA PaletteBytes+24         ; CA47
    JSR WaitVBlankStart         ; CA4A
    JSR UploadPalette           ; CA4D
    LDA ScrollX                 ; CA50
    STA PPUSCROLL               ; CA52
    LDA ScrollY                 ; CA55
    STA PPUSCROLL               ; CA57
    LDA Reg2010_Shadow          ; CA5A
    STA VT_GFXCTRL1             ; CA5C
    LDA PPUCTRL_Shadow          ; CA5F
    STA PPUCTRL                 ; CA61
    LDA PPUMASK_Shadow          ; CA64
    STA PPUMASK                 ; CA66
    RTS                         ; CA69
; data region $1FCA6A-$1FCA77 (unused): bank 0FE $CA6A-$CA77: the first 14 bytes of a library map routine that nothing calls (LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, then from $CA78, decoded as library code: PHA and $1E times BuildMapRow, WaitVBlankStart, the VRAM upload and a step to the next row), the same routine as Fungi's $EF43; they decode as code from the byte after the RTS at $CA69, and no operand, word or immediate pair in banks 0F0-0FF gives $CA6A
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LCA78:
    PHA                         ; CA78
    LDA CamScreenCol            ; CA79
    STA MapScreenCol            ; CA7B
    LDA CamMetaCol              ; CA7D
    STA MapMetaCol              ; CA7F
    LDA CamTileCol              ; CA81
    STA MapTileCol              ; CA83
    JSR BuildMapRow             ; CA85
    JSR WaitVBlankStart         ; CA88
    JSR NmiVramBurst            ; CA8B
    INC MapTileRow              ; CA8E
    LDA MapTileRow              ; CA90
    CMP #$1E                    ; CA92
    BNE LCA98                   ; CA94
    LDA #$00                    ; CA96
LCA98:
    STA MapTileRow              ; CA98
    AND #$01                    ; CA9A
    BNE LCAAC                   ; CA9C
    INC MapMetaRow              ; CA9E
    LDA MapMetaRow              ; CAA0
    CMP #$10                    ; CAA2
    BCC LCAAC                   ; CAA4
    LDA #$00                    ; CAA6
    STA MapMetaRow              ; CAA8
    INC MapScreenRow            ; CAAA
LCAAC:
    PLA                         ; CAAC
    SEC                         ; CAAD
    SBC #$01                    ; CAAE
    BNE LCA78                   ; CAB0
    RTS                         ; CAB2
DrawMapScreen:
    LDA CamScreenCol            ; CAB3
    STA MapScreenCol            ; CAB5
    LDA CamMetaCol              ; CAB7
    STA MapMetaCol              ; CAB9
    LDA CamTileCol              ; CABB
    STA MapTileCol              ; CABD
    LDA #$20                    ; CABF
LCAC1:
    PHA                         ; CAC1
    LDA CamScreenRow            ; CAC2
    STA MapScreenRow            ; CAC4
    LDA CamMetaRow              ; CAC6
    STA MapMetaRow              ; CAC8
    LDA CamTileRow              ; CACA
    STA MapTileRow              ; CACC
    JSR BuildMapColumn          ; CACE
    JSR WaitVBlankStart         ; CAD1
    JSR NmiVramColumnBurst      ; CAD4
    JSR FlushVramQueue          ; CAD7
    INC MapTileCol              ; CADA
    LDA MapTileCol              ; CADC
    AND #$3F                    ; CADE
    STA MapTileCol              ; CAE0
    AND #$01                    ; CAE2
    BNE LCAF4                   ; CAE4
    INC MapMetaCol              ; CAE6
    LDA MapMetaCol              ; CAE8
    CMP #$10                    ; CAEA
    BCC LCAF4                   ; CAEC
    LDA #$00                    ; CAEE
    STA MapMetaCol              ; CAF0
    INC MapScreenCol            ; CAF2
LCAF4:
    PLA                         ; CAF4
    SEC                         ; CAF5
    SBC #$01                    ; CAF6
    BNE LCAC1                   ; CAF8
    RTS                         ; CAFA
BuildMapRow:
    JSR MapRowOffset            ; CAFB
    LDA #$10                    ; CAFE
    STA HitHalfWidth            ; CB00
LCB02:
    JSR MapScreenIndex          ; CB02
    JSR MapMetatileOffset       ; CB05
    JSR GetMapMetatile          ; CB08
    LDA MapTileCol              ; CB0B
    AND #$1F                    ; CB0D
    TAX                         ; CB0F
    LDA ($04),Y                 ; CB10
    STA MapRowStrip,X           ; CB12
    INY                         ; CB15
    INX                         ; CB16
    LDA ($04),Y                 ; CB17
    STA MapRowStrip,X           ; CB19
    JSR SetMetatileAttribute    ; CB1C
    INC MapTileCol              ; CB1F
    INC MapTileCol              ; CB21
    LDA MapTileCol              ; CB23
    AND #$1F                    ; CB25
    STA MapTileCol              ; CB27
    AND #$01                    ; CB29
    BNE LCB3B                   ; CB2B
    INC MapMetaCol              ; CB2D
    LDA MapMetaCol              ; CB2F
    CMP #$10                    ; CB31
    BCC LCB3B                   ; CB33
    LDA #$00                    ; CB35
    STA MapMetaCol              ; CB37
    INC MapScreenCol            ; CB39
LCB3B:
    DEC HitHalfWidth            ; CB3B
    BNE LCB02                   ; CB3D
    LDA MapScrollRequest        ; CB3F
    ORA #$10                    ; CB41
    STA MapScrollRequest        ; CB43
    LDA MapTileRow              ; CB45
    STA MapRowPpuAddr           ; CB47
    LDA #$00                    ; CB49
    STA MapRowPpuAddr+1         ; CB4B
    ASL MapRowPpuAddr           ; CB4D
    ROL MapRowPpuAddr+1         ; CB4F
    ASL MapRowPpuAddr           ; CB51
    ROL MapRowPpuAddr+1         ; CB53
    ASL MapRowPpuAddr           ; CB55
    ROL MapRowPpuAddr+1         ; CB57
    ASL MapRowPpuAddr           ; CB59
    ROL MapRowPpuAddr+1         ; CB5B
    ASL MapRowPpuAddr           ; CB5D
    ROL MapRowPpuAddr+1         ; CB5F
    LDA MapRowPpuAddr+1         ; CB61
    CLC                         ; CB63
    ADC #$20                    ; CB64
    STA MapRowPpuAddr+1         ; CB66
    LDA #$23                    ; CB68
    STA $01                     ; CB6A
    LDA MapTileCol              ; CB6C
    LSR A                       ; CB6E
    LSR A                       ; CB6F
    CLC                         ; CB70
    ADC #$C0                    ; CB71
    STA $00                     ; CB73
    LDA MapTileRow              ; CB75
    AND #$1C                    ; CB77
    ASL A                       ; CB79
    CLC                         ; CB7A
    ADC $00                     ; CB7B
    STA $00                     ; CB7D
    LDA #$08                    ; CB7F
    STA $0F                     ; CB81
    LDA $00                     ; CB83
    AND #$3F                    ; CB85
    TAY                         ; CB87
    LDX VramQueueWrite          ; CB88
LCB8A:
    LDA $01                     ; CB8A
    STA VramQueue,X             ; CB8C
    INX                         ; CB8F
    LDA $00                     ; CB90
    STA VramQueue,X             ; CB92
    INX                         ; CB95
    LDA #$00                    ; CB96
    STA VramQueue,X             ; CB98
    INX                         ; CB9B
    LDA AttrTableCopy,Y         ; CB9C
    STA VramQueue,X             ; CB9F
    INX                         ; CBA2
    LDA $00                     ; CBA3
    CLC                         ; CBA5
    ADC #$01                    ; CBA6
    STA $00                     ; CBA8
    TYA                         ; CBAA
    CLC                         ; CBAB
    ADC #$01                    ; CBAC
    TAY                         ; CBAE
    DEC $0F                     ; CBAF
    BNE LCB8A                   ; CBB1
    STX VramQueueWrite          ; CBB3
    RTS                         ; CBB5
BuildMapColumn:
    JSR MapRowOffset            ; CBB6
    LDA #$0F                    ; CBB9
    STA HitHalfWidth            ; CBBB
LCBBD:
    JSR MapScreenIndex          ; CBBD
    JSR MapMetatileOffset       ; CBC0
    JSR GetMapMetatile          ; CBC3
    LDA MapTileRow              ; CBC6
    AND #$1F                    ; CBC8
    TAX                         ; CBCA
    LDA ($04),Y                 ; CBCB
    STA MapColumnStrip,X        ; CBCD
    INY                         ; CBD0
    INY                         ; CBD1
    INX                         ; CBD2
    LDA ($04),Y                 ; CBD3
    STA MapColumnStrip,X        ; CBD5
    JSR SetMetatileAttribute_2  ; CBD8
    INC MapTileRow              ; CBDB
    INC MapTileRow              ; CBDD
    LDA MapTileRow              ; CBDF
    CMP #$1E                    ; CBE1
    BNE LCBE7                   ; CBE3
    LDA #$00                    ; CBE5
LCBE7:
    STA MapTileRow              ; CBE7
    AND #$01                    ; CBE9
    BNE LCBFB                   ; CBEB
    INC MapMetaRow              ; CBED
    LDA MapMetaRow              ; CBEF
    CMP #$10                    ; CBF1
    BCC LCBFB                   ; CBF3
    LDA #$00                    ; CBF5
    STA MapMetaRow              ; CBF7
    INC MapScreenRow            ; CBF9
LCBFB:
    DEC HitHalfWidth            ; CBFB
    BNE LCBBD                   ; CBFD
    LDA MapScrollRequest        ; CBFF
    ORA #$20                    ; CC01
    STA MapScrollRequest        ; CC03
    LDA MapTileCol              ; CC05
    STA MapColPpuAddr           ; CC07
    LDA #$20                    ; CC09
    STA MapColPpuAddr+1         ; CC0B
    LDA #$23                    ; CC0D
    STA $01                     ; CC0F
    LDA MapTileCol              ; CC11
    LSR A                       ; CC13
    LSR A                       ; CC14
    CLC                         ; CC15
    ADC #$C0                    ; CC16
    STA $00                     ; CC18
    LDA #$08                    ; CC1A
    STA $0F                     ; CC1C
    LDA MapTileCol              ; CC1E
    LSR A                       ; CC20
    LSR A                       ; CC21
    TAY                         ; CC22
    LDX VramQueueWrite          ; CC23
LCC25:
    LDA $01                     ; CC25
    STA VramQueue,X             ; CC27
    INX                         ; CC2A
    LDA $00                     ; CC2B
    STA VramQueue,X             ; CC2D
    INX                         ; CC30
    LDA #$00                    ; CC31
    STA VramQueue,X             ; CC33
    INX                         ; CC36
    LDA AttrTableCopy,Y         ; CC37
    STA VramQueue,X             ; CC3A
    INX                         ; CC3D
    LDA $00                     ; CC3E
    CLC                         ; CC40
    ADC #$08                    ; CC41
    STA $00                     ; CC43
    TYA                         ; CC45
    CLC                         ; CC46
    ADC #$08                    ; CC47
    TAY                         ; CC49
    DEC $0F                     ; CC4A
    BNE LCC25                   ; CC4C
    STX VramQueueWrite          ; CC4E
    RTS                         ; CC50
MapRowOffset:
    LDA MapScreenRow            ; CC51
    STA $00                     ; CC53
    LDA MapWidth                ; CC55
    ASL A                       ; CC57
    STA $01                     ; CC58
    JSR Multiply8x8             ; CC5A
    LDA MapScreenRow            ; CC5D
    STA $03                     ; CC5F
    RTS                         ; CC61
MapScreenIndex:
    LDA $02                     ; CC62
    STA ScreenOffset            ; CC64
    LDA MapScreenRow            ; CC66
    CMP $03                     ; CC68
    BEQ MapScreenIndexAddX      ; CC6A
    BCC LCC7C                   ; CC6C
    LDA ScreenOffset            ; CC6E
    CLC                         ; CC70
    ADC MapWidth                ; CC71
    CLC                         ; CC73
    ADC MapWidth                ; CC74
    STA ScreenOffset            ; CC76
    JSR MapScreenIndexAddX      ; CC78
    RTS                         ; CC7B
LCC7C:
    LDA ScreenOffset            ; CC7C
    SEC                         ; CC7E
    SBC MapWidth                ; CC7F
    SEC                         ; CC81
    SBC MapWidth                ; CC82
    STA ScreenOffset            ; CC84
    JSR MapScreenIndexAddX      ; CC86
    RTS                         ; CC89
MapScreenIndexAddX:
    LDA MapScreenCol            ; CC8A
    ASL A                       ; CC8C
    CLC                         ; CC8D
    ADC ScreenOffset            ; CC8E
    STA ScreenOffset            ; CC90
    RTS                         ; CC92
MapMetatileOffset:
    LDA MapMetaRow              ; CC93
    ASL A                       ; CC95
    ASL A                       ; CC96
    ASL A                       ; CC97
    ASL A                       ; CC98
    CLC                         ; CC99
    ADC MapMetaCol              ; CC9A
    STA CurObjSlot              ; CC9C
    RTS                         ; CC9E
GetMapMetatile:
    LDA ScreenOffset            ; CC9F
    TAY                         ; CCA1
    LDA (MapScreenTable),Y      ; CCA2
    STA $04                     ; CCA4
    INY                         ; CCA6
    LDA (MapScreenTable),Y      ; CCA7
    STA $05                     ; CCA9
    LDY CurObjSlot              ; CCAB
    LDA ($04),Y                 ; CCAD
    STA $04                     ; CCAF
    STA $00                     ; CCB1
    LDA #$00                    ; CCB3
    STA $05                     ; CCB5
    STA $01                     ; CCB7
    ASL $04                     ; CCB9
    ROL $05                     ; CCBB
    ASL $04                     ; CCBD
    ROL $05                     ; CCBF
    LDA $04                     ; CCC1
    CLC                         ; CCC3
    ADC $00                     ; CCC4
    STA $04                     ; CCC6
    LDA $05                     ; CCC8
    ADC $01                     ; CCCA
    STA $05                     ; CCCC
    LDA $04                     ; CCCE
    CLC                         ; CCD0
    ADC MapMetatileTable        ; CCD1
    STA $04                     ; CCD3
    LDA $05                     ; CCD5
    ADC MapMetatileTable+1      ; CCD7
    STA $05                     ; CCD9
    LDA MapTileRow              ; CCDB
    AND #$01                    ; CCDD
    ASL A                       ; CCDF
    TAY                         ; CCE0
    LDA MapTileCol              ; CCE1
    AND #$01                    ; CCE3
    BEQ LCCE8                   ; CCE5
    INY                         ; CCE7
LCCE8:
    RTS                         ; CCE8
; data region $1FCCE9-$1FCCF6 (unused): bank 0FE: two map-scroller library routines ($CCE9, $CD5C) that decode cleanly to RTS: screen pointer from ($78) at $17, metatile number at $16, its 4-byte entry in the metatile table ($7C/$7D), two tile numbers picked by the parity of $68/$69 stored into the nametable buffer at $7C00 + $68 * 32 + $69 (+0/+1, or +0/+$20 for the second); nothing calls $CCE9 or $CD5C (no JSR/JMP or pointer in the module); the same code is unread in Quick Shot, Leap and Sky Fighter
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $1FCD15-$1FCD6A (unused): bank 0FE: more of the two unused map-scroller routines $CCE9 and $CD5C (see $CCE9); the bytes between are identified as copies
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $1FCD89-$1FCDD1 (unused): bank 0FE: the rest of the unused map-scroller routine $CD5C, to its RTS at $CDD1 (see $CCE9)
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; only while $87 = $80 (never: the body is dead code): MapRom8000, UpdateScreenScrollFlags, ApplyMapScroll, the DrawMapEdge routines, then the speeds $7E/$7F added to the camera $8C-$8F
    LDA MapScrollRequest        ; CDD2
    CMP #$00                    ; CDD4
    BEQ LCE34                   ; CDD6
    CMP #$FF                    ; CDD8
    BEQ LCE34                   ; CDDA
    CMP #$80                    ; CDDC
    BNE LCE34                   ; CDDE
    LDA MapBank                 ; CDE0
    STA Addr8000Bank            ; CDE2
    JSR MapRom8000              ; CDE4
    JSR UpdateScreenScrollFlags ; CDE7
    JSR LimitMapScrollX         ; CDEA
    JSR LimitMapScrollX_2       ; CDED
    JSR ApplyMapScroll          ; CDF0
    JSR DrawMapEdgeRight        ; CDF3
    JSR DrawMapEdgeLeft         ; CDF6
    JSR DrawMapEdgeBottom       ; CDF9
    JSR DrawMapEdgeTop          ; CDFC
    JSR MoveMapCamera           ; CDFF
    LDA #$00                    ; CE02
    STA $01                     ; CE04
    LDA MapSpeedY               ; CE06
    BPL LCE0E                   ; CE08
    LDA #$FF                    ; CE0A
    STA $01                     ; CE0C
LCE0E:
    LDA CameraY                 ; CE0E
    CLC                         ; CE10
    ADC MapSpeedY               ; CE11
    STA CameraY                 ; CE13
    LDA CameraY+1               ; CE15
    ADC $01                     ; CE17
    STA CameraY+1               ; CE19
    LDA #$00                    ; CE1B
    STA $01                     ; CE1D
    LDA MapSpeedX               ; CE1F
    BPL LCE27                   ; CE21
    LDA #$FF                    ; CE23
    STA $01                     ; CE25
LCE27:
    LDA CameraX                 ; CE27
    CLC                         ; CE29
    ADC MapSpeedX               ; CE2A
    STA CameraX                 ; CE2C
    LDA CameraX+1               ; CE2E
    ADC $01                     ; CE30
    STA CameraX+1               ; CE32
LCE34:
    RTS                         ; CE34
ApplyMapScroll:
    LDA MapScrollFlags          ; CE35
    AND #$01                    ; CE37
    BEQ LCE55                   ; CE39
    LDA MapSpeedX               ; CE3B
    CMP #$80                    ; CE3D
    BCS LCE55                   ; CE3F
    LDA ScrollX                 ; CE41
    CLC                         ; CE43
    ADC MapSpeedX               ; CE44
    STA ScrollX                 ; CE46
    LSR A                       ; CE48
    LSR A                       ; CE49
    LSR A                       ; CE4A
    CMP CamTileCol              ; CE4B
    BEQ LCE55                   ; CE4D
    LDA MapScrollRequest        ; CE4F
    ORA #$01                    ; CE51
    STA MapScrollRequest        ; CE53
LCE55:
    LDA MapScrollFlags          ; CE55
    AND #$02                    ; CE57
    BEQ LCE75                   ; CE59
    LDA MapSpeedX               ; CE5B
    CMP #$80                    ; CE5D
    BCC LCE75                   ; CE5F
    LDA ScrollX                 ; CE61
    CLC                         ; CE63
    ADC MapSpeedX               ; CE64
    STA ScrollX                 ; CE66
    LSR A                       ; CE68
    LSR A                       ; CE69
    LSR A                       ; CE6A
    CMP CamTileCol              ; CE6B
    BEQ LCE75                   ; CE6D
    LDA MapScrollRequest        ; CE6F
    ORA #$02                    ; CE71
    STA MapScrollRequest        ; CE73
LCE75:
    LDA MapScrollFlags          ; CE75
    AND #$04                    ; CE77
    BEQ LCE9B                   ; CE79
    LDA MapSpeedY               ; CE7B
    CMP #$80                    ; CE7D
    BCS LCE9B                   ; CE7F
    LDA ScrollY                 ; CE81
    CLC                         ; CE83
    ADC MapSpeedY               ; CE84
    CMP #$F0                    ; CE86
    BCC LCE8C                   ; CE88
    LDA #$00                    ; CE8A
LCE8C:
    STA ScrollY                 ; CE8C
    LSR A                       ; CE8E
    LSR A                       ; CE8F
    LSR A                       ; CE90
    CMP CamTileRow              ; CE91
    BEQ LCE9B                   ; CE93
    LDA MapScrollRequest        ; CE95
    ORA #$04                    ; CE97
    STA MapScrollRequest        ; CE99
LCE9B:
    LDA MapScrollFlags          ; CE9B
    AND #$08                    ; CE9D
    BEQ LCEC0                   ; CE9F
    LDA MapSpeedY               ; CEA1
    CMP #$80                    ; CEA3
    BCC LCEC0                   ; CEA5
    LDA ScrollY                 ; CEA7
    CLC                         ; CEA9
    ADC MapSpeedY               ; CEAA
    BCS LCEB1                   ; CEAC
    SEC                         ; CEAE
    SBC #$10                    ; CEAF
LCEB1:
    STA ScrollY                 ; CEB1
    LSR A                       ; CEB3
    LSR A                       ; CEB4
    LSR A                       ; CEB5
    CMP CamTileRow              ; CEB6
    BEQ LCEC0                   ; CEB8
    LDA MapScrollRequest        ; CEBA
    ORA #$08                    ; CEBC
    STA MapScrollRequest        ; CEBE
LCEC0:
    RTS                         ; CEC0
MoveMapCamera:
    LDA MapScrollRequest        ; CEC1
    AND #$01                    ; CEC3
    BEQ LCEF2                   ; CEC5
    INC CamTileCol              ; CEC7
    LDA CamTileCol              ; CEC9
    AND #$1F                    ; CECB
    STA CamTileCol              ; CECD
    AND #$01                    ; CECF
    BNE LCEF2                   ; CED1
    INC CamMetaCol              ; CED3
    LDA CamMetaCol              ; CED5
    CMP #$10                    ; CED7
    BCC LCEF2                   ; CED9
    LDA #$00                    ; CEDB
    STA CamMetaCol              ; CEDD
    INC CamScreenCol            ; CEDF
    LDA MapWrapFlags            ; CEE1
    AND #$40                    ; CEE4
    BEQ LCEF2                   ; CEE6
    LDA CamScreenCol            ; CEE8
    CMP MapWidth                ; CEEA
    BNE LCEF2                   ; CEEC
    LDA #$00                    ; CEEE
    STA CamScreenCol            ; CEF0
LCEF2:
    LDA MapScrollRequest        ; CEF2
    AND #$02                    ; CEF4
    BEQ LCF26                   ; CEF6
    DEC CamTileCol              ; CEF8
    LDA CamTileCol              ; CEFA
    AND #$1F                    ; CEFC
    STA CamTileCol              ; CEFE
    AND #$01                    ; CF00
    BEQ LCF26                   ; CF02
    DEC CamMetaCol              ; CF04
    LDA CamMetaCol              ; CF06
    CMP #$FF                    ; CF08
    BCC LCF26                   ; CF0A
    LDA #$0F                    ; CF0C
    STA CamMetaCol              ; CF0E
    DEC CamScreenCol            ; CF10
    LDA MapWrapFlags            ; CF12
    AND #$40                    ; CF15
    BEQ LCF26                   ; CF17
    LDA CamScreenCol            ; CF19
    CMP #$FF                    ; CF1B
    BNE LCF26                   ; CF1D
    LDA MapWidth                ; CF1F
    SEC                         ; CF21
    SBC #$01                    ; CF22
    STA CamScreenCol            ; CF24
LCF26:
    LDA MapScrollRequest        ; CF26
    AND #$04                    ; CF28
    BEQ LCF5B                   ; CF2A
    INC CamTileRow              ; CF2C
    LDA CamTileRow              ; CF2E
    CMP #$1E                    ; CF30
    BNE LCF36                   ; CF32
    LDA #$00                    ; CF34
LCF36:
    STA CamTileRow              ; CF36
    AND #$01                    ; CF38
    BNE LCF5B                   ; CF3A
    INC CamMetaRow              ; CF3C
    LDA CamMetaRow              ; CF3E
    CMP #$10                    ; CF40
    BCC LCF5B                   ; CF42
    LDA #$00                    ; CF44
    STA CamMetaRow              ; CF46
    INC CamScreenRow            ; CF48
    LDA MapWrapFlags            ; CF4A
    AND #$80                    ; CF4D
    BEQ LCF5B                   ; CF4F
    LDA CamScreenRow            ; CF51
    CMP MapHeight               ; CF53
    BNE LCF5B                   ; CF55
    LDA #$00                    ; CF57
    STA CamScreenRow            ; CF59
LCF5B:
    LDA MapScrollRequest        ; CF5B
    AND #$08                    ; CF5D
    BEQ LCF93                   ; CF5F
    DEC CamTileRow              ; CF61
    LDA CamTileRow              ; CF63
    CMP #$FF                    ; CF65
    BNE LCF6B                   ; CF67
    LDA #$1D                    ; CF69
LCF6B:
    STA CamTileRow              ; CF6B
    AND #$01                    ; CF6D
    BEQ LCF93                   ; CF6F
    DEC CamMetaRow              ; CF71
    LDA CamMetaRow              ; CF73
    CMP #$FF                    ; CF75
    BCC LCF93                   ; CF77
    LDA #$0F                    ; CF79
    STA CamMetaRow              ; CF7B
    DEC CamScreenRow            ; CF7D
    LDA MapWrapFlags            ; CF7F
    AND #$80                    ; CF82
    BEQ LCF93                   ; CF84
    LDA CamScreenRow            ; CF86
    CMP #$FF                    ; CF88
    BNE LCF93                   ; CF8A
    LDA MapHeight               ; CF8C
    SEC                         ; CF8E
    SBC #$01                    ; CF8F
    STA CamScreenRow            ; CF91
LCF93:
    RTS                         ; CF93
DrawMapEdgeRight:
    LDA MapScrollRequest        ; CF94
    AND #$01                    ; CF96
    BEQ LCFD2                   ; CF98
    LDA CamScreenRow            ; CF9A
    STA MapScreenRow            ; CF9C
    LDA CamScreenCol            ; CF9E
    STA MapScreenCol            ; CFA0
    LDA CamMetaRow              ; CFA2
    STA MapMetaRow              ; CFA4
    LDA CamMetaCol              ; CFA6
    CLC                         ; CFA8
    ADC #$10                    ; CFA9
    CMP #$10                    ; CFAB
    BCC LCFC0                   ; CFAD
    INC MapScreenCol            ; CFAF
    PHA                         ; CFB1
    LDA MapScreenCol            ; CFB2
    CMP MapWidth                ; CFB4
    BNE LCFBC                   ; CFB6
    LDA #$00                    ; CFB8
    STA MapScreenCol            ; CFBA
LCFBC:
    PLA                         ; CFBC
    SEC                         ; CFBD
    SBC #$10                    ; CFBE
LCFC0:
    STA MapMetaCol              ; CFC0
    LDA CamTileRow              ; CFC2
    STA MapTileRow              ; CFC4
    LDA CamTileCol              ; CFC6
    CLC                         ; CFC8
    ADC #$20                    ; CFC9
    AND #$1F                    ; CFCB
    STA MapTileCol              ; CFCD
    JSR BuildMapColumn          ; CFCF
LCFD2:
    RTS                         ; CFD2
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; CFD3
    AND #$02                    ; CFD5
    BEQ LCFF4                   ; CFD7
    LDA CamScreenRow            ; CFD9
    STA MapScreenRow            ; CFDB
    LDA CamScreenCol            ; CFDD
    STA MapScreenCol            ; CFDF
    LDA CamMetaRow              ; CFE1
    STA MapMetaRow              ; CFE3
    LDA CamMetaCol              ; CFE5
    STA MapMetaCol              ; CFE7
    LDA CamTileRow              ; CFE9
    STA MapTileRow              ; CFEB
    LDA CamTileCol              ; CFED
    STA MapTileCol              ; CFEF
    JSR BuildMapColumn          ; CFF1
LCFF4:
    RTS                         ; CFF4
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; CFF5
    AND #$04                    ; CFF7
    BEQ LD038                   ; CFF9
    LDA CamScreenRow            ; CFFB
    STA MapScreenRow            ; CFFD
    LDA CamScreenCol            ; CFFF
    STA MapScreenCol            ; D001
    LDA CamMetaRow              ; D003
    CLC                         ; D005
    ADC #$0F                    ; D006
    CMP #$10                    ; D008
    BCC LD01D                   ; D00A
    INC MapScreenRow            ; D00C
    PHA                         ; D00E
    LDA MapScreenRow            ; D00F
    CMP MapHeight               ; D011
    BNE LD019                   ; D013
    LDA #$00                    ; D015
    STA MapScreenRow            ; D017
LD019:
    PLA                         ; D019
    SEC                         ; D01A
    SBC #$10                    ; D01B
LD01D:
    STA MapMetaRow              ; D01D
    LDA CamMetaCol              ; D01F
    STA MapMetaCol              ; D021
    LDA CamTileRow              ; D023
    CLC                         ; D025
    ADC #$1E                    ; D026
    CMP #$1E                    ; D028
    BCC LD02F                   ; D02A
    SEC                         ; D02C
    SBC #$1E                    ; D02D
LD02F:
    STA MapTileRow              ; D02F
    LDA CamTileCol              ; D031
    STA MapTileCol              ; D033
    JSR BuildMapRow             ; D035
LD038:
    RTS                         ; D038
DrawMapEdgeTop:
    LDA MapScrollRequest        ; D039
    AND #$08                    ; D03B
    BEQ LD05A                   ; D03D
    LDA CamScreenRow            ; D03F
    STA MapScreenRow            ; D041
    LDA CamScreenCol            ; D043
    STA MapScreenCol            ; D045
    LDA CamMetaRow              ; D047
    STA MapMetaRow              ; D049
    LDA CamMetaCol              ; D04B
    STA MapMetaCol              ; D04D
    LDA CamTileRow              ; D04F
    STA MapTileRow              ; D051
    LDA CamTileCol              ; D053
    STA MapTileCol              ; D055
    JSR BuildMapRow             ; D057
LD05A:
    RTS                         ; D05A
LimitMapScrollX:
; same code as LimitMapScrollX in the other kernel games: with CheckMapRightEdge stops the X scroll speed $7F at the map's edge
    LDA MapWrapFlags            ; D05B
    AND #$40                    ; D05E
    BNE LD09F                   ; D060
    LDA MapSpeedX               ; D062
    CMP #$80                    ; D064
    BCS LD081                   ; D066
    LDA #$10                    ; D068
    STA $0F                     ; D06A
    JSR CheckMapRightEdge       ; D06C
    BCC LD081                   ; D06F
    LDA ScrollX                 ; D071
    AND #$0F                    ; D073
    BEQ LD07D                   ; D075
    LDA MapScrollFlags          ; D077
    AND #$01                    ; D079
    BNE LD081                   ; D07B
LD07D:
    LDA #$00                    ; D07D
    STA MapSpeedX               ; D07F
LD081:
    LDA MapSpeedX               ; D081
    CMP #$80                    ; D083
    BCC LD09F                   ; D085
    LDA CamScreenCol            ; D087
    BNE LD09F                   ; D089
    LDA CamMetaCol              ; D08B
    BNE LD09F                   ; D08D
    LDA ScrollX                 ; D08F
    AND #$0F                    ; D091
    BEQ LD09B                   ; D093
    LDA MapScrollFlags          ; D095
    AND #$02                    ; D097
    BNE LD09F                   ; D099
LD09B:
    LDA #$00                    ; D09B
    STA MapSpeedX               ; D09D
LD09F:
    LDA MapWrapFlags            ; D09F
    AND #$80                    ; D0A2
    BNE LD0E3                   ; D0A4
    LDA MapSpeedY               ; D0A6
    CMP #$80                    ; D0A8
    BCS LD0C5                   ; D0AA
    LDA #$0F                    ; D0AC
    STA $0F                     ; D0AE
    JSR CheckMapBottomEdge      ; D0B0
    BCC LD0C5                   ; D0B3
    LDA ScrollY                 ; D0B5
    AND #$0F                    ; D0B7
    BEQ LD0C1                   ; D0B9
    LDA MapScrollFlags          ; D0BB
    AND #$04                    ; D0BD
    BNE LD0C5                   ; D0BF
LD0C1:
    LDA #$00                    ; D0C1
    STA MapSpeedY               ; D0C3
LD0C5:
    LDA MapSpeedY               ; D0C5
    CMP #$80                    ; D0C7
    BCC LD0E3                   ; D0C9
    LDA CamScreenRow            ; D0CB
    BNE LD0E3                   ; D0CD
    LDA CamMetaRow              ; D0CF
    BNE LD0E3                   ; D0D1
    LDA ScrollY                 ; D0D3
    AND #$0F                    ; D0D5
    BEQ LD0DF                   ; D0D7
    LDA MapScrollFlags          ; D0D9
    AND #$08                    ; D0DB
    BNE LD0E3                   ; D0DD
LD0DF:
    LDA #$00                    ; D0DF
    STA MapSpeedY               ; D0E1
LD0E3:
    RTS                         ; D0E3
GetMapScreenInfo:
    LDA MapScreenRow            ; D0E4
    STA $00                     ; D0E6
    LDA MapWidth                ; D0E8
    STA $01                     ; D0EA
    JSR Multiply8x8             ; D0EC
    LDA $02                     ; D0EF
    CLC                         ; D0F1
    ADC MapScreenCol            ; D0F2
    TAY                         ; D0F4
    LDA (MapScreenInfoTable),Y  ; D0F5
    RTS                         ; D0F7
LimitMapScrollX_2:
; same code as LimitMapScrollX_2 in the other kernel games
    LDA MapWrapFlags            ; D0F8
    AND #$40                    ; D0FB
    BNE LD16E                   ; D0FD
    LDA MapSpeedX               ; D0FF
    CMP #$80                    ; D101
    BCS LD138                   ; D103
    LDA MapTileCol              ; D105
    AND #$01                    ; D107
    BEQ LD138                   ; D109
    LDA ScrollX                 ; D10B
    CLC                         ; D10D
    ADC MapSpeedX               ; D10E
    LSR A                       ; D110
    LSR A                       ; D111
    LSR A                       ; D112
    CMP MapTileCol              ; D113
    BEQ LD138                   ; D115
    LDA #$11                    ; D117
    STA $0F                     ; D119
    JSR CheckMapRightEdge       ; D11B
    BCS LD12F                   ; D11E
    LDA MapMetaCol              ; D120
    CMP #$0F                    ; D122
    BCC LD138                   ; D124
    INC MapScreenCol            ; D126
    JSR GetMapScreenInfo        ; D128
    AND #$01                    ; D12B
    BNE LD138                   ; D12D
LD12F:
    LDA #$08                    ; D12F
    SEC                         ; D131
    SBC ScrollX                 ; D132
    AND #$07                    ; D134
    STA MapSpeedX               ; D136
LD138:
    LDA MapSpeedX               ; D138
    CMP #$80                    ; D13A
    BCC LD16E                   ; D13C
    LDA MapTileCol              ; D13E
    AND #$01                    ; D140
    BNE LD16E                   ; D142
    LDA ScrollX                 ; D144
    CLC                         ; D146
    ADC MapSpeedX               ; D147
    LSR A                       ; D149
    LSR A                       ; D14A
    LSR A                       ; D14B
    CMP MapTileCol              ; D14C
    BEQ LD16E                   ; D14E
    LDA MapScreenCol            ; D150
    ORA MapMetaCol              ; D152
    BEQ LD163                   ; D154
    LDA MapMetaCol              ; D156
    BNE LD16E                   ; D158
    DEC MapScreenCol            ; D15A
    JSR GetMapScreenInfo        ; D15C
    AND #$02                    ; D15F
    BNE LD16E                   ; D161
LD163:
    LDA ScrollX                 ; D163
    AND #$07                    ; D165
    EOR #$FF                    ; D167
    CLC                         ; D169
    ADC #$01                    ; D16A
    STA MapSpeedX               ; D16C
LD16E:
    LDA MapWrapFlags            ; D16E
    AND #$80                    ; D171
    BNE LD1E4                   ; D173
    LDA MapSpeedY               ; D175
    CMP #$80                    ; D177
    BCS LD1AE                   ; D179
    LDA MapTileRow              ; D17B
    AND #$01                    ; D17D
    BEQ LD1AE                   ; D17F
    LDA ScrollY                 ; D181
    CLC                         ; D183
    ADC MapSpeedY               ; D184
    LSR A                       ; D186
    LSR A                       ; D187
    LSR A                       ; D188
    CMP MapTileRow              ; D189
    BEQ LD1AE                   ; D18B
    LDA #$10                    ; D18D
    STA $0F                     ; D18F
    JSR CheckMapBottomEdge      ; D191
    BCS LD1A5                   ; D194
    LDA MapMetaRow              ; D196
    CMP #$0E                    ; D198
    BCC LD1AE                   ; D19A
    INC MapScreenRow            ; D19C
    JSR GetMapScreenInfo        ; D19E
    AND #$04                    ; D1A1
    BNE LD1AE                   ; D1A3
LD1A5:
    LDA #$08                    ; D1A5
    SEC                         ; D1A7
    SBC ScrollY                 ; D1A8
    AND #$07                    ; D1AA
    STA MapSpeedY               ; D1AC
LD1AE:
    LDA MapSpeedY               ; D1AE
    CMP #$80                    ; D1B0
    BCC LD1E4                   ; D1B2
    LDA MapTileRow              ; D1B4
    AND #$01                    ; D1B6
    BNE LD1E4                   ; D1B8
    LDA ScrollY                 ; D1BA
    CLC                         ; D1BC
    ADC MapSpeedY               ; D1BD
    LSR A                       ; D1BF
    LSR A                       ; D1C0
    LSR A                       ; D1C1
    CMP MapTileRow              ; D1C2
    BEQ LD1E4                   ; D1C4
    LDA MapScreenRow            ; D1C6
    ORA MapMetaRow              ; D1C8
    BEQ LD1D9                   ; D1CA
    LDA MapMetaRow              ; D1CC
    BNE LD1E4                   ; D1CE
    DEC MapScreenRow            ; D1D0
    JSR GetMapScreenInfo        ; D1D2
    AND #$08                    ; D1D5
    BNE LD1E4                   ; D1D7
LD1D9:
    LDA ScrollY                 ; D1D9
    AND #$07                    ; D1DB
    EOR #$FF                    ; D1DD
    CLC                         ; D1DF
    ADC #$01                    ; D1E0
    STA MapSpeedY               ; D1E2
LD1E4:
    RTS                         ; D1E4
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D1E5
    STA MapScreenRow            ; D1E7
    LDA CamScreenCol            ; D1E9
    STA MapScreenCol            ; D1EB
    LDA CamMetaRow              ; D1ED
    STA MapMetaRow              ; D1EF
    LDA CamMetaCol              ; D1F1
    STA MapMetaCol              ; D1F3
    LDA CamTileRow              ; D1F5
    STA MapTileRow              ; D1F7
    LDA CamTileCol              ; D1F9
    STA MapTileCol              ; D1FB
    LDA MapScrollFlags          ; D1FD
    AND #$50                    ; D1FF
    BNE LD241                   ; D201
    LDA MapMetaRow              ; D203
    BNE LD222                   ; D205
    LDA MapTileRow              ; D207
    AND #$01                    ; D209
    BNE LD222                   ; D20B
    LDA ScrollY                 ; D20D
    AND #$07                    ; D20F
    BNE LD222                   ; D211
    LDA MapScrollFlags          ; D213
    AND #$03                    ; D215
    STA MapScrollFlags          ; D217
    JSR GetMapScreenInfo        ; D219
    AND #$0C                    ; D21C
    ORA MapScrollFlags          ; D21E
    STA MapScrollFlags          ; D220
LD222:
    LDA MapMetaCol              ; D222
    BNE LD241                   ; D224
    LDA MapTileCol              ; D226
    AND #$01                    ; D228
    BNE LD241                   ; D22A
    LDA ScrollX                 ; D22C
    AND #$07                    ; D22E
    BNE LD241                   ; D230
    LDA MapScrollFlags          ; D232
    AND #$0C                    ; D234
    STA MapScrollFlags          ; D236
    JSR GetMapScreenInfo        ; D238
    AND #$03                    ; D23B
    ORA MapScrollFlags          ; D23D
    STA MapScrollFlags          ; D23F
LD241:
    RTS                         ; D241
CheckMapRightEdge:
    LDA CamScreenCol            ; D242
    STA $00                     ; D244
    LDA #$00                    ; D246
    STA $01                     ; D248
    ASL $00                     ; D24A
    ROL $01                     ; D24C
    ASL $00                     ; D24E
    ROL $01                     ; D250
    ASL $00                     ; D252
    ROL $01                     ; D254
    ASL $00                     ; D256
    ROL $01                     ; D258
    LDA $00                     ; D25A
    CLC                         ; D25C
    ADC CamMetaCol              ; D25D
    STA $00                     ; D25F
    LDA $01                     ; D261
    ADC #$00                    ; D263
    STA $01                     ; D265
    LDA $00                     ; D267
    CLC                         ; D269
    ADC $0F                     ; D26A
    STA $00                     ; D26C
    LDA $01                     ; D26E
    ADC #$00                    ; D270
    STA $01                     ; D272
    LDA $00                     ; D274
    SEC                         ; D276
    SBC MapRightLimit           ; D277
    LDA $01                     ; D279
    SBC MapRightLimit+1         ; D27B
    RTS                         ; D27D
CheckMapBottomEdge:
    LDA CamScreenRow            ; D27E
    STA $00                     ; D280
    LDA #$00                    ; D282
    STA $01                     ; D284
    ASL $00                     ; D286
    ROL $01                     ; D288
    ASL $00                     ; D28A
    ROL $01                     ; D28C
    ASL $00                     ; D28E
    ROL $01                     ; D290
    ASL $00                     ; D292
    ROL $01                     ; D294
    LDA $00                     ; D296
    CLC                         ; D298
    ADC CamMetaRow              ; D299
    STA $00                     ; D29B
    LDA $01                     ; D29D
    ADC #$00                    ; D29F
    STA $01                     ; D2A1
    LDA $00                     ; D2A3
    CLC                         ; D2A5
    ADC $0F                     ; D2A6
    STA $00                     ; D2A8
    LDA $01                     ; D2AA
    ADC #$00                    ; D2AC
    STA $01                     ; D2AE
    LDA $00                     ; D2B0
    SEC                         ; D2B2
    SBC MapBottomLimit          ; D2B3
    LDA $01                     ; D2B5
    SBC MapBottomLimit+1        ; D2B7
    RTS                         ; D2B9
SetMetatileAttribute:
    LDA MapTileRow              ; D2BA
    AND #$1C                    ; D2BC
    ASL A                       ; D2BE
    ASL A                       ; D2BF
    ASL A                       ; D2C0
    ORA MapTileCol              ; D2C1
    LSR A                       ; D2C3
    LSR A                       ; D2C4
    TAX                         ; D2C5
    LDA MapTileCol              ; D2C6
    AND #$02                    ; D2C8
    LSR A                       ; D2CA
    LSR A                       ; D2CB
    PHP                         ; D2CC
    LDA MapTileRow              ; D2CD
    AND #$02                    ; D2CF
    LSR A                       ; D2D1
    PLP                         ; D2D2
    ROL A                       ; D2D3
    ASL A                       ; D2D4
    ASL A                       ; D2D5
    LDY #$04                    ; D2D6
    CLC                         ; D2D8
    ADC ($04),Y                 ; D2D9
    TAY                         ; D2DB
    LDA AttrTableCopy,X         ; D2DC
    AND LD328,Y                 ; D2DF
    ORA LD318,Y                 ; D2E2
    STA AttrTableCopy,X         ; D2E5
    RTS                         ; D2E8
SetMetatileAttribute_2:
    LDA MapTileRow              ; D2E9
    AND #$1C                    ; D2EB
    ASL A                       ; D2ED
    ASL A                       ; D2EE
    ASL A                       ; D2EF
    ORA MapTileCol              ; D2F0
    LSR A                       ; D2F2
    LSR A                       ; D2F3
    TAX                         ; D2F4
    LDA MapTileCol              ; D2F5
    AND #$02                    ; D2F7
    LSR A                       ; D2F9
    LSR A                       ; D2FA
    PHP                         ; D2FB
    LDA MapTileRow              ; D2FC
    AND #$02                    ; D2FE
    LSR A                       ; D300
    PLP                         ; D301
    ROL A                       ; D302
    ASL A                       ; D303
    ASL A                       ; D304
    LDY #$04                    ; D305
    CLC                         ; D307
    ADC ($04),Y                 ; D308
    TAY                         ; D30A
    LDA AttrTableCopy,X         ; D30B
    AND LD328,Y                 ; D30E
    ORA LD318,Y                 ; D311
    STA AttrTableCopy,X         ; D314
    RTS                         ; D317
LD318:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD328:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD338:
    RTS                         ; D338
SpawnMapObjects:
; only while $87 = $80 (never: dead code): copies 16-byte object records of map $5C to $0C02-$0C11 and spawns those at the camera position $8C-$8F
    LDA MapScrollRequest        ; D339
    CMP #$80                    ; D33B
    BNE LD338                   ; D33D
    LDA MapBank                 ; D33F
    STA Addr8000Bank            ; D341
    JSR MapRom8000              ; D343
LD346:
    LDA MapNumber               ; D346
    ASL A                       ; D348
    TAY                         ; D349
    LDA LC239,Y                 ; D34A
    STA $02                     ; D34D
    LDA LC239+1,Y               ; D34F
    STA $03                     ; D352
    BCC LD360                   ; D354
    LDA LC339,Y                 ; D356
    STA $02                     ; D359
    LDA LC339+1,Y               ; D35B
    STA $03                     ; D35E
LD360:
    LDY #$04                    ; D360
    LDA ($02),Y                 ; D362
    STA $04                     ; D364
    INY                         ; D366
    LDA ($02),Y                 ; D367
    STA $05                     ; D369
    LDA SpawnListPos            ; D36B
    STA $00                     ; D36E
    LDA #$00                    ; D370
    STA $01                     ; D372
    ASL $00                     ; D374
    ROL $01                     ; D376
    ASL $00                     ; D378
    ROL $01                     ; D37A
    ASL $00                     ; D37C
    ROL $01                     ; D37E
    ASL $00                     ; D380
    ROL $01                     ; D382
    LDA $04                     ; D384
    CLC                         ; D386
    ADC $00                     ; D387
    STA $02                     ; D389
    LDA $05                     ; D38B
    ADC $01                     ; D38D
    STA $03                     ; D38F
    LDY #$00                    ; D391
    LDA ($02),Y                 ; D393
    CMP #$FF                    ; D395
    BNE LD39A                   ; D397
    RTS                         ; D399
LD39A:
    STA SpawnType               ; D39A
    INY                         ; D39D
    LDA ($02),Y                 ; D39E
    STA SpawnAction             ; D3A0
    INY                         ; D3A3
    LDA ($02),Y                 ; D3A4
    STA SpawnAnimSet            ; D3A6
    INY                         ; D3A9
    LDA ($02),Y                 ; D3AA
    STA SpawnAngle              ; D3AC
    INY                         ; D3AF
    LDA ($02),Y                 ; D3B0
    STA SpawnY                  ; D3B2
    INY                         ; D3B5
    LDA ($02),Y                 ; D3B6
    STA SpawnYHi                ; D3B8
    INY                         ; D3BB
    LDA ($02),Y                 ; D3BC
    STA SpawnX                  ; D3BE
    INY                         ; D3C1
    LDA ($02),Y                 ; D3C2
    STA SpawnXHi                ; D3C4
    INY                         ; D3C7
    LDA ($02),Y                 ; D3C8
    STA SpawnHitClass           ; D3CA
    INY                         ; D3CD
    LDA ($02),Y                 ; D3CE
    STA SpawnFlags              ; D3D0
    INY                         ; D3D3
    LDA ($02),Y                 ; D3D4
    STA SpawnHealth             ; D3D6
    INY                         ; D3D9
    LDA ($02),Y                 ; D3DA
    STA SpawnDamage             ; D3DC
    INY                         ; D3DF
    LDA ($02),Y                 ; D3E0
    STA SpawnProBank            ; D3E2
    INY                         ; D3E5
    LDA ($02),Y                 ; D3E6
    STA SpawnFrameBank          ; D3E8
    INY                         ; D3EB
    LDA ($02),Y                 ; D3EC
    STA SpawnSpriteAttr         ; D3EE
    INY                         ; D3F1
    LDA ($02),Y                 ; D3F2
    STA SpawnByte15             ; D3F4
    LDA SpawnY                  ; D3F7
    SEC                         ; D3FA
    SBC CameraY                 ; D3FB
    LDA SpawnYHi                ; D3FD
    SBC CameraY+1               ; D400
    BNE LD422                   ; D402
    LDA SpawnX                  ; D404
    SEC                         ; D407
    SBC CameraX                 ; D408
    LDA SpawnXHi                ; D40A
    SBC CameraX+1               ; D40D
    BNE LD422                   ; D40F
    LDA SpawnHitClass           ; D411
    AND #$3F                    ; D414
    STA SpawnHitClass           ; D416
    JSR SpawnMapObjectByClass   ; D419
    INC SpawnListPos            ; D41C
    JMP LD346                   ; D41F
LD422:
    RTS                         ; D422
SpawnMapObjectByClass:
; JumpTableA on bits 4-5 of $0C0A: 0 SpawnMapObjectSlots1to13, 1 and 2 SpawnMapObjectSlot15, 3 SpawnMapObjectSlot14
    LDA SpawnHitClass           ; D423
    AND #$30                    ; D426
    LSR A                       ; D428
    LSR A                       ; D429
    LSR A                       ; D42A
    LSR A                       ; D42B
    JSR JumpTableA              ; D42C
; data region $1FD42F-$1FD436 (table): bank 0FE: the JumpTableA table at $D42F (4 words: SpawnMapObjectSlots1to13, SpawnMapObjectSlot15 twice, SpawnMapObjectSlot14, up to $D437), read with SpawnHitClass >> 4
    .word SpawnMapObjectSlots1to13; D42F
    .word SpawnMapObjectSlot15  ; D431
    .word SpawnMapObjectSlot15  ; D433
    .word SpawnMapObjectSlot14  ; D435
SpawnMapObjectSlots1to13:
; $0C0A &= $0F, record at $0C02, SpawnObjectSlots1to13 (group 0 of the table at $D42F)
    LDA SpawnHitClass           ; D437
    AND #$0F                    ; D43A
    STA SpawnHitClass           ; D43C
    LDA #$02                    ; D43F
    STA $04                     ; D441
    LDA #$0C                    ; D443
    STA $05                     ; D445
    JSR EmptyRoutine            ; D447
    JSR SpawnObjectSlots1to13   ; D44A
    RTS                         ; D44D
SpawnMapObjectSlot15:
; $0C0A &= $3F, SpawnObjectSlot15 (groups 1 and 2)
    LDA SpawnHitClass           ; D44E
    AND #$3F                    ; D451
    STA SpawnHitClass           ; D453
    LDA #$02                    ; D456
    STA $04                     ; D458
    LDA #$0C                    ; D45A
    STA $05                     ; D45C
    JSR EmptyRoutine            ; D45E
    JSR SpawnObjectSlot15       ; D461
    RTS                         ; D464
SpawnMapObjectSlot14:
; $0C0A &= $0F, SpawnObjectSlot14 (group 3)
    LDA SpawnHitClass           ; D465
    AND #$0F                    ; D468
    STA SpawnHitClass           ; D46A
    LDA #$02                    ; D46D
    STA $04                     ; D46F
    LDA #$0C                    ; D471
    STA $05                     ; D473
    JSR EmptyRoutine            ; D475
    JSR SpawnObjectSlot14       ; D478
    RTS                         ; D47B
HitCenterOfX:
    JSR HitCenterYOfX           ; D47C
    JSR HitCenterXOfX           ; D47F
    RTS                         ; D482
HitCenterYOfX:
    LDA ObjHitBottom,X          ; D483
    CLC                         ; D486
    ADC ObjHitTop,X             ; D487
    LSR A                       ; D48A
    STA $0E                     ; D48B
    LDA EVTYPosiL,X             ; D48D
    SEC                         ; D490
    SBC ObjHitTop,X             ; D491
    STA HitCenterY              ; D494
    LDA ObjYHi,X                ; D496
    SBC #$00                    ; D499
    STA HitCenterY+1            ; D49B
    LDA HitCenterY              ; D49D
    CLC                         ; D49F
    ADC $0E                     ; D4A0
    STA HitCenterY              ; D4A2
    LDA HitCenterY+1            ; D4A4
    ADC #$00                    ; D4A6
    STA HitCenterY+1            ; D4A8
    RTS                         ; D4AA
HitCenterXOfX:
    LDA ObjHitRight,X           ; D4AB
    CLC                         ; D4AE
    ADC ObjHitLeft,X            ; D4AF
    LSR A                       ; D4B2
    STA HitHalfWidth            ; D4B3
    LDA EVTXPosiL,X             ; D4B5
    SEC                         ; D4B8
    SBC ObjHitLeft,X            ; D4B9
    STA HitCenterX              ; D4BC
    LDA ObjXHi,X                ; D4BE
    SBC #$00                    ; D4C1
    STA HitCenterX+1            ; D4C3
    LDA HitCenterX              ; D4C5
    CLC                         ; D4C7
    ADC HitHalfWidth            ; D4C8
    STA HitCenterX              ; D4CA
    LDA HitCenterX+1            ; D4CC
    ADC #$00                    ; D4CE
    STA HitCenterX+1            ; D4D0
    RTS                         ; D4D2
HitCenterOfY:
    JSR HitCenterYOfY           ; D4D3
    JSR HitCenterXOfY           ; D4D6
    RTS                         ; D4D9
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; D4DA
    CLC                         ; D4DD
    ADC ObjHitTop,Y             ; D4DE
    LSR A                       ; D4E1
    STA $00                     ; D4E2
    LDA EVTYPosiL,Y             ; D4E4
    SEC                         ; D4E7
    SBC ObjHitTop,Y             ; D4E8
    STA $06                     ; D4EB
    LDA ObjYHi,Y                ; D4ED
    SBC #$00                    ; D4F0
    STA $07                     ; D4F2
    LDA $06                     ; D4F4
    CLC                         ; D4F6
    ADC $00                     ; D4F7
    STA $06                     ; D4F9
    LDA $07                     ; D4FB
    ADC #$00                    ; D4FD
    STA $07                     ; D4FF
    RTS                         ; D501
HitCenterXOfY:
    LDA ObjHitRight,Y           ; D502
    CLC                         ; D505
    ADC ObjHitLeft,Y            ; D506
    LSR A                       ; D509
    STA $04                     ; D50A
    LDA EVTXPosiL,Y             ; D50C
    SEC                         ; D50F
    SBC ObjHitLeft,Y            ; D510
    STA $02                     ; D513
    LDA ObjXHi,Y                ; D515
    SBC #$00                    ; D518
    STA $03                     ; D51A
    LDA $02                     ; D51C
    CLC                         ; D51E
    ADC $04                     ; D51F
    STA $02                     ; D521
    LDA $03                     ; D523
    ADC #$00                    ; D525
    STA $03                     ; D527
    RTS                         ; D529
TestHitOverlap:
    LDA $0E                     ; D52A
    CLC                         ; D52C
    ADC $00                     ; D52D
    STA $00                     ; D52F
    LDA HitHalfWidth            ; D531
    CLC                         ; D533
    ADC $04                     ; D534
    STA $04                     ; D536
    LDA HitCenterY              ; D538
    SEC                         ; D53A
    SBC $06                     ; D53B
    STA $06                     ; D53D
    LDA HitCenterY+1            ; D53F
    SBC $07                     ; D541
    STA $07                     ; D543
    BPL LD558                   ; D545
    LDA $06                     ; D547
    EOR #$FF                    ; D549
    CLC                         ; D54B
    ADC #$01                    ; D54C
    STA $06                     ; D54E
    LDA $07                     ; D550
    EOR #$FF                    ; D552
    ADC #$00                    ; D554
    STA $07                     ; D556
LD558:
    LDA HitCenterX              ; D558
    SEC                         ; D55A
    SBC $02                     ; D55B
    STA $02                     ; D55D
    LDA HitCenterX+1            ; D55F
    SBC $03                     ; D561
    STA $03                     ; D563
    BPL LD578                   ; D565
    LDA $02                     ; D567
    EOR #$FF                    ; D569
    CLC                         ; D56B
    ADC #$01                    ; D56C
    STA $02                     ; D56E
    LDA $03                     ; D570
    EOR #$FF                    ; D572
    ADC #$00                    ; D574
    STA $03                     ; D576
LD578:
    LDA $07                     ; D578
    BNE LD58B                   ; D57A
    LDA $03                     ; D57C
    BNE LD58B                   ; D57E
    LDA $00                     ; D580
    CMP $06                     ; D582
    BCC LD58C                   ; D584
    LDA $04                     ; D586
    CMP $02                     ; D588
    RTS                         ; D58A
LD58B:
    CLC                         ; D58B
LD58C:
    RTS                         ; D58C
RecordHit:
; same code as RecordHit in the other kernel games: marks both objects in $09E0 (partner, bit 6) and subtracts damage $09C0 from HP $09B0
    TXA                         ; D58D
    ORA #$40                    ; D58E
    STA ObjHitBy,Y              ; D590
    TYA                         ; D593
    ORA #$40                    ; D594
    STA ObjHitBy,X              ; D596
    LDA ObjHealth,X             ; D599
    CMP #$FF                    ; D59C
    BEQ LD5AB                   ; D59E
    SEC                         ; D5A0
    SBC ObjDamage,Y             ; D5A1
    BCS LD5A8                   ; D5A4
    LDA #$00                    ; D5A6
LD5A8:
    STA ObjHealth,X             ; D5A8
LD5AB:
    LDA ObjHealth,Y             ; D5AB
    CMP #$FF                    ; D5AE
    BEQ LD5BD                   ; D5B0
    SEC                         ; D5B2
    SBC ObjDamage,X             ; D5B3
    BCS LD5BA                   ; D5B6
    LDA #$00                    ; D5B8
LD5BA:
    STA ObjHealth,Y             ; D5BA
LD5BD:
    RTS                         ; D5BD
    LDX #$00                    ; D5BE
LD5C0:
    LDA ObjHitClass,X           ; D5C0
    AND #$0F                    ; D5C3
    BEQ LD5EA                   ; D5C5
    JSR HitCenterOfX            ; D5C7
    LDY #$0F                    ; D5CA
LD5CC:
    TYA                         ; D5CC
    EOR FrameCounter            ; D5CD
    AND #$01                    ; D5CF
    BNE LD5E5                   ; D5D1
    LDA ObjHitClass,Y           ; D5D3
    AND #$0F                    ; D5D6
    BEQ LD5E5                   ; D5D8
    JSR HitCenterOfY            ; D5DA
    JSR TestHitOverlap          ; D5DD
    BCC LD5E5                   ; D5E0
    JSR RecordHit               ; D5E2
LD5E5:
    INY                         ; D5E5
    CPY #$0F                    ; D5E6
    BNE LD5CC                   ; D5E8
LD5EA:
    INX                         ; D5EA
    CPX #$01                    ; D5EB
    BNE LD5C0                   ; D5ED
    RTS                         ; D5EF
CheckPlayerHitsSlots1to13:
; object 0 against objects 1-13 on alternate frames; the loop body is dead code (every object has hit class 0)
    LDX #$00                    ; D5F0
LD5F2:
    LDA ObjHitClass,X           ; D5F2
    AND #$0F                    ; D5F5
    BEQ LD61C                   ; D5F7
    JSR HitCenterOfX            ; D5F9
    LDY #$01                    ; D5FC
LD5FE:
    TYA                         ; D5FE
    EOR FrameCounter            ; D5FF
    AND #$01                    ; D601
    BNE LD617                   ; D603
; data region $1FD605-$1FD616 (code): code that decoded code at $D603 (bank 0FE) branches, falls or calls into; not decoded by disasm.py
    LDA ObjHitClass,Y           ; D605
    AND #$0F                    ; D608
    BEQ LD617                   ; D60A
    JSR HitCenterOfY            ; D60C
    JSR TestHitOverlap          ; D60F
    BCC LD617                   ; D612
    JSR RecordHit               ; D614
LD617:
    INY                         ; D617
    CPY #$0E                    ; D618
    BNE LD5FE                   ; D61A
LD61C:
    INX                         ; D61C
    CPX #$01                    ; D61D
    BNE LD5F2                   ; D61F
    RTS                         ; D621
    LDX #$00                    ; D622
LD624:
    LDA ObjHitClass,X           ; D624
    AND #$0F                    ; D627
    BEQ LD64E                   ; D629
    JSR HitCenterOfX            ; D62B
    LDY #$0E                    ; D62E
LD630:
    TYA                         ; D630
    EOR FrameCounter            ; D631
    AND #$01                    ; D633
    BNE LD649                   ; D635
    LDA ObjHitClass,Y           ; D637
    AND #$0F                    ; D63A
    BEQ LD649                   ; D63C
    JSR HitCenterOfY            ; D63E
    JSR TestHitOverlap          ; D641
    BCC LD649                   ; D644
    JSR RecordHit               ; D646
LD649:
    INY                         ; D649
    CPY #$0F                    ; D64A
    BNE LD630                   ; D64C
LD64E:
    INX                         ; D64E
    CPX #$01                    ; D64F
    BNE LD624                   ; D651
    RTS                         ; D653
; data region $1FD654-$1FD655 (unused): bank 0FE: start of a hit-check loop routine at $D654 that decodes cleanly to RTS at $D685 (objects 1-13 with HP $09D0 against object 15 on alternate frames: HitCenterYOfX $D47C, HitCenterYOfY $D4D3, TestHitOverlap $D52A, RecordHit $D58D); its other bytes are identified as copies of the same loop elsewhere; nothing calls $D654
    .byte $A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$7C,$D4,$A0,$0F,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$D3,$D4,$20
    .byte $2A,$D5,$90,$03,$20,$8D,$D5,$C8,$C0,$0F,$D0,$E2,$E8,$E0
; data region $1FD682-$1FD687 (unused): bank 0FE: the end of the routine at $D654 (CPX #$0E / BNE / RTS) and the start of the same loop at $D686 against object 14 (to RTS at $D6B7); nothing calls $D686
    .byte $0E,$D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$7C,$D4
    .byte $A0,$0E,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B
    .byte $20,$D3,$D4,$20,$2A,$D5,$90,$03,$20,$8D,$D5,$C8,$C0,$0F,$D0,$E2
    .byte $E8,$E0
; data region $1FD6B4-$1FD6F1 (unused): bank 0FE: the end of the routine at $D686 and a third hit-check loop at $D6B8 (object 0 against objects 15, recording the partners in $0BE0; RTS at $D6F4), like CheckPlayerHits of the other kernel games; nothing calls $D6B8
    .byte $0E,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D
    .byte $E0,$0B,$20,$7C,$D4,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF
    .byte $99,$E0,$0B,$20,$D3,$D4,$20,$2A,$D5,$90,$0B,$20,$8D,$D5,$98,$9D
    .byte $E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
; data region $1FD6F2-$1FD6F4 (unused): bank 0FE $D6F2-$D6F4: BNE $D6BA / RTS, the last 3 bytes of the uncalled hit-check loop at $D6B8 that the line before identifies (it names the RTS at $D6F4); they follow CPX #$01 at $D6F0 on its instruction boundary, and no operand, word or immediate pair in banks 0F0-0FF gives $D6F2 or $D6F4
    .byte $D0,$C6,$60
ClearHitFlags:
; same code as ClearHitFlags in the other kernel games: clears bit 6 of $09E0 for all 16 objects
    LDX #$00                    ; D6F5
LD6F7:
    LDA ObjHitBy,X              ; D6F7
    AND #$40                    ; D6FA
    BEQ LD706                   ; D6FC
    LDA ObjHitBy,X              ; D6FE
    AND #$BF                    ; D701
    STA ObjHitBy,X              ; D703
LD706:
    INX                         ; D706
    CPX #$10                    ; D707
    BNE LD6F7                   ; D709
    RTS                         ; D70B
SilenceSquare1:
    LDA #$30                    ; D70C
    STA SQ1_VOL                 ; D70E
    STA Sq1RegCopy              ; D711
    LDA #$7F                    ; D714
    STA SQ1_SWEEP               ; D716
    STA Sq1RegCopy+1            ; D719
    LDA #$00                    ; D71C
    STA SQ1_LO                  ; D71E
    STA Sq1RegCopy+2            ; D721
    LDA #$00                    ; D724
    STA SQ1_HI                  ; D726
    STA Sq1RegCopy+3            ; D729
    RTS                         ; D72C
; data region $1FD72D-$1FD747 (unused): bank 0FE: the start of a copy of the shared engine's UpdateEngineSpeed ($D4B7 in engine10: old speed, minus object 0's Y speed / 8) with its variables at $054F/$0550, falling into the decoded code at $D748; nothing calls $D72D
    .byte $AD,$50,$05,$8D,$4F,$05,$A2,$00,$BD,$20,$09,$49,$FF,$18,$69,$01
    .byte $85,$01,$BD,$10,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D748
    ROR $00                     ; D74A
    LSR $01                     ; D74C
    ROR $00                     ; D74E
    LSR $01                     ; D750
    ROR $00                     ; D752
    LDA $00                     ; D754
    STA SpeedYEighth            ; D756
    RTS                         ; D759
; data region $1FD75A-$1FD76A (unused): bank 0FE: start of a copy of the shared engine's CheckCarNearPlayer ($D4E0 in engine10: |Y of object X - Y of object 0| < $48), variables at $0551+ instead of zero page; the rest of it is identified as a copy of engine10's code; nothing calls $D75A
    .byte $A0,$00,$BD,$40,$08,$38,$F9,$40,$08,$85,$00,$BD,$50,$08,$F9,$50
    .byte $08,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00,$A5,$01
    .byte $49,$FF,$69,$00,$85,$01,$A5,$01,$D0
; data region $1FD783-$1FD7F6 (unused): bank 0FE: the rest of the engine10 car-sound copy: end of CheckCarNearPlayer, SetEngineSoundNear ($D791), PlaySfx1Every16Frames, PlaySfx3/4/5/6 ($D79F-$D7F0, each LDA #n / JSR PlaySfx $DAD2 / RTS), the start of UpdateEngineSound ($D7F2); code that decodes cleanly, nothing in Fun Moves calls it
    .byte $0C,$A5,$00,$C9,$48,$B0,$06,$8D,$51,$05,$20,$91,$D7,$60,$AD,$6B
    .byte $05,$D0,$08,$AD,$55,$05,$09,$01,$8D,$55,$05,$60,$AD,$55,$05,$09
    .byte $80,$8D,$55,$05,$A9,$01,$20,$D2,$DA,$60,$AD,$55,$05,$09,$80,$8D
    .byte $55,$05,$A5,$26,$29,$0F,$D0,$05,$A9,$01,$20,$D2,$DA,$60,$AD,$55
    .byte $05,$09,$80,$8D,$55,$05,$A9,$03,$20,$D2,$DA,$60,$A9,$04,$20,$D2
    .byte $DA,$60,$AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$05,$20,$D2,$DA,$60
    .byte $AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$06,$20,$D2,$DA,$60,$60,$20
    .byte $F9,$DA,$AD,$6B
; data region $1FD7F7-$1FD7F7 (unused): bank 0FE $D7F7: the high operand byte of LDA $056B at $D7F5 in UpdateEngineSound ($D7F2) of the car-sound library copy that the lines before and after identify and that nothing in Fun Moves calls. Its only read flag is the wrong-page dummy read of the taken BNE $D6F7 at $D709
    .byte $05
; data region $1FD7F8-$1FD85E (unused): bank 0FE: engine10 car-sound copy continued: UpdateEngineSound's JumpTableA call and its table at $D809 ($D80D EngineToneSpeed, $DA60 EngineToneNear), EngineToneSpeed (square 1 period from the table at $D860, written to $4000-$4003) and ScaleEngineWobble; the same code as engine10 $D56A-$D5CB with $05xx variables
    .byte $D0,$F7,$AD,$55,$05,$29,$80,$D0,$F0,$AD,$55,$05,$29,$7F,$20,$49
    .byte $E1,$0D,$D8,$60,$DA,$AD,$4F,$05,$4A,$AA,$BD,$60,$D8,$38,$FD,$61
    .byte $D8,$20,$41,$D8,$A9,$BF,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$BD,$60
    .byte $D8,$38,$ED,$54,$05,$8D,$02,$40,$BD,$60,$D9,$E9,$00,$CD,$59,$05
    .byte $F0,$06,$8D,$03,$40,$8D,$59,$05,$60,$8D,$54,$05,$AD,$50,$05,$29
    .byte $03,$A8,$4E,$54,$05,$4E,$54,$05,$AD,$54,$05,$88,$30,$06,$18,$6D
    .byte $54,$05,$90,$F7,$8D,$54,$05,$60,$7E,$63,$48,$2D,$12,$F8,$DF,$C6
    .byte $AD,$94,$7C,$64,$4D,$36,$1F,$08,$F2,$DC,$C7,$B2,$9D,$88,$74,$60
    .byte $4C,$38,$25,$12,$00,$ED,$DB,$C9,$B8,$A6,$95,$85,$74,$64,$53,$44
    .byte $34,$24,$15,$06,$F7,$E9,$DA,$CC,$BE,$B1,$A3,$96,$88,$7B,$6F,$62
    .byte $56,$49,$3D,$31,$26,$1A,$0F,$03,$F8,$ED,$E3,$D8,$CE,$C3,$B9,$AF
    .byte $A5,$9B,$92,$88,$7F,$76,$6D,$64,$5B,$52,$4A,$42,$39,$31,$29,$21
    .byte $19,$11,$0A,$02,$FB,$F4,$EC,$E5,$DE,$D8,$D1,$CA,$C3,$BD,$B7,$B0
    .byte $AA,$A4,$9E,$98,$92,$8C,$87,$81,$7B,$76,$71,$6B,$66,$61,$5C,$57
    .byte $52,$4D,$48,$43,$3F,$3A,$36,$31,$2D,$28,$24,$20,$1C,$18,$14,$10
    .byte $0C,$08,$04,$00,$FD,$F9,$F5,$F2,$EE,$EB,$E8,$E4,$E1,$DE,$DB,$D7
    .byte $D4,$D1,$CE,$CB,$C8,$C5,$C3,$C0,$BD,$BA,$B8,$B5,$B2,$B0,$AD,$AB
    .byte $A8,$A6,$A3,$A1,$9F,$9C,$9A,$98,$96,$93,$91,$8F,$8D,$8B,$89,$87
    .byte $85,$83,$81,$7F,$7E,$7C,$7A,$78,$76,$75,$73,$71,$70,$6E,$6D,$6B
    .byte $69,$68,$66,$65,$63,$62,$61,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$07,$07,$07,$07,$07,$06,$06,$06
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$05,$05,$05,$05,$05,$05,$05,$05
    .byte $05,$05,$05,$05,$05,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$04,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $1FDA60-$1FDA88 (unused): bank 0FE: engine10 car-sound copy: EngineToneNear ($DA60, table entry 1 of $D809; engine10 $D7CB): square 1 volume from the table at $DA8A, period $1AC + $48 - $0551
    .byte $AE,$51,$05,$BD,$8A,$DA,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$A9,$48
    .byte $38,$ED,$51,$05,$18,$69,$AC,$8D,$02,$40,$AD,$59,$05,$C9,$01,$F0
    .byte $08,$A9,$01,$8D,$03,$40,$8D,$59,$05,$60,$B1,$B1,$B2,$B2,$B3,$B3
    .byte $B4,$B4,$B5,$B5,$B6,$B6,$B7,$B7,$B8,$B8,$B9,$B9,$BA,$BA,$BB,$BB
    .byte $BC,$BC,$BD,$BD,$BE,$BE,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BC,$B8
    .byte $B4,$B0,$48
; data region $1FDAD3-$1FDB81 (unused): bank 0FE: engine10 car-sound copy: PlaySfx ($DAD2, engine10 $D839), UpdateSfx ($DAF9, engine10 $D85A; period, volume and wait commands written to $4000-$4003) and NextSfxByte ($DB75); called only by the copy's own PlaySfx1-6, which nothing calls
    .byte $AD,$6B,$05,$D0,$1F,$68,$8D,$6B,$05,$98,$48,$AD,$6B,$05,$0A,$A8
    .byte $B9,$82,$DB,$8D,$52,$05,$B9,$83,$DB,$8D,$53,$05,$A9,$01,$8D,$6A
    .byte $05,$68,$A8,$60,$68,$60,$AD,$52,$05,$85,$04,$AD,$53,$05,$85,$05
    .byte $AD,$6B,$05,$F0,$6C,$AD,$6A,$05,$F0,$62,$CE,$6A,$05,$F0,$04,$60
    .byte $20,$75,$DB,$A0,$00,$B1,$04,$29,$C0,$F0,$28,$38,$E9,$40,$4A,$4A
    .byte $4A,$4A,$AA,$B1,$04,$29,$3F,$0A,$A8,$B9,$F7,$DB,$9D,$02,$40,$9D
    .byte $58,$05,$B9,$F6,$DB,$DD,$59,$05,$F0,$D6,$9D,$03,$40,$9D,$59,$05
    .byte $4C,$13,$DB,$B1,$04,$29,$20,$D0,$09,$B1,$04,$8D,$6A,$05,$20,$75
    .byte $DB,$60,$B1,$04,$29,$10,$D0,$13,$B1,$04,$29,$0F,$AA,$20,$75,$DB
    .byte $B1,$04,$9D,$00,$40,$9D,$56,$05,$4C,$13,$DB,$60,$A9,$00,$8D,$6B
    .byte $05,$60,$EE,$52,$05,$E6,$04,$D0,$05,$EE,$53,$05,$E6,$05,$60
; data region $1FDB82-$1FDB91 (unused): bank 0FE: engine10 car-sound copy: the sound effect pointer table (8 words: $DB92, $DB93, $DBA5, $DBB6, $DBC3, $DBD0, $DBE9, $DBDC) read by the copy's PlaySfx ($DAE3 LDA $DB82,Y), like engine10's table at $D8D6
    .addr LDB92                 ; DB82
    .addr LDB93                 ; DB84
    .addr LDBA5                 ; DB86
    .addr LDBB6                 ; DB88
    .addr LDBC3                 ; DB8A
    .addr LDBD0                 ; DB8C
    .addr LDBE9                 ; DB8E
    .addr LDBDC                 ; DB90
LDB92:
; data region $1FDB92-$1FDB9E (unused): bank 0FE: start of the engine10 car-sound copy's effect streams ($DB92, $DB93 from the table at $DB82: period and volume commands as in engine10's streams at $D8E7), the rest of them identified as copies of engine10's
    .byte $00
LDB93:
    .byte $20,$9D,$21,$7F,$6A,$01,$6C,$01,$69,$01,$6C,$01,$69,$01,$6B,$23
    .byte $28,$00
LDBA5:
    .byte $20,$3F,$21,$7F,$5E,$01,$7C,$5D,$01,$7C,$5F,$01,$7C,$65,$01,$5C
    .byte $00
LDBB6:
    .byte $20,$AF,$21,$C0,$7D,$18,$18,$20,$30,$21,$00,$7C,$00
LDBC3:
    .byte $20,$7F,$21,$A3,$7E,$10,$10,$20,$30,$21,$00,$7C,$00
LDBD0:
    .byte $20,$1F,$21,$AA,$7D,$18,$20,$30,$21,$00,$7C,$00
LDBDC:
    .byte $20,$1F,$21,$96,$7D,$18,$18,$20,$30,$21,$00,$7C,$00
LDBE9:
    .incbin "baserom.bin", $1FDBE9, $0417   ; never accessed in recorded play
