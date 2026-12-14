; Paint -- bank $1C7, file $38E000-$38FFFF, CPU $E000-$FFFF
; code 4818 bytes, CPU data 87, graphics 184, untouched 5236
.segment "BANK_1C7"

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
NmiVramColumnBurst:
; when $87 bit 5 is set: clears it, sets PPU increment 32 and pushes 30 bytes from the stack page to the PPU address in $8A/$8B (the column partner of NmiVramBurst, bit 4)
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
SetTimerIrq:
; IRQEnable 0: $4103 = 0 (timer IRQ off); else PortC000Val to $4101/$4102 and a write to $4103+IRQEnable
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
    .byte $60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26,$00,$26,$01,$26,$02
    .byte $26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5,$05,$F0,$04,$90,$15
    .byte $B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5,$04,$85,$06,$A5,$07
    .byte $E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02,$26,$03,$88,$D0,$D2
    .byte $60,$A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85
    .byte $03,$B9,$8C,$E5,$85,$04,$B9,$91,$E5,$85,$05,$98,$48,$20,$20,$E5
    .byte $68,$A8,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$D7,$60,$10,$E8,$64
    .byte $0A,$01,$27,$03,$00,$00,$00,$AD,$14,$05,$0A,$A8,$B9,$26,$05,$18
    .byte $65,$0E,$99,$26,$05,$B9,$27,$05,$65,$0F,$99,$27,$05,$60,$A9,$05
    .byte $85,$17,$A5,$17,$0A,$A8,$A5,$01,$D9,$29,$05,$90,$0D,$D0,$07,$A5
    .byte $00,$D9,$28,$05,$90,$04,$C6,$17,$10,$E8,$E6,$17,$A5,$17,$C9,$06
    .byte $F0,$42,$A9,$05,$85,$16,$A5,$16,$C5,$17,$F0,$2A,$A5,$16,$38,$E9
    .byte $01,$0A,$A8,$B9,$28,$05,$48,$A5,$16,$0A,$A8,$68,$99,$28,$05,$A5
    .byte $16,$38,$E9,$01,$0A,$A8,$B9,$29,$05,$48,$A5,$16,$0A,$A8,$68,$99
    .byte $29,$05,$C6,$16,$D0,$D0,$A5,$17,$0A,$A8,$A5,$00,$99,$28,$05,$A5
    .byte $01,$99,$29,$05,$60,$A9,$00,$85,$05,$85,$04,$85,$0F,$BD,$80,$08
    .byte $10,$0A,$A9,$FF,$85,$05,$85,$04,$A9,$01,$85,$0F,$BD,$70,$08,$45
    .byte $04,$18,$65,$0F,$85,$00,$BD,$80,$08,$45,$05,$69,$00,$85,$01,$BD
    .byte $50,$08,$85,$07,$BD,$40,$08,$85,$06,$20,$79,$E6,$A5,$02,$18,$69
    .byte $80,$18,$65,$59,$9D,$A0,$08,$60,$A9,$F0,$38,$ED,$7F,$05,$85,$00
    .byte $A9,$00,$85,$01,$BD,$50,$08,$85,$07,$BD,$40,$08,$85,$06,$20,$D6
    .byte $E6,$A5,$02,$18,$65,$58,$9D,$90,$08,$60,$A5,$06,$46,$07,$6A,$46
    .byte $07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$18,$69
    .byte $10,$85,$30,$20,$2A,$E2,$46,$01,$66,$00,$46,$01,$66,$00,$46,$07
    .byte $66,$06,$46,$07,$66,$06,$46,$07,$66,$06,$A5,$06,$29,$07,$85,$01
    .byte $06,$00,$26,$01,$A5,$01,$09,$80,$85,$01,$A0,$00,$B1,$00,$85,$02
    .byte $C8,$B1,$00,$85,$03,$A5,$02,$45,$04,$18,$65,$0F,$85,$02,$A5,$03
    .byte $45,$05,$69,$00,$85,$03,$60,$A5,$07,$18,$69,$28,$85,$30,$20,$2A
    .byte $E2,$46,$01,$66,$00,$46,$01,$66,$00,$46,$06,$46,$06,$46,$06,$A9
    .byte $00,$85,$07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$06
    .byte $06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$A5,$06,$05,$00,$85
    .byte $00,$A5,$07,$85,$01,$06,$00,$26,$01,$A5,$01,$09,$80,$85,$01,$A0
    .byte $00,$B1,$00,$85,$02,$C8,$B1,$00,$85,$03,$60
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
    JSR B1C1_BD8D               ; E739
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
    .byte $26,$15,$A5,$14,$18,$69,$BE,$85,$14,$A5,$15,$69,$C5,$85,$15,$A0
    .byte $00,$B1,$14,$85,$04,$C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11
    .byte $85,$07,$20,$B0,$E4,$A5,$01,$8D,$7F,$05,$A5,$02,$8D,$7F,$05,$C9
    .byte $80,$A9,$00,$90,$02,$A9,$FF,$8D,$7F,$05,$A0,$02,$B1,$14,$85,$04
    .byte $C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11,$85,$07,$20,$B0,$E4
    .byte $A5,$01,$85,$10,$A5,$02,$85,$11,$A5,$11,$10,$11,$A5,$10,$49,$FF
    .byte $18,$69,$01,$85,$10,$A5,$11,$49,$FF,$69,$00,$85,$11,$A5,$0E,$85
    .byte $14,$A9,$00,$85,$15,$06,$14,$26,$15,$06,$14,$26,$15,$A5,$14,$18
    .byte $69,$BE,$85,$14,$A5,$15,$69,$C5,$85,$15,$A0,$00,$B1,$14,$85,$04
    .byte $C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11,$85,$07,$20,$B0,$E4
    .byte $A5,$01,$9D,$10,$09,$A5,$02,$9D,$20,$09,$C9,$80,$A9,$00,$90,$02
    .byte $A9,$FF,$9D,$30,$09,$A0,$02,$B1,$14,$85,$04,$C8,$B1,$14,$85,$05
    .byte $A5,$10,$85,$06,$A5,$11,$85,$07,$20,$B0,$E4,$A5,$01,$9D,$40,$09
    .byte $A5,$02,$9D,$50,$09,$C9,$80,$A9,$00,$90,$02,$A9,$FF,$9D,$60,$09
    .byte $68,$A8,$60
LE870:
    RTS                         ; E870
EVTCVTFun:
    LDA EVTConvert,X            ; E871
    AND #$80                    ; E874
    BEQ LE870                   ; E876
    LDA EVTType,X               ; E878
    ASL A                       ; E87B
    TAY                         ; E87C
    LDA B1C1_A001,Y             ; E87D
    STA $02                     ; E880
    LDA B1C1_A001+1,Y           ; E882
    STA $03                     ; E885
    BCC LE893                   ; E887
    LDA B1C1_A100+1,Y           ; E889
    STA $02                     ; E88C
    LDA B1C1_A100+2,Y           ; E88E
    STA $03                     ; E891
LE893:
    LDA $0820,X                 ; E893
    AND #$F0                    ; E896
    LSR A                       ; E898
    LSR A                       ; E899
    LSR A                       ; E89A
    CLC                         ; E89B
    ADC $02                     ; E89C
    STA $02                     ; E89E
    LDA $03                     ; E8A0
    ADC #$00                    ; E8A2
    STA $03                     ; E8A4
    LDY #$00                    ; E8A6
    LDA ($02),Y                 ; E8A8
    STA $04                     ; E8AA
    INY                         ; E8AC
    LDA ($02),Y                 ; E8AD
    STA $05                     ; E8AF
    LDA $0820,X                 ; E8B1
    AND #$0F                    ; E8B4
    ASL A                       ; E8B6
    TAY                         ; E8B7
    LDA ($04),Y                 ; E8B8
    STA $02                     ; E8BA
    INY                         ; E8BC
    LDA ($04),Y                 ; E8BD
    STA $03                     ; E8BF
    LDA EVTAction,X             ; E8C1
    ASL A                       ; E8C4
    TAY                         ; E8C5
    BCC LE8CF                   ; E8C6
    LDA $03                     ; E8C8
    CLC                         ; E8CA
    ADC #$01                    ; E8CB
    STA $03                     ; E8CD
LE8CF:
    LDA ($02),Y                 ; E8CF
    STA $04                     ; E8D1
    INY                         ; E8D3
    LDA ($02),Y                 ; E8D4
    STA $05                     ; E8D6
    LDY #$00                    ; E8D8
    LDA ($04),Y                 ; E8DA
    STA $0A20,X                 ; E8DC
    INY                         ; E8DF
    LDA ($04),Y                 ; E8E0
    STA $0A30,X                 ; E8E2
    INY                         ; E8E5
    LDA ($04),Y                 ; E8E6
    STA $08E0,X                 ; E8E8
    INY                         ; E8EB
    LDA ($04),Y                 ; E8EC
    STA $0900,X                 ; E8EE
    INY                         ; E8F1
    LDA EVTConvert,X            ; E8F2
    AND #$20                    ; E8F5
    BNE LE910                   ; E8F7
    LDA #$00                    ; E8F9
    STA $0B40,X                 ; E8FB
    STA $0B50,X                 ; E8FE
    STA $0B60,X                 ; E901
    STA $0B70,X                 ; E904
    STA $0B80,X                 ; E907
    STA $0B90,X                 ; E90A
    JSR SetObjectSpeed          ; E90D
LE910:
    LDA EVTConvert,X            ; E910
    AND #$10                    ; E913
    BNE LE921                   ; E915
    LDA #$00                    ; E917
    STA $08D0,X                 ; E919
    LDA #$00                    ; E91C
    STA $08F0,X                 ; E91E
