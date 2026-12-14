; Boot menu -- bank $03F, file $07E000-$07FFFF, CPU $E000-$FFFF
; code 4151 bytes, CPU data 21, graphics 0, untouched 6509
.segment "BANK_03F"

    .byte $EA
LE001:
    .byte $00,$0E,$05,$0E,$0A,$0C,$0E,$05,$0F,$A9,$FF,$85,$0D,$60,$A6,$0D
    .byte $CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D,$BD,$00,$06,$E6,$0D,$60,$A4
    .byte $0D,$88,$99,$00,$06,$84,$0D,$60,$A4,$0D,$B9,$00,$06,$E6,$0D,$60
LoadStageHoldPalette:
    LDA #$00                    ; E031
    STA $8B                     ; E033
    LDA $3E                     ; E035
    ORA #$10                    ; E037
    STA $3E                     ; E039
    LDA $18                     ; E03B
    AND #$7F                    ; E03D
    STA PPUCTRL                 ; E03F
    LDA $19                     ; E042
    ORA #$1E                    ; E044
    STA $19                     ; E046
    JSR ClearPaletteBuffer      ; E048
    JSR WaitVBlankStart         ; E04B
    JSR UploadPalette           ; E04E
    LDA $19                     ; E051
    STA PPUMASK                 ; E053
    LDA $1E                     ; E056
    STA VT_4106                 ; E058
    LDA $52                     ; E05B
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
    STA $4A                     ; E079
    INY                         ; E07B
    LDA ($04),Y                 ; E07C
    STA $4B                     ; E07E
    INY                         ; E080
    LDA ($04),Y                 ; E081
    STA $57                     ; E083
    INY                         ; E085
    LDA ($04),Y                 ; E086
    STA $56                     ; E088
    INY                         ; E08A
    LDA ($04),Y                 ; E08B
    STA $4C                     ; E08D
    INY                         ; E08F
    LDA ($04),Y                 ; E090
    STA $4D                     ; E092
    INY                         ; E094
    LDA ($04),Y                 ; E095
    STA $53                     ; E097
    INY                         ; E099
    LDA ($04),Y                 ; E09A
    STA $54                     ; E09C
    INY                         ; E09E
    LDA ($04),Y                 ; E09F
    STA $4E                     ; E0A1
    INY                         ; E0A3
    LDA ($04),Y                 ; E0A4
    STA $4F                     ; E0A6
    INY                         ; E0A8
    LDA ($04),Y                 ; E0A9
    STA $50                     ; E0AB
    INY                         ; E0AD
    LDA ($04),Y                 ; E0AE
    STA $51                     ; E0B0
    LDA $24                     ; E0B2
    AND #$6D                    ; E0B4
    ORA #$04                    ; E0B6
    ORA $4B                     ; E0B8
    STA $24                     ; E0BA
    STA VT_GFXCTRL1             ; E0BC
    LDA $24                     ; E0BF
    AND #$10                    ; E0C1
    BEQ LE0DB                   ; E0C3
    LDA $48                     ; E0C5
    CLC                         ; E0C7
    ADC #$00                    ; E0C8
    ASL A                       ; E0CA
    CLC                         ; E0CB
    ADC $4C                     ; E0CC
    STA $4C                     ; E0CE
    LDA $48                     ; E0D0
    CLC                         ; E0D2
    ADC #$00                    ; E0D3
    ASL A                       ; E0D5
    CLC                         ; E0D6
    ADC $4D                     ; E0D7
    STA $4D                     ; E0D9
LE0DB:
    LDA $24                     ; E0DB
    AND #$10                    ; E0DD
    BNE LE0FD                   ; E0DF
    LDA $48                     ; E0E1
    CLC                         ; E0E3
    ADC #$00                    ; E0E4
    ASL A                       ; E0E6
    ASL A                       ; E0E7
    ASL A                       ; E0E8
    ASL A                       ; E0E9
    CLC                         ; E0EA
    ADC $4C                     ; E0EB
    STA $4C                     ; E0ED
    LDA $48                     ; E0EF
    CLC                         ; E0F1
    ADC #$00                    ; E0F2
    ASL A                       ; E0F4
    ASL A                       ; E0F5
    ASL A                       ; E0F6
    ASL A                       ; E0F7
    CLC                         ; E0F8
    ADC $4D                     ; E0F9
    STA $4D                     ; E0FB
LE0FD:
    LDA $4C                     ; E0FD
    STA $41                     ; E0FF
    LDA $4D                     ; E101
    STA $42                     ; E103
    JSR WriteChrBanks           ; E105
    LDA $25                     ; E108
    AND #$F7                    ; E10A
    ORA $53                     ; E10C
    STA $25                     ; E10E
    STA VT_CHR_VA18             ; E110
    JSR DrawStageNametables     ; E113
    LDA $50                     ; E116
    STA $04                     ; E118
    LDA $51                     ; E11A
    STA $05                     ; E11C
    LDY #$00                    ; E11E
    LDX #$00                    ; E120
LE122:
    LDA ($04),Y                 ; E122
    STA $0400,X                 ; E124
    INY                         ; E127
    LDA ($04),Y                 ; E128
    STA $0480,X                 ; E12A
    INY                         ; E12D
    INX                         ; E12E
    CPX #$10                    ; E12F
    BNE LE122                   ; E131
    LDX #$00                    ; E133
LE135:
    LDA ($04),Y                 ; E135
    STA $0420,X                 ; E137
    INY                         ; E13A
    LDA ($04),Y                 ; E13B
    STA $04A0,X                 ; E13D
    INY                         ; E140
    INX                         ; E141
    CPX #$10                    ; E142
    BNE LE135                   ; E144
    LDX #$00                    ; E146
LE148:
    LDA ($04),Y                 ; E148
    STA $0440,X                 ; E14A
    INY                         ; E14D
    LDA ($04),Y                 ; E14E
    STA $04C0,X                 ; E150
    INY                         ; E153
    INX                         ; E154
    CPX #$10                    ; E155
    BNE LE148                   ; E157
    LDX #$00                    ; E159
LE15B:
    LDA ($04),Y                 ; E15B
    STA $0460,X                 ; E15D
    INY                         ; E160
    LDA ($04),Y                 ; E161
    STA $04E0,X                 ; E163
    INY                         ; E166
    INX                         ; E167
    CPX #$10                    ; E168
    BNE LE15B                   ; E16A
    LDA $0400                   ; E16C
    STA $0408                   ; E16F
    STA $0410                   ; E172
    STA $0418                   ; E175
    LDA $55                     ; E178
    AND #$03                    ; E17A
    STA $0F                     ; E17C
    LDA $18                     ; E17E
    AND #$FC                    ; E180
    ORA $0F                     ; E182
    STA $18                     ; E184
    LDA $58                     ; E186
    STA $1B                     ; E188
    LDA $59                     ; E18A
    STA $1A                     ; E18C
    JSR WaitVBlankStart         ; E18E
    LDA $1A                     ; E191
    STA PPUSCROLL               ; E193
    LDA $1B                     ; E196
    STA PPUSCROLL               ; E198
    LDA $24                     ; E19B
    STA VT_GFXCTRL1             ; E19D
    LDA $18                     ; E1A0
    STA PPUCTRL                 ; E1A2
    LDA $19                     ; E1A5
    STA PPUMASK                 ; E1A7
    RTS                         ; E1AA
DrawStageNametables:
    LDA $4A                     ; E1AB
    AND #$03                    ; E1AD
    JSR JumpTableA              ; E1AF
    .word DrawNametablesLayout0 ; E1B2
    .word DrawNametablesLayout1 ; E1B4
    .word DrawNametablesLayout2 ; E1B6
    .word DrawNametablesLayout3 ; E1B8
DrawNametablesLayout0:
    LDA #$00                    ; E1BA
    STA $17                     ; E1BC
    LDA #$00                    ; E1BE
    STA $00                     ; E1C0
    LDA #$20                    ; E1C2
    STA $01                     ; E1C4
    JSR DrawNametable           ; E1C6
    RTS                         ; E1C9
DrawNametablesLayout1:
    LDA #$00                    ; E1CA
    STA $17                     ; E1CC
    LDA #$00                    ; E1CE
    STA $00                     ; E1D0
    LDA #$20                    ; E1D2
    STA $01                     ; E1D4
    JSR DrawNametable           ; E1D6
    LDA #$01                    ; E1D9
    STA $17                     ; E1DB
    LDA #$00                    ; E1DD
    STA $00                     ; E1DF
    LDA #$2C                    ; E1E1
    STA $01                     ; E1E3
    JSR DrawNametable           ; E1E5
    RTS                         ; E1E8
