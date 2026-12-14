; Grow and Mow -- bank $1B6, file $36C000-$36DFFF, CPU $C000-$DFFF
; code 1856 bytes, CPU data 3377, graphics 160, untouched 3871
.segment "BANK_1B6"

    .incbin "baserom.bin", $36C000, $1000   ; 3% drawn as graphics, 75% read by CPU
LD000:
    .addr LD004                 ; D000
    .addr LD090                 ; D002
LD004:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LD010                 ; D00E
LD010:
    .byte $22,$00,$2C,$00,$3C,$00,$10,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$0B,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $08,$00,$28,$00,$37,$00,$1C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $18,$00,$39,$00,$29,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LD090:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$01,$00
    .addr LD09C                 ; D09A
LD09C:
    .byte $29,$00,$19,$00,$09,$00,$39,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $1B,$00,$2A,$00,$22,$00,$3B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$0E,$00,$10,$00,$2D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $11,$00,$16,$00
LD100:
    .byte $20
LD101:
    .byte $00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    LDA #$00                    ; D11C
    STA $7E                     ; D11E
    LDA #$00                    ; D120
    STA $7F                     ; D122
    LDA #$80                    ; D124
    STA $87                     ; D126
    LDA PadHeld                 ; D128
    AND #$01                    ; D12A
    BEQ LD132                   ; D12C
    LDA #$02                    ; D12E
    STA $7F                     ; D130
LD132:
    LDA PadHeld                 ; D132
    AND #$02                    ; D134
    BEQ LD13C                   ; D136
    LDA #$FE                    ; D138
    STA $7F                     ; D13A
LD13C:
    LDA PadHeld                 ; D13C
    AND #$04                    ; D13E
    BEQ LD146                   ; D140
    LDA #$02                    ; D142
    STA $7E                     ; D144
LD146:
    LDA PadHeld                 ; D146
    AND #$08                    ; D148
    BEQ LD150                   ; D14A
    LDA #$FE                    ; D14C
    STA $7E                     ; D14E
LD150:
    RTS                         ; D150
RunStateMachine:
    LDA PadHeld                 ; D151
    AND #$03                    ; D153
    BEQ LD15A                   ; D155
    JSR RandomNext              ; D157
LD15A:
    LDA StateMajor              ; D15A
    LSR A                       ; D15C
    LSR A                       ; D15D
    LSR A                       ; D15E
    LSR A                       ; D15F
    JSR JumpTableA              ; D160
    .word StateMajor0           ; D163
    .word StateMajor1           ; D165
    .word StateMajor2           ; D167
    .word StateMajor3           ; D169
    .word StateMajor4           ; D16B
    .word StateMajor5           ; D16D
    .word StateMajor6           ; D16F
StateMajor0:
    LDA #$A0                    ; D171
    STA PPUCTRL_Shadow          ; D173
    LDA PPUMASK_Shadow          ; D175
    ORA #$1E                    ; D177
    STA PPUMASK_Shadow          ; D179
    LDA #$40                    ; D17B
    STA Reg2010_Shadow          ; D17D
    JSR ClearAllObjects         ; D17F
    LDA #$10                    ; D182
    JSR SetStateMajor           ; D184
    LDA #$FE                    ; D187
    STA $0CDF                   ; D189
    RTS                         ; D18C
StateMajor1:
    LDA #$20                    ; D18D
    JSR SetStateMajor           ; D18F
    RTS                         ; D192
StateMajor2:
    LDA #$40                    ; D193
    JSR SetStateMajor           ; D195
    RTS                         ; D198
StateMajor3:
    LDA StateMajor              ; D199
    AND #$0F                    ; D19B
    JSR JumpTableA              ; D19D
    .word State30               ; D1A0
    .word State31               ; D1A2
State30:
    LDA #$A0                    ; D1A4
    STA PPUCTRL_Shadow          ; D1A6
    LDA #$00                    ; D1A8
    STA $55                     ; D1AA
    LDA #$00                    ; D1AC
    STA $58                     ; D1AE
    STA $59                     ; D1B0
    STA $52                     ; D1B2
    JSR LoadStage               ; D1B4
    LDA #$00                    ; D1B7
    STA $00                     ; D1B9
    LDA #$26                    ; D1BB
    STA $02                     ; D1BD
    LDA #$05                    ; D1BF
    STA $03                     ; D1C1
    LDA #$00                    ; D1C3
    SEC                         ; D1C5
    SBC #$26                    ; D1C6
    STA $06                     ; D1C8
    LDA #$20                    ; D1CA
    SBC #$05                    ; D1CC
    STA $07                     ; D1CE
    JSR FillMemory              ; D1D0
    LDA #$31                    ; D1D3
    JSR SetStateMajor           ; D1D5
    LDA #$00                    ; D1D8
    STA $0500                   ; D1DA
    STA $0C02                   ; D1DD
    LDA #$00                    ; D1E0
    STA $0C03                   ; D1E2
    LDA #$00                    ; D1E5
    STA $0C04                   ; D1E7
    LDA #$00                    ; D1EA
    STA $0C05                   ; D1EC
    LDA #$8A                    ; D1EF
    STA $0C06                   ; D1F1
    LDA #$00                    ; D1F4
    STA $0C07                   ; D1F6
    LDA #$30                    ; D1F9
    STA $0C08                   ; D1FB
    LDA #$00                    ; D1FE
    STA $0C09                   ; D200
    LDA #$00                    ; D203
    STA $0C0A                   ; D205
    LDA #$00                    ; D208
    STA $0C0B                   ; D20A
    LDA #$FF                    ; D20D