LE921:
    LDA $04                     ; E921
    CLC                         ; E923
    ADC #$08                    ; E924
    STA $0A00,X                 ; E926
    LDA $05                     ; E929
    ADC #$00                    ; E92B
    STA $0A10,X                 ; E92D
    LDA #$40                    ; E930
    STA EVTConvert,X            ; E932
    LDA #$FF                    ; E935
    STA $08B0,X                 ; E937
    RTS                         ; E93A
EVTRunFun:
    LDA $0A20,X                 ; E93B
    STA $04                     ; E93E
    LDA $0A30,X                 ; E940
    STA $05                     ; E943
    JMP ($0004)                 ; E945
    .byte $60
ClearObject:
    LDA #$FF                    ; E949
    STA EVTType,X               ; E94B
    LDA #$FF                    ; E94E
    STA $0BE0,X                 ; E950
    LDA #$FF                    ; E953
    STA $08B0,X                 ; E955
    LDA #$00                    ; E958
    STA $09D0,X                 ; E95A
    LDA #$00                    ; E95D
    STA $09E0,X                 ; E95F
    LDA #$00                    ; E962
    STA EVTSpeed,X              ; E964
    LDA #$00                    ; E967
    STA $0820,X                 ; E969
    LDA #$00                    ; E96C
    STA $0A60,X                 ; E96E
    LDA #$00                    ; E971
    STA $0A70,X                 ; E973
    LDA #$00                    ; E976
    STA $0A80,X                 ; E978
    LDA #$00                    ; E97B
    STA $0A90,X                 ; E97D
    LDA #$00                    ; E980
    STA EVTConvert,X            ; E982
    RTS                         ; E985
EVTActFun:
    LDA $0A00,X                 ; E986
    STA $04                     ; E989
    LDA $0A10,X                 ; E98B
    STA $05                     ; E98E
    LDA $08F0,X                 ; E990
    TAY                         ; E993
    LDA ($04),Y                 ; E994
    CMP $08B0,X                 ; E996
    BEQ LE9C2                   ; E999
    LDA $0AC0,X                 ; E99B
    AND #$08                    ; E99E
    BEQ LE9A9                   ; E9A0
    LDA $08B0,X                 ; E9A2
    CMP #$FF                    ; E9A5
    BNE LE9BD                   ; E9A7
LE9A9:
    LDA NMIFlag                 ; E9A9
    AND #$08                    ; E9AB
    BNE LE9C2                   ; E9AD
    LDA NMIFlag                 ; E9AF
    ORA #$08                    ; E9B1
    STA NMIFlag                 ; E9B3
    LDA $09D0,X                 ; E9B5
    ORA #$80                    ; E9B8
    STA $09D0,X                 ; E9BA
LE9BD:
    LDA ($04),Y                 ; E9BD
    STA $08B0,X                 ; E9BF
LE9C2:
    LDA EVTConvert,X            ; E9C2
    AND #$10                    ; E9C5
    BNE LE9E9                   ; E9C7
    LDA $08D0,X                 ; E9C9
    CLC                         ; E9CC
    ADC #$01                    ; E9CD
    CMP $08E0,X                 ; E9CF
    BCC LE9E6                   ; E9D2
    LDA $08F0,X                 ; E9D4
    CLC                         ; E9D7
    ADC #$01                    ; E9D8
    CMP $0900,X                 ; E9DA
    BCC LE9E1                   ; E9DD
    LDA #$00                    ; E9DF
LE9E1:
    STA $08F0,X                 ; E9E1
    LDA #$00                    ; E9E4
LE9E6:
    STA $08D0,X                 ; E9E6
LE9E9:
    RTS                         ; E9E9
EVTPosiFun:
    LDA EVTConvert,X            ; E9EA
    AND #$20                    ; E9ED
    BNE LEA00                   ; E9EF
    LDA EVTSpeed,X              ; E9F1
    AND #$7F                    ; E9F4
    AND FrameCounter            ; E9F6
    BNE LEA00                   ; E9F8
    JSR MoveObjectY             ; E9FA
    JSR MoveObjectX             ; E9FD
LEA00:
    RTS                         ; EA00
MoveObjectY:
    LDA $08C0,X                 ; EA01
    AND #$10                    ; EA04
    BNE LEA6E                   ; EA06
    LDA $0B40,X                 ; EA08
    CLC                         ; EA0B
    ADC $0910,X                 ; EA0C
    STA $0910,X                 ; EA0F
    LDA $0920,X                 ; EA12
    ADC $0B50,X                 ; EA15
    STA $0920,X                 ; EA18
    LDA $0930,X                 ; EA1B
    ADC $0B60,X                 ; EA1E
    STA $0930,X                 ; EA21
    LDA $0830,X                 ; EA24
    CLC                         ; EA27
    ADC $0910,X                 ; EA28
    STA $0830,X                 ; EA2B
    LDA $0920,X                 ; EA2E
    ADC #$00                    ; EA31
    STA $0AF0,X                 ; EA33
    LDA $0930,X                 ; EA36
    ADC #$00                    ; EA39
    STA $0B00,X                 ; EA3B
    LDA $08C0,X                 ; EA3E
    AND #$04                    ; EA41
    BEQ LEA5A                   ; EA43
    LDA $0AF0,X                 ; EA45
    EOR #$FF                    ; EA48
    CLC                         ; EA4A
    ADC #$01                    ; EA4B
    STA $0AF0,X                 ; EA4D
    LDA $0B00,X                 ; EA50
    EOR #$FF                    ; EA53
    ADC #$00                    ; EA55
    STA $0B00,X                 ; EA57
LEA5A:
    LDA EVTYPosiL,X             ; EA5A
    CLC                         ; EA5D
    ADC $0AF0,X                 ; EA5E
    STA EVTYPosiL,X             ; EA61
    LDA $0850,X                 ; EA64
    ADC $0B00,X                 ; EA67
    STA $0850,X                 ; EA6A
    RTS                         ; EA6D
LEA6E:
    LDA $0830,X                 ; EA6E
    CLC                         ; EA71
    ADC $0910,X                 ; EA72
    STA $0830,X                 ; EA75
    LDA $0920,X                 ; EA78
    ADC #$00                    ; EA7B
    STA $0AF0,X                 ; EA7D
    STA $0920,X                 ; EA80
    LDA $0930,X                 ; EA83
    ADC #$00                    ; EA86
    STA $0B00,X                 ; EA88
    STA $0930,X                 ; EA8B
    LDA $08C0,X                 ; EA8E
    AND #$04                    ; EA91
    BEQ LEAAA                   ; EA93
    LDA $0AF0,X                 ; EA95
    EOR #$FF                    ; EA98
    CLC                         ; EA9A
    ADC #$01                    ; EA9B
    STA $0AF0,X                 ; EA9D
    LDA $0B00,X                 ; EAA0
    EOR #$FF                    ; EAA3
    ADC #$00                    ; EAA5
    STA $0B00,X                 ; EAA7
LEAAA:
    LDA EVTYPosiL,X             ; EAAA
    CLC                         ; EAAD
    ADC $0AF0,X                 ; EAAE
    STA EVTYPosiL,X             ; EAB1
    LDA $0850,X                 ; EAB4
    ADC $0B00,X                 ; EAB7
    STA $0850,X                 ; EABA
    RTS                         ; EABD
MoveObjectX:
    LDA $08C0,X                 ; EABE
    AND #$08                    ; EAC1
    BNE LEB2B                   ; EAC3
    LDA $0B70,X                 ; EAC5
    CLC                         ; EAC8
    ADC $0940,X                 ; EAC9
    STA $0940,X                 ; EACC
    LDA $0950,X                 ; EACF
    ADC $0B80,X                 ; EAD2
    STA $0950,X                 ; EAD5
    LDA $0960,X                 ; EAD8
    ADC $0B90,X                 ; EADB
    STA $0960,X                 ; EADE
    LDA $0860,X                 ; EAE1
    CLC                         ; EAE4
    ADC $0940,X                 ; EAE5
    STA $0860,X                 ; EAE8
    LDA $0950,X                 ; EAEB
    ADC #$00                    ; EAEE
    STA $0B20,X                 ; EAF0
    LDA $0960,X                 ; EAF3
    ADC #$00                    ; EAF6
    STA $0B30,X                 ; EAF8
    LDA $08C0,X                 ; EAFB
    AND #$02                    ; EAFE
    BEQ LEB17                   ; EB00
    LDA $0B20,X                 ; EB02
    EOR #$FF                    ; EB05
    CLC                         ; EB07
    ADC #$01                    ; EB08
    STA $0B20,X                 ; EB0A
    LDA $0B30,X                 ; EB0D
    EOR #$FF                    ; EB10
    ADC #$00                    ; EB12
    STA $0B30,X                 ; EB14
LEB17:
    LDA EVTXPosiL,X             ; EB17
    CLC                         ; EB1A
    ADC $0B20,X                 ; EB1B
    STA EVTXPosiL,X             ; EB1E
    LDA $0880,X                 ; EB21
    ADC $0B30,X                 ; EB24
    STA $0880,X                 ; EB27
    RTS                         ; EB2A
LEB2B:
    LDA $0860,X                 ; EB2B
    CLC                         ; EB2E
    ADC $0940,X                 ; EB2F
    STA $0860,X                 ; EB32
    LDA $0950,X                 ; EB35
    ADC #$00                    ; EB38
    STA $0B20,X                 ; EB3A
    STA $0950,X                 ; EB3D
    LDA $0960,X                 ; EB40
    ADC #$00                    ; EB43
    STA $0B30,X                 ; EB45
    STA $0960,X                 ; EB48
    LDA $08C0,X                 ; EB4B
    AND #$02                    ; EB4E
    BEQ LEB67                   ; EB50
    LDA $0B20,X                 ; EB52
    EOR #$FF                    ; EB55
    CLC                         ; EB57
    ADC #$01                    ; EB58
    STA $0B20,X                 ; EB5A
    LDA $0B30,X                 ; EB5D
    EOR #$FF                    ; EB60
    ADC #$00                    ; EB62
    STA $0B30,X                 ; EB64
