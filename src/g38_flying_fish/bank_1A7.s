; Flying Fish -- bank $1A7, file $34E000-$34FFFF, CPU $E000-$FFFF
; code 4103 bytes, CPU data 40, graphics 0, untouched 5381
.segment "BANK_1A7"

    .byte $0E
LE001:
; data region $34E001-$34E006 (table): six launch bytes pushed before the return-to-menu stub (LDA $E001,Y ... with Y = $00 set at $E007)
    .byte $00
LE002:
    .byte $00
LE003:
    .byte $00
LE004:
    .byte $00
LE005:
    .byte $00
LE006:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; E007
    CLD                         ; E009
    SEI                         ; E00A
    LDX #$FF                    ; E00B
    TXS                         ; E00D
    LDA #$00                    ; E00E
    STA PPUCTRL                 ; E010
    STA PPUMASK                 ; E013
    STA PPUSCROLL               ; E016
    STA PPUSCROLL               ; E019
    STA VT_TIMER_IRQOFF         ; E01C
    LDA #$00                    ; E01F
    STA SND_CHN                 ; E021
    LDA #$C0                    ; E024
    STA JOY2                    ; E026
LE029:
    LDA PPUSTATUS               ; E029
    BMI LE029                   ; E02C
LE02E:
    LDA PPUSTATUS               ; E02E
    BPL LE02E                   ; E031
    LDA #$3F                    ; E033
    STA PPUADDR                 ; E035
    LDA #$00                    ; E038
    STA PPUADDR                 ; E03A
    LDX #$00                    ; E03D
LE03F:
    LDA #$0E                    ; E03F
    STA PPUDATA                 ; E041
    INX                         ; E044
    BNE LE03F                   ; E045
    TYA                         ; E047
    PHA                         ; E048
    LDA LE001,Y                 ; E049
    PHA                         ; E04C
    LDA LE002,Y                 ; E04D
    PHA                         ; E050
    LDA LE003,Y                 ; E051
    PHA                         ; E054
    LDA LE004,Y                 ; E055
    PHA                         ; E058
    LDA LE005,Y                 ; E059
    PHA                         ; E05C
    LDA LE006,Y                 ; E05D
    PHA                         ; E060
    LDX #$00                    ; E061
LE063:
    LDA LE075,X                 ; E063
    STA $0100,X                 ; E066
    INX                         ; E069
    TXA                         ; E06A
    CLC                         ; E06B
    ADC #$75                    ; E06C
    CMP #$A1                    ; E06E
    BNE LE063                   ; E070
    JMP $0100                   ; E072
LE075:
; data region $34E075-$34E0A0 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $E061 (X = 0 to $2B, LDA $E075,X) and run there by JMP $0100
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$A9,$FF,$85,$0D
    .byte $60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D,$BD,$00,$06,$E6
    .byte $0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60,$A4,$0D,$B9,$00,$06
    .byte $E6,$0D,$60
RandomNext:
    LDA RandomSeed              ; E0C8
    ASL A                       ; E0CA
    ASL A                       ; E0CB
    STA $0F                     ; E0CC
    ASL A                       ; E0CE
    ASL A                       ; E0CF
    CLC                         ; E0D0
    ADC $0F                     ; E0D1
    SEC                         ; E0D3
    ADC RandomSeed              ; E0D4
    STA RandomSeed              ; E0D6
    RTS                         ; E0D8
CopyMemory:
    LDY #$00                    ; E0D9
LE0DB:
    LDA ($04),Y                 ; E0DB
    STA ($02),Y                 ; E0DD
    LDA $04                     ; E0DF
    CLC                         ; E0E1
    ADC #$01                    ; E0E2
    STA $04                     ; E0E4
    LDA $05                     ; E0E6
    ADC #$00                    ; E0E8
    STA $05                     ; E0EA
    LDA $02                     ; E0EC
    CLC                         ; E0EE
    ADC #$01                    ; E0EF
    STA $02                     ; E0F1
    LDA $03                     ; E0F3
    ADC #$00                    ; E0F5
    STA $03                     ; E0F7
    LDA $06                     ; E0F9
    SEC                         ; E0FB
    SBC #$01                    ; E0FC
    STA $06                     ; E0FE
    LDA $07                     ; E100
    SBC #$00                    ; E102
    STA $07                     ; E104
    LDA $06                     ; E106
    ORA $07                     ; E108
    BNE LE0DB                   ; E10A
    RTS                         ; E10C
FillMemory:
    LDY #$00                    ; E10D
LE10F:
    LDA $00                     ; E10F
    STA ($02),Y                 ; E111
    LDA $02                     ; E113
    CLC                         ; E115
    ADC #$01                    ; E116
    STA $02                     ; E118
    LDA $03                     ; E11A
    ADC #$00                    ; E11C
    STA $03                     ; E11E
    LDA $06                     ; E120
    SEC                         ; E122
    SBC #$01                    ; E123
    STA $06                     ; E125
    LDA $07                     ; E127
    SBC #$00                    ; E129
    STA $07                     ; E12B
    LDA $06                     ; E12D
    ORA $07                     ; E12F
    BNE LE10F                   ; E131
    RTS                         ; E133
WaitNMI:
    LDA FrameCounter            ; E134
LE136:
    CMP FrameCounter            ; E136
    BEQ LE136                   ; E138
    RTS                         ; E13A
WaitVBlankStart:
    LDA PPUSTATUS               ; E13B
    BMI WaitVBlankStart         ; E13E
LE140:
    LDA PPUSTATUS               ; E140
    BPL LE140                   ; E143
    RTS                         ; E145
WaitVBlankEnd:
; same code as the kernel's WaitVBlankEnd: waits for PPUSTATUS bit 7 set, then for it clear
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
UploadPalette:
    LDA PPUCTRL_Shadow          ; E151
    AND #$7F                    ; E153
    AND #$FB                    ; E155
    STA PPUCTRL                 ; E157
    LDA #$3F                    ; E15A
    STA PPUADDR                 ; E15C
    LDA #$00                    ; E15F
    STA PPUADDR                 ; E161
    LDA #$0F                    ; E164
    STA VT_DMACTRL              ; E166
    LDA #$04                    ; E169
    STA OAMDMA                  ; E16B
    RTS                         ; E16E
UploadPaletteAlt:
    LDA PPUCTRL_Shadow          ; E16F
    AND #$7F                    ; E171
    AND #$FB                    ; E173
    STA PPUCTRL                 ; E175
    LDA #$3F                    ; E178
    STA PPUADDR                 ; E17A
    LDA #$01                    ; E17D
    STA PPUADDR                 ; E17F
    LDA #$0F                    ; E182
    STA VT_DMACTRL              ; E184
    LDA #$04                    ; E187
    STA OAMDMA                  ; E189
    LDA #$3F                    ; E18C
    STA PPUADDR                 ; E18E
    LDA #$FF                    ; E191
    STA PPUADDR                 ; E193
    LDA $04FF                   ; E196
    STA PPUDATA                 ; E199
    RTS                         ; E19C
FlushVramQueue:
    LDY VramQueueRead           ; E19D
    CPY VramQueueWrite          ; E19F
    BEQ LE1E8                   ; E1A1
LE1A3:
    LDA VramQueue,Y             ; E1A3
    STA PPUADDR                 ; E1A6
    INY                         ; E1A9
    LDA VramQueue,Y             ; E1AA
    STA PPUADDR                 ; E1AD
    INY                         ; E1B0
    LDA VramQueue,Y             ; E1B1
    AND #$80                    ; E1B4
    BEQ LE1C1                   ; E1B6
    LDA PPUCTRL_Shadow          ; E1B8
    AND #$7F                    ; E1BA
    ORA #$04                    ; E1BC
    STA PPUCTRL                 ; E1BE
LE1C1:
    LDA VramQueue,Y             ; E1C1
    AND #$40                    ; E1C4
    BEQ LE1D1                   ; E1C6
    LDA PPUCTRL_Shadow          ; E1C8
    AND #$7F                    ; E1CA
    AND #$FB                    ; E1CC
    STA PPUCTRL                 ; E1CE
LE1D1:
    LDA VramQueue,Y             ; E1D1
    AND #$3F                    ; E1D4
    TAX                         ; E1D6
    INY                         ; E1D7
LE1D8:
    LDA VramQueue,Y             ; E1D8
    STA PPUDATA                 ; E1DB
    INY                         ; E1DE
    DEX                         ; E1DF
    BPL LE1D8                   ; E1E0
    CPY VramQueueWrite          ; E1E2
    BNE LE1A3                   ; E1E4
    STY VramQueueRead           ; E1E6
LE1E8:
    RTS                         ; E1E8
JumpTableA:
    ASL A                       ; E1E9
    TAY                         ; E1EA
    INY                         ; E1EB
    PLA                         ; E1EC
    STA $04                     ; E1ED
    PLA                         ; E1EF
    STA $05                     ; E1F0
    LDA ($04),Y                 ; E1F2
    STA $02                     ; E1F4
    INY                         ; E1F6
    LDA ($04),Y                 ; E1F7
    STA $03                     ; E1F9
    JMP ($0002)                 ; E1FB
SetStateMajor:
    STA StateMajor              ; E1FE
    LDA #$00                    ; E200
    STA StateMinor              ; E202
    RTS                         ; E204
NextStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    LDA StateMajor              ; E205
    AND #$F0                    ; E207
    CLC                         ; E209
    ADC #$10                    ; E20A
    STA StateMajor              ; E20C
    LDA #$00                    ; E20E
    STA StateMinor              ; E210
    RTS                         ; E212
IncStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    INC StateMajor              ; E213
    LDA #$00                    ; E215
    STA StateMinor              ; E217
    RTS                         ; E219
    .byte $85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E22A
    LSR A                       ; E22C
    STA VT_PRG_8000             ; E22D
    RTS                         ; E230
MapRomA000:
    LDA AddrA000Bank            ; E231
    LSR A                       ; E233
    STA VT_PRG_A000             ; E234
    RTS                         ; E237
WriteChrBanks:
    LDA ChrBank0000             ; E238
    STA VT_CHR_0000             ; E23A
    LDA ChrBank0800             ; E23D
    STA VT_CHR_0800             ; E23F
    LDA ChrBank1000             ; E242
    STA VT_CHR_1000             ; E244
    LDA ChrBank1400             ; E247
    STA VT_CHR_1400             ; E249
    LDA ChrBank1800             ; E24C
    STA VT_CHR_1800             ; E24E
    LDA ChrBank1C00             ; E251
    STA VT_CHR_1C00             ; E253
    RTS                         ; E256
BiosKeyFun:
    JSR ReadPadsTwice           ; E257
    RTS                         ; E25A
ReadPadsTwice:
    LDX #$00                    ; E25B
    JSR ReadPadsRaw             ; E25D
    LDX #$02                    ; E260
    JSR ReadPadsRaw             ; E262
    LDA $00                     ; E265
    CMP $02                     ; E267
    BNE ClearPads               ; E269
    LDA $01                     ; E26B
    CMP $03                     ; E26D
    BNE ClearPads               ; E26F
    LDX #$00                    ; E271
    JSR UpdatePadEdges          ; E273
    INX                         ; E276
