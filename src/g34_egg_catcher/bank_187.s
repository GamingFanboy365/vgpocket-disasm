; Egg Catcher -- bank $187, file $30E000-$30FFFF, CPU $E000-$FFFF
; code 5317 bytes, CPU data 87, graphics 4, untouched 5412
.segment "BANK_187"

; data region $30E000-$30E000 (unused): bank number byte $0E at the start of the fixed bank (bank 184 starts with $08, 185 with $0A); no code reads $E000 (no operand, data word or immediate lo/hi pair for it in banks 180-187; the word at $184:$85D3 is sprite data)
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
; data region $30E0A1-$30E0C7 (unused): five small library routines that nothing calls: a byte stack at $0600 with pointer $0D (init: $0D = $FF; push/pull with X; push/pull with Y), each ending RTS; the same bytes as in the fixed bank of almost every game in the ROM; no operand, data word or immediate lo/hi pair for it in banks 180-187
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
; data region $30E21A-$30E229 (unused): bank 187 $E21A-$E229: the kernel's SetStateMinor ($E21A: STA $2E / RTS), NextStateMinor ($E21D: LDA $2E / AND #$F0 / CLC / ADC #$10 / STA $2E / RTS) and IncStateMinor ($E227: INC $2E / RTS) after the RTS of IncStateMajor at $E219, the same 16 bytes as at $E17A in most other games' fixed banks; nothing in Egg Catcher calls them: no JSR/JMP operand, data word or immediate pair for $E21A, $E21D or $E227 in banks 180-187, and no recording reaches them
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
; NMI: when $87 bit 5 is set, clears it and pops 30 bytes from the stack page into PPU column ($8B/$8A) with the +32 increment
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
    STA a:HitHalfWidth,Y        ; E583
    INY                         ; E586
    CPY #$05                    ; E587
    BNE LE562                   ; E589
    RTS                         ; E58B
LE58C:
; data region $30E58C-$30E595 (unused): decimal divisor tables lo/hi (10000, 1000, 100, 10, 1) read by the library number-to-digits routine at $E560, which nothing calls
    .byte $10,$E8,$64,$0A,$01
LE591:
    .byte $27,$03,$00,$00,$00
; data region $30E596-$30E5AC (unused): routine at $E596 that nothing calls: adds the word $0E/$0F to the score word $0514 + 2 * $0502; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $AD,$02,$05,$0A,$A8,$B9,$14,$05,$18,$65,$0E,$99,$14,$05,$B9,$15
    .byte $05,$65,$0F,$99,$15,$05,$60
; data region $30E5AD-$30E613 (unused): routine at $E5AD that nothing calls: inserts the word $00/$01 into a sorted 6-entry word table at $0516 (a high-score list, shifting the lower entries down); no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $A9,$05,$85,$17,$A5,$17,$0A,$A8,$A5,$01,$D9,$17,$05,$90,$0D,$D0
    .byte $07,$A5,$00,$D9,$16,$05,$90,$04,$C6,$17,$10,$E8,$E6,$17,$A5,$17
    .byte $C9,$06,$F0,$42,$A9,$05,$85,$16,$A5,$16,$C5,$17,$F0,$2A,$A5,$16
    .byte $38,$E9,$01,$0A,$A8,$B9,$16,$05,$48,$A5,$16,$0A,$A8,$68,$99,$16
    .byte $05,$A5,$16,$38,$E9,$01,$0A,$A8,$B9,$17,$05,$48,$A5,$16,$0A,$A8
    .byte $68,$99,$17,$05,$C6,$16,$D0,$D0,$A5,$17,$0A,$A8,$A5,$00,$99,$16
    .byte $05,$A5,$01,$99,$17,$05,$60
HandlePause:
    LDA PauseState              ; E614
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
    STA PauseState              ; E628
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
    STA PauseState              ; E64B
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
    STA HitCenterX              ; E66B
    LDA #$00                    ; E66D
    STA HitCenterX+1            ; E66F
    ASL HitCenterX              ; E671
    ROL HitCenterX+1            ; E673
    ASL HitCenterX              ; E675
    ROL HitCenterX+1            ; E677
    LDA HitCenterX              ; E679
    CLC                         ; E67B
    STA HitCenterX              ; E67C
    LDA HitCenterX+1            ; E67E
    STA HitCenterX+1            ; E680
    LDY #$00                    ; E682
    LDA (HitCenterX),Y          ; E684
    STA $04                     ; E686
    INY                         ; E688
    LDA (HitCenterX),Y          ; E689
    STA $05                     ; E68B
    LDA HitHalfWidth            ; E68D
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
    LDA (HitCenterX),Y          ; E6AF
    STA $04                     ; E6B1
    INY                         ; E6B3
    LDA (HitCenterX),Y          ; E6B4
    STA $05                     ; E6B6
    LDA HitHalfWidth            ; E6B8
    STA $06                     ; E6BA
    LDA $11                     ; E6BC
    STA $07                     ; E6BE
    JSR MultiplySigned16x16     ; E6C0
    LDA $01                     ; E6C3
    STA HitHalfWidth            ; E6C5
    LDA $02                     ; E6C7
    STA $11                     ; E6C9
    LDA $11                     ; E6CB
    BPL LE6E0                   ; E6CD
    LDA HitHalfWidth            ; E6CF
    EOR #$FF                    ; E6D1
    CLC                         ; E6D3
    ADC #$01                    ; E6D4
    STA HitHalfWidth            ; E6D6
    LDA $11                     ; E6D8
    EOR #$FF                    ; E6DA
    ADC #$00                    ; E6DC
    STA $11                     ; E6DE
LE6E0:
    LDA $0E                     ; E6E0
    STA HitCenterX              ; E6E2
    LDA #$00                    ; E6E4
    STA HitCenterX+1            ; E6E6
    ASL HitCenterX              ; E6E8
    ROL HitCenterX+1            ; E6EA
    ASL HitCenterX              ; E6EC
    ROL HitCenterX+1            ; E6EE
    LDA HitCenterX              ; E6F0
    CLC                         ; E6F2
    STA HitCenterX              ; E6F3
    LDA HitCenterX+1            ; E6F5
    STA HitCenterX+1            ; E6F7
    LDY #$00                    ; E6F9
    LDA (HitCenterX),Y          ; E6FB
    STA $04                     ; E6FD
    INY                         ; E6FF
    LDA (HitCenterX),Y          ; E700
    STA $05                     ; E702
    LDA HitHalfWidth            ; E704
    STA $06                     ; E706
    LDA $11                     ; E708
    STA $07                     ; E70A
    JSR MultiplySigned16x16     ; E70C
    LDA $01                     ; E70F
    STA ObjSpeedYFrac,X         ; E711
    LDA $02                     ; E714
    STA ObjSpeedYLo,X           ; E716
    CMP #$80                    ; E719
    LDA #$00                    ; E71B
    BCC LE721                   ; E71D
    LDA #$FF                    ; E71F
LE721:
    STA ObjSpeedYHi,X           ; E721
    LDY #$02                    ; E724
    LDA (HitCenterX),Y          ; E726
    STA $04                     ; E728
    INY                         ; E72A
    LDA (HitCenterX),Y          ; E72B
    STA $05                     ; E72D
    LDA HitHalfWidth            ; E72F
    STA $06                     ; E731
    LDA $11                     ; E733
    STA $07                     ; E735
    JSR MultiplySigned16x16     ; E737
    LDA $01                     ; E73A
    STA ObjSpeedXFrac,X         ; E73C
    LDA $02                     ; E73F
    STA ObjSpeedXLo,X           ; E741
    CMP #$80                    ; E744
    LDA #$00                    ; E746
    BCC LE74C                   ; E748
    LDA #$FF                    ; E74A