LEB67:
    LDA EVTXPosiL,X             ; EB67
    CLC                         ; EB6A
    ADC $0B20,X                 ; EB6B
    STA EVTXPosiL,X             ; EB6E
    LDA $0880,X                 ; EB71
    ADC $0B30,X                 ; EB74
    STA $0880,X                 ; EB77
    RTS                         ; EB7A
    LDA #$00                    ; EB7B
    STA $0B40,X                 ; EB7D
    STA $0B50,X                 ; EB80
    STA $0B60,X                 ; EB83
    RTS                         ; EB86
    LDA #$00                    ; EB87
    STA $0B70,X                 ; EB89
    STA $0B80,X                 ; EB8C
    STA $0B90,X                 ; EB8F
    RTS                         ; EB92
    .byte $20,$7B,$EB,$20,$7B,$EB,$60
StopObjectY:
    LDA #$00                    ; EB9A
    STA $0910,X                 ; EB9C
    STA $0920,X                 ; EB9F
    STA $0930,X                 ; EBA2
    RTS                         ; EBA5
StopObjectX:
    LDA #$00                    ; EBA6
    STA $0940,X                 ; EBA8
    STA $0950,X                 ; EBAB
    STA $0960,X                 ; EBAE
    RTS                         ; EBB1
    .byte $20,$9A,$EB,$20,$9A,$EB,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40
    .byte $08,$60
    LDA EVTXPosiL,X             ; EBC4
    SEC                         ; EBC7
    SBC $0B20,X                 ; EBC8
    STA EVTXPosiL,X             ; EBCB
    RTS                         ; EBCE
    .byte $20,$B9,$EB,$20,$C4,$EB,$60
SetObjectSpeed:
    LDA #$00                    ; EBD6
    STA $0930,X                 ; EBD8
    LDA ($04),Y                 ; EBDB
    STA $0910,X                 ; EBDD
    INY                         ; EBE0
    LDA ($04),Y                 ; EBE1
    STA $0920,X                 ; EBE3
    BPL LEBED                   ; EBE6
    LDA #$FF                    ; EBE8
    STA $0930,X                 ; EBEA
LEBED:
    INY                         ; EBED
    LDA #$00                    ; EBEE
    STA $0960,X                 ; EBF0
    LDA ($04),Y                 ; EBF3
    STA $0940,X                 ; EBF5
    INY                         ; EBF8
    LDA ($04),Y                 ; EBF9
    STA $0950,X                 ; EBFB
    BPL LEC05                   ; EBFE
    LDA #$FF                    ; EC00
    STA $0960,X                 ; EC02
LEC05:
    INY                         ; EC05
    RTS                         ; EC06
ClearAllObjects:
    LDX #$00                    ; EC07
LEC09:
    JSR ClearObject             ; EC09
    INX                         ; EC0C
    CPX #$10                    ; EC0D
    BNE LEC09                   ; EC0F
    JSR ClrACTFun               ; EC11
    LDX #$00                    ; EC14
LEC16:
    LDA #$FF                    ; EC16
    STA $0201,X                 ; EC18
    TXA                         ; EC1B
    CLC                         ; EC1C
    ADC #$04                    ; EC1D
    TAX                         ; EC1F
    BNE LEC16                   ; EC20
    RTS                         ; EC22
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$69,$BE,$85,$04,$A5,$05,$69,$C5,$85,$05,$A0,$00,$20,$D6,$EB
    .byte $60
SpawnObjectSlot0:
    LDA #$00                    ; EC44
    STA $06                     ; EC46
    LDA #$01                    ; EC48
    STA $07                     ; EC4A
    JSR SpawnObject             ; EC4C
    RTS                         ; EC4F
SpawnObjectSlots1to11:
    LDA #$01                    ; EC50
    STA $06                     ; EC52
    LDA #$0C                    ; EC54
    STA $07                     ; EC56
    JSR SpawnObject             ; EC58
    RTS                         ; EC5B
SpawnObjectSlot12:
    LDA #$0C                    ; EC5C
    STA $06                     ; EC5E
    LDA #$0D                    ; EC60
    STA $07                     ; EC62
    JSR SpawnObject             ; EC64
    RTS                         ; EC67
    .byte $A9,$0D,$85,$06,$A9,$0E,$85,$07,$20,$8C,$EC,$60,$A9,$0E,$85,$06
    .byte $A9,$0F,$85,$07,$20,$8C,$EC,$60
SpawnObjectSlot15:
; data region $38EC80-$38EC8B (code): bank 1C7 $EC80-$EC8C: reached from the not-taken side of BNE $D6A8
    LDA #$0F                    ; EC80
    STA $06                     ; EC82
    LDA #$10                    ; EC84
    STA $07                     ; EC86
    JSR SpawnObject             ; EC88
    RTS                         ; EC8B
SpawnObject:
    STX $16                     ; EC8C
    LDX $06                     ; EC8E
LEC90:
    LDA EVTType,X               ; EC90
    CMP #$FF                    ; EC93
    BNE LEC9E                   ; EC95
    JSR InitObject              ; EC97
    LDX $16                     ; EC9A
    SEC                         ; EC9C
    RTS                         ; EC9D
LEC9E:
    INX                         ; EC9E
    CPX $07                     ; EC9F
    BNE LEC90                   ; ECA1
    LDX $16                     ; ECA3
    CLC                         ; ECA5
    RTS                         ; ECA6
InitObject:
    LDY #$00                    ; ECA7
    LDA ($04),Y                 ; ECA9
    STA EVTType,X               ; ECAB
    INY                         ; ECAE
    LDA ($04),Y                 ; ECAF
    STA EVTAction,X             ; ECB1
    INY                         ; ECB4
    LDA ($04),Y                 ; ECB5
    STA $0820,X                 ; ECB7
    INY                         ; ECBA
    LDA ($04),Y                 ; ECBB
    STA EVTAngle,X              ; ECBD
    INY                         ; ECC0
    LDA ($04),Y                 ; ECC1
    STA EVTYPosiL,X             ; ECC3
    INY                         ; ECC6
    LDA ($04),Y                 ; ECC7
    STA $0850,X                 ; ECC9
    INY                         ; ECCC
    LDA ($04),Y                 ; ECCD
    STA EVTXPosiL,X             ; ECCF
    INY                         ; ECD2
    LDA ($04),Y                 ; ECD3
    STA $0880,X                 ; ECD5
    INY                         ; ECD8
    LDA ($04),Y                 ; ECD9
    STA $09D0,X                 ; ECDB
    INY                         ; ECDE
    LDA ($04),Y                 ; ECDF
    STA $08C0,X                 ; ECE1
    INY                         ; ECE4
    LDA ($04),Y                 ; ECE5
    STA $09B0,X                 ; ECE7
    INY                         ; ECEA
    LDA ($04),Y                 ; ECEB
    STA $09C0,X                 ; ECED
    INY                         ; ECF0
    LDA ($04),Y                 ; ECF1
    STA EVTPROBank,X            ; ECF3
    INY                         ; ECF6
    LDA ($04),Y                 ; ECF7
    STA $0AB0,X                 ; ECF9
    INY                         ; ECFC
    LDA ($04),Y                 ; ECFD
    AND #$F0                    ; ECFF
    ASL A                       ; ED01
    STA $0AC0,X                 ; ED02
    LDA ($04),Y                 ; ED05
    AND #$08                    ; ED07
    ORA $0AC0,X                 ; ED09
    ORA #$01                    ; ED0C
    STA $0AC0,X                 ; ED0E
    INY                         ; ED11
    LDA ($04),Y                 ; ED12
    STA $0AD0,X                 ; ED14
    LDA $16                     ; ED17
    STA EVTParent,X             ; ED19
    LDA #$80                    ; ED1C
    STA EVTConvert,X            ; ED1E
    RTS                         ; ED21
    LDA $08F0,X                 ; ED22
    CLC                         ; ED25
    ADC #$01                    ; ED26
    CMP $0900,X                 ; ED28
    BNE LED36                   ; ED2B
    LDA $08D0,X                 ; ED2D
    CLC                         ; ED30
    ADC #$01                    ; ED31
    CMP $08E0,X                 ; ED33
LED36:
    RTS                         ; ED36
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
EmptyRoutine:
; a lone RTS, called by the spawn code at $BDEB (reached from the fixed bank at $E739) just before SpawnObjectSlots1to11
    RTS                         ; ED4A
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD
    .byte $80,$08,$85,$15,$60
    STA $0F                     ; ED60
    AND #$80                    ; ED62
    BEQ LED68                   ; ED64
    LDA #$FF                    ; ED66
LED68:
    STA $0E                     ; ED68
    LDA $08C0,X                 ; ED6A
    AND #$80                    ; ED6D
    CMP #$80                    ; ED6F
    LDA $0A80,X                 ; ED71
    BCC LED79                   ; ED74
    LDA $0A60,X                 ; ED76
LED79:
    CLC                         ; ED79
    ADC EVTYPosiL,X             ; ED7A
    STA $12                     ; ED7D
    LDA $0850,X                 ; ED7F
    ADC #$00                    ; ED82
    STA $13                     ; ED84
    LDA $12                     ; ED86
    CLC                         ; ED88
    ADC $0F                     ; ED89
    STA $12                     ; ED8B
    LDA $13                     ; ED8D
    ADC $0E                     ; ED8F
    STA $13                     ; ED91
    LDA EVTXPosiL,X             ; ED93
    STA $14                     ; ED96
    LDA $0880,X                 ; ED98
    STA $15                     ; ED9B
    RTS                         ; ED9D
    LDA $08C0,X                 ; ED9E
    AND #$80                    ; EDA1
    CMP #$80                    ; EDA3
    LDA $0A60,X                 ; EDA5
    BCC LEDAD                   ; EDA8
    LDA $0A80,X                 ; EDAA