; data region $36D20F-$36D210 (code): code reachable from executed code but not decoded: LDA fall-through at $D20D, reached by jump table entry after JSR at $D160
    .byte $8D,$0C,$0C
; data region $36D212-$36D23E (code): code reachable from executed code but not decoded: STA fall-through at $D20F, reached by jump table entry after JSR at $D160
    .byte $A9,$00,$8D,$0D,$0C,$A9,$02,$8D,$0E,$0C,$A9,$00,$8D,$0F,$0C,$A9
    .byte $22,$8D,$10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85
    .byte $05,$20,$13,$EE,$20,$19,$ED,$A9,$04,$8D,$DF,$0C,$60
State31:
    RTS                         ; D23F
StateMajor4:
    LDA #$06                    ; D240
    STA AddrA000Bank            ; D242
    JSR MapRomA000              ; D244
    JSR RunGameStates           ; D247
    RTS                         ; D24A
StateMajor5:
    RTS                         ; D24B
StateMajor6:
    RTS                         ; D24C
LoadStage:
    LDA #$00                    ; D24D
    STA $87                     ; D24F
    LDA PPUCTRL_Shadow          ; D251
    AND #$7F                    ; D253
    STA PPUCTRL                 ; D255
    LDA PPUMASK_Shadow          ; D258
    AND #$F7                    ; D25A
    AND #$EF                    ; D25C
    STA PPUMASK                 ; D25E
    JSR ClearPaletteBuffer      ; D261
    JSR WaitVBlankStart         ; D264
    JSR UploadPalette           ; D267
    LDA Reg4106_Shadow          ; D26A
    STA VT_4106                 ; D26C
    LDA $52                     ; D26F
    ASL A                       ; D271
    TAY                         ; D272
    LDA LD000,Y                 ; D273
    STA $04                     ; D276
    LDA LD000+1,Y               ; D278
    STA $05                     ; D27B
    BCC LD289                   ; D27D
    LDA LD100,Y                 ; D27F
    STA $04                     ; D282
    LDA LD101,Y                 ; D284
    STA $05                     ; D287
LD289:
    LDY #$00                    ; D289
    LDA ($04),Y                 ; D28B
    STA $4A                     ; D28D
    INY                         ; D28F
    LDA ($04),Y                 ; D290
    STA $4B                     ; D292
    INY                         ; D294
    LDA ($04),Y                 ; D295
    STA $57                     ; D297
    INY                         ; D299
    LDA ($04),Y                 ; D29A
    STA $56                     ; D29C
    INY                         ; D29E
    LDA ($04),Y                 ; D29F
    STA $4C                     ; D2A1
    INY                         ; D2A3
    LDA ($04),Y                 ; D2A4
    STA $4D                     ; D2A6
    INY                         ; D2A8
    LDA ($04),Y                 ; D2A9
    STA $53                     ; D2AB
    INY                         ; D2AD
    LDA ($04),Y                 ; D2AE
    STA $54                     ; D2B0
    INY                         ; D2B2
    LDA ($04),Y                 ; D2B3
    STA $4E                     ; D2B5
    INY                         ; D2B7
    LDA ($04),Y                 ; D2B8
    STA $4F                     ; D2BA
    INY                         ; D2BC
    LDA ($04),Y                 ; D2BD
    STA $50                     ; D2BF
    INY                         ; D2C1
    LDA ($04),Y                 ; D2C2
    STA $51                     ; D2C4
    LDA Reg2010_Shadow          ; D2C6
    AND #$6D                    ; D2C8
    ORA #$04                    ; D2CA
    ORA $4B                     ; D2CC
    STA Reg2010_Shadow          ; D2CE
    STA VT_GFXCTRL1             ; D2D0
    LDA Reg2010_Shadow          ; D2D3
    AND #$10                    ; D2D5
    BEQ LD2EF                   ; D2D7
    LDA LaunchChrBase           ; D2D9
    CLC                         ; D2DB
    ADC #$00                    ; D2DC
    ASL A                       ; D2DE
    CLC                         ; D2DF
    ADC $4C                     ; D2E0
    STA $4C                     ; D2E2
    LDA LaunchChrBase           ; D2E4
    CLC                         ; D2E6
    ADC #$00                    ; D2E7
    ASL A                       ; D2E9
    CLC                         ; D2EA
    ADC $4D                     ; D2EB
    STA $4D                     ; D2ED
