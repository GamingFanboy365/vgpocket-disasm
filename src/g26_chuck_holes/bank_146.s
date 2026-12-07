; Chuck Holes -- bank $146, file $28C000-$28DFFF, CPU $C000-$DFFF
; code 1470 bytes, CPU data 4405, graphics 0, untouched 2546
.segment "BANK_146"

    .incbin "baserom.bin", $28C000, $1000   ; 100% read by CPU
LD000:
    .byte $04
LD001:
    .byte $D0,$90,$D0,$01,$02,$20,$0F,$00,$02,$00,$00,$00,$00,$10,$D0,$3D
    .byte $00,$0E,$00,$20,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$27
    .byte $00,$38,$00,$2A,$00,$18,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$24
    .byte $00,$14,$00,$04,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$07
    .byte $00,$28,$00,$0A,$00,$1A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$01
    .byte $02,$20,$0F,$04,$06,$00,$00,$02,$00,$9C,$D0,$39,$00,$0E,$00,$20
    .byte $00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$2C,$00,$21,$00,$1C
    .byte $00,$18,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$27,$00,$1A,$00,$0E
    .byte $00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$1B,$00,$38,$00,$16
    .byte $00,$3D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$A9,$00,$85,$7E,$A9
    .byte $00,$85,$7F,$A9,$80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9,$02,$85
    .byte $7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29,$04,$F0
    .byte $04,$A9,$02,$85,$7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85,$7E,$60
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
    JSR LECCC                   ; D17F
    LDA #$10                    ; D182
    JSR SetStateMajor           ; D184
    LDA #$FE                    ; D187
    STA $0F5F                   ; D189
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
    STA $0E82                   ; D1DD
    LDA #$00                    ; D1E0
    STA $0E83                   ; D1E2
    LDA #$00                    ; D1E5
    STA $0E84                   ; D1E7
    LDA #$00                    ; D1EA
    STA $0E85                   ; D1EC
    LDA #$8A                    ; D1EF
    STA $0E86                   ; D1F1
    LDA #$00                    ; D1F4
    STA $0E87                   ; D1F6
    LDA #$30                    ; D1F9
    STA $0E88                   ; D1FB
    LDA #$00                    ; D1FE
    STA $0E89                   ; D200
    LDA #$00                    ; D203
    STA $0E8A                   ; D205
    LDA #$00                    ; D208
    STA $0E8B                   ; D20A
    LDA #$FF                    ; D20D
    STA $0E8C                   ; D20F
    LDA #$00                    ; D212
    STA $0E8D                   ; D214
    LDA #$02                    ; D217
    STA $0E8E                   ; D219
    LDA #$00                    ; D21C
    STA $0E8F                   ; D21E
    LDA #$22                    ; D221
    STA $0E90                   ; D223
    LDA #$00                    ; D226
    STA $0E91                   ; D228
    LDA #$82                    ; D22B
    STA $04                     ; D22D
    LDA #$0E                    ; D22F
    STA $05                     ; D231
    JSR LEE0B                   ; D233
    JSR SpawnObjectSlots1to13   ; D236
    LDA #$04                    ; D239
    STA $0F5F                   ; D23B
    RTS                         ; D23E
State31:
    RTS                         ; D23F
StateMajor4:
    LDA #$06                    ; D240
    STA AddrA000Bank            ; D242
    JSR MapRomA000              ; D244
    JSR $A001                   ; D247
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
    LDA LD001,Y                 ; D278
    STA $05                     ; D27B
    BCC LD289                   ; D27D
    .byte $B9,$00,$D1,$85,$04,$B9,$01,$D1,$85,$05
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
    .byte $A5,$48,$18,$69,$01,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$01
    .byte $0A,$18,$65,$4D,$85,$4D