DrawNametablesLayout2:
    LDA #$00                    ; E1E9
    STA $17                     ; E1EB
    LDA #$00                    ; E1ED
    STA $00                     ; E1EF
    LDA #$20                    ; E1F1
    STA $01                     ; E1F3
    JSR DrawNametable           ; E1F5
    LDA #$01                    ; E1F8
    STA $17                     ; E1FA
    LDA #$00                    ; E1FC
    STA $00                     ; E1FE
    LDA #$2C                    ; E200
    STA $01                     ; E202
    JSR DrawNametable           ; E204
    RTS                         ; E207
DrawNametablesLayout3:
    LDA #$00                    ; E208
    STA $17                     ; E20A
    LDA #$00                    ; E20C
    STA $00                     ; E20E
    LDA #$20                    ; E210
    STA $01                     ; E212
    JSR DrawNametable           ; E214
    RTS                         ; E217
DrawNametable:
    LDA $4E                     ; E218
    CLC                         ; E21A
    ADC $17                     ; E21B
    STA $06                     ; E21D
    LDA $4F                     ; E21F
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
    STA $30                     ; E241
    JSR MapRom8000              ; E243
    LDA $4E                     ; E246
    CLC                         ; E248
    ADC $17                     ; E249
    AND #$07                    ; E24B
    STA $07                     ; E24D
    LDA $4F                     ; E24F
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
    STA $8C                     ; E26E
    LDA $01                     ; E270
    STA $8D                     ; E272
LE274:
    LDY #$00                    ; E274
LE276:
    LDX #$00                    ; E276
LE278:
    LDA ($04),Y                 ; E278
    STA $0100,X                 ; E27A
    INY                         ; E27D
    INX                         ; E27E
    CPX #$40                    ; E27F
    BNE LE278                   ; E281
    JSR WaitVBlankStart         ; E283
    JSR UploadStackPage64       ; E286
    LDA $8C                     ; E289
    CLC                         ; E28B
    ADC #$40                    ; E28C
    STA $8C                     ; E28E
    LDA $8D                     ; E290
    ADC #$00                    ; E292
    STA $8D                     ; E294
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
    STA $0160,X                 ; E2C5
    INX                         ; E2C8
    INY                         ; E2C9
    CPY #$40                    ; E2CA
    BNE LE2C3                   ; E2CC
    RTS                         ; E2CE
UploadStackPage64:
    LDA $18                     ; E2CF
    AND #$7F                    ; E2D1
    AND #$FB                    ; E2D3
    STA PPUCTRL                 ; E2D5
    TSX                         ; E2D8
    STX $39                     ; E2D9
    LDX #$FF                    ; E2DB
    TXS                         ; E2DD
    LDA $8D                     ; E2DE
    STA PPUADDR                 ; E2E0
    LDA $8C                     ; E2E3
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
    LDX $39                     ; E3E8
    TXS                         ; E3EA
    RTS                         ; E3EB
QueueScreenBlock:
    TYA                         ; E3EC
    PHA                         ; E3ED
    TXA                         ; E3EE
    PHA                         ; E3EF
    LDA $30                     ; E3F0
    PHA                         ; E3F2
    LDA $05                     ; E3F3
    LSR A                       ; E3F5
    LSR A                       ; E3F6
    CLC                         ; E3F7
    ADC $4E                     ; E3F8
    LSR A                       ; E3FA
    LSR A                       ; E3FB
    LSR A                       ; E3FC
    CLC                         ; E3FD
    ADC #$3B                    ; E3FE
    STA $30                     ; E400
    JSR MapRom8000              ; E402
    LDA $05                     ; E405
    AND #$03                    ; E407
    STA $01                     ; E409
    LDA $05                     ; E40B
    LSR A                       ; E40D
    LSR A                       ; E40E
    CLC                         ; E40F
    ADC $4E                     ; E410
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
    LDX $2D                     ; E42D
    LDA $03                     ; E42F
    STA $0300,X                 ; E431
    INX                         ; E434
    LDA $02                     ; E435
    STA $0300,X                 ; E437
    INX                         ; E43A
    LDA $06                     ; E43B
    SEC                         ; E43D
    SBC #$01                    ; E43E
    ORA #$40                    ; E440
    STA $0300,X                 ; E442
    INX                         ; E445
LE446:
    LDA ($04),Y                 ; E446
    STA $0300,X                 ; E448
    INX                         ; E44B
    INY                         ; E44C
    CPY $06                     ; E44D
    BNE LE446                   ; E44F
    STX $2D                     ; E451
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
    STA $30                     ; E475
    JSR MapRom8000              ; E477
    PLA                         ; E47A
    TAX                         ; E47B
    PLA                         ; E47C
    TAY                         ; E47D
    RTS                         ; E47E
QueueScreenBlock_2:
    TYA                         ; E47F
    PHA                         ; E480
    TXA                         ; E481
    PHA                         ; E482
    LDA $30                     ; E483
    PHA                         ; E485
    LDA $05                     ; E486
    LSR A                       ; E488
    LSR A                       ; E489
    CLC                         ; E48A
    ADC $4E                     ; E48B
    LSR A                       ; E48D
    LSR A                       ; E48E
    LSR A                       ; E48F
    CLC                         ; E490
    ADC #$3B                    ; E491
    STA $30                     ; E493
    JSR MapRom8000              ; E495
    LDX #$00                    ; E498
CopyScreenAttributeRow:
    LDY #$00                    ; E49A
