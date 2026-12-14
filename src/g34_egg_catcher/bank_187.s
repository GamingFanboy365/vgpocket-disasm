; Egg Catcher -- bank $187, file $30E000-$30FFFF, CPU $E000-$FFFF
; code 5220 bytes, CPU data 87, graphics 4, untouched 5412
.segment "BANK_187"

    .byte $0E
LE001:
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
UploadMapColumn:
; NMI: when $87 bit 5 is set, clears it and pops 30 bytes from the stack page into PPU column ($8B/$8A) with the +32 increment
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
; IRQEnable set: PortC000Val to $4101/$4102 and write $4103+IRQEnable (IRQ on); otherwise write $4103 (IRQ off)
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
MultiplySigned16x16:
; $00-$03 = $04/$05 * $06/$07, signed: both made positive, 16-step shift-and-add, the 32-bit result negated when exactly one was negative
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
    .byte $17,$05,$60
HandlePause:
    LDA $3F                     ; E614
    BEQ LE61D                   ; E616
    CMP #$FF                    ; E618
    BNE LE62B                   ; E61A
    RTS                         ; E61C
LE61D:
    LDA PadPressed              ; E61D
    AND #$10                    ; E61F
    BEQ LE64D                   ; E621
    JSR SpawnPauseObject        ; E623
    LDA #$FF                    ; E626
    STA $3F                     ; E628
    RTS                         ; E62A
LE62B:
    LDA NMIFlag                 ; E62B
    ORA #$80                    ; E62D
    STA NMIFlag                 ; E62F
    JSR ClrACTFun               ; E631
    JSR BiosKeyFun              ; E634
    JSR DrawObjects             ; E637
    LDA NMIFlag                 ; E63A
    AND #$7F                    ; E63C
    STA NMIFlag                 ; E63E
    JSR WaitNMI                 ; E640
    LDA PadPressed              ; E643
    AND #$10                    ; E645
    BEQ LE62B                   ; E647
    LDA #$00                    ; E649
    STA $3F                     ; E64B
LE64D:
    RTS                         ; E64D
; library code that never runs (static decode, see tools/libcode.py)
    LDA PPUCTRL_Shadow          ; E64E
    AND #$7F                    ; E650
    STA PPUCTRL                 ; E652
    JSR ClearPaletteBuffer      ; E655
    JSR WaitVBlankStart         ; E658
    JSR UploadPalette           ; E65B
    JSR WaitVBlankEnd           ; E65E
    LDA PPUCTRL_Shadow          ; E661
    STA PPUCTRL                 ; E663
    RTS                         ; E666
; library code that never runs (static decode, see tools/libcode.py)
    TYA                         ; E667
    PHA                         ; E668
    LDA $0F                     ; E669
    STA $14                     ; E66B
    LDA #$00                    ; E66D
    STA $15                     ; E66F
    ASL $14                     ; E671
    ROL $15                     ; E673
    ASL $14                     ; E675
    ROL $15                     ; E677
    LDA $14                     ; E679
    CLC                         ; E67B
    STA $14                     ; E67C
    LDA $15                     ; E67E
    STA $15                     ; E680
    LDY #$00                    ; E682
    LDA ($14),Y                 ; E684
    STA $04                     ; E686
    INY                         ; E688
    LDA ($14),Y                 ; E689
    STA $05                     ; E68B
    LDA $10                     ; E68D
    STA $06                     ; E68F
    LDA $11                     ; E691
    STA $07                     ; E693
    JSR MultiplySigned16x16     ; E695
    LDA $01                     ; E698
    STA $056D                   ; E69A
    LDA $02                     ; E69D
    STA $056D                   ; E69F
    CMP #$80                    ; E6A2
    LDA #$00                    ; E6A4
    BCC LE6AA                   ; E6A6
    LDA #$FF                    ; E6A8
LE6AA:
    STA $056D                   ; E6AA
    LDY #$02                    ; E6AD
    LDA ($14),Y                 ; E6AF
    STA $04                     ; E6B1
    INY                         ; E6B3
    LDA ($14),Y                 ; E6B4
    STA $05                     ; E6B6
    LDA $10                     ; E6B8
    STA $06                     ; E6BA
    LDA $11                     ; E6BC
    STA $07                     ; E6BE
    JSR MultiplySigned16x16     ; E6C0
    LDA $01                     ; E6C3
    STA $10                     ; E6C5
    LDA $02                     ; E6C7
    STA $11                     ; E6C9
    LDA $11                     ; E6CB
    BPL LE6E0                   ; E6CD
    LDA $10                     ; E6CF
    EOR #$FF                    ; E6D1
    CLC                         ; E6D3
    ADC #$01                    ; E6D4
    STA $10                     ; E6D6
    LDA $11                     ; E6D8
    EOR #$FF                    ; E6DA
    ADC #$00                    ; E6DC
    STA $11                     ; E6DE
LE6E0:
    LDA $0E                     ; E6E0
    STA $14                     ; E6E2
    LDA #$00                    ; E6E4
    STA $15                     ; E6E6
    ASL $14                     ; E6E8
    ROL $15                     ; E6EA
    ASL $14                     ; E6EC
    ROL $15                     ; E6EE
    LDA $14                     ; E6F0
    CLC                         ; E6F2
    STA $14                     ; E6F3
    LDA $15                     ; E6F5
    STA $15                     ; E6F7
    LDY #$00                    ; E6F9
    LDA ($14),Y                 ; E6FB
    STA $04                     ; E6FD
    INY                         ; E6FF
    LDA ($14),Y                 ; E700
    STA $05                     ; E702
    LDA $10                     ; E704
    STA $06                     ; E706
    LDA $11                     ; E708
    STA $07                     ; E70A
    JSR MultiplySigned16x16     ; E70C
    LDA $01                     ; E70F
    STA $0910,X                 ; E711
    LDA $02                     ; E714
    STA $0920,X                 ; E716
    CMP #$80                    ; E719
    LDA #$00                    ; E71B
    BCC LE721                   ; E71D
    LDA #$FF                    ; E71F
LE721:
    STA $0930,X                 ; E721
    LDY #$02                    ; E724
    LDA ($14),Y                 ; E726
    STA $04                     ; E728
    INY                         ; E72A
    LDA ($14),Y                 ; E72B
    STA $05                     ; E72D
    LDA $10                     ; E72F
    STA $06                     ; E731
    LDA $11                     ; E733
    STA $07                     ; E735
    JSR MultiplySigned16x16     ; E737
    LDA $01                     ; E73A
    STA $0940,X                 ; E73C
    LDA $02                     ; E73F
    STA $0950,X                 ; E741
    CMP #$80                    ; E744
    LDA #$00                    ; E746
    BCC LE74C                   ; E748
    LDA #$FF                    ; E74A
LE74C:
    STA $0960,X                 ; E74C
    PLA                         ; E74F
    TAY                         ; E750
    RTS                         ; E751
LE752:
    RTS                         ; E752
EVTCVTFun:
    LDA EVTConvert,X            ; E753
    AND #$80                    ; E756
    BEQ LE752                   ; E758
    LDA EVTType,X               ; E75A
    ASL A                       ; E75D
    TAY                         ; E75E
    LDA B185_B000,Y             ; E75F
    STA $02                     ; E762
    LDA B185_B000+1,Y           ; E764
    STA $03                     ; E767
    BCC LE775                   ; E769
    LDA B185_B0FF+1,Y           ; E76B
    STA $02                     ; E76E
    LDA B185_B0FF+2,Y           ; E770
    STA $03                     ; E773
LE775:
    LDA $0820,X                 ; E775
    AND #$F0                    ; E778
    LSR A                       ; E77A
    LSR A                       ; E77B
    LSR A                       ; E77C
    CLC                         ; E77D
    ADC $02                     ; E77E
    STA $02                     ; E780
    LDA $03                     ; E782
    ADC #$00                    ; E784
    STA $03                     ; E786
    LDY #$00                    ; E788
    LDA ($02),Y                 ; E78A
    STA $04                     ; E78C
    INY                         ; E78E
    LDA ($02),Y                 ; E78F
    STA $05                     ; E791
    LDA $0820,X                 ; E793
    AND #$0F                    ; E796
    ASL A                       ; E798
    TAY                         ; E799
    LDA ($04),Y                 ; E79A
    STA $02                     ; E79C
    INY                         ; E79E
    LDA ($04),Y                 ; E79F
    STA $03                     ; E7A1
    LDA EVTAction,X             ; E7A3
    ASL A                       ; E7A6
    TAY                         ; E7A7
    BCC LE7B1                   ; E7A8
    LDA $03                     ; E7AA
    CLC                         ; E7AC
    ADC #$01                    ; E7AD
    STA $03                     ; E7AF
LE7B1:
    LDA ($02),Y                 ; E7B1
    STA $04                     ; E7B3
    INY                         ; E7B5
    LDA ($02),Y                 ; E7B6
    STA $05                     ; E7B8
    LDY #$00                    ; E7BA
    LDA ($04),Y                 ; E7BC
    STA $0A20,X                 ; E7BE
    INY                         ; E7C1
    LDA ($04),Y                 ; E7C2
    STA $0A30,X                 ; E7C4
    INY                         ; E7C7
    LDA ($04),Y                 ; E7C8
    STA $08E0,X                 ; E7CA
    INY                         ; E7CD
    LDA ($04),Y                 ; E7CE
    STA $0900,X                 ; E7D0
    INY                         ; E7D3
    LDA EVTConvert,X            ; E7D4
    AND #$20                    ; E7D7
    BNE LE7F2                   ; E7D9
    LDA #$00                    ; E7DB
    STA $0B40,X                 ; E7DD
    STA $0B50,X                 ; E7E0
    STA $0B60,X                 ; E7E3
    STA $0B70,X                 ; E7E6
    STA $0B80,X                 ; E7E9
    STA $0B90,X                 ; E7EC
    JSR SetObjectSpeed          ; E7EF
