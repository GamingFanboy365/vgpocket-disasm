; Chuck Holes -- bank $146, file $28C000-$28DFFF, CPU $C000-$DFFF
; code 2123 bytes, CPU data 4403, graphics 0, untouched 2504
.segment "BANK_146"

    .incbin "baserom.bin", $28C000, $1000   ; 100% read by CPU
LD000:
    .addr LD004                 ; D000
    .addr LD090                 ; D002
LD004:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LD010                 ; D00E
LD010:
    .byte $3D,$00,$0E,$00,$20,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $27,$00,$38,$00,$2A,$00,$18,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $24,$00,$14,$00,$04,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $07,$00,$28,$00,$0A,$00,$1A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LD090:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$02,$00
    .addr LD09C                 ; D09A
LD09C:
    .byte $39,$00,$0E,$00,$20,$00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2C,$00,$21,$00,$1C,$00,$18,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $27,$00,$1A,$00,$0E,$00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1B,$00,$38,$00
LD100:
    .byte $16
LD101:
    .byte $00,$3D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    LDA #$00                    ; D11C
    STA MapSpeedY               ; D11E
    LDA #$00                    ; D120
    STA MapSpeedX               ; D122
    LDA #$80                    ; D124
    STA MapScrollRequest        ; D126
    LDA PadHeld                 ; D128
    AND #$01                    ; D12A
    BEQ LD132                   ; D12C
    LDA #$02                    ; D12E
    STA MapSpeedX               ; D130
LD132:
    LDA PadHeld                 ; D132
    AND #$02                    ; D134
    BEQ LD13C                   ; D136
    LDA #$FE                    ; D138
    STA MapSpeedX               ; D13A
LD13C:
    LDA PadHeld                 ; D13C
    AND #$04                    ; D13E
    BEQ LD146                   ; D140
    LDA #$02                    ; D142
    STA MapSpeedY               ; D144
LD146:
    LDA PadHeld                 ; D146
    AND #$08                    ; D148
    BEQ LD150                   ; D14A
    LDA #$FE                    ; D14C
    STA MapSpeedY               ; D14E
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
; data region $28D169-$28D170 (table): jump table of 7 words after JSR JumpTableA at $D160 (bank 146), entries 3,5,6 not taken in recorded play; their targets $D199, $D24B, $D24C decoded as code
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
    STA SndRequest              ; D189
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
; data region $28D1A0-$28D1A3 (table): jump table of 2 words after JSR JumpTableA at $D19D (bank 146), entries 0,1 not taken in recorded play; their targets $D1A4, $D23F decoded as code
    .word State30               ; D1A0
    .word State31               ; D1A2
State30:
    LDA #$A0                    ; D1A4
    STA PPUCTRL_Shadow          ; D1A6
    LDA #$00                    ; D1A8
    STA StageStartNametable     ; D1AA
    LDA #$00                    ; D1AC
    STA StageStartScrollY       ; D1AE
    STA StageStartScrollX       ; D1B0
    STA StageNumber             ; D1B2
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
    STA SpawnType               ; D1DD
    LDA #$00                    ; D1E0
    STA SpawnAction             ; D1E2
    LDA #$00                    ; D1E5
    STA SpawnAnimSet            ; D1E7
    LDA #$00                    ; D1EA
    STA SpawnAngle              ; D1EC
    LDA #$8A                    ; D1EF
    STA SpawnY                  ; D1F1
    LDA #$00                    ; D1F4
    STA SpawnYHi                ; D1F6
    LDA #$30                    ; D1F9
    STA SpawnX                  ; D1FB
    LDA #$00                    ; D1FE
    STA SpawnXHi                ; D200
    LDA #$00                    ; D203
    STA SpawnHitClass           ; D205
    LDA #$00                    ; D208
    STA SpawnFlags              ; D20A
    LDA #$FF                    ; D20D
    STA SpawnHealth             ; D20F
    LDA #$00                    ; D212
    STA SpawnDamage             ; D214
    LDA #$02                    ; D217
    STA SpawnProBank            ; D219
    LDA #$00                    ; D21C
    STA SpawnFrameBank          ; D21E
    LDA #$22                    ; D221
    STA SpawnSpriteAttr         ; D223
    LDA #$00                    ; D226
    STA SpawnByte15             ; D228
    LDA #$82                    ; D22B
    STA $04                     ; D22D
    LDA #$0E                    ; D22F
    STA $05                     ; D231
    JSR EmptyHook               ; D233
    JSR SpawnObjectSlots1to13   ; D236
    LDA #$04                    ; D239
    STA SndRequest              ; D23B
    RTS                         ; D23E
