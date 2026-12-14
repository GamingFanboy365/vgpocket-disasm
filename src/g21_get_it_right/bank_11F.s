; Get it Right -- bank $11F, file $23E000-$23FFFF, CPU $E000-$FFFF
; code 5457 bytes, CPU data 67, graphics 0, untouched 5349
.segment "BANK_11F"

    .byte $0F,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
    .byte $0D,$BD,$00,$06,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60
    .byte $A4,$0D,$B9,$00,$06,$E6,$0D,$60
RandomNext:
    LDA RandomSeed              ; E028
    ASL A                       ; E02A
    ASL A                       ; E02B
    STA $0F                     ; E02C
    ASL A                       ; E02E
    ASL A                       ; E02F
    CLC                         ; E030
    ADC $0F                     ; E031
    SEC                         ; E033
    ADC RandomSeed              ; E034
    STA RandomSeed              ; E036
    RTS                         ; E038
CopyMemory:
    LDY #$00                    ; E039
LE03B:
    LDA ($04),Y                 ; E03B
    STA ($02),Y                 ; E03D
    LDA $04                     ; E03F
    CLC                         ; E041
    ADC #$01                    ; E042
    STA $04                     ; E044
    LDA $05                     ; E046
    ADC #$00                    ; E048
    STA $05                     ; E04A
    LDA $02                     ; E04C
    CLC                         ; E04E
    ADC #$01                    ; E04F
    STA $02                     ; E051
    LDA $03                     ; E053
    ADC #$00                    ; E055
    STA $03                     ; E057
    LDA $06                     ; E059
    SEC                         ; E05B
    SBC #$01                    ; E05C
    STA $06                     ; E05E
    LDA $07                     ; E060
    SBC #$00                    ; E062
    STA $07                     ; E064
    LDA $06                     ; E066
    ORA $07                     ; E068
    BNE LE03B                   ; E06A
    RTS                         ; E06C
FillMemory:
    LDY #$00                    ; E06D
LE06F:
    LDA $00                     ; E06F
    STA ($02),Y                 ; E071
    LDA $02                     ; E073
    CLC                         ; E075
    ADC #$01                    ; E076
    STA $02                     ; E078
    LDA $03                     ; E07A
    ADC #$00                    ; E07C
    STA $03                     ; E07E
    LDA $06                     ; E080
    SEC                         ; E082
    SBC #$01                    ; E083
    STA $06                     ; E085
    LDA $07                     ; E087
    SBC #$00                    ; E089
    STA $07                     ; E08B
    LDA $06                     ; E08D
    ORA $07                     ; E08F
    BNE LE06F                   ; E091
    RTS                         ; E093
WaitNMI:
    LDA FrameCounter            ; E094
LE096:
    CMP FrameCounter            ; E096
    BEQ LE096                   ; E098
    RTS                         ; E09A
WaitVBlankStart:
    LDA PPUSTATUS               ; E09B
    BMI WaitVBlankStart         ; E09E
LE0A0:
    LDA PPUSTATUS               ; E0A0
    BPL LE0A0                   ; E0A3
    RTS                         ; E0A5
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
UploadPalette:
    LDA PPUCTRL_Shadow          ; E0B1
    AND #$7F                    ; E0B3
    AND #$FB                    ; E0B5
    STA PPUCTRL                 ; E0B7
    LDA #$3F                    ; E0BA
    STA PPUADDR                 ; E0BC
    LDA #$00                    ; E0BF
    STA PPUADDR                 ; E0C1
    LDA #$0F                    ; E0C4
    STA VT_DMACTRL              ; E0C6
    LDA #$04                    ; E0C9
    STA OAMDMA                  ; E0CB
    RTS                         ; E0CE
UploadPaletteAlt:
    LDA PPUCTRL_Shadow          ; E0CF
    AND #$7F                    ; E0D1
    AND #$FB                    ; E0D3
    STA PPUCTRL                 ; E0D5
    LDA #$3F                    ; E0D8
    STA PPUADDR                 ; E0DA
    LDA #$01                    ; E0DD
    STA PPUADDR                 ; E0DF
    LDA #$0F                    ; E0E2
    STA VT_DMACTRL              ; E0E4
    LDA #$04                    ; E0E7
    STA OAMDMA                  ; E0E9
    LDA #$3F                    ; E0EC
    STA PPUADDR                 ; E0EE
    LDA #$FF                    ; E0F1
    STA PPUADDR                 ; E0F3
    LDA $04FF                   ; E0F6
    STA PPUDATA                 ; E0F9
    RTS                         ; E0FC
FlushVramQueue:
    LDY VramQueueRead           ; E0FD
    CPY VramQueueWrite          ; E0FF
    BEQ LE148                   ; E101
LE103:
    LDA VramQueue,Y             ; E103
    STA PPUADDR                 ; E106
    INY                         ; E109
    LDA VramQueue,Y             ; E10A
    STA PPUADDR                 ; E10D
    INY                         ; E110
    LDA VramQueue,Y             ; E111
    AND #$80                    ; E114
    BEQ LE121                   ; E116
    LDA PPUCTRL_Shadow          ; E118
    AND #$7F                    ; E11A
    ORA #$04                    ; E11C
    STA PPUCTRL                 ; E11E
LE121:
    LDA VramQueue,Y             ; E121
    AND #$40                    ; E124
    BEQ LE131                   ; E126
    LDA PPUCTRL_Shadow          ; E128
    AND #$7F                    ; E12A
    AND #$FB                    ; E12C
    STA PPUCTRL                 ; E12E
LE131:
    LDA VramQueue,Y             ; E131
    AND #$3F                    ; E134
    TAX                         ; E136
    INY                         ; E137
LE138:
    LDA VramQueue,Y             ; E138
    STA PPUDATA                 ; E13B
    INY                         ; E13E
    DEX                         ; E13F
    BPL LE138                   ; E140
    CPY VramQueueWrite          ; E142
    BNE LE103                   ; E144
    STY VramQueueRead           ; E146
LE148:
    RTS                         ; E148
JumpTableA:
    ASL A                       ; E149
    TAY                         ; E14A
    INY                         ; E14B
    PLA                         ; E14C
    STA $10                     ; E14D
    PLA                         ; E14F
    STA $11                     ; E150
    LDA ($10),Y                 ; E152
    STA $12                     ; E154
    INY                         ; E156
    LDA ($10),Y                 ; E157
    STA $13                     ; E159
    JMP ($0012)                 ; E15B
MapRom8000:
    LDA Addr8000Bank            ; E15E
    STA VT_PRG_8000             ; E160
    RTS                         ; E163
    .byte $A5,$31,$8D,$08,$41,$60
WriteChrBanks:
    LDA ChrBank0000             ; E16A
    STA VT_CHR_0000             ; E16C
    LDA ChrBank0800             ; E16F
    STA VT_CHR_0800             ; E171
    LDA ChrBank1000             ; E174
    STA VT_CHR_1000             ; E176
    LDA ChrBank1400             ; E179
    STA VT_CHR_1400             ; E17B
    LDA ChrBank1800             ; E17E
    STA VT_CHR_1800             ; E180
    LDA ChrBank1C00             ; E183
    STA VT_CHR_1C00             ; E185
    RTS                         ; E188
BiosKeyFun:
    LDA LaunchSubGame           ; E189
    AND #$80                    ; E18B
    BNE LE1A8                   ; E18D
    JSR ReadPadsTwice           ; E18F
    LDA LaunchSubGame           ; E192
    AND #$40                    ; E194
    BNE LE1A8                   ; E196
    LDA PadHeld                 ; E198
    ORA PadHeld2                ; E19A
    STA PadHeld                 ; E19C
    STA PadHeld2                ; E19E
    LDA PadPressed              ; E1A0
    ORA PadPressed2             ; E1A2
    STA PadPressed              ; E1A4
    STA PadPressed2             ; E1A6
LE1A8:
    LDA LaunchSubGame           ; E1A8
    AND #$80                    ; E1AA
    BEQ LE1BF                   ; E1AC
    JSR ReadPadsTwiceIoPad2     ; E1AE
    LDA LaunchSubGame           ; E1B1
    AND #$40                    ; E1B3
    BNE LE1BF                   ; E1B5
    LDA PadHeld                 ; E1B7
    STA PadHeld2                ; E1B9
    LDA PadPressed              ; E1BB
    STA PadPressed2             ; E1BD
LE1BF:
    RTS                         ; E1BF
ReadPadsTwice:
    LDX #$00                    ; E1C0
    JSR ReadPadsRaw             ; E1C2
    LDX #$02                    ; E1C5
    JSR ReadPadsRaw             ; E1C7
    LDA $00                     ; E1CA
    CMP $02                     ; E1CC
    BNE ClearPads               ; E1CE
    LDA $01                     ; E1D0
    CMP $03                     ; E1D2
    BNE ClearPads               ; E1D4
    LDX #$00                    ; E1D6
    JSR UpdatePadEdges          ; E1D8
    INX                         ; E1DB
UpdatePadEdges:
    LDA $00,X                   ; E1DC
    STA $0F                     ; E1DE
    EOR PadHeld,X               ; E1E0
    AND $00,X                   ; E1E2
    STA PadPressed,X            ; E1E4
    LDA $0F                     ; E1E6
    STA PadHeld,X               ; E1E8
    RTS                         ; E1EA
ClearPads:
    LDA #$00                    ; E1EB
    STA PadHeld                 ; E1ED
    STA PadHeld2                ; E1EF
    STA PadPressed              ; E1F1
    STA PadPressed2             ; E1F3
    RTS                         ; E1F5
ReadPadsRaw:
    LDA #$01                    ; E1F6
    STA JOY1                    ; E1F8
    LDA #$00                    ; E1FB
    STA JOY1                    ; E1FD
    LDY #$08                    ; E200
LE202:
    LDA JOY1                    ; E202
    AND #$01                    ; E205
    STA $04                     ; E207
    LSR A                       ; E209
    ORA $04                     ; E20A
    LSR A                       ; E20C
    ROL $00,X                   ; E20D
    LDA JOY2                    ; E20F
    AND #$01                    ; E212
    STA $05                     ; E214
    LSR A                       ; E216
    ORA $05                     ; E217
    LSR A                       ; E219
    ROL $01,X                   ; E21A
    DEY                         ; E21C
    BNE LE202                   ; E21D
    RTS                         ; E21F
ReadPadsTwiceIoPad2:
; BiosKeyFun path for LaunchSubGame bit 7: pad 1 read twice through JOY1 (cleared on a mismatch), pad 2 from VT_IO_DATA2 (VT_IO_CTRL = $A0) into PadHeld2/PadPressed2
    LDX #$00                    ; E220
    JSR ReadPadsRaw_2           ; E222
    LDX #$02                    ; E225
    JSR ReadPadsRaw_2           ; E227
    LDA $00                     ; E22A
    CMP $02                     ; E22C
    BNE ClearPads_2             ; E22E
    LDX #$00                    ; E230
    JSR UpdatePadEdges_2        ; E232
    LDX #$01                    ; E235
    LDA #$A0                    ; E237
    STA VT_IO_CTRL              ; E239
    LDA VT_IO_DATA2             ; E23C
    EOR #$FF                    ; E23F
    STA $0F                     ; E241
    LDA PadHeld,X               ; E243
    EOR $0F                     ; E245
    AND $0F                     ; E247
    STA PadPressed,X            ; E249
    LDA $0F                     ; E24B
    STA PadHeld,X               ; E24D
    RTS                         ; E24F
UpdatePadEdges_2:
    LDA $00,X                   ; E250
    STA $0F                     ; E252
    EOR PadHeld,X               ; E254
    AND $00,X                   ; E256
    STA PadPressed,X            ; E258
    LDA $0F                     ; E25A
    STA PadHeld,X               ; E25C
    RTS                         ; E25E
ClearPads_2:
    LDA #$00                    ; E25F
    STA PadHeld                 ; E261
    STA PadHeld2                ; E263
    STA PadPressed              ; E265
    STA PadPressed2             ; E267
    RTS                         ; E269
ReadPadsRaw_2:
    LDA #$01                    ; E26A
    STA JOY1                    ; E26C
    LDA #$00                    ; E26F
    STA JOY1                    ; E271
    LDY #$08                    ; E274
LE276:
    LDA JOY1                    ; E276
    AND #$01                    ; E279
    STA $04                     ; E27B
    LSR A                       ; E27D
    ORA $04                     ; E27E
    LSR A                       ; E280
    ROL $00,X                   ; E281
    DEY                         ; E283
    BNE LE276                   ; E284
    RTS                         ; E286
LE287:
    RTS                         ; E287
UploadMapRow:
    LDA $8B                     ; E288
    AND #$10                    ; E28A
    BEQ LE287                   ; E28C
    LDA $8B                     ; E28E
    AND #$EF                    ; E290
    STA $8B                     ; E292
    LDA PPUCTRL_Shadow          ; E294
    AND #$7F                    ; E296
    AND #$FB                    ; E298
    STA PPUCTRL                 ; E29A
    TSX                         ; E29D
    STX $39                     ; E29E
    LDX #$FF                    ; E2A0
    TXS                         ; E2A2
    LDA $8D                     ; E2A3
    STA PPUADDR                 ; E2A5
    LDA $8C                     ; E2A8
    STA PPUADDR                 ; E2AA
    PLA                         ; E2AD
    STA PPUDATA                 ; E2AE
    PLA                         ; E2B1
    STA PPUDATA                 ; E2B2
    PLA                         ; E2B5
    STA PPUDATA                 ; E2B6
    PLA                         ; E2B9
    STA PPUDATA                 ; E2BA
    PLA                         ; E2BD
    STA PPUDATA                 ; E2BE
    PLA                         ; E2C1
    STA PPUDATA                 ; E2C2
    PLA                         ; E2C5
    STA PPUDATA                 ; E2C6
    PLA                         ; E2C9
    STA PPUDATA                 ; E2CA
    PLA                         ; E2CD
    STA PPUDATA                 ; E2CE
    PLA                         ; E2D1
    STA PPUDATA                 ; E2D2
    PLA                         ; E2D5
    STA PPUDATA                 ; E2D6
    PLA                         ; E2D9
    STA PPUDATA                 ; E2DA
    PLA                         ; E2DD
    STA PPUDATA                 ; E2DE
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
    LDX #$3F                    ; E32D
    TXS                         ; E32F
    LDA $9A                     ; E330
    STA PPUADDR                 ; E332
    LDA $99                     ; E335
    STA PPUADDR                 ; E337
    PLA                         ; E33A
    STA PPUDATA                 ; E33B
    PLA                         ; E33E
    STA PPUDATA                 ; E33F
    PLA                         ; E342
    STA PPUDATA                 ; E343
    PLA                         ; E346
    STA PPUDATA                 ; E347
    PLA                         ; E34A
    STA PPUDATA                 ; E34B
    PLA                         ; E34E
    STA PPUDATA                 ; E34F
    PLA                         ; E352
    STA PPUDATA                 ; E353
    PLA                         ; E356
    STA PPUDATA                 ; E357
    LDX $39                     ; E35A
    TXS                         ; E35C
    RTS                         ; E35D
LE35E:
    RTS                         ; E35E