UpdatePadEdges:
    LDA $00,X                   ; E277
    STA $0F                     ; E279
    EOR PadHeld,X               ; E27B
    AND $00,X                   ; E27D
    STA PadPressed,X            ; E27F
    LDA $0F                     ; E281
    STA PadHeld,X               ; E283
    RTS                         ; E285
ClearPads:
    LDA #$00                    ; E286
    STA PadHeld                 ; E288
    STA PadHeld2                ; E28A
    STA PadPressed              ; E28C
    STA PadPressed2             ; E28E
    RTS                         ; E290
ReadPadsRaw:
    LDA #$01                    ; E291
    STA JOY1                    ; E293
    LDA #$00                    ; E296
    STA JOY1                    ; E298
    LDY #$08                    ; E29B
LE29D:
    LDA JOY1                    ; E29D
    AND #$01                    ; E2A0
    STA $04                     ; E2A2
    LSR A                       ; E2A4
    ORA $04                     ; E2A5
    LSR A                       ; E2A7
    ROL $00,X                   ; E2A8
    LDA JOY2                    ; E2AA
    AND #$01                    ; E2AD
    STA $05                     ; E2AF
    LSR A                       ; E2B1
    ORA $05                     ; E2B2
    LSR A                       ; E2B4
    ROL $01,X                   ; E2B5
    DEY                         ; E2B7
    BNE LE29D                   ; E2B8
    RTS                         ; E2BA
LE2BB:
    RTS                         ; E2BB
NmiVramBurst:
    LDA $87                     ; E2BC
    AND #$10                    ; E2BE
    BEQ LE2BB                   ; E2C0
    LDA $87                     ; E2C2
    AND #$EF                    ; E2C4
    STA $87                     ; E2C6
    LDA PPUCTRL_Shadow          ; E2C8
    AND #$7F                    ; E2CA
    AND #$FB                    ; E2CC
    STA PPUCTRL                 ; E2CE
    TSX                         ; E2D1
    STX $39                     ; E2D2
    LDX #$FF                    ; E2D4
    TXS                         ; E2D6
    LDA $89                     ; E2D7
    STA PPUADDR                 ; E2D9
    LDA $88                     ; E2DC
    STA PPUADDR                 ; E2DE
    PLA                         ; E2E1
    STA PPUDATA                 ; E2E2
    PLA                         ; E2E5
    STA PPUDATA                 ; E2E6
    PLA                         ; E2E9
    STA PPUDATA                 ; E2EA
    PLA                         ; E2ED
    STA PPUDATA                 ; E2EE
    PLA                         ; E2F1
    STA PPUDATA                 ; E2F2
    PLA                         ; E2F5
    STA PPUDATA                 ; E2F6
    PLA                         ; E2F9
    STA PPUDATA                 ; E2FA
    PLA                         ; E2FD
    STA PPUDATA                 ; E2FE
    PLA                         ; E301
    STA PPUDATA                 ; E302
    PLA                         ; E305
    STA PPUDATA                 ; E306
    PLA                         ; E309
    STA PPUDATA                 ; E30A
    PLA                         ; E30D
    STA PPUDATA                 ; E30E
    PLA                         ; E311
    STA PPUDATA                 ; E312
    PLA                         ; E315
    STA PPUDATA                 ; E316
    PLA                         ; E319
    STA PPUDATA                 ; E31A
    PLA                         ; E31D
    STA PPUDATA                 ; E31E
    PLA                         ; E321
    STA PPUDATA                 ; E322
    PLA                         ; E325
    STA PPUDATA                 ; E326
    PLA                         ; E329
    STA PPUDATA                 ; E32A
    PLA                         ; E32D
    STA PPUDATA                 ; E32E
    PLA                         ; E331
    STA PPUDATA                 ; E332
    PLA                         ; E335
    STA PPUDATA                 ; E336
    PLA                         ; E339
    STA PPUDATA                 ; E33A
    PLA                         ; E33D
    STA PPUDATA                 ; E33E
    PLA                         ; E341
    STA PPUDATA                 ; E342
    PLA                         ; E345
    STA PPUDATA                 ; E346
    PLA                         ; E349
    STA PPUDATA                 ; E34A
    PLA                         ; E34D
    STA PPUDATA                 ; E34E
    PLA                         ; E351
    STA PPUDATA                 ; E352
    PLA                         ; E355
    STA PPUDATA                 ; E356
    PLA                         ; E359
    STA PPUDATA                 ; E35A
    PLA                         ; E35D
    STA PPUDATA                 ; E35E
    LDX $39                     ; E361
    TXS                         ; E363
    RTS                         ; E364
LE365:
    RTS                         ; E365
UploadColumnFromStack:
; evidence: same code as the first-build kernel column upload (match with TS EA5D)
    LDA $87                     ; E366
    AND #$20                    ; E368
    BEQ LE365                   ; E36A
    LDA $87                     ; E36C
    AND #$DF                    ; E36E
    STA $87                     ; E370
    LDA PPUCTRL_Shadow          ; E372
    AND #$7F                    ; E374
    ORA #$04                    ; E376
    STA PPUCTRL                 ; E378
    TSX                         ; E37B
    STX $39                     ; E37C
    LDX #$1F                    ; E37E
    TXS                         ; E380
    LDA $8B                     ; E381
    STA PPUADDR                 ; E383
    LDA $8A                     ; E386
    CLC                         ; E388
    ADC #$00                    ; E389
    STA PPUADDR                 ; E38B
    PLA                         ; E38E
    STA PPUDATA                 ; E38F
    PLA                         ; E392
    STA PPUDATA                 ; E393
    PLA                         ; E396
    STA PPUDATA                 ; E397
    PLA                         ; E39A
    STA PPUDATA                 ; E39B
    PLA                         ; E39E
    STA PPUDATA                 ; E39F
    PLA                         ; E3A2
    STA PPUDATA                 ; E3A3
    PLA                         ; E3A6
    STA PPUDATA                 ; E3A7
    PLA                         ; E3AA
    STA PPUDATA                 ; E3AB
    PLA                         ; E3AE
    STA PPUDATA                 ; E3AF
    PLA                         ; E3B2
    STA PPUDATA                 ; E3B3
    PLA                         ; E3B6
    STA PPUDATA                 ; E3B7
    PLA                         ; E3BA
    STA PPUDATA                 ; E3BB
    PLA                         ; E3BE
    STA PPUDATA                 ; E3BF
    PLA                         ; E3C2
    STA PPUDATA                 ; E3C3
    PLA                         ; E3C6
    STA PPUDATA                 ; E3C7
    PLA                         ; E3CA
    STA PPUDATA                 ; E3CB
    PLA                         ; E3CE
    STA PPUDATA                 ; E3CF
    PLA                         ; E3D2
    STA PPUDATA                 ; E3D3
    PLA                         ; E3D6
    STA PPUDATA                 ; E3D7
    PLA                         ; E3DA
    STA PPUDATA                 ; E3DB
    PLA                         ; E3DE
    STA PPUDATA                 ; E3DF
    PLA                         ; E3E2
    STA PPUDATA                 ; E3E3
    PLA                         ; E3E6
    STA PPUDATA                 ; E3E7
    PLA                         ; E3EA
    STA PPUDATA                 ; E3EB
    PLA                         ; E3EE
    STA PPUDATA                 ; E3EF
    PLA                         ; E3F2
    STA PPUDATA                 ; E3F3
    PLA                         ; E3F6
    STA PPUDATA                 ; E3F7
    PLA                         ; E3FA
    STA PPUDATA                 ; E3FB
    PLA                         ; E3FE
    STA PPUDATA                 ; E3FF
    PLA                         ; E402
    STA PPUDATA                 ; E403
    LDX $39                     ; E406
    TXS                         ; E408
    RTS                         ; E409
GetScrolledTileAddress:
; $04/$05 = $2000 + ((ScrollY + $17) / 8 & 31) * 64 + ((ScrollX + $16) / 8 & 31) * 2; library code, its only caller queues the two tiles $00/$01 there
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E40A
    CLC                         ; E40C
    ADC $17                     ; E40D
    LSR A                       ; E40F
    LSR A                       ; E410
    LSR A                       ; E411
    AND #$1F                    ; E412
    STA $04                     ; E414
    LDA #$00                    ; E416
    STA $05                     ; E418
    ASL $04                     ; E41A
    ROL $05                     ; E41C
    ASL $04                     ; E41E
    ROL $05                     ; E420
    ASL $04                     ; E422
    ROL $05                     ; E424
    ASL $04                     ; E426
    ROL $05                     ; E428
    ASL $04                     ; E42A
    ROL $05                     ; E42C
    ASL $04                     ; E42E
    ROL $05                     ; E430
    LDA ScrollX                 ; E432
    CLC                         ; E434
    ADC $16                     ; E435
    LSR A                       ; E437
    LSR A                       ; E438
    LSR A                       ; E439
    AND #$1F                    ; E43A
    ASL A                       ; E43C
    CLC                         ; E43D
    ADC $04                     ; E43E
    STA $04                     ; E440
    LDA $05                     ; E442
    CLC                         ; E444
    ADC #$20                    ; E445
    STA $05                     ; E447
    RTS                         ; E449
; library code that never runs (static decode, see tools/libcode.py)
    JSR GetScrolledTileAddress  ; E44A
    LDY VramQueueWrite          ; E44D
    LDA $05                     ; E44F
    STA VramQueue,Y             ; E451
    INY                         ; E454
    LDA $04                     ; E455
    STA VramQueue,Y             ; E457
    INY                         ; E45A
    LDA #$01                    ; E45B
    STA VramQueue,Y             ; E45D
    INY                         ; E460
    LDA $00                     ; E461
    STA VramQueue,Y             ; E463
    INY                         ; E466
    LDA $01                     ; E467
    STA VramQueue,Y             ; E469
    INY                         ; E46C
    STY VramQueueWrite          ; E46D
    RTS                         ; E46F
ClearPaletteBuffer:
    LDA #$0E                    ; E470
    STA $00                     ; E472
    LDA #$00                    ; E474
    STA $02                     ; E476
    LDA #$04                    ; E478
    STA $03                     ; E47A
    LDA #$40                    ; E47C
    STA $06                     ; E47E
    LDA #$00                    ; E480
    STA $07                     ; E482
    JSR FillMemory              ; E484
    RTS                         ; E487
RestartIrqTimer:
    LDX IRQEnable               ; E488
    BEQ LE494                   ; E48A
    LDA PortC000Val             ; E48C
    STA VT_TIMER_PRELOAD        ; E48E
    STA VT_TIMER_RELOAD         ; E491
LE494:
    LDA #$00                    ; E494
    STA VT_TIMER_IRQOFF,X       ; E496
    RTS                         ; E499
Multiply8x8:
    LDA #$00                    ; E49A
    STA $02                     ; E49C
    LDY #$08                    ; E49E
LE4A0:
    LSR $00                     ; E4A0
    BCC LE4A7                   ; E4A2
    CLC                         ; E4A4
    ADC $01                     ; E4A5