LEDAD:
    STA $0F                     ; EDAD
    LDA EVTYPosiL,X             ; EDAF
    SEC                         ; EDB2
    SBC $0F                     ; EDB3
    STA $12                     ; EDB5
    LDA $0850,X                 ; EDB7
    SBC #$00                    ; EDBA
    STA $13                     ; EDBC
    LDA EVTXPosiL,X             ; EDBE
    STA $14                     ; EDC1
    LDA $0880,X                 ; EDC3
    STA $15                     ; EDC6
    RTS                         ; EDC8
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; EDEF
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA $08C0,X                 ; EE1B
    AND #$80                    ; EE1E
    CMP #$80                    ; EE20
    LDA $0A80,X                 ; EE22
    BCC LEE2A                   ; EE25
    LDA $0A60,X                 ; EE27
LEE2A:
    CLC                         ; EE2A
    ADC EVTYPosiL,X             ; EE2B
    STA $12                     ; EE2E
    LDA $0850,X                 ; EE30
    ADC #$00                    ; EE33
    STA $13                     ; EE35
    LDA $08C0,X                 ; EE37
    AND #$40                    ; EE3A
    CMP #$40                    ; EE3C
    LDA $0A90,X                 ; EE3E
    BCC LEE46                   ; EE41
    LDA $0A70,X                 ; EE43
LEE46:
    CLC                         ; EE46
    ADC EVTXPosiL,X             ; EE47
    STA $14                     ; EE4A
    LDA $0880,X                 ; EE4C
    ADC #$00                    ; EE4F
    STA $15                     ; EE51
    RTS                         ; EE53
    LDA $08C0,X                 ; EE54
    AND #$80                    ; EE57
    CMP #$80                    ; EE59
    LDA $0A80,X                 ; EE5B
    BCC LEE63                   ; EE5E
    LDA $0A60,X                 ; EE60
LEE63:
    CLC                         ; EE63
    ADC EVTYPosiL,X             ; EE64
    STA $12                     ; EE67
    LDA $0850,X                 ; EE69
    ADC #$00                    ; EE6C
    STA $13                     ; EE6E
    LDA $08C0,X                 ; EE70
    AND #$40                    ; EE73
    CMP #$40                    ; EE75
    LDA $0A70,X                 ; EE77
    BCC LEE7F                   ; EE7A
    LDA $0A90,X                 ; EE7C
LEE7F:
    STA $0F                     ; EE7F
    LDA EVTXPosiL,X             ; EE81
    SEC                         ; EE84
    SBC $0F                     ; EE85
    STA $14                     ; EE87
    LDA $0880,X                 ; EE89
    SBC #$00                    ; EE8C
    STA $15                     ; EE8E
    RTS                         ; EE90
    LDA $08C0,X                 ; EE91
    AND #$80                    ; EE94
    CMP #$80                    ; EE96
    LDA $0A60,X                 ; EE98
    BCC LEEA0                   ; EE9B
    LDA $0A80,X                 ; EE9D
LEEA0:
    STA $0F                     ; EEA0
    LDA EVTYPosiL,X             ; EEA2
    SEC                         ; EEA5
    SBC $0F                     ; EEA6
    STA $12                     ; EEA8
    LDA $0850,X                 ; EEAA
    SBC #$00                    ; EEAD
    STA $13                     ; EEAF
    LDA $08C0,X                 ; EEB1
    AND #$40                    ; EEB4
    CMP #$40                    ; EEB6
    LDA $0A90,X                 ; EEB8
    BCC LEEC0                   ; EEBB
    LDA $0A70,X                 ; EEBD
LEEC0:
    CLC                         ; EEC0
    ADC EVTXPosiL,X             ; EEC1
    STA $14                     ; EEC4
    LDA $0880,X                 ; EEC6
    ADC #$00                    ; EEC9
    STA $15                     ; EECB
    RTS                         ; EECD
    LDA $08C0,X                 ; EECE
    AND #$80                    ; EED1
    CMP #$80                    ; EED3
    LDA $0A60,X                 ; EED5
    BCC LEEDD                   ; EED8
    LDA $0A80,X                 ; EEDA
LEEDD:
    STA $0F                     ; EEDD
    LDA EVTYPosiL,X             ; EEDF
    SEC                         ; EEE2
    SBC $0F                     ; EEE3
    STA $12                     ; EEE5
    LDA $0850,X                 ; EEE7
    SBC #$00                    ; EEEA
    STA $13                     ; EEEC
    LDA $08C0,X                 ; EEEE
    AND #$40                    ; EEF1
    CMP #$40                    ; EEF3
    LDA $0A70,X                 ; EEF5
    BCC LEEFD                   ; EEF8
    LDA $0A90,X                 ; EEFA
LEEFD:
    STA $0F                     ; EEFD
    LDA EVTXPosiL,X             ; EEFF
    SEC                         ; EF02
    SBC $0F                     ; EF03
    STA $14                     ; EF05
    LDA $0880,X                 ; EF07
    SBC #$00                    ; EF0A
    STA $15                     ; EF0C
    RTS                         ; EF0E
    .byte $A9,$00,$85,$0E,$20,$1C,$EF,$B0,$03,$20,$1A,$F0,$60
    LDA $0BE0,X                 ; EF1C
    CMP #$FF                    ; EF1F
    BNE LEF25                   ; EF21
    CLC                         ; EF23
    RTS                         ; EF24
LEF25:
    TAY                         ; EF25
    LDA $09D0,Y                 ; EF26
    AND #$30                    ; EF29
    BNE LEF2F                   ; EF2B
    CLC                         ; EF2D
    RTS                         ; EF2E
LEF2F:
    LDA $08C0,Y                 ; EF2F
    AND #$80                    ; EF32
    CMP #$80                    ; EF34
    LDA $0BC0,Y                 ; EF36
    BCC LEF3E                   ; EF39
    LDA $0BA0,Y                 ; EF3B
LEF3E:
    CLC                         ; EF3E
    ADC EVTYPosiL,Y             ; EF3F
    CLC                         ; EF42
    SBC $13                     ; EF43
    BCS LEF49                   ; EF45
    CLC                         ; EF47
    RTS                         ; EF48
LEF49:
    LDA $08C0,Y                 ; EF49
    AND #$80                    ; EF4C
    CMP #$80                    ; EF4E
    LDA $0BA0,Y                 ; EF50
    BCC LEF58                   ; EF53
    LDA $0BC0,Y                 ; EF55
LEF58:
    EOR #$FF                    ; EF58
    CLC                         ; EF5A
    ADC #$01                    ; EF5B
    CLC                         ; EF5D
    ADC EVTYPosiL,Y             ; EF5E
    SEC                         ; EF61
    SBC $13                     ; EF62
    BCC LEF68                   ; EF64
    CLC                         ; EF66
    RTS                         ; EF67
LEF68:
    EOR #$FF                    ; EF68
    CLC                         ; EF6A
    ADC #$01                    ; EF6B
    LSR A                       ; EF6D
    LSR A                       ; EF6E
    LSR A                       ; EF6F
    STA $07                     ; EF70
    LDA $08C0,Y                 ; EF72
    AND #$40                    ; EF75
    CMP #$40                    ; EF77
    LDA $0BD0,Y                 ; EF79
    BCC LEF81                   ; EF7C
    LDA $0BB0,Y                 ; EF7E
LEF81:
    CLC                         ; EF81
    ADC EVTXPosiL,Y             ; EF82
    CLC                         ; EF85
    SBC $12                     ; EF86
    BCS LEF8C                   ; EF88
    CLC                         ; EF8A
    RTS                         ; EF8B
LEF8C:
    LDA $08C0,Y                 ; EF8C
    AND #$40                    ; EF8F
    CMP #$40                    ; EF91
    LDA $0BB0,Y                 ; EF93
    BCC LEF9B                   ; EF96
    LDA $0BC0,Y                 ; EF98
LEF9B:
    EOR #$FF                    ; EF9B
    CLC                         ; EF9D
    ADC #$01                    ; EF9E
    CLC                         ; EFA0
    ADC EVTXPosiL,Y             ; EFA1
    SEC                         ; EFA4
    SBC $12                     ; EFA5
    BCC LEFAB                   ; EFA7
    CLC                         ; EFA9
    RTS                         ; EFAA
LEFAB:
    EOR #$FF                    ; EFAB
    CLC                         ; EFAD
    ADC #$01                    ; EFAE
    LSR A                       ; EFB0
    LSR A                       ; EFB1
    LSR A                       ; EFB2
    STA $06                     ; EFB3
    LDA $0BA0,Y                 ; EFB5
    CLC                         ; EFB8
    ADC $0BC0,Y                 ; EFB9
    LSR A                       ; EFBC
    LSR A                       ; EFBD
    LSR A                       ; EFBE
    STA $0F                     ; EFBF
    LDA $08C0,Y                 ; EFC1
    AND #$80                    ; EFC4
    BEQ LEFCF                   ; EFC6
    LDA $0F                     ; EFC8
    CLC                         ; EFCA
    SBC $07                     ; EFCB
    STA $07                     ; EFCD
LEFCF:
    LDA $0BB0,Y                 ; EFCF
    CLC                         ; EFD2
    ADC $0BD0,Y                 ; EFD3
    LSR A                       ; EFD6
    LSR A                       ; EFD7
    LSR A                       ; EFD8
    STA $0E                     ; EFD9
    LDA $08C0,Y                 ; EFDB
    AND #$40                    ; EFDE
    BEQ LEFE9                   ; EFE0
    LDA $0E                     ; EFE2
    CLC                         ; EFE4
    SBC $06                     ; EFE5
    STA $06                     ; EFE7