CopyScreenAttribute:
    TYA                         ; E49C
    PHA                         ; E49D
    STA $17                     ; E49E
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
    ADC $17                     ; E4D2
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
    ADC $4E                     ; E4E9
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
    ADC $17                     ; E500
    AND #$40                    ; E502
    LSR A                       ; E504
    LSR A                       ; E505
    LSR A                       ; E506
    LSR A                       ; E507
    LSR A                       ; E508
    STA $0F                     ; E509
    LDA $04                     ; E50B
    CLC                         ; E50D
    ADC $17                     ; E50E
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
    ADC $17                     ; E560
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
    ADC $17                     ; E58D
    AND #$40                    ; E58F
    LSR A                       ; E591
    LSR A                       ; E592
    LSR A                       ; E593
    LSR A                       ; E594
    LSR A                       ; E595
    STA $0E                     ; E596
    LDA $02                     ; E598
    CLC                         ; E59A
    ADC $17                     ; E59B
    AND #$02                    ; E59D
    LSR A                       ; E59F
    CLC                         ; E5A0
    ADC $0E                     ; E5A1
    ASL A                       ; E5A3
    ASL A                       ; E5A4
    CLC                         ; E5A5
    ADC $0F                     ; E5A6
    TAY                         ; E5A8
    LDA $0160,X                 ; E5A9
    AND LE625,Y                 ; E5AC
    ORA LE615,Y                 ; E5AF
    STA $0160,X                 ; E5B2
    LDA $0160,X                 ; E5B5
    STA $0E                     ; E5B8
    LDX $2D                     ; E5BA
    LDA $01                     ; E5BC
    STA $0300,X                 ; E5BE
    INX                         ; E5C1
    LDA $00                     ; E5C2
    STA $0300,X                 ; E5C4
    INX                         ; E5C7
    LDA #$40                    ; E5C8
    STA $0300,X                 ; E5CA
    INX                         ; E5CD
    LDA $0E                     ; E5CE
    STA $0300,X                 ; E5D0
    INX                         ; E5D3
    STX $2D                     ; E5D4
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
    STA $30                     ; E607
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
    .byte $18,$65,$4D,$85,$4D,$A5,$4C,$85,$41,$A5,$4D,$85,$42,$A5,$25,$29
    .byte $F7,$05,$53,$85,$25,$A5,$50,$85,$04,$A5,$51,$85,$05,$A0,$00,$A2
    .byte $00,$B1,$04,$9D,$00,$04,$C8,$B1,$04,$9D,$80,$04,$C8,$E8,$E0,$10
    .byte $D0,$EF,$A2,$00,$B1,$04,$9D,$20,$04,$C8,$B1,$04,$9D,$A0,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$40,$04,$C8,$B1,$04,$9D
    .byte $C0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$60,$04,$C8
    .byte $B1,$04,$9D,$E0,$04,$C8,$E8,$E0,$10,$D0,$EF,$AD,$00,$04,$8D,$08
    .byte $04,$8D,$10,$04,$8D,$18,$04,$60,$A9,$00,$85,$5F,$A9,$00,$85,$58
    .byte $A9,$00,$85,$59,$A4,$5F,$B1,$5C,$20,$C2,$D3,$20,$09,$D4,$E6,$5F
    .byte $A5,$5E,$29,$0F,$A8,$98,$48,$20,$45,$D4,$68,$A8,$88,$F0,$10,$98
    .byte $48,$20,$42,$D4,$68,$A8,$A5,$36,$29,$F0,$25,$5E,$F0,$E7,$60,$A4
    .byte $5F,$B1,$5C,$C9,$FF,$F0,$36,$C9,$FE,$F0,$2B,$C9,$FD,$F0,$03,$20
    .byte $35,$E6,$A5,$5E,$29,$0F,$A8,$98,$48,$20,$45,$D4,$68,$A8,$88,$F0
    .byte $10,$98,$48,$20,$42,$D4,$68,$A8,$A5,$36,$29,$F0,$25,$5E,$F0,$E7
    .byte $60,$E6,$5F,$4C,$84,$E7,$A9,$00,$85,$5F,$4C,$84,$E7,$60,$A5,$3E
    .byte $09,$10,$85,$3E,$A5,$18,$29,$7F,$8D,$00,$20,$A5,$19,$09,$1E,$85
    .byte $19,$20,$30,$D3,$20,$65,$CF,$20,$7B,$CF,$A5,$19,$8D,$01,$20,$A5
    .byte $1E,$8D,$06,$41,$A5,$60,$0A,$A8,$B9,$39,$C2,$85,$04,$B9,$3A,$C2
    .byte $85,$05,$90,$0A,$B9,$39,$C3,$85,$04,$B9,$3A,$C3,$85,$05,$A0,$00
    .byte $B1,$04,$85,$85,$C8,$B1,$04,$85,$86,$C8,$B1,$04,$85,$00,$C8,$B1
    .byte $04,$85,$01,$A5,$85,$85,$30,$20,$28,$D0,$A0,$00,$B1,$00,$85,$72
    .byte $C8,$B1,$00,$85,$73,$C8,$B1,$00,$85,$74,$C8,$B1,$00,$85,$75,$C8
    .byte $B1,$00,$85,$94,$C8,$B1,$00,$85,$95,$C8,$B1,$00,$85,$87,$C8,$B1
    .byte $00,$85,$88,$C8,$B1,$00,$85,$89,$C8,$B1,$00,$85,$8A,$C8,$B1,$00
    .byte $85,$76,$C8,$B1,$00,$85,$77,$C8,$B1,$00,$85,$78,$C8,$B1,$00,$85
    .byte $79,$C8,$B1,$00,$85,$7A,$C8,$B1,$00,$85,$7B,$C8,$B1,$00,$85,$7E
    .byte $C8,$B1,$00,$85,$7F,$C8,$B1,$00,$85,$7C,$C8,$B1,$00,$85,$7D,$C8
    .byte $B1,$00,$85,$80,$C8,$B1,$00,$85,$81,$A9,$00,$85,$1B,$85,$1A,$85
    .byte $6A,$85,$6B,$A9,$00,$85,$96,$85,$97,$85,$8B,$A5,$24,$29,$6D,$09
    .byte $04,$05,$86,$85,$24,$8D,$10,$20,$A5,$24,$29,$10,$F0,$16,$A5,$48
    .byte $18,$69,$02,$0A,$18,$65,$87,$85,$87,$A5,$48,$18,$69,$02,$0A,$18
    .byte $65,$88,$85,$88,$A5,$24,$29,$10,$D0,$1C,$A5,$48,$18,$69,$02,$0A
    .byte $0A,$0A,$0A,$18,$65,$87,$85,$87,$A5,$48,$18,$69,$02,$0A,$0A,$0A
    .byte $0A,$18,$65,$88,$85,$88,$A5,$87,$85,$41,$A5,$88,$85,$42,$20,$34
    .byte $D0,$A5,$25,$29,$F7,$05,$89,$85,$25,$8D,$18,$20,$20,$F0,$E9,$A5
    .byte $7A,$85,$04,$A5,$7B,$85,$05,$A0,$00,$A2,$00,$B1,$04,$9D,$00,$04
    .byte $C8,$B1,$04,$9D,$80,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04
    .byte $9D,$20,$04,$C8,$B1,$04,$9D,$A0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2
    .byte $00,$B1,$04,$9D,$40,$04,$C8,$B1,$04,$9D,$C0,$04,$C8,$E8,$E0,$10
    .byte $D0,$EF,$A2,$00,$B1,$04,$9D,$60,$04,$C8,$B1,$04,$9D,$E0,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$AD,$00,$04,$8D,$08,$04,$8D,$10,$04,$8D,$18
    .byte $04,$20,$65,$CF,$A5,$1A,$8D,$05,$20,$A5,$1B,$8D,$05,$20,$A5,$24
    .byte $8D,$10,$20,$A5,$18,$8D,$00,$20,$A5,$19,$8D,$01,$20,$A5,$98,$85
    .byte $30,$20,$28,$D0,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68
    .byte $A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20,$FF,$EF,$85
    .byte $84,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A5,$6A,$85,$6C,$A9,$1E
LE9B5:
    PHA                         ; E9B5
    LDA $63                     ; E9B6
    STA $65                     ; E9B8
    LDA $67                     ; E9BA
    STA $69                     ; E9BC
    LDA $6B                     ; E9BE
    STA $6D                     ; E9C0
    JSR BuildMapRowFull         ; E9C2
    JSR WaitVBlankStart         ; E9C5
    JSR UploadMapRow            ; E9C8
    INC $6C                     ; E9CB
    LDA $6C                     ; E9CD
    CMP #$1E                    ; E9CF
    BNE LE9D5                   ; E9D1
    LDA #$00                    ; E9D3
LE9D5:
    STA $6C                     ; E9D5
    AND #$01                    ; E9D7
    BNE LE9E9                   ; E9D9
    INC $68                     ; E9DB
    LDA $68                     ; E9DD
    CMP #$10                    ; E9DF
    BCC LE9E9                   ; E9E1
    LDA #$00                    ; E9E3
    STA $68                     ; E9E5
    INC $64                     ; E9E7
LE9E9:
    PLA                         ; E9E9
    SEC                         ; E9EA
    SBC #$01                    ; E9EB
    BNE LE9B5                   ; E9ED
    RTS                         ; E9EF
    LDA $63                     ; E9F0
    STA $65                     ; E9F2
    LDA $67                     ; E9F4
    STA $69                     ; E9F6
    LDA $6B                     ; E9F8
    STA $6D                     ; E9FA
    LDA #$20                    ; E9FC
LE9FE:
    PHA                         ; E9FE
    LDA $62                     ; E9FF
    STA $64                     ; EA01
    LDA $66                     ; EA03
    STA $68                     ; EA05
    LDA $6A                     ; EA07
    STA $6C                     ; EA09
    JSR BuildMapColumnFull      ; EA0B
    JSR WaitVBlankStart         ; EA0E
    JSR UploadMapColumn         ; EA11
    INC $6D                     ; EA14
    LDA $6D                     ; EA16
    AND #$3F                    ; EA18
    STA $6D                     ; EA1A
    AND #$01                    ; EA1C
    BNE LEA2E                   ; EA1E
    INC $69                     ; EA20
    LDA $69                     ; EA22
    CMP #$10                    ; EA24
    BCC LEA2E                   ; EA26
    LDA #$00                    ; EA28
    STA $69                     ; EA2A
    INC $65                     ; EA2C
LEA2E:
    PLA                         ; EA2E
    SEC                         ; EA2F
    SBC #$01                    ; EA30
    BNE LE9FE                   ; EA32
    RTS                         ; EA34
BuildMapRowFull:
    JSR MapRowOffset            ; EA35
    LDA #$20                    ; EA38
    STA $10                     ; EA3A
LEA3C:
    JSR MapScreenIndex          ; EA3C
    JSR MapMetatileOffset       ; EA3F
    JSR GetMapMetatile          ; EA42
    LDA $6D                     ; EA45
    AND #$1F                    ; EA47
    TAX                         ; EA49
    LDA ($04),Y                 ; EA4A
    STA $0100,X                 ; EA4C
    JSR SetMetatileAttribute    ; EA4F
    INC $6D                     ; EA52
    LDA $6D                     ; EA54
    AND #$1F                    ; EA56
    STA $6D                     ; EA58
    AND #$01                    ; EA5A
    BNE LEA6C                   ; EA5C
    INC $69                     ; EA5E
    LDA $69                     ; EA60
    CMP #$10                    ; EA62
    BCC LEA6C                   ; EA64
    LDA #$00                    ; EA66
    STA $69                     ; EA68
    INC $65                     ; EA6A