State31:
    RTS                         ; D23F
StateMajor4:
    LDA #$06                    ; D240
    STA AddrA000Bank            ; D242
    JSR MapRomA000              ; D244
    JSR DispatchGameState       ; D247
    RTS                         ; D24A
StateMajor5:
    RTS                         ; D24B
StateMajor6:
    RTS                         ; D24C
LoadStage:
    LDA #$00                    ; D24D
    STA MapScrollRequest        ; D24F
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
    LDA StageNumber             ; D26F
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
    STA StageLayout             ; D28D
    INY                         ; D28F
    LDA ($04),Y                 ; D290
    STA StageGfxBits            ; D292
    INY                         ; D294
    LDA ($04),Y                 ; D295
    STA StageRecordByte2        ; D297
    INY                         ; D299
    LDA ($04),Y                 ; D29A
    STA StageRecordByte3        ; D29C
    INY                         ; D29E
    LDA ($04),Y                 ; D29F
    STA StageChrBank0           ; D2A1
    INY                         ; D2A3
    LDA ($04),Y                 ; D2A4
    STA StageChrBank1           ; D2A6
    INY                         ; D2A8
    LDA ($04),Y                 ; D2A9
    STA StageChrHiBits          ; D2AB
    INY                         ; D2AD
    LDA ($04),Y                 ; D2AE
    STA StageRecordByte7        ; D2B0
    INY                         ; D2B2
    LDA ($04),Y                 ; D2B3
    STA StageFirstScreen        ; D2B5
    INY                         ; D2B7
    LDA ($04),Y                 ; D2B8
    STA StageFirstScreen+1      ; D2BA
    INY                         ; D2BC
    LDA ($04),Y                 ; D2BD
    STA StagePalettePtr         ; D2BF
    INY                         ; D2C1
    LDA ($04),Y                 ; D2C2
    STA StagePalettePtr+1       ; D2C4
    LDA Reg2010_Shadow          ; D2C6
    AND #$6D                    ; D2C8
    ORA #$04                    ; D2CA
    ORA StageGfxBits            ; D2CC
    STA Reg2010_Shadow          ; D2CE
    STA VT_GFXCTRL1             ; D2D0
    LDA Reg2010_Shadow          ; D2D3
    AND #$10                    ; D2D5
    BEQ LD2EF                   ; D2D7
    LDA LaunchChrBase           ; D2D9
    CLC                         ; D2DB
    ADC #$01                    ; D2DC
    ASL A                       ; D2DE
    CLC                         ; D2DF
    ADC StageChrBank0           ; D2E0
    STA StageChrBank0           ; D2E2
    LDA LaunchChrBase           ; D2E4
    CLC                         ; D2E6
    ADC #$01                    ; D2E7
    ASL A                       ; D2E9
    CLC                         ; D2EA
    ADC StageChrBank1           ; D2EB
    STA StageChrBank1           ; D2ED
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
    ADC StageChrBank0           ; D2FF
    STA StageChrBank0           ; D301
    LDA LaunchChrBase           ; D303
    CLC                         ; D305
    ADC #$01                    ; D306
    ASL A                       ; D308
    ASL A                       ; D309
    ASL A                       ; D30A
    ASL A                       ; D30B
    CLC                         ; D30C
    ADC StageChrBank1           ; D30D
    STA StageChrBank1           ; D30F