LE74C:
    STA ObjSpeedXHi,X           ; E74C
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
    LDA ObjAnimSet,X            ; E775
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
    LDA ObjAnimSet,X            ; E793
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
    STA ObjHandlerLo,X          ; E7BE
    INY                         ; E7C1
    LDA ($04),Y                 ; E7C2
    STA ObjHandlerHi,X          ; E7C4
    INY                         ; E7C7
    LDA ($04),Y                 ; E7C8
    STA ObjAnimTicks,X          ; E7CA
    INY                         ; E7CD
    LDA ($04),Y                 ; E7CE
    STA ObjAnimFrames,X         ; E7D0
    INY                         ; E7D3
    LDA EVTConvert,X            ; E7D4
    AND #$20                    ; E7D7
    BNE LE7F2                   ; E7D9
    LDA #$00                    ; E7DB
    STA ObjAccelYFrac,X         ; E7DD
    STA ObjAccelYLo,X           ; E7E0
    STA ObjAccelYHi,X           ; E7E3
    STA ObjAccelXFrac,X         ; E7E6
    STA ObjAccelXLo,X           ; E7E9
    STA ObjAccelXHi,X           ; E7EC
    JSR SetObjectSpeed          ; E7EF
LE7F2:
    LDA EVTConvert,X            ; E7F2
    AND #$10                    ; E7F5
    BNE LE803                   ; E7F7
    LDA #$00                    ; E7F9
    STA ObjAnimTick,X           ; E7FB
    LDA #$00                    ; E7FE
    STA ObjAnimFrame,X          ; E800
LE803:
    LDA $04                     ; E803
    CLC                         ; E805
    ADC #$08                    ; E806
    STA ObjAnimListLo,X         ; E808
    LDA $05                     ; E80B
    ADC #$00                    ; E80D
    STA ObjAnimListHi,X         ; E80F
    LDA #$40                    ; E812
    STA EVTConvert,X            ; E814
    LDA #$FF                    ; E817
    STA ObjFrame,X              ; E819
    RTS                         ; E81C
EVTRunFun:
    LDA ObjHandlerLo,X          ; E81D
    STA $04                     ; E820
    LDA ObjHandlerHi,X          ; E822
    STA $05                     ; E825
    JMP ($0004)                 ; E827
; data region $30E82A-$30E82A (unused): RTS after JMP ($0004) in EVTRunFun: never reached
    .byte $60
ClearObject:
    LDA #$FF                    ; E82B
    STA EVTType,X               ; E82D
    LDA #$FF                    ; E830
    STA ObjClearMark,X          ; E832
    LDA #$FF                    ; E835
    STA ObjFrame,X              ; E837
    LDA #$00                    ; E83A
    STA ObjHitClass,X           ; E83C
    LDA #$00                    ; E83F
    STA ObjHitBy,X              ; E841
    LDA #$00                    ; E844
    STA EVTSpeed,X              ; E846
    LDA #$00                    ; E849
    STA ObjAnimSet,X            ; E84B
    LDA #$00                    ; E84E
    STA ObjHitTop,X             ; E850
    LDA #$00                    ; E853
    STA ObjHitLeft,X            ; E855
    LDA #$00                    ; E858
    STA ObjHitBottom,X          ; E85A
    LDA #$00                    ; E85D
    STA ObjHitRight,X           ; E85F
    LDA #$00                    ; E862
    STA EVTConvert,X            ; E864
    RTS                         ; E867
EVTActFun:
    LDA ObjAnimListLo,X         ; E868
    STA $04                     ; E86B
    LDA ObjAnimListHi,X         ; E86D
    STA $05                     ; E870
    LDA ObjAnimFrame,X          ; E872
    TAY                         ; E875
    LDA ($04),Y                 ; E876
    CMP ObjFrame,X              ; E878
    BEQ LE8A4                   ; E87B
    LDA ObjSpriteAttr,X         ; E87D
    AND #$08                    ; E880
    BEQ LE88B                   ; E882
    LDA ObjFrame,X              ; E884
    CMP #$FF                    ; E887
    BNE LE89F                   ; E889
LE88B:
    LDA NMIFlag                 ; E88B
    AND #$08                    ; E88D
    BNE LE8A4                   ; E88F
    LDA NMIFlag                 ; E891
    ORA #$08                    ; E893
    STA NMIFlag                 ; E895
    LDA ObjHitClass,X           ; E897
    ORA #$80                    ; E89A
    STA ObjHitClass,X           ; E89C
LE89F:
    LDA ($04),Y                 ; E89F
    STA ObjFrame,X              ; E8A1
LE8A4:
    LDA EVTConvert,X            ; E8A4
    AND #$10                    ; E8A7
    BNE LE8CB                   ; E8A9
    LDA ObjAnimTick,X           ; E8AB
    CLC                         ; E8AE
    ADC #$01                    ; E8AF
    CMP ObjAnimTicks,X          ; E8B1
    BCC LE8C8                   ; E8B4
    LDA ObjAnimFrame,X          ; E8B6
    CLC                         ; E8B9
    ADC #$01                    ; E8BA
    CMP ObjAnimFrames,X         ; E8BC
    BCC LE8C3                   ; E8BF
    LDA #$00                    ; E8C1
LE8C3:
    STA ObjAnimFrame,X          ; E8C3
    LDA #$00                    ; E8C6
LE8C8:
    STA ObjAnimTick,X           ; E8C8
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
    LDA ObjFlags,X              ; E8E3
    AND #$10                    ; E8E6
    BNE LE950                   ; E8E8
    LDA ObjAccelYFrac,X         ; E8EA
    CLC                         ; E8ED
    ADC ObjSpeedYFrac,X         ; E8EE
    STA ObjSpeedYFrac,X         ; E8F1
    LDA ObjSpeedYLo,X           ; E8F4
    ADC ObjAccelYLo,X           ; E8F7
    STA ObjSpeedYLo,X           ; E8FA
    LDA ObjSpeedYHi,X           ; E8FD
    ADC ObjAccelYHi,X           ; E900
    STA ObjSpeedYHi,X           ; E903
    LDA ObjYFrac,X              ; E906
    CLC                         ; E909
    ADC ObjSpeedYFrac,X         ; E90A
    STA ObjYFrac,X              ; E90D
    LDA ObjSpeedYLo,X           ; E910
    ADC #$00                    ; E913
    STA ObjStepYLo,X            ; E915
    LDA ObjSpeedYHi,X           ; E918
    ADC #$00                    ; E91B
    STA ObjStepYHi,X            ; E91D
    LDA ObjFlags,X              ; E920
    AND #$04                    ; E923
    BEQ LE93C                   ; E925
    LDA ObjStepYLo,X            ; E927
    EOR #$FF                    ; E92A
    CLC                         ; E92C
    ADC #$01                    ; E92D
    STA ObjStepYLo,X            ; E92F
    LDA ObjStepYHi,X            ; E932
    EOR #$FF                    ; E935
    ADC #$00                    ; E937
    STA ObjStepYHi,X            ; E939
LE93C:
    LDA EVTYPosiL,X             ; E93C
    CLC                         ; E93F
    ADC ObjStepYLo,X            ; E940
    STA EVTYPosiL,X             ; E943
    LDA ObjYHi,X                ; E946
    ADC ObjStepYHi,X            ; E949
    STA ObjYHi,X                ; E94C
    RTS                         ; E94F
LE950:
    LDA ObjYFrac,X              ; E950
    CLC                         ; E953
    ADC ObjSpeedYFrac,X         ; E954
    STA ObjYFrac,X              ; E957
    LDA ObjSpeedYLo,X           ; E95A
    ADC #$00                    ; E95D
    STA ObjStepYLo,X            ; E95F
    STA ObjSpeedYLo,X           ; E962
    LDA ObjSpeedYHi,X           ; E965
    ADC #$00                    ; E968
    STA ObjStepYHi,X            ; E96A
    STA ObjSpeedYHi,X           ; E96D
    LDA ObjFlags,X              ; E970
    AND #$04                    ; E973
    BEQ LE98C                   ; E975
    LDA ObjStepYLo,X            ; E977
    EOR #$FF                    ; E97A
    CLC                         ; E97C
    ADC #$01                    ; E97D
    STA ObjStepYLo,X            ; E97F
    LDA ObjStepYHi,X            ; E982
    EOR #$FF                    ; E985
    ADC #$00                    ; E987
    STA ObjStepYHi,X            ; E989
LE98C:
    LDA EVTYPosiL,X             ; E98C
    CLC                         ; E98F
    ADC ObjStepYLo,X            ; E990
    STA EVTYPosiL,X             ; E993
    LDA ObjYHi,X                ; E996
    ADC ObjStepYHi,X            ; E999
    STA ObjYHi,X                ; E99C
    RTS                         ; E99F