LE7F2:
    LDA EVTConvert,X            ; E7F2
    AND #$10                    ; E7F5
    BNE LE803                   ; E7F7
    LDA #$00                    ; E7F9
    STA $08D0,X                 ; E7FB
    LDA #$00                    ; E7FE
    STA $08F0,X                 ; E800
LE803:
    LDA $04                     ; E803
    CLC                         ; E805
    ADC #$08                    ; E806
    STA $0A00,X                 ; E808
    LDA $05                     ; E80B
    ADC #$00                    ; E80D
    STA $0A10,X                 ; E80F
    LDA #$40                    ; E812
    STA EVTConvert,X            ; E814
    LDA #$FF                    ; E817
    STA $08B0,X                 ; E819
    RTS                         ; E81C
EVTRunFun:
    LDA $0A20,X                 ; E81D
    STA $04                     ; E820
    LDA $0A30,X                 ; E822
    STA $05                     ; E825
    JMP ($0004)                 ; E827
    .byte $60
ClearObject:
    LDA #$FF                    ; E82B
    STA EVTType,X               ; E82D
    LDA #$FF                    ; E830
    STA $0BE0,X                 ; E832
    LDA #$FF                    ; E835
    STA $08B0,X                 ; E837
    LDA #$00                    ; E83A
    STA $09D0,X                 ; E83C
    LDA #$00                    ; E83F
    STA $09E0,X                 ; E841
    LDA #$00                    ; E844
    STA EVTSpeed,X              ; E846
    LDA #$00                    ; E849
    STA $0820,X                 ; E84B
    LDA #$00                    ; E84E
    STA $0A60,X                 ; E850
    LDA #$00                    ; E853
    STA $0A70,X                 ; E855
    LDA #$00                    ; E858
    STA $0A80,X                 ; E85A
    LDA #$00                    ; E85D
    STA $0A90,X                 ; E85F
    LDA #$00                    ; E862
    STA EVTConvert,X            ; E864
    RTS                         ; E867
EVTActFun:
    LDA $0A00,X                 ; E868
    STA $04                     ; E86B
    LDA $0A10,X                 ; E86D
    STA $05                     ; E870
    LDA $08F0,X                 ; E872
    TAY                         ; E875
    LDA ($04),Y                 ; E876
    CMP $08B0,X                 ; E878
    BEQ LE8A4                   ; E87B
    LDA $0AC0,X                 ; E87D
    AND #$08                    ; E880
    BEQ LE88B                   ; E882
    LDA $08B0,X                 ; E884
    CMP #$FF                    ; E887
    BNE LE89F                   ; E889
LE88B:
    LDA NMIFlag                 ; E88B
    AND #$08                    ; E88D
    BNE LE8A4                   ; E88F
    LDA NMIFlag                 ; E891
    ORA #$08                    ; E893
    STA NMIFlag                 ; E895
    LDA $09D0,X                 ; E897
    ORA #$80                    ; E89A
    STA $09D0,X                 ; E89C
LE89F:
    LDA ($04),Y                 ; E89F
    STA $08B0,X                 ; E8A1
LE8A4:
    LDA EVTConvert,X            ; E8A4
    AND #$10                    ; E8A7
    BNE LE8CB                   ; E8A9
    LDA $08D0,X                 ; E8AB
    CLC                         ; E8AE
    ADC #$01                    ; E8AF
    CMP $08E0,X                 ; E8B1
    BCC LE8C8                   ; E8B4
    LDA $08F0,X                 ; E8B6
    CLC                         ; E8B9
    ADC #$01                    ; E8BA
    CMP $0900,X                 ; E8BC
    BCC LE8C3                   ; E8BF
    LDA #$00                    ; E8C1
LE8C3:
    STA $08F0,X                 ; E8C3
    LDA #$00                    ; E8C6
LE8C8:
    STA $08D0,X                 ; E8C8
LE8CB:
    RTS                         ; E8CB
EVTPosiFun:
    LDA EVTConvert,X            ; E8CC
    AND #$20                    ; E8CF
    BNE LE8E2                   ; E8D1
    LDA EVTSpeed,X              ; E8D3
    AND #$7F                    ; E8D6
    AND FrameCounter            ; E8D8
    BNE LE8E2                   ; E8DA
    JSR MoveObjectY             ; E8DC
    JSR MoveObjectX             ; E8DF
LE8E2:
    RTS                         ; E8E2
MoveObjectY:
    LDA $08C0,X                 ; E8E3
    AND #$10                    ; E8E6
    BNE LE950                   ; E8E8
    LDA $0B40,X                 ; E8EA
    CLC                         ; E8ED
    ADC $0910,X                 ; E8EE
    STA $0910,X                 ; E8F1
    LDA $0920,X                 ; E8F4
    ADC $0B50,X                 ; E8F7
    STA $0920,X                 ; E8FA
    LDA $0930,X                 ; E8FD
    ADC $0B60,X                 ; E900
    STA $0930,X                 ; E903
    LDA $0830,X                 ; E906
    CLC                         ; E909
    ADC $0910,X                 ; E90A
    STA $0830,X                 ; E90D
    LDA $0920,X                 ; E910
    ADC #$00                    ; E913
    STA $0AF0,X                 ; E915
    LDA $0930,X                 ; E918
    ADC #$00                    ; E91B
    STA $0B00,X                 ; E91D
    LDA $08C0,X                 ; E920
    AND #$04                    ; E923
    BEQ LE93C                   ; E925
    LDA $0AF0,X                 ; E927
    EOR #$FF                    ; E92A
    CLC                         ; E92C
    ADC #$01                    ; E92D
    STA $0AF0,X                 ; E92F
    LDA $0B00,X                 ; E932
    EOR #$FF                    ; E935
    ADC #$00                    ; E937
    STA $0B00,X                 ; E939
LE93C:
    LDA EVTYPosiL,X             ; E93C
    CLC                         ; E93F
    ADC $0AF0,X                 ; E940
    STA EVTYPosiL,X             ; E943
    LDA $0850,X                 ; E946
    ADC $0B00,X                 ; E949
    STA $0850,X                 ; E94C
    RTS                         ; E94F
LE950:
    LDA $0830,X                 ; E950
    CLC                         ; E953
    ADC $0910,X                 ; E954
    STA $0830,X                 ; E957
    LDA $0920,X                 ; E95A
    ADC #$00                    ; E95D
    STA $0AF0,X                 ; E95F
    STA $0920,X                 ; E962
    LDA $0930,X                 ; E965
    ADC #$00                    ; E968
    STA $0B00,X                 ; E96A
    STA $0930,X                 ; E96D
    LDA $08C0,X                 ; E970
    AND #$04                    ; E973
    BEQ LE98C                   ; E975
    LDA $0AF0,X                 ; E977
    EOR #$FF                    ; E97A
    CLC                         ; E97C
    ADC #$01                    ; E97D
    STA $0AF0,X                 ; E97F
    LDA $0B00,X                 ; E982
    EOR #$FF                    ; E985
    ADC #$00                    ; E987
    STA $0B00,X                 ; E989
LE98C:
    LDA EVTYPosiL,X             ; E98C
    CLC                         ; E98F
    ADC $0AF0,X                 ; E990
    STA EVTYPosiL,X             ; E993
    LDA $0850,X                 ; E996
    ADC $0B00,X                 ; E999
    STA $0850,X                 ; E99C
    RTS                         ; E99F
MoveObjectX:
    LDA $08C0,X                 ; E9A0
    AND #$08                    ; E9A3
    BNE LEA0D                   ; E9A5
    LDA $0B70,X                 ; E9A7
    CLC                         ; E9AA
    ADC $0940,X                 ; E9AB
    STA $0940,X                 ; E9AE
    LDA $0950,X                 ; E9B1
    ADC $0B80,X                 ; E9B4
    STA $0950,X                 ; E9B7
    LDA $0960,X                 ; E9BA
    ADC $0B90,X                 ; E9BD
    STA $0960,X                 ; E9C0
    LDA $0860,X                 ; E9C3
    CLC                         ; E9C6
    ADC $0940,X                 ; E9C7
    STA $0860,X                 ; E9CA
    LDA $0950,X                 ; E9CD
    ADC #$00                    ; E9D0
    STA $0B20,X                 ; E9D2
    LDA $0960,X                 ; E9D5
    ADC #$00                    ; E9D8
    STA $0B30,X                 ; E9DA
    LDA $08C0,X                 ; E9DD
    AND #$02                    ; E9E0
    BEQ LE9F9                   ; E9E2
    LDA $0B20,X                 ; E9E4
    EOR #$FF                    ; E9E7
    CLC                         ; E9E9
    ADC #$01                    ; E9EA
    STA $0B20,X                 ; E9EC
    LDA $0B30,X                 ; E9EF
    EOR #$FF                    ; E9F2
    ADC #$00                    ; E9F4
    STA $0B30,X                 ; E9F6
LE9F9:
    LDA EVTXPosiL,X             ; E9F9
    CLC                         ; E9FC
    ADC $0B20,X                 ; E9FD
    STA EVTXPosiL,X             ; EA00
    LDA $0880,X                 ; EA03
    ADC $0B30,X                 ; EA06
    STA $0880,X                 ; EA09
    RTS                         ; EA0C
LEA0D:
    LDA $0860,X                 ; EA0D
    CLC                         ; EA10
    ADC $0940,X                 ; EA11
    STA $0860,X                 ; EA14
    LDA $0950,X                 ; EA17
    ADC #$00                    ; EA1A
    STA $0B20,X                 ; EA1C
    STA $0950,X                 ; EA1F
    LDA $0960,X                 ; EA22
    ADC #$00                    ; EA25
    STA $0B30,X                 ; EA27
    STA $0960,X                 ; EA2A
    LDA $08C0,X                 ; EA2D
    AND #$02                    ; EA30
    BEQ LEA49                   ; EA32
    LDA $0B20,X                 ; EA34
    EOR #$FF                    ; EA37
    CLC                         ; EA39
    ADC #$01                    ; EA3A
    STA $0B20,X                 ; EA3C
    LDA $0B30,X                 ; EA3F
    EOR #$FF                    ; EA42
    ADC #$00                    ; EA44
    STA $0B30,X                 ; EA46