LEA6C:
    DEC $10                     ; EA6C
    BNE LEA3C                   ; EA6E
    LDA $8B                     ; EA70
    ORA #$10                    ; EA72
    STA $8B                     ; EA74
    LDA $6C                     ; EA76
    STA $8C                     ; EA78
    LDA #$00                    ; EA7A
    STA $8D                     ; EA7C
    ASL $8C                     ; EA7E
    ROL $8D                     ; EA80
    ASL $8C                     ; EA82
    ROL $8D                     ; EA84
    ASL $8C                     ; EA86
    ROL $8D                     ; EA88
    ASL $8C                     ; EA8A
    ROL $8D                     ; EA8C
    ASL $8C                     ; EA8E
    ROL $8D                     ; EA90
    LDA $8D                     ; EA92
    CLC                         ; EA94
    ADC #$20                    ; EA95
    STA $8D                     ; EA97
    LDA #$23                    ; EA99
    STA $01                     ; EA9B
    LDA $6C                     ; EA9D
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
    STA $9A                     ; EAB2
    LDA $00                     ; EAB4
    STA $99                     ; EAB6
    LDX #$00                    ; EAB8
LEABA:
    LDA $0160,Y                 ; EABA
    STA $0140,X                 ; EABD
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
    STA $10                     ; EAD0
LEAD2:
    JSR MapScreenIndex          ; EAD2
    JSR MapMetatileOffset       ; EAD5
    JSR GetMapMetatile          ; EAD8
    LDA $6C                     ; EADB
    AND #$1F                    ; EADD
    TAX                         ; EADF
    LDA ($04),Y                 ; EAE0
    STA $0120,X                 ; EAE2
    INY                         ; EAE5
    JSR SetMetatileAttribute_2  ; EAE6
    INC $6C                     ; EAE9
    LDA $6C                     ; EAEB
    CMP #$1E                    ; EAED
    BNE LEAF3                   ; EAEF
    LDA #$00                    ; EAF1
LEAF3:
    STA $6C                     ; EAF3
    AND #$01                    ; EAF5
    BNE LEB07                   ; EAF7
    INC $68                     ; EAF9
    LDA $68                     ; EAFB
    CMP #$10                    ; EAFD
    BCC LEB07                   ; EAFF
    LDA #$00                    ; EB01
    STA $68                     ; EB03
    INC $64                     ; EB05
LEB07:
    DEC $10                     ; EB07
    BNE LEAD2                   ; EB09
    LDA $8B                     ; EB0B
    ORA #$20                    ; EB0D
    STA $8B                     ; EB0F
    LDA $6D                     ; EB11
    STA $8E                     ; EB13
    LDA #$20                    ; EB15
    STA $8F                     ; EB17
    LDA #$23                    ; EB19
    STA $01                     ; EB1B
    LDA $6D                     ; EB1D
    LSR A                       ; EB1F
    LSR A                       ; EB20
    CLC                         ; EB21
    ADC #$C0                    ; EB22
    STA $00                     ; EB24
    LDA #$08                    ; EB26
    STA $0F                     ; EB28
    LDA $6D                     ; EB2A
    LSR A                       ; EB2C
    LSR A                       ; EB2D
    TAY                         ; EB2E
    LDX #$08                    ; EB2F
LEB31:
    LDA $01                     ; EB31
    STA $0140,X                 ; EB33
    INX                         ; EB36
    LDA $00                     ; EB37
    STA $0140,X                 ; EB39
    INX                         ; EB3C
    LDA $0160,Y                 ; EB3D
    STA $0140,X                 ; EB40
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
    LDA $64                     ; EB55
    STA $00                     ; EB57
    LDA $73                     ; EB59
    ASL A                       ; EB5B
    STA $01                     ; EB5C
    JSR Multiply8x8             ; EB5E
    LDA $64                     ; EB61
    STA $03                     ; EB63
    RTS                         ; EB65
MapScreenIndex:
    LDA $02                     ; EB66
    STA $17                     ; EB68
    LDA $64                     ; EB6A
    CMP $03                     ; EB6C
    BEQ MapScreenIndexAddX      ; EB6E
    BCC LEB80                   ; EB70
    LDA $17                     ; EB72
    CLC                         ; EB74
    ADC $73                     ; EB75
    CLC                         ; EB77
    ADC $73                     ; EB78
    STA $17                     ; EB7A
    JSR MapScreenIndexAddX      ; EB7C
    RTS                         ; EB7F
LEB80:
    LDA $17                     ; EB80
    SEC                         ; EB82
    SBC $73                     ; EB83
    SEC                         ; EB85
    SBC $73                     ; EB86
    STA $17                     ; EB88
    JSR MapScreenIndexAddX      ; EB8A
    RTS                         ; EB8D
MapScreenIndexAddX:
    LDA $65                     ; EB8E
    ASL A                       ; EB90
    CLC                         ; EB91
    ADC $17                     ; EB92
    STA $17                     ; EB94
    RTS                         ; EB96
MapMetatileOffset:
    LDA $68                     ; EB97
    ASL A                       ; EB99
    ASL A                       ; EB9A
    ASL A                       ; EB9B
    ASL A                       ; EB9C
    CLC                         ; EB9D
    ADC $69                     ; EB9E
    STA $16                     ; EBA0
    RTS                         ; EBA2
GetMapMetatile:
    LDA $17                     ; EBA3
    TAY                         ; EBA5
    LDA ($76),Y                 ; EBA6
    STA $04                     ; EBA8
    INY                         ; EBAA
    LDA ($76),Y                 ; EBAB
    STA $05                     ; EBAD
    LDY $16                     ; EBAF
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
    ADC $78                     ; EBD5
    STA $04                     ; EBD7
    LDA $05                     ; EBD9
    ADC $79                     ; EBDB
    STA $05                     ; EBDD
    LDA $6C                     ; EBDF
    AND #$01                    ; EBE1
    ASL A                       ; EBE3
    TAY                         ; EBE4
    LDA $6D                     ; EBE5
    AND #$01                    ; EBE7
    BEQ LEBEC                   ; EBE9
    INY                         ; EBEB
LEBEC:
    RTS                         ; EBEC
; library code that never runs (static decode, see tools/libcode.py)
    LDA $17                     ; EBED
    TAY                         ; EBEF
    LDA ($7C),Y                 ; EBF0
    STA $04                     ; EBF2
    INY                         ; EBF4
    LDA ($7C),Y                 ; EBF5
    STA $05                     ; EBF7
    LDY $16                     ; EBF9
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
    ADC $80                     ; EC0E
    STA $04                     ; EC10
    LDA $05                     ; EC12
    ADC $81                     ; EC14
    STA $05                     ; EC16
    LDA $6C                     ; EC18
    AND #$01                    ; EC1A
    ASL A                       ; EC1C
    TAY                         ; EC1D
    LDA $6D                     ; EC1E
    AND #$01                    ; EC20
    BEQ LEC25                   ; EC22
    INY                         ; EC24