MoveObjectX:
    LDA ObjFlags,X              ; E9A0
    AND #$08                    ; E9A3
    BNE LEA0D                   ; E9A5
    LDA ObjAccelXFrac,X         ; E9A7
    CLC                         ; E9AA
    ADC ObjSpeedXFrac,X         ; E9AB
    STA ObjSpeedXFrac,X         ; E9AE
    LDA ObjSpeedXLo,X           ; E9B1
    ADC ObjAccelXLo,X           ; E9B4
    STA ObjSpeedXLo,X           ; E9B7
    LDA ObjSpeedXHi,X           ; E9BA
    ADC ObjAccelXHi,X           ; E9BD
    STA ObjSpeedXHi,X           ; E9C0
    LDA ObjXFrac,X              ; E9C3
    CLC                         ; E9C6
    ADC ObjSpeedXFrac,X         ; E9C7
    STA ObjXFrac,X              ; E9CA
    LDA ObjSpeedXLo,X           ; E9CD
    ADC #$00                    ; E9D0
    STA ObjStepXLo,X            ; E9D2
    LDA ObjSpeedXHi,X           ; E9D5
    ADC #$00                    ; E9D8
    STA ObjStepXHi,X            ; E9DA
    LDA ObjFlags,X              ; E9DD
    AND #$02                    ; E9E0
    BEQ LE9F9                   ; E9E2
    LDA ObjStepXLo,X            ; E9E4
    EOR #$FF                    ; E9E7
    CLC                         ; E9E9
    ADC #$01                    ; E9EA
    STA ObjStepXLo,X            ; E9EC
    LDA ObjStepXHi,X            ; E9EF
    EOR #$FF                    ; E9F2
    ADC #$00                    ; E9F4
    STA ObjStepXHi,X            ; E9F6
LE9F9:
    LDA EVTXPosiL,X             ; E9F9
    CLC                         ; E9FC
    ADC ObjStepXLo,X            ; E9FD
    STA EVTXPosiL,X             ; EA00
    LDA ObjXHi,X                ; EA03
    ADC ObjStepXHi,X            ; EA06
    STA ObjXHi,X                ; EA09
    RTS                         ; EA0C
LEA0D:
    LDA ObjXFrac,X              ; EA0D
    CLC                         ; EA10
    ADC ObjSpeedXFrac,X         ; EA11
    STA ObjXFrac,X              ; EA14
    LDA ObjSpeedXLo,X           ; EA17
    ADC #$00                    ; EA1A
    STA ObjStepXLo,X            ; EA1C
    STA ObjSpeedXLo,X           ; EA1F
    LDA ObjSpeedXHi,X           ; EA22
    ADC #$00                    ; EA25
    STA ObjStepXHi,X            ; EA27
    STA ObjSpeedXHi,X           ; EA2A
    LDA ObjFlags,X              ; EA2D
    AND #$02                    ; EA30
    BEQ LEA49                   ; EA32
    LDA ObjStepXLo,X            ; EA34
    EOR #$FF                    ; EA37
    CLC                         ; EA39
    ADC #$01                    ; EA3A
    STA ObjStepXLo,X            ; EA3C
    LDA ObjStepXHi,X            ; EA3F
    EOR #$FF                    ; EA42
    ADC #$00                    ; EA44
    STA ObjStepXHi,X            ; EA46
LEA49:
    LDA EVTXPosiL,X             ; EA49
    CLC                         ; EA4C
    ADC ObjStepXLo,X            ; EA4D
    STA EVTXPosiL,X             ; EA50
    LDA ObjXHi,X                ; EA53
    ADC ObjStepXHi,X            ; EA56
    STA ObjXHi,X                ; EA59
    RTS                         ; EA5C
    LDA #$00                    ; EA5D
    STA ObjAccelYFrac,X         ; EA5F
    STA ObjAccelYLo,X           ; EA62
    STA ObjAccelYHi,X           ; EA65
    RTS                         ; EA68
ClearObjectAccelX:
; zeroes the X acceleration $0B70/$0B80/$0B90 of object X (MoveObjectX adds it to the X speed)
    LDA #$00                    ; EA69
    STA ObjAccelXFrac,X         ; EA6B
    STA ObjAccelXLo,X           ; EA6E
    STA ObjAccelXHi,X           ; EA71
    RTS                         ; EA74
; data region $30EA75-$30EA75 (unused): bank 187 $EA75: the opcode of JSR $EA5D that begins the routine at $EA75 (JSR $EA5D twice, RTS), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 180-187 gives $EA75. Its only read flag is the dummy read after the RTS at $EA74
    .byte $20
; data region $30EA76-$30EA7B (unused): rest of a routine at $EA75 that nothing calls (JSR $EA5D twice, RTS); no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $5D,$EA,$20,$5D,$EA,$60
StopObjectY:
    LDA #$00                    ; EA7C
    STA ObjSpeedYFrac,X         ; EA7E
    STA ObjSpeedYLo,X           ; EA81
    STA ObjSpeedYHi,X           ; EA84
    RTS                         ; EA87
StopObjectX:
    LDA #$00                    ; EA88
    STA ObjSpeedXFrac,X         ; EA8A
    STA ObjSpeedXLo,X           ; EA8D
    STA ObjSpeedXHi,X           ; EA90
    RTS                         ; EA93
; data region $30EA94-$30EA94 (unused): bank 187 $EA94: the opcode of JSR $EA7C that begins the routine at $EA94 (JSR StopObjectY twice, RTS), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 180-187 gives $EA94. Its only read flag is the dummy read after the RTS at $EA93
    .byte $20
; data region $30EA95-$30EAA5 (unused): rest of a routine at $EA94 (JSR StopObjectY twice, RTS) and a routine at $EA9B (subtract $0AF0,X from $0840,X), called only by the unused $EAB1; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $7C,$EA,$20,$7C,$EA,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40,$08
    .byte $60
    LDA EVTXPosiL,X             ; EAA6
    SEC                         ; EAA9
    SBC ObjStepXLo,X            ; EAAA
    STA EVTXPosiL,X             ; EAAD
    RTS                         ; EAB0
; data region $30EAB1-$30EAB7 (unused): routine at $EAB1 that nothing calls (JSR $EA9B, JSR $EAA6, RTS); no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $20,$9B,$EA,$20,$A6,$EA,$60
SetObjectSpeed:
    LDA #$00                    ; EAB8
    STA ObjSpeedYHi,X           ; EABA
    LDA ($04),Y                 ; EABD
    STA ObjSpeedYFrac,X         ; EABF
    INY                         ; EAC2
    LDA ($04),Y                 ; EAC3
    STA ObjSpeedYLo,X           ; EAC5
    BPL LEACF                   ; EAC8
    LDA #$FF                    ; EACA
    STA ObjSpeedYHi,X           ; EACC
LEACF:
    INY                         ; EACF
    LDA #$00                    ; EAD0
    STA ObjSpeedXHi,X           ; EAD2
    LDA ($04),Y                 ; EAD5
    STA ObjSpeedXFrac,X         ; EAD7
    INY                         ; EADA
    LDA ($04),Y                 ; EADB
    STA ObjSpeedXLo,X           ; EADD
    BPL LEAE7                   ; EAE0
    LDA #$FF                    ; EAE2
    STA ObjSpeedXHi,X           ; EAE4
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
    STA OAMSprites+1,X          ; EAFA
    TXA                         ; EAFD
    CLC                         ; EAFE
    ADC #$04                    ; EAFF
    TAX                         ; EB01
    BNE LEAF8                   ; EB02
    RTS                         ; EB04
; data region $30EB05-$30EB05 (unused): bank 187 $EB05: the opcode of STA $04 that begins the routine at $EB05 (A * 4 into $04/$05, SetObjectSpeed), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 180-187 gives $EB05. Its only read flag is the dummy read after the RTS at $EB04
    .byte $85
; data region $30EB06-$30EB21 (unused): rest of a routine at $EB05 that nothing calls: pointer ($04) = A * 4 (with no table base added) and JSR SetObjectSpeed with Y = 0; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$B8,$EA,$60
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
; data region $30EB46-$30EB5D (unused): SpawnObject wrappers for slot 13 and slot 14 ($EB46, $EB52; the game calls the ones for slots 0, 1-11, 12 and 15 around them) that nothing calls; no operand, data word or immediate lo/hi pair for it in banks 180-187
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
    STX CurObjSlot              ; EB6A
    LDX $06                     ; EB6C