LE4A7:
    ROR A                       ; E4A7
    ROR $02                     ; E4A8
    DEY                         ; E4AA
    BNE LE4A0                   ; E4AB
    STA $03                     ; E4AD
    RTS                         ; E4AF
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; E4B0
    STA $00                     ; E4B2
    STA $01                     ; E4B4
    STA $02                     ; E4B6
    STA $03                     ; E4B8
    LDY #$00                    ; E4BA
    LDA $05                     ; E4BC
    BPL LE4CE                   ; E4BE
    INY                         ; E4C0
    LDA #$00                    ; E4C1
    SEC                         ; E4C3
    SBC $04                     ; E4C4
    STA $04                     ; E4C6
    LDA #$00                    ; E4C8
    SBC $05                     ; E4CA
    STA $05                     ; E4CC
LE4CE:
    LDA $07                     ; E4CE
    BPL LE4E0                   ; E4D0
    INY                         ; E4D2
    LDA #$00                    ; E4D3
    SEC                         ; E4D5
    SBC $06                     ; E4D6
    STA $06                     ; E4D8
    LDA #$00                    ; E4DA
    SBC $07                     ; E4DC
    STA $07                     ; E4DE
LE4E0:
    TYA                         ; E4E0
    PHA                         ; E4E1
    LDY #$10                    ; E4E2
LE4E4:
    ROR $05                     ; E4E4
    ROR $04                     ; E4E6
    BCC LE4F7                   ; E4E8
    CLC                         ; E4EA
    LDA $02                     ; E4EB
    ADC $06                     ; E4ED
    STA $02                     ; E4EF
    LDA $03                     ; E4F1
    ADC $07                     ; E4F3
    STA $03                     ; E4F5
LE4F7:
    ROR $03                     ; E4F7
    ROR $02                     ; E4F9
    ROR $01                     ; E4FB
    ROR $00                     ; E4FD
    DEY                         ; E4FF
    BNE LE4E4                   ; E500
    PLA                         ; E502
    LSR A                       ; E503
    BCC LE51F                   ; E504
    LDA #$00                    ; E506
    SEC                         ; E508
    SBC $00                     ; E509
    STA $00                     ; E50B
    LDA #$00                    ; E50D
    SBC $01                     ; E50F
    STA $01                     ; E511
    LDA #$00                    ; E513
    SBC $02                     ; E515
    STA $02                     ; E517
    LDA #$00                    ; E519
    SBC $03                     ; E51B
    .byte $85,$03
LE51F:
    .byte $60
Divide32by16:
    LDA #$00                    ; E520
    STA $06                     ; E522
    STA $07                     ; E524
    LDY #$20                    ; E526
    CLC                         ; E528
    ROL $00                     ; E529
    ROL $01                     ; E52B
    ROL $02                     ; E52D
    ROL $03                     ; E52F
LE531:
    ROL $06                     ; E531
    ROL $07                     ; E533
    BCS LE547                   ; E535
    LDA $07                     ; E537
    CMP $05                     ; E539
    BEQ LE541                   ; E53B
    BCC LE554                   ; E53D
    BCS LE547                   ; E53F
LE541:
    LDA $06                     ; E541
    CMP $04                     ; E543
    BCC LE554                   ; E545
LE547:
    LDA $06                     ; E547
    SBC $04                     ; E549
    STA $06                     ; E54B
    LDA $07                     ; E54D
    SBC $05                     ; E54F
    STA $07                     ; E551
    SEC                         ; E553
LE554:
    ROL $00                     ; E554
    ROL $01                     ; E556
    ROL $02                     ; E558
    ROL $03                     ; E55A
    DEY                         ; E55C
    BNE LE531                   ; E55D
    RTS                         ; E55F
; library code that never runs (static decode, see tools/libcode.py)
    LDY #$00                    ; E560
LE562:
    LDA $06                     ; E562
    STA $00                     ; E564
    LDA $07                     ; E566
    STA $01                     ; E568
    LDA #$00                    ; E56A
    STA $02                     ; E56C
    STA $03                     ; E56E
    LDA LE58C,Y                 ; E570
    STA $04                     ; E573
    LDA LE591,Y                 ; E575
    STA $05                     ; E578
    TYA                         ; E57A
    PHA                         ; E57B
    JSR Divide32by16            ; E57C
    PLA                         ; E57F
    TAY                         ; E580
    LDA $00                     ; E581
    STA a:$0010,Y               ; E583
    INY                         ; E586
    CPY #$05                    ; E587
    BNE LE562                   ; E589
    RTS                         ; E58B
LE58C:
    .byte $10,$E8,$64,$0A,$01
LE591:
    .byte $27,$03,$00,$00,$00,$AD,$02,$05,$0A,$A8,$B9,$14,$05,$18,$65,$0E
    .byte $99,$14,$05,$B9,$15,$05,$65,$0F,$99,$15,$05,$60,$A9,$05,$85,$17
    .byte $A5,$17,$0A,$A8,$A5,$01,$D9,$17,$05,$90,$0D,$D0,$07,$A5,$00,$D9
    .byte $16,$05,$90,$04,$C6,$17,$10,$E8,$E6,$17,$A5,$17,$C9,$06,$F0,$42
    .byte $A9,$05,$85,$16,$A5,$16,$C5,$17,$F0,$2A,$A5,$16,$38,$E9,$01,$0A
    .byte $A8,$B9,$16,$05,$48,$A5,$16,$0A,$A8,$68,$99,$16,$05,$A5,$16,$38
    .byte $E9,$01,$0A,$A8,$B9,$17,$05,$48,$A5,$16,$0A,$A8,$68,$99,$17,$05
    .byte $C6,$16,$D0,$D0,$A5,$17,$0A,$A8,$A5,$00,$99,$16,$05,$A5,$01,$99
    .byte $17,$05,$60,$A9,$00,$85,$05,$85,$04,$85,$0F,$BD,$A8,$08,$10,$0A
    .byte $A9,$FF,$85,$05,$85,$04,$A9,$01,$85,$0F,$BD,$93,$08,$45,$04,$18
    .byte $65,$0F,$85,$00,$BD,$A8,$08,$45,$05,$69,$00,$85,$01,$BD,$69,$08
    .byte $85,$07,$BD,$54,$08,$85,$06,$20,$79,$E6,$A5,$02,$18,$69,$80,$18
    .byte $65,$59,$9D,$D2,$08,$60,$A9,$F0,$38,$ED,$6D,$05,$85,$00,$A9,$00
    .byte $85,$01,$BD,$69,$08,$85,$07,$BD,$54,$08,$85,$06,$20,$D6,$E6,$A5
    .byte $02,$18,$65,$58,$9D,$BD,$08,$60,$A5,$06,$46,$07,$6A,$46,$07,$6A
    .byte $46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$18,$69,$10,$85
    .byte $30,$20,$2A,$E2,$46,$01,$66,$00,$46,$01,$66,$00,$46,$07,$66,$06
    .byte $46,$07,$66,$06,$46,$07,$66,$06,$A5,$06,$29,$07,$85,$01,$06,$00
    .byte $26,$01,$A5,$01,$09,$80,$85,$01,$A0,$00,$B1,$00,$85,$02,$C8,$B1
    .byte $00,$85,$03,$A5,$02,$45,$04,$18,$65,$0F,$85,$02,$A5,$03,$45,$05
    .byte $69,$00,$85,$03,$60,$A5,$07,$18,$69,$28,$85,$30,$20,$2A,$E2,$46
    .byte $01,$66,$00,$46,$01,$66,$00,$46,$06,$46,$06,$46,$06,$A9,$00,$85
    .byte $07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26
    .byte $07,$06,$06,$26,$07,$06,$06,$26,$07,$A5,$06,$05,$00,$85,$00,$A5
    .byte $07,$85,$01,$06,$00,$26,$01,$A5,$01,$09,$80,$85,$01,$A0,$00,$B1
    .byte $00,$85,$02,$C8,$B1,$00,$85,$03,$60
HandlePause:
    LDA $3F                     ; E72A
    BEQ LE733                   ; E72C
    CMP #$FF                    ; E72E
    BNE LE741                   ; E730
    RTS                         ; E732
LE733:
    LDA PadPressed              ; E733
    AND #$10                    ; E735
    BEQ LE763                   ; E737
    JSR SpawnPauseObject        ; E739
    LDA #$FF                    ; E73C
    STA $3F                     ; E73E
    RTS                         ; E740
LE741:
    LDA NMIFlag                 ; E741
    ORA #$80                    ; E743
    STA NMIFlag                 ; E745
    JSR ClrACTFun               ; E747
    JSR BiosKeyFun              ; E74A
    JSR DrawObjects             ; E74D
    LDA NMIFlag                 ; E750
    AND #$7F                    ; E752
    STA NMIFlag                 ; E754
    JSR WaitNMI                 ; E756
    LDA PadPressed              ; E759
    AND #$10                    ; E75B
    BEQ LE741                   ; E75D
    LDA #$00                    ; E75F
    STA $3F                     ; E761
LE763:
    RTS                         ; E763
; library code that never runs (static decode, see tools/libcode.py)
    LDA PPUCTRL_Shadow          ; E764
    AND #$7F                    ; E766
    STA PPUCTRL                 ; E768
    JSR ClearPaletteBuffer      ; E76B
    JSR WaitVBlankStart         ; E76E
    JSR UploadPalette           ; E771
    JSR WaitVBlankEnd           ; E774
    LDA PPUCTRL_Shadow          ; E777
    STA PPUCTRL                 ; E779
    RTS                         ; E77C
    .byte $98,$48,$A5,$0F,$85,$14,$A9,$00,$85,$15,$06,$14,$26,$15,$06,$14
    .byte $26,$15,$A5,$14,$18,$85,$14,$A5,$15,$85,$15,$A0,$00,$B1,$14,$85
    .byte $04,$C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11,$85,$07,$20,$B0
    .byte $E4,$A5,$01,$8D,$6D,$05,$A5,$02,$8D,$6D,$05,$C9,$80,$A9,$00,$90
    .byte $02,$A9,$FF,$8D,$6D,$05,$A0,$02,$B1,$14,$85,$04,$C8,$B1,$14,$85
    .byte $05,$A5,$10,$85,$06,$A5,$11,$85,$07,$20,$B0,$E4,$A5,$01,$85,$10
    .byte $A5,$02,$85,$11,$A5,$11,$10,$11,$A5,$10,$49,$FF,$18,$69,$01,$85
    .byte $10,$A5,$11,$49,$FF,$69,$00,$85,$11,$A5,$0E,$85,$14,$A9,$00,$85
    .byte $15,$06,$14,$26,$15,$06,$14,$26,$15,$A5,$14,$18,$85,$14,$A5,$15
    .byte $85,$15,$A0,$00,$B1,$14,$85,$04,$C8,$B1,$14,$85,$05,$A5,$10,$85
    .byte $06,$A5,$11,$85,$07,$20,$B0,$E4,$A5,$01,$9D,$65,$09,$A5,$02,$9D
    .byte $7A,$09,$C9,$80,$A9,$00,$90,$02,$A9,$FF,$9D,$8F,$09,$A0,$02,$B1
    .byte $14,$85,$04,$C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11,$85,$07
    .byte $20,$B0,$E4,$A5,$01,$9D,$A4,$09,$A5,$02,$9D,$B9,$09,$C9,$80,$A9
    .byte $00,$90,$02,$A9,$FF,$9D,$CE,$09,$68,$A8,$60