LD311:
    LDA StageChrBank0           ; D311
    STA ChrBank0000             ; D313
    LDA StageChrBank1           ; D315
    STA ChrBank0800             ; D317
    JSR WriteChrBanks           ; D319
    LDA Reg2018_Shadow          ; D31C
    AND #$F7                    ; D31E
    ORA StageChrHiBits          ; D320
    STA Reg2018_Shadow          ; D322
    STA VT_CHR_VA18             ; D324
    JSR DrawStageNametables     ; D327
    LDA StagePalettePtr         ; D32A
    STA $04                     ; D32C
    LDA StagePalettePtr+1       ; D32E
    STA $05                     ; D330
    LDY #$00                    ; D332
    LDX #$00                    ; D334
LD336:
    LDA ($04),Y                 ; D336
    STA PaletteBuffer,X         ; D338
    INY                         ; D33B
    LDA ($04),Y                 ; D33C
    STA PaletteBytes+128,X      ; D33E
    INY                         ; D341
    INX                         ; D342
    CPX #$10                    ; D343
    BNE LD336                   ; D345
    LDX #$00                    ; D347
LD349:
    LDA ($04),Y                 ; D349
    STA PaletteBytes+32,X       ; D34B
    INY                         ; D34E
    LDA ($04),Y                 ; D34F
    STA PaletteBytes+160,X      ; D351
    INY                         ; D354
    INX                         ; D355
    CPX #$10                    ; D356
    BNE LD349                   ; D358
    LDX #$00                    ; D35A
LD35C:
    LDA ($04),Y                 ; D35C
    STA PaletteBytes+64,X       ; D35E
    INY                         ; D361
    LDA ($04),Y                 ; D362
    STA PaletteBytes+192,X      ; D364
    INY                         ; D367
    INX                         ; D368
    CPX #$10                    ; D369
    BNE LD35C                   ; D36B
    LDX #$00                    ; D36D
LD36F:
    LDA ($04),Y                 ; D36F
    STA PaletteBytes+96,X       ; D371
    INY                         ; D374
    LDA ($04),Y                 ; D375
    STA PaletteBytes+224,X      ; D377
    INY                         ; D37A
    INX                         ; D37B
    CPX #$10                    ; D37C
    BNE LD36F                   ; D37E
    LDA PaletteBuffer           ; D380
    STA PaletteBytes+8          ; D383
    STA PaletteBytes+16         ; D386
    STA PaletteBytes+24         ; D389
    LDA StageStartNametable     ; D38C
    AND #$03                    ; D38E
    STA $0F                     ; D390
    LDA PPUCTRL_Shadow          ; D392
    AND #$FC                    ; D394
    ORA $0F                     ; D396
    STA PPUCTRL_Shadow          ; D398
    LDA StageStartScrollY       ; D39A
    AND #$0F                    ; D39C
    ASL A                       ; D39E
    ASL A                       ; D39F
    ASL A                       ; D3A0
    ASL A                       ; D3A1
    STA ScrollY                 ; D3A2
    LDA StageStartScrollX       ; D3A4
    AND #$0F                    ; D3A6
    ASL A                       ; D3A8
    ASL A                       ; D3A9
    ASL A                       ; D3AA
    ASL A                       ; D3AB
    STA ScrollX                 ; D3AC
    LDA StageStartScrollY       ; D3AE
    AND #$10                    ; D3B0
    LSR A                       ; D3B2
    LSR A                       ; D3B3
    LSR A                       ; D3B4
    STA $0F                     ; D3B5
    LDA StageStartScrollX       ; D3B7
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
    LDA StageLayout             ; D3F0
    AND #$03                    ; D3F2
    JSR JumpTableA              ; D3F4
    .word DrawNametablesLayout0 ; D3F7
    .word DrawNametablesLayout1 ; D3F9
    .word DrawNametablesLayout2 ; D3FB
    .word DrawNametablesLayout3 ; D3FD
DrawNametablesLayout0:
    LDA #$00                    ; D3FF
    STA ScreenOffset            ; D401
    LDA #$00                    ; D403
    STA $00                     ; D405
    LDA #$20                    ; D407
    STA $01                     ; D409
    JSR DrawNametable           ; D40B
    RTS                         ; D40E
