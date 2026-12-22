; Bulls-eye -- bank $1AF, file $35E000-$35FFFF, CPU $E000-$FFFF
; code 5328 bytes, CPU data 87, graphics 4, untouched 5356
.segment "BANK_1AF"

; data region $35E000-$35E000 (unused): bank 1AF $E000: bank number byte $0E (twice the bank's place in the module, like $02 at 1A9:$A000, $06 at 1AB:$8000 and $0A at 1AD:$8000), before the zero bytes at $E001; no instruction operand reads $E000 (the $00 $E0 pairs in banks 1A9-1AF are inside the data table at $A511 and graphics)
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
; data region $35E0A1-$35E0C7 (unused): five stack helpers on a byte stack at $0600 with its pointer in $0D ($E0A1 init, $E0A6 push, $E0AF pop, $E0B7 push with Y, $E0C0 pop with Y), byte-identical to Sea Destroyer's $E001-$E027; no JSR/JMP operand, word or immediate pair for them in banks 1A9-1AF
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
; PPU address $3F00, then DMA of page $04 (the palette buffer) through VT_DMACTRL/OAMDMA
    LDA PPUCTRL_Shadow          ; E151
    AND #$7F                    ; E153
    AND #$FB                    ; E155
    STA PPUCTRL                 ; E157
    LDA #$3F                    ; E15A
    STA PPUADDR                 ; E15C
    LDA #$00                    ; E15F
    STA PPUADDR                 ; E161
    LDA #$01                    ; E164
    STA VT_DMACTRL              ; E166
    LDA #$04                    ; E169
    STA OAMDMA                  ; E16B
    RTS                         ; E16E
    LDA PPUCTRL_Shadow          ; E16F
    AND #$7F                    ; E171
    AND #$FB                    ; E173
    STA PPUCTRL                 ; E175
    LDA #$3F                    ; E178
    STA PPUADDR                 ; E17A
    LDA #$01                    ; E17D
    STA PPUADDR                 ; E17F
    LDA #$01                    ; E182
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
; data region $35E21A-$35E229 (unused): three tiny state helpers that nothing calls ($E21A STA StateMinor, $E21D StateMinor = (StateMinor AND #$F0) + $10, $E227 INC StateMinor; RTS each), byte-identical to Sea Destroyer's $E17A-$E189; no JSR/JMP operand, word or immediate pair for them in banks 1A9-1AF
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
; data region $35E58C-$35E613 (unused): place values 10000, 1000, 100, 10, 1 (low bytes $E58C, high bytes $E591), read only by LDA $E58C,Y / LDA $E591,Y at $E570/$E575 in the decimal conversion $E560, which is library code that never runs; then two routines that nothing calls, the same bytes as Target Shoot's $EC8D-$ED0A: $E596 adds $0E/$0F to the word $0514 + 2 * $0502, $E5AD inserts $00/$01 into the sorted 6-word table at $0516 (RTS at $E613); no JSR/JMP operand, word or immediate pair for $E596 or $E5AD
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
; Start toggles $3F (pause message object, sound $12); while paused, reads the pads and draws objects without running them
    LDA PauseState              ; E614
    BEQ LE61D                   ; E616
    CMP #$FF                    ; E618
    BNE LE635                   ; E61A
    RTS                         ; E61C
LE61D:
    LDA PadPressed              ; E61D
    AND #$10                    ; E61F
    BEQ LE657                   ; E621
    LDA #$12                    ; E623
    STA SndRequest              ; E625
    LDA #$01                    ; E628
    STA MessageAnimSet          ; E62A
    JSR SpawnMessageObject      ; E62D
    LDA #$FF                    ; E630
    STA PauseState              ; E632
    RTS                         ; E634
LE635:
    LDA NMIFlag                 ; E635
    ORA #$80                    ; E637
    STA NMIFlag                 ; E639
    JSR ClrACTFun               ; E63B
    JSR BiosKeyFun              ; E63E
    JSR DrawObjects             ; E641
    LDA NMIFlag                 ; E644
    AND #$7F                    ; E646
    STA NMIFlag                 ; E648
    JSR WaitNMI                 ; E64A
    LDA PadPressed              ; E64D
    AND #$10                    ; E64F
    BEQ LE635                   ; E651
    LDA #$00                    ; E653
    STA PauseState              ; E655
LE657:
    RTS                         ; E657
; library code that never runs (static decode, see tools/libcode.py)
    LDA PPUCTRL_Shadow          ; E658
    AND #$7F                    ; E65A
    STA PPUCTRL                 ; E65C
    JSR ClearPaletteBuffer      ; E65F
    JSR WaitVBlankStart         ; E662
    JSR UploadPalette           ; E665
    JSR WaitVBlankEnd           ; E668
    LDA PPUCTRL_Shadow          ; E66B
    STA PPUCTRL                 ; E66D
    RTS                         ; E670
; library code that never runs (static decode, see tools/libcode.py)
    TYA                         ; E671
    PHA                         ; E672
    LDA $0F                     ; E673
    STA HitCenterX              ; E675
    LDA #$00                    ; E677
    STA HitCenterX+1            ; E679
    ASL HitCenterX              ; E67B
    ROL HitCenterX+1            ; E67D
    ASL HitCenterX              ; E67F
    ROL HitCenterX+1            ; E681
    LDA HitCenterX              ; E683
    CLC                         ; E685
    STA HitCenterX              ; E686
    LDA HitCenterX+1            ; E688
    STA HitCenterX+1            ; E68A
    LDY #$00                    ; E68C
    LDA (HitCenterX),Y          ; E68E
    STA $04                     ; E690
    INY                         ; E692
    LDA (HitCenterX),Y          ; E693
    STA $05                     ; E695
    LDA HitHalfWidth            ; E697
    STA $06                     ; E699
    LDA $11                     ; E69B
    STA $07                     ; E69D
    JSR MultiplySigned16x16     ; E69F
    LDA $01                     ; E6A2
    STA ProductDump             ; E6A4
    LDA $02                     ; E6A7
    STA ProductDump             ; E6A9
    CMP #$80                    ; E6AC
    LDA #$00                    ; E6AE
    BCC LE6B4                   ; E6B0
    LDA #$FF                    ; E6B2
LE6B4:
    STA ProductDump             ; E6B4
    LDY #$02                    ; E6B7
    LDA (HitCenterX),Y          ; E6B9
    STA $04                     ; E6BB
    INY                         ; E6BD
    LDA (HitCenterX),Y          ; E6BE
    STA $05                     ; E6C0
    LDA HitHalfWidth            ; E6C2
    STA $06                     ; E6C4
    LDA $11                     ; E6C6
    STA $07                     ; E6C8
    JSR MultiplySigned16x16     ; E6CA
    LDA $01                     ; E6CD
    STA HitHalfWidth            ; E6CF
    LDA $02                     ; E6D1
    STA $11                     ; E6D3
    LDA $11                     ; E6D5
    BPL LE6EA                   ; E6D7
    LDA HitHalfWidth            ; E6D9
    EOR #$FF                    ; E6DB
    CLC                         ; E6DD
    ADC #$01                    ; E6DE
    STA HitHalfWidth            ; E6E0
    LDA $11                     ; E6E2
    EOR #$FF                    ; E6E4
    ADC #$00                    ; E6E6
    STA $11                     ; E6E8
LE6EA:
    LDA $0E                     ; E6EA
    STA HitCenterX              ; E6EC
    LDA #$00                    ; E6EE
    STA HitCenterX+1            ; E6F0
    ASL HitCenterX              ; E6F2
    ROL HitCenterX+1            ; E6F4
    ASL HitCenterX              ; E6F6
    ROL HitCenterX+1            ; E6F8
    LDA HitCenterX              ; E6FA
    CLC                         ; E6FC
    STA HitCenterX              ; E6FD
    LDA HitCenterX+1            ; E6FF
    STA HitCenterX+1            ; E701
    LDY #$00                    ; E703
    LDA (HitCenterX),Y          ; E705
    STA $04                     ; E707
    INY                         ; E709
    LDA (HitCenterX),Y          ; E70A
    STA $05                     ; E70C
    LDA HitHalfWidth            ; E70E
    STA $06                     ; E710
    LDA $11                     ; E712
    STA $07                     ; E714
    JSR MultiplySigned16x16     ; E716
    LDA $01                     ; E719
    STA ObjSpeedYFrac,X         ; E71B
    LDA $02                     ; E71E
    STA ObjSpeedYLo,X           ; E720
    CMP #$80                    ; E723
    LDA #$00                    ; E725
    BCC LE72B                   ; E727
    LDA #$FF                    ; E729
LE72B:
    STA ObjSpeedYHi,X           ; E72B
    LDY #$02                    ; E72E
    LDA (HitCenterX),Y          ; E730
    STA $04                     ; E732
    INY                         ; E734
    LDA (HitCenterX),Y          ; E735
    STA $05                     ; E737
    LDA HitHalfWidth            ; E739
    STA $06                     ; E73B
    LDA $11                     ; E73D
    STA $07                     ; E73F
    JSR MultiplySigned16x16     ; E741
    LDA $01                     ; E744
    STA ObjSpeedXFrac,X         ; E746
    LDA $02                     ; E749
    STA ObjSpeedXLo,X           ; E74B
    CMP #$80                    ; E74E
    LDA #$00                    ; E750
    BCC LE756                   ; E752
    LDA #$FF                    ; E754
LE756:
    STA ObjSpeedXHi,X           ; E756
    PLA                         ; E759
    TAY                         ; E75A
    .byte $60
LE75C:
    RTS                         ; E75C
EVTCVTFun:
    LDA EVTConvert,X            ; E75D
    AND #$80                    ; E760
    BEQ LE75C                   ; E762
    LDA EVTType,X               ; E764
    ASL A                       ; E767
    TAY                         ; E768
    LDA B1A9_A001,Y             ; E769
    STA $02                     ; E76C
    LDA B1A9_A001+1,Y           ; E76E
    STA $03                     ; E771
    BCC LE77F                   ; E773
    LDA B1A9_A101,Y             ; E775
    STA $02                     ; E778
    LDA B1A9_A102,Y             ; E77A
    STA $03                     ; E77D
LE77F:
    LDA ObjAnimSet,X            ; E77F
    AND #$F0                    ; E782
    LSR A                       ; E784
    LSR A                       ; E785
    LSR A                       ; E786
    CLC                         ; E787
    ADC $02                     ; E788
    STA $02                     ; E78A
    LDA $03                     ; E78C
    ADC #$00                    ; E78E
    STA $03                     ; E790
    LDY #$00                    ; E792
    LDA ($02),Y                 ; E794
    STA $04                     ; E796
    INY                         ; E798
    LDA ($02),Y                 ; E799
    STA $05                     ; E79B
    LDA ObjAnimSet,X            ; E79D
    AND #$0F                    ; E7A0
    ASL A                       ; E7A2
    TAY                         ; E7A3
    LDA ($04),Y                 ; E7A4
    STA $02                     ; E7A6
    INY                         ; E7A8
    LDA ($04),Y                 ; E7A9
    STA $03                     ; E7AB
    LDA EVTAction,X             ; E7AD
    ASL A                       ; E7B0
    TAY                         ; E7B1
    BCC LE7BB                   ; E7B2
    LDA $03                     ; E7B4
    CLC                         ; E7B6
    ADC #$01                    ; E7B7
    STA $03                     ; E7B9
LE7BB:
    LDA ($02),Y                 ; E7BB
    STA $04                     ; E7BD
    INY                         ; E7BF
    LDA ($02),Y                 ; E7C0
    STA $05                     ; E7C2
    LDY #$00                    ; E7C4
    LDA ($04),Y                 ; E7C6
    STA ObjHandlerLo,X          ; E7C8
    INY                         ; E7CB
    LDA ($04),Y                 ; E7CC
    STA ObjHandlerHi,X          ; E7CE
    INY                         ; E7D1
    LDA ($04),Y                 ; E7D2
    STA ObjAnimTicks,X          ; E7D4
    INY                         ; E7D7
    LDA ($04),Y                 ; E7D8
    STA ObjAnimFrames,X         ; E7DA
    INY                         ; E7DD
    LDA EVTConvert,X            ; E7DE
    AND #$20                    ; E7E1
    BNE LE7FC                   ; E7E3
    LDA #$00                    ; E7E5
    STA ObjAccelYFrac,X         ; E7E7
    STA ObjAccelYLo,X           ; E7EA
    STA ObjAccelYHi,X           ; E7ED
    STA ObjAccelXFrac,X         ; E7F0
    STA ObjAccelXLo,X           ; E7F3
    STA ObjAccelXHi,X           ; E7F6
    JSR SetObjectSpeed          ; E7F9
LE7FC:
    LDA EVTConvert,X            ; E7FC
    AND #$10                    ; E7FF
    BNE LE80D                   ; E801
    LDA #$00                    ; E803
    STA ObjAnimTick,X           ; E805
    LDA #$00                    ; E808
    STA ObjAnimFrame,X          ; E80A
LE80D:
    LDA $04                     ; E80D
    CLC                         ; E80F
    ADC #$08                    ; E810
    STA ObjAnimListLo,X         ; E812
    LDA $05                     ; E815
    ADC #$00                    ; E817
    STA ObjAnimListHi,X         ; E819
    LDA #$40                    ; E81C
    STA EVTConvert,X            ; E81E
    LDA #$FF                    ; E821
    STA ObjFrame,X              ; E823
    RTS                         ; E826
EVTRunFun:
    LDA ObjHandlerLo,X          ; E827
    STA $04                     ; E82A
    LDA ObjHandlerHi,X          ; E82C
    STA $05                     ; E82F
    JMP ($0004)                 ; E831
; data region $35E834-$35E834 (unused): a lone RTS after EVTRunFun's JMP ($0004): no branch, call or word reaches $E834
    .byte $60
ClearObject:
    LDA #$FF                    ; E835
    STA EVTType,X               ; E837
    LDA #$FF                    ; E83A
    STA ObjClearMark,X          ; E83C
    LDA #$FF                    ; E83F
    STA ObjFrame,X              ; E841
    LDA #$00                    ; E844
    STA ObjHitClass,X           ; E846
    LDA #$00                    ; E849
    STA ObjHitBy,X              ; E84B
    LDA #$00                    ; E84E
    STA EVTSpeed,X              ; E850
    LDA #$00                    ; E853
    STA ObjAnimSet,X            ; E855
    LDA #$00                    ; E858
    STA ObjHitTop,X             ; E85A
    LDA #$00                    ; E85D
    STA ObjHitLeft,X            ; E85F
    LDA #$00                    ; E862
    STA ObjHitBottom,X          ; E864
    LDA #$00                    ; E867
    STA ObjHitRight,X           ; E869
    LDA #$00                    ; E86C
    STA EVTConvert,X            ; E86E
    RTS                         ; E871
EVTActFun:
    LDA ObjAnimListLo,X         ; E872
    STA $04                     ; E875
    LDA ObjAnimListHi,X         ; E877
    STA $05                     ; E87A
    LDA ObjAnimFrame,X          ; E87C
    TAY                         ; E87F
    LDA ($04),Y                 ; E880
    CMP ObjFrame,X              ; E882
    BEQ LE8AE                   ; E885
    LDA ObjSpriteAttr,X         ; E887
    AND #$08                    ; E88A
    BEQ LE895                   ; E88C
    LDA ObjFrame,X              ; E88E
    CMP #$FF                    ; E891
    BNE LE8A9                   ; E893
LE895:
    LDA NMIFlag                 ; E895
    AND #$08                    ; E897
    BNE LE8AE                   ; E899
    LDA NMIFlag                 ; E89B
    ORA #$08                    ; E89D
    STA NMIFlag                 ; E89F
    LDA ObjHitClass,X           ; E8A1
    ORA #$80                    ; E8A4
    STA ObjHitClass,X           ; E8A6
LE8A9:
    LDA ($04),Y                 ; E8A9
    STA ObjFrame,X              ; E8AB
LE8AE:
    LDA EVTConvert,X            ; E8AE
    AND #$10                    ; E8B1
    BNE LE8D5                   ; E8B3
    LDA ObjAnimTick,X           ; E8B5
    CLC                         ; E8B8
    ADC #$01                    ; E8B9
    CMP ObjAnimTicks,X          ; E8BB
    BCC LE8D2                   ; E8BE
    LDA ObjAnimFrame,X          ; E8C0
    CLC                         ; E8C3
    ADC #$01                    ; E8C4
    CMP ObjAnimFrames,X         ; E8C6
    BCC LE8CD                   ; E8C9
    LDA #$00                    ; E8CB
LE8CD:
    STA ObjAnimFrame,X          ; E8CD
    LDA #$00                    ; E8D0
LE8D2:
    STA ObjAnimTick,X           ; E8D2
LE8D5:
    RTS                         ; E8D5
EVTPosiFun:
    LDA EVTConvert,X            ; E8D6
    AND #$20                    ; E8D9
    BNE LE8EC                   ; E8DB
    LDA EVTSpeed,X              ; E8DD
    AND #$7F                    ; E8E0
    AND FrameCounter            ; E8E2
    BNE LE8EC                   ; E8E4
    JSR MoveObjectY             ; E8E6
    JSR MoveObjectX             ; E8E9
LE8EC:
    RTS                         ; E8EC
MoveObjectY:
    LDA ObjFlags,X              ; E8ED
    AND #$10                    ; E8F0
    BNE LE95A                   ; E8F2
    LDA ObjAccelYFrac,X         ; E8F4
    CLC                         ; E8F7
    ADC ObjSpeedYFrac,X         ; E8F8
    STA ObjSpeedYFrac,X         ; E8FB
    LDA ObjSpeedYLo,X           ; E8FE
    ADC ObjAccelYLo,X           ; E901
    STA ObjSpeedYLo,X           ; E904
    LDA ObjSpeedYHi,X           ; E907
    ADC ObjAccelYHi,X           ; E90A
    STA ObjSpeedYHi,X           ; E90D
    LDA ObjYFrac,X              ; E910
    CLC                         ; E913
    ADC ObjSpeedYFrac,X         ; E914
    STA ObjYFrac,X              ; E917
    LDA ObjSpeedYLo,X           ; E91A
    ADC #$00                    ; E91D
    STA ObjStepYLo,X            ; E91F
    LDA ObjSpeedYHi,X           ; E922
    ADC #$00                    ; E925
    STA ObjStepYHi,X            ; E927
    LDA ObjFlags,X              ; E92A
    AND #$04                    ; E92D
    BEQ LE946                   ; E92F
    LDA ObjStepYLo,X            ; E931
    EOR #$FF                    ; E934
    CLC                         ; E936
    ADC #$01                    ; E937
    STA ObjStepYLo,X            ; E939
    LDA ObjStepYHi,X            ; E93C
    EOR #$FF                    ; E93F
    ADC #$00                    ; E941
    STA ObjStepYHi,X            ; E943
LE946:
    LDA EVTYPosiL,X             ; E946
    CLC                         ; E949
    ADC ObjStepYLo,X            ; E94A
    STA EVTYPosiL,X             ; E94D
    LDA ObjYHi,X                ; E950
    ADC ObjStepYHi,X            ; E953
    STA ObjYHi,X                ; E956
    RTS                         ; E959
LE95A:
    LDA ObjYFrac,X              ; E95A
    CLC                         ; E95D
    ADC ObjSpeedYFrac,X         ; E95E
    STA ObjYFrac,X              ; E961
    LDA ObjSpeedYLo,X           ; E964
    ADC #$00                    ; E967
    STA ObjStepYLo,X            ; E969
    STA ObjSpeedYLo,X           ; E96C
    LDA ObjSpeedYHi,X           ; E96F
    ADC #$00                    ; E972
    STA ObjStepYHi,X            ; E974
    STA ObjSpeedYHi,X           ; E977
    LDA ObjFlags,X              ; E97A
    AND #$04                    ; E97D
    BEQ LE996                   ; E97F
    LDA ObjStepYLo,X            ; E981
    EOR #$FF                    ; E984
    CLC                         ; E986
    ADC #$01                    ; E987
    STA ObjStepYLo,X            ; E989
    LDA ObjStepYHi,X            ; E98C
    EOR #$FF                    ; E98F
    ADC #$00                    ; E991
    STA ObjStepYHi,X            ; E993
LE996:
    LDA EVTYPosiL,X             ; E996
    CLC                         ; E999
    ADC ObjStepYLo,X            ; E99A
    STA EVTYPosiL,X             ; E99D
    LDA ObjYHi,X                ; E9A0
    ADC ObjStepYHi,X            ; E9A3
    STA ObjYHi,X                ; E9A6
    RTS                         ; E9A9
MoveObjectX:
    LDA ObjFlags,X              ; E9AA
    AND #$08                    ; E9AD
    BNE LEA17                   ; E9AF
    LDA ObjAccelXFrac,X         ; E9B1
    CLC                         ; E9B4
    ADC ObjSpeedXFrac,X         ; E9B5
    STA ObjSpeedXFrac,X         ; E9B8
    LDA ObjSpeedXLo,X           ; E9BB
    ADC ObjAccelXLo,X           ; E9BE
    STA ObjSpeedXLo,X           ; E9C1
    LDA ObjSpeedXHi,X           ; E9C4
    ADC ObjAccelXHi,X           ; E9C7
    STA ObjSpeedXHi,X           ; E9CA
    LDA ObjXFrac,X              ; E9CD
    CLC                         ; E9D0
    ADC ObjSpeedXFrac,X         ; E9D1
    STA ObjXFrac,X              ; E9D4
    LDA ObjSpeedXLo,X           ; E9D7
    ADC #$00                    ; E9DA
    STA ObjStepXLo,X            ; E9DC
    LDA ObjSpeedXHi,X           ; E9DF
    ADC #$00                    ; E9E2
    STA ObjStepXHi,X            ; E9E4
    LDA ObjFlags,X              ; E9E7
    AND #$02                    ; E9EA
    BEQ LEA03                   ; E9EC
    LDA ObjStepXLo,X            ; E9EE
    EOR #$FF                    ; E9F1
    CLC                         ; E9F3
    ADC #$01                    ; E9F4
    STA ObjStepXLo,X            ; E9F6
    LDA ObjStepXHi,X            ; E9F9
    EOR #$FF                    ; E9FC
    ADC #$00                    ; E9FE
    STA ObjStepXHi,X            ; EA00
LEA03:
    LDA EVTXPosiL,X             ; EA03
    CLC                         ; EA06
    ADC ObjStepXLo,X            ; EA07
    STA EVTXPosiL,X             ; EA0A
    LDA ObjXHi,X                ; EA0D
    ADC ObjStepXHi,X            ; EA10
    STA ObjXHi,X                ; EA13
    RTS                         ; EA16
LEA17:
    LDA ObjXFrac,X              ; EA17
    CLC                         ; EA1A
    ADC ObjSpeedXFrac,X         ; EA1B
    STA ObjXFrac,X              ; EA1E
    LDA ObjSpeedXLo,X           ; EA21
    ADC #$00                    ; EA24
    STA ObjStepXLo,X            ; EA26
    STA ObjSpeedXLo,X           ; EA29
    LDA ObjSpeedXHi,X           ; EA2C
    ADC #$00                    ; EA2F
    STA ObjStepXHi,X            ; EA31
    STA ObjSpeedXHi,X           ; EA34
    LDA ObjFlags,X              ; EA37
    AND #$02                    ; EA3A
    BEQ LEA53                   ; EA3C
    LDA ObjStepXLo,X            ; EA3E
    EOR #$FF                    ; EA41
    CLC                         ; EA43
    ADC #$01                    ; EA44
    STA ObjStepXLo,X            ; EA46
    LDA ObjStepXHi,X            ; EA49
    EOR #$FF                    ; EA4C
    ADC #$00                    ; EA4E
    STA ObjStepXHi,X            ; EA50
LEA53:
    LDA EVTXPosiL,X             ; EA53
    CLC                         ; EA56
    ADC ObjStepXLo,X            ; EA57
    STA EVTXPosiL,X             ; EA5A
    LDA ObjXHi,X                ; EA5D
    ADC ObjStepXHi,X            ; EA60
    STA ObjXHi,X                ; EA63
    RTS                         ; EA66
    LDA #$00                    ; EA67
    STA ObjAccelYFrac,X         ; EA69
    STA ObjAccelYLo,X           ; EA6C
    STA ObjAccelYHi,X           ; EA6F
    RTS                         ; EA72
    LDA #$00                    ; EA73
    STA ObjAccelXFrac,X         ; EA75
    STA ObjAccelXLo,X           ; EA78
    STA ObjAccelXHi,X           ; EA7B
    RTS                         ; EA7E
; data region $35EA7F-$35EA85 (unused): routine at $EA7F (JSR $EA67 twice, RTS) that nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 1A9-1AF (Target Shoot's $F16F)
    .byte $20,$67,$EA,$20,$67,$EA,$60
StopObjectY:
    LDA #$00                    ; EA86
    STA ObjSpeedYFrac,X         ; EA88
    STA ObjSpeedYLo,X           ; EA8B
    STA ObjSpeedYHi,X           ; EA8E
    RTS                         ; EA91
StopObjectX:
    LDA #$00                    ; EA92
    STA ObjSpeedXFrac,X         ; EA94
    STA ObjSpeedXLo,X           ; EA97
    STA ObjSpeedXHi,X           ; EA9A
    RTS                         ; EA9D
; data region $35EA9E-$35EAAF (unused): routine at $EA9E (JSR StopObjectY twice, RTS) that nothing calls, and $EAA5 (ObjYLo - ObjStepYLo, RTS), called only by $EABB; no JSR/JMP operand, word or immediate pair for $EA9E (Target Shoot's $F18E/$F195)
    .byte $20,$86,$EA,$20,$86,$EA,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40
    .byte $08,$60
    LDA EVTXPosiL,X             ; EAB0
    SEC                         ; EAB3
    SBC ObjStepXLo,X            ; EAB4
    STA EVTXPosiL,X             ; EAB7
    RTS                         ; EABA
; data region $35EABB-$35EAC1 (unused): routine at $EABB (JSR $EAA5 / JSR $EAB0 / RTS) that nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 1A9-1AF
    .byte $20,$A5,$EA,$20,$B0,$EA,$60
SetObjectSpeed:
    LDA #$00                    ; EAC2
    STA ObjSpeedYHi,X           ; EAC4
    LDA ($04),Y                 ; EAC7
    STA ObjSpeedYFrac,X         ; EAC9
    INY                         ; EACC
    LDA ($04),Y                 ; EACD
    STA ObjSpeedYLo,X           ; EACF
    BPL LEAD9                   ; EAD2
    LDA #$FF                    ; EAD4
    STA ObjSpeedYHi,X           ; EAD6
LEAD9:
    INY                         ; EAD9
    LDA #$00                    ; EADA
    STA ObjSpeedXHi,X           ; EADC
    LDA ($04),Y                 ; EADF
    STA ObjSpeedXFrac,X         ; EAE1
    INY                         ; EAE4
    LDA ($04),Y                 ; EAE5
    STA ObjSpeedXLo,X           ; EAE7
    BPL LEAF1                   ; EAEA
    LDA #$FF                    ; EAEC
    STA ObjSpeedXHi,X           ; EAEE
LEAF1:
    INY                         ; EAF1
    RTS                         ; EAF2
ClearAllObjects:
    LDX #$00                    ; EAF3
LEAF5:
    JSR ClearObject             ; EAF5
    INX                         ; EAF8
    CPX #$10                    ; EAF9
    BNE LEAF5                   ; EAFB
    JSR ClrACTFun               ; EAFD
    LDX #$00                    ; EB00
LEB02:
    LDA #$FF                    ; EB02
    STA OAMSprites+1,X          ; EB04
    TXA                         ; EB07
    CLC                         ; EB08
    ADC #$04                    ; EB09
    TAX                         ; EB0B
    BNE LEB02                   ; EB0C
    RTS                         ; EB0E
; data region $35EB0F-$35EB0F (unused): bank 1AF $EB0F: the opcode of STA $04 that begins the routine at $EB0F (A * 4 into $04/$05, SetObjectSpeed), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1A8-1AF gives $EB0F. Its only read flag is the dummy read after the RTS at $EB0E
    .byte $85
; data region $35EB10-$35EB2B (unused): rest of the routine at $EB0F (A * 4 into $04/$05, LDY #0, JSR SetObjectSpeed, RTS) that nothing calls; the same as Target Shoot's $F1FF; no JSR/JMP operand, word or immediate pair for $EB0F in banks 1A9-1AF
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$C2,$EA,$60
SpawnObjectSlot0:
    LDA #$00                    ; EB2C
    STA $06                     ; EB2E
    LDA #$01                    ; EB30
    STA $07                     ; EB32
    JSR SpawnObject             ; EB34
    RTS                         ; EB37
SpawnObjectSlots1to11:
    LDA #$01                    ; EB38
    STA $06                     ; EB3A
    LDA #$0C                    ; EB3C
    STA $07                     ; EB3E
    JSR SpawnObject             ; EB40
    RTS                         ; EB43
SpawnObjectSlot12:
    LDA #$0C                    ; EB44
    STA $06                     ; EB46
    LDA #$0D                    ; EB48
    STA $07                     ; EB4A
    JSR SpawnObject             ; EB4C
    RTS                         ; EB4F
; data region $35EB50-$35EB67 (unused): two spawn wrappers that nothing calls, next to the live SpawnObject wrappers: $EB50 (slot 13: $06 = $0D, $07 = $0E, JSR SpawnObject) and $EB5C (slot 14); no JSR/JMP operand, word or immediate pair for them in banks 1A9-1AF
    .byte $A9,$0D,$85,$06,$A9,$0E,$85,$07,$20,$74,$EB,$60,$A9,$0E,$85,$06
    .byte $A9,$0F,$85,$07,$20,$74,$EB,$60
SpawnObjectSlot15:
; data region $35EB68-$35EB73 (code): code reachable from executed code but not decoded: JSR at $DA0E, reached by BNE fall-through at $D8EA
    LDA #$0F                    ; EB68
    STA $06                     ; EB6A
    LDA #$10                    ; EB6C
    STA $07                     ; EB6E
    JSR SpawnObject             ; EB70
    RTS                         ; EB73
SpawnObject:
    STX CurObjSlot              ; EB74
    LDX $06                     ; EB76
LEB78:
    LDA EVTType,X               ; EB78
    CMP #$FF                    ; EB7B
    BNE LEB86                   ; EB7D
    JSR InitObject              ; EB7F
    LDX CurObjSlot              ; EB82
    SEC                         ; EB84
    RTS                         ; EB85
LEB86:
    INX                         ; EB86
    CPX $07                     ; EB87
    BNE LEB78                   ; EB89
    LDX CurObjSlot              ; EB8B
    CLC                         ; EB8D
    RTS                         ; EB8E
InitObject:
    LDY #$00                    ; EB8F
    LDA ($04),Y                 ; EB91
    STA EVTType,X               ; EB93
    INY                         ; EB96
    LDA ($04),Y                 ; EB97
    STA EVTAction,X             ; EB99
    INY                         ; EB9C
    LDA ($04),Y                 ; EB9D
    STA ObjAnimSet,X            ; EB9F
    INY                         ; EBA2
    LDA ($04),Y                 ; EBA3
    STA EVTAngle,X              ; EBA5
    INY                         ; EBA8
    LDA ($04),Y                 ; EBA9
    STA EVTYPosiL,X             ; EBAB
    INY                         ; EBAE
    LDA ($04),Y                 ; EBAF
    STA ObjYHi,X                ; EBB1
    INY                         ; EBB4
    LDA ($04),Y                 ; EBB5
    STA EVTXPosiL,X             ; EBB7
    INY                         ; EBBA
    LDA ($04),Y                 ; EBBB
    STA ObjXHi,X                ; EBBD
    INY                         ; EBC0
    LDA ($04),Y                 ; EBC1
    STA ObjHitClass,X           ; EBC3
    INY                         ; EBC6
    LDA ($04),Y                 ; EBC7
    STA ObjFlags,X              ; EBC9
    INY                         ; EBCC
    LDA ($04),Y                 ; EBCD
    STA ObjHealth,X             ; EBCF
    INY                         ; EBD2
    LDA ($04),Y                 ; EBD3
    STA ObjDamage,X             ; EBD5
    INY                         ; EBD8
    LDA ($04),Y                 ; EBD9
    STA EVTPROBank,X            ; EBDB
    INY                         ; EBDE
    LDA ($04),Y                 ; EBDF
    STA ObjFrameBank,X          ; EBE1
    INY                         ; EBE4
    LDA ($04),Y                 ; EBE5
    AND #$F0                    ; EBE7
    ASL A                       ; EBE9
    STA ObjSpriteAttr,X         ; EBEA
    LDA ($04),Y                 ; EBED
    AND #$08                    ; EBEF
    ORA ObjSpriteAttr,X         ; EBF1
    ORA #$01                    ; EBF4
    STA ObjSpriteAttr,X         ; EBF6
    INY                         ; EBF9
    LDA ($04),Y                 ; EBFA
    STA ObjInitByte15,X         ; EBFC
    LDA CurObjSlot              ; EBFF
    STA EVTParent,X             ; EC01
    LDA #$80                    ; EC04
    STA EVTConvert,X            ; EC06
    RTS                         ; EC09
CheckAnimLastTick:
; Z set when object X is on the last frame ($08F0+1 = $0900) and the last tick of it ($08D0+1 = $08E0)
    LDA ObjAnimFrame,X          ; EC0A
    CLC                         ; EC0D
    ADC #$01                    ; EC0E
    CMP ObjAnimFrames,X         ; EC10
    BNE LEC1E                   ; EC13
    LDA ObjAnimTick,X           ; EC15
    CLC                         ; EC18
    ADC #$01                    ; EC19
    CMP ObjAnimTicks,X          ; EC1B
LEC1E:
    RTS                         ; EC1E
; data region $35EC1F-$35EC1F (unused): bank 1AF $EC1F: the opcode of LDA $0910,X that begins the routine at $EC1F (OR of the six speed bytes of object X), the first routine of the never-run library block that the next line identifies; no operand, word or immediate pair in banks 1A8-1AF gives $EC1F. Its only read flag is the dummy read after the RTS at $EC1E
    .byte $BD
; data region $35EC20-$35EC31 (unused): rest of $EC1F (ORs the object's six speed bytes $0910-$0960; RTS), the first routine of the never-run library block $EC1F-$F2B5 (map probe and map collision routines, Target Shoot's $F30F-$F9A5 at +$6F0); nothing outside the block calls into it except EmptyRoutine $EC32 (no JSR/JMP operand or word for its routine starts elsewhere in banks 1A9-1AF; the words at $3524ED and $356DD9 are table and sound data)
    .byte $10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D,$60
    .byte $09,$60
EmptyRoutine:
; a lone RTS; called just before the SpawnObject wrappers of the map records
    RTS                         ; EC32
; data region $35EC33-$35EC47 (unused): bank 1AF $EC33-$EC47: a routine of the never-run library block $EC1F-$F2B5 (see the line for $EC20): LDA $0840,X / STA $12 / LDA $0850,X / STA $13 / LDA $0870,X / STA $14 / LDA $0880,X / STA $15 / RTS (the position of object X to the probe point $12-$15); it decodes as code from the byte after the RTS of EmptyRoutine at $EC32 to its own RTS at $EC47, the same routine as Egg Catcher's $EC29; no operand, word or immediate pair in banks 1A8-1AF gives $EC33
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD
    .byte $80,$08,$85,$15,$60
    STA $0F                     ; EC48
    AND #$80                    ; EC4A
    BEQ LEC50                   ; EC4C
    LDA #$FF                    ; EC4E
LEC50:
    STA $0E                     ; EC50
    LDA ObjFlags,X              ; EC52
    AND #$80                    ; EC55
    CMP #$80                    ; EC57
    LDA ObjHitBottom,X          ; EC59
    BCC LEC61                   ; EC5C
    LDA ObjHitTop,X             ; EC5E
LEC61:
    CLC                         ; EC61
    ADC EVTYPosiL,X             ; EC62
    STA HitCenterY              ; EC65
    LDA ObjYHi,X                ; EC67
    ADC #$00                    ; EC6A
    STA HitCenterY+1            ; EC6C
    LDA HitCenterY              ; EC6E
    CLC                         ; EC70
    ADC $0F                     ; EC71
    STA HitCenterY              ; EC73
    LDA HitCenterY+1            ; EC75
    ADC $0E                     ; EC77
    STA HitCenterY+1            ; EC79
    LDA EVTXPosiL,X             ; EC7B
    STA HitCenterX              ; EC7E
    LDA ObjXHi,X                ; EC80
    STA HitCenterX+1            ; EC83
    RTS                         ; EC85
    LDA ObjFlags,X              ; EC86
    AND #$80                    ; EC89
    CMP #$80                    ; EC8B
    LDA ObjHitTop,X             ; EC8D
    BCC LEC95                   ; EC90
    LDA ObjHitBottom,X          ; EC92
LEC95:
    STA $0F                     ; EC95
    LDA EVTYPosiL,X             ; EC97
    SEC                         ; EC9A
    SBC $0F                     ; EC9B
    STA HitCenterY              ; EC9D
    LDA ObjYHi,X                ; EC9F
    SBC #$00                    ; ECA2
    STA HitCenterY+1            ; ECA4
    LDA EVTXPosiL,X             ; ECA6
    STA HitCenterX              ; ECA9
    LDA ObjXHi,X                ; ECAB
    STA HitCenterX+1            ; ECAE
    RTS                         ; ECB0
; data region $35ECB1-$35ECB8 (unused): start of $ECB1 in the never-run block $EC1F-$F2B5 (ObjYLo/Hi into $12/$13, ObjXLo plus ObjHitRight or ObjHitLeft by ObjFlags bit 6 into $14/$15); the rest is identified as a copy
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; ECD7
; data region $35ECD8-$35ECDF (unused): start of $ECD8 in the never-run block $EC1F-$F2B5 (the same with ObjXLo minus the other hitbox side); the rest is identified as a copy
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA ObjFlags,X              ; ED03
    AND #$80                    ; ED06
    CMP #$80                    ; ED08
    LDA ObjHitBottom,X          ; ED0A
    BCC LED12                   ; ED0D
    LDA ObjHitTop,X             ; ED0F
LED12:
    CLC                         ; ED12
    ADC EVTYPosiL,X             ; ED13
    STA HitCenterY              ; ED16
    LDA ObjYHi,X                ; ED18
    ADC #$00                    ; ED1B
    STA HitCenterY+1            ; ED1D
    LDA ObjFlags,X              ; ED1F
    AND #$40                    ; ED22
    CMP #$40                    ; ED24
    LDA ObjHitRight,X           ; ED26
    BCC LED2E                   ; ED29
    LDA ObjHitLeft,X            ; ED2B
LED2E:
    CLC                         ; ED2E
    ADC EVTXPosiL,X             ; ED2F
    STA HitCenterX              ; ED32
    LDA ObjXHi,X                ; ED34
    ADC #$00                    ; ED37
    STA HitCenterX+1            ; ED39
    RTS                         ; ED3B
    LDA ObjFlags,X              ; ED3C
    AND #$80                    ; ED3F
    CMP #$80                    ; ED41
    LDA ObjHitBottom,X          ; ED43
    BCC LED4B                   ; ED46
    LDA ObjHitTop,X             ; ED48
LED4B:
    CLC                         ; ED4B
    ADC EVTYPosiL,X             ; ED4C
    STA HitCenterY              ; ED4F
    LDA ObjYHi,X                ; ED51
    ADC #$00                    ; ED54
    STA HitCenterY+1            ; ED56
    LDA ObjFlags,X              ; ED58
    AND #$40                    ; ED5B
    CMP #$40                    ; ED5D
    LDA ObjHitLeft,X            ; ED5F
    BCC LED67                   ; ED62
    LDA ObjHitRight,X           ; ED64
LED67:
    STA $0F                     ; ED67
    LDA EVTXPosiL,X             ; ED69
    SEC                         ; ED6C
    SBC $0F                     ; ED6D
    STA HitCenterX              ; ED6F
    LDA ObjXHi,X                ; ED71
    SBC #$00                    ; ED74
    STA HitCenterX+1            ; ED76
    RTS                         ; ED78
    LDA ObjFlags,X              ; ED79
    AND #$80                    ; ED7C
    CMP #$80                    ; ED7E
    LDA ObjHitTop,X             ; ED80
    BCC LED88                   ; ED83
    LDA ObjHitBottom,X          ; ED85
LED88:
    STA $0F                     ; ED88
    LDA EVTYPosiL,X             ; ED8A
    SEC                         ; ED8D
    SBC $0F                     ; ED8E
    STA HitCenterY              ; ED90
    LDA ObjYHi,X                ; ED92
    SBC #$00                    ; ED95
    STA HitCenterY+1            ; ED97
    LDA ObjFlags,X              ; ED99
    AND #$40                    ; ED9C
    CMP #$40                    ; ED9E
    LDA ObjHitRight,X           ; EDA0
    BCC LEDA8                   ; EDA3
    LDA ObjHitLeft,X            ; EDA5
LEDA8:
    CLC                         ; EDA8
    ADC EVTXPosiL,X             ; EDA9
    STA HitCenterX              ; EDAC
    LDA ObjXHi,X                ; EDAE
    ADC #$00                    ; EDB1
    STA HitCenterX+1            ; EDB3
    RTS                         ; EDB5
    LDA ObjFlags,X              ; EDB6
    AND #$80                    ; EDB9
    CMP #$80                    ; EDBB
    LDA ObjHitTop,X             ; EDBD
    BCC LEDC5                   ; EDC0
    LDA ObjHitBottom,X          ; EDC2
LEDC5:
    STA $0F                     ; EDC5
    LDA EVTYPosiL,X             ; EDC7
    SEC                         ; EDCA
    SBC $0F                     ; EDCB
    STA HitCenterY              ; EDCD
    LDA ObjYHi,X                ; EDCF
    SBC #$00                    ; EDD2
    STA HitCenterY+1            ; EDD4
    LDA ObjFlags,X              ; EDD6
    AND #$40                    ; EDD9
    CMP #$40                    ; EDDB
    LDA ObjHitLeft,X            ; EDDD
    BCC LEDE5                   ; EDE0
    LDA ObjHitRight,X           ; EDE2
LEDE5:
    STA $0F                     ; EDE5
    LDA EVTXPosiL,X             ; EDE7
    SEC                         ; EDEA
    SBC $0F                     ; EDEB
    STA HitCenterX              ; EDED
    LDA ObjXHi,X                ; EDEF
    SBC #$00                    ; EDF2
    STA HitCenterX+1            ; EDF4
    RTS                         ; EDF6
; data region $35EDF7-$35EE02 (unused): routine $EDF7 in the never-run block $EC1F-$F2B5 ($0E = 0, JSR $EE04, then JSR $EF02 unless carry is set; RTS), called only from inside the block
    .byte $A9,$00,$85,$0E,$20,$04,$EE,$B0,$03,$20,$02,$EF,$60
    LDA ObjClearMark,X          ; EE04
    CMP #$FF                    ; EE07
    BNE LEE0D                   ; EE09
    CLC                         ; EE0B
    RTS                         ; EE0C
LEE0D:
    TAY                         ; EE0D
    LDA ObjHitClass,Y           ; EE0E
    AND #$30                    ; EE11
    BNE LEE17                   ; EE13
    CLC                         ; EE15
    RTS                         ; EE16
LEE17:
    LDA ObjFlags,Y              ; EE17
    AND #$80                    ; EE1A
    CMP #$80                    ; EE1C
    LDA ObjHitBottom2,Y         ; EE1E
    BCC LEE26                   ; EE21
    LDA ObjHitTop2,Y            ; EE23
LEE26:
    CLC                         ; EE26
    ADC EVTYPosiL,Y             ; EE27
    CLC                         ; EE2A
    SBC HitCenterY+1            ; EE2B
    BCS LEE31                   ; EE2D
    CLC                         ; EE2F
    RTS                         ; EE30
LEE31:
    LDA ObjFlags,Y              ; EE31
    AND #$80                    ; EE34
    CMP #$80                    ; EE36
    LDA ObjHitTop2,Y            ; EE38
    BCC LEE40                   ; EE3B
    LDA ObjHitBottom2,Y         ; EE3D
LEE40:
    EOR #$FF                    ; EE40
    CLC                         ; EE42
    ADC #$01                    ; EE43
    CLC                         ; EE45
    ADC EVTYPosiL,Y             ; EE46
    SEC                         ; EE49
    SBC HitCenterY+1            ; EE4A
    BCC LEE50                   ; EE4C
    CLC                         ; EE4E
    RTS                         ; EE4F
LEE50:
    EOR #$FF                    ; EE50
    CLC                         ; EE52
    ADC #$01                    ; EE53
    LSR A                       ; EE55
    LSR A                       ; EE56
    LSR A                       ; EE57
    STA $07                     ; EE58
    LDA ObjFlags,Y              ; EE5A
    AND #$40                    ; EE5D
    CMP #$40                    ; EE5F
    LDA ObjHitRight2,Y          ; EE61
    BCC LEE69                   ; EE64
    LDA ObjHitLeft2,Y           ; EE66
LEE69:
    CLC                         ; EE69
    ADC EVTXPosiL,Y             ; EE6A
    CLC                         ; EE6D
    SBC HitCenterY              ; EE6E
    BCS LEE74                   ; EE70
    CLC                         ; EE72
    RTS                         ; EE73
LEE74:
    LDA ObjFlags,Y              ; EE74
    AND #$40                    ; EE77
    CMP #$40                    ; EE79
    LDA ObjHitLeft2,Y           ; EE7B
    BCC LEE83                   ; EE7E
    LDA ObjHitBottom2,Y         ; EE80
LEE83:
    EOR #$FF                    ; EE83
    CLC                         ; EE85
    ADC #$01                    ; EE86
    CLC                         ; EE88
    ADC EVTXPosiL,Y             ; EE89
    SEC                         ; EE8C
    SBC HitCenterY              ; EE8D
    BCC LEE93                   ; EE8F
    CLC                         ; EE91
    RTS                         ; EE92
LEE93:
    EOR #$FF                    ; EE93
    CLC                         ; EE95
    ADC #$01                    ; EE96
    LSR A                       ; EE98
    LSR A                       ; EE99
    LSR A                       ; EE9A
    STA $06                     ; EE9B
    LDA ObjHitTop2,Y            ; EE9D
    CLC                         ; EEA0
    ADC ObjHitBottom2,Y         ; EEA1
    LSR A                       ; EEA4
    LSR A                       ; EEA5
    LSR A                       ; EEA6
    STA $0F                     ; EEA7
    LDA ObjFlags,Y              ; EEA9
    AND #$80                    ; EEAC
    BEQ LEEB7                   ; EEAE
    LDA $0F                     ; EEB0
    CLC                         ; EEB2
    SBC $07                     ; EEB3
    STA $07                     ; EEB5
LEEB7:
    LDA ObjHitLeft2,Y           ; EEB7
    CLC                         ; EEBA
    ADC ObjHitRight2,Y          ; EEBB
    LSR A                       ; EEBE
    LSR A                       ; EEBF
    LSR A                       ; EEC0
    STA $0E                     ; EEC1
    LDA ObjFlags,Y              ; EEC3
    AND #$40                    ; EEC6
    BEQ LEED1                   ; EEC8
    LDA $0E                     ; EECA
    CLC                         ; EECC
    SBC $06                     ; EECD
    STA $06                     ; EECF
LEED1:
    LDA $07                     ; EED1
    BEQ LEEE0                   ; EED3
    LDA $06                     ; EED5
    CLC                         ; EED7
    ADC $0E                     ; EED8
    STA $06                     ; EEDA
    DEC $07                     ; EEDC
    BNE LEED1                   ; EEDE
LEEE0:
    LDA EVTPROBank,Y            ; EEE0
    STA Addr8000Bank            ; EEE3
    JSR MapRom8000              ; EEE5
    LDA ObjDataPtrLo,Y          ; EEE8
    STA $04                     ; EEEB
    LDA ObjDataPtrHi,Y          ; EEED
    STA $05                     ; EEF0
    LDY $06                     ; EEF2
    LDA ($04),Y                 ; EEF4
    STA $0E                     ; EEF6
    LDA EVTPROBank,X            ; EEF8
    STA Addr8000Bank            ; EEFB
    JSR MapRom8000              ; EEFD
    SEC                         ; EF00
    RTS                         ; EF01
; data region $35EF02-$35EF13 (unused): start of $EF02 in the never-run block $EC1F-$F2B5 (maps MapBank $81 at $8000, JSR $E49A, then reads the map pointer table at ($78)), called only from $EE00 in $EDF7
    .byte $A5,$81,$85,$30,$20,$2A,$E2,$A5,$13,$85,$00,$A5,$6F,$85,$01,$20
    .byte $9A,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$78,$85,$04,$C8,$B1,$78
    .byte $85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$0E,$60,$A9,$00,$20
; data region $35EF6C-$35EF89 (unused): the dispatcher $EF69 in the never-run block $EC1F-$F2B5 (LDA #$00, JSR $EC48, JSR $EDF7, $0E AND #$07, JumpTableA $E1E9 with the inline words $EF82, $F061, $F06B, $F06D, $F088) and the start of $EF82; nothing calls $EF69
    .byte $48,$EC,$20,$F7,$ED,$A5,$0E,$29,$07,$20,$E9,$E1,$82,$EF,$61,$F0
    .byte $6B,$F0,$6D,$F0,$88,$F0,$A9,$F8,$20,$48,$EC,$20,$F7,$ED,$A5,$0E
    .byte $29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD
    .byte $50,$08,$69,$FF,$9D,$50,$08,$20
; data region $35EFA4-$35EFAE (unused): end of $EF82 and start of $EFA7 (probe at -8, move ObjYLo by -8 and JSR $F06D/$F088 on a match) in the never-run block $EC1F-$F2B5
    .byte $6D,$F0,$60,$A9,$F8,$20,$48,$EC,$20,$F7,$ED,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69
    .byte $FF,$9D,$50,$08,$20
; data region $35EFC9-$35EFD3 (unused): end of $EFA7 and start of $EFCC (the same with +8) in the never-run block $EC1F-$F2B5
    .byte $88,$F0,$60,$A9,$08,$20,$48,$EC,$20,$F7,$ED,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $35EFEE-$35EFF8 (unused): end of $EFCC and start of $EFF1 (the same pattern) in the never-run block $EC1F-$F2B5
    .byte $61,$F0,$60,$A9,$08,$20,$48,$EC,$20,$F7,$ED,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $35F013-$35F01D (unused): end of $EFF1 and start of $F016 (the same pattern) in the never-run block $EC1F-$F2B5
    .byte $6D,$F0,$60,$A9,$08,$20,$48,$EC,$20,$F7,$ED,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $35F038-$35F05D (unused): end of $F016 and the routines $F03B and $F04D (JSR $ED03 / $ED3C, JSR $EDF7, JSR $F061 on result 1) and the CLC / RTS at $F05F, in the never-run block $EC1F-$F2B5
    .byte $88,$F0,$60,$20,$03,$ED,$20,$F7,$ED,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$61,$F0,$60,$20,$3C,$ED,$20,$F7,$ED,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$61,$F0,$60,$18,$60
    LDA EVTYPosiL,X             ; F061
    AND #$F8                    ; F064
    STA EVTYPosiL,X             ; F066
    SEC                         ; F069
    RTS                         ; F06A
    .byte $18,$60
    LDA EVTXPosiL,X             ; F06D
    AND #$07                    ; F070
    STA HitHalfWidth            ; F072
    LDA EVTYPosiL,X             ; F074
    AND #$F8                    ; F077
    STA $11                     ; F079
    LDA $11                     ; F07B
    CLC                         ; F07D
    ADC #$07                    ; F07E
    SEC                         ; F080
    SBC HitHalfWidth            ; F081
    STA EVTYPosiL,X             ; F083
    SEC                         ; F086
    RTS                         ; F087
    LDA EVTXPosiL,X             ; F088
    AND #$07                    ; F08B
    STA HitHalfWidth            ; F08D
    LDA EVTYPosiL,X             ; F08F
    AND #$F8                    ; F092
    STA $11                     ; F094
    LDA $11                     ; F096
    CLC                         ; F098
    ADC #$00                    ; F099
    CLC                         ; F09B
    ADC HitHalfWidth            ; F09C
    STA EVTYPosiL,X             ; F09E
    SEC                         ; F0A1
    RTS                         ; F0A2
; data region $35F0A3-$35F0D7 (unused): routines $F0A3 and $F0C0 (by the sign of ObjStepXLo: JSR $ED03 or $ED3C, JSR $EDF7, on result 2 JSR $EAB0 / JSR StopObjectX and SEC) and the CLC / RTS at $F0D6, in the never-run block $EC1F-$F2B5 (Target Shoot's $F793)
    .byte $BD,$20,$0B,$C9,$80,$B0,$16,$20,$03,$ED,$20,$F7,$ED,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$B0,$EA,$20,$92,$EA,$38,$60,$20,$3C,$ED
    .byte $20,$F7,$ED,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$B0,$EA,$20,$92
    .byte $EA,$38,$60,$18,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F0D8
    AND #$01                    ; F0DA
    BEQ LF0F1                   ; F0DC
    LDA PadHeld                 ; F0DE
    AND #$FD                    ; F0E0
    ORA #$01                    ; F0E2
    STA PadHeld                 ; F0E4
    LDA EVTConvert,X            ; F0E6
    AND #$FD                    ; F0E9
    ORA #$01                    ; F0EB
    STA EVTConvert,X            ; F0ED
    RTS                         ; F0F0
LF0F1:
    LDA PadHeld                 ; F0F1
    AND #$02                    ; F0F3
    BEQ LF109                   ; F0F5
    LDA PadHeld                 ; F0F7
    AND #$FD                    ; F0F9
    ORA #$01                    ; F0FB
    STA PadHeld                 ; F0FD
    LDA EVTConvert,X            ; F0FF
    AND #$FE                    ; F102
    ORA #$02                    ; F104
    STA EVTConvert,X            ; F106
LF109:
    RTS                         ; F109
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F10A
    AND #$01                    ; F10D
    BEQ LF124                   ; F10F
    LDA EVTConvert,X            ; F111
    AND #$FE                    ; F114
    STA EVTConvert,X            ; F116
    LDA ObjFlags,X              ; F119
    AND #$BF                    ; F11C
    AND #$FD                    ; F11E
    STA ObjFlags,X              ; F120
    RTS                         ; F123
LF124:
    LDA EVTConvert,X            ; F124
    AND #$02                    ; F127
    BEQ LF13D                   ; F129
    LDA EVTConvert,X            ; F12B
    AND #$FD                    ; F12E
    STA EVTConvert,X            ; F130
    LDA ObjFlags,X              ; F133
    ORA #$40                    ; F136
    ORA #$02                    ; F138
    STA ObjFlags,X              ; F13A
LF13D:
    RTS                         ; F13D
; data region $35F13E-$35F18F (unused): routines $F13E (when MapScrollRequest is $80: JSR $F162, then for ObjConvert bit 6 JSR $F190, $F1C6, copies the steps to MapSpeedY/X and JSR $F1FC), $F162 and $F179 (probe left or right by the X step sign, JSR $EAB0 / StopObjectX), in the never-run block $EC1F-$F2B5
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$62,$F1,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$90,$F1,$20,$C6,$F1,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$FC,$F1,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$03,$ED,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$B0,$EA,$20,$92,$EA,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$3C,$ED,$A5,$12,$C9,$08,$B0,$06,$20,$B0,$EA,$20,$92
    .byte $EA,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepYLo,X            ; F190
    CMP #$80                    ; F193
    BCS LF1AA                   ; F195
    LDA MapScrollFlags          ; F197
    AND #$04                    ; F199
    BEQ LF1A4                   ; F19B
    LDA EVTYPosiL,X             ; F19D
    CMP #$78                    ; F1A0
    BCS LF1AA                   ; F1A2
LF1A4:
    LDA #$00                    ; F1A4
    STA ObjStepYLo,X            ; F1A6
    RTS                         ; F1A9
LF1AA:
    LDA ObjStepYLo,X            ; F1AA
    CMP #$80                    ; F1AD
    BCC LF1C5                   ; F1AF
    LDA MapScrollFlags          ; F1B1
    AND #$08                    ; F1B3
    BEQ LF1C0                   ; F1B5
    LDA EVTYPosiL,X             ; F1B7
    CMP #$78                    ; F1BA
    BEQ LF1C5                   ; F1BC
    BCC LF1C5                   ; F1BE
LF1C0:
    LDA #$00                    ; F1C0
    STA ObjStepYLo,X            ; F1C2
LF1C5:
    RTS                         ; F1C5
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F1C6
    CMP #$80                    ; F1C9
    BCS LF1E0                   ; F1CB
    LDA MapScrollFlags          ; F1CD
    AND #$01                    ; F1CF
    BEQ LF1DA                   ; F1D1
    LDA EVTXPosiL,X             ; F1D3
    CMP #$80                    ; F1D6
    BCS LF1E0                   ; F1D8
LF1DA:
    LDA #$00                    ; F1DA
    STA ObjStepXLo,X            ; F1DC
    RTS                         ; F1DF
LF1E0:
    LDA ObjStepXLo,X            ; F1E0
    CMP #$80                    ; F1E3
    BCC LF1FB                   ; F1E5
    LDA MapScrollFlags          ; F1E7
    AND #$02                    ; F1E9
    BEQ LF1F6                   ; F1EB
    LDA EVTXPosiL,X             ; F1ED
    CMP #$80                    ; F1F0
    BEQ LF1FB                   ; F1F2
    BCC LF1FB                   ; F1F4
LF1F6:
    LDA #$00                    ; F1F6
    STA ObjStepXLo,X            ; F1F8
LF1FB:
    RTS                         ; F1FB
; data region $35F1FC-$35F219 (unused): start of $F1FC in the never-run block $EC1F-$F2B5 (by MapScrollFlags $80 bits 2-3 nudges MapSpeedY $7E towards keeping ObjYLo - $7E at $78), called only from $F15E
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F1FC
    AND #$04                    ; F1FE
    BEQ LF215                   ; F200
    LDA EVTYPosiL,X             ; F202
    SEC                         ; F205
    SBC MapSpeedY               ; F206
    CMP #$78                    ; F208
    BEQ LF215                   ; F20A
    BCC LF215                   ; F20C
    LDA MapSpeedY               ; F20E
    CLC                         ; F210
    ADC #$01                    ; F211
    STA MapSpeedY               ; F213
LF215:
    LDA MapScrollFlags          ; F215
    AND #$08                    ; F217
    BEQ LF22C                   ; F219
; data region $35F21B-$35F278 (unused): rest of $F1FC (the same for MapSpeedX $7F with ObjXLo and $80, RTS at $F25C) and the routine $F25D (JSR StopObjectX, then by $36 bit 0 sets the X speed to $00/$01/$00 and JSR $F10A), in the never-run block $EC1F-$F2B5 (Target Shoot's $F90B-$F969 area)
    LDA EVTYPosiL,X             ; F21B
    SEC                         ; F21E
    SBC MapSpeedY               ; F21F
    CMP #$78                    ; F221
    BCS LF22C                   ; F223
    LDA MapSpeedY               ; F225
    SEC                         ; F227
    SBC #$01                    ; F228
    STA MapSpeedY               ; F22A
LF22C:
    LDA MapScrollFlags          ; F22C
    AND #$04                    ; F22E
    BEQ LF245                   ; F230
    LDA EVTXPosiL,X             ; F232
    SEC                         ; F235
    SBC MapSpeedX               ; F236
    CMP #$80                    ; F238
    BEQ LF245                   ; F23A
    BCC LF245                   ; F23C
    LDA MapSpeedX               ; F23E
    CLC                         ; F240
    ADC #$01                    ; F241
    STA MapSpeedX               ; F243
LF245:
    LDA MapScrollFlags          ; F245
    AND #$02                    ; F247
    BEQ LF25C                   ; F249
    LDA EVTXPosiL,X             ; F24B
    SEC                         ; F24E
    SBC MapSpeedX               ; F24F
    CMP #$80                    ; F251
    BCS LF25C                   ; F253
    LDA MapSpeedX               ; F255
    SEC                         ; F257
    SBC #$01                    ; F258
    STA MapSpeedX               ; F25A
LF25C:
    RTS                         ; F25C
    .byte $20,$92,$EA,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9,$01
    .byte $9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$0A,$F1,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjSpeedYLo,X           ; F279
    AND #$80                    ; F27C
    BEQ LF2A9                   ; F27E
    LDA EVTYPosiL,X             ; F280
    SEC                         ; F283
    SBC #$18                    ; F284
    CMP #$08                    ; F286
    BCS LF293                   ; F288
    LDA #$00                    ; F28A
    STA ObjSpeedYLo,X           ; F28C
    STA ObjSpeedYHi,X           ; F28F
    RTS                         ; F292
LF293:
    LDA PadHeld                 ; F293
    AND #$80                    ; F295
    BNE LF2A1                   ; F297
    LDA #$00                    ; F299
    STA ObjSpeedYLo,X           ; F29B
    STA ObjSpeedYHi,X           ; F29E
LF2A1:
    RTS                         ; F2A1
; data region $35F2A2-$35F2A8 (unused): start of $F2A2 (tests $0920 bit 7) in the never-run block $EC1F-$F2B5, its last routine
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF2A9:
    LDA ObjSpeedYLo,X           ; F2A9
    CMP #$07                    ; F2AC
    BCC LF2B5                   ; F2AE
    LDA #$00                    ; F2B0
    STA ObjSpeedYFrac,X         ; F2B2
LF2B5:
    RTS                         ; F2B5
DrawObjects:
    LDA NMIFlag                 ; F2B6
    ORA #$20                    ; F2B8
    STA NMIFlag                 ; F2BA
    LDX #$00                    ; F2BC
    STX CurObjSlot              ; F2BE
LF2C0:
    LDX CurObjSlot              ; F2C0
    LDA EVTConvert,X            ; F2C2
    AND #$C0                    ; F2C5
    BEQ LF31A                   ; F2C7
    LDA ObjFrame,X              ; F2C9
    CMP #$FF                    ; F2CC
    BEQ LF31A                   ; F2CE
    LDA EVTSpeed,X              ; F2D0
    AND #$80                    ; F2D3
    BNE LF2F7                   ; F2D5
    LDA EVTYPosiL,X             ; F2D7
    SEC                         ; F2DA
    SBC CameraY                 ; F2DB
    STA EVTDispY,X              ; F2DD
    LDA ObjYHi,X                ; F2E0
    SBC CameraY+1               ; F2E3
    BNE LF31A                   ; F2E5
    LDA EVTXPosiL,X             ; F2E7
    SEC                         ; F2EA
    SBC CameraX                 ; F2EB
    STA EVTDispX,X              ; F2ED
    LDA ObjXHi,X                ; F2F0
    SBC CameraX+1               ; F2F3
    BNE LF31A                   ; F2F5
LF2F7:
    LDA EVTDispY,X              ; F2F7
    STA SpawnY                  ; F2FA
    LDA EVTDispX,X              ; F2FD
    STA SpawnX                  ; F300
    LDA ObjFlags,X              ; F303
    STA SpawnFlags              ; F306
    LDA ObjSpriteAttr,X         ; F309
    STA SpawnSpriteAttr         ; F30C
    LDA ObjFrameBank,X          ; F30F
    STA Addr8000Bank            ; F312
    JSR MapRom8000              ; F314
    JSR DrawObject              ; F317
LF31A:
    LDX CurObjSlot              ; F31A
    INX                         ; F31C
    STX CurObjSlot              ; F31D
    CPX #$10                    ; F31F
    BNE LF2C0                   ; F321
    LDA NMIFlag                 ; F323
    AND #$DF                    ; F325
    STA NMIFlag                 ; F327
    RTS                         ; F329
DrawObject:
    LDA ObjFrame,X              ; F32A
    ASL A                       ; F32D
    TAY                         ; F32E
    LDA B1AB_8001,Y             ; F32F
    STA $04                     ; F332
    LDA B1AB_8001+1,Y           ; F334
    STA $05                     ; F337
    BCC LF345                   ; F339
    LDA B1AB_8101,Y             ; F33B
    STA $04                     ; F33E
    LDA B1AB_8102,Y             ; F340
    STA $05                     ; F343
LF345:
    LDA ObjHitClass,X           ; F345
    AND #$80                    ; F348
    BEQ LF35D                   ; F34A
    JSR SetObjectChrBanks       ; F34C
    JSR SetObjectPalettes       ; F34F
    JSR SetObjectHitbox         ; F352
    LDA ObjHitClass,X           ; F355
    AND #$7F                    ; F358
    STA ObjHitClass,X           ; F35A
LF35D:
    JSR DrawObjectSprites       ; F35D
    RTS                         ; F360
SetObjectHitbox:
    LDY #$0A                    ; F361
    LDA ($04),Y                 ; F363
    STA ObjHitTop,X             ; F365
    INY                         ; F368
    LDA ($04),Y                 ; F369
    STA ObjHitLeft,X            ; F36B
    INY                         ; F36E
    LDA ($04),Y                 ; F36F
    STA ObjHitBottom,X          ; F371
    INY                         ; F374
    LDA ($04),Y                 ; F375
    STA ObjHitRight,X           ; F377
    INY                         ; F37A
    LDA ($04),Y                 ; F37B
    STA ObjHitTop2,X            ; F37D
    INY                         ; F380
    LDA ($04),Y                 ; F381
    STA ObjHitLeft2,X           ; F383
    INY                         ; F386
    LDA ($04),Y                 ; F387
    STA ObjHitBottom2,X         ; F389
    INY                         ; F38C
    LDA ($04),Y                 ; F38D
    STA ObjHitRight2,X          ; F38F
    RTS                         ; F392
SetObjectChrBanks:
    LDY #$00                    ; F393
    LDA ($04),Y                 ; F395
    STA $00                     ; F397
    INY                         ; F399
    LDA ($04),Y                 ; F39A
    STA $01                     ; F39C
    LSR $01                     ; F39E
    ROR $00                     ; F3A0
    LSR $01                     ; F3A2
    ROR $00                     ; F3A4
    LSR $01                     ; F3A6
    ROR $00                     ; F3A8
    LSR $01                     ; F3AA
    ROR $00                     ; F3AC
    LSR $01                     ; F3AE
    ROR $00                     ; F3B0
    LSR $01                     ; F3B2
    ROR $00                     ; F3B4
    LDA Reg2010_Shadow          ; F3B6
    AND #$08                    ; F3B8
    BEQ LF3C7                   ; F3BA
    LDA LaunchChrBase           ; F3BC
    ASL A                       ; F3BE
    CLC                         ; F3BF
    ADC #$01                    ; F3C0
    CLC                         ; F3C2
    ADC $00                     ; F3C3
    STA $00                     ; F3C5
LF3C7:
    LDA Reg2010_Shadow          ; F3C7
    AND #$08                    ; F3C9
    BNE LF3DB                   ; F3CB
    LDA LaunchChrBase           ; F3CD
    ASL A                       ; F3CF
    CLC                         ; F3D0
    ADC #$01                    ; F3D1
    ASL A                       ; F3D3
    ASL A                       ; F3D4
    ASL A                       ; F3D5
    CLC                         ; F3D6
    ADC $00                     ; F3D7
    STA $00                     ; F3D9
LF3DB:
    LDA SpawnSpriteAttr         ; F3DB
    AND #$07                    ; F3DE
    STA $01                     ; F3E0
    LDA SpawnSpriteAttr         ; F3E2
    AND #$F0                    ; F3E5
    LSR A                       ; F3E7
    LSR A                       ; F3E8
    LSR A                       ; F3E9
    LSR A                       ; F3EA
    LSR A                       ; F3EB
    LSR A                       ; F3EC
    TAY                         ; F3ED
LF3EE:
    LDA $00                     ; F3EE
    STA a:ChrBank1000,Y         ; F3F0
    INY                         ; F3F3
    TYA                         ; F3F4
    AND #$03                    ; F3F5
    TAY                         ; F3F7
    INC $00                     ; F3F8
    DEC $01                     ; F3FA
    BNE LF3EE                   ; F3FC
    RTS                         ; F3FE
SetObjectPalettes:
    LDX #$00                    ; F3FF
    LDY #$02                    ; F401
    STY $03                     ; F403
SetObjectPalettesNext:
    LDY $03                     ; F405
    LDA ($04),Y                 ; F407
    STA $00                     ; F409
    INY                         ; F40B
    LDA ($04),Y                 ; F40C
    STA $01                     ; F40E
    INY                         ; F410
    STY $03                     ; F411
    LDA $00                     ; F413
    ORA $01                     ; F415
    BNE LF41C                   ; F417
    JMP SetObjectPalettesLoop   ; F419
LF41C:
    LDA $03                     ; F41C
    SEC                         ; F41E
    SBC #$04                    ; F41F
    ASL A                       ; F421
    CLC                         ; F422
    ADC #$10                    ; F423
    TAX                         ; F425
    LDY #$00                    ; F426
    INY                         ; F428
    INX                         ; F429
    LDA ($00),Y                 ; F42A
    INY                         ; F42C
    STA PaletteBuffer,X         ; F42D
    INX                         ; F430
    LDA ($00),Y                 ; F431
    INY                         ; F433
    STA PaletteBuffer,X         ; F434
    INX                         ; F437
    LDA ($00),Y                 ; F438
    INY                         ; F43A
    STA PaletteBuffer,X         ; F43B
    INX                         ; F43E
    TXA                         ; F43F
    SEC                         ; F440
    SBC #$04                    ; F441
    CLC                         ; F443
    ADC #$20                    ; F444
    TAX                         ; F446
    LDA ($00),Y                 ; F447
    INY                         ; F449
    STA PaletteBuffer,X         ; F44A
    INX                         ; F44D
    LDA ($00),Y                 ; F44E
    INY                         ; F450
    STA PaletteBuffer,X         ; F451
    INX                         ; F454
    LDA ($00),Y                 ; F455
    INY                         ; F457
    STA PaletteBuffer,X         ; F458
    INX                         ; F45B
    LDA ($00),Y                 ; F45C
    INY                         ; F45E
    STA PaletteBuffer,X         ; F45F
    INX                         ; F462
    TXA                         ; F463
    SEC                         ; F464
    SBC #$04                    ; F465
    CLC                         ; F467
    ADC #$20                    ; F468
    TAX                         ; F46A
    LDA ($00),Y                 ; F46B
    INY                         ; F46D
    STA PaletteBuffer,X         ; F46E
    INX                         ; F471
    LDA ($00),Y                 ; F472
    INY                         ; F474
    STA PaletteBuffer,X         ; F475
    INX                         ; F478
    LDA ($00),Y                 ; F479
    INY                         ; F47B
    STA PaletteBuffer,X         ; F47C
    INX                         ; F47F
    LDA ($00),Y                 ; F480
    INY                         ; F482
    STA PaletteBuffer,X         ; F483
    INX                         ; F486
    TXA                         ; F487
    SEC                         ; F488
    SBC #$04                    ; F489
    CLC                         ; F48B
    ADC #$20                    ; F48C
    TAX                         ; F48E
    LDA ($00),Y                 ; F48F
    INY                         ; F491
    STA PaletteBuffer,X         ; F492
    INX                         ; F495
    LDA ($00),Y                 ; F496
    INY                         ; F498
    STA PaletteBuffer,X         ; F499
    INX                         ; F49C
    LDA ($00),Y                 ; F49D
    INY                         ; F49F
    STA PaletteBuffer,X         ; F4A0
    INX                         ; F4A3
    LDA ($00),Y                 ; F4A4
    INY                         ; F4A6
    STA PaletteBuffer,X         ; F4A7
    INX                         ; F4AA
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16 (same code as in other games)
    LDY $03                     ; F4AB
    CPY #$0A                    ; F4AD
    BEQ LF4B4                   ; F4AF
    JMP SetObjectPalettesNext   ; F4B1
LF4B4:
    LDX CurObjSlot              ; F4B4
    RTS                         ; F4B6
DrawObjectSprites:
    LDY #$13                    ; F4B7
    LDA ($04),Y                 ; F4B9
    STA $06                     ; F4BB
    INY                         ; F4BD
LF4BE:
    LDX OAMRotate               ; F4BE
    LDA ($04),Y                 ; F4C0
    CLC                         ; F4C2
    ADC SpawnY                  ; F4C3
    STA OAMBuffer,X             ; F4C6
    INY                         ; F4C9
    LDA ($04),Y                 ; F4CA
    CLC                         ; F4CC
    ADC SpawnX                  ; F4CD
    STA OAMSprites+3,X          ; F4D0
    INY                         ; F4D3
    LDA SpawnSpriteAttr         ; F4D4
    AND #$F0                    ; F4D7
    CLC                         ; F4D9
    ADC ($04),Y                 ; F4DA
    STA OAMSprites+1,X          ; F4DC
    INY                         ; F4DF
    LDA SpawnFlags              ; F4E0
    AND #$21                    ; F4E3
    EOR ($04),Y                 ; F4E5
    STA OAMSprites+2,X          ; F4E7
    INY                         ; F4EA
    LDA SpawnX                  ; F4EB
    SEC                         ; F4EE
    SBC OAMSprites+3,X          ; F4EF
    BCS LF4F6                   ; F4F2
    EOR #$FF                    ; F4F4
LF4F6:
    CMP #$80                    ; F4F6
    BCC LF4FF                   ; F4F8
    LDA #$F4                    ; F4FA
    STA OAMBuffer,X             ; F4FC
LF4FF:
    LDA OAMRotate               ; F4FF
    CLC                         ; F501
    ADC #$C4                    ; F502
    STA OAMRotate               ; F504
    DEC $06                     ; F506
    BNE LF4BE                   ; F508
    RTS                         ; F50A
ClrACTFun:
    LDA #$F8                    ; F50B
    STA OAMBuffer               ; F50D
    STA OAMSprites+4            ; F510
    STA OAMSprites+8            ; F513
    STA OAMSprites+12           ; F516
    STA OAMSprites+16           ; F519
    STA OAMSprites+20           ; F51C
    STA OAMSprites+24           ; F51F
    STA OAMSprites+28           ; F522
    STA OAMSprites+32           ; F525
    STA OAMSprites+36           ; F528
    STA OAMSprites+40           ; F52B
    STA OAMSprites+44           ; F52E
    STA OAMSprites+48           ; F531
    STA OAMSprites+52           ; F534
    STA OAMSprites+56           ; F537
    STA OAMSprites+60           ; F53A
    STA OAMSprites+64           ; F53D
    STA OAMSprites+68           ; F540
    STA OAMSprites+72           ; F543
    STA OAMSprites+76           ; F546
    STA OAMSprites+80           ; F549
    STA OAMSprites+84           ; F54C
    STA OAMSprites+88           ; F54F
    STA OAMSprites+92           ; F552
    STA OAMSprites+96           ; F555
    STA OAMSprites+100          ; F558
    STA OAMSprites+104          ; F55B
    STA OAMSprites+108          ; F55E
    STA OAMSprites+112          ; F561
    STA OAMSprites+116          ; F564
    STA OAMSprites+120          ; F567
    STA OAMSprites+124          ; F56A
    STA OAMSprites+128          ; F56D
    STA OAMSprites+132          ; F570
    STA OAMSprites+136          ; F573
    STA OAMSprites+140          ; F576
    STA OAMSprites+144          ; F579
    STA OAMSprites+148          ; F57C
    STA OAMSprites+152          ; F57F
    STA OAMSprites+156          ; F582
    STA OAMSprites+160          ; F585
    STA OAMSprites+164          ; F588
    STA OAMSprites+168          ; F58B
    STA OAMSprites+172          ; F58E
    STA OAMSprites+176          ; F591
    STA OAMSprites+180          ; F594
    STA OAMSprites+184          ; F597
    STA OAMSprites+188          ; F59A
    STA OAMSprites+192          ; F59D
    STA OAMSprites+196          ; F5A0
    STA OAMSprites+200          ; F5A3
    STA OAMSprites+204          ; F5A6
    STA OAMSprites+208          ; F5A9
    STA OAMSprites+212          ; F5AC
    STA OAMSprites+216          ; F5AF
    STA OAMSprites+220          ; F5B2
    STA OAMSprites+224          ; F5B5
    STA OAMSprites+228          ; F5B8
    STA OAMSprites+232          ; F5BB
    STA OAMSprites+236          ; F5BE
    STA OAMSprites+240          ; F5C1
    STA OAMSprites+244          ; F5C4
    STA OAMSprites+248          ; F5C7
    STA OAMSprites+252          ; F5CA
    LDA OAMRotate               ; F5CD
    CLC                         ; F5CF
    ADC #$4C                    ; F5D0
    STA OAMRotate               ; F5D2
    RTS                         ; F5D4
DrawSpriteByIndex:
    ASL A                       ; F5D5
    TAY                         ; F5D6
    LDA $8001,Y                 ; F5D7
    STA $04                     ; F5DA
    LDA $8002,Y                 ; F5DC
    STA $05                     ; F5DF
    BCC LF5ED                   ; F5E1
    LDA $8101,Y                 ; F5E3
    STA $04                     ; F5E6
    LDA $8102,Y                 ; F5E8
    STA $05                     ; F5EB
LF5ED:
    JSR DrawObjectSprites       ; F5ED
    RTS                         ; F5F0
; data region $35F5F1-$35F61C (unused): routine at $F5F1 that nothing calls: JSR four palette loaders $F5FE/$F606/$F60E/$F616 (LDY #$00/$10/$20/$30, LDX #$00/$04/$08/$0C, JSR CopyPaletteBlock), which only $F5F1 calls; no JSR/JMP operand, word or immediate pair for $F5F1 in banks 1A9-1AF (Target Shoot's $FCE1)
    .byte $20,$FE,$F5,$20,$06,$F6,$20,$0E,$F6,$20,$16,$F6,$60,$A0,$00,$A2
    .byte $00,$20,$1E,$F6,$60,$A0,$10,$A2,$04,$20,$1E,$F6,$60,$A0,$20,$A2
    .byte $08,$20,$1E,$F6,$60,$A0,$30,$A2,$0C,$20,$1E,$F6,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F61E
    STA PaletteBytes+16,X       ; F620
    INY                         ; F623
    LDA ($04),Y                 ; F624
    STA PaletteBytes+17,X       ; F626
    INY                         ; F629
    LDA ($04),Y                 ; F62A
    STA PaletteBytes+18,X       ; F62C
    INY                         ; F62F
    LDA ($04),Y                 ; F630
    STA PaletteBytes+19,X       ; F632
    INY                         ; F635
    LDA ($04),Y                 ; F636
    STA PaletteBytes+48,X       ; F638
    INY                         ; F63B
    LDA ($04),Y                 ; F63C
    STA PaletteBytes+49,X       ; F63E
    INY                         ; F641
    LDA ($04),Y                 ; F642
    STA PaletteBytes+50,X       ; F644
    INY                         ; F647
    LDA ($04),Y                 ; F648
    STA PaletteBytes+51,X       ; F64A
    INY                         ; F64D
    LDA ($04),Y                 ; F64E
    STA PaletteBytes+80,X       ; F650
    INY                         ; F653
    LDA ($04),Y                 ; F654
    STA PaletteBytes+81,X       ; F656
    INY                         ; F659
    LDA ($04),Y                 ; F65A
    STA PaletteBytes+82,X       ; F65C
    INY                         ; F65F
    LDA ($04),Y                 ; F660
    STA PaletteBytes+83,X       ; F662
    INY                         ; F665
    LDA ($04),Y                 ; F666
    STA PaletteBytes+112,X      ; F668
    INY                         ; F66B
    LDA ($04),Y                 ; F66C
    STA PaletteBytes+113,X      ; F66E
    INY                         ; F671
    LDA ($04),Y                 ; F672
    STA PaletteBytes+114,X      ; F674
    INY                         ; F677
    LDA ($04),Y                 ; F678
    STA PaletteBytes+115,X      ; F67A
    LDA PaletteBuffer,X         ; F67D
    STA PaletteBytes+16,X       ; F680
    RTS                         ; F683
ProMain:
    CLD                         ; F684
    SEI                         ; F685
    LDX #$FF                    ; F686
    TXS                         ; F688
    LDA #$00                    ; F689
    STA PPUCTRL                 ; F68B
    STA PPUMASK                 ; F68E
    STA PPUSCROLL               ; F691
    STA PPUSCROLL               ; F694
    STA VT_TIMER_IRQOFF         ; F697
    LDX #$02                    ; F69A
LF69C:
    BIT PPUSTATUS               ; F69C
    BPL LF69C                   ; F69F
LF6A1:
    BIT PPUSTATUS               ; F6A1
    BMI LF6A1                   ; F6A4
    DEX                         ; F6A6
    BNE LF69C                   ; F6A7
    LDA #$C0                    ; F6A9
    STA JOY2                    ; F6AB
    LDX #$00                    ; F6AE
    LDA #$3F                    ; F6B0
    STA PPUADDR                 ; F6B2
    LDA #$00                    ; F6B5
    STA PPUADDR                 ; F6B7
LF6BA:
    LDA #$3F                    ; F6BA
    STA PPUDATA                 ; F6BC
    DEX                         ; F6BF
    BNE LF6BA                   ; F6C0
    LDA #$20                    ; F6C2
    STA PPUADDR                 ; F6C4
    LDA #$00                    ; F6C7
    STA PPUADDR                 ; F6C9
    LDX #$00                    ; F6CC
    LDY #$00                    ; F6CE
LF6D0:
    LDA #$00                    ; F6D0
    STA PPUDATA                 ; F6D2
    INY                         ; F6D5
    BNE LF6D0                   ; F6D6
    INX                         ; F6D8
    CPX #$10                    ; F6D9
    BNE LF6D0                   ; F6DB
    LDA #$00                    ; F6DD
    LDX #$00                    ; F6DF
LF6E1:
    STA $00,X                   ; F6E1
    STA OAMBuffer,X             ; F6E3
    STA VramQueue,X             ; F6E6
    STA PaletteBuffer,X         ; F6E9
    STA MapWrap,X               ; F6EC
    STA $0600,X                 ; F6EF
    STA $0700,X                 ; F6F2
    INX                         ; F6F5
    BNE LF6E1                   ; F6F6
    LDA MenuArg2018             ; F6F8
    STA Reg2018_Shadow          ; F6FB
    LDA MenuArgChrBase          ; F6FD
    STA LaunchChrBase           ; F700
    LDA MenuArgSubGame          ; F702
    STA LaunchSubGame           ; F705
    LDA #$00                    ; F707
    STA SND_CHN                 ; F709
    LDA #<NMIAPPFun             ; F70C
    STA NMIFunPtr               ; F70E
    LDA #>NMIAPPFun             ; F710
    STA NMIFunPtrHi             ; F712
    LDA #<LF8BE                 ; F714
    STA IRQFunPtr               ; F716
    LDA #>LF8BE                 ; F718
    STA IRQFunPtrHi             ; F71A
    LDA #$00                    ; F71C
    STA IRQEnable               ; F71E
    LDA #$FF                    ; F720
    STA PortC000Val             ; F722
    LDA #$80                    ; F724
    STA PPUCTRL                 ; F726
    LDA #$1E                    ; F729
    STA PPUMASK                 ; F72B
    CLI                         ; F72E
PM_L0:
    LDA NMIFlag                 ; F72F
    ORA #$80                    ; F731
    STA NMIFlag                 ; F733
    JSR ClrACTFun               ; F735
    JSR BiosKeyFun              ; F738
    JSR AllEVTCVTFun            ; F73B
    JSR AllEVTPosiFun           ; F73E
    JSR SpawnMapObjects         ; F741
    JSR RunStateMachine         ; F744
    JSR CheckPlayerHits         ; F747
    JSR PlayerRunFun            ; F74A
    JSR UpdateMapScroll         ; F74D
    JSR AllEVTRunFunFrom1       ; F750
    JSR AllEVTActFunBanked      ; F753
    JSR ClearHitFlags           ; F756
    JSR DrawObjects             ; F759
    LDA NMIFlag                 ; F75C
    AND #$7F                    ; F75E
    STA NMIFlag                 ; F760
    JSR WaitNMI                 ; F762
    JMP PM_L0                   ; F765
AllEVTCVTFun:
    LDX #$00                    ; F768
LF76A:
    LDA EVTConvert,X            ; F76A
    AND #$80                    ; F76D
    BEQ LF77C                   ; F76F
    LDA EVTPROBank,X            ; F771
    STA AddrA000Bank            ; F774
    JSR MapRomA000              ; F776
    JSR EVTCVTFun               ; F779
LF77C:
    INX                         ; F77C
    CPX #$10                    ; F77D
    BNE LF76A                   ; F77F
    RTS                         ; F781
AllEVTPosiFun:
    LDX #$00                    ; F782
LF784:
    LDA EVTConvert,X            ; F784
    AND #$40                    ; F787
    BEQ LF78E                   ; F789
    JSR EVTPosiFun              ; F78B
LF78E:
    INX                         ; F78E
    CPX #$10                    ; F78F
    BNE LF784                   ; F791
    RTS                         ; F793
PlayerRunFun:
    LDX #$00                    ; F794
LF796:
    LDA EVTConvert,X            ; F796
    AND #$40                    ; F799
    BEQ LF7A8                   ; F79B
    LDA EVTPROBank,X            ; F79D
    STA AddrA000Bank            ; F7A0
    JSR MapRomA000              ; F7A2
    JSR EVTRunFun               ; F7A5
LF7A8:
    INX                         ; F7A8
    CPX #$01                    ; F7A9
    BNE LF796                   ; F7AB
    RTS                         ; F7AD
AllEVTRunFunFrom1:
    LDX #$01                    ; F7AE
LF7B0:
    LDA EVTConvert,X            ; F7B0
    AND #$40                    ; F7B3
    BEQ LF7C2                   ; F7B5
    LDA EVTPROBank,X            ; F7B7
    STA AddrA000Bank            ; F7BA
    JSR MapRomA000              ; F7BC
    JSR EVTRunFun               ; F7BF
LF7C2:
    INX                         ; F7C2
    CPX #$10                    ; F7C3
    BNE LF7B0                   ; F7C5
    RTS                         ; F7C7
AllEVTActFunBanked:
    LDA NMIFlag                 ; F7C8
    AND #$F7                    ; F7CA
    STA NMIFlag                 ; F7CC
    LDX #$00                    ; F7CE
LF7D0:
    LDA EVTConvert,X            ; F7D0
    AND #$40                    ; F7D3
    BEQ LF7E2                   ; F7D5
    LDA EVTPROBank,X            ; F7D7
    STA AddrA000Bank            ; F7DA
    JSR MapRomA000              ; F7DC
    JSR EVTActFun               ; F7DF
LF7E2:
    INX                         ; F7E2
    CPX #$10                    ; F7E3
    BNE LF7D0                   ; F7E5
    RTS                         ; F7E7
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F7E8
LF7EA:
    LDA EVTConvert,X            ; F7EA
    AND #$40                    ; F7ED
    BEQ LF804                   ; F7EF
    LDA EVTSpeed,X              ; F7F1
    AND #$80                    ; F7F4
    BNE LF804                   ; F7F6
    LDA EVTYPosiL,X             ; F7F8
    STA EVTDispY,X              ; F7FB
    LDA EVTXPosiL,X             ; F7FE
    STA EVTDispX,X              ; F801
LF804:
    INX                         ; F804
    CPX #$10                    ; F805
    BNE LF7EA                   ; F807
    RTS                         ; F809
NMI:
    PHP                         ; F80A
    PHA                         ; F80B
    TXA                         ; F80C
    PHA                         ; F80D
    TYA                         ; F80E
    PHA                         ; F80F
    JSR JmpNMIFunPtr            ; F810
    LDA Addr8000Bank            ; F813
    PHA                         ; F815
    LDA #$06                    ; F816
    STA Addr8000Bank            ; F818
    JSR MapRom8000              ; F81A
    JSR UpdateSound             ; F81D
    PLA                         ; F820
    STA Addr8000Bank            ; F821
    JSR MapRom8000              ; F823
    PLA                         ; F826
    TAY                         ; F827
    PLA                         ; F828
    TAX                         ; F829
    PLA                         ; F82A
    PLP                         ; F82B
    RTI                         ; F82C
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F82D
; data region $35F830-$35F830 (unused): a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr): no branch, call or word reaches $F830
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F831
    LDA #$00                    ; F834
    STA NmiClearedBytes         ; F836
    STA NmiClearedBytes+1       ; F838
    STA NmiClearedBytes+2       ; F83A
    JSR RestartIrqTimer         ; F83C
    LDA PPUCTRL_Shadow          ; F83F
    AND #$7F                    ; F841
    STA PPUCTRL                 ; F843
    LDA PPUMASK_Shadow          ; F846
    AND #$E7                    ; F848
    STA PPUMASK                 ; F84A
    LDA NMIFlag                 ; F84D
    AND #$80                    ; F84F
    BNE LF884                   ; F851
    LDA FrameCounter            ; F853
    CLC                         ; F855
    ADC #$01                    ; F856
    STA FrameCounter            ; F858
    LDA FrameCounterMid         ; F85A
    ADC #$00                    ; F85C
    STA FrameCounterMid         ; F85E
    LDA FrameCounterHi          ; F860
    ADC #$00                    ; F862
    STA FrameCounterHi          ; F864
    JSR WriteChrBanks           ; F866
    JSR NmiVramBurst            ; F869
    JSR UploadMapColumn         ; F86C
    JSR FlushVramQueue          ; F86F
    JSR UploadPalette           ; F872
    LDA #$00                    ; F875
    STA VT_DMACTRL              ; F877
    LDA #$00                    ; F87A
    STA OAMADDR                 ; F87C
    LDA #$02                    ; F87F
    STA OAMDMA                  ; F881
LF884:
    LDA ScrollX                 ; F884
    STA PPUSCROLL               ; F886
    LDA ScrollY                 ; F889
    STA PPUSCROLL               ; F88B
    LDA Reg4106_Shadow          ; F88E
    STA VT_4106                 ; F890
    LDA Reg2010_Shadow          ; F893
    STA VT_GFXCTRL1             ; F895
    LDA Reg2018_Shadow          ; F898
    STA VT_CHR_VA18             ; F89A
    LDA PPUCTRL_Shadow          ; F89D
    ORA #$80                    ; F89F
    STA PPUCTRL                 ; F8A1
    LDA PPUMASK_Shadow          ; F8A4
    STA PPUMASK                 ; F8A6
    RTS                         ; F8A9
IRQ:
    PHP                         ; F8AA
    PHA                         ; F8AB
    TXA                         ; F8AC
    PHA                         ; F8AD
    TYA                         ; F8AE
    PHA                         ; F8AF
    JSR JmpIRQFunPtr            ; F8B0
    PLA                         ; F8B3
    TAY                         ; F8B4
    PLA                         ; F8B5
    TAX                         ; F8B6
    PLA                         ; F8B7
    PLP                         ; F8B8
    RTI                         ; F8B9
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; F8BA
    .byte $60
LF8BE:
    LDY #$0A                    ; F8BE
LF8C0:
    DEY                         ; F8C0
    BNE LF8C0                   ; F8C1
    LDA #$00                    ; F8C3
    STA VT_TIMER_IRQOFF         ; F8C5
    LDA IrqPpuAddrHi            ; F8C8
    STA PPUADDR                 ; F8CA
    LDA IrqPpuAddrLo            ; F8CD
    STA PPUADDR                 ; F8CF
    LDA IrqScrollX              ; F8D2
    STA PPUSCROLL               ; F8D4
    LDA IrqScrollY              ; F8D7
    STA PPUSCROLL               ; F8D9
    LDA IrqPPUCTRL              ; F8DC
    STA PPUCTRL                 ; F8DE
    LDA IrqPPUMASK              ; F8E1
    STA PPUMASK                 ; F8E3
    RTS                         ; F8E6
    .incbin "baserom.bin", $35F8E7, $0713   ; 0% drawn as graphics
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $35FFFE-$35FFFF (table): the 6502 IRQ/BRK vector at $FFFE (the word IRQ, after the NMI and reset vectors that the CPU read); the CPU fetches it only on an IRQ or BRK, which no recording had
    .addr IRQ                   ; FFFE