LE868:
    RTS                         ; E868
EVTCVTFun:
    LDA $09E3,X                 ; E869
    AND #$80                    ; E86C
    BEQ LE868                   ; E86E
    LDA EVTType,X               ; E870
    ASL A                       ; E873
    TAY                         ; E874
    LDA B1A5_A001,Y             ; E875
    STA $02                     ; E878
    LDA B1A5_A001+1,Y           ; E87A
    STA $03                     ; E87D
    BCC LE88B                   ; E87F
    LDA B1A5_A0FF+2,Y           ; E881
    STA $02                     ; E884
    LDA B1A5_A102,Y             ; E886
    STA $03                     ; E889
LE88B:
    LDA $082A,X                 ; E88B
    AND #$F0                    ; E88E
    LSR A                       ; E890
    LSR A                       ; E891
    LSR A                       ; E892
    CLC                         ; E893
    ADC $02                     ; E894
    STA $02                     ; E896
    LDA $03                     ; E898
    ADC #$00                    ; E89A
    STA $03                     ; E89C
    LDY #$00                    ; E89E
    LDA ($02),Y                 ; E8A0
    STA $04                     ; E8A2
    INY                         ; E8A4
    LDA ($02),Y                 ; E8A5
    STA $05                     ; E8A7
    LDA $082A,X                 ; E8A9
    AND #$0F                    ; E8AC
    ASL A                       ; E8AE
    TAY                         ; E8AF
    LDA ($04),Y                 ; E8B0
    STA $02                     ; E8B2
    INY                         ; E8B4
    LDA ($04),Y                 ; E8B5
    STA $03                     ; E8B7
    LDA $0815,X                 ; E8B9
    ASL A                       ; E8BC
    TAY                         ; E8BD
    BCC LE8C7                   ; E8BE
    LDA $03                     ; E8C0
    CLC                         ; E8C2
    ADC #$01                    ; E8C3
    STA $03                     ; E8C5
LE8C7:
    LDA ($02),Y                 ; E8C7
    STA $04                     ; E8C9
    INY                         ; E8CB
    LDA ($02),Y                 ; E8CC
    STA $05                     ; E8CE
    LDY #$00                    ; E8D0
    LDA ($04),Y                 ; E8D2
    STA $0ACA,X                 ; E8D4
    INY                         ; E8D7
    LDA ($04),Y                 ; E8D8
    STA $0ADF,X                 ; E8DA
    INY                         ; E8DD
    LDA ($04),Y                 ; E8DE
    STA $0926,X                 ; E8E0
    INY                         ; E8E3
    LDA ($04),Y                 ; E8E4
    STA $0950,X                 ; E8E6
    INY                         ; E8E9
    LDA $09E3,X                 ; E8EA
    AND #$20                    ; E8ED
    BNE LE908                   ; E8EF
    LDA #$00                    ; E8F1
    STA $0C44,X                 ; E8F3
    STA $0C59,X                 ; E8F6
    STA $0C6E,X                 ; E8F9
    STA $0C83,X                 ; E8FC
    STA $0C98,X                 ; E8FF
    STA $0CAD,X                 ; E902
    JSR SetObjectSpeed          ; E905
LE908:
    LDA $09E3,X                 ; E908
    AND #$10                    ; E90B
    BNE LE919                   ; E90D
    LDA #$00                    ; E90F
    STA $0911,X                 ; E911
    LDA #$00                    ; E914
    STA $093B,X                 ; E916
LE919:
    LDA $04                     ; E919
    CLC                         ; E91B
    ADC #$08                    ; E91C
    STA $0AA0,X                 ; E91E
    LDA $05                     ; E921
    ADC #$00                    ; E923
    STA $0AB5,X                 ; E925
    LDA #$40                    ; E928
    STA $09E3,X                 ; E92A
    LDA #$FF                    ; E92D
    STA $08E7,X                 ; E92F
    RTS                         ; E932
EVTRunFun:
; evidence: same as EVTRunFun in other modules; JMP to handler $0ACA,X/$0ADF,X
    LDA $0ACA,X                 ; E933
    STA $04                     ; E936
    LDA $0ADF,X                 ; E938
    STA $05                     ; E93B
    JMP ($0004)                 ; E93D
    .byte $60
ClearObject:
    LDA #$FF                    ; E941
    STA EVTType,X               ; E943
    LDA #$FF                    ; E946
    STA $0D16,X                 ; E948
    LDA #$FF                    ; E94B
    STA $08E7,X                 ; E94D
    LDA #$00                    ; E950
    STA $0A61,X                 ; E952
    LDA #$00                    ; E955
    STA $0A76,X                 ; E957
    LDA #$00                    ; E95A
    STA $0A0D,X                 ; E95C
    LDA #$00                    ; E95F
    STA $082A,X                 ; E961
    LDA #$00                    ; E964
    STA $0B1E,X                 ; E966
    LDA #$00                    ; E969
    STA $0B33,X                 ; E96B
    LDA #$00                    ; E96E
    STA $0B48,X                 ; E970
    LDA #$00                    ; E973
    STA $0B5D,X                 ; E975
    LDA #$00                    ; E978
    STA $09E3,X                 ; E97A
    RTS                         ; E97D
EVTActFun:
    LDA $0AA0,X                 ; E97E
    STA $04                     ; E981
    LDA $0AB5,X                 ; E983
    STA $05                     ; E986
    LDA $093B,X                 ; E988
    TAY                         ; E98B
    LDA ($04),Y                 ; E98C
    CMP $08E7,X                 ; E98E
    BEQ LE9BA                   ; E991
    LDA $0B9C,X                 ; E993
    AND #$08                    ; E996
    BEQ LE9A1                   ; E998
    LDA $08E7,X                 ; E99A
    CMP #$FF                    ; E99D
    BNE LE9B5                   ; E99F
LE9A1:
    LDA NMIFlag                 ; E9A1
    AND #$08                    ; E9A3
    BNE LE9BA                   ; E9A5
    LDA NMIFlag                 ; E9A7
    ORA #$08                    ; E9A9
    STA NMIFlag                 ; E9AB
    LDA $0A61,X                 ; E9AD
    ORA #$80                    ; E9B0
    STA $0A61,X                 ; E9B2
LE9B5:
    LDA ($04),Y                 ; E9B5
    STA $08E7,X                 ; E9B7
LE9BA:
    LDA $09E3,X                 ; E9BA
    AND #$10                    ; E9BD
    BNE LE9E1                   ; E9BF
    LDA $0911,X                 ; E9C1
    CLC                         ; E9C4
    ADC #$01                    ; E9C5
    CMP $0926,X                 ; E9C7
    BCC LE9DE                   ; E9CA
    LDA $093B,X                 ; E9CC
    CLC                         ; E9CF
    ADC #$01                    ; E9D0
    CMP $0950,X                 ; E9D2
    BCC LE9D9                   ; E9D5
    LDA #$00                    ; E9D7
LE9D9:
    STA $093B,X                 ; E9D9
    LDA #$00                    ; E9DC
LE9DE:
    STA $0911,X                 ; E9DE
LE9E1:
    RTS                         ; E9E1
EVTPosiFun:
    LDA $09E3,X                 ; E9E2
    AND #$20                    ; E9E5
    BNE LE9F8                   ; E9E7
    LDA $0A0D,X                 ; E9E9
    AND #$7F                    ; E9EC
    AND FrameCounter            ; E9EE
    BNE LE9F8                   ; E9F0
    JSR MoveObjectY             ; E9F2
    JSR MoveObjectX             ; E9F5
LE9F8:
    RTS                         ; E9F8
MoveObjectY:
    LDA $08FC,X                 ; E9F9
    AND #$10                    ; E9FC
    BNE LEA66                   ; E9FE
    LDA $0C44,X                 ; EA00
    CLC                         ; EA03
    ADC $0965,X                 ; EA04
    STA $0965,X                 ; EA07
    LDA $097A,X                 ; EA0A
    ADC $0C59,X                 ; EA0D
    STA $097A,X                 ; EA10
    LDA $098F,X                 ; EA13
    ADC $0C6E,X                 ; EA16
    STA $098F,X                 ; EA19
    LDA $083F,X                 ; EA1C
    CLC                         ; EA1F
    ADC $0965,X                 ; EA20
    STA $083F,X                 ; EA23
    LDA $097A,X                 ; EA26
    ADC #$00                    ; EA29
    STA $0BDB,X                 ; EA2B
    LDA $098F,X                 ; EA2E
    ADC #$00                    ; EA31
    STA $0BF0,X                 ; EA33
    LDA $08FC,X                 ; EA36
    AND #$04                    ; EA39
    BEQ LEA52                   ; EA3B
    LDA $0BDB,X                 ; EA3D
    EOR #$FF                    ; EA40
    CLC                         ; EA42
    ADC #$01                    ; EA43
    STA $0BDB,X                 ; EA45
    LDA $0BF0,X                 ; EA48
    EOR #$FF                    ; EA4B
    ADC #$00                    ; EA4D
    STA $0BF0,X                 ; EA4F
LEA52:
    LDA $0854,X                 ; EA52
    CLC                         ; EA55
    ADC $0BDB,X                 ; EA56
    STA $0854,X                 ; EA59
    LDA $0869,X                 ; EA5C
    ADC $0BF0,X                 ; EA5F
    STA $0869,X                 ; EA62
    RTS                         ; EA65
LEA66:
    LDA $083F,X                 ; EA66
    CLC                         ; EA69
    ADC $0965,X                 ; EA6A
    STA $083F,X                 ; EA6D
    LDA $097A,X                 ; EA70
    ADC #$00                    ; EA73
    STA $0BDB,X                 ; EA75
    STA $097A,X                 ; EA78
    LDA $098F,X                 ; EA7B
    ADC #$00                    ; EA7E
    STA $0BF0,X                 ; EA80
    STA $098F,X                 ; EA83
    LDA $08FC,X                 ; EA86
    AND #$04                    ; EA89
    BEQ LEAA2                   ; EA8B
    LDA $0BDB,X                 ; EA8D
    EOR #$FF                    ; EA90
    CLC                         ; EA92
    ADC #$01                    ; EA93
    STA $0BDB,X                 ; EA95
    LDA $0BF0,X                 ; EA98
    EOR #$FF                    ; EA9B
    ADC #$00                    ; EA9D
    STA $0BF0,X                 ; EA9F
LEAA2:
    LDA $0854,X                 ; EAA2
    CLC                         ; EAA5
    ADC $0BDB,X                 ; EAA6
    STA $0854,X                 ; EAA9
    LDA $0869,X                 ; EAAC
    ADC $0BF0,X                 ; EAAF
    STA $0869,X                 ; EAB2
    RTS                         ; EAB5