DrawNametablesLayout1:
    LDA #$00                    ; D40F
    STA ScreenOffset            ; D411
    LDA #$00                    ; D413
    STA $00                     ; D415
    LDA #$20                    ; D417
    STA $01                     ; D419
    JSR DrawNametable           ; D41B
    LDA #$01                    ; D41E
    STA ScreenOffset            ; D420
    LDA #$00                    ; D422
    STA $00                     ; D424
    LDA #$2C                    ; D426
    STA $01                     ; D428
    JSR DrawNametable           ; D42A
    RTS                         ; D42D
DrawNametablesLayout2:
    LDA #$00                    ; D42E
    STA ScreenOffset            ; D430
    LDA #$00                    ; D432
    STA $00                     ; D434
    LDA #$20                    ; D436
    STA $01                     ; D438
    JSR DrawNametable           ; D43A
    LDA #$01                    ; D43D
    STA ScreenOffset            ; D43F
    LDA #$00                    ; D441
    STA $00                     ; D443
    LDA #$2C                    ; D445
    STA $01                     ; D447
    JSR DrawNametable           ; D449
    RTS                         ; D44C
DrawNametablesLayout3:
    LDA #$00                    ; D44D
    STA ScreenOffset            ; D44F
    LDA #$00                    ; D451
    STA $00                     ; D453
    LDA #$20                    ; D455
    STA $01                     ; D457
    JSR DrawNametable           ; D459
    RTS                         ; D45C
DrawNametable:
    LDA StageFirstScreen        ; D45D
    CLC                         ; D45F
    ADC ScreenOffset            ; D460
    STA $06                     ; D462
    LDA StageFirstScreen+1      ; D464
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
    LDA StageFirstScreen        ; D48C
    CLC                         ; D48E
    ADC ScreenOffset            ; D48F
    AND #$07                    ; D491
    STA $07                     ; D493
    LDA StageFirstScreen+1      ; D495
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
    STA AttrTableCopy,X         ; D506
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
    ADC StageFirstScreen        ; D521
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
    ADC StageFirstScreen        ; D53A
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
    ADC StageFirstScreen        ; D5B4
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
    STA ScreenOffset            ; D5C8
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
    ADC ScreenOffset            ; D5FC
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
    ADC StageFirstScreen        ; D613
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
    ADC ScreenOffset            ; D62A
    AND #$40                    ; D62C
    LSR A                       ; D62E
    LSR A                       ; D62F
    LSR A                       ; D630
    LSR A                       ; D631
    LSR A                       ; D632
    STA $0F                     ; D633
    LDA $04                     ; D635
    CLC                         ; D637
    ADC ScreenOffset            ; D638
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
    ADC ScreenOffset            ; D68A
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
    ADC ScreenOffset            ; D6B7
    AND #$40                    ; D6B9
    LSR A                       ; D6BB
    LSR A                       ; D6BC
    LSR A                       ; D6BD
    LSR A                       ; D6BE
    LSR A                       ; D6BF
    STA $0E                     ; D6C0
    LDA $02                     ; D6C2
    CLC                         ; D6C4
    ADC ScreenOffset            ; D6C5
    AND #$02                    ; D6C7
    LSR A                       ; D6C9
    CLC                         ; D6CA
    ADC $0E                     ; D6CB
    ASL A                       ; D6CD
    ASL A                       ; D6CE
    CLC                         ; D6CF
    ADC $0F                     ; D6D0
    TAY                         ; D6D2
    LDA AttrTableCopy,X         ; D6D3
    AND LD749,Y                 ; D6D6
    ORA LD739,Y                 ; D6D9
    STA AttrTableCopy,X         ; D6DC
    LDA AttrTableCopy,X         ; D6DF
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
; data region $28D735-$28D735 (table): bank 146 $D735: entry 0 ($03) of the 4-byte attribute mask table $D735 ($03,$0C,$30,$C0), read by AND $D735,Y at $D643 in CopyScreenAttribute with Y = 0-3 (two position bits: (v AND $40) >> 5 plus (v AND $02) >> 1, added into $0F and moved to Y by the TAY just before), so entry 0 is read when both bits are clear; the routine did not run in the recordings (entries 1-3 are counted as a copy of the same library table read in other games): no recording touches it
    .byte $03,$0C,$30,$C0