LEA49:
    LDA EVTXPosiL,X             ; EA49
    CLC                         ; EA4C
    ADC $0B20,X                 ; EA4D
    STA EVTXPosiL,X             ; EA50
    LDA $0880,X                 ; EA53
    ADC $0B30,X                 ; EA56
    STA $0880,X                 ; EA59
    RTS                         ; EA5C
    LDA #$00                    ; EA5D
    STA $0B40,X                 ; EA5F
    STA $0B50,X                 ; EA62
    STA $0B60,X                 ; EA65
    RTS                         ; EA68
ClearObjectAccelX:
; zeroes the X acceleration $0B70/$0B80/$0B90 of object X (MoveObjectX adds it to the X speed)
    LDA #$00                    ; EA69
    STA $0B70,X                 ; EA6B
    STA $0B80,X                 ; EA6E
    STA $0B90,X                 ; EA71
    RTS                         ; EA74
    .byte $20,$5D,$EA,$20,$5D,$EA,$60
StopObjectY:
    LDA #$00                    ; EA7C
    STA $0910,X                 ; EA7E
    STA $0920,X                 ; EA81
    STA $0930,X                 ; EA84
    RTS                         ; EA87
StopObjectX:
    LDA #$00                    ; EA88
    STA $0940,X                 ; EA8A
    STA $0950,X                 ; EA8D
    STA $0960,X                 ; EA90
    RTS                         ; EA93
    .byte $20,$7C,$EA,$20,$7C,$EA,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40
    .byte $08,$60
    LDA EVTXPosiL,X             ; EAA6
    SEC                         ; EAA9
    SBC $0B20,X                 ; EAAA
    STA EVTXPosiL,X             ; EAAD
    RTS                         ; EAB0
    .byte $20,$9B,$EA,$20,$A6,$EA,$60
SetObjectSpeed:
    LDA #$00                    ; EAB8
    STA $0930,X                 ; EABA
    LDA ($04),Y                 ; EABD
    STA $0910,X                 ; EABF
    INY                         ; EAC2
    LDA ($04),Y                 ; EAC3
    STA $0920,X                 ; EAC5
    BPL LEACF                   ; EAC8
    LDA #$FF                    ; EACA
    STA $0930,X                 ; EACC
LEACF:
    INY                         ; EACF
    LDA #$00                    ; EAD0
    STA $0960,X                 ; EAD2
    LDA ($04),Y                 ; EAD5
    STA $0940,X                 ; EAD7
    INY                         ; EADA
    LDA ($04),Y                 ; EADB
    STA $0950,X                 ; EADD
    BPL LEAE7                   ; EAE0
    LDA #$FF                    ; EAE2
    STA $0960,X                 ; EAE4
LEAE7:
    INY                         ; EAE7
    RTS                         ; EAE8
ClearAllObjects:
    LDX #$00                    ; EAE9
LEAEB:
    JSR ClearObject             ; EAEB
    INX                         ; EAEE
    CPX #$10                    ; EAEF
    BNE LEAEB                   ; EAF1
    JSR ClrACTFun               ; EAF3
    LDX #$00                    ; EAF6
LEAF8:
    LDA #$FF                    ; EAF8
    STA $0201,X                 ; EAFA
    TXA                         ; EAFD
    CLC                         ; EAFE
    ADC #$04                    ; EAFF
    TAX                         ; EB01
    BNE LEAF8                   ; EB02
    RTS                         ; EB04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$B8,$EA,$60
SpawnObjectSlot0:
    LDA #$00                    ; EB22
    STA $06                     ; EB24
    LDA #$01                    ; EB26
    STA $07                     ; EB28
    JSR SpawnObject             ; EB2A
    RTS                         ; EB2D
SpawnObjectSlots1to11:
    LDA #$01                    ; EB2E
    STA $06                     ; EB30
    LDA #$0C                    ; EB32
    STA $07                     ; EB34
    JSR SpawnObject             ; EB36
    RTS                         ; EB39
SpawnObjectSlot12:
    LDA #$0C                    ; EB3A
    STA $06                     ; EB3C
    LDA #$0D                    ; EB3E
    STA $07                     ; EB40
    JSR SpawnObject             ; EB42
    RTS                         ; EB45
    .byte $A9,$0D,$85,$06,$A9,$0E,$85,$07,$20,$6A,$EB,$60,$A9,$0E,$85,$06
    .byte $A9,$0F,$85,$07,$20,$6A,$EB,$60
SpawnObjectSlot15:
    LDA #$0F                    ; EB5E
    STA $06                     ; EB60
    LDA #$10                    ; EB62
    STA $07                     ; EB64
    JSR SpawnObject             ; EB66
    RTS                         ; EB69
SpawnObject:
    STX $16                     ; EB6A
    LDX $06                     ; EB6C
LEB6E:
    LDA EVTType,X               ; EB6E
    CMP #$FF                    ; EB71
    BNE LEB7C                   ; EB73
    JSR InitObject              ; EB75
    LDX $16                     ; EB78
    SEC                         ; EB7A
    RTS                         ; EB7B
LEB7C:
    INX                         ; EB7C
    CPX $07                     ; EB7D
    BNE LEB6E                   ; EB7F
    LDX $16                     ; EB81
    CLC                         ; EB83
    RTS                         ; EB84
InitObject:
    LDY #$00                    ; EB85
    LDA ($04),Y                 ; EB87
    STA EVTType,X               ; EB89
    INY                         ; EB8C
    LDA ($04),Y                 ; EB8D
    STA EVTAction,X             ; EB8F
    INY                         ; EB92
    LDA ($04),Y                 ; EB93
    STA $0820,X                 ; EB95
    INY                         ; EB98
    LDA ($04),Y                 ; EB99
    STA EVTAngle,X              ; EB9B
    INY                         ; EB9E
    LDA ($04),Y                 ; EB9F
    STA EVTYPosiL,X             ; EBA1
    INY                         ; EBA4
    LDA ($04),Y                 ; EBA5
    STA $0850,X                 ; EBA7
    INY                         ; EBAA
    LDA ($04),Y                 ; EBAB
    STA EVTXPosiL,X             ; EBAD
    INY                         ; EBB0
    LDA ($04),Y                 ; EBB1
    STA $0880,X                 ; EBB3
    INY                         ; EBB6
    LDA ($04),Y                 ; EBB7
    STA $09D0,X                 ; EBB9
    INY                         ; EBBC
    LDA ($04),Y                 ; EBBD
    STA $08C0,X                 ; EBBF
    INY                         ; EBC2
    LDA ($04),Y                 ; EBC3
    STA $09B0,X                 ; EBC5
    INY                         ; EBC8
    LDA ($04),Y                 ; EBC9
    STA $09C0,X                 ; EBCB
    INY                         ; EBCE
    LDA ($04),Y                 ; EBCF
    STA EVTPROBank,X            ; EBD1
    INY                         ; EBD4
    LDA ($04),Y                 ; EBD5
    STA $0AB0,X                 ; EBD7
    INY                         ; EBDA
    LDA ($04),Y                 ; EBDB
    AND #$F0                    ; EBDD
    ASL A                       ; EBDF
    STA $0AC0,X                 ; EBE0
    LDA ($04),Y                 ; EBE3
    AND #$08                    ; EBE5
    ORA $0AC0,X                 ; EBE7
    ORA #$01                    ; EBEA
    STA $0AC0,X                 ; EBEC
    INY                         ; EBEF
    LDA ($04),Y                 ; EBF0
    STA $0AD0,X                 ; EBF2
    LDA $16                     ; EBF5
    STA EVTParent,X             ; EBF7
    LDA #$80                    ; EBFA
    STA EVTConvert,X            ; EBFC
    RTS                         ; EBFF
CheckAnimLastTick:
; Z set when object X is on the last frame ($08F0+1 = $0900) and the last tick of it ($08D0+1 = $08E0)
    LDA $08F0,X                 ; EC00
    CLC                         ; EC03
    ADC #$01                    ; EC04
    CMP $0900,X                 ; EC06
    BNE LEC14                   ; EC09
    LDA $08D0,X                 ; EC0B
    CLC                         ; EC0E
    ADC #$01                    ; EC0F
    CMP $08E0,X                 ; EC11
LEC14:
    RTS                         ; EC14
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
EmptyRoutine:
; a lone RTS; called just before the SpawnObject wrappers of the map records and at $BB1F
    RTS                         ; EC28
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD
    .byte $80,$08,$85,$15,$60
    STA $0F                     ; EC3E
    AND #$80                    ; EC40
    BEQ LEC46                   ; EC42
    LDA #$FF                    ; EC44
LEC46:
    STA $0E                     ; EC46
    LDA $08C0,X                 ; EC48
    AND #$80                    ; EC4B
    CMP #$80                    ; EC4D
    LDA $0A80,X                 ; EC4F
    BCC LEC57                   ; EC52
    LDA $0A60,X                 ; EC54
LEC57:
    CLC                         ; EC57
    ADC EVTYPosiL,X             ; EC58
    STA $12                     ; EC5B
    LDA $0850,X                 ; EC5D
    ADC #$00                    ; EC60
    STA $13                     ; EC62
    LDA $12                     ; EC64
    CLC                         ; EC66
    ADC $0F                     ; EC67
    STA $12                     ; EC69
    LDA $13                     ; EC6B
    ADC $0E                     ; EC6D
    STA $13                     ; EC6F
    LDA EVTXPosiL,X             ; EC71
    STA $14                     ; EC74
    LDA $0880,X                 ; EC76
    STA $15                     ; EC79
    RTS                         ; EC7B
    LDA $08C0,X                 ; EC7C
    AND #$80                    ; EC7F
    CMP #$80                    ; EC81
    LDA $0A60,X                 ; EC83
    BCC LEC8B                   ; EC86
    LDA $0A80,X                 ; EC88