LEFE9:
    LDA $07                     ; EFE9
    BEQ LEFF8                   ; EFEB
    LDA $06                     ; EFED
    CLC                         ; EFEF
    ADC $0E                     ; EFF0
    STA $06                     ; EFF2
    DEC $07                     ; EFF4
    BNE LEFE9                   ; EFF6
LEFF8:
    LDA EVTPROBank,Y            ; EFF8
    STA Addr8000Bank            ; EFFB
    JSR MapRom8000              ; EFFD
    LDA $0A40,Y                 ; F000
    STA $04                     ; F003
    LDA $0A50,Y                 ; F005
    STA $05                     ; F008
    LDY $06                     ; F00A
    LDA ($04),Y                 ; F00C
    STA $0E                     ; F00E
    LDA EVTPROBank,X            ; F010
    STA Addr8000Bank            ; F013
    JSR MapRom8000              ; F015
    SEC                         ; F018
    RTS                         ; F019
    .byte $A5,$81,$85,$30,$20,$2A,$E2,$A5,$13,$85,$00,$A5,$6F,$85,$01,$20
    .byte $9A,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$78,$85,$04,$C8,$B1,$78
    .byte $85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65
    .byte $0F,$A8,$B1,$04,$85,$0E,$60,$A9,$00,$20,$60,$ED,$20,$0F,$EF,$A5
    .byte $0E,$29,$07,$20,$E9,$E1,$9A,$F0,$79,$F1,$83,$F1,$85,$F1,$A0,$F1
    .byte $A9,$F8,$20,$60,$ED,$20,$0F,$EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15
    .byte $BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69,$FF,$9D,$50
    .byte $08,$20,$85,$F1,$60,$A9,$F8,$20,$60,$ED,$20,$0F,$EF,$A5,$0E,$29
    .byte $07,$C9,$04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50
    .byte $08,$69,$FF,$9D,$50,$08,$20,$A0,$F1,$60,$A9,$08,$20,$60,$ED,$20
    .byte $0F,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$15,$BD,$40,$08,$18,$69,$08
    .byte $9D,$40,$08,$BD,$50,$08,$69,$00,$9D,$50,$08,$20,$79,$F1,$60,$A9
    .byte $08,$20,$60,$ED,$20,$0F,$EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD
    .byte $40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69,$00,$9D,$50,$08
    .byte $20,$85,$F1,$60,$A9,$08,$20,$60,$ED,$20,$0F,$EF,$A5,$0E,$29,$07
    .byte $C9,$04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08
    .byte $69,$00,$9D,$50,$08,$20,$A0,$F1,$60,$20,$1B,$EE,$20,$0F,$EF,$A5
    .byte $0E,$29,$07,$C9,$01,$D0,$04,$20,$79,$F1,$60,$20,$54,$EE,$20,$0F
    .byte $EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$79,$F1,$60,$18,$60
    LDA EVTYPosiL,X             ; F179
    AND #$F8                    ; F17C
    STA EVTYPosiL,X             ; F17E
    SEC                         ; F181
    RTS                         ; F182
    .byte $18,$60
    LDA EVTXPosiL,X             ; F185
    AND #$07                    ; F188
    STA $10                     ; F18A
    LDA EVTYPosiL,X             ; F18C
    AND #$F8                    ; F18F
    STA $11                     ; F191
    LDA $11                     ; F193
    CLC                         ; F195
    ADC #$07                    ; F196
    SEC                         ; F198
    SBC $10                     ; F199
    STA EVTYPosiL,X             ; F19B
    SEC                         ; F19E
    RTS                         ; F19F
    LDA EVTXPosiL,X             ; F1A0
    AND #$07                    ; F1A3
    STA $10                     ; F1A5
    LDA EVTYPosiL,X             ; F1A7
    AND #$F8                    ; F1AA
    STA $11                     ; F1AC
    LDA $11                     ; F1AE
    CLC                         ; F1B0
    ADC #$00                    ; F1B1
    CLC                         ; F1B3
    ADC $10                     ; F1B4
    STA EVTYPosiL,X             ; F1B6
    SEC                         ; F1B9
    RTS                         ; F1BA
    .byte $BD,$20,$0B,$C9,$80,$B0,$16,$20,$1B,$EE,$20,$0F,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$C4,$EB,$20,$A6,$EB,$38,$60,$20,$54,$EE
    .byte $20,$0F,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$C4,$EB,$20,$A6
    .byte $EB,$38,$60,$18,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F1F0
    AND #$01                    ; F1F2
    BEQ LF209                   ; F1F4
    LDA PadHeld                 ; F1F6
    AND #$FD                    ; F1F8
    ORA #$01                    ; F1FA
    STA PadHeld                 ; F1FC
    LDA EVTConvert,X            ; F1FE
    AND #$FD                    ; F201
    ORA #$01                    ; F203
    STA EVTConvert,X            ; F205
    RTS                         ; F208
LF209:
    LDA PadHeld                 ; F209
    AND #$02                    ; F20B
    BEQ LF221                   ; F20D
    LDA PadHeld                 ; F20F
    AND #$FD                    ; F211
    ORA #$01                    ; F213
    STA PadHeld                 ; F215
    LDA EVTConvert,X            ; F217
    AND #$FE                    ; F21A
    ORA #$02                    ; F21C
    STA EVTConvert,X            ; F21E
LF221:
    RTS                         ; F221
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F222
    AND #$01                    ; F225
    BEQ LF23C                   ; F227
    LDA EVTConvert,X            ; F229
    AND #$FE                    ; F22C
    STA EVTConvert,X            ; F22E
    LDA $08C0,X                 ; F231
    AND #$BF                    ; F234
    AND #$FD                    ; F236
    STA $08C0,X                 ; F238
    RTS                         ; F23B
LF23C:
    LDA EVTConvert,X            ; F23C
    AND #$02                    ; F23F
    BEQ LF255                   ; F241
    LDA EVTConvert,X            ; F243
    AND #$FD                    ; F246
    STA EVTConvert,X            ; F248
    LDA $08C0,X                 ; F24B
    ORA #$40                    ; F24E
    ORA #$02                    ; F250
    STA $08C0,X                 ; F252
LF255:
    RTS                         ; F255
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$7A,$F2,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$A8,$F2,$20,$DE,$F2,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$14,$F3,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$1B,$EE,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$C4,$EB,$20,$A6,$EB,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$54,$EE,$A5,$12,$C9,$08,$B0,$06,$20,$C4,$EB,$20,$A6
    .byte $EB,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0AF0,X                 ; F2A8
    CMP #$80                    ; F2AB
    BCS LF2C2                   ; F2AD
    LDA $80                     ; F2AF
    AND #$04                    ; F2B1
    BEQ LF2BC                   ; F2B3
    LDA EVTYPosiL,X             ; F2B5
    CMP #$78                    ; F2B8
    BCS LF2C2                   ; F2BA
LF2BC:
    LDA #$00                    ; F2BC
    STA $0AF0,X                 ; F2BE
    RTS                         ; F2C1
LF2C2:
    LDA $0AF0,X                 ; F2C2
    CMP #$80                    ; F2C5
    BCC LF2DD                   ; F2C7
    LDA $80                     ; F2C9
    AND #$08                    ; F2CB
    BEQ LF2D8                   ; F2CD
    LDA EVTYPosiL,X             ; F2CF
    CMP #$78                    ; F2D2
    BEQ LF2DD                   ; F2D4
    BCC LF2DD                   ; F2D6
LF2D8:
    LDA #$00                    ; F2D8
    STA $0AF0,X                 ; F2DA
LF2DD:
    RTS                         ; F2DD
    .byte $BD,$20,$0B,$C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$70,$08
    .byte $C9,$80,$B0,$06,$A9,$00,$9D,$20,$0B,$60,$BD,$20,$0B,$C9,$80,$90
    .byte $14,$A5,$80,$29,$02,$F0,$09,$BD,$70,$08,$C9,$80,$F0,$07,$90,$05
    .byte $A9,$00,$9D,$20,$0B,$60,$A5,$80,$29,$04,$F0,$13,$BD,$40,$08,$38
    .byte $E5,$7E,$C9,$78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5
    .byte $80,$29,$08,$F0,$11,$BD,$40,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5
    .byte $7E,$38,$E9,$01,$85,$7E,$A5,$80,$29,$04,$F0,$13,$BD,$70,$08,$38
    .byte $E5,$7F,$C9,$80,$F0,$09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5
    .byte $80,$29,$02,$F0,$11,$BD,$70,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5
    .byte $7F,$38,$E9,$01,$85,$7F,$60,$20,$A6,$EB,$A5,$36,$29,$01,$F0,$12
    .byte $A9,$00,$9D,$40,$09,$A9,$01,$9D,$50,$09,$A9,$00,$9D,$60,$09,$20
    .byte $22,$F2,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0920,X                 ; F391
    AND #$80                    ; F394
    BEQ LF3C1                   ; F396
    LDA EVTYPosiL,X             ; F398
    SEC                         ; F39B
    SBC #$18                    ; F39C
    CMP #$08                    ; F39E
    BCS LF3AB                   ; F3A0
    LDA #$00                    ; F3A2
    STA $0920,X                 ; F3A4
    STA $0930,X                 ; F3A7
    RTS                         ; F3AA
LF3AB:
    LDA PadHeld                 ; F3AB
    AND #$80                    ; F3AD
    BNE LF3B9                   ; F3AF
    LDA #$00                    ; F3B1
    STA $0920,X                 ; F3B3
    STA $0930,X                 ; F3B6
