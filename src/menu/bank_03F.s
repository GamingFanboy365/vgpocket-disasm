; Boot menu -- bank $03F, file $07E000-$07FFFF, CPU $E000-$FFFF
; code 4151 bytes, CPU data 39, graphics 0, untouched 6491
.segment "BANK_03F"

; data region $07E000-$07E000 (unused): bank 03F $E000: byte $EA in the slot where banks 035-03E hold their index within banks 030-03F ($05-$0E at $x000; bank 03F would hold $0F); the same lone $EA opens the empty banks 047, 049, 055 and 059-05D; no instruction in the menu banks has $E000 as operand (or a base reaching it) and no recording reads it; the version digits follow at $E001
    .byte $EA
LE001:
    .byte $00,$0E,$05,$0E,$0A,$0C,$0E,$05
; data region $07E009-$07E009 (unused): bank 03F $E009: ninth byte ($0F) of the version digit table LE001 ($E001); DrawVersionDigits reads LE001,Y at $C7CA for Y = 0-7 only (INY / CPY #$08 / BNE at $C7E8-$C7EB), and no other operand reaches $E009
    .byte $0F
; data region $07E00A-$07E02F (unused): code: five small routines for a byte stack at $0600 with pointer $0D (init $E00A: $0D = $FF; push/pop with X at $E00F/$E018, with Y at $E020/$E029), the same bytes as at $E001 in Get It Right, Rainbows and Bird Craze; no JSR/JMP or pointer to them in the code banks (word hits only in graphics and data banks and one inside AND #$0F / CPX at $866E)
    .byte $A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D
    .byte $BD,$00,$06,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60,$A4
    .byte $0D,$B9,$00,$06,$E6,$0D,$60
LoadStageHoldPalette:
    LDA #$00                    ; E031
    STA MapScrollRequest        ; E033
    LDA NMIFlag                 ; E035
    ORA #$10                    ; E037
    STA NMIFlag                 ; E039
    LDA PPUCTRL_Shadow          ; E03B
    AND #$7F                    ; E03D
    STA PPUCTRL                 ; E03F
    LDA PPUMASK_Shadow          ; E042
    ORA #$1E                    ; E044
    STA PPUMASK_Shadow          ; E046
    JSR ClearPaletteBuffer      ; E048
    JSR WaitVBlankStart         ; E04B
    JSR UploadPalette           ; E04E
    LDA PPUMASK_Shadow          ; E051
    STA PPUMASK                 ; E053
    LDA Reg4106_Shadow          ; E056
    STA VT_4106                 ; E058
    LDA StageNumber             ; E05B
    ASL A                       ; E05D
    TAY                         ; E05E
    LDA LC001,Y                 ; E05F
    STA $04                     ; E062
    LDA LC001+1,Y               ; E064
    STA $05                     ; E067
    BCC LE075                   ; E069
    LDA LC101,Y                 ; E06B
    STA $04                     ; E06E
    LDA LC102,Y                 ; E070
    STA $05                     ; E073
LE075:
    LDY #$00                    ; E075
    LDA ($04),Y                 ; E077
    STA StageLayout             ; E079
    INY                         ; E07B
    LDA ($04),Y                 ; E07C
    STA StageGfxBits            ; E07E
    INY                         ; E080
    LDA ($04),Y                 ; E081
    STA StageRecordByte2        ; E083
    INY                         ; E085
    LDA ($04),Y                 ; E086
    STA StageRecordByte3        ; E088
    INY                         ; E08A
    LDA ($04),Y                 ; E08B
    STA StageChrBank0           ; E08D
    INY                         ; E08F
    LDA ($04),Y                 ; E090
    STA StageChrBank1           ; E092
    INY                         ; E094
    LDA ($04),Y                 ; E095
    STA StageChrHiBits          ; E097
    INY                         ; E099
    LDA ($04),Y                 ; E09A
    STA StageRecordByte7        ; E09C
    INY                         ; E09E
    LDA ($04),Y                 ; E09F
    STA StageFirstScreen        ; E0A1
    INY                         ; E0A3
    LDA ($04),Y                 ; E0A4
    STA StageFirstScreen+1      ; E0A6
    INY                         ; E0A8
    LDA ($04),Y                 ; E0A9
    STA StagePalettePtr         ; E0AB
    INY                         ; E0AD
    LDA ($04),Y                 ; E0AE
    STA StagePalettePtr+1       ; E0B0
    LDA Reg2010_Shadow          ; E0B2
    AND #$6D                    ; E0B4
    ORA #$04                    ; E0B6
    ORA StageGfxBits            ; E0B8
    STA Reg2010_Shadow          ; E0BA
    STA VT_GFXCTRL1             ; E0BC
    LDA Reg2010_Shadow          ; E0BF
    AND #$10                    ; E0C1
    BEQ LE0DB                   ; E0C3
    LDA ChrBaseOffset           ; E0C5
    CLC                         ; E0C7
    ADC #$00                    ; E0C8
    ASL A                       ; E0CA
    CLC                         ; E0CB
    ADC StageChrBank0           ; E0CC
    STA StageChrBank0           ; E0CE
    LDA ChrBaseOffset           ; E0D0
    CLC                         ; E0D2
    ADC #$00                    ; E0D3
    ASL A                       ; E0D5
    CLC                         ; E0D6
    ADC StageChrBank1           ; E0D7
    STA StageChrBank1           ; E0D9
LE0DB:
    LDA Reg2010_Shadow          ; E0DB
    AND #$10                    ; E0DD
    BNE LE0FD                   ; E0DF
    LDA ChrBaseOffset           ; E0E1
    CLC                         ; E0E3
    ADC #$00                    ; E0E4
    ASL A                       ; E0E6
    ASL A                       ; E0E7
    ASL A                       ; E0E8
    ASL A                       ; E0E9
    CLC                         ; E0EA
    ADC StageChrBank0           ; E0EB
    STA StageChrBank0           ; E0ED
    LDA ChrBaseOffset           ; E0EF
    CLC                         ; E0F1
    ADC #$00                    ; E0F2
    ASL A                       ; E0F4
    ASL A                       ; E0F5
    ASL A                       ; E0F6
    ASL A                       ; E0F7
    CLC                         ; E0F8
    ADC StageChrBank1           ; E0F9
    STA StageChrBank1           ; E0FB
LE0FD:
    LDA StageChrBank0           ; E0FD
    STA ChrBankValues           ; E0FF
    LDA StageChrBank1           ; E101
    STA ChrBankValues+1         ; E103
    JSR WriteChrBanks           ; E105
    LDA Reg2018_Shadow          ; E108
    AND #$F7                    ; E10A
    ORA StageChrHiBits          ; E10C
    STA Reg2018_Shadow          ; E10E
    STA VT_CHR_VA18             ; E110
    JSR DrawStageNametables     ; E113
    LDA StagePalettePtr         ; E116
    STA $04                     ; E118
    LDA StagePalettePtr+1       ; E11A
    STA $05                     ; E11C
    LDY #$00                    ; E11E
    LDX #$00                    ; E120
LE122:
    LDA ($04),Y                 ; E122
    STA PaletteBytes,X          ; E124
    INY                         ; E127
    LDA ($04),Y                 ; E128
    STA PaletteBytes+128,X      ; E12A
    INY                         ; E12D
    INX                         ; E12E
    CPX #$10                    ; E12F
    BNE LE122                   ; E131
    LDX #$00                    ; E133
LE135:
    LDA ($04),Y                 ; E135
    STA PaletteBytes+32,X       ; E137
    INY                         ; E13A
    LDA ($04),Y                 ; E13B
    STA PaletteBytes+160,X      ; E13D
    INY                         ; E140
    INX                         ; E141
    CPX #$10                    ; E142
    BNE LE135                   ; E144
    LDX #$00                    ; E146
LE148:
    LDA ($04),Y                 ; E148
    STA PaletteBytes+64,X       ; E14A
    INY                         ; E14D
    LDA ($04),Y                 ; E14E
    STA PaletteBytes+192,X      ; E150
    INY                         ; E153
    INX                         ; E154
    CPX #$10                    ; E155
    BNE LE148                   ; E157
    LDX #$00                    ; E159
LE15B:
    LDA ($04),Y                 ; E15B
    STA PaletteBytes+96,X       ; E15D
    INY                         ; E160
    LDA ($04),Y                 ; E161
    STA PaletteBytes+224,X      ; E163
    INY                         ; E166
    INX                         ; E167
    CPX #$10                    ; E168
    BNE LE15B                   ; E16A
    LDA PaletteBytes            ; E16C
    STA PaletteBytes+8          ; E16F
    STA PaletteBytes+16         ; E172
    STA PaletteBytes+24         ; E175
    LDA StageStartNametable     ; E178
    AND #$03                    ; E17A
    STA $0F                     ; E17C
    LDA PPUCTRL_Shadow          ; E17E
    AND #$FC                    ; E180
    ORA $0F                     ; E182
    STA PPUCTRL_Shadow          ; E184
    LDA StageStartScrollY       ; E186
    STA ScrollY                 ; E188
    LDA StageStartScrollX       ; E18A
    STA ScrollX                 ; E18C
    JSR WaitVBlankStart         ; E18E
    LDA ScrollX                 ; E191
    STA PPUSCROLL               ; E193
    LDA ScrollY                 ; E196
    STA PPUSCROLL               ; E198
    LDA Reg2010_Shadow          ; E19B
    STA VT_GFXCTRL1             ; E19D
    LDA PPUCTRL_Shadow          ; E1A0
    STA PPUCTRL                 ; E1A2
    LDA PPUMASK_Shadow          ; E1A5
    STA PPUMASK                 ; E1A7
    RTS                         ; E1AA
DrawStageNametables:
    LDA StageLayout             ; E1AB
    AND #$03                    ; E1AD
    JSR JumpTableA              ; E1AF
    .word DrawNametablesLayout0 ; E1B2
    .word DrawNametablesLayout1 ; E1B4
; data region $07E1B6-$07E1B9 (unused): entries 2 and 3 (DrawNametablesLayout2/3) of the jump table after JSR JumpTableA at $E1AF in DrawStageNametables, indexed by StageLayout AND 3; the menu's four stage records ($C009, $C095, $C121, $C1AD; LoadStageNumber is called with 0-3 only) have layout bytes 0, 0, 0 and 1
    .word DrawNametablesLayout2 ; E1B6
    .word DrawNametablesLayout3 ; E1B8
DrawNametablesLayout0:
    LDA #$00                    ; E1BA
    STA ScreenOffset            ; E1BC
    LDA #$00                    ; E1BE
    STA $00                     ; E1C0
    LDA #$20                    ; E1C2
    STA $01                     ; E1C4
    JSR DrawNametable           ; E1C6
    RTS                         ; E1C9
DrawNametablesLayout1:
    LDA #$00                    ; E1CA
    STA ScreenOffset            ; E1CC
    LDA #$00                    ; E1CE
    STA $00                     ; E1D0
    LDA #$20                    ; E1D2
    STA $01                     ; E1D4
    JSR DrawNametable           ; E1D6
    LDA #$01                    ; E1D9
    STA ScreenOffset            ; E1DB
    LDA #$00                    ; E1DD
    STA $00                     ; E1DF
    LDA #$2C                    ; E1E1
    STA $01                     ; E1E3
    JSR DrawNametable           ; E1E5
    RTS                         ; E1E8
DrawNametablesLayout2:
    LDA #$00                    ; E1E9
    STA ScreenOffset            ; E1EB
    LDA #$00                    ; E1ED
    STA $00                     ; E1EF
    LDA #$20                    ; E1F1
    STA $01                     ; E1F3
    JSR DrawNametable           ; E1F5
    LDA #$01                    ; E1F8
    STA ScreenOffset            ; E1FA
    LDA #$00                    ; E1FC
    STA $00                     ; E1FE
    LDA #$2C                    ; E200
    STA $01                     ; E202
    JSR DrawNametable           ; E204
    RTS                         ; E207
DrawNametablesLayout3:
    LDA #$00                    ; E208
    STA ScreenOffset            ; E20A
    LDA #$00                    ; E20C
    STA $00                     ; E20E
    LDA #$20                    ; E210
    STA $01                     ; E212
    JSR DrawNametable           ; E214
    RTS                         ; E217
DrawNametable:
    LDA StageFirstScreen        ; E218
    CLC                         ; E21A
    ADC ScreenOffset            ; E21B
    STA $06                     ; E21D
    LDA StageFirstScreen+1      ; E21F
    ADC #$00                    ; E221
    STA $07                     ; E223
    LSR $06                     ; E225
    ROR $07                     ; E227
    LSR $06                     ; E229
    ROR $07                     ; E22B
    LSR $06                     ; E22D
    ROR $07                     ; E22F
    LDA #$3B                    ; E231
    CLC                         ; E233
    ADC $06                     ; E234
    STA $02                     ; E236
    LDA #$00                    ; E238
    CLC                         ; E23A
    ADC $07                     ; E23B
    STA $03                     ; E23D
    LDA $02                     ; E23F
    STA Addr8000Bank            ; E241
    JSR MapRom8000              ; E243
    LDA StageFirstScreen        ; E246
    CLC                         ; E248
    ADC ScreenOffset            ; E249
    AND #$07                    ; E24B
    STA $07                     ; E24D
    LDA StageFirstScreen+1      ; E24F
    ADC #$00                    ; E251
    STA $06                     ; E253
    ASL $07                     ; E255
    ASL $07                     ; E257
    LDA $07                     ; E259
    CLC                         ; E25B
    ADC #$80                    ; E25C
    STA $05                     ; E25E
    LDA $06                     ; E260
    STA $04                     ; E262
    LDA #$00                    ; E264
    STA $06                     ; E266
    LDA #$04                    ; E268
    STA $07                     ; E26A
    LDA $00                     ; E26C
    STA MapRowPpuAddr           ; E26E
    LDA $01                     ; E270
    STA MapRowPpuAddr+1         ; E272
LE274:
    LDY #$00                    ; E274
LE276:
    LDX #$00                    ; E276
LE278:
    LDA ($04),Y                 ; E278
    STA StackPageBuffer,X       ; E27A
    INY                         ; E27D
    INX                         ; E27E
    CPX #$40                    ; E27F
    BNE LE278                   ; E281
    JSR WaitVBlankStart         ; E283
    JSR UploadStackPage64       ; E286
    LDA MapRowPpuAddr           ; E289
    CLC                         ; E28B
    ADC #$40                    ; E28C
    STA MapRowPpuAddr           ; E28E
    LDA MapRowPpuAddr+1         ; E290
    ADC #$00                    ; E292
    STA MapRowPpuAddr+1         ; E294
    CPY #$00                    ; E296
    BNE LE276                   ; E298
    INC $05                     ; E29A
    DEC $07                     ; E29C
    LDA $07                     ; E29E
    BNE LE274                   ; E2A0
    LDA $04                     ; E2A2
    SEC                         ; E2A4
    SBC #$40                    ; E2A5
    STA $04                     ; E2A7
    LDA $05                     ; E2A9
    SBC #$00                    ; E2AB
    STA $05                     ; E2AD
    LDA $01                     ; E2AF
    AND #$04                    ; E2B1
    STA $00                     ; E2B3
    LDA $01                     ; E2B5
    AND #$08                    ; E2B7
    LSR A                       ; E2B9
    ORA $00                     ; E2BA
    ASL A                       ; E2BC
    ASL A                       ; E2BD
    ASL A                       ; E2BE
    ASL A                       ; E2BF
    TAX                         ; E2C0
    LDY #$00                    ; E2C1
LE2C3:
    LDA ($04),Y                 ; E2C3
    STA AttrTableCopy,X         ; E2C5
    INX                         ; E2C8
    INY                         ; E2C9
    CPY #$40                    ; E2CA
    BNE LE2C3                   ; E2CC
    RTS                         ; E2CE
UploadStackPage64:
    LDA PPUCTRL_Shadow          ; E2CF
    AND #$7F                    ; E2D1
    AND #$FB                    ; E2D3
    STA PPUCTRL                 ; E2D5
    TSX                         ; E2D8
    STX NmiSavedSP              ; E2D9
    LDX #$FF                    ; E2DB
    TXS                         ; E2DD
    LDA MapRowPpuAddr+1         ; E2DE
    STA PPUADDR                 ; E2E0
    LDA MapRowPpuAddr           ; E2E3
    STA PPUADDR                 ; E2E5
    PLA                         ; E2E8
    STA PPUDATA                 ; E2E9
    PLA                         ; E2EC
    STA PPUDATA                 ; E2ED
    PLA                         ; E2F0
    STA PPUDATA                 ; E2F1
    PLA                         ; E2F4
    STA PPUDATA                 ; E2F5
    PLA                         ; E2F8
    STA PPUDATA                 ; E2F9
    PLA                         ; E2FC
    STA PPUDATA                 ; E2FD
    PLA                         ; E300
    STA PPUDATA                 ; E301
    PLA                         ; E304
    STA PPUDATA                 ; E305
    PLA                         ; E308
    STA PPUDATA                 ; E309
    PLA                         ; E30C
    STA PPUDATA                 ; E30D
    PLA                         ; E310
    STA PPUDATA                 ; E311
    PLA                         ; E314
    STA PPUDATA                 ; E315
    PLA                         ; E318
    STA PPUDATA                 ; E319
    PLA                         ; E31C
    STA PPUDATA                 ; E31D
    PLA                         ; E320
    STA PPUDATA                 ; E321
    PLA                         ; E324
    STA PPUDATA                 ; E325
    PLA                         ; E328
    STA PPUDATA                 ; E329
    PLA                         ; E32C
    STA PPUDATA                 ; E32D
    PLA                         ; E330
    STA PPUDATA                 ; E331
    PLA                         ; E334
    STA PPUDATA                 ; E335
    PLA                         ; E338
    STA PPUDATA                 ; E339
    PLA                         ; E33C
    STA PPUDATA                 ; E33D
    PLA                         ; E340
    STA PPUDATA                 ; E341
    PLA                         ; E344
    STA PPUDATA                 ; E345
    PLA                         ; E348
    STA PPUDATA                 ; E349
    PLA                         ; E34C
    STA PPUDATA                 ; E34D
    PLA                         ; E350
    STA PPUDATA                 ; E351
    PLA                         ; E354
    STA PPUDATA                 ; E355
    PLA                         ; E358
    STA PPUDATA                 ; E359
    PLA                         ; E35C
    STA PPUDATA                 ; E35D
    PLA                         ; E360
    STA PPUDATA                 ; E361
    PLA                         ; E364
    STA PPUDATA                 ; E365
    PLA                         ; E368
    STA PPUDATA                 ; E369
    PLA                         ; E36C
    STA PPUDATA                 ; E36D
    PLA                         ; E370
    STA PPUDATA                 ; E371
    PLA                         ; E374
    STA PPUDATA                 ; E375
    PLA                         ; E378
    STA PPUDATA                 ; E379
    PLA                         ; E37C
    STA PPUDATA                 ; E37D
    PLA                         ; E380
    STA PPUDATA                 ; E381
    PLA                         ; E384
    STA PPUDATA                 ; E385
    PLA                         ; E388
    STA PPUDATA                 ; E389
    PLA                         ; E38C
    STA PPUDATA                 ; E38D
    PLA                         ; E390
    STA PPUDATA                 ; E391
    PLA                         ; E394
    STA PPUDATA                 ; E395
    PLA                         ; E398
    STA PPUDATA                 ; E399
    PLA                         ; E39C
    STA PPUDATA                 ; E39D
    PLA                         ; E3A0
    STA PPUDATA                 ; E3A1
    PLA                         ; E3A4
    STA PPUDATA                 ; E3A5
    PLA                         ; E3A8
    STA PPUDATA                 ; E3A9
    PLA                         ; E3AC
    STA PPUDATA                 ; E3AD
    PLA                         ; E3B0
    STA PPUDATA                 ; E3B1
    PLA                         ; E3B4
    STA PPUDATA                 ; E3B5
    PLA                         ; E3B8
    STA PPUDATA                 ; E3B9
    PLA                         ; E3BC
    STA PPUDATA                 ; E3BD
    PLA                         ; E3C0
    STA PPUDATA                 ; E3C1
    PLA                         ; E3C4
    STA PPUDATA                 ; E3C5
    PLA                         ; E3C8
    STA PPUDATA                 ; E3C9
    PLA                         ; E3CC
    STA PPUDATA                 ; E3CD
    PLA                         ; E3D0
    STA PPUDATA                 ; E3D1
    PLA                         ; E3D4
    STA PPUDATA                 ; E3D5
    PLA                         ; E3D8
    STA PPUDATA                 ; E3D9
    PLA                         ; E3DC
    STA PPUDATA                 ; E3DD
    PLA                         ; E3E0
    STA PPUDATA                 ; E3E1
    PLA                         ; E3E4
    STA PPUDATA                 ; E3E5
    LDX NmiSavedSP              ; E3E8
    TXS                         ; E3EA
    RTS                         ; E3EB
QueueScreenBlock:
    TYA                         ; E3EC
    PHA                         ; E3ED
    TXA                         ; E3EE
    PHA                         ; E3EF
    LDA Addr8000Bank            ; E3F0
    PHA                         ; E3F2
    LDA $05                     ; E3F3
    LSR A                       ; E3F5
    LSR A                       ; E3F6
    CLC                         ; E3F7
    ADC StageFirstScreen        ; E3F8
    LSR A                       ; E3FA
    LSR A                       ; E3FB
    LSR A                       ; E3FC
    CLC                         ; E3FD
    ADC #$3B                    ; E3FE
    STA Addr8000Bank            ; E400
    JSR MapRom8000              ; E402
    LDA $05                     ; E405
    AND #$03                    ; E407
    STA $01                     ; E409
    LDA $05                     ; E40B
    LSR A                       ; E40D
    LSR A                       ; E40E
    CLC                         ; E40F
    ADC StageFirstScreen        ; E410
    AND #$07                    ; E412
    ASL A                       ; E414
    ASL A                       ; E415
    CLC                         ; E416
    ADC $01                     ; E417
    CLC                         ; E419
    ADC #$80                    ; E41A
    STA $05                     ; E41C
    LDA $03                     ; E41E
    CLC                         ; E420
    AND #$0F                    ; E421
    ADC #$20                    ; E423
    STA $03                     ; E425
    LDX #$00                    ; E427
LE429:
    LDY #$00                    ; E429
    TXA                         ; E42B
    PHA                         ; E42C
    LDX VramQueueWrite          ; E42D
    LDA $03                     ; E42F
    STA VramQueueBytes,X        ; E431
    INX                         ; E434
    LDA $02                     ; E435
    STA VramQueueBytes,X        ; E437
    INX                         ; E43A
    LDA $06                     ; E43B
    SEC                         ; E43D
    SBC #$01                    ; E43E
    ORA #$40                    ; E440
    STA VramQueueBytes,X        ; E442
    INX                         ; E445
LE446:
    LDA ($04),Y                 ; E446
    STA VramQueueBytes,X        ; E448
    INX                         ; E44B
    INY                         ; E44C
    CPY $06                     ; E44D
    BNE LE446                   ; E44F
    STX VramQueueWrite          ; E451
    PLA                         ; E453
    TAX                         ; E454
    LDA $04                     ; E455
    CLC                         ; E457
    ADC #$20                    ; E458
    STA $04                     ; E45A
    LDA $05                     ; E45C
    ADC #$00                    ; E45E
    STA $05                     ; E460
    LDA $02                     ; E462
    CLC                         ; E464
    ADC #$20                    ; E465
    STA $02                     ; E467
    LDA $03                     ; E469
    ADC #$00                    ; E46B
    STA $03                     ; E46D
    INX                         ; E46F
    CPX $07                     ; E470
    BNE LE429                   ; E472
    PLA                         ; E474
    STA Addr8000Bank            ; E475
    JSR MapRom8000              ; E477
    PLA                         ; E47A
    TAX                         ; E47B
    PLA                         ; E47C
    TAY                         ; E47D
    RTS                         ; E47E
QueueScreenBlock_2:
; data region $07E47F-$07E610 (code): bank 03F $E47F: QueueScreenBlock_2, a stage-screen loader (the loops go back with JMP $E49C at $E5E0 and JMP $E49A at $E603; it reads the masks at $E611-$E634); nothing in the boot menu calls it
    TYA                         ; E47F
    PHA                         ; E480
    TXA                         ; E481
    PHA                         ; E482
    LDA Addr8000Bank            ; E483
    PHA                         ; E485
    LDA $05                     ; E486
    LSR A                       ; E488
    LSR A                       ; E489
    CLC                         ; E48A
    ADC StageFirstScreen        ; E48B
    LSR A                       ; E48D
    LSR A                       ; E48E
    LSR A                       ; E48F
    CLC                         ; E490
    ADC #$3B                    ; E491
    STA Addr8000Bank            ; E493
    JSR MapRom8000              ; E495
    LDX #$00                    ; E498
CopyScreenAttributeRow:
    LDY #$00                    ; E49A
CopyScreenAttribute:
    TYA                         ; E49C
    PHA                         ; E49D
    STA ScreenOffset            ; E49E
    CLC                         ; E4A0
    ADC $04                     ; E4A1
    STA $00                     ; E4A3
    LDA $05                     ; E4A5
    ADC #$00                    ; E4A7
    AND #$03                    ; E4A9
    STA $01                     ; E4AB
    LSR $01                     ; E4AD
    ROR $00                     ; E4AF
    LSR $01                     ; E4B1
    ROR $00                     ; E4B3
    LSR $01                     ; E4B5
    ROR $00                     ; E4B7
    LSR $01                     ; E4B9
    ROR $00                     ; E4BB
    LSR $01                     ; E4BD
    ROR $00                     ; E4BF
    LSR $01                     ; E4C1
    ROR $00                     ; E4C3
    LSR $01                     ; E4C5
    ROR $00                     ; E4C7
    ASL $00                     ; E4C9
    ASL $00                     ; E4CB
    ASL $00                     ; E4CD
    LDA $04                     ; E4CF
    CLC                         ; E4D1
    ADC ScreenOffset            ; E4D2
    AND #$1F                    ; E4D4
    LSR A                       ; E4D6
    LSR A                       ; E4D7
    CLC                         ; E4D8
    ADC $00                     ; E4D9
    CLC                         ; E4DB
    ADC #$C0                    ; E4DC
    STA $00                     ; E4DE
    LDA #$03                    ; E4E0
    STA $01                     ; E4E2
    LDA $05                     ; E4E4
    LSR A                       ; E4E6
    LSR A                       ; E4E7
    CLC                         ; E4E8
    ADC StageFirstScreen        ; E4E9
    AND #$07                    ; E4EB
    ASL A                       ; E4ED
    ASL A                       ; E4EE
    CLC                         ; E4EF
    ADC $01                     ; E4F0
    CLC                         ; E4F2
    ADC #$80                    ; E4F3
    STA $01                     ; E4F5
    LDY #$00                    ; E4F7
    LDA ($00),Y                 ; E4F9
    STA $0E                     ; E4FB
    LDA $04                     ; E4FD
    CLC                         ; E4FF
    ADC ScreenOffset            ; E500
    AND #$40                    ; E502
    LSR A                       ; E504
    LSR A                       ; E505
    LSR A                       ; E506
    LSR A                       ; E507
    LSR A                       ; E508
    STA $0F                     ; E509
    LDA $04                     ; E50B
    CLC                         ; E50D
    ADC ScreenOffset            ; E50E
    AND #$02                    ; E510
    LSR A                       ; E512
    CLC                         ; E513
    ADC $0F                     ; E514
    TAY                         ; E516
    LDA $0E                     ; E517
    AND LE611,Y                 ; E519
CopyScreenAttributeShift:
    CPY #$00                    ; E51C
    BEQ LE526                   ; E51E
    LSR A                       ; E520
    LSR A                       ; E521
    DEY                         ; E522
    JMP CopyScreenAttributeShift; E523
LE526:
    STA $0F                     ; E526
    PLA                         ; E528
    TAY                         ; E529
    CLC                         ; E52A
    ADC $02                     ; E52B
    STA $00                     ; E52D
    LDA $03                     ; E52F
    ADC #$00                    ; E531
    AND #$03                    ; E533
    STA $01                     ; E535
    TXA                         ; E537
    PHA                         ; E538
    TYA                         ; E539
    PHA                         ; E53A
    LSR $01                     ; E53B
    ROR $00                     ; E53D
    LSR $01                     ; E53F
    ROR $00                     ; E541
    LSR $01                     ; E543
    ROR $00                     ; E545
    LSR $01                     ; E547
    ROR $00                     ; E549
    LSR $01                     ; E54B
    ROR $00                     ; E54D
    LSR $01                     ; E54F
    ROR $00                     ; E551
    LSR $01                     ; E553
    ROR $00                     ; E555
    ASL $00                     ; E557
    ASL $00                     ; E559
    ASL $00                     ; E55B
    LDA $02                     ; E55D
    CLC                         ; E55F
    ADC ScreenOffset            ; E560
    AND #$1F                    ; E562
    LSR A                       ; E564
    LSR A                       ; E565
    CLC                         ; E566
    ADC $00                     ; E567
    STA $00                     ; E569
    LDA $03                     ; E56B
    AND #$04                    ; E56D
    ASL A                       ; E56F
    ASL A                       ; E570
    ASL A                       ; E571
    ASL A                       ; E572
    CLC                         ; E573
    ADC $00                     ; E574
    TAX                         ; E576
    LDA $03                     ; E577
    AND #$FC                    ; E579
    CLC                         ; E57B
    ADC #$03                    ; E57C
    CLC                         ; E57E
    ADC #$20                    ; E57F
    STA $01                     ; E581
    LDA $00                     ; E583
    CLC                         ; E585
    ADC #$C0                    ; E586
    STA $00                     ; E588
    LDA $02                     ; E58A
    CLC                         ; E58C
    ADC ScreenOffset            ; E58D
    AND #$40                    ; E58F
    LSR A                       ; E591
    LSR A                       ; E592
    LSR A                       ; E593
    LSR A                       ; E594
    LSR A                       ; E595
    STA $0E                     ; E596
    LDA $02                     ; E598
    CLC                         ; E59A
    ADC ScreenOffset            ; E59B
    AND #$02                    ; E59D
    LSR A                       ; E59F
    CLC                         ; E5A0
    ADC $0E                     ; E5A1
    ASL A                       ; E5A3
    ASL A                       ; E5A4
    CLC                         ; E5A5
    ADC $0F                     ; E5A6
    TAY                         ; E5A8
    LDA AttrTableCopy,X         ; E5A9
    AND LE625,Y                 ; E5AC
    ORA LE615,Y                 ; E5AF
    STA AttrTableCopy,X         ; E5B2
    LDA AttrTableCopy,X         ; E5B5
    STA $0E                     ; E5B8
    LDX VramQueueWrite          ; E5BA
    LDA $01                     ; E5BC
    STA VramQueueBytes,X        ; E5BE
    INX                         ; E5C1
    LDA $00                     ; E5C2
    STA VramQueueBytes,X        ; E5C4
    INX                         ; E5C7
    LDA #$40                    ; E5C8
    STA VramQueueBytes,X        ; E5CA
    INX                         ; E5CD
    LDA $0E                     ; E5CE
    STA VramQueueBytes,X        ; E5D0
    INX                         ; E5D3
    STX VramQueueWrite          ; E5D4
    PLA                         ; E5D6
    TAY                         ; E5D7
    PLA                         ; E5D8
    TAX                         ; E5D9
    INY                         ; E5DA
    INY                         ; E5DB
    CPY $06                     ; E5DC
    BEQ LE5E3                   ; E5DE
    JMP CopyScreenAttribute     ; E5E0
LE5E3:
    LDA $04                     ; E5E3
    CLC                         ; E5E5
    ADC #$40                    ; E5E6
    STA $04                     ; E5E8
    LDA $05                     ; E5EA
    ADC #$00                    ; E5EC
    STA $05                     ; E5EE
    LDA $02                     ; E5F0
    CLC                         ; E5F2
    ADC #$40                    ; E5F3
    STA $02                     ; E5F5
    LDA $03                     ; E5F7
    ADC #$00                    ; E5F9
    STA $03                     ; E5FB
    INX                         ; E5FD
    INX                         ; E5FE
    CPX $07                     ; E5FF
    BEQ LE606                   ; E601
    JMP CopyScreenAttributeRow  ; E603
LE606:
    PLA                         ; E606
    STA Addr8000Bank            ; E607
    JSR MapRom8000              ; E609
    PLA                         ; E60C
    TAX                         ; E60D
    PLA                         ; E60E
    TAY                         ; E60F
    RTS                         ; E610
LE611:
; data region $07E611-$07E614 (table): attribute quadrant mask table, 4 entries, read by AND $E611,Y at $E519 with Y = quadrant 0-3 (bits $40 and $02 of the position)
    .byte $03,$0C,$30,$C0
LE615:
; data region $07E615-$07E624 (table): attribute ORA mask table, 16 entries, read by ORA $E615,Y at $E5AF with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LE625:
; data region $07E625-$07E634 (table): attribute AND mask table, 16 entries, read by AND $E625,Y at $E5AC with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $07E635-$07E63A (unused): code: start of a second stage loader at $E635 (STA $52, stage record into $4A-$57; RTS at $E74C), the same code as Get It Right $ECBA; its only caller is the JSR $E635 at $E794 in the uncalled sequence player at $E74D (the menu loads its stages with LoadStageHoldPalette at $E031)
    .byte $85,$52,$A9,$00,$85,$55,$A5,$52,$0A,$A8,$B9,$01,$C0,$85,$04,$B9
    .byte $02,$C0,$85,$05,$90,$0A,$B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
    .byte $A0,$00,$B1,$04,$85,$4A,$C8,$B1,$04,$85,$4B,$C8,$B1,$04,$85,$57
    .byte $C8,$B1,$04,$85,$56,$C8,$B1,$04,$85,$4C,$C8,$B1,$04,$85,$4D,$C8
    .byte $B1,$04,$85,$53,$C8,$B1,$04,$85,$54,$C8,$B1,$04,$85,$4E,$C8,$B1
    .byte $04,$85,$4F,$C8,$B1,$04,$85,$50,$C8,$B1,$04,$85,$51,$A5,$24,$29
    .byte $6D,$09,$04,$05,$4B,$85,$24,$A5,$24,$29,$10,$F0,$16,$A5,$48,$18
    .byte $69,$00,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00,$0A,$18,$65
    .byte $4D,$85,$4D,$A5,$24,$29,$10,$D0,$1C,$A5,$48,$18,$69,$00,$0A,$0A
    .byte $0A,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A
    .byte $18,$65,$4D,$85,$4D,$A5,$4C,$85,$41,$A5,$4D,$85,$42
; data region $07E6E2-$07E6E9 (unused): code: LDA $25 / AND #$F7 / ORA $53 / STA $25 inside the second stage loader at $E635, whose only caller is the uncalled sequence player at $E74D
    .byte $A5,$25,$29,$F7,$05,$53,$85,$25,$A5,$50,$85,$04,$A5,$51,$85,$05
    .byte $A0,$00,$A2,$00,$B1,$04,$9D,$00,$04,$C8,$B1,$04,$9D,$80,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$20,$04,$C8,$B1,$04,$9D
    .byte $A0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$40,$04,$C8
    .byte $B1,$04,$9D,$C0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D
    .byte $60,$04,$C8,$B1,$04,$9D,$E0,$04,$C8,$E8,$E0,$10,$D0,$EF,$AD,$00
    .byte $04,$8D,$08,$04,$8D,$10,$04,$8D,$18,$04
; data region $07E74C-$07E74C (unused): code: the closing RTS of the second stage loader at $E635, whose only caller is the uncalled sequence player at $E74D
    .byte $60
; data region $07E74D-$07E7C2 (unused): code: a stage-sequence player: from the list at ($5C) it loads each stage ($D3C2) and waits ($5E & $0F frames or a button) at $E74D, then at $E784 steps through the list ($FF ends, $FE restarts, $FD keeps the picture, other values load that stage with JSR $E635), to RTS at $E7C2; the same code as Get It Right $EDD2; no JSR/JMP or pointer to $E74D in the code banks (one word hit in graphics bank 002)
    .byte $A9,$00,$85,$5F,$A9,$00,$85,$58,$A9,$00,$85,$59,$A4,$5F,$B1,$5C
    .byte $20,$C2,$D3,$20,$09,$D4,$E6,$5F,$A5,$5E,$29,$0F,$A8,$98,$48,$20
    .byte $45,$D4,$68,$A8,$88,$F0,$10,$98,$48,$20,$42,$D4,$68,$A8,$A5,$36
    .byte $29,$F0,$25,$5E,$F0,$E7,$60,$A4,$5F,$B1,$5C,$C9,$FF,$F0,$36,$C9
    .byte $FE,$F0,$2B,$C9,$FD,$F0,$03,$20,$35,$E6,$A5,$5E,$29,$0F,$A8,$98
    .byte $48,$20,$45,$D4,$68,$A8,$88,$F0,$10,$98,$48,$20,$42,$D4,$68,$A8
    .byte $A5,$36,$29,$F0,$25,$5E,$F0,$E7,$60,$E6,$5F,$4C,$84,$E7,$A9,$00
    .byte $85,$5F,$4C,$84,$E7,$60,$A5,$3E,$09,$10,$85,$3E,$A5,$18,$29,$7F
    .byte $8D,$00,$20,$A5,$19,$09,$1E,$85,$19,$20,$30,$D3,$20,$65,$CF,$20
    .byte $7B,$CF,$A5,$19,$8D,$01,$20,$A5,$1E,$8D,$06,$41,$A5
; data region $07E7EA-$07E7EA (unused): code: the operand ($60, MapNumber) of LDA $60 at $E7E9 inside the map loader at $E7C3 (the same code as Get It Right's LoadMapHoldPalette $EE48), called only from $D3F2 in the uncalled routine at $D3D5
    .byte $60,$0A,$A8,$B9,$39,$C2,$85,$04,$B9,$3A,$C2,$85,$05,$90,$0A,$B9
    .byte $39,$C3,$85,$04,$B9,$3A,$C3,$85,$05,$A0,$00,$B1,$04,$85
; data region $07E808-$07E81E (unused): code: the map record reads ($85, $86, header pointer into $00/$01, LDA $85 / STA $30 / JSR MapRom8000) inside the map loader at $E7C3, called only from the uncalled routine at $D3D5
    .byte $85,$C8,$B1,$04,$85,$86,$C8,$B1,$04,$85,$00,$C8,$B1,$04,$85,$01
    .byte $A5,$85,$85,$30,$20,$28,$D0,$A0,$00,$B1,$00,$85,$72,$C8,$B1,$00
    .byte $85,$73,$C8,$B1,$00,$85,$74,$C8,$B1,$00,$85,$75,$C8,$B1,$00,$85
    .byte $94,$C8,$B1,$00,$85,$95,$C8,$B1,$00,$85,$87,$C8,$B1,$00,$85,$88
    .byte $C8,$B1,$00,$85,$89,$C8,$B1,$00,$85,$8A,$C8,$B1,$00,$85,$76,$C8
    .byte $B1,$00,$85,$77,$C8,$B1,$00,$85,$78,$C8,$B1,$00,$85,$79,$C8,$B1
    .byte $00,$85,$7A,$C8,$B1,$00,$85,$7B,$C8,$B1,$00,$85,$7E,$C8,$B1,$00
    .byte $85,$7F,$C8,$B1,$00,$85,$7C,$C8,$B1,$00,$85,$7D,$C8,$B1,$00,$85
    .byte $80,$C8,$B1,$00,$85,$81,$A9,$00,$85,$1B,$85,$1A,$85,$6A,$85,$6B
    .byte $A9,$00,$85,$96,$85,$97,$85,$8B,$A5,$24,$29,$6D,$09,$04,$05,$86
    .byte $85,$24,$8D,$10,$20,$A5,$24,$29,$10,$F0,$16,$A5,$48,$18,$69
; data region $07E8B7-$07E903 (unused): code: the camera/attribute set-up (adds ($47/$48 + 2) * 2 or * 32 to $87/$88, JSR $D034, LDA $25 / AND #$F7 / ORA $89 / STA $25 / STA $2018, JSR $E9F0) inside the map loader at $E7C3, called only from the uncalled routine at $D3D5
    .byte $02,$0A,$18,$65,$87,$85,$87,$A5,$48,$18,$69,$02,$0A,$18,$65,$88
    .byte $85,$88,$A5,$24,$29,$10,$D0,$1C,$A5,$48,$18,$69,$02,$0A,$0A,$0A
    .byte $0A,$18,$65,$87,$85,$87,$A5,$48,$18,$69,$02,$0A,$0A,$0A,$0A,$18
    .byte $65,$88,$85,$88,$A5,$87,$85,$41,$A5,$88,$85,$42,$20,$34,$D0,$A5
    .byte $25,$29,$F7,$05,$89,$85,$25,$8D,$18,$20,$20,$F0,$E9,$A5,$7A,$85
    .byte $04,$A5,$7B,$85,$05,$A0,$00,$A2,$00,$B1,$04,$9D,$00,$04,$C8,$B1
    .byte $04,$9D,$80,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$20
    .byte $04,$C8,$B1,$04,$9D,$A0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1
    .byte $04,$9D,$40,$04,$C8,$B1,$04,$9D,$C0,$04,$C8,$E8,$E0,$10,$D0,$EF
    .byte $A2,$00,$B1,$04,$9D,$60,$04,$C8,$B1,$04,$9D,$E0,$04,$C8,$E8,$E0
    .byte $10,$D0,$EF,$AD,$00,$04,$8D,$08,$04,$8D,$10,$04,$8D,$18,$04,$20
    .byte $65,$CF,$A5,$1A,$8D,$05,$20,$A5,$1B,$8D,$05,$20,$A5,$24,$8D,$10
    .byte $20,$A5,$18,$8D,$00,$20,$A5,$19,$8D,$01,$20
; data region $07E982-$07E988 (unused): code: LDA $98 / STA $30 / JSR MapRom8000 (map bank to $8000) inside the map loader at $E7C3, called only from the uncalled routine at $D3D5
    .byte $A5,$98,$85,$30,$20,$28,$D0,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5
    .byte $66,$85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $07E9A2-$07E9A3 (unused): code: the operand of JSR GetMapScreenInfo ($EFFF) at $E9A1 inside the map loader at $E7C3, called only from the uncalled routine at $D3D5
    .byte $FF,$EF,$85,$84,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A5,$6A,$85
    .byte $6C,$A9,$1E
LE9B5:
    PHA                         ; E9B5
    LDA CamScreenCol            ; E9B6
    STA MapScreenCol            ; E9B8
    LDA CamMetaCol              ; E9BA
    STA MapMetaCol              ; E9BC
    LDA CamTileCol              ; E9BE
    STA MapTileCol              ; E9C0
    JSR BuildMapRowFull         ; E9C2
    JSR WaitVBlankStart         ; E9C5
    JSR UploadMapRow            ; E9C8
    INC MapTileRow              ; E9CB
    LDA MapTileRow              ; E9CD
    CMP #$1E                    ; E9CF
    BNE LE9D5                   ; E9D1
    LDA #$00                    ; E9D3
LE9D5:
    STA MapTileRow              ; E9D5
    AND #$01                    ; E9D7
    BNE LE9E9                   ; E9D9
    INC MapMetaRow              ; E9DB
    LDA MapMetaRow              ; E9DD
    CMP #$10                    ; E9DF
    BCC LE9E9                   ; E9E1
    LDA #$00                    ; E9E3
    STA MapMetaRow              ; E9E5
    INC MapScreenRow            ; E9E7
LE9E9:
    PLA                         ; E9E9
    SEC                         ; E9EA
    SBC #$01                    ; E9EB
    BNE LE9B5                   ; E9ED
    RTS                         ; E9EF
    LDA CamScreenCol            ; E9F0
    STA MapScreenCol            ; E9F2
    LDA CamMetaCol              ; E9F4
    STA MapMetaCol              ; E9F6
    LDA CamTileCol              ; E9F8
    STA MapTileCol              ; E9FA
    LDA #$20                    ; E9FC
LE9FE:
    PHA                         ; E9FE
    LDA CamScreenRow            ; E9FF
    STA MapScreenRow            ; EA01
    LDA CamMetaRow              ; EA03
    STA MapMetaRow              ; EA05
    LDA CamTileRow              ; EA07
    STA MapTileRow              ; EA09
    JSR BuildMapColumnFull      ; EA0B
    JSR WaitVBlankStart         ; EA0E
    JSR UploadMapColumn         ; EA11
    INC MapTileCol              ; EA14
    LDA MapTileCol              ; EA16
    AND #$3F                    ; EA18
    STA MapTileCol              ; EA1A
    AND #$01                    ; EA1C
    BNE LEA2E                   ; EA1E
    INC MapMetaCol              ; EA20
    LDA MapMetaCol              ; EA22
    CMP #$10                    ; EA24
    BCC LEA2E                   ; EA26
    LDA #$00                    ; EA28
    STA MapMetaCol              ; EA2A
    INC MapScreenCol            ; EA2C
LEA2E:
    PLA                         ; EA2E
    SEC                         ; EA2F
    SBC #$01                    ; EA30
    BNE LE9FE                   ; EA32
    RTS                         ; EA34
BuildMapRowFull:
    JSR MapRowOffset            ; EA35
    LDA #$20                    ; EA38
    STA JumpTablePtr            ; EA3A
LEA3C:
    JSR MapScreenIndex          ; EA3C
    JSR MapMetatileOffset       ; EA3F
    JSR GetMapMetatile          ; EA42
    LDA MapTileCol              ; EA45
    AND #$1F                    ; EA47
    TAX                         ; EA49
    LDA ($04),Y                 ; EA4A
    STA StackPageBuffer,X       ; EA4C
    JSR SetMetatileAttribute    ; EA4F
    INC MapTileCol              ; EA52
    LDA MapTileCol              ; EA54
    AND #$1F                    ; EA56
    STA MapTileCol              ; EA58
    AND #$01                    ; EA5A
    BNE LEA6C                   ; EA5C
    INC MapMetaCol              ; EA5E
    LDA MapMetaCol              ; EA60
    CMP #$10                    ; EA62
    BCC LEA6C                   ; EA64
    LDA #$00                    ; EA66
    STA MapMetaCol              ; EA68
    INC MapScreenCol            ; EA6A
LEA6C:
    DEC JumpTablePtr            ; EA6C
    BNE LEA3C                   ; EA6E
    LDA MapScrollRequest        ; EA70
    ORA #$10                    ; EA72
    STA MapScrollRequest        ; EA74
    LDA MapTileRow              ; EA76
    STA MapRowPpuAddr           ; EA78
    LDA #$00                    ; EA7A
    STA MapRowPpuAddr+1         ; EA7C
    ASL MapRowPpuAddr           ; EA7E
    ROL MapRowPpuAddr+1         ; EA80
    ASL MapRowPpuAddr           ; EA82
    ROL MapRowPpuAddr+1         ; EA84
    ASL MapRowPpuAddr           ; EA86
    ROL MapRowPpuAddr+1         ; EA88
    ASL MapRowPpuAddr           ; EA8A
    ROL MapRowPpuAddr+1         ; EA8C
    ASL MapRowPpuAddr           ; EA8E
    ROL MapRowPpuAddr+1         ; EA90
    LDA MapRowPpuAddr+1         ; EA92
    CLC                         ; EA94
    ADC #$20                    ; EA95
    STA MapRowPpuAddr+1         ; EA97
    LDA #$23                    ; EA99
    STA $01                     ; EA9B
    LDA MapTileRow              ; EA9D
    AND #$1C                    ; EA9F
    ASL A                       ; EAA1
    CLC                         ; EAA2
    ADC #$C0                    ; EAA3
    STA $00                     ; EAA5
    LDA #$08                    ; EAA7
    STA $0F                     ; EAA9
    LDA $00                     ; EAAB
    AND #$3F                    ; EAAD
    TAY                         ; EAAF
    LDA $01                     ; EAB0
    STA MapAttrRowPpuAddr+1     ; EAB2
    LDA $00                     ; EAB4
    STA MapAttrRowPpuAddr       ; EAB6
    LDX #$00                    ; EAB8
LEABA:
    LDA AttrTableCopy,Y         ; EABA
    STA AttrStrip,X             ; EABD
    INX                         ; EAC0
    TYA                         ; EAC1
    CLC                         ; EAC2
    ADC #$01                    ; EAC3
    TAY                         ; EAC5
    DEC $0F                     ; EAC6
    BNE LEABA                   ; EAC8
    RTS                         ; EACA
BuildMapColumnFull:
    JSR MapRowOffset            ; EACB
    LDA #$1E                    ; EACE
    STA JumpTablePtr            ; EAD0
LEAD2:
    JSR MapScreenIndex          ; EAD2
    JSR MapMetatileOffset       ; EAD5
    JSR GetMapMetatile          ; EAD8
    LDA MapTileRow              ; EADB
    AND #$1F                    ; EADD
    TAX                         ; EADF
    LDA ($04),Y                 ; EAE0
    STA StackPageBuffer+32,X    ; EAE2
    INY                         ; EAE5
    JSR SetMetatileAttribute_2  ; EAE6
    INC MapTileRow              ; EAE9
    LDA MapTileRow              ; EAEB
    CMP #$1E                    ; EAED
    BNE LEAF3                   ; EAEF
    LDA #$00                    ; EAF1
LEAF3:
    STA MapTileRow              ; EAF3
    AND #$01                    ; EAF5
    BNE LEB07                   ; EAF7
    INC MapMetaRow              ; EAF9
    LDA MapMetaRow              ; EAFB
    CMP #$10                    ; EAFD
    BCC LEB07                   ; EAFF
    LDA #$00                    ; EB01
    STA MapMetaRow              ; EB03
    INC MapScreenRow            ; EB05
LEB07:
    DEC JumpTablePtr            ; EB07
    BNE LEAD2                   ; EB09
    LDA MapScrollRequest        ; EB0B
    ORA #$20                    ; EB0D
    STA MapScrollRequest        ; EB0F
    LDA MapTileCol              ; EB11
    STA MapColPpuAddr           ; EB13
    LDA #$20                    ; EB15
    STA MapColPpuAddr+1         ; EB17
    LDA #$23                    ; EB19
    STA $01                     ; EB1B
    LDA MapTileCol              ; EB1D
    LSR A                       ; EB1F
    LSR A                       ; EB20
    CLC                         ; EB21
    ADC #$C0                    ; EB22
    STA $00                     ; EB24
    LDA #$08                    ; EB26
    STA $0F                     ; EB28
    LDA MapTileCol              ; EB2A
    LSR A                       ; EB2C
    LSR A                       ; EB2D
    TAY                         ; EB2E
    LDX #$08                    ; EB2F
LEB31:
    LDA $01                     ; EB31
    STA AttrStrip,X             ; EB33
    INX                         ; EB36
    LDA $00                     ; EB37
    STA AttrStrip,X             ; EB39
    INX                         ; EB3C
    LDA AttrTableCopy,Y         ; EB3D
    STA AttrStrip,X             ; EB40
    INX                         ; EB43
    LDA $00                     ; EB44
    CLC                         ; EB46
    ADC #$08                    ; EB47
    STA $00                     ; EB49
    TYA                         ; EB4B
    CLC                         ; EB4C
    ADC #$08                    ; EB4D
    TAY                         ; EB4F
    DEC $0F                     ; EB50
    BNE LEB31                   ; EB52
    RTS                         ; EB54
MapRowOffset:
    LDA MapScreenRow            ; EB55
    STA $00                     ; EB57
    LDA MapWidth                ; EB59
    ASL A                       ; EB5B
    STA $01                     ; EB5C
    JSR Multiply8x8             ; EB5E
    LDA MapScreenRow            ; EB61
    STA $03                     ; EB63
    RTS                         ; EB65
MapScreenIndex:
    LDA $02                     ; EB66
    STA ScreenOffset            ; EB68
    LDA MapScreenRow            ; EB6A
    CMP $03                     ; EB6C
    BEQ MapScreenIndexAddX      ; EB6E
    BCC LEB80                   ; EB70
    LDA ScreenOffset            ; EB72
    CLC                         ; EB74
    ADC MapWidth                ; EB75
    CLC                         ; EB77
    ADC MapWidth                ; EB78
    STA ScreenOffset            ; EB7A
    JSR MapScreenIndexAddX      ; EB7C
    RTS                         ; EB7F
LEB80:
    LDA ScreenOffset            ; EB80
    SEC                         ; EB82
    SBC MapWidth                ; EB83
    SEC                         ; EB85
    SBC MapWidth                ; EB86
    STA ScreenOffset            ; EB88
    JSR MapScreenIndexAddX      ; EB8A
    RTS                         ; EB8D
MapScreenIndexAddX:
    LDA MapScreenCol            ; EB8E
    ASL A                       ; EB90
    CLC                         ; EB91
    ADC ScreenOffset            ; EB92
    STA ScreenOffset            ; EB94
    RTS                         ; EB96
MapMetatileOffset:
    LDA MapMetaRow              ; EB97
    ASL A                       ; EB99
    ASL A                       ; EB9A
    ASL A                       ; EB9B
    ASL A                       ; EB9C
    CLC                         ; EB9D
    ADC MapMetaCol              ; EB9E
    STA CurObjSlot              ; EBA0
    RTS                         ; EBA2
GetMapMetatile:
    LDA ScreenOffset            ; EBA3
    TAY                         ; EBA5
    LDA (MapScreenTable),Y      ; EBA6
    STA $04                     ; EBA8
    INY                         ; EBAA
    LDA (MapScreenTable),Y      ; EBAB
    STA $05                     ; EBAD
    LDY CurObjSlot              ; EBAF
    LDA ($04),Y                 ; EBB1
    STA $04                     ; EBB3
    STA $00                     ; EBB5
    LDA #$00                    ; EBB7
    STA $05                     ; EBB9
    STA $01                     ; EBBB
    ASL $04                     ; EBBD
    ROL $05                     ; EBBF
    ASL $04                     ; EBC1
    ROL $05                     ; EBC3
    LDA $04                     ; EBC5
    CLC                         ; EBC7
    ADC $00                     ; EBC8
    STA $04                     ; EBCA
    LDA $05                     ; EBCC
    ADC $01                     ; EBCE
    STA $05                     ; EBD0
    LDA $04                     ; EBD2
    CLC                         ; EBD4
    ADC MapMetatileTable        ; EBD5
    STA $04                     ; EBD7
    LDA $05                     ; EBD9
    ADC MapMetatileTable+1      ; EBDB
    STA $05                     ; EBDD
    LDA MapTileRow              ; EBDF
    AND #$01                    ; EBE1
    ASL A                       ; EBE3
    TAY                         ; EBE4
    LDA MapTileCol              ; EBE5
    AND #$01                    ; EBE7
    BEQ LEBEC                   ; EBE9
    INY                         ; EBEB
LEBEC:
    RTS                         ; EBEC
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScreenOffset            ; EBED
    TAY                         ; EBEF
    LDA (MapBlockScreenTable),Y ; EBF0
    STA $04                     ; EBF2
    INY                         ; EBF4
    LDA (MapBlockScreenTable),Y ; EBF5
    STA $05                     ; EBF7
    LDY CurObjSlot              ; EBF9
    LDA ($04),Y                 ; EBFB
    STA $04                     ; EBFD
    LDA #$00                    ; EBFF
    STA $05                     ; EC01
    ASL $04                     ; EC03
    ROL $05                     ; EC05
    ASL $04                     ; EC07
    ROL $05                     ; EC09
    LDA $04                     ; EC0B
    CLC                         ; EC0D
    ADC MapBlocks               ; EC0E
    STA $04                     ; EC10
    LDA $05                     ; EC12
    ADC MapBlocks+1             ; EC14
    STA $05                     ; EC16
    LDA MapTileRow              ; EC18
    AND #$01                    ; EC1A
    ASL A                       ; EC1C
    TAY                         ; EC1D
    LDA MapTileCol              ; EC1E
    AND #$01                    ; EC20
    BEQ LEC25                   ; EC22
    INY                         ; EC24
LEC25:
    LDA ($04),Y                 ; EC25
    PHA                         ; EC27
    INY                         ; EC28
    LDA ($04),Y                 ; EC29
    PHA                         ; EC2B
    LDA MapTileRow              ; EC2C
    STA $04                     ; EC2E
    LDA #$00                    ; EC30
    STA $05                     ; EC32
    ASL $04                     ; EC34
    ROL $05                     ; EC36
    ASL $04                     ; EC38
    ROL $05                     ; EC3A
    ASL $04                     ; EC3C
    ROL $05                     ; EC3E
    ASL $04                     ; EC40
    ROL $05                     ; EC42
    ASL $04                     ; EC44
    ROL $05                     ; EC46
    LDA $04                     ; EC48
    CLC                         ; EC4A
    ADC MapTileCol              ; EC4B
    STA $04                     ; EC4D
    LDA $05                     ; EC4F
    CLC                         ; EC51
    ADC #$7C                    ; EC52
    STA $05                     ; EC54
    PLA                         ; EC56
    LDY #$00                    ; EC57
    STA ($04),Y                 ; EC59
    PLA                         ; EC5B
    LDY #$01                    ; EC5C
    STA ($04),Y                 ; EC5E
    RTS                         ; EC60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScreenOffset            ; EC61
    TAY                         ; EC63
    LDA (MapBlockScreenTable),Y ; EC64
    STA $04                     ; EC66
    INY                         ; EC68
    LDA (MapBlockScreenTable),Y ; EC69
    STA $05                     ; EC6B
    LDY CurObjSlot              ; EC6D
    LDA ($04),Y                 ; EC6F
    STA $04                     ; EC71
    LDA #$00                    ; EC73
    STA $05                     ; EC75
    ASL $04                     ; EC77
    ROL $05                     ; EC79
    ASL $04                     ; EC7B
    ROL $05                     ; EC7D
    LDA $04                     ; EC7F
    CLC                         ; EC81
    ADC MapBlocks               ; EC82
    STA $04                     ; EC84
    LDA $05                     ; EC86
    ADC MapBlocks+1             ; EC88
    STA $05                     ; EC8A
    LDA MapTileRow              ; EC8C
    AND #$01                    ; EC8E
    ASL A                       ; EC90
    TAY                         ; EC91
    LDA MapTileCol              ; EC92
    AND #$01                    ; EC94
    BEQ LEC99                   ; EC96
    INY                         ; EC98
LEC99:
    LDA ($04),Y                 ; EC99
    PHA                         ; EC9B
    INY                         ; EC9C
    INY                         ; EC9D
    LDA ($04),Y                 ; EC9E
    PHA                         ; ECA0
    LDA MapTileRow              ; ECA1
    STA $04                     ; ECA3
    LDA #$00                    ; ECA5
    STA $05                     ; ECA7
    ASL $04                     ; ECA9
    ROL $05                     ; ECAB
    ASL $04                     ; ECAD
    ROL $05                     ; ECAF
    ASL $04                     ; ECB1
    ROL $05                     ; ECB3
    ASL $04                     ; ECB5
    ROL $05                     ; ECB7
    ASL $04                     ; ECB9
    ROL $05                     ; ECBB
    LDA $04                     ; ECBD
    CLC                         ; ECBF
    ADC MapTileCol              ; ECC0
    STA $04                     ; ECC2
    LDA $05                     ; ECC4
    CLC                         ; ECC6
    ADC #$7C                    ; ECC7
    STA $05                     ; ECC9
    PLA                         ; ECCB
    LDY #$00                    ; ECCC
    STA ($04),Y                 ; ECCE
    PLA                         ; ECD0
    LDY #$20                    ; ECD1
    STA ($04),Y                 ; ECD3
    RTS                         ; ECD5
; data region $07ECD6-$07ED3F (unused): code: UpdateMapScroll ($ECD6 to RTS at $ED3F: JSR $F0FE, $EF78, $F013 and the edge drawers $EE9B, $EEE5, $EF07, $EF56), the same code as Get It Right $F35B; called only from $D3FF in the never-run wrapper at $D3FC
    .byte $A5,$8B,$C9,$00,$F0,$63,$C9,$FF,$F0,$5F,$C9,$80,$D0,$5B,$A5,$98
    .byte $85,$30,$20,$28,$D0,$20,$FE,$F0,$20,$78,$EF,$20,$13,$F0,$20,$40
    .byte $ED,$20,$CC,$ED,$A5,$85,$85,$30,$20,$28,$D0,$20,$9B,$EE,$20,$E5
    .byte $EE,$20,$07,$EF,$20,$56,$EF,$A9,$00,$85,$01,$A5,$82,$10,$04,$A9
    .byte $FF,$85,$01,$A5,$90,$18,$65,$82,$85,$90,$A5,$91,$65,$01,$85,$91
    .byte $A9,$00,$85,$01,$A5,$83,$10,$04,$A9,$FF,$85,$01,$A5,$92,$18,$65
    .byte $83,$85,$92,$A5,$93,$65,$01,$85,$93,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; ED40
    AND #$01                    ; ED42
    BEQ LED60                   ; ED44
    LDA MapSpeedX               ; ED46
    CMP #$80                    ; ED48
    BCS LED60                   ; ED4A
    LDA ScrollX                 ; ED4C
    CLC                         ; ED4E
    ADC MapSpeedX               ; ED4F
    STA ScrollX                 ; ED51
    LSR A                       ; ED53
    LSR A                       ; ED54
    LSR A                       ; ED55
    CMP CamTileCol              ; ED56
    BEQ LED60                   ; ED58
    LDA MapScrollRequest        ; ED5A
    ORA #$01                    ; ED5C
    STA MapScrollRequest        ; ED5E
LED60:
    LDA MapScrollFlags          ; ED60
    AND #$02                    ; ED62
    BEQ LED80                   ; ED64
    LDA MapSpeedX               ; ED66
    CMP #$80                    ; ED68
    BCC LED80                   ; ED6A
    LDA ScrollX                 ; ED6C
    CLC                         ; ED6E
    ADC MapSpeedX               ; ED6F
    STA ScrollX                 ; ED71
    LSR A                       ; ED73
    LSR A                       ; ED74
    LSR A                       ; ED75
    CMP CamTileCol              ; ED76
    BEQ LED80                   ; ED78
    LDA MapScrollRequest        ; ED7A
    ORA #$02                    ; ED7C
    STA MapScrollRequest        ; ED7E
LED80:
    LDA MapScrollFlags          ; ED80
    AND #$04                    ; ED82
    BEQ LEDA6                   ; ED84
    LDA MapSpeedY               ; ED86
    CMP #$80                    ; ED88
    BCS LEDA6                   ; ED8A
    LDA ScrollY                 ; ED8C
    CLC                         ; ED8E
    ADC MapSpeedY               ; ED8F
    CMP #$F0                    ; ED91
    BCC LED97                   ; ED93
    LDA #$00                    ; ED95
LED97:
    STA ScrollY                 ; ED97
    LSR A                       ; ED99
    LSR A                       ; ED9A
    LSR A                       ; ED9B
    CMP CamTileRow              ; ED9C
    BEQ LEDA6                   ; ED9E
    LDA MapScrollRequest        ; EDA0
    ORA #$04                    ; EDA2
    STA MapScrollRequest        ; EDA4
LEDA6:
    LDA MapScrollFlags          ; EDA6
    AND #$08                    ; EDA8
    BEQ LEDCB                   ; EDAA
    LDA MapSpeedY               ; EDAC
    CMP #$80                    ; EDAE
    BCC LEDCB                   ; EDB0
    LDA ScrollY                 ; EDB2
    CLC                         ; EDB4
    ADC MapSpeedY               ; EDB5
    BCS LEDBC                   ; EDB7
    SEC                         ; EDB9
    SBC #$10                    ; EDBA
LEDBC:
    STA ScrollY                 ; EDBC
    LSR A                       ; EDBE
    LSR A                       ; EDBF
    LSR A                       ; EDC0
    CMP CamTileRow              ; EDC1
    BEQ LEDCB                   ; EDC3
    LDA MapScrollRequest        ; EDC5
    ORA #$08                    ; EDC7
    STA MapScrollRequest        ; EDC9
LEDCB:
    RTS                         ; EDCB
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; EDCC
    AND #$01                    ; EDCE
    BEQ LEDFC                   ; EDD0
    INC CamTileCol              ; EDD2
    LDA CamTileCol              ; EDD4
    AND #$1F                    ; EDD6
    STA CamTileCol              ; EDD8
    AND #$01                    ; EDDA
    BNE LEDFC                   ; EDDC
    INC CamMetaCol              ; EDDE
    LDA CamMetaCol              ; EDE0
    CMP #$10                    ; EDE2
    BCC LEDFC                   ; EDE4
    LDA #$00                    ; EDE6
    STA CamMetaCol              ; EDE8
    INC CamScreenCol            ; EDEA
    LDA ListCursor              ; EDEC
    AND #$40                    ; EDEE
    BEQ LEDFC                   ; EDF0
    LDA CamScreenCol            ; EDF2
    CMP MapWidth                ; EDF4
    BNE LEDFC                   ; EDF6
    LDA #$00                    ; EDF8
    STA CamScreenCol            ; EDFA
LEDFC:
    LDA MapScrollRequest        ; EDFC
    AND #$02                    ; EDFE
    BEQ LEE2F                   ; EE00
    DEC CamTileCol              ; EE02
    LDA CamTileCol              ; EE04
    AND #$1F                    ; EE06
    STA CamTileCol              ; EE08
    AND #$01                    ; EE0A
    BEQ LEE2F                   ; EE0C
    DEC CamMetaCol              ; EE0E
    LDA CamMetaCol              ; EE10
    CMP #$FF                    ; EE12
    BCC LEE2F                   ; EE14
    LDA #$0F                    ; EE16
    STA CamMetaCol              ; EE18
    DEC CamScreenCol            ; EE1A
    LDA ListCursor              ; EE1C
    AND #$40                    ; EE1E
    BEQ LEE2F                   ; EE20
    LDA CamScreenCol            ; EE22
    CMP #$FF                    ; EE24
    BNE LEE2F                   ; EE26
    LDA MapWidth                ; EE28
    SEC                         ; EE2A
    SBC #$01                    ; EE2B
    STA CamScreenCol            ; EE2D
LEE2F:
    LDA MapScrollRequest        ; EE2F
    AND #$04                    ; EE31
    BEQ LEE63                   ; EE33
    INC CamTileRow              ; EE35
    LDA CamTileRow              ; EE37
    CMP #$1E                    ; EE39
    BNE LEE3F                   ; EE3B
    LDA #$00                    ; EE3D
LEE3F:
    STA CamTileRow              ; EE3F
    AND #$01                    ; EE41
    BNE LEE63                   ; EE43
    INC CamMetaRow              ; EE45
    LDA CamMetaRow              ; EE47
    CMP #$10                    ; EE49
    BCC LEE63                   ; EE4B
    LDA #$00                    ; EE4D
    STA CamMetaRow              ; EE4F
    INC CamScreenRow            ; EE51
    LDA ListCursor              ; EE53
    AND #$80                    ; EE55
    BEQ LEE63                   ; EE57
    LDA CamScreenRow            ; EE59
    CMP MapHeight               ; EE5B
    BNE LEE63                   ; EE5D
    LDA #$00                    ; EE5F
    STA CamScreenRow            ; EE61
LEE63:
    LDA MapScrollRequest        ; EE63
    AND #$08                    ; EE65
    BEQ LEE9A                   ; EE67
    DEC CamTileRow              ; EE69
    LDA CamTileRow              ; EE6B
    CMP #$FF                    ; EE6D
    BNE LEE73                   ; EE6F
    LDA #$1D                    ; EE71
LEE73:
    STA CamTileRow              ; EE73
    AND #$01                    ; EE75
    BEQ LEE9A                   ; EE77
    DEC CamMetaRow              ; EE79
    LDA CamMetaRow              ; EE7B
    CMP #$FF                    ; EE7D
    BCC LEE9A                   ; EE7F
    LDA #$0F                    ; EE81
    STA CamMetaRow              ; EE83
    DEC CamScreenRow            ; EE85
    LDA ListCursor              ; EE87
    AND #$80                    ; EE89
    BEQ LEE9A                   ; EE8B
    LDA CamScreenRow            ; EE8D
    CMP #$FF                    ; EE8F
    BNE LEE9A                   ; EE91
    LDA MapHeight               ; EE93
    SEC                         ; EE95
    SBC #$01                    ; EE96
    STA CamScreenRow            ; EE98
LEE9A:
    RTS                         ; EE9A
; data region $07EE9B-$07EEE4 (unused): code: the map edge drawer at $EE9B (to RTS at $EEE4), called only from $ED01 in UpdateMapScroll ($ECD6), which never runs
    .byte $A5,$8B,$29,$01,$F0,$43,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$18,$69,$1F,$29
    .byte $1F,$85,$6D,$A5,$6D,$49,$01,$29,$01,$18,$65,$69,$18,$69,$0F,$C9
    .byte $10,$90,$11,$E6,$65,$48,$A5,$65,$C5,$73,$D0,$04,$A9,$00,$85,$65
    .byte $68,$38,$E9,$10,$85,$69,$20,$CB,$EA,$60
; data region $07EEE5-$07EEEA (unused): code: start of the map edge drawer at $EEE5 (RTS at $EF06), called only from $ED04 in UpdateMapScroll, which never runs
    .byte $A5,$8B,$29,$02,$F0,$1B,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $07EF04-$07EF06 (unused): code: the operand of the last JSR and the RTS of the edge drawer at $EEE5, called only from the never-run UpdateMapScroll
    .byte $CB,$EA,$60
; data region $07EF07-$07EF55 (unused): code: the map edge drawer at $EF07 (to RTS at $EF55), called only from $ED07 in UpdateMapScroll, which never runs
    .byte $A5,$8B,$29,$04,$F0,$48,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$18,$69,$1D,$C9,$1E,$90,$03,$38
    .byte $E9,$1E,$85,$6C,$A5,$6C,$49,$01,$29,$01,$18,$65,$68,$18,$69,$0E
    .byte $C9,$10,$90,$11,$E6,$64,$48,$A5,$64,$C5,$72,$D0,$04,$A9,$00,$85
    .byte $64,$68,$38,$E9,$10,$85,$68,$A5,$6B,$85,$6D,$20,$35,$EA,$60
; data region $07EF56-$07EF5B (unused): code: start of the map edge drawer at $EF56 (RTS at $EF77), called only from $ED0A in UpdateMapScroll, which never runs
    .byte $A5,$8B,$29,$08,$F0,$1B,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $07EF75-$07EF77 (unused): code: the operand of the last JSR and the RTS of the edge drawer at $EF56, called only from the never-run UpdateMapScroll
    .byte $35,$EA,$60
; data region $07EF78-$07EFFE (unused): code: LimitMapScrollX at $EF78 (to RTS at $EFFE; JSR CheckMapRightEdge $F15B and CheckMapBottomEdge $F197), called only from $ECEE in UpdateMapScroll, which never runs
    .byte $A5,$9B,$29,$40,$D0,$3D,$A5,$83,$C9,$80,$B0,$19,$A9,$10,$85,$0F
    .byte $20,$5B,$F1,$90,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$01,$D0
    .byte $04,$A9,$00,$85,$83,$A5,$83,$C9,$80,$90,$18,$A5,$63,$D0,$14,$A5
    .byte $67,$D0,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$02,$D0,$04,$A9
    .byte $00,$85,$83,$A5,$9B,$29,$80,$D0,$3D,$A5,$82,$C9,$80,$B0,$19,$A9
    .byte $0F,$85,$0F,$20,$97,$F1,$90,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84
    .byte $29,$04,$D0,$04,$A9,$00,$85,$82,$A5,$82,$C9,$80,$90,$18,$A5,$62
    .byte $D0,$14,$A5,$66,$D0,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84,$29,$08
    .byte $D0,$04,$A9,$00,$85,$82,$60
; data region $07EFFF-$07F012 (unused): code: GetMapScreenInfo at $EFFF (to RTS at $F012), called only from the map loader ($E9A1), LimitMapScrollX_2 ($F042, $F076, $F0B7, $F0EB) and UpdateScreenScrollFlags ($F132, $F151), none of which runs
    .byte $A5,$64,$85,$00,$A5,$73,$85,$01,$20,$48,$D3,$A5,$02,$18,$65,$65
    .byte $A8,$B1,$7E,$60
; data region $07F013-$07F0FD (unused): code: LimitMapScrollX_2 at $F013 (to RTS at $F0FD; JSR $F15B, $F197 and GetMapScreenInfo $EFFF), called only from $ECF1 in UpdateMapScroll, which never runs
    .byte $A5,$9B,$29,$40,$D0,$6F,$A5,$83,$C9,$80,$B0,$33,$A5,$6D,$29,$01
    .byte $F0,$2D,$A5,$1A,$18,$65,$83,$4A,$4A,$4A,$C5,$6D,$F0,$21,$A9,$11
    .byte $85,$0F,$20,$5B,$F1,$B0,$0F,$A5,$69,$C9,$0F,$90,$12,$E6,$65,$20
    .byte $FF,$EF,$29,$01,$D0,$09,$A9,$08,$38,$E5,$1A,$29,$07,$85,$83,$A5
    .byte $83,$C9,$80,$90,$30,$A5,$6D,$29,$01,$D0,$2A,$A5,$1A,$18,$65,$83
    .byte $4A,$4A,$4A,$C5,$6D,$F0,$1E,$A5,$65,$05,$69,$F0,$0D,$A5,$69,$D0
    .byte $14,$C6,$65,$20,$FF,$EF,$29,$02,$D0,$0B,$A5,$1A,$29,$07,$49,$FF
    .byte $18,$69,$01,$85,$83,$A5,$9B,$29,$80,$D0,$6F,$A5,$82,$C9,$80,$B0
    .byte $33,$A5,$6C,$29,$01,$F0,$2D,$A5,$1B,$18,$65,$82,$4A,$4A,$4A,$C5
    .byte $6C,$F0,$21,$A9,$10,$85,$0F,$20,$97,$F1,$B0,$0F,$A5,$68,$C9,$0E
    .byte $90,$12,$E6,$64,$20,$FF,$EF,$29,$04,$D0,$09,$A9,$08,$38,$E5,$1B
    .byte $29,$07,$85,$82,$A5,$82,$C9,$80,$90,$30,$A5,$6C,$29,$01,$D0,$2A
    .byte $A5,$1B,$18,$65,$82,$4A,$4A,$4A,$C5,$6C,$F0,$1E,$A5,$64,$05,$68
    .byte $F0,$0D,$A5,$68,$D0,$14,$C6,$64,$20,$FF,$EF,$29,$08,$D0,$0B,$A5
    .byte $1B,$29,$07,$49,$FF,$18,$69,$01,$85,$82,$60,$A5,$62,$85,$64,$A5
    .byte $63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5
    .byte $6B,$85,$6D
; data region $07F116-$07F15A (unused): code: most of UpdateScreenScrollFlags ($F0FE, to RTS at $F15A): its only caller is the JSR at $ECEB in UpdateMapScroll ($ECD6), which never runs
    .byte $A5,$84,$29,$80,$D0,$3E,$A5,$68,$D0,$1B,$A5,$6C,$29,$01,$D0,$15
    .byte $A5,$1B,$29,$07,$D0,$0F,$A5,$84,$29,$03,$85,$84,$20,$FF,$EF,$29
    .byte $0C,$05,$84,$85,$84,$A5,$69,$D0,$1B,$A5,$6D,$29,$01,$D0,$15,$A5
    .byte $1A,$29,$07,$D0,$0F,$A5,$84,$29,$0C,$85,$84,$20,$FF,$EF,$29,$03
    .byte $05,$84,$85,$84,$60
; data region $07F15B-$07F15C (unused): code: start of CheckMapRightEdge ($F15B, to RTS at $F196), called only from $EF88 and $F035 in the never-run LimitMapScrollX/LimitMapScrollX_2
    .byte $A5,$63,$85,$00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18,$65
; data region $07F177-$07F177 (unused): code: a byte of CheckMapRightEdge ($F15B-$F196), called only from never-run library code ($EF88, $F035)
    .byte $67,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $07F191-$07F196 (unused): code: the end of CheckMapRightEdge (to its RTS at $F196), called only from never-run library code ($EF88, $F035)
    .byte $94,$A5,$01,$E5,$95,$60
; data region $07F197-$07F198 (unused): code: start of CheckMapBottomEdge ($F197, to RTS at $F1D2), called only from never-run library code ($EFCB, $F0AA)
    .byte $A5,$62,$85,$00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18,$65
; data region $07F1B3-$07F1B3 (unused): code: a byte of CheckMapBottomEdge ($F197-$F1D2), called only from never-run library code ($EFCB, $F0AA)
    .byte $66,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $07F1CD-$07F1D1 (unused): code: the end of CheckMapBottomEdge (before its RTS at $F1D2), called only from never-run library code ($EFCB, $F0AA)
    .byte $74,$A5,$01,$E5,$75,$60
SetMetatileAttribute:
    LDA MapTileRow              ; F1D3
    AND #$1C                    ; F1D5
    ASL A                       ; F1D7
    ASL A                       ; F1D8
    ASL A                       ; F1D9
    ORA MapTileCol              ; F1DA
    LSR A                       ; F1DC
    LSR A                       ; F1DD
    TAX                         ; F1DE
    LDA MapTileCol              ; F1DF
    AND #$02                    ; F1E1
    LSR A                       ; F1E3
    LSR A                       ; F1E4
    PHP                         ; F1E5
    LDA MapTileRow              ; F1E6
    AND #$02                    ; F1E8
    LSR A                       ; F1EA
    PLP                         ; F1EB
    ROL A                       ; F1EC
    ASL A                       ; F1ED
    ASL A                       ; F1EE
    LDY #$04                    ; F1EF
    CLC                         ; F1F1
    ADC ($04),Y                 ; F1F2
    TAY                         ; F1F4
    LDA AttrTableCopy,X         ; F1F5
    AND LF241,Y                 ; F1F8
    ORA LF231,Y                 ; F1FB
    STA AttrTableCopy,X         ; F1FE
    RTS                         ; F201
SetMetatileAttribute_2:
    LDA MapTileRow              ; F202
    AND #$1C                    ; F204
    ASL A                       ; F206
    ASL A                       ; F207
    ASL A                       ; F208
    ORA MapTileCol              ; F209
    LSR A                       ; F20B
    LSR A                       ; F20C
    TAX                         ; F20D
    LDA MapTileCol              ; F20E
    AND #$02                    ; F210
    LSR A                       ; F212
    LSR A                       ; F213
    PHP                         ; F214
    LDA MapTileRow              ; F215
    AND #$02                    ; F217
    LSR A                       ; F219
    PLP                         ; F21A
    ROL A                       ; F21B
    ASL A                       ; F21C
    ASL A                       ; F21D
    LDY #$04                    ; F21E
    CLC                         ; F220
    ADC ($04),Y                 ; F221
    TAY                         ; F223
    LDA AttrTableCopy,X         ; F224
    AND LF241,Y                 ; F227
    ORA LF231,Y                 ; F22A
    STA AttrTableCopy,X         ; F22D
    RTS                         ; F230
LF231:
; data region $07F231-$07F240 (table): attribute ORA mask table, 16 entries, read by ORA $F231,Y at $F1FB with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF241:
; data region $07F241-$07F250 (table): attribute AND mask table, 16 entries, read by AND $F241,Y at $F1F8 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $07F251-$07F273 (unused): code: start of a map lookup routine at $F251 (map bank $98 at $8000, a screen from the screen table at ($7C), the metatile at $80/$81; RTS at $F2C0), the same code as Get It Right $F8D6; no JSR/JMP or pointer to $F251 in the module's banks
    .byte $A5,$30,$48,$A5,$98,$85,$30,$20,$28,$D0,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$48,$D3,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$7C,$85,$04
    .byte $C8,$B1,$7C,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65
; data region $07F29A-$07F2A0 (unused): code: part of the map lookup routine at $F251 (LDA $04 / ADC $80 / STA $04 / LDA $05 / ADC $81); no JSR/JMP or pointer to $F251
    .byte $80,$85,$04,$A5,$05,$65,$81,$85,$05,$A5,$12,$29,$08,$4A,$4A,$85
    .byte $0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68
    .byte $85,$30,$20
; data region $07F2BD-$07F2E3 (unused): code: end of the routine at $F251 (to RTS at $F2C0) and start of a second map lookup routine at $F2C1 (map bank $85, RTS at $F300), the same code as Get It Right $F946; no JSR/JMP or pointer to $F2C1 in the module's banks
    .byte $28,$D0,$98,$60,$A5,$30,$48,$A5,$85,$85,$30,$20,$28,$D0,$A5,$13
    .byte $85,$00,$A5,$73,$85,$01,$20,$48,$D3,$A5,$02,$18,$65,$15,$0A,$A8
    .byte $B1,$76,$85,$04,$C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5
    .byte $14,$4A,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20
; data region $07F2FD-$07F323 (unused): code: end of the routine at $F2C1 and start of a third map lookup routine at $F301 (RTS at $F37F), the same code as Get It Right $F986; no JSR/JMP or pointer to $F301 in the module's banks
    .byte $28,$D0,$98,$60,$A5,$30,$48,$A5,$85,$85,$30,$20,$28,$D0,$A5,$13
    .byte $85,$00,$A5,$73,$85,$01,$20,$48,$D3,$A5,$02,$18,$65,$15,$0A,$A8
    .byte $B1,$76,$85,$04,$C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5
    .byte $14,$4A,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$85,$0F,$A9
    .byte $00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$0F
    .byte $85,$04,$A5,$05,$69,$00,$85,$05,$A5,$04,$18,$65,$78,$85,$04,$A5
    .byte $05,$65,$79,$85,$05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29
    .byte $08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04
; data region $07F377-$07F3E1 (unused): code: end of the routine at $F301 and a routine at $F380 (to RTS at $F3E2) that turns the pixel position $12/$14 plus scroll minus camera into a nametable address in $12/$13, the same code as Get It Right $FA05; no JSR/JMP or pointer to $F380 in the code banks (one word hit in graphics bank 009)
    .byte $A8,$68,$85,$30,$20,$28,$D0,$98,$60,$A9,$00,$85,$0F,$A5,$12,$18
    .byte $65,$1B,$38,$E5,$90,$4A,$4A,$4A,$85,$12,$A5,$14,$18,$65,$1A,$38
    .byte $E5,$92,$4A,$4A,$4A,$85,$14,$A9,$00,$85,$13,$06,$12,$26,$13,$06
    .byte $12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$A5
    .byte $12,$18,$65,$14,$85,$12,$A5,$13,$18,$69,$20,$85,$13,$A6,$2D,$A5
    .byte $13,$9D,$00,$03,$E8,$A5,$12,$9D,$00,$03,$E8,$A9,$00,$09,$40,$9D
    .byte $00,$03,$E8,$A5,$0F,$9D,$00,$03,$E8,$86,$2D,$60
    LDA NMIFlag                 ; F3E3
    ORA #$20                    ; F3E5
    STA NMIFlag                 ; F3E7
    LDX #$00                    ; F3E9
    STX CurObjSlot              ; F3EB
LF3ED:
    LDX CurObjSlot              ; F3ED
    LDA $60B8,X                 ; F3EF
    AND #$C0                    ; F3F2
    BEQ LF443                   ; F3F4
    LDA $6058,X                 ; F3F6
    CMP #$FF                    ; F3F9
    BEQ LF443                   ; F3FB
    LDA $60C8,X                 ; F3FD
    AND #$80                    ; F400
    BNE LF424                   ; F402
    LDA $6020,X                 ; F404
    SEC                         ; F407
    SBC CameraY                 ; F408
    STA $6048,X                 ; F40A
    LDA $6028,X                 ; F40D
    SBC CameraY+1               ; F410
    BNE LF443                   ; F412
    LDA $6038,X                 ; F414
    SEC                         ; F417
    SBC CameraX                 ; F418
    STA $6050,X                 ; F41A
    LDA $6040,X                 ; F41D
    SBC CameraX+1               ; F420
    BNE LF443                   ; F422
LF424:
    LDA $6048,X                 ; F424
    STA SprDrawY                ; F427
    LDA $6050,X                 ; F429
    STA SprDrawX                ; F42C
    LDA $6060,X                 ; F42E
    STA SprDrawFlip             ; F431
    LDA $6160,X                 ; F433
    STA SprChrSetup             ; F436
    LDA $6158,X                 ; F438
    STA Addr8000Bank            ; F43B
    JSR MapRom8000              ; F43D
    JSR DrawObject              ; F440
LF443:
    LDX CurObjSlot              ; F443
    INX                         ; F445
    STX CurObjSlot              ; F446
    CPX #$08                    ; F448
    BNE LF3ED                   ; F44A
    LDA NMIFlag                 ; F44C
    AND #$DF                    ; F44E
    STA NMIFlag                 ; F450
    RTS                         ; F452
DrawObject:
    LDA $6058,X                 ; F453
    ASL A                       ; F456
    TAY                         ; F457
    LDA $8001,Y                 ; F458
    STA $04                     ; F45B
    LDA $8002,Y                 ; F45D
    STA $05                     ; F460
    BCC LF46E                   ; F462
    LDA $8101,Y                 ; F464
    STA $04                     ; F467
    LDA $8102,Y                 ; F469
    STA $05                     ; F46C
LF46E:
    LDA $60E8,X                 ; F46E
    AND #$80                    ; F471
    BEQ LF486                   ; F473
    JSR SetObjectChrBanks       ; F475
    JSR SetObjectPalettes       ; F478
    JSR SetObjectHitbox         ; F47B
    LDA $60E8,X                 ; F47E
    AND #$7F                    ; F481
    STA $60E8,X                 ; F483
LF486:
    JSR DrawSpriteRecord        ; F486
    RTS                         ; F489
SetObjectHitbox:
    LDY #$0A                    ; F48A
    LDA ($04),Y                 ; F48C
    STA $6130,X                 ; F48E
    INY                         ; F491
    LDA ($04),Y                 ; F492
    STA $6138,X                 ; F494
    INY                         ; F497
    LDA ($04),Y                 ; F498
    STA $6140,X                 ; F49A
    INY                         ; F49D
    LDA ($04),Y                 ; F49E
    STA $6148,X                 ; F4A0
    INY                         ; F4A3
    LDA ($04),Y                 ; F4A4
    STA $61D0,X                 ; F4A6
    INY                         ; F4A9
    LDA ($04),Y                 ; F4AA
    STA $61D8,X                 ; F4AC
    INY                         ; F4AF
    LDA ($04),Y                 ; F4B0
    STA $61E0,X                 ; F4B2
    INY                         ; F4B5
    LDA ($04),Y                 ; F4B6
    STA $61E8,X                 ; F4B8
    RTS                         ; F4BB
SetObjectChrBanks:
    LDY #$00                    ; F4BC
    LDA ($04),Y                 ; F4BE
    STA $00                     ; F4C0
    INY                         ; F4C2
    LDA ($04),Y                 ; F4C3
    STA $01                     ; F4C5
    LSR $01                     ; F4C7
    ROR $00                     ; F4C9
    LSR $01                     ; F4CB
    ROR $00                     ; F4CD
    LSR $01                     ; F4CF
    ROR $00                     ; F4D1
    LSR $01                     ; F4D3
    ROR $00                     ; F4D5
    LSR $01                     ; F4D7
    ROR $00                     ; F4D9
    LSR $01                     ; F4DB
    ROR $00                     ; F4DD
    LDA Reg2010_Shadow          ; F4DF
    AND #$08                    ; F4E1
    BEQ LF4F0                   ; F4E3
    LDA ChrBaseOffset           ; F4E5
    ASL A                       ; F4E7
    CLC                         ; F4E8
    ADC #$0C                    ; F4E9
    CLC                         ; F4EB
    ADC $00                     ; F4EC
    STA $00                     ; F4EE
LF4F0:
    LDA Reg2010_Shadow          ; F4F0
    AND #$08                    ; F4F2
    BNE LF504                   ; F4F4
    LDA ChrBaseOffset           ; F4F6
    ASL A                       ; F4F8
    CLC                         ; F4F9
    ADC #$0C                    ; F4FA
    ASL A                       ; F4FC
    ASL A                       ; F4FD
    ASL A                       ; F4FE
    CLC                         ; F4FF
    ADC $00                     ; F500
    STA $00                     ; F502
LF504:
    LDA SprChrSetup             ; F504
    AND #$07                    ; F506
    STA $01                     ; F508
    LDA SprChrSetup             ; F50A
    AND #$F0                    ; F50C
    LSR A                       ; F50E
    LSR A                       ; F50F
    LSR A                       ; F510
    LSR A                       ; F511
    LSR A                       ; F512
    LSR A                       ; F513
    TAY                         ; F514
LF515:
    LDA $00                     ; F515
    STA a:ChrBankValues+2,Y     ; F517
    INY                         ; F51A
    TYA                         ; F51B
    AND #$03                    ; F51C
    TAY                         ; F51E
    INC $00                     ; F51F
    DEC $01                     ; F521
    BNE LF515                   ; F523
    RTS                         ; F525
SetObjectPalettes:
    LDX #$00                    ; F526
    LDY #$02                    ; F528
    STY $03                     ; F52A
SetObjectPalettesNext:
    LDY $03                     ; F52C
    LDA ($04),Y                 ; F52E
    STA $00                     ; F530
    INY                         ; F532
    LDA ($04),Y                 ; F533
    STA $01                     ; F535
    INY                         ; F537
    STY $03                     ; F538
    LDA $00                     ; F53A
    ORA $01                     ; F53C
    BNE LF543                   ; F53E
    JMP SetObjectPalettesLoop   ; F540
LF543:
    LDA $03                     ; F543
    SEC                         ; F545
    SBC #$04                    ; F546
    ASL A                       ; F548
    CLC                         ; F549
    ADC #$10                    ; F54A
    TAX                         ; F54C
    LDY #$00                    ; F54D
    INY                         ; F54F
    INX                         ; F550
    LDA ($00),Y                 ; F551
    INY                         ; F553
    STA PaletteBytes,X          ; F554
    INX                         ; F557
    LDA ($00),Y                 ; F558
    INY                         ; F55A
    STA PaletteBytes,X          ; F55B
    INX                         ; F55E
    LDA ($00),Y                 ; F55F
    INY                         ; F561
    STA PaletteBytes,X          ; F562
    INX                         ; F565
    TXA                         ; F566
    SEC                         ; F567
    SBC #$04                    ; F568
    CLC                         ; F56A
    ADC #$20                    ; F56B
    TAX                         ; F56D
    LDA ($00),Y                 ; F56E
    INY                         ; F570
    STA PaletteBytes,X          ; F571
    INX                         ; F574
    LDA ($00),Y                 ; F575
    INY                         ; F577
    STA PaletteBytes,X          ; F578
    INX                         ; F57B
    LDA ($00),Y                 ; F57C
    INY                         ; F57E
    STA PaletteBytes,X          ; F57F
    INX                         ; F582
    LDA ($00),Y                 ; F583
    INY                         ; F585
    STA PaletteBytes,X          ; F586
    INX                         ; F589
    TXA                         ; F58A
    SEC                         ; F58B
    SBC #$04                    ; F58C
    CLC                         ; F58E
    ADC #$20                    ; F58F
    TAX                         ; F591
    LDA ($00),Y                 ; F592
    INY                         ; F594
    STA PaletteBytes,X          ; F595
    INX                         ; F598
    LDA ($00),Y                 ; F599
    INY                         ; F59B
    STA PaletteBytes,X          ; F59C
    INX                         ; F59F
    LDA ($00),Y                 ; F5A0
    INY                         ; F5A2
    STA PaletteBytes,X          ; F5A3
    INX                         ; F5A6
    LDA ($00),Y                 ; F5A7
    INY                         ; F5A9
    STA PaletteBytes,X          ; F5AA
    INX                         ; F5AD
    TXA                         ; F5AE
    SEC                         ; F5AF
    SBC #$04                    ; F5B0
    CLC                         ; F5B2
    ADC #$20                    ; F5B3
    TAX                         ; F5B5
    LDA ($00),Y                 ; F5B6
    INY                         ; F5B8
    STA PaletteBytes,X          ; F5B9
    INX                         ; F5BC
    LDA ($00),Y                 ; F5BD
    INY                         ; F5BF
    STA PaletteBytes,X          ; F5C0
    INX                         ; F5C3
    LDA ($00),Y                 ; F5C4
    INY                         ; F5C6
    STA PaletteBytes,X          ; F5C7
    INX                         ; F5CA
    LDA ($00),Y                 ; F5CB
    INY                         ; F5CD
    STA PaletteBytes,X          ; F5CE
    INX                         ; F5D1
SetObjectPalettesLoop:
    LDY $03                     ; F5D2
    CPY #$0A                    ; F5D4
    BEQ LF5DB                   ; F5D6
    JMP SetObjectPalettesNext   ; F5D8
LF5DB:
    LDX CurObjSlot              ; F5DB
    RTS                         ; F5DD
DrawSpriteRecord:
    LDY #$13                    ; F5DE
    LDA ($04),Y                 ; F5E0
    STA $06                     ; F5E2
    INY                         ; F5E4
LF5E5:
    LDX OAMRotate               ; F5E5
    LDA ($04),Y                 ; F5E7
    CLC                         ; F5E9
    ADC SprDrawY                ; F5EA
    STA OAMSprites,X            ; F5EC
    INY                         ; F5EF
    LDA ($04),Y                 ; F5F0
    CLC                         ; F5F2
    ADC SprDrawX                ; F5F3
    STA OAMSprites+3,X          ; F5F5
    INY                         ; F5F8
    LDA SprChrSetup             ; F5F9
    AND #$F0                    ; F5FB
    CLC                         ; F5FD
    ADC ($04),Y                 ; F5FE
    STA OAMSprites+1,X          ; F600
    INY                         ; F603
    LDA SprDrawFlip             ; F604
    AND #$21                    ; F606
    EOR ($04),Y                 ; F608
    STA OAMSprites+2,X          ; F60A
    INY                         ; F60D
    LDA SprDrawX                ; F60E
    SEC                         ; F610
    SBC OAMSprites+3,X          ; F611
    BCS LF618                   ; F614
    EOR #$FF                    ; F616
LF618:
    CMP #$80                    ; F618
    BCC LF621                   ; F61A
    LDA #$F4                    ; F61C
    STA OAMSprites,X            ; F61E
LF621:
    LDA OAMRotate               ; F621
    CLC                         ; F623
    ADC #$C4                    ; F624
    STA OAMRotate               ; F626
    DEC $06                     ; F628
    BNE LF5E5                   ; F62A
    RTS                         ; F62C
ClrACTFun:
    LDA #$F8                    ; F62D
    STA OAMSprites              ; F62F
    STA OAMSprites+4            ; F632
    STA OAMSprites+8            ; F635
    STA OAMSprites+12           ; F638
    STA OAMSprites+16           ; F63B
    STA OAMSprites+20           ; F63E
    STA OAMSprites+24           ; F641
    STA OAMSprites+28           ; F644
    STA OAMSprites+32           ; F647
    STA OAMSprites+36           ; F64A
    STA OAMSprites+40           ; F64D
    STA OAMSprites+44           ; F650
    STA OAMSprites+48           ; F653
    STA OAMSprites+52           ; F656
    STA OAMSprites+56           ; F659
    STA OAMSprites+60           ; F65C
    STA OAMSprites+64           ; F65F
    STA OAMSprites+68           ; F662
    STA OAMSprites+72           ; F665
    STA OAMSprites+76           ; F668
    STA OAMSprites+80           ; F66B
    STA OAMSprites+84           ; F66E
    STA OAMSprites+88           ; F671
    STA OAMSprites+92           ; F674
    STA OAMSprites+96           ; F677
    STA OAMSprites+100          ; F67A
    STA OAMSprites+104          ; F67D
    STA OAMSprites+108          ; F680
    STA OAMSprites+112          ; F683
    STA OAMSprites+116          ; F686
    STA OAMSprites+120          ; F689
    STA OAMSprites+124          ; F68C
    STA OAMSprites+128          ; F68F
    STA OAMSprites+132          ; F692
    STA OAMSprites+136          ; F695
    STA OAMSprites+140          ; F698
    STA OAMSprites+144          ; F69B
    STA OAMSprites+148          ; F69E
    STA OAMSprites+152          ; F6A1
    STA OAMSprites+156          ; F6A4
    STA OAMSprites+160          ; F6A7
    STA OAMSprites+164          ; F6AA
    STA OAMSprites+168          ; F6AD
    STA OAMSprites+172          ; F6B0
    STA OAMSprites+176          ; F6B3
    STA OAMSprites+180          ; F6B6
    STA OAMSprites+184          ; F6B9
    STA OAMSprites+188          ; F6BC
    STA OAMSprites+192          ; F6BF
    STA OAMSprites+196          ; F6C2
    STA OAMSprites+200          ; F6C5
    STA OAMSprites+204          ; F6C8
    STA OAMSprites+208          ; F6CB
    STA OAMSprites+212          ; F6CE
    STA OAMSprites+216          ; F6D1
    STA OAMSprites+220          ; F6D4
    STA OAMSprites+224          ; F6D7
    STA OAMSprites+228          ; F6DA
    STA OAMSprites+232          ; F6DD
    STA OAMSprites+236          ; F6E0
    STA OAMSprites+240          ; F6E3
    STA OAMSprites+244          ; F6E6
    STA OAMSprites+248          ; F6E9
    STA OAMSprites+252          ; F6EC
    LDA OAMRotate               ; F6EF
    CLC                         ; F6F1
    ADC #$4C                    ; F6F2
    STA OAMRotate               ; F6F4
    RTS                         ; F6F6
DrawSpriteByIndex:
    ASL A                       ; F6F7
    TAY                         ; F6F8
    LDA $8001,Y                 ; F6F9
    STA $04                     ; F6FC
    LDA $8002,Y                 ; F6FE
    STA $05                     ; F701
    BCC LF70F                   ; F703
    LDA $8101,Y                 ; F705
    STA $04                     ; F708
    LDA $8102,Y                 ; F70A
    STA $05                     ; F70D
LF70F:
    JSR DrawSpriteRecord        ; F70F
    RTS                         ; F712
; data region $07F713-$07F73E (unused): code: the routine at $F713 (JSR $F720, $F728, $F730, $F738 / RTS) and the four routines it calls ($F720: Y = $00, X = $00; $F728: Y = $10, X = $04; $F730: Y = $20, X = $08; $F738: Y = $30, X = $0C; each JSR $F740 / RTS), which copy four 16-byte palette blocks from ($04) with the palette block copier at $F740, as Flying Fish $F6FD; no JSR/JMP or pointer to $F713 in the module's banks, and $F720-$F738 are called only from it (other word hits for $F720 are the bytes of JSR $F7xx/$C3F7 instructions)
    .byte $20,$20,$F7,$20,$28,$F7,$20,$30,$F7,$20,$38,$F7,$60,$A0,$00,$A2
    .byte $00,$20,$40,$F7,$60,$A0,$10,$A2,$04,$20,$40,$F7,$60,$A0,$20,$A2
    .byte $08,$20,$40,$F7,$60,$A0,$30,$A2,$0C,$20,$40,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F740
    STA PaletteBytes+16,X       ; F742
    INY                         ; F745
    LDA ($04),Y                 ; F746
    STA PaletteBytes+17,X       ; F748
    INY                         ; F74B
    LDA ($04),Y                 ; F74C
    STA PaletteBytes+18,X       ; F74E
    INY                         ; F751
    LDA ($04),Y                 ; F752
    STA PaletteBytes+19,X       ; F754
    INY                         ; F757
    LDA ($04),Y                 ; F758
    STA PaletteBytes+48,X       ; F75A
    INY                         ; F75D
    LDA ($04),Y                 ; F75E
    STA PaletteBytes+49,X       ; F760
    INY                         ; F763
    LDA ($04),Y                 ; F764
    STA PaletteBytes+50,X       ; F766
    INY                         ; F769
    LDA ($04),Y                 ; F76A
    STA PaletteBytes+51,X       ; F76C
    INY                         ; F76F
    LDA ($04),Y                 ; F770
    STA PaletteBytes+80,X       ; F772
    INY                         ; F775
    LDA ($04),Y                 ; F776
    STA PaletteBytes+81,X       ; F778
    INY                         ; F77B
    LDA ($04),Y                 ; F77C
    STA PaletteBytes+82,X       ; F77E
    INY                         ; F781
    LDA ($04),Y                 ; F782
    STA PaletteBytes+83,X       ; F784
    INY                         ; F787
    LDA ($04),Y                 ; F788
    STA PaletteBytes+112,X      ; F78A
    INY                         ; F78D
    LDA ($04),Y                 ; F78E
    STA PaletteBytes+113,X      ; F790
    INY                         ; F793
    LDA ($04),Y                 ; F794
    STA PaletteBytes+114,X      ; F796
    INY                         ; F799
    LDA ($04),Y                 ; F79A
    STA PaletteBytes+115,X      ; F79C
    LDA PaletteBytes,X          ; F79F
    STA PaletteBytes+16,X       ; F7A2
    RTS                         ; F7A5
ProMain:
    CLD                         ; F7A6
    SEI                         ; F7A7
    LDX #$FF                    ; F7A8
    TXS                         ; F7AA
    LDA #$00                    ; F7AB
    STA PPUCTRL                 ; F7AD
    STA PPUMASK                 ; F7B0
    STA PPUSCROLL               ; F7B3
    STA PPUSCROLL               ; F7B6
    STA VT_TIMER_IRQOFF         ; F7B9
    LDA #$08                    ; F7BC
    STA VT_PRG_SIZE             ; F7BE
    LDX #$02                    ; F7C1
LF7C3:
    BIT PPUSTATUS               ; F7C3
    BPL LF7C3                   ; F7C6
LF7C8:
    BIT PPUSTATUS               ; F7C8
    BMI LF7C8                   ; F7CB
    DEX                         ; F7CD
    BNE LF7C3                   ; F7CE
    LDA #$C0                    ; F7D0
    STA JOY2                    ; F7D2
    LDX #$00                    ; F7D5
    LDA #$3F                    ; F7D7
    STA PPUADDR                 ; F7D9
    LDA #$00                    ; F7DC
    STA PPUADDR                 ; F7DE
LF7E1:
    LDA #$3F                    ; F7E1
    STA PPUDATA                 ; F7E3
    DEX                         ; F7E6
    BNE LF7E1                   ; F7E7
    LDA #$20                    ; F7E9
    STA PPUADDR                 ; F7EB
    LDA #$00                    ; F7EE
    STA PPUADDR                 ; F7F0
    LDX #$00                    ; F7F3
    LDY #$00                    ; F7F5
LF7F7:
    LDA #$00                    ; F7F7
    STA PPUDATA                 ; F7F9
    INY                         ; F7FC
    BNE LF7F7                   ; F7FD
    INX                         ; F7FF
    CPX #$10                    ; F800
    BNE LF7F7                   ; F802
    LDA #$00                    ; F804
    LDX #$00                    ; F806
LF808:
    STA $00,X                   ; F808
    STA StackPageBuffer,X       ; F80A
    STA OAMSprites,X            ; F80D
    STA VramQueueBytes,X        ; F810
    STA PaletteBytes,X          ; F813
    STA SndMuteRequest,X        ; F816
    STA $0600,X                 ; F819
    STA $0700,X                 ; F81C
    STA $0800,X                 ; F81F
    STA $0900,X                 ; F822
    STA $0A00,X                 ; F825
    STA $0B00,X                 ; F828
    STA $0C00,X                 ; F82B
    STA $0D00,X                 ; F82E
    STA $0E00,X                 ; F831
    INX                         ; F834
    BNE LF808                   ; F835
    LDA #$00                    ; F837
    LDX #$00                    ; F839
LF83B:
    STA $0F00,X                 ; F83B
    INX                         ; F83E
    CPX #$F0                    ; F83F
    BNE LF83B                   ; F841
    LDA #$00                    ; F843
    STA PowerSwitchState        ; F845
    STA PowerPressTime          ; F848
    STA IdleTimer               ; F84B
    STA IdleTimer+1             ; F84E
    LDA #$00                    ; F851
    STA PowerShortPress         ; F853
    LDA #$00                    ; F856
    STA PowerSwitchArmed        ; F858
    LDA #$30                    ; F85B
    STA IdleLimit               ; F85D
    LDA #$2A                    ; F860
    STA IdleLimit+1             ; F862
    LDA #$0C                    ; F865
    STA ChrBaseOffset           ; F867
    LDA #$00                    ; F869
    STA SND_CHN                 ; F86B
    LDA #<LF8DB                 ; F86E
    STA NMIFunPtr               ; F870
    LDA #>LF8DB                 ; F872
    STA NMIFunPtrHi             ; F874
    LDA #<LF96E                 ; F876
    STA IRQFunPtr               ; F878
    LDA #>LF96E                 ; F87A
    STA IRQFunPtrHi             ; F87C
    LDA #$00                    ; F87E
    STA IRQEnable               ; F880
    LDA #$FF                    ; F882
    STA IrqTimerValue           ; F884
    LDA #$80                    ; F886
    STA PPUCTRL                 ; F888
    LDA #$1E                    ; F88B
    STA PPUMASK                 ; F88D
    CLI                         ; F890
MainLoop:
    LDA #$80                    ; F891
    STA NMIFlag                 ; F893
    LDA #$88                    ; F895
    STA PPUCTRL_Shadow          ; F897
    LDA #$00                    ; F899
    STA PPUMASK_Shadow          ; F89B
    LDA #$FE                    ; F89D
    STA SndRequest              ; F89F
    JSR ClrACTFun               ; F8A2
    JSR MenuMain                ; F8A5
    LDA NMIFlag                 ; F8A8
    AND #$7F                    ; F8AA
    STA NMIFlag                 ; F8AC
    JSR WaitNMI                 ; F8AE
    JMP MainLoop                ; F8B1
NMI:
    PHP                         ; F8B4
    PHA                         ; F8B5
    TXA                         ; F8B6
    PHA                         ; F8B7
    TYA                         ; F8B8
    PHA                         ; F8B9
    JSR JmpNMIFunPtr            ; F8BA
    LDA Addr8000Bank            ; F8BD
    PHA                         ; F8BF
    LDA #$3C                    ; F8C0
    STA Addr8000Bank            ; F8C2
    JSR MapRom8000              ; F8C4
    JSR UpdateSound             ; F8C7
    PLA                         ; F8CA
    STA Addr8000Bank            ; F8CB
    JSR MapRom8000              ; F8CD
    PLA                         ; F8D0
    TAY                         ; F8D1
    PLA                         ; F8D2
    TAX                         ; F8D3
    PLA                         ; F8D4
    PLP                         ; F8D5
    RTI                         ; F8D6
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F8D7
; data region $07F8DA-$07F8DA (unused): code: RTS after JMP ($003C) at $F8D7, never reached because the indirect jump always leaves
    .byte $60
LF8DB:
    LDA PPUSTATUS               ; F8DB
    LDA #$00                    ; F8DE
    STA NmiClearedBytes         ; F8E0
    STA NmiClearedBytes+1       ; F8E2
    STA NmiClearedBytes+2       ; F8E4
    JSR RestartIrqTimer         ; F8E6
    LDA Reg4106_Shadow          ; F8E9
    STA VT_4106                 ; F8EB
    LDA PPUCTRL_Shadow          ; F8EE
    AND #$7F                    ; F8F0
    STA PPUCTRL                 ; F8F2
    LDA PPUMASK_Shadow          ; F8F5
    AND #$E7                    ; F8F7
    STA PPUMASK                 ; F8F9
    LDA NMIFlag                 ; F8FC
    AND #$80                    ; F8FE
    BNE LF939                   ; F900
    LDA FrameCounter            ; F902
    CLC                         ; F904
    ADC #$01                    ; F905
    STA FrameCounter            ; F907
    LDA FrameCounterMid         ; F909
    ADC #$00                    ; F90B
    STA FrameCounterMid         ; F90D
    LDA FrameCounterHi          ; F90F
    ADC #$00                    ; F911
    STA FrameCounterHi          ; F913
    JSR WriteChrBanks           ; F915
    JSR UploadMapRow            ; F918
    JSR UploadMapColumn         ; F91B
    JSR FlushVramQueue          ; F91E
    LDA NMIFlag                 ; F921
    AND #$10                    ; F923
    BNE LF92A                   ; F925
    JSR UploadPalette           ; F927
LF92A:
    LDA #$00                    ; F92A
    STA VT_DMACTRL              ; F92C
    LDA #$00                    ; F92F
    STA OAMADDR                 ; F931
    LDA #$02                    ; F934
    STA OAMDMA                  ; F936
LF939:
    LDA ScrollX                 ; F939
    STA PPUSCROLL               ; F93B
    LDA ScrollY                 ; F93E
    STA PPUSCROLL               ; F940
    LDA Reg2010_Shadow          ; F943
    STA VT_GFXCTRL1             ; F945
    LDA Reg2018_Shadow          ; F948
    STA VT_CHR_VA18             ; F94A
    LDA PPUCTRL_Shadow          ; F94D
    ORA #$80                    ; F94F
    STA PPUCTRL                 ; F951
    LDA PPUMASK_Shadow          ; F954
    STA PPUMASK                 ; F956
    RTS                         ; F959
IRQ:
    PHP                         ; F95A
    PHA                         ; F95B
    TXA                         ; F95C
    PHA                         ; F95D
    TYA                         ; F95E
    PHA                         ; F95F
    JSR JmpIRQFunPtr            ; F960
    PLA                         ; F963
    TAY                         ; F964
    PLA                         ; F965
    TAX                         ; F966
    PLA                         ; F967
    PLP                         ; F968
    RTI                         ; F969
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; F96A
    .byte $60
LF96E:
    LDY #$0A                    ; F96E
LF970:
    DEY                         ; F970
    BNE LF970                   ; F971
    LDA #$00                    ; F973
    STA VT_TIMER_IRQOFF         ; F975
    LDA IrqPpuAddrHi            ; F978
    STA PPUADDR                 ; F97A
    LDA IrqPpuAddrLo            ; F97D
    STA PPUADDR                 ; F97F
    LDA IrqScrollX              ; F982
    STA PPUSCROLL               ; F984
    LDA IrqScrollY              ; F987
    STA PPUSCROLL               ; F989
    LDA IrqPPUCTRL              ; F98C
    STA PPUCTRL                 ; F98E
    LDA IrqPPUMASK              ; F991
    STA PPUMASK                 ; F993
    RTS                         ; F996
    .incbin "baserom.bin", $07F997, $0663   ; 0% read by CPU
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $07FFFE-$07FFFF (table): IRQ/BRK vector, pointing at IRQ $F95A: the CPU reads it on an IRQ or BRK; none happened in the recordings
    .addr IRQ                   ; FFFE