LD2EF:
    LDA Reg2010_Shadow          ; D2EF
    AND #$10                    ; D2F1
    BNE LD311                   ; D2F3
    LDA LaunchChrBase           ; D2F5
    CLC                         ; D2F7
    ADC #$00                    ; D2F8
    ASL A                       ; D2FA
    ASL A                       ; D2FB
    ASL A                       ; D2FC
    ASL A                       ; D2FD
    CLC                         ; D2FE
    ADC $4C                     ; D2FF
    STA $4C                     ; D301
    LDA LaunchChrBase           ; D303
    CLC                         ; D305
    ADC #$00                    ; D306
    ASL A                       ; D308
    ASL A                       ; D309
    ASL A                       ; D30A
    ASL A                       ; D30B
    CLC                         ; D30C
    ADC $4D                     ; D30D
    STA $4D                     ; D30F
LD311:
    LDA $4C                     ; D311
    STA ChrBank0000             ; D313
    LDA $4D                     ; D315
    STA ChrBank0800             ; D317
    JSR WriteChrBanks           ; D319
    LDA Reg2018_Shadow          ; D31C
    AND #$F7                    ; D31E
    ORA $53                     ; D320
    STA Reg2018_Shadow          ; D322
    STA VT_CHR_VA18             ; D324
    JSR DrawStageNametables     ; D327
    LDA $50                     ; D32A
    STA $04                     ; D32C
    LDA $51                     ; D32E
    STA $05                     ; D330
    LDY #$00                    ; D332
    LDX #$00                    ; D334
LD336:
    LDA ($04),Y                 ; D336
    STA PaletteBuffer,X         ; D338
    INY                         ; D33B
    LDA ($04),Y                 ; D33C
    STA $0480,X                 ; D33E
    INY                         ; D341
    INX                         ; D342
    CPX #$10                    ; D343
    BNE LD336                   ; D345
    LDX #$00                    ; D347
LD349:
    LDA ($04),Y                 ; D349
    STA $0420,X                 ; D34B
    INY                         ; D34E
    LDA ($04),Y                 ; D34F
    STA $04A0,X                 ; D351
    INY                         ; D354
    INX                         ; D355
    CPX #$10                    ; D356
    BNE LD349                   ; D358
    LDX #$00                    ; D35A
LD35C:
    LDA ($04),Y                 ; D35C
    STA $0440,X                 ; D35E
    INY                         ; D361
    LDA ($04),Y                 ; D362
    STA $04C0,X                 ; D364
    INY                         ; D367
    INX                         ; D368
    CPX #$10                    ; D369
    BNE LD35C                   ; D36B
    LDX #$00                    ; D36D
LD36F:
    LDA ($04),Y                 ; D36F
    STA $0460,X                 ; D371
    INY                         ; D374
    LDA ($04),Y                 ; D375
    STA $04E0,X                 ; D377
    INY                         ; D37A
    INX                         ; D37B
    CPX #$10                    ; D37C
    BNE LD36F                   ; D37E
    LDA PaletteBuffer           ; D380
    STA $0408                   ; D383
    STA $0410                   ; D386
    STA $0418                   ; D389
    LDA $55                     ; D38C
    AND #$03                    ; D38E
    STA $0F                     ; D390
    LDA PPUCTRL_Shadow          ; D392
    AND #$FC                    ; D394
    ORA $0F                     ; D396
    STA PPUCTRL_Shadow          ; D398
    LDA $58                     ; D39A
    AND #$0F                    ; D39C
    ASL A                       ; D39E
    ASL A                       ; D39F
    ASL A                       ; D3A0
    ASL A                       ; D3A1
    STA ScrollY                 ; D3A2
    LDA $59                     ; D3A4
    AND #$0F                    ; D3A6
    ASL A                       ; D3A8
    ASL A                       ; D3A9
    ASL A                       ; D3AA
    ASL A                       ; D3AB
    STA ScrollX                 ; D3AC
    LDA $58                     ; D3AE
    AND #$10                    ; D3B0
    LSR A                       ; D3B2
    LSR A                       ; D3B3
    LSR A                       ; D3B4
    STA $0F                     ; D3B5
    LDA $59                     ; D3B7
    AND #$10                    ; D3B9
    LSR A                       ; D3BB
    LSR A                       ; D3BC
    LSR A                       ; D3BD
    LSR A                       ; D3BE
    ORA $0F                     ; D3BF
    CLC                         ; D3C1
    ADC #$00                    ; D3C2
    AND #$03                    ; D3C4
    STA $0F                     ; D3C6
    LDA PPUCTRL_Shadow          ; D3C8
    AND #$FC                    ; D3CA
    ORA $0F                     ; D3CC
    STA PPUCTRL_Shadow          ; D3CE
    JSR WaitVBlankStart         ; D3D0
    JSR UploadPalette           ; D3D3
    LDA ScrollX                 ; D3D6
    STA PPUSCROLL               ; D3D8
    LDA ScrollY                 ; D3DB
    STA PPUSCROLL               ; D3DD
    LDA Reg2010_Shadow          ; D3E0
    STA VT_GFXCTRL1             ; D3E2
    LDA PPUCTRL_Shadow          ; D3E5
    STA PPUCTRL                 ; D3E7
    LDA PPUMASK_Shadow          ; D3EA
    STA PPUMASK                 ; D3EC
    RTS                         ; D3EF