LEB6E:
    LDA EVTType,X               ; EB6E
    CMP #$FF                    ; EB71
    BNE LEB7C                   ; EB73
    JSR InitObject              ; EB75
    LDX CurObjSlot              ; EB78
    SEC                         ; EB7A
    RTS                         ; EB7B
LEB7C:
    INX                         ; EB7C
    CPX $07                     ; EB7D
    BNE LEB6E                   ; EB7F
    LDX CurObjSlot              ; EB81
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
    STA ObjAnimSet,X            ; EB95
    INY                         ; EB98
    LDA ($04),Y                 ; EB99
    STA EVTAngle,X              ; EB9B
    INY                         ; EB9E
    LDA ($04),Y                 ; EB9F
    STA EVTYPosiL,X             ; EBA1
    INY                         ; EBA4
    LDA ($04),Y                 ; EBA5
    STA ObjYHi,X                ; EBA7
    INY                         ; EBAA
    LDA ($04),Y                 ; EBAB
    STA EVTXPosiL,X             ; EBAD
    INY                         ; EBB0
    LDA ($04),Y                 ; EBB1
    STA ObjXHi,X                ; EBB3
    INY                         ; EBB6
    LDA ($04),Y                 ; EBB7
    STA ObjHitClass,X           ; EBB9
    INY                         ; EBBC
    LDA ($04),Y                 ; EBBD
    STA ObjFlags,X              ; EBBF
    INY                         ; EBC2
    LDA ($04),Y                 ; EBC3
    STA ObjHealth,X             ; EBC5
    INY                         ; EBC8
    LDA ($04),Y                 ; EBC9
    STA ObjDamage,X             ; EBCB
    INY                         ; EBCE
    LDA ($04),Y                 ; EBCF
    STA EVTPROBank,X            ; EBD1
    INY                         ; EBD4
    LDA ($04),Y                 ; EBD5
    STA ObjFrameBank,X          ; EBD7
    INY                         ; EBDA
    LDA ($04),Y                 ; EBDB
    AND #$F0                    ; EBDD
    ASL A                       ; EBDF
    STA ObjSpriteAttr,X         ; EBE0
    LDA ($04),Y                 ; EBE3
    AND #$08                    ; EBE5
    ORA ObjSpriteAttr,X         ; EBE7
    ORA #$01                    ; EBEA
    STA ObjSpriteAttr,X         ; EBEC
    INY                         ; EBEF
    LDA ($04),Y                 ; EBF0
    STA ObjInitByte15,X         ; EBF2
    LDA CurObjSlot              ; EBF5
    STA EVTParent,X             ; EBF7
    LDA #$80                    ; EBFA
    STA EVTConvert,X            ; EBFC
    RTS                         ; EBFF
CheckAnimLastTick:
; Z set when object X is on the last frame ($08F0+1 = $0900) and the last tick of it ($08D0+1 = $08E0)
    LDA ObjAnimFrame,X          ; EC00
    CLC                         ; EC03
    ADC #$01                    ; EC04
    CMP ObjAnimFrames,X         ; EC06
    BNE LEC14                   ; EC09
    LDA ObjAnimTick,X           ; EC0B
    CLC                         ; EC0E
    ADC #$01                    ; EC0F
    CMP ObjAnimTicks,X          ; EC11
LEC14:
    RTS                         ; EC14
; data region $30EC15-$30EC15 (unused): bank 187 $EC15: the opcode of LDA $0910,X that begins the routine at $EC15 (OR of the six speed bytes of object X), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 180-187 gives $EC15. Its only read flag is the dummy read after the RTS at $EC14
    .byte $BD
; data region $30EC16-$30EC27 (unused): rest of a routine at $EC15 that nothing calls: OR of the six speed bytes $0910-$0960 of object X (is it moving), RTS; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D,$60
    .byte $09,$60
EmptyRoutine:
; a lone RTS; called just before the SpawnObject wrappers of the map records and at $BB1F
    RTS                         ; EC28
; data region $30EC29-$30EC29 (unused): bank 187 $EC29: the opcode of LDA $0840,X that begins the routine at $EC29 (the position of object X to $12-$15), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 180-187 gives $EC29. Its only read flag is the dummy read after the RTS at $EC28
    .byte $BD
; data region $30EC2A-$30EC3D (unused): rest of a routine at $EC29 that nothing calls: copies the position of object X ($0840/$0850/$0870/$0880) to $12-$15; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD,$80
    .byte $08,$85,$15,$60
    STA $0F                     ; EC3E
    AND #$80                    ; EC40
    BEQ LEC46                   ; EC42
    LDA #$FF                    ; EC44
LEC46:
    STA $0E                     ; EC46
    LDA ObjFlags,X              ; EC48
    AND #$80                    ; EC4B
    CMP #$80                    ; EC4D
    LDA ObjHitBottom,X          ; EC4F
    BCC LEC57                   ; EC52
    LDA ObjHitTop,X             ; EC54
LEC57:
    CLC                         ; EC57
    ADC EVTYPosiL,X             ; EC58
    STA HitCenterY              ; EC5B
    LDA ObjYHi,X                ; EC5D
    ADC #$00                    ; EC60
    STA HitCenterY+1            ; EC62
    LDA HitCenterY              ; EC64
    CLC                         ; EC66
    ADC $0F                     ; EC67
    STA HitCenterY              ; EC69
    LDA HitCenterY+1            ; EC6B
    ADC $0E                     ; EC6D
    STA HitCenterY+1            ; EC6F
    LDA EVTXPosiL,X             ; EC71
    STA HitCenterX              ; EC74
    LDA ObjXHi,X                ; EC76
    STA HitCenterX+1            ; EC79
    RTS                         ; EC7B
    LDA ObjFlags,X              ; EC7C
    AND #$80                    ; EC7F
    CMP #$80                    ; EC81
    LDA ObjHitTop,X             ; EC83
    BCC LEC8B                   ; EC86
    LDA ObjHitBottom,X          ; EC88
LEC8B:
    STA $0F                     ; EC8B
    LDA EVTYPosiL,X             ; EC8D
    SEC                         ; EC90
    SBC $0F                     ; EC91
    STA HitCenterY              ; EC93
    LDA ObjYHi,X                ; EC95
    SBC #$00                    ; EC98
    STA HitCenterY+1            ; EC9A
    LDA EVTXPosiL,X             ; EC9C
    STA HitCenterX              ; EC9F
    LDA ObjXHi,X                ; ECA1
    STA HitCenterX+1            ; ECA4
    RTS                         ; ECA6
; data region $30ECA7-$30ECAE (unused): first instructions (position of object X to $12/$13) of a routine at $ECA7: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; ECCD
; data region $30ECCE-$30ECD5 (unused): first instructions (position of object X to $12/$13) of a routine at $ECCE: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA ObjFlags,X              ; ECF9
    AND #$80                    ; ECFC
    CMP #$80                    ; ECFE
    LDA ObjHitBottom,X          ; ED00
    BCC LED08                   ; ED03
    LDA ObjHitTop,X             ; ED05
LED08:
    CLC                         ; ED08
    ADC EVTYPosiL,X             ; ED09
    STA HitCenterY              ; ED0C
    LDA ObjYHi,X                ; ED0E
    ADC #$00                    ; ED11
    STA HitCenterY+1            ; ED13
    LDA ObjFlags,X              ; ED15
    AND #$40                    ; ED18
    CMP #$40                    ; ED1A
    LDA ObjHitRight,X           ; ED1C
    BCC LED24                   ; ED1F
    LDA ObjHitLeft,X            ; ED21
LED24:
    CLC                         ; ED24
    ADC EVTXPosiL,X             ; ED25
    STA HitCenterX              ; ED28
    LDA ObjXHi,X                ; ED2A
    ADC #$00                    ; ED2D
    STA HitCenterX+1            ; ED2F
    RTS                         ; ED31
    LDA ObjFlags,X              ; ED32
    AND #$80                    ; ED35
    CMP #$80                    ; ED37
    LDA ObjHitBottom,X          ; ED39
    BCC LED41                   ; ED3C
    LDA ObjHitTop,X             ; ED3E