LF3B9:
    RTS                         ; F3B9
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF3C1:
    LDA $0920,X                 ; F3C1
    CMP #$07                    ; F3C4
    BCC LF3CD                   ; F3C6
    LDA #$00                    ; F3C8
    STA $0910,X                 ; F3CA
LF3CD:
    RTS                         ; F3CD
DrawObjects:
    LDA NMIFlag                 ; F3CE
    ORA #$20                    ; F3D0
    STA NMIFlag                 ; F3D2
    LDX #$00                    ; F3D4
    STX $16                     ; F3D6
LF3D8:
    LDX $16                     ; F3D8
    LDA EVTConvert,X            ; F3DA
    AND #$C0                    ; F3DD
    BEQ LF432                   ; F3DF
    LDA $08B0,X                 ; F3E1
    CMP #$FF                    ; F3E4
    BEQ LF432                   ; F3E6
    LDA EVTSpeed,X              ; F3E8
    AND #$80                    ; F3EB
    BNE LF40F                   ; F3ED
    LDA EVTYPosiL,X             ; F3EF
    SEC                         ; F3F2
    SBC $8C                     ; F3F3
    STA EVTDispY,X              ; F3F5
    LDA $0850,X                 ; F3F8
    SBC $8D                     ; F3FB
    BNE LF432                   ; F3FD
    LDA EVTXPosiL,X             ; F3FF
    SEC                         ; F402
    SBC $8E                     ; F403
    STA EVTDispX,X              ; F405
    LDA $0880,X                 ; F408
    SBC $8F                     ; F40B
    BNE LF432                   ; F40D
LF40F:
    LDA EVTDispY,X              ; F40F
    STA $0506                   ; F412
    LDA EVTDispX,X              ; F415
    STA $0508                   ; F418
    LDA $08C0,X                 ; F41B
    STA $050B                   ; F41E
    LDA $0AC0,X                 ; F421
    STA $0510                   ; F424
    LDA $0AB0,X                 ; F427
    STA Addr8000Bank            ; F42A
    JSR MapRom8000              ; F42C
    JSR DrawObject              ; F42F
LF432:
    LDX $16                     ; F432
    INX                         ; F434
    STX $16                     ; F435
    CPX #$10                    ; F437
    BNE LF3D8                   ; F439
    LDA NMIFlag                 ; F43B
    AND #$DF                    ; F43D
    STA NMIFlag                 ; F43F
    RTS                         ; F441
DrawObject:
    LDA $08B0,X                 ; F442
    ASL A                       ; F445
    TAY                         ; F446
    LDA $8001,Y                 ; F447
    STA $04                     ; F44A
    LDA $8002,Y                 ; F44C
    STA $05                     ; F44F
    BCC LF45D                   ; F451
    LDA $8101,Y                 ; F453
    STA $04                     ; F456
    LDA $8102,Y                 ; F458
    STA $05                     ; F45B
LF45D:
    LDA $09D0,X                 ; F45D
    AND #$80                    ; F460
    BEQ LF475                   ; F462
    JSR SetObjectChrBanks       ; F464
    JSR SetObjectPalettes       ; F467
    JSR SetObjectHitbox         ; F46A
    LDA $09D0,X                 ; F46D
    AND #$7F                    ; F470
    STA $09D0,X                 ; F472
LF475:
    JSR DrawObjectSprites       ; F475
    RTS                         ; F478
SetObjectHitbox:
    LDY #$0A                    ; F479
    LDA ($04),Y                 ; F47B
    STA $0A60,X                 ; F47D
    INY                         ; F480
    LDA ($04),Y                 ; F481
    STA $0A70,X                 ; F483
    INY                         ; F486
    LDA ($04),Y                 ; F487
    STA $0A80,X                 ; F489
    INY                         ; F48C
    LDA ($04),Y                 ; F48D
    STA $0A90,X                 ; F48F
    INY                         ; F492
    LDA ($04),Y                 ; F493
    STA $0BA0,X                 ; F495
    INY                         ; F498
    LDA ($04),Y                 ; F499
    STA $0BB0,X                 ; F49B
    INY                         ; F49E
    LDA ($04),Y                 ; F49F
    STA $0BC0,X                 ; F4A1
    INY                         ; F4A4
    LDA ($04),Y                 ; F4A5
    STA $0BD0,X                 ; F4A7
    RTS                         ; F4AA
SetObjectChrBanks:
    LDY #$00                    ; F4AB
    LDA ($04),Y                 ; F4AD
    STA $00                     ; F4AF
    INY                         ; F4B1
    LDA ($04),Y                 ; F4B2
    STA $01                     ; F4B4
    LSR $01                     ; F4B6
    ROR $00                     ; F4B8
    LSR $01                     ; F4BA
    ROR $00                     ; F4BC
    LSR $01                     ; F4BE
    ROR $00                     ; F4C0
    LSR $01                     ; F4C2
    ROR $00                     ; F4C4
    LSR $01                     ; F4C6
    ROR $00                     ; F4C8
    LSR $01                     ; F4CA
    ROR $00                     ; F4CC
    LDA Reg2010_Shadow          ; F4CE
    AND #$08                    ; F4D0
    BEQ LF4DF                   ; F4D2
    LDA LaunchChrBase           ; F4D4
    ASL A                       ; F4D6
    CLC                         ; F4D7
    .byte $69,$01,$18,$65,$00,$85,$00
LF4DF:
    LDA Reg2010_Shadow          ; F4DF
    AND #$08                    ; F4E1
    BNE LF4F3                   ; F4E3
    LDA LaunchChrBase           ; F4E5
    ASL A                       ; F4E7
    CLC                         ; F4E8
    ADC #$01                    ; F4E9
    ASL A                       ; F4EB
    ASL A                       ; F4EC
    ASL A                       ; F4ED
    CLC                         ; F4EE
    ADC $00                     ; F4EF
    STA $00                     ; F4F1
LF4F3:
    LDA $0510                   ; F4F3
    AND #$07                    ; F4F6
    STA $01                     ; F4F8
    LDA $0510                   ; F4FA
    AND #$F0                    ; F4FD
    LSR A                       ; F4FF
    LSR A                       ; F500
    LSR A                       ; F501
    LSR A                       ; F502
    LSR A                       ; F503
    LSR A                       ; F504
    TAY                         ; F505
LF506:
    LDA $00                     ; F506
    STA a:ChrBank1000,Y         ; F508
    INY                         ; F50B
    TYA                         ; F50C
    AND #$03                    ; F50D
    TAY                         ; F50F
    INC $00                     ; F510
    DEC $01                     ; F512
    BNE LF506                   ; F514
    RTS                         ; F516
SetObjectPalettes:
    LDX #$00                    ; F517
    LDY #$02                    ; F519
    STY $03                     ; F51B
SetObjectPalettesNext:
    LDY $03                     ; F51D
    LDA ($04),Y                 ; F51F
    STA $00                     ; F521
    INY                         ; F523
    LDA ($04),Y                 ; F524
    STA $01                     ; F526
    INY                         ; F528
    STY $03                     ; F529
    LDA $00                     ; F52B
    ORA $01                     ; F52D
    BNE LF534                   ; F52F
    JMP LF5C3                   ; F531
LF534:
    LDA $03                     ; F534
    SEC                         ; F536
    SBC #$04                    ; F537
    ASL A                       ; F539
    CLC                         ; F53A
    ADC #$10                    ; F53B
    TAX                         ; F53D
    LDY #$00                    ; F53E
    INY                         ; F540
    INX                         ; F541
    LDA ($00),Y                 ; F542
    INY                         ; F544
    STA PaletteBuffer,X         ; F545
    INX                         ; F548
    LDA ($00),Y                 ; F549
    INY                         ; F54B
    STA PaletteBuffer,X         ; F54C
    INX                         ; F54F
    LDA ($00),Y                 ; F550
    INY                         ; F552
    STA PaletteBuffer,X         ; F553
    INX                         ; F556
    TXA                         ; F557
    SEC                         ; F558
    SBC #$04                    ; F559
    CLC                         ; F55B
    ADC #$20                    ; F55C
    TAX                         ; F55E
    LDA ($00),Y                 ; F55F
    INY                         ; F561
    STA PaletteBuffer,X         ; F562
    INX                         ; F565
    LDA ($00),Y                 ; F566
    INY                         ; F568
    STA PaletteBuffer,X         ; F569
    INX                         ; F56C
    LDA ($00),Y                 ; F56D
    INY                         ; F56F
    STA PaletteBuffer,X         ; F570
    INX                         ; F573
    LDA ($00),Y                 ; F574
    INY                         ; F576
    STA PaletteBuffer,X         ; F577
    INX                         ; F57A
    TXA                         ; F57B
    SEC                         ; F57C
    SBC #$04                    ; F57D
    CLC                         ; F57F
    ADC #$20                    ; F580
    TAX                         ; F582
    LDA ($00),Y                 ; F583
    INY                         ; F585
    STA PaletteBuffer,X         ; F586
    INX                         ; F589
    LDA ($00),Y                 ; F58A
    INY                         ; F58C
    STA PaletteBuffer,X         ; F58D
    INX                         ; F590
    LDA ($00),Y                 ; F591
    INY                         ; F593
    STA PaletteBuffer,X         ; F594
    INX                         ; F597
    LDA ($00),Y                 ; F598
    INY                         ; F59A
    STA PaletteBuffer,X         ; F59B
    INX                         ; F59E
    TXA                         ; F59F
    SEC                         ; F5A0
    SBC #$04                    ; F5A1
    CLC                         ; F5A3
    ADC #$20                    ; F5A4
    TAX                         ; F5A6
    LDA ($00),Y                 ; F5A7
    INY                         ; F5A9
    STA PaletteBuffer,X         ; F5AA
    INX                         ; F5AD
    LDA ($00),Y                 ; F5AE
    INY                         ; F5B0
    STA PaletteBuffer,X         ; F5B1
    INX                         ; F5B4
    LDA ($00),Y                 ; F5B5
    INY                         ; F5B7
    STA PaletteBuffer,X         ; F5B8
    INX                         ; F5BB
    LDA ($00),Y                 ; F5BC
    INY                         ; F5BE
    STA PaletteBuffer,X         ; F5BF
    INX                         ; F5C2