UploadMapColumn:
    LDA $8B                     ; E35F
    AND #$20                    ; E361
    BEQ LE35E                   ; E363
    LDA $8B                     ; E365
    AND #$DF                    ; E367
    STA $8B                     ; E369
    LDA PPUCTRL_Shadow          ; E36B
    AND #$7F                    ; E36D
    ORA #$04                    ; E36F
    STA PPUCTRL                 ; E371
    TSX                         ; E374
    STX $39                     ; E375
    LDX #$1F                    ; E377
    TXS                         ; E379
    LDA $8F                     ; E37A
    STA PPUADDR                 ; E37C
    LDA $8E                     ; E37F
    CLC                         ; E381
    ADC #$00                    ; E382
    STA PPUADDR                 ; E384
    PLA                         ; E387
    STA PPUDATA                 ; E388
    PLA                         ; E38B
    STA PPUDATA                 ; E38C
    PLA                         ; E38F
    STA PPUDATA                 ; E390
    PLA                         ; E393
    STA PPUDATA                 ; E394
    PLA                         ; E397
    STA PPUDATA                 ; E398
    PLA                         ; E39B
    STA PPUDATA                 ; E39C
    PLA                         ; E39F
    STA PPUDATA                 ; E3A0
    PLA                         ; E3A3
    STA PPUDATA                 ; E3A4
    PLA                         ; E3A7
    STA PPUDATA                 ; E3A8
    PLA                         ; E3AB
    STA PPUDATA                 ; E3AC
    PLA                         ; E3AF
    STA PPUDATA                 ; E3B0
    PLA                         ; E3B3
    STA PPUDATA                 ; E3B4
    PLA                         ; E3B7
    STA PPUDATA                 ; E3B8
    PLA                         ; E3BB
    STA PPUDATA                 ; E3BC
    PLA                         ; E3BF
    STA PPUDATA                 ; E3C0
    PLA                         ; E3C3
    STA PPUDATA                 ; E3C4
    PLA                         ; E3C7
    STA PPUDATA                 ; E3C8
    PLA                         ; E3CB
    STA PPUDATA                 ; E3CC
    PLA                         ; E3CF
    STA PPUDATA                 ; E3D0
    PLA                         ; E3D3
    STA PPUDATA                 ; E3D4
    PLA                         ; E3D7
    STA PPUDATA                 ; E3D8
    PLA                         ; E3DB
    STA PPUDATA                 ; E3DC
    PLA                         ; E3DF
    STA PPUDATA                 ; E3E0
    PLA                         ; E3E3
    STA PPUDATA                 ; E3E4
    PLA                         ; E3E7
    STA PPUDATA                 ; E3E8
    PLA                         ; E3EB
    STA PPUDATA                 ; E3EC
    PLA                         ; E3EF
    STA PPUDATA                 ; E3F0
    PLA                         ; E3F3
    STA PPUDATA                 ; E3F4
    PLA                         ; E3F7
    STA PPUDATA                 ; E3F8
    PLA                         ; E3FB
    STA PPUDATA                 ; E3FC
    LDX #$47                    ; E3FF
    TXS                         ; E401
    PLA                         ; E402
    STA PPUADDR                 ; E403
    PLA                         ; E406
    STA PPUADDR                 ; E407
    PLA                         ; E40A
    STA PPUDATA                 ; E40B
    PLA                         ; E40E
    STA PPUADDR                 ; E40F
    PLA                         ; E412
    STA PPUADDR                 ; E413
    PLA                         ; E416
    STA PPUDATA                 ; E417
    PLA                         ; E41A
    STA PPUADDR                 ; E41B
    PLA                         ; E41E
    STA PPUADDR                 ; E41F
    PLA                         ; E422
    STA PPUDATA                 ; E423
    PLA                         ; E426
    STA PPUADDR                 ; E427
    PLA                         ; E42A
    STA PPUADDR                 ; E42B
    PLA                         ; E42E
    STA PPUDATA                 ; E42F
    PLA                         ; E432
    STA PPUADDR                 ; E433
    PLA                         ; E436
    STA PPUADDR                 ; E437
    PLA                         ; E43A
    STA PPUDATA                 ; E43B
    PLA                         ; E43E
    STA PPUADDR                 ; E43F
    PLA                         ; E442
    STA PPUADDR                 ; E443
    PLA                         ; E446
    STA PPUDATA                 ; E447
    PLA                         ; E44A
    STA PPUADDR                 ; E44B
    PLA                         ; E44E
    STA PPUADDR                 ; E44F
    PLA                         ; E452
    STA PPUDATA                 ; E453
    PLA                         ; E456
    STA PPUADDR                 ; E457
    PLA                         ; E45A
    STA PPUADDR                 ; E45B
    PLA                         ; E45E
    STA PPUDATA                 ; E45F
    LDX $39                     ; E462
    TXS                         ; E464
    RTS                         ; E465
ClearPaletteBuffer:
    LDA #$0E                    ; E466
    STA $00                     ; E468
    LDA #$00                    ; E46A
    STA $02                     ; E46C
    LDA #$04                    ; E46E
    STA $03                     ; E470
    LDA #$80                    ; E472
    STA $06                     ; E474
    LDA #$00                    ; E476
    STA $07                     ; E478
    JSR FillMemory              ; E47A
    RTS                         ; E47D
Multiply8x8:
    LDA #$00                    ; E47E
    STA $02                     ; E480
    LDY #$08                    ; E482
LE484:
    LSR $00                     ; E484
    BCC LE48B                   ; E486
    CLC                         ; E488
    ADC $01                     ; E489
LE48B:
    ROR A                       ; E48B
    ROR $02                     ; E48C
    DEY                         ; E48E
    BNE LE484                   ; E48F
    STA $03                     ; E491
    RTS                         ; E493
Divide32by16:
    LDA #$00                    ; E494
    STA $06                     ; E496
    STA $07                     ; E498
    LDY #$20                    ; E49A
    CLC                         ; E49C
    ROL $00                     ; E49D
    ROL $01                     ; E49F
    ROL $02                     ; E4A1
    ROL $03                     ; E4A3
LE4A5:
    ROL $06                     ; E4A5
    ROL $07                     ; E4A7
    BCS LE4BB                   ; E4A9
    LDA $07                     ; E4AB
    CMP $05                     ; E4AD
    BEQ LE4B5                   ; E4AF
    BCC LE4C8                   ; E4B1
    BCS LE4BB                   ; E4B3
LE4B5:
    LDA $06                     ; E4B5
    CMP $04                     ; E4B7
    BCC LE4C8                   ; E4B9
LE4BB:
    LDA $06                     ; E4BB
    SBC $04                     ; E4BD
    STA $06                     ; E4BF
    LDA $07                     ; E4C1
    SBC $05                     ; E4C3
    STA $07                     ; E4C5
    SEC                         ; E4C7
LE4C8:
    ROL $00                     ; E4C8
    ROL $01                     ; E4CA
    ROL $02                     ; E4CC
    ROL $03                     ; E4CE
    DEY                         ; E4D0
    BNE LE4A5                   ; E4D1
    RTS                         ; E4D3
RestartIrqTimer:
; same code as RestartIrqTimer in other modules; writes 0 to $4103+IRQEnable (with $4101/$4102 = PortC000Val when IRQEnable is set); called by the NMI hook
    LDX IRQEnable               ; E4D4
    BEQ LE4E0                   ; E4D6
    LDA PortC000Val             ; E4D8
    STA VT_TIMER_PRELOAD        ; E4DA
    STA VT_TIMER_RELOAD         ; E4DD
LE4E0:
    LDA #$00                    ; E4E0
    STA VT_TIMER_IRQOFF,X       ; E4E2
    RTS                         ; E4E5
DrawSpriteAt:
    PHA                         ; E4E6
    STX $B1                     ; E4E7
    STY $AF                     ; E4E9
    LDA #$00                    ; E4EB
    STA $B4                     ; E4ED
    LDA #$0C                    ; E4EF
    STA $B9                     ; E4F1
    PLA                         ; E4F3
    JSR DrawSpriteByIndex       ; E4F4
    RTS                         ; E4F7
LoadStageNumber:
    STA $52                     ; E4F8
    LDA #$00                    ; E4FA
    STA $55                     ; E4FC
    LDA Addr8000Bank            ; E4FE
    PHA                         ; E500
    JSR LoadStageHoldPalette    ; E501
    PLA                         ; E504
    STA Addr8000Bank            ; E505
    JSR MapRom8000              ; E507
    RTS                         ; E50A
    .byte $85,$60,$A5,$91,$85,$62,$A5,$90,$4A,$4A,$4A,$4A,$85,$66,$A5,$93
    .byte $85,$63,$A5,$92,$4A,$4A,$4A,$4A,$85,$67,$A5,$30,$48,$20,$48,$EE
    .byte $68,$85,$30,$20,$5E,$E1,$60,$A5,$30,$48,$20,$5B,$F3,$68,$85,$30
    .byte $20,$5E,$E1,$60
EndFrameWithPalette:
; clears NMIFlag bit 4 (the NMI skips UploadPalette while it is set), then EndFrame
    LDA NMIFlag                 ; E53F
    AND #$EF                    ; E541
    STA NMIFlag                 ; E543
    JSR EndFrame                ; E545
    RTS                         ; E548
ClearScreenFrame:
; IRQEnable = 0, ClrACTFun, ClearPaletteBuffer, EndFrame
    LDA #$00                    ; E549
    STA IRQEnable               ; E54B
    JSR JmpClrACTFun            ; E54D
    JSR ClearPaletteBuffer      ; E550
    JSR EndFrame                ; E553
    RTS                         ; E556
SetSprites8x16:
    LDA PPUCTRL_Shadow          ; E557
    ORA #$20                    ; E559
    STA PPUCTRL_Shadow          ; E55B
    RTS                         ; E55D
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E55E
    AND #$DF                    ; E560
    STA PPUCTRL_Shadow          ; E562
    RTS                         ; E564
    .byte $A9,$FE,$8D,$CD,$05,$20,$7B,$E5,$60,$8D,$CD,$05,$20,$7B,$E5,$60
JmpClrACTFun:
; JMP ClrACTFun
    JMP ClrACTFun               ; E575
JmpBiosKeyFun:
; JMP BiosKeyFun
    JMP BiosKeyFun              ; E578
EndFrame:
    JSR RandomNext              ; E57B
    LDA PadPressed              ; E57E
    BEQ LE585                   ; E580
    JSR RandomNext              ; E582
LE585:
    LDA NMIFlag                 ; E585
    AND #$7F                    ; E587
    STA NMIFlag                 ; E589
    JSR WaitNMI                 ; E58B
    LDA NMIFlag                 ; E58E
    ORA #$80                    ; E590
    STA NMIFlag                 ; E592
    RTS                         ; E594
    .byte $A9,$00,$85,$05,$85,$04,$A9,$00,$85,$0F,$A5,$15,$10,$0A,$A9,$FF
    .byte $85,$05,$85,$04,$A9,$01,$85,$0F,$A5,$14,$45,$04,$18,$65,$0F,$85
    .byte $00,$A5,$15,$45,$05,$69,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85
    .byte $06,$A5,$30,$48,$20,$FD,$E5,$68,$85,$30,$20,$5E,$E1,$A5,$02,$18
    .byte $69,$80,$18,$65,$59,$60,$A9,$00,$85,$00,$A9,$00,$85,$01,$A5,$13
    .byte $85,$07,$A5,$12,$85,$06,$A5,$30,$48,$20,$5B,$E6,$68,$85,$30,$20
    .byte $5E,$E1,$A5,$02,$18,$65,$58,$60,$A5,$06,$46,$07,$6A,$46,$07,$6A
    .byte $46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$18
    .byte $85,$30,$20,$5E,$E1,$46,$01,$66,$00,$46,$01,$66,$00,$46,$07,$66
    .byte $06,$46,$07,$66,$06,$46,$07,$66,$06,$A5,$06,$29,$0F,$85,$01,$06
    .byte $00,$26,$01,$A5,$01,$09,$80,$85,$01,$A0,$00,$B1,$00,$85,$02,$C8
    .byte $B1,$00,$85,$03,$A5,$02,$45,$04,$18,$65,$0F,$85,$02,$A5,$03,$45
    .byte $05,$69,$00,$85,$03,$60,$A5,$07,$4A,$18,$85,$30,$20,$5E,$E1,$46
    .byte $01,$66,$00,$46,$01,$66,$00,$A5,$07,$29,$01,$85,$07,$46,$07,$66
    .byte $06,$46,$07,$66,$06,$46,$07,$66,$06,$06,$06,$26,$07,$06,$06,$26
    .byte $07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26
    .byte $07,$A5,$06,$05,$00,$85,$00,$A5,$07,$85,$01,$06,$00,$26,$01,$A5
    .byte $01,$09,$80,$85,$01,$A0,$00,$B1,$00,$85,$02,$C8,$B1,$00,$85,$03
    .byte $60
LoadStageHoldPalette:
; LoadStage with NMIFlag bit 4 set (the NMI then skips UploadPalette) and rendering left on
    LDA #$00                    ; E6B6
    STA $8B                     ; E6B8
    LDA NMIFlag                 ; E6BA
    ORA #$10                    ; E6BC
    STA NMIFlag                 ; E6BE
    LDA PPUCTRL_Shadow          ; E6C0
    AND #$7F                    ; E6C2
    STA PPUCTRL                 ; E6C4
    LDA PPUMASK_Shadow          ; E6C7
    ORA #$1E                    ; E6C9
    STA PPUMASK_Shadow          ; E6CB
    JSR ClearPaletteBuffer      ; E6CD
    JSR WaitVBlankStart         ; E6D0
    JSR UploadPalette           ; E6D3
    LDA PPUMASK_Shadow          ; E6D6
    STA PPUMASK                 ; E6D8
    LDA Reg4106_Shadow          ; E6DB
    STA VT_4106                 ; E6DD
    LDA $52                     ; E6E0
    ASL A                       ; E6E2
    TAY                         ; E6E3
    LDA LC001,Y                 ; E6E4
    STA $04                     ; E6E7
    LDA LC001+1,Y               ; E6E9
    STA $05                     ; E6EC
    BCC LE6FA                   ; E6EE
    LDA LC101,Y                 ; E6F0
    STA $04                     ; E6F3
    LDA LC102,Y                 ; E6F5
    STA $05                     ; E6F8
LE6FA:
    LDY #$00                    ; E6FA
    LDA ($04),Y                 ; E6FC
    STA $4A                     ; E6FE
    INY                         ; E700
    LDA ($04),Y                 ; E701
    STA $4B                     ; E703
    INY                         ; E705
    LDA ($04),Y                 ; E706
    STA $57                     ; E708
    INY                         ; E70A
    LDA ($04),Y                 ; E70B
    STA $56                     ; E70D
    INY                         ; E70F
    LDA ($04),Y                 ; E710
    STA $4C                     ; E712
    INY                         ; E714
    LDA ($04),Y                 ; E715
    STA $4D                     ; E717
    INY                         ; E719
    LDA ($04),Y                 ; E71A
    STA $53                     ; E71C
    INY                         ; E71E
    LDA ($04),Y                 ; E71F
    STA $54                     ; E721
    INY                         ; E723
    LDA ($04),Y                 ; E724
    STA $4E                     ; E726
    INY                         ; E728
    LDA ($04),Y                 ; E729
    STA $4F                     ; E72B
    INY                         ; E72D
    LDA ($04),Y                 ; E72E
    STA $50                     ; E730
    INY                         ; E732
    LDA ($04),Y                 ; E733
    STA $51                     ; E735
    LDA Reg2010_Shadow          ; E737
    AND #$6D                    ; E739
    ORA #$04                    ; E73B
    ORA $4B                     ; E73D
    STA Reg2010_Shadow          ; E73F
    STA VT_GFXCTRL1             ; E741
    LDA Reg2010_Shadow          ; E744
    AND #$10                    ; E746
    BEQ LE760                   ; E748
    LDA LaunchChrBase           ; E74A
    CLC                         ; E74C
    ADC #$00                    ; E74D
    ASL A                       ; E74F
    CLC                         ; E750
    ADC $4C                     ; E751
    STA $4C                     ; E753
    LDA LaunchChrBase           ; E755
    CLC                         ; E757
    ADC #$00                    ; E758
    ASL A                       ; E75A
    CLC                         ; E75B
    ADC $4D                     ; E75C
    STA $4D                     ; E75E