LED41:
    CLC                         ; ED41
    ADC EVTYPosiL,X             ; ED42
    STA HitCenterY              ; ED45
    LDA ObjYHi,X                ; ED47
    ADC #$00                    ; ED4A
    STA HitCenterY+1            ; ED4C
    LDA ObjFlags,X              ; ED4E
    AND #$40                    ; ED51
    CMP #$40                    ; ED53
    LDA ObjHitLeft,X            ; ED55
    BCC LED5D                   ; ED58
    LDA ObjHitRight,X           ; ED5A
LED5D:
    STA $0F                     ; ED5D
    LDA EVTXPosiL,X             ; ED5F
    SEC                         ; ED62
    SBC $0F                     ; ED63
    STA HitCenterX              ; ED65
    LDA ObjXHi,X                ; ED67
    SBC #$00                    ; ED6A
    STA HitCenterX+1            ; ED6C
    RTS                         ; ED6E
    LDA ObjFlags,X              ; ED6F
    AND #$80                    ; ED72
    CMP #$80                    ; ED74
    LDA ObjHitTop,X             ; ED76
    BCC LED7E                   ; ED79
    LDA ObjHitBottom,X          ; ED7B
LED7E:
    STA $0F                     ; ED7E
    LDA EVTYPosiL,X             ; ED80
    SEC                         ; ED83
    SBC $0F                     ; ED84
    STA HitCenterY              ; ED86
    LDA ObjYHi,X                ; ED88
    SBC #$00                    ; ED8B
    STA HitCenterY+1            ; ED8D
    LDA ObjFlags,X              ; ED8F
    AND #$40                    ; ED92
    CMP #$40                    ; ED94
    LDA ObjHitRight,X           ; ED96
    BCC LED9E                   ; ED99
    LDA ObjHitLeft,X            ; ED9B
LED9E:
    CLC                         ; ED9E
    ADC EVTXPosiL,X             ; ED9F
    STA HitCenterX              ; EDA2
    LDA ObjXHi,X                ; EDA4
    ADC #$00                    ; EDA7
    STA HitCenterX+1            ; EDA9
    RTS                         ; EDAB
    LDA ObjFlags,X              ; EDAC
    AND #$80                    ; EDAF
    CMP #$80                    ; EDB1
    LDA ObjHitTop,X             ; EDB3
    BCC LEDBB                   ; EDB6
    LDA ObjHitBottom,X          ; EDB8
LEDBB:
    STA $0F                     ; EDBB
    LDA EVTYPosiL,X             ; EDBD
    SEC                         ; EDC0
    SBC $0F                     ; EDC1
    STA HitCenterY              ; EDC3
    LDA ObjYHi,X                ; EDC5
    SBC #$00                    ; EDC8
    STA HitCenterY+1            ; EDCA
    LDA ObjFlags,X              ; EDCC
    AND #$40                    ; EDCF
    CMP #$40                    ; EDD1
    LDA ObjHitLeft,X            ; EDD3
    BCC LEDDB                   ; EDD6
    LDA ObjHitRight,X           ; EDD8
LEDDB:
    STA $0F                     ; EDDB
    LDA EVTXPosiL,X             ; EDDD
    SEC                         ; EDE0
    SBC $0F                     ; EDE1
    STA HitCenterX              ; EDE3
    LDA ObjXHi,X                ; EDE5
    SBC #$00                    ; EDE8
    STA HitCenterX+1            ; EDEA
    RTS                         ; EDEC
; data region $30EDED-$30EDF8 (unused): routine at $EDED ($0E = 0, JSR $EDFA, unless carry JSR $EEF8): part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $A9,$00,$85,$0E,$20,$FA,$ED,$B0,$03,$20,$F8,$EE,$60
    LDA ObjClearMark,X          ; EDFA
    CMP #$FF                    ; EDFD
    BNE LEE03                   ; EDFF
    CLC                         ; EE01
    RTS                         ; EE02
LEE03:
    TAY                         ; EE03
    LDA ObjHitClass,Y           ; EE04
    AND #$30                    ; EE07
    BNE LEE0D                   ; EE09
    CLC                         ; EE0B
    RTS                         ; EE0C
LEE0D:
    LDA ObjFlags,Y              ; EE0D
    AND #$80                    ; EE10
    CMP #$80                    ; EE12
    LDA ObjHitBottom2,Y         ; EE14
    BCC LEE1C                   ; EE17
    LDA ObjHitTop2,Y            ; EE19
LEE1C:
    CLC                         ; EE1C
    ADC EVTYPosiL,Y             ; EE1D
    CLC                         ; EE20
    SBC HitCenterY+1            ; EE21
    BCS LEE27                   ; EE23
    CLC                         ; EE25
    RTS                         ; EE26
LEE27:
    LDA ObjFlags,Y              ; EE27
    AND #$80                    ; EE2A
    CMP #$80                    ; EE2C
    LDA ObjHitTop2,Y            ; EE2E
    BCC LEE36                   ; EE31
    LDA ObjHitBottom2,Y         ; EE33
LEE36:
    EOR #$FF                    ; EE36
    CLC                         ; EE38
    ADC #$01                    ; EE39
    CLC                         ; EE3B
    ADC EVTYPosiL,Y             ; EE3C
    SEC                         ; EE3F
    SBC HitCenterY+1            ; EE40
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
    LDA ObjFlags,Y              ; EE50
    AND #$40                    ; EE53
    CMP #$40                    ; EE55
    LDA ObjHitRight2,Y          ; EE57
    BCC LEE5F                   ; EE5A
    LDA ObjHitLeft2,Y           ; EE5C
LEE5F:
    CLC                         ; EE5F
    ADC EVTXPosiL,Y             ; EE60
    CLC                         ; EE63
    SBC HitCenterY              ; EE64
    BCS LEE6A                   ; EE66
    CLC                         ; EE68
    RTS                         ; EE69
LEE6A:
    LDA ObjFlags,Y              ; EE6A
    AND #$40                    ; EE6D
    CMP #$40                    ; EE6F
    LDA ObjHitLeft2,Y           ; EE71
    BCC LEE79                   ; EE74
    LDA ObjHitBottom2,Y         ; EE76
LEE79:
    EOR #$FF                    ; EE79
    CLC                         ; EE7B
    ADC #$01                    ; EE7C
    CLC                         ; EE7E
    ADC EVTXPosiL,Y             ; EE7F
    SEC                         ; EE82
    SBC HitCenterY              ; EE83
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
    LDA ObjHitTop2,Y            ; EE93
    CLC                         ; EE96
    ADC ObjHitBottom2,Y         ; EE97
    LSR A                       ; EE9A
    LSR A                       ; EE9B
    LSR A                       ; EE9C
    STA $0F                     ; EE9D
    LDA ObjFlags,Y              ; EE9F
    AND #$80                    ; EEA2
    BEQ LEEAD                   ; EEA4
    LDA $0F                     ; EEA6
    CLC                         ; EEA8
    SBC $07                     ; EEA9
    STA $07                     ; EEAB
LEEAD:
    LDA ObjHitLeft2,Y           ; EEAD
    CLC                         ; EEB0
    ADC ObjHitRight2,Y          ; EEB1
    LSR A                       ; EEB4
    LSR A                       ; EEB5
    LSR A                       ; EEB6
    STA $0E                     ; EEB7
    LDA ObjFlags,Y              ; EEB9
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
    LDA ObjDataPtrLo,Y          ; EEDE
    STA $04                     ; EEE1
    LDA ObjDataPtrHi,Y          ; EEE3
    STA $05                     ; EEE6
    LDY $06                     ; EEE8
    LDA ($04),Y                 ; EEEA
    STA $0E                     ; EEEC
    LDA EVTPROBank,X            ; EEEE
    STA Addr8000Bank            ; EEF1
    JSR MapRom8000              ; EEF3
    SEC                         ; EEF6
    RTS                         ; EEF7
; data region $30EEF8-$30EF09 (unused): start of the map metatile lookup at $EEF8 (bank $81 in, JSR MapRom8000, $13 * $6F with Multiply8x8): part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $A5,$81,$85,$30,$20,$2A,$E2,$A5,$13,$85,$00,$A5,$6F,$85,$01,$20
    .byte $9A,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$78,$85,$04,$C8,$B1,$78
    .byte $85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$0E,$60,$A9,$00,$20