MoveObjectX:
    LDA $08FC,X                 ; EAB6
    AND #$08                    ; EAB9
    BNE LEB23                   ; EABB
    LDA $0C83,X                 ; EABD
    CLC                         ; EAC0
    ADC $09A4,X                 ; EAC1
    STA $09A4,X                 ; EAC4
    LDA $09B9,X                 ; EAC7
    ADC $0C98,X                 ; EACA
    STA $09B9,X                 ; EACD
    LDA $09CE,X                 ; EAD0
    ADC $0CAD,X                 ; EAD3
    STA $09CE,X                 ; EAD6
    LDA $087E,X                 ; EAD9
    CLC                         ; EADC
    ADC $09A4,X                 ; EADD
    STA $087E,X                 ; EAE0
    LDA $09B9,X                 ; EAE3
    ADC #$00                    ; EAE6
    STA $0C1A,X                 ; EAE8
    LDA $09CE,X                 ; EAEB
    ADC #$00                    ; EAEE
    STA $0C2F,X                 ; EAF0
    LDA $08FC,X                 ; EAF3
    AND #$02                    ; EAF6
    BEQ LEB0F                   ; EAF8
    LDA $0C1A,X                 ; EAFA
    EOR #$FF                    ; EAFD
    CLC                         ; EAFF
    ADC #$01                    ; EB00
    STA $0C1A,X                 ; EB02
    LDA $0C2F,X                 ; EB05
    EOR #$FF                    ; EB08
    ADC #$00                    ; EB0A
    STA $0C2F,X                 ; EB0C
LEB0F:
    LDA $0893,X                 ; EB0F
    CLC                         ; EB12
    ADC $0C1A,X                 ; EB13
    STA $0893,X                 ; EB16
    LDA $08A8,X                 ; EB19
    ADC $0C2F,X                 ; EB1C
    STA $08A8,X                 ; EB1F
    RTS                         ; EB22
LEB23:
    LDA $087E,X                 ; EB23
    CLC                         ; EB26
    ADC $09A4,X                 ; EB27
    STA $087E,X                 ; EB2A
    LDA $09B9,X                 ; EB2D
    ADC #$00                    ; EB30
    STA $0C1A,X                 ; EB32
    STA $09B9,X                 ; EB35
    LDA $09CE,X                 ; EB38
    ADC #$00                    ; EB3B
    STA $0C2F,X                 ; EB3D
    STA $09CE,X                 ; EB40
    LDA $08FC,X                 ; EB43
    AND #$02                    ; EB46
    BEQ LEB5F                   ; EB48
    LDA $0C1A,X                 ; EB4A
    EOR #$FF                    ; EB4D
    CLC                         ; EB4F
    ADC #$01                    ; EB50
    STA $0C1A,X                 ; EB52
    LDA $0C2F,X                 ; EB55
    EOR #$FF                    ; EB58
    ADC #$00                    ; EB5A
    STA $0C2F,X                 ; EB5C
LEB5F:
    LDA $0893,X                 ; EB5F
    CLC                         ; EB62
    ADC $0C1A,X                 ; EB63
    STA $0893,X                 ; EB66
    LDA $08A8,X                 ; EB69
    ADC $0C2F,X                 ; EB6C
    STA $08A8,X                 ; EB6F
    RTS                         ; EB72
ClearObjectAccelY:
; evidence: zeroes $0C44/$0C59/$0C6E,X; MoveObjectY adds $0C44 to the Y velocity $0965
    LDA #$00                    ; EB73
    STA $0C44,X                 ; EB75
    STA $0C59,X                 ; EB78
    STA $0C6E,X                 ; EB7B
    RTS                         ; EB7E
ClearObjectAccelX:
; evidence: zeroes $0C83/$0C98/$0CAD,X; same position and code shape as TS ClearObjectAccelX
    LDA #$00                    ; EB7F
    STA $0C83,X                 ; EB81
    STA $0C98,X                 ; EB84
    STA $0CAD,X                 ; EB87
    RTS                         ; EB8A
    .byte $20,$73,$EB,$20,$73,$EB,$60
ClearObjectVelY:
; evidence: zeroes $0965/$097A/$098F,X, the velocity MoveObjectY integrates
    LDA #$00                    ; EB92
    STA $0965,X                 ; EB94
    STA $097A,X                 ; EB97
    STA $098F,X                 ; EB9A
    RTS                         ; EB9D
ClearObjectVelX:
; evidence: zeroes $09A4/$09B9/$09CE,X, the second velocity triple SetObjectSpeed loads
    LDA #$00                    ; EB9E
    STA $09A4,X                 ; EBA0
    STA $09B9,X                 ; EBA3
    STA $09CE,X                 ; EBA6
    RTS                         ; EBA9
    .byte $20,$92,$EB,$20,$92,$EB,$60,$BD,$54,$08,$38,$FD,$DB,$0B,$9D,$54
    .byte $08,$60,$BD,$93,$08,$38,$FD,$1A,$0C,$9D,$93,$08,$60,$20,$B1,$EB
    .byte $20,$BC,$EB,$60
SetObjectSpeed:
; evidence: same code as SetObjectSpeed in other modules: two 16-bit speeds from ($04),Y into $0965/$097A and $09A4/$09B9 with sign bytes
    LDA #$00                    ; EBCE
    STA $098F,X                 ; EBD0
    LDA ($04),Y                 ; EBD3
    STA $0965,X                 ; EBD5
    INY                         ; EBD8
    LDA ($04),Y                 ; EBD9
    STA $097A,X                 ; EBDB
    BPL LEBE5                   ; EBDE
    LDA #$FF                    ; EBE0
    STA $098F,X                 ; EBE2
LEBE5:
    INY                         ; EBE5
    LDA #$00                    ; EBE6
    STA $09CE,X                 ; EBE8
    LDA ($04),Y                 ; EBEB
    STA $09A4,X                 ; EBED
    INY                         ; EBF0
    LDA ($04),Y                 ; EBF1
    STA $09B9,X                 ; EBF3
    BPL LEBFD                   ; EBF6
    LDA #$FF                    ; EBF8
    STA $09CE,X                 ; EBFA
LEBFD:
    INY                         ; EBFD
    RTS                         ; EBFE
ClearObjectsAndSprites:
; evidence: ClearObject for all 21 slots, ClrACTFun, then fills the sprite buffer with $FF
    LDX #$00                    ; EBFF
LEC01:
    JSR ClearObject             ; EC01
    INX                         ; EC04
    CPX #$15                    ; EC05
    BNE LEC01                   ; EC07
    JSR ClrACTFun               ; EC09
    LDX #$00                    ; EC0C
LEC0E:
    LDA #$FF                    ; EC0E
    STA $0201,X                 ; EC10
    TXA                         ; EC13
    CLC                         ; EC14
    ADC #$04                    ; EC15
    TAX                         ; EC17
    BNE LEC0E                   ; EC18
    RTS                         ; EC1A
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$CE,$EB,$60
SpawnObjectSlot0:
    LDA #$00                    ; EC38
    STA $06                     ; EC3A
    LDA #$01                    ; EC3C
    STA $07                     ; EC3E
    JSR SpawnObject             ; EC40
    RTS                         ; EC43
SpawnObjectSlots1to16:
    LDA #$01                    ; EC44
    STA $06                     ; EC46
    LDA #$11                    ; EC48
    STA $07                     ; EC4A
    JSR SpawnObject             ; EC4C
    RTS                         ; EC4F
SpawnObjectSlot17:
    LDA #$11                    ; EC50
    STA $06                     ; EC52
    LDA #$12                    ; EC54
    STA $07                     ; EC56
    JSR SpawnObject             ; EC58
    RTS                         ; EC5B
    .byte $A9,$12,$85,$06,$A9,$13,$85,$07,$20,$80,$EC,$60,$A9,$13,$85,$06
    .byte $A9,$14,$85,$07,$20,$80,$EC,$60
; data region $34EC74-$34EC7F (code): code reachable from executed code but not decoded: JSR at $DA0E, reached by BNE fall-through at $D8EA
    .byte $A9,$14,$85,$06,$A9,$15,$85,$07,$20,$80,$EC,$60
SpawnObject:
    STX $16                     ; EC80
    LDX $06                     ; EC82
LEC84:
    LDA EVTType,X               ; EC84
    CMP #$FF                    ; EC87
    BNE LEC92                   ; EC89
    JSR InitObject              ; EC8B
    LDX $16                     ; EC8E
    SEC                         ; EC90
    RTS                         ; EC91
LEC92:
    INX                         ; EC92
    CPX $07                     ; EC93
    BNE LEC84                   ; EC95
    LDX $16                     ; EC97
    CLC                         ; EC99
    RTS                         ; EC9A
InitObject:
    LDY #$00                    ; EC9B
    LDA ($04),Y                 ; EC9D
    STA EVTType,X               ; EC9F
    INY                         ; ECA2
    LDA ($04),Y                 ; ECA3
    STA $0815,X                 ; ECA5
    INY                         ; ECA8
    LDA ($04),Y                 ; ECA9
    STA $082A,X                 ; ECAB
    INY                         ; ECAE
    LDA ($04),Y                 ; ECAF
    STA $0A22,X                 ; ECB1
    INY                         ; ECB4
    LDA ($04),Y                 ; ECB5
    STA $0854,X                 ; ECB7
    INY                         ; ECBA
    LDA ($04),Y                 ; ECBB
    STA $0869,X                 ; ECBD
    INY                         ; ECC0
    LDA ($04),Y                 ; ECC1
    STA $0893,X                 ; ECC3
    INY                         ; ECC6
    LDA ($04),Y                 ; ECC7
    STA $08A8,X                 ; ECC9
    INY                         ; ECCC
    LDA ($04),Y                 ; ECCD
    STA $0A61,X                 ; ECCF
    INY                         ; ECD2
    LDA ($04),Y                 ; ECD3
    STA $08FC,X                 ; ECD5
    INY                         ; ECD8
    LDA ($04),Y                 ; ECD9
    STA $0A37,X                 ; ECDB
    INY                         ; ECDE
    LDA ($04),Y                 ; ECDF
    STA $0A4C,X                 ; ECE1
    INY                         ; ECE4
    LDA ($04),Y                 ; ECE5
    STA $0B72,X                 ; ECE7
    INY                         ; ECEA
    LDA ($04),Y                 ; ECEB
    STA $0B87,X                 ; ECED
    INY                         ; ECF0
    LDA ($04),Y                 ; ECF1
    AND #$F0                    ; ECF3
    ASL A                       ; ECF5
    STA $0B9C,X                 ; ECF6
    LDA ($04),Y                 ; ECF9
    AND #$08                    ; ECFB
    ORA $0B9C,X                 ; ECFD
    ORA #$01                    ; ED00
    STA $0B9C,X                 ; ED02
    INY                         ; ED05
    LDA ($04),Y                 ; ED06
    STA $0BB1,X                 ; ED08
    LDA $16                     ; ED0B
    STA $09F8,X                 ; ED0D
    LDA #$80                    ; ED10
    STA $09E3,X                 ; ED12
    RTS                         ; ED15
    .byte $BD,$3B,$09,$18,$69,$01,$DD,$50,$09,$D0,$09,$BD,$11,$09,$18,$69
    .byte $01,$DD,$26,$09,$60,$BD,$65,$09,$1D,$7A,$09,$1D,$8F,$09,$1D,$A4
    .byte $09,$1D,$B9,$09,$1D,$CE,$09,$60