LE760:
    LDA Reg2010_Shadow          ; E760
    AND #$10                    ; E762
    BNE LE782                   ; E764
    LDA LaunchChrBase           ; E766
    CLC                         ; E768
    ADC #$00                    ; E769
    ASL A                       ; E76B
    ASL A                       ; E76C
    ASL A                       ; E76D
    ASL A                       ; E76E
    CLC                         ; E76F
    ADC $4C                     ; E770
    STA $4C                     ; E772
    LDA LaunchChrBase           ; E774
    CLC                         ; E776
    ADC #$00                    ; E777
    ASL A                       ; E779
    ASL A                       ; E77A
    ASL A                       ; E77B
    ASL A                       ; E77C
    CLC                         ; E77D
    ADC $4D                     ; E77E
    STA $4D                     ; E780
LE782:
    LDA $4C                     ; E782
    STA ChrBank0000             ; E784
    LDA $4D                     ; E786
    STA ChrBank0800             ; E788
    JSR WriteChrBanks           ; E78A
    LDA Reg2018_Shadow          ; E78D
    AND #$F7                    ; E78F
    ORA $53                     ; E791
    STA Reg2018_Shadow          ; E793
    STA VT_CHR_VA18             ; E795
    JSR DrawStageNametables     ; E798
    LDA $50                     ; E79B
    STA $04                     ; E79D
    LDA $51                     ; E79F
    STA $05                     ; E7A1
    LDY #$00                    ; E7A3
    LDX #$00                    ; E7A5
LE7A7:
    LDA ($04),Y                 ; E7A7
    STA PaletteBuffer,X         ; E7A9
    INY                         ; E7AC
    LDA ($04),Y                 ; E7AD
    STA $0480,X                 ; E7AF
    INY                         ; E7B2
    INX                         ; E7B3
    CPX #$10                    ; E7B4
    BNE LE7A7                   ; E7B6
    LDX #$00                    ; E7B8
LE7BA:
    LDA ($04),Y                 ; E7BA
    STA $0420,X                 ; E7BC
    INY                         ; E7BF
    LDA ($04),Y                 ; E7C0
    STA $04A0,X                 ; E7C2
    INY                         ; E7C5
    INX                         ; E7C6
    CPX #$10                    ; E7C7
    BNE LE7BA                   ; E7C9
    LDX #$00                    ; E7CB
LE7CD:
    LDA ($04),Y                 ; E7CD
    STA $0440,X                 ; E7CF
    INY                         ; E7D2
    LDA ($04),Y                 ; E7D3
    STA $04C0,X                 ; E7D5
    INY                         ; E7D8
    INX                         ; E7D9
    CPX #$10                    ; E7DA
    BNE LE7CD                   ; E7DC
    LDX #$00                    ; E7DE
LE7E0:
    LDA ($04),Y                 ; E7E0
    STA $0460,X                 ; E7E2
    INY                         ; E7E5
    LDA ($04),Y                 ; E7E6
    STA $04E0,X                 ; E7E8
    INY                         ; E7EB
    INX                         ; E7EC
    CPX #$10                    ; E7ED
    BNE LE7E0                   ; E7EF
    LDA PaletteBuffer           ; E7F1
    STA $0408                   ; E7F4
    STA $0410                   ; E7F7
    STA $0418                   ; E7FA
    LDA $55                     ; E7FD
    AND #$03                    ; E7FF
    STA $0F                     ; E801
    LDA PPUCTRL_Shadow          ; E803
    AND #$FC                    ; E805
    ORA $0F                     ; E807
    STA PPUCTRL_Shadow          ; E809
    LDA $58                     ; E80B
    STA ScrollY                 ; E80D
    LDA $59                     ; E80F
    STA ScrollX                 ; E811
    JSR WaitVBlankStart         ; E813
    LDA ScrollX                 ; E816
    STA PPUSCROLL               ; E818
    LDA ScrollY                 ; E81B
    STA PPUSCROLL               ; E81D
    LDA Reg2010_Shadow          ; E820
    STA VT_GFXCTRL1             ; E822
    LDA PPUCTRL_Shadow          ; E825
    STA PPUCTRL                 ; E827
    LDA PPUMASK_Shadow          ; E82A
    STA PPUMASK                 ; E82C
    RTS                         ; E82F
DrawStageNametables:
    LDA $4A                     ; E830
    AND #$03                    ; E832
    JSR JumpTableA              ; E834
    .word DrawNametablesLayout0 ; E837
    .word DrawNametablesLayout1 ; E839
    .word DrawNametablesLayout2 ; E83B
    .word DrawNametablesLayout3 ; E83D
DrawNametablesLayout0:
    LDA #$00                    ; E83F
    STA $17                     ; E841
    LDA #$00                    ; E843
    STA $00                     ; E845
    LDA #$20                    ; E847
    STA $01                     ; E849
    JSR DrawNametable           ; E84B
    RTS                         ; E84E
DrawNametablesLayout1:
    LDA #$00                    ; E84F
    STA $17                     ; E851
    LDA #$00                    ; E853
    STA $00                     ; E855
    LDA #$20                    ; E857
    STA $01                     ; E859
    JSR DrawNametable           ; E85B
    LDA #$01                    ; E85E
    STA $17                     ; E860
    LDA #$00                    ; E862
    STA $00                     ; E864
    LDA #$2C                    ; E866
    STA $01                     ; E868
    JSR DrawNametable           ; E86A
    RTS                         ; E86D
DrawNametablesLayout2:
    LDA #$00                    ; E86E
    STA $17                     ; E870
    LDA #$00                    ; E872
    STA $00                     ; E874
    LDA #$20                    ; E876
    STA $01                     ; E878
    JSR DrawNametable           ; E87A
    LDA #$01                    ; E87D
    STA $17                     ; E87F
    LDA #$00                    ; E881
    STA $00                     ; E883
    LDA #$2C                    ; E885
    STA $01                     ; E887
    JSR DrawNametable           ; E889
    RTS                         ; E88C
DrawNametablesLayout3:
    LDA #$00                    ; E88D
    STA $17                     ; E88F
    LDA #$00                    ; E891
    STA $00                     ; E893
    LDA #$20                    ; E895
    STA $01                     ; E897
    JSR DrawNametable           ; E899
    RTS                         ; E89C
DrawNametable:
    LDA $4E                     ; E89D
    CLC                         ; E89F
    ADC $17                     ; E8A0
    STA $06                     ; E8A2
    LDA $4F                     ; E8A4
    ADC #$00                    ; E8A6
    STA $07                     ; E8A8
    LSR $06                     ; E8AA
    ROR $07                     ; E8AC
    LSR $06                     ; E8AE
    ROR $07                     ; E8B0
    LSR $06                     ; E8B2
    ROR $07                     ; E8B4
    LDA #$06                    ; E8B6
    CLC                         ; E8B8
    ADC $06                     ; E8B9
    STA $02                     ; E8BB
    LDA #$00                    ; E8BD
    CLC                         ; E8BF
    ADC $07                     ; E8C0
    STA $03                     ; E8C2
    LDA $02                     ; E8C4
    STA Addr8000Bank            ; E8C6
    JSR MapRom8000              ; E8C8
    LDA $4E                     ; E8CB
    CLC                         ; E8CD
    ADC $17                     ; E8CE
    AND #$07                    ; E8D0
    STA $07                     ; E8D2
    LDA $4F                     ; E8D4
    ADC #$00                    ; E8D6
    STA $06                     ; E8D8
    ASL $07                     ; E8DA
    ASL $07                     ; E8DC
    LDA $07                     ; E8DE
    CLC                         ; E8E0
    ADC #$80                    ; E8E1
    STA $05                     ; E8E3
    LDA $06                     ; E8E5
    STA $04                     ; E8E7
    LDA #$00                    ; E8E9
    STA $06                     ; E8EB
    LDA #$04                    ; E8ED
    STA $07                     ; E8EF
    LDA $00                     ; E8F1
    STA $8C                     ; E8F3
    LDA $01                     ; E8F5
    STA $8D                     ; E8F7
LE8F9:
    LDY #$00                    ; E8F9
LE8FB:
    LDX #$00                    ; E8FB
LE8FD:
    LDA ($04),Y                 ; E8FD
    STA $0100,X                 ; E8FF
    INY                         ; E902
    INX                         ; E903
    CPX #$40                    ; E904
    BNE LE8FD                   ; E906
    JSR WaitVBlankStart         ; E908
    JSR UploadStackPage64       ; E90B
    LDA $8C                     ; E90E
    CLC                         ; E910
    ADC #$40                    ; E911
    STA $8C                     ; E913
    LDA $8D                     ; E915
    ADC #$00                    ; E917
    STA $8D                     ; E919
    CPY #$00                    ; E91B
    BNE LE8FB                   ; E91D
    INC $05                     ; E91F
    DEC $07                     ; E921
    LDA $07                     ; E923
    BNE LE8F9                   ; E925
    LDA $04                     ; E927
    SEC                         ; E929
    SBC #$40                    ; E92A
    STA $04                     ; E92C
    LDA $05                     ; E92E
    SBC #$00                    ; E930
    STA $05                     ; E932
    LDA $01                     ; E934
    AND #$04                    ; E936
    STA $00                     ; E938
    LDA $01                     ; E93A
    AND #$08                    ; E93C
    LSR A                       ; E93E
    ORA $00                     ; E93F
    ASL A                       ; E941
    ASL A                       ; E942
    ASL A                       ; E943
    ASL A                       ; E944
    TAX                         ; E945
    LDY #$00                    ; E946
LE948:
    LDA ($04),Y                 ; E948
    STA $0160,X                 ; E94A
    INX                         ; E94D
    INY                         ; E94E
    CPY #$40                    ; E94F
    BNE LE948                   ; E951
    RTS                         ; E953
UploadStackPage64:
; PPU increment 1, address $8D/$8C, then 64 bytes popped from $0100 written to PPUDATA
    LDA PPUCTRL_Shadow          ; E954
    AND #$7F                    ; E956
    AND #$FB                    ; E958
    STA PPUCTRL                 ; E95A
    TSX                         ; E95D
    STX $39                     ; E95E
    LDX #$FF                    ; E960
    TXS                         ; E962
    LDA $8D                     ; E963
    STA PPUADDR                 ; E965
    LDA $8C                     ; E968
    STA PPUADDR                 ; E96A
    PLA                         ; E96D
    STA PPUDATA                 ; E96E
    PLA                         ; E971
    STA PPUDATA                 ; E972
    PLA                         ; E975
    STA PPUDATA                 ; E976
    PLA                         ; E979
    STA PPUDATA                 ; E97A
    PLA                         ; E97D
    STA PPUDATA                 ; E97E
    PLA                         ; E981
    STA PPUDATA                 ; E982
    PLA                         ; E985
    STA PPUDATA                 ; E986
    PLA                         ; E989
    STA PPUDATA                 ; E98A
    PLA                         ; E98D
    STA PPUDATA                 ; E98E
    PLA                         ; E991
    STA PPUDATA                 ; E992
    PLA                         ; E995
    STA PPUDATA                 ; E996
    PLA                         ; E999
    STA PPUDATA                 ; E99A
    PLA                         ; E99D
    STA PPUDATA                 ; E99E
    PLA                         ; E9A1
    STA PPUDATA                 ; E9A2
    PLA                         ; E9A5
    STA PPUDATA                 ; E9A6
    PLA                         ; E9A9
    STA PPUDATA                 ; E9AA
    PLA                         ; E9AD
    STA PPUDATA                 ; E9AE
    PLA                         ; E9B1
    STA PPUDATA                 ; E9B2
    PLA                         ; E9B5
    STA PPUDATA                 ; E9B6
    PLA                         ; E9B9
    STA PPUDATA                 ; E9BA
    PLA                         ; E9BD
    STA PPUDATA                 ; E9BE
    PLA                         ; E9C1
    STA PPUDATA                 ; E9C2
    PLA                         ; E9C5
    STA PPUDATA                 ; E9C6
    PLA                         ; E9C9
    STA PPUDATA                 ; E9CA
    PLA                         ; E9CD
    STA PPUDATA                 ; E9CE
    PLA                         ; E9D1
    STA PPUDATA                 ; E9D2
    PLA                         ; E9D5
    STA PPUDATA                 ; E9D6
    PLA                         ; E9D9
    STA PPUDATA                 ; E9DA
    PLA                         ; E9DD
    STA PPUDATA                 ; E9DE
    PLA                         ; E9E1
    STA PPUDATA                 ; E9E2
    PLA                         ; E9E5
    STA PPUDATA                 ; E9E6
    PLA                         ; E9E9
    STA PPUDATA                 ; E9EA
    PLA                         ; E9ED
    STA PPUDATA                 ; E9EE
    PLA                         ; E9F1
    STA PPUDATA                 ; E9F2
    PLA                         ; E9F5
    STA PPUDATA                 ; E9F6
    PLA                         ; E9F9
    STA PPUDATA                 ; E9FA
    PLA                         ; E9FD
    STA PPUDATA                 ; E9FE
    PLA                         ; EA01
    STA PPUDATA                 ; EA02
    PLA                         ; EA05
    STA PPUDATA                 ; EA06
    PLA                         ; EA09
    STA PPUDATA                 ; EA0A
    PLA                         ; EA0D
    STA PPUDATA                 ; EA0E
    PLA                         ; EA11
    STA PPUDATA                 ; EA12
    PLA                         ; EA15
    STA PPUDATA                 ; EA16
    PLA                         ; EA19
    STA PPUDATA                 ; EA1A
    PLA                         ; EA1D
    STA PPUDATA                 ; EA1E
    PLA                         ; EA21
    STA PPUDATA                 ; EA22
    PLA                         ; EA25
    STA PPUDATA                 ; EA26
    PLA                         ; EA29
    STA PPUDATA                 ; EA2A
    PLA                         ; EA2D
    STA PPUDATA                 ; EA2E
    PLA                         ; EA31
    STA PPUDATA                 ; EA32
    PLA                         ; EA35
    STA PPUDATA                 ; EA36
    PLA                         ; EA39
    STA PPUDATA                 ; EA3A
    PLA                         ; EA3D
    STA PPUDATA                 ; EA3E
    PLA                         ; EA41
    STA PPUDATA                 ; EA42
    PLA                         ; EA45
    STA PPUDATA                 ; EA46
    PLA                         ; EA49
    STA PPUDATA                 ; EA4A
    PLA                         ; EA4D
    STA PPUDATA                 ; EA4E
    PLA                         ; EA51
    STA PPUDATA                 ; EA52
    PLA                         ; EA55
    STA PPUDATA                 ; EA56
    PLA                         ; EA59
    STA PPUDATA                 ; EA5A
    PLA                         ; EA5D
    STA PPUDATA                 ; EA5E
    PLA                         ; EA61
    STA PPUDATA                 ; EA62
    PLA                         ; EA65
    STA PPUDATA                 ; EA66
    PLA                         ; EA69
    STA PPUDATA                 ; EA6A
    LDX $39                     ; EA6D
    TXS                         ; EA6F
    RTS                         ; EA70