LD2EF:
    LDA Reg2010_Shadow          ; D2EF
    AND #$10                    ; D2F1
    BNE LD311                   ; D2F3
    LDA LaunchChrBase           ; D2F5
    CLC                         ; D2F7
    ADC #$01                    ; D2F8
    ASL A                       ; D2FA
    ASL A                       ; D2FB
    ASL A                       ; D2FC
    ASL A                       ; D2FD
    CLC                         ; D2FE
    ADC $4C                     ; D2FF
    STA $4C                     ; D301
    LDA LaunchChrBase           ; D303
    CLC                         ; D305
    ADC #$01                    ; D306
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
    .byte $98,$48,$8A,$48,$46,$05,$66,$04,$46,$03,$66,$02,$A5,$05,$4A,$4A
    .byte $18,$65,$4E,$4A,$4A,$4A,$18,$69,$06,$0A,$85,$30,$20,$8A,$E1,$A2
    .byte $00,$A0,$00,$98,$48,$85,$17,$18,$65,$04,$85,$00,$A5,$05,$69,$00
    .byte $29,$03,$85,$01,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00
    .byte $46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00
    .byte $06,$00,$06,$00,$06,$00,$A5,$04,$18,$65,$17,$29,$1F,$4A,$4A,$18
    .byte $65,$00,$18,$69,$C0,$85,$00,$A9,$03,$85,$01,$A5,$05,$4A,$4A,$18
    .byte $65,$4E,$29,$07,$0A,$0A,$18,$65,$01,$18,$69,$80,$85,$01,$A0,$00
    .byte $B1,$00,$85,$0E,$A5,$04,$18,$65,$17,$29,$40,$4A,$4A,$4A,$4A,$4A
    .byte $85,$0F,$A5,$04,$18,$65,$17,$29,$02,$4A,$18,$65,$0F,$A8,$A5,$0E
    .byte $39,$35,$D7,$C0,$00,$F0,$06,$4A,$4A,$88,$4C,$46,$D6,$85,$0F,$68
    .byte $A8,$18,$65,$02,$85,$00,$A5,$03,$69,$00,$29,$03,$85,$01,$8A,$48
    .byte $98,$48,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01
    .byte $66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$06,$00
    .byte $06,$00,$06,$00,$A5,$02,$18,$65,$17,$29,$1F,$4A,$4A,$18,$65,$00
    .byte $85,$00,$A5,$03,$29,$04,$0A,$0A,$0A,$0A,$18,$65,$00,$AA,$A5,$03
    .byte $29,$FC,$18,$69,$03,$18,$69,$20,$85,$01,$A5,$00,$18,$69,$C0,$85
    .byte $00,$A5,$02,$18,$65,$17,$29,$40,$4A,$4A,$4A,$4A,$4A,$85,$0E,$A5
    .byte $02,$18,$65,$17,$29,$02,$4A,$18,$65,$0E,$0A,$0A,$18,$65,$0F,$A8
    .byte $BD,$40,$01,$39,$49,$D7,$19,$39,$D7,$9D,$40,$01,$BD,$40,$01,$85
    .byte $0E,$A6,$2D,$A5,$01,$9D,$00,$03,$E8,$A5,$00,$9D,$00,$03,$E8,$A9
    .byte $40,$9D,$00,$03,$E8,$A5,$0E,$9D,$00,$03,$E8,$86,$2D,$68,$A8,$68
    .byte $AA,$C8,$C8,$C4,$06,$F0,$03,$4C,$C6,$D5,$A5,$04,$18,$69,$40,$85
    .byte $04,$A5,$05,$69,$00,$85,$05,$A5,$02,$18,$69,$40,$85,$02,$A5,$03
    .byte $69,$00,$85,$03,$E8,$E8,$E4,$07,$F0,$03,$4C,$C4,$D5,$68,$AA,$68
    .byte $A8,$60,$03,$0C,$30,$C0,$00,$01,$02,$03,$00,$04,$08,$0C,$00,$10
    .byte $20,$30,$00,$40,$80,$C0,$FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF
    .byte $CF,$CF,$3F,$3F,$3F,$3F
LD759:
    JSR LD760                   ; D759
    JSR LD788                   ; D75C
    RTS                         ; D75F
LD760:
    LDA $0C10,X                 ; D760
    CLC                         ; D763
    ADC $0BDC,X                 ; D764
    LSR A                       ; D767
    STA $0E                     ; D768
    LDA $0868,X                 ; D76A
    SEC                         ; D76D
    SBC $0BDC,X                 ; D76E
    STA $12                     ; D771
    LDA $0882,X                 ; D773
    SBC #$00                    ; D776
    STA $13                     ; D778
    LDA $12                     ; D77A
    CLC                         ; D77C
    ADC $0E                     ; D77D
    STA $12                     ; D77F
    LDA $13                     ; D781
    ADC #$00                    ; D783
    STA $13                     ; D785
    RTS                         ; D787
LD788:
    LDA $0C2A,X                 ; D788
    CLC                         ; D78B
    ADC $0BF6,X                 ; D78C
    LSR A                       ; D78F
    STA $10                     ; D790
    LDA $08B6,X                 ; D792
    SEC                         ; D795
    SBC $0BF6,X                 ; D796
    STA $14                     ; D799
    LDA $08D0,X                 ; D79B
    SBC #$00                    ; D79E
    STA $15                     ; D7A0
    LDA $14                     ; D7A2
    CLC                         ; D7A4
    ADC $10                     ; D7A5
    STA $14                     ; D7A7
    LDA $15                     ; D7A9
    ADC #$00                    ; D7AB
    STA $15                     ; D7AD
    RTS                         ; D7AF