LEC8B:
    STA $0F                     ; EC8B
    LDA EVTYPosiL,X             ; EC8D
    SEC                         ; EC90
    SBC $0F                     ; EC91
    STA $12                     ; EC93
    LDA $0850,X                 ; EC95
    SBC #$00                    ; EC98
    STA $13                     ; EC9A
    LDA EVTXPosiL,X             ; EC9C
    STA $14                     ; EC9F
    LDA $0880,X                 ; ECA1
    STA $15                     ; ECA4
    RTS                         ; ECA6
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; ECCD
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA $08C0,X                 ; ECF9
    AND #$80                    ; ECFC
    CMP #$80                    ; ECFE
    LDA $0A80,X                 ; ED00
    BCC LED08                   ; ED03
    LDA $0A60,X                 ; ED05
LED08:
    CLC                         ; ED08
    ADC EVTYPosiL,X             ; ED09
    STA $12                     ; ED0C
    LDA $0850,X                 ; ED0E
    ADC #$00                    ; ED11
    STA $13                     ; ED13
    LDA $08C0,X                 ; ED15
    AND #$40                    ; ED18
    CMP #$40                    ; ED1A
    LDA $0A90,X                 ; ED1C
    BCC LED24                   ; ED1F
    LDA $0A70,X                 ; ED21
LED24:
    CLC                         ; ED24
    ADC EVTXPosiL,X             ; ED25
    STA $14                     ; ED28
    LDA $0880,X                 ; ED2A
    ADC #$00                    ; ED2D
    STA $15                     ; ED2F
    RTS                         ; ED31
    LDA $08C0,X                 ; ED32
    AND #$80                    ; ED35
    CMP #$80                    ; ED37
    LDA $0A80,X                 ; ED39
    BCC LED41                   ; ED3C
    LDA $0A60,X                 ; ED3E
LED41:
    CLC                         ; ED41
    ADC EVTYPosiL,X             ; ED42
    STA $12                     ; ED45
    LDA $0850,X                 ; ED47
    ADC #$00                    ; ED4A
    STA $13                     ; ED4C
    LDA $08C0,X                 ; ED4E
    AND #$40                    ; ED51
    CMP #$40                    ; ED53
    LDA $0A70,X                 ; ED55
    BCC LED5D                   ; ED58
    LDA $0A90,X                 ; ED5A
LED5D:
    STA $0F                     ; ED5D
    LDA EVTXPosiL,X             ; ED5F
    SEC                         ; ED62
    SBC $0F                     ; ED63
    STA $14                     ; ED65
    LDA $0880,X                 ; ED67
    SBC #$00                    ; ED6A
    STA $15                     ; ED6C
    RTS                         ; ED6E
    LDA $08C0,X                 ; ED6F
    AND #$80                    ; ED72
    CMP #$80                    ; ED74
    LDA $0A60,X                 ; ED76
    BCC LED7E                   ; ED79
    LDA $0A80,X                 ; ED7B
LED7E:
    STA $0F                     ; ED7E
    LDA EVTYPosiL,X             ; ED80
    SEC                         ; ED83
    SBC $0F                     ; ED84
    STA $12                     ; ED86
    LDA $0850,X                 ; ED88
    SBC #$00                    ; ED8B
    STA $13                     ; ED8D
    LDA $08C0,X                 ; ED8F
    AND #$40                    ; ED92
    CMP #$40                    ; ED94
    LDA $0A90,X                 ; ED96
    BCC LED9E                   ; ED99
    LDA $0A70,X                 ; ED9B
LED9E:
    CLC                         ; ED9E
    ADC EVTXPosiL,X             ; ED9F
    STA $14                     ; EDA2
    LDA $0880,X                 ; EDA4
    ADC #$00                    ; EDA7
    STA $15                     ; EDA9
    RTS                         ; EDAB
    LDA $08C0,X                 ; EDAC
    AND #$80                    ; EDAF
    CMP #$80                    ; EDB1
    LDA $0A60,X                 ; EDB3
    BCC LEDBB                   ; EDB6
    LDA $0A80,X                 ; EDB8
LEDBB:
    STA $0F                     ; EDBB
    LDA EVTYPosiL,X             ; EDBD
    SEC                         ; EDC0
    SBC $0F                     ; EDC1
    STA $12                     ; EDC3
    LDA $0850,X                 ; EDC5
    SBC #$00                    ; EDC8
    STA $13                     ; EDCA
    LDA $08C0,X                 ; EDCC
    AND #$40                    ; EDCF
    CMP #$40                    ; EDD1
    LDA $0A70,X                 ; EDD3
    BCC LEDDB                   ; EDD6
    LDA $0A90,X                 ; EDD8
LEDDB:
    STA $0F                     ; EDDB
    LDA EVTXPosiL,X             ; EDDD
    SEC                         ; EDE0
    SBC $0F                     ; EDE1
    STA $14                     ; EDE3
    LDA $0880,X                 ; EDE5
    SBC #$00                    ; EDE8
    STA $15                     ; EDEA
    RTS                         ; EDEC
    .byte $A9,$00,$85,$0E,$20,$FA,$ED,$B0,$03,$20,$F8,$EE,$60
    LDA $0BE0,X                 ; EDFA
    CMP #$FF                    ; EDFD
    BNE LEE03                   ; EDFF
    CLC                         ; EE01
    RTS                         ; EE02
LEE03:
    TAY                         ; EE03
    LDA $09D0,Y                 ; EE04
    AND #$30                    ; EE07
    BNE LEE0D                   ; EE09
    CLC                         ; EE0B
    RTS                         ; EE0C
LEE0D:
    LDA $08C0,Y                 ; EE0D
    AND #$80                    ; EE10
    CMP #$80                    ; EE12
    LDA $0BC0,Y                 ; EE14
    BCC LEE1C                   ; EE17
    LDA $0BA0,Y                 ; EE19
LEE1C:
    CLC                         ; EE1C
    ADC EVTYPosiL,Y             ; EE1D
    CLC                         ; EE20
    SBC $13                     ; EE21
    BCS LEE27                   ; EE23
    CLC                         ; EE25
    RTS                         ; EE26
LEE27:
    LDA $08C0,Y                 ; EE27
    AND #$80                    ; EE2A
    CMP #$80                    ; EE2C
    LDA $0BA0,Y                 ; EE2E
    BCC LEE36                   ; EE31
    LDA $0BC0,Y                 ; EE33
LEE36:
    EOR #$FF                    ; EE36
    CLC                         ; EE38
    ADC #$01                    ; EE39
    CLC                         ; EE3B
    ADC EVTYPosiL,Y             ; EE3C
    SEC                         ; EE3F
    SBC $13                     ; EE40
    BCC LEE46                   ; EE42
    CLC                         ; EE44
    RTS                         ; EE45
LEE46:
    EOR #$FF                    ; EE46
    CLC                         ; EE48
    ADC #$01                    ; EE49
    LSR A                       ; EE4B
    LSR A                       ; EE4C
    LSR A                       ; EE4D
    STA $07                     ; EE4E
    LDA $08C0,Y                 ; EE50
    AND #$40                    ; EE53
    CMP #$40                    ; EE55
    LDA $0BD0,Y                 ; EE57
    BCC LEE5F                   ; EE5A
    LDA $0BB0,Y                 ; EE5C
LEE5F:
    CLC                         ; EE5F
    ADC EVTXPosiL,Y             ; EE60
    CLC                         ; EE63
    SBC $12                     ; EE64
    BCS LEE6A                   ; EE66
    CLC                         ; EE68
    RTS                         ; EE69
LEE6A:
    LDA $08C0,Y                 ; EE6A
    AND #$40                    ; EE6D
    CMP #$40                    ; EE6F
    LDA $0BB0,Y                 ; EE71
    BCC LEE79                   ; EE74
    LDA $0BC0,Y                 ; EE76
LEE79:
    EOR #$FF                    ; EE79
    CLC                         ; EE7B
    ADC #$01                    ; EE7C
    CLC                         ; EE7E
    ADC EVTXPosiL,Y             ; EE7F
    SEC                         ; EE82
    SBC $12                     ; EE83
    BCC LEE89                   ; EE85
    CLC                         ; EE87
    RTS                         ; EE88
LEE89:
    EOR #$FF                    ; EE89
    CLC                         ; EE8B
    ADC #$01                    ; EE8C
    LSR A                       ; EE8E
    LSR A                       ; EE8F
    LSR A                       ; EE90
    STA $06                     ; EE91
    LDA $0BA0,Y                 ; EE93
    CLC                         ; EE96
    ADC $0BC0,Y                 ; EE97
    LSR A                       ; EE9A
    LSR A                       ; EE9B
    LSR A                       ; EE9C
    STA $0F                     ; EE9D
    LDA $08C0,Y                 ; EE9F
    AND #$80                    ; EEA2
    BEQ LEEAD                   ; EEA4
    LDA $0F                     ; EEA6
    CLC                         ; EEA8
    SBC $07                     ; EEA9
    STA $07                     ; EEAB
LEEAD:
    LDA $0BB0,Y                 ; EEAD
    CLC                         ; EEB0
    ADC $0BD0,Y                 ; EEB1
    LSR A                       ; EEB4
    LSR A                       ; EEB5
    LSR A                       ; EEB6
    STA $0E                     ; EEB7
    LDA $08C0,Y                 ; EEB9
    AND #$40                    ; EEBC
    BEQ LEEC7                   ; EEBE
    LDA $0E                     ; EEC0
    CLC                         ; EEC2
    SBC $06                     ; EEC3
    STA $06                     ; EEC5
