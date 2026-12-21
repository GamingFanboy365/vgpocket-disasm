; Get it Right -- bank $11F, file $23E000-$23FFFF, CPU $E000-$FFFF
; code 5457 bytes, CPU data 67, graphics 0, untouched 5349
.segment "BANK_11F"

; data region $23E000-$23E000 (unused): bank 11F $E000: bank number byte ($0F, the bank's index in the module); no instruction or recording reads it
    .byte $0F
; data region $23E001-$23E027 (unused): code: five small routines for a byte stack at $0600 with pointer $0D (init $E001: $0D = $FF; push/pop with X at $E006/$E00F, with Y at $E017/$E020), the same bytes as at $E001 in Bird Craze, Wake the Baby and Fungi; no JSR/JMP or pointer to them in the module's banks
    .byte $A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D
    .byte $BD,$00,$06,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60,$A4
    .byte $0D,$B9,$00,$06,$E6,$0D,$60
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
    LDA PaletteBytes+255        ; E0F6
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
    STA JumpTablePtr            ; E14D
    PLA                         ; E14F
    STA JumpTablePtr+1          ; E150
    LDA (JumpTablePtr),Y        ; E152
    STA JumpTarget              ; E154
    INY                         ; E156
    LDA (JumpTablePtr),Y        ; E157
    STA JumpTarget+1            ; E159
    JMP (JumpTarget)            ; E15B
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
    LDA MapScrollRequest        ; E288
    AND #$10                    ; E28A
    BEQ LE287                   ; E28C
    LDA MapScrollRequest        ; E28E
    AND #$EF                    ; E290
    STA MapScrollRequest        ; E292
    LDA PPUCTRL_Shadow          ; E294
    AND #$7F                    ; E296
    AND #$FB                    ; E298
    STA PPUCTRL                 ; E29A
    TSX                         ; E29D
    STX NmiSavedSP              ; E29E
    LDX #$FF                    ; E2A0
    TXS                         ; E2A2
    LDA MapRowPpuAddr+1         ; E2A3
    STA PPUADDR                 ; E2A5
    LDA MapRowPpuAddr           ; E2A8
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
    LDA MapAttrRowPpuAddr+1     ; E330
    STA PPUADDR                 ; E332
    LDA MapAttrRowPpuAddr       ; E335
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
    LDX NmiSavedSP              ; E35A
    TXS                         ; E35C
    RTS                         ; E35D
LE35E:
    RTS                         ; E35E
UploadMapColumn:
    LDA MapScrollRequest        ; E35F
    AND #$20                    ; E361
    BEQ LE35E                   ; E363
    LDA MapScrollRequest        ; E365
    AND #$DF                    ; E367
    STA MapScrollRequest        ; E369
    LDA PPUCTRL_Shadow          ; E36B
    AND #$7F                    ; E36D
    ORA #$04                    ; E36F
    STA PPUCTRL                 ; E371
    TSX                         ; E374
    STX NmiSavedSP              ; E375
    LDX #$1F                    ; E377
    TXS                         ; E379
    LDA MapColPpuAddr+1         ; E37A
    STA PPUADDR                 ; E37C
    LDA MapColPpuAddr           ; E37F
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
    LDX NmiSavedSP              ; E462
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
    STX SprDrawX                ; E4E7
    STY SprDrawY                ; E4E9
    LDA #$00                    ; E4EB
    STA SprDrawFlip             ; E4ED
    LDA #$0C                    ; E4EF
    STA SprChrSetup             ; E4F1
    PLA                         ; E4F3
    JSR DrawSpriteByIndex       ; E4F4
    RTS                         ; E4F7
LoadStageNumber:
    STA StageNumber             ; E4F8
    LDA #$00                    ; E4FA
    STA StageStartNametable     ; E4FC
    LDA Addr8000Bank            ; E4FE
    PHA                         ; E500
    JSR LoadStageHoldPalette    ; E501
    PLA                         ; E504
    STA Addr8000Bank            ; E505
    JSR MapRom8000              ; E507
    RTS                         ; E50A
; data region $23E50B-$23E50B (unused): bank 11F $E50B: first byte (STA opcode) of the routine at $E50B (STA $60 / LDA $91 / STA $62 / LDA $90 / LSR / LSR / LSR / LSR / STA $66 / LDA $93 / STA $63 / LDA $92 / LSR / LSR ...), the kernel's map loader entry (map number A into $60, camera from $90-$93 into $62/$63/$66/$67, then the map load); nothing reaches it: it follows the RTS at $E50A, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 110-11F gives $E50B; the read flag in the log is only the discarded read after the RTS at $E50A; the bytes after it are noted at $E50C
    .byte $85
; data region $23E50C-$23E531 (unused): code: the library routine at $E50B (STA $60 map number, camera from $90-$93 into $62/$63/$66/$67, JSR LoadMapHoldPalette $EE48 with the bank saved; RTS at $E531), the same code as Wake the Baby $E50B; no JSR/JMP or pointer to $E50B in the module's banks (the recorded read of $E50B is the dummy read of the RTS at $E50A)
    .byte $60,$A5,$91,$85,$62,$A5,$90,$4A,$4A,$4A,$4A,$85,$66,$A5,$93,$85
    .byte $63,$A5,$92,$4A,$4A,$4A,$4A,$85,$67,$A5,$30,$48,$20,$48,$EE,$68
    .byte $85,$30,$20,$5E,$E1,$60
; data region $23E532-$23E53E (unused): code: the map-update wrapper at $E532 (LDA $30 / PHA / JSR $F35B UpdateMapScroll / PLA / STA $30 / JSR $E15E / RTS); no JSR/JMP or pointer to $E532 in the module's banks
    .byte $A5,$30,$48,$20,$5B,$F3,$68,$85,$30,$20,$5E,$E1,$60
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
; data region $23E565-$23E56B (unused): code: LDA #$FE / STA SndRequest ($05CD) / JSR EndFrame / RTS at $E565 (stop all sounds); no JSR/JMP or pointer to $E565 in the module's banks (the same wrapper as in Wake the Baby)
    .byte $A9,$FE,$8D,$CD,$05,$20,$7B
; data region $23E56C-$23E574 (unused): code: STA SndRequest / JSR EndFrame / RTS at $E56C (request sound A); no JSR/JMP or pointer to $E56C in the module's banks
    .byte $E5,$60,$8D,$CD,$05,$20,$7B,$E5,$60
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
; data region $23E595-$23E595 (unused): bank 11F $E595: first byte (LDA opcode) of the routine at $E595 (LDA #$00 / STA $05 / STA $04 / LDA #$00 / STA $0F / LDA $15 / BPL $E5AD / LDA #$FF / STA $05 / STA $04 / LDA #$01 / STA $0F / LDA $14 / EOR $04 ...), the kernel's signed table lookup (sign of $15 into $04/$05/$0F, absolute value of $14/$15 into $00/$01, then the banked word-table read); nothing reaches it: it follows the RTS at $E594, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 110-11F gives $E595 (not counted: the byte pair at 116:$9BDD: two bytes inside the stage screen data of bank 116 (read as map data), not a pointer); the read flag in the log is only the discarded read after the RTS at $E594; the bytes after it are noted at $E596
    .byte $A9
; data region $23E596-$23E5DA (unused): code: the routine at $E595 (absolute value of $14/$15 into $00/$01 with its sign in $04/$05/$0F, $12/$13 into $06/$07, JSR $E5FD with the bank saved, then $02 + $80 + $59; RTS at $E5DA), the same code as Rainbows $E53A; no JSR/JMP or pointer to $E595 in the code banks (one word hit inside the stage screen data of bank 116)
    .byte $00,$85,$05,$85,$04,$A9,$00,$85,$0F,$A5,$15,$10,$0A,$A9,$FF,$85
    .byte $05,$85,$04,$A9,$01,$85,$0F,$A5,$14,$45,$04,$18,$65,$0F,$85,$00
    .byte $A5,$15,$45,$05,$69,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85,$06
    .byte $A5,$30,$48,$20,$FD,$E5,$68,$85,$30,$20,$5E,$E1,$A5,$02,$18,$69
    .byte $80,$18,$65,$59,$60
; data region $23E5DB-$23E5FC (unused): code: the routine at $E5DB ($00/$01 = 0, $12/$13 into $06/$07, JSR $E65B with the bank saved, then $02 + $58; RTS at $E5FC); no JSR/JMP or pointer to $E5DB in the module's banks
    .byte $A9,$00,$85,$00,$A9,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85,$06
    .byte $A5,$30,$48,$20,$5B,$E6,$68,$85,$30,$20,$5E,$E1,$A5,$02,$18,$65
    .byte $58,$60
; data region $23E5FD-$23E65A (unused): code: ReadBankedWordTableSigned ($E5FD, to RTS at $E65A), called only from $E5C9 in the uncalled routine at $E595; the same code as Rainbows $E5A2
    .byte $A5,$06,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07
    .byte $6A,$46,$07,$6A,$46,$07,$6A,$18,$85,$30,$20,$5E,$E1,$46,$01,$66
    .byte $00,$46,$01,$66,$00,$46,$07,$66,$06,$46,$07,$66,$06,$46,$07,$66
    .byte $06,$A5,$06,$29,$0F,$85,$01,$06,$00,$26,$01,$A5,$01,$09,$80,$85
    .byte $01,$A0,$00,$B1,$00,$85,$02,$C8,$B1,$00,$85,$03,$A5,$02,$45,$04
    .byte $18,$65,$0F,$85,$02,$A5,$03,$45,$05,$69,$00,$85,$03,$60
; data region $23E65B-$23E6B5 (unused): code: ReadBankedWordTable ($E65B, to RTS at $E6B5), called only from $E5EE in the uncalled routine at $E5DB
    .byte $A5,$07,$4A,$18,$85,$30,$20,$5E,$E1,$46,$01,$66,$00,$46,$01,$66
    .byte $00,$A5,$07,$29,$01,$85,$07,$46,$07,$66,$06,$46,$07,$66,$06,$46
    .byte $07,$66,$06,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$06
    .byte $06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$A5,$06,$05,$00,$85
    .byte $00,$A5,$07,$85,$01,$06,$00,$26,$01,$A5,$01,$09,$80,$85,$01,$A0
    .byte $00,$B1,$00,$85,$02,$C8,$B1,$00,$85,$03,$60
LoadStageHoldPalette:
; LoadStage with NMIFlag bit 4 set (the NMI then skips UploadPalette) and rendering left on
    LDA #$00                    ; E6B6
    STA MapScrollRequest        ; E6B8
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
    LDA StageNumber             ; E6E0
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
    STA StageLayout             ; E6FE
    INY                         ; E700
    LDA ($04),Y                 ; E701
    STA StageGfxBits            ; E703
    INY                         ; E705
    LDA ($04),Y                 ; E706
    STA StageRecordByte2        ; E708
    INY                         ; E70A
    LDA ($04),Y                 ; E70B
    STA StageRecordByte3        ; E70D
    INY                         ; E70F
    LDA ($04),Y                 ; E710
    STA StageChrBank0           ; E712
    INY                         ; E714
    LDA ($04),Y                 ; E715
    STA StageChrBank1           ; E717
    INY                         ; E719
    LDA ($04),Y                 ; E71A
    STA StageChrHiBits          ; E71C
    INY                         ; E71E
    LDA ($04),Y                 ; E71F
    STA StageRecordByte7        ; E721
    INY                         ; E723
    LDA ($04),Y                 ; E724
    STA StageFirstScreen        ; E726
    INY                         ; E728
    LDA ($04),Y                 ; E729
    STA StageFirstScreen+1      ; E72B
    INY                         ; E72D
    LDA ($04),Y                 ; E72E
    STA StagePalettePtr         ; E730
    INY                         ; E732
    LDA ($04),Y                 ; E733
    STA StagePalettePtr+1       ; E735
    LDA Reg2010_Shadow          ; E737
    AND #$6D                    ; E739
    ORA #$04                    ; E73B
    ORA StageGfxBits            ; E73D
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
    ADC StageChrBank0           ; E751
    STA StageChrBank0           ; E753
    LDA LaunchChrBase           ; E755
    CLC                         ; E757
    ADC #$00                    ; E758
    ASL A                       ; E75A
    CLC                         ; E75B
    ADC StageChrBank1           ; E75C
    STA StageChrBank1           ; E75E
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
    ADC StageChrBank0           ; E770
    STA StageChrBank0           ; E772
    LDA LaunchChrBase           ; E774
    CLC                         ; E776
    ADC #$00                    ; E777
    ASL A                       ; E779
    ASL A                       ; E77A
    ASL A                       ; E77B
    ASL A                       ; E77C
    CLC                         ; E77D
    ADC StageChrBank1           ; E77E
    STA StageChrBank1           ; E780
LE782:
    LDA StageChrBank0           ; E782
    STA ChrBank0000             ; E784
    LDA StageChrBank1           ; E786
    STA ChrBank0800             ; E788
    JSR WriteChrBanks           ; E78A
    LDA Reg2018_Shadow          ; E78D
    AND #$F7                    ; E78F
    ORA StageChrHiBits          ; E791
    STA Reg2018_Shadow          ; E793
    STA VT_CHR_VA18             ; E795
    JSR DrawStageNametables     ; E798
    LDA StagePalettePtr         ; E79B
    STA $04                     ; E79D
    LDA StagePalettePtr+1       ; E79F
    STA $05                     ; E7A1
    LDY #$00                    ; E7A3
    LDX #$00                    ; E7A5
LE7A7:
    LDA ($04),Y                 ; E7A7
    STA PaletteBuffer,X         ; E7A9
    INY                         ; E7AC
    LDA ($04),Y                 ; E7AD
    STA PaletteBytes+128,X      ; E7AF
    INY                         ; E7B2
    INX                         ; E7B3
    CPX #$10                    ; E7B4
    BNE LE7A7                   ; E7B6
    LDX #$00                    ; E7B8
LE7BA:
    LDA ($04),Y                 ; E7BA
    STA PaletteBytes+32,X       ; E7BC
    INY                         ; E7BF
    LDA ($04),Y                 ; E7C0
    STA PaletteBytes+160,X      ; E7C2
    INY                         ; E7C5
    INX                         ; E7C6
    CPX #$10                    ; E7C7
    BNE LE7BA                   ; E7C9
    LDX #$00                    ; E7CB
LE7CD:
    LDA ($04),Y                 ; E7CD
    STA PaletteBytes+64,X       ; E7CF
    INY                         ; E7D2
    LDA ($04),Y                 ; E7D3
    STA PaletteBytes+192,X      ; E7D5
    INY                         ; E7D8
    INX                         ; E7D9
    CPX #$10                    ; E7DA
    BNE LE7CD                   ; E7DC
    LDX #$00                    ; E7DE
LE7E0:
    LDA ($04),Y                 ; E7E0
    STA PaletteBytes+96,X       ; E7E2
    INY                         ; E7E5
    LDA ($04),Y                 ; E7E6
    STA PaletteBytes+224,X      ; E7E8
    INY                         ; E7EB
    INX                         ; E7EC
    CPX #$10                    ; E7ED
    BNE LE7E0                   ; E7EF
    LDA PaletteBuffer           ; E7F1
    STA PaletteBytes+8          ; E7F4
    STA PaletteBytes+16         ; E7F7
    STA PaletteBytes+24         ; E7FA
    LDA StageStartNametable     ; E7FD
    AND #$03                    ; E7FF
    STA $0F                     ; E801
    LDA PPUCTRL_Shadow          ; E803
    AND #$FC                    ; E805
    ORA $0F                     ; E807
    STA PPUCTRL_Shadow          ; E809
    LDA StageStartScrollY       ; E80B
    STA ScrollY                 ; E80D
    LDA StageStartScrollX       ; E80F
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
    LDA StageLayout             ; E830
    AND #$03                    ; E832
    JSR JumpTableA              ; E834
    .word DrawNametablesLayout0 ; E837
    .word DrawNametablesLayout1 ; E839
    .word DrawNametablesLayout2 ; E83B
    .word DrawNametablesLayout3 ; E83D
DrawNametablesLayout0:
    LDA #$00                    ; E83F
    STA ScreenOffset            ; E841
    LDA #$00                    ; E843
    STA $00                     ; E845
    LDA #$20                    ; E847
    STA $01                     ; E849
    JSR DrawNametable           ; E84B
    RTS                         ; E84E
DrawNametablesLayout1:
    LDA #$00                    ; E84F
    STA ScreenOffset            ; E851
    LDA #$00                    ; E853
    STA $00                     ; E855
    LDA #$20                    ; E857
    STA $01                     ; E859
    JSR DrawNametable           ; E85B
    LDA #$01                    ; E85E
    STA ScreenOffset            ; E860
    LDA #$00                    ; E862
    STA $00                     ; E864
    LDA #$2C                    ; E866
    STA $01                     ; E868
    JSR DrawNametable           ; E86A
    RTS                         ; E86D
DrawNametablesLayout2:
    LDA #$00                    ; E86E
    STA ScreenOffset            ; E870
    LDA #$00                    ; E872
    STA $00                     ; E874
    LDA #$20                    ; E876
    STA $01                     ; E878
    JSR DrawNametable           ; E87A
    LDA #$01                    ; E87D
    STA ScreenOffset            ; E87F
    LDA #$00                    ; E881
    STA $00                     ; E883
    LDA #$2C                    ; E885
    STA $01                     ; E887
    JSR DrawNametable           ; E889
    RTS                         ; E88C
DrawNametablesLayout3:
    LDA #$00                    ; E88D
    STA ScreenOffset            ; E88F
    LDA #$00                    ; E891
    STA $00                     ; E893
    LDA #$20                    ; E895
    STA $01                     ; E897
    JSR DrawNametable           ; E899
    RTS                         ; E89C
DrawNametable:
    LDA StageFirstScreen        ; E89D
    CLC                         ; E89F
    ADC ScreenOffset            ; E8A0
    STA $06                     ; E8A2
    LDA StageFirstScreen+1      ; E8A4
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
    LDA StageFirstScreen        ; E8CB
    CLC                         ; E8CD
    ADC ScreenOffset            ; E8CE
    AND #$07                    ; E8D0
    STA $07                     ; E8D2
    LDA StageFirstScreen+1      ; E8D4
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
    STA MapRowPpuAddr           ; E8F3
    LDA $01                     ; E8F5
    STA MapRowPpuAddr+1         ; E8F7
LE8F9:
    LDY #$00                    ; E8F9
LE8FB:
    LDX #$00                    ; E8FB
LE8FD:
    LDA ($04),Y                 ; E8FD
    STA MapRowStrip,X           ; E8FF
    INY                         ; E902
    INX                         ; E903
    CPX #$40                    ; E904
    BNE LE8FD                   ; E906
    JSR WaitVBlankStart         ; E908
    JSR UploadStackPage64       ; E90B
    LDA MapRowPpuAddr           ; E90E
    CLC                         ; E910
    ADC #$40                    ; E911
    STA MapRowPpuAddr           ; E913
    LDA MapRowPpuAddr+1         ; E915
    ADC #$00                    ; E917
    STA MapRowPpuAddr+1         ; E919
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
    STA AttrTableCopy+32,X      ; E94A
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
    STX NmiSavedSP              ; E95E
    LDX #$FF                    ; E960
    TXS                         ; E962
    LDA MapRowPpuAddr+1         ; E963
    STA PPUADDR                 ; E965
    LDA MapRowPpuAddr           ; E968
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
    LDX NmiSavedSP              ; EA6D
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
    ADC StageFirstScreen        ; EA7D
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
    ADC StageFirstScreen        ; EA95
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
    ADC StageFirstScreen        ; EB10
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
    STA ScreenOffset            ; EB23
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
    ADC ScreenOffset            ; EB57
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
    ADC StageFirstScreen        ; EB6E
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
    ADC ScreenOffset            ; EB85
    AND #$40                    ; EB87
    LSR A                       ; EB89
    LSR A                       ; EB8A
    LSR A                       ; EB8B
    LSR A                       ; EB8C
    LSR A                       ; EB8D
    STA $0F                     ; EB8E
    LDA $04                     ; EB90
    CLC                         ; EB92
    ADC ScreenOffset            ; EB93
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
    ADC ScreenOffset            ; EBE5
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
    ADC ScreenOffset            ; EC12
    AND #$40                    ; EC14
    LSR A                       ; EC16
    LSR A                       ; EC17
    LSR A                       ; EC18
    LSR A                       ; EC19
    LSR A                       ; EC1A
    STA $0E                     ; EC1B
    LDA $02                     ; EC1D
    CLC                         ; EC1F
    ADC ScreenOffset            ; EC20
    AND #$02                    ; EC22
    LSR A                       ; EC24
    CLC                         ; EC25
    ADC $0E                     ; EC26
    ASL A                       ; EC28
    ASL A                       ; EC29
    CLC                         ; EC2A
    ADC $0F                     ; EC2B
    TAY                         ; EC2D
    LDA AttrTableCopy+32,X      ; EC2E
    AND LECAA,Y                 ; EC31
    ORA LEC9A,Y                 ; EC34
    STA AttrTableCopy+32,X      ; EC37
    LDA AttrTableCopy+32,X      ; EC3A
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
; data region $23EC96-$23EC96 (table): bank 11F $EC96: entry 0 ($03) of the 4-byte attribute mask table at $EC96 ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $EC96,Y at $EB9E in the attribute part of the kernel's screen block routine $EB04-$EC95 with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $EB87, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $EB95): Y = 0 is the top-left quadrant; the routine runs in this game (JSR $EB04 at 11E:$CD7C, 11E:$CE09, 11E:$CE55 and 6 more is executed in the recordings, and entries 1-3 at $EC97 have real read flags), so this entry is read by the same instruction whenever a copied cell is a top-left quadrant; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $EC95 sets it too
    .byte $03,$0C,$30,$C0
LEC9A:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LECAA:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $23ECBA-$23ECBF (unused): code: start of a second stage loader at $ECBA (STA $52, stage record from the table at $C001 into $4A-$57, CHR banks, palette from ($50) into $0400; RTS at $EDD1), the same code as Wake the Baby $EB99; its only caller is the JSR $ECBA at $EE19 in the uncalled sequence player at $EDD2 (the game loads its stages with LoadStageHoldPalette at $E6B6)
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
; data region $23ED67-$23ED6E (unused): code: LDA $25 / AND #$F7 / ORA $53 / STA $25 inside the second stage loader at $ECBA, whose only caller is the JSR $ECBA at $EE19 in the uncalled sequence player at $EDD2
    .byte $A5,$25,$29,$F7,$05,$53,$85,$25,$A5,$50,$85,$04,$A5,$51,$85,$05
    .byte $A0,$00,$A2,$00,$B1,$04,$9D,$00,$04,$C8,$B1,$04,$9D,$80,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$20,$04,$C8,$B1,$04,$9D
    .byte $A0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$40,$04,$C8
    .byte $B1,$04,$9D,$C0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D
    .byte $60,$04,$C8,$B1,$04,$9D,$E0,$04,$C8,$E8,$E0,$10,$D0,$EF,$AD,$00
    .byte $04,$8D,$08,$04,$8D,$10,$04,$8D,$18,$04
; data region $23EDD1-$23EDD1 (unused): code: the closing RTS of the second stage loader at $ECBA, whose only caller is the uncalled sequence player at $EDD2
    .byte $60
; data region $23EDD2-$23EE47 (unused): code: a stage-sequence player: from the list at ($5C) it loads each stage ($E4F8) and waits ($5E & $0F frames or a button) at $EDD2, then at $EE09 steps through the list ($FF ends, $FE restarts, $FD keeps the picture, other values load that stage with JSR $ECBA); decodes cleanly to RTS at $EE47, the same code as Wake the Baby $ECB1 and Fungi $ECEE; no JSR/JMP or pointer to $EDD2 or $EE09 from outside it
    .byte $A9,$00,$85,$5F,$A9,$00,$85,$58,$A9,$00,$85,$59,$A4,$5F,$B1,$5C
    .byte $20,$F8,$E4,$20,$3F,$E5,$E6,$5F,$A5,$5E,$29,$0F,$A8,$98,$48,$20
    .byte $7B,$E5,$68,$A8,$88,$F0,$10,$98,$48,$20,$78,$E5,$68,$A8,$A5,$36
    .byte $29,$F0,$25,$5E,$F0,$E7,$60,$A4,$5F,$B1,$5C,$C9,$FF,$F0,$36,$C9
    .byte $FE,$F0,$2B,$C9,$FD,$F0,$03,$20,$BA,$EC,$A5,$5E,$29,$0F,$A8,$98
    .byte $48,$20,$7B,$E5,$68,$A8,$88,$F0,$10,$98,$48,$20,$78,$E5,$68,$A8
    .byte $A5,$36,$29,$F0,$25,$5E,$F0,$E7,$60,$E6,$5F,$4C,$09,$EE,$A9,$00
    .byte $85,$5F,$4C,$09,$EE,$60,$A5,$3E,$09,$10,$85,$3E,$A5,$18,$29,$7F
    .byte $8D,$00,$20,$A5,$19,$09,$1E,$85,$19,$20,$66,$E4,$20,$9B,$E0,$20
    .byte $B1,$E0,$A5,$19,$8D,$01,$20,$A5,$1E,$8D,$06,$41,$A5
; data region $23EE6F-$23EE85 (unused): code: the map table reads of LoadMapHoldPalette ($EE48): ASL MapNumber, LDA $C1AB,Y / $C1AC,Y and, for numbers 128 and up, $C2AB,Y / $C2AC,Y into $04/$05; in this game $C1AB is the clock digit tile table (LDA $C1AB,X at $CCE1 in UpdateClock), not a map table (the kernel's map table address left over); LoadMapHoldPalette is called only from $E528 in the never-run routine at $E50B
    .byte $60,$0A,$A8,$B9,$AB,$C1,$85,$04,$B9,$AC,$C1,$85,$05,$90,$0A,$B9
    .byte $AB,$C2,$85,$04,$B9,$AC,$C2,$85,$05,$A0,$00,$B1,$04,$85,$85,$C8
    .byte $B1,$04,$85,$86,$C8,$B1,$04,$85,$00,$C8,$B1,$04,$85,$01,$A5,$85
    .byte $85,$30,$20
; data region $23EEA2-$23EEA2 (unused): code: the high byte of JSR $E15E (MapRom8000) at $EEA1 inside LoadMapHoldPalette ($EE48), called only from the never-run routine at $E50B
    .byte $5E,$E1,$A0,$00,$B1,$00,$85,$72,$C8,$B1,$00,$85,$73,$C8,$B1,$00
    .byte $85,$74,$C8,$B1,$00,$85,$75,$C8,$B1,$00,$85,$94,$C8,$B1,$00,$85
    .byte $95,$C8,$B1,$00,$85,$87,$C8,$B1,$00,$85,$88,$C8,$B1,$00,$85,$89
    .byte $C8,$B1,$00,$85,$8A,$C8,$B1,$00,$85,$76,$C8,$B1,$00,$85,$77,$C8
    .byte $B1,$00,$85,$78,$C8,$B1,$00,$85,$79,$C8,$B1,$00,$85,$7A,$C8,$B1
    .byte $00,$85,$7B,$C8,$B1,$00,$85,$7E,$C8,$B1,$00,$85,$7F,$C8,$B1,$00
    .byte $85,$7C,$C8,$B1,$00,$85,$7D,$C8,$B1,$00,$85,$80,$C8,$B1,$00,$85
    .byte $81,$A9,$00,$85,$1B,$85,$1A,$85,$6A,$85,$6B,$A9,$00,$85,$96,$85
    .byte $97,$85,$8B,$A5,$24,$29,$6D,$09,$04,$05,$86,$85,$24,$8D,$10,$20
    .byte $A5,$24,$29,$10,$F0,$16,$A5,$48,$18,$69,$00,$0A,$18,$65,$87,$85
    .byte $87,$A5,$48,$18,$69,$00,$0A,$18,$65,$88,$85,$88,$A5,$24,$29,$10
    .byte $D0,$1C,$A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$87,$85,$87
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$88,$85,$88,$A5,$87
    .byte $85,$41,$A5,$88,$85,$42,$20
; data region $23EF79-$23EF88 (unused): code: JSR $E16A / LDA $25 / AND #$F7 / ORA $89 / STA $25 / STA $2018 / JSR $F075 inside LoadMapHoldPalette ($EE48), called only from the never-run routine at $E50B
    .byte $6A,$E1,$A5,$25,$29,$F7,$05,$89,$85,$25,$8D,$18,$20,$20,$75,$F0
    .byte $A5,$7A,$85,$04,$A5,$7B,$85,$05,$A0,$00,$A2,$00,$B1,$04,$9D,$00
    .byte $04,$C8,$B1,$04,$9D,$80,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1
    .byte $04,$9D,$20,$04,$C8,$B1,$04,$9D,$A0,$04,$C8,$E8,$E0,$10,$D0,$EF
    .byte $A2,$00,$B1,$04,$9D,$40,$04,$C8,$B1,$04,$9D,$C0,$04,$C8,$E8,$E0
    .byte $10,$D0,$EF,$A2,$00,$B1,$04,$9D,$60,$04,$C8,$B1,$04,$9D,$E0,$04
    .byte $C8,$E8,$E0,$10,$D0,$EF,$AD,$00,$04,$8D,$08,$04,$8D,$10,$04,$8D
    .byte $18,$04,$20,$9B,$E0,$A5,$1A,$8D,$05,$20,$A5,$1B,$8D,$05,$20,$A5
    .byte $24,$8D,$10,$20,$A5,$18,$8D,$00,$20,$A5,$19,$8D,$01,$20
; data region $23F007-$23F00C (unused): code: LDA $98 / STA $30 / JSR $E15E (map bank to $8000) inside LoadMapHoldPalette ($EE48), called only from the never-run routine at $E50B
    .byte $A5,$98,$85,$30,$20,$5E,$E1,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5
    .byte $66,$85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $23F027-$23F028 (unused): code: the operand of JSR GetMapScreenInfo ($F684) at $F026 inside LoadMapHoldPalette ($EE48), called only from the never-run routine at $E50B
    .byte $84,$F6,$85,$84,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A5,$6A,$85
    .byte $6C,$A9,$1E
LF03A:
    PHA                         ; F03A
    LDA CamScreenCol            ; F03B
    STA MapScreenCol            ; F03D
    LDA CamMetaCol              ; F03F
    STA MapMetaCol              ; F041
    LDA CamTileCol              ; F043
    STA MapTileCol              ; F045
    JSR BuildMapRowFull         ; F047
    JSR WaitVBlankStart         ; F04A
    JSR UploadMapRow            ; F04D
    INC MapTileRow              ; F050
    LDA MapTileRow              ; F052
    CMP #$1E                    ; F054
    BNE LF05A                   ; F056
    LDA #$00                    ; F058
LF05A:
    STA MapTileRow              ; F05A
    AND #$01                    ; F05C
    BNE LF06E                   ; F05E
    INC MapMetaRow              ; F060
    LDA MapMetaRow              ; F062
    CMP #$10                    ; F064
    BCC LF06E                   ; F066
    LDA #$00                    ; F068
    STA MapMetaRow              ; F06A
    INC MapScreenRow            ; F06C
LF06E:
    PLA                         ; F06E
    SEC                         ; F06F
    SBC #$01                    ; F070
    BNE LF03A                   ; F072
    RTS                         ; F074
DrawMapScreen:
    LDA CamScreenCol            ; F075
    STA MapScreenCol            ; F077
    LDA CamMetaCol              ; F079
    STA MapMetaCol              ; F07B
    LDA CamTileCol              ; F07D
    STA MapTileCol              ; F07F
    LDA #$20                    ; F081
LF083:
    PHA                         ; F083
    LDA CamScreenRow            ; F084
    STA MapScreenRow            ; F086
    LDA CamMetaRow              ; F088
    STA MapMetaRow              ; F08A
    LDA CamTileRow              ; F08C
    STA MapTileRow              ; F08E
    JSR BuildMapColumnFull      ; F090
    JSR WaitVBlankStart         ; F093
    JSR UploadMapColumn         ; F096
    INC MapTileCol              ; F099
    LDA MapTileCol              ; F09B
    AND #$3F                    ; F09D
    STA MapTileCol              ; F09F
    AND #$01                    ; F0A1
    BNE LF0B3                   ; F0A3
    INC MapMetaCol              ; F0A5
    LDA MapMetaCol              ; F0A7
    CMP #$10                    ; F0A9
    BCC LF0B3                   ; F0AB
    LDA #$00                    ; F0AD
    STA MapMetaCol              ; F0AF
    INC MapScreenCol            ; F0B1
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
    STA JumpTablePtr            ; F0BF
LF0C1:
    JSR MapScreenIndex          ; F0C1
    JSR MapMetatileOffset       ; F0C4
    JSR GetMapMetatile          ; F0C7
    LDA MapTileCol              ; F0CA
    AND #$1F                    ; F0CC
    TAX                         ; F0CE
    LDA ($04),Y                 ; F0CF
    STA MapRowStrip,X           ; F0D1
    JSR SetMetatileAttribute    ; F0D4
    INC MapTileCol              ; F0D7
    LDA MapTileCol              ; F0D9
    AND #$1F                    ; F0DB
    STA MapTileCol              ; F0DD
    AND #$01                    ; F0DF
    BNE LF0F1                   ; F0E1
    INC MapMetaCol              ; F0E3
    LDA MapMetaCol              ; F0E5
    CMP #$10                    ; F0E7
    BCC LF0F1                   ; F0E9
    LDA #$00                    ; F0EB
    STA MapMetaCol              ; F0ED
    INC MapScreenCol            ; F0EF
LF0F1:
    DEC JumpTablePtr            ; F0F1
    BNE LF0C1                   ; F0F3
    LDA MapScrollRequest        ; F0F5
    ORA #$10                    ; F0F7
    STA MapScrollRequest        ; F0F9
    LDA MapTileRow              ; F0FB
    STA MapRowPpuAddr           ; F0FD
    LDA #$00                    ; F0FF
    STA MapRowPpuAddr+1         ; F101
    ASL MapRowPpuAddr           ; F103
    ROL MapRowPpuAddr+1         ; F105
    ASL MapRowPpuAddr           ; F107
    ROL MapRowPpuAddr+1         ; F109
    ASL MapRowPpuAddr           ; F10B
    ROL MapRowPpuAddr+1         ; F10D
    ASL MapRowPpuAddr           ; F10F
    ROL MapRowPpuAddr+1         ; F111
    ASL MapRowPpuAddr           ; F113
    ROL MapRowPpuAddr+1         ; F115
    LDA MapRowPpuAddr+1         ; F117
    CLC                         ; F119
    ADC #$20                    ; F11A
    STA MapRowPpuAddr+1         ; F11C
    LDA #$23                    ; F11E
    STA $01                     ; F120
    LDA MapTileRow              ; F122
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
    STA MapAttrRowPpuAddr+1     ; F137
    LDA $00                     ; F139
    STA MapAttrRowPpuAddr       ; F13B
    LDX #$00                    ; F13D
LF13F:
    LDA AttrTableCopy+32,Y      ; F13F
    STA AttrTableCopy,X         ; F142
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
    STA JumpTablePtr            ; F155
LF157:
    JSR MapScreenIndex          ; F157
    JSR MapMetatileOffset       ; F15A
    JSR GetMapMetatile          ; F15D
    LDA MapTileRow              ; F160
    AND #$1F                    ; F162
    TAX                         ; F164
    LDA ($04),Y                 ; F165
    STA MapColumnStrip,X        ; F167
    INY                         ; F16A
    JSR SetMetatileAttribute_2  ; F16B
    INC MapTileRow              ; F16E
    LDA MapTileRow              ; F170
    CMP #$1E                    ; F172
    BNE LF178                   ; F174
    LDA #$00                    ; F176
LF178:
    STA MapTileRow              ; F178
    AND #$01                    ; F17A
    BNE LF18C                   ; F17C
    INC MapMetaRow              ; F17E
    LDA MapMetaRow              ; F180
    CMP #$10                    ; F182
    BCC LF18C                   ; F184
    LDA #$00                    ; F186
    STA MapMetaRow              ; F188
    INC MapScreenRow            ; F18A
LF18C:
    DEC JumpTablePtr            ; F18C
    BNE LF157                   ; F18E
    LDA MapScrollRequest        ; F190
    ORA #$20                    ; F192
    STA MapScrollRequest        ; F194
    LDA MapTileCol              ; F196
    STA MapColPpuAddr           ; F198
    LDA #$20                    ; F19A
    STA MapColPpuAddr+1         ; F19C
    LDA #$23                    ; F19E
    STA $01                     ; F1A0
    LDA MapTileCol              ; F1A2
    LSR A                       ; F1A4
    LSR A                       ; F1A5
    CLC                         ; F1A6
    ADC #$C0                    ; F1A7
    STA $00                     ; F1A9
    LDA #$08                    ; F1AB
    STA $0F                     ; F1AD
    LDA MapTileCol              ; F1AF
    LSR A                       ; F1B1
    LSR A                       ; F1B2
    TAY                         ; F1B3
    LDX #$08                    ; F1B4
LF1B6:
    LDA $01                     ; F1B6
    STA AttrTableCopy,X         ; F1B8
    INX                         ; F1BB
    LDA $00                     ; F1BC
    STA AttrTableCopy,X         ; F1BE
    INX                         ; F1C1
    LDA AttrTableCopy+32,Y      ; F1C2
    STA AttrTableCopy,X         ; F1C5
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
    LDA MapScreenRow            ; F1DA
    STA $00                     ; F1DC
    LDA MapWidth                ; F1DE
    ASL A                       ; F1E0
    STA $01                     ; F1E1
    JSR Multiply8x8             ; F1E3
    LDA MapScreenRow            ; F1E6
    STA $03                     ; F1E8
    RTS                         ; F1EA
MapScreenIndex:
    LDA $02                     ; F1EB
    STA ScreenOffset            ; F1ED
    LDA MapScreenRow            ; F1EF
    CMP $03                     ; F1F1
    BEQ MapScreenIndexAddX      ; F1F3
    BCC LF205                   ; F1F5
    LDA ScreenOffset            ; F1F7
    CLC                         ; F1F9
    ADC MapWidth                ; F1FA
    CLC                         ; F1FC
    ADC MapWidth                ; F1FD
    STA ScreenOffset            ; F1FF
    JSR MapScreenIndexAddX      ; F201
    RTS                         ; F204
LF205:
    LDA ScreenOffset            ; F205
    SEC                         ; F207
    SBC MapWidth                ; F208
    SEC                         ; F20A
    SBC MapWidth                ; F20B
    STA ScreenOffset            ; F20D
    JSR MapScreenIndexAddX      ; F20F
    RTS                         ; F212
MapScreenIndexAddX:
    LDA MapScreenCol            ; F213
    ASL A                       ; F215
    CLC                         ; F216
    ADC ScreenOffset            ; F217
    STA ScreenOffset            ; F219
    RTS                         ; F21B
MapMetatileOffset:
    LDA MapMetaRow              ; F21C
    ASL A                       ; F21E
    ASL A                       ; F21F
    ASL A                       ; F220
    ASL A                       ; F221
    CLC                         ; F222
    ADC MapMetaCol              ; F223
    STA CurObjSlot              ; F225
    RTS                         ; F227
GetMapMetatile:
    LDA ScreenOffset            ; F228
    TAY                         ; F22A
    LDA (MapScreenTable),Y      ; F22B
    STA $04                     ; F22D
    INY                         ; F22F
    LDA (MapScreenTable),Y      ; F230
    STA $05                     ; F232
    LDY CurObjSlot              ; F234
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
    ADC MapMetatileTable        ; F25A
    STA $04                     ; F25C
    LDA $05                     ; F25E
    ADC MapMetatileTable+1      ; F260
    STA $05                     ; F262
    LDA MapTileRow              ; F264
    AND #$01                    ; F266
    ASL A                       ; F268
    TAY                         ; F269
    LDA MapTileCol              ; F26A
    AND #$01                    ; F26C
    BEQ LF271                   ; F26E
    INY                         ; F270
LF271:
    RTS                         ; F271
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScreenOffset            ; F272
    TAY                         ; F274
    LDA (MapBlockScreenTable),Y ; F275
    STA $04                     ; F277
    INY                         ; F279
    LDA (MapBlockScreenTable),Y ; F27A
    STA $05                     ; F27C
    LDY CurObjSlot              ; F27E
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
    ADC MapBlocks               ; F293
    STA $04                     ; F295
    LDA $05                     ; F297
    ADC MapBlocks+1             ; F299
    STA $05                     ; F29B
    LDA MapTileRow              ; F29D
    AND #$01                    ; F29F
    ASL A                       ; F2A1
    TAY                         ; F2A2
    LDA MapTileCol              ; F2A3
    AND #$01                    ; F2A5
    BEQ LF2AA                   ; F2A7
    INY                         ; F2A9
LF2AA:
    LDA ($04),Y                 ; F2AA
    PHA                         ; F2AC
    INY                         ; F2AD
    LDA ($04),Y                 ; F2AE
    PHA                         ; F2B0
    LDA MapTileRow              ; F2B1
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
    ADC MapTileCol              ; F2D0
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
    LDA ScreenOffset            ; F2E6
    TAY                         ; F2E8
    LDA (MapBlockScreenTable),Y ; F2E9
    STA $04                     ; F2EB
    INY                         ; F2ED
    LDA (MapBlockScreenTable),Y ; F2EE
    STA $05                     ; F2F0
    LDY CurObjSlot              ; F2F2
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
    ADC MapBlocks               ; F307
    STA $04                     ; F309
    LDA $05                     ; F30B
    ADC MapBlocks+1             ; F30D
    STA $05                     ; F30F
    LDA MapTileRow              ; F311
    AND #$01                    ; F313
    ASL A                       ; F315
    TAY                         ; F316
    LDA MapTileCol              ; F317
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
    LDA MapTileRow              ; F326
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
    ADC MapTileCol              ; F345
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
; data region $23F35B-$23F3C4 (unused): code: UpdateMapScroll ($F35B to RTS at $F3C4: JSR $F783, $F5FD, $F698, $F3C5, $F451 and the edge drawers $F520, $F56A, $F58C, $F5DB), the same code as Wake the Baby $F276; called only from $E535 in the never-run wrapper at $E532
    .byte $A5,$8B,$C9,$00,$F0,$63,$C9,$FF,$F0,$5F,$C9,$80,$D0,$5B,$A5,$98
    .byte $85,$30,$20,$5E,$E1,$20,$83,$F7,$20,$FD,$F5,$20,$98,$F6,$20,$C5
    .byte $F3,$20,$51,$F4,$A5,$85,$85,$30,$20,$5E,$E1,$20,$20,$F5,$20,$6A
    .byte $F5,$20,$8C,$F5,$20,$DB,$F5,$A9,$00,$85,$01,$A5,$82,$10,$04,$A9
    .byte $FF,$85,$01,$A5,$90,$18,$65,$82,$85,$90,$A5,$91,$65,$01,$85,$91
    .byte $A9,$00,$85,$01,$A5,$83,$10,$04,$A9,$FF,$85,$01,$A5,$92,$18,$65
    .byte $83,$85,$92,$A5,$93,$65,$01,$85,$93,$60
ApplyMapScroll:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F3C5
    AND #$01                    ; F3C7
    BEQ LF3E5                   ; F3C9
    LDA MapSpeedX               ; F3CB
    CMP #$80                    ; F3CD
    BCS LF3E5                   ; F3CF
    LDA ScrollX                 ; F3D1
    CLC                         ; F3D3
    ADC MapSpeedX               ; F3D4
    STA ScrollX                 ; F3D6
    LSR A                       ; F3D8
    LSR A                       ; F3D9
    LSR A                       ; F3DA
    CMP CamTileCol              ; F3DB
    BEQ LF3E5                   ; F3DD
    LDA MapScrollRequest        ; F3DF
    ORA #$01                    ; F3E1
    STA MapScrollRequest        ; F3E3
LF3E5:
    LDA MapScrollFlags          ; F3E5
    AND #$02                    ; F3E7
    BEQ LF405                   ; F3E9
    LDA MapSpeedX               ; F3EB
    CMP #$80                    ; F3ED
    BCC LF405                   ; F3EF
    LDA ScrollX                 ; F3F1
    CLC                         ; F3F3
    ADC MapSpeedX               ; F3F4
    STA ScrollX                 ; F3F6
    LSR A                       ; F3F8
    LSR A                       ; F3F9
    LSR A                       ; F3FA
    CMP CamTileCol              ; F3FB
    BEQ LF405                   ; F3FD
    LDA MapScrollRequest        ; F3FF
    ORA #$02                    ; F401
    STA MapScrollRequest        ; F403
LF405:
    LDA MapScrollFlags          ; F405
    AND #$04                    ; F407
    BEQ LF42B                   ; F409
    LDA MapSpeedY               ; F40B
    CMP #$80                    ; F40D
    BCS LF42B                   ; F40F
    LDA ScrollY                 ; F411
    CLC                         ; F413
    ADC MapSpeedY               ; F414
    CMP #$F0                    ; F416
    BCC LF41C                   ; F418
    LDA #$00                    ; F41A
LF41C:
    STA ScrollY                 ; F41C
    LSR A                       ; F41E
    LSR A                       ; F41F
    LSR A                       ; F420
    CMP CamTileRow              ; F421
    BEQ LF42B                   ; F423
    LDA MapScrollRequest        ; F425
    ORA #$04                    ; F427
    STA MapScrollRequest        ; F429
LF42B:
    LDA MapScrollFlags          ; F42B
    AND #$08                    ; F42D
    BEQ LF450                   ; F42F
    LDA MapSpeedY               ; F431
    CMP #$80                    ; F433
    BCC LF450                   ; F435
    LDA ScrollY                 ; F437
    CLC                         ; F439
    ADC MapSpeedY               ; F43A
    BCS LF441                   ; F43C
    SEC                         ; F43E
    SBC #$10                    ; F43F
LF441:
    STA ScrollY                 ; F441
    LSR A                       ; F443
    LSR A                       ; F444
    LSR A                       ; F445
    CMP CamTileRow              ; F446
    BEQ LF450                   ; F448
    LDA MapScrollRequest        ; F44A
    ORA #$08                    ; F44C
    STA MapScrollRequest        ; F44E
LF450:
    RTS                         ; F450
MoveMapCamera:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F451
    AND #$01                    ; F453
    BEQ LF481                   ; F455
    INC CamTileCol              ; F457
    LDA CamTileCol              ; F459
    AND #$1F                    ; F45B
    STA CamTileCol              ; F45D
    AND #$01                    ; F45F
    BNE LF481                   ; F461
    INC CamMetaCol              ; F463
    LDA CamMetaCol              ; F465
    CMP #$10                    ; F467
    BCC LF481                   ; F469
    LDA #$00                    ; F46B
    STA CamMetaCol              ; F46D
    INC CamScreenCol            ; F46F
    LDA MapWrap                 ; F471
    AND #$40                    ; F473
    BEQ LF481                   ; F475
    LDA CamScreenCol            ; F477
    CMP MapWidth                ; F479
    BNE LF481                   ; F47B
    LDA #$00                    ; F47D
    STA CamScreenCol            ; F47F
LF481:
    LDA MapScrollRequest        ; F481
    AND #$02                    ; F483
    BEQ LF4B4                   ; F485
    DEC CamTileCol              ; F487
    LDA CamTileCol              ; F489
    AND #$1F                    ; F48B
    STA CamTileCol              ; F48D
    AND #$01                    ; F48F
    BEQ LF4B4                   ; F491
    DEC CamMetaCol              ; F493
    LDA CamMetaCol              ; F495
    CMP #$FF                    ; F497
    BCC LF4B4                   ; F499
    LDA #$0F                    ; F49B
    STA CamMetaCol              ; F49D
    DEC CamScreenCol            ; F49F
    LDA MapWrap                 ; F4A1
    AND #$40                    ; F4A3
    BEQ LF4B4                   ; F4A5
    LDA CamScreenCol            ; F4A7
    CMP #$FF                    ; F4A9
    BNE LF4B4                   ; F4AB
    LDA MapWidth                ; F4AD
    SEC                         ; F4AF
    SBC #$01                    ; F4B0
    STA CamScreenCol            ; F4B2
LF4B4:
    LDA MapScrollRequest        ; F4B4
    AND #$04                    ; F4B6
    BEQ LF4E8                   ; F4B8
    INC CamTileRow              ; F4BA
    LDA CamTileRow              ; F4BC
    CMP #$1E                    ; F4BE
    BNE LF4C4                   ; F4C0
    LDA #$00                    ; F4C2
LF4C4:
    STA CamTileRow              ; F4C4
    AND #$01                    ; F4C6
    BNE LF4E8                   ; F4C8
    INC CamMetaRow              ; F4CA
    LDA CamMetaRow              ; F4CC
    CMP #$10                    ; F4CE
    BCC LF4E8                   ; F4D0
    LDA #$00                    ; F4D2
    STA CamMetaRow              ; F4D4
    INC CamScreenRow            ; F4D6
    LDA MapWrap                 ; F4D8
    AND #$80                    ; F4DA
    BEQ LF4E8                   ; F4DC
    LDA CamScreenRow            ; F4DE
    CMP MapHeight               ; F4E0
    BNE LF4E8                   ; F4E2
    LDA #$00                    ; F4E4
    STA CamScreenRow            ; F4E6
LF4E8:
    LDA MapScrollRequest        ; F4E8
    AND #$08                    ; F4EA
    BEQ LF51F                   ; F4EC
    DEC CamTileRow              ; F4EE
    LDA CamTileRow              ; F4F0
    CMP #$FF                    ; F4F2
    BNE LF4F8                   ; F4F4
    LDA #$1D                    ; F4F6
LF4F8:
    STA CamTileRow              ; F4F8
    AND #$01                    ; F4FA
    BEQ LF51F                   ; F4FC
    DEC CamMetaRow              ; F4FE
    LDA CamMetaRow              ; F500
    CMP #$FF                    ; F502
    BCC LF51F                   ; F504
    LDA #$0F                    ; F506
    STA CamMetaRow              ; F508
    DEC CamScreenRow            ; F50A
    LDA MapWrap                 ; F50C
    AND #$80                    ; F50E
    BEQ LF51F                   ; F510
    LDA CamScreenRow            ; F512
    CMP #$FF                    ; F514
    BNE LF51F                   ; F516
    LDA MapHeight               ; F518
    SEC                         ; F51A
    SBC #$01                    ; F51B
    STA CamScreenRow            ; F51D
LF51F:
    RTS                         ; F51F
; data region $23F520-$23F569 (unused): code: the map edge drawer at $F520 (to RTS at $F569), called only from $F386 in UpdateMapScroll ($F35B), which never runs
    .byte $A5,$8B,$29,$01,$F0,$43,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$18,$69,$1F,$29
    .byte $1F,$85,$6D,$A5,$6D,$49,$01,$29,$01,$18,$65,$69,$18,$69,$0F,$C9
    .byte $10,$90,$11,$E6,$65,$48,$A5,$65,$C5,$73,$D0,$04,$A9,$00,$85,$65
    .byte $68,$38,$E9,$10,$85,$69,$20,$50,$F1,$60
; data region $23F56A-$23F56F (unused): code: start of DrawMapEdgeLeft at $F56A (RTS at $F58B, the same code as Wake the Baby $F47A), called only from $F389 in UpdateMapScroll ($F35B), which never runs
    .byte $A5,$8B,$29,$02,$F0,$1B,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $23F589-$23F58B (unused): code: the operand of the last JSR and the RTS of DrawMapEdgeLeft ($F56A), called only from the never-run UpdateMapScroll
    .byte $50,$F1,$60
; data region $23F58C-$23F5DA (unused): code: the map edge drawer at $F58C (to RTS at $F5DA), called only from $F38C in UpdateMapScroll ($F35B), which never runs
    .byte $A5,$8B,$29,$04,$F0,$48,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$18,$69,$1D,$C9,$1E,$90,$03,$38
    .byte $E9,$1E,$85,$6C,$A5,$6C,$49,$01,$29,$01,$18,$65,$68,$18,$69,$0E
    .byte $C9,$10,$90,$11,$E6,$64,$48,$A5,$64,$C5,$72,$D0,$04,$A9,$00,$85
    .byte $64,$68,$38,$E9,$10,$85,$68,$A5,$6B,$85,$6D,$20,$BA,$F0,$60
; data region $23F5DB-$23F5E0 (unused): code: start of DrawMapEdgeTop at $F5DB (to RTS at $F5FC, the same code as Wake the Baby $F4E0), called only from $F38F in UpdateMapScroll, which never runs
    .byte $A5,$8B,$29,$08,$F0,$1B,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66
    .byte $85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $23F5FA-$23F5FC (unused): code: the operand of JSR $F0BA, the last instruction before the RTS of DrawMapEdgeTop, and that RTS; called only from the never-run UpdateMapScroll
    .byte $BA,$F0,$60
; data region $23F5FD-$23F683 (unused): code: LimitMapScrollX at $F5FD (to RTS at $F683; JSR CheckMapRightEdge $F7E0 and CheckMapBottomEdge $F81C), called only from $F373 in UpdateMapScroll, which never runs
    .byte $A5,$9B,$29,$40,$D0,$3D,$A5,$83,$C9,$80,$B0,$19,$A9,$10,$85,$0F
    .byte $20,$E0,$F7,$90,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$01,$D0
    .byte $04,$A9,$00,$85,$83,$A5,$83,$C9,$80,$90,$18,$A5,$63,$D0,$14,$A5
    .byte $67,$D0,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$02,$D0,$04,$A9
    .byte $00,$85,$83,$A5,$9B,$29,$80,$D0,$3D,$A5,$82,$C9,$80,$B0,$19,$A9
    .byte $0F,$85,$0F,$20,$1C,$F8,$90,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84
    .byte $29,$04,$D0,$04,$A9,$00,$85,$82,$A5,$82,$C9,$80,$90,$18,$A5,$62
    .byte $D0,$14,$A5,$66,$D0,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$84,$29,$08
    .byte $D0,$04,$A9,$00,$85,$82,$60
GetMapScreenInfo:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScreenRow            ; F684
    STA $00                     ; F686
    LDA MapWidth                ; F688
    STA $01                     ; F68A
    JSR Multiply8x8             ; F68C
    LDA $02                     ; F68F
    CLC                         ; F691
    ADC MapScreenCol            ; F692
    TAY                         ; F694
    LDA (MapScreenInfoTable),Y  ; F695
    RTS                         ; F697
; data region $23F698-$23F782 (unused): code: LimitMapScrollX_2 at $F698 (to RTS at $F782; JSR $F7E0, $F81C and GetMapScreenInfo $F684), called only from $F376 in UpdateMapScroll, which never runs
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
    .byte $6B,$85,$6D
; data region $23F79B-$23F7DF (unused): code: most of UpdateScreenScrollFlags ($F783, to RTS at $F7DF): its only caller is JSR at $F370 in UpdateMapScroll ($F35B), which never runs
    .byte $A5,$84,$29,$80,$D0,$3E,$A5,$68,$D0,$1B,$A5,$6C,$29,$01,$D0,$15
    .byte $A5,$1B,$29,$07,$D0,$0F,$A5,$84,$29,$03,$85,$84,$20,$84,$F6,$29
    .byte $0C,$05,$84,$85,$84,$A5,$69,$D0,$1B,$A5,$6D,$29,$01,$D0,$15,$A5
    .byte $1A,$29,$07,$D0,$0F,$A5,$84,$29,$0C,$85,$84,$20,$84,$F6,$29,$03
    .byte $05,$84,$85,$84,$60
; data region $23F7E0-$23F7E1 (unused): code: start of CheckMapRightEdge ($F7E0, to RTS at $F81B), called only from $F60D and $F6BA in the never-run LimitMapScrollX/LimitMapScrollX_2
    .byte $A5,$63,$85,$00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18,$65
; data region $23F7FC-$23F7FC (unused): code: a byte of CheckMapRightEdge ($F7E0-$F81B), called only from never-run library code ($F60D, $F6BA)
    .byte $67,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $23F816-$23F81B (unused): code: the end of CheckMapRightEdge (SBC $94 / LDA $01 / SBC $95 / RTS), called only from never-run library code ($F60D, $F6BA)
    .byte $94,$A5,$01,$E5,$95,$60
; data region $23F81C-$23F81D (unused): code: start of CheckMapBottomEdge ($F81C, to RTS at $F857), called only from never-run library code ($F650, $F72F)
    .byte $A5,$62,$85,$00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18,$65
; data region $23F838-$23F838 (unused): code: a byte of CheckMapBottomEdge ($F81C-$F857), called only from never-run library code ($F650, $F72F)
    .byte $66,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $23F852-$23F856 (unused): code: the end of CheckMapBottomEdge (SBC $74 / LDA $01 / SBC $75), called only from never-run library code ($F650, $F72F)
    .byte $74,$A5,$01,$E5,$75,$60
SetMetatileAttribute:
    LDA MapTileRow              ; F858
    AND #$1C                    ; F85A
    ASL A                       ; F85C
    ASL A                       ; F85D
    ASL A                       ; F85E
    ORA MapTileCol              ; F85F
    LSR A                       ; F861
    LSR A                       ; F862
    TAX                         ; F863
    LDA MapTileCol              ; F864
    AND #$02                    ; F866
    LSR A                       ; F868
    LSR A                       ; F869
    PHP                         ; F86A
    LDA MapTileRow              ; F86B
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
    LDA AttrTableCopy+32,X      ; F87A
    AND LF8C6,Y                 ; F87D
    ORA LF8B6,Y                 ; F880
    STA AttrTableCopy+32,X      ; F883
    RTS                         ; F886
SetMetatileAttribute_2:
    LDA MapTileRow              ; F887
    AND #$1C                    ; F889
    ASL A                       ; F88B
    ASL A                       ; F88C
    ASL A                       ; F88D
    ORA MapTileCol              ; F88E
    LSR A                       ; F890
    LSR A                       ; F891
    TAX                         ; F892
    LDA MapTileCol              ; F893
    AND #$02                    ; F895
    LSR A                       ; F897
    LSR A                       ; F898
    PHP                         ; F899
    LDA MapTileRow              ; F89A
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
    LDA AttrTableCopy+32,X      ; F8A9
    AND LF8C6,Y                 ; F8AC
    ORA LF8B6,Y                 ; F8AF
    STA AttrTableCopy+32,X      ; F8B2
    RTS                         ; F8B5
LF8B6:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF8C6:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $23F8D6-$23F8F8 (unused): code: start of a map lookup routine at $F8D6 (maps the map bank $98 at $8000, takes a screen from the screen table at ($7C) and the metatile at $80/$81, restores the bank); decodes cleanly to RTS at $F945, the same code as Wake the Baby $F7DB; no JSR/JMP or pointer to $F8D6 in the module's code banks
    .byte $A5,$30,$48,$A5,$98,$85,$30,$20,$5E,$E1,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$7C,$85,$04
    .byte $C8,$B1,$7C,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65
; data region $23F91F-$23F925 (unused): code: part of the map lookup routine at $F8D6 (LDA $04 / ADC $80 / STA $04 / LDA $05 / ADC $81); no JSR/JMP or pointer to $F8D6 in the module's code banks
    .byte $80,$85,$04,$A5,$05,$65,$81,$85,$05,$A5,$12,$29,$08,$4A,$4A,$85
    .byte $0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68
    .byte $85,$30,$20
; data region $23F942-$23F968 (unused): code: end of the routine at $F8D6 (JSR MapRom8000 / TYA / RTS) and start of a second map lookup routine at $F946 (the same with map bank $85, RTS at $F985); no JSR/JMP or pointer to $F946 in the module's code banks
    .byte $5E,$E1,$98,$60,$A5,$30,$48,$A5,$85,$85,$30,$20,$5E,$E1,$A5,$13
    .byte $85,$00,$A5,$73,$85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8
    .byte $B1,$76,$85,$04,$C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5
    .byte $14,$4A,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20
; data region $23F982-$23F9A8 (unused): code: end of the routine at $F946 and start of a third map lookup routine at $F986 (RTS at $FA04); no JSR/JMP or pointer to $F986 in the module's code banks
    .byte $5E,$E1,$98,$60,$A5,$30,$48,$A5,$85,$85,$30,$20,$5E,$E1,$A5,$13
    .byte $85,$00,$A5,$73,$85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8
    .byte $B1,$76,$85,$04,$C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5
    .byte $14,$4A,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$85,$0F,$A9
    .byte $00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$0F
    .byte $85,$04,$A5,$05,$69,$00,$85,$05,$A5,$04,$18,$65,$78,$85,$04,$A5
    .byte $05,$65,$79,$85,$05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29
    .byte $08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04
; data region $23F9FC-$23FA66 (unused): code: end of the routine at $F986 and a routine at $FA05 that turns the pixel position $12/$14 plus scroll $1B/$1A minus camera $90/$92 into a nametable address ($2000 + row*32 + column) in $12/$13 (RTS at $FA67), the same code as Wake the Baby $F90A; no JSR/JMP or pointer to $FA05 in the module's code banks
    .byte $A8,$68,$85,$30,$20,$5E,$E1,$98,$60,$A9,$00,$85,$0F,$A5,$12,$18
    .byte $65,$1B,$38,$E5,$90,$4A,$4A,$4A,$85,$12,$A5,$14,$18,$65,$1A,$38
    .byte $E5,$92,$4A,$4A,$4A,$85,$14,$A9,$00,$85,$13,$06,$12,$26,$13,$06
    .byte $12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$A5
    .byte $12,$18,$65,$14,$85,$12,$A5,$13,$18,$69,$20,$85,$13,$A6,$2D,$A5
    .byte $13,$9D,$00,$03,$E8,$A5,$12,$9D,$00,$03,$E8,$A9,$00,$09,$40,$9D
    .byte $00,$03,$E8,$A5,$0F,$9D,$00,$03,$E8,$86,$2D,$60
DrawObjects:
    LDA NMIFlag                 ; FA68
    ORA #$20                    ; FA6A
    STA NMIFlag                 ; FA6C
    LDX #$00                    ; FA6E
    STX CurObjSlot              ; FA70
LFA72:
    LDX CurObjSlot              ; FA72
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
    SBC CameraY                 ; FA8D
    STA $6048,X                 ; FA8F
    LDA $6028,X                 ; FA92
    SBC CameraY+1               ; FA95
    BNE LFAC8                   ; FA97
    LDA $6038,X                 ; FA99
    SEC                         ; FA9C
    SBC CameraX                 ; FA9D
    STA $6050,X                 ; FA9F
    LDA $6040,X                 ; FAA2
    SBC CameraX+1               ; FAA5
    BNE LFAC8                   ; FAA7
LFAA9:
    LDA $6048,X                 ; FAA9
    STA SprDrawY                ; FAAC
    LDA $6050,X                 ; FAAE
    STA SprDrawX                ; FAB1
    LDA $6060,X                 ; FAB3
    STA SprDrawFlip             ; FAB6
    LDA $6160,X                 ; FAB8
    STA SprChrSetup             ; FABB
    LDA $6158,X                 ; FABD
    STA Addr8000Bank            ; FAC0
    JSR MapRom8000              ; FAC2
    JSR DrawObject              ; FAC5
LFAC8:
    LDX CurObjSlot              ; FAC8
    INX                         ; FACA
    STX CurObjSlot              ; FACB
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
    LDA SprChrSetup             ; FB89
    AND #$07                    ; FB8B
    STA $01                     ; FB8D
    LDA SprChrSetup             ; FB8F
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
    LDX CurObjSlot              ; FC60
    RTS                         ; FC62
DrawSpriteRecord:
    LDY #$13                    ; FC63
    LDA ($04),Y                 ; FC65
    STA $06                     ; FC67
    INY                         ; FC69
LFC6A:
    LDX OAMRotate               ; FC6A
    LDA ($04),Y                 ; FC6C
    CLC                         ; FC6E
    ADC SprDrawY                ; FC6F
    STA OAMBuffer,X             ; FC71
    INY                         ; FC74
    LDA ($04),Y                 ; FC75
    CLC                         ; FC77
    ADC SprDrawX                ; FC78
    STA OAMSprites+3,X          ; FC7A
    INY                         ; FC7D
    LDA SprChrSetup             ; FC7E
    AND #$F0                    ; FC80
    CLC                         ; FC82
    ADC ($04),Y                 ; FC83
    STA OAMSprites+1,X          ; FC85
    INY                         ; FC88
    LDA SprDrawFlip             ; FC89
    AND #$21                    ; FC8B
    EOR ($04),Y                 ; FC8D
    STA OAMSprites+2,X          ; FC8F
    INY                         ; FC92
    LDA SprDrawX                ; FC93
    SEC                         ; FC95
    SBC OAMSprites+3,X          ; FC96
    BCS LFC9D                   ; FC99
    EOR #$FF                    ; FC9B
LFC9D:
    CMP #$80                    ; FC9D
    BCC LFCA6                   ; FC9F
    LDA #$F4                    ; FCA1
    STA OAMBuffer,X             ; FCA3
LFCA6:
    LDA OAMRotate               ; FCA6
    CLC                         ; FCA8
    ADC #$04                    ; FCA9
    STA OAMRotate               ; FCAB
    DEC $06                     ; FCAD
    BNE LFC6A                   ; FCAF
    RTS                         ; FCB1
ClrACTFun:
    LDA #$F8                    ; FCB2
    STA OAMBuffer               ; FCB4
    STA OAMSprites+4            ; FCB7
    STA OAMSprites+8            ; FCBA
    STA OAMSprites+12           ; FCBD
    STA OAMSprites+16           ; FCC0
    STA OAMSprites+20           ; FCC3
    STA OAMSprites+24           ; FCC6
    STA OAMSprites+28           ; FCC9
    STA OAMSprites+32           ; FCCC
    STA OAMSprites+36           ; FCCF
    STA OAMSprites+40           ; FCD2
    STA OAMSprites+44           ; FCD5
    STA OAMSprites+48           ; FCD8
    STA OAMSprites+52           ; FCDB
    STA OAMSprites+56           ; FCDE
    STA OAMSprites+60           ; FCE1
    STA OAMSprites+64           ; FCE4
    STA OAMSprites+68           ; FCE7
    STA OAMSprites+72           ; FCEA
    STA OAMSprites+76           ; FCED
    STA OAMSprites+80           ; FCF0
    STA OAMSprites+84           ; FCF3
    STA OAMSprites+88           ; FCF6
    STA OAMSprites+92           ; FCF9
    STA OAMSprites+96           ; FCFC
    STA OAMSprites+100          ; FCFF
    STA OAMSprites+104          ; FD02
    STA OAMSprites+108          ; FD05
    STA OAMSprites+112          ; FD08
    STA OAMSprites+116          ; FD0B
    STA OAMSprites+120          ; FD0E
    STA OAMSprites+124          ; FD11
    STA OAMSprites+128          ; FD14
    STA OAMSprites+132          ; FD17
    STA OAMSprites+136          ; FD1A
    STA OAMSprites+140          ; FD1D
    STA OAMSprites+144          ; FD20
    STA OAMSprites+148          ; FD23
    STA OAMSprites+152          ; FD26
    STA OAMSprites+156          ; FD29
    STA OAMSprites+160          ; FD2C
    STA OAMSprites+164          ; FD2F
    STA OAMSprites+168          ; FD32
    STA OAMSprites+172          ; FD35
    STA OAMSprites+176          ; FD38
    STA OAMSprites+180          ; FD3B
    STA OAMSprites+184          ; FD3E
    STA OAMSprites+188          ; FD41
    STA OAMSprites+192          ; FD44
    STA OAMSprites+196          ; FD47
    STA OAMSprites+200          ; FD4A
    STA OAMSprites+204          ; FD4D
    STA OAMSprites+208          ; FD50
    STA OAMSprites+212          ; FD53
    STA OAMSprites+216          ; FD56
    STA OAMSprites+220          ; FD59
    STA OAMSprites+224          ; FD5C
    STA OAMSprites+228          ; FD5F
    STA OAMSprites+232          ; FD62
    STA OAMSprites+236          ; FD65
    STA OAMSprites+240          ; FD68
    STA OAMSprites+244          ; FD6B
    STA OAMSprites+248          ; FD6E
    STA OAMSprites+252          ; FD71
    LDA #$00                    ; FD74
    STA OAMRotate               ; FD76
    RTS                         ; FD78
DrawSpriteByIndex:
    ASL A                       ; FD79
    TAY                         ; FD7A
    LDA B11D_8001,Y             ; FD7B
    STA $04                     ; FD7E
    LDA B11D_8001+1,Y           ; FD80
    STA $05                     ; FD83
    BCC LFD91                   ; FD85
    LDA B11D_8101,Y             ; FD87
    STA $04                     ; FD8A
    LDA B11D_8102,Y             ; FD8C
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
    STA PaletteBytes+16,X       ; FDC4
    INY                         ; FDC7
    LDA ($04),Y                 ; FDC8
    STA PaletteBytes+17,X       ; FDCA
    INY                         ; FDCD
    LDA ($04),Y                 ; FDCE
    STA PaletteBytes+18,X       ; FDD0
    INY                         ; FDD3
    LDA ($04),Y                 ; FDD4
    STA PaletteBytes+19,X       ; FDD6
    INY                         ; FDD9
    LDA ($04),Y                 ; FDDA
    STA PaletteBytes+48,X       ; FDDC
    INY                         ; FDDF
    LDA ($04),Y                 ; FDE0
    STA PaletteBytes+49,X       ; FDE2
    INY                         ; FDE5
    LDA ($04),Y                 ; FDE6
    STA PaletteBytes+50,X       ; FDE8
    INY                         ; FDEB
    LDA ($04),Y                 ; FDEC
    STA PaletteBytes+51,X       ; FDEE
    INY                         ; FDF1
    LDA ($04),Y                 ; FDF2
    STA PaletteBytes+80,X       ; FDF4
    INY                         ; FDF7
    LDA ($04),Y                 ; FDF8
    STA PaletteBytes+81,X       ; FDFA
    INY                         ; FDFD
    LDA ($04),Y                 ; FDFE
    STA PaletteBytes+82,X       ; FE00
    INY                         ; FE03
    LDA ($04),Y                 ; FE04
    STA PaletteBytes+83,X       ; FE06
    INY                         ; FE09
    LDA ($04),Y                 ; FE0A
    STA PaletteBytes+112,X      ; FE0C
    INY                         ; FE0F
    LDA ($04),Y                 ; FE10
    STA PaletteBytes+113,X      ; FE12
    INY                         ; FE15
    LDA ($04),Y                 ; FE16
    STA PaletteBytes+114,X      ; FE18
    INY                         ; FE1B
    LDA ($04),Y                 ; FE1C
    STA PaletteBytes+115,X      ; FE1E
    LDA PaletteBuffer,X         ; FE21
    STA PaletteBytes+16,X       ; FE24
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
    STA SndMuteRequest,X        ; FE90
    STA PieceSocket,X           ; FE93
    STA $0700,X                 ; FE96
    INX                         ; FE99
    BNE LFE85                   ; FE9A
    LDA MenuArg2018             ; FE9C
    STA Reg2018_Shadow          ; FE9F
    LDA MenuArgChrBase          ; FEA1
    STA LaunchChrBase           ; FEA4
    LDA MenuArgSubGame          ; FEA6
    STA LaunchSubGame           ; FEA9
    LDA #$00                    ; FEAB
    STA SND_CHN                 ; FEAD
    LDA #<LFF21                 ; FEB0
    STA NMIFunPtr               ; FEB2
    LDA #>LFF21                 ; FEB4
    STA NMIFunPtrHi             ; FEB6
    LDA #<LFFB4                 ; FEB8
    STA IRQFunPtr               ; FEBA
    LDA #>LFFB4                 ; FEBC
    STA IRQFunPtrHi             ; FEBE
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
    STA SndRequest              ; FEE5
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
; data region $23FF20-$23FF20 (unused): RTS after JMP (NMIFunPtr) at $FF1D, never reached because the indirect jump always leaves
    .byte $60
LFF21:
    LDA PPUSTATUS               ; FF21
    LDA #$00                    ; FF24
    STA NmiClearedBytes         ; FF26
    STA NmiClearedBytes+1       ; FF28
    STA NmiClearedBytes+2       ; FF2A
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
    LDA FrameCounterMid         ; FF4F
    ADC #$00                    ; FF51
    STA FrameCounterMid         ; FF53
    LDA FrameCounterHi          ; FF55
    ADC #$00                    ; FF57
    STA FrameCounterHi          ; FF59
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
    LDA IrqPpuAddrHi            ; FFBE
    STA PPUADDR                 ; FFC0
    LDA IrqPpuAddrLo            ; FFC3
    STA PPUADDR                 ; FFC5
    LDA IrqScrollX              ; FFC8
    STA PPUSCROLL               ; FFCA
    LDA IrqScrollY              ; FFCD
    STA PPUSCROLL               ; FFCF
    LDA IrqPPUCTRL              ; FFD2
    STA PPUCTRL                 ; FFD4
    LDA IrqPPUMASK              ; FFD7
    STA PPUMASK                 ; FFD9
    RTS                         ; FFDC
; data region $23FFDD-$23FFF9 (other): $00 fill between the end of the last routine (RTS at $FFDC) and the CPU vectors at $FFFA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $23FFFE-$23FFFF (table): IRQ/BRK vector, pointing at IRQ $FFA0: the CPU reads it on a timer IRQ (enabled through IRQEnable, RestartIrqTimer $E4D4) or BRK; none happened in the recordings
    .addr IRQ                   ; FFFE