EmptyStub:
; evidence: lone RTS; called from 1A5 B03D
    RTS                         ; ED3E
    .byte $BD,$54,$08,$85,$12,$BD,$69,$08,$85,$13,$BD,$93,$08,$85,$14,$BD
    .byte $A8,$08,$85,$15,$60,$85,$0F,$29,$80,$F0,$02,$A9,$FF,$85,$0E,$BD
    .byte $FC,$08,$29,$80,$C9,$80,$BD,$48,$0B,$90,$03,$BD,$1E,$0B,$18,$7D
    .byte $54,$08,$85,$12,$BD,$69,$08,$69,$00,$85,$13,$A5,$12,$18,$65,$0F
    .byte $85,$12,$A5,$13,$65,$0E,$85,$13,$BD,$93,$08,$85,$14,$BD,$A8,$08
    .byte $85,$15,$60,$BD,$FC,$08,$29,$80,$C9,$80,$BD,$1E,$0B,$90,$03,$BD
    .byte $48,$0B,$85,$0F,$BD,$54,$08,$38,$E5,$0F,$85,$12,$BD,$69,$08,$E9
    .byte $00,$85,$13,$BD,$93,$08,$85,$14,$BD,$A8,$08,$85,$15
    RTS                         ; EDBC
    .byte $BD,$54,$08,$85,$12,$BD,$69,$08,$85,$13,$BD,$FC,$08,$29,$40,$C9
    .byte $40,$BD,$5D,$0B,$90,$03,$BD,$33,$0B,$18,$7D,$93,$08,$85,$14,$BD
    .byte $A8,$08,$69,$00,$85,$15
    RTS                         ; EDE3
    .incbin "baserom.bin", $34EDE4, $05DE   ; 0% read by CPU
DrawObjects:
    LDA NMIFlag                 ; F3C2
    ORA #$20                    ; F3C4
    STA NMIFlag                 ; F3C6
    LDX #$00                    ; F3C8
    STX $16                     ; F3CA
LF3CC:
    LDX $16                     ; F3CC
    LDA $09E3,X                 ; F3CE
    AND #$C0                    ; F3D1
    BEQ LF426                   ; F3D3
    LDA $08E7,X                 ; F3D5
    CMP #$FF                    ; F3D8
    BEQ LF426                   ; F3DA
    LDA $0A0D,X                 ; F3DC
    AND #$80                    ; F3DF
    BNE LF403                   ; F3E1
    LDA $0854,X                 ; F3E3
    SEC                         ; F3E6
    SBC $8C                     ; F3E7
    STA $08BD,X                 ; F3E9
    LDA $0869,X                 ; F3EC
    SBC $8D                     ; F3EF
    BNE LF426                   ; F3F1
    LDA $0893,X                 ; F3F3
    SEC                         ; F3F6
    SBC $8E                     ; F3F7
    STA $08D2,X                 ; F3F9
    LDA $08A8,X                 ; F3FC
    SBC $8F                     ; F3FF
    BNE LF426                   ; F401
LF403:
    LDA $08BD,X                 ; F403
    STA $0D46                   ; F406
    LDA $08D2,X                 ; F409
    STA $0D48                   ; F40C
    LDA $08FC,X                 ; F40F
    STA $0D4B                   ; F412
    LDA $0B9C,X                 ; F415
    STA $0D50                   ; F418
    LDA $0B87,X                 ; F41B
    STA Addr8000Bank            ; F41E
    JSR MapRom8000              ; F420
    JSR DrawOneObject           ; F423
LF426:
    LDX $16                     ; F426
    INX                         ; F428
    STX $16                     ; F429
    CPX #$15                    ; F42B
    BNE LF3CC                   ; F42D
    LDA NMIFlag                 ; F42F
    AND #$DF                    ; F431
    STA NMIFlag                 ; F433
    RTS                         ; F435
DrawOneObject:
; evidence: sprite definition from $8001 by object type $08E7,X, then SetObjectChrBanks, SetObjectPalettes, SetObjectHitbox, DrawObjectSprites; same shape as TS DrawOneObject
    LDA $08E7,X                 ; F436
    ASL A                       ; F439
    TAY                         ; F43A
    LDA $8001,Y                 ; F43B
    STA $04                     ; F43E
    LDA $8002,Y                 ; F440
    STA $05                     ; F443
    BCC LF451                   ; F445
    LDA $8101,Y                 ; F447
    STA $04                     ; F44A
    LDA $8102,Y                 ; F44C
    STA $05                     ; F44F
LF451:
    LDA $0A61,X                 ; F451
    AND #$80                    ; F454
    BEQ LF469                   ; F456
    JSR SetObjectChrBanks       ; F458
    JSR SetObjectPalettes       ; F45B
    JSR SetObjectHitbox         ; F45E
    LDA $0A61,X                 ; F461
    AND #$7F                    ; F464
    STA $0A61,X                 ; F466
LF469:
    JSR DrawObjectSprites       ; F469
    RTS                         ; F46C
SetObjectHitbox:
    LDY #$0A                    ; F46D
    LDA ($04),Y                 ; F46F
    STA $0B1E,X                 ; F471
    INY                         ; F474
    LDA ($04),Y                 ; F475
    STA $0B33,X                 ; F477
    INY                         ; F47A
    LDA ($04),Y                 ; F47B
    STA $0B48,X                 ; F47D
    INY                         ; F480
    LDA ($04),Y                 ; F481
    STA $0B5D,X                 ; F483
    INY                         ; F486
    LDA ($04),Y                 ; F487
    STA $0CC2,X                 ; F489
    INY                         ; F48C
    LDA ($04),Y                 ; F48D
    STA $0CD7,X                 ; F48F
    INY                         ; F492
    LDA ($04),Y                 ; F493
    STA $0CEC,X                 ; F495
    INY                         ; F498
    LDA ($04),Y                 ; F499
    STA $0D01,X                 ; F49B
    RTS                         ; F49E
SetObjectChrBanks:
    LDY #$00                    ; F49F
    LDA ($04),Y                 ; F4A1
    STA $00                     ; F4A3
    INY                         ; F4A5
    LDA ($04),Y                 ; F4A6
    STA $01                     ; F4A8
    LSR $01                     ; F4AA
    ROR $00                     ; F4AC
    LSR $01                     ; F4AE
    ROR $00                     ; F4B0
    LSR $01                     ; F4B2
    ROR $00                     ; F4B4
    LSR $01                     ; F4B6
    ROR $00                     ; F4B8
    LSR $01                     ; F4BA
    ROR $00                     ; F4BC
    LSR $01                     ; F4BE
    ROR $00                     ; F4C0
    LDA Reg2010_Shadow          ; F4C2
    AND #$08                    ; F4C4
    BEQ LF4D3                   ; F4C6
    LDA LaunchChrBase           ; F4C8
    ASL A                       ; F4CA
    CLC                         ; F4CB
    .byte $69
; data region $34F4CD-$34F4D2 (code): code reachable from executed code but not decoded: CLC fall-through at $F4CB, reached by BEQ fall-through at $F4C6
    .byte $00,$18,$65,$00,$85,$00
LF4D3:
    LDA Reg2010_Shadow          ; F4D3
    AND #$08                    ; F4D5
    BNE LF4E7                   ; F4D7
    LDA LaunchChrBase           ; F4D9
    ASL A                       ; F4DB
    CLC                         ; F4DC
    ADC #$00                    ; F4DD
    ASL A                       ; F4DF
    ASL A                       ; F4E0
    ASL A                       ; F4E1
    CLC                         ; F4E2
    ADC $00                     ; F4E3
    STA $00                     ; F4E5
LF4E7:
    LDA $0D50                   ; F4E7
    AND #$07                    ; F4EA
    STA $01                     ; F4EC
    LDA $0D50                   ; F4EE
    AND #$F0                    ; F4F1
    LSR A                       ; F4F3
    LSR A                       ; F4F4
    LSR A                       ; F4F5
    LSR A                       ; F4F6
    LSR A                       ; F4F7
    LSR A                       ; F4F8
    TAY                         ; F4F9
LF4FA:
    LDA $00                     ; F4FA
    STA a:ChrBank1000,Y         ; F4FC
    INY                         ; F4FF
    TYA                         ; F500
    AND #$03                    ; F501
    TAY                         ; F503
    INC $00                     ; F504
    DEC $01                     ; F506
    BNE LF4FA                   ; F508
    RTS                         ; F50A
SetObjectPalettes:
    LDX #$00                    ; F50B
    LDY #$02                    ; F50D
    STY $03                     ; F50F
SetObjectPalettesNext:
    LDY $03                     ; F511
    LDA ($04),Y                 ; F513
    STA $00                     ; F515
    INY                         ; F517
    LDA ($04),Y                 ; F518
    STA $01                     ; F51A
    INY                         ; F51C
    STY $03                     ; F51D
    LDA $00                     ; F51F
    ORA $01                     ; F521
    BNE LF528                   ; F523
    JMP SetObjectPalettesLoop   ; F525
LF528:
    LDA $03                     ; F528
    SEC                         ; F52A
    SBC #$04                    ; F52B
    ASL A                       ; F52D
    CLC                         ; F52E
    ADC #$10                    ; F52F
    TAX                         ; F531
    LDY #$00                    ; F532
    INY                         ; F534
    INX                         ; F535
    LDA ($00),Y                 ; F536
    INY                         ; F538
    STA PaletteBuffer,X         ; F539
    INX                         ; F53C
    LDA ($00),Y                 ; F53D
    INY                         ; F53F
    STA PaletteBuffer,X         ; F540
    INX                         ; F543
    LDA ($00),Y                 ; F544
    INY                         ; F546
    STA PaletteBuffer,X         ; F547
    INX                         ; F54A
    TXA                         ; F54B
    SEC                         ; F54C
    SBC #$04                    ; F54D
    CLC                         ; F54F
    ADC #$20                    ; F550
    TAX                         ; F552
    LDA ($00),Y                 ; F553
    INY                         ; F555
    STA PaletteBuffer,X         ; F556
    INX                         ; F559
    LDA ($00),Y                 ; F55A
    INY                         ; F55C
    STA PaletteBuffer,X         ; F55D
    INX                         ; F560
    LDA ($00),Y                 ; F561
    INY                         ; F563
    STA PaletteBuffer,X         ; F564
    INX                         ; F567
    LDA ($00),Y                 ; F568
    INY                         ; F56A
    STA PaletteBuffer,X         ; F56B
    INX                         ; F56E
    TXA                         ; F56F
    SEC                         ; F570
    SBC #$04                    ; F571
    CLC                         ; F573
    ADC #$20                    ; F574
    TAX                         ; F576
    LDA ($00),Y                 ; F577
    INY                         ; F579
    STA PaletteBuffer,X         ; F57A
    INX                         ; F57D
    LDA ($00),Y                 ; F57E
    INY                         ; F580
    STA PaletteBuffer,X         ; F581
    INX                         ; F584
    LDA ($00),Y                 ; F585
    INY                         ; F587
    STA PaletteBuffer,X         ; F588
    INX                         ; F58B
    LDA ($00),Y                 ; F58C
    INY                         ; F58E
    STA PaletteBuffer,X         ; F58F
    INX                         ; F592
    TXA                         ; F593
    SEC                         ; F594
    SBC #$04                    ; F595
    CLC                         ; F597
    ADC #$20                    ; F598
    TAX                         ; F59A
    LDA ($00),Y                 ; F59B
    INY                         ; F59D
    STA PaletteBuffer,X         ; F59E
    INX                         ; F5A1
    LDA ($00),Y                 ; F5A2
    INY                         ; F5A4
    STA PaletteBuffer,X         ; F5A5
    INX                         ; F5A8
    LDA ($00),Y                 ; F5A9
    INY                         ; F5AB
    STA PaletteBuffer,X         ; F5AC
    INX                         ; F5AF
    LDA ($00),Y                 ; F5B0
    INY                         ; F5B2
    STA PaletteBuffer,X         ; F5B3
    INX                         ; F5B6