LEEC7:
    LDA $07                     ; EEC7
    BEQ LEED6                   ; EEC9
    LDA $06                     ; EECB
    CLC                         ; EECD
    ADC $0E                     ; EECE
    STA $06                     ; EED0
    DEC $07                     ; EED2
    BNE LEEC7                   ; EED4
LEED6:
    LDA EVTPROBank,Y            ; EED6
    STA Addr8000Bank            ; EED9
    JSR MapRom8000              ; EEDB
    LDA $0A40,Y                 ; EEDE
    STA $04                     ; EEE1
    LDA $0A50,Y                 ; EEE3
    STA $05                     ; EEE6
    LDY $06                     ; EEE8
    LDA ($04),Y                 ; EEEA
    STA $0E                     ; EEEC
    LDA EVTPROBank,X            ; EEEE
    STA Addr8000Bank            ; EEF1
    JSR MapRom8000              ; EEF3
    SEC                         ; EEF6
    RTS                         ; EEF7
    .byte $A5,$81,$85,$30,$20,$2A,$E2,$A5,$13,$85,$00,$A5,$6F,$85,$01,$20
    .byte $9A,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$78,$85,$04,$C8,$B1,$78
    .byte $85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$0E,$60,$A9,$00,$20,$3E,$EC,$20,$ED,$ED,$A5
    .byte $0E,$29,$07,$20,$E9,$E1,$78,$EF,$57,$F0,$61,$F0,$63,$F0,$7E,$F0
    .byte $A9,$F8,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$C9,$03,$D0,$15
    .byte $BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69,$FF,$9D,$50
    .byte $08,$20,$63,$F0,$60,$A9,$F8,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29
    .byte $07,$C9,$04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50
    .byte $08,$69,$FF,$9D,$50,$08,$20,$7E,$F0,$60,$A9,$08,$20,$3E,$EC,$20
    .byte $ED,$ED,$A5,$0E,$29,$07,$C9,$01,$D0,$15,$BD,$40,$08,$18,$69,$08
    .byte $9D,$40,$08,$BD,$50,$08,$69,$00,$9D,$50,$08,$20,$57,$F0,$60,$A9
    .byte $08,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD
    .byte $40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69,$00,$9D,$50,$08
    .byte $20,$63,$F0,$60,$A9,$08,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07
    .byte $C9,$04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08
    .byte $69,$00,$9D,$50,$08,$20,$7E,$F0,$60,$20,$F9,$EC,$20,$ED,$ED,$A5
    .byte $0E,$29,$07,$C9,$01,$D0,$04,$20,$57,$F0,$60,$20,$32,$ED,$20,$ED
    .byte $ED,$A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$57,$F0,$60,$18,$60
    LDA EVTYPosiL,X             ; F057
    AND #$F8                    ; F05A
    STA EVTYPosiL,X             ; F05C
    SEC                         ; F05F
    RTS                         ; F060
    .byte $18,$60
    LDA EVTXPosiL,X             ; F063
    AND #$07                    ; F066
    STA $10                     ; F068
    LDA EVTYPosiL,X             ; F06A
    AND #$F8                    ; F06D
    STA $11                     ; F06F
    LDA $11                     ; F071
    CLC                         ; F073
    ADC #$07                    ; F074
    SEC                         ; F076
    SBC $10                     ; F077
    STA EVTYPosiL,X             ; F079
    SEC                         ; F07C
    RTS                         ; F07D
    LDA EVTXPosiL,X             ; F07E
    AND #$07                    ; F081
    STA $10                     ; F083
    LDA EVTYPosiL,X             ; F085
    AND #$F8                    ; F088
    STA $11                     ; F08A
    LDA $11                     ; F08C
    CLC                         ; F08E
    ADC #$00                    ; F08F
    CLC                         ; F091
    ADC $10                     ; F092
    STA EVTYPosiL,X             ; F094
    SEC                         ; F097
    RTS                         ; F098
    .byte $BD,$20,$0B,$C9,$80,$B0,$16,$20,$F9,$EC,$20,$ED,$ED,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$A6,$EA,$20,$88,$EA,$38,$60,$20,$32,$ED
    .byte $20,$ED,$ED,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$A6,$EA,$20,$88
    .byte $EA,$38,$60,$18,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F0CE
    AND #$01                    ; F0D0
    BEQ LF0E7                   ; F0D2
    LDA PadHeld                 ; F0D4
    AND #$FD                    ; F0D6
    ORA #$01                    ; F0D8
    STA PadHeld                 ; F0DA
    LDA EVTConvert,X            ; F0DC
    AND #$FD                    ; F0DF
    ORA #$01                    ; F0E1
    STA EVTConvert,X            ; F0E3
    RTS                         ; F0E6
LF0E7:
    LDA PadHeld                 ; F0E7
    AND #$02                    ; F0E9
    BEQ LF0FF                   ; F0EB
    LDA PadHeld                 ; F0ED
    AND #$FD                    ; F0EF
    ORA #$01                    ; F0F1
    STA PadHeld                 ; F0F3
    LDA EVTConvert,X            ; F0F5
    AND #$FE                    ; F0F8
    ORA #$02                    ; F0FA
    STA EVTConvert,X            ; F0FC
LF0FF:
    RTS                         ; F0FF
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F100
    AND #$01                    ; F103
    BEQ LF11A                   ; F105
    LDA EVTConvert,X            ; F107
    AND #$FE                    ; F10A
    STA EVTConvert,X            ; F10C
    LDA $08C0,X                 ; F10F
    AND #$BF                    ; F112
    AND #$FD                    ; F114
    STA $08C0,X                 ; F116
    RTS                         ; F119
LF11A:
    LDA EVTConvert,X            ; F11A
    AND #$02                    ; F11D
    BEQ LF133                   ; F11F
    LDA EVTConvert,X            ; F121
    AND #$FD                    ; F124
    STA EVTConvert,X            ; F126
    LDA $08C0,X                 ; F129
    ORA #$40                    ; F12C
    ORA #$02                    ; F12E
    STA $08C0,X                 ; F130
LF133:
    RTS                         ; F133
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$58,$F1,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$86,$F1,$20,$BC,$F1,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$F2,$F1,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$F9,$EC,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$A6,$EA,$20,$88,$EA,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$32,$ED,$A5,$12,$C9,$08,$B0,$06,$20,$A6,$EA,$20,$88
    .byte $EA,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0AF0,X                 ; F186
    CMP #$80                    ; F189
    BCS LF1A0                   ; F18B
    LDA $80                     ; F18D
    AND #$04                    ; F18F
    BEQ LF19A                   ; F191
    LDA EVTYPosiL,X             ; F193
    CMP #$78                    ; F196
    BCS LF1A0                   ; F198
LF19A:
    LDA #$00                    ; F19A
    STA $0AF0,X                 ; F19C
    RTS                         ; F19F
LF1A0:
    LDA $0AF0,X                 ; F1A0
    CMP #$80                    ; F1A3
    BCC LF1BB                   ; F1A5
    LDA $80                     ; F1A7
    AND #$08                    ; F1A9
    BEQ LF1B6                   ; F1AB
    LDA EVTYPosiL,X             ; F1AD
    CMP #$78                    ; F1B0
    BEQ LF1BB                   ; F1B2
    BCC LF1BB                   ; F1B4
LF1B6:
    LDA #$00                    ; F1B6
    STA $0AF0,X                 ; F1B8
LF1BB:
    RTS                         ; F1BB
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0B20,X                 ; F1BC
    CMP #$80                    ; F1BF
    BCS LF1D6                   ; F1C1
    LDA $80                     ; F1C3
    AND #$01                    ; F1C5
    BEQ LF1D0                   ; F1C7
    LDA EVTXPosiL,X             ; F1C9
    CMP #$80                    ; F1CC
    BCS LF1D6                   ; F1CE
LF1D0:
    LDA #$00                    ; F1D0
    STA $0B20,X                 ; F1D2
    RTS                         ; F1D5
LF1D6:
    LDA $0B20,X                 ; F1D6
    CMP #$80                    ; F1D9
    BCC LF1F1                   ; F1DB
    LDA $80                     ; F1DD
    AND #$02                    ; F1DF
    BEQ LF1EC                   ; F1E1
    LDA EVTXPosiL,X             ; F1E3
    CMP #$80                    ; F1E6
    BEQ LF1F1                   ; F1E8
    BCC LF1F1                   ; F1EA
LF1EC:
    LDA #$00                    ; F1EC
    STA $0B20,X                 ; F1EE
LF1F1:
    RTS                         ; F1F1
    .byte $A5,$80,$29,$04,$F0,$13,$BD,$40,$08,$38,$E5,$7E,$C9,$78,$F0,$09
    .byte $90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08,$F0,$11,$BD
    .byte $40,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9,$01,$85,$7E
    .byte $A5,$80,$29,$04,$F0,$13,$BD,$70,$08,$38,$E5,$7F,$C9,$80,$F0,$09
    .byte $90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02,$F0,$11,$BD
    .byte $70,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9,$01,$85,$7F
    .byte $60,$20,$88,$EA,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9
    .byte $01,$9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$00,$F1,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0920,X                 ; F26F
    AND #$80                    ; F272
    BEQ LF29F                   ; F274
    LDA EVTYPosiL,X             ; F276
    SEC                         ; F279
    SBC #$18                    ; F27A
    CMP #$08                    ; F27C
    BCS LF289                   ; F27E
    LDA #$00                    ; F280
    STA $0920,X                 ; F282
    STA $0930,X                 ; F285
    RTS                         ; F288
LF289:
    LDA PadHeld                 ; F289
    AND #$80                    ; F28B
    BNE LF297                   ; F28D
    LDA #$00                    ; F28F
    STA $0920,X                 ; F291
    STA $0930,X                 ; F294