; data region $30EF62-$30EF7F (unused): instructions of the collision routines at $EF62-$EF7F: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$20,$E9,$E1,$78,$EF,$57,$F0
    .byte $61,$F0,$63,$F0,$7E,$F0,$A9,$F8,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E
    .byte $29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD
    .byte $50,$08,$69,$FF,$9D,$50,$08,$20
; data region $30EF9A-$30EFA4 (unused): instructions of the collision routines at $EF9A-$EFA4: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $63,$F0,$60,$A9,$F8,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69
    .byte $FF,$9D,$50,$08,$20
; data region $30EFBF-$30EFC9 (unused): instructions of the collision routines at $EFBF-$EFC9: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $7E,$F0,$60,$A9,$08,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $30EFE4-$30EFEE (unused): instructions of the collision routines at $EFE4-$EFEE: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $57,$F0,$60,$A9,$08,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $30F009-$30F013 (unused): instructions of the collision routines at $F009-$F013: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $63,$F0,$60,$A9,$08,$20,$3E,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $30F02E-$30F053 (unused): instructions of the collision routines at $F02E-$F053: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $7E,$F0,$60,$20,$F9,$EC,$20,$ED,$ED,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$57,$F0,$60,$20,$32,$ED,$20,$ED,$ED,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$57,$F0,$60,$18,$60
    LDA EVTYPosiL,X             ; F057
    AND #$F8                    ; F05A
    STA EVTYPosiL,X             ; F05C
    SEC                         ; F05F
    RTS                         ; F060
    .byte $18,$60
    LDA EVTXPosiL,X             ; F063
    AND #$07                    ; F066
    STA HitHalfWidth            ; F068
    LDA EVTYPosiL,X             ; F06A
    AND #$F8                    ; F06D
    STA $11                     ; F06F
    LDA $11                     ; F071
    CLC                         ; F073
    ADC #$07                    ; F074
    SEC                         ; F076
    SBC HitHalfWidth            ; F077
    STA EVTYPosiL,X             ; F079
    SEC                         ; F07C
    RTS                         ; F07D
    LDA EVTXPosiL,X             ; F07E
    AND #$07                    ; F081
    STA HitHalfWidth            ; F083
    LDA EVTYPosiL,X             ; F085
    AND #$F8                    ; F088
    STA $11                     ; F08A
    LDA $11                     ; F08C
    CLC                         ; F08E
    ADC #$00                    ; F08F
    CLC                         ; F091
    ADC HitHalfWidth            ; F092
    STA EVTYPosiL,X             ; F094
    SEC                         ; F097
    RTS                         ; F098
; data region $30F099-$30F0CD (unused): instructions of the collision routines at $F099-$F0CD: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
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
    LDA ObjFlags,X              ; F10F
    AND #$BF                    ; F112
    AND #$FD                    ; F114
    STA ObjFlags,X              ; F116
    RTS                         ; F119
LF11A:
    LDA EVTConvert,X            ; F11A
    AND #$02                    ; F11D
    BEQ LF133                   ; F11F
    LDA EVTConvert,X            ; F121
    AND #$FD                    ; F124
    STA EVTConvert,X            ; F126
    LDA ObjFlags,X              ; F129
    ORA #$40                    ; F12C
    ORA #$02                    ; F12E
    STA ObjFlags,X              ; F130
LF133:
    RTS                         ; F133
; data region $30F134-$30F185 (unused): instructions of the collision routines at $F134-$F185: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$58,$F1,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$86,$F1,$20,$BC,$F1,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$F2,$F1,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$F9,$EC,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$A6,$EA,$20,$88,$EA,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$32,$ED,$A5,$12,$C9,$08,$B0,$06,$20,$A6,$EA,$20,$88
    .byte $EA,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepYLo,X            ; F186
    CMP #$80                    ; F189
    BCS LF1A0                   ; F18B
    LDA MapScrollFlags          ; F18D
    AND #$04                    ; F18F
    BEQ LF19A                   ; F191
    LDA EVTYPosiL,X             ; F193
    CMP #$78                    ; F196
    BCS LF1A0                   ; F198
LF19A:
    LDA #$00                    ; F19A
    STA ObjStepYLo,X            ; F19C
    RTS                         ; F19F
LF1A0:
    LDA ObjStepYLo,X            ; F1A0
    CMP #$80                    ; F1A3
    BCC LF1BB                   ; F1A5
    LDA MapScrollFlags          ; F1A7
    AND #$08                    ; F1A9
    BEQ LF1B6                   ; F1AB
    LDA EVTYPosiL,X             ; F1AD
    CMP #$78                    ; F1B0
    BEQ LF1BB                   ; F1B2
    BCC LF1BB                   ; F1B4
LF1B6:
    LDA #$00                    ; F1B6
    STA ObjStepYLo,X            ; F1B8
LF1BB:
    RTS                         ; F1BB
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F1BC
    CMP #$80                    ; F1BF
    BCS LF1D6                   ; F1C1
    LDA MapScrollFlags          ; F1C3
    AND #$01                    ; F1C5
    BEQ LF1D0                   ; F1C7
    LDA EVTXPosiL,X             ; F1C9
    CMP #$80                    ; F1CC
    BCS LF1D6                   ; F1CE
LF1D0:
    LDA #$00                    ; F1D0
    STA ObjStepXLo,X            ; F1D2
    RTS                         ; F1D5
LF1D6:
    LDA ObjStepXLo,X            ; F1D6
    CMP #$80                    ; F1D9
    BCC LF1F1                   ; F1DB
    LDA MapScrollFlags          ; F1DD
    AND #$02                    ; F1DF
    BEQ LF1EC                   ; F1E1
    LDA EVTXPosiL,X             ; F1E3
    CMP #$80                    ; F1E6
    BEQ LF1F1                   ; F1E8
    BCC LF1F1                   ; F1EA
LF1EC:
    LDA #$00                    ; F1EC
    STA ObjStepXLo,X            ; F1EE
LF1F1:
    RTS                         ; F1F1
; data region $30F1F2-$30F20F (unused): instructions of the collision routines at $F1F2-$F20F: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F1F2
    AND #$04                    ; F1F4
    BEQ LF20B                   ; F1F6
    LDA EVTYPosiL,X             ; F1F8
    SEC                         ; F1FB
    SBC MapSpeedY               ; F1FC
    CMP #$78                    ; F1FE
    BEQ LF20B                   ; F200
    BCC LF20B                   ; F202
    LDA MapSpeedY               ; F204
    CLC                         ; F206
    ADC #$01                    ; F207
    STA MapSpeedY               ; F209
LF20B:
    LDA MapScrollFlags          ; F20B
    AND #$08                    ; F20D
    BEQ LF222                   ; F20F
; data region $30F211-$30F26E (unused): instructions of the collision routines at $F211-$F26E: part of the kernel object-against-map collision code ($EC3E.. $F2AB: point ahead of the object, metatile lookup through the map pointers ($7C)/($78) with MapRom8000, class & 7 through JumpTableA, snap or stop the object), which nothing in this game calls (no operand, data word or immediate pair in banks 180-187 for its entries $EF5F, $EF9D, $EFC2, $EFE7, $F00C, $F031, $F043, $F099, $F0B6, $F134, $F26F, $F289, $F298); other bytes of it are copies of identified code or library code
    LDA EVTYPosiL,X             ; F211
    SEC                         ; F214
    SBC MapSpeedY               ; F215
    CMP #$78                    ; F217
    BCS LF222                   ; F219
    LDA MapSpeedY               ; F21B
    SEC                         ; F21D
    SBC #$01                    ; F21E
    STA MapSpeedY               ; F220
LF222:
    LDA MapScrollFlags          ; F222
    AND #$04                    ; F224
    BEQ LF23B                   ; F226
    LDA EVTXPosiL,X             ; F228
    SEC                         ; F22B
    SBC MapSpeedX               ; F22C
    CMP #$80                    ; F22E
    BEQ LF23B                   ; F230
    BCC LF23B                   ; F232
    LDA MapSpeedX               ; F234
    CLC                         ; F236
    ADC #$01                    ; F237
    STA MapSpeedX               ; F239
LF23B:
    LDA MapScrollFlags          ; F23B
    AND #$02                    ; F23D
    BEQ LF252                   ; F23F
    LDA EVTXPosiL,X             ; F241
    SEC                         ; F244
    SBC MapSpeedX               ; F245
    CMP #$80                    ; F247
    BCS LF252                   ; F249
    LDA MapSpeedX               ; F24B
    SEC                         ; F24D
    SBC #$01                    ; F24E
    STA MapSpeedX               ; F250