DrawStageNametables:
    LDA $4A                     ; D3F0
    AND #$03                    ; D3F2
    JSR JumpTableA              ; D3F4
    .word DrawNametablesLayout0 ; D3F7
    .word DrawNametablesLayout1 ; D3F9
    .word DrawNametablesLayout2 ; D3FB
    .word DrawNametablesLayout3 ; D3FD
DrawNametablesLayout0:
    LDA #$00                    ; D3FF
    STA $17                     ; D401
    LDA #$00                    ; D403
    STA $00                     ; D405
    LDA #$20                    ; D407
    STA $01                     ; D409
    JSR DrawNametable           ; D40B
    RTS                         ; D40E
DrawNametablesLayout1:
    LDA #$00                    ; D40F
    STA $17                     ; D411
    LDA #$00                    ; D413
    STA $00                     ; D415
    LDA #$20                    ; D417
    STA $01                     ; D419
    JSR DrawNametable           ; D41B
    LDA #$01                    ; D41E
    STA $17                     ; D420
    LDA #$00                    ; D422
    STA $00                     ; D424
    LDA #$2C                    ; D426
    STA $01                     ; D428
    JSR DrawNametable           ; D42A
    RTS                         ; D42D
DrawNametablesLayout2:
    LDA #$00                    ; D42E
    STA $17                     ; D430
    LDA #$00                    ; D432
    STA $00                     ; D434
    LDA #$20                    ; D436
    STA $01                     ; D438
    JSR DrawNametable           ; D43A
    LDA #$01                    ; D43D
    STA $17                     ; D43F
    LDA #$00                    ; D441
    STA $00                     ; D443
    LDA #$2C                    ; D445
    STA $01                     ; D447
    JSR DrawNametable           ; D449
    RTS                         ; D44C
DrawNametablesLayout3:
    LDA #$00                    ; D44D
    STA $17                     ; D44F
    LDA #$00                    ; D451
    STA $00                     ; D453
    LDA #$20                    ; D455
    STA $01                     ; D457
    JSR DrawNametable           ; D459
    RTS                         ; D45C
DrawNametable:
    LDA $4E                     ; D45D
    CLC                         ; D45F
    ADC $17                     ; D460
    STA $06                     ; D462
    LDA $4F                     ; D464
    ADC #$00                    ; D466
    STA $07                     ; D468
    LSR $06                     ; D46A
    ROR $07                     ; D46C
    LSR $06                     ; D46E
    ROR $07                     ; D470
    LSR $06                     ; D472
    ROR $07                     ; D474
    LDA #$06                    ; D476
    CLC                         ; D478
    ADC $06                     ; D479
    STA $02                     ; D47B
    LDA #$00                    ; D47D
    CLC                         ; D47F
    ADC $07                     ; D480
    STA $03                     ; D482
    LDA $02                     ; D484
    ASL A                       ; D486
    STA Addr8000Bank            ; D487
    JSR MapRom8000              ; D489
    LDA $4E                     ; D48C
    CLC                         ; D48E
    ADC $17                     ; D48F
    AND #$07                    ; D491
    STA $07                     ; D493
    LDA $4F                     ; D495
    ADC #$00                    ; D497
    STA $06                     ; D499
    ASL $07                     ; D49B
    ASL $07                     ; D49D
    LDA $07                     ; D49F
    CLC                         ; D4A1
    ADC #$80                    ; D4A2
    STA $05                     ; D4A4
    LDA $06                     ; D4A6
    STA $04                     ; D4A8
    LDA $01                     ; D4AA
    STA PPUADDR                 ; D4AC
    LDA $00                     ; D4AF
    STA PPUADDR                 ; D4B1
    LDA #$00                    ; D4B4
    STA $06                     ; D4B6
    LDA #$04                    ; D4B8
    STA $07                     ; D4BA
    LDY #$00                    ; D4BC
LD4BE:
    LDA ($04),Y                 ; D4BE
    STA PPUDATA                 ; D4C0
    LDA $04                     ; D4C3
    CLC                         ; D4C5
    ADC #$01                    ; D4C6
    STA $04                     ; D4C8
    LDA $05                     ; D4CA
    ADC #$00                    ; D4CC
    STA $05                     ; D4CE
    LDA $06                     ; D4D0
    SEC                         ; D4D2
    SBC #$01                    ; D4D3
    STA $06                     ; D4D5
    LDA $07                     ; D4D7
    SBC #$00                    ; D4D9
    STA $07                     ; D4DB
    LDA $06                     ; D4DD
    ORA $07                     ; D4DF
    BNE LD4BE                   ; D4E1
    LDA $04                     ; D4E3
    SEC                         ; D4E5
    SBC #$40                    ; D4E6
    STA $04                     ; D4E8
    LDA $05                     ; D4EA
    SBC #$00                    ; D4EC
    STA $05                     ; D4EE
    LDA $01                     ; D4F0
    AND #$04                    ; D4F2
    STA $00                     ; D4F4
    LDA $01                     ; D4F6
    AND #$08                    ; D4F8
    LSR A                       ; D4FA
    ORA $00                     ; D4FB
    ASL A                       ; D4FD
    ASL A                       ; D4FE
    ASL A                       ; D4FF
    ASL A                       ; D500
    TAX                         ; D501
    LDY #$00                    ; D502