LF297:
    RTS                         ; F297
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF29F:
    LDA $0920,X                 ; F29F
    CMP #$07                    ; F2A2
    BCC LF2AB                   ; F2A4
    LDA #$00                    ; F2A6
    STA $0910,X                 ; F2A8
LF2AB:
    RTS                         ; F2AB
DrawObjects:
    LDA NMIFlag                 ; F2AC
    ORA #$20                    ; F2AE
    STA NMIFlag                 ; F2B0
    LDX #$00                    ; F2B2
    STX $16                     ; F2B4
LF2B6:
    LDX $16                     ; F2B6
    LDA EVTConvert,X            ; F2B8
    AND #$C0                    ; F2BB
    BEQ LF310                   ; F2BD
    LDA $08B0,X                 ; F2BF
    CMP #$FF                    ; F2C2
    BEQ LF310                   ; F2C4
    LDA EVTSpeed,X              ; F2C6
    AND #$80                    ; F2C9
    BNE LF2ED                   ; F2CB
    LDA EVTYPosiL,X             ; F2CD
    SEC                         ; F2D0
    SBC $8C                     ; F2D1
    STA EVTDispY,X              ; F2D3
    LDA $0850,X                 ; F2D6
    SBC $8D                     ; F2D9
    BNE LF310                   ; F2DB
    LDA EVTXPosiL,X             ; F2DD
    SEC                         ; F2E0
    SBC $8E                     ; F2E1
    STA EVTDispX,X              ; F2E3
    LDA $0880,X                 ; F2E6
    SBC $8F                     ; F2E9
    BNE LF310                   ; F2EB
LF2ED:
    LDA EVTDispY,X              ; F2ED
    STA $0C06                   ; F2F0
    LDA EVTDispX,X              ; F2F3
    STA $0C08                   ; F2F6
    LDA $08C0,X                 ; F2F9
    STA $0C0B                   ; F2FC
    LDA $0AC0,X                 ; F2FF
    STA $0C10                   ; F302
    LDA $0AB0,X                 ; F305
    STA Addr8000Bank            ; F308
    JSR MapRom8000              ; F30A
    JSR DrawObject              ; F30D
LF310:
    LDX $16                     ; F310
    INX                         ; F312
    STX $16                     ; F313
    CPX #$10                    ; F315
    BNE LF2B6                   ; F317
    LDA NMIFlag                 ; F319
    AND #$DF                    ; F31B
    STA NMIFlag                 ; F31D
    RTS                         ; F31F
DrawObject:
    LDA $08B0,X                 ; F320
    ASL A                       ; F323
    TAY                         ; F324
    LDA $8001,Y                 ; F325
    STA $04                     ; F328
    LDA $8002,Y                 ; F32A
    STA $05                     ; F32D
    BCC LF33B                   ; F32F
    LDA $8101,Y                 ; F331
    STA $04                     ; F334
    LDA $8102,Y                 ; F336
    STA $05                     ; F339
LF33B:
    LDA $09D0,X                 ; F33B
    AND #$80                    ; F33E
    BEQ LF353                   ; F340
    JSR SetObjectChrBanks       ; F342
    JSR SetObjectPalettes       ; F345
    JSR SetObjectHitbox         ; F348
    LDA $09D0,X                 ; F34B
    AND #$7F                    ; F34E
    STA $09D0,X                 ; F350
LF353:
    JSR DrawObjectSprites       ; F353
    RTS                         ; F356
SetObjectHitbox:
    LDY #$0A                    ; F357
    LDA ($04),Y                 ; F359
    STA $0A60,X                 ; F35B
    INY                         ; F35E
    LDA ($04),Y                 ; F35F
    STA $0A70,X                 ; F361
    INY                         ; F364
    LDA ($04),Y                 ; F365
    STA $0A80,X                 ; F367
    INY                         ; F36A
    LDA ($04),Y                 ; F36B
    STA $0A90,X                 ; F36D
    INY                         ; F370
    LDA ($04),Y                 ; F371
    STA $0BA0,X                 ; F373
    INY                         ; F376
    LDA ($04),Y                 ; F377
    STA $0BB0,X                 ; F379
    INY                         ; F37C
    LDA ($04),Y                 ; F37D
    STA $0BC0,X                 ; F37F
    INY                         ; F382
    LDA ($04),Y                 ; F383
    STA $0BD0,X                 ; F385
    RTS                         ; F388
SetObjectChrBanks:
    LDY #$00                    ; F389
    LDA ($04),Y                 ; F38B
    STA $00                     ; F38D
    INY                         ; F38F
    LDA ($04),Y                 ; F390
    STA $01                     ; F392
    LSR $01                     ; F394
    ROR $00                     ; F396
    LSR $01                     ; F398
    ROR $00                     ; F39A
    LSR $01                     ; F39C
    ROR $00                     ; F39E
    LSR $01                     ; F3A0
    ROR $00                     ; F3A2
    LSR $01                     ; F3A4
    ROR $00                     ; F3A6
    LSR $01                     ; F3A8
    ROR $00                     ; F3AA
    LDA Reg2010_Shadow          ; F3AC
    AND #$08                    ; F3AE
    BEQ LF3BD                   ; F3B0
    LDA LaunchChrBase           ; F3B2
    ASL A                       ; F3B4
    CLC                         ; F3B5
    .byte $69
; data region $30F3B7-$30F3BC (code): code reachable from executed code but not decoded: CLC fall-through at $F3B5, reached by BEQ fall-through at $F3B0
    .byte $00,$18,$65,$00,$85,$00
LF3BD:
    LDA Reg2010_Shadow          ; F3BD
    AND #$08                    ; F3BF
    BNE LF3D1                   ; F3C1
    LDA LaunchChrBase           ; F3C3
    ASL A                       ; F3C5
    CLC                         ; F3C6
    ADC #$00                    ; F3C7
    ASL A                       ; F3C9
    ASL A                       ; F3CA
    ASL A                       ; F3CB
    CLC                         ; F3CC
    ADC $00                     ; F3CD
    STA $00                     ; F3CF
LF3D1:
    LDA $0C10                   ; F3D1
    AND #$07                    ; F3D4
    STA $01                     ; F3D6
    LDA $0C10                   ; F3D8
    AND #$F0                    ; F3DB
    LSR A                       ; F3DD
    LSR A                       ; F3DE
    LSR A                       ; F3DF
    LSR A                       ; F3E0
    LSR A                       ; F3E1
    LSR A                       ; F3E2
    TAY                         ; F3E3
LF3E4:
    LDA $00                     ; F3E4
    STA a:ChrBank1000,Y         ; F3E6
    INY                         ; F3E9
    TYA                         ; F3EA
    AND #$03                    ; F3EB
    TAY                         ; F3ED
    INC $00                     ; F3EE
    DEC $01                     ; F3F0
    BNE LF3E4                   ; F3F2
    RTS                         ; F3F4
SetObjectPalettes:
    LDX #$00                    ; F3F5
    LDY #$02                    ; F3F7
    STY $03                     ; F3F9
SetObjectPalettesNext:
    LDY $03                     ; F3FB
    LDA ($04),Y                 ; F3FD
    STA $00                     ; F3FF
    INY                         ; F401
    LDA ($04),Y                 ; F402
    STA $01                     ; F404
    INY                         ; F406
    STY $03                     ; F407
    LDA $00                     ; F409
    ORA $01                     ; F40B
    BNE LF412                   ; F40D
    JMP SetObjectPalettesLoop   ; F40F
LF412:
    LDA $03                     ; F412
    SEC                         ; F414
    SBC #$04                    ; F415
    ASL A                       ; F417
    CLC                         ; F418
    ADC #$10                    ; F419
    TAX                         ; F41B
    LDY #$00                    ; F41C
    INY                         ; F41E
    INX                         ; F41F
    LDA ($00),Y                 ; F420
    INY                         ; F422
    STA PaletteBuffer,X         ; F423
    INX                         ; F426
    LDA ($00),Y                 ; F427
    INY                         ; F429
    STA PaletteBuffer,X         ; F42A
    INX                         ; F42D
    LDA ($00),Y                 ; F42E
    INY                         ; F430
    STA PaletteBuffer,X         ; F431
    INX                         ; F434
    TXA                         ; F435
    SEC                         ; F436
    SBC #$04                    ; F437
    CLC                         ; F439
    ADC #$20                    ; F43A
    TAX                         ; F43C
    LDA ($00),Y                 ; F43D
    INY                         ; F43F
    STA PaletteBuffer,X         ; F440
    INX                         ; F443
    LDA ($00),Y                 ; F444
    INY                         ; F446
    STA PaletteBuffer,X         ; F447
    INX                         ; F44A
    LDA ($00),Y                 ; F44B
    INY                         ; F44D
    STA PaletteBuffer,X         ; F44E
    INX                         ; F451
    LDA ($00),Y                 ; F452
    INY                         ; F454
    STA PaletteBuffer,X         ; F455
    INX                         ; F458
    TXA                         ; F459
    SEC                         ; F45A
    SBC #$04                    ; F45B
    CLC                         ; F45D
    ADC #$20                    ; F45E
    TAX                         ; F460
    LDA ($00),Y                 ; F461
    INY                         ; F463
    STA PaletteBuffer,X         ; F464
    INX                         ; F467
    LDA ($00),Y                 ; F468
    INY                         ; F46A
    STA PaletteBuffer,X         ; F46B
    INX                         ; F46E
    LDA ($00),Y                 ; F46F
    INY                         ; F471
    STA PaletteBuffer,X         ; F472
    INX                         ; F475
    LDA ($00),Y                 ; F476
    INY                         ; F478
    STA PaletteBuffer,X         ; F479
    INX                         ; F47C
    TXA                         ; F47D
    SEC                         ; F47E
    SBC #$04                    ; F47F
    CLC                         ; F481
    ADC #$20                    ; F482
    TAX                         ; F484
    LDA ($00),Y                 ; F485
    INY                         ; F487
    STA PaletteBuffer,X         ; F488
    INX                         ; F48B
    LDA ($00),Y                 ; F48C
    INY                         ; F48E
    STA PaletteBuffer,X         ; F48F
    INX                         ; F492
    LDA ($00),Y                 ; F493
    INY                         ; F495
    STA PaletteBuffer,X         ; F496
    INX                         ; F499
    LDA ($00),Y                 ; F49A
    INY                         ; F49C
    STA PaletteBuffer,X         ; F49D
    INX                         ; F4A0
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16 (same code as in other games)
    LDY $03                     ; F4A1
    CPY #$0A                    ; F4A3
    BEQ LF4AA                   ; F4A5
    JMP SetObjectPalettesNext   ; F4A7