LEC25:
    LDA ($04),Y                 ; EC25
    PHA                         ; EC27
    INY                         ; EC28
    LDA ($04),Y                 ; EC29
    PHA                         ; EC2B
    LDA $6C                     ; EC2C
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
    ADC $6D                     ; EC4B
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
    LDA $17                     ; EC61
    TAY                         ; EC63
    LDA ($7C),Y                 ; EC64
    STA $04                     ; EC66
    INY                         ; EC68
    LDA ($7C),Y                 ; EC69
    STA $05                     ; EC6B
    LDY $16                     ; EC6D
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
    ADC $80                     ; EC82
    STA $04                     ; EC84
    LDA $05                     ; EC86
    ADC $81                     ; EC88
    STA $05                     ; EC8A
    LDA $6C                     ; EC8C
    AND #$01                    ; EC8E
    ASL A                       ; EC90
    TAY                         ; EC91
    LDA $6D                     ; EC92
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
    LDA $6C                     ; ECA1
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
    ADC $6D                     ; ECC0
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
    .byte $A5,$8B,$C9,$00,$F0,$63,$C9,$FF,$F0,$5F,$C9,$80,$D0,$5B,$A5,$98
    .byte $85,$30,$20,$28,$D0,$20,$FE,$F0,$20,$78,$EF,$20,$13,$F0,$20,$40
    .byte $ED,$20,$CC,$ED,$A5,$85,$85,$30,$20,$28,$D0,$20,$9B,$EE,$20,$E5
    .byte $EE,$20,$07,$EF,$20,$56,$EF,$A9,$00,$85,$01,$A5,$82,$10,$04,$A9
    .byte $FF,$85,$01,$A5,$90,$18,$65,$82,$85,$90,$A5,$91,$65,$01,$85,$91
    .byte $A9,$00,$85,$01,$A5,$83,$10,$04,$A9,$FF,$85,$01,$A5,$92,$18,$65
    .byte $83,$85,$92,$A5,$93,$65,$01,$85,$93,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $84                     ; ED40
    AND #$01                    ; ED42
    BEQ LED60                   ; ED44
    LDA $83                     ; ED46
    CMP #$80                    ; ED48
    BCS LED60                   ; ED4A
    LDA $1A                     ; ED4C
    CLC                         ; ED4E
    ADC $83                     ; ED4F
    STA $1A                     ; ED51
    LSR A                       ; ED53
    LSR A                       ; ED54
    LSR A                       ; ED55
    CMP $6B                     ; ED56
    BEQ LED60                   ; ED58
    LDA $8B                     ; ED5A
    ORA #$01                    ; ED5C
    STA $8B                     ; ED5E
LED60:
    LDA $84                     ; ED60
    AND #$02                    ; ED62
    BEQ LED80                   ; ED64
    LDA $83                     ; ED66
    CMP #$80                    ; ED68
    BCC LED80                   ; ED6A
    LDA $1A                     ; ED6C
    CLC                         ; ED6E
    ADC $83                     ; ED6F
    STA $1A                     ; ED71
    LSR A                       ; ED73
    LSR A                       ; ED74
    LSR A                       ; ED75
    CMP $6B                     ; ED76
    BEQ LED80                   ; ED78
    LDA $8B                     ; ED7A
    ORA #$02                    ; ED7C
    STA $8B                     ; ED7E
LED80:
    LDA $84                     ; ED80
    AND #$04                    ; ED82
    BEQ LEDA6                   ; ED84
    LDA $82                     ; ED86
    CMP #$80                    ; ED88
    BCS LEDA6                   ; ED8A
    LDA $1B                     ; ED8C
    CLC                         ; ED8E
    ADC $82                     ; ED8F
    CMP #$F0                    ; ED91
    BCC LED97                   ; ED93
    LDA #$00                    ; ED95
LED97:
    STA $1B                     ; ED97
    LSR A                       ; ED99
    LSR A                       ; ED9A
    LSR A                       ; ED9B
    CMP $6A                     ; ED9C
    BEQ LEDA6                   ; ED9E
    LDA $8B                     ; EDA0
    ORA #$04                    ; EDA2
    STA $8B                     ; EDA4
LEDA6:
    LDA $84                     ; EDA6
    AND #$08                    ; EDA8
    BEQ LEDCB                   ; EDAA
    LDA $82                     ; EDAC
    CMP #$80                    ; EDAE
    BCC LEDCB                   ; EDB0
    LDA $1B                     ; EDB2
    CLC                         ; EDB4
    ADC $82                     ; EDB5
    BCS LEDBC                   ; EDB7
    SEC                         ; EDB9
    SBC #$10                    ; EDBA
LEDBC:
    STA $1B                     ; EDBC
    LSR A                       ; EDBE
    LSR A                       ; EDBF
    LSR A                       ; EDC0
    CMP $6A                     ; EDC1
    BEQ LEDCB                   ; EDC3
    LDA $8B                     ; EDC5
    ORA #$08                    ; EDC7
    STA $8B                     ; EDC9
LEDCB:
    RTS                         ; EDCB
; library code that never runs (static decode, see tools/libcode.py)
    LDA $8B                     ; EDCC
    AND #$01                    ; EDCE
    BEQ LEDFC                   ; EDD0
    INC $6B                     ; EDD2
    LDA $6B                     ; EDD4
    AND #$1F                    ; EDD6
    STA $6B                     ; EDD8
    AND #$01                    ; EDDA
    BNE LEDFC                   ; EDDC
    INC $67                     ; EDDE
    LDA $67                     ; EDE0
    CMP #$10                    ; EDE2
    BCC LEDFC                   ; EDE4
    LDA #$00                    ; EDE6
    STA $67                     ; EDE8
    INC $63                     ; EDEA
    LDA $9B                     ; EDEC
    AND #$40                    ; EDEE
    BEQ LEDFC                   ; EDF0
    LDA $63                     ; EDF2
    CMP $73                     ; EDF4
    BNE LEDFC                   ; EDF6
    LDA #$00                    ; EDF8
    STA $63                     ; EDFA
LEDFC:
    LDA $8B                     ; EDFC
    AND #$02                    ; EDFE
    BEQ LEE2F                   ; EE00
    DEC $6B                     ; EE02
    LDA $6B                     ; EE04
    AND #$1F                    ; EE06
    STA $6B                     ; EE08
    AND #$01                    ; EE0A
    BEQ LEE2F                   ; EE0C
    DEC $67                     ; EE0E
    LDA $67                     ; EE10
    CMP #$FF                    ; EE12
    BCC LEE2F                   ; EE14
    LDA #$0F                    ; EE16
    STA $67                     ; EE18
    DEC $63                     ; EE1A
    LDA $9B                     ; EE1C
    AND #$40                    ; EE1E
    BEQ LEE2F                   ; EE20
    LDA $63                     ; EE22
    CMP #$FF                    ; EE24
    BNE LEE2F                   ; EE26
    LDA $73                     ; EE28
    SEC                         ; EE2A
    SBC #$01                    ; EE2B
    STA $63                     ; EE2D
LEE2F:
    LDA $8B                     ; EE2F
    AND #$04                    ; EE31
    BEQ LEE63                   ; EE33
    INC $6A                     ; EE35
    LDA $6A                     ; EE37
    CMP #$1E                    ; EE39
    BNE LEE3F                   ; EE3B
    LDA #$00                    ; EE3D
LEE3F:
    STA $6A                     ; EE3F
    AND #$01                    ; EE41
    BNE LEE63                   ; EE43
    INC $66                     ; EE45
    LDA $66                     ; EE47
    CMP #$10                    ; EE49
    BCC LEE63                   ; EE4B
    LDA #$00                    ; EE4D
    STA $66                     ; EE4F
    INC $62                     ; EE51
    LDA $9B                     ; EE53
    AND #$80                    ; EE55
    BEQ LEE63                   ; EE57
    LDA $62                     ; EE59
    CMP $72                     ; EE5B
    BNE LEE63                   ; EE5D
    LDA #$00                    ; EE5F
    STA $62                     ; EE61
LEE63:
    LDA $8B                     ; EE63
    AND #$08                    ; EE65
    BEQ LEE9A                   ; EE67
    DEC $6A                     ; EE69
    LDA $6A                     ; EE6B
    CMP #$FF                    ; EE6D
    BNE LEE73                   ; EE6F
    LDA #$1D                    ; EE71
LEE73:
    STA $6A                     ; EE73
    AND #$01                    ; EE75
    BEQ LEE9A                   ; EE77
    DEC $66                     ; EE79
    LDA $66                     ; EE7B
    CMP #$FF                    ; EE7D
    BCC LEE9A                   ; EE7F
    LDA #$0F                    ; EE81
    STA $66                     ; EE83
    DEC $62                     ; EE85
    LDA $9B                     ; EE87
    AND #$80                    ; EE89
    BEQ LEE9A                   ; EE8B
    LDA $62                     ; EE8D
    CMP #$FF                    ; EE8F
    BNE LEE9A                   ; EE91
    LDA $72                     ; EE93
    SEC                         ; EE95
    SBC #$01                    ; EE96
    STA $62                     ; EE98