LD739:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD749:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
HitCenterOfX:
; 26-slot HitCenterOfX: HitCenterYOfX and HitCenterXOfX
    JSR HitCenterYOfX           ; D759
    JSR HitCenterXOfX           ; D75C
    RTS                         ; D75F
HitCenterYOfX:
; Y-axis centre and half-size of object X's hitbox (Y $0868, hitbox bytes $0BDC/$0C10)
    LDA ObjHitBottom,X          ; D760
    CLC                         ; D763
    ADC ObjHitTop,X             ; D764
    LSR A                       ; D767
    STA $0E                     ; D768
    LDA ObjYLo,X                ; D76A
    SEC                         ; D76D
    SBC ObjHitTop,X             ; D76E
    STA HitCenterY              ; D771
    LDA ObjYHi,X                ; D773
    SBC #$00                    ; D776
    STA HitCenterY+1            ; D778
    LDA HitCenterY              ; D77A
    CLC                         ; D77C
    ADC $0E                     ; D77D
    STA HitCenterY              ; D77F
    LDA HitCenterY+1            ; D781
    ADC #$00                    ; D783
    STA HitCenterY+1            ; D785
    RTS                         ; D787
HitCenterXOfX:
; the same on the X axis (X $08B6, hitbox bytes $0BF6/$0C2A)
    LDA ObjHitRight,X           ; D788
    CLC                         ; D78B
    ADC ObjHitLeft,X            ; D78C
    LSR A                       ; D78F
    STA HitHalfWidth            ; D790
    LDA ObjXLo,X                ; D792
    SEC                         ; D795
    SBC ObjHitLeft,X            ; D796
    STA HitCenterX              ; D799
    LDA ObjXHi,X                ; D79B
    SBC #$00                    ; D79E
    STA HitCenterX+1            ; D7A0
    LDA HitCenterX              ; D7A2
    CLC                         ; D7A4
    ADC HitHalfWidth            ; D7A5
    STA HitCenterX              ; D7A7
    LDA HitCenterX+1            ; D7A9
    ADC #$00                    ; D7AB
    STA HitCenterX+1            ; D7AD
    RTS                         ; D7AF
HitCenterOfY:
; HitCenterYOfY and HitCenterXOfY for object Y
    JSR HitCenterYOfY           ; D7B0
    JSR HitCenterXOfY           ; D7B3
    RTS                         ; D7B6
HitCenterYOfY:
; Y-axis centre and half-size of object Y's hitbox
    LDA ObjHitBottom,Y          ; D7B7
    CLC                         ; D7BA
    ADC ObjHitTop,Y             ; D7BB
    LSR A                       ; D7BE
    STA $00                     ; D7BF
    LDA ObjYLo,Y                ; D7C1
    SEC                         ; D7C4
    SBC ObjHitTop,Y             ; D7C5
    STA $06                     ; D7C8
    LDA ObjYHi,Y                ; D7CA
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
HitCenterXOfY:
; the same on the X axis
    LDA ObjHitRight,Y           ; D7DF
    CLC                         ; D7E2
    ADC ObjHitLeft,Y            ; D7E3
    LSR A                       ; D7E6
    STA $04                     ; D7E7
    LDA ObjXLo,Y                ; D7E9
    SEC                         ; D7EC
    SBC ObjHitLeft,Y            ; D7ED
    STA $02                     ; D7F0
    LDA ObjXHi,Y                ; D7F2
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
    LDA HitHalfWidth            ; D80E
    CLC                         ; D810
    ADC $04                     ; D811
    STA $04                     ; D813
    LDA HitCenterY              ; D815
    SEC                         ; D817
    SBC $06                     ; D818
    STA $06                     ; D81A
    LDA HitCenterY+1            ; D81C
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
    LDA HitCenterX              ; D835
    SEC                         ; D837
    SBC $02                     ; D838
    STA $02                     ; D83A
    LDA HitCenterX+1            ; D83C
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
RecordHit:
; 26-slot RecordHit: partner + bit 6 into $0B0C of both objects, damage $0AD8 subtracted from HP $0ABE
    TXA                         ; D86A
    ORA #$40                    ; D86B
    STA ObjHitBy,Y              ; D86D
    TYA                         ; D870
    ORA #$40                    ; D871
    STA ObjHitBy,X              ; D873
    LDA ObjHealth,X             ; D876
    CMP #$FF                    ; D879
    BEQ LD888                   ; D87B
    SEC                         ; D87D
    SBC ObjDamage,Y             ; D87E
    BCS LD885                   ; D881
    LDA #$00                    ; D883
