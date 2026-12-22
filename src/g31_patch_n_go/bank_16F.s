; Patch'n Go -- bank $16F, file $2DE000-$2DFFFF, CPU $E000-$FFFF
; code 6462 bytes, CPU data 28, graphics 0, untouched 5785
.segment "BANK_16F"

; data region $2DE000-$2DE000 (unused): bank number byte: $07, the module's bank index of this bank, like $05 at $16D:$8000 and $06 at $16E:$C000 (the first byte of each program bank); no code reads $E000 (no operand, word or immediate pair for it in banks 168-16F)
    .byte $07
; data region $2DE001-$2DE027 (unused): five small library routines that nothing calls: a byte stack at $0600 with pointer $0D (init: $0D = $FF; push/pull with X; push/pull with Y), each ending RTS; the same bytes start the fixed bank of almost every game in the ROM, unknown in all; no operand, word or immediate pair for $E001-$E027 in banks 168-16F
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
MapRomA000:
    LDA AddrA000Bank            ; E164
    STA VT_PRG_A000             ; E166
    RTS                         ; E169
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
    JSR ReadPad1AndIOPad2       ; E1AE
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
ReadPad1AndIOPad2:
; when LaunchSubGame bit 7 is set (BiosKeyFun): pad 1 read twice and kept only if both reads agree (else ClearPads_2), pad 2 read from VT_IO_DATA2 after $A0 to VT_IO_CTRL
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
; library code that never runs (static decode, see tools/libcode.py)
    STA MapNumber               ; E50B
    LDA CameraY+1               ; E50D
    STA CamScreenRow            ; E50F
    LDA CameraY                 ; E511
    LSR A                       ; E513
    LSR A                       ; E514
    LSR A                       ; E515
    LSR A                       ; E516
    STA CamMetaRow              ; E517
    LDA CameraX+1               ; E519
    STA CamScreenCol            ; E51B
    LDA CameraX                 ; E51D
    LSR A                       ; E51F
    LSR A                       ; E520
    LSR A                       ; E521
    LSR A                       ; E522
    STA CamMetaCol              ; E523
    LDA Addr8000Bank            ; E525
    PHA                         ; E527
    JSR LoadMapHoldPalette      ; E528
    PLA                         ; E52B
    STA Addr8000Bank            ; E52C
    JSR MapRom8000              ; E52E
    RTS                         ; E531
; library code that never runs (static decode, see tools/libcode.py)
    LDA Addr8000Bank            ; E532
    PHA                         ; E534
    JSR UpdateMapScroll         ; E535
    PLA                         ; E538
    STA Addr8000Bank            ; E539
    JSR MapRom8000              ; E53B
    RTS                         ; E53E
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
; data region $2DE557-$2DE55D (unused): a routine that nothing calls: LDA $18 (PPUCTRL_Shadow), ORA #$20, STA $18, RTS (8x16 sprites; the counterpart of SetSprites8x8 right after it); no operand, word or immediate pair for $E557 in banks 168-16F
    .byte $A5,$18,$09,$20,$85,$18,$60
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E55E
    AND #$DF                    ; E560
    STA PPUCTRL_Shadow          ; E562
    RTS                         ; E564