LEE9A:
    RTS                         ; EE9A
    .byte $A5,$8B,$29,$01,$F0,$43,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$18,$69,$1F,$29
    .byte $1F,$85,$6D,$A5,$6D,$49,$01,$29,$01,$18,$65,$69,$18,$69,$0F,$C9
    .byte $10,$90,$11,$E6,$65,$48,$A5,$65,$C5,$73,$D0,$04,$A9,$00,$85,$65
    .byte $68,$38,$E9,$10,$85,$69,$20,$CB,$EA,$60,$A5,$8B,$29,$02,$F0,$1B
    .byte $A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69
    .byte $A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20,$CB,$EA,$60,$A5,$8B,$29,$04
    .byte $F0,$48,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67
    .byte $85,$69,$A5,$6A,$18,$69,$1D,$C9,$1E,$90,$03,$38,$E9,$1E,$85,$6C
    .byte $A5,$6C,$49,$01,$29,$01,$18,$65,$68,$18,$69,$0E,$C9,$10,$90,$11
    .byte $E6,$64,$48,$A5,$64,$C5,$72,$D0,$04,$A9,$00,$85,$64,$68,$38,$E9
    .byte $10,$85,$68,$A5,$6B,$85,$6D,$20,$35,$EA,$60,$A5,$8B,$29,$08,$F0
    .byte $1B,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85
    .byte $69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20,$35,$EA,$60,$A5,$9B,$29
    .byte $40,$D0,$3D,$A5,$83,$C9,$80,$B0,$19,$A9,$10,$85,$0F,$20,$5B,$F1
    .byte $90,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$01,$D0,$04,$A9,$00
    .byte $85,$83,$A5,$83,$C9,$80,$90,$18,$A5,$63,$D0,$14,$A5,$67,$D0,$10
    .byte $A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$02,$D0,$04,$A9,$00,$85,$83
    .byte $A5,$9B,$29,$80,$D0,$3D,$A5,$82,$C9,$80,$B0,$19,$A9,$0F,$85,$0F
    .byte $20,$97,$F1,$90,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84,$29,$04,$D0
    .byte $04,$A9,$00,$85,$82,$A5,$82,$C9,$80,$90,$18,$A5,$62,$D0,$14,$A5
    .byte $66,$D0,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84,$29,$08,$D0,$04,$A9
    .byte $00,$85,$82,$60,$A5,$64,$85,$00,$A5,$73,$85,$01,$20,$48,$D3,$A5
    .byte $02,$18,$65,$65,$A8,$B1,$7E,$60,$A5,$9B,$29,$40,$D0,$6F,$A5,$83
    .byte $C9,$80,$B0,$33,$A5,$6D,$29,$01,$F0,$2D,$A5,$1A,$18,$65,$83,$4A
    .byte $4A,$4A,$C5,$6D,$F0,$21,$A9,$11,$85,$0F,$20,$5B,$F1,$B0,$0F,$A5
    .byte $69,$C9,$0F,$90,$12,$E6,$65,$20,$FF,$EF,$29,$01,$D0,$09,$A9,$08
    .byte $38,$E5,$1A,$29,$07,$85,$83,$A5,$83,$C9,$80,$90,$30,$A5,$6D,$29
    .byte $01,$D0,$2A,$A5,$1A,$18,$65,$83,$4A,$4A,$4A,$C5,$6D,$F0,$1E,$A5
    .byte $65,$05,$69,$F0,$0D,$A5,$69,$D0,$14,$C6,$65,$20,$FF,$EF,$29,$02
    .byte $D0,$0B,$A5,$1A,$29,$07,$49,$FF,$18,$69,$01,$85,$83,$A5,$9B,$29
    .byte $80,$D0,$6F,$A5,$82,$C9,$80,$B0,$33,$A5,$6C,$29,$01,$F0,$2D,$A5
    .byte $1B,$18,$65,$82,$4A,$4A,$4A,$C5,$6C,$F0,$21,$A9,$10,$85,$0F,$20
    .byte $97,$F1,$B0,$0F,$A5,$68,$C9,$0E,$90,$12,$E6,$64,$20,$FF,$EF,$29
    .byte $04,$D0,$09,$A9,$08,$38,$E5,$1B,$29,$07,$85,$82,$A5,$82,$C9,$80
    .byte $90,$30,$A5,$6C,$29,$01,$D0,$2A,$A5,$1B,$18,$65,$82,$4A,$4A,$4A
    .byte $C5,$6C,$F0,$1E,$A5,$64,$05,$68,$F0,$0D,$A5,$68,$D0,$14,$C6,$64
    .byte $20,$FF,$EF,$29,$08,$D0,$0B,$A5,$1B,$29,$07,$49,$FF,$18,$69,$01
    .byte $85,$82,$60,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5
    .byte $67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$A5,$84,$29,$80,$D0
    .byte $3E,$A5,$68,$D0,$1B,$A5,$6C,$29,$01,$D0,$15,$A5,$1B,$29,$07,$D0
    .byte $0F,$A5,$84,$29,$03,$85,$84,$20,$FF,$EF,$29,$0C,$05,$84,$85,$84
    .byte $A5,$69,$D0,$1B,$A5,$6D,$29,$01,$D0,$15,$A5,$1A,$29,$07,$D0,$0F
    .byte $A5,$84,$29,$0C,$85,$84,$20,$FF,$EF,$29,$03,$05,$84,$85,$84,$60
    .byte $A5,$63,$85,$00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18,$65,$67,$85,$00,$A5
    .byte $01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00,$A5,$01,$69,$00
    .byte $85,$01,$A5,$00,$38,$E5,$94,$A5,$01,$E5,$95,$60,$A5,$62,$85,$00
    .byte $A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$A5,$00,$18,$65,$66,$85,$00,$A5,$01,$69,$00,$85
    .byte $01,$A5,$00,$18,$65,$0F,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00
    .byte $38,$E5,$74,$A5,$01,$E5,$75,$60
SetMetatileAttribute:
    LDA $6C                     ; F1D3
    AND #$1C                    ; F1D5
    ASL A                       ; F1D7
    ASL A                       ; F1D8
    ASL A                       ; F1D9
    ORA $6D                     ; F1DA
    LSR A                       ; F1DC
    LSR A                       ; F1DD
    TAX                         ; F1DE
    LDA $6D                     ; F1DF
    AND #$02                    ; F1E1
    LSR A                       ; F1E3
    LSR A                       ; F1E4
    PHP                         ; F1E5
    LDA $6C                     ; F1E6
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
    LDA $0160,X                 ; F1F5
    AND LF241,Y                 ; F1F8
    ORA LF231,Y                 ; F1FB
    STA $0160,X                 ; F1FE
    RTS                         ; F201
SetMetatileAttribute_2:
    LDA $6C                     ; F202
    AND #$1C                    ; F204
    ASL A                       ; F206
    ASL A                       ; F207
    ASL A                       ; F208
    ORA $6D                     ; F209
    LSR A                       ; F20B
    LSR A                       ; F20C
    TAX                         ; F20D
    LDA $6D                     ; F20E
    AND #$02                    ; F210
    LSR A                       ; F212
    LSR A                       ; F213
    PHP                         ; F214
    LDA $6C                     ; F215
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
    LDA $0160,X                 ; F224
    AND LF241,Y                 ; F227
    ORA LF231,Y                 ; F22A
    STA $0160,X                 ; F22D
    RTS                         ; F230
LF231:
; data region $07F231-$07F240 (table): attribute ORA mask table, 16 entries, read by ORA $F231,Y at $F1FB with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF241:
; data region $07F241-$07F250 (table): attribute AND mask table, 16 entries, read by AND $F241,Y at $F1F8 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
    .byte $A5,$30,$48,$A5,$98,$85,$30,$20,$28,$D0,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$48,$D3,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$7C,$85,$04
    .byte $C8,$B1,$7C,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65,$80,$85,$04,$A5,$05,$65,$81
    .byte $85,$05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$28,$D0,$98,$60
    .byte $A5,$30,$48,$A5,$85,$85,$30,$20,$28,$D0,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$48,$D3,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$76,$85,$04
    .byte $C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$28,$D0,$98,$60
    .byte $A5,$30,$48,$A5,$85,$85,$30,$20,$28,$D0,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$48,$D3,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$76,$85,$04
    .byte $C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$85,$0F,$A9,$00,$85,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$0F,$85,$04,$A5,$05
    .byte $69,$00,$85,$05,$A5,$04,$18,$65,$78,$85,$04,$A5,$05,$65,$79,$85
    .byte $05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A
    .byte $18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$28,$D0,$98,$60,$A9
    .byte $00,$85,$0F,$A5,$12,$18,$65,$1B,$38,$E5,$90,$4A,$4A,$4A,$85,$12
    .byte $A5,$14,$18,$65,$1A,$38,$E5,$92,$4A,$4A,$4A,$85,$14,$A9,$00,$85
    .byte $13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26
    .byte $13,$06,$12,$26,$13,$A5,$12,$18,$65,$14,$85,$12,$A5,$13,$18,$69
    .byte $20,$85,$13,$A6,$2D,$A5,$13,$9D,$00,$03,$E8,$A5,$12,$9D,$00,$03
    .byte $E8,$A9,$00,$09,$40,$9D,$00,$03,$E8,$A5,$0F,$9D,$00,$03,$E8,$86
    .byte $2D,$60
    LDA $3E                     ; F3E3
    ORA #$20                    ; F3E5
    STA $3E                     ; F3E7
    LDX #$00                    ; F3E9
    STX $16                     ; F3EB