LD7B0:
    JSR LD7B7                   ; D7B0
    JSR LD7DF                   ; D7B3
    RTS                         ; D7B6
LD7B7:
    LDA $0C10,Y                 ; D7B7
    CLC                         ; D7BA
    ADC $0BDC,Y                 ; D7BB
    LSR A                       ; D7BE
    STA $00                     ; D7BF
    LDA $0868,Y                 ; D7C1
    SEC                         ; D7C4
    SBC $0BDC,Y                 ; D7C5
    STA $06                     ; D7C8
    LDA $0882,Y                 ; D7CA
    SBC #$00                    ; D7CD
    STA $07                     ; D7CF
    LDA $06                     ; D7D1
    CLC                         ; D7D3
    ADC $00                     ; D7D4
    STA $06                     ; D7D6
    LDA $07                     ; D7D8
    ADC #$00                    ; D7DA
    STA $07                     ; D7DC
    RTS                         ; D7DE
LD7DF:
    LDA $0C2A,Y                 ; D7DF
    CLC                         ; D7E2
    ADC $0BF6,Y                 ; D7E3
    LSR A                       ; D7E6
    STA $04                     ; D7E7
    LDA $08B6,Y                 ; D7E9
    SEC                         ; D7EC
    SBC $0BF6,Y                 ; D7ED
    STA $02                     ; D7F0
    LDA $08D0,Y                 ; D7F2
    SBC #$00                    ; D7F5
    STA $03                     ; D7F7
    LDA $02                     ; D7F9
    CLC                         ; D7FB
    ADC $04                     ; D7FC
    STA $02                     ; D7FE
    LDA $03                     ; D800
    ADC #$00                    ; D802
    STA $03                     ; D804
    RTS                         ; D806
TestHitOverlap:
    LDA $0E                     ; D807
    CLC                         ; D809
    ADC $00                     ; D80A
    STA $00                     ; D80C
    LDA $10                     ; D80E
    CLC                         ; D810
    ADC $04                     ; D811
    STA $04                     ; D813
    LDA $12                     ; D815
    SEC                         ; D817
    SBC $06                     ; D818
    STA $06                     ; D81A
    LDA $13                     ; D81C
    SBC $07                     ; D81E
    STA $07                     ; D820
    BPL LD835                   ; D822
    LDA $06                     ; D824
    EOR #$FF                    ; D826
    CLC                         ; D828
    ADC #$01                    ; D829
    STA $06                     ; D82B
    LDA $07                     ; D82D
    EOR #$FF                    ; D82F
    ADC #$00                    ; D831
    STA $07                     ; D833
LD835:
    LDA $14                     ; D835
    SEC                         ; D837
    SBC $02                     ; D838
    STA $02                     ; D83A
    LDA $15                     ; D83C
    SBC $03                     ; D83E
    STA $03                     ; D840
    BPL LD855                   ; D842
    LDA $02                     ; D844
    EOR #$FF                    ; D846
    CLC                         ; D848
    ADC #$01                    ; D849
    STA $02                     ; D84B
    LDA $03                     ; D84D
    EOR #$FF                    ; D84F
    ADC #$00                    ; D851
    STA $03                     ; D853
LD855:
    LDA $07                     ; D855
    BNE LD868                   ; D857
    LDA $03                     ; D859
    BNE LD868                   ; D85B
    LDA $00                     ; D85D
    CMP $06                     ; D85F
    BCC LD869                   ; D861
    LDA $04                     ; D863
    CMP $02                     ; D865
    RTS                         ; D867
LD868:
    CLC                         ; D868
LD869:
    RTS                         ; D869
    .byte $8A,$09,$40,$99,$0C,$0B,$98,$09,$40,$9D,$0C,$0B,$BD,$BE,$0A,$C9
    .byte $FF,$F0,$0B,$38,$F9,$D8,$0A,$B0,$02,$A9,$00,$9D,$BE,$0A,$B9,$BE
    .byte $0A,$C9,$FF,$F0,$0B,$38,$FD,$D8,$0A,$B0,$02,$A9,$00,$99,$BE,$0A
    .byte $60,$A2,$00,$BD,$F2,$0A,$29,$0F,$F0,$23,$20,$59,$D7,$A0,$18,$98
    .byte $45,$26,$29,$01,$D0,$12,$B9,$F2,$0A,$29,$0F,$F0,$0B,$20,$B0,$D7
    .byte $20,$07,$D8,$90,$03,$20,$6A,$D8,$C8,$C0,$19,$D0,$E2,$E8,$E0,$01
    .byte $D0,$D1,$60