QueueScreenBlock:
    TYA                         ; EA71
    PHA                         ; EA72
    TXA                         ; EA73
    PHA                         ; EA74
    LDA Addr8000Bank            ; EA75
    PHA                         ; EA77
    LDA $05                     ; EA78
    LSR A                       ; EA7A
    LSR A                       ; EA7B
    CLC                         ; EA7C
    ADC $4E                     ; EA7D
    LSR A                       ; EA7F
    LSR A                       ; EA80
    LSR A                       ; EA81
    CLC                         ; EA82
    ADC #$06                    ; EA83
    STA Addr8000Bank            ; EA85
    JSR MapRom8000              ; EA87
    LDA $05                     ; EA8A
    AND #$03                    ; EA8C
    STA $01                     ; EA8E
    LDA $05                     ; EA90
    LSR A                       ; EA92
    LSR A                       ; EA93
    CLC                         ; EA94
    ADC $4E                     ; EA95
    AND #$07                    ; EA97
    ASL A                       ; EA99
    ASL A                       ; EA9A
    CLC                         ; EA9B
    ADC $01                     ; EA9C
    CLC                         ; EA9E
    ADC #$80                    ; EA9F
    STA $05                     ; EAA1
    LDA $03                     ; EAA3
    CLC                         ; EAA5
    AND #$0F                    ; EAA6
    ADC #$20                    ; EAA8
    STA $03                     ; EAAA
    LDX #$00                    ; EAAC
LEAAE:
    LDY #$00                    ; EAAE
    TXA                         ; EAB0
    PHA                         ; EAB1
    LDX VramQueueWrite          ; EAB2
    LDA $03                     ; EAB4
    STA VramQueue,X             ; EAB6
    INX                         ; EAB9
    LDA $02                     ; EABA
    STA VramQueue,X             ; EABC
    INX                         ; EABF
    LDA $06                     ; EAC0
    SEC                         ; EAC2
    SBC #$01                    ; EAC3
    ORA #$40                    ; EAC5
    STA VramQueue,X             ; EAC7
    INX                         ; EACA
LEACB:
    LDA ($04),Y                 ; EACB
    STA VramQueue,X             ; EACD
    INX                         ; EAD0
    INY                         ; EAD1
    CPY $06                     ; EAD2
    BNE LEACB                   ; EAD4
    STX VramQueueWrite          ; EAD6
    PLA                         ; EAD8
    TAX                         ; EAD9
    LDA $04                     ; EADA
    CLC                         ; EADC
    ADC #$20                    ; EADD
    STA $04                     ; EADF
    LDA $05                     ; EAE1
    ADC #$00                    ; EAE3
    STA $05                     ; EAE5
    LDA $02                     ; EAE7
    CLC                         ; EAE9
    ADC #$20                    ; EAEA
    STA $02                     ; EAEC
    LDA $03                     ; EAEE
    ADC #$00                    ; EAF0
    STA $03                     ; EAF2
    INX                         ; EAF4
    CPX $07                     ; EAF5
    BNE LEAAE                   ; EAF7
    PLA                         ; EAF9
    STA Addr8000Bank            ; EAFA
    JSR MapRom8000              ; EAFC
    PLA                         ; EAFF
    TAX                         ; EB00
    PLA                         ; EB01
    TAY                         ; EB02
    RTS                         ; EB03
QueueScreenBlock_2:
    TYA                         ; EB04
    PHA                         ; EB05
    TXA                         ; EB06
    PHA                         ; EB07
    LDA Addr8000Bank            ; EB08
    PHA                         ; EB0A
    LDA $05                     ; EB0B
    LSR A                       ; EB0D
    LSR A                       ; EB0E
    CLC                         ; EB0F
    ADC $4E                     ; EB10
    LSR A                       ; EB12
    LSR A                       ; EB13
    LSR A                       ; EB14
    CLC                         ; EB15
    ADC #$06                    ; EB16
    STA Addr8000Bank            ; EB18
    JSR MapRom8000              ; EB1A
    LDX #$00                    ; EB1D
CopyScreenAttributeRow:
    LDY #$00                    ; EB1F
CopyScreenAttribute:
    TYA                         ; EB21
    PHA                         ; EB22
    STA $17                     ; EB23
    CLC                         ; EB25
    ADC $04                     ; EB26
    STA $00                     ; EB28
    LDA $05                     ; EB2A
    ADC #$00                    ; EB2C
    AND #$03                    ; EB2E
    STA $01                     ; EB30
    LSR $01                     ; EB32
    ROR $00                     ; EB34
    LSR $01                     ; EB36
    ROR $00                     ; EB38
    LSR $01                     ; EB3A
    ROR $00                     ; EB3C
    LSR $01                     ; EB3E
    ROR $00                     ; EB40
    LSR $01                     ; EB42
    ROR $00                     ; EB44
    LSR $01                     ; EB46
    ROR $00                     ; EB48
    LSR $01                     ; EB4A
    ROR $00                     ; EB4C
    ASL $00                     ; EB4E
    ASL $00                     ; EB50
    ASL $00                     ; EB52
    LDA $04                     ; EB54
    CLC                         ; EB56
    ADC $17                     ; EB57
    AND #$1F                    ; EB59
    LSR A                       ; EB5B
    LSR A                       ; EB5C
    CLC                         ; EB5D
    ADC $00                     ; EB5E
    CLC                         ; EB60
    ADC #$C0                    ; EB61
    STA $00                     ; EB63
    LDA #$03                    ; EB65
    STA $01                     ; EB67
    LDA $05                     ; EB69
    LSR A                       ; EB6B
    LSR A                       ; EB6C
    CLC                         ; EB6D
    ADC $4E                     ; EB6E
    AND #$07                    ; EB70
    ASL A                       ; EB72
    ASL A                       ; EB73
    CLC                         ; EB74
    ADC $01                     ; EB75
    CLC                         ; EB77
    ADC #$80                    ; EB78
    STA $01                     ; EB7A
    LDY #$00                    ; EB7C
    LDA ($00),Y                 ; EB7E
    STA $0E                     ; EB80
    LDA $04                     ; EB82
    CLC                         ; EB84
    ADC $17                     ; EB85
    AND #$40                    ; EB87
    LSR A                       ; EB89
    LSR A                       ; EB8A
    LSR A                       ; EB8B
    LSR A                       ; EB8C
    LSR A                       ; EB8D
    STA $0F                     ; EB8E
    LDA $04                     ; EB90
    CLC                         ; EB92
    ADC $17                     ; EB93
    AND #$02                    ; EB95
    LSR A                       ; EB97
    CLC                         ; EB98
    ADC $0F                     ; EB99
    TAY                         ; EB9B
    LDA $0E                     ; EB9C
    AND LEC96,Y                 ; EB9E
CopyScreenAttributeShift:
    CPY #$00                    ; EBA1
    BEQ LEBAB                   ; EBA3
    LSR A                       ; EBA5
    LSR A                       ; EBA6
    DEY                         ; EBA7
    JMP CopyScreenAttributeShift; EBA8
LEBAB:
    STA $0F                     ; EBAB
    PLA                         ; EBAD
    TAY                         ; EBAE
    CLC                         ; EBAF
    ADC $02                     ; EBB0
    STA $00                     ; EBB2
    LDA $03                     ; EBB4
    ADC #$00                    ; EBB6
    AND #$03                    ; EBB8
    STA $01                     ; EBBA
    TXA                         ; EBBC
    PHA                         ; EBBD
    TYA                         ; EBBE
    PHA                         ; EBBF
    LSR $01                     ; EBC0
    ROR $00                     ; EBC2
    LSR $01                     ; EBC4
    ROR $00                     ; EBC6
    LSR $01                     ; EBC8
    ROR $00                     ; EBCA
    LSR $01                     ; EBCC
    ROR $00                     ; EBCE
    LSR $01                     ; EBD0
    ROR $00                     ; EBD2
    LSR $01                     ; EBD4
    ROR $00                     ; EBD6
    LSR $01                     ; EBD8
    ROR $00                     ; EBDA
    ASL $00                     ; EBDC
    ASL $00                     ; EBDE
    ASL $00                     ; EBE0
    LDA $02                     ; EBE2
    CLC                         ; EBE4
    ADC $17                     ; EBE5
    AND #$1F                    ; EBE7
    LSR A                       ; EBE9
    LSR A                       ; EBEA
    CLC                         ; EBEB
    ADC $00                     ; EBEC
    STA $00                     ; EBEE
    LDA $03                     ; EBF0
    AND #$04                    ; EBF2
    ASL A                       ; EBF4
    ASL A                       ; EBF5
    ASL A                       ; EBF6
    ASL A                       ; EBF7
    CLC                         ; EBF8
    ADC $00                     ; EBF9
    TAX                         ; EBFB
    LDA $03                     ; EBFC
    AND #$FC                    ; EBFE
    CLC                         ; EC00
    ADC #$03                    ; EC01
    CLC                         ; EC03
    ADC #$20                    ; EC04
    STA $01                     ; EC06
    LDA $00                     ; EC08
    CLC                         ; EC0A
    ADC #$C0                    ; EC0B
    STA $00                     ; EC0D
    LDA $02                     ; EC0F
    CLC                         ; EC11
    ADC $17                     ; EC12
    AND #$40                    ; EC14
    LSR A                       ; EC16
    LSR A                       ; EC17
    LSR A                       ; EC18
    LSR A                       ; EC19
    LSR A                       ; EC1A
    STA $0E                     ; EC1B
    LDA $02                     ; EC1D
    CLC                         ; EC1F
    ADC $17                     ; EC20
    AND #$02                    ; EC22
    LSR A                       ; EC24
    CLC                         ; EC25
    ADC $0E                     ; EC26
    ASL A                       ; EC28
    ASL A                       ; EC29
    CLC                         ; EC2A
    ADC $0F                     ; EC2B
    TAY                         ; EC2D
    LDA $0160,X                 ; EC2E
    AND LECAA,Y                 ; EC31
    ORA LEC9A,Y                 ; EC34
    STA $0160,X                 ; EC37
    LDA $0160,X                 ; EC3A
    STA $0E                     ; EC3D
    LDX VramQueueWrite          ; EC3F
    LDA $01                     ; EC41
    STA VramQueue,X             ; EC43
    INX                         ; EC46
    LDA $00                     ; EC47
    STA VramQueue,X             ; EC49
    INX                         ; EC4C
    LDA #$40                    ; EC4D
    STA VramQueue,X             ; EC4F
    INX                         ; EC52
    LDA $0E                     ; EC53
    STA VramQueue,X             ; EC55
    INX                         ; EC58
    STX VramQueueWrite          ; EC59
    PLA                         ; EC5B
    TAY                         ; EC5C
    PLA                         ; EC5D
    TAX                         ; EC5E
    INY                         ; EC5F
    INY                         ; EC60
    CPY $06                     ; EC61
    BEQ LEC68                   ; EC63
    JMP CopyScreenAttribute     ; EC65
LEC68:
    LDA $04                     ; EC68
    CLC                         ; EC6A
    ADC #$40                    ; EC6B
    STA $04                     ; EC6D
    LDA $05                     ; EC6F
    ADC #$00                    ; EC71
    STA $05                     ; EC73
    LDA $02                     ; EC75
    CLC                         ; EC77
    ADC #$40                    ; EC78
    STA $02                     ; EC7A
    LDA $03                     ; EC7C
    ADC #$00                    ; EC7E
    STA $03                     ; EC80
    INX                         ; EC82
    INX                         ; EC83
    CPX $07                     ; EC84
    BEQ LEC8B                   ; EC86
    JMP CopyScreenAttributeRow  ; EC88
LEC8B:
    PLA                         ; EC8B
    STA Addr8000Bank            ; EC8C
    JSR MapRom8000              ; EC8E
    PLA                         ; EC91
    TAX                         ; EC92
    PLA                         ; EC93
    TAY                         ; EC94
    RTS                         ; EC95
LEC96:
    .byte $03,$0C,$30,$C0
LEC9A:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LECAA:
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
    .byte $A9,$00,$85,$59,$A4,$5F,$B1,$5C,$20,$F8,$E4,$20,$3F,$E5,$E6,$5F
    .byte $A5,$5E,$29,$0F,$A8,$98,$48,$20,$7B,$E5,$68,$A8,$88,$F0,$10,$98
    .byte $48,$20,$78,$E5,$68,$A8,$A5,$36,$29,$F0,$25,$5E,$F0,$E7,$60,$A4
    .byte $5F,$B1,$5C,$C9,$FF,$F0,$36,$C9,$FE,$F0,$2B,$C9,$FD,$F0,$03,$20
    .byte $BA,$EC,$A5,$5E,$29,$0F,$A8,$98,$48,$20,$7B,$E5,$68,$A8,$88,$F0
    .byte $10,$98,$48,$20,$78,$E5,$68,$A8,$A5,$36,$29,$F0,$25,$5E,$F0,$E7
    .byte $60,$E6,$5F,$4C,$09,$EE,$A9,$00,$85,$5F,$4C,$09,$EE,$60,$A5,$3E
    .byte $09,$10,$85,$3E,$A5,$18,$29,$7F,$8D,$00,$20,$A5,$19,$09,$1E,$85
    .byte $19,$20,$66,$E4,$20,$9B,$E0,$20,$B1,$E0,$A5,$19,$8D,$01,$20,$A5
    .byte $1E,$8D,$06,$41,$A5,$60,$0A,$A8,$B9,$AB,$C1,$85,$04,$B9,$AC,$C1
    .byte $85,$05,$90,$0A,$B9,$AB,$C2,$85,$04,$B9,$AC,$C2,$85,$05,$A0,$00
    .byte $B1,$04,$85,$85,$C8,$B1,$04,$85,$86,$C8,$B1,$04,$85,$00,$C8,$B1
    .byte $04,$85,$01,$A5,$85,$85,$30,$20,$5E,$E1,$A0,$00,$B1,$00,$85,$72
    .byte $C8,$B1,$00,$85,$73,$C8,$B1,$00,$85,$74,$C8,$B1,$00,$85,$75,$C8
    .byte $B1,$00,$85,$94,$C8,$B1,$00,$85,$95,$C8,$B1,$00,$85,$87,$C8,$B1
    .byte $00,$85,$88,$C8,$B1,$00,$85,$89,$C8,$B1,$00,$85,$8A,$C8,$B1,$00
    .byte $85,$76,$C8,$B1,$00,$85,$77,$C8,$B1,$00,$85,$78,$C8,$B1,$00,$85
    .byte $79,$C8,$B1,$00,$85,$7A,$C8,$B1,$00,$85,$7B,$C8,$B1,$00,$85,$7E
    .byte $C8,$B1,$00,$85,$7F,$C8,$B1,$00,$85,$7C,$C8,$B1,$00,$85,$7D,$C8
    .byte $B1,$00,$85,$80,$C8,$B1,$00,$85,$81,$A9,$00,$85,$1B,$85,$1A,$85
    .byte $6A,$85,$6B,$A9,$00,$85,$96,$85,$97,$85,$8B,$A5,$24,$29,$6D,$09
    .byte $04,$05,$86,$85,$24,$8D,$10,$20,$A5,$24,$29,$10,$F0,$16,$A5,$48
    .byte $18,$69,$00,$0A,$18,$65,$87,$85,$87,$A5,$48,$18,$69,$00,$0A,$18
    .byte $65,$88,$85,$88,$A5,$24,$29,$10,$D0,$1C,$A5,$48,$18,$69,$00,$0A
    .byte $0A,$0A,$0A,$18,$65,$87,$85,$87,$A5,$48,$18,$69,$00,$0A,$0A,$0A
    .byte $0A,$18,$65,$88,$85,$88,$A5,$87,$85,$41,$A5,$88,$85,$42,$20,$6A
    .byte $E1,$A5,$25,$29,$F7,$05,$89,$85,$25,$8D,$18,$20,$20,$75,$F0,$A5
    .byte $7A,$85,$04,$A5,$7B,$85,$05,$A0,$00,$A2,$00,$B1,$04,$9D,$00,$04
    .byte $C8,$B1,$04,$9D,$80,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04
    .byte $9D,$20,$04,$C8,$B1,$04,$9D,$A0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2
    .byte $00,$B1,$04,$9D,$40,$04,$C8,$B1,$04,$9D,$C0,$04,$C8,$E8,$E0,$10
    .byte $D0,$EF,$A2,$00,$B1,$04,$9D,$60,$04,$C8,$B1,$04,$9D,$E0,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$AD,$00,$04,$8D,$08,$04,$8D,$10,$04,$8D,$18
    .byte $04,$20,$9B,$E0,$A5,$1A,$8D,$05,$20,$A5,$1B,$8D,$05,$20,$A5,$24
    .byte $8D,$10,$20,$A5,$18,$8D,$00,$20,$A5,$19,$8D,$01,$20,$A5,$98,$85
    .byte $30,$20,$5E,$E1,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68
    .byte $A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20,$84,$F6,$85
    .byte $84,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A5,$6A,$85,$6C,$A9,$1E