LF252:
    RTS                         ; F252
    .byte $20,$88,$EA,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9,$01
    .byte $9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$00,$F1,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjSpeedYLo,X           ; F26F
    AND #$80                    ; F272
    BEQ LF29F                   ; F274
    LDA EVTYPosiL,X             ; F276
    SEC                         ; F279
    SBC #$18                    ; F27A
    CMP #$08                    ; F27C
    BCS LF289                   ; F27E
    LDA #$00                    ; F280
    STA ObjSpeedYLo,X           ; F282
    STA ObjSpeedYHi,X           ; F285
    RTS                         ; F288
LF289:
    LDA PadHeld                 ; F289
    AND #$80                    ; F28B
    BNE LF297                   ; F28D
    LDA #$00                    ; F28F
    STA ObjSpeedYLo,X           ; F291
    STA ObjSpeedYHi,X           ; F294
LF297:
    RTS                         ; F297
; data region $30F298-$30F29E (unused): bank 187 $F298-$F29E: entry $F298 of the kernel object-against-map collision code (LDA $0920,X / AND #$80 / BNE $F2AB, falling into $F29F), one of the entries listed at $30F1F2 that nothing in this game calls: no JSR/JMP operand, data word or immediate pair for $F298 in banks 180-187 (the bytes from $F29F on are reached by the BEQ at $F274)
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF29F:
    LDA ObjSpeedYLo,X           ; F29F
    CMP #$07                    ; F2A2
    BCC LF2AB                   ; F2A4
    LDA #$00                    ; F2A6
    STA ObjSpeedYFrac,X         ; F2A8
LF2AB:
    RTS                         ; F2AB
DrawObjects:
    LDA NMIFlag                 ; F2AC
    ORA #$20                    ; F2AE
    STA NMIFlag                 ; F2B0
    LDX #$00                    ; F2B2
    STX CurObjSlot              ; F2B4
LF2B6:
    LDX CurObjSlot              ; F2B6
    LDA EVTConvert,X            ; F2B8
    AND #$C0                    ; F2BB
    BEQ LF310                   ; F2BD
    LDA ObjFrame,X              ; F2BF
    CMP #$FF                    ; F2C2
    BEQ LF310                   ; F2C4
    LDA EVTSpeed,X              ; F2C6
    AND #$80                    ; F2C9
    BNE LF2ED                   ; F2CB
    LDA EVTYPosiL,X             ; F2CD
    SEC                         ; F2D0
    SBC CameraY                 ; F2D1
    STA EVTDispY,X              ; F2D3
    LDA ObjYHi,X                ; F2D6
    SBC CameraY+1               ; F2D9
    BNE LF310                   ; F2DB
    LDA EVTXPosiL,X             ; F2DD
    SEC                         ; F2E0
    SBC CameraX                 ; F2E1
    STA EVTDispX,X              ; F2E3
    LDA ObjXHi,X                ; F2E6
    SBC CameraX+1               ; F2E9
    BNE LF310                   ; F2EB
LF2ED:
    LDA EVTDispY,X              ; F2ED
    STA SpawnY                  ; F2F0
    LDA EVTDispX,X              ; F2F3
    STA SpawnX                  ; F2F6
    LDA ObjFlags,X              ; F2F9
    STA SpawnFlags              ; F2FC
    LDA ObjSpriteAttr,X         ; F2FF
    STA SpawnSpriteAttr         ; F302
    LDA ObjFrameBank,X          ; F305
    STA Addr8000Bank            ; F308
    JSR MapRom8000              ; F30A
    JSR DrawObject              ; F30D
LF310:
    LDX CurObjSlot              ; F310
    INX                         ; F312
    STX CurObjSlot              ; F313
    CPX #$10                    ; F315
    BNE LF2B6                   ; F317
    LDA NMIFlag                 ; F319
    AND #$DF                    ; F31B
    STA NMIFlag                 ; F31D
    RTS                         ; F31F
DrawObject:
    LDA ObjFrame,X              ; F320
    ASL A                       ; F323
    TAY                         ; F324
    LDA B184_8001,Y             ; F325
    STA $04                     ; F328
    LDA B184_8001+1,Y           ; F32A
    STA $05                     ; F32D
    BCC LF33B                   ; F32F
    LDA B184_8101,Y             ; F331
    STA $04                     ; F334
    LDA B184_8102,Y             ; F336
    STA $05                     ; F339
LF33B:
    LDA ObjHitClass,X           ; F33B
    AND #$80                    ; F33E
    BEQ LF353                   ; F340
    JSR SetObjectChrBanks       ; F342
    JSR SetObjectPalettes       ; F345
    JSR SetObjectHitbox         ; F348
    LDA ObjHitClass,X           ; F34B
    AND #$7F                    ; F34E
    STA ObjHitClass,X           ; F350
LF353:
    JSR DrawObjectSprites       ; F353
    RTS                         ; F356
SetObjectHitbox:
    LDY #$0A                    ; F357
    LDA ($04),Y                 ; F359
    STA ObjHitTop,X             ; F35B
    INY                         ; F35E
    LDA ($04),Y                 ; F35F
    STA ObjHitLeft,X            ; F361
    INY                         ; F364
    LDA ($04),Y                 ; F365
    STA ObjHitBottom,X          ; F367
    INY                         ; F36A
    LDA ($04),Y                 ; F36B
    STA ObjHitRight,X           ; F36D
    INY                         ; F370
    LDA ($04),Y                 ; F371
    STA ObjHitTop2,X            ; F373
    INY                         ; F376
    LDA ($04),Y                 ; F377
    STA ObjHitLeft2,X           ; F379
    INY                         ; F37C
    LDA ($04),Y                 ; F37D
    STA ObjHitBottom2,X         ; F37F
    INY                         ; F382
    LDA ($04),Y                 ; F383
    STA ObjHitRight2,X          ; F385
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
    LDA SpawnSpriteAttr         ; F3D1
    AND #$07                    ; F3D4
    STA $01                     ; F3D6
    LDA SpawnSpriteAttr         ; F3D8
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
    LDX CurObjSlot              ; F4AA
    RTS                         ; F4AC
DrawObjectSprites:
    LDY #$13                    ; F4AD
    LDA ($04),Y                 ; F4AF
    STA $06                     ; F4B1
    INY                         ; F4B3
LF4B4:
    LDX OAMRotate               ; F4B4
    LDA ($04),Y                 ; F4B6
    CLC                         ; F4B8
    ADC SpawnY                  ; F4B9
    STA OAMBuffer,X             ; F4BC
    INY                         ; F4BF
    LDA ($04),Y                 ; F4C0
    CLC                         ; F4C2
    ADC SpawnX                  ; F4C3
    STA OAMSprites+3,X          ; F4C6
    INY                         ; F4C9
    LDA SpawnSpriteAttr         ; F4CA
    AND #$F0                    ; F4CD
    CLC                         ; F4CF
    ADC ($04),Y                 ; F4D0
    STA OAMSprites+1,X          ; F4D2
    INY                         ; F4D5
    LDA SpawnFlags              ; F4D6
    AND #$21                    ; F4D9
    EOR ($04),Y                 ; F4DB
    STA OAMSprites+2,X          ; F4DD
    INY                         ; F4E0
    LDA SpawnX                  ; F4E1
    SEC                         ; F4E4
    SBC OAMSprites+3,X          ; F4E5
    BCS LF4EC                   ; F4E8
    EOR #$FF                    ; F4EA
LF4EC:
    CMP #$80                    ; F4EC
    BCC LF4F5                   ; F4EE
    LDA #$F4                    ; F4F0
    STA OAMBuffer,X             ; F4F2
LF4F5:
    LDA OAMRotate               ; F4F5
    CLC                         ; F4F7
    ADC #$C4                    ; F4F8
    STA OAMRotate               ; F4FA
    DEC $06                     ; F4FC
    BNE LF4B4                   ; F4FE
    RTS                         ; F500
ClrACTFun:
    LDA #$F8                    ; F501
    STA OAMBuffer               ; F503
    STA OAMSprites+4            ; F506
    STA OAMSprites+8            ; F509
    STA OAMSprites+12           ; F50C
    STA OAMSprites+16           ; F50F
    STA OAMSprites+20           ; F512
    STA OAMSprites+24           ; F515
    STA OAMSprites+28           ; F518
    STA OAMSprites+32           ; F51B
    STA OAMSprites+36           ; F51E
    STA OAMSprites+40           ; F521
    STA OAMSprites+44           ; F524
    STA OAMSprites+48           ; F527
    STA OAMSprites+52           ; F52A
    STA OAMSprites+56           ; F52D
    STA OAMSprites+60           ; F530
    STA OAMSprites+64           ; F533
    STA OAMSprites+68           ; F536
    STA OAMSprites+72           ; F539
    STA OAMSprites+76           ; F53C
    STA OAMSprites+80           ; F53F
    STA OAMSprites+84           ; F542
    STA OAMSprites+88           ; F545
    STA OAMSprites+92           ; F548
    STA OAMSprites+96           ; F54B
    STA OAMSprites+100          ; F54E
    STA OAMSprites+104          ; F551
    STA OAMSprites+108          ; F554
    STA OAMSprites+112          ; F557
    STA OAMSprites+116          ; F55A
    STA OAMSprites+120          ; F55D
    STA OAMSprites+124          ; F560
    STA OAMSprites+128          ; F563
    STA OAMSprites+132          ; F566
    STA OAMSprites+136          ; F569
    STA OAMSprites+140          ; F56C
    STA OAMSprites+144          ; F56F
    STA OAMSprites+148          ; F572
    STA OAMSprites+152          ; F575
    STA OAMSprites+156          ; F578
    STA OAMSprites+160          ; F57B
    STA OAMSprites+164          ; F57E
    STA OAMSprites+168          ; F581
    STA OAMSprites+172          ; F584
    STA OAMSprites+176          ; F587
    STA OAMSprites+180          ; F58A
    STA OAMSprites+184          ; F58D
    STA OAMSprites+188          ; F590
    STA OAMSprites+192          ; F593
    STA OAMSprites+196          ; F596
    STA OAMSprites+200          ; F599
    STA OAMSprites+204          ; F59C
    STA OAMSprites+208          ; F59F
    STA OAMSprites+212          ; F5A2
    STA OAMSprites+216          ; F5A5
    STA OAMSprites+220          ; F5A8
    STA OAMSprites+224          ; F5AB
    STA OAMSprites+228          ; F5AE
    STA OAMSprites+232          ; F5B1
    STA OAMSprites+236          ; F5B4
    STA OAMSprites+240          ; F5B7
    STA OAMSprites+244          ; F5BA
    STA OAMSprites+248          ; F5BD
    STA OAMSprites+252          ; F5C0
    LDA OAMRotate               ; F5C3
    CLC                         ; F5C5
    ADC #$4C                    ; F5C6
    STA OAMRotate               ; F5C8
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
; data region $30F5E7-$30F613 (unused): five routines that nothing calls: $F5E7 (JSR $F5F4, $F5FC, $F604, $F60C, RTS) and those four, each JSR CopyPaletteBlock with Y = $00/$10/$20/$30 and X = 0/4/8/$C (copy four 16-byte palettes from ($04)); no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $20,$F4,$F5,$20,$FC,$F5,$20,$04,$F6,$20,$0C,$F6,$60,$A0,$00,$A2
    .byte $00,$20,$14,$F6,$60,$A0,$10,$A2,$04,$20,$14,$F6,$60,$A0,$20,$A2
    .byte $08,$20,$14,$F6,$60,$A0,$30,$A2,$0C,$20,$14,$F6,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F614
    STA PaletteBytes+16,X       ; F616
    INY                         ; F619
    LDA ($04),Y                 ; F61A
    STA PaletteBytes+17,X       ; F61C
    INY                         ; F61F
    LDA ($04),Y                 ; F620
    STA PaletteBytes+18,X       ; F622
    INY                         ; F625
    LDA ($04),Y                 ; F626
    STA PaletteBytes+19,X       ; F628
    INY                         ; F62B
    LDA ($04),Y                 ; F62C
    STA PaletteBytes+48,X       ; F62E
    INY                         ; F631
    LDA ($04),Y                 ; F632
    STA PaletteBytes+49,X       ; F634
    INY                         ; F637
    LDA ($04),Y                 ; F638
    STA PaletteBytes+50,X       ; F63A
    INY                         ; F63D
    LDA ($04),Y                 ; F63E
    STA PaletteBytes+51,X       ; F640
    INY                         ; F643
    LDA ($04),Y                 ; F644
    STA PaletteBytes+80,X       ; F646
    INY                         ; F649
    LDA ($04),Y                 ; F64A
    STA PaletteBytes+81,X       ; F64C
    INY                         ; F64F
    LDA ($04),Y                 ; F650
    STA PaletteBytes+82,X       ; F652
    INY                         ; F655
    LDA ($04),Y                 ; F656
    STA PaletteBytes+83,X       ; F658
    INY                         ; F65B
    LDA ($04),Y                 ; F65C
    STA PaletteBytes+112,X      ; F65E
    INY                         ; F661
    LDA ($04),Y                 ; F662
    STA PaletteBytes+113,X      ; F664
    INY                         ; F667
    LDA ($04),Y                 ; F668
    STA PaletteBytes+114,X      ; F66A
    INY                         ; F66D
    LDA ($04),Y                 ; F66E
    STA PaletteBytes+115,X      ; F670
    LDA PaletteBuffer,X         ; F673
    STA PaletteBytes+16,X       ; F676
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
    STA MapEdgeCheck,X          ; F6E2
    STA $0600,X                 ; F6E5
    STA $0700,X                 ; F6E8
    INX                         ; F6EB
    BNE LF6D7                   ; F6EC
    LDA MenuArg2018             ; F6EE
    STA Reg2018_Shadow          ; F6F1
    LDA MenuArgChrBase          ; F6F3
    STA LaunchChrBase           ; F6F6
    LDA MenuArgSubGame          ; F6F8
    STA LaunchSubGame           ; F6FB
    LDA #$00                    ; F6FD
    STA SND_CHN                 ; F6FF
    LDA #<NMIAPPFun             ; F702
    STA NMIFunPtr               ; F704
    LDA #>NMIAPPFun             ; F706
    STA NMIFunPtrHi             ; F708
    LDA #<LF8B9                 ; F70A
    STA IRQFunPtr               ; F70C
    LDA #>LF8B9                 ; F70E
    STA IRQFunPtrHi             ; F710
    LDA #$00                    ; F712
    STA IRQEnable               ; F714
    LDA #$FF                    ; F716
    STA PortC000Val             ; F718
    LDA #$80                    ; F71A
    STA PPUCTRL                 ; F71C
    LDA #$1E                    ; F71F
    STA PPUMASK                 ; F721
    LDA #$FE                    ; F724
    STA SndRequest              ; F726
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
; data region $30F82B-$30F82B (unused): RTS after JMP (NMIFunPtr) at $F828: never reached
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F82C
    LDA #$00                    ; F82F
    STA NmiClearedBytes         ; F831
    STA NmiClearedBytes+1       ; F833
    STA NmiClearedBytes+2       ; F835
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
    LDA FrameCounterMid         ; F855
    ADC #$00                    ; F857
    STA FrameCounterMid         ; F859
    LDA FrameCounterHi          ; F85B
    ADC #$00                    ; F85D
    STA FrameCounterHi          ; F85F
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
    LDA IrqPpuAddrHi            ; F8C3
    STA PPUADDR                 ; F8C5
    LDA IrqPpuAddrLo            ; F8C8
    STA PPUADDR                 ; F8CA
    LDA IrqScrollX              ; F8CD
    STA PPUSCROLL               ; F8CF
    LDA IrqScrollY              ; F8D2
    STA PPUSCROLL               ; F8D4
    LDA IrqPPUCTRL              ; F8D7
    STA PPUCTRL                 ; F8D9
    LDA IrqPPUMASK              ; F8DC
    STA PPUMASK                 ; F8DE
    RTS                         ; F8E1
    .incbin "baserom.bin", $30F8E2, $0718   ; 0% drawn as graphics
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $30FFFE-$30FFFF (table): IRQ/BRK vector word, read by the CPU on an IRQ, not by code
    .addr IRQ                   ; FFFE