LF3ED:
    LDX $16                     ; F3ED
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
    SBC $90                     ; F408
    STA $6048,X                 ; F40A
    LDA $6028,X                 ; F40D
    SBC $91                     ; F410
    BNE LF443                   ; F412
    LDA $6038,X                 ; F414
    SEC                         ; F417
    SBC $92                     ; F418
    STA $6050,X                 ; F41A
    LDA $6040,X                 ; F41D
    SBC $93                     ; F420
    BNE LF443                   ; F422
LF424:
    LDA $6048,X                 ; F424
    STA $AF                     ; F427
    LDA $6050,X                 ; F429
    STA $B1                     ; F42C
    LDA $6060,X                 ; F42E
    STA $B4                     ; F431
    LDA $6160,X                 ; F433
    STA $B9                     ; F436
    LDA $6158,X                 ; F438
    STA $30                     ; F43B
    JSR MapRom8000              ; F43D
    JSR DrawObject              ; F440
LF443:
    LDX $16                     ; F443
    INX                         ; F445
    STX $16                     ; F446
    CPX #$08                    ; F448
    BNE LF3ED                   ; F44A
    LDA $3E                     ; F44C
    AND #$DF                    ; F44E
    STA $3E                     ; F450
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
    LDA $24                     ; F4DF
    AND #$08                    ; F4E1
    BEQ LF4F0                   ; F4E3
    LDA $48                     ; F4E5
    ASL A                       ; F4E7
    CLC                         ; F4E8
    ADC #$0C                    ; F4E9
    CLC                         ; F4EB
    ADC $00                     ; F4EC
    STA $00                     ; F4EE
LF4F0:
    LDA $24                     ; F4F0
    AND #$08                    ; F4F2
    BNE LF504                   ; F4F4
    LDA $48                     ; F4F6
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
    LDA $B9                     ; F504
    AND #$07                    ; F506
    STA $01                     ; F508
    LDA $B9                     ; F50A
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
    STA a:$0043,Y               ; F517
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
    STA $0400,X                 ; F554
    INX                         ; F557
    LDA ($00),Y                 ; F558
    INY                         ; F55A
    STA $0400,X                 ; F55B
    INX                         ; F55E
    LDA ($00),Y                 ; F55F
    INY                         ; F561
    STA $0400,X                 ; F562
    INX                         ; F565
    TXA                         ; F566
    SEC                         ; F567
    SBC #$04                    ; F568
    CLC                         ; F56A
    ADC #$20                    ; F56B
    TAX                         ; F56D
    LDA ($00),Y                 ; F56E
    INY                         ; F570
    STA $0400,X                 ; F571
    INX                         ; F574
    LDA ($00),Y                 ; F575
    INY                         ; F577
    STA $0400,X                 ; F578
    INX                         ; F57B
    LDA ($00),Y                 ; F57C
    INY                         ; F57E
    STA $0400,X                 ; F57F
    INX                         ; F582
    LDA ($00),Y                 ; F583
    INY                         ; F585
    STA $0400,X                 ; F586
    INX                         ; F589
    TXA                         ; F58A
    SEC                         ; F58B
    SBC #$04                    ; F58C
    CLC                         ; F58E
    ADC #$20                    ; F58F
    TAX                         ; F591
    LDA ($00),Y                 ; F592
    INY                         ; F594
    STA $0400,X                 ; F595
    INX                         ; F598
    LDA ($00),Y                 ; F599
    INY                         ; F59B
    STA $0400,X                 ; F59C
    INX                         ; F59F
    LDA ($00),Y                 ; F5A0
    INY                         ; F5A2
    STA $0400,X                 ; F5A3
    INX                         ; F5A6
    LDA ($00),Y                 ; F5A7
    INY                         ; F5A9
    STA $0400,X                 ; F5AA
    INX                         ; F5AD
    TXA                         ; F5AE
    SEC                         ; F5AF
    SBC #$04                    ; F5B0
    CLC                         ; F5B2
    ADC #$20                    ; F5B3
    TAX                         ; F5B5
    LDA ($00),Y                 ; F5B6
    INY                         ; F5B8
    STA $0400,X                 ; F5B9
    INX                         ; F5BC
    LDA ($00),Y                 ; F5BD
    INY                         ; F5BF
    STA $0400,X                 ; F5C0
    INX                         ; F5C3
    LDA ($00),Y                 ; F5C4
    INY                         ; F5C6
    STA $0400,X                 ; F5C7
    INX                         ; F5CA
    LDA ($00),Y                 ; F5CB
    INY                         ; F5CD
    STA $0400,X                 ; F5CE
    INX                         ; F5D1
SetObjectPalettesLoop:
    LDY $03                     ; F5D2
    CPY #$0A                    ; F5D4
    BEQ LF5DB                   ; F5D6
    JMP SetObjectPalettesNext   ; F5D8
LF5DB:
    LDX $16                     ; F5DB
    RTS                         ; F5DD
DrawSpriteRecord:
    LDY #$13                    ; F5DE
    LDA ($04),Y                 ; F5E0
    STA $06                     ; F5E2
    INY                         ; F5E4
LF5E5:
    LDX $38                     ; F5E5
    LDA ($04),Y                 ; F5E7
    CLC                         ; F5E9
    ADC $AF                     ; F5EA
    STA $0200,X                 ; F5EC
    INY                         ; F5EF
    LDA ($04),Y                 ; F5F0
    CLC                         ; F5F2
    ADC $B1                     ; F5F3
    STA $0203,X                 ; F5F5
    INY                         ; F5F8
    LDA $B9                     ; F5F9
    AND #$F0                    ; F5FB
    CLC                         ; F5FD
    ADC ($04),Y                 ; F5FE
    STA $0201,X                 ; F600
    INY                         ; F603
    LDA $B4                     ; F604
    AND #$21                    ; F606
    EOR ($04),Y                 ; F608
    STA $0202,X                 ; F60A
    INY                         ; F60D
    LDA $B1                     ; F60E
    SEC                         ; F610
    SBC $0203,X                 ; F611
    BCS LF618                   ; F614
    EOR #$FF                    ; F616
LF618:
    CMP #$80                    ; F618
    BCC LF621                   ; F61A
    LDA #$F4                    ; F61C
    STA $0200,X                 ; F61E
LF621:
    LDA $38                     ; F621
    CLC                         ; F623
    ADC #$C4                    ; F624
    STA $38                     ; F626
    DEC $06                     ; F628
    BNE LF5E5                   ; F62A
    RTS                         ; F62C