LD504:
    LDA ($04),Y                 ; D504
    STA $0140,X                 ; D506
    INX                         ; D509
    INY                         ; D50A
    CPY #$40                    ; D50B
    BNE LD504                   ; D50D
    RTS                         ; D50F
QueueScreenBlockX2:
    TYA                         ; D510
    PHA                         ; D511
    TXA                         ; D512
    PHA                         ; D513
    LSR $05                     ; D514
    ROR $04                     ; D516
    LSR $03                     ; D518
    ROR $02                     ; D51A
    LDA $05                     ; D51C
    LSR A                       ; D51E
    LSR A                       ; D51F
    CLC                         ; D520
    ADC $4E                     ; D521
    LSR A                       ; D523
    LSR A                       ; D524
    LSR A                       ; D525
    CLC                         ; D526
    ADC #$06                    ; D527
    ASL A                       ; D529
    STA Addr8000Bank            ; D52A
    JSR MapRom8000              ; D52C
    LDA $05                     ; D52F
    AND #$03                    ; D531
    STA $01                     ; D533
    LDA $05                     ; D535
    LSR A                       ; D537
    LSR A                       ; D538
    CLC                         ; D539
    ADC $4E                     ; D53A
    AND #$07                    ; D53C
    ASL A                       ; D53E
    ASL A                       ; D53F
    CLC                         ; D540
    ADC $01                     ; D541
    CLC                         ; D543
    ADC #$80                    ; D544
    STA $05                     ; D546
    LDA $03                     ; D548
    CLC                         ; D54A
    AND #$0F                    ; D54B
    ADC #$20                    ; D54D
    STA $03                     ; D54F
    LDX #$00                    ; D551
LD553:
    LDY #$00                    ; D553
    TXA                         ; D555
    PHA                         ; D556
    LDX VramQueueWrite          ; D557
    LDA $03                     ; D559
    STA VramQueue,X             ; D55B
    INX                         ; D55E
    LDA $02                     ; D55F
    STA VramQueue,X             ; D561
    INX                         ; D564
    LDA $06                     ; D565
    SEC                         ; D567
    SBC #$01                    ; D568
    ORA #$40                    ; D56A
    STA VramQueue,X             ; D56C
    INX                         ; D56F
LD570:
    LDA ($04),Y                 ; D570
    STA VramQueue,X             ; D572
    INX                         ; D575
    INY                         ; D576
    CPY $06                     ; D577
    BNE LD570                   ; D579
    STX VramQueueWrite          ; D57B
    PLA                         ; D57D
    TAX                         ; D57E
    LDA $04                     ; D57F
    CLC                         ; D581
    ADC #$20                    ; D582
    STA $04                     ; D584
    LDA $05                     ; D586
    ADC #$00                    ; D588
    STA $05                     ; D58A
    LDA $02                     ; D58C
    CLC                         ; D58E
    ADC #$20                    ; D58F
    STA $02                     ; D591
    LDA $03                     ; D593
    ADC #$00                    ; D595
    STA $03                     ; D597
    INX                         ; D599
    CPX $07                     ; D59A
    BNE LD553                   ; D59C
    PLA                         ; D59E
    TAX                         ; D59F
    PLA                         ; D5A0
    TAY                         ; D5A1
    RTS                         ; D5A2
QueueScreenBlockX2_2:
    TYA                         ; D5A3
    PHA                         ; D5A4
    TXA                         ; D5A5
    PHA                         ; D5A6
    LSR $05                     ; D5A7
    ROR $04                     ; D5A9
    LSR $03                     ; D5AB
    ROR $02                     ; D5AD
    LDA $05                     ; D5AF
    LSR A                       ; D5B1
    LSR A                       ; D5B2
    CLC                         ; D5B3
    ADC $4E                     ; D5B4
    LSR A                       ; D5B6
    LSR A                       ; D5B7
    LSR A                       ; D5B8
    CLC                         ; D5B9
    ADC #$06                    ; D5BA
    ASL A                       ; D5BC
    STA Addr8000Bank            ; D5BD
    JSR MapRom8000              ; D5BF
    LDX #$00                    ; D5C2
CopyScreenAttributeRow:
    LDY #$00                    ; D5C4