; data region $2DE565-$2DE565 (unused): bank 16F $E565: first byte (LDA opcode) of the routine at $E565 (LDA #$FE / STA $05CD / JSR $E57B / RTS), which requests "stop all sounds" ($05CD = $FE) and ends the frame (JSR $E57B); nothing reaches it: it follows the RTS at $E564, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 168-16F gives $E565; the read flag in the log is only the discarded read after the RTS at $E564; the bytes after it are noted at $E566
    .byte $A9
; data region $2DE566-$2DE574 (unused): rest of two routines that nothing calls (the first byte $A9 at $E565 is identified): LDA #$FE / STA $05CD / JSR $E57B (EndFrame) / RTS (stop all sound and end the frame), and at $E56E STA $05CD / JSR EndFrame / RTS (request sound A); no operand, word or immediate pair for $E565 or $E56E in banks 168-16F
    .byte $FE,$8D,$CD,$05,$20,$7B,$E5,$60,$8D,$CD,$05,$20,$7B,$E5,$60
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
LoadStageHoldPalette:
; LoadStage with NMIFlag bit 4 set (the NMI then skips UploadPalette) and rendering left on
    LDA #$00                    ; E595
    STA MapScrollRequest        ; E597
    LDA NMIFlag                 ; E599
    ORA #$10                    ; E59B
    STA NMIFlag                 ; E59D
    LDA PPUCTRL_Shadow          ; E59F
    AND #$7F                    ; E5A1
    STA PPUCTRL                 ; E5A3
    LDA PPUMASK_Shadow          ; E5A6
    ORA #$1E                    ; E5A8
    STA PPUMASK_Shadow          ; E5AA
    JSR ClearPaletteBuffer      ; E5AC
    JSR WaitVBlankStart         ; E5AF
    JSR UploadPalette           ; E5B2
    LDA PPUMASK_Shadow          ; E5B5
    STA PPUMASK                 ; E5B7
    LDA Reg4106_Shadow          ; E5BA
    STA VT_4106                 ; E5BC
    LDA StageNumber             ; E5BF
    ASL A                       ; E5C1
    TAY                         ; E5C2
    LDA LC001,Y                 ; E5C3
    STA $04                     ; E5C6
    LDA LC001+1,Y               ; E5C8
    STA $05                     ; E5CB
    BCC LE5D9                   ; E5CD
    LDA LC101,Y                 ; E5CF
    STA $04                     ; E5D2
    LDA LC102,Y                 ; E5D4
    STA $05                     ; E5D7
LE5D9:
    LDY #$00                    ; E5D9
    LDA ($04),Y                 ; E5DB
    STA StageLayout             ; E5DD
    INY                         ; E5DF
    LDA ($04),Y                 ; E5E0
    STA StageGfxBits            ; E5E2
    INY                         ; E5E4
    LDA ($04),Y                 ; E5E5
    STA StageRecordByte2        ; E5E7
    INY                         ; E5E9
    LDA ($04),Y                 ; E5EA
    STA StageRecordByte3        ; E5EC
    INY                         ; E5EE
    LDA ($04),Y                 ; E5EF
    STA StageChrBank0           ; E5F1
    INY                         ; E5F3
    LDA ($04),Y                 ; E5F4
    STA StageChrBank1           ; E5F6
    INY                         ; E5F8
    LDA ($04),Y                 ; E5F9
    STA StageChrHiBits          ; E5FB
    INY                         ; E5FD
    LDA ($04),Y                 ; E5FE
    STA StageRecordByte7        ; E600
    INY                         ; E602
    LDA ($04),Y                 ; E603
    STA StageFirstScreen        ; E605
    INY                         ; E607
    LDA ($04),Y                 ; E608
    STA StageFirstScreen+1      ; E60A
    INY                         ; E60C
    LDA ($04),Y                 ; E60D
    STA StagePalettePtr         ; E60F
    INY                         ; E611
    LDA ($04),Y                 ; E612
    STA StagePalettePtr+1       ; E614
    LDA Reg2010_Shadow          ; E616
    AND #$6D                    ; E618
    ORA #$04                    ; E61A
    ORA StageGfxBits            ; E61C
    STA Reg2010_Shadow          ; E61E
    STA VT_GFXCTRL1             ; E620
    LDA Reg2010_Shadow          ; E623
    AND #$10                    ; E625
    BEQ LE63F                   ; E627
    LDA LaunchChrBase           ; E629
    CLC                         ; E62B
    ADC #$00                    ; E62C
    ASL A                       ; E62E
    CLC                         ; E62F
    ADC StageChrBank0           ; E630
    STA StageChrBank0           ; E632
    LDA LaunchChrBase           ; E634
    CLC                         ; E636
    ADC #$00                    ; E637
    ASL A                       ; E639
    CLC                         ; E63A
    ADC StageChrBank1           ; E63B
    STA StageChrBank1           ; E63D
LE63F:
    LDA Reg2010_Shadow          ; E63F
    AND #$10                    ; E641
    BNE LE661                   ; E643
    LDA LaunchChrBase           ; E645
    CLC                         ; E647
    ADC #$00                    ; E648
    ASL A                       ; E64A
    ASL A                       ; E64B
    ASL A                       ; E64C
    ASL A                       ; E64D
    CLC                         ; E64E
    ADC StageChrBank0           ; E64F
    STA StageChrBank0           ; E651
    LDA LaunchChrBase           ; E653
    CLC                         ; E655
    ADC #$00                    ; E656
    ASL A                       ; E658
    ASL A                       ; E659
    ASL A                       ; E65A
    ASL A                       ; E65B
    CLC                         ; E65C
    ADC StageChrBank1           ; E65D
    STA StageChrBank1           ; E65F
LE661:
    LDA StageChrBank0           ; E661
    STA ChrBank0000             ; E663
    LDA StageChrBank1           ; E665
    STA ChrBank0800             ; E667
    JSR WriteChrBanks           ; E669
    LDA Reg2018_Shadow          ; E66C
    AND #$F7                    ; E66E
    ORA StageChrHiBits          ; E670
    STA Reg2018_Shadow          ; E672
    STA VT_CHR_VA18             ; E674
    JSR DrawStageNametables     ; E677
    LDA StagePalettePtr         ; E67A
    STA $04                     ; E67C
    LDA StagePalettePtr+1       ; E67E
    STA $05                     ; E680
    LDY #$00                    ; E682
    LDX #$00                    ; E684
LE686:
    LDA ($04),Y                 ; E686
    STA PaletteBuffer,X         ; E688
    INY                         ; E68B
    LDA ($04),Y                 ; E68C
    STA PaletteBytes+128,X      ; E68E
    INY                         ; E691
    INX                         ; E692
    CPX #$10                    ; E693
    BNE LE686                   ; E695
    LDX #$00                    ; E697
LE699:
    LDA ($04),Y                 ; E699
    STA PaletteBytes+32,X       ; E69B
    INY                         ; E69E
    LDA ($04),Y                 ; E69F
    STA PaletteBytes+160,X      ; E6A1
    INY                         ; E6A4
    INX                         ; E6A5
    CPX #$10                    ; E6A6
    BNE LE699                   ; E6A8
    LDX #$00                    ; E6AA
LE6AC:
    LDA ($04),Y                 ; E6AC
    STA PaletteBytes+64,X       ; E6AE
    INY                         ; E6B1
    LDA ($04),Y                 ; E6B2
    STA PaletteBytes+192,X      ; E6B4
    INY                         ; E6B7
    INX                         ; E6B8
    CPX #$10                    ; E6B9
    BNE LE6AC                   ; E6BB
    LDX #$00                    ; E6BD
LE6BF:
    LDA ($04),Y                 ; E6BF
    STA PaletteBytes+96,X       ; E6C1
    INY                         ; E6C4
    LDA ($04),Y                 ; E6C5
    STA PaletteBytes+224,X      ; E6C7
    INY                         ; E6CA
    INX                         ; E6CB
    CPX #$10                    ; E6CC
    BNE LE6BF                   ; E6CE
    LDA PaletteBuffer           ; E6D0
    STA PaletteBytes+8          ; E6D3
    STA PaletteBytes+16         ; E6D6
    STA PaletteBytes+24         ; E6D9
    LDA StageStartNametable     ; E6DC
    AND #$03                    ; E6DE
    STA $0F                     ; E6E0
    LDA PPUCTRL_Shadow          ; E6E2
    AND #$FC                    ; E6E4
    ORA $0F                     ; E6E6
    STA PPUCTRL_Shadow          ; E6E8
    LDA StageStartScrollY       ; E6EA
    STA ScrollY                 ; E6EC
    LDA StageStartScrollX       ; E6EE
    STA ScrollX                 ; E6F0
    JSR WaitVBlankStart         ; E6F2
    LDA ScrollX                 ; E6F5
    STA PPUSCROLL               ; E6F7
    LDA ScrollY                 ; E6FA
    STA PPUSCROLL               ; E6FC
    LDA Reg2010_Shadow          ; E6FF
    STA VT_GFXCTRL1             ; E701
    LDA PPUCTRL_Shadow          ; E704
    STA PPUCTRL                 ; E706
    LDA PPUMASK_Shadow          ; E709
    STA PPUMASK                 ; E70B
    RTS                         ; E70E
DrawStageNametables:
    LDA StageLayout             ; E70F
    AND #$03                    ; E711
    JSR JumpTableA              ; E713
    .word DrawNametablesLayout0 ; E716
    .word DrawNametablesLayout1 ; E718
    .word DrawNametablesLayout2 ; E71A
    .word DrawNametablesLayout3 ; E71C
DrawNametablesLayout0:
    LDA #$00                    ; E71E
    STA ScreenOffset            ; E720
    LDA #$00                    ; E722
    STA $00                     ; E724
    LDA #$20                    ; E726
    STA $01                     ; E728
    JSR DrawNametable           ; E72A
    RTS                         ; E72D
DrawNametablesLayout1:
    LDA #$00                    ; E72E
    STA ScreenOffset            ; E730
    LDA #$00                    ; E732
    STA $00                     ; E734
    LDA #$20                    ; E736
    STA $01                     ; E738
    JSR DrawNametable           ; E73A
    LDA #$01                    ; E73D
    STA ScreenOffset            ; E73F
    LDA #$00                    ; E741
    STA $00                     ; E743
    LDA #$2C                    ; E745
    STA $01                     ; E747
    JSR DrawNametable           ; E749
    RTS                         ; E74C
DrawNametablesLayout2:
    LDA #$00                    ; E74D
    STA ScreenOffset            ; E74F
    LDA #$00                    ; E751
    STA $00                     ; E753
    LDA #$20                    ; E755
    STA $01                     ; E757
    JSR DrawNametable           ; E759
    LDA #$01                    ; E75C
    STA ScreenOffset            ; E75E
    LDA #$00                    ; E760
    STA $00                     ; E762
    LDA #$2C                    ; E764
    STA $01                     ; E766
    JSR DrawNametable           ; E768
    RTS                         ; E76B
DrawNametablesLayout3:
    LDA #$00                    ; E76C
    STA ScreenOffset            ; E76E
    LDA #$00                    ; E770
    STA $00                     ; E772
    LDA #$20                    ; E774
    STA $01                     ; E776
    JSR DrawNametable           ; E778
    RTS                         ; E77B
DrawNametable:
    LDA StageFirstScreen        ; E77C
    CLC                         ; E77E
    ADC ScreenOffset            ; E77F
    STA $06                     ; E781
    LDA StageFirstScreen+1      ; E783
    ADC #$00                    ; E785
    STA $07                     ; E787
    LSR $06                     ; E789
    ROR $07                     ; E78B
    LSR $06                     ; E78D
    ROR $07                     ; E78F
    LSR $06                     ; E791
    ROR $07                     ; E793
    LDA #$03                    ; E795
    CLC                         ; E797
    ADC $06                     ; E798
    STA $02                     ; E79A
    LDA #$00                    ; E79C
    CLC                         ; E79E
    ADC $07                     ; E79F
    STA $03                     ; E7A1
    LDA $02                     ; E7A3
    STA Addr8000Bank            ; E7A5
    JSR MapRom8000              ; E7A7
    LDA StageFirstScreen        ; E7AA
    CLC                         ; E7AC
    ADC ScreenOffset            ; E7AD
    AND #$07                    ; E7AF
    STA $07                     ; E7B1
    LDA StageFirstScreen+1      ; E7B3
    ADC #$00                    ; E7B5
    STA $06                     ; E7B7
    ASL $07                     ; E7B9
    ASL $07                     ; E7BB
    LDA $07                     ; E7BD
    CLC                         ; E7BF
    ADC #$80                    ; E7C0
    STA $05                     ; E7C2
    LDA $06                     ; E7C4
    STA $04                     ; E7C6
    LDA #$00                    ; E7C8
    STA $06                     ; E7CA
    LDA #$04                    ; E7CC
    STA $07                     ; E7CE
    LDA $00                     ; E7D0
    STA MapRowPpuAddr           ; E7D2
    LDA $01                     ; E7D4
    STA MapRowPpuAddr+1         ; E7D6
LE7D8:
    LDY #$00                    ; E7D8
LE7DA:
    LDX #$00                    ; E7DA
LE7DC:
    LDA ($04),Y                 ; E7DC
    STA MapRowStrip,X           ; E7DE
    INY                         ; E7E1
    INX                         ; E7E2
    CPX #$40                    ; E7E3
    BNE LE7DC                   ; E7E5
    JSR WaitVBlankStart         ; E7E7
    JSR UploadStackPage64       ; E7EA
    LDA MapRowPpuAddr           ; E7ED
    CLC                         ; E7EF
    ADC #$40                    ; E7F0
    STA MapRowPpuAddr           ; E7F2
    LDA MapRowPpuAddr+1         ; E7F4
    ADC #$00                    ; E7F6
    STA MapRowPpuAddr+1         ; E7F8
    CPY #$00                    ; E7FA
    BNE LE7DA                   ; E7FC
    INC $05                     ; E7FE
    DEC $07                     ; E800
    LDA $07                     ; E802
    BNE LE7D8                   ; E804
    LDA $04                     ; E806
    SEC                         ; E808
    SBC #$40                    ; E809
    STA $04                     ; E80B
    LDA $05                     ; E80D
    SBC #$00                    ; E80F
    STA $05                     ; E811
    LDA $01                     ; E813
    AND #$04                    ; E815
    STA $00                     ; E817
    LDA $01                     ; E819
    AND #$08                    ; E81B
    LSR A                       ; E81D
    ORA $00                     ; E81E
    ASL A                       ; E820
    ASL A                       ; E821
    ASL A                       ; E822
    ASL A                       ; E823
    TAX                         ; E824
    LDY #$00                    ; E825
LE827:
    LDA ($04),Y                 ; E827
    STA AttrTableCopy,X         ; E829
    INX                         ; E82C
    INY                         ; E82D
    CPY #$40                    ; E82E
    BNE LE827                   ; E830
    RTS                         ; E832
UploadStackPage64:
; NMI off and PPU increment 1 in PPUCTRL, address $8D/$8C, then 64 bytes popped from $0100 (stack pointer moved, saved in $39) written to PPUDATA
    LDA PPUCTRL_Shadow          ; E833
    AND #$7F                    ; E835
    AND #$FB                    ; E837
    STA PPUCTRL                 ; E839
    TSX                         ; E83C
    STX NmiSavedSP              ; E83D
    LDX #$FF                    ; E83F
    TXS                         ; E841
    LDA MapRowPpuAddr+1         ; E842
    STA PPUADDR                 ; E844
    LDA MapRowPpuAddr           ; E847
    STA PPUADDR                 ; E849
    PLA                         ; E84C
    STA PPUDATA                 ; E84D
    PLA                         ; E850
    STA PPUDATA                 ; E851
    PLA                         ; E854
    STA PPUDATA                 ; E855
    PLA                         ; E858
    STA PPUDATA                 ; E859
    PLA                         ; E85C
    STA PPUDATA                 ; E85D
    PLA                         ; E860
    STA PPUDATA                 ; E861
    PLA                         ; E864
    STA PPUDATA                 ; E865
    PLA                         ; E868
    STA PPUDATA                 ; E869
    PLA                         ; E86C
    STA PPUDATA                 ; E86D
    PLA                         ; E870
    STA PPUDATA                 ; E871
    PLA                         ; E874
    STA PPUDATA                 ; E875
    PLA                         ; E878
    STA PPUDATA                 ; E879
    PLA                         ; E87C
    STA PPUDATA                 ; E87D
    PLA                         ; E880
    STA PPUDATA                 ; E881
    PLA                         ; E884
    STA PPUDATA                 ; E885
    PLA                         ; E888
    STA PPUDATA                 ; E889
    PLA                         ; E88C
    STA PPUDATA                 ; E88D
    PLA                         ; E890
    STA PPUDATA                 ; E891
    PLA                         ; E894
    STA PPUDATA                 ; E895
    PLA                         ; E898
    STA PPUDATA                 ; E899
    PLA                         ; E89C
    STA PPUDATA                 ; E89D
    PLA                         ; E8A0
    STA PPUDATA                 ; E8A1
    PLA                         ; E8A4
    STA PPUDATA                 ; E8A5
    PLA                         ; E8A8
    STA PPUDATA                 ; E8A9
    PLA                         ; E8AC
    STA PPUDATA                 ; E8AD
    PLA                         ; E8B0
    STA PPUDATA                 ; E8B1
    PLA                         ; E8B4
    STA PPUDATA                 ; E8B5
    PLA                         ; E8B8
    STA PPUDATA                 ; E8B9
    PLA                         ; E8BC
    STA PPUDATA                 ; E8BD
    PLA                         ; E8C0
    STA PPUDATA                 ; E8C1
    PLA                         ; E8C4
    STA PPUDATA                 ; E8C5
    PLA                         ; E8C8
    STA PPUDATA                 ; E8C9
    PLA                         ; E8CC
    STA PPUDATA                 ; E8CD
    PLA                         ; E8D0
    STA PPUDATA                 ; E8D1
    PLA                         ; E8D4
    STA PPUDATA                 ; E8D5
    PLA                         ; E8D8
    STA PPUDATA                 ; E8D9
    PLA                         ; E8DC
    STA PPUDATA                 ; E8DD
    PLA                         ; E8E0
    STA PPUDATA                 ; E8E1
    PLA                         ; E8E4
    STA PPUDATA                 ; E8E5
    PLA                         ; E8E8
    STA PPUDATA                 ; E8E9
    PLA                         ; E8EC
    STA PPUDATA                 ; E8ED
    PLA                         ; E8F0
    STA PPUDATA                 ; E8F1
    PLA                         ; E8F4
    STA PPUDATA                 ; E8F5
    PLA                         ; E8F8
    STA PPUDATA                 ; E8F9
    PLA                         ; E8FC
    STA PPUDATA                 ; E8FD
    PLA                         ; E900
    STA PPUDATA                 ; E901
    PLA                         ; E904
    STA PPUDATA                 ; E905
    PLA                         ; E908
    STA PPUDATA                 ; E909
    PLA                         ; E90C
    STA PPUDATA                 ; E90D
    PLA                         ; E910
    STA PPUDATA                 ; E911
    PLA                         ; E914
    STA PPUDATA                 ; E915
    PLA                         ; E918
    STA PPUDATA                 ; E919
    PLA                         ; E91C
    STA PPUDATA                 ; E91D
    PLA                         ; E920
    STA PPUDATA                 ; E921
    PLA                         ; E924
    STA PPUDATA                 ; E925
    PLA                         ; E928
    STA PPUDATA                 ; E929
    PLA                         ; E92C
    STA PPUDATA                 ; E92D
    PLA                         ; E930
    STA PPUDATA                 ; E931
    PLA                         ; E934
    STA PPUDATA                 ; E935
    PLA                         ; E938
    STA PPUDATA                 ; E939
    PLA                         ; E93C
    STA PPUDATA                 ; E93D
    PLA                         ; E940
    STA PPUDATA                 ; E941
    PLA                         ; E944
    STA PPUDATA                 ; E945
    PLA                         ; E948
    STA PPUDATA                 ; E949
    LDX NmiSavedSP              ; E94C
    TXS                         ; E94E
    RTS                         ; E94F
QueueScreenBlock:
    TYA                         ; E950
    PHA                         ; E951
    TXA                         ; E952
    PHA                         ; E953
    LDA Addr8000Bank            ; E954
    PHA                         ; E956
    LDA $05                     ; E957
    LSR A                       ; E959
    LSR A                       ; E95A
    CLC                         ; E95B
    ADC StageFirstScreen        ; E95C
    LSR A                       ; E95E
    LSR A                       ; E95F
    LSR A                       ; E960
    CLC                         ; E961
    ADC #$03                    ; E962
    STA Addr8000Bank            ; E964
    JSR MapRom8000              ; E966
    LDA $05                     ; E969
    AND #$03                    ; E96B
    STA $01                     ; E96D
    LDA $05                     ; E96F
    LSR A                       ; E971
    LSR A                       ; E972
    CLC                         ; E973
    ADC StageFirstScreen        ; E974
    AND #$07                    ; E976
    ASL A                       ; E978
    ASL A                       ; E979
    CLC                         ; E97A
    ADC $01                     ; E97B
    CLC                         ; E97D
    ADC #$80                    ; E97E
    STA $05                     ; E980
    LDA $03                     ; E982
    CLC                         ; E984
    AND #$0F                    ; E985
    ADC #$20                    ; E987
    STA $03                     ; E989
    LDX #$00                    ; E98B
LE98D:
    LDY #$00                    ; E98D
    TXA                         ; E98F
    PHA                         ; E990
    LDX VramQueueWrite          ; E991
    LDA $03                     ; E993
    STA VramQueue,X             ; E995
    INX                         ; E998
    LDA $02                     ; E999
    STA VramQueue,X             ; E99B
    INX                         ; E99E
    LDA $06                     ; E99F
    SEC                         ; E9A1
    SBC #$01                    ; E9A2
    ORA #$40                    ; E9A4
    STA VramQueue,X             ; E9A6
    INX                         ; E9A9
LE9AA:
    LDA ($04),Y                 ; E9AA
    STA VramQueue,X             ; E9AC
    INX                         ; E9AF
    INY                         ; E9B0
    CPY $06                     ; E9B1
    BNE LE9AA                   ; E9B3
    STX VramQueueWrite          ; E9B5
    PLA                         ; E9B7
    TAX                         ; E9B8
    LDA $04                     ; E9B9
    CLC                         ; E9BB
    ADC #$20                    ; E9BC
    STA $04                     ; E9BE
    LDA $05                     ; E9C0
    ADC #$00                    ; E9C2
    STA $05                     ; E9C4
    LDA $02                     ; E9C6
    CLC                         ; E9C8
    ADC #$20                    ; E9C9
    STA $02                     ; E9CB
    LDA $03                     ; E9CD
    ADC #$00                    ; E9CF
    STA $03                     ; E9D1
    INX                         ; E9D3
    CPX $07                     ; E9D4
    BNE LE98D                   ; E9D6
    PLA                         ; E9D8
    STA Addr8000Bank            ; E9D9
    JSR MapRom8000              ; E9DB
    PLA                         ; E9DE
    TAX                         ; E9DF
    PLA                         ; E9E0
    TAY                         ; E9E1
    RTS                         ; E9E2
QueueScreenBlock_2:
    TYA                         ; E9E3
    PHA                         ; E9E4
    TXA                         ; E9E5
    PHA                         ; E9E6
    LDA Addr8000Bank            ; E9E7
    PHA                         ; E9E9
    LDA $05                     ; E9EA
    LSR A                       ; E9EC
    LSR A                       ; E9ED
    CLC                         ; E9EE
    ADC StageFirstScreen        ; E9EF
    LSR A                       ; E9F1
    LSR A                       ; E9F2
    LSR A                       ; E9F3
    CLC                         ; E9F4
    ADC #$03                    ; E9F5
    STA Addr8000Bank            ; E9F7
    JSR MapRom8000              ; E9F9
    LDX #$00                    ; E9FC
CopyScreenAttributeRow:
    LDY #$00                    ; E9FE
CopyScreenAttribute:
    TYA                         ; EA00
    PHA                         ; EA01
    STA ScreenOffset            ; EA02
    CLC                         ; EA04
    ADC $04                     ; EA05
    STA $00                     ; EA07
    LDA $05                     ; EA09
    ADC #$00                    ; EA0B
    AND #$03                    ; EA0D
    STA $01                     ; EA0F
    LSR $01                     ; EA11
    ROR $00                     ; EA13
    LSR $01                     ; EA15
    ROR $00                     ; EA17
    LSR $01                     ; EA19
    ROR $00                     ; EA1B
    LSR $01                     ; EA1D
    ROR $00                     ; EA1F
    LSR $01                     ; EA21
    ROR $00                     ; EA23
    LSR $01                     ; EA25
    ROR $00                     ; EA27
    LSR $01                     ; EA29
    ROR $00                     ; EA2B
    ASL $00                     ; EA2D
    ASL $00                     ; EA2F
    ASL $00                     ; EA31
    LDA $04                     ; EA33
    CLC                         ; EA35
    ADC ScreenOffset            ; EA36
    AND #$1F                    ; EA38
    LSR A                       ; EA3A
    LSR A                       ; EA3B
    CLC                         ; EA3C
    ADC $00                     ; EA3D
    CLC                         ; EA3F
    ADC #$C0                    ; EA40
    STA $00                     ; EA42
    LDA #$03                    ; EA44
    STA $01                     ; EA46
    LDA $05                     ; EA48
    LSR A                       ; EA4A
    LSR A                       ; EA4B
    CLC                         ; EA4C
    ADC StageFirstScreen        ; EA4D
    AND #$07                    ; EA4F
    ASL A                       ; EA51
    ASL A                       ; EA52
    CLC                         ; EA53
    ADC $01                     ; EA54
    CLC                         ; EA56
    ADC #$80                    ; EA57
    STA $01                     ; EA59
    LDY #$00                    ; EA5B
    LDA ($00),Y                 ; EA5D
    STA $0E                     ; EA5F
    LDA $04                     ; EA61
    CLC                         ; EA63
    ADC ScreenOffset            ; EA64
    AND #$40                    ; EA66
    LSR A                       ; EA68
    LSR A                       ; EA69
    LSR A                       ; EA6A
    LSR A                       ; EA6B
    LSR A                       ; EA6C
    STA $0F                     ; EA6D
    LDA $04                     ; EA6F
    CLC                         ; EA71
    ADC ScreenOffset            ; EA72
    AND #$02                    ; EA74
    LSR A                       ; EA76
    CLC                         ; EA77
    ADC $0F                     ; EA78
    TAY                         ; EA7A
    LDA $0E                     ; EA7B
    AND LEB75,Y                 ; EA7D
CopyScreenAttributeShift:
    CPY #$00                    ; EA80
    BEQ LEA8A                   ; EA82
    LSR A                       ; EA84
    LSR A                       ; EA85
    DEY                         ; EA86
    JMP CopyScreenAttributeShift; EA87
LEA8A:
    STA $0F                     ; EA8A
    PLA                         ; EA8C
    TAY                         ; EA8D
    CLC                         ; EA8E
    ADC $02                     ; EA8F
    STA $00                     ; EA91
    LDA $03                     ; EA93
    ADC #$00                    ; EA95
    AND #$03                    ; EA97
    STA $01                     ; EA99
    TXA                         ; EA9B
    PHA                         ; EA9C
    TYA                         ; EA9D
    PHA                         ; EA9E
    LSR $01                     ; EA9F
    ROR $00                     ; EAA1
    LSR $01                     ; EAA3
    ROR $00                     ; EAA5
    LSR $01                     ; EAA7
    ROR $00                     ; EAA9
    LSR $01                     ; EAAB
    ROR $00                     ; EAAD
    LSR $01                     ; EAAF
    ROR $00                     ; EAB1
    LSR $01                     ; EAB3
    ROR $00                     ; EAB5
    LSR $01                     ; EAB7
    ROR $00                     ; EAB9
    ASL $00                     ; EABB
    ASL $00                     ; EABD
    ASL $00                     ; EABF
    LDA $02                     ; EAC1
    CLC                         ; EAC3
    ADC ScreenOffset            ; EAC4
    AND #$1F                    ; EAC6
    LSR A                       ; EAC8
    LSR A                       ; EAC9
    CLC                         ; EACA
    ADC $00                     ; EACB
    STA $00                     ; EACD
    LDA $03                     ; EACF
    AND #$04                    ; EAD1
    ASL A                       ; EAD3
    ASL A                       ; EAD4
    ASL A                       ; EAD5
    ASL A                       ; EAD6
    CLC                         ; EAD7
    ADC $00                     ; EAD8
    TAX                         ; EADA
    LDA $03                     ; EADB
    AND #$FC                    ; EADD
    CLC                         ; EADF
    ADC #$03                    ; EAE0
    CLC                         ; EAE2
    ADC #$20                    ; EAE3
    STA $01                     ; EAE5
    LDA $00                     ; EAE7
    CLC                         ; EAE9
    ADC #$C0                    ; EAEA
    STA $00                     ; EAEC
    LDA $02                     ; EAEE
    CLC                         ; EAF0
    ADC ScreenOffset            ; EAF1
    AND #$40                    ; EAF3
    LSR A                       ; EAF5
    LSR A                       ; EAF6
    LSR A                       ; EAF7
    LSR A                       ; EAF8
    LSR A                       ; EAF9
    STA $0E                     ; EAFA
    LDA $02                     ; EAFC
    CLC                         ; EAFE
    ADC ScreenOffset            ; EAFF
    AND #$02                    ; EB01
    LSR A                       ; EB03
    CLC                         ; EB04
    ADC $0E                     ; EB05
    ASL A                       ; EB07
    ASL A                       ; EB08
    CLC                         ; EB09
    ADC $0F                     ; EB0A
    TAY                         ; EB0C
    LDA AttrTableCopy,X         ; EB0D
    AND LEB89,Y                 ; EB10
    ORA LEB79,Y                 ; EB13
    STA AttrTableCopy,X         ; EB16
    LDA AttrTableCopy,X         ; EB19
    STA $0E                     ; EB1C
    LDX VramQueueWrite          ; EB1E
    LDA $01                     ; EB20
    STA VramQueue,X             ; EB22
    INX                         ; EB25
    LDA $00                     ; EB26
    STA VramQueue,X             ; EB28
    INX                         ; EB2B
    LDA #$40                    ; EB2C
    STA VramQueue,X             ; EB2E
    INX                         ; EB31
    LDA $0E                     ; EB32
    STA VramQueue,X             ; EB34
    INX                         ; EB37
    STX VramQueueWrite          ; EB38
    PLA                         ; EB3A
    TAY                         ; EB3B
    PLA                         ; EB3C
    TAX                         ; EB3D
    INY                         ; EB3E
    INY                         ; EB3F
    CPY $06                     ; EB40
    BEQ LEB47                   ; EB42
    JMP CopyScreenAttribute     ; EB44
LEB47:
    LDA $04                     ; EB47
    CLC                         ; EB49
    ADC #$40                    ; EB4A
    STA $04                     ; EB4C
    LDA $05                     ; EB4E
    ADC #$00                    ; EB50
    STA $05                     ; EB52
    LDA $02                     ; EB54
    CLC                         ; EB56
    ADC #$40                    ; EB57
    STA $02                     ; EB59
    LDA $03                     ; EB5B
    ADC #$00                    ; EB5D
    STA $03                     ; EB5F
    INX                         ; EB61
    INX                         ; EB62
    CPX $07                     ; EB63
    BEQ LEB6A                   ; EB65
    JMP CopyScreenAttributeRow  ; EB67
LEB6A:
    PLA                         ; EB6A
    STA Addr8000Bank            ; EB6B
    JSR MapRom8000              ; EB6D
    PLA                         ; EB70
    TAX                         ; EB71
    PLA                         ; EB72
    TAY                         ; EB73
    RTS                         ; EB74
LEB75:
; data region $2DEB75-$2DEB78 (table): attribute quadrant mask table, 4 entries, read by AND $EB75,Y at $EA7D with Y = quadrant 0-3 (bits $40 and $02 of the position)
    .byte $03,$0C,$30,$C0
LEB79:
; data region $2DEB79-$2DEB88 (table): attribute ORA mask table, 16 entries, read by ORA $EB79,Y at $EB13 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEB89:
; data region $2DEB89-$2DEB98 (table): attribute AND mask table, 16 entries, read by AND $EB89,Y at $EB10 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $2DEB99-$2DEB9E (unused): first bytes of a second stage loader at $EB99 (STA $52, LDA #0, STA $55, then the stage record from the table $C001 into $4A-$57, CHR banks $41/$42 and the palette buffer; RTS at $ECB0); the rest of it is a copy of identified code; its only caller is the unused slideshow routine at $ECB1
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
; data region $2DEC46-$2DEC4D (unused): LDA $25, AND #$F7, ORA $53, STA $25: four instructions inside the unused stage loader $EB99 (see above); the bytes around them are copies of identified code
    .byte $A5,$25,$29,$F7,$05,$53,$85,$25,$A5,$50,$85,$04,$A5,$51,$85,$05
    .byte $A0,$00,$A2,$00,$B1,$04,$9D,$00,$04,$C8,$B1,$04,$9D,$80,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$20,$04,$C8,$B1,$04,$9D
    .byte $A0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$40,$04,$C8
    .byte $B1,$04,$9D,$C0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D
    .byte $60,$04,$C8,$B1,$04,$9D,$E0,$04,$C8,$E8,$E0,$10,$D0,$EF,$AD,$00
    .byte $04,$8D,$08,$04,$8D,$10,$04,$8D,$18,$04
; data region $2DECB0-$2DED26 (unused): RTS of the stage loader $EB99, then a routine at $ECB1 that nothing calls: a stage slideshow over the list at ($5C) (LoadStageNumber, EndFrameWithPalette for the first entry; then each entry with the loader $EB99; $FD keeps the stage, $FE restarts the list, $FF ends), each shown ($5E & $0F) frames or until a button of $5E's high nibble is held (PadHeld $36); no operand, word or immediate pair for $ECB1 in banks 168-16F
    .byte $60,$A9,$00,$85,$5F,$A9,$00,$85,$58,$A9,$00,$85,$59,$A4,$5F,$B1
    .byte $5C,$20,$F8,$E4,$20,$3F,$E5,$E6,$5F,$A5,$5E,$29,$0F,$A8,$98,$48
    .byte $20,$7B,$E5,$68,$A8,$88,$F0,$10,$98,$48,$20,$78,$E5,$68,$A8,$A5
    .byte $36,$29,$F0,$25,$5E,$F0,$E7,$60,$A4,$5F,$B1,$5C,$C9,$FF,$F0,$36
    .byte $C9,$FE,$F0,$2B,$C9,$FD,$F0,$03,$20,$99,$EB,$A5,$5E,$29,$0F,$A8
    .byte $98,$48,$20,$7B,$E5,$68,$A8,$88,$F0,$10,$98,$48,$20,$78,$E5,$68
    .byte $A8,$A5,$36,$29,$F0,$25,$5E,$F0,$E7,$60,$E6,$5F,$4C,$E8,$EC,$A9
    .byte $00,$85,$5F,$4C,$E8,$EC,$60
LoadMapHoldPalette:
; LoadMap for the $8B map layout with NMIFlag bit 4 set (palette upload held, as in LoadStageHoldPalette): map $60 record -> banks $85/$86, map header -> $72-$81, $87-$8A, $94/$95; WriteChrBanks, DrawMapScreen, palette from ($7A), map bank $98; then GetMapScreenInfo -> $84
    .byte $A5,$3E,$09,$10,$85,$3E,$A5,$18,$29,$7F,$8D,$00,$20,$A5,$19,$09
    .byte $1E,$85,$19,$20,$66,$E4,$20,$9B,$E0,$20,$B1,$E0,$A5,$19,$8D,$01
    .byte $20,$A5,$1E,$8D,$06,$41,$A5
; data region $2DED4E-$2DED64 (unused): instructions of LoadMapHoldPalette $ED27 (LDA $60, ASL, TAY, LDA $C1AB,Y/$C1AC,Y and $C2AB,Y/$C2AC,Y: the map record pointer from the template map table): part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
    .byte $60,$0A,$A8,$B9,$AB,$C1,$85,$04,$B9,$AC,$C1,$85,$05,$90,$0A,$B9
    .byte $AB,$C2,$85,$04,$B9,$AC,$C2,$85,$05,$A0,$00,$B1,$04,$85,$85,$C8
    .byte $B1,$04,$85,$86,$C8,$B1,$04,$85,$00,$C8,$B1,$04,$85,$01,$A5,$85
    .byte $85,$30,$20
; data region $2DED81-$2DED81 (unused): low byte of JSR $E15E (MapRom8000) at $ED80 in LoadMapHoldPalette: part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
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
; data region $2DEE58-$2DEE66 (unused): instructions of LoadMapHoldPalette (JSR $E16A WriteChrBanks, $25 = ($25 & $F7) | $89 to $2018, JSR $EF57 DrawMapScreen): part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
    .byte $6A,$E1,$A5,$25,$29,$F7,$05,$89,$85,$25,$8D,$18,$20,$20,$57,$EF
    .byte $A5,$7A,$85,$04,$A5,$7B,$85,$05,$A0,$00,$A2,$00,$B1,$04,$9D,$00
    .byte $04,$C8,$B1,$04,$9D,$80,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1
    .byte $04,$9D,$20,$04,$C8,$B1,$04,$9D,$A0,$04,$C8,$E8,$E0,$10,$D0,$EF
    .byte $A2,$00,$B1,$04,$9D,$40,$04,$C8,$B1,$04,$9D,$C0,$04,$C8,$E8,$E0
    .byte $10,$D0,$EF,$A2,$00,$B1,$04,$9D,$60,$04,$C8,$B1,$04,$9D,$E0,$04
    .byte $C8,$E8,$E0,$10,$D0,$EF,$AD,$00,$04,$8D,$08,$04,$8D,$10,$04,$8D
    .byte $18,$04,$20,$9B,$E0,$20,$B1,$E0,$A5,$1A,$8D,$05,$20,$A5,$1B,$8D
    .byte $05,$20,$A5,$24,$8D,$10,$20,$A5,$18,$8D,$00,$20,$A5,$19,$8D,$01
    .byte $20,$A5,$98,$85,$30,$20
; data region $2DEEEE-$2DEEEE (unused): low byte of JSR $E15E (MapRom8000) at $EEED in LoadMapHoldPalette: part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
    .byte $5E,$E1,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67
    .byte $85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $2DEF09-$2DEF09 (unused): low byte of JSR $F589 (GetMapScreenInfo) at $EF08 in LoadMapHoldPalette: part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
    .byte $89,$F5,$85,$84,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A5,$6A,$85
    .byte $6C,$A9,$1E
LEF1C:
    PHA                         ; EF1C
    LDA CamScreenCol            ; EF1D
    STA MapScreenCol            ; EF1F
    LDA CamMetaCol              ; EF21
    STA MapMetaCol              ; EF23
    LDA CamTileCol              ; EF25
    STA MapTileCol              ; EF27
    JSR BuildMapRow             ; EF29
    JSR WaitVBlankStart         ; EF2C
    JSR UploadMapRow            ; EF2F
    INC MapTileRow              ; EF32
    LDA MapTileRow              ; EF34
    CMP #$1E                    ; EF36
    BNE LEF3C                   ; EF38
    LDA #$00                    ; EF3A
LEF3C:
    STA MapTileRow              ; EF3C
    AND #$01                    ; EF3E
    BNE LEF50                   ; EF40
    INC MapMetaRow              ; EF42
    LDA MapMetaRow              ; EF44
    CMP #$10                    ; EF46
    BCC LEF50                   ; EF48
    LDA #$00                    ; EF4A
    STA MapMetaRow              ; EF4C
    INC MapScreenRow            ; EF4E
LEF50:
    PLA                         ; EF50
    SEC                         ; EF51
    SBC #$01                    ; EF52
    BNE LEF1C                   ; EF54
    RTS                         ; EF56
DrawMapScreen:
    LDA CamScreenCol            ; EF57
    STA MapScreenCol            ; EF59
    LDA CamMetaCol              ; EF5B
    STA MapMetaCol              ; EF5D
    LDA CamTileCol              ; EF5F
    STA MapTileCol              ; EF61
    LDA #$20                    ; EF63
LEF65:
    PHA                         ; EF65
    LDA CamScreenRow            ; EF66
    STA MapScreenRow            ; EF68
    LDA CamMetaRow              ; EF6A
    STA MapMetaRow              ; EF6C
    LDA CamTileRow              ; EF6E
    STA MapTileRow              ; EF70
    JSR BuildMapColumn          ; EF72
    JSR WaitVBlankStart         ; EF75
    JSR UploadMapColumn         ; EF78
    JSR FlushVramQueue          ; EF7B
    INC MapTileCol              ; EF7E
    LDA MapTileCol              ; EF80
    AND #$3F                    ; EF82
    STA MapTileCol              ; EF84
    AND #$01                    ; EF86
    BNE LEF98                   ; EF88
    INC MapMetaCol              ; EF8A
    LDA MapMetaCol              ; EF8C
    CMP #$10                    ; EF8E
    BCC LEF98                   ; EF90
    LDA #$00                    ; EF92
    STA MapMetaCol              ; EF94
    INC MapScreenCol            ; EF96
LEF98:
    PLA                         ; EF98
    SEC                         ; EF99
    SBC #$01                    ; EF9A
    BNE LEF65                   ; EF9C
    RTS                         ; EF9E
BuildMapRow:
    JSR MapRowOffset            ; EF9F
    LDA #$10                    ; EFA2
    STA JumpTablePtr            ; EFA4
LEFA6:
    JSR MapScreenIndex          ; EFA6
    JSR MapMetatileOffset       ; EFA9
    JSR GetMapMetatile          ; EFAC
    LDA MapTileCol              ; EFAF
    AND #$1F                    ; EFB1
    TAX                         ; EFB3
    LDA ($04),Y                 ; EFB4
    STA MapRowStrip,X           ; EFB6
    INY                         ; EFB9
    INX                         ; EFBA
    LDA ($04),Y                 ; EFBB
    STA MapRowStrip,X           ; EFBD
    JSR SetMetatileAttribute    ; EFC0
    INC MapTileCol              ; EFC3
    INC MapTileCol              ; EFC5
    LDA MapTileCol              ; EFC7
    AND #$1F                    ; EFC9
    STA MapTileCol              ; EFCB
    AND #$01                    ; EFCD
    BNE LEFDF                   ; EFCF
    INC MapMetaCol              ; EFD1
    LDA MapMetaCol              ; EFD3
    CMP #$10                    ; EFD5
    BCC LEFDF                   ; EFD7
    LDA #$00                    ; EFD9
    STA MapMetaCol              ; EFDB
    INC MapScreenCol            ; EFDD
LEFDF:
    DEC JumpTablePtr            ; EFDF
    BNE LEFA6                   ; EFE1
    LDA MapScrollRequest        ; EFE3
    ORA #$10                    ; EFE5
    STA MapScrollRequest        ; EFE7
    LDA MapTileRow              ; EFE9
    STA MapRowPpuAddr           ; EFEB
    LDA #$00                    ; EFED
    STA MapRowPpuAddr+1         ; EFEF
    ASL MapRowPpuAddr           ; EFF1
    ROL MapRowPpuAddr+1         ; EFF3
    ASL MapRowPpuAddr           ; EFF5
    ROL MapRowPpuAddr+1         ; EFF7
    ASL MapRowPpuAddr           ; EFF9
    ROL MapRowPpuAddr+1         ; EFFB
    ASL MapRowPpuAddr           ; EFFD
    ROL MapRowPpuAddr+1         ; EFFF
    ASL MapRowPpuAddr           ; F001
    ROL MapRowPpuAddr+1         ; F003
    LDA MapRowPpuAddr+1         ; F005
    CLC                         ; F007
    ADC #$20                    ; F008
    STA MapRowPpuAddr+1         ; F00A
    LDA #$23                    ; F00C
    STA $01                     ; F00E
    LDA MapTileCol              ; F010
    LSR A                       ; F012
    LSR A                       ; F013
    CLC                         ; F014
    ADC #$C0                    ; F015
    STA $00                     ; F017
    LDA MapTileRow              ; F019
    AND #$1C                    ; F01B
    ASL A                       ; F01D
    CLC                         ; F01E
    ADC $00                     ; F01F
    STA $00                     ; F021
    LDA #$08                    ; F023
    STA $0F                     ; F025
    LDA $00                     ; F027
    AND #$3F                    ; F029
    TAY                         ; F02B
    LDX VramQueueWrite          ; F02C
LF02E:
    LDA $01                     ; F02E
    STA VramQueue,X             ; F030
    INX                         ; F033
    LDA $00                     ; F034
    STA VramQueue,X             ; F036
    INX                         ; F039
    LDA #$00                    ; F03A
    STA VramQueue,X             ; F03C
    INX                         ; F03F
    LDA AttrTableCopy,Y         ; F040
    STA VramQueue,X             ; F043
    INX                         ; F046
    LDA $00                     ; F047
    CLC                         ; F049
    ADC #$01                    ; F04A
    STA $00                     ; F04C
    TYA                         ; F04E
    CLC                         ; F04F
    ADC #$01                    ; F050
    TAY                         ; F052
    DEC $0F                     ; F053
    BNE LF02E                   ; F055
    STX VramQueueWrite          ; F057
    RTS                         ; F059
BuildMapColumn:
    JSR MapRowOffset            ; F05A
    LDA #$0F                    ; F05D
    STA JumpTablePtr            ; F05F
LF061:
    JSR MapScreenIndex          ; F061
    JSR MapMetatileOffset       ; F064
    JSR GetMapMetatile          ; F067
    LDA MapTileRow              ; F06A
    AND #$1F                    ; F06C
    TAX                         ; F06E
    LDA ($04),Y                 ; F06F
    STA MapColumnStrip,X        ; F071
    INY                         ; F074
    INY                         ; F075
    INX                         ; F076
    LDA ($04),Y                 ; F077
    STA MapColumnStrip,X        ; F079
    JSR SetMetatileAttribute_2  ; F07C
    INC MapTileRow              ; F07F
    INC MapTileRow              ; F081
    LDA MapTileRow              ; F083
    CMP #$1E                    ; F085
    BNE LF08B                   ; F087
    LDA #$00                    ; F089
LF08B:
    STA MapTileRow              ; F08B
    AND #$01                    ; F08D
    BNE LF09F                   ; F08F
    INC MapMetaRow              ; F091
    LDA MapMetaRow              ; F093
    CMP #$10                    ; F095
    BCC LF09F                   ; F097
    LDA #$00                    ; F099
    STA MapMetaRow              ; F09B
    INC MapScreenRow            ; F09D
LF09F:
    DEC JumpTablePtr            ; F09F
    BNE LF061                   ; F0A1
    LDA MapScrollRequest        ; F0A3
    ORA #$20                    ; F0A5
    STA MapScrollRequest        ; F0A7
    LDA MapTileCol              ; F0A9
    STA MapColPpuAddr           ; F0AB
    LDA #$20                    ; F0AD
    STA MapColPpuAddr+1         ; F0AF
    LDA #$23                    ; F0B1
    STA $01                     ; F0B3
    LDA MapTileCol              ; F0B5
    LSR A                       ; F0B7
    LSR A                       ; F0B8
    CLC                         ; F0B9
    ADC #$C0                    ; F0BA
    STA $00                     ; F0BC
    LDA #$08                    ; F0BE
    STA $0F                     ; F0C0
    LDA MapTileCol              ; F0C2
    LSR A                       ; F0C4
    LSR A                       ; F0C5
    TAY                         ; F0C6
    LDX VramQueueWrite          ; F0C7
LF0C9:
    LDA $01                     ; F0C9
    STA VramQueue,X             ; F0CB
    INX                         ; F0CE
    LDA $00                     ; F0CF
    STA VramQueue,X             ; F0D1
    INX                         ; F0D4
    LDA #$00                    ; F0D5
    STA VramQueue,X             ; F0D7
    INX                         ; F0DA
    LDA AttrTableCopy,Y         ; F0DB
    STA VramQueue,X             ; F0DE
    INX                         ; F0E1
    LDA $00                     ; F0E2
    CLC                         ; F0E4
    ADC #$08                    ; F0E5
    STA $00                     ; F0E7
    TYA                         ; F0E9
    CLC                         ; F0EA
    ADC #$08                    ; F0EB
    TAY                         ; F0ED
    DEC $0F                     ; F0EE
    BNE LF0C9                   ; F0F0
    STX VramQueueWrite          ; F0F2
    RTS                         ; F0F4
MapRowOffset:
    LDA MapScreenRow            ; F0F5
    STA $00                     ; F0F7
    LDA MapWidth                ; F0F9
    ASL A                       ; F0FB
    STA $01                     ; F0FC
    JSR Multiply8x8             ; F0FE
    LDA MapScreenRow            ; F101
    STA $03                     ; F103
    RTS                         ; F105
MapScreenIndex:
    LDA $02                     ; F106
    STA ScreenOffset            ; F108
    LDA MapScreenRow            ; F10A
    CMP $03                     ; F10C
    BEQ MapScreenIndexAddX      ; F10E
    BCC LF120                   ; F110
    LDA ScreenOffset            ; F112
    CLC                         ; F114
    ADC MapWidth                ; F115
    CLC                         ; F117
    ADC MapWidth                ; F118
    STA ScreenOffset            ; F11A
    JSR MapScreenIndexAddX      ; F11C
    RTS                         ; F11F
LF120:
    LDA ScreenOffset            ; F120
    SEC                         ; F122
    SBC MapWidth                ; F123
    SEC                         ; F125
    SBC MapWidth                ; F126
    STA ScreenOffset            ; F128
    JSR MapScreenIndexAddX      ; F12A
    RTS                         ; F12D
MapScreenIndexAddX:
    LDA MapScreenCol            ; F12E
    ASL A                       ; F130
    CLC                         ; F131
    ADC ScreenOffset            ; F132
    STA ScreenOffset            ; F134
    RTS                         ; F136
MapMetatileOffset:
    LDA MapMetaRow              ; F137
    ASL A                       ; F139
    ASL A                       ; F13A
    ASL A                       ; F13B
    ASL A                       ; F13C
    CLC                         ; F13D
    ADC MapMetaCol              ; F13E
    STA CurObjSlot              ; F140
    RTS                         ; F142
GetMapMetatile:
    LDA ScreenOffset            ; F143
    TAY                         ; F145
    LDA (MapScreenTable),Y      ; F146
    STA $04                     ; F148
    INY                         ; F14A
    LDA (MapScreenTable),Y      ; F14B
    STA $05                     ; F14D
    LDY CurObjSlot              ; F14F
    LDA ($04),Y                 ; F151
    STA $04                     ; F153
    STA $00                     ; F155
    LDA #$00                    ; F157
    STA $05                     ; F159
    STA $01                     ; F15B
    ASL $04                     ; F15D
    ROL $05                     ; F15F
    ASL $04                     ; F161
    ROL $05                     ; F163
    LDA $04                     ; F165
    CLC                         ; F167
    ADC $00                     ; F168
    STA $04                     ; F16A
    LDA $05                     ; F16C
    ADC $01                     ; F16E
    STA $05                     ; F170
    LDA $04                     ; F172
    CLC                         ; F174
    ADC MapMetatileTable        ; F175
    STA $04                     ; F177
    LDA $05                     ; F179
    ADC MapMetatileTable+1      ; F17B
    STA $05                     ; F17D
    LDA MapTileRow              ; F17F
    AND #$01                    ; F181
    ASL A                       ; F183
    TAY                         ; F184
    LDA MapTileCol              ; F185
    AND #$01                    ; F187
    BEQ LF18C                   ; F189
    INY                         ; F18B
LF18C:
    RTS                         ; F18C
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScreenOffset            ; F18D
    TAY                         ; F18F
    LDA (MapBlockScreenTable),Y ; F190
    STA $04                     ; F192
    INY                         ; F194
    LDA (MapBlockScreenTable),Y ; F195
    STA $05                     ; F197
    LDY CurObjSlot              ; F199
    LDA ($04),Y                 ; F19B
    STA $04                     ; F19D
    LDA #$00                    ; F19F
    STA $05                     ; F1A1
    ASL $04                     ; F1A3
    ROL $05                     ; F1A5
    ASL $04                     ; F1A7
    ROL $05                     ; F1A9
    LDA $04                     ; F1AB
    CLC                         ; F1AD
    ADC MapBlocks               ; F1AE
    STA $04                     ; F1B0
    LDA $05                     ; F1B2
    ADC MapBlocks+1             ; F1B4
    STA $05                     ; F1B6
    LDA MapTileRow              ; F1B8
    AND #$01                    ; F1BA
    ASL A                       ; F1BC
    TAY                         ; F1BD
    LDA MapTileCol              ; F1BE
    AND #$01                    ; F1C0
    BEQ LF1C5                   ; F1C2
    INY                         ; F1C4
LF1C5:
    LDA ($04),Y                 ; F1C5
    PHA                         ; F1C7
    INY                         ; F1C8
    LDA ($04),Y                 ; F1C9
    PHA                         ; F1CB
    LDA MapTileRow              ; F1CC
    STA $04                     ; F1CE
    LDA #$00                    ; F1D0
    STA $05                     ; F1D2
    ASL $04                     ; F1D4
    ROL $05                     ; F1D6
    ASL $04                     ; F1D8
    ROL $05                     ; F1DA
    ASL $04                     ; F1DC
    ROL $05                     ; F1DE
    ASL $04                     ; F1E0
    ROL $05                     ; F1E2
    ASL $04                     ; F1E4
    ROL $05                     ; F1E6
    LDA $04                     ; F1E8
    CLC                         ; F1EA
    ADC MapTileCol              ; F1EB
    STA $04                     ; F1ED
    LDA $05                     ; F1EF
    CLC                         ; F1F1
    ADC #$7C                    ; F1F2
    STA $05                     ; F1F4
    PLA                         ; F1F6
    LDY #$00                    ; F1F7
    STA ($04),Y                 ; F1F9
    PLA                         ; F1FB
    LDY #$01                    ; F1FC
    STA ($04),Y                 ; F1FE
    RTS                         ; F200
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScreenOffset            ; F201
    TAY                         ; F203
    LDA (MapBlockScreenTable),Y ; F204
    STA $04                     ; F206
    INY                         ; F208
    LDA (MapBlockScreenTable),Y ; F209
    STA $05                     ; F20B
    LDY CurObjSlot              ; F20D
    LDA ($04),Y                 ; F20F
    STA $04                     ; F211
    LDA #$00                    ; F213
    STA $05                     ; F215
    ASL $04                     ; F217
    ROL $05                     ; F219
    ASL $04                     ; F21B
    ROL $05                     ; F21D
    LDA $04                     ; F21F
    CLC                         ; F221
    ADC MapBlocks               ; F222
    STA $04                     ; F224
    LDA $05                     ; F226
    ADC MapBlocks+1             ; F228
    STA $05                     ; F22A
    LDA MapTileRow              ; F22C
    AND #$01                    ; F22E
    ASL A                       ; F230
    TAY                         ; F231
    LDA MapTileCol              ; F232
    AND #$01                    ; F234
    BEQ LF239                   ; F236
    INY                         ; F238
LF239:
    LDA ($04),Y                 ; F239
    PHA                         ; F23B
    INY                         ; F23C
    INY                         ; F23D
    LDA ($04),Y                 ; F23E
    PHA                         ; F240
    LDA MapTileRow              ; F241
    STA $04                     ; F243
    LDA #$00                    ; F245
    STA $05                     ; F247
    ASL $04                     ; F249
    ROL $05                     ; F24B
    ASL $04                     ; F24D
    ROL $05                     ; F24F
    ASL $04                     ; F251
    ROL $05                     ; F253
    ASL $04                     ; F255
    ROL $05                     ; F257
    ASL $04                     ; F259
    ROL $05                     ; F25B
    LDA $04                     ; F25D
    CLC                         ; F25F
    ADC MapTileCol              ; F260
    STA $04                     ; F262
    LDA $05                     ; F264
    CLC                         ; F266
    ADC #$7C                    ; F267
    STA $05                     ; F269
    PLA                         ; F26B
    LDY #$00                    ; F26C
    STA ($04),Y                 ; F26E
    PLA                         ; F270
    LDY #$20                    ; F271
    STA ($04),Y                 ; F273
    RTS                         ; F275
UpdateMapScroll:
; when $8B = $80: map bank $98, UpdateScreenScrollFlags, LimitMapScrollX pair, ApplyMapScroll, the four DrawMapEdge routines (bank $85), MoveMapCamera, then camera $90-$93 += speeds $82/$83
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F276
    CMP #$00                    ; F278
    BEQ LF2DF                   ; F27A
    CMP #$FF                    ; F27C
    BEQ LF2DF                   ; F27E
    CMP #$80                    ; F280
    BNE LF2DF                   ; F282
    LDA MapBlockBank            ; F284
    STA Addr8000Bank            ; F286
    JSR MapRom8000              ; F288
    JSR UpdateScreenScrollFlags ; F28B
    JSR LimitMapScrollX         ; F28E
    JSR LimitMapScrollX_2       ; F291
    JSR ApplyMapScroll          ; F294
    LDA MapBank                 ; F297
    STA Addr8000Bank            ; F299
    JSR MapRom8000              ; F29B
    JSR DrawMapEdgeRight        ; F29E
    JSR DrawMapEdgeLeft         ; F2A1
    JSR DrawMapEdgeBottom       ; F2A4
    JSR DrawMapEdgeTop          ; F2A7
    JSR MoveMapCamera           ; F2AA
    LDA #$00                    ; F2AD
    STA $01                     ; F2AF
    LDA MapSpeedY               ; F2B1
    BPL LF2B9                   ; F2B3
    LDA #$FF                    ; F2B5
    STA $01                     ; F2B7
LF2B9:
    LDA CameraY                 ; F2B9
    CLC                         ; F2BB
    ADC MapSpeedY               ; F2BC
    STA CameraY                 ; F2BE
    LDA CameraY+1               ; F2C0
    ADC $01                     ; F2C2
    STA CameraY+1               ; F2C4
    LDA #$00                    ; F2C6
    STA $01                     ; F2C8
    LDA MapSpeedX               ; F2CA
    BPL LF2D2                   ; F2CC
    LDA #$FF                    ; F2CE
    STA $01                     ; F2D0
LF2D2:
    LDA CameraX                 ; F2D2
    CLC                         ; F2D4
    ADC MapSpeedX               ; F2D5
    STA CameraX                 ; F2D7
    LDA CameraX+1               ; F2D9
    ADC $01                     ; F2DB
    STA CameraX+1               ; F2DD
LF2DF:
    RTS                         ; F2DF
ApplyMapScroll:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F2E0
    AND #$01                    ; F2E2
    BEQ LF300                   ; F2E4
    LDA MapSpeedX               ; F2E6
    CMP #$80                    ; F2E8
    BCS LF300                   ; F2EA
    LDA ScrollX                 ; F2EC
    CLC                         ; F2EE
    ADC MapSpeedX               ; F2EF
    STA ScrollX                 ; F2F1
    LSR A                       ; F2F3
    LSR A                       ; F2F4
    LSR A                       ; F2F5
    CMP CamTileCol              ; F2F6
    BEQ LF300                   ; F2F8
    LDA MapScrollRequest        ; F2FA
    ORA #$01                    ; F2FC
    STA MapScrollRequest        ; F2FE
LF300:
    LDA MapScrollFlags          ; F300
    AND #$02                    ; F302
    BEQ LF320                   ; F304
    LDA MapSpeedX               ; F306
    CMP #$80                    ; F308
    BCC LF320                   ; F30A
    LDA ScrollX                 ; F30C
    CLC                         ; F30E
    ADC MapSpeedX               ; F30F
    STA ScrollX                 ; F311
    LSR A                       ; F313
    LSR A                       ; F314
    LSR A                       ; F315
    CMP CamTileCol              ; F316
    BEQ LF320                   ; F318
    LDA MapScrollRequest        ; F31A
    ORA #$02                    ; F31C
    STA MapScrollRequest        ; F31E
LF320:
    LDA MapScrollFlags          ; F320
    AND #$04                    ; F322
    BEQ LF346                   ; F324
    LDA MapSpeedY               ; F326
    CMP #$80                    ; F328
    BCS LF346                   ; F32A
    LDA ScrollY                 ; F32C
    CLC                         ; F32E
    ADC MapSpeedY               ; F32F
    CMP #$F0                    ; F331
    BCC LF337                   ; F333
    LDA #$00                    ; F335
LF337:
    STA ScrollY                 ; F337
    LSR A                       ; F339
    LSR A                       ; F33A
    LSR A                       ; F33B
    CMP CamTileRow              ; F33C
    BEQ LF346                   ; F33E
    LDA MapScrollRequest        ; F340
    ORA #$04                    ; F342
    STA MapScrollRequest        ; F344
LF346:
    LDA MapScrollFlags          ; F346
    AND #$08                    ; F348
    BEQ LF36B                   ; F34A
    LDA MapSpeedY               ; F34C
    CMP #$80                    ; F34E
    BCC LF36B                   ; F350
    LDA ScrollY                 ; F352
    CLC                         ; F354
    ADC MapSpeedY               ; F355
    BCS LF35C                   ; F357
    SEC                         ; F359
    SBC #$10                    ; F35A
LF35C:
    STA ScrollY                 ; F35C
    LSR A                       ; F35E
    LSR A                       ; F35F
    LSR A                       ; F360
    CMP CamTileRow              ; F361
    BEQ LF36B                   ; F363
    LDA MapScrollRequest        ; F365
    ORA #$08                    ; F367
    STA MapScrollRequest        ; F369
LF36B:
    RTS                         ; F36B
MoveMapCamera:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F36C
    AND #$01                    ; F36E
    BEQ LF39C                   ; F370
    INC CamTileCol              ; F372
    LDA CamTileCol              ; F374
    AND #$1F                    ; F376
    STA CamTileCol              ; F378
    AND #$01                    ; F37A
    BNE LF39C                   ; F37C
    INC CamMetaCol              ; F37E
    LDA CamMetaCol              ; F380
    CMP #$10                    ; F382
    BCC LF39C                   ; F384
    LDA #$00                    ; F386
    STA CamMetaCol              ; F388
    INC CamScreenCol            ; F38A
    LDA MapWrap                 ; F38C
    AND #$40                    ; F38E
    BEQ LF39C                   ; F390
    LDA CamScreenCol            ; F392
    CMP MapWidth                ; F394
    BNE LF39C                   ; F396
    LDA #$00                    ; F398
    STA CamScreenCol            ; F39A
LF39C:
    LDA MapScrollRequest        ; F39C
    AND #$02                    ; F39E
    BEQ LF3CF                   ; F3A0
    DEC CamTileCol              ; F3A2
    LDA CamTileCol              ; F3A4
    AND #$1F                    ; F3A6
    STA CamTileCol              ; F3A8
    AND #$01                    ; F3AA
    BEQ LF3CF                   ; F3AC
    DEC CamMetaCol              ; F3AE
    LDA CamMetaCol              ; F3B0
    CMP #$FF                    ; F3B2
    BCC LF3CF                   ; F3B4
    LDA #$0F                    ; F3B6
    STA CamMetaCol              ; F3B8
    DEC CamScreenCol            ; F3BA
    LDA MapWrap                 ; F3BC
    AND #$40                    ; F3BE
    BEQ LF3CF                   ; F3C0
    LDA CamScreenCol            ; F3C2
    CMP #$FF                    ; F3C4
    BNE LF3CF                   ; F3C6
    LDA MapWidth                ; F3C8
    SEC                         ; F3CA
    SBC #$01                    ; F3CB
    STA CamScreenCol            ; F3CD
LF3CF:
    LDA MapScrollRequest        ; F3CF
    AND #$04                    ; F3D1
    BEQ LF403                   ; F3D3
    INC CamTileRow              ; F3D5
    LDA CamTileRow              ; F3D7
    CMP #$1E                    ; F3D9
    BNE LF3DF                   ; F3DB
    LDA #$00                    ; F3DD
LF3DF:
    STA CamTileRow              ; F3DF
    AND #$01                    ; F3E1
    BNE LF403                   ; F3E3
    INC CamMetaRow              ; F3E5
    LDA CamMetaRow              ; F3E7
    CMP #$10                    ; F3E9
    BCC LF403                   ; F3EB
    LDA #$00                    ; F3ED
    STA CamMetaRow              ; F3EF
    INC CamScreenRow            ; F3F1
    LDA MapWrap                 ; F3F3
    AND #$80                    ; F3F5
    BEQ LF403                   ; F3F7
    LDA CamScreenRow            ; F3F9
    CMP MapHeight               ; F3FB
    BNE LF403                   ; F3FD
    LDA #$00                    ; F3FF
    STA CamScreenRow            ; F401
LF403:
    LDA MapScrollRequest        ; F403
    AND #$08                    ; F405
    BEQ LF43A                   ; F407
    DEC CamTileRow              ; F409
    LDA CamTileRow              ; F40B
    CMP #$FF                    ; F40D
    BNE LF413                   ; F40F
    LDA #$1D                    ; F411
LF413:
    STA CamTileRow              ; F413
    AND #$01                    ; F415
    BEQ LF43A                   ; F417
    DEC CamMetaRow              ; F419
    LDA CamMetaRow              ; F41B
    CMP #$FF                    ; F41D
    BCC LF43A                   ; F41F
    LDA #$0F                    ; F421
    STA CamMetaRow              ; F423
    DEC CamScreenRow            ; F425
    LDA MapWrap                 ; F427
    AND #$80                    ; F429
    BEQ LF43A                   ; F42B
    LDA CamScreenRow            ; F42D
    CMP #$FF                    ; F42F
    BNE LF43A                   ; F431
    LDA MapHeight               ; F433
    SEC                         ; F435
    SBC #$01                    ; F436
    STA CamScreenRow            ; F438
LF43A:
    RTS                         ; F43A
DrawMapEdgeRight:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F43B
    AND #$01                    ; F43D
    BEQ LF479                   ; F43F
    LDA CamScreenRow            ; F441
    STA MapScreenRow            ; F443
    LDA CamScreenCol            ; F445
    STA MapScreenCol            ; F447
    LDA CamMetaRow              ; F449
    STA MapMetaRow              ; F44B
    LDA CamMetaCol              ; F44D
    CLC                         ; F44F
    ADC #$10                    ; F450
    CMP #$10                    ; F452
    BCC LF467                   ; F454
    INC MapScreenCol            ; F456
    PHA                         ; F458
    LDA MapScreenCol            ; F459
    CMP MapWidth                ; F45B
    BNE LF463                   ; F45D
    LDA #$00                    ; F45F
    STA MapScreenCol            ; F461
LF463:
    PLA                         ; F463
    SEC                         ; F464
    SBC #$10                    ; F465
LF467:
    STA MapMetaCol              ; F467
    LDA CamTileRow              ; F469
    STA MapTileRow              ; F46B
    LDA CamTileCol              ; F46D
    CLC                         ; F46F
    ADC #$20                    ; F470
    AND #$1F                    ; F472
    STA MapTileCol              ; F474
    JSR BuildMapColumn          ; F476
LF479:
    RTS                         ; F479
DrawMapEdgeLeft:
; request bit 1 of $8B: camera position $62-$6B to the map position $64-$6D, then BuildMapColumn
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F47A
    AND #$02                    ; F47C
    BEQ LF49B                   ; F47E
    .byte $A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69
    .byte $A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $2DF499-$2DF49A (unused): operand of JSR $F05A (BuildMapColumn) at $F497 in DrawMapEdgeLeft: part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
    .byte $5A,$F0
LF49B:
    RTS                         ; F49B
DrawMapEdgeBottom:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F49C
    AND #$04                    ; F49E
    BEQ LF4DF                   ; F4A0
    LDA CamScreenRow            ; F4A2
    STA MapScreenRow            ; F4A4
    LDA CamScreenCol            ; F4A6
    STA MapScreenCol            ; F4A8
    LDA CamMetaRow              ; F4AA
    CLC                         ; F4AC
    ADC #$0F                    ; F4AD
    CMP #$10                    ; F4AF
    BCC LF4C4                   ; F4B1
    INC MapScreenRow            ; F4B3
    PHA                         ; F4B5
    LDA MapScreenRow            ; F4B6
    CMP MapHeight               ; F4B8
    BNE LF4C0                   ; F4BA
    LDA #$00                    ; F4BC
    STA MapScreenRow            ; F4BE
LF4C0:
    PLA                         ; F4C0
    SEC                         ; F4C1
    SBC #$10                    ; F4C2
LF4C4:
    STA MapMetaRow              ; F4C4
    LDA CamMetaCol              ; F4C6
    STA MapMetaCol              ; F4C8
    LDA CamTileRow              ; F4CA
    CLC                         ; F4CC
    ADC #$1E                    ; F4CD
    CMP #$1E                    ; F4CF
    BCC LF4D6                   ; F4D1
    SEC                         ; F4D3
    SBC #$1E                    ; F4D4
LF4D6:
    STA MapTileRow              ; F4D6
    LDA CamTileCol              ; F4D8
    STA MapTileCol              ; F4DA
    JSR BuildMapRow             ; F4DC
LF4DF:
    RTS                         ; F4DF
DrawMapEdgeTop:
; request bit 3 of $8B: camera position to the map position, then BuildMapRow
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F4E0
    AND #$08                    ; F4E2
    BEQ LF501                   ; F4E4
    .byte $A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69
    .byte $A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $2DF4FF-$2DF500 (unused): operand of JSR $EF9F (BuildMapRow) at $F4FD in DrawMapEdgeTop: part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
    .byte $9F,$EF
LF501:
    RTS                         ; F501
LimitMapScrollX:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapWrap                 ; F502
    AND #$40                    ; F504
    BNE LF545                   ; F506
    LDA MapSpeedX               ; F508
    CMP #$80                    ; F50A
    BCS LF527                   ; F50C
    LDA #$10                    ; F50E
    STA $0F                     ; F510
    JSR CheckMapRightEdge       ; F512
    BCC LF527                   ; F515
    LDA ScrollX                 ; F517
    AND #$0F                    ; F519
    BEQ LF523                   ; F51B
    LDA MapScrollFlags          ; F51D
    AND #$01                    ; F51F
    BNE LF527                   ; F521
LF523:
    LDA #$00                    ; F523
    STA MapSpeedX               ; F525
LF527:
    LDA MapSpeedX               ; F527
    CMP #$80                    ; F529
    BCC LF545                   ; F52B
    LDA CamScreenCol            ; F52D
    BNE LF545                   ; F52F
    LDA CamMetaCol              ; F531
    BNE LF545                   ; F533
    LDA ScrollX                 ; F535
    AND #$0F                    ; F537
    BEQ LF541                   ; F539
    LDA MapScrollFlags          ; F53B
    AND #$02                    ; F53D
    BNE LF545                   ; F53F
LF541:
    LDA #$00                    ; F541
    STA MapSpeedX               ; F543
LF545:
    LDA MapWrap                 ; F545
    AND #$80                    ; F547
    BNE LF588                   ; F549
    LDA MapSpeedY               ; F54B
    CMP #$80                    ; F54D
    BCS LF56A                   ; F54F
    LDA #$0F                    ; F551
    STA $0F                     ; F553
    JSR CheckMapBottomEdge      ; F555
    BCC LF56A                   ; F558
    LDA ScrollY                 ; F55A
    AND #$0F                    ; F55C
    BEQ LF566                   ; F55E
    LDA MapScrollFlags          ; F560
    AND #$04                    ; F562
    BNE LF56A                   ; F564
LF566:
    LDA #$00                    ; F566
    STA MapSpeedY               ; F568
LF56A:
    LDA MapSpeedY               ; F56A
    CMP #$80                    ; F56C
    BCC LF588                   ; F56E
    LDA CamScreenRow            ; F570
    BNE LF588                   ; F572
    LDA CamMetaRow              ; F574
    BNE LF588                   ; F576
    LDA ScrollY                 ; F578
    AND #$0F                    ; F57A
    BEQ LF584                   ; F57C
    LDA MapScrollFlags          ; F57E
    AND #$08                    ; F580
    BNE LF588                   ; F582
LF584:
    LDA #$00                    ; F584
    STA MapSpeedY               ; F586
LF588:
    RTS                         ; F588
GetMapScreenInfo:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScreenRow            ; F589
    STA $00                     ; F58B
    LDA MapWidth                ; F58D
    STA $01                     ; F58F
    JSR Multiply8x8             ; F591
    LDA $02                     ; F594
    CLC                         ; F596
    ADC MapScreenCol            ; F597
    TAY                         ; F599
    LDA (MapScreenInfoTable),Y  ; F59A
    RTS                         ; F59C
LimitMapScrollX_2:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapWrap                 ; F59D
    AND #$40                    ; F59F
    BNE LF612                   ; F5A1
    LDA MapSpeedX               ; F5A3
    CMP #$80                    ; F5A5
    BCS LF5DC                   ; F5A7
    LDA MapTileCol              ; F5A9
    AND #$01                    ; F5AB
    BEQ LF5DC                   ; F5AD
    LDA ScrollX                 ; F5AF
    CLC                         ; F5B1
    ADC MapSpeedX               ; F5B2
    LSR A                       ; F5B4
    LSR A                       ; F5B5
    LSR A                       ; F5B6
    CMP MapTileCol              ; F5B7
    BEQ LF5DC                   ; F5B9
    LDA #$11                    ; F5BB
    STA $0F                     ; F5BD
    JSR CheckMapRightEdge       ; F5BF
    BCS LF5D3                   ; F5C2
    LDA MapMetaCol              ; F5C4
    CMP #$0F                    ; F5C6
    BCC LF5DC                   ; F5C8
    INC MapScreenCol            ; F5CA
    JSR GetMapScreenInfo        ; F5CC
    AND #$01                    ; F5CF
    BNE LF5DC                   ; F5D1
LF5D3:
    LDA #$08                    ; F5D3
    SEC                         ; F5D5
    SBC ScrollX                 ; F5D6
    AND #$07                    ; F5D8
    STA MapSpeedX               ; F5DA
LF5DC:
    LDA MapSpeedX               ; F5DC
    CMP #$80                    ; F5DE
    BCC LF612                   ; F5E0
    LDA MapTileCol              ; F5E2
    AND #$01                    ; F5E4
    BNE LF612                   ; F5E6
    LDA ScrollX                 ; F5E8
    CLC                         ; F5EA
    ADC MapSpeedX               ; F5EB
    LSR A                       ; F5ED
    LSR A                       ; F5EE
    LSR A                       ; F5EF
    CMP MapTileCol              ; F5F0
    BEQ LF612                   ; F5F2
    LDA MapScreenCol            ; F5F4
    ORA MapMetaCol              ; F5F6
    BEQ LF607                   ; F5F8
    LDA MapMetaCol              ; F5FA
    BNE LF612                   ; F5FC
    DEC MapScreenCol            ; F5FE
    JSR GetMapScreenInfo        ; F600
    AND #$02                    ; F603
    BNE LF612                   ; F605
LF607:
    LDA ScrollX                 ; F607
    AND #$07                    ; F609
    EOR #$FF                    ; F60B
    CLC                         ; F60D
    ADC #$01                    ; F60E
    STA MapSpeedX               ; F610
LF612:
    LDA MapWrap                 ; F612
    AND #$80                    ; F614
    BNE LF687                   ; F616
    LDA MapSpeedY               ; F618
    CMP #$80                    ; F61A
    BCS LF651                   ; F61C
    LDA MapTileRow              ; F61E
    AND #$01                    ; F620
    BEQ LF651                   ; F622
    LDA ScrollY                 ; F624
    CLC                         ; F626
    ADC MapSpeedY               ; F627
    LSR A                       ; F629
    LSR A                       ; F62A
    LSR A                       ; F62B
    CMP MapTileRow              ; F62C
    BEQ LF651                   ; F62E
    LDA #$10                    ; F630
    STA $0F                     ; F632
    JSR CheckMapBottomEdge      ; F634
    BCS LF648                   ; F637
    LDA MapMetaRow              ; F639
    CMP #$0E                    ; F63B
    BCC LF651                   ; F63D
    INC MapScreenRow            ; F63F
    JSR GetMapScreenInfo        ; F641
    AND #$04                    ; F644
    BNE LF651                   ; F646
LF648:
    LDA #$08                    ; F648
    SEC                         ; F64A
    SBC ScrollY                 ; F64B
    AND #$07                    ; F64D
    STA MapSpeedY               ; F64F
LF651:
    LDA MapSpeedY               ; F651
    CMP #$80                    ; F653
    BCC LF687                   ; F655
    LDA MapTileRow              ; F657
    AND #$01                    ; F659
    BNE LF687                   ; F65B
    LDA ScrollY                 ; F65D
    CLC                         ; F65F
    ADC MapSpeedY               ; F660
    LSR A                       ; F662
    LSR A                       ; F663
    LSR A                       ; F664
    CMP MapTileRow              ; F665
    BEQ LF687                   ; F667
    LDA MapScreenRow            ; F669
    ORA MapMetaRow              ; F66B
    BEQ LF67C                   ; F66D
    LDA MapMetaRow              ; F66F
    BNE LF687                   ; F671
    DEC MapScreenRow            ; F673
    JSR GetMapScreenInfo        ; F675
    AND #$08                    ; F678
    BNE LF687                   ; F67A
LF67C:
    LDA ScrollY                 ; F67C
    AND #$07                    ; F67E
    EOR #$FF                    ; F680
    CLC                         ; F682
    ADC #$01                    ; F683
    STA MapSpeedY               ; F685
LF687:
    RTS                         ; F687
UpdateScreenScrollFlags:
; camera $62-$6B -> map position $64-$6D; unless $84 bit 7: on a screen row/column boundary (scroll & 7 = 0) the scroll bits of GetMapScreenInfo into $84 (bits 2-3 / 0-1)
    .byte $A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69
    .byte $A5,$6A,$85,$6C,$A5,$6B,$85,$6D
; data region $2DF6A0-$2DF6E4 (unused): rest of UpdateScreenScrollFlags $F688 (the $84 scroll bits from GetMapScreenInfo on screen row/column boundaries; RTS at $F6E4): part of the kernel map code (LoadMapHoldPalette/UpdateMapScroll and the routines they call), whose only callers are library code that never runs ($E50B, $E532); the bytes around this run in the same routine are copies of identified code
    .byte $A5,$84,$29,$80,$D0,$3E,$A5,$68,$D0,$1B,$A5,$6C,$29,$01,$D0,$15
    .byte $A5,$1B,$29,$07,$D0,$0F,$A5,$84,$29,$03,$85,$84,$20,$89,$F5,$29
    .byte $0C,$05,$84,$85,$84,$A5,$69,$D0,$1B,$A5,$6D,$29,$01,$D0,$15,$A5
    .byte $1A,$29,$07,$D0,$0F,$A5,$84,$29,$0C,$85,$84,$20,$89,$F5,$29,$03
    .byte $05,$84,$85,$84,$60
CheckMapRightEdge:
; $00/$01 = screen column $63 * 16 + metatile $67 + $0F, minus the map width limit $94/$95; result in carry (LimitMapScrollX passes $0F = $10)
; data region $2DF6E5-$2DF6E6 (code): LDA $63, the first instruction of CheckMapRightEdge $F6E5: a JSR target in LimitMapScrollX $F502 and LimitMapScrollX_2 $F59D (library code, tools/libcode.py); the rest of the routine is a copy of identified code; like all the map code, never called in this game
    LDA CamScreenCol            ; F6E5
    STA $00                     ; F6E7
    LDA #$00                    ; F6E9
    STA $01                     ; F6EB
    ASL $00                     ; F6ED
    ROL $01                     ; F6EF
    ASL $00                     ; F6F1
    ROL $01                     ; F6F3
    ASL $00                     ; F6F5
    ROL $01                     ; F6F7
    ASL $00                     ; F6F9
    ROL $01                     ; F6FB
    LDA $00                     ; F6FD
    CLC                         ; F6FF
    ADC CamMetaCol              ; F700
    STA $00                     ; F702
    LDA $01                     ; F704
    ADC #$00                    ; F706
    STA $01                     ; F708
    LDA $00                     ; F70A
    CLC                         ; F70C
    ADC $0F                     ; F70D
    STA $00                     ; F70F
    LDA $01                     ; F711
    ADC #$00                    ; F713
    STA $01                     ; F715
    LDA $00                     ; F717
    SEC                         ; F719
    SBC $94                     ; F71A
    LDA $01                     ; F71C
    SBC $95                     ; F71E
    RTS                         ; F720
CheckMapBottomEdge:
; $00/$01 = screen row $62 * 16 + metatile $66 + $0F, minus the map height limit $74/$75; result in carry
; data region $2DF721-$2DF722 (code): LDA $62, the first instruction of CheckMapBottomEdge $F721: a JSR target in LimitMapScrollX $F502 and LimitMapScrollX_2 $F59D (library code, tools/libcode.py); the rest of the routine is a copy of identified code; like all the map code, never called in this game
    LDA CamScreenRow            ; F721
    STA $00                     ; F723
    LDA #$00                    ; F725
    STA $01                     ; F727
    ASL $00                     ; F729
    ROL $01                     ; F72B
    ASL $00                     ; F72D
    ROL $01                     ; F72F
    ASL $00                     ; F731
    ROL $01                     ; F733
    ASL $00                     ; F735
    ROL $01                     ; F737
    LDA $00                     ; F739
    CLC                         ; F73B
    ADC CamMetaRow              ; F73C
    STA $00                     ; F73E
    LDA $01                     ; F740
    ADC #$00                    ; F742
    STA $01                     ; F744
    LDA $00                     ; F746
    CLC                         ; F748
    ADC $0F                     ; F749
    STA $00                     ; F74B
    LDA $01                     ; F74D
    ADC #$00                    ; F74F
    STA $01                     ; F751
    LDA $00                     ; F753
    SEC                         ; F755
    SBC $74                     ; F756
    LDA $01                     ; F758
    SBC $75                     ; F75A
    RTS                         ; F75C
SetMetatileAttribute:
    LDA MapTileRow              ; F75D
    AND #$1C                    ; F75F
    ASL A                       ; F761
    ASL A                       ; F762
    ASL A                       ; F763
    ORA MapTileCol              ; F764
    LSR A                       ; F766
    LSR A                       ; F767
    TAX                         ; F768
    LDA MapTileCol              ; F769
    AND #$02                    ; F76B
    LSR A                       ; F76D
    LSR A                       ; F76E
    PHP                         ; F76F
    LDA MapTileRow              ; F770
    AND #$02                    ; F772
    LSR A                       ; F774
    PLP                         ; F775
    ROL A                       ; F776
    ASL A                       ; F777
    ASL A                       ; F778
    LDY #$04                    ; F779
    CLC                         ; F77B
    ADC ($04),Y                 ; F77C
    TAY                         ; F77E
    LDA AttrTableCopy,X         ; F77F
    AND LF7CB,Y                 ; F782
    ORA LF7BB,Y                 ; F785
    STA AttrTableCopy,X         ; F788
    RTS                         ; F78B
SetMetatileAttribute_2:
    LDA MapTileRow              ; F78C
    AND #$1C                    ; F78E
    ASL A                       ; F790
    ASL A                       ; F791
    ASL A                       ; F792
    ORA MapTileCol              ; F793
    LSR A                       ; F795
    LSR A                       ; F796
    TAX                         ; F797
    LDA MapTileCol              ; F798
    AND #$02                    ; F79A
    LSR A                       ; F79C
    LSR A                       ; F79D
    PHP                         ; F79E
    LDA MapTileRow              ; F79F
    AND #$02                    ; F7A1
    LSR A                       ; F7A3
    PLP                         ; F7A4
    ROL A                       ; F7A5
    ASL A                       ; F7A6
    ASL A                       ; F7A7
    LDY #$04                    ; F7A8
    CLC                         ; F7AA
    ADC ($04),Y                 ; F7AB
    TAY                         ; F7AD
    LDA AttrTableCopy,X         ; F7AE
    AND LF7CB,Y                 ; F7B1
    ORA LF7BB,Y                 ; F7B4
    STA AttrTableCopy,X         ; F7B7
    RTS                         ; F7BA
LF7BB:
; data region $2DF7BB-$2DF7CA (table): attribute ORA mask table, 16 entries, read by ORA $F7BB,Y at $F785 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF7CB:
; data region $2DF7CB-$2DF7DA (table): attribute AND mask table, 16 entries, read by AND $F7CB,Y at $F782 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $2DF7DB-$2DF7FD (unused): start of a map lookup routine at $F7DB that nothing calls (map bank $98 in, screen ($13 * width $73 + $15) from the table ($7C), metatile byte at ($12,$14), record from ($80), quadrant by bits 3 of $12/$14; restores $30; RTS at $F84A); the rest of it is a copy of identified code; no operand, word or immediate pair for $F7DB in banks 168-16F
    .byte $A5,$30,$48,$A5,$98,$85,$30,$20,$5E,$E1,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$7C,$85,$04
    .byte $C8,$B1,$7C,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65
; data region $2DF824-$2DF82A (unused): ADC $80, STA $04, LDA $05, ADC $81 inside the unused map lookup routine $F7DB
    .byte $80,$85,$04,$A5,$05,$65,$81,$85,$05,$A5,$12,$29,$08,$4A,$4A,$85
    .byte $0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68
    .byte $85,$30,$20
; data region $2DF847-$2DF86D (unused): end of the map lookup $F7DB (JSR $E15E, TYA, RTS) and the start of a second one at $F84B that nothing calls (bank $85, screen table ($76), metatile record from ($78)); no operand, word or immediate pair for $F84B in banks 168-16F
    .byte $5E,$E1,$98,$60,$A5,$30,$48,$A5,$85,$85,$30,$20,$5E,$E1,$A5,$13
    .byte $85,$00,$A5,$73,$85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8
    .byte $B1,$76,$85,$04,$C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5
    .byte $14,$4A,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20
; data region $2DF887-$2DF8AD (unused): end of the map lookup $F84B and the start of a third at $F88B that nothing calls (bank $85, screen table ($76), metatile * 5 + quadrant into ($78); RTS at $F909); no operand, word or immediate pair for $F88B in banks 168-16F
    .byte $5E,$E1,$98,$60,$A5,$30,$48,$A5,$85,$85,$30,$20,$5E,$E1,$A5,$13
    .byte $85,$00,$A5,$73,$85,$01,$20,$7E,$E4,$A5,$02,$18,$65,$15,$0A,$A8
    .byte $B1,$76,$85,$04,$C8,$B1,$76,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5
    .byte $14,$4A,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$85,$0F,$A9
    .byte $00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$0F
    .byte $85,$04,$A5,$05,$69,$00,$85,$05,$A5,$04,$18,$65,$78,$85,$04,$A5
    .byte $05,$65,$79,$85,$05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29
    .byte $08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04
; data region $2DF901-$2DF96C (unused): end of the map lookup $F88B (TAY, PLA, STA $30, JSR $E15E, TYA, RTS) and a routine at $F90A that nothing calls: point $12/$14 plus the scroll $1B/$1A minus the camera $90/$92, divided by 8, to a nametable address $2000 + a*32 + b, put in the VRAM queue $0300 (write pointer $2D) as the address, $40 and the byte in $0F; RTS at $F96C; no operand, word or immediate pair for $F90A in banks 168-16F
    .byte $A8,$68,$85,$30,$20,$5E,$E1,$98,$60,$A9,$00,$85,$0F,$A5,$12,$18
    .byte $65,$1B,$38,$E5,$90,$4A,$4A,$4A,$85,$12,$A5,$14,$18,$65,$1A,$38
    .byte $E5,$92,$4A,$4A,$4A,$85,$14,$A9,$00,$85,$13,$06,$12,$26,$13,$06
    .byte $12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$A5
    .byte $12,$18,$65,$14,$85,$12,$A5,$13,$18,$69,$20,$85,$13,$A6,$2D,$A5
    .byte $13,$9D,$00,$03,$E8,$A5,$12,$9D,$00,$03,$E8,$A9,$00,$09,$40,$9D
    .byte $00,$03,$E8,$A5,$0F,$9D,$00,$03,$E8,$86,$2D,$60
DrawObjects:
    LDA NMIFlag                 ; F96D
    ORA #$20                    ; F96F
    STA NMIFlag                 ; F971
    LDX #$00                    ; F973
    STX CurObjSlot              ; F975
LF977:
    LDX CurObjSlot              ; F977
    LDA $60B8,X                 ; F979
    AND #$C0                    ; F97C
    BEQ LF9CD                   ; F97E
    LDA $6058,X                 ; F980
    CMP #$FF                    ; F983
    BEQ LF9CD                   ; F985
    LDA $60C8,X                 ; F987
    AND #$80                    ; F98A
    BNE LF9AE                   ; F98C
    LDA $6020,X                 ; F98E
    SEC                         ; F991
    SBC CameraY                 ; F992
    STA $6048,X                 ; F994
    LDA $6028,X                 ; F997
    SBC CameraY+1               ; F99A
    BNE LF9CD                   ; F99C
    LDA $6038,X                 ; F99E
    SEC                         ; F9A1
    SBC CameraX                 ; F9A2
    STA $6050,X                 ; F9A4
    LDA $6040,X                 ; F9A7
    SBC CameraX+1               ; F9AA
    BNE LF9CD                   ; F9AC
LF9AE:
    LDA $6048,X                 ; F9AE
    STA SprDrawY                ; F9B1
    LDA $6050,X                 ; F9B3
    STA SprDrawX                ; F9B6
    LDA $6060,X                 ; F9B8
    STA SprDrawFlip             ; F9BB
    LDA $6160,X                 ; F9BD
    STA SprChrSetup             ; F9C0
    LDA $6158,X                 ; F9C2
    STA Addr8000Bank            ; F9C5
    JSR MapRom8000              ; F9C7
    JSR DrawObject              ; F9CA
LF9CD:
    LDX CurObjSlot              ; F9CD
    INX                         ; F9CF
    STX CurObjSlot              ; F9D0
    CPX #$08                    ; F9D2
    BNE LF977                   ; F9D4
    LDA NMIFlag                 ; F9D6
    AND #$DF                    ; F9D8
    STA NMIFlag                 ; F9DA
    RTS                         ; F9DC
DrawObject:
    LDA $6058,X                 ; F9DD
    ASL A                       ; F9E0
    TAY                         ; F9E1
    LDA $8001,Y                 ; F9E2
    STA $04                     ; F9E5
    LDA $8002,Y                 ; F9E7
    STA $05                     ; F9EA
    BCC LF9F8                   ; F9EC
    LDA $8101,Y                 ; F9EE
    STA $04                     ; F9F1
    LDA $8102,Y                 ; F9F3
    STA $05                     ; F9F6
LF9F8:
    LDA $60E8,X                 ; F9F8
    AND #$80                    ; F9FB
    BEQ LFA10                   ; F9FD
    JSR SetObjectChrBanks       ; F9FF
    JSR SetObjectPalettes       ; FA02
    JSR SetObjectHitbox         ; FA05
    LDA $60E8,X                 ; FA08
    AND #$7F                    ; FA0B
    STA $60E8,X                 ; FA0D
LFA10:
    JSR DrawSpriteRecord        ; FA10
    RTS                         ; FA13
SetObjectHitbox:
    LDY #$0A                    ; FA14
    LDA ($04),Y                 ; FA16
    STA $6130,X                 ; FA18
    INY                         ; FA1B
    LDA ($04),Y                 ; FA1C
    STA $6138,X                 ; FA1E
    INY                         ; FA21
    LDA ($04),Y                 ; FA22
    STA $6140,X                 ; FA24
    INY                         ; FA27
    LDA ($04),Y                 ; FA28
    STA $6148,X                 ; FA2A
    INY                         ; FA2D
    LDA ($04),Y                 ; FA2E
    STA $61D0,X                 ; FA30
    INY                         ; FA33
    LDA ($04),Y                 ; FA34
    STA $61D8,X                 ; FA36
    INY                         ; FA39
    LDA ($04),Y                 ; FA3A
    STA $61E0,X                 ; FA3C
    INY                         ; FA3F
    LDA ($04),Y                 ; FA40
    STA $61E8,X                 ; FA42
    RTS                         ; FA45
SetObjectChrBanks:
    LDY #$00                    ; FA46
    LDA ($04),Y                 ; FA48
    STA $00                     ; FA4A
    INY                         ; FA4C
    LDA ($04),Y                 ; FA4D
    STA $01                     ; FA4F
SetSpriteChrBanks:
    LSR $01                     ; FA51
    ROR $00                     ; FA53
    LSR $01                     ; FA55
    ROR $00                     ; FA57
    LSR $01                     ; FA59
    ROR $00                     ; FA5B
    LSR $01                     ; FA5D
    ROR $00                     ; FA5F
    LSR $01                     ; FA61
    ROR $00                     ; FA63
    LSR $01                     ; FA65
    ROR $00                     ; FA67
    LDA Reg2010_Shadow          ; FA69
    AND #$08                    ; FA6B
    BEQ LFA7A                   ; FA6D
    LDA LaunchChrBase           ; FA6F
    ASL A                       ; FA71
    CLC                         ; FA72
    ADC #$02                    ; FA73
    CLC                         ; FA75
    ADC $00                     ; FA76
    STA $00                     ; FA78
LFA7A:
    LDA Reg2010_Shadow          ; FA7A
    AND #$08                    ; FA7C
    BNE LFA8E                   ; FA7E
    LDA LaunchChrBase           ; FA80
    ASL A                       ; FA82
    CLC                         ; FA83
    ADC #$02                    ; FA84
    ASL A                       ; FA86
    ASL A                       ; FA87
    ASL A                       ; FA88
    CLC                         ; FA89
    ADC $00                     ; FA8A
    STA $00                     ; FA8C
LFA8E:
    LDA SprChrSetup             ; FA8E
    AND #$07                    ; FA90
    STA $01                     ; FA92
    LDA SprChrSetup             ; FA94
    AND #$F0                    ; FA96
    LSR A                       ; FA98
    LSR A                       ; FA99
    LSR A                       ; FA9A
    LSR A                       ; FA9B
    LSR A                       ; FA9C
    LSR A                       ; FA9D
    TAY                         ; FA9E
LFA9F:
    LDA $00                     ; FA9F
    STA a:ChrBank1000,Y         ; FAA1
    INY                         ; FAA4
    TYA                         ; FAA5
    AND #$03                    ; FAA6
    TAY                         ; FAA8
    INC $00                     ; FAA9
    DEC $01                     ; FAAB
    BNE LFA9F                   ; FAAD
    RTS                         ; FAAF
SetObjectPalettes:
    LDX #$00                    ; FAB0
    LDY #$02                    ; FAB2
    STY $03                     ; FAB4
SetObjectPalettesNext:
    LDY $03                     ; FAB6
    LDA ($04),Y                 ; FAB8
    STA $00                     ; FABA
    INY                         ; FABC
    LDA ($04),Y                 ; FABD
    STA $01                     ; FABF
    INY                         ; FAC1
    STY $03                     ; FAC2
    LDA $00                     ; FAC4
    ORA $01                     ; FAC6
    BNE LFACD                   ; FAC8
    JMP LFB5C                   ; FACA
LFACD:
    LDA $03                     ; FACD
    SEC                         ; FACF
    SBC #$04                    ; FAD0
    ASL A                       ; FAD2
    CLC                         ; FAD3
    ADC #$10                    ; FAD4
    TAX                         ; FAD6
    LDY #$00                    ; FAD7
    INY                         ; FAD9
    INX                         ; FADA
    LDA ($00),Y                 ; FADB
    INY                         ; FADD
    STA PaletteBuffer,X         ; FADE
    INX                         ; FAE1
    LDA ($00),Y                 ; FAE2
    INY                         ; FAE4
    STA PaletteBuffer,X         ; FAE5
    INX                         ; FAE8
    LDA ($00),Y                 ; FAE9
    INY                         ; FAEB
    STA PaletteBuffer,X         ; FAEC
    INX                         ; FAEF
    TXA                         ; FAF0
    SEC                         ; FAF1
    SBC #$04                    ; FAF2
    CLC                         ; FAF4
    ADC #$20                    ; FAF5
    TAX                         ; FAF7
    LDA ($00),Y                 ; FAF8
    INY                         ; FAFA
    STA PaletteBuffer,X         ; FAFB
    INX                         ; FAFE
    LDA ($00),Y                 ; FAFF
    INY                         ; FB01
    STA PaletteBuffer,X         ; FB02
    INX                         ; FB05
    LDA ($00),Y                 ; FB06
    INY                         ; FB08
    STA PaletteBuffer,X         ; FB09
    INX                         ; FB0C
    LDA ($00),Y                 ; FB0D
    INY                         ; FB0F
    STA PaletteBuffer,X         ; FB10
    INX                         ; FB13
    TXA                         ; FB14
    SEC                         ; FB15
    SBC #$04                    ; FB16
    CLC                         ; FB18
    ADC #$20                    ; FB19
    TAX                         ; FB1B
    LDA ($00),Y                 ; FB1C
    INY                         ; FB1E
    STA PaletteBuffer,X         ; FB1F
    INX                         ; FB22
    LDA ($00),Y                 ; FB23
    INY                         ; FB25
    STA PaletteBuffer,X         ; FB26
    INX                         ; FB29
    LDA ($00),Y                 ; FB2A
    INY                         ; FB2C
    STA PaletteBuffer,X         ; FB2D
    INX                         ; FB30
    LDA ($00),Y                 ; FB31
    INY                         ; FB33
    STA PaletteBuffer,X         ; FB34
    INX                         ; FB37
    TXA                         ; FB38
    SEC                         ; FB39
    SBC #$04                    ; FB3A
    CLC                         ; FB3C
    ADC #$20                    ; FB3D
    TAX                         ; FB3F
    LDA ($00),Y                 ; FB40
    INY                         ; FB42
    STA PaletteBuffer,X         ; FB43
    INX                         ; FB46
    LDA ($00),Y                 ; FB47
    INY                         ; FB49
    STA PaletteBuffer,X         ; FB4A
    INX                         ; FB4D
    LDA ($00),Y                 ; FB4E
    INY                         ; FB50
    STA PaletteBuffer,X         ; FB51
    INX                         ; FB54
    LDA ($00),Y                 ; FB55
    INY                         ; FB57
    STA PaletteBuffer,X         ; FB58
    INX                         ; FB5B
LFB5C:
    LDY $03                     ; FB5C
    CPY #$0A                    ; FB5E
    BEQ LFB65                   ; FB60
    JMP SetObjectPalettesNext   ; FB62
LFB65:
    LDX CurObjSlot              ; FB65
    RTS                         ; FB67
DrawSpriteRecord:
    LDY #$13                    ; FB68
    LDA ($04),Y                 ; FB6A
    STA $06                     ; FB6C
    INY                         ; FB6E
LFB6F:
    LDX OAMRotate               ; FB6F
    LDA ($04),Y                 ; FB71
    CLC                         ; FB73
    ADC SprDrawY                ; FB74
    STA OAMBuffer,X             ; FB76
    INY                         ; FB79
    LDA ($04),Y                 ; FB7A
    CLC                         ; FB7C
    ADC SprDrawX                ; FB7D
    STA OAMSprites+3,X          ; FB7F
    INY                         ; FB82
    LDA SprChrSetup             ; FB83
    AND #$F0                    ; FB85
    CLC                         ; FB87
    ADC ($04),Y                 ; FB88
    STA OAMSprites+1,X          ; FB8A
    INY                         ; FB8D
    LDA SprDrawFlip             ; FB8E
    AND #$21                    ; FB90
    EOR ($04),Y                 ; FB92
    STA OAMSprites+2,X          ; FB94
    INY                         ; FB97
    LDA SprDrawX                ; FB98
    SEC                         ; FB9A
    SBC OAMSprites+3,X          ; FB9B
    BCS LFBA2                   ; FB9E
    EOR #$FF                    ; FBA0
LFBA2:
    CMP #$80                    ; FBA2
    BCC LFBAB                   ; FBA4
    LDA #$F4                    ; FBA6
    STA OAMBuffer,X             ; FBA8
LFBAB:
    LDA OAMRotate               ; FBAB
    CLC                         ; FBAD
    ADC #$C4                    ; FBAE
    STA OAMRotate               ; FBB0
    DEC $06                     ; FBB2
    BNE LFB6F                   ; FBB4
    RTS                         ; FBB6
ClrACTFun:
    LDA #$F8                    ; FBB7
    STA OAMBuffer               ; FBB9
    STA OAMSprites+4            ; FBBC
    STA OAMSprites+8            ; FBBF
    STA OAMSprites+12           ; FBC2
    STA OAMSprites+16           ; FBC5
    STA OAMSprites+20           ; FBC8
    STA OAMSprites+24           ; FBCB
    STA OAMSprites+28           ; FBCE
    STA OAMSprites+32           ; FBD1
    STA OAMSprites+36           ; FBD4
    STA OAMSprites+40           ; FBD7
    STA OAMSprites+44           ; FBDA
    STA OAMSprites+48           ; FBDD
    STA OAMSprites+52           ; FBE0
    STA OAMSprites+56           ; FBE3
    STA OAMSprites+60           ; FBE6
    STA OAMSprites+64           ; FBE9
    STA OAMSprites+68           ; FBEC
    STA OAMSprites+72           ; FBEF
    STA OAMSprites+76           ; FBF2
    STA OAMSprites+80           ; FBF5
    STA OAMSprites+84           ; FBF8
    STA OAMSprites+88           ; FBFB
    STA OAMSprites+92           ; FBFE
    STA OAMSprites+96           ; FC01
    STA OAMSprites+100          ; FC04
    STA OAMSprites+104          ; FC07
    STA OAMSprites+108          ; FC0A
    STA OAMSprites+112          ; FC0D
    STA OAMSprites+116          ; FC10
    STA OAMSprites+120          ; FC13
    STA OAMSprites+124          ; FC16
    STA OAMSprites+128          ; FC19
    STA OAMSprites+132          ; FC1C
    STA OAMSprites+136          ; FC1F
    STA OAMSprites+140          ; FC22
    STA OAMSprites+144          ; FC25
    STA OAMSprites+148          ; FC28
    STA OAMSprites+152          ; FC2B
    STA OAMSprites+156          ; FC2E
    STA OAMSprites+160          ; FC31
    STA OAMSprites+164          ; FC34
    STA OAMSprites+168          ; FC37
    STA OAMSprites+172          ; FC3A
    STA OAMSprites+176          ; FC3D
    STA OAMSprites+180          ; FC40
    STA OAMSprites+184          ; FC43
    STA OAMSprites+188          ; FC46
    STA OAMSprites+192          ; FC49
    STA OAMSprites+196          ; FC4C
    STA OAMSprites+200          ; FC4F
    STA OAMSprites+204          ; FC52
    STA OAMSprites+208          ; FC55
    STA OAMSprites+212          ; FC58
    STA OAMSprites+216          ; FC5B
    STA OAMSprites+220          ; FC5E
    STA OAMSprites+224          ; FC61
    STA OAMSprites+228          ; FC64
    STA OAMSprites+232          ; FC67
    STA OAMSprites+236          ; FC6A
    STA OAMSprites+240          ; FC6D
    STA OAMSprites+244          ; FC70
    STA OAMSprites+248          ; FC73
    STA OAMSprites+252          ; FC76
    LDA OAMRotate               ; FC79
    CLC                         ; FC7B
    ADC #$4C                    ; FC7C
    STA OAMRotate               ; FC7E
    RTS                         ; FC80
DrawSpriteByIndex:
    ASL A                       ; FC81
    TAY                         ; FC82
    LDA B16D_8001,Y             ; FC83
    STA $04                     ; FC86
    LDA B16D_8001+1,Y           ; FC88
    STA $05                     ; FC8B
    BCC LFC99                   ; FC8D
    LDA B16D_8101,Y             ; FC8F
    STA $04                     ; FC92
    LDA B16D_8102,Y             ; FC94
    STA $05                     ; FC97
LFC99:
    JSR DrawSpriteRecord        ; FC99
    RTS                         ; FC9C
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FC9D
    JSR LoadPaletteBlock1       ; FCA0
    JSR LoadPaletteBlock2       ; FCA3
    JSR LoadPaletteBlock3       ; FCA6
    RTS                         ; FCA9
LoadPaletteBlock0:
    LDY #$00                    ; FCAA
    LDX #$00                    ; FCAC
    JSR CopyPaletteBlock        ; FCAE
    RTS                         ; FCB1
LoadPaletteBlock1:
    LDY #$10                    ; FCB2
    LDX #$04                    ; FCB4
    JSR CopyPaletteBlock        ; FCB6
    RTS                         ; FCB9
LoadPaletteBlock2:
    LDY #$20                    ; FCBA
    LDX #$08                    ; FCBC
    JSR CopyPaletteBlock        ; FCBE
    RTS                         ; FCC1
LoadPaletteBlock3:
    LDY #$30                    ; FCC2
    LDX #$0C                    ; FCC4
    JSR CopyPaletteBlock        ; FCC6
    RTS                         ; FCC9
CopyPaletteBlock:
    LDA ($04),Y                 ; FCCA
    STA PaletteBytes+16,X       ; FCCC
    INY                         ; FCCF
    LDA ($04),Y                 ; FCD0
    STA PaletteBytes+17,X       ; FCD2
    INY                         ; FCD5
    LDA ($04),Y                 ; FCD6
    STA PaletteBytes+18,X       ; FCD8
    INY                         ; FCDB
    LDA ($04),Y                 ; FCDC
    STA PaletteBytes+19,X       ; FCDE
    INY                         ; FCE1
    LDA ($04),Y                 ; FCE2
    STA PaletteBytes+48,X       ; FCE4
    INY                         ; FCE7
    LDA ($04),Y                 ; FCE8
    STA PaletteBytes+49,X       ; FCEA
    INY                         ; FCED
    LDA ($04),Y                 ; FCEE
    STA PaletteBytes+50,X       ; FCF0
    INY                         ; FCF3
    LDA ($04),Y                 ; FCF4
    STA PaletteBytes+51,X       ; FCF6
    INY                         ; FCF9
    LDA ($04),Y                 ; FCFA
    STA PaletteBytes+80,X       ; FCFC
    INY                         ; FCFF
    LDA ($04),Y                 ; FD00
    STA PaletteBytes+81,X       ; FD02
    INY                         ; FD05
    LDA ($04),Y                 ; FD06
    STA PaletteBytes+82,X       ; FD08
    INY                         ; FD0B
    LDA ($04),Y                 ; FD0C
    STA PaletteBytes+83,X       ; FD0E
    INY                         ; FD11
    LDA ($04),Y                 ; FD12
    STA PaletteBytes+112,X      ; FD14
    INY                         ; FD17
    LDA ($04),Y                 ; FD18
    STA PaletteBytes+113,X      ; FD1A
    INY                         ; FD1D
    LDA ($04),Y                 ; FD1E
    STA PaletteBytes+114,X      ; FD20
    INY                         ; FD23
    LDA ($04),Y                 ; FD24
    STA PaletteBytes+115,X      ; FD26
    LDA PaletteBuffer,X         ; FD29
    STA PaletteBytes+16,X       ; FD2C
    RTS                         ; FD2F
ProMain:
    CLD                         ; FD30
    SEI                         ; FD31
    LDX #$FF                    ; FD32
    TXS                         ; FD34
    LDA #$00                    ; FD35
    STA PPUCTRL                 ; FD37
    STA PPUMASK                 ; FD3A
    STA PPUSCROLL               ; FD3D
    STA PPUSCROLL               ; FD40
    STA VT_TIMER_IRQOFF         ; FD43
    LDX #$02                    ; FD46
LFD48:
    BIT PPUSTATUS               ; FD48
    BPL LFD48                   ; FD4B
LFD4D:
    BIT PPUSTATUS               ; FD4D
    BMI LFD4D                   ; FD50
    DEX                         ; FD52
    BNE LFD48                   ; FD53
    LDA #$C0                    ; FD55
    STA JOY2                    ; FD57
    LDX #$00                    ; FD5A
    LDA #$3F                    ; FD5C
    STA PPUADDR                 ; FD5E
    LDA #$00                    ; FD61
    STA PPUADDR                 ; FD63
LFD66:
    LDA #$3F                    ; FD66
    STA PPUDATA                 ; FD68
    DEX                         ; FD6B
    BNE LFD66                   ; FD6C
    LDA #$20                    ; FD6E
    STA PPUADDR                 ; FD70
    LDA #$00                    ; FD73
    STA PPUADDR                 ; FD75
    LDX #$00                    ; FD78
    LDY #$00                    ; FD7A
LFD7C:
    LDA #$00                    ; FD7C
    STA PPUDATA                 ; FD7E
    INY                         ; FD81
    BNE LFD7C                   ; FD82
    INX                         ; FD84
    CPX #$10                    ; FD85
    BNE LFD7C                   ; FD87
    LDA #$00                    ; FD89
    LDX #$00                    ; FD8B
LFD8D:
    STA $00,X                   ; FD8D
    STA OAMBuffer,X             ; FD8F
    STA VramQueue,X             ; FD92
    STA PaletteBuffer,X         ; FD95
    STA $0500,X                 ; FD98
    STA TileGrid,X              ; FD9B
    STA $0700,X                 ; FD9E
    INX                         ; FDA1
    BNE LFD8D                   ; FDA2
    LDA MenuArg2018             ; FDA4
    STA Reg2018_Shadow          ; FDA7
    LDA MenuArgChrBase          ; FDA9
    STA LaunchChrBase           ; FDAC
    LDA MenuArgSubGame          ; FDAE
    STA LaunchSubGame           ; FDB1
    LDA #$00                    ; FDB3
    STA SND_CHN                 ; FDB5
    LDA #<LFE28                 ; FDB8
    STA NMIFunPtr               ; FDBA
    LDA #>LFE28                 ; FDBC
    STA NMIFunPtrHi             ; FDBE
    LDA #<LFEBB                 ; FDC0
    STA IRQFunPtr               ; FDC2
    LDA #>LFEBB                 ; FDC4
    STA IRQFunPtrHi             ; FDC6
    LDA #$00                    ; FDC8
    STA IRQEnable               ; FDCA
    LDA #$FF                    ; FDCC
    STA PortC000Val             ; FDCE
    LDA #$80                    ; FDD0
    STA PPUCTRL                 ; FDD2
    LDA #$1E                    ; FDD5
    STA PPUMASK                 ; FDD7
    CLI                         ; FDDA
MainLoop:
    LDA #$80                    ; FDDB
    STA NMIFlag                 ; FDDD
    LDA #$88                    ; FDDF
    STA PPUCTRL_Shadow          ; FDE1
    LDA #$00                    ; FDE3
    STA PPUMASK_Shadow          ; FDE5
    LDA #$FE                    ; FDE7
    STA SndRequest              ; FDE9
    JSR ClrACTFun               ; FDEC
    JSR JmpBiosKeyFun           ; FDEF
    JSR RunGame                 ; FDF2
    LDA NMIFlag                 ; FDF5
    AND #$7F                    ; FDF7
    STA NMIFlag                 ; FDF9
    JSR WaitNMI                 ; FDFB
    JMP MainLoop                ; FDFE
NMI:
    PHP                         ; FE01
    PHA                         ; FE02
    TXA                         ; FE03
    PHA                         ; FE04
    TYA                         ; FE05
    PHA                         ; FE06
    JSR JmpNMIFunPtr            ; FE07
    LDA Addr8000Bank            ; FE0A
    PHA                         ; FE0C
    LDA #$05                    ; FE0D
    STA Addr8000Bank            ; FE0F
    JSR MapRom8000              ; FE11
    JSR UpdateSound             ; FE14
    PLA                         ; FE17
    STA Addr8000Bank            ; FE18
    JSR MapRom8000              ; FE1A
    PLA                         ; FE1D
    TAY                         ; FE1E
    PLA                         ; FE1F
    TAX                         ; FE20
    PLA                         ; FE21
    PLP                         ; FE22
    RTI                         ; FE23
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE24
; data region $2DFE27-$2DFE27 (unused): RTS after JMP (NMIFunPtr) in JmpNMIFunPtr $FE24: never reached
    .byte $60
LFE28:
    LDA PPUSTATUS               ; FE28
    LDA #$00                    ; FE2B
    STA NmiClearedBytes         ; FE2D
    STA NmiClearedBytes+1       ; FE2F
    STA NmiClearedBytes+2       ; FE31
    JSR RestartIrqTimer         ; FE33
    LDA Reg4106_Shadow          ; FE36
    STA VT_4106                 ; FE38
    LDA PPUCTRL_Shadow          ; FE3B
    AND #$7F                    ; FE3D
    STA PPUCTRL                 ; FE3F
    LDA PPUMASK_Shadow          ; FE42
    AND #$E7                    ; FE44
    STA PPUMASK                 ; FE46
    LDA NMIFlag                 ; FE49
    AND #$80                    ; FE4B
    BNE LFE86                   ; FE4D
    LDA FrameCounter            ; FE4F
    CLC                         ; FE51
    ADC #$01                    ; FE52
    STA FrameCounter            ; FE54
    LDA FrameCounterMid         ; FE56
    ADC #$00                    ; FE58
    STA FrameCounterMid         ; FE5A
    LDA FrameCounterHi          ; FE5C
    ADC #$00                    ; FE5E
    STA FrameCounterHi          ; FE60
    JSR WriteChrBanks           ; FE62
    JSR UploadMapRow            ; FE65
    JSR UploadMapColumn         ; FE68
    JSR FlushVramQueue          ; FE6B
    LDA NMIFlag                 ; FE6E
    AND #$10                    ; FE70
    BNE LFE77                   ; FE72
    JSR UploadPalette           ; FE74
LFE77:
    LDA #$00                    ; FE77
    STA VT_DMACTRL              ; FE79
    LDA #$00                    ; FE7C
    STA OAMADDR                 ; FE7E
    LDA #$02                    ; FE81
    STA OAMDMA                  ; FE83
LFE86:
    LDA ScrollX                 ; FE86
    STA PPUSCROLL               ; FE88
    LDA ScrollY                 ; FE8B
    STA PPUSCROLL               ; FE8D
    LDA Reg2010_Shadow          ; FE90
    STA VT_GFXCTRL1             ; FE92
    LDA Reg2018_Shadow          ; FE95
    STA VT_CHR_VA18             ; FE97
    LDA PPUCTRL_Shadow          ; FE9A
    ORA #$80                    ; FE9C
    STA PPUCTRL                 ; FE9E
    LDA PPUMASK_Shadow          ; FEA1
    STA PPUMASK                 ; FEA3
    RTS                         ; FEA6
IRQ:
    PHP                         ; FEA7
    PHA                         ; FEA8
    TXA                         ; FEA9
    PHA                         ; FEAA
    TYA                         ; FEAB
    PHA                         ; FEAC
    JSR JmpIRQFunPtr            ; FEAD
    PLA                         ; FEB0
    TAY                         ; FEB1
    PLA                         ; FEB2
    TAX                         ; FEB3
    PLA                         ; FEB4
    PLP                         ; FEB5
    RTI                         ; FEB6
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FEB7
    .byte $60
LFEBB:
    LDY #$0A                    ; FEBB
LFEBD:
    DEY                         ; FEBD
    BNE LFEBD                   ; FEBE
    LDA #$00                    ; FEC0
    STA VT_TIMER_IRQOFF         ; FEC2
    LDA IrqPpuAddrHi            ; FEC5
    STA PPUADDR                 ; FEC7
    LDA IrqPpuAddrLo            ; FECA
    STA PPUADDR                 ; FECC
    LDA IrqScrollX              ; FECF
    STA PPUSCROLL               ; FED1
    LDA IrqScrollY              ; FED4
    STA PPUSCROLL               ; FED6
    LDA IrqPPUCTRL              ; FED9
    STA PPUCTRL                 ; FEDB
    LDA IrqPPUMASK              ; FEDE
    STA PPUMASK                 ; FEE0
    RTS                         ; FEE3
LFEE4:
; data region $2DFEE4-$2DFEE9 (table): six launch bytes pushed before the return-to-menu stub (LDA $FEE4,Y ... with Y = $00 set at $FEEA)
    .byte $00
LFEE5:
    .byte $00
LFEE6:
    .byte $00
LFEE7:
    .byte $00
LFEE8:
    .byte $00
LFEE9:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FEEA
    CLD                         ; FEEC
    SEI                         ; FEED
    LDX #$FF                    ; FEEE
    TXS                         ; FEF0
    LDA #$00                    ; FEF1
    STA PPUCTRL                 ; FEF3
    STA PPUMASK                 ; FEF6
    STA PPUSCROLL               ; FEF9
    STA PPUSCROLL               ; FEFC
    STA VT_TIMER_IRQOFF         ; FEFF
    LDA #$00                    ; FF02
    STA SND_CHN                 ; FF04
    LDA #$C0                    ; FF07
    STA JOY2                    ; FF09
LFF0C:
    LDA PPUSTATUS               ; FF0C
    BMI LFF0C                   ; FF0F
LFF11:
    LDA PPUSTATUS               ; FF11
    BPL LFF11                   ; FF14
    LDA #$3F                    ; FF16
    STA PPUADDR                 ; FF18
    LDA #$00                    ; FF1B
    STA PPUADDR                 ; FF1D
    LDX #$00                    ; FF20
LFF22:
    LDA #$0E                    ; FF22
    STA PPUDATA                 ; FF24
    INX                         ; FF27
    BNE LFF22                   ; FF28
    TYA                         ; FF2A
    PHA                         ; FF2B
    LDA LFEE4,Y                 ; FF2C
    PHA                         ; FF2F
    LDA LFEE5,Y                 ; FF30
    PHA                         ; FF33
    LDA LFEE6,Y                 ; FF34
    PHA                         ; FF37
    LDA LFEE7,Y                 ; FF38
    PHA                         ; FF3B
    LDA LFEE8,Y                 ; FF3C
    PHA                         ; FF3F
    LDA LFEE9,Y                 ; FF40
    PHA                         ; FF43
    LDX #$00                    ; FF44
LFF46:
    LDA LFF58,X                 ; FF46
    STA MapRowStrip,X           ; FF49
    INX                         ; FF4C
    TXA                         ; FF4D
    CLC                         ; FF4E
    ADC #$58                    ; FF4F
    CMP #$84                    ; FF51
    BNE LFF46                   ; FF53
    JMP MapRowStrip             ; FF55
LFF58:
; data region $2DFF58-$2DFF83 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $FF44 (X = 0 to $2B, LDA $FF58,X) and run there by JMP $0100
    PLA                         ; FF58
    STA VT_OUTERBANK            ; FF59
    PLA                         ; FF5C
    STA VT_PRG_SIZE             ; FF5D
    PLA                         ; FF60
    STA VT_PRG_MIDDLE           ; FF61
    SEC                         ; FF64
    SBC #$02                    ; FF65
    STA VT_PRG_C000             ; FF67
    SEC                         ; FF6A
    SBC #$01                    ; FF6B
    STA VT_PRG_A000             ; FF6D
    SEC                         ; FF70
    SBC #$01                    ; FF71
    STA VT_PRG_8000             ; FF73
    PLA                         ; FF76
    STA VT_CHR_MASK             ; FF77
    PLA                         ; FF7A
    STA VT_CHR_VA18             ; FF7B
    LDX #$FF                    ; FF7E
    TXS                         ; FF80
    JMP (LFFFC)                 ; FF81
; data region $2DFF84-$2DFFF9 (other): $00 fill between the end of the return-to-menu stub at $FF84 and the CPU vectors at $FFFA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
LFFFC:
    .addr ProMain               ; FFFC
; data region $2DFFFE-$2DFFFF (table): IRQ/BRK vector word (pointer to IRQ $FEA7), read by the CPU on an IRQ, not by code
    .addr IRQ                   ; FFFE