LF03A:
    PHA                         ; F03A
    LDA $63                     ; F03B
    STA $65                     ; F03D
    LDA $67                     ; F03F
    STA $69                     ; F041
    LDA $6B                     ; F043
    STA $6D                     ; F045
    JSR BuildMapRowFull         ; F047
    JSR WaitVBlankStart         ; F04A
    JSR UploadMapRow            ; F04D
    INC $6C                     ; F050
    LDA $6C                     ; F052
    CMP #$1E                    ; F054
    BNE LF05A                   ; F056
    LDA #$00                    ; F058
LF05A:
    STA $6C                     ; F05A
    AND #$01                    ; F05C
    BNE LF06E                   ; F05E
    INC $68                     ; F060
    LDA $68                     ; F062
    CMP #$10                    ; F064
    BCC LF06E                   ; F066
    LDA #$00                    ; F068
    STA $68                     ; F06A
    INC $64                     ; F06C
LF06E:
    PLA                         ; F06E
    SEC                         ; F06F
    SBC #$01                    ; F070
    BNE LF03A                   ; F072
    RTS                         ; F074
DrawMapScreen:
    LDA $63                     ; F075
    STA $65                     ; F077
    LDA $67                     ; F079
    STA $69                     ; F07B
    LDA $6B                     ; F07D
    STA $6D                     ; F07F
    LDA #$20                    ; F081
LF083:
    PHA                         ; F083
    LDA $62                     ; F084
    STA $64                     ; F086
    LDA $66                     ; F088
    STA $68                     ; F08A
    LDA $6A                     ; F08C
    STA $6C                     ; F08E
    JSR BuildMapColumnFull      ; F090
    JSR WaitVBlankStart         ; F093
    JSR UploadMapColumn         ; F096
    INC $6D                     ; F099
    LDA $6D                     ; F09B
    AND #$3F                    ; F09D
    STA $6D                     ; F09F
    AND #$01                    ; F0A1
    BNE LF0B3                   ; F0A3
    INC $69                     ; F0A5
    LDA $69                     ; F0A7
    CMP #$10                    ; F0A9
    BCC LF0B3                   ; F0AB
    LDA #$00                    ; F0AD
    STA $69                     ; F0AF
    INC $65                     ; F0B1
LF0B3:
    PLA                         ; F0B3
    SEC                         ; F0B4
    SBC #$01                    ; F0B5
    BNE LF083                   ; F0B7
    RTS                         ; F0B9
BuildMapRowFull:
; MapRowOffset, then one tile per column for 32 columns of map row $6C into $0100 (SetMetatileAttribute), PPU address in $8C/$8D, 8 attribute bytes $0160 -> $0140 (address $99/$9A), request bit 4 of $8B for UploadMapRow
    JSR MapRowOffset            ; F0BA
    LDA #$20                    ; F0BD
    STA $10                     ; F0BF
LF0C1:
    JSR MapScreenIndex          ; F0C1
    JSR MapMetatileOffset       ; F0C4
    JSR GetMapMetatile          ; F0C7
    LDA $6D                     ; F0CA
    AND #$1F                    ; F0CC
    TAX                         ; F0CE
    LDA ($04),Y                 ; F0CF
    STA $0100,X                 ; F0D1
    JSR SetMetatileAttribute    ; F0D4
    INC $6D                     ; F0D7
    LDA $6D                     ; F0D9
    AND #$1F                    ; F0DB
    STA $6D                     ; F0DD
    AND #$01                    ; F0DF
    BNE LF0F1                   ; F0E1
    INC $69                     ; F0E3
    LDA $69                     ; F0E5
    CMP #$10                    ; F0E7
    BCC LF0F1                   ; F0E9
    LDA #$00                    ; F0EB
    STA $69                     ; F0ED
    INC $65                     ; F0EF
LF0F1:
    DEC $10                     ; F0F1
    BNE LF0C1                   ; F0F3
    LDA $8B                     ; F0F5
    ORA #$10                    ; F0F7
    STA $8B                     ; F0F9
    LDA $6C                     ; F0FB
    STA $8C                     ; F0FD
    LDA #$00                    ; F0FF
    STA $8D                     ; F101
    ASL $8C                     ; F103
    ROL $8D                     ; F105
    ASL $8C                     ; F107
    ROL $8D                     ; F109
    ASL $8C                     ; F10B
    ROL $8D                     ; F10D
    ASL $8C                     ; F10F
    ROL $8D                     ; F111
    ASL $8C                     ; F113
    ROL $8D                     ; F115
    LDA $8D                     ; F117
    CLC                         ; F119
    ADC #$20                    ; F11A
    STA $8D                     ; F11C
    LDA #$23                    ; F11E
    STA $01                     ; F120
    LDA $6C                     ; F122
    AND #$1C                    ; F124
    ASL A                       ; F126
    CLC                         ; F127
    ADC #$C0                    ; F128
    STA $00                     ; F12A
    LDA #$08                    ; F12C
    STA $0F                     ; F12E
    LDA $00                     ; F130
    AND #$3F                    ; F132
    TAY                         ; F134
    LDA $01                     ; F135
    STA $9A                     ; F137
    LDA $00                     ; F139
    STA $99                     ; F13B
    LDX #$00                    ; F13D
LF13F:
    LDA $0160,Y                 ; F13F
    STA $0140,X                 ; F142
    INX                         ; F145
    TYA                         ; F146
    CLC                         ; F147
    ADC #$01                    ; F148
    TAY                         ; F14A
    DEC $0F                     ; F14B
    BNE LF13F                   ; F14D
    RTS                         ; F14F
BuildMapColumnFull:
; MapRowOffset, then 30 tiles of map column $6D into $0120, PPU address in $8E/$8F, attribute bytes into $0140, request bit 5 of $8B for UploadMapColumn
    JSR MapRowOffset            ; F150
    LDA #$1E                    ; F153
    STA $10                     ; F155
LF157:
    JSR MapScreenIndex          ; F157
    JSR MapMetatileOffset       ; F15A
    JSR GetMapMetatile          ; F15D
    LDA $6C                     ; F160
    AND #$1F                    ; F162
    TAX                         ; F164
    LDA ($04),Y                 ; F165
    STA $0120,X                 ; F167
    INY                         ; F16A
    JSR SetMetatileAttribute_2  ; F16B
    INC $6C                     ; F16E
    LDA $6C                     ; F170
    CMP #$1E                    ; F172
    BNE LF178                   ; F174
    LDA #$00                    ; F176
LF178:
    STA $6C                     ; F178
    AND #$01                    ; F17A
    BNE LF18C                   ; F17C
    INC $68                     ; F17E
    LDA $68                     ; F180
    CMP #$10                    ; F182
    BCC LF18C                   ; F184
    LDA #$00                    ; F186
    STA $68                     ; F188
    INC $64                     ; F18A
LF18C:
    DEC $10                     ; F18C
    BNE LF157                   ; F18E
    LDA $8B                     ; F190
    ORA #$20                    ; F192
    STA $8B                     ; F194
    LDA $6D                     ; F196
    STA $8E                     ; F198
    LDA #$20                    ; F19A
    STA $8F                     ; F19C
    LDA #$23                    ; F19E
    STA $01                     ; F1A0
    LDA $6D                     ; F1A2
    LSR A                       ; F1A4
    LSR A                       ; F1A5
    CLC                         ; F1A6
    ADC #$C0                    ; F1A7
    STA $00                     ; F1A9
    LDA #$08                    ; F1AB
    STA $0F                     ; F1AD
    LDA $6D                     ; F1AF
    LSR A                       ; F1B1
    LSR A                       ; F1B2
    TAY                         ; F1B3
    LDX #$08                    ; F1B4
LF1B6:
    LDA $01                     ; F1B6
    STA $0140,X                 ; F1B8
    INX                         ; F1BB
    LDA $00                     ; F1BC
    STA $0140,X                 ; F1BE
    INX                         ; F1C1
    LDA $0160,Y                 ; F1C2
    STA $0140,X                 ; F1C5
    INX                         ; F1C8
    LDA $00                     ; F1C9
    CLC                         ; F1CB
    ADC #$08                    ; F1CC
    STA $00                     ; F1CE
    TYA                         ; F1D0
    CLC                         ; F1D1
    ADC #$08                    ; F1D2
    TAY                         ; F1D4
    DEC $0F                     ; F1D5
    BNE LF1B6                   ; F1D7
    RTS                         ; F1D9
MapRowOffset:
    LDA $64                     ; F1DA
    STA $00                     ; F1DC
    LDA $73                     ; F1DE
    ASL A                       ; F1E0
    STA $01                     ; F1E1
    JSR Multiply8x8             ; F1E3
    LDA $64                     ; F1E6
    STA $03                     ; F1E8
    RTS                         ; F1EA
MapScreenIndex:
    LDA $02                     ; F1EB
    STA $17                     ; F1ED
    LDA $64                     ; F1EF
    CMP $03                     ; F1F1
    BEQ MapScreenIndexAddX      ; F1F3
    BCC LF205                   ; F1F5
    LDA $17                     ; F1F7
    CLC                         ; F1F9
    ADC $73                     ; F1FA
    CLC                         ; F1FC
    ADC $73                     ; F1FD
    STA $17                     ; F1FF
    JSR MapScreenIndexAddX      ; F201
    RTS                         ; F204
LF205:
    LDA $17                     ; F205
    SEC                         ; F207
    SBC $73                     ; F208
    SEC                         ; F20A
    SBC $73                     ; F20B
    STA $17                     ; F20D
    JSR MapScreenIndexAddX      ; F20F
    RTS                         ; F212
MapScreenIndexAddX:
    LDA $65                     ; F213
    ASL A                       ; F215
    CLC                         ; F216
    ADC $17                     ; F217
    STA $17                     ; F219
    RTS                         ; F21B
MapMetatileOffset:
    LDA $68                     ; F21C
    ASL A                       ; F21E
    ASL A                       ; F21F
    ASL A                       ; F220
    ASL A                       ; F221
    CLC                         ; F222
    ADC $69                     ; F223
    STA $16                     ; F225
    RTS                         ; F227
GetMapMetatile:
    LDA $17                     ; F228
    TAY                         ; F22A
    LDA ($76),Y                 ; F22B
    STA $04                     ; F22D
    INY                         ; F22F
    LDA ($76),Y                 ; F230
    STA $05                     ; F232
    LDY $16                     ; F234
    LDA ($04),Y                 ; F236
    STA $04                     ; F238
    STA $00                     ; F23A
    LDA #$00                    ; F23C
    STA $05                     ; F23E
    STA $01                     ; F240
    ASL $04                     ; F242
    ROL $05                     ; F244
    ASL $04                     ; F246
    ROL $05                     ; F248
    LDA $04                     ; F24A
    CLC                         ; F24C
    ADC $00                     ; F24D
    STA $04                     ; F24F
    LDA $05                     ; F251
    ADC $01                     ; F253
    STA $05                     ; F255
    LDA $04                     ; F257
    CLC                         ; F259
    ADC $78                     ; F25A
    STA $04                     ; F25C
    LDA $05                     ; F25E
    ADC $79                     ; F260
    STA $05                     ; F262
    LDA $6C                     ; F264
    AND #$01                    ; F266
    ASL A                       ; F268
    TAY                         ; F269
    LDA $6D                     ; F26A
    AND #$01                    ; F26C
    BEQ LF271                   ; F26E
    INY                         ; F270
LF271:
    RTS                         ; F271
; library code that never runs (static decode, see tools/libcode.py)
    LDA $17                     ; F272
    TAY                         ; F274
    LDA ($7C),Y                 ; F275
    STA $04                     ; F277
    INY                         ; F279
    LDA ($7C),Y                 ; F27A
    STA $05                     ; F27C
    LDY $16                     ; F27E
    LDA ($04),Y                 ; F280
    STA $04                     ; F282
    LDA #$00                    ; F284
    STA $05                     ; F286
    ASL $04                     ; F288
    ROL $05                     ; F28A
    ASL $04                     ; F28C
    ROL $05                     ; F28E
    LDA $04                     ; F290
    CLC                         ; F292
    ADC $80                     ; F293
    STA $04                     ; F295
    LDA $05                     ; F297
    ADC $81                     ; F299
    STA $05                     ; F29B
    LDA $6C                     ; F29D
    AND #$01                    ; F29F
    ASL A                       ; F2A1
    TAY                         ; F2A2
    LDA $6D                     ; F2A3
    AND #$01                    ; F2A5
    BEQ LF2AA                   ; F2A7
    INY                         ; F2A9
LF2AA:
    LDA ($04),Y                 ; F2AA
    PHA                         ; F2AC
    INY                         ; F2AD
    LDA ($04),Y                 ; F2AE
    PHA                         ; F2B0
    LDA $6C                     ; F2B1
    STA $04                     ; F2B3
    LDA #$00                    ; F2B5
    STA $05                     ; F2B7
    ASL $04                     ; F2B9
    ROL $05                     ; F2BB
    ASL $04                     ; F2BD
    ROL $05                     ; F2BF
    ASL $04                     ; F2C1
    ROL $05                     ; F2C3
    ASL $04                     ; F2C5
    ROL $05                     ; F2C7
    ASL $04                     ; F2C9
    ROL $05                     ; F2CB
    LDA $04                     ; F2CD
    CLC                         ; F2CF
    ADC $6D                     ; F2D0
    STA $04                     ; F2D2
    LDA $05                     ; F2D4
    CLC                         ; F2D6
    ADC #$7C                    ; F2D7
    STA $05                     ; F2D9
    PLA                         ; F2DB
    LDY #$00                    ; F2DC
    STA ($04),Y                 ; F2DE
    PLA                         ; F2E0
    LDY #$01                    ; F2E1
    STA ($04),Y                 ; F2E3
    RTS                         ; F2E5