LF4AA:
    LDX $16                     ; F4AA
    RTS                         ; F4AC
DrawObjectSprites:
    LDY #$13                    ; F4AD
    LDA ($04),Y                 ; F4AF
    STA $06                     ; F4B1
    INY                         ; F4B3
LF4B4:
    LDX $38                     ; F4B4
    LDA ($04),Y                 ; F4B6
    CLC                         ; F4B8
    ADC $0C06                   ; F4B9
    STA OAMBuffer,X             ; F4BC
    INY                         ; F4BF
    LDA ($04),Y                 ; F4C0
    CLC                         ; F4C2
    ADC $0C08                   ; F4C3
    STA $0203,X                 ; F4C6
    INY                         ; F4C9
    LDA $0C10                   ; F4CA
    AND #$F0                    ; F4CD
    CLC                         ; F4CF
    ADC ($04),Y                 ; F4D0
    STA $0201,X                 ; F4D2
    INY                         ; F4D5
    LDA $0C0B                   ; F4D6
    AND #$21                    ; F4D9
    EOR ($04),Y                 ; F4DB
    STA $0202,X                 ; F4DD
    INY                         ; F4E0
    LDA $0C08                   ; F4E1
    SEC                         ; F4E4
    SBC $0203,X                 ; F4E5
    BCS LF4EC                   ; F4E8
    EOR #$FF                    ; F4EA
LF4EC:
    CMP #$80                    ; F4EC
    BCC LF4F5                   ; F4EE
    LDA #$F4                    ; F4F0
    STA OAMBuffer,X             ; F4F2
LF4F5:
    LDA $38                     ; F4F5
    CLC                         ; F4F7
    ADC #$C4                    ; F4F8
    STA $38                     ; F4FA
    DEC $06                     ; F4FC
    BNE LF4B4                   ; F4FE
    RTS                         ; F500
ClrACTFun:
    LDA #$F8                    ; F501
    STA OAMBuffer               ; F503
    STA $0204                   ; F506
    STA $0208                   ; F509
    STA $020C                   ; F50C
    STA $0210                   ; F50F
    STA $0214                   ; F512
    STA $0218                   ; F515
    STA $021C                   ; F518
    STA $0220                   ; F51B
    STA $0224                   ; F51E
    STA $0228                   ; F521
    STA $022C                   ; F524
    STA $0230                   ; F527
    STA $0234                   ; F52A
    STA $0238                   ; F52D
    STA $023C                   ; F530
    STA $0240                   ; F533
    STA $0244                   ; F536
    STA $0248                   ; F539
    STA $024C                   ; F53C
    STA $0250                   ; F53F
    STA $0254                   ; F542
    STA $0258                   ; F545
    STA $025C                   ; F548
    STA $0260                   ; F54B
    STA $0264                   ; F54E
    STA $0268                   ; F551
    STA $026C                   ; F554
    STA $0270                   ; F557
    STA $0274                   ; F55A
    STA $0278                   ; F55D
    STA $027C                   ; F560
    STA $0280                   ; F563
    STA $0284                   ; F566
    STA $0288                   ; F569
    STA $028C                   ; F56C
    STA $0290                   ; F56F
    STA $0294                   ; F572
    STA $0298                   ; F575
    STA $029C                   ; F578
    STA $02A0                   ; F57B
    STA $02A4                   ; F57E
    STA $02A8                   ; F581
    STA $02AC                   ; F584
    STA $02B0                   ; F587
    STA $02B4                   ; F58A
    STA $02B8                   ; F58D
    STA $02BC                   ; F590
    STA $02C0                   ; F593
    STA $02C4                   ; F596
    STA $02C8                   ; F599
    STA $02CC                   ; F59C
    STA $02D0                   ; F59F
    STA $02D4                   ; F5A2
    STA $02D8                   ; F5A5
    STA $02DC                   ; F5A8
    STA $02E0                   ; F5AB
    STA $02E4                   ; F5AE
    STA $02E8                   ; F5B1
    STA $02EC                   ; F5B4
    STA $02F0                   ; F5B7
    STA $02F4                   ; F5BA
    STA $02F8                   ; F5BD
    STA $02FC                   ; F5C0
    LDA $38                     ; F5C3
    CLC                         ; F5C5
    ADC #$4C                    ; F5C6
    STA $38                     ; F5C8
    RTS                         ; F5CA
DrawSpriteByIndex:
    ASL A                       ; F5CB
    TAY                         ; F5CC
    LDA $8001,Y                 ; F5CD
    STA $04                     ; F5D0
    LDA $8002,Y                 ; F5D2
    STA $05                     ; F5D5
    BCC LF5E3                   ; F5D7
    LDA $8101,Y                 ; F5D9
    STA $04                     ; F5DC
    LDA $8102,Y                 ; F5DE
    STA $05                     ; F5E1
LF5E3:
    JSR DrawObjectSprites       ; F5E3
    RTS                         ; F5E6
    .byte $20,$F4,$F5,$20,$FC,$F5,$20,$04,$F6,$20,$0C,$F6,$60,$A0,$00,$A2
    .byte $00,$20,$14,$F6,$60,$A0,$10,$A2,$04,$20,$14,$F6,$60,$A0,$20,$A2
    .byte $08,$20,$14,$F6,$60,$A0,$30,$A2,$0C,$20,$14,$F6,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F614
    STA $0410,X                 ; F616
    INY                         ; F619
    LDA ($04),Y                 ; F61A
    STA $0411,X                 ; F61C
    INY                         ; F61F
    LDA ($04),Y                 ; F620
    STA $0412,X                 ; F622
    INY                         ; F625
    LDA ($04),Y                 ; F626
    STA $0413,X                 ; F628
    INY                         ; F62B
    LDA ($04),Y                 ; F62C
    STA $0430,X                 ; F62E
    INY                         ; F631
    LDA ($04),Y                 ; F632
    STA $0431,X                 ; F634
    INY                         ; F637
    LDA ($04),Y                 ; F638
    STA $0432,X                 ; F63A
    INY                         ; F63D
    LDA ($04),Y                 ; F63E
    STA $0433,X                 ; F640
    INY                         ; F643
    LDA ($04),Y                 ; F644
    STA $0450,X                 ; F646
    INY                         ; F649
    LDA ($04),Y                 ; F64A
    STA $0451,X                 ; F64C
    INY                         ; F64F
    LDA ($04),Y                 ; F650
    STA $0452,X                 ; F652
    INY                         ; F655
    LDA ($04),Y                 ; F656
    STA $0453,X                 ; F658
    INY                         ; F65B
    LDA ($04),Y                 ; F65C
    STA $0470,X                 ; F65E
    INY                         ; F661
    LDA ($04),Y                 ; F662
    STA $0471,X                 ; F664
    INY                         ; F667
    LDA ($04),Y                 ; F668
    STA $0472,X                 ; F66A
    INY                         ; F66D
    LDA ($04),Y                 ; F66E
    STA $0473,X                 ; F670
    LDA PaletteBuffer,X         ; F673
    STA $0410,X                 ; F676
    RTS                         ; F679
ProMain:
    CLD                         ; F67A
    SEI                         ; F67B
    LDX #$FF                    ; F67C
    TXS                         ; F67E
    LDA #$00                    ; F67F
    STA PPUCTRL                 ; F681
    STA PPUMASK                 ; F684
    STA PPUSCROLL               ; F687
    STA PPUSCROLL               ; F68A
    STA VT_TIMER_IRQOFF         ; F68D
    LDX #$02                    ; F690
LF692:
    BIT PPUSTATUS               ; F692
    BPL LF692                   ; F695
LF697:
    BIT PPUSTATUS               ; F697
    BMI LF697                   ; F69A
    DEX                         ; F69C
    BNE LF692                   ; F69D
    LDA #$C0                    ; F69F
    STA JOY2                    ; F6A1
    LDX #$00                    ; F6A4
    LDA #$3F                    ; F6A6
    STA PPUADDR                 ; F6A8
    LDA #$00                    ; F6AB
    STA PPUADDR                 ; F6AD
LF6B0:
    LDA #$3F                    ; F6B0
    STA PPUDATA                 ; F6B2
    DEX                         ; F6B5
    BNE LF6B0                   ; F6B6
    LDA #$20                    ; F6B8
    STA PPUADDR                 ; F6BA
    LDA #$00                    ; F6BD
    STA PPUADDR                 ; F6BF
    LDX #$00                    ; F6C2
    LDY #$00                    ; F6C4
LF6C6:
    LDA #$00                    ; F6C6
    STA PPUDATA                 ; F6C8
    INY                         ; F6CB
    BNE LF6C6                   ; F6CC
    INX                         ; F6CE
    CPX #$10                    ; F6CF
    BNE LF6C6                   ; F6D1
    LDA #$00                    ; F6D3
    LDX #$00                    ; F6D5