LD8CD:
    LDX #$00                    ; D8CD
LD8CF:
    LDA $0AF2,X                 ; D8CF
    AND #$0F                    ; D8D2
    BEQ LD8F2                   ; D8D4
    JSR LD759                   ; D8D6
    LDY #$01                    ; D8D9
LD8DB:
    LDA $0AF2,Y                 ; D8DB
    AND #$0F                    ; D8DE
    BEQ LD8ED                   ; D8E0
    JSR LD7B0                   ; D8E2
    JSR TestHitOverlap          ; D8E5
    BCC LD8ED                   ; D8E8
    .byte $20,$6A,$D8
LD8ED:
    INY                         ; D8ED
    CPY #$0E                    ; D8EE
    BNE LD8DB                   ; D8F0
LD8F2:
    INX                         ; D8F2
    CPX #$01                    ; D8F3
    BNE LD8CF                   ; D8F5
    RTS                         ; D8F7
LD8F8:
    LDX #$00                    ; D8F8
LD8FA:
    LDA $0AF2,X                 ; D8FA
    AND #$0F                    ; D8FD
    BEQ LD924                   ; D8FF
    JSR LD759                   ; D901
    LDY #$0E                    ; D904
LD906:
    TYA                         ; D906
    EOR FrameCounter            ; D907
    AND #$01                    ; D909
    BNE LD91F                   ; D90B
    LDA $0AF2,Y                 ; D90D
    AND #$0F                    ; D910
    BEQ LD91F                   ; D912
    JSR LD7B0                   ; D914
    JSR TestHitOverlap          ; D917
    BCC LD91F                   ; D91A
    .byte $20,$6A,$D8
LD91F:
    INY                         ; D91F
    CPY #$14                    ; D920
    BNE LD906                   ; D922
LD924:
    INX                         ; D924
    CPX #$01                    ; D925
    BNE LD8FA                   ; D927
    RTS                         ; D929
    .byte $A2,$01,$BD,$F2,$0A,$29,$0F,$F0,$23,$20,$59,$D7,$A0,$14,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$F2,$0A,$29,$0F,$F0,$0B,$20,$B0,$D7,$20
    .byte $07,$D8,$90,$03,$20,$6A,$D8,$C8,$C0,$18,$D0,$E2,$E8,$E0,$0E,$D0
    .byte $D1,$60
LD95C:
    LDX #$01                    ; D95C
LD95E:
    LDA $0AF2,X                 ; D95E
    AND #$0F                    ; D961
    BEQ LD988                   ; D963
    JSR LD759                   ; D965
    LDY #$0E                    ; D968
LD96A:
    TYA                         ; D96A
    EOR FrameCounter            ; D96B
    AND #$01                    ; D96D
    BNE LD983                   ; D96F
    LDA $0AF2,Y                 ; D971
    AND #$0F                    ; D974
    BEQ LD983                   ; D976
    JSR LD7B0                   ; D978
    JSR TestHitOverlap          ; D97B
    BCC LD983                   ; D97E
    .byte $20,$6A,$D8
LD983:
    INY                         ; D983
    CPY #$14                    ; D984
    BNE LD96A                   ; D986
LD988:
    INX                         ; D988
    CPX #$0E                    ; D989
    BNE LD95E                   ; D98B
    RTS                         ; D98D
    .byte $A2,$00,$BD,$F2,$0A,$29,$0F,$F0,$2E,$A9,$FF,$9D,$4C,$0E,$20,$59
    .byte $D7,$A0,$19,$B9,$F2,$0A,$29,$0F,$F0,$18,$A9,$FF,$99,$4C,$0E,$20
    .byte $B0,$D7,$20,$07,$D8,$90,$0B,$20,$6A,$D8,$98,$9D,$4C,$0E,$8A,$99
    .byte $4C,$0E,$C8,$C0,$1A,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
LD9CB:
    LDX #$00                    ; D9CB
LD9CD:
    LDA $0B0C,X                 ; D9CD
    AND #$40                    ; D9D0
    BEQ LD9DC                   ; D9D2
    .byte $BD,$0C,$0B,$29,$BF,$9D,$0C,$0B
LD9DC:
    INX                         ; D9DC
    CPX #$1A                    ; D9DD
    BNE LD9CD                   ; D9DF
    RTS                         ; D9E1
    .incbin "baserom.bin", $28D9E2, $061E   ; 0% read by CPU
