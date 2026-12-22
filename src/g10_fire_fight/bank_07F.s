; Fire Fight -- bank $07F, file $0FE000-$0FFFFF, CPU $E000-$FFFF
; code 4398 bytes, CPU data 33, graphics 0, untouched 5550
.segment "BANK_07F"

; data region $0FE000-$0FE000 (unused): bank number byte $3E (twice the bank's place in the program block, $7F - $60); no code reads $E000 (no operand or word for it in banks 060-07F)
    .byte $3E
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
    STA MapRowStrip,X           ; E066
    INX                         ; E069
    TXA                         ; E06A
    CLC                         ; E06B
    ADC #$75                    ; E06C
    CMP #$A1                    ; E06E
    BNE LE063                   ; E070
    JMP MapRowStrip             ; E072
LE075:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
; data region $0FE0A1-$0FE0C7 (unused): never-run code from $E0A1 (after the JMP at $E09E): LDA #$FF, STA $0D, RTS, LDX $0D, DEX, STA $0600,X, STX $0D, RTS, LDX $0D, LDA $0600,X, INC $0D, RTS, LDY $0D, DEY, STA $0600,Y, STY $0D, RTS, LDY $0D, LDA $0600,Y, INC $0D, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $E0A1, $E0A6, $E0AF, $E0B7, $E0C0 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D
    .byte $BD,$00,$06,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60,$A4
    .byte $0D,$B9,$00,$06,$E6,$0D,$60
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
    LDA PaletteBytes+255        ; E196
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
; data region $0FE21A-$0FE229 (unused): never-run code from $E21A (after the RTS at $E219): STA $2E, RTS, LDA $2E, AND #$F0, CLC, ADC #$10, STA $2E, RTS, INC $2E, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $E21A, $E21D, $E227 (the instructions after each RTS/JMP), and no decoded code branches into it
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
    LDA MapScrollRequest        ; E2BC
    AND #$10                    ; E2BE
    BEQ LE2BB                   ; E2C0
    LDA MapScrollRequest        ; E2C2
    AND #$EF                    ; E2C4
    STA MapScrollRequest        ; E2C6
    LDA PPUCTRL_Shadow          ; E2C8
    AND #$7F                    ; E2CA
    AND #$FB                    ; E2CC
    STA PPUCTRL                 ; E2CE
    TSX                         ; E2D1
    STX NmiSavedSP              ; E2D2
    LDX #$FF                    ; E2D4
    TXS                         ; E2D6
    LDA MapRowPpuAddr+1         ; E2D7
    STA PPUADDR                 ; E2D9
    LDA MapRowPpuAddr           ; E2DC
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
    LDX NmiSavedSP              ; E361
    TXS                         ; E363
    RTS                         ; E364
LE365:
    RTS                         ; E365
UploadMapColumn:
; as UploadMapColumn in Fungi with the request bit 5 in $87: PPU +32 mode and a column from the stack page
    LDA MapScrollRequest        ; E366
    AND #$20                    ; E368
    BEQ LE365                   ; E36A
    LDA MapScrollRequest        ; E36C
    AND #$DF                    ; E36E
    STA MapScrollRequest        ; E370
    LDA PPUCTRL_Shadow          ; E372
    AND #$7F                    ; E374
    ORA #$04                    ; E376
    STA PPUCTRL                 ; E378
    TSX                         ; E37B
    STX NmiSavedSP              ; E37C
    LDX #$1F                    ; E37E
    TXS                         ; E380
    LDA MapColPpuAddr+1         ; E381
    STA PPUADDR                 ; E383
    LDA MapColPpuAddr           ; E386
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
    LDX NmiSavedSP              ; E406
    TXS                         ; E408
    RTS                         ; E409
GetScrolledTileAddress:
; $04/$05 = $2000 + ((ScrollY + $17) / 8 & 31) * 64 + ((ScrollX + $16) / 8 & 31) * 2; library code, its only caller queues the two tiles $00/$01 there
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E40A
    CLC                         ; E40C
    ADC ScreenOffset            ; E40D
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
    ADC CurObjSlot              ; E435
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
; if IRQEnable: PortC000Val to VT_TIMER_PRELOAD and VT_TIMER_RELOAD, else write VT_TIMER_IRQOFF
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
Divide32by16:
    LDA #$00                    ; E4B0
    STA $06                     ; E4B2
    STA $07                     ; E4B4
    LDY #$20                    ; E4B6
    CLC                         ; E4B8
    ROL $00                     ; E4B9
    ROL $01                     ; E4BB
    ROL $02                     ; E4BD
    ROL $03                     ; E4BF
LE4C1:
    ROL $06                     ; E4C1
    ROL $07                     ; E4C3
    BCS LE4D7                   ; E4C5
    LDA $07                     ; E4C7
    CMP $05                     ; E4C9
    BEQ LE4D1                   ; E4CB
    BCC LE4E4                   ; E4CD
    BCS LE4D7                   ; E4CF
LE4D1:
    LDA $06                     ; E4D1
    CMP $04                     ; E4D3
    BCC LE4E4                   ; E4D5
LE4D7:
    LDA $06                     ; E4D7
    SBC $04                     ; E4D9
    STA $06                     ; E4DB
    LDA $07                     ; E4DD
    SBC $05                     ; E4DF
    STA $07                     ; E4E1
    SEC                         ; E4E3
LE4E4:
    ROL $00                     ; E4E4
    ROL $01                     ; E4E6
    ROL $02                     ; E4E8
    ROL $03                     ; E4EA
    DEY                         ; E4EC
    BNE LE4C1                   ; E4ED
    RTS                         ; E4EF
; data region $0FE4F0-$0FE51B (unused): never-run library code $E4F0: the 16-bit to 5-digit decimal conversion (Y = 0-4: divisor from the tables $E51C/$E521, JSR $E4B0, digit to $0010,Y), the same job as Free Throws $13F:$E450; no JSR/JMP operand, word or immediate pair in banks 060-07F gives $E4F0 (the equal byte pairs are inside sprite records of bank 061 and in graphics)
    .byte $A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03
    .byte $B9,$1C,$E5,$85,$04,$B9,$21,$E5,$85,$05,$98,$48,$20,$B0,$E4,$68
    .byte $A8,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$D7,$60
; data region $0FE51C-$0FE525 (unused): divisor tables of the never-run decimal conversion $E4F0: low bytes $E51C ($10,$E8,$64,$0A,$01) and high bytes $E521 ($27,$03,$00,$00,$00), i.e. 10000, 1000, 100, 10, 1, read only by its LDA $E51C,Y / LDA $E521,Y (Y = 0-4)
    .byte $10,$E8,$64,$0A,$01,$27,$03,$00,$00,$00
; data region $0FE526-$0FE6F8 (unused): never-run library code, the four routines of Free Throws $13F:$E486-$E658 relocated by $A0 (13 operand bytes differ): $E526 (RTS $E53C), $E53D (RTS $E5A3), $E5A4 (RTS $E664) and $E665 (builds the line tables $7900,X/$7B00,X from ($04) and the 32-byte row $E6F9[...]; RTS $E6F8); no JSR/JMP operand, word or immediate pair in banks 060-07F gives these addresses (the equal byte pairs are in graphics)
    .byte $AD,$02,$05,$0A,$A8,$B9,$14,$05,$18,$65,$0E,$99,$14,$05,$B9,$15
    .byte $05,$65,$0F,$99,$15,$05,$60,$A9,$05,$85,$17,$A5,$17,$0A,$A8,$A5
    .byte $01,$D9,$17,$05,$90,$0D,$D0,$07,$A5,$00,$D9,$16,$05,$90,$04,$C6
    .byte $17,$10,$E8,$E6,$17,$A5,$17,$C9,$06,$F0,$42,$A9,$05,$85,$16,$A5
    .byte $16,$C5,$17,$F0,$2A,$A5,$16,$38,$E9,$01,$0A,$A8,$B9,$16,$05,$48
    .byte $A5,$16,$0A,$A8,$68,$99,$16,$05,$A5,$16,$38,$E9,$01,$0A,$A8,$B9
    .byte $17,$05,$48,$A5,$16,$0A,$A8,$68,$99,$17,$05,$C6,$16,$D0,$D0,$A5
    .byte $17,$0A,$A8,$A5,$00,$99,$16,$05,$A5,$01,$99,$17,$05,$60,$AD,$28
    .byte $05,$18,$6D,$45,$05,$8D,$28,$05,$A9,$00,$69,$00,$85,$0F,$AD,$43
    .byte $05,$29,$01,$D0,$11,$AD,$29,$05,$38,$E5,$0F,$8D,$29,$05,$B0,$06
    .byte $A5,$18,$49,$01,$85,$18,$AD,$43,$05,$29,$01,$F0,$11,$AD,$29,$05
    .byte $18,$65,$0F,$8D,$29,$05,$90,$06,$A5,$18,$49,$01,$85,$18,$A2,$00
    .byte $BD,$B0,$0C,$30,$12,$AD,$29,$05,$38,$FD,$B0,$0C,$8D,$29,$05,$B0
    .byte $06,$A5,$18,$49,$01,$85,$18,$BD,$B0,$0C,$10,$14,$BD,$B0,$0C,$49
    .byte $FF,$38,$6D,$29,$05,$8D,$29,$05,$90,$06,$A5,$18,$49,$01,$85,$18
    .byte $AD,$29,$05,$85,$1A,$AD,$2A,$05,$18,$6D,$46,$05,$8D,$2A,$05,$A9
    .byte $00,$69,$00,$85,$0F,$AD,$44,$05,$29,$08,$D0,$12,$AD,$44,$05,$29
    .byte $01,$D0,$0B,$AD,$2B,$05,$F0,$06,$38,$E5,$0F,$8D,$2B,$05,$AD,$44
    .byte $05,$29,$08,$D0,$14,$AD,$44,$05,$29,$01,$F0,$0D,$AD,$2B,$05,$C9
    .byte $10,$B0,$06,$18,$65,$0F,$8D,$2B,$05,$AD,$2B,$05,$85,$1B,$60,$AD
    .byte $3B,$05,$18,$6D,$3C,$05,$8D,$3B,$05,$AD,$3B,$05,$29,$0F,$0A,$A8
    .byte $B9,$F9,$E6,$85,$02,$C8,$B9,$F9,$E6,$85,$03,$AD,$36,$05,$85,$00
    .byte $AD,$37,$05,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00
    .byte $A5,$01,$49,$FF,$69,$00,$85,$01,$A5,$01,$29,$0F,$18,$69,$28,$85
    .byte $30,$20,$2A,$E2,$A5,$00,$29,$FC,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$05
    .byte $09,$80,$85,$05,$A0,$00,$AE,$2E,$05,$B1,$04,$85,$0F,$AD,$37,$05
    .byte $C9,$80,$A5,$0F,$90,$05,$49,$FF,$18,$69,$01,$18,$6D,$30,$05,$9D
    .byte $00,$79,$A5,$18,$29,$FC,$11,$02,$9D,$00,$7B,$C8,$E8,$EC,$2F,$05
    .byte $D0,$D7,$60
; data region $0FE6F9-$0FE718 (unused): 16 words $E719, $E739 ... $E8F9 (32 bytes apart): the row pointer table of the never-run routine $E665, read only by its LDA $E6F9,Y / $E6FA,Y
    .addr LE719                 ; E6F9
    .addr LE739                 ; E6FB
    .addr LE759                 ; E6FD
    .addr LE779                 ; E6FF
    .addr LE799                 ; E701
    .addr LE7B9                 ; E703
    .addr LE7D9                 ; E705
    .addr LE7F9                 ; E707
    .addr LE819                 ; E709
    .addr LE839                 ; E70B
    .addr LE859                 ; E70D
    .addr LE879                 ; E70F
    .addr LE899                 ; E711
    .addr LE8B9                 ; E713
    .addr LE8D9                 ; E715
    .addr LE8F9                 ; E717
LE719:
; data region $0FE719-$0FE904 (unused): 16 rows of 32 bytes ($00/$01) pointed to by the table $E6F9 (this run up to $E904; the same bytes as Free Throws $E679-$E878), read only through ($02),Y in the never-run routine $E665
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00
LE739:
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00
LE759:
    .byte $00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00
LE779:
    .byte $00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00
LE799:
    .byte $00,$01,$00,$01,$00,$00,$00,$01,$00,$01,$00,$00,$01,$00,$00,$00
    .byte $01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00
LE7B9:
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$00,$00,$01,$01,$00,$00
    .byte $01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00
LE7D9:
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$01,$00,$01,$01,$00,$00
    .byte $01,$01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00
LE7F9:
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$01,$00,$01,$01,$00,$00
    .byte $00,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00
LE819:
    .byte $01,$01,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01
LE839:
    .byte $01,$01,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01
LE859:
    .byte $01,$00,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01
LE879:
    .byte $01,$00,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01
LE899:
    .byte $01,$00,$01,$00,$01,$01,$01,$00,$01,$00,$01,$01,$00,$01,$01,$01
    .byte $00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01
LE8B9:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$01,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01
LE8D9:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01
LE8F9:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01
; data region $0FE905-$0FE905 (unused): bank 07F $E905: byte 12 of row 15 ($E8F9) of the 16 rows of 32 bytes ($00/$01) pointed to by the table $E6F9, noted on both sides ($E719 and $E906): read only through ($02),Y in the never-run routine $E665; no operand or word in banks 060-07F gives $E905 (the pair $05,$E9 at $CDB0 in bank 07E is the operand of LDA $05 followed by an ADC opcode in decoded code); its only flag in the recordings is the discarded read of the page-crossing branch at $E9F9
    .byte $00
; data region $0FE906-$0FE918 (unused): the rest of the 16 rows of 32 bytes pointed to by the table $E6F9 (after the identified byte $E905), read only by the never-run routine $E665
    .byte $00,$01,$01,$01,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$00,$01
; data region $0FE919-$0FE9A3 (unused): never-run library code after the row table, like Free Throws $E879-$E8E6 but for 24 object slots: $E919 (RTS $E93C), $E93D (RTS $E970), $E971 (JSR $E988 with $01 = $48, result + $68 to $08D8,X; RTS $E987) and $E988 (maps bank ($01 >> 4) + $20 with JSR $E22A, reads ($00),Y; RTS $E9A3); the only JSR operands for them are inside this run
    .byte $BD,$C0,$08,$0A,$BD,$A8,$08,$5D,$C0,$08,$69,$00,$85,$01,$BD,$60
    .byte $08,$38,$ED,$34,$05,$85,$00,$20,$88,$E9,$5D,$C0,$08,$18,$69,$80
    .byte $9D,$F0,$08,$60,$BD,$D8,$08,$38,$E9,$70,$4A,$18,$6D,$2E,$05,$A8
    .byte $BD,$F0,$08,$48,$38,$F9,$00,$79,$9D,$F0,$08,$68,$38,$FD,$F0,$08
    .byte $B0,$02,$49,$FF,$C9,$80,$90,$0F,$AD,$34,$05,$9D,$60,$08,$AD,$35
    .byte $05,$38,$E9,$01,$9D,$78,$08,$60,$A9,$48,$85,$01,$BD,$60,$08,$38
    .byte $ED,$34,$05,$85,$00,$20,$88,$E9,$18,$69,$68,$9D,$D8,$08,$60,$A5
    .byte $01,$4A,$4A,$4A,$4A,$18,$69,$20,$85,$30,$20,$2A,$E2,$A5,$01,$29
    .byte $0F,$18,$69,$80,$85,$01,$A0,$00,$B1,$00,$60
HandlePause:
    LDA PauseState              ; E9A4
    BEQ LE9AD                   ; E9A6
    CMP #$FF                    ; E9A8
    BNE LE9BB                   ; E9AA
    RTS                         ; E9AC
LE9AD:
    LDA PadPressed              ; E9AD
    AND #$10                    ; E9AF
    BEQ LE9DD                   ; E9B1
    JSR SpawnPauseObject        ; E9B3
    LDA #$FF                    ; E9B6
    STA PauseState              ; E9B8
    RTS                         ; E9BA
LE9BB:
    LDA NMIFlag                 ; E9BB
    ORA #$80                    ; E9BD
    STA NMIFlag                 ; E9BF
    JSR ClrACTFun               ; E9C1
    JSR BiosKeyFun              ; E9C4
    JSR DrawObjects             ; E9C7
    LDA NMIFlag                 ; E9CA
    AND #$7F                    ; E9CC
    STA NMIFlag                 ; E9CE
    JSR WaitNMI                 ; E9D0
    LDA PadPressed              ; E9D3
    AND #$10                    ; E9D5
    BEQ LE9BB                   ; E9D7
    LDA #$00                    ; E9D9
    STA PauseState              ; E9DB
LE9DD:
    RTS                         ; E9DD
; data region $0FE9DE-$0FE9DE (unused): bank 07F $E9DE: opcode byte ($20) of JSR $E470, the first instruction of the routine $E9DE-$E9E1 that nothing calls (JSR $E470, RTS), the rest of which is noted at $E9DF; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $E9DE and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $E9DD
    .byte $20
; data region $0FE9DF-$0FE9E0 (unused): never-run code inside a routine whose bytes before $E9DF are identified: (operand of JSR $E470) (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives an address in it, and no decoded code branches into it
    .byte $70,$E4,$60
LE9E2:
    RTS                         ; E9E2
EVTCVTFun:
    LDA ObjConvert,X            ; E9E3
    AND #$80                    ; E9E6
    BEQ LE9E2                   ; E9E8
    LDA EVTType,X               ; E9EA
    ASL A                       ; E9ED
    TAY                         ; E9EE
    LDA B063_A001,Y             ; E9EF
    STA $02                     ; E9F2
    LDA B063_A001+1,Y           ; E9F4
    STA $03                     ; E9F7
    BCC LEA05                   ; E9F9
    LDA B063_A101,Y             ; E9FB
    STA $02                     ; E9FE
    LDA B063_A101+1,Y           ; EA00
    STA $03                     ; EA03
LEA05:
    LDA ObjAnimSet,X            ; EA05
    AND #$F0                    ; EA08
    LSR A                       ; EA0A
    LSR A                       ; EA0B
    LSR A                       ; EA0C
    CLC                         ; EA0D
    ADC $02                     ; EA0E
    STA $02                     ; EA10
    LDA $03                     ; EA12
    ADC #$00                    ; EA14
    STA $03                     ; EA16
    LDY #$00                    ; EA18
    LDA ($02),Y                 ; EA1A
    STA $04                     ; EA1C
    INY                         ; EA1E
    LDA ($02),Y                 ; EA1F
    STA $05                     ; EA21
    LDA ObjAnimSet,X            ; EA23
    AND #$0F                    ; EA26
    ASL A                       ; EA28
    TAY                         ; EA29
    LDA ($04),Y                 ; EA2A
    STA $02                     ; EA2C
    INY                         ; EA2E
    LDA ($04),Y                 ; EA2F
    STA $03                     ; EA31
    LDA ObjAction,X             ; EA33
    ASL A                       ; EA36
    TAY                         ; EA37
    BCC LEA41                   ; EA38
    LDA $03                     ; EA3A
    CLC                         ; EA3C
    ADC #$01                    ; EA3D
    STA $03                     ; EA3F
LEA41:
    LDA ($02),Y                 ; EA41
    STA $04                     ; EA43
    INY                         ; EA45
    LDA ($02),Y                 ; EA46
    STA $05                     ; EA48
    LDY #$00                    ; EA4A
    LDA ($04),Y                 ; EA4C
    STA ObjHandlerLo,X          ; EA4E
    INY                         ; EA51
    LDA ($04),Y                 ; EA52
    STA ObjHandlerHi,X          ; EA54
    INY                         ; EA57
    LDA ($04),Y                 ; EA58
    STA ObjAnimTicks,X          ; EA5A
    INY                         ; EA5D
    LDA ($04),Y                 ; EA5E
    STA ObjAnimFrames,X         ; EA60
    INY                         ; EA63
    LDA ObjConvert,X            ; EA64
    AND #$20                    ; EA67
    BNE LEA82                   ; EA69
    LDA #$00                    ; EA6B
    STA ObjAccelYFrac,X         ; EA6D
    STA ObjAccelYLo,X           ; EA70
    STA ObjAccelYHi,X           ; EA73
    STA ObjAccelXFrac,X         ; EA76
    STA ObjAccelXLo,X           ; EA79
    STA ObjAccelXHi,X           ; EA7C
    JSR SetObjectSpeed          ; EA7F
LEA82:
    LDA ObjConvert,X            ; EA82
    AND #$10                    ; EA85
    BNE LEA93                   ; EA87
    LDA #$00                    ; EA89
    STA ObjAnimTick,X           ; EA8B
    LDA #$00                    ; EA8E
    STA ObjAnimFrame,X          ; EA90
LEA93:
    LDA $04                     ; EA93
    CLC                         ; EA95
    ADC #$08                    ; EA96
    STA ObjAnimListLo,X         ; EA98
    LDA $05                     ; EA9B
    ADC #$00                    ; EA9D
    STA ObjAnimListHi,X         ; EA9F
    LDA #$40                    ; EAA2
    STA ObjConvert,X            ; EAA4
    LDA #$FF                    ; EAA7
    STA ObjFrame,X              ; EAA9
    RTS                         ; EAAC
EVTRunFun:
; jumps to the object's handler ($0B30/$0B48)
    LDA ObjHandlerLo,X          ; EAAD
    STA $04                     ; EAB0
    LDA ObjHandlerHi,X          ; EAB2
    STA $05                     ; EAB5
    JMP ($0004)                 ; EAB7
; data region $0FEABA-$0FEABA (unused): RTS after the JMP ($0004) at $EAB7 that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $EABA)
    .byte $60
ClearObject:
    LDA #$FF                    ; EABB
    STA EVTType,X               ; EABD
    LDA #$FF                    ; EAC0
    STA ObjClearMark,X          ; EAC2
    LDA #$FF                    ; EAC5
    STA ObjFrame,X              ; EAC7
    LDA #$00                    ; EACA
    STA ObjHitClass,X           ; EACC
    LDA #$00                    ; EACF
    STA ObjHitBy,X              ; EAD1
    LDA #$00                    ; EAD4
    STA ObjMoveMask,X           ; EAD6
    LDA #$00                    ; EAD9
    STA ObjAnimSet,X            ; EADB
    LDA #$00                    ; EADE
    STA ObjHitTop,X             ; EAE0
    LDA #$00                    ; EAE3
    STA ObjHitLeft,X            ; EAE5
    LDA #$00                    ; EAE8
    STA ObjHitBottom,X          ; EAEA
    LDA #$00                    ; EAED
    STA ObjHitRight,X           ; EAEF
    LDA #$00                    ; EAF2
    STA ObjConvert,X            ; EAF4
    RTS                         ; EAF7
EVTActFun:
    LDA ObjAnimListLo,X         ; EAF8
    STA $04                     ; EAFB
    LDA ObjAnimListHi,X         ; EAFD
    STA $05                     ; EB00
    LDA ObjAnimFrame,X          ; EB02
    TAY                         ; EB05
    LDA ($04),Y                 ; EB06
    CMP ObjFrame,X              ; EB08
    BEQ LEB34                   ; EB0B
    LDA ObjSpriteAttr,X         ; EB0D
    AND #$08                    ; EB10
    BEQ LEB1B                   ; EB12
    LDA ObjFrame,X              ; EB14
    CMP #$FF                    ; EB17
    BNE LEB2F                   ; EB19
LEB1B:
    LDA NMIFlag                 ; EB1B
    AND #$08                    ; EB1D
    BNE LEB34                   ; EB1F
    LDA NMIFlag                 ; EB21
    ORA #$08                    ; EB23
    STA NMIFlag                 ; EB25
    LDA ObjHitClass,X           ; EB27
    ORA #$80                    ; EB2A
    STA ObjHitClass,X           ; EB2C
LEB2F:
    LDA ($04),Y                 ; EB2F
    STA ObjFrame,X              ; EB31
LEB34:
    LDA ObjConvert,X            ; EB34
    AND #$10                    ; EB37
    BNE LEB5B                   ; EB39
    LDA ObjAnimTick,X           ; EB3B
    CLC                         ; EB3E
    ADC #$01                    ; EB3F
    CMP ObjAnimTicks,X          ; EB41
    BCC LEB58                   ; EB44
    LDA ObjAnimFrame,X          ; EB46
    CLC                         ; EB49
    ADC #$01                    ; EB4A
    CMP ObjAnimFrames,X         ; EB4C
    BCC LEB53                   ; EB4F
    LDA #$00                    ; EB51
LEB53:
    STA ObjAnimFrame,X          ; EB53
    LDA #$00                    ; EB56
LEB58:
    STA ObjAnimTick,X           ; EB58
LEB5B:
    RTS                         ; EB5B
EVTPosiFun:
    LDA ObjConvert,X            ; EB5C
    AND #$20                    ; EB5F
    BNE LEB72                   ; EB61
    LDA ObjMoveMask,X           ; EB63
    AND #$7F                    ; EB66
    AND FrameCounter            ; EB68
    BNE LEB72                   ; EB6A
    JSR MoveObjectY             ; EB6C
    JSR MoveObjectX             ; EB6F
LEB72:
    RTS                         ; EB72
MoveObjectY:
    LDA ObjFlags,X              ; EB73
    AND #$10                    ; EB76
    BNE LEBE0                   ; EB78
    LDA ObjAccelYFrac,X         ; EB7A
    CLC                         ; EB7D
    ADC ObjSpeedYFrac,X         ; EB7E
    STA ObjSpeedYFrac,X         ; EB81
    LDA ObjSpeedYLo,X           ; EB84
    ADC ObjAccelYLo,X           ; EB87
    STA ObjSpeedYLo,X           ; EB8A
    LDA ObjSpeedYHi,X           ; EB8D
    ADC ObjAccelYHi,X           ; EB90
    STA ObjSpeedYHi,X           ; EB93
    LDA ObjYFrac,X              ; EB96
    CLC                         ; EB99
    ADC ObjSpeedYFrac,X         ; EB9A
    STA ObjYFrac,X              ; EB9D
    LDA ObjSpeedYLo,X           ; EBA0
    ADC #$00                    ; EBA3
    STA ObjStepYLo,X            ; EBA5
    LDA ObjSpeedYHi,X           ; EBA8
    ADC #$00                    ; EBAB
    STA ObjStepYHi,X            ; EBAD
    LDA ObjFlags,X              ; EBB0
    AND #$04                    ; EBB3
    BEQ LEBCC                   ; EBB5
    LDA ObjStepYLo,X            ; EBB7
    EOR #$FF                    ; EBBA
    CLC                         ; EBBC
    ADC #$01                    ; EBBD
    STA ObjStepYLo,X            ; EBBF
    LDA ObjStepYHi,X            ; EBC2
    EOR #$FF                    ; EBC5
    ADC #$00                    ; EBC7
    STA ObjStepYHi,X            ; EBC9
LEBCC:
    LDA ObjYLo,X                ; EBCC
    CLC                         ; EBCF
    ADC ObjStepYLo,X            ; EBD0
    STA ObjYLo,X                ; EBD3
    LDA ObjYHi,X                ; EBD6
    ADC ObjStepYHi,X            ; EBD9
    STA ObjYHi,X                ; EBDC
    RTS                         ; EBDF
LEBE0:
    LDA ObjYFrac,X              ; EBE0
    CLC                         ; EBE3
    ADC ObjSpeedYFrac,X         ; EBE4
    STA ObjYFrac,X              ; EBE7
    LDA ObjSpeedYLo,X           ; EBEA
    ADC #$00                    ; EBED
    STA ObjStepYLo,X            ; EBEF
    STA ObjSpeedYLo,X           ; EBF2
    LDA ObjSpeedYHi,X           ; EBF5
    ADC #$00                    ; EBF8
    STA ObjStepYHi,X            ; EBFA
    STA ObjSpeedYHi,X           ; EBFD
    LDA ObjFlags,X              ; EC00
    AND #$04                    ; EC03
    BEQ LEC1C                   ; EC05
    LDA ObjStepYLo,X            ; EC07
    EOR #$FF                    ; EC0A
    CLC                         ; EC0C
    ADC #$01                    ; EC0D
    STA ObjStepYLo,X            ; EC0F
    LDA ObjStepYHi,X            ; EC12
    EOR #$FF                    ; EC15
    ADC #$00                    ; EC17
    STA ObjStepYHi,X            ; EC19
LEC1C:
    LDA ObjYLo,X                ; EC1C
    CLC                         ; EC1F
    ADC ObjStepYLo,X            ; EC20
    STA ObjYLo,X                ; EC23
    LDA ObjYHi,X                ; EC26
    ADC ObjStepYHi,X            ; EC29
    STA ObjYHi,X                ; EC2C
    RTS                         ; EC2F
MoveObjectX:
    LDA ObjFlags,X              ; EC30
    AND #$08                    ; EC33
    BNE LEC9D                   ; EC35
    LDA ObjAccelXFrac,X         ; EC37
    CLC                         ; EC3A
    ADC ObjSpeedXFrac,X         ; EC3B
    STA ObjSpeedXFrac,X         ; EC3E
    LDA ObjSpeedXLo,X           ; EC41
    ADC ObjAccelXLo,X           ; EC44
    STA ObjSpeedXLo,X           ; EC47
    LDA ObjSpeedXHi,X           ; EC4A
    ADC ObjAccelXHi,X           ; EC4D
    STA ObjSpeedXHi,X           ; EC50
    LDA ObjXFrac,X              ; EC53
    CLC                         ; EC56
    ADC ObjSpeedXFrac,X         ; EC57
    STA ObjXFrac,X              ; EC5A
    LDA ObjSpeedXLo,X           ; EC5D
    ADC #$00                    ; EC60
    STA ObjStepXLo,X            ; EC62
    LDA ObjSpeedXHi,X           ; EC65
    ADC #$00                    ; EC68
    STA ObjStepXHi,X            ; EC6A
    LDA ObjFlags,X              ; EC6D
    AND #$02                    ; EC70
    BEQ LEC89                   ; EC72
    LDA ObjStepXLo,X            ; EC74
    EOR #$FF                    ; EC77
    CLC                         ; EC79
    ADC #$01                    ; EC7A
    STA ObjStepXLo,X            ; EC7C
    LDA ObjStepXHi,X            ; EC7F
    EOR #$FF                    ; EC82
    ADC #$00                    ; EC84
    STA ObjStepXHi,X            ; EC86
LEC89:
    LDA ObjXLo,X                ; EC89
    CLC                         ; EC8C
    ADC ObjStepXLo,X            ; EC8D
    STA ObjXLo,X                ; EC90
    LDA ObjXHi,X                ; EC93
    ADC ObjStepXHi,X            ; EC96
    STA ObjXHi,X                ; EC99
    RTS                         ; EC9C
LEC9D:
    LDA ObjXFrac,X              ; EC9D
    CLC                         ; ECA0
    ADC ObjSpeedXFrac,X         ; ECA1
    STA ObjXFrac,X              ; ECA4
    LDA ObjSpeedXLo,X           ; ECA7
    ADC #$00                    ; ECAA
    STA ObjStepXLo,X            ; ECAC
    STA ObjSpeedXLo,X           ; ECAF
    LDA ObjSpeedXHi,X           ; ECB2
    ADC #$00                    ; ECB5
    STA ObjStepXHi,X            ; ECB7
    STA ObjSpeedXHi,X           ; ECBA
    LDA ObjFlags,X              ; ECBD
    AND #$02                    ; ECC0
    BEQ LECD9                   ; ECC2
    LDA ObjStepXLo,X            ; ECC4
    EOR #$FF                    ; ECC7
    CLC                         ; ECC9
    ADC #$01                    ; ECCA
    STA ObjStepXLo,X            ; ECCC
    LDA ObjStepXHi,X            ; ECCF
    EOR #$FF                    ; ECD2
    ADC #$00                    ; ECD4
    STA ObjStepXHi,X            ; ECD6
LECD9:
    LDA ObjXLo,X                ; ECD9
    CLC                         ; ECDC
    ADC ObjStepXLo,X            ; ECDD
    STA ObjXLo,X                ; ECE0
    LDA ObjXHi,X                ; ECE3
    ADC ObjStepXHi,X            ; ECE6
    STA ObjXHi,X                ; ECE9
    RTS                         ; ECEC
ClearObjectAccelY:
; clears $0CE0/$0CF8/$0D10 (the Y acceleration B427 sets to 8)
    LDA #$00                    ; ECED
    STA ObjAccelYFrac,X         ; ECEF
    STA ObjAccelYLo,X           ; ECF2
    STA ObjAccelYHi,X           ; ECF5
    RTS                         ; ECF8
; data region $0FECF9-$0FECF9 (unused): bank 07F $ECF9: opcode byte ($A9) of LDA #$00, the first instruction of the routine $ECF9-$ED04 that nothing calls (clears three object bytes $0D28/$0D40/$0D58,X: LDA #$00, STA $0D28,X, STA $0D40,X, STA $0D58,X, RTS), the rest of which is noted at $ECFA; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $ECF9 and no branch targets it (the byte pair $F9,$EC at file $0E368E is in bank 071, which holds no code (graphics or data)); its only flag in the recordings is the discarded read after the RTS at $ECF8
    .byte $A9
; data region $0FECFA-$0FED17 (unused): never-run code inside a routine whose bytes before $ECFA are identified: (operand of LDA #$00), STA $0D28,X, STA $0D40,X, STA $0D58,X, RTS, JSR $ECED, JSR $ECED, RTS, LDA #$00, STA $0998,X, STA $09B0,X, STA $09C8,X, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $ED05, $ED0C (the instructions after each RTS/JMP) other than JSRs in never-run code at $ED24, $ED27, and no decoded code branches into it; the only equal byte pairs are sprite entry bytes of the frame records $900D and $9051 in bank 061 ($0C303D, $0C308D), not pointers
    .byte $00,$9D,$28,$0D,$9D,$40,$0D,$9D,$58,$0D,$60,$20,$ED,$EC,$20,$ED
    .byte $EC,$60,$A9,$00,$9D,$98,$09,$9D,$B0,$09,$9D,$C8,$09,$60
StopObjectX:
; clears the X speed $09E0/$09F8/$0A10 (written by SetObjectSpeed)
    LDA #$00                    ; ED18
    STA ObjSpeedXFrac,X         ; ED1A
    STA ObjSpeedXLo,X           ; ED1D
    STA ObjSpeedXHi,X           ; ED20
    RTS                         ; ED23
; data region $0FED24-$0FED24 (unused): bank 07F $ED24: opcode byte ($20) of JSR $ED0C, the first instruction of the routine $ED24-$ED2A that nothing calls (calls the never-run $ED0C twice: JSR $ED0C, JSR $ED0C, RTS), the rest of which is noted at $ED25; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $ED24 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $ED23
    .byte $20
; data region $0FED25-$0FED47 (unused): never-run code inside a routine whose bytes before $ED25 are identified: (operand of JSR $ED0C), JSR $ED0C, RTS, LDA $0860,X, SEC, SBC $0C68,X, STA $0860,X, RTS, LDA $08A8,X, SEC, SBC $0CB0,X, STA $08A8,X, RTS, JSR $ED2B, JSR $ED36, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $ED2B, $ED36, $ED41 (the instructions after each RTS/JMP) other than JSRs in never-run code at $F342, $F358, $F3FC, $F413, and no decoded code branches into it
    .byte $0C,$ED,$20,$0C,$ED,$60,$BD,$60,$08,$38,$FD,$68,$0C,$9D,$60,$08
    .byte $60,$BD,$A8,$08,$38,$FD,$B0,$0C,$9D,$A8,$08,$60,$20,$2B,$ED,$20
    .byte $36,$ED,$60
SetObjectSpeed:
    LDA #$00                    ; ED48
    STA ObjSpeedYHi,X           ; ED4A
    LDA ($04),Y                 ; ED4D
    STA ObjSpeedYFrac,X         ; ED4F
    INY                         ; ED52
    LDA ($04),Y                 ; ED53
    STA ObjSpeedYLo,X           ; ED55
    BPL LED5F                   ; ED58
    LDA #$FF                    ; ED5A
    STA ObjSpeedYHi,X           ; ED5C
LED5F:
    INY                         ; ED5F
    LDA #$00                    ; ED60
    STA ObjSpeedXHi,X           ; ED62
    LDA ($04),Y                 ; ED65
    STA ObjSpeedXFrac,X         ; ED67
    INY                         ; ED6A
    LDA ($04),Y                 ; ED6B
    STA ObjSpeedXLo,X           ; ED6D
    BPL LED77                   ; ED70
    LDA #$FF                    ; ED72
    STA ObjSpeedXHi,X           ; ED74
LED77:
    INY                         ; ED77
    RTS                         ; ED78
ClearAllObjects:
; ClearObject for all 24 slots, ClrACTFun, sprite tiles $FF
    LDX #$00                    ; ED79
LED7B:
    JSR ClearObject             ; ED7B
    INX                         ; ED7E
    CPX #$18                    ; ED7F
    BNE LED7B                   ; ED81
    JSR ClrACTFun               ; ED83
    LDX #$00                    ; ED86
LED88:
    LDA #$FF                    ; ED88
    STA OAMSprites+1,X          ; ED8A
    TXA                         ; ED8D
    CLC                         ; ED8E
    ADC #$04                    ; ED8F
    TAX                         ; ED91
    BNE LED88                   ; ED92
    RTS                         ; ED94
; data region $0FED95-$0FED95 (unused): bank 07F $ED95: opcode byte ($85) of STA $04, the first instruction of the routine $ED95-$EDB5 that nothing calls (A * 4 + $C001 into $04/$05, then SetObjectSpeed $ED48: STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, CLC, ADC #$01, STA $04, LDA $05, ADC #$C0, STA $05, LDY #$00, JSR $ED48, RTS), the rest of which is noted at $ED96; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $ED95 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $ED94
    .byte $85
; data region $0FED96-$0FEDB5 (unused): never-run code inside a routine whose bytes before $ED96 are identified: (operand of STA $04), LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, CLC, ADC #$01, STA $04, LDA $05, ADC #$C0, STA $05, LDY #$00, JSR $ED48, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives an address in it, and no decoded code branches into it
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $69,$01,$85,$04,$A5,$05,$69,$C0,$85,$05,$A0,$00,$20,$48,$ED,$60
SpawnObjectSlot0:
    LDA #$00                    ; EDB6
    STA $06                     ; EDB8
    LDA #$01                    ; EDBA
    STA $07                     ; EDBC
    JSR SpawnObject             ; EDBE
    RTS                         ; EDC1
SpawnObjectSlots1to7:
    LDA #$01                    ; EDC2
    STA $06                     ; EDC4
    LDA #$08                    ; EDC6
    STA $07                     ; EDC8
    JSR SpawnObject             ; EDCA
    RTS                         ; EDCD
SpawnObjectSlots8to23:
    LDA #$08                    ; EDCE
    STA $06                     ; EDD0
    LDA #$18                    ; EDD2
    STA $07                     ; EDD4
    JSR SpawnObject             ; EDD6
    RTS                         ; EDD9
    LDA #$18                    ; EDDA
    STA $06                     ; EDDC
    LDA #$18                    ; EDDE
    STA $07                     ; EDE0
    JSR SpawnObject             ; EDE2
    RTS                         ; EDE5
    LDA #$18                    ; EDE6
    STA $06                     ; EDE8
    LDA #$18                    ; EDEA
    STA $07                     ; EDEC
    JSR SpawnObject             ; EDEE
    RTS                         ; EDF1
SpawnObjectFromSlot24:
; SpawnObject with $06 = $07 = $18: the search starts past the 24 slots and stops only when X wraps round to $18 (see the report)
    LDA #$18                    ; EDF2
    STA $06                     ; EDF4
    LDA #$18                    ; EDF6
    STA $07                     ; EDF8
    JSR SpawnObject             ; EDFA
    RTS                         ; EDFD
SpawnObject:
    STX CurObjSlot              ; EDFE
    LDX $06                     ; EE00
LEE02:
    LDA EVTType,X               ; EE02
    CMP #$FF                    ; EE05
    BNE LEE10                   ; EE07
    JSR InitObject              ; EE09
    LDX CurObjSlot              ; EE0C
    SEC                         ; EE0E
    RTS                         ; EE0F
LEE10:
    INX                         ; EE10
    CPX $07                     ; EE11
    BNE LEE02                   ; EE13
    LDX CurObjSlot              ; EE15
    CLC                         ; EE17
    RTS                         ; EE18
InitObject:
    LDY #$00                    ; EE19
    LDA ($04),Y                 ; EE1B
    STA EVTType,X               ; EE1D
    INY                         ; EE20
    LDA ($04),Y                 ; EE21
    STA ObjAction,X             ; EE23
    INY                         ; EE26
    LDA ($04),Y                 ; EE27
    STA ObjAnimSet,X            ; EE29
    INY                         ; EE2C
    LDA ($04),Y                 ; EE2D
    STA ObjAngle,X              ; EE2F
    INY                         ; EE32
    LDA ($04),Y                 ; EE33
    STA ObjYLo,X                ; EE35
    INY                         ; EE38
    LDA ($04),Y                 ; EE39
    STA ObjYHi,X                ; EE3B
    INY                         ; EE3E
    LDA ($04),Y                 ; EE3F
    STA ObjXLo,X                ; EE41
    INY                         ; EE44
    LDA ($04),Y                 ; EE45
    STA ObjXHi,X                ; EE47
    INY                         ; EE4A
    LDA ($04),Y                 ; EE4B
    STA ObjHitClass,X           ; EE4D
    INY                         ; EE50
    LDA ($04),Y                 ; EE51
    STA ObjFlags,X              ; EE53
    INY                         ; EE56
    LDA ($04),Y                 ; EE57
    STA ObjHealth,X             ; EE59
    INY                         ; EE5C
    LDA ($04),Y                 ; EE5D
    STA ObjDamage,X             ; EE5F
    INY                         ; EE62
    LDA ($04),Y                 ; EE63
    STA ObjProBank,X            ; EE65
    INY                         ; EE68
    LDA ($04),Y                 ; EE69
    STA ObjFrameBank,X          ; EE6B
    INY                         ; EE6E
    LDA ($04),Y                 ; EE6F
    AND #$F0                    ; EE71
    ASL A                       ; EE73
    STA ObjSpriteAttr,X         ; EE74
    LDA ($04),Y                 ; EE77
    AND #$08                    ; EE79
    ORA ObjSpriteAttr,X         ; EE7B
    ORA #$01                    ; EE7E
    STA ObjSpriteAttr,X         ; EE80
    INY                         ; EE83
    LDA ($04),Y                 ; EE84
    STA ObjInitByte15,X         ; EE86
    LDA CurObjSlot              ; EE89
    STA ObjParent,X             ; EE8B
    LDA #$80                    ; EE8E
    STA ObjConvert,X            ; EE90
    RTS                         ; EE93
CheckAnimLastTick:
; Z set when the object is on its last frame ($0968+1 = $0980) and its last delay tick ($0938+1 = $0950)
    LDA ObjAnimFrame,X          ; EE94
    CLC                         ; EE97
    ADC #$01                    ; EE98
    CMP ObjAnimFrames,X         ; EE9A
    BNE LEEA8                   ; EE9D
    LDA ObjAnimTick,X           ; EE9F
    CLC                         ; EEA2
    ADC #$01                    ; EEA3
    CMP ObjAnimTicks,X          ; EEA5
LEEA8:
    RTS                         ; EEA8
; data region $0FEEA9-$0FEEA9 (unused): bank 07F $EEA9: opcode byte ($BD) of LDA $0998,X, the first instruction of the routine $EEA9-$EEBB that nothing calls (ORs the six speed bytes of object X together: LDA $0998,X, ORA $09B0,X, ORA $09C8,X, ORA $09E0,X, ORA $09F8,X, ORA $0A10,X, RTS), the rest of which is noted at $EEAA; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $EEA9 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EEA8
    .byte $BD
; data region $0FEEAA-$0FEEBB (unused): never-run code inside a routine whose bytes before $EEAA are identified: (operand of LDA $0998,X), ORA $09B0,X, ORA $09C8,X, ORA $09E0,X, ORA $09F8,X, ORA $0A10,X, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives an address in it, and no decoded code branches into it
    .byte $98,$09,$1D,$B0,$09,$1D,$C8,$09,$1D,$E0,$09,$1D,$F8,$09,$1D,$10
    .byte $0A,$60
EmptyHook:
; RTS only
    RTS                         ; EEBC
; data region $0FEEBD-$0FEEBD (unused): bank 07F $EEBD: opcode byte ($BD) of LDA $0860,X, the first instruction of the routine $EEBD-$EED1 that nothing calls (copies the object position $0860/$0878/$08A8/$08C0,X to $12-$15: LDA $0860,X, STA $12, LDA $0878,X, STA $13, LDA $08A8,X, STA $14, LDA $08C0,X, STA $15, RTS), the rest of which is noted at $EEBE; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $EEBD and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EEBC
    .byte $BD
; data region $0FEEBE-$0FEED1 (unused): never-run code inside a routine whose bytes before $EEBE are identified: (operand of LDA $0860,X), STA $12, LDA $0878,X, STA $13, LDA $08A8,X, STA $14, LDA $08C0,X, STA $15, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives an address in it, and no decoded code branches into it
    .byte $60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$A8,$08,$85,$14,$BD,$C0
    .byte $08,$85,$15,$60
    STA $0F                     ; EED2
    AND #$80                    ; EED4
    BEQ LEEDA                   ; EED6
    LDA #$FF                    ; EED8
LEEDA:
    STA $0E                     ; EEDA
    LDA ObjFlags,X              ; EEDC
    AND #$80                    ; EEDF
    CMP #$80                    ; EEE1
    LDA ObjHitBottom,X          ; EEE3
    BCC LEEEB                   ; EEE6
    LDA ObjHitTop,X             ; EEE8
LEEEB:
    CLC                         ; EEEB
    ADC ObjYLo,X                ; EEEC
    STA HitCenterY              ; EEEF
    LDA ObjYHi,X                ; EEF1
    ADC #$00                    ; EEF4
    STA HitCenterY+1            ; EEF6
    LDA HitCenterY              ; EEF8
    CLC                         ; EEFA
    ADC $0F                     ; EEFB
    STA HitCenterY              ; EEFD
    LDA HitCenterY+1            ; EEFF
    ADC $0E                     ; EF01
    STA HitCenterY+1            ; EF03
    LDA ObjXLo,X                ; EF05
    STA HitCenterX              ; EF08
    LDA ObjXHi,X                ; EF0A
    STA HitCenterX+1            ; EF0D
    RTS                         ; EF0F
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjFlags,X              ; EF10
    AND #$80                    ; EF13
    CMP #$80                    ; EF15
    LDA ObjHitTop,X             ; EF17
    BCC LEF1F                   ; EF1A
    LDA ObjHitBottom,X          ; EF1C
LEF1F:
    STA $0F                     ; EF1F
    LDA ObjYLo,X                ; EF21
    SEC                         ; EF24
    SBC $0F                     ; EF25
    STA HitCenterY              ; EF27
    LDA ObjYHi,X                ; EF29
    SBC #$00                    ; EF2C
    STA HitCenterY+1            ; EF2E
    LDA ObjXLo,X                ; EF30
    STA HitCenterX              ; EF33
    LDA ObjXHi,X                ; EF35
    STA HitCenterX+1            ; EF38
    RTS                         ; EF3A
; data region $0FEF3B-$0FEF42 (unused): never-run code from $EF3B (after the RTS at $EF3A): LDA $0860,X, STA $12, LDA $0878,X (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $EF3B, and no decoded code branches into it
    .byte $BD,$60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$20,$09,$29,$40,$C9
    .byte $40,$BD,$D8,$0B,$90,$03,$BD,$A8,$0B,$18,$7D,$A8,$08,$85,$14,$BD
    .byte $C0,$08,$69,$00,$85,$15
    RTS                         ; EF61
; data region $0FEF62-$0FEF69 (unused): never-run code from $EF62 (after the RTS at $EF61): LDA $0860,X, STA $12, LDA $0878,X (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $EF62, and no decoded code branches into it
    .byte $BD,$60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$20,$09,$29,$40,$C9
    .byte $40,$BD,$A8,$0B,$90,$03,$BD,$D8,$0B,$85,$0F,$BD,$A8,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$C0,$08,$E9,$00,$85,$15,$60
    LDA ObjFlags,X              ; EF8D
    AND #$80                    ; EF90
    CMP #$80                    ; EF92
    LDA ObjHitBottom,X          ; EF94
    BCC LEF9C                   ; EF97
    LDA ObjHitTop,X             ; EF99
LEF9C:
    CLC                         ; EF9C
    ADC ObjYLo,X                ; EF9D
    STA HitCenterY              ; EFA0
    LDA ObjYHi,X                ; EFA2
    ADC #$00                    ; EFA5
    STA HitCenterY+1            ; EFA7
    LDA ObjFlags,X              ; EFA9
    AND #$40                    ; EFAC
    CMP #$40                    ; EFAE
    LDA ObjHitRight,X           ; EFB0
    BCC LEFB8                   ; EFB3
    LDA ObjHitLeft,X            ; EFB5
LEFB8:
    CLC                         ; EFB8
    ADC ObjXLo,X                ; EFB9
    STA HitCenterX              ; EFBC
    LDA ObjXHi,X                ; EFBE
    ADC #$00                    ; EFC1
    STA HitCenterX+1            ; EFC3
    RTS                         ; EFC5
    LDA ObjFlags,X              ; EFC6
    AND #$80                    ; EFC9
    CMP #$80                    ; EFCB
    LDA ObjHitBottom,X          ; EFCD
    BCC LEFD5                   ; EFD0
    LDA ObjHitTop,X             ; EFD2
LEFD5:
    CLC                         ; EFD5
    ADC ObjYLo,X                ; EFD6
    STA HitCenterY              ; EFD9
    LDA ObjYHi,X                ; EFDB
    ADC #$00                    ; EFDE
    STA HitCenterY+1            ; EFE0
    LDA ObjFlags,X              ; EFE2
    AND #$40                    ; EFE5
    CMP #$40                    ; EFE7
    LDA ObjHitLeft,X            ; EFE9
    BCC LEFF1                   ; EFEC
    LDA ObjHitRight,X           ; EFEE
LEFF1:
    STA $0F                     ; EFF1
    LDA ObjXLo,X                ; EFF3
    SEC                         ; EFF6
    SBC $0F                     ; EFF7
    STA HitCenterX              ; EFF9
    LDA ObjXHi,X                ; EFFB
    SBC #$00                    ; EFFE
    STA HitCenterX+1            ; F000
    RTS                         ; F002
; data region $0FF003-$0FF01F (unused): never-run code from $F003 (after the RTS at $F002): LDA $0920,X, AND #$80, CMP #$80, LDA $0B90,X, BCC $F012, LDA $0BC0,X, STA $0F, LDA $0860,X, SEC, SBC $0F, STA $12, LDA $0878,X, SBC #$00 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $F003, and no decoded code branches into it; the only equal byte pair is inside the sound stream $93CA of bank 062 ($0C53CA), not a pointer
    .byte $BD,$20,$09,$29,$80,$C9,$80,$BD,$90,$0B,$90,$03,$BD,$C0,$0B,$85
    .byte $0F,$BD,$60,$08,$38,$E5,$0F,$85,$12,$BD,$78,$08,$E9,$00,$85,$13
    .byte $BD,$20,$09,$29,$40,$C9,$40,$BD,$D8,$0B,$90,$03,$BD,$A8,$0B,$18
    .byte $7D,$A8,$08,$85,$14,$BD,$C0,$08,$69,$00,$85,$15,$60,$BD,$20,$09
    .byte $29,$80,$C9,$80,$BD
; data region $0FF048-$0FF05C (unused): never-run code inside a routine whose bytes before $F048 are identified: (operand of LDA $0B90,X), BCC $F04F, LDA $0BC0,X, STA $0F, LDA $0860,X, SEC, SBC $0F, STA $12, LDA $0878,X, SBC #$00 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives an address in it, and no decoded code branches into it
    .byte $90,$0B,$90,$03,$BD,$C0,$0B,$85,$0F,$BD,$60,$08,$38,$E5,$0F,$85
    .byte $12,$BD,$78,$08,$E9,$00,$85,$13,$BD,$20,$09,$29,$40,$C9,$40,$BD
    .byte $A8,$0B,$90,$03,$BD,$D8,$0B,$85,$0F,$BD,$A8,$08,$38,$E5,$0F,$85
    .byte $14,$BD,$C0,$08,$E9,$00,$85,$15,$60
; data region $0FF081-$0FF08C (unused): never-run code from $F081 (after the RTS at $F080): LDA #$00, STA $0E, JSR $F08E, BCS $F08D, JSR $F18C (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $F081 other than JSRs in never-run code at $F1F8, $F211, $F236, $F25B, $F280, $F2A5, $F2C8, $F2DA, $F337, $F34D, and no decoded code branches into it; the only equal byte pair is inside the sound stream $93CA of bank 062 ($0C53CC), not a pointer
    .byte $A9,$00,$85,$0E,$20,$8E,$F0,$B0,$03,$20,$8C,$F1,$60
    LDA ObjClearMark,X          ; F08E
    CMP #$FF                    ; F091
    BNE LF097                   ; F093
    CLC                         ; F095
    RTS                         ; F096
LF097:
    TAY                         ; F097
    LDA ObjHitClass,Y           ; F098
    AND #$30                    ; F09B
    BNE LF0A1                   ; F09D
    CLC                         ; F09F
    RTS                         ; F0A0
LF0A1:
    LDA ObjFlags,Y              ; F0A1
    AND #$80                    ; F0A4
    CMP #$80                    ; F0A6
    LDA ObjHitBottom2,Y         ; F0A8
    BCC LF0B0                   ; F0AB
    LDA ObjHitTop2,Y            ; F0AD
LF0B0:
    CLC                         ; F0B0
    ADC ObjYLo,Y                ; F0B1
    CLC                         ; F0B4
    SBC HitCenterY+1            ; F0B5
    BCS LF0BB                   ; F0B7
    CLC                         ; F0B9
    RTS                         ; F0BA
LF0BB:
    LDA ObjFlags,Y              ; F0BB
    AND #$80                    ; F0BE
    CMP #$80                    ; F0C0
    LDA ObjHitTop2,Y            ; F0C2
    BCC LF0CA                   ; F0C5
    LDA ObjHitBottom2,Y         ; F0C7
LF0CA:
    EOR #$FF                    ; F0CA
    CLC                         ; F0CC
    ADC #$01                    ; F0CD
    CLC                         ; F0CF
    ADC ObjYLo,Y                ; F0D0
    SEC                         ; F0D3
    SBC HitCenterY+1            ; F0D4
    BCC LF0DA                   ; F0D6
    CLC                         ; F0D8
    RTS                         ; F0D9
LF0DA:
    EOR #$FF                    ; F0DA
    CLC                         ; F0DC
    ADC #$01                    ; F0DD
    LSR A                       ; F0DF
    LSR A                       ; F0E0
    LSR A                       ; F0E1
    STA $07                     ; F0E2
    LDA ObjFlags,Y              ; F0E4
    AND #$40                    ; F0E7
    CMP #$40                    ; F0E9
    LDA ObjHitRight2,Y          ; F0EB
    BCC LF0F3                   ; F0EE
    LDA ObjHitLeft2,Y           ; F0F0
LF0F3:
    CLC                         ; F0F3
    ADC ObjXLo,Y                ; F0F4
    CLC                         ; F0F7
    SBC HitCenterY              ; F0F8
    BCS LF0FE                   ; F0FA
    CLC                         ; F0FC
    RTS                         ; F0FD
LF0FE:
    LDA ObjFlags,Y              ; F0FE
    AND #$40                    ; F101
    CMP #$40                    ; F103
    LDA ObjHitLeft2,Y           ; F105
    BCC LF10D                   ; F108
    LDA ObjHitBottom2,Y         ; F10A
LF10D:
    EOR #$FF                    ; F10D
    CLC                         ; F10F
    ADC #$01                    ; F110
    CLC                         ; F112
    ADC ObjXLo,Y                ; F113
    SEC                         ; F116
    SBC HitCenterY              ; F117
    BCC LF11D                   ; F119
    CLC                         ; F11B
    RTS                         ; F11C
LF11D:
    EOR #$FF                    ; F11D
    CLC                         ; F11F
    ADC #$01                    ; F120
    LSR A                       ; F122
    LSR A                       ; F123
    LSR A                       ; F124
    STA $06                     ; F125
    LDA ObjHitTop2,Y            ; F127
    CLC                         ; F12A
    ADC ObjHitBottom2,Y         ; F12B
    LSR A                       ; F12E
    LSR A                       ; F12F
    LSR A                       ; F130
    STA $0F                     ; F131
    LDA ObjFlags,Y              ; F133
    AND #$80                    ; F136
    BEQ LF141                   ; F138
    LDA $0F                     ; F13A
    CLC                         ; F13C
    SBC $07                     ; F13D
    STA $07                     ; F13F
LF141:
    LDA ObjHitLeft2,Y           ; F141
    CLC                         ; F144
    ADC ObjHitRight2,Y          ; F145
    LSR A                       ; F148
    LSR A                       ; F149
    LSR A                       ; F14A
    STA $0E                     ; F14B
    LDA ObjFlags,Y              ; F14D
    AND #$40                    ; F150
    BEQ LF15B                   ; F152
    LDA $0E                     ; F154
    CLC                         ; F156
    SBC $06                     ; F157
    STA $06                     ; F159
LF15B:
    LDA $07                     ; F15B
    BEQ LF16A                   ; F15D
    LDA $06                     ; F15F
    CLC                         ; F161
    ADC $0E                     ; F162
    STA $06                     ; F164
    DEC $07                     ; F166
    BNE LF15B                   ; F168
LF16A:
    LDA ObjProBank,Y            ; F16A
    STA Addr8000Bank            ; F16D
    JSR MapRom8000              ; F16F
    LDA ObjDataPtrLo,Y          ; F172
    STA $04                     ; F175
    LDA ObjDataPtrHi,Y          ; F177
    STA $05                     ; F17A
    LDY $06                     ; F17C
    LDA ($04),Y                 ; F17E
    STA $0E                     ; F180
    LDA ObjProBank,X            ; F182
    STA Addr8000Bank            ; F185
    JSR MapRom8000              ; F187
    SEC                         ; F18A
    RTS                         ; F18B
; data region $0FF18C-$0FF19D (unused): never-run code from $F18C (after the RTS at $F18B): LDA $81, STA $30, JSR $E22A, LDA $13, STA $00, LDA $6F, STA $01, JSR $E49A (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $F18C other than JSRs in never-run code at $F08A, and no decoded code branches into it
    .byte $A5,$81,$85,$30,$20,$2A,$E2,$A5,$13,$85,$00,$A5,$6F,$85,$01,$20
    .byte $9A,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$78,$85,$04,$C8,$B1,$78
    .byte $85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$0E,$60,$A9,$00,$20
; data region $0FF1F6-$0FF201 (unused): never-run code inside the routine $F1F3 (after the RTS at $F1F2): the operand of JSR $EED2, JSR $F081, LDA $0E, AND #$07, JSR JumpTableA ($E1E9); no JSR/JMP operand, word or immediate pair in banks 060-07F gives $F1F3 (the same code as Surf's Up $1E7:$F14A)
    .byte $D2,$EE,$20,$81,$F0,$A5,$0E,$29,$07,$20,$E9,$E1
; data region $0FF202-$0FF20B (unused): five words $F20C, $F2EB, $F2F5, $F2F7, $F312 after JSR JumpTableA at $F1FF in the never-run routine $F1F3 (index $0E & 7)
    .byte $0C,$F2,$EB,$F2,$F5,$F2,$F7,$F2,$12,$F3
; data region $0FF20C-$0FF213 (unused): never-run code $F20C (entry 0 of the jump table $F202): LDA #$F8, JSR $EED2, JSR $F081 (continues into the identified bytes after it); the only word for $F20C is at $F202
    .byte $A9,$F8,$20,$D2,$EE,$20,$81,$F0,$A5,$0E,$29,$07,$C9,$03,$D0,$15
    .byte $BD,$60,$08,$18,$69,$F8,$9D,$60,$08,$BD,$78,$08,$69,$FF,$9D,$78
    .byte $08,$20
; data region $0FF22E-$0FF238 (unused): never-run code inside a routine whose bytes before $F22E are identified: (operand of JSR $F2F7), RTS, LDA #$F8, JSR $EED2, JSR $F081 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $F231, and no decoded code branches into it
    .byte $F7,$F2,$60,$A9,$F8,$20,$D2,$EE,$20,$81,$F0,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$60,$08,$18,$69,$F8,$9D,$60,$08,$BD,$78,$08,$69
    .byte $FF,$9D,$78,$08,$20
; data region $0FF253-$0FF25D (unused): never-run code inside a routine whose bytes before $F253 are identified: (operand of JSR $F312), RTS, LDA #$08, JSR $EED2, JSR $F081 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $F256, and no decoded code branches into it
    .byte $12,$F3,$60,$A9,$08,$20,$D2,$EE,$20,$81,$F0,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$60,$08,$18,$69,$08,$9D,$60,$08,$BD,$78,$08,$69
    .byte $00,$9D,$78,$08,$20
; data region $0FF278-$0FF282 (unused): never-run code inside a routine whose bytes before $F278 are identified: (operand of JSR $F2EB), RTS, LDA #$08, JSR $EED2, JSR $F081 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $F27B, and no decoded code branches into it
    .byte $EB,$F2,$60,$A9,$08,$20,$D2,$EE,$20,$81,$F0,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$60,$08,$18,$69,$08,$9D,$60,$08,$BD,$78,$08,$69
    .byte $00,$9D,$78,$08,$20
; data region $0FF29D-$0FF2A7 (unused): never-run code inside a routine whose bytes before $F29D are identified: (operand of JSR $F2F7), RTS, LDA #$08, JSR $EED2, JSR $F081 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives $F2A0, and no decoded code branches into it; the only equal byte pair straddles the jump-table words $A016/$A018 of bank 060 ($0C0017), not a pointer
    .byte $F7,$F2,$60,$A9,$08,$20,$D2,$EE,$20,$81,$F0,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$60,$08,$18,$69,$08,$9D,$60,$08,$BD,$78,$08,$69
    .byte $00,$9D,$78,$08,$20
; data region $0FF2C2-$0FF2E6 (unused): never-run code inside a routine whose bytes before $F2C2 are identified: (operand of JSR $F312), RTS, JSR $EF8D, JSR $F081, LDA $0E, AND #$07, CMP #$01, BNE $F2D7, JSR $F2EB, RTS, JSR $EFC6, JSR $F081, LDA $0E, AND #$07, CMP #$01, BNE $F2E9, JSR $F2EB (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $F2C5, $F2D7 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $12,$F3,$60,$20,$8D,$EF,$20,$81,$F0,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$EB,$F2,$60,$20,$C6,$EF,$20,$81,$F0,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$EB,$F2,$60,$18,$60
    LDA ObjYLo,X                ; F2EB
    AND #$F8                    ; F2EE
    STA ObjYLo,X                ; F2F0
    SEC                         ; F2F3
    RTS                         ; F2F4
    .byte $18,$60
    LDA ObjXLo,X                ; F2F7
    AND #$07                    ; F2FA
    STA HitHalfWidth            ; F2FC
    LDA ObjYLo,X                ; F2FE
    AND #$F8                    ; F301
    STA $11                     ; F303
    LDA $11                     ; F305
    CLC                         ; F307
    ADC #$07                    ; F308
    SEC                         ; F30A
    SBC HitHalfWidth            ; F30B
    STA ObjYLo,X                ; F30D
    SEC                         ; F310
    RTS                         ; F311
    LDA ObjXLo,X                ; F312
    AND #$07                    ; F315
    STA HitHalfWidth            ; F317
    LDA ObjYLo,X                ; F319
    AND #$F8                    ; F31C
    STA $11                     ; F31E
    LDA $11                     ; F320
    CLC                         ; F322
    ADC #$00                    ; F323
    CLC                         ; F325
    ADC HitHalfWidth            ; F326
    STA ObjYLo,X                ; F328
    SEC                         ; F32B
    RTS                         ; F32C
; data region $0FF32D-$0FF53F (unused): never-run code from $F32D (after the RTS at $F32C): LDA $0CB0,X, CMP #$80, BCS $F34A, JSR $EF8D, JSR $F081, LDA $0E, AND #$07, CMP #$02, BNE $F360, JSR $ED36, JSR $ED18, SEC, RTS, JSR $EFC6, JSR $F081, LDA $0E, AND #$07, CMP #$02, BNE $F360, JSR $ED36, JSR $ED18, SEC, RTS, CLC ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $F32D, $F34A, $F360, $F362, $F37B, $F394, $F3AE, $F3C8, $F3EC, $F403, $F41A, $F434, $F450, $F46A, $F486, $F4E7, $F503, $F51D, $F52C (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $BD,$B0,$0C,$C9,$80,$B0,$16,$20,$8D,$EF,$20,$81,$F0,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$36,$ED,$20,$18,$ED,$38,$60,$20,$C6,$EF
    .byte $20,$81,$F0,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$36,$ED,$20,$18
    .byte $ED,$38,$60,$18,$60,$A5,$36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09
    .byte $01,$85,$36,$BD,$28,$0A,$29,$FD,$09,$01,$9D,$28,$0A,$60,$A5,$36
    .byte $29,$02,$F0,$12,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$28,$0A,$29
    .byte $FE,$09,$02,$9D,$28,$0A,$60,$BD,$28,$0A,$29,$01,$F0,$13,$BD,$28
    .byte $0A,$29,$FE,$9D,$28,$0A,$BD,$20,$09,$29,$BF,$29,$FD,$9D,$20,$09
    .byte $60,$BD,$28,$0A,$29,$02,$F0,$12,$BD,$28,$0A,$29,$FD,$9D,$28,$0A
    .byte $BD,$20,$09,$09,$40,$09,$02,$9D,$20,$09,$60,$A5,$87,$C9,$80,$D0
    .byte $1D,$20,$EC,$F3,$BD,$28,$0A,$29,$40,$F0,$13,$20,$1A,$F4,$20,$50
    .byte $F4,$BD,$68,$0C,$85,$7E,$BD,$B0,$0C,$85,$7F,$20,$86,$F4,$60,$BD
    .byte $B0,$0C,$C9,$80,$B0,$10,$20,$8D,$EF,$A5,$12,$C9,$F8,$90,$06,$20
    .byte $36,$ED,$20,$18,$ED,$60,$BD,$B0,$0C,$C9,$80,$90,$F9,$20,$C6,$EF
    .byte $A5,$12,$C9,$08,$B0,$06,$20,$36,$ED,$20,$18,$ED,$60,$BD,$68,$0C
    .byte $C9,$80,$B0,$13,$A5,$80,$29,$04,$F0,$07,$BD,$60,$08,$C9,$78,$B0
    .byte $06,$A9,$00,$9D,$68,$0C,$60,$BD,$68,$0C,$C9,$80,$90,$14,$A5,$80
    .byte $29,$08,$F0,$09,$BD,$60,$08,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D
    .byte $68,$0C,$60,$BD,$B0,$0C,$C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07
    .byte $BD,$A8,$08,$C9,$80,$B0,$06,$A9,$00,$9D,$B0,$0C,$60,$BD,$B0,$0C
    .byte $C9,$80,$90,$14,$A5,$80,$29,$02,$F0,$09,$BD,$A8,$08,$C9,$80,$F0
    .byte $07,$90,$05,$A9,$00,$9D,$B0,$0C,$60,$A5,$80,$29,$04,$F0,$13,$BD
    .byte $60,$08,$38,$E5,$7E,$C9,$78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01
    .byte $85,$7E,$A5,$80,$29,$08,$F0,$11,$BD,$60,$08,$38,$E5,$7E,$C9,$78
    .byte $B0,$07,$A5,$7E,$38,$E9,$01,$85,$7E,$A5,$80,$29,$04,$F0,$13,$BD
    .byte $A8,$08,$38,$E5,$7F,$C9,$80,$F0,$09,$90,$07,$A5,$7F,$18,$69,$01
    .byte $85,$7F,$A5,$80,$29,$02,$F0,$11,$BD,$A8,$08,$38,$E5,$7F,$C9,$80
    .byte $B0,$07,$A5,$7F,$38,$E9,$01,$85,$7F,$60,$20,$18,$ED,$A5,$36,$29
    .byte $01,$F0,$12,$A9,$00,$9D,$E0,$09,$A9,$01,$9D,$F8,$09,$A9,$00,$9D
    .byte $10,$0A,$20,$94,$F3,$60,$BD,$B0,$09,$29,$80,$F0,$29,$BD,$60,$08
    .byte $38,$E9,$18,$C9,$08,$B0,$09,$A9,$00,$9D,$B0,$09,$9D,$C8,$09,$60
    .byte $A5,$36,$29,$80,$D0,$08,$A9,$00,$9D,$B0,$09,$9D,$C8,$09,$60,$BD
    .byte $B0,$09,$29,$80,$D0,$0C,$BD,$B0,$09,$C9,$07,$90,$05,$A9,$00,$9D
    .byte $98,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F540
    ORA #$20                    ; F542
    STA NMIFlag                 ; F544
    LDX #$00                    ; F546
    STX CurObjSlot              ; F548
LF54A:
    LDX CurObjSlot              ; F54A
    LDA ObjConvert,X            ; F54C
    AND #$C0                    ; F54F
    BEQ LF5A4                   ; F551
    LDA ObjFrame,X              ; F553
    CMP #$FF                    ; F556
    BEQ LF5A4                   ; F558
    LDA ObjMoveMask,X           ; F55A
    AND #$80                    ; F55D
    BNE LF581                   ; F55F
    LDA ObjYLo,X                ; F561
    SEC                         ; F564
    SBC CameraY                 ; F565
    STA ObjDispY,X              ; F567
    LDA ObjYHi,X                ; F56A
    SBC CameraY+1               ; F56D
    BNE LF5A4                   ; F56F
    LDA ObjXLo,X                ; F571
    SEC                         ; F574
    SBC CameraX                 ; F575
    STA ObjDispX,X              ; F577
    LDA ObjXHi,X                ; F57A
    SBC CameraX+1               ; F57D
    BNE LF5A4                   ; F57F
LF581:
    LDA ObjDispY,X              ; F581
    STA SpawnY                  ; F584
    LDA ObjDispX,X              ; F587
    STA SpawnX                  ; F58A
    LDA ObjFlags,X              ; F58D
    STA SpawnFlags              ; F590
    LDA ObjSpriteAttr,X         ; F593
    STA SpawnSpriteAttr         ; F596
    LDA ObjFrameBank,X          ; F599
    STA Addr8000Bank            ; F59C
    JSR MapRom8000              ; F59E
    JSR DrawObject              ; F5A1
LF5A4:
    LDX CurObjSlot              ; F5A4
    INX                         ; F5A6
    STX CurObjSlot              ; F5A7
    CPX #$18                    ; F5A9
    BNE LF54A                   ; F5AB
    LDA NMIFlag                 ; F5AD
    AND #$DF                    ; F5AF
    STA NMIFlag                 ; F5B1
    RTS                         ; F5B3
DrawObject:
    LDA ObjFrame,X              ; F5B4
    ASL A                       ; F5B7
    TAY                         ; F5B8
    LDA B061_8001,Y             ; F5B9
    STA $04                     ; F5BC
    LDA B061_8001+1,Y           ; F5BE
    STA $05                     ; F5C1
    BCC LF5CF                   ; F5C3
    LDA B061_8001+256,Y         ; F5C5
    STA $04                     ; F5C8
    LDA B061_8001+257,Y         ; F5CA
    STA $05                     ; F5CD
LF5CF:
    LDA ObjHitClass,X           ; F5CF
    AND #$80                    ; F5D2
    BEQ LF5E7                   ; F5D4
    JSR SetObjectChrBanks       ; F5D6
    JSR SetObjectPalettes       ; F5D9
    JSR SetObjectHitbox         ; F5DC
    LDA ObjHitClass,X           ; F5DF
    AND #$7F                    ; F5E2
    STA ObjHitClass,X           ; F5E4
LF5E7:
    JSR DrawObjectSprites       ; F5E7
    RTS                         ; F5EA
SetObjectHitbox:
    LDY #$0A                    ; F5EB
    LDA ($04),Y                 ; F5ED
    STA ObjHitTop,X             ; F5EF
    INY                         ; F5F2
    LDA ($04),Y                 ; F5F3
    STA ObjHitLeft,X            ; F5F5
    INY                         ; F5F8
    LDA ($04),Y                 ; F5F9
    STA ObjHitBottom,X          ; F5FB
    INY                         ; F5FE
    LDA ($04),Y                 ; F5FF
    STA ObjHitRight,X           ; F601
    INY                         ; F604
    LDA ($04),Y                 ; F605
    STA ObjHitTop2,X            ; F607
    INY                         ; F60A
    LDA ($04),Y                 ; F60B
    STA ObjHitLeft2,X           ; F60D
    INY                         ; F610
    LDA ($04),Y                 ; F611
    STA ObjHitBottom2,X         ; F613
    INY                         ; F616
    LDA ($04),Y                 ; F617
    STA ObjHitRight2,X          ; F619
    RTS                         ; F61C
SetObjectChrBanks:
    LDY #$00                    ; F61D
    LDA ($04),Y                 ; F61F
    STA $00                     ; F621
    INY                         ; F623
    LDA ($04),Y                 ; F624
    STA $01                     ; F626
    LSR $01                     ; F628
    ROR $00                     ; F62A
    LSR $01                     ; F62C
    ROR $00                     ; F62E
    LSR $01                     ; F630
    ROR $00                     ; F632
    LSR $01                     ; F634
    ROR $00                     ; F636
    LSR $01                     ; F638
    ROR $00                     ; F63A
    LSR $01                     ; F63C
    ROR $00                     ; F63E
    LDA Reg2010_Shadow          ; F640
    AND #$08                    ; F642
    BEQ LF651                   ; F644
    LDA LaunchChrBase           ; F646
    ASL A                       ; F648
    CLC                         ; F649
    ADC #$08                    ; F64A
    CLC                         ; F64C
    ADC $00                     ; F64D
    STA $00                     ; F64F
LF651:
    LDA Reg2010_Shadow          ; F651
    AND #$08                    ; F653
    BNE LF665                   ; F655
    LDA LaunchChrBase           ; F657
    ASL A                       ; F659
    CLC                         ; F65A
    ADC #$08                    ; F65B
    ASL A                       ; F65D
    ASL A                       ; F65E
    ASL A                       ; F65F
    CLC                         ; F660
    ADC $00                     ; F661
    STA $00                     ; F663
LF665:
    LDA SpawnSpriteAttr         ; F665
    AND #$07                    ; F668
    STA $01                     ; F66A
    LDA SpawnSpriteAttr         ; F66C
    AND #$F0                    ; F66F
    LSR A                       ; F671
    LSR A                       ; F672
    LSR A                       ; F673
    LSR A                       ; F674
    LSR A                       ; F675
    LSR A                       ; F676
    TAY                         ; F677
LF678:
    LDA $00                     ; F678
    STA a:ChrBank1000,Y         ; F67A
    INY                         ; F67D
    TYA                         ; F67E
    AND #$03                    ; F67F
    TAY                         ; F681
    INC $00                     ; F682
    DEC $01                     ; F684
    BNE LF678                   ; F686
    RTS                         ; F688
SetObjectPalettes:
    LDX #$00                    ; F689
    LDY #$02                    ; F68B
    STY $03                     ; F68D
SetObjectPalettesNext:
    LDY $03                     ; F68F
    LDA ($04),Y                 ; F691
    STA $00                     ; F693
    INY                         ; F695
    LDA ($04),Y                 ; F696
    STA $01                     ; F698
    INY                         ; F69A
    STY $03                     ; F69B
    LDA $00                     ; F69D
    ORA $01                     ; F69F
    BNE LF6A6                   ; F6A1
    JMP SetObjectPalettesLoop   ; F6A3
LF6A6:
    LDA $03                     ; F6A6
    SEC                         ; F6A8
    SBC #$04                    ; F6A9
    ASL A                       ; F6AB
    CLC                         ; F6AC
    ADC #$10                    ; F6AD
    TAX                         ; F6AF
    LDY #$00                    ; F6B0
    INY                         ; F6B2
    INX                         ; F6B3
    LDA ($00),Y                 ; F6B4
    INY                         ; F6B6
    STA PaletteBuffer,X         ; F6B7
    INX                         ; F6BA
    LDA ($00),Y                 ; F6BB
    INY                         ; F6BD
    STA PaletteBuffer,X         ; F6BE
    INX                         ; F6C1
    LDA ($00),Y                 ; F6C2
    INY                         ; F6C4
    STA PaletteBuffer,X         ; F6C5
    INX                         ; F6C8
    TXA                         ; F6C9
    SEC                         ; F6CA
    SBC #$04                    ; F6CB
    CLC                         ; F6CD
    ADC #$20                    ; F6CE
    TAX                         ; F6D0
    LDA ($00),Y                 ; F6D1
    INY                         ; F6D3
    STA PaletteBuffer,X         ; F6D4
    INX                         ; F6D7
    LDA ($00),Y                 ; F6D8
    INY                         ; F6DA
    STA PaletteBuffer,X         ; F6DB
    INX                         ; F6DE
    LDA ($00),Y                 ; F6DF
    INY                         ; F6E1
    STA PaletteBuffer,X         ; F6E2
    INX                         ; F6E5
    LDA ($00),Y                 ; F6E6
    INY                         ; F6E8
    STA PaletteBuffer,X         ; F6E9
    INX                         ; F6EC
    TXA                         ; F6ED
    SEC                         ; F6EE
    SBC #$04                    ; F6EF
    CLC                         ; F6F1
    ADC #$20                    ; F6F2
    TAX                         ; F6F4
    LDA ($00),Y                 ; F6F5
    INY                         ; F6F7
    STA PaletteBuffer,X         ; F6F8
    INX                         ; F6FB
    LDA ($00),Y                 ; F6FC
    INY                         ; F6FE
    STA PaletteBuffer,X         ; F6FF
    INX                         ; F702
    LDA ($00),Y                 ; F703
    INY                         ; F705
    STA PaletteBuffer,X         ; F706
    INX                         ; F709
    LDA ($00),Y                 ; F70A
    INY                         ; F70C
    STA PaletteBuffer,X         ; F70D
    INX                         ; F710
    TXA                         ; F711
    SEC                         ; F712
    SBC #$04                    ; F713
    CLC                         ; F715
    ADC #$20                    ; F716
    TAX                         ; F718
    LDA ($00),Y                 ; F719
    INY                         ; F71B
    STA PaletteBuffer,X         ; F71C
    INX                         ; F71F
    LDA ($00),Y                 ; F720
    INY                         ; F722
    STA PaletteBuffer,X         ; F723
    INX                         ; F726
    LDA ($00),Y                 ; F727
    INY                         ; F729
    STA PaletteBuffer,X         ; F72A
    INX                         ; F72D
    LDA ($00),Y                 ; F72E
    INY                         ; F730
    STA PaletteBuffer,X         ; F731
    INX                         ; F734
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16 (same code as in other games)
    LDY $03                     ; F735
    CPY #$0A                    ; F737
    BEQ LF73E                   ; F739
    JMP SetObjectPalettesNext   ; F73B
LF73E:
    LDX CurObjSlot              ; F73E
    RTS                         ; F740
DrawObjectSprites:
    LDY #$13                    ; F741
    LDA ($04),Y                 ; F743
    STA $06                     ; F745
    INY                         ; F747
LF748:
    LDX OAMRotate               ; F748
    LDA ($04),Y                 ; F74A
    CLC                         ; F74C
    ADC SpawnY                  ; F74D
    STA OAMBuffer,X             ; F750
    INY                         ; F753
    LDA ($04),Y                 ; F754
    CLC                         ; F756
    ADC SpawnX                  ; F757
    STA OAMSprites+3,X          ; F75A
    INY                         ; F75D
    LDA SpawnSpriteAttr         ; F75E
    AND #$F0                    ; F761
    CLC                         ; F763
    ADC ($04),Y                 ; F764
    STA OAMSprites+1,X          ; F766
    INY                         ; F769
    LDA SpawnFlags              ; F76A
    AND #$21                    ; F76D
    EOR ($04),Y                 ; F76F
    STA OAMSprites+2,X          ; F771
    INY                         ; F774
    LDA SpawnX                  ; F775
    SEC                         ; F778
    SBC OAMSprites+3,X          ; F779
    BCS LF780                   ; F77C
    EOR #$FF                    ; F77E
LF780:
    CMP #$80                    ; F780
    BCC LF789                   ; F782
    LDA #$F4                    ; F784
    STA OAMBuffer,X             ; F786
LF789:
    LDA OAMRotate               ; F789
    CLC                         ; F78B
    ADC #$C4                    ; F78C
    STA OAMRotate               ; F78E
    DEC $06                     ; F790
    BNE LF748                   ; F792
    RTS                         ; F794
ClrACTFun:
    LDA #$F8                    ; F795
    STA OAMBuffer               ; F797
    STA OAMSprites+4            ; F79A
    STA OAMSprites+8            ; F79D
    STA OAMSprites+12           ; F7A0
    STA OAMSprites+16           ; F7A3
    STA OAMSprites+20           ; F7A6
    STA OAMSprites+24           ; F7A9
    STA OAMSprites+28           ; F7AC
    STA OAMSprites+32           ; F7AF
    STA OAMSprites+36           ; F7B2
    STA OAMSprites+40           ; F7B5
    STA OAMSprites+44           ; F7B8
    STA OAMSprites+48           ; F7BB
    STA OAMSprites+52           ; F7BE
    STA OAMSprites+56           ; F7C1
    STA OAMSprites+60           ; F7C4
    STA OAMSprites+64           ; F7C7
    STA OAMSprites+68           ; F7CA
    STA OAMSprites+72           ; F7CD
    STA OAMSprites+76           ; F7D0
    STA OAMSprites+80           ; F7D3
    STA OAMSprites+84           ; F7D6
    STA OAMSprites+88           ; F7D9
    STA OAMSprites+92           ; F7DC
    STA OAMSprites+96           ; F7DF
    STA OAMSprites+100          ; F7E2
    STA OAMSprites+104          ; F7E5
    STA OAMSprites+108          ; F7E8
    STA OAMSprites+112          ; F7EB
    STA OAMSprites+116          ; F7EE
    STA OAMSprites+120          ; F7F1
    STA OAMSprites+124          ; F7F4
    STA OAMSprites+128          ; F7F7
    STA OAMSprites+132          ; F7FA
    STA OAMSprites+136          ; F7FD
    STA OAMSprites+140          ; F800
    STA OAMSprites+144          ; F803
    STA OAMSprites+148          ; F806
    STA OAMSprites+152          ; F809
    STA OAMSprites+156          ; F80C
    STA OAMSprites+160          ; F80F
    STA OAMSprites+164          ; F812
    STA OAMSprites+168          ; F815
    STA OAMSprites+172          ; F818
    STA OAMSprites+176          ; F81B
    STA OAMSprites+180          ; F81E
    STA OAMSprites+184          ; F821
    STA OAMSprites+188          ; F824
    STA OAMSprites+192          ; F827
    STA OAMSprites+196          ; F82A
    STA OAMSprites+200          ; F82D
    STA OAMSprites+204          ; F830
    STA OAMSprites+208          ; F833
    STA OAMSprites+212          ; F836
    STA OAMSprites+216          ; F839
    STA OAMSprites+220          ; F83C
    STA OAMSprites+224          ; F83F
    STA OAMSprites+228          ; F842
    STA OAMSprites+232          ; F845
    STA OAMSprites+236          ; F848
    STA OAMSprites+240          ; F84B
    STA OAMSprites+244          ; F84E
    STA OAMSprites+248          ; F851
    STA OAMSprites+252          ; F854
    LDA OAMRotate               ; F857
    CLC                         ; F859
    ADC #$4C                    ; F85A
    STA OAMRotate               ; F85C
    RTS                         ; F85E
DrawSpriteByIndex:
    ASL A                       ; F85F
    TAY                         ; F860
    LDA $8001,Y                 ; F861
    STA $04                     ; F864
    LDA $8002,Y                 ; F866
    STA $05                     ; F869
    BCC LF877                   ; F86B
    LDA $8101,Y                 ; F86D
    STA $04                     ; F870
    LDA $8102,Y                 ; F872
    STA $05                     ; F875
LF877:
    JSR DrawObjectSprites       ; F877
    RTS                         ; F87A
; data region $0FF87B-$0FF8A6 (unused): never-run code from $F87B (after the RTS at $F87A): JSR $F888, JSR $F890, JSR $F898, JSR $F8A0, RTS, LDY #$00, LDX #$00, JSR $F8A8, RTS, LDY #$10, LDX #$04, JSR $F8A8, RTS, LDY #$20, LDX #$08, JSR $F8A8, RTS, LDY #$30, LDX #$0C, JSR $F8A8 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $F87B, $F888, $F890, $F898, $F8A0 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $20,$88,$F8,$20,$90,$F8,$20,$98,$F8,$20,$A0,$F8,$60,$A0,$00,$A2
    .byte $00,$20,$A8,$F8,$60,$A0,$10,$A2,$04,$20,$A8,$F8,$60,$A0,$20,$A2
    .byte $08,$20,$A8,$F8,$60,$A0,$30,$A2,$0C,$20,$A8,$F8,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F8A8
    STA PaletteBytes+16,X       ; F8AA
    INY                         ; F8AD
    LDA ($04),Y                 ; F8AE
    STA PaletteBytes+17,X       ; F8B0
    INY                         ; F8B3
    LDA ($04),Y                 ; F8B4
    STA PaletteBytes+18,X       ; F8B6
    INY                         ; F8B9
    LDA ($04),Y                 ; F8BA
    STA PaletteBytes+19,X       ; F8BC
    INY                         ; F8BF
    LDA ($04),Y                 ; F8C0
    STA PaletteBytes+48,X       ; F8C2
    INY                         ; F8C5
    LDA ($04),Y                 ; F8C6
    STA PaletteBytes+49,X       ; F8C8
    INY                         ; F8CB
    LDA ($04),Y                 ; F8CC
    STA PaletteBytes+50,X       ; F8CE
    INY                         ; F8D1
    LDA ($04),Y                 ; F8D2
    STA PaletteBytes+51,X       ; F8D4
    INY                         ; F8D7
    LDA ($04),Y                 ; F8D8
    STA PaletteBytes+80,X       ; F8DA
    INY                         ; F8DD
    LDA ($04),Y                 ; F8DE
    STA PaletteBytes+81,X       ; F8E0
    INY                         ; F8E3
    LDA ($04),Y                 ; F8E4
    STA PaletteBytes+82,X       ; F8E6
    INY                         ; F8E9
    LDA ($04),Y                 ; F8EA
    STA PaletteBytes+83,X       ; F8EC
    INY                         ; F8EF
    LDA ($04),Y                 ; F8F0
    STA PaletteBytes+112,X      ; F8F2
    INY                         ; F8F5
    LDA ($04),Y                 ; F8F6
    STA PaletteBytes+113,X      ; F8F8
    INY                         ; F8FB
    LDA ($04),Y                 ; F8FC
    STA PaletteBytes+114,X      ; F8FE
    INY                         ; F901
    LDA ($04),Y                 ; F902
    .byte $9D,$73,$04,$BD,$00,$04,$9D,$10,$04,$60
ProMain:
    CLD                         ; F90E
    SEI                         ; F90F
    LDX #$FF                    ; F910
    TXS                         ; F912
    LDA #$00                    ; F913
    STA PPUCTRL                 ; F915
    STA PPUMASK                 ; F918
    STA PPUSCROLL               ; F91B
    STA PPUSCROLL               ; F91E
    STA VT_TIMER_IRQOFF         ; F921
    LDX #$02                    ; F924
LF926:
    BIT PPUSTATUS               ; F926
    BPL LF926                   ; F929
LF92B:
    BIT PPUSTATUS               ; F92B
    BMI LF92B                   ; F92E
    DEX                         ; F930
    BNE LF926                   ; F931
    LDA #$C0                    ; F933
    STA JOY2                    ; F935
    LDX #$00                    ; F938
    LDA #$3F                    ; F93A
    STA PPUADDR                 ; F93C
    LDA #$00                    ; F93F
    STA PPUADDR                 ; F941
LF944:
    LDA #$3F                    ; F944
    STA PPUDATA                 ; F946
    DEX                         ; F949
    BNE LF944                   ; F94A
    LDA #$20                    ; F94C
    STA PPUADDR                 ; F94E
    LDA #$00                    ; F951
    STA PPUADDR                 ; F953
    LDX #$00                    ; F956
    LDY #$00                    ; F958
LF95A:
    LDA #$00                    ; F95A
    STA PPUDATA                 ; F95C
    INY                         ; F95F
    BNE LF95A                   ; F960
    INX                         ; F962
    CPX #$10                    ; F963
    BNE LF95A                   ; F965
    LDA #$00                    ; F967
    LDX #$00                    ; F969
LF96B:
    STA $00,X                   ; F96B
    STA OAMBuffer,X             ; F96D
    STA VramQueue,X             ; F970
    STA PaletteBuffer,X         ; F973
    STA GameProgram,X           ; F976
    STA $0600,X                 ; F979
    STA WindowRecords+129,X     ; F97C
    INX                         ; F97F
    BNE LF96B                   ; F980
    LDA MenuArg2018             ; F982
    STA Reg2018_Shadow          ; F985
    LDA MenuArgChrBase          ; F987
    STA LaunchChrBase           ; F98A
    LDA MenuArgSubGame          ; F98C
    STA LaunchSubGame           ; F98F
    LDA #$00                    ; F991
    STA SND_CHN                 ; F993
    LDA #<NMIAPPFun             ; F996
    STA NMIFunPtr               ; F998
    LDA #>NMIAPPFun             ; F99A
    STA NMIFunPtrHi             ; F99C
    LDA #<LFB48                 ; F99E
    STA IRQFunPtr               ; F9A0
    LDA #>LFB48                 ; F9A2
    STA IRQFunPtrHi             ; F9A4
    LDA #$00                    ; F9A6
    STA IRQEnable               ; F9A8
    LDA #$FF                    ; F9AA
    STA PortC000Val             ; F9AC
    LDA #$80                    ; F9AE
    STA PPUCTRL                 ; F9B0
    LDA #$1E                    ; F9B3
    STA PPUMASK                 ; F9B5
    CLI                         ; F9B8
PM_L0:
    LDA NMIFlag                 ; F9B9
    ORA #$80                    ; F9BB
    STA NMIFlag                 ; F9BD
    JSR ClrACTFun               ; F9BF
    JSR BiosKeyFun              ; F9C2
    JSR AllEVTCVTFun            ; F9C5
    JSR AllEVTPosiFun           ; F9C8
    JSR SpawnMapListObjects     ; F9CB
    JSR RunStateMachine         ; F9CE
    JSR CheckHitsSlot0vs1to7    ; F9D1
    JSR CheckHitsSlots1to7vs8to23; F9D4
    JSR PlayerRunFun            ; F9D7
    JSR AllEVTRunFunFrom1       ; F9DA
    JSR AllEVTActFunBanked      ; F9DD
    JSR ClearHitFlags           ; F9E0
    JSR DrawObjects             ; F9E3
    LDA NMIFlag                 ; F9E6
    AND #$7F                    ; F9E8
    STA NMIFlag                 ; F9EA
    JSR WaitNMI                 ; F9EC
    JMP PM_L0                   ; F9EF
AllEVTCVTFun:
; EVTCVTFun for each of the 24 objects with EVTConvert bit 7, its program bank mapped at $A000
    LDX #$00                    ; F9F2
LF9F4:
    LDA ObjConvert,X            ; F9F4
    AND #$80                    ; F9F7
    BEQ LFA06                   ; F9F9
    LDA ObjProBank,X            ; F9FB
    STA AddrA000Bank            ; F9FE
    JSR MapRomA000              ; FA00
    JSR EVTCVTFun               ; FA03
LFA06:
    INX                         ; FA06
    CPX #$18                    ; FA07
    BNE LF9F4                   ; FA09
    RTS                         ; FA0B
AllEVTPosiFun:
; EVTPosiFun for each of the 24 objects with EVTConvert bit 6
    LDX #$00                    ; FA0C
LFA0E:
    LDA ObjConvert,X            ; FA0E
    AND #$40                    ; FA11
    BEQ LFA18                   ; FA13
    JSR EVTPosiFun              ; FA15
LFA18:
    INX                         ; FA18
    CPX #$18                    ; FA19
    BNE LFA0E                   ; FA1B
    RTS                         ; FA1D
PlayerRunFun:
    LDX #$00                    ; FA1E
LFA20:
    LDA ObjConvert,X            ; FA20
    AND #$40                    ; FA23
    BEQ LFA32                   ; FA25
    LDA ObjProBank,X            ; FA27
    STA AddrA000Bank            ; FA2A
    JSR MapRomA000              ; FA2C
    JSR EVTRunFun               ; FA2F
LFA32:
    INX                         ; FA32
    CPX #$01                    ; FA33
    BNE LFA20                   ; FA35
    RTS                         ; FA37
AllEVTRunFunFrom1:
; EVTRunFun for objects 1-23 with EVTConvert bit 6, program bank mapped first
    LDX #$01                    ; FA38
LFA3A:
    LDA ObjConvert,X            ; FA3A
    AND #$40                    ; FA3D
    BEQ LFA4C                   ; FA3F
    LDA ObjProBank,X            ; FA41
    STA AddrA000Bank            ; FA44
    JSR MapRomA000              ; FA46
    JSR EVTRunFun               ; FA49
LFA4C:
    INX                         ; FA4C
    CPX #$18                    ; FA4D
    BNE LFA3A                   ; FA4F
    RTS                         ; FA51
AllEVTActFunBanked:
    LDA NMIFlag                 ; FA52
    AND #$F7                    ; FA54
    STA NMIFlag                 ; FA56
    LDX #$00                    ; FA58
LFA5A:
    LDA ObjConvert,X            ; FA5A
    AND #$40                    ; FA5D
    BEQ LFA6C                   ; FA5F
    LDA ObjProBank,X            ; FA61
    STA AddrA000Bank            ; FA64
    JSR MapRomA000              ; FA66
    JSR EVTActFun               ; FA69
LFA6C:
    INX                         ; FA6C
    CPX #$18                    ; FA6D
    BNE LFA5A                   ; FA6F
    RTS                         ; FA71
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; FA72
LFA74:
    LDA ObjConvert,X            ; FA74
    AND #$40                    ; FA77
    BEQ LFA8E                   ; FA79
    LDA ObjMoveMask,X           ; FA7B
    AND #$80                    ; FA7E
    BNE LFA8E                   ; FA80
    LDA ObjYLo,X                ; FA82
    STA ObjDispY,X              ; FA85
    LDA ObjXLo,X                ; FA88
    STA ObjDispX,X              ; FA8B
LFA8E:
    INX                         ; FA8E
    CPX #$18                    ; FA8F
    BNE LFA74                   ; FA91
    RTS                         ; FA93
NMI:
    PHP                         ; FA94
    PHA                         ; FA95
    TXA                         ; FA96
    PHA                         ; FA97
    TYA                         ; FA98
    PHA                         ; FA99
    JSR JmpNMIFunPtr            ; FA9A
    LDA Addr8000Bank            ; FA9D
    PHA                         ; FA9F
    LDA #$04                    ; FAA0
    STA Addr8000Bank            ; FAA2
    JSR MapRom8000              ; FAA4
    JSR UpdateSound             ; FAA7
    PLA                         ; FAAA
    STA Addr8000Bank            ; FAAB
    JSR MapRom8000              ; FAAD
    PLA                         ; FAB0
    TAY                         ; FAB1
    PLA                         ; FAB2
    TAX                         ; FAB3
    PLA                         ; FAB4
    PLP                         ; FAB5
    RTI                         ; FAB6
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FAB7
; data region $0FFABA-$0FFABA (unused): RTS after the JMP ($003C) at $FAB7 that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $FABA)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FABB
    LDA #$00                    ; FABE
    STA NmiClearedBytes         ; FAC0
    STA NmiClearedBytes+1       ; FAC2
    STA NmiClearedBytes+2       ; FAC4
    JSR RestartIrqTimer         ; FAC6
    LDA PPUCTRL_Shadow          ; FAC9
    AND #$7F                    ; FACB
    STA PPUCTRL                 ; FACD
    LDA PPUMASK_Shadow          ; FAD0
    AND #$E7                    ; FAD2
    STA PPUMASK                 ; FAD4
    LDA NMIFlag                 ; FAD7
    AND #$80                    ; FAD9
    BNE LFB0E                   ; FADB
    LDA FrameCounter            ; FADD
    CLC                         ; FADF
    ADC #$01                    ; FAE0
    STA FrameCounter            ; FAE2
    LDA FrameCounterMid         ; FAE4
    ADC #$00                    ; FAE6
    STA FrameCounterMid         ; FAE8
    LDA FrameCounterHi          ; FAEA
    ADC #$00                    ; FAEC
    STA FrameCounterHi          ; FAEE
    JSR WriteChrBanks           ; FAF0
    JSR NmiVramBurst            ; FAF3
    JSR UploadMapColumn         ; FAF6
    JSR FlushVramQueue          ; FAF9
    JSR UploadPalette           ; FAFC
    LDA #$00                    ; FAFF
    STA VT_DMACTRL              ; FB01
    LDA #$00                    ; FB04
    STA OAMADDR                 ; FB06
    LDA #$02                    ; FB09
    STA OAMDMA                  ; FB0B
LFB0E:
    LDA ScrollX                 ; FB0E
    STA PPUSCROLL               ; FB10
    LDA ScrollY                 ; FB13
    STA PPUSCROLL               ; FB15
    LDA Reg4106_Shadow          ; FB18
    STA VT_4106                 ; FB1A
    LDA Reg2010_Shadow          ; FB1D
    STA VT_GFXCTRL1             ; FB1F
    LDA Reg2018_Shadow          ; FB22
    STA VT_CHR_VA18             ; FB24
    LDA PPUCTRL_Shadow          ; FB27
    ORA #$80                    ; FB29
    STA PPUCTRL                 ; FB2B
    LDA PPUMASK_Shadow          ; FB2E
    STA PPUMASK                 ; FB30
    RTS                         ; FB33
IRQ:
    PHP                         ; FB34
    PHA                         ; FB35
    TXA                         ; FB36
    PHA                         ; FB37
    TYA                         ; FB38
    PHA                         ; FB39
    JSR JmpIRQFunPtr            ; FB3A
    PLA                         ; FB3D
    TAY                         ; FB3E
    PLA                         ; FB3F
    TAX                         ; FB40
    PLA                         ; FB41
    PLP                         ; FB42
    RTI                         ; FB43
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FB44
    .byte $60
LFB48:
    LDY #$0A                    ; FB48
LFB4A:
    DEY                         ; FB4A
    BNE LFB4A                   ; FB4B
    LDA #$00                    ; FB4D
    STA VT_TIMER_IRQOFF         ; FB4F
    LDA IrqPpuAddrHi            ; FB52
    STA PPUADDR                 ; FB54
    LDA IrqPpuAddrLo            ; FB57
    STA PPUADDR                 ; FB59
    LDA IrqScrollX              ; FB5C
    STA PPUSCROLL               ; FB5E
    LDA IrqScrollY              ; FB61
    STA PPUSCROLL               ; FB63
    LDA IrqPPUCTRL              ; FB66
    STA PPUCTRL                 ; FB68
    LDA IrqPPUMASK              ; FB6B
    STA PPUMASK                 ; FB6D
    RTS                         ; FB70
    .incbin "baserom.bin", $0FFB71, $0489   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $0FFFFE-$0FFFFF (table): IRQ/BRK vector word $FB34 (IRQ), read by the CPU on an interrupt, not by code
    .addr IRQ                   ; FFFE