LD885:
    STA ObjHealth,X             ; D885
LD888:
    LDA ObjHealth,Y             ; D888
    CMP #$FF                    ; D88B
    BEQ LD89A                   ; D88D
    SEC                         ; D88F
    SBC ObjDamage,X             ; D890
    BCS LD897                   ; D893
    LDA #$00                    ; D895
LD897:
    STA ObjHealth,Y             ; D897
LD89A:
    RTS                         ; D89A
    LDX #$00                    ; D89B
LD89D:
    LDA ObjHitClass,X           ; D89D
    AND #$0F                    ; D8A0
    BEQ LD8C7                   ; D8A2
    JSR HitCenterOfX            ; D8A4
    LDY #$18                    ; D8A7
LD8A9:
    TYA                         ; D8A9
    EOR FrameCounter            ; D8AA
    AND #$01                    ; D8AC
    BNE LD8C2                   ; D8AE
    LDA ObjHitClass,Y           ; D8B0
    AND #$0F                    ; D8B3
    BEQ LD8C2                   ; D8B5
    JSR HitCenterOfY            ; D8B7
    JSR TestHitOverlap          ; D8BA
    BCC LD8C2                   ; D8BD
    JSR RecordHit               ; D8BF
LD8C2:
    INY                         ; D8C2
    CPY #$19                    ; D8C3
    BNE LD8A9                   ; D8C5
LD8C7:
    INX                         ; D8C7
    CPX #$01                    ; D8C8
    BNE LD89D                   ; D8CA
    RTS                         ; D8CC
CheckHitsSlot0vs1to13:
; object 0 (if it has a hit class) against objects 1-13: HitCenterOfX/Y, TestHitOverlap, RecordHit
    LDX #$00                    ; D8CD
LD8CF:
    LDA ObjHitClass,X           ; D8CF
    AND #$0F                    ; D8D2
    BEQ LD8F2                   ; D8D4
    JSR HitCenterOfX            ; D8D6
    LDY #$01                    ; D8D9
LD8DB:
    LDA ObjHitClass,Y           ; D8DB
    AND #$0F                    ; D8DE
    BEQ LD8ED                   ; D8E0
    JSR HitCenterOfY            ; D8E2
    JSR TestHitOverlap          ; D8E5
    BCC LD8ED                   ; D8E8
    JSR RecordHit               ; D8EA
LD8ED:
    INY                         ; D8ED
    CPY #$0E                    ; D8EE
    BNE LD8DB                   ; D8F0
LD8F2:
    INX                         ; D8F2
    CPX #$01                    ; D8F3
    BNE LD8CF                   ; D8F5
    RTS                         ; D8F7
CheckHitsSlot0vs14to19:
; object 0 against objects 14-19 on alternate frames
    LDX #$00                    ; D8F8
LD8FA:
    LDA ObjHitClass,X           ; D8FA
    AND #$0F                    ; D8FD
    BEQ LD924                   ; D8FF
    JSR HitCenterOfX            ; D901
    LDY #$0E                    ; D904
LD906:
    TYA                         ; D906
    EOR FrameCounter            ; D907
    AND #$01                    ; D909
    BNE LD91F                   ; D90B
    LDA ObjHitClass,Y           ; D90D
    AND #$0F                    ; D910
    BEQ LD91F                   ; D912
    JSR HitCenterOfY            ; D914
    JSR TestHitOverlap          ; D917
    BCC LD91F                   ; D91A
    JSR RecordHit               ; D91C
LD91F:
    INY                         ; D91F
    CPY #$14                    ; D920
    BNE LD906                   ; D922
LD924:
    INX                         ; D924
    CPX #$01                    ; D925
    BNE LD8FA                   ; D927
    RTS                         ; D929
    LDX #$01                    ; D92A