SetObjectPalettesLoop:
; loop test of SetObjectPalettes (same code as in Paddle Ball)
    LDY $03                     ; F5B7
    CPY #$0A                    ; F5B9
    BEQ LF5C0                   ; F5BB
    JMP SetObjectPalettesNext   ; F5BD
LF5C0:
    LDX $16                     ; F5C0
    RTS                         ; F5C2
DrawObjectSprites:
    LDY #$13                    ; F5C3
    LDA ($04),Y                 ; F5C5
    STA $06                     ; F5C7
    INY                         ; F5C9
LF5CA:
    LDX $38                     ; F5CA
    LDA ($04),Y                 ; F5CC
    CLC                         ; F5CE
    ADC $0D46                   ; F5CF
    STA OAMBuffer,X             ; F5D2
    INY                         ; F5D5
    LDA ($04),Y                 ; F5D6
    CLC                         ; F5D8
    ADC $0D48                   ; F5D9
    STA $0203,X                 ; F5DC
    INY                         ; F5DF
    LDA $0D50                   ; F5E0
    AND #$F0                    ; F5E3
    CLC                         ; F5E5
    ADC ($04),Y                 ; F5E6
    STA $0201,X                 ; F5E8
    INY                         ; F5EB
    LDA $0D4B                   ; F5EC
    AND #$21                    ; F5EF
    EOR ($04),Y                 ; F5F1
    STA $0202,X                 ; F5F3
    INY                         ; F5F6
    LDA $0D48                   ; F5F7
    SEC                         ; F5FA
    SBC $0203,X                 ; F5FB
    BCS LF602                   ; F5FE
    EOR #$FF                    ; F600
LF602:
    CMP #$80                    ; F602
    BCC LF60B                   ; F604
    LDA #$F4                    ; F606
    STA OAMBuffer,X             ; F608
LF60B:
    LDA $38                     ; F60B
    CLC                         ; F60D
    ADC #$C4                    ; F60E
    STA $38                     ; F610
    DEC $06                     ; F612
    BNE LF5CA                   ; F614
    RTS                         ; F616
ClrACTFun:
    LDA #$F8                    ; F617
    STA OAMBuffer               ; F619
    STA $0204                   ; F61C
    STA $0208                   ; F61F
    STA $020C                   ; F622
    STA $0210                   ; F625
    STA $0214                   ; F628
    STA $0218                   ; F62B
    STA $021C                   ; F62E
    STA $0220                   ; F631
    STA $0224                   ; F634
    STA $0228                   ; F637
    STA $022C                   ; F63A
    STA $0230                   ; F63D
    STA $0234                   ; F640
    STA $0238                   ; F643
    STA $023C                   ; F646
    STA $0240                   ; F649
    STA $0244                   ; F64C
    STA $0248                   ; F64F
    STA $024C                   ; F652
    STA $0250                   ; F655
    STA $0254                   ; F658
    STA $0258                   ; F65B
    STA $025C                   ; F65E
    STA $0260                   ; F661
    STA $0264                   ; F664
    STA $0268                   ; F667
    STA $026C                   ; F66A
    STA $0270                   ; F66D
    STA $0274                   ; F670
    STA $0278                   ; F673
    STA $027C                   ; F676
    STA $0280                   ; F679
    STA $0284                   ; F67C
    STA $0288                   ; F67F
    STA $028C                   ; F682
    STA $0290                   ; F685
    STA $0294                   ; F688
    STA $0298                   ; F68B
    STA $029C                   ; F68E
    STA $02A0                   ; F691
    STA $02A4                   ; F694
    STA $02A8                   ; F697
    STA $02AC                   ; F69A
    STA $02B0                   ; F69D
    STA $02B4                   ; F6A0
    STA $02B8                   ; F6A3
    STA $02BC                   ; F6A6
    STA $02C0                   ; F6A9
    STA $02C4                   ; F6AC
    STA $02C8                   ; F6AF
    STA $02CC                   ; F6B2
    STA $02D0                   ; F6B5
    STA $02D4                   ; F6B8
    STA $02D8                   ; F6BB
    STA $02DC                   ; F6BE
    STA $02E0                   ; F6C1
    STA $02E4                   ; F6C4
    STA $02E8                   ; F6C7
    STA $02EC                   ; F6CA
    STA $02F0                   ; F6CD
    STA $02F4                   ; F6D0
    STA $02F8                   ; F6D3
    STA $02FC                   ; F6D6
    LDA $38                     ; F6D9
    CLC                         ; F6DB
    ADC #$4C                    ; F6DC
    STA $38                     ; F6DE
    RTS                         ; F6E0
DrawSpriteByIndex:
    ASL A                       ; F6E1
    TAY                         ; F6E2
    LDA $8001,Y                 ; F6E3
    STA $04                     ; F6E6
    LDA $8002,Y                 ; F6E8
    STA $05                     ; F6EB
    BCC LF6F9                   ; F6ED
    LDA $8101,Y                 ; F6EF
    STA $04                     ; F6F2
    LDA $8102,Y                 ; F6F4
    STA $05                     ; F6F7
LF6F9:
    JSR DrawObjectSprites       ; F6F9
    RTS                         ; F6FC
    .byte $20,$0A,$F7,$20,$12,$F7,$20,$1A,$F7,$20,$22,$F7,$60,$A0,$00,$A2
    .byte $00,$20,$2A,$F7,$60,$A0,$10,$A2,$04,$20,$2A,$F7,$60,$A0,$20,$A2
    .byte $08,$20,$2A,$F7,$60,$A0,$30,$A2,$0C,$20,$2A,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F72A
    STA $0410,X                 ; F72C
    INY                         ; F72F
    LDA ($04),Y                 ; F730
    STA $0411,X                 ; F732
    INY                         ; F735
    LDA ($04),Y                 ; F736
    STA $0412,X                 ; F738
    INY                         ; F73B
    LDA ($04),Y                 ; F73C
    STA $0413,X                 ; F73E
    INY                         ; F741
    LDA ($04),Y                 ; F742
    STA $0430,X                 ; F744
    INY                         ; F747
    LDA ($04),Y                 ; F748
    STA $0431,X                 ; F74A
    INY                         ; F74D
    LDA ($04),Y                 ; F74E
    STA $0432,X                 ; F750
    INY                         ; F753
    LDA ($04),Y                 ; F754
    STA $0433,X                 ; F756
    INY                         ; F759
    LDA ($04),Y                 ; F75A
    STA $0450,X                 ; F75C
    INY                         ; F75F
    LDA ($04),Y                 ; F760
    STA $0451,X                 ; F762
    INY                         ; F765
    LDA ($04),Y                 ; F766
    STA $0452,X                 ; F768
    INY                         ; F76B
    LDA ($04),Y                 ; F76C
    STA $0453,X                 ; F76E
    INY                         ; F771
    LDA ($04),Y                 ; F772
    STA $0470,X                 ; F774
    INY                         ; F777
    LDA ($04),Y                 ; F778
    STA $0471,X                 ; F77A
    INY                         ; F77D
    LDA ($04),Y                 ; F77E
    STA $0472,X                 ; F780
    INY                         ; F783
    LDA ($04),Y                 ; F784
    STA $0473,X                 ; F786
    LDA PaletteBuffer,X         ; F789
    STA $0410,X                 ; F78C
    RTS                         ; F78F
ProMain:
    CLD                         ; F790
    SEI                         ; F791
    LDX #$FF                    ; F792
    TXS                         ; F794
    LDA #$00                    ; F795
    STA PPUCTRL                 ; F797
    STA PPUMASK                 ; F79A
    STA PPUSCROLL               ; F79D
    STA PPUSCROLL               ; F7A0
    STA VT_TIMER_IRQOFF         ; F7A3
    LDX #$02                    ; F7A6
LF7A8:
    BIT PPUSTATUS               ; F7A8
    BPL LF7A8                   ; F7AB
LF7AD:
    BIT PPUSTATUS               ; F7AD
    BMI LF7AD                   ; F7B0
    DEX                         ; F7B2
    BNE LF7A8                   ; F7B3
    LDA #$C0                    ; F7B5
    STA JOY2                    ; F7B7
    LDX #$00                    ; F7BA
    LDA #$3F                    ; F7BC
    STA PPUADDR                 ; F7BE
    LDA #$00                    ; F7C1
    STA PPUADDR                 ; F7C3
LF7C6:
    LDA #$3F                    ; F7C6
    STA PPUDATA                 ; F7C8
    DEX                         ; F7CB
    BNE LF7C6                   ; F7CC
    LDA #$20                    ; F7CE
    STA PPUADDR                 ; F7D0
    LDA #$00                    ; F7D3
    STA PPUADDR                 ; F7D5
    LDX #$00                    ; F7D8
    LDY #$00                    ; F7DA
LF7DC:
    LDA #$00                    ; F7DC
    STA PPUDATA                 ; F7DE
    INY                         ; F7E1
    BNE LF7DC                   ; F7E2
    INX                         ; F7E4
    CPX #$10                    ; F7E5
    BNE LF7DC                   ; F7E7
    LDA #$00                    ; F7E9
    LDX #$00                    ; F7EB
LF7ED:
    STA $00,X                   ; F7ED
    STA OAMBuffer,X             ; F7EF
    STA VramQueue,X             ; F7F2
    STA PaletteBuffer,X         ; F7F5
    STA $0500,X                 ; F7F8
    STA $0600,X                 ; F7FB
    STA $0700,X                 ; F7FE
    INX                         ; F801
    BNE LF7ED                   ; F802
    LDA $01FD                   ; F804
    STA Reg2018_Shadow          ; F807
    LDA $01FE                   ; F809
    STA LaunchChrBase           ; F80C
    LDA $01FF                   ; F80E
    STA LaunchSubGame           ; F811
    LDA #$00                    ; F813
    STA SND_CHN                 ; F815
    LDA #<NMIAPPFun             ; F818
    STA NMIFunPtr               ; F81A
    LDA #>NMIAPPFun             ; F81C
    STA $3D                     ; F81E
    LDA #<LF9CD                 ; F820
    STA IRQFunPtr               ; F822
    LDA #>LF9CD                 ; F824
    STA $3B                     ; F826
    LDA #$00                    ; F828
    STA IRQEnable               ; F82A
    LDA #$FF                    ; F82C
    STA PortC000Val             ; F82E
    LDA #$80                    ; F830
    STA PPUCTRL                 ; F832
    LDA #$1E                    ; F835
    STA PPUMASK                 ; F837
    CLI                         ; F83A