; library code that never runs (static decode, see tools/libcode.py)
    LDA $17                     ; F2E6
    TAY                         ; F2E8
    LDA ($7C),Y                 ; F2E9
    STA $04                     ; F2EB
    INY                         ; F2ED
    LDA ($7C),Y                 ; F2EE
    STA $05                     ; F2F0
    LDY $16                     ; F2F2
    LDA ($04),Y                 ; F2F4
    STA $04                     ; F2F6
    LDA #$00                    ; F2F8
    STA $05                     ; F2FA
    ASL $04                     ; F2FC
    ROL $05                     ; F2FE
    ASL $04                     ; F300
    ROL $05                     ; F302
    LDA $04                     ; F304
    CLC                         ; F306
    ADC $80                     ; F307
    STA $04                     ; F309
    LDA $05                     ; F30B
    ADC $81                     ; F30D
    STA $05                     ; F30F
    LDA $6C                     ; F311
    AND #$01                    ; F313
    ASL A                       ; F315
    TAY                         ; F316
    LDA $6D                     ; F317
    AND #$01                    ; F319
    BEQ LF31E                   ; F31B
    INY                         ; F31D
LF31E:
    LDA ($04),Y                 ; F31E
    PHA                         ; F320
    INY                         ; F321
    INY                         ; F322
    LDA ($04),Y                 ; F323
    PHA                         ; F325
    LDA $6C                     ; F326
    STA $04                     ; F328
    LDA #$00                    ; F32A
    STA $05                     ; F32C
    ASL $04                     ; F32E
    ROL $05                     ; F330
    ASL $04                     ; F332
    ROL $05                     ; F334
    ASL $04                     ; F336
    ROL $05                     ; F338
    ASL $04                     ; F33A
    ROL $05                     ; F33C
    ASL $04                     ; F33E
    ROL $05                     ; F340
    LDA $04                     ; F342
    CLC                         ; F344
    ADC $6D                     ; F345
    STA $04                     ; F347
    LDA $05                     ; F349
    CLC                         ; F34B
    ADC #$7C                    ; F34C
    STA $05                     ; F34E
    PLA                         ; F350
    LDY #$00                    ; F351
    STA ($04),Y                 ; F353
    PLA                         ; F355
    LDY #$20                    ; F356
    STA ($04),Y                 ; F358
    RTS                         ; F35A
    .byte $A5,$8B,$C9,$00,$F0,$63,$C9,$FF,$F0,$5F,$C9,$80,$D0,$5B,$A5,$98
    .byte $85,$30,$20,$5E,$E1,$20,$83,$F7,$20,$FD,$F5,$20,$98,$F6,$20,$C5
    .byte $F3,$20,$51,$F4,$A5,$85,$85,$30,$20,$5E,$E1,$20,$20,$F5,$20,$6A
    .byte $F5,$20,$8C,$F5,$20,$DB,$F5,$A9,$00,$85,$01,$A5,$82,$10,$04,$A9
    .byte $FF,$85,$01,$A5,$90,$18,$65,$82,$85,$90,$A5,$91,$65,$01,$85,$91
    .byte $A9,$00,$85,$01,$A5,$83,$10,$04,$A9,$FF,$85,$01,$A5,$92,$18,$65
    .byte $83,$85,$92,$A5,$93,$65,$01,$85,$93,$60
ApplyMapScroll:
; library code that never runs (static decode, see tools/libcode.py)
    LDA $84                     ; F3C5
    AND #$01                    ; F3C7
    BEQ LF3E5                   ; F3C9
    LDA $83                     ; F3CB
    CMP #$80                    ; F3CD
    BCS LF3E5                   ; F3CF
    LDA ScrollX                 ; F3D1
    CLC                         ; F3D3
    ADC $83                     ; F3D4
    STA ScrollX                 ; F3D6
    LSR A                       ; F3D8
    LSR A                       ; F3D9
    LSR A                       ; F3DA
    CMP $6B                     ; F3DB
    BEQ LF3E5                   ; F3DD
    LDA $8B                     ; F3DF
    ORA #$01                    ; F3E1
    STA $8B                     ; F3E3
LF3E5:
    LDA $84                     ; F3E5
    AND #$02                    ; F3E7
    BEQ LF405                   ; F3E9
    LDA $83                     ; F3EB
    CMP #$80                    ; F3ED
    BCC LF405                   ; F3EF
    LDA ScrollX                 ; F3F1
    CLC                         ; F3F3
    ADC $83                     ; F3F4
    STA ScrollX                 ; F3F6
    LSR A                       ; F3F8
    LSR A                       ; F3F9
    LSR A                       ; F3FA
    CMP $6B                     ; F3FB
    BEQ LF405                   ; F3FD
    LDA $8B                     ; F3FF
    ORA #$02                    ; F401
    STA $8B                     ; F403
LF405:
    LDA $84                     ; F405
    AND #$04                    ; F407
    BEQ LF42B                   ; F409
    LDA $82                     ; F40B
    CMP #$80                    ; F40D
    BCS LF42B                   ; F40F
    LDA ScrollY                 ; F411
    CLC                         ; F413
    ADC $82                     ; F414
    CMP #$F0                    ; F416
    BCC LF41C                   ; F418
    LDA #$00                    ; F41A
LF41C:
    STA ScrollY                 ; F41C
    LSR A                       ; F41E
    LSR A                       ; F41F
    LSR A                       ; F420
    CMP $6A                     ; F421
    BEQ LF42B                   ; F423
    LDA $8B                     ; F425
    ORA #$04                    ; F427
    STA $8B                     ; F429
LF42B:
    LDA $84                     ; F42B
    AND #$08                    ; F42D
    BEQ LF450                   ; F42F
    LDA $82                     ; F431
    CMP #$80                    ; F433
    BCC LF450                   ; F435
    LDA ScrollY                 ; F437
    CLC                         ; F439
    ADC $82                     ; F43A
    BCS LF441                   ; F43C
    SEC                         ; F43E
    SBC #$10                    ; F43F
LF441:
    STA ScrollY                 ; F441
    LSR A                       ; F443
    LSR A                       ; F444
    LSR A                       ; F445
    CMP $6A                     ; F446
    BEQ LF450                   ; F448
    LDA $8B                     ; F44A
    ORA #$08                    ; F44C
    STA $8B                     ; F44E
LF450:
    RTS                         ; F450
MoveMapCamera:
; library code that never runs (static decode, see tools/libcode.py)
    LDA $8B                     ; F451
    AND #$01                    ; F453
    BEQ LF481                   ; F455
    INC $6B                     ; F457
    LDA $6B                     ; F459
    AND #$1F                    ; F45B
    STA $6B                     ; F45D
    AND #$01                    ; F45F
    BNE LF481                   ; F461
    INC $67                     ; F463
    LDA $67                     ; F465
    CMP #$10                    ; F467
    BCC LF481                   ; F469
    LDA #$00                    ; F46B
    STA $67                     ; F46D
    INC $63                     ; F46F
    LDA $9B                     ; F471
    AND #$40                    ; F473
    BEQ LF481                   ; F475
    LDA $63                     ; F477
    CMP $73                     ; F479
    BNE LF481                   ; F47B
    LDA #$00                    ; F47D
    STA $63                     ; F47F
LF481:
    LDA $8B                     ; F481
    AND #$02                    ; F483
    BEQ LF4B4                   ; F485
    DEC $6B                     ; F487
    LDA $6B                     ; F489
    AND #$1F                    ; F48B
    STA $6B                     ; F48D
    AND #$01                    ; F48F
    BEQ LF4B4                   ; F491
    DEC $67                     ; F493
    LDA $67                     ; F495
    CMP #$FF                    ; F497
    BCC LF4B4                   ; F499
    LDA #$0F                    ; F49B
    STA $67                     ; F49D
    DEC $63                     ; F49F
    LDA $9B                     ; F4A1
    AND #$40                    ; F4A3
    BEQ LF4B4                   ; F4A5
    LDA $63                     ; F4A7
    CMP #$FF                    ; F4A9
    BNE LF4B4                   ; F4AB
    LDA $73                     ; F4AD
    SEC                         ; F4AF
    SBC #$01                    ; F4B0
    STA $63                     ; F4B2
LF4B4:
    LDA $8B                     ; F4B4
    AND #$04                    ; F4B6
    BEQ LF4E8                   ; F4B8
    INC $6A                     ; F4BA
    LDA $6A                     ; F4BC
    CMP #$1E                    ; F4BE
    BNE LF4C4                   ; F4C0
    LDA #$00                    ; F4C2
LF4C4:
    STA $6A                     ; F4C4
    AND #$01                    ; F4C6
    BNE LF4E8                   ; F4C8
    INC $66                     ; F4CA
    LDA $66                     ; F4CC
    CMP #$10                    ; F4CE
    BCC LF4E8                   ; F4D0
    LDA #$00                    ; F4D2
    STA $66                     ; F4D4
    INC $62                     ; F4D6
    LDA $9B                     ; F4D8
    AND #$80                    ; F4DA
    BEQ LF4E8                   ; F4DC
    LDA $62                     ; F4DE
    CMP $72                     ; F4E0
    BNE LF4E8                   ; F4E2
    LDA #$00                    ; F4E4
    STA $62                     ; F4E6
LF4E8:
    LDA $8B                     ; F4E8
    AND #$08                    ; F4EA
    BEQ LF51F                   ; F4EC
    DEC $6A                     ; F4EE
    LDA $6A                     ; F4F0
    CMP #$FF                    ; F4F2
    BNE LF4F8                   ; F4F4
    LDA #$1D                    ; F4F6
LF4F8:
    STA $6A                     ; F4F8
    AND #$01                    ; F4FA
    BEQ LF51F                   ; F4FC
    DEC $66                     ; F4FE
    LDA $66                     ; F500
    CMP #$FF                    ; F502
    BCC LF51F                   ; F504
    LDA #$0F                    ; F506
    STA $66                     ; F508
    DEC $62                     ; F50A
    LDA $9B                     ; F50C
    AND #$80                    ; F50E
    BEQ LF51F                   ; F510
    LDA $62                     ; F512
    CMP #$FF                    ; F514
    BNE LF51F                   ; F516
    LDA $72                     ; F518
    SEC                         ; F51A
    SBC #$01                    ; F51B
    STA $62                     ; F51D
LF51F:
    RTS                         ; F51F
    .byte $A5,$8B,$29,$01,$F0,$43,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$18,$69,$1F,$29
    .byte $1F,$85,$6D,$A5,$6D,$49,$01,$29,$01,$18,$65,$69,$18,$69,$0F,$C9
    .byte $10,$90,$11,$E6,$65,$48,$A5,$65,$C5,$73,$D0,$04,$A9,$00,$85,$65
    .byte $68,$38,$E9,$10,$85,$69,$20,$50,$F1,$60,$A5,$8B,$29,$02,$F0,$1B
    .byte $A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69
    .byte $A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20,$50,$F1,$60,$A5,$8B,$29,$04
    .byte $F0,$48,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67
    .byte $85,$69,$A5,$6A,$18,$69,$1D,$C9,$1E,$90,$03,$38,$E9,$1E,$85,$6C
    .byte $A5,$6C,$49,$01,$29,$01,$18,$65,$68,$18,$69,$0E,$C9,$10,$90,$11
    .byte $E6,$64,$48,$A5,$64,$C5,$72,$D0,$04,$A9,$00,$85,$64,$68,$38,$E9
    .byte $10,$85,$68,$A5,$6B,$85,$6D,$20,$BA,$F0,$60,$A5,$8B,$29,$08,$F0
    .byte $1B,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85
    .byte $69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20,$BA,$F0,$60,$A5,$9B,$29
    .byte $40,$D0,$3D,$A5,$83,$C9,$80,$B0,$19,$A9,$10,$85,$0F,$20,$E0,$F7
    .byte $90,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$01,$D0,$04,$A9,$00
    .byte $85,$83,$A5,$83,$C9,$80,$90,$18,$A5,$63,$D0,$14,$A5,$67,$D0,$10
    .byte $A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$02,$D0,$04,$A9,$00,$85,$83
    .byte $A5,$9B,$29,$80,$D0,$3D,$A5,$82,$C9,$80,$B0,$19,$A9,$0F,$85,$0F
    .byte $20,$1C,$F8,$90,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84,$29,$04,$D0
    .byte $04,$A9,$00,$85,$82,$A5,$82,$C9,$80,$90,$18,$A5,$62,$D0,$14,$A5
    .byte $66,$D0,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84,$29,$08,$D0,$04,$A9
    .byte $00,$85,$82,$60
GetMapScreenInfo:
; library code that never runs (static decode, see tools/libcode.py)
    LDA $64                     ; F684
    STA $00                     ; F686
    LDA $73                     ; F688
    STA $01                     ; F68A
    JSR Multiply8x8             ; F68C
    LDA $02                     ; F68F
    CLC                         ; F691
    ADC $65                     ; F692
    TAY                         ; F694
    LDA ($7E),Y                 ; F695
    RTS                         ; F697
    .byte $A5,$9B,$29,$40,$D0,$6F,$A5,$83,$C9,$80,$B0,$33,$A5,$6D,$29,$01
    .byte $F0,$2D,$A5,$1A,$18,$65,$83,$4A,$4A,$4A,$C5,$6D,$F0,$21,$A9,$11
    .byte $85,$0F,$20,$E0,$F7,$B0,$0F,$A5,$69,$C9,$0F,$90,$12,$E6,$65,$20
    .byte $84,$F6,$29,$01,$D0,$09,$A9,$08,$38,$E5,$1A,$29,$07,$85,$83,$A5
    .byte $83,$C9,$80,$90,$30,$A5,$6D,$29,$01,$D0,$2A,$A5,$1A,$18,$65,$83
    .byte $4A,$4A,$4A,$C5,$6D,$F0,$1E,$A5,$65,$05,$69,$F0,$0D,$A5,$69,$D0
    .byte $14,$C6,$65,$20,$84,$F6,$29,$02,$D0,$0B,$A5,$1A,$29,$07,$49,$FF
    .byte $18,$69,$01,$85,$83,$A5,$9B,$29,$80,$D0,$6F,$A5,$82,$C9,$80,$B0
    .byte $33,$A5,$6C,$29,$01,$F0,$2D,$A5,$1B,$18,$65,$82,$4A,$4A,$4A,$C5
    .byte $6C,$F0,$21,$A9,$10,$85,$0F,$20,$1C,$F8,$B0,$0F,$A5,$68,$C9,$0E
    .byte $90,$12,$E6,$64,$20,$84,$F6,$29,$04,$D0,$09,$A9,$08,$38,$E5,$1B
    .byte $29,$07,$85,$82,$A5,$82,$C9,$80,$90,$30,$A5,$6C,$29,$01,$D0,$2A
    .byte $A5,$1B,$18,$65,$82,$4A,$4A,$4A,$C5,$6C,$F0,$1E,$A5,$64,$05,$68
    .byte $F0,$0D,$A5,$68,$D0,$14,$C6,$64,$20,$84,$F6,$29,$08,$D0,$0B,$A5
    .byte $1B,$29,$07,$49,$FF,$18,$69,$01,$85,$82,$60,$A5,$62,$85,$64,$A5
    .byte $63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5
    .byte $6B,$85,$6D,$A5,$84,$29,$80,$D0,$3E,$A5,$68,$D0,$1B,$A5,$6C,$29
    .byte $01,$D0,$15,$A5,$1B,$29,$07,$D0,$0F,$A5,$84,$29,$03,$85,$84,$20
    .byte $84,$F6,$29,$0C,$05,$84,$85,$84,$A5,$69,$D0,$1B,$A5,$6D,$29,$01
    .byte $D0,$15,$A5,$1A,$29,$07,$D0,$0F,$A5,$84,$29,$0C,$85,$84,$20,$84
    .byte $F6,$29,$03,$05,$84,$85,$84,$60,$A5,$63,$85,$00,$A9,$00,$85,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $A5,$00,$18,$65,$67,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18
    .byte $65,$0F,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5,$94,$A5
    .byte $01,$E5,$95,$60,$A5,$62,$85,$00,$A9,$00,$85,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18,$65
    .byte $66,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5,$74,$A5,$01,$E5,$75,$60