LF5C3:
    LDY $03                     ; F5C3
    CPY #$0A                    ; F5C5
    BEQ LF5CC                   ; F5C7
    JMP SetObjectPalettesNext   ; F5C9
LF5CC:
    LDX $16                     ; F5CC
    RTS                         ; F5CE
DrawObjectSprites:
    LDY #$13                    ; F5CF
    LDA ($04),Y                 ; F5D1
    STA $06                     ; F5D3
    INY                         ; F5D5
LF5D6:
    LDX $38                     ; F5D6
    LDA ($04),Y                 ; F5D8
    CLC                         ; F5DA
    ADC $0506                   ; F5DB
    STA OAMBuffer,X             ; F5DE
    INY                         ; F5E1
    LDA ($04),Y                 ; F5E2
    CLC                         ; F5E4
    ADC $0508                   ; F5E5
    STA $0203,X                 ; F5E8
    INY                         ; F5EB
    LDA $0510                   ; F5EC
    AND #$F0                    ; F5EF
    CLC                         ; F5F1
    ADC ($04),Y                 ; F5F2
    STA $0201,X                 ; F5F4
    INY                         ; F5F7
    LDA $050B                   ; F5F8
    AND #$21                    ; F5FB
    EOR ($04),Y                 ; F5FD
    STA $0202,X                 ; F5FF
    INY                         ; F602
    LDA $0508                   ; F603
    SEC                         ; F606
    SBC $0203,X                 ; F607
    BCS LF60E                   ; F60A
    EOR #$FF                    ; F60C
LF60E:
    CMP #$80                    ; F60E
    BCC LF617                   ; F610
    LDA #$F4                    ; F612
    STA OAMBuffer,X             ; F614
LF617:
    LDA $38                     ; F617
    CLC                         ; F619
    ADC #$C4                    ; F61A
    STA $38                     ; F61C
    DEC $06                     ; F61E
    BNE LF5D6                   ; F620
    RTS                         ; F622
ClrACTFun:
    LDA #$F8                    ; F623
    STA OAMBuffer               ; F625
    STA $0204                   ; F628
    STA $0208                   ; F62B
    STA $020C                   ; F62E
    STA $0210                   ; F631
    STA $0214                   ; F634
    STA $0218                   ; F637
    STA $021C                   ; F63A
    STA $0220                   ; F63D
    STA $0224                   ; F640
    STA $0228                   ; F643
    STA $022C                   ; F646
    STA $0230                   ; F649
    STA $0234                   ; F64C
    STA $0238                   ; F64F
    STA $023C                   ; F652
    STA $0240                   ; F655
    STA $0244                   ; F658
    STA $0248                   ; F65B
    STA $024C                   ; F65E
    STA $0250                   ; F661
    STA $0254                   ; F664
    STA $0258                   ; F667
    STA $025C                   ; F66A
    STA $0260                   ; F66D
    STA $0264                   ; F670
    STA $0268                   ; F673
    STA $026C                   ; F676
    STA $0270                   ; F679
    STA $0274                   ; F67C
    STA $0278                   ; F67F
    STA $027C                   ; F682
    STA $0280                   ; F685
    STA $0284                   ; F688
    STA $0288                   ; F68B
    STA $028C                   ; F68E
    STA $0290                   ; F691
    STA $0294                   ; F694
    STA $0298                   ; F697
    STA $029C                   ; F69A
    STA $02A0                   ; F69D
    STA $02A4                   ; F6A0
    STA $02A8                   ; F6A3
    STA $02AC                   ; F6A6
    STA $02B0                   ; F6A9
    STA $02B4                   ; F6AC
    STA $02B8                   ; F6AF
    STA $02BC                   ; F6B2
    STA $02C0                   ; F6B5
    STA $02C4                   ; F6B8
    STA $02C8                   ; F6BB
    STA $02CC                   ; F6BE
    STA $02D0                   ; F6C1
    STA $02D4                   ; F6C4
    STA $02D8                   ; F6C7
    STA $02DC                   ; F6CA
    STA $02E0                   ; F6CD
    STA $02E4                   ; F6D0
    STA $02E8                   ; F6D3
    STA $02EC                   ; F6D6
    STA $02F0                   ; F6D9
    STA $02F4                   ; F6DC
    STA $02F8                   ; F6DF
    STA $02FC                   ; F6E2
    LDA $38                     ; F6E5
    CLC                         ; F6E7
    ADC #$4C                    ; F6E8
    STA $38                     ; F6EA
    RTS                         ; F6EC
DrawSpriteByIndex:
    ASL A                       ; F6ED
    TAY                         ; F6EE
    LDA $8001,Y                 ; F6EF
    STA $04                     ; F6F2
    LDA $8002,Y                 ; F6F4
    STA $05                     ; F6F7
    BCC LF705                   ; F6F9
    LDA $8101,Y                 ; F6FB
    STA $04                     ; F6FE
    LDA $8102,Y                 ; F700
    STA $05                     ; F703
LF705:
    JSR DrawObjectSprites       ; F705
    RTS                         ; F708
    .byte $20,$16,$F7,$20,$1E,$F7,$20,$26,$F7,$20,$2E,$F7,$60,$A0,$00,$A2
    .byte $00,$20,$36,$F7,$60,$A0,$10,$A2,$04,$20,$36,$F7,$60,$A0,$20,$A2
    .byte $08,$20,$36,$F7,$60,$A0,$30,$A2,$0C,$20,$36,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F736
    STA $0410,X                 ; F738
    INY                         ; F73B
    LDA ($04),Y                 ; F73C
    STA $0411,X                 ; F73E
    INY                         ; F741
    LDA ($04),Y                 ; F742
    STA $0412,X                 ; F744
    INY                         ; F747
    LDA ($04),Y                 ; F748
    STA $0413,X                 ; F74A
    INY                         ; F74D
    LDA ($04),Y                 ; F74E
    STA $0430,X                 ; F750
    INY                         ; F753
    LDA ($04),Y                 ; F754
    STA $0431,X                 ; F756
    INY                         ; F759
    LDA ($04),Y                 ; F75A
    STA $0432,X                 ; F75C
    INY                         ; F75F
    LDA ($04),Y                 ; F760
    STA $0433,X                 ; F762
    INY                         ; F765
    LDA ($04),Y                 ; F766
    STA $0450,X                 ; F768
    INY                         ; F76B
    LDA ($04),Y                 ; F76C
    STA $0451,X                 ; F76E
    INY                         ; F771
    LDA ($04),Y                 ; F772
    STA $0452,X                 ; F774
    INY                         ; F777
    LDA ($04),Y                 ; F778
    STA $0453,X                 ; F77A
    INY                         ; F77D
    LDA ($04),Y                 ; F77E
    STA $0470,X                 ; F780
    INY                         ; F783
    LDA ($04),Y                 ; F784
    STA $0471,X                 ; F786
    INY                         ; F789
    LDA ($04),Y                 ; F78A
    STA $0472,X                 ; F78C
    INY                         ; F78F
    LDA ($04),Y                 ; F790
    STA $0473,X                 ; F792
    LDA PaletteBuffer,X         ; F795
    STA $0410,X                 ; F798
    RTS                         ; F79B
ProMain:
    CLD                         ; F79C
    SEI                         ; F79D
    LDX #$FF                    ; F79E
    TXS                         ; F7A0
    LDA #$00                    ; F7A1
    STA PPUCTRL                 ; F7A3
    STA PPUMASK                 ; F7A6
    STA PPUSCROLL               ; F7A9
    STA PPUSCROLL               ; F7AC
    STA VT_TIMER_IRQOFF         ; F7AF
    LDX #$02                    ; F7B2
LF7B4:
    BIT PPUSTATUS               ; F7B4
    BPL LF7B4                   ; F7B7
LF7B9:
    BIT PPUSTATUS               ; F7B9
    BMI LF7B9                   ; F7BC
    DEX                         ; F7BE
    BNE LF7B4                   ; F7BF
    LDA #$C0                    ; F7C1
    STA JOY2                    ; F7C3
    LDX #$00                    ; F7C6
    LDA #$3F                    ; F7C8
    STA PPUADDR                 ; F7CA
    LDA #$00                    ; F7CD
    STA PPUADDR                 ; F7CF
LF7D2:
    LDA #$3F                    ; F7D2
    STA PPUDATA                 ; F7D4
    DEX                         ; F7D7
    BNE LF7D2                   ; F7D8
    LDA #$20                    ; F7DA
    STA PPUADDR                 ; F7DC
    LDA #$00                    ; F7DF
    STA PPUADDR                 ; F7E1
    LDX #$00                    ; F7E4
    LDY #$00                    ; F7E6
LF7E8:
    LDA #$00                    ; F7E8
    STA PPUDATA                 ; F7EA
    INY                         ; F7ED
    BNE LF7E8                   ; F7EE
    INX                         ; F7F0
    CPX #$10                    ; F7F1
    BNE LF7E8                   ; F7F3
    LDA #$00                    ; F7F5
    LDX #$00                    ; F7F7