ProMainLoop:
; evidence: per-frame loop of ProMain: object updates, RunStateMachine, hit checks, DrawObjects, WaitNMI, JMP back
    LDA NMIFlag                 ; F83B
    ORA #$80                    ; F83D
    STA NMIFlag                 ; F83F
    JSR ClrACTFun               ; F841
    JSR BiosKeyFun              ; F844
    JSR AllEVTCVTFun            ; F847
    JSR AllEVTPosiFun           ; F84A
    JSR SpawnMapListObjects     ; F84D
    JSR RunStateMachine         ; F850
    LDA $9000                   ; F853
    JSR CheckHitsSlot0vs1to16   ; F856
    JSR PlayerRunFun            ; F859
    JSR UpdateMapScroll         ; F85C
    JSR AllEVTRunFunFrom1       ; F85F
    JSR AllEVTActFunBanked      ; F862
    JSR ClearHitFlags           ; F865
    JSR DrawObjects             ; F868
    LDA NMIFlag                 ; F86B
    AND #$7F                    ; F86D
    STA NMIFlag                 ; F86F
    JSR WaitNMI                 ; F871
    JMP ProMainLoop             ; F874
AllEVTCVTFun:
; evidence: same as AllEVTCVTFun in other modules; 21 slots with $09E3 bit 7
    LDX #$00                    ; F877
LF879:
    LDA $09E3,X                 ; F879
    AND #$80                    ; F87C
    BEQ LF88B                   ; F87E
    LDA $0B72,X                 ; F880
    STA AddrA000Bank            ; F883
    JSR MapRomA000              ; F885
    JSR EVTCVTFun               ; F888
LF88B:
    INX                         ; F88B
    CPX #$15                    ; F88C
    BNE LF879                   ; F88E
    RTS                         ; F890
AllEVTPosiFun:
; evidence: same as AllEVTPosiFun in other modules; EVTPosiFun for 21 slots with $09E3 bit 6
    LDX #$00                    ; F891
LF893:
    LDA $09E3,X                 ; F893
    AND #$40                    ; F896
    BEQ LF89D                   ; F898
    JSR EVTPosiFun              ; F89A
LF89D:
    INX                         ; F89D
    CPX #$15                    ; F89E
    BNE LF893                   ; F8A0
    RTS                         ; F8A2
PlayerRunFun:
    LDX #$00                    ; F8A3
LF8A5:
    LDA $09E3,X                 ; F8A5
    AND #$40                    ; F8A8
    BEQ LF8B7                   ; F8AA
    LDA $0B72,X                 ; F8AC
    STA AddrA000Bank            ; F8AF
    JSR MapRomA000              ; F8B1
    JSR EVTRunFun               ; F8B4
LF8B7:
    INX                         ; F8B7
    CPX #$01                    ; F8B8
    BNE LF8A5                   ; F8BA
    RTS                         ; F8BC
AllEVTRunFunFrom1:
; evidence: same as AllEVTRunFunFrom1 in other modules; slots 1-20, bank $0B72,X mapped, EVTRunFun
    LDX #$01                    ; F8BD
LF8BF:
    LDA $09E3,X                 ; F8BF
    AND #$40                    ; F8C2
    BEQ LF8D1                   ; F8C4
    LDA $0B72,X                 ; F8C6
    STA AddrA000Bank            ; F8C9
    JSR MapRomA000              ; F8CB
    JSR EVTRunFun               ; F8CE
LF8D1:
    INX                         ; F8D1
    CPX #$15                    ; F8D2
    BNE LF8BF                   ; F8D4
    RTS                         ; F8D6
AllEVTActFunBanked:
    LDA NMIFlag                 ; F8D7
    AND #$F7                    ; F8D9
    STA NMIFlag                 ; F8DB
    LDX #$00                    ; F8DD
LF8DF:
    LDA $09E3,X                 ; F8DF
    AND #$40                    ; F8E2
    BEQ LF8F1                   ; F8E4
    LDA $0B72,X                 ; F8E6
    STA AddrA000Bank            ; F8E9
    JSR MapRomA000              ; F8EB
    JSR EVTActFun               ; F8EE
LF8F1:
    INX                         ; F8F1
    CPX #$15                    ; F8F2
    BNE LF8DF                   ; F8F4
    RTS                         ; F8F6
    .byte $A2,$00,$BD,$E3,$09,$29,$40,$F0,$13,$BD,$0D,$0A,$29,$80,$D0,$0C
    .byte $BD,$54,$08,$9D,$BD,$08,$BD,$93,$08,$9D,$D2,$08,$E8,$E0,$15,$D0
    .byte $E1,$60
NMI:
    PHP                         ; F919
    PHA                         ; F91A
    TXA                         ; F91B
    PHA                         ; F91C
    TYA                         ; F91D
    PHA                         ; F91E
    JSR JmpNMIFunPtr            ; F91F
    LDA Addr8000Bank            ; F922
    PHA                         ; F924
    LDA #$08                    ; F925
    STA Addr8000Bank            ; F927
    JSR MapRom8000              ; F929
    JSR UpdateSound             ; F92C
    PLA                         ; F92F
    STA Addr8000Bank            ; F930
    JSR MapRom8000              ; F932
    PLA                         ; F935
    TAY                         ; F936
    PLA                         ; F937
    TAX                         ; F938
    PLA                         ; F939
    PLP                         ; F93A
    RTI                         ; F93B
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F93C
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F940
    LDA #$00                    ; F943
    STA $29                     ; F945
    STA $2A                     ; F947
    STA $2B                     ; F949
    JSR RestartIrqTimer         ; F94B
    LDA PPUCTRL_Shadow          ; F94E
    AND #$7F                    ; F950
    STA PPUCTRL                 ; F952
    LDA PPUMASK_Shadow          ; F955
    AND #$E7                    ; F957
    STA PPUMASK                 ; F959
    LDA NMIFlag                 ; F95C
    AND #$80                    ; F95E
    BNE LF993                   ; F960
    LDA FrameCounter            ; F962
    CLC                         ; F964
    ADC #$01                    ; F965
    STA FrameCounter            ; F967
    LDA $27                     ; F969
    ADC #$00                    ; F96B
    STA $27                     ; F96D
    LDA $28                     ; F96F
    ADC #$00                    ; F971
    STA $28                     ; F973
    JSR WriteChrBanks           ; F975
    JSR NmiVramBurst            ; F978
    JSR UploadColumnFromStack   ; F97B
    JSR FlushVramQueue          ; F97E
    JSR UploadPalette           ; F981
    LDA #$00                    ; F984
    STA VT_DMACTRL              ; F986
    LDA #$00                    ; F989
    STA OAMADDR                 ; F98B
    LDA #$02                    ; F98E
    STA OAMDMA                  ; F990
LF993:
    LDA ScrollX                 ; F993
    STA PPUSCROLL               ; F995
    LDA ScrollY                 ; F998
    STA PPUSCROLL               ; F99A
    LDA Reg4106_Shadow          ; F99D
    STA VT_4106                 ; F99F
    LDA Reg2010_Shadow          ; F9A2
    STA VT_GFXCTRL1             ; F9A4
    LDA Reg2018_Shadow          ; F9A7
    STA VT_CHR_VA18             ; F9A9
    LDA PPUCTRL_Shadow          ; F9AC
    ORA #$80                    ; F9AE
    STA PPUCTRL                 ; F9B0
    LDA PPUMASK_Shadow          ; F9B3
    STA PPUMASK                 ; F9B5
    RTS                         ; F9B8
IRQ:
    PHP                         ; F9B9
    PHA                         ; F9BA
    TXA                         ; F9BB
    PHA                         ; F9BC
    TYA                         ; F9BD
    PHA                         ; F9BE
    JSR JmpIRQFunPtr            ; F9BF
    PLA                         ; F9C2
    TAY                         ; F9C3
    PLA                         ; F9C4
    TAX                         ; F9C5
    PLA                         ; F9C6
    PLP                         ; F9C7
    RTI                         ; F9C8
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; F9C9
    .byte $60
LF9CD:
    LDY #$0A                    ; F9CD
LF9CF:
    DEY                         ; F9CF
    BNE LF9CF                   ; F9D0
    LDA #$00                    ; F9D2
    STA VT_TIMER_IRQOFF         ; F9D4
    INC $0583                   ; F9D7
    LDA $0583                   ; F9DA
    STA PPUSCROLL               ; F9DD
    LDA #$00                    ; F9E0
    STA PPUSCROLL               ; F9E2
    LDA #<LF9F5                 ; F9E5
    STA IRQFunPtr               ; F9E7
    LDA #>LF9F5                 ; F9E9
    STA $3B                     ; F9EB
    LDA #$18                    ; F9ED
    STA PortC000Val             ; F9EF
    JSR RestartIrqTimer         ; F9F1
    RTS                         ; F9F4
LF9F5:
    LDY #$08                    ; F9F5
LF9F7:
    DEY                         ; F9F7
    BNE LF9F7                   ; F9F8
    LDA #$00                    ; F9FA
    STA VT_TIMER_IRQOFF         ; F9FC
    INC $0584                   ; F9FF
    INC $0584                   ; FA02
    LDA $0584                   ; FA05
    STA PPUSCROLL               ; FA08
    LDA #$00                    ; FA0B
    STA PPUSCROLL               ; FA0D
    LDA #<LFA20                 ; FA10
    STA IRQFunPtr               ; FA12
    LDA #>LFA20                 ; FA14
    STA $3B                     ; FA16
    LDA #$20                    ; FA18
    STA PortC000Val             ; FA1A
    JSR RestartIrqTimer         ; FA1C
    RTS                         ; FA1F
LFA20:
    LDY #$08                    ; FA20
LFA22:
    DEY                         ; FA22
    BNE LFA22                   ; FA23
    LDA #$00                    ; FA25
    STA VT_TIMER_IRQOFF         ; FA27
    INC $0585                   ; FA2A
    INC $0585                   ; FA2D
    INC $0585                   ; FA30
    LDA $0585                   ; FA33
    STA PPUSCROLL               ; FA36
    LDA #$00                    ; FA39
    STA PPUSCROLL               ; FA3B
    LDA #<LFA4E                 ; FA3E
    STA IRQFunPtr               ; FA40
    LDA #>LFA4E                 ; FA42
    STA $3B                     ; FA44
    LDA #$20                    ; FA46
    STA PortC000Val             ; FA48
    JSR RestartIrqTimer         ; FA4A
    RTS                         ; FA4D
LFA4E:
    LDY #$0A                    ; FA4E
LFA50:
    DEY                         ; FA50
    BNE LFA50                   ; FA51
    LDA #$00                    ; FA53
    STA VT_TIMER_IRQOFF         ; FA55
    LDA PPUMASK_Shadow          ; FA58
    AND #$EF                    ; FA5A
    STA PPUMASK                 ; FA5C
    LDA #$00                    ; FA5F
    STA PPUSCROLL               ; FA61
    LDA #$00                    ; FA64
    STA PPUSCROLL               ; FA66
    LDA #<LF9CD                 ; FA69
    STA IRQFunPtr               ; FA6B
    LDA #>LF9CD                 ; FA6D
    STA $3B                     ; FA6F
    LDA #$58                    ; FA71
    STA PortC000Val             ; FA73
    RTS                         ; FA75
    .incbin "baserom.bin", $34FA76, $0584   ; 0% read by CPU
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