CopyScreenAttribute:
    TYA                         ; D5C6
    PHA                         ; D5C7
    STA $17                     ; D5C8
    CLC                         ; D5CA
    ADC $04                     ; D5CB
    STA $00                     ; D5CD
    LDA $05                     ; D5CF
    ADC #$00                    ; D5D1
    AND #$03                    ; D5D3
    STA $01                     ; D5D5
    LSR $01                     ; D5D7
    ROR $00                     ; D5D9
    LSR $01                     ; D5DB
    ROR $00                     ; D5DD
    LSR $01                     ; D5DF
    ROR $00                     ; D5E1
    LSR $01                     ; D5E3
    ROR $00                     ; D5E5
    LSR $01                     ; D5E7
    ROR $00                     ; D5E9
    LSR $01                     ; D5EB
    ROR $00                     ; D5ED
    LSR $01                     ; D5EF
    ROR $00                     ; D5F1
    ASL $00                     ; D5F3
    ASL $00                     ; D5F5
    ASL $00                     ; D5F7
    LDA $04                     ; D5F9
    CLC                         ; D5FB
    ADC $17                     ; D5FC
    AND #$1F                    ; D5FE
    LSR A                       ; D600
    LSR A                       ; D601
    CLC                         ; D602
    ADC $00                     ; D603
    CLC                         ; D605
    ADC #$C0                    ; D606
    STA $00                     ; D608
    LDA #$03                    ; D60A
    STA $01                     ; D60C
    LDA $05                     ; D60E
    LSR A                       ; D610
    LSR A                       ; D611
    CLC                         ; D612
    ADC $4E                     ; D613
    AND #$07                    ; D615
    ASL A                       ; D617
    ASL A                       ; D618
    CLC                         ; D619
    ADC $01                     ; D61A
    CLC                         ; D61C
    ADC #$80                    ; D61D
    STA $01                     ; D61F
    LDY #$00                    ; D621
    LDA ($00),Y                 ; D623
    STA $0E                     ; D625
    LDA $04                     ; D627
    CLC                         ; D629
    ADC $17                     ; D62A
    AND #$40                    ; D62C
    LSR A                       ; D62E
    LSR A                       ; D62F
    LSR A                       ; D630
    LSR A                       ; D631
    LSR A                       ; D632
    STA $0F                     ; D633
    LDA $04                     ; D635
    CLC                         ; D637
    ADC $17                     ; D638
    AND #$02                    ; D63A
    LSR A                       ; D63C
    CLC                         ; D63D
    ADC $0F                     ; D63E
    TAY                         ; D640
    LDA $0E                     ; D641
    AND LD735,Y                 ; D643
CopyScreenAttributeShift:
    CPY #$00                    ; D646
    BEQ LD650                   ; D648
    LSR A                       ; D64A
    LSR A                       ; D64B
    DEY                         ; D64C
    JMP CopyScreenAttributeShift; D64D
LD650:
    STA $0F                     ; D650
    PLA                         ; D652
    TAY                         ; D653
    CLC                         ; D654
    ADC $02                     ; D655
    STA $00                     ; D657
    LDA $03                     ; D659
    ADC #$00                    ; D65B
    AND #$03                    ; D65D
    STA $01                     ; D65F
    TXA                         ; D661
    PHA                         ; D662
    TYA                         ; D663
    PHA                         ; D664
    LSR $01                     ; D665
    ROR $00                     ; D667
    LSR $01                     ; D669
    ROR $00                     ; D66B
    LSR $01                     ; D66D
    ROR $00                     ; D66F
    LSR $01                     ; D671
    ROR $00                     ; D673
    LSR $01                     ; D675
    ROR $00                     ; D677
    LSR $01                     ; D679
    ROR $00                     ; D67B
    LSR $01                     ; D67D
    ROR $00                     ; D67F
    ASL $00                     ; D681
    ASL $00                     ; D683
    ASL $00                     ; D685
    LDA $02                     ; D687
    CLC                         ; D689
    ADC $17                     ; D68A
    AND #$1F                    ; D68C
    LSR A                       ; D68E
    LSR A                       ; D68F
    CLC                         ; D690
    ADC $00                     ; D691
    STA $00                     ; D693
    LDA $03                     ; D695
    AND #$04                    ; D697
    ASL A                       ; D699
    ASL A                       ; D69A
    ASL A                       ; D69B
    ASL A                       ; D69C
    CLC                         ; D69D
    ADC $00                     ; D69E
    TAX                         ; D6A0
    LDA $03                     ; D6A1
    AND #$FC                    ; D6A3
    CLC                         ; D6A5
    ADC #$03                    ; D6A6
    CLC                         ; D6A8
    ADC #$20                    ; D6A9
    STA $01                     ; D6AB
    LDA $00                     ; D6AD
    CLC                         ; D6AF
    ADC #$C0                    ; D6B0
    STA $00                     ; D6B2
    LDA $02                     ; D6B4
    CLC                         ; D6B6
    ADC $17                     ; D6B7
    AND #$40                    ; D6B9
    LSR A                       ; D6BB
    LSR A                       ; D6BC
    LSR A                       ; D6BD
    LSR A                       ; D6BE
    LSR A                       ; D6BF
    STA $0E                     ; D6C0
    LDA $02                     ; D6C2
    CLC                         ; D6C4
    ADC $17                     ; D6C5
    AND #$02                    ; D6C7
    LSR A                       ; D6C9
    CLC                         ; D6CA
    ADC $0E                     ; D6CB
    ASL A                       ; D6CD
    ASL A                       ; D6CE
    CLC                         ; D6CF
    ADC $0F                     ; D6D0
    TAY                         ; D6D2
    LDA $0140,X                 ; D6D3
    AND LD749,Y                 ; D6D6
    ORA LD739,Y                 ; D6D9
    STA $0140,X                 ; D6DC
    LDA $0140,X                 ; D6DF
    STA $0E                     ; D6E2
    LDX VramQueueWrite          ; D6E4
    LDA $01                     ; D6E6
    STA VramQueue,X             ; D6E8
    INX                         ; D6EB
    LDA $00                     ; D6EC
    STA VramQueue,X             ; D6EE
    INX                         ; D6F1
    LDA #$40                    ; D6F2
    STA VramQueue,X             ; D6F4
    INX                         ; D6F7
    LDA $0E                     ; D6F8
    STA VramQueue,X             ; D6FA
    INX                         ; D6FD
    STX VramQueueWrite          ; D6FE
    PLA                         ; D700
    TAY                         ; D701
    PLA                         ; D702
    TAX                         ; D703
    INY                         ; D704
    INY                         ; D705
    CPY $06                     ; D706
    BEQ LD70D                   ; D708
    JMP CopyScreenAttribute     ; D70A