ClrACTFun:
    LDA #$F8                    ; F62D
    STA $0200                   ; F62F
    STA $0204                   ; F632
    STA $0208                   ; F635
    STA $020C                   ; F638
    STA $0210                   ; F63B
    STA $0214                   ; F63E
    STA $0218                   ; F641
    STA $021C                   ; F644
    STA $0220                   ; F647
    STA $0224                   ; F64A
    STA $0228                   ; F64D
    STA $022C                   ; F650
    STA $0230                   ; F653
    STA $0234                   ; F656
    STA $0238                   ; F659
    STA $023C                   ; F65C
    STA $0240                   ; F65F
    STA $0244                   ; F662
    STA $0248                   ; F665
    STA $024C                   ; F668
    STA $0250                   ; F66B
    STA $0254                   ; F66E
    STA $0258                   ; F671
    STA $025C                   ; F674
    STA $0260                   ; F677
    STA $0264                   ; F67A
    STA $0268                   ; F67D
    STA $026C                   ; F680
    STA $0270                   ; F683
    STA $0274                   ; F686
    STA $0278                   ; F689
    STA $027C                   ; F68C
    STA $0280                   ; F68F
    STA $0284                   ; F692
    STA $0288                   ; F695
    STA $028C                   ; F698
    STA $0290                   ; F69B
    STA $0294                   ; F69E
    STA $0298                   ; F6A1
    STA $029C                   ; F6A4
    STA $02A0                   ; F6A7
    STA $02A4                   ; F6AA
    STA $02A8                   ; F6AD
    STA $02AC                   ; F6B0
    STA $02B0                   ; F6B3
    STA $02B4                   ; F6B6
    STA $02B8                   ; F6B9
    STA $02BC                   ; F6BC
    STA $02C0                   ; F6BF
    STA $02C4                   ; F6C2
    STA $02C8                   ; F6C5
    STA $02CC                   ; F6C8
    STA $02D0                   ; F6CB
    STA $02D4                   ; F6CE
    STA $02D8                   ; F6D1
    STA $02DC                   ; F6D4
    STA $02E0                   ; F6D7
    STA $02E4                   ; F6DA
    STA $02E8                   ; F6DD
    STA $02EC                   ; F6E0
    STA $02F0                   ; F6E3
    STA $02F4                   ; F6E6
    STA $02F8                   ; F6E9
    STA $02FC                   ; F6EC
    LDA $38                     ; F6EF
    CLC                         ; F6F1
    ADC #$4C                    ; F6F2
    STA $38                     ; F6F4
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
    .byte $20,$20,$F7,$20,$28,$F7,$20,$30,$F7,$20,$38,$F7,$60,$A0,$00,$A2
    .byte $00,$20,$40,$F7,$60,$A0,$10,$A2,$04,$20,$40,$F7,$60,$A0,$20,$A2
    .byte $08,$20,$40,$F7,$60,$A0,$30,$A2,$0C,$20,$40,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F740
    STA $0410,X                 ; F742
    INY                         ; F745
    LDA ($04),Y                 ; F746
    STA $0411,X                 ; F748
    INY                         ; F74B
    LDA ($04),Y                 ; F74C
    STA $0412,X                 ; F74E
    INY                         ; F751
    LDA ($04),Y                 ; F752
    STA $0413,X                 ; F754
    INY                         ; F757
    LDA ($04),Y                 ; F758
    STA $0430,X                 ; F75A
    INY                         ; F75D
    LDA ($04),Y                 ; F75E
    STA $0431,X                 ; F760
    INY                         ; F763
    LDA ($04),Y                 ; F764
    STA $0432,X                 ; F766
    INY                         ; F769
    LDA ($04),Y                 ; F76A
    STA $0433,X                 ; F76C
    INY                         ; F76F
    LDA ($04),Y                 ; F770
    STA $0450,X                 ; F772
    INY                         ; F775
    LDA ($04),Y                 ; F776
    STA $0451,X                 ; F778
    INY                         ; F77B
    LDA ($04),Y                 ; F77C
    STA $0452,X                 ; F77E
    INY                         ; F781
    LDA ($04),Y                 ; F782
    STA $0453,X                 ; F784
    INY                         ; F787
    LDA ($04),Y                 ; F788
    STA $0470,X                 ; F78A
    INY                         ; F78D
    LDA ($04),Y                 ; F78E
    STA $0471,X                 ; F790
    INY                         ; F793
    LDA ($04),Y                 ; F794
    STA $0472,X                 ; F796
    INY                         ; F799
    LDA ($04),Y                 ; F79A
    STA $0473,X                 ; F79C
    LDA $0400,X                 ; F79F
    STA $0410,X                 ; F7A2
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
    STA $0100,X                 ; F80A
    STA $0200,X                 ; F80D
    STA $0300,X                 ; F810
    STA $0400,X                 ; F813
    STA $0500,X                 ; F816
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
    STA $0FF0                   ; F845
    STA $0FF1                   ; F848
    STA $0FF2                   ; F84B
    STA $0FF3                   ; F84E
    LDA #$00                    ; F851
    STA $0FF4                   ; F853
    LDA #$00                    ; F856
    STA $0FF5                   ; F858
    LDA #$30                    ; F85B
    STA $0FF6                   ; F85D
    LDA #$2A                    ; F860
    STA $0FF7                   ; F862
    LDA #$0C                    ; F865
    STA $48                     ; F867
    LDA #$00                    ; F869
    STA SND_CHN                 ; F86B
    LDA #<LF8DB                 ; F86E
    STA $3C                     ; F870
    LDA #>LF8DB                 ; F872
    STA $3D                     ; F874
    LDA #<LF96E                 ; F876
    STA $3A                     ; F878
    LDA #>LF96E                 ; F87A
    STA $3B                     ; F87C
    LDA #$00                    ; F87E
    STA $47                     ; F880
    LDA #$FF                    ; F882
    STA $1F                     ; F884
    LDA #$80                    ; F886
    STA PPUCTRL                 ; F888
    LDA #$1E                    ; F88B
    STA PPUMASK                 ; F88D
    CLI                         ; F890
MainLoop:
    LDA #$80                    ; F891
    STA $3E                     ; F893
    LDA #$88                    ; F895
    STA $18                     ; F897
    LDA #$00                    ; F899
    STA $19                     ; F89B
    LDA #$FE                    ; F89D
    STA $05CD                   ; F89F
    JSR ClrACTFun               ; F8A2
    JSR MenuMain                ; F8A5
    LDA $3E                     ; F8A8
    AND #$7F                    ; F8AA
    STA $3E                     ; F8AC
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
    LDA $30                     ; F8BD
    PHA                         ; F8BF
    LDA #$3C                    ; F8C0
    STA $30                     ; F8C2
    JSR MapRom8000              ; F8C4
    JSR UpdateSound             ; F8C7
    PLA                         ; F8CA
    STA $30                     ; F8CB
    JSR MapRom8000              ; F8CD
    PLA                         ; F8D0
    TAY                         ; F8D1
    PLA                         ; F8D2
    TAX                         ; F8D3
    PLA                         ; F8D4
    PLP                         ; F8D5
    RTI                         ; F8D6
JmpNMIFunPtr:
    JMP ($003C)                 ; F8D7
    .byte $60
LF8DB:
    LDA PPUSTATUS               ; F8DB
    LDA #$00                    ; F8DE
    STA $29                     ; F8E0
    STA $2A                     ; F8E2
    STA $2B                     ; F8E4
    JSR RestartIrqTimer         ; F8E6
    LDA $1E                     ; F8E9
    STA VT_4106                 ; F8EB
    LDA $18                     ; F8EE
    AND #$7F                    ; F8F0
    STA PPUCTRL                 ; F8F2
    LDA $19                     ; F8F5
    AND #$E7                    ; F8F7
    STA PPUMASK                 ; F8F9
    LDA $3E                     ; F8FC
    AND #$80                    ; F8FE
    BNE LF939                   ; F900
    LDA $26                     ; F902
    CLC                         ; F904
    ADC #$01                    ; F905
    STA $26                     ; F907
    LDA $27                     ; F909
    ADC #$00                    ; F90B
    STA $27                     ; F90D
    LDA $28                     ; F90F
    ADC #$00                    ; F911
    STA $28                     ; F913
    JSR WriteChrBanks           ; F915
    JSR UploadMapRow            ; F918
    JSR UploadMapColumn         ; F91B
    JSR FlushVramQueue          ; F91E
    LDA $3E                     ; F921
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
    LDA $1A                     ; F939
    STA PPUSCROLL               ; F93B
    LDA $1B                     ; F93E
    STA PPUSCROLL               ; F940
    LDA $24                     ; F943
    STA VT_GFXCTRL1             ; F945
    LDA $25                     ; F948
    STA VT_CHR_VA18             ; F94A
    LDA $18                     ; F94D
    ORA #$80                    ; F94F
    STA PPUCTRL                 ; F951
    LDA $19                     ; F954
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
    JMP ($003A)                 ; F96A
    .byte $60
LF96E:
    LDY #$0A                    ; F96E
LF970:
    DEY                         ; F970
    BNE LF970                   ; F971
    LDA #$00                    ; F973
    STA VT_TIMER_IRQOFF         ; F975
    LDA $1C                     ; F978
    STA PPUADDR                 ; F97A
    LDA $1D                     ; F97D
    STA PPUADDR                 ; F97F
    LDA $22                     ; F982
    STA PPUSCROLL               ; F984
    LDA $23                     ; F987
    STA PPUSCROLL               ; F989
    LDA $20                     ; F98C
    STA PPUCTRL                 ; F98E
    LDA $21                     ; F991
    STA PPUMASK                 ; F993
    RTS                         ; F996
    .incbin "baserom.bin", $07F997, $0663   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