SetMetatileAttribute:
    LDA $6C                     ; F858
    AND #$1C                    ; F85A
    ASL A                       ; F85C
    ASL A                       ; F85D
    ASL A                       ; F85E
    ORA $6D                     ; F85F
    LSR A                       ; F861
    LSR A                       ; F862
    TAX                         ; F863
    LDA $6D                     ; F864
    AND #$02                    ; F866
    LSR A                       ; F868
    LSR A                       ; F869
    PHP                         ; F86A
    LDA $6C                     ; F86B
    AND #$02                    ; F86D
    LSR A                       ; F86F
    PLP                         ; F870
    ROL A                       ; F871
    ASL A                       ; F872
    ASL A                       ; F873
    LDY #$04                    ; F874
    CLC                         ; F876
    ADC ($04),Y                 ; F877
    TAY                         ; F879
    LDA $0160,X                 ; F87A
    AND LF8C6,Y                 ; F87D
    ORA LF8B6,Y                 ; F880
    STA $0160,X                 ; F883
    RTS                         ; F886
SetMetatileAttribute_2:
    LDA $6C                     ; F887
    AND #$1C                    ; F889
    ASL A                       ; F88B
    ASL A                       ; F88C
    ASL A                       ; F88D
    ORA $6D                     ; F88E
    LSR A                       ; F890
    LSR A                       ; F891
    TAX                         ; F892
    LDA $6D                     ; F893
    AND #$02                    ; F895
    LSR A                       ; F897
    LSR A                       ; F898
    PHP                         ; F899
    LDA $6C                     ; F89A
    AND #$02                    ; F89C
    LSR A                       ; F89E
    PLP                         ; F89F
    ROL A                       ; F8A0
    ASL A                       ; F8A1
    ASL A                       ; F8A2
    LDY #$04                    ; F8A3
    CLC                         ; F8A5
    ADC ($04),Y                 ; F8A6
    TAY                         ; F8A8
    LDA $0160,X                 ; F8A9
    AND LF8C6,Y                 ; F8AC
    ORA LF8B6,Y                 ; F8AF
    STA $0160,X                 ; F8B2
    RTS                         ; F8B5
LF8B6:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF8C6:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
    .byte $A5,$30,$48,$A5,$98,$85,$30,$20,$5E,$E1,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$7C,$85,$04
    .byte $C8,$B1,$7C,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65,$80,$85,$04,$A5,$05,$65,$81
    .byte $85,$05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$5E,$E1,$98,$60
    .byte $A5,$30,$48,$A5,$85,$85,$30,$20,$5E,$E1,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$76,$85,$04
    .byte $C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$5E,$E1,$98,$60
    .byte $A5,$30,$48,$A5,$85,$85,$30,$20,$5E,$E1,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$76,$85,$04
    .byte $C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$85,$0F,$A9,$00,$85,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$0F,$85,$04,$A5,$05
    .byte $69,$00,$85,$05,$A5,$04,$18,$65,$78,$85,$04,$A5,$05,$65,$79,$85
    .byte $05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A
    .byte $18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$5E,$E1,$98,$60,$A9
    .byte $00,$85,$0F,$A5,$12,$18,$65,$1B,$38,$E5,$90,$4A,$4A,$4A,$85,$12
    .byte $A5,$14,$18,$65,$1A,$38,$E5,$92,$4A,$4A,$4A,$85,$14,$A9,$00,$85
    .byte $13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26
    .byte $13,$06,$12,$26,$13,$A5,$12,$18,$65,$14,$85,$12,$A5,$13,$18,$69
    .byte $20,$85,$13,$A6,$2D,$A5,$13,$9D,$00,$03,$E8,$A5,$12,$9D,$00,$03
    .byte $E8,$A9,$00,$09,$40,$9D,$00,$03,$E8,$A5,$0F,$9D,$00,$03,$E8,$86
    .byte $2D,$60
DrawObjects:
    LDA NMIFlag                 ; FA68
    ORA #$20                    ; FA6A
    STA NMIFlag                 ; FA6C
    LDX #$00                    ; FA6E
    STX $16                     ; FA70
LFA72:
    LDX $16                     ; FA72
    LDA $60B8,X                 ; FA74
    AND #$C0                    ; FA77
    BEQ LFAC8                   ; FA79
    LDA $6058,X                 ; FA7B
    CMP #$FF                    ; FA7E
    BEQ LFAC8                   ; FA80
    LDA $60C8,X                 ; FA82
    AND #$80                    ; FA85
    BNE LFAA9                   ; FA87
    LDA $6020,X                 ; FA89
    SEC                         ; FA8C
    SBC $90                     ; FA8D
    STA $6048,X                 ; FA8F
    LDA $6028,X                 ; FA92
    SBC $91                     ; FA95
    BNE LFAC8                   ; FA97
    LDA $6038,X                 ; FA99
    SEC                         ; FA9C
    SBC $92                     ; FA9D
    STA $6050,X                 ; FA9F
    LDA $6040,X                 ; FAA2
    SBC $93                     ; FAA5
    BNE LFAC8                   ; FAA7
LFAA9:
    LDA $6048,X                 ; FAA9
    STA $AF                     ; FAAC
    LDA $6050,X                 ; FAAE
    STA $B1                     ; FAB1
    LDA $6060,X                 ; FAB3
    STA $B4                     ; FAB6
    LDA $6160,X                 ; FAB8
    STA $B9                     ; FABB
    LDA $6158,X                 ; FABD
    STA Addr8000Bank            ; FAC0
    JSR MapRom8000              ; FAC2
    JSR DrawObject              ; FAC5
LFAC8:
    LDX $16                     ; FAC8
    INX                         ; FACA
    STX $16                     ; FACB
    CPX #$08                    ; FACD
    BNE LFA72                   ; FACF
    LDA NMIFlag                 ; FAD1
    AND #$DF                    ; FAD3
    STA NMIFlag                 ; FAD5
    RTS                         ; FAD7
DrawObject:
    LDA $6058,X                 ; FAD8
    ASL A                       ; FADB
    TAY                         ; FADC
    LDA $8001,Y                 ; FADD
    STA $04                     ; FAE0
    LDA $8002,Y                 ; FAE2
    STA $05                     ; FAE5
    BCC LFAF3                   ; FAE7
    LDA $8101,Y                 ; FAE9
    STA $04                     ; FAEC
    LDA $8102,Y                 ; FAEE
    STA $05                     ; FAF1
LFAF3:
    LDA $60E8,X                 ; FAF3
    AND #$80                    ; FAF6
    BEQ LFB0B                   ; FAF8
    JSR SetObjectChrBanks       ; FAFA
    JSR SetObjectPalettes       ; FAFD
    JSR SetObjectHitbox         ; FB00
    LDA $60E8,X                 ; FB03
    AND #$7F                    ; FB06
    STA $60E8,X                 ; FB08
LFB0B:
    JSR DrawSpriteRecord        ; FB0B
    RTS                         ; FB0E
SetObjectHitbox:
    LDY #$0A                    ; FB0F
    LDA ($04),Y                 ; FB11
    STA $6130,X                 ; FB13
    INY                         ; FB16
    LDA ($04),Y                 ; FB17
    STA $6138,X                 ; FB19
    INY                         ; FB1C
    LDA ($04),Y                 ; FB1D
    STA $6140,X                 ; FB1F
    INY                         ; FB22
    LDA ($04),Y                 ; FB23
    STA $6148,X                 ; FB25
    INY                         ; FB28
    LDA ($04),Y                 ; FB29
    STA $61D0,X                 ; FB2B
    INY                         ; FB2E
    LDA ($04),Y                 ; FB2F
    STA $61D8,X                 ; FB31
    INY                         ; FB34
    LDA ($04),Y                 ; FB35
    STA $61E0,X                 ; FB37
    INY                         ; FB3A
    LDA ($04),Y                 ; FB3B
    STA $61E8,X                 ; FB3D
    RTS                         ; FB40
SetObjectChrBanks:
    LDY #$00                    ; FB41
    LDA ($04),Y                 ; FB43
    STA $00                     ; FB45
    INY                         ; FB47
    LDA ($04),Y                 ; FB48
    STA $01                     ; FB4A
SetSpriteChrBanks:
    LSR $01                     ; FB4C
    ROR $00                     ; FB4E
    LSR $01                     ; FB50
    ROR $00                     ; FB52
    LSR $01                     ; FB54
    ROR $00                     ; FB56
    LSR $01                     ; FB58
    ROR $00                     ; FB5A
    LSR $01                     ; FB5C
    ROR $00                     ; FB5E
    LSR $01                     ; FB60
    ROR $00                     ; FB62
    LDA Reg2010_Shadow          ; FB64
    AND #$08                    ; FB66
    BEQ LFB75                   ; FB68
    LDA LaunchChrBase           ; FB6A
    ASL A                       ; FB6C
    CLC                         ; FB6D
    ADC #$06                    ; FB6E
    CLC                         ; FB70
    ADC $00                     ; FB71
    STA $00                     ; FB73
LFB75:
    LDA Reg2010_Shadow          ; FB75
    AND #$08                    ; FB77
    BNE LFB89                   ; FB79
    LDA LaunchChrBase           ; FB7B
    ASL A                       ; FB7D
    CLC                         ; FB7E
    ADC #$06                    ; FB7F
    ASL A                       ; FB81
    ASL A                       ; FB82
    ASL A                       ; FB83
    CLC                         ; FB84
    ADC $00                     ; FB85
    STA $00                     ; FB87
LFB89:
    LDA $B9                     ; FB89
    AND #$07                    ; FB8B
    STA $01                     ; FB8D
    LDA $B9                     ; FB8F
    AND #$F0                    ; FB91
    LSR A                       ; FB93
    LSR A                       ; FB94
    LSR A                       ; FB95
    LSR A                       ; FB96
    LSR A                       ; FB97
    LSR A                       ; FB98
    TAY                         ; FB99
LFB9A:
    LDA $00                     ; FB9A
    STA a:ChrBank1000,Y         ; FB9C
    INY                         ; FB9F
    TYA                         ; FBA0
    AND #$03                    ; FBA1
    TAY                         ; FBA3
    INC $00                     ; FBA4
    DEC $01                     ; FBA6
    BNE LFB9A                   ; FBA8
    RTS                         ; FBAA
SetObjectPalettes:
    LDX #$00                    ; FBAB
    LDY #$02                    ; FBAD
    STY $03                     ; FBAF
SetObjectPalettesNext:
    LDY $03                     ; FBB1
    LDA ($04),Y                 ; FBB3
    STA $00                     ; FBB5
    INY                         ; FBB7
    LDA ($04),Y                 ; FBB8
    STA $01                     ; FBBA
    INY                         ; FBBC
    STY $03                     ; FBBD
    LDA $00                     ; FBBF
    ORA $01                     ; FBC1
    BNE LFBC8                   ; FBC3
    JMP LFC57                   ; FBC5
LFBC8:
    LDA $03                     ; FBC8
    SEC                         ; FBCA
    SBC #$04                    ; FBCB
    ASL A                       ; FBCD
    CLC                         ; FBCE
    ADC #$10                    ; FBCF
    TAX                         ; FBD1
    LDY #$00                    ; FBD2
    INY                         ; FBD4
    INX                         ; FBD5
    LDA ($00),Y                 ; FBD6
    INY                         ; FBD8
    STA PaletteBuffer,X         ; FBD9
    INX                         ; FBDC
    LDA ($00),Y                 ; FBDD
    INY                         ; FBDF
    STA PaletteBuffer,X         ; FBE0
    INX                         ; FBE3
    LDA ($00),Y                 ; FBE4
    INY                         ; FBE6
    STA PaletteBuffer,X         ; FBE7
    INX                         ; FBEA
    TXA                         ; FBEB
    SEC                         ; FBEC
    SBC #$04                    ; FBED
    CLC                         ; FBEF
    ADC #$20                    ; FBF0
    TAX                         ; FBF2
    LDA ($00),Y                 ; FBF3
    INY                         ; FBF5
    STA PaletteBuffer,X         ; FBF6
    INX                         ; FBF9
    LDA ($00),Y                 ; FBFA
    INY                         ; FBFC
    STA PaletteBuffer,X         ; FBFD
    INX                         ; FC00
    LDA ($00),Y                 ; FC01
    INY                         ; FC03
    STA PaletteBuffer,X         ; FC04
    INX                         ; FC07
    LDA ($00),Y                 ; FC08
    INY                         ; FC0A
    STA PaletteBuffer,X         ; FC0B
    INX                         ; FC0E
    TXA                         ; FC0F
    SEC                         ; FC10
    SBC #$04                    ; FC11
    CLC                         ; FC13
    ADC #$20                    ; FC14
    TAX                         ; FC16
    LDA ($00),Y                 ; FC17
    INY                         ; FC19
    STA PaletteBuffer,X         ; FC1A
    INX                         ; FC1D
    LDA ($00),Y                 ; FC1E
    INY                         ; FC20
    STA PaletteBuffer,X         ; FC21
    INX                         ; FC24
    LDA ($00),Y                 ; FC25
    INY                         ; FC27
    STA PaletteBuffer,X         ; FC28
    INX                         ; FC2B
    LDA ($00),Y                 ; FC2C
    INY                         ; FC2E
    STA PaletteBuffer,X         ; FC2F
    INX                         ; FC32
    TXA                         ; FC33
    SEC                         ; FC34
    SBC #$04                    ; FC35
    CLC                         ; FC37
    ADC #$20                    ; FC38
    TAX                         ; FC3A
    LDA ($00),Y                 ; FC3B
    INY                         ; FC3D
    STA PaletteBuffer,X         ; FC3E
    INX                         ; FC41
    LDA ($00),Y                 ; FC42
    INY                         ; FC44
    STA PaletteBuffer,X         ; FC45
    INX                         ; FC48
    LDA ($00),Y                 ; FC49
    INY                         ; FC4B
    STA PaletteBuffer,X         ; FC4C
    INX                         ; FC4F
    LDA ($00),Y                 ; FC50
    INY                         ; FC52
    STA PaletteBuffer,X         ; FC53
    INX                         ; FC56
LFC57:
    LDY $03                     ; FC57
    CPY #$0A                    ; FC59
    BEQ LFC60                   ; FC5B
    JMP SetObjectPalettesNext   ; FC5D
LFC60:
    LDX $16                     ; FC60
    RTS                         ; FC62
DrawSpriteRecord:
    LDY #$13                    ; FC63
    LDA ($04),Y                 ; FC65
    STA $06                     ; FC67
    INY                         ; FC69
LFC6A:
    LDX $38                     ; FC6A
    LDA ($04),Y                 ; FC6C
    CLC                         ; FC6E
    ADC $AF                     ; FC6F
    STA OAMBuffer,X             ; FC71
    INY                         ; FC74
    LDA ($04),Y                 ; FC75
    CLC                         ; FC77
    ADC $B1                     ; FC78
    STA $0203,X                 ; FC7A
    INY                         ; FC7D
    LDA $B9                     ; FC7E
    AND #$F0                    ; FC80
    CLC                         ; FC82
    ADC ($04),Y                 ; FC83
    STA $0201,X                 ; FC85
    INY                         ; FC88
    LDA $B4                     ; FC89
    AND #$21                    ; FC8B
    EOR ($04),Y                 ; FC8D
    STA $0202,X                 ; FC8F
    INY                         ; FC92
    LDA $B1                     ; FC93
    SEC                         ; FC95
    SBC $0203,X                 ; FC96
    BCS LFC9D                   ; FC99
    EOR #$FF                    ; FC9B