LD70D:
    LDA $04                     ; D70D
    CLC                         ; D70F
    ADC #$40                    ; D710
    STA $04                     ; D712
    LDA $05                     ; D714
    ADC #$00                    ; D716
    STA $05                     ; D718
    LDA $02                     ; D71A
    CLC                         ; D71C
    ADC #$40                    ; D71D
    STA $02                     ; D71F
    LDA $03                     ; D721
    ADC #$00                    ; D723
    STA $03                     ; D725
    INX                         ; D727
    INX                         ; D728
    CPX $07                     ; D729
    BEQ LD730                   ; D72B
    JMP CopyScreenAttributeRow  ; D72D
LD730:
    PLA                         ; D730
    TAX                         ; D731
    PLA                         ; D732
    TAY                         ; D733
    RTS                         ; D734
LD735:
; data region $36D735-$36D738 (table): attribute quadrant mask table, 4 entries, read by AND $D735,Y at $D643 with Y = quadrant 0-3 (bits $40 and $02 of the position)
    .byte $03,$0C,$30,$C0
LD739:
; data region $36D739-$36D748 (table): attribute ORA mask table, 16 entries, read by ORA $D739,Y at $D6D9 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD749:
; data region $36D749-$36D758 (table): attribute AND mask table, 16 entries, read by AND $D749,Y at $D6D6 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD759:
    RTS                         ; D759