LD92C:
    LDA ObjHitClass,X           ; D92C
    AND #$0F                    ; D92F
    BEQ LD956                   ; D931
    JSR HitCenterOfX            ; D933
    LDY #$14                    ; D936
LD938:
    TYA                         ; D938
    EOR FrameCounter            ; D939
    AND #$01                    ; D93B
    BNE LD951                   ; D93D
    LDA ObjHitClass,Y           ; D93F
    AND #$0F                    ; D942
    BEQ LD951                   ; D944
    JSR HitCenterOfY            ; D946
    JSR TestHitOverlap          ; D949
    BCC LD951                   ; D94C
    JSR RecordHit               ; D94E
LD951:
    INY                         ; D951
    CPY #$18                    ; D952
    BNE LD938                   ; D954
LD956:
    INX                         ; D956
    CPX #$0E                    ; D957
    BNE LD92C                   ; D959
    RTS                         ; D95B
CheckHitsSlots1to13vs14to19:
; objects 1-13 against objects 14-19 on alternate frames
    LDX #$01                    ; D95C
LD95E:
    LDA ObjHitClass,X           ; D95E
    AND #$0F                    ; D961
    BEQ LD988                   ; D963
    JSR HitCenterOfX            ; D965
    LDY #$0E                    ; D968
LD96A:
    TYA                         ; D96A
    EOR FrameCounter            ; D96B
    AND #$01                    ; D96D
    BNE LD983                   ; D96F
    LDA ObjHitClass,Y           ; D971
    AND #$0F                    ; D974
    BEQ LD983                   ; D976
    JSR HitCenterOfY            ; D978
    JSR TestHitOverlap          ; D97B
    BCC LD983                   ; D97E
    JSR RecordHit               ; D980
LD983:
    INY                         ; D983
    CPY #$14                    ; D984
    BNE LD96A                   ; D986
LD988:
    INX                         ; D988
    CPX #$0E                    ; D989
    BNE LD95E                   ; D98B
    RTS                         ; D98D
; data region $28D98E-$28D98E (unused): bank 146 $D98E: opcode byte ($A2) of LDX #$00, the first instruction of the routine $D98E-$D9CA that nothing calls (LDX #$00, LDA $0AF2,X, AND #$0F, BEQ $D9C5, LDA #$FF, STA $0E4C,X, JSR $D759, LDY #$19, LDA $0AF2,Y, AND #$0F, ... BNE $D990, RTS), the rest of which is noted at $D98F; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $D98E and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $D98D
    .byte $A2
; data region $28D98F-$28D9CA (unused): bank 146 $D98F-$D9CA: the rest of a hit-check loop at $D98E (its first byte is the line for $28D98E): for object 0 when its hit class is set, mark $0E4C,X = $FF and test it against object 25 (HitCenterOfX $D759, HitCenterOfY $D7B0, TestHitOverlap $D807, RecordHit $D86A, partners into $0E4C), RTS at $D9CA; like CheckPlayerHits of other kernel games; no JSR/JMP operand, word or immediate pair gives $D98E
    .byte $00,$BD,$F2,$0A,$29,$0F,$F0,$2E,$A9,$FF,$9D,$4C,$0E,$20,$59,$D7
    .byte $A0,$19,$B9,$F2,$0A,$29,$0F,$F0,$18,$A9,$FF,$99,$4C,$0E,$20,$B0
    .byte $D7,$20,$07,$D8,$90,$0B,$20,$6A,$D8,$98,$9D,$4C,$0E,$8A,$99,$4C
    .byte $0E,$C8,$C0,$1A,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; clears bit 6 of $0B0C for all 26 objects
    LDX #$00                    ; D9CB
LD9CD:
    LDA ObjHitBy,X              ; D9CD
    AND #$40                    ; D9D0
    BEQ LD9DC                   ; D9D2
    LDA ObjHitBy,X              ; D9D4
    AND #$BF                    ; D9D7
    STA ObjHitBy,X              ; D9D9
LD9DC:
    INX                         ; D9DC
    CPX #$1A                    ; D9DD
    BNE LD9CD                   ; D9DF
    RTS                         ; D9E1
    .incbin "baserom.bin", $28D9E2, $061E   ; 0% read by CPU