LF6D7:
    STA $00,X                   ; F6D7
    STA OAMBuffer,X             ; F6D9
    STA VramQueue,X             ; F6DC
    STA PaletteBuffer,X         ; F6DF
    STA $0500,X                 ; F6E2
    STA $0600,X                 ; F6E5
    STA $0700,X                 ; F6E8
    INX                         ; F6EB
    BNE LF6D7                   ; F6EC
    LDA $01FD                   ; F6EE
    STA Reg2018_Shadow          ; F6F1
    LDA $01FE                   ; F6F3
    STA LaunchChrBase           ; F6F6
    LDA $01FF                   ; F6F8
    STA LaunchSubGame           ; F6FB
    LDA #$00                    ; F6FD
    STA SND_CHN                 ; F6FF
    LDA #<NMIAPPFun             ; F702
    STA NMIFunPtr               ; F704
    LDA #>NMIAPPFun             ; F706
    STA $3D                     ; F708
    LDA #<LF8B9                 ; F70A
    STA IRQFunPtr               ; F70C
    LDA #>LF8B9                 ; F70E
    STA $3B                     ; F710
    LDA #$00                    ; F712
    STA IRQEnable               ; F714
    LDA #$FF                    ; F716
    STA PortC000Val             ; F718
    LDA #$80                    ; F71A
    STA PPUCTRL                 ; F71C
    LDA #$1E                    ; F71F
    STA PPUMASK                 ; F721
    LDA #$FE                    ; F724
    STA $0CDF                   ; F726
    CLI                         ; F729
PM_L0:
    LDA NMIFlag                 ; F72A
    ORA #$80                    ; F72C
    STA NMIFlag                 ; F72E
    JSR ClrACTFun               ; F730
    JSR BiosKeyFun              ; F733
    JSR AllEVTCVTFun            ; F736
    JSR AllEVTPosiFun           ; F739
    JSR SpawnMapObjects         ; F73C
    JSR RunStateMachine         ; F73F
    JSR CheckPlayerHits         ; F742
    JSR PlayerRunFun            ; F745
    JSR UpdateMapScroll         ; F748
    JSR AllEVTRunFunFrom1       ; F74B
    JSR AllEVTActFunBanked      ; F74E
    JSR ClearHitFlags           ; F751
    JSR DrawObjects             ; F754
    LDA NMIFlag                 ; F757
    AND #$7F                    ; F759
    STA NMIFlag                 ; F75B
    JSR WaitNMI                 ; F75D
    JMP PM_L0                   ; F760
AllEVTCVTFun:
    LDX #$00                    ; F763
LF765:
    LDA EVTConvert,X            ; F765
    AND #$80                    ; F768
    BEQ LF777                   ; F76A
    LDA EVTPROBank,X            ; F76C
    STA AddrA000Bank            ; F76F
    JSR MapRomA000              ; F771
    JSR EVTCVTFun               ; F774
LF777:
    INX                         ; F777
    CPX #$10                    ; F778
    BNE LF765                   ; F77A
    RTS                         ; F77C
AllEVTPosiFun:
    LDX #$00                    ; F77D
LF77F:
    LDA EVTConvert,X            ; F77F
    AND #$40                    ; F782
    BEQ LF789                   ; F784
    JSR EVTPosiFun              ; F786
LF789:
    INX                         ; F789
    CPX #$10                    ; F78A
    BNE LF77F                   ; F78C
    RTS                         ; F78E
PlayerRunFun:
    LDX #$00                    ; F78F
LF791:
    LDA EVTConvert,X            ; F791
    AND #$40                    ; F794
    BEQ LF7A3                   ; F796
    LDA EVTPROBank,X            ; F798
    STA AddrA000Bank            ; F79B
    JSR MapRomA000              ; F79D
    JSR EVTRunFun               ; F7A0
LF7A3:
    INX                         ; F7A3
    CPX #$01                    ; F7A4
    BNE LF791                   ; F7A6
    RTS                         ; F7A8
AllEVTRunFunFrom1:
    LDX #$01                    ; F7A9
LF7AB:
    LDA EVTConvert,X            ; F7AB
    AND #$40                    ; F7AE
    BEQ LF7BD                   ; F7B0
    LDA EVTPROBank,X            ; F7B2
    STA AddrA000Bank            ; F7B5
    JSR MapRomA000              ; F7B7
    JSR EVTRunFun               ; F7BA
LF7BD:
    INX                         ; F7BD
    CPX #$10                    ; F7BE
    BNE LF7AB                   ; F7C0
    RTS                         ; F7C2
AllEVTActFunBanked:
    LDA NMIFlag                 ; F7C3
    AND #$F7                    ; F7C5
    STA NMIFlag                 ; F7C7
    LDX #$00                    ; F7C9
LF7CB:
    LDA EVTConvert,X            ; F7CB
    AND #$40                    ; F7CE
    BEQ LF7DD                   ; F7D0
    LDA EVTPROBank,X            ; F7D2
    STA AddrA000Bank            ; F7D5
    JSR MapRomA000              ; F7D7
    JSR EVTActFun               ; F7DA
LF7DD:
    INX                         ; F7DD
    CPX #$10                    ; F7DE
    BNE LF7CB                   ; F7E0
    RTS                         ; F7E2
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F7E3
LF7E5:
    LDA EVTConvert,X            ; F7E5
    AND #$40                    ; F7E8
    BEQ LF7FF                   ; F7EA
    LDA EVTSpeed,X              ; F7EC
    AND #$80                    ; F7EF
    BNE LF7FF                   ; F7F1
    LDA EVTYPosiL,X             ; F7F3
    STA EVTDispY,X              ; F7F6
    LDA EVTXPosiL,X             ; F7F9
    STA EVTDispX,X              ; F7FC
LF7FF:
    INX                         ; F7FF
    CPX #$10                    ; F800
    BNE LF7E5                   ; F802
    RTS                         ; F804
NMI:
    PHP                         ; F805
    PHA                         ; F806
    TXA                         ; F807
    PHA                         ; F808
    TYA                         ; F809
    PHA                         ; F80A
    JSR JmpNMIFunPtr            ; F80B
    LDA Addr8000Bank            ; F80E
    PHA                         ; F810
    LDA #$08                    ; F811
    STA Addr8000Bank            ; F813
    JSR MapRom8000              ; F815
    JSR UpdateSound             ; F818
    PLA                         ; F81B
    STA Addr8000Bank            ; F81C
    JSR MapRom8000              ; F81E
    PLA                         ; F821
    TAY                         ; F822
    PLA                         ; F823
    TAX                         ; F824
    PLA                         ; F825
    PLP                         ; F826
    RTI                         ; F827
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F828
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F82C
    LDA #$00                    ; F82F
    STA $29                     ; F831
    STA $2A                     ; F833
    STA $2B                     ; F835
    JSR RestartIrqTimer         ; F837
    LDA PPUCTRL_Shadow          ; F83A
    AND #$7F                    ; F83C
    STA PPUCTRL                 ; F83E
    LDA PPUMASK_Shadow          ; F841
    AND #$E7                    ; F843
    STA PPUMASK                 ; F845
    LDA NMIFlag                 ; F848
    AND #$80                    ; F84A
    BNE LF87F                   ; F84C
    LDA FrameCounter            ; F84E
    CLC                         ; F850
    ADC #$01                    ; F851
    STA FrameCounter            ; F853
    LDA $27                     ; F855
    ADC #$00                    ; F857
    STA $27                     ; F859
    LDA $28                     ; F85B
    ADC #$00                    ; F85D
    STA $28                     ; F85F
    JSR WriteChrBanks           ; F861
    JSR NmiVramBurst            ; F864
    JSR UploadMapColumn         ; F867
    JSR FlushVramQueue          ; F86A
    JSR UploadPalette           ; F86D
    LDA #$00                    ; F870
    STA VT_DMACTRL              ; F872
    LDA #$00                    ; F875
    STA OAMADDR                 ; F877
    LDA #$02                    ; F87A
    STA OAMDMA                  ; F87C
LF87F:
    LDA ScrollX                 ; F87F
    STA PPUSCROLL               ; F881
    LDA ScrollY                 ; F884
    STA PPUSCROLL               ; F886
    LDA Reg4106_Shadow          ; F889
    STA VT_4106                 ; F88B
    LDA Reg2010_Shadow          ; F88E
    STA VT_GFXCTRL1             ; F890
    LDA Reg2018_Shadow          ; F893
    STA VT_CHR_VA18             ; F895
    LDA PPUCTRL_Shadow          ; F898
    ORA #$80                    ; F89A
    STA PPUCTRL                 ; F89C
    LDA PPUMASK_Shadow          ; F89F
    STA PPUMASK                 ; F8A1
    RTS                         ; F8A4
IRQ:
    PHP                         ; F8A5
    PHA                         ; F8A6
    TXA                         ; F8A7
    PHA                         ; F8A8
    TYA                         ; F8A9
    PHA                         ; F8AA
    JSR JmpIRQFunPtr            ; F8AB
    PLA                         ; F8AE
    TAY                         ; F8AF
    PLA                         ; F8B0
    TAX                         ; F8B1
    PLA                         ; F8B2
    PLP                         ; F8B3
    RTI                         ; F8B4
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; F8B5
    .byte $60
LF8B9:
    LDY #$0A                    ; F8B9
LF8BB:
    DEY                         ; F8BB
    BNE LF8BB                   ; F8BC
    LDA #$00                    ; F8BE
    STA VT_TIMER_IRQOFF         ; F8C0
    LDA $1C                     ; F8C3
    STA PPUADDR                 ; F8C5
    LDA $1D                     ; F8C8
    STA PPUADDR                 ; F8CA
    LDA $22                     ; F8CD
    STA PPUSCROLL               ; F8CF
    LDA $23                     ; F8D2
    STA PPUSCROLL               ; F8D4
    LDA $20                     ; F8D7
    STA PPUCTRL                 ; F8D9
    LDA $21                     ; F8DC
    STA PPUMASK                 ; F8DE
    RTS                         ; F8E1
    .incbin "baserom.bin", $30F8E2, $0718   ; 0% drawn as graphics
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