SpawnMapObjects:
; main loop, every frame: runs only when $87 = $80, then reads map object entries into the record at $0C02 and spawns those at the camera position (same code as Sea Destroyer's); the body is not decoded, so it did not run in the recording
    LDA $87                     ; D75A
    CMP #$80                    ; D75C
    BNE LD759                   ; D75E
    LDA $81                     ; D760
    STA Addr8000Bank            ; D762
    JSR MapRom8000              ; D764
LD767:
    LDA $5C                     ; D767
    ASL A                       ; D769
    TAY                         ; D76A
    STA $02                     ; D76B
    STA $03                     ; D76D
    BCC LD775                   ; D76F
    STA $02                     ; D771
    STA $03                     ; D773
LD775:
    LDY #$04                    ; D775
    LDA ($02),Y                 ; D777
    STA $04                     ; D779
    INY                         ; D77B
    LDA ($02),Y                 ; D77C
    STA $05                     ; D77E
    LDA $0C00                   ; D780
    STA $00                     ; D783
    LDA #$00                    ; D785
    STA $01                     ; D787
    ASL $00                     ; D789
    ROL $01                     ; D78B
    ASL $00                     ; D78D
    ROL $01                     ; D78F
    ASL $00                     ; D791
    ROL $01                     ; D793
    ASL $00                     ; D795
    ROL $01                     ; D797
    LDA $04                     ; D799
    CLC                         ; D79B
    ADC $00                     ; D79C
    STA $02                     ; D79E
    LDA $05                     ; D7A0
    ADC $01                     ; D7A2
    STA $03                     ; D7A4
    LDY #$00                    ; D7A6
    LDA ($02),Y                 ; D7A8
    CMP #$FF                    ; D7AA
    BNE LD7AF                   ; D7AC
    RTS                         ; D7AE
LD7AF:
    STA $0C02                   ; D7AF
    INY                         ; D7B2
    LDA ($02),Y                 ; D7B3
    STA $0C03                   ; D7B5
    INY                         ; D7B8
    LDA ($02),Y                 ; D7B9
    STA $0C04                   ; D7BB
    INY                         ; D7BE
    LDA ($02),Y                 ; D7BF
    STA $0C05                   ; D7C1
    INY                         ; D7C4
    LDA ($02),Y                 ; D7C5
    STA $0C06                   ; D7C7
    INY                         ; D7CA
    LDA ($02),Y                 ; D7CB
    STA $0C07                   ; D7CD
    INY                         ; D7D0
    LDA ($02),Y                 ; D7D1
    STA $0C08                   ; D7D3
    INY                         ; D7D6
    LDA ($02),Y                 ; D7D7
    STA $0C09                   ; D7D9
    INY                         ; D7DC
    LDA ($02),Y                 ; D7DD
    STA $0C0A                   ; D7DF
    INY                         ; D7E2
    LDA ($02),Y                 ; D7E3
    STA $0C0B                   ; D7E5
    INY                         ; D7E8
    LDA ($02),Y                 ; D7E9
    STA $0C0C                   ; D7EB
    INY                         ; D7EE
    LDA ($02),Y                 ; D7EF
    STA $0C0D                   ; D7F1
    INY                         ; D7F4
    LDA ($02),Y                 ; D7F5
    STA $0C0E                   ; D7F7
    INY                         ; D7FA
    LDA ($02),Y                 ; D7FB
    STA $0C0F                   ; D7FD
    INY                         ; D800
    LDA ($02),Y                 ; D801
    STA $0C10                   ; D803
    INY                         ; D806
    LDA ($02),Y                 ; D807
    STA $0C11                   ; D809
    LDA $0C06                   ; D80C
    SEC                         ; D80F
    SBC $8C                     ; D810
    LDA $0C07                   ; D812
    SBC $8D                     ; D815
    BNE LD837                   ; D817
    LDA $0C08                   ; D819
    SEC                         ; D81C
    SBC $8E                     ; D81D
    LDA $0C09                   ; D81F
    SBC $8F                     ; D822
    BNE LD837                   ; D824
    LDA $0C0A                   ; D826
    AND #$3F                    ; D829
    STA $0C0A                   ; D82B
    JSR SpawnMapObjectByClass   ; D82E
    INC $0C00                   ; D831
    JMP LD767                   ; D834
LD837:
    RTS                         ; D837
SpawnMapObjectByClass:
; JumpTableA on bits 4-5 of $0C0A: 0 slots 1-13, 1 and 2 slot 15, 3 slot 14
    LDA $0C0A                   ; D838
    AND #$30                    ; D83B
    LSR A                       ; D83D
    LSR A                       ; D83E
    LSR A                       ; D83F
    LSR A                       ; D840
    JSR JumpTableA              ; D841
    .word SpawnRecordSlots1to13 ; D844
    .word SpawnRecordSlot15     ; D846
    .word SpawnRecordSlot15     ; D848
    .word SpawnRecordSlot14     ; D84A
SpawnRecordSlots1to13:
; class 0: keep the low nibble of $0C0A, EmptyRoutine, SpawnObjectSlots1to13 with the record at $0C02
    LDA $0C0A                   ; D84C
    AND #$0F                    ; D84F
    STA $0C0A                   ; D851
    LDA #$02                    ; D854
    STA $04                     ; D856
    LDA #$0C                    ; D858
    STA $05                     ; D85A
    JSR EmptyRoutine            ; D85C
    JSR SpawnObjectSlots1to13   ; D85F
    RTS                         ; D862
SpawnRecordSlot15:
; classes 1 and 2: keep bits 0-5 of $0C0A, SpawnObjectSlot15 with the record at $0C02
    LDA $0C0A                   ; D863
    AND #$3F                    ; D866
    STA $0C0A                   ; D868
    LDA #$02                    ; D86B
    STA $04                     ; D86D
    LDA #$0C                    ; D86F
    STA $05                     ; D871
    JSR EmptyRoutine            ; D873
    JSR SpawnObjectSlot15       ; D876
    RTS                         ; D879
SpawnRecordSlot14:
; class 3: SpawnObjectSlot14 with the record at $0C02
    LDA $0C0A                   ; D87A
    AND #$0F                    ; D87D
    STA $0C0A                   ; D87F
    LDA #$02                    ; D882
    STA $04                     ; D884
    LDA #$0C                    ; D886
    STA $05                     ; D888
    JSR EmptyRoutine            ; D88A
    JSR SpawnObjectSlot14       ; D88D
    RTS                         ; D890
SilenceSquare1:
    LDA #$30                    ; D891
    STA SQ1_VOL                 ; D893
    STA $0556                   ; D896
    LDA #$7F                    ; D899
    STA SQ1_SWEEP               ; D89B
    STA $0557                   ; D89E
    LDA #$00                    ; D8A1
    STA SQ1_LO                  ; D8A3
    STA $0558                   ; D8A6
    LDA #$00                    ; D8A9
    STA SQ1_HI                  ; D8AB
    STA $0559                   ; D8AE
    RTS                         ; D8B1
    .byte $AD,$50,$05,$8D,$4F,$05,$A2,$00,$BD,$20,$09,$49,$FF,$18,$69,$01
    .byte $85,$01,$BD,$10,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D8CD
    ROR $00                     ; D8CF
    LSR $01                     ; D8D1
    ROR $00                     ; D8D3
    LSR $01                     ; D8D5
    ROR $00                     ; D8D7
    LDA $00                     ; D8D9
    STA $0550                   ; D8DB
    RTS                         ; D8DE
    .incbin "baserom.bin", $36D8DF, $051C   ; never accessed in recorded play
LoadPointerFromTable:
; ($14) = the word at ($14) + A*2
    ASL A                       ; DDFB
    TAY                         ; DDFC
    LDA ($14),Y                 ; DDFD
    PHA                         ; DDFF
    INY                         ; DE00
    LDA ($14),Y                 ; DE01
    STA $15                     ; DE03
    PLA                         ; DE05
    STA $14                     ; DE06
    RTS                         ; DE08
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
    .byte $00,$00,$00,$00,$00,$00,$00