LF7F9:
    STA $00,X                   ; F7F9
    STA OAMBuffer,X             ; F7FB
    STA VramQueue,X             ; F7FE
    STA PaletteBuffer,X         ; F801
    STA $0500,X                 ; F804
    STA $0600,X                 ; F807
    STA $0700,X                 ; F80A
    INX                         ; F80D
    BNE LF7F9                   ; F80E
    LDA $01FD                   ; F810
    STA Reg2018_Shadow          ; F813
    LDA $01FE                   ; F815
    STA LaunchChrBase           ; F818
    LDA $01FF                   ; F81A
    STA LaunchSubGame           ; F81D
    LDA #$00                    ; F81F
    STA SND_CHN                 ; F821
    LDA #<NMIAPPFun             ; F824
    STA NMIFunPtr               ; F826
    LDA #>NMIAPPFun             ; F828
    STA $3D                     ; F82A
    LDA #<LF9D6                 ; F82C
    STA IRQFunPtr               ; F82E
    LDA #>LF9D6                 ; F830
    STA $3B                     ; F832
    LDA #$00                    ; F834
    STA IRQEnable               ; F836
    LDA #$FF                    ; F838
    STA PortC000Val             ; F83A
    LDA #$80                    ; F83C
    STA PPUCTRL                 ; F83E
    LDA #$1E                    ; F841
    STA PPUMASK                 ; F843
    CLI                         ; F846
PM_L0:
    LDA NMIFlag                 ; F847
    ORA #$80                    ; F849
    STA NMIFlag                 ; F84B
    JSR ClrACTFun               ; F84D
    JSR BiosKeyFun              ; F850
    JSR AllEVTCVTFun            ; F853
    JSR AllEVTPosiFun           ; F856
    JSR SpawnMapObjects         ; F859
    JSR RunStateMachine         ; F85C
    JSR CheckPlayerHitsSlots1to11; F85F
    JSR CheckSlots1to11HitSlot13; F862
    JSR PlayerRunFun            ; F865
    JSR AllEVTRunFunFrom1       ; F868
    JSR AllEVTActFunBanked      ; F86B
    JSR ClearHitFlags           ; F86E
    JSR DrawObjects             ; F871
    LDA NMIFlag                 ; F874
    AND #$7F                    ; F876
    STA NMIFlag                 ; F878
    JSR WaitNMI                 ; F87A
    JMP PM_L0                   ; F87D
AllEVTCVTFun:
    LDX #$00                    ; F880
LF882:
    LDA EVTConvert,X            ; F882
    AND #$80                    ; F885
    BEQ LF894                   ; F887
    LDA EVTPROBank,X            ; F889
    STA AddrA000Bank            ; F88C
    JSR MapRomA000              ; F88E
    JSR EVTCVTFun               ; F891
LF894:
    INX                         ; F894
    CPX #$10                    ; F895
    BNE LF882                   ; F897
    RTS                         ; F899
AllEVTPosiFun:
    LDX #$00                    ; F89A
LF89C:
    LDA EVTConvert,X            ; F89C
    AND #$40                    ; F89F
    BEQ LF8A6                   ; F8A1
    JSR EVTPosiFun              ; F8A3
LF8A6:
    INX                         ; F8A6
    CPX #$10                    ; F8A7
    BNE LF89C                   ; F8A9
    RTS                         ; F8AB
PlayerRunFun:
    LDX #$00                    ; F8AC
LF8AE:
    LDA EVTConvert,X            ; F8AE
    AND #$40                    ; F8B1
    BEQ LF8C0                   ; F8B3
    LDA EVTPROBank,X            ; F8B5
    STA AddrA000Bank            ; F8B8
    JSR MapRomA000              ; F8BA
    JSR EVTRunFun               ; F8BD
LF8C0:
    INX                         ; F8C0
    CPX #$01                    ; F8C1
    BNE LF8AE                   ; F8C3
    RTS                         ; F8C5
AllEVTRunFunFrom1:
    LDX #$01                    ; F8C6
LF8C8:
    LDA EVTConvert,X            ; F8C8
    AND #$40                    ; F8CB
    BEQ LF8DA                   ; F8CD
    LDA EVTPROBank,X            ; F8CF
    STA AddrA000Bank            ; F8D2
    JSR MapRomA000              ; F8D4
    JSR EVTRunFun               ; F8D7
LF8DA:
    INX                         ; F8DA
    CPX #$10                    ; F8DB
    BNE LF8C8                   ; F8DD
    RTS                         ; F8DF
AllEVTActFunBanked:
    LDA NMIFlag                 ; F8E0
    AND #$F7                    ; F8E2
    STA NMIFlag                 ; F8E4
    LDX #$00                    ; F8E6
LF8E8:
    LDA EVTConvert,X            ; F8E8
    AND #$40                    ; F8EB
    BEQ LF8FA                   ; F8ED
    LDA EVTPROBank,X            ; F8EF
    STA AddrA000Bank            ; F8F2
    JSR MapRomA000              ; F8F4
    JSR EVTActFun               ; F8F7
LF8FA:
    INX                         ; F8FA
    CPX #$10                    ; F8FB
    BNE LF8E8                   ; F8FD
    RTS                         ; F8FF
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F900
LF902:
    LDA EVTConvert,X            ; F902
    AND #$40                    ; F905
    BEQ LF91C                   ; F907
    LDA EVTSpeed,X              ; F909
    AND #$80                    ; F90C
    BNE LF91C                   ; F90E
    LDA EVTYPosiL,X             ; F910
    STA EVTDispY,X              ; F913
    LDA EVTXPosiL,X             ; F916
    STA EVTDispX,X              ; F919
LF91C:
    INX                         ; F91C
    CPX #$10                    ; F91D
    BNE LF902                   ; F91F
    RTS                         ; F921
NMI:
    PHP                         ; F922
    PHA                         ; F923
    TXA                         ; F924
    PHA                         ; F925
    TYA                         ; F926
    PHA                         ; F927
    JSR JmpNMIFunPtr            ; F928
    LDA Addr8000Bank            ; F92B
    PHA                         ; F92D
    LDA #$06                    ; F92E
    STA Addr8000Bank            ; F930
    JSR MapRom8000              ; F932
    JSR RunSoundDriver          ; F935
    PLA                         ; F938
    STA Addr8000Bank            ; F939
    JSR MapRom8000              ; F93B
    PLA                         ; F93E
    TAY                         ; F93F
    PLA                         ; F940
    TAX                         ; F941
    PLA                         ; F942
    PLP                         ; F943
    RTI                         ; F944
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F945
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F949
    LDA #$00                    ; F94C
    STA $29                     ; F94E
    STA $2A                     ; F950
    STA $2B                     ; F952
    JSR SetTimerIrq             ; F954
    LDA PPUCTRL_Shadow          ; F957
    AND #$7F                    ; F959
    STA PPUCTRL                 ; F95B
    LDA PPUMASK_Shadow          ; F95E
    AND #$E7                    ; F960
    STA PPUMASK                 ; F962
    LDA NMIFlag                 ; F965
    AND #$80                    ; F967
    BNE LF99C                   ; F969
    LDA FrameCounter            ; F96B
    CLC                         ; F96D
    ADC #$01                    ; F96E
    STA FrameCounter            ; F970
    LDA $27                     ; F972
    ADC #$00                    ; F974
    STA $27                     ; F976
    LDA $28                     ; F978
    ADC #$00                    ; F97A
    STA $28                     ; F97C
    JSR WriteChrBanks           ; F97E
    JSR NmiVramBurst            ; F981
    JSR NmiVramColumnBurst      ; F984
    JSR FlushVramQueue          ; F987
    JSR UploadPalette           ; F98A
    LDA #$00                    ; F98D
    STA VT_DMACTRL              ; F98F
    LDA #$00                    ; F992
    STA OAMADDR                 ; F994
    LDA #$02                    ; F997
    STA OAMDMA                  ; F999
LF99C:
    LDA ScrollX                 ; F99C
    STA PPUSCROLL               ; F99E
    LDA ScrollY                 ; F9A1
    STA PPUSCROLL               ; F9A3
    LDA Reg4106_Shadow          ; F9A6
    STA VT_4106                 ; F9A8
    LDA Reg2010_Shadow          ; F9AB
    STA VT_GFXCTRL1             ; F9AD
    LDA Reg2018_Shadow          ; F9B0
    STA VT_CHR_VA18             ; F9B2
    LDA PPUCTRL_Shadow          ; F9B5
    ORA #$80                    ; F9B7
    STA PPUCTRL                 ; F9B9
    LDA PPUMASK_Shadow          ; F9BC
    STA PPUMASK                 ; F9BE
    RTS                         ; F9C1
IRQ:
    PHP                         ; F9C2
    PHA                         ; F9C3
    TXA                         ; F9C4
    PHA                         ; F9C5
    TYA                         ; F9C6
    PHA                         ; F9C7
    JSR JmpIRQFunPtr            ; F9C8
    PLA                         ; F9CB
    TAY                         ; F9CC
    PLA                         ; F9CD
    TAX                         ; F9CE
    PLA                         ; F9CF
    PLP                         ; F9D0
    RTI                         ; F9D1
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; F9D2
    .byte $60
LF9D6:
    LDY #$0A                    ; F9D6
LF9D8:
    DEY                         ; F9D8
    BNE LF9D8                   ; F9D9
    LDA #$00                    ; F9DB
    STA VT_TIMER_IRQOFF         ; F9DD
    LDA $1C                     ; F9E0
    STA PPUADDR                 ; F9E2
    LDA $1D                     ; F9E5
    STA PPUADDR                 ; F9E7
    LDA $22                     ; F9EA
    STA PPUSCROLL               ; F9EC
    LDA $23                     ; F9EF
    STA PPUSCROLL               ; F9F1
    LDA $20                     ; F9F4
    STA PPUCTRL                 ; F9F6
    LDA $21                     ; F9F9
    STA PPUMASK                 ; F9FB
    RTS                         ; F9FE
    .incbin "baserom.bin", $38F9FF, $05FB   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