LFC9D:
    CMP #$80                    ; FC9D
    BCC LFCA6                   ; FC9F
    LDA #$F4                    ; FCA1
    STA OAMBuffer,X             ; FCA3
LFCA6:
    LDA $38                     ; FCA6
    CLC                         ; FCA8
    ADC #$04                    ; FCA9
    STA $38                     ; FCAB
    DEC $06                     ; FCAD
    BNE LFC6A                   ; FCAF
    RTS                         ; FCB1
ClrACTFun:
    LDA #$F8                    ; FCB2
    STA OAMBuffer               ; FCB4
    STA $0204                   ; FCB7
    STA $0208                   ; FCBA
    STA $020C                   ; FCBD
    STA $0210                   ; FCC0
    STA $0214                   ; FCC3
    STA $0218                   ; FCC6
    STA $021C                   ; FCC9
    STA $0220                   ; FCCC
    STA $0224                   ; FCCF
    STA $0228                   ; FCD2
    STA $022C                   ; FCD5
    STA $0230                   ; FCD8
    STA $0234                   ; FCDB
    STA $0238                   ; FCDE
    STA $023C                   ; FCE1
    STA $0240                   ; FCE4
    STA $0244                   ; FCE7
    STA $0248                   ; FCEA
    STA $024C                   ; FCED
    STA $0250                   ; FCF0
    STA $0254                   ; FCF3
    STA $0258                   ; FCF6
    STA $025C                   ; FCF9
    STA $0260                   ; FCFC
    STA $0264                   ; FCFF
    STA $0268                   ; FD02
    STA $026C                   ; FD05
    STA $0270                   ; FD08
    STA $0274                   ; FD0B
    STA $0278                   ; FD0E
    STA $027C                   ; FD11
    STA $0280                   ; FD14
    STA $0284                   ; FD17
    STA $0288                   ; FD1A
    STA $028C                   ; FD1D
    STA $0290                   ; FD20
    STA $0294                   ; FD23
    STA $0298                   ; FD26
    STA $029C                   ; FD29
    STA $02A0                   ; FD2C
    STA $02A4                   ; FD2F
    STA $02A8                   ; FD32
    STA $02AC                   ; FD35
    STA $02B0                   ; FD38
    STA $02B4                   ; FD3B
    STA $02B8                   ; FD3E
    STA $02BC                   ; FD41
    STA $02C0                   ; FD44
    STA $02C4                   ; FD47
    STA $02C8                   ; FD4A
    STA $02CC                   ; FD4D
    STA $02D0                   ; FD50
    STA $02D4                   ; FD53
    STA $02D8                   ; FD56
    STA $02DC                   ; FD59
    STA $02E0                   ; FD5C
    STA $02E4                   ; FD5F
    STA $02E8                   ; FD62
    STA $02EC                   ; FD65
    STA $02F0                   ; FD68
    STA $02F4                   ; FD6B
    STA $02F8                   ; FD6E
    STA $02FC                   ; FD71
    LDA #$00                    ; FD74
    STA $38                     ; FD76
    RTS                         ; FD78
DrawSpriteByIndex:
    ASL A                       ; FD79
    TAY                         ; FD7A
    LDA $8001,Y                 ; FD7B
    STA $04                     ; FD7E
    LDA $8002,Y                 ; FD80
    STA $05                     ; FD83
    BCC LFD91                   ; FD85
    LDA $8101,Y                 ; FD87
    STA $04                     ; FD8A
    LDA $8102,Y                 ; FD8C
    STA $05                     ; FD8F
LFD91:
    JSR DrawSpriteRecord        ; FD91
    RTS                         ; FD94
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FD95
    JSR LoadPaletteBlock1       ; FD98
    JSR LoadPaletteBlock2       ; FD9B
    JSR LoadPaletteBlock3       ; FD9E
    RTS                         ; FDA1
LoadPaletteBlock0:
    LDY #$00                    ; FDA2
    LDX #$00                    ; FDA4
    JSR CopyPaletteBlock        ; FDA6
    RTS                         ; FDA9
LoadPaletteBlock1:
    LDY #$10                    ; FDAA
    LDX #$04                    ; FDAC
    JSR CopyPaletteBlock        ; FDAE
    RTS                         ; FDB1
LoadPaletteBlock2:
    LDY #$20                    ; FDB2
    LDX #$08                    ; FDB4
    JSR CopyPaletteBlock        ; FDB6
    RTS                         ; FDB9
LoadPaletteBlock3:
    LDY #$30                    ; FDBA
    LDX #$0C                    ; FDBC
    JSR CopyPaletteBlock        ; FDBE
    RTS                         ; FDC1
CopyPaletteBlock:
    LDA ($04),Y                 ; FDC2
    STA $0410,X                 ; FDC4
    INY                         ; FDC7
    LDA ($04),Y                 ; FDC8
    STA $0411,X                 ; FDCA
    INY                         ; FDCD
    LDA ($04),Y                 ; FDCE
    STA $0412,X                 ; FDD0
    INY                         ; FDD3
    LDA ($04),Y                 ; FDD4
    STA $0413,X                 ; FDD6
    INY                         ; FDD9
    LDA ($04),Y                 ; FDDA
    STA $0430,X                 ; FDDC
    INY                         ; FDDF
    LDA ($04),Y                 ; FDE0
    STA $0431,X                 ; FDE2
    INY                         ; FDE5
    LDA ($04),Y                 ; FDE6
    STA $0432,X                 ; FDE8
    INY                         ; FDEB
    LDA ($04),Y                 ; FDEC
    STA $0433,X                 ; FDEE
    INY                         ; FDF1
    LDA ($04),Y                 ; FDF2
    STA $0450,X                 ; FDF4
    INY                         ; FDF7
    LDA ($04),Y                 ; FDF8
    STA $0451,X                 ; FDFA
    INY                         ; FDFD
    LDA ($04),Y                 ; FDFE
    STA $0452,X                 ; FE00
    INY                         ; FE03
    LDA ($04),Y                 ; FE04
    STA $0453,X                 ; FE06
    INY                         ; FE09
    LDA ($04),Y                 ; FE0A
    STA $0470,X                 ; FE0C
    INY                         ; FE0F
    LDA ($04),Y                 ; FE10
    STA $0471,X                 ; FE12
    INY                         ; FE15
    LDA ($04),Y                 ; FE16
    STA $0472,X                 ; FE18
    INY                         ; FE1B
    LDA ($04),Y                 ; FE1C
    STA $0473,X                 ; FE1E
    LDA PaletteBuffer,X         ; FE21
    STA $0410,X                 ; FE24
    RTS                         ; FE27
ProMain:
    CLD                         ; FE28
    SEI                         ; FE29
    LDX #$FF                    ; FE2A
    TXS                         ; FE2C
    LDA #$00                    ; FE2D
    STA PPUCTRL                 ; FE2F
    STA PPUMASK                 ; FE32
    STA PPUSCROLL               ; FE35
    STA PPUSCROLL               ; FE38
    STA VT_TIMER_IRQOFF         ; FE3B
    LDX #$02                    ; FE3E
LFE40:
    BIT PPUSTATUS               ; FE40
    BPL LFE40                   ; FE43
LFE45:
    BIT PPUSTATUS               ; FE45
    BMI LFE45                   ; FE48
    DEX                         ; FE4A
    BNE LFE40                   ; FE4B
    LDA #$C0                    ; FE4D
    STA JOY2                    ; FE4F
    LDX #$00                    ; FE52
    LDA #$3F                    ; FE54
    STA PPUADDR                 ; FE56
    LDA #$00                    ; FE59
    STA PPUADDR                 ; FE5B
LFE5E:
    LDA #$3F                    ; FE5E
    STA PPUDATA                 ; FE60
    DEX                         ; FE63
    BNE LFE5E                   ; FE64
    LDA #$20                    ; FE66
    STA PPUADDR                 ; FE68
    LDA #$00                    ; FE6B
    STA PPUADDR                 ; FE6D
    LDX #$00                    ; FE70
    LDY #$00                    ; FE72
LFE74:
    LDA #$00                    ; FE74
    STA PPUDATA                 ; FE76
    INY                         ; FE79
    BNE LFE74                   ; FE7A
    INX                         ; FE7C
    CPX #$10                    ; FE7D
    BNE LFE74                   ; FE7F
    LDA #$00                    ; FE81
    LDX #$00                    ; FE83
LFE85:
    STA $00,X                   ; FE85
    STA OAMBuffer,X             ; FE87
    STA VramQueue,X             ; FE8A
    STA PaletteBuffer,X         ; FE8D
    STA $0500,X                 ; FE90
    STA $0600,X                 ; FE93
    STA $0700,X                 ; FE96
    INX                         ; FE99
    BNE LFE85                   ; FE9A
    LDA $01FD                   ; FE9C
    STA Reg2018_Shadow          ; FE9F
    LDA $01FE                   ; FEA1
    STA LaunchChrBase           ; FEA4
    LDA $01FF                   ; FEA6
    STA LaunchSubGame           ; FEA9
    LDA #$00                    ; FEAB
    STA SND_CHN                 ; FEAD
    LDA #<LFF21                 ; FEB0
    STA NMIFunPtr               ; FEB2
    LDA #>LFF21                 ; FEB4
    STA $3D                     ; FEB6
    LDA #<LFFB4                 ; FEB8
    STA IRQFunPtr               ; FEBA
    LDA #>LFFB4                 ; FEBC
    STA $3B                     ; FEBE
    LDA #$00                    ; FEC0
    STA IRQEnable               ; FEC2
    LDA #$FF                    ; FEC4
    STA PortC000Val             ; FEC6
    LDA #$80                    ; FEC8
    STA PPUCTRL                 ; FECA
    LDA #$1E                    ; FECD
    STA PPUMASK                 ; FECF
    CLI                         ; FED2
LFED3:
    LDA #$80                    ; FED3
    STA NMIFlag                 ; FED5
    LDA #$88                    ; FED7
    STA PPUCTRL_Shadow          ; FED9
    LDA #$00                    ; FEDB
    STA PPUMASK_Shadow          ; FEDD
    LDA #$00                    ; FEDF
    STA Reg4106_Shadow          ; FEE1
    LDA #$FE                    ; FEE3
    STA $05CD                   ; FEE5
    JSR ClrACTFun               ; FEE8
    JSR RunGame                 ; FEEB
    LDA NMIFlag                 ; FEEE
    AND #$7F                    ; FEF0
    STA NMIFlag                 ; FEF2
    JSR WaitNMI                 ; FEF4
    JMP LFED3                   ; FEF7
NMI:
    PHP                         ; FEFA
    PHA                         ; FEFB
    TXA                         ; FEFC
    PHA                         ; FEFD
    TYA                         ; FEFE
    PHA                         ; FEFF
    JSR JmpNMIFunPtr            ; FF00
    LDA Addr8000Bank            ; FF03
    PHA                         ; FF05
    LDA #$0D                    ; FF06
    STA Addr8000Bank            ; FF08
    JSR MapRom8000              ; FF0A
    JSR UpdateSound             ; FF0D
    PLA                         ; FF10
    STA Addr8000Bank            ; FF11
    JSR MapRom8000              ; FF13
    PLA                         ; FF16
    TAY                         ; FF17
    PLA                         ; FF18
    TAX                         ; FF19
    PLA                         ; FF1A
    PLP                         ; FF1B
    RTI                         ; FF1C
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FF1D
    .byte $60
LFF21:
    LDA PPUSTATUS               ; FF21
    LDA #$00                    ; FF24
    STA $29                     ; FF26
    STA $2A                     ; FF28
    STA $2B                     ; FF2A
    JSR RestartIrqTimer         ; FF2C
    LDA Reg4106_Shadow          ; FF2F
    STA VT_4106                 ; FF31
    LDA PPUCTRL_Shadow          ; FF34
    AND #$7F                    ; FF36
    STA PPUCTRL                 ; FF38
    LDA PPUMASK_Shadow          ; FF3B
    AND #$E7                    ; FF3D
    STA PPUMASK                 ; FF3F
    LDA NMIFlag                 ; FF42
    AND #$80                    ; FF44
    BNE LFF7F                   ; FF46
    LDA FrameCounter            ; FF48
    CLC                         ; FF4A
    ADC #$01                    ; FF4B
    STA FrameCounter            ; FF4D
    LDA $27                     ; FF4F
    ADC #$00                    ; FF51
    STA $27                     ; FF53
    LDA $28                     ; FF55
    ADC #$00                    ; FF57
    STA $28                     ; FF59
    JSR WriteChrBanks           ; FF5B
    JSR UploadMapRow            ; FF5E
    JSR UploadMapColumn         ; FF61
    JSR FlushVramQueue          ; FF64
    LDA NMIFlag                 ; FF67
    AND #$10                    ; FF69
    BNE LFF70                   ; FF6B
    JSR UploadPalette           ; FF6D
LFF70:
    LDA #$00                    ; FF70
    STA VT_DMACTRL              ; FF72
    LDA #$00                    ; FF75
    STA OAMADDR                 ; FF77
    LDA #$02                    ; FF7A
    STA OAMDMA                  ; FF7C
LFF7F:
    LDA ScrollX                 ; FF7F
    STA PPUSCROLL               ; FF81
    LDA ScrollY                 ; FF84
    STA PPUSCROLL               ; FF86
    LDA Reg2010_Shadow          ; FF89
    STA VT_GFXCTRL1             ; FF8B
    LDA Reg2018_Shadow          ; FF8E
    STA VT_CHR_VA18             ; FF90
    LDA PPUCTRL_Shadow          ; FF93
    ORA #$80                    ; FF95
    STA PPUCTRL                 ; FF97
    LDA PPUMASK_Shadow          ; FF9A
    STA PPUMASK                 ; FF9C
    RTS                         ; FF9F
IRQ:
    PHP                         ; FFA0
    PHA                         ; FFA1
    TXA                         ; FFA2
    PHA                         ; FFA3
    TYA                         ; FFA4
    PHA                         ; FFA5
    JSR JmpIRQFunPtr            ; FFA6
    PLA                         ; FFA9
    TAY                         ; FFAA
    PLA                         ; FFAB
    TAX                         ; FFAC
    PLA                         ; FFAD
    PLP                         ; FFAE
    RTI                         ; FFAF
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FFB0
    .byte $60
LFFB4:
    LDY #$0A                    ; FFB4
LFFB6:
    DEY                         ; FFB6
    BNE LFFB6                   ; FFB7
    LDA #$00                    ; FFB9
    STA VT_TIMER_IRQOFF         ; FFBB
    LDA $1C                     ; FFBE
    STA PPUADDR                 ; FFC0
    LDA $1D                     ; FFC3
    STA PPUADDR                 ; FFC5
    LDA $22                     ; FFC8
    STA PPUSCROLL               ; FFCA
    LDA $23                     ; FFCD
    STA PPUSCROLL               ; FFCF
    LDA $20                     ; FFD2
    STA PPUCTRL                 ; FFD4
    LDA $21                     ; FFD7
    STA PPUMASK                 ; FFD9
    RTS                         ; FFDC
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
