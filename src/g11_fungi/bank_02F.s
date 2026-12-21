; Fungi -- bank $02F, file $05E000-$05FFFF, CPU $E000-$FFFF
; code 5728 bytes, CPU data 54, graphics 32, untouched 5634
.segment "BANK_02F"

; data region $05E000-$05E000 (unused): bank 02F $E000: bank ID byte ($0F, bank 15 in the game's numbering); nothing reads it
    .byte $0F
; data region $05E001-$05E027 (unused): bank 02F $E001-$E027: five kernel routines for a software stack at $0600 with pointer $0D (init $0D = $FF; push A with X; pull with X; push with Y; pull with Y), each ending RTS; nothing calls them; the same bytes start the fixed bank of most games and never run in any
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
SetStateMajor:
    STA StateMajor              ; E15E
    LDA #$00                    ; E160
    STA StateMinor              ; E162
    RTS                         ; E164
NextStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    LDA StateMajor              ; E165
    AND #$F0                    ; E167
    CLC                         ; E169
    ADC #$10                    ; E16A
    STA StateMajor              ; E16C
    LDA #$00                    ; E16E
    STA StateMinor              ; E170
    RTS                         ; E172
IncStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    INC StateMajor              ; E173
    LDA #$00                    ; E175
    STA StateMinor              ; E177
    RTS                         ; E179
; data region $05E17A-$05E189 (unused): bank 02F $E17A-$E189: the kernel's SetStateMinor (STA $2E / RTS), NextStateMinor ($E17D) and IncStateMinor ($E187: INC $2E / RTS), names as in tools/symbols.py; nothing in Fungi calls them
    .byte $85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E18A
    STA VT_PRG_8000             ; E18C
    RTS                         ; E18F
MapRomA000:
    LDA AddrA000Bank            ; E190
    STA VT_PRG_A000             ; E192
    RTS                         ; E195
WriteChrBanks:
    LDA ChrBank0000             ; E196
    STA VT_CHR_0000             ; E198
    LDA ChrBank0800             ; E19B
    STA VT_CHR_0800             ; E19D
    LDA ChrBank1000             ; E1A0
    STA VT_CHR_1000             ; E1A2
    LDA ChrBank1400             ; E1A5
    STA VT_CHR_1400             ; E1A7
    LDA ChrBank1800             ; E1AA
    STA VT_CHR_1800             ; E1AC
    LDA ChrBank1C00             ; E1AF
    STA VT_CHR_1C00             ; E1B1
    RTS                         ; E1B4
BiosKeyFun:
    LDA LaunchSubGame           ; E1B5
    AND #$80                    ; E1B7
    BNE LE1D4                   ; E1B9
    JSR ReadPadsTwice           ; E1BB
    LDA LaunchSubGame           ; E1BE
    AND #$40                    ; E1C0
    BNE LE1D4                   ; E1C2
    LDA PadHeld                 ; E1C4
    ORA PadHeld2                ; E1C6
    STA PadHeld                 ; E1C8
    STA PadHeld2                ; E1CA
    LDA PadPressed              ; E1CC
    ORA PadPressed2             ; E1CE
    STA PadPressed              ; E1D0
    STA PadPressed2             ; E1D2
LE1D4:
    LDA LaunchSubGame           ; E1D4
    AND #$80                    ; E1D6
    BEQ LE1EB                   ; E1D8
    JSR ReadPad1AndIOPad2       ; E1DA
    LDA LaunchSubGame           ; E1DD
    AND #$40                    ; E1DF
    BNE LE1EB                   ; E1E1
    LDA PadHeld                 ; E1E3
    STA PadHeld2                ; E1E5
    LDA PadPressed              ; E1E7
    STA PadPressed2             ; E1E9
LE1EB:
    RTS                         ; E1EB
ReadPadsTwice:
    LDX #$00                    ; E1EC
    JSR ReadPadsRaw             ; E1EE
    LDX #$02                    ; E1F1
    JSR ReadPadsRaw             ; E1F3
    LDA $00                     ; E1F6
    CMP $02                     ; E1F8
    BNE ClearPads               ; E1FA
    LDA $01                     ; E1FC
    CMP $03                     ; E1FE
    BNE ClearPads               ; E200
    LDX #$00                    ; E202
    JSR UpdatePadEdges          ; E204
    INX                         ; E207
UpdatePadEdges:
    LDA $00,X                   ; E208
    STA $0F                     ; E20A
    EOR PadHeld,X               ; E20C
    AND $00,X                   ; E20E
    STA PadPressed,X            ; E210
    LDA $0F                     ; E212
    STA PadHeld,X               ; E214
    RTS                         ; E216
ClearPads:
    LDA #$00                    ; E217
    STA PadHeld                 ; E219
    STA PadHeld2                ; E21B
    STA PadPressed              ; E21D
    STA PadPressed2             ; E21F
    RTS                         ; E221
ReadPadsRaw:
    LDA #$01                    ; E222
    STA JOY1                    ; E224
    LDA #$00                    ; E227
    STA JOY1                    ; E229
    LDY #$08                    ; E22C
LE22E:
    LDA JOY1                    ; E22E
    AND #$01                    ; E231
    STA $04                     ; E233
    LSR A                       ; E235
    ORA $04                     ; E236
    LSR A                       ; E238
    ROL $00,X                   ; E239
    LDA JOY2                    ; E23B
    AND #$01                    ; E23E
    STA $05                     ; E240
    LSR A                       ; E242
    ORA $05                     ; E243
    LSR A                       ; E245
    ROL $01,X                   ; E246
    DEY                         ; E248
    BNE LE22E                   ; E249
    RTS                         ; E24B
ReadPad1AndIOPad2:
; when LaunchSubGame bit 7 is set (BiosKeyFun): pad 1 read twice and kept only if both reads agree (else ClearPads_2), pad 2 read from VT_IO_DATA2 after $A0 to VT_IO_CTRL
    LDX #$00                    ; E24C
    JSR ReadPadsRaw_2           ; E24E
    LDX #$02                    ; E251
    JSR ReadPadsRaw_2           ; E253
    LDA $00                     ; E256
    CMP $02                     ; E258
    BNE ClearPads_2             ; E25A
    LDX #$00                    ; E25C
    JSR UpdatePadEdges_2        ; E25E
    LDX #$01                    ; E261
    LDA #$A0                    ; E263
    STA VT_IO_CTRL              ; E265
    LDA VT_IO_DATA2             ; E268
    EOR #$FF                    ; E26B
    STA $0F                     ; E26D
    LDA PadHeld,X               ; E26F
    EOR $0F                     ; E271
    AND $0F                     ; E273
    STA PadPressed,X            ; E275
    LDA $0F                     ; E277
    STA PadHeld,X               ; E279
    RTS                         ; E27B
UpdatePadEdges_2:
    LDA $00,X                   ; E27C
    STA $0F                     ; E27E
    EOR PadHeld,X               ; E280
    AND $00,X                   ; E282
    STA PadPressed,X            ; E284
    LDA $0F                     ; E286
    STA PadHeld,X               ; E288
    RTS                         ; E28A
ClearPads_2:
    LDA #$00                    ; E28B
    STA PadHeld                 ; E28D
    STA PadHeld2                ; E28F
    STA PadPressed              ; E291
    STA PadPressed2             ; E293
    RTS                         ; E295
ReadPadsRaw_2:
    LDA #$01                    ; E296
    STA JOY1                    ; E298
    LDA #$00                    ; E29B
    STA JOY1                    ; E29D
    LDY #$08                    ; E2A0
LE2A2:
    LDA JOY1                    ; E2A2
    AND #$01                    ; E2A5
    STA $04                     ; E2A7
    LSR A                       ; E2A9
    ORA $04                     ; E2AA
    LSR A                       ; E2AC
    ROL $00,X                   ; E2AD
    DEY                         ; E2AF
    BNE LE2A2                   ; E2B0
    RTS                         ; E2B2
LE2B3:
    RTS                         ; E2B3
UploadMapRow:
    LDA MapScrollRequest        ; E2B4
    AND #$10                    ; E2B6
    BEQ LE2B3                   ; E2B8
    LDA MapScrollRequest        ; E2BA
    AND #$EF                    ; E2BC
    STA MapScrollRequest        ; E2BE
    LDA PPUCTRL_Shadow          ; E2C0
    AND #$7F                    ; E2C2
    AND #$FB                    ; E2C4
    STA PPUCTRL                 ; E2C6
    TSX                         ; E2C9
    STX NmiSavedSP              ; E2CA
    LDX #$FF                    ; E2CC
    TXS                         ; E2CE
    LDA MapRowPpuAddr+1         ; E2CF
    STA PPUADDR                 ; E2D1
    LDA MapRowPpuAddr           ; E2D4
    STA PPUADDR                 ; E2D6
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
    LDX NmiSavedSP              ; E359
    TXS                         ; E35B
    RTS                         ; E35C
LE35D:
    RTS                         ; E35D
UploadMapColumn:
    LDA MapScrollRequest        ; E35E
    AND #$20                    ; E360
    BEQ LE35D                   ; E362
    LDA MapScrollRequest        ; E364
    AND #$DF                    ; E366
    STA MapScrollRequest        ; E368
    LDA PPUCTRL_Shadow          ; E36A
    AND #$7F                    ; E36C
    ORA #$04                    ; E36E
    STA PPUCTRL                 ; E370
    TSX                         ; E373
    STX NmiSavedSP              ; E374
    LDX #$1F                    ; E376
    TXS                         ; E378
    LDA MapColPpuAddr+1         ; E379
    STA PPUADDR                 ; E37B
    LDA MapColPpuAddr           ; E37E
    CLC                         ; E380
    ADC #$00                    ; E381
    STA PPUADDR                 ; E383
    PLA                         ; E386
    STA PPUDATA                 ; E387
    PLA                         ; E38A
    STA PPUDATA                 ; E38B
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
    LDX NmiSavedSP              ; E3FE
    TXS                         ; E400
    RTS                         ; E401
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E402
    CLC                         ; E404
    ADC ScreenOffset            ; E405
    LSR A                       ; E407
    LSR A                       ; E408
    LSR A                       ; E409
    AND #$1F                    ; E40A
    STA $04                     ; E40C
    LDA #$00                    ; E40E
    STA $05                     ; E410
    ASL $04                     ; E412
    ROL $05                     ; E414
    ASL $04                     ; E416
    ROL $05                     ; E418
    ASL $04                     ; E41A
    ROL $05                     ; E41C
    ASL $04                     ; E41E
    ROL $05                     ; E420
    ASL $04                     ; E422
    ROL $05                     ; E424
    ASL $04                     ; E426
    ROL $05                     ; E428
    LDA ScrollX                 ; E42A
    CLC                         ; E42C
    ADC CurObjSlot              ; E42D
    LSR A                       ; E42F
    LSR A                       ; E430
    LSR A                       ; E431
    AND #$1F                    ; E432
    ASL A                       ; E434
    CLC                         ; E435
    ADC $04                     ; E436
    STA $04                     ; E438
    LDA $05                     ; E43A
    CLC                         ; E43C
    ADC #$20                    ; E43D
    STA $05                     ; E43F
    RTS                         ; E441
; data region $05E442-$05E467 (unused): bank 02F $E442-$E467: library routine nothing calls: JSR $E402, then appends $05, $04, 1, $00, $01 to the PPU buffer at $0300 (index $2D), RTS
    .byte $20,$02,$E4,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03
    .byte $C8,$A9,$01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99
    .byte $00,$03,$C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; E468
    STA $00                     ; E46A
    LDA #$00                    ; E46C
    STA $02                     ; E46E
    LDA #$04                    ; E470
    STA $03                     ; E472
    LDA #$40                    ; E474
    STA $06                     ; E476
    LDA #$00                    ; E478
    STA $07                     ; E47A
    JSR FillMemory              ; E47C
    RTS                         ; E47F
Multiply8x8:
    LDA #$00                    ; E480
    STA $02                     ; E482
    LDY #$08                    ; E484
LE486:
    LSR $00                     ; E486
    BCC LE48D                   ; E488
    CLC                         ; E48A
    ADC $01                     ; E48B
LE48D:
    ROR A                       ; E48D
    ROR $02                     ; E48E
    DEY                         ; E490
    BNE LE486                   ; E491
    STA $03                     ; E493
    RTS                         ; E495
Divide32by16:
    LDA #$00                    ; E496
    STA $06                     ; E498
    STA $07                     ; E49A
    LDY #$20                    ; E49C
    CLC                         ; E49E
    ROL $00                     ; E49F
    ROL $01                     ; E4A1
    ROL $02                     ; E4A3
    ROL $03                     ; E4A5
LE4A7:
    ROL $06                     ; E4A7
    ROL $07                     ; E4A9
    BCS LE4BD                   ; E4AB
    LDA $07                     ; E4AD
    CMP $05                     ; E4AF
    BEQ LE4B7                   ; E4B1
    BCC LE4CA                   ; E4B3
    BCS LE4BD                   ; E4B5
LE4B7:
    LDA $06                     ; E4B7
    CMP $04                     ; E4B9
    BCC LE4CA                   ; E4BB
LE4BD:
    LDA $06                     ; E4BD
    SBC $04                     ; E4BF
    STA $06                     ; E4C1
    LDA $07                     ; E4C3
    SBC $05                     ; E4C5
    STA $07                     ; E4C7
    SEC                         ; E4C9
LE4CA:
    ROL $00                     ; E4CA
    ROL $01                     ; E4CC
    ROL $02                     ; E4CE
    ROL $03                     ; E4D0
    DEY                         ; E4D2
    BNE LE4A7                   ; E4D3
    RTS                         ; E4D5
; data region $05E4D6-$05E4FD (unused): bank 02F $E4D6-$E4FD: library routine nothing calls: splits the word $06/$07 into five decimal digits at $10-$14 with Divide32by16 ($E496) and the place values at $E4FE/$E503 (CPY #$05), RTS
    .byte $A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03
    .byte $B9,$FE,$E4,$85,$04,$B9,$03,$E5,$85,$05,$20,$96,$E4,$A5,$00,$99
    .byte $10,$00,$C8,$C0,$05,$D0,$DB,$60
; data region $05E4FE-$05E507 (unused): bank 02F $E4FE-$E507: place values 10000, 1000, 100, 10, 1 (low bytes $E4FE, high bytes $E503), read only by LDA $E4FE,Y / LDA $E503,Y at $E4E6/$E4EB in the uncalled routine at $E4D6
    .byte $10,$E8,$64,$0A,$01,$27,$03,$00,$00,$00
; data region $05E508-$05E51D (unused): bank 02F $E508-$E51D: library routine nothing calls (adds $0E/$0F to the word at $00A1 + 2 x $9B, RTS; Matching Diamonds' $E46E with other addresses)
    .byte $A5,$9B,$0A,$A8,$B9,$A1,$00,$18,$65,$0E,$99,$A1,$00,$B9,$A2,$00
    .byte $65,$0F,$99,$A2,$00,$60
RestartIrqTimer:
; same code as RestartIrqTimer in other modules; writes 0 to $4103+IRQEnable (with $4101/$4102 = PortC000Val when IRQEnable is set); called by NMIAPPFun
    LDX IRQEnable               ; E51E
    BEQ LE52A                   ; E520
    LDA PortC000Val             ; E522
    STA VT_TIMER_PRELOAD        ; E524
    STA VT_TIMER_RELOAD         ; E527
LE52A:
    LDA #$00                    ; E52A
    STA VT_TIMER_IRQOFF,X       ; E52C
    RTS                         ; E52F
DrawSpriteAt:
    PHA                         ; E530
    STX SprDrawX                ; E531
    STY SprDrawY                ; E533
    LDA #$00                    ; E535
    STA SprDrawFlip             ; E537
    LDA #$0C                    ; E539
    STA SprChrSetup             ; E53B
    PLA                         ; E53D
    JSR DrawSpriteByIndex       ; E53E
    RTS                         ; E541
LoadStageNumber:
    STA StageNumber             ; E542
    LDA #$00                    ; E544
    STA StageStartNametable     ; E546
    LDA Addr8000Bank            ; E548
    PHA                         ; E54A
    JSR LoadStage               ; E54B
    PLA                         ; E54E
    STA Addr8000Bank            ; E54F
    JSR MapRom8000              ; E551
    RTS                         ; E554
; data region $05E555-$05E555 (unused): bank 02F $E555: the opcode of STA $60, first byte of the library routine at $E555 that nothing calls (the next line holds the rest); no operand, word or immediate pair in banks 020-02F gives $E555. Its only read flag is the dummy read after the RTS at $E554
    .byte $85
; data region $05E556-$05E57B (unused): bank 02F $E556-$E57B: rest of a routine at $E555 that nothing calls (STA $60, copies the map position $91/$90 >> 4 and $93/$92 >> 4 to $62/$66 and $63/$67, JSR LoadMap with the $8000 bank saved, RTS)
    .byte $60,$A5,$91,$85,$62,$A5,$90,$4A,$4A,$4A,$4A,$85,$66,$A5,$93,$85
    .byte $63,$A5,$92,$4A,$4A,$4A,$4A,$85,$67,$A5,$30,$48,$20,$64,$ED,$68
    .byte $85,$30,$20,$8A,$E1,$60
; data region $05E57C-$05E588 (unused): bank 02F $E57C-$E588: routine nothing calls: JSR $F2AB (the map-scrolling update) with the $8000 bank saved and restored, RTS
    .byte $A5,$30,$48,$20,$AB,$F2,$68,$85,$30,$20,$8A,$E1,$60
ScreenOn:
    LDA PPUMASK_Shadow          ; E589
    ORA #$1E                    ; E58B
    STA PPUMASK_Shadow          ; E58D
    RTS                         ; E58F
ScreenOff:
    JSR ClearPaletteBuffer      ; E590
    LDA PPUMASK_Shadow          ; E593
    AND #$F7                    ; E595
    AND #$EF                    ; E597
    STA PPUMASK_Shadow          ; E599
    RTS                         ; E59B
; data region $05E59C-$05E59C (unused): bank 02F $E59C: the opcode of LDA $18, first byte of a 7-byte library routine that nothing calls (LDA PPUCTRL_Shadow / ORA #$20 / STA PPUCTRL_Shadow / RTS: 8x16 sprites, the counterpart of SetSprites8x8 at $E5A3); its other 6 bytes are counted as a copy of the same code in other games. No operand, word or immediate pair in banks 020-02F gives $E59C. Its only read flag is the dummy read after the RTS of ScreenOff at $E59B
    .byte $A5,$18,$09,$20,$85,$18,$60
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E5A3
    AND #$DF                    ; E5A5
    STA PPUCTRL_Shadow          ; E5A7
    RTS                         ; E5A9
    .byte $A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
JmpClrACTFun:
; JMP ClrACTFun
    JMP ClrACTFun               ; E5B4
JmpBiosKeyFun:
; JMP BiosKeyFun
    JMP BiosKeyFun              ; E5B7
EndFrame:
    JSR RandomNext              ; E5BA
    LDA PadPressed              ; E5BD
    BEQ LE5C4                   ; E5BF
    JSR RandomNext              ; E5C1
LE5C4:
    LDA NMIFlag                 ; E5C4
    AND #$7F                    ; E5C6
    STA NMIFlag                 ; E5C8
    JSR WaitNMI                 ; E5CA
    LDA NMIFlag                 ; E5CD
    ORA #$80                    ; E5CF
    STA NMIFlag                 ; E5D1
    RTS                         ; E5D3
; data region $05E5D4-$05E5D4 (unused): bank 02F $E5D4: the opcode of LDA #$00, first byte of the library routine at $E5D4 that nothing calls (the next line holds the rest); no operand, word or immediate pair in banks 020-02F gives $E5D4. Its only read flag is the dummy read after the RTS at $E5D3
    .byte $A9
; data region $05E5D5-$05E619 (unused): bank 02F $E5D5-$E619: rest of a library routine at $E5D4 that nothing calls (absolute value of $14/$15 to $00/$01 with the sign in $04/$05/$0F, $12/$13 to $06/$07, JSR $E63C with the bank saved, returns $02 + $80 + $59); $E63C is library code that never runs
    .byte $00,$85,$05,$85,$04,$A9,$00,$85,$0F,$A5,$15,$10,$0A,$A9,$FF,$85
    .byte $05,$85,$04,$A9,$01,$85,$0F,$A5,$14,$45,$04,$18,$65,$0F,$85,$00
    .byte $A5,$15,$45,$05,$69,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85,$06
    .byte $A5,$30,$48,$20,$3C,$E6,$68,$85,$30,$20,$8A,$E1,$A5,$02,$18,$69
    .byte $80,$18,$65,$59,$60
; data region $05E61A-$05E63B (unused): bank 02F $E61A-$E63B: library routine nothing calls ($00/$01 = 0, $12/$13 to $06/$07, JSR $E69C with the bank saved, returns $02 + $58)
    .byte $A9,$00,$85,$00,$A9,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85,$06
    .byte $A5,$30,$48,$20,$9C,$E6,$68,$85,$30,$20,$8A,$E1,$A5,$02,$18,$65
    .byte $58,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $06                     ; E63C
    LSR $07                     ; E63E
    ROR A                       ; E640
    LSR $07                     ; E641
    ROR A                       ; E643
    LSR $07                     ; E644
    ROR A                       ; E646
    LSR $07                     ; E647
    ROR A                       ; E649
    LSR $07                     ; E64A
    ROR A                       ; E64C
    LSR $07                     ; E64D
    ROR A                       ; E64F
    LSR $07                     ; E650
    ROR A                       ; E652
    CLC                         ; E653
    ADC #$20                    ; E654
    STA Addr8000Bank            ; E656
    JSR MapRom8000              ; E658
    LSR $01                     ; E65B
    ROR $00                     ; E65D
    LSR $01                     ; E65F
    ROR $00                     ; E661
    LSR $07                     ; E663
    ROR $06                     ; E665
    LSR $07                     ; E667
    ROR $06                     ; E669
    LSR $07                     ; E66B
    ROR $06                     ; E66D
    LDA $06                     ; E66F
    AND #$0F                    ; E671
    STA $01                     ; E673
    ASL $00                     ; E675
    ROL $01                     ; E677
    LDA $01                     ; E679
    ORA #$80                    ; E67B
    STA $01                     ; E67D
    LDY #$00                    ; E67F
    LDA ($00),Y                 ; E681
    STA $02                     ; E683
    INY                         ; E685
    LDA ($00),Y                 ; E686
    STA $03                     ; E688
    LDA $02                     ; E68A
    EOR $04                     ; E68C
    CLC                         ; E68E
    ADC $0F                     ; E68F
    STA $02                     ; E691
    LDA $03                     ; E693
    EOR $05                     ; E695
    ADC #$00                    ; E697
    STA $03                     ; E699
    RTS                         ; E69B
; library code that never runs (static decode, see tools/libcode.py)
    LDA $07                     ; E69C
    LSR A                       ; E69E
    CLC                         ; E69F
    ADC #$20                    ; E6A0
    STA Addr8000Bank            ; E6A2
    JSR MapRom8000              ; E6A4
    LSR $01                     ; E6A7
    ROR $00                     ; E6A9
    LSR $01                     ; E6AB
    ROR $00                     ; E6AD
    LDA $07                     ; E6AF
    AND #$01                    ; E6B1
    STA $07                     ; E6B3
    LSR $07                     ; E6B5
    ROR $06                     ; E6B7
    LSR $07                     ; E6B9
    ROR $06                     ; E6BB
    LSR $07                     ; E6BD
    ROR $06                     ; E6BF
    ASL $06                     ; E6C1
    ROL $07                     ; E6C3
    ASL $06                     ; E6C5
    ROL $07                     ; E6C7
    ASL $06                     ; E6C9
    ROL $07                     ; E6CB
    ASL $06                     ; E6CD
    ROL $07                     ; E6CF
    ASL $06                     ; E6D1
    ROL $07                     ; E6D3
    ASL $06                     ; E6D5
    ROL $07                     ; E6D7
    LDA $06                     ; E6D9
    ORA $00                     ; E6DB
    STA $00                     ; E6DD
    LDA $07                     ; E6DF
    STA $01                     ; E6E1
    ASL $00                     ; E6E3
    ROL $01                     ; E6E5
    LDA $01                     ; E6E7
    ORA #$80                    ; E6E9
    STA $01                     ; E6EB
    LDY #$00                    ; E6ED
    LDA ($00),Y                 ; E6EF
    STA $02                     ; E6F1
    INY                         ; E6F3
    LDA ($00),Y                 ; E6F4
    STA $03                     ; E6F6
    RTS                         ; E6F8
LoadStage:
    LDA #$00                    ; E6F9
    STA MapScrollRequest        ; E6FB
    LDA PPUCTRL_Shadow          ; E6FD
    AND #$7F                    ; E6FF
    STA PPUCTRL                 ; E701
    LDA PPUMASK_Shadow          ; E704
    AND #$F7                    ; E706
    AND #$EF                    ; E708
    STA PPUMASK                 ; E70A
    JSR ClearPaletteBuffer      ; E70D
    JSR WaitVBlankStart         ; E710
    JSR UploadPalette           ; E713
    LDA Reg4106_Shadow          ; E716
    STA VT_4106                 ; E718
    LDA StageNumber             ; E71B
    ASL A                       ; E71D
    TAY                         ; E71E
    LDA LC001,Y                 ; E71F
    STA $04                     ; E722
    LDA LC001+1,Y               ; E724
    STA $05                     ; E727
    BCC LE735                   ; E729
    LDA LC101,Y                 ; E72B
    STA $04                     ; E72E
    LDA LC102,Y                 ; E730
    STA $05                     ; E733
LE735:
    LDY #$00                    ; E735
    LDA ($04),Y                 ; E737
    STA StageLayout             ; E739
    INY                         ; E73B
    LDA ($04),Y                 ; E73C
    STA StageGfxBits            ; E73E
    INY                         ; E740
    LDA ($04),Y                 ; E741
    STA StageRecordByte2        ; E743
    INY                         ; E745
    LDA ($04),Y                 ; E746
    STA StageRecordByte3        ; E748
    INY                         ; E74A
    LDA ($04),Y                 ; E74B
    STA StageChrBank0           ; E74D
    INY                         ; E74F
    LDA ($04),Y                 ; E750
    STA StageChrBank1           ; E752
    INY                         ; E754
    LDA ($04),Y                 ; E755
    STA StageChrHiBits          ; E757
    INY                         ; E759
    LDA ($04),Y                 ; E75A
    STA StageRecordByte7        ; E75C
    INY                         ; E75E
    LDA ($04),Y                 ; E75F
    STA StageFirstScreen        ; E761
    INY                         ; E763
    LDA ($04),Y                 ; E764
    STA StageFirstScreen+1      ; E766
    INY                         ; E768
    LDA ($04),Y                 ; E769
    STA StagePalettePtr         ; E76B
    INY                         ; E76D
    LDA ($04),Y                 ; E76E
    STA StagePalettePtr+1       ; E770
    LDA Reg2010_Shadow          ; E772
    AND #$6D                    ; E774
    ORA #$04                    ; E776
    ORA StageGfxBits            ; E778
    STA Reg2010_Shadow          ; E77A
    STA VT_GFXCTRL1             ; E77C
    LDA Reg2010_Shadow          ; E77F
    AND #$10                    ; E781
    BEQ LE79B                   ; E783
    LDA LaunchChrBase           ; E785
    CLC                         ; E787
    ADC #$00                    ; E788
    ASL A                       ; E78A
    CLC                         ; E78B
    ADC StageChrBank0           ; E78C
    STA StageChrBank0           ; E78E
    LDA LaunchChrBase           ; E790
    CLC                         ; E792
    ADC #$00                    ; E793
    ASL A                       ; E795
    CLC                         ; E796
    ADC StageChrBank1           ; E797
    STA StageChrBank1           ; E799
LE79B:
    LDA Reg2010_Shadow          ; E79B
    AND #$10                    ; E79D
    BNE LE7BD                   ; E79F
    LDA LaunchChrBase           ; E7A1
    CLC                         ; E7A3
    ADC #$00                    ; E7A4
    ASL A                       ; E7A6
    ASL A                       ; E7A7
    ASL A                       ; E7A8
    ASL A                       ; E7A9
    CLC                         ; E7AA
    ADC StageChrBank0           ; E7AB
    STA StageChrBank0           ; E7AD
    LDA LaunchChrBase           ; E7AF
    CLC                         ; E7B1
    ADC #$00                    ; E7B2
    ASL A                       ; E7B4
    ASL A                       ; E7B5
    ASL A                       ; E7B6
    ASL A                       ; E7B7
    CLC                         ; E7B8
    ADC StageChrBank1           ; E7B9
    STA StageChrBank1           ; E7BB
LE7BD:
    LDA StageChrBank0           ; E7BD
    STA ChrBank0000             ; E7BF
    LDA StageChrBank1           ; E7C1
    STA ChrBank0800             ; E7C3
    JSR WriteChrBanks           ; E7C5
    LDA Reg2018_Shadow          ; E7C8
    AND #$F7                    ; E7CA
    ORA StageChrHiBits          ; E7CC
    STA Reg2018_Shadow          ; E7CE
    STA VT_CHR_VA18             ; E7D0
    JSR DrawStageNametables     ; E7D3
    LDA StagePalettePtr         ; E7D6
    STA $04                     ; E7D8
    LDA StagePalettePtr+1       ; E7DA
    STA $05                     ; E7DC
    LDY #$00                    ; E7DE
    LDX #$00                    ; E7E0
LE7E2:
    LDA ($04),Y                 ; E7E2
    STA PaletteBuffer,X         ; E7E4
    INY                         ; E7E7
    LDA ($04),Y                 ; E7E8
    STA PaletteBytes+128,X      ; E7EA
    INY                         ; E7ED
    INX                         ; E7EE
    CPX #$10                    ; E7EF
    BNE LE7E2                   ; E7F1
    LDX #$00                    ; E7F3
LE7F5:
    LDA ($04),Y                 ; E7F5
    STA PaletteBytes+32,X       ; E7F7
    INY                         ; E7FA
    LDA ($04),Y                 ; E7FB
    STA PaletteBytes+160,X      ; E7FD
    INY                         ; E800
    INX                         ; E801
    CPX #$10                    ; E802
    BNE LE7F5                   ; E804
    LDX #$00                    ; E806
LE808:
    LDA ($04),Y                 ; E808
    STA PaletteBytes+64,X       ; E80A
    INY                         ; E80D
    LDA ($04),Y                 ; E80E
    STA PaletteBytes+192,X      ; E810
    INY                         ; E813
    INX                         ; E814
    CPX #$10                    ; E815
    BNE LE808                   ; E817
    LDX #$00                    ; E819
LE81B:
    LDA ($04),Y                 ; E81B
    STA PaletteBytes+96,X       ; E81D
    INY                         ; E820
    LDA ($04),Y                 ; E821
    STA PaletteBytes+224,X      ; E823
    INY                         ; E826
    INX                         ; E827
    CPX #$10                    ; E828
    BNE LE81B                   ; E82A
    LDA PaletteBuffer           ; E82C
    STA PaletteBytes+8          ; E82F
    STA PaletteBytes+16         ; E832
    STA PaletteBytes+24         ; E835
    LDA StageStartNametable     ; E838
    AND #$03                    ; E83A
    STA $0F                     ; E83C
    LDA PPUCTRL_Shadow          ; E83E
    AND #$FC                    ; E840
    ORA $0F                     ; E842
    STA PPUCTRL_Shadow          ; E844
    LDA StageStartScrollY       ; E846
    STA ScrollY                 ; E848
    LDA StageStartScrollX       ; E84A
    STA ScrollX                 ; E84C
    JSR WaitVBlankStart         ; E84E
    JSR UploadPalette           ; E851
    LDA ScrollX                 ; E854
    STA PPUSCROLL               ; E856
    LDA ScrollY                 ; E859
    STA PPUSCROLL               ; E85B
    LDA Reg2010_Shadow          ; E85E
    STA VT_GFXCTRL1             ; E860
    LDA PPUCTRL_Shadow          ; E863
    STA PPUCTRL                 ; E865
    LDA PPUMASK_Shadow          ; E868
    STA PPUMASK                 ; E86A
    RTS                         ; E86D
DrawStageNametables:
    LDA StageLayout             ; E86E
    AND #$03                    ; E870
    JSR JumpTableA              ; E872
; data region $05E875-$05E876 (table): bank 02F: entry 0 (DrawNametablesLayout0) of the jump table after JSR JumpTableA at $E872 in DrawStageNametables, indexed by StageLayout AND 3; Fungi's stage record ($C003) has layout 1, so only entry 1 was used
    .word DrawNametablesLayout0 ; E875
    .word DrawNametablesLayout1 ; E877
; data region $05E879-$05E87C (table): bank 02F: entries 2 and 3 (DrawNametablesLayout2/3) of the jump table after JSR JumpTableA at $E872 in DrawStageNametables, indexed by StageLayout AND 3
    .word DrawNametablesLayout2 ; E879
    .word DrawNametablesLayout3 ; E87B
DrawNametablesLayout0:
    LDA #$00                    ; E87D
    STA ScreenOffset            ; E87F
    LDA #$00                    ; E881
    STA $00                     ; E883
    LDA #$20                    ; E885
    STA $01                     ; E887
    JSR DrawNametable           ; E889
    RTS                         ; E88C
DrawNametablesLayout1:
    LDA #$00                    ; E88D
    STA ScreenOffset            ; E88F
    LDA #$00                    ; E891
    STA $00                     ; E893
    LDA #$20                    ; E895
    STA $01                     ; E897
    JSR DrawNametable           ; E899
    LDA #$01                    ; E89C
    STA ScreenOffset            ; E89E
    LDA #$00                    ; E8A0
    STA $00                     ; E8A2
    LDA #$2C                    ; E8A4
    STA $01                     ; E8A6
    JSR DrawNametable           ; E8A8
    RTS                         ; E8AB
DrawNametablesLayout2:
    LDA #$00                    ; E8AC
    STA ScreenOffset            ; E8AE
    LDA #$00                    ; E8B0
    STA $00                     ; E8B2
    LDA #$20                    ; E8B4
    STA $01                     ; E8B6
    JSR DrawNametable           ; E8B8
    LDA #$01                    ; E8BB
    STA ScreenOffset            ; E8BD
    LDA #$00                    ; E8BF
    STA $00                     ; E8C1
    LDA #$2C                    ; E8C3
    STA $01                     ; E8C5
    JSR DrawNametable           ; E8C7
    RTS                         ; E8CA
DrawNametablesLayout3:
    LDA #$00                    ; E8CB
    STA ScreenOffset            ; E8CD
    LDA #$00                    ; E8CF
    STA $00                     ; E8D1
    LDA #$20                    ; E8D3
    STA $01                     ; E8D5
    JSR DrawNametable           ; E8D7
    RTS                         ; E8DA
DrawNametable:
    LDA StageFirstScreen        ; E8DB
    CLC                         ; E8DD
    ADC ScreenOffset            ; E8DE
    STA $06                     ; E8E0
    LDA StageFirstScreen+1      ; E8E2
    ADC #$00                    ; E8E4
    STA $07                     ; E8E6
    LSR $06                     ; E8E8
    ROR $07                     ; E8EA
    LSR $06                     ; E8EC
    ROR $07                     ; E8EE
    LSR $06                     ; E8F0
    ROR $07                     ; E8F2
    LDA #$05                    ; E8F4
    CLC                         ; E8F6
    ADC $06                     ; E8F7
    STA $02                     ; E8F9
    LDA #$00                    ; E8FB
    CLC                         ; E8FD
    ADC $07                     ; E8FE
    STA $03                     ; E900
    LDA $02                     ; E902
    STA Addr8000Bank            ; E904
    JSR MapRom8000              ; E906
    LDA StageFirstScreen        ; E909
    CLC                         ; E90B
    ADC ScreenOffset            ; E90C
    AND #$07                    ; E90E
    STA $07                     ; E910
    LDA StageFirstScreen+1      ; E912
    ADC #$00                    ; E914
    STA $06                     ; E916
    ASL $07                     ; E918
    ASL $07                     ; E91A
    LDA $07                     ; E91C
    CLC                         ; E91E
    ADC #$80                    ; E91F
    STA $05                     ; E921
    LDA $06                     ; E923
    STA $04                     ; E925
    LDA $01                     ; E927
    STA PPUADDR                 ; E929
    LDA $00                     ; E92C
    STA PPUADDR                 ; E92E
    LDA #$00                    ; E931
    STA $06                     ; E933
    LDA #$04                    ; E935
    STA $07                     ; E937
    LDY #$00                    ; E939
LE93B:
    LDA ($04),Y                 ; E93B
    STA PPUDATA                 ; E93D
    LDA $04                     ; E940
    CLC                         ; E942
    ADC #$01                    ; E943
    STA $04                     ; E945
    LDA $05                     ; E947
    ADC #$00                    ; E949
    STA $05                     ; E94B
    LDA $06                     ; E94D
    SEC                         ; E94F
    SBC #$01                    ; E950
    STA $06                     ; E952
    LDA $07                     ; E954
    SBC #$00                    ; E956
    STA $07                     ; E958
    LDA $06                     ; E95A
    ORA $07                     ; E95C
    BNE LE93B                   ; E95E
    LDA $04                     ; E960
    SEC                         ; E962
    SBC #$40                    ; E963
    STA $04                     ; E965
    LDA $05                     ; E967
    SBC #$00                    ; E969
    STA $05                     ; E96B
    LDA $01                     ; E96D
    AND #$04                    ; E96F
    STA $00                     ; E971
    LDA $01                     ; E973
    AND #$08                    ; E975
    LSR A                       ; E977
    ORA $00                     ; E978
    ASL A                       ; E97A
    ASL A                       ; E97B
    ASL A                       ; E97C
    ASL A                       ; E97D
    TAX                         ; E97E
    LDY #$00                    ; E97F
LE981:
    LDA ($04),Y                 ; E981
    STA AttrTableCopy,X         ; E983
    INX                         ; E986
    INY                         ; E987
    CPY #$40                    ; E988
    BNE LE981                   ; E98A
    RTS                         ; E98C
QueueScreenBlock:
    TYA                         ; E98D
    PHA                         ; E98E
    TXA                         ; E98F
    PHA                         ; E990
    LDA Addr8000Bank            ; E991
    PHA                         ; E993
    LDA $05                     ; E994
    LSR A                       ; E996
    LSR A                       ; E997
    CLC                         ; E998
    ADC StageFirstScreen        ; E999
    LSR A                       ; E99B
    LSR A                       ; E99C
    LSR A                       ; E99D
    CLC                         ; E99E
    ADC #$05                    ; E99F
    STA Addr8000Bank            ; E9A1
    JSR MapRom8000              ; E9A3
    LDA $05                     ; E9A6
    AND #$03                    ; E9A8
    STA $01                     ; E9AA
    LDA $05                     ; E9AC
    LSR A                       ; E9AE
    LSR A                       ; E9AF
    CLC                         ; E9B0
    ADC StageFirstScreen        ; E9B1
    AND #$07                    ; E9B3
    ASL A                       ; E9B5
    ASL A                       ; E9B6
    CLC                         ; E9B7
    ADC $01                     ; E9B8
    CLC                         ; E9BA
    ADC #$80                    ; E9BB
    STA $05                     ; E9BD
    LDA $03                     ; E9BF
    CLC                         ; E9C1
    AND #$0F                    ; E9C2
    ADC #$20                    ; E9C4
    STA $03                     ; E9C6
    LDX #$00                    ; E9C8
LE9CA:
    LDY #$00                    ; E9CA
    TXA                         ; E9CC
    PHA                         ; E9CD
    LDX VramQueueWrite          ; E9CE
    LDA $03                     ; E9D0
    STA VramQueue,X             ; E9D2
    INX                         ; E9D5
    LDA $02                     ; E9D6
    STA VramQueue,X             ; E9D8
    INX                         ; E9DB
    LDA $06                     ; E9DC
    SEC                         ; E9DE
    SBC #$01                    ; E9DF
    ORA #$40                    ; E9E1
    STA VramQueue,X             ; E9E3
    INX                         ; E9E6
LE9E7:
    LDA ($04),Y                 ; E9E7
    STA VramQueue,X             ; E9E9
    INX                         ; E9EC
    INY                         ; E9ED
    CPY $06                     ; E9EE
    BNE LE9E7                   ; E9F0
    STX VramQueueWrite          ; E9F2
    PLA                         ; E9F4
    TAX                         ; E9F5
    LDA $04                     ; E9F6
    CLC                         ; E9F8
    ADC #$20                    ; E9F9
    STA $04                     ; E9FB
    LDA $05                     ; E9FD
    ADC #$00                    ; E9FF
    STA $05                     ; EA01
    LDA $02                     ; EA03
    CLC                         ; EA05
    ADC #$20                    ; EA06
    STA $02                     ; EA08
    LDA $03                     ; EA0A
    ADC #$00                    ; EA0C
    STA $03                     ; EA0E
    INX                         ; EA10
    CPX $07                     ; EA11
    BNE LE9CA                   ; EA13
    PLA                         ; EA15
    STA Addr8000Bank            ; EA16
    JSR MapRom8000              ; EA18
    PLA                         ; EA1B
    TAX                         ; EA1C
    PLA                         ; EA1D
    TAY                         ; EA1E
    RTS                         ; EA1F
QueueScreenBlock_2:
    TYA                         ; EA20
    PHA                         ; EA21
    TXA                         ; EA22
    PHA                         ; EA23
    LDA Addr8000Bank            ; EA24
    PHA                         ; EA26
    LDA $05                     ; EA27
    LSR A                       ; EA29
    LSR A                       ; EA2A
    CLC                         ; EA2B
    ADC StageFirstScreen        ; EA2C
    LSR A                       ; EA2E
    LSR A                       ; EA2F
    LSR A                       ; EA30
    CLC                         ; EA31
    ADC #$05                    ; EA32
    STA Addr8000Bank            ; EA34
    JSR MapRom8000              ; EA36
    LDX #$00                    ; EA39
CopyScreenAttributeRow:
    LDY #$00                    ; EA3B
CopyScreenAttribute:
    TYA                         ; EA3D
    PHA                         ; EA3E
    STA ScreenOffset            ; EA3F
    CLC                         ; EA41
    ADC $04                     ; EA42
    STA $00                     ; EA44
    LDA $05                     ; EA46
    ADC #$00                    ; EA48
    AND #$03                    ; EA4A
    STA $01                     ; EA4C
    LSR $01                     ; EA4E
    ROR $00                     ; EA50
    LSR $01                     ; EA52
    ROR $00                     ; EA54
    LSR $01                     ; EA56
    ROR $00                     ; EA58
    LSR $01                     ; EA5A
    ROR $00                     ; EA5C
    LSR $01                     ; EA5E
    ROR $00                     ; EA60
    LSR $01                     ; EA62
    ROR $00                     ; EA64
    LSR $01                     ; EA66
    ROR $00                     ; EA68
    ASL $00                     ; EA6A
    ASL $00                     ; EA6C
    ASL $00                     ; EA6E
    LDA $04                     ; EA70
    CLC                         ; EA72
    ADC ScreenOffset            ; EA73
    AND #$1F                    ; EA75
    LSR A                       ; EA77
    LSR A                       ; EA78
    CLC                         ; EA79
    ADC $00                     ; EA7A
    CLC                         ; EA7C
    ADC #$C0                    ; EA7D
    STA $00                     ; EA7F
    LDA #$03                    ; EA81
    STA $01                     ; EA83
    LDA $05                     ; EA85
    LSR A                       ; EA87
    LSR A                       ; EA88
    CLC                         ; EA89
    ADC StageFirstScreen        ; EA8A
    AND #$07                    ; EA8C
    ASL A                       ; EA8E
    ASL A                       ; EA8F
    CLC                         ; EA90
    ADC $01                     ; EA91
    CLC                         ; EA93
    ADC #$80                    ; EA94
    STA $01                     ; EA96
    LDY #$00                    ; EA98
    LDA ($00),Y                 ; EA9A
    STA $0E                     ; EA9C
    LDA $04                     ; EA9E
    CLC                         ; EAA0
    ADC ScreenOffset            ; EAA1
    AND #$40                    ; EAA3
    LSR A                       ; EAA5
    LSR A                       ; EAA6
    LSR A                       ; EAA7
    LSR A                       ; EAA8
    LSR A                       ; EAA9
    STA $0F                     ; EAAA
    LDA $04                     ; EAAC
    CLC                         ; EAAE
    ADC ScreenOffset            ; EAAF
    AND #$02                    ; EAB1
    LSR A                       ; EAB3
    CLC                         ; EAB4
    ADC $0F                     ; EAB5
    TAY                         ; EAB7
    LDA $0E                     ; EAB8
    AND LEBB2,Y                 ; EABA
CopyScreenAttributeShift:
    CPY #$00                    ; EABD
    BEQ LEAC7                   ; EABF
    LSR A                       ; EAC1
    LSR A                       ; EAC2
    DEY                         ; EAC3
    JMP CopyScreenAttributeShift; EAC4
LEAC7:
    STA $0F                     ; EAC7
    PLA                         ; EAC9
    TAY                         ; EACA
    CLC                         ; EACB
    ADC $02                     ; EACC
    STA $00                     ; EACE
    LDA $03                     ; EAD0
    ADC #$00                    ; EAD2
    AND #$03                    ; EAD4
    STA $01                     ; EAD6
    TXA                         ; EAD8
    PHA                         ; EAD9
    TYA                         ; EADA
    PHA                         ; EADB
    LSR $01                     ; EADC
    ROR $00                     ; EADE
    LSR $01                     ; EAE0
    ROR $00                     ; EAE2
    LSR $01                     ; EAE4
    ROR $00                     ; EAE6
    LSR $01                     ; EAE8
    ROR $00                     ; EAEA
    LSR $01                     ; EAEC
    ROR $00                     ; EAEE
    LSR $01                     ; EAF0
    ROR $00                     ; EAF2
    LSR $01                     ; EAF4
    ROR $00                     ; EAF6
    ASL $00                     ; EAF8
    ASL $00                     ; EAFA
    ASL $00                     ; EAFC
    LDA $02                     ; EAFE
    CLC                         ; EB00
    ADC ScreenOffset            ; EB01
    AND #$1F                    ; EB03
    LSR A                       ; EB05
    LSR A                       ; EB06
    CLC                         ; EB07
    ADC $00                     ; EB08
    STA $00                     ; EB0A
    LDA $03                     ; EB0C
    AND #$04                    ; EB0E
    ASL A                       ; EB10
    ASL A                       ; EB11
    ASL A                       ; EB12
    ASL A                       ; EB13
    CLC                         ; EB14
    ADC $00                     ; EB15
    TAX                         ; EB17
    LDA $03                     ; EB18
    AND #$FC                    ; EB1A
    CLC                         ; EB1C
    ADC #$03                    ; EB1D
    CLC                         ; EB1F
    ADC #$20                    ; EB20
    STA $01                     ; EB22
    LDA $00                     ; EB24
    CLC                         ; EB26
    ADC #$C0                    ; EB27
    STA $00                     ; EB29
    LDA $02                     ; EB2B
    CLC                         ; EB2D
    ADC ScreenOffset            ; EB2E
    AND #$40                    ; EB30
    LSR A                       ; EB32
    LSR A                       ; EB33
    LSR A                       ; EB34
    LSR A                       ; EB35
    LSR A                       ; EB36
    STA $0E                     ; EB37
    LDA $02                     ; EB39
    CLC                         ; EB3B
    ADC ScreenOffset            ; EB3C
    AND #$02                    ; EB3E
    LSR A                       ; EB40
    CLC                         ; EB41
    ADC $0E                     ; EB42
    ASL A                       ; EB44
    ASL A                       ; EB45
    CLC                         ; EB46
    ADC $0F                     ; EB47
    TAY                         ; EB49
    LDA AttrTableCopy,X         ; EB4A
    AND LEBC6,Y                 ; EB4D
    ORA LEBB6,Y                 ; EB50
    STA AttrTableCopy,X         ; EB53
    LDA AttrTableCopy,X         ; EB56
    STA $0E                     ; EB59
    LDX VramQueueWrite          ; EB5B
    LDA $01                     ; EB5D
    STA VramQueue,X             ; EB5F
    INX                         ; EB62
    LDA $00                     ; EB63
    STA VramQueue,X             ; EB65
    INX                         ; EB68
    LDA #$40                    ; EB69
    STA VramQueue,X             ; EB6B
    INX                         ; EB6E
    LDA $0E                     ; EB6F
    STA VramQueue,X             ; EB71
    INX                         ; EB74
    STX VramQueueWrite          ; EB75
    PLA                         ; EB77
    TAY                         ; EB78
    PLA                         ; EB79
    TAX                         ; EB7A
    INY                         ; EB7B
    INY                         ; EB7C
    CPY $06                     ; EB7D
    BEQ LEB84                   ; EB7F
    JMP CopyScreenAttribute     ; EB81
LEB84:
    LDA $04                     ; EB84
    CLC                         ; EB86
    ADC #$40                    ; EB87
    STA $04                     ; EB89
    LDA $05                     ; EB8B
    ADC #$00                    ; EB8D
    STA $05                     ; EB8F
    LDA $02                     ; EB91
    CLC                         ; EB93
    ADC #$40                    ; EB94
    STA $02                     ; EB96
    LDA $03                     ; EB98
    ADC #$00                    ; EB9A
    STA $03                     ; EB9C
    INX                         ; EB9E
    INX                         ; EB9F
    CPX $07                     ; EBA0
    BEQ LEBA7                   ; EBA2
    JMP CopyScreenAttributeRow  ; EBA4
LEBA7:
    PLA                         ; EBA7
    STA Addr8000Bank            ; EBA8
    JSR MapRom8000              ; EBAA
    PLA                         ; EBAD
    TAX                         ; EBAE
    PLA                         ; EBAF
    TAY                         ; EBB0
    RTS                         ; EBB1
LEBB2:
; data region $05EBB2-$05EBB2 (table): bank 02F $EBB2: entry 0 ($03) of the 4-entry attribute mask table $EBB2 ($03 $0C $30 $C0), read by AND $EBB2,Y at $EABA with Y = ((($04 + ScreenOffset) AND $40) >> 5) + ((($04 + ScreenOffset) AND $02) >> 1), 0-3 (computed at $EA9E-$EAB7); entries 1-3 were read in recordings. Entry 0's only read flag is the dummy read after the RTS at $EBB1
    .byte $03,$0C,$30,$C0
LEBB6:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEBC6:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F
; data region $05EBD5-$05EBD5 (table): bank 02F: entry 15 ($3F) of the attribute mask table $EBC6, read by AND $EBC6,Y at $EB4D with Y = quadrant * 4 + palette (0-15, the same index as ORA $EBB6,Y)
    .byte $3F
; data region $05EBD6-$05EBDB (unused): bank 02F $EBD6-$EBDB: start of a routine (STA $52 / LDA #$00 / STA $55; then it reads a record through the stage tables $C001/$C101 and copies 128 bytes from the pointer $50/$51 into $0400-$04FF; RTS at $ECED) whose only caller is JSR $EBD6 at $ED35 in the uncalled routine at $ED25; most of its bytes are counted as a copy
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
; data region $05EC83-$05EC8A (unused): bank 02F $EC83-$EC8A: LDA $25 / AND #$F7 / ORA $53 / STA $25 inside the routine at $EBD6, which only the uncalled routine at $ED25 calls
    .byte $A5,$25,$29,$F7,$05,$53,$85,$25,$A5,$50,$85,$04,$A5,$51,$85,$05
    .byte $A0,$00,$A2,$00,$B1,$04,$9D,$00,$04,$C8,$B1,$04,$9D,$80,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$20,$04,$C8,$B1,$04,$9D
    .byte $A0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$40,$04,$C8
    .byte $B1,$04,$9D,$C0,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D
    .byte $60,$04,$C8,$B1,$04,$9D,$E0,$04,$C8,$E8,$E0,$10,$D0,$EF,$AD,$00
    .byte $04,$8D,$08,$04,$8D,$10,$04,$8D,$18,$04
; data region $05ECED-$05ECED (unused): bank 02F $ECED: the RTS that ends the routine at $EBD6 (only caller: $ED35 in the uncalled routine at $ED25)
    .byte $60
; data region $05ECEE-$05ED24 (unused): bank 02F $ECEE-$ED24: library routine nothing calls: from the list at ($5C) loads the first stage of the list with LoadStageNumber, ScreenOn, then waits $5E AND $0F frames (EndFrame), returning if a key in $5E's high nibble is down ($36) and going on at $ED25 when the time runs out (BEQ $ED25 at $ED13)
    .byte $A9,$00,$85,$5F,$A9,$00,$85,$58,$A9,$00,$85,$59,$A4,$5F,$B1,$5C
    .byte $20,$42,$E5,$20,$89,$E5,$E6,$5F,$A5,$5E,$29,$0F,$A8,$98,$48,$20
    .byte $BA,$E5,$68,$A8,$88,$F0,$10,$98,$48,$20,$B7,$E5,$68,$A8,$A5,$36
    .byte $29,$F0,$25,$5E,$F0,$E7,$60
; data region $05ED25-$05ED63 (unused): bank 02F $ED25-$ED63: library routine reached only from the uncalled $ECEE (BEQ at $ED13) and its own JMP $ED25 at $ED59/$ED60: steps through the list at ($5C), $FF ends, $FE restarts, $FD skips, other values go to the routine at $EBD6, with the same frame/key wait
    .byte $A4,$5F,$B1,$5C,$C9,$FF,$F0,$36,$C9,$FE,$F0,$2B,$C9,$FD,$F0,$03
    .byte $20,$D6,$EB,$A5,$5E,$29,$0F,$A8,$98,$48,$20,$BA,$E5,$68,$A8,$88
    .byte $F0,$10,$98,$48,$20,$B7,$E5,$68,$A8,$A5,$36,$29,$F0,$25,$5E,$F0
    .byte $E7,$60,$E6,$5F,$4C,$25,$ED,$A9,$00,$85,$5F,$4C,$25,$ED,$60
LoadMap:
    LDA PPUCTRL_Shadow          ; ED64
    AND #$7F                    ; ED66
    STA PPUCTRL                 ; ED68
    LDA PPUMASK_Shadow          ; ED6B
    AND #$F7                    ; ED6D
    AND #$EF                    ; ED6F
    STA PPUMASK                 ; ED71
    JSR ClearPaletteBuffer      ; ED74
    JSR WaitVBlankStart         ; ED77
    JSR UploadPalette           ; ED7A
    LDA Reg4106_Shadow          ; ED7D
    STA VT_4106                 ; ED7F
    LDA MapNumber               ; ED82
    ASL A                       ; ED84
    TAY                         ; ED85
    LDA LC08F,Y                 ; ED86
    STA $04                     ; ED89
    LDA LC08F+1,Y               ; ED8B
    STA $05                     ; ED8E
    BCC LED9C                   ; ED90
    LDA LC18F,Y                 ; ED92
    STA $04                     ; ED95
    LDA LC190,Y                 ; ED97
    STA $05                     ; ED9A
LED9C:
    LDY #$00                    ; ED9C
    LDA ($04),Y                 ; ED9E
    STA MapBank                 ; EDA0
    INY                         ; EDA2
    LDA ($04),Y                 ; EDA3
    STA MapGfxBits              ; EDA5
    INY                         ; EDA7
    LDA ($04),Y                 ; EDA8
    STA $00                     ; EDAA
    INY                         ; EDAC
    LDA ($04),Y                 ; EDAD
    STA $01                     ; EDAF
    LDA MapBank                 ; EDB1
    STA Addr8000Bank            ; EDB3
    JSR MapRom8000              ; EDB5
    LDY #$00                    ; EDB8
    LDA ($00),Y                 ; EDBA
    STA MapHeight               ; EDBC
    INY                         ; EDBE
    LDA ($00),Y                 ; EDBF
    STA MapWidth                ; EDC1
    INY                         ; EDC3
    LDA ($00),Y                 ; EDC4
    STA MapBottomLimit          ; EDC6
    INY                         ; EDC8
    LDA ($00),Y                 ; EDC9
    STA MapBottomLimit+1        ; EDCB
    INY                         ; EDCD
    LDA ($00),Y                 ; EDCE
    STA MapRightLimit           ; EDD0
    INY                         ; EDD2
    LDA ($00),Y                 ; EDD3
    STA MapRightLimit+1         ; EDD5
    INY                         ; EDD7
    LDA ($00),Y                 ; EDD8
    STA MapChrBank0             ; EDDA
    INY                         ; EDDC
    LDA ($00),Y                 ; EDDD
    STA MapChrBank1             ; EDDF
    INY                         ; EDE1
    LDA ($00),Y                 ; EDE2
    STA MapChrHiBits            ; EDE4
    INY                         ; EDE6
    LDA ($00),Y                 ; EDE7
    STA MapHeaderByte           ; EDE9
    INY                         ; EDEB
    LDA ($00),Y                 ; EDEC
    STA MapScreenTable          ; EDEE
    INY                         ; EDF0
    LDA ($00),Y                 ; EDF1
    STA MapScreenTable+1        ; EDF3
    INY                         ; EDF5
    LDA ($00),Y                 ; EDF6
    STA MapMetatileTable        ; EDF8
    INY                         ; EDFA
    LDA ($00),Y                 ; EDFB
    STA MapMetatileTable+1      ; EDFD
    INY                         ; EDFF
    LDA ($00),Y                 ; EE00
    STA MapPalettePtr           ; EE02
    INY                         ; EE04
    LDA ($00),Y                 ; EE05
    STA MapPalettePtr+1         ; EE07
    INY                         ; EE09
    LDA ($00),Y                 ; EE0A
    STA MapScreenInfoTable      ; EE0C
    INY                         ; EE0E
    LDA ($00),Y                 ; EE0F
    STA MapScreenInfoTable+1    ; EE11
    INY                         ; EE13
    LDA ($00),Y                 ; EE14
    STA MapBlockScreenTable     ; EE16
    INY                         ; EE18
    LDA ($00),Y                 ; EE19
    STA MapBlockScreenTable+1   ; EE1B
    INY                         ; EE1D
    LDA ($00),Y                 ; EE1E
    STA MapBlocks               ; EE20
    INY                         ; EE22
    LDA ($00),Y                 ; EE23
    STA MapBlocks+1             ; EE25
    LDA #$00                    ; EE27
    STA ScrollY                 ; EE29
    STA ScrollX                 ; EE2B
    STA CamTileRow              ; EE2D
    STA CamTileCol              ; EE2F
    LDA #$00                    ; EE31
    STA MapScrollUnused         ; EE33
    STA MapScrollUnused+1       ; EE35
    STA MapScrollRequest        ; EE37
    LDA Reg2010_Shadow          ; EE39
    AND #$6D                    ; EE3B
    ORA #$04                    ; EE3D
    ORA MapGfxBits              ; EE3F
    STA Reg2010_Shadow          ; EE41
    STA VT_GFXCTRL1             ; EE43
    LDA Reg2010_Shadow          ; EE46
    AND #$10                    ; EE48
    BEQ LEE62                   ; EE4A
    LDA LaunchChrBase           ; EE4C
    CLC                         ; EE4E
    ADC #$00                    ; EE4F
    ASL A                       ; EE51
    CLC                         ; EE52
    ADC MapChrBank0             ; EE53
    STA MapChrBank0             ; EE55
    LDA LaunchChrBase           ; EE57
    CLC                         ; EE59
    ADC #$00                    ; EE5A
    ASL A                       ; EE5C
    CLC                         ; EE5D
    ADC MapChrBank1             ; EE5E
    STA MapChrBank1             ; EE60
LEE62:
    LDA Reg2010_Shadow          ; EE62
    AND #$10                    ; EE64
    BNE LEE84                   ; EE66
    LDA LaunchChrBase           ; EE68
    CLC                         ; EE6A
    ADC #$00                    ; EE6B
    ASL A                       ; EE6D
    ASL A                       ; EE6E
    ASL A                       ; EE6F
    ASL A                       ; EE70
    CLC                         ; EE71
    ADC MapChrBank0             ; EE72
    STA MapChrBank0             ; EE74
    LDA LaunchChrBase           ; EE76
    CLC                         ; EE78
    ADC #$00                    ; EE79
    ASL A                       ; EE7B
    ASL A                       ; EE7C
    ASL A                       ; EE7D
    ASL A                       ; EE7E
    CLC                         ; EE7F
    ADC MapChrBank1             ; EE80
    STA MapChrBank1             ; EE82
LEE84:
    LDA MapChrBank0             ; EE84
    STA ChrBank0000             ; EE86
    LDA MapChrBank1             ; EE88
    STA ChrBank0800             ; EE8A
    JSR WriteChrBanks           ; EE8C
    LDA Reg2018_Shadow          ; EE8F
    AND #$F7                    ; EE91
    ORA MapChrHiBits            ; EE93
    STA Reg2018_Shadow          ; EE95
    STA VT_CHR_VA18             ; EE97
    JSR DrawMapScreen           ; EE9A
    LDA MapPalettePtr           ; EE9D
    STA $04                     ; EE9F
    LDA MapPalettePtr+1         ; EEA1
    STA $05                     ; EEA3
    LDY #$00                    ; EEA5
    LDX #$00                    ; EEA7
LEEA9:
    LDA ($04),Y                 ; EEA9
    STA PaletteBuffer,X         ; EEAB
    INY                         ; EEAE
    LDA ($04),Y                 ; EEAF
    STA PaletteBytes+128,X      ; EEB1
    INY                         ; EEB4
    INX                         ; EEB5
    CPX #$10                    ; EEB6
    BNE LEEA9                   ; EEB8
    LDX #$00                    ; EEBA
LEEBC:
    LDA ($04),Y                 ; EEBC
    STA PaletteBytes+32,X       ; EEBE
    INY                         ; EEC1
    LDA ($04),Y                 ; EEC2
    STA PaletteBytes+160,X      ; EEC4
    INY                         ; EEC7
    INX                         ; EEC8
    CPX #$10                    ; EEC9
    BNE LEEBC                   ; EECB
    LDX #$00                    ; EECD
LEECF:
    LDA ($04),Y                 ; EECF
    STA PaletteBytes+64,X       ; EED1
    INY                         ; EED4
    LDA ($04),Y                 ; EED5
    STA PaletteBytes+192,X      ; EED7
    INY                         ; EEDA
    INX                         ; EEDB
    CPX #$10                    ; EEDC
    BNE LEECF                   ; EEDE
    LDX #$00                    ; EEE0
LEEE2:
    LDA ($04),Y                 ; EEE2
    STA PaletteBytes+96,X       ; EEE4
    INY                         ; EEE7
    LDA ($04),Y                 ; EEE8
    STA PaletteBytes+224,X      ; EEEA
    INY                         ; EEED
    INX                         ; EEEE
    CPX #$10                    ; EEEF
    BNE LEEE2                   ; EEF1
    LDA PaletteBuffer           ; EEF3
    STA PaletteBytes+8          ; EEF6
    STA PaletteBytes+16         ; EEF9
    STA PaletteBytes+24         ; EEFC
    JSR WaitVBlankStart         ; EEFF
    JSR UploadPalette           ; EF02
    LDA ScrollX                 ; EF05
    STA PPUSCROLL               ; EF07
    LDA ScrollY                 ; EF0A
    STA PPUSCROLL               ; EF0C
    LDA Reg2010_Shadow          ; EF0F
    STA VT_GFXCTRL1             ; EF11
    LDA PPUCTRL_Shadow          ; EF14
    STA PPUCTRL                 ; EF16
    LDA PPUMASK_Shadow          ; EF19
    STA PPUMASK                 ; EF1B
    LDA MapBlockBank            ; EF1E
    STA Addr8000Bank            ; EF20
    JSR MapRom8000              ; EF22
    LDA CamScreenRow            ; EF25
    STA MapScreenRow            ; EF27
    LDA CamScreenCol            ; EF29
    STA MapScreenCol            ; EF2B
    LDA CamMetaRow              ; EF2D
    STA MapMetaRow              ; EF2F
    LDA CamMetaCol              ; EF31
    STA MapMetaCol              ; EF33
    LDA CamTileRow              ; EF35
    STA MapTileRow              ; EF37
    LDA CamTileCol              ; EF39
    STA MapTileCol              ; EF3B
    JSR GetMapScreenInfo        ; EF3D
    STA MapScrollFlags          ; EF40
    RTS                         ; EF42
; data region $05EF43-$05EF50 (unused): bank 02F $EF43-$EF50: start of a map routine at $EF43 that nothing calls (copies the map position $62-$6B to $64-$6D, then $1E times BuildMapRow, WaitVBlankStart, UploadMapRow and steps to the next row ($6C, $68, $64); RTS at $EF8B); the rest of it is counted as a copy
    .byte $A5,$62,$85,$64,$A5,$66,$85,$68,$A5,$6A,$85,$6C,$A9,$1E
LEF51:
    PHA                         ; EF51
    LDA CamScreenCol            ; EF52
    STA MapScreenCol            ; EF54
    LDA CamMetaCol              ; EF56
    STA MapMetaCol              ; EF58
    LDA CamTileCol              ; EF5A
    STA MapTileCol              ; EF5C
    JSR BuildMapRow             ; EF5E
    JSR WaitVBlankStart         ; EF61
    JSR UploadMapRow            ; EF64
    INC MapTileRow              ; EF67
    LDA MapTileRow              ; EF69
    CMP #$1E                    ; EF6B
    BNE LEF71                   ; EF6D
    LDA #$00                    ; EF6F
LEF71:
    STA MapTileRow              ; EF71
    AND #$01                    ; EF73
    BNE LEF85                   ; EF75
    INC MapMetaRow              ; EF77
    LDA MapMetaRow              ; EF79
    CMP #$10                    ; EF7B
    BCC LEF85                   ; EF7D
    LDA #$00                    ; EF7F
    STA MapMetaRow              ; EF81
    INC MapScreenRow            ; EF83
LEF85:
    PLA                         ; EF85
    SEC                         ; EF86
    SBC #$01                    ; EF87
    BNE LEF51                   ; EF89
    RTS                         ; EF8B
DrawMapScreen:
    LDA CamScreenCol            ; EF8C
    STA MapScreenCol            ; EF8E
    LDA CamMetaCol              ; EF90
    STA MapMetaCol              ; EF92
    LDA CamTileCol              ; EF94
    STA MapTileCol              ; EF96
    LDA #$20                    ; EF98
LEF9A:
    PHA                         ; EF9A
    LDA CamScreenRow            ; EF9B
    STA MapScreenRow            ; EF9D
    LDA CamMetaRow              ; EF9F
    STA MapMetaRow              ; EFA1
    LDA CamTileRow              ; EFA3
    STA MapTileRow              ; EFA5
    JSR BuildMapColumn          ; EFA7
    JSR WaitVBlankStart         ; EFAA
    JSR UploadMapColumn         ; EFAD
    JSR FlushVramQueue          ; EFB0
    INC MapTileCol              ; EFB3
    LDA MapTileCol              ; EFB5
    AND #$3F                    ; EFB7
    STA MapTileCol              ; EFB9
    AND #$01                    ; EFBB
    BNE LEFCD                   ; EFBD
    INC MapMetaCol              ; EFBF
    LDA MapMetaCol              ; EFC1
    CMP #$10                    ; EFC3
    BCC LEFCD                   ; EFC5
    LDA #$00                    ; EFC7
    STA MapMetaCol              ; EFC9
    INC MapScreenCol            ; EFCB
LEFCD:
    PLA                         ; EFCD
    SEC                         ; EFCE
    SBC #$01                    ; EFCF
    BNE LEF9A                   ; EFD1
    RTS                         ; EFD3
BuildMapRow:
    JSR MapRowOffset            ; EFD4
    LDA #$10                    ; EFD7
    STA JumpTablePtr            ; EFD9
LEFDB:
    JSR MapScreenIndex          ; EFDB
    JSR MapMetatileOffset       ; EFDE
    JSR GetMapMetatile          ; EFE1
    LDA MapTileCol              ; EFE4
    AND #$1F                    ; EFE6
    TAX                         ; EFE8
    LDA ($04),Y                 ; EFE9
    STA MapRowStrip,X           ; EFEB
    INY                         ; EFEE
    INX                         ; EFEF
    LDA ($04),Y                 ; EFF0
    STA MapRowStrip,X           ; EFF2
    JSR SetMetatileAttribute    ; EFF5
    INC MapTileCol              ; EFF8
    INC MapTileCol              ; EFFA
    LDA MapTileCol              ; EFFC
    AND #$1F                    ; EFFE
    STA MapTileCol              ; F000
    AND #$01                    ; F002
    BNE LF014                   ; F004
    INC MapMetaCol              ; F006
    LDA MapMetaCol              ; F008
    CMP #$10                    ; F00A
    BCC LF014                   ; F00C
    LDA #$00                    ; F00E
    STA MapMetaCol              ; F010
    INC MapScreenCol            ; F012
LF014:
    DEC JumpTablePtr            ; F014
    BNE LEFDB                   ; F016
    LDA MapScrollRequest        ; F018
    ORA #$10                    ; F01A
    STA MapScrollRequest        ; F01C
    LDA MapTileRow              ; F01E
    STA MapRowPpuAddr           ; F020
    LDA #$00                    ; F022
    STA MapRowPpuAddr+1         ; F024
    ASL MapRowPpuAddr           ; F026
    ROL MapRowPpuAddr+1         ; F028
    ASL MapRowPpuAddr           ; F02A
    ROL MapRowPpuAddr+1         ; F02C
    ASL MapRowPpuAddr           ; F02E
    ROL MapRowPpuAddr+1         ; F030
    ASL MapRowPpuAddr           ; F032
    ROL MapRowPpuAddr+1         ; F034
    ASL MapRowPpuAddr           ; F036
    ROL MapRowPpuAddr+1         ; F038
    LDA MapRowPpuAddr+1         ; F03A
    CLC                         ; F03C
    ADC #$20                    ; F03D
    STA MapRowPpuAddr+1         ; F03F
    LDA #$23                    ; F041
    STA $01                     ; F043
    LDA MapTileCol              ; F045
    LSR A                       ; F047
    LSR A                       ; F048
    CLC                         ; F049
    ADC #$C0                    ; F04A
    STA $00                     ; F04C
    LDA MapTileRow              ; F04E
    AND #$1C                    ; F050
    ASL A                       ; F052
    CLC                         ; F053
    ADC $00                     ; F054
    STA $00                     ; F056
    LDA #$08                    ; F058
    STA $0F                     ; F05A
    LDA $00                     ; F05C
    AND #$3F                    ; F05E
    TAY                         ; F060
    LDX VramQueueWrite          ; F061
LF063:
    LDA $01                     ; F063
    STA VramQueue,X             ; F065
    INX                         ; F068
    LDA $00                     ; F069
    STA VramQueue,X             ; F06B
    INX                         ; F06E
    LDA #$00                    ; F06F
    STA VramQueue,X             ; F071
    INX                         ; F074
    LDA AttrTableCopy,Y         ; F075
    STA VramQueue,X             ; F078
    INX                         ; F07B
    LDA $00                     ; F07C
    CLC                         ; F07E
    ADC #$01                    ; F07F
    STA $00                     ; F081
    TYA                         ; F083
    CLC                         ; F084
    ADC #$01                    ; F085
    TAY                         ; F087
    DEC $0F                     ; F088
    BNE LF063                   ; F08A
    STX VramQueueWrite          ; F08C
    RTS                         ; F08E
BuildMapColumn:
    JSR MapRowOffset            ; F08F
    LDA #$0F                    ; F092
    STA JumpTablePtr            ; F094
LF096:
    JSR MapScreenIndex          ; F096
    JSR MapMetatileOffset       ; F099
    JSR GetMapMetatile          ; F09C
    LDA MapTileRow              ; F09F
    AND #$1F                    ; F0A1
    TAX                         ; F0A3
    LDA ($04),Y                 ; F0A4
    STA MapColumnStrip,X        ; F0A6
    INY                         ; F0A9
    INY                         ; F0AA
    INX                         ; F0AB
    LDA ($04),Y                 ; F0AC
    STA MapColumnStrip,X        ; F0AE
    JSR SetMetatileAttribute_2  ; F0B1
    INC MapTileRow              ; F0B4
    INC MapTileRow              ; F0B6
    LDA MapTileRow              ; F0B8
    CMP #$1E                    ; F0BA
    BNE LF0C0                   ; F0BC
    LDA #$00                    ; F0BE
LF0C0:
    STA MapTileRow              ; F0C0
    AND #$01                    ; F0C2
    BNE LF0D4                   ; F0C4
    INC MapMetaRow              ; F0C6
    LDA MapMetaRow              ; F0C8
    CMP #$10                    ; F0CA
    BCC LF0D4                   ; F0CC
    LDA #$00                    ; F0CE
    STA MapMetaRow              ; F0D0
    INC MapScreenRow            ; F0D2
LF0D4:
    DEC JumpTablePtr            ; F0D4
    BNE LF096                   ; F0D6
    LDA MapScrollRequest        ; F0D8
    ORA #$20                    ; F0DA
    STA MapScrollRequest        ; F0DC
    LDA MapTileCol              ; F0DE
    STA MapColPpuAddr           ; F0E0
    LDA #$20                    ; F0E2
    STA MapColPpuAddr+1         ; F0E4
    LDA #$23                    ; F0E6
    STA $01                     ; F0E8
    LDA MapTileCol              ; F0EA
    LSR A                       ; F0EC
    LSR A                       ; F0ED
    CLC                         ; F0EE
    ADC #$C0                    ; F0EF
    STA $00                     ; F0F1
    LDA #$08                    ; F0F3
    STA $0F                     ; F0F5
    LDA MapTileCol              ; F0F7
    LSR A                       ; F0F9
    LSR A                       ; F0FA
    TAY                         ; F0FB
    LDX VramQueueWrite          ; F0FC
LF0FE:
    LDA $01                     ; F0FE
    STA VramQueue,X             ; F100
    INX                         ; F103
    LDA $00                     ; F104
    STA VramQueue,X             ; F106
    INX                         ; F109
    LDA #$00                    ; F10A
    STA VramQueue,X             ; F10C
    INX                         ; F10F
    LDA AttrTableCopy,Y         ; F110
    STA VramQueue,X             ; F113
    INX                         ; F116
    LDA $00                     ; F117
    CLC                         ; F119
    ADC #$08                    ; F11A
    STA $00                     ; F11C
    TYA                         ; F11E
    CLC                         ; F11F
    ADC #$08                    ; F120
    TAY                         ; F122
    DEC $0F                     ; F123
    BNE LF0FE                   ; F125
    STX VramQueueWrite          ; F127
    RTS                         ; F129
MapRowOffset:
    LDA MapScreenRow            ; F12A
    STA $00                     ; F12C
    LDA MapWidth                ; F12E
    ASL A                       ; F130
    STA $01                     ; F131
    JSR Multiply8x8             ; F133
    LDA MapScreenRow            ; F136
    STA $03                     ; F138
    RTS                         ; F13A
MapScreenIndex:
    LDA $02                     ; F13B
    STA ScreenOffset            ; F13D
    LDA MapScreenRow            ; F13F
    CMP $03                     ; F141
    BEQ MapScreenIndexAddX      ; F143
    BCC LF155                   ; F145
    LDA ScreenOffset            ; F147
    CLC                         ; F149
    ADC MapWidth                ; F14A
    CLC                         ; F14C
    ADC MapWidth                ; F14D
    STA ScreenOffset            ; F14F
    JSR MapScreenIndexAddX      ; F151
    RTS                         ; F154
LF155:
    LDA ScreenOffset            ; F155
    SEC                         ; F157
    SBC MapWidth                ; F158
    SEC                         ; F15A
    SBC MapWidth                ; F15B
    STA ScreenOffset            ; F15D
    JSR MapScreenIndexAddX      ; F15F
    RTS                         ; F162
MapScreenIndexAddX:
    LDA MapScreenCol            ; F163
    ASL A                       ; F165
    CLC                         ; F166
    ADC ScreenOffset            ; F167
    STA ScreenOffset            ; F169
    RTS                         ; F16B
MapMetatileOffset:
    LDA MapMetaRow              ; F16C
    ASL A                       ; F16E
    ASL A                       ; F16F
    ASL A                       ; F170
    ASL A                       ; F171
    CLC                         ; F172
    ADC MapMetaCol              ; F173
    STA CurObjSlot              ; F175
    RTS                         ; F177
GetMapMetatile:
    LDA ScreenOffset            ; F178
    TAY                         ; F17A
    LDA (MapScreenTable),Y      ; F17B
    STA $04                     ; F17D
    INY                         ; F17F
    LDA (MapScreenTable),Y      ; F180
    STA $05                     ; F182
    LDY CurObjSlot              ; F184
    LDA ($04),Y                 ; F186
    STA $04                     ; F188
    STA $00                     ; F18A
    LDA #$00                    ; F18C
    STA $05                     ; F18E
    STA $01                     ; F190
    ASL $04                     ; F192
    ROL $05                     ; F194
    ASL $04                     ; F196
    ROL $05                     ; F198
    LDA $04                     ; F19A
    CLC                         ; F19C
    ADC $00                     ; F19D
    STA $04                     ; F19F
    LDA $05                     ; F1A1
    ADC $01                     ; F1A3
    STA $05                     ; F1A5
    LDA $04                     ; F1A7
    CLC                         ; F1A9
    ADC MapMetatileTable        ; F1AA
    STA $04                     ; F1AC
    LDA $05                     ; F1AE
    ADC MapMetatileTable+1      ; F1B0
    STA $05                     ; F1B2
    LDA MapTileRow              ; F1B4
    AND #$01                    ; F1B6
    ASL A                       ; F1B8
    TAY                         ; F1B9
    LDA MapTileCol              ; F1BA
    AND #$01                    ; F1BC
    BEQ LF1C1                   ; F1BE
    INY                         ; F1C0
LF1C1:
    RTS                         ; F1C1
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScreenOffset            ; F1C2
    TAY                         ; F1C4
    LDA (MapBlockScreenTable),Y ; F1C5
    STA $04                     ; F1C7
    INY                         ; F1C9
    LDA (MapBlockScreenTable),Y ; F1CA
    STA $05                     ; F1CC
    LDY CurObjSlot              ; F1CE
    LDA ($04),Y                 ; F1D0
    STA $04                     ; F1D2
    LDA #$00                    ; F1D4
    STA $05                     ; F1D6
    ASL $04                     ; F1D8
    ROL $05                     ; F1DA
    ASL $04                     ; F1DC
    ROL $05                     ; F1DE
    LDA $04                     ; F1E0
    CLC                         ; F1E2
    ADC MapBlocks               ; F1E3
    STA $04                     ; F1E5
    LDA $05                     ; F1E7
    ADC MapBlocks+1             ; F1E9
    STA $05                     ; F1EB
    LDA MapTileRow              ; F1ED
    AND #$01                    ; F1EF
    ASL A                       ; F1F1
    TAY                         ; F1F2
    LDA MapTileCol              ; F1F3
    AND #$01                    ; F1F5
    BEQ LF1FA                   ; F1F7
    INY                         ; F1F9
LF1FA:
    LDA ($04),Y                 ; F1FA
    PHA                         ; F1FC
    INY                         ; F1FD
    LDA ($04),Y                 ; F1FE
    PHA                         ; F200
    LDA MapTileRow              ; F201
    STA $04                     ; F203
    LDA #$00                    ; F205
    STA $05                     ; F207
    ASL $04                     ; F209
    ROL $05                     ; F20B
    ASL $04                     ; F20D
    ROL $05                     ; F20F
    ASL $04                     ; F211
    ROL $05                     ; F213
    ASL $04                     ; F215
    ROL $05                     ; F217
    ASL $04                     ; F219
    ROL $05                     ; F21B
    LDA $04                     ; F21D
    CLC                         ; F21F
    ADC MapTileCol              ; F220
    STA $04                     ; F222
    LDA $05                     ; F224
    CLC                         ; F226
    ADC #$7C                    ; F227
    STA $05                     ; F229
    PLA                         ; F22B
    LDY #$00                    ; F22C
    STA ($04),Y                 ; F22E
    PLA                         ; F230
    LDY #$01                    ; F231
    STA ($04),Y                 ; F233
    RTS                         ; F235
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScreenOffset            ; F236
    TAY                         ; F238
    LDA (MapBlockScreenTable),Y ; F239
    STA $04                     ; F23B
    INY                         ; F23D
    LDA (MapBlockScreenTable),Y ; F23E
    STA $05                     ; F240
    LDY CurObjSlot              ; F242
    LDA ($04),Y                 ; F244
    STA $04                     ; F246
    LDA #$00                    ; F248
    STA $05                     ; F24A
    ASL $04                     ; F24C
    ROL $05                     ; F24E
    ASL $04                     ; F250
    ROL $05                     ; F252
    LDA $04                     ; F254
    CLC                         ; F256
    ADC MapBlocks               ; F257
    STA $04                     ; F259
    LDA $05                     ; F25B
    ADC MapBlocks+1             ; F25D
    STA $05                     ; F25F
    LDA MapTileRow              ; F261
    AND #$01                    ; F263
    ASL A                       ; F265
    TAY                         ; F266
    LDA MapTileCol              ; F267
    AND #$01                    ; F269
    BEQ LF26E                   ; F26B
    INY                         ; F26D
LF26E:
    LDA ($04),Y                 ; F26E
    PHA                         ; F270
    INY                         ; F271
    INY                         ; F272
    LDA ($04),Y                 ; F273
    PHA                         ; F275
    LDA MapTileRow              ; F276
    STA $04                     ; F278
    LDA #$00                    ; F27A
    STA $05                     ; F27C
    ASL $04                     ; F27E
    ROL $05                     ; F280
    ASL $04                     ; F282
    ROL $05                     ; F284
    ASL $04                     ; F286
    ROL $05                     ; F288
    ASL $04                     ; F28A
    ROL $05                     ; F28C
    ASL $04                     ; F28E
    ROL $05                     ; F290
    LDA $04                     ; F292
    CLC                         ; F294
    ADC MapTileCol              ; F295
    STA $04                     ; F297
    LDA $05                     ; F299
    CLC                         ; F29B
    ADC #$7C                    ; F29C
    STA $05                     ; F29E
    PLA                         ; F2A0
    LDY #$00                    ; F2A1
    STA ($04),Y                 ; F2A3
    PLA                         ; F2A5
    LDY #$20                    ; F2A6
    STA ($04),Y                 ; F2A8
    RTS                         ; F2AA
; data region $05F2AB-$05F314 (unused): bank 02F $F2AB-$F314: the map-scrolling update itself: if $8B is $80, maps bank $98 and calls $F6BD, $F537, $F5D2 and ApplyMapScroll, then bank $85 and $F470, $F4AF, $F4D1, $F515, $F3A1, then adds the speeds $82/$83 to $90/$91 and $92/$93; RTS; only caller JSR at $E57F in the uncalled routine at $E57C
    .byte $A5,$8B,$C9,$00,$F0,$63,$C9,$FF,$F0,$5F,$C9,$80,$D0,$5B,$A5,$98
    .byte $85,$30,$20,$8A,$E1,$20,$BD,$F6,$20,$37,$F5,$20,$D2,$F5,$20,$15
    .byte $F3,$A5,$85,$85,$30,$20,$8A,$E1,$20,$70,$F4,$20,$AF,$F4,$20,$D1
    .byte $F4,$20,$15,$F5,$20,$A1,$F3,$A9,$00,$85,$01,$A5,$82,$10,$04,$A9
    .byte $FF,$85,$01,$A5,$90,$18,$65,$82,$85,$90,$A5,$91,$65,$01,$85,$91
    .byte $A9,$00,$85,$01,$A5,$83,$10,$04,$A9,$FF,$85,$01,$A5,$92,$18,$65
    .byte $83,$85,$92,$A5,$93,$65,$01,$85,$93,$60
ApplyMapScroll:
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F315
    AND #$01                    ; F317
    BEQ LF335                   ; F319
    LDA MapSpeedX               ; F31B
    CMP #$80                    ; F31D
    BCS LF335                   ; F31F
    LDA ScrollX                 ; F321
    CLC                         ; F323
    ADC MapSpeedX               ; F324
    STA ScrollX                 ; F326
    LSR A                       ; F328
    LSR A                       ; F329
    LSR A                       ; F32A
    CMP CamTileCol              ; F32B
    BEQ LF335                   ; F32D
    LDA MapScrollRequest        ; F32F
    ORA #$01                    ; F331
    STA MapScrollRequest        ; F333
LF335:
    LDA MapScrollFlags          ; F335
    AND #$02                    ; F337
    BEQ LF355                   ; F339
    LDA MapSpeedX               ; F33B
    CMP #$80                    ; F33D
    BCC LF355                   ; F33F
    LDA ScrollX                 ; F341
    CLC                         ; F343
    ADC MapSpeedX               ; F344
    STA ScrollX                 ; F346
    LSR A                       ; F348
    LSR A                       ; F349
    LSR A                       ; F34A
    CMP CamTileCol              ; F34B
    BEQ LF355                   ; F34D
    LDA MapScrollRequest        ; F34F
    ORA #$02                    ; F351
    STA MapScrollRequest        ; F353
LF355:
    LDA MapScrollFlags          ; F355
    AND #$04                    ; F357
    BEQ LF37B                   ; F359
    LDA MapSpeedY               ; F35B
    CMP #$80                    ; F35D
    BCS LF37B                   ; F35F
    LDA ScrollY                 ; F361
    CLC                         ; F363
    ADC MapSpeedY               ; F364
    CMP #$F0                    ; F366
    BCC LF36C                   ; F368
    LDA #$00                    ; F36A
LF36C:
    STA ScrollY                 ; F36C
    LSR A                       ; F36E
    LSR A                       ; F36F
    LSR A                       ; F370
    CMP CamTileRow              ; F371
    BEQ LF37B                   ; F373
    LDA MapScrollRequest        ; F375
    ORA #$04                    ; F377
    STA MapScrollRequest        ; F379
LF37B:
    LDA MapScrollFlags          ; F37B
    AND #$08                    ; F37D
    BEQ LF3A0                   ; F37F
    LDA MapSpeedY               ; F381
    CMP #$80                    ; F383
    BCC LF3A0                   ; F385
    LDA ScrollY                 ; F387
    CLC                         ; F389
    ADC MapSpeedY               ; F38A
    BCS LF391                   ; F38C
    SEC                         ; F38E
    SBC #$10                    ; F38F
LF391:
    STA ScrollY                 ; F391
    LSR A                       ; F393
    LSR A                       ; F394
    LSR A                       ; F395
    CMP CamTileRow              ; F396
    BEQ LF3A0                   ; F398
    LDA MapScrollRequest        ; F39A
    ORA #$08                    ; F39C
    STA MapScrollRequest        ; F39E
LF3A0:
    RTS                         ; F3A0
; data region $05F3A1-$05F4B4 (unused): bank 02F $F3A1-$F4B4: the routines $F3A1 (steps the map counters $62/$63/$66/$67/$6A/$6B by the direction bits of $8B, wrapping at $72/$73), $F470 (bit 0: next column to $64-$6D, BuildMapColumn) and the start of $F4AF (bit 1), each called only by $F2AB; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $A5,$8B,$29,$01,$F0,$2A,$E6,$6B,$A5,$6B,$29,$1F,$85,$6B,$29,$01
    .byte $D0,$1E,$E6,$67,$A5,$67,$C9,$10,$90,$16,$A9,$00,$85,$67,$E6,$63
    .byte $A5,$99,$29,$40,$F0,$0A,$A5,$63,$C5,$73,$D0,$04,$A9,$00,$85,$63
    .byte $A5,$8B,$29,$02,$F0,$2D,$C6,$6B,$A5,$6B,$29,$1F,$85,$6B,$29,$01
    .byte $F0,$21,$C6,$67,$A5,$67,$C9,$FF,$90,$19,$A9,$0F,$85,$67,$C6,$63
    .byte $A5,$99,$29,$40,$F0,$0D,$A5,$63,$C9,$FF,$D0,$07,$A5,$73,$38,$E9
    .byte $01,$85,$63,$A5,$8B,$29,$04,$F0,$2E,$E6,$6A,$A5,$6A,$C9,$1E,$D0
    .byte $02,$A9,$00,$85,$6A,$29,$01,$D0,$1E,$E6,$66,$A5,$66,$C9,$10,$90
    .byte $16,$A9,$00,$85,$66,$E6,$62,$A5,$99,$29,$80,$F0,$0A,$A5,$62,$C5
    .byte $72,$D0,$04,$A9,$00,$85,$62,$A5,$8B,$29,$08,$F0,$31,$C6,$6A,$A5
    .byte $6A,$C9,$FF,$D0,$02,$A9,$1D,$85,$6A,$29,$01,$F0,$21,$C6,$66,$A5
    .byte $66,$C9,$FF,$90,$19,$A9,$0F,$85,$66,$C6,$62,$A5,$99,$29,$80,$F0
    .byte $0D,$A5,$62,$C9,$FF,$D0,$07,$A5,$72,$38,$E9,$01,$85,$62,$60,$A5
    .byte $8B,$29,$01,$F0,$38,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85
    .byte $68,$A5,$67,$18,$69,$10,$C9,$10,$90,$11,$E6,$65,$48,$A5,$65,$C5
    .byte $73,$D0,$04,$A9,$00,$85,$65,$68,$38,$E9,$10,$85,$69,$A5,$6A,$85
    .byte $6C,$A5,$6B,$18,$69,$20,$29,$1F,$85,$6D,$20,$8F,$F0,$60,$A5,$8B
    .byte $29,$02,$F0,$1B,$A5,$62,$85,$64,$A5,$63,$85,$65,$A5,$66,$85,$68
    .byte $A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5,$6B,$85,$6D,$20
; data region $05F4CE-$05F51A (unused): bank 02F $F4CE-$F51A: the end of $F4AF (JSR BuildMapColumn / RTS), the routine $F4D1 (bit 2: next row, BuildMapRow) and the start of $F515 (bit 3), each called only by $F2AB; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $8F,$F0,$60,$A5,$8B,$29,$04,$F0,$3D,$A5,$62,$85,$64,$A5,$63,$85
    .byte $65,$A5,$66,$18,$69,$0F,$C9,$10,$90,$11,$E6,$64,$48,$A5,$64,$C5
    .byte $72,$D0,$04,$A9,$00,$85,$64,$68,$38,$E9,$10,$85,$68,$A5,$67,$85
    .byte $69,$A5,$6A,$18,$69,$1E,$C9,$1E,$90,$03,$38,$E9,$1E,$85,$6C,$A5
    .byte $6B,$85,$6D,$20,$D4,$EF,$60,$A5,$8B,$29,$08,$F0,$1B,$A5,$62,$85
    .byte $64,$A5,$63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69,$A5,$6A,$85
    .byte $6C,$A5,$6B,$85,$6D,$20
; data region $05F534-$05F5BD (unused): bank 02F $F534-$F5BD: the end of $F515 (JSR BuildMapRow / RTS) and the routine $F537 (with $99 bit 6 clear, zeroes the vertical speed $83 at the map's edge, using $F71A and the flags $84; with bit 7 clear the same for $82 with $F756), called only by $F2AB; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $D4,$EF,$60,$A5,$99,$29,$40,$D0,$3D,$A5,$83,$C9,$80,$B0,$19,$A9
    .byte $10,$85,$0F,$20,$1A,$F7,$90,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84
    .byte $29,$01,$D0,$04,$A9,$00,$85,$83,$A5,$83,$C9,$80,$90,$18,$A5,$63
    .byte $D0,$14,$A5,$67,$D0,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$84,$29,$02
    .byte $D0,$04,$A9,$00,$85,$83,$A5,$99,$29,$80,$D0,$3D,$A5,$82,$C9,$80
    .byte $B0,$19,$A9,$0F,$85,$0F,$20,$56,$F7,$90,$10,$A5,$1B,$29,$0F,$F0
    .byte $06,$A5,$84,$29,$04,$D0,$04,$A9,$00,$85,$82,$A5,$82,$C9,$80,$90
    .byte $18,$A5,$62,$D0,$14,$A5,$66,$D0,$10,$A5,$1B,$29,$0F,$F0,$06,$A5
    .byte $84,$29,$08,$D0,$04,$A9,$00,$85,$82,$60
GetMapScreenInfo:
    LDA MapScreenRow            ; F5BE
    STA $00                     ; F5C0
    LDA MapWidth                ; F5C2
    STA $01                     ; F5C4
    JSR Multiply8x8             ; F5C6
    LDA $02                     ; F5C9
    CLC                         ; F5CB
    ADC MapScreenCol            ; F5CC
    TAY                         ; F5CE
    LDA (MapScreenInfoTable),Y  ; F5CF
    RTS                         ; F5D1
; data region $05F5D2-$05F6BC (unused): bank 02F $F5D2-$F6BC: routine $F5D2 (edge checks with $F71A, $F756 and GetMapScreenInfo, adjusting the speeds $82/$83), called only by $F2AB; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $A5,$99,$29,$40,$D0,$6F,$A5,$83,$C9,$80,$B0,$33,$A5,$6D,$29,$01
    .byte $F0,$2D,$A5,$1A,$18,$65,$83,$4A,$4A,$4A,$C5,$6D,$F0,$21,$A9,$11
    .byte $85,$0F,$20,$1A,$F7,$B0,$0F,$A5,$69,$C9,$0F,$90,$12,$E6,$65,$20
    .byte $BE,$F5,$29,$01,$D0,$09,$A9,$08,$38,$E5,$1A,$29,$07,$85,$83,$A5
    .byte $83,$C9,$80,$90,$30,$A5,$6D,$29,$01,$D0,$2A,$A5,$1A,$18,$65,$83
    .byte $4A,$4A,$4A,$C5,$6D,$F0,$1E,$A5,$65,$05,$69,$F0,$0D,$A5,$69,$D0
    .byte $14,$C6,$65,$20,$BE,$F5,$29,$02,$D0,$0B,$A5,$1A,$29,$07,$49,$FF
    .byte $18,$69,$01,$85,$83,$A5,$99,$29,$80,$D0,$6F,$A5,$82,$C9,$80,$B0
    .byte $33,$A5,$6C,$29,$01,$F0,$2D,$A5,$1B,$18,$65,$82,$4A,$4A,$4A,$C5
    .byte $6C,$F0,$21,$A9,$10,$85,$0F,$20,$56,$F7,$B0,$0F,$A5,$68,$C9,$0E
    .byte $90,$12,$E6,$64,$20,$BE,$F5,$29,$04,$D0,$09,$A9,$08,$38,$E5,$1B
    .byte $29,$07,$85,$82,$A5,$82,$C9,$80,$90,$30,$A5,$6C,$29,$01,$D0,$2A
    .byte $A5,$1B,$18,$65,$82,$4A,$4A,$4A,$C5,$6C,$F0,$1E,$A5,$64,$05,$68
    .byte $F0,$0D,$A5,$68,$D0,$14,$C6,$64,$20,$BE,$F5,$29,$08,$D0,$0B,$A5
    .byte $1B,$29,$07,$49,$FF,$18,$69,$01,$85,$82,$60,$A5,$62,$85,$64,$A5
    .byte $63,$85,$65,$A5,$66,$85,$68,$A5,$67,$85,$69,$A5,$6A,$85,$6C,$A5
    .byte $6B,$85,$6D
; data region $05F6D5-$05F71B (unused): bank 02F $F6D5-$F71B: the rest of routine $F6BD (copies the map position $62-$6B to $64-$6D and, on cell boundaries, sets the edge flags $84 from GetMapScreenInfo) and the start of $F71A, called only by $F2AB and by $F537/$F5D2; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $A5,$84,$29,$80,$D0,$3E,$A5,$68,$D0,$1B,$A5,$6C,$29,$01,$D0,$15
    .byte $A5,$1B,$29,$07,$D0,$0F,$A5,$84,$29,$03,$85,$84,$20,$BE,$F5,$29
    .byte $0C,$05,$84,$85,$84,$A5,$69,$D0,$1B,$A5,$6D,$29,$01,$D0,$15,$A5
    .byte $1A,$29,$07,$D0,$0F,$A5,$84,$29,$0C,$85,$84,$20,$BE,$F5,$29,$03
    .byte $05,$84,$85,$84,$60,$A5,$63,$85,$00,$A9,$00,$85,$01,$06,$00,$26
    .byte $01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18
    .byte $65
; data region $05F736-$05F736 (unused): bank 02F $F736: the operand $67 of ADC $67 in the routine $F71A ($63 * 16 + $67 + $0F - $94/$95), called only by $F537/$F5D2; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $67,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $05F750-$05F757 (unused): bank 02F $F750-$F757: the end of $F71A (SBC $94 / LDA $01 / SBC $95 / RTS) and the start of $F756 (LDA $62 / STA $00), called only by $F537/$F5D2; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $94,$A5,$01,$E5,$95,$60,$A5,$62,$85,$00,$A9,$00,$85,$01,$06,$00
    .byte $26,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26,$01,$A5,$00
    .byte $18,$65
; data region $05F772-$05F772 (unused): bank 02F $F772: the operand $66 of ADC $66 in the routine $F756 ($62 * 16 + $66 + $0F - $74/$75), called only by $F537/$F5D2; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $66,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $05F78C-$05F790 (unused): bank 02F $F78C-$F790: the end of $F756 (SBC $74 / LDA $01 / SBC $75 / RTS), called only by $F537/$F5D2; part of the map-scrolling update at $F2AB, which nothing in Fungi runs: its only caller is JSR $F2AB at $E57F in the routine at $E57C, which nothing calls
    .byte $74,$A5,$01,$E5,$75,$60
SetMetatileAttribute:
    LDA MapTileRow              ; F792
    AND #$1C                    ; F794
    ASL A                       ; F796
    ASL A                       ; F797
    ASL A                       ; F798
    ORA MapTileCol              ; F799
    LSR A                       ; F79B
    LSR A                       ; F79C
    TAX                         ; F79D
    LDA MapTileCol              ; F79E
    AND #$02                    ; F7A0
    LSR A                       ; F7A2
    LSR A                       ; F7A3
    PHP                         ; F7A4
    LDA MapTileRow              ; F7A5
    AND #$02                    ; F7A7
    LSR A                       ; F7A9
    PLP                         ; F7AA
    ROL A                       ; F7AB
    ASL A                       ; F7AC
    ASL A                       ; F7AD
    LDY #$04                    ; F7AE
    CLC                         ; F7B0
    ADC ($04),Y                 ; F7B1
    TAY                         ; F7B3
    LDA AttrTableCopy,X         ; F7B4
    AND LF800,Y                 ; F7B7
    ORA LF7F0,Y                 ; F7BA
    STA AttrTableCopy,X         ; F7BD
    RTS                         ; F7C0
SetMetatileAttribute_2:
    LDA MapTileRow              ; F7C1
    AND #$1C                    ; F7C3
    ASL A                       ; F7C5
    ASL A                       ; F7C6
    ASL A                       ; F7C7
    ORA MapTileCol              ; F7C8
    LSR A                       ; F7CA
    LSR A                       ; F7CB
    TAX                         ; F7CC
    LDA MapTileCol              ; F7CD
    AND #$02                    ; F7CF
    LSR A                       ; F7D1
    LSR A                       ; F7D2
    PHP                         ; F7D3
    LDA MapTileRow              ; F7D4
    AND #$02                    ; F7D6
    LSR A                       ; F7D8
    PLP                         ; F7D9
    ROL A                       ; F7DA
    ASL A                       ; F7DB
    ASL A                       ; F7DC
    LDY #$04                    ; F7DD
    CLC                         ; F7DF
    ADC ($04),Y                 ; F7E0
    TAY                         ; F7E2
    LDA AttrTableCopy,X         ; F7E3
    AND LF800,Y                 ; F7E6
    ORA LF7F0,Y                 ; F7E9
    STA AttrTableCopy,X         ; F7EC
    RTS                         ; F7EF
LF7F0:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF800:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $05F810-$05F832 (unused): bank 02F $F810-$F832: start of a library map lookup nothing calls ($F810-$F87F: with bank $98, the screen of $13/$15 through ($7C), its metatile at $12/$14, and a byte of that metatile's 4-byte entry at ($80); returns it in A, bank restored)
    .byte $A5,$30,$48,$A5,$98,$85,$30,$20,$8A,$E1,$A5,$13,$85,$00,$A5,$73
    .byte $85,$01,$20,$80,$E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$7C,$85,$04
    .byte $C8,$B1,$7C,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65
; data region $05F859-$05F85F (unused): bank 02F $F859-$F85F: inside the uncalled map lookup at $F810 (ADC $80 / STA $04 / LDA $05 / ADC $81)
    .byte $80,$85,$04,$A5,$05,$65,$81,$85,$05,$A5,$12,$29,$08,$4A,$4A,$85
    .byte $0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68
    .byte $85,$30,$20,$8A,$E1,$98,$60,$A5,$30,$48,$A5
; data region $05F884-$05F8A2 (unused): bank 02F $F884-$F8A2: library map lookup at $F880 that nothing calls (with bank $85, the screen of $13/$15 through ($76) and its metatile number at $12/$14, returned in A); the rest is counted as a copy
    .byte $85,$85,$30,$20,$8A,$E1,$A5,$13,$85,$00,$A5,$73,$85,$01,$20,$80
    .byte $E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$76,$85,$04,$C8,$B1,$76,$85
    .byte $05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65,$0F
    .byte $A8,$B1,$04,$A8,$68,$85,$30,$20,$8A,$E1,$98,$60,$A5,$30,$48,$A5
; data region $05F8C4-$05F8E2 (unused): bank 02F $F8C4-$F8E2: start of a library map lookup at $F8C0 that nothing calls (as $F880, then a byte of the metatile's 5-byte entry at ($78), returned in A); the rest is counted as a copy
    .byte $85,$85,$30,$20,$8A,$E1,$A5,$13,$85,$00,$A5,$73,$85,$01,$20,$80
    .byte $E4,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$76,$85,$04,$C8,$B1,$76,$85
    .byte $05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65,$0F
    .byte $A8,$B1,$04,$85,$04,$85,$0F,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$A5,$04,$18,$65,$0F,$85,$04,$A5,$05,$69,$00,$85,$05
    .byte $A5,$04,$18,$65,$78,$85,$04,$A5,$05,$65,$79,$85,$05,$A5,$12,$29
    .byte $08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65,$0F,$A8
    .byte $B1,$04
; data region $05F936-$05F93E (unused): bank 02F $F936-$F93E: end of the uncalled map lookup at $F8C0 (LDA ($04),Y / TAY / PLA / STA $30 / JSR MapRom8000 / TYA / RTS)
    .byte $A8,$68,$85,$30,$20,$8A,$E1,$98,$60
; data region $05F93F-$05F9A0 (unused): bank 02F $F93F-$F9A0: library routine nothing calls: turns the position $12/$14 (plus $1B/$1A, minus scroll $90/$92) into a nametable address and appends it with flag $40 and the byte $0F to the PPU buffer at $0300 (index $2D); RTS at $F9A1
    .byte $A9,$00,$85,$0F,$A5,$12,$18,$65,$1B,$38,$E5,$90,$4A,$4A,$4A,$85
    .byte $12,$A5,$14,$18,$65,$1A,$38,$E5,$92,$4A,$4A,$4A,$85,$14,$A9,$00
    .byte $85,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12
    .byte $26,$13,$06,$12,$26,$13,$A5,$12,$18,$65,$14,$85,$12,$A5,$13,$18
    .byte $69,$20,$85,$13,$A6,$2D,$A5,$13,$9D,$00,$03,$E8,$A5,$12,$9D,$00
    .byte $03,$E8,$A9,$00,$09,$40,$9D,$00,$03,$E8,$A5,$0F,$9D,$00,$03,$E8
    .byte $86,$2D,$60
DrawObjects:
    LDA NMIFlag                 ; F9A2
    ORA #$20                    ; F9A4
    STA NMIFlag                 ; F9A6
    LDX #$00                    ; F9A8
    STX CurObjSlot              ; F9AA
LF9AC:
    LDX CurObjSlot              ; F9AC
    LDA $60B8,X                 ; F9AE
    AND #$C0                    ; F9B1
    BEQ LFA02                   ; F9B3
    LDA $6058,X                 ; F9B5
    CMP #$FF                    ; F9B8
    BEQ LFA02                   ; F9BA
    LDA $60C8,X                 ; F9BC
    AND #$80                    ; F9BF
    BNE LF9E3                   ; F9C1
    LDA $6020,X                 ; F9C3
    SEC                         ; F9C6
    SBC CameraY                 ; F9C7
    STA $6048,X                 ; F9C9
    LDA $6028,X                 ; F9CC
    SBC CameraY+1               ; F9CF
    BNE LFA02                   ; F9D1
    LDA $6038,X                 ; F9D3
    SEC                         ; F9D6
    SBC CameraX                 ; F9D7
    STA $6050,X                 ; F9D9
    LDA $6040,X                 ; F9DC
    SBC CameraX+1               ; F9DF
    BNE LFA02                   ; F9E1
LF9E3:
    LDA $6048,X                 ; F9E3
    STA SprDrawY                ; F9E6
    LDA $6050,X                 ; F9E8
    STA SprDrawX                ; F9EB
    LDA $6060,X                 ; F9ED
    STA SprDrawFlip             ; F9F0
    LDA $6160,X                 ; F9F2
    STA SprChrSetup             ; F9F5
    LDA $6158,X                 ; F9F7
    STA Addr8000Bank            ; F9FA
    JSR MapRom8000              ; F9FC
    JSR DrawObject              ; F9FF
LFA02:
    LDX CurObjSlot              ; FA02
    INX                         ; FA04
    STX CurObjSlot              ; FA05
    CPX #$08                    ; FA07
    BNE LF9AC                   ; FA09
    LDA NMIFlag                 ; FA0B
    AND #$DF                    ; FA0D
    STA NMIFlag                 ; FA0F
    RTS                         ; FA11
DrawObject:
    LDA $6058,X                 ; FA12
    ASL A                       ; FA15
    TAY                         ; FA16
    LDA $8001,Y                 ; FA17
    STA $04                     ; FA1A
    LDA $8002,Y                 ; FA1C
    STA $05                     ; FA1F
    BCC LFA2D                   ; FA21
    LDA $8101,Y                 ; FA23
    STA $04                     ; FA26
    LDA $8102,Y                 ; FA28
    STA $05                     ; FA2B
LFA2D:
    LDA $60E8,X                 ; FA2D
    AND #$80                    ; FA30
    BEQ LFA45                   ; FA32
    JSR SetObjectChrBanks       ; FA34
    JSR SetObjectPalettes       ; FA37
    JSR SetObjectHitbox         ; FA3A
    LDA $60E8,X                 ; FA3D
    AND #$7F                    ; FA40
    STA $60E8,X                 ; FA42
LFA45:
    JSR DrawSpriteRecord        ; FA45
    RTS                         ; FA48
SetObjectHitbox:
    LDY #$0A                    ; FA49
    LDA ($04),Y                 ; FA4B
    STA $6130,X                 ; FA4D
    INY                         ; FA50
    LDA ($04),Y                 ; FA51
    STA $6138,X                 ; FA53
    INY                         ; FA56
    LDA ($04),Y                 ; FA57
    STA $6140,X                 ; FA59
    INY                         ; FA5C
    LDA ($04),Y                 ; FA5D
    STA $6148,X                 ; FA5F
    INY                         ; FA62
    LDA ($04),Y                 ; FA63
    STA $61D0,X                 ; FA65
    INY                         ; FA68
    LDA ($04),Y                 ; FA69
    STA $61D8,X                 ; FA6B
    INY                         ; FA6E
    LDA ($04),Y                 ; FA6F
    STA $61E0,X                 ; FA71
    INY                         ; FA74
    LDA ($04),Y                 ; FA75
    STA $61E8,X                 ; FA77
    RTS                         ; FA7A
SetObjectChrBanks:
    LDY #$00                    ; FA7B
    LDA ($04),Y                 ; FA7D
    STA $00                     ; FA7F
    INY                         ; FA81
    LDA ($04),Y                 ; FA82
    STA $01                     ; FA84
SetSpriteChrBanks:
    LSR $01                     ; FA86
    ROR $00                     ; FA88
    LSR $01                     ; FA8A
    ROR $00                     ; FA8C
    LSR $01                     ; FA8E
    ROR $00                     ; FA90
    LSR $01                     ; FA92
    ROR $00                     ; FA94
    LSR $01                     ; FA96
    ROR $00                     ; FA98
    LSR $01                     ; FA9A
    ROR $00                     ; FA9C
    LDA Reg2010_Shadow          ; FA9E
    AND #$08                    ; FAA0
    BEQ LFAAF                   ; FAA2
    LDA LaunchChrBase           ; FAA4
    ASL A                       ; FAA6
    CLC                         ; FAA7
    ADC #$02                    ; FAA8
    CLC                         ; FAAA
    ADC $00                     ; FAAB
    STA $00                     ; FAAD
LFAAF:
    LDA Reg2010_Shadow          ; FAAF
    AND #$08                    ; FAB1
    BNE LFAC3                   ; FAB3
    LDA LaunchChrBase           ; FAB5
    ASL A                       ; FAB7
    CLC                         ; FAB8
    ADC #$02                    ; FAB9
    ASL A                       ; FABB
    ASL A                       ; FABC
    ASL A                       ; FABD
    CLC                         ; FABE
    ADC $00                     ; FABF
    STA $00                     ; FAC1
LFAC3:
    LDA SprChrSetup             ; FAC3
    AND #$07                    ; FAC5
    STA $01                     ; FAC7
    LDA SprChrSetup             ; FAC9
    AND #$F0                    ; FACB
    LSR A                       ; FACD
    LSR A                       ; FACE
    LSR A                       ; FACF
    LSR A                       ; FAD0
    LSR A                       ; FAD1
    LSR A                       ; FAD2
    TAY                         ; FAD3
LFAD4:
    LDA $00                     ; FAD4
    STA a:ChrBank1000,Y         ; FAD6
    INY                         ; FAD9
    TYA                         ; FADA
    AND #$03                    ; FADB
    TAY                         ; FADD
    INC $00                     ; FADE
    DEC $01                     ; FAE0
    BNE LFAD4                   ; FAE2
    RTS                         ; FAE4
SetObjectPalettes:
    LDX #$00                    ; FAE5
    LDY #$02                    ; FAE7
    STY $03                     ; FAE9
SetObjectPalettesNext:
    LDY $03                     ; FAEB
    LDA ($04),Y                 ; FAED
    STA $00                     ; FAEF
    INY                         ; FAF1
    LDA ($04),Y                 ; FAF2
    STA $01                     ; FAF4
    INY                         ; FAF6
    STY $03                     ; FAF7
    LDA $00                     ; FAF9
    ORA $01                     ; FAFB
    BNE LFB02                   ; FAFD
    JMP LFB91                   ; FAFF
LFB02:
    LDA $03                     ; FB02
    SEC                         ; FB04
    SBC #$04                    ; FB05
    ASL A                       ; FB07
    CLC                         ; FB08
    ADC #$10                    ; FB09
    TAX                         ; FB0B
    LDY #$00                    ; FB0C
    INY                         ; FB0E
    INX                         ; FB0F
    LDA ($00),Y                 ; FB10
    INY                         ; FB12
    STA PaletteBuffer,X         ; FB13
    INX                         ; FB16
    LDA ($00),Y                 ; FB17
    INY                         ; FB19
    STA PaletteBuffer,X         ; FB1A
    INX                         ; FB1D
    LDA ($00),Y                 ; FB1E
    INY                         ; FB20
    STA PaletteBuffer,X         ; FB21
    INX                         ; FB24
    TXA                         ; FB25
    SEC                         ; FB26
    SBC #$04                    ; FB27
    CLC                         ; FB29
    ADC #$20                    ; FB2A
    TAX                         ; FB2C
    LDA ($00),Y                 ; FB2D
    INY                         ; FB2F
    STA PaletteBuffer,X         ; FB30
    INX                         ; FB33
    LDA ($00),Y                 ; FB34
    INY                         ; FB36
    STA PaletteBuffer,X         ; FB37
    INX                         ; FB3A
    LDA ($00),Y                 ; FB3B
    INY                         ; FB3D
    STA PaletteBuffer,X         ; FB3E
    INX                         ; FB41
    LDA ($00),Y                 ; FB42
    INY                         ; FB44
    STA PaletteBuffer,X         ; FB45
    INX                         ; FB48
    TXA                         ; FB49
    SEC                         ; FB4A
    SBC #$04                    ; FB4B
    CLC                         ; FB4D
    ADC #$20                    ; FB4E
    TAX                         ; FB50
    LDA ($00),Y                 ; FB51
    INY                         ; FB53
    STA PaletteBuffer,X         ; FB54
    INX                         ; FB57
    LDA ($00),Y                 ; FB58
    INY                         ; FB5A
    STA PaletteBuffer,X         ; FB5B
    INX                         ; FB5E
    LDA ($00),Y                 ; FB5F
    INY                         ; FB61
    STA PaletteBuffer,X         ; FB62
    INX                         ; FB65
    LDA ($00),Y                 ; FB66
    INY                         ; FB68
    STA PaletteBuffer,X         ; FB69
    INX                         ; FB6C
    TXA                         ; FB6D
    SEC                         ; FB6E
    SBC #$04                    ; FB6F
    CLC                         ; FB71
    ADC #$20                    ; FB72
    TAX                         ; FB74
    LDA ($00),Y                 ; FB75
    INY                         ; FB77
    STA PaletteBuffer,X         ; FB78
    INX                         ; FB7B
    LDA ($00),Y                 ; FB7C
    INY                         ; FB7E
    STA PaletteBuffer,X         ; FB7F
    INX                         ; FB82
    LDA ($00),Y                 ; FB83
    INY                         ; FB85
    STA PaletteBuffer,X         ; FB86
    INX                         ; FB89
    LDA ($00),Y                 ; FB8A
    INY                         ; FB8C
    STA PaletteBuffer,X         ; FB8D
    INX                         ; FB90
LFB91:
    LDY $03                     ; FB91
    CPY #$0A                    ; FB93
    BEQ LFB9A                   ; FB95
    JMP SetObjectPalettesNext   ; FB97
LFB9A:
    LDX CurObjSlot              ; FB9A
    RTS                         ; FB9C
DrawSpriteRecord:
    LDY #$13                    ; FB9D
    LDA ($04),Y                 ; FB9F
    STA $06                     ; FBA1
    INY                         ; FBA3
LFBA4:
    LDX OAMRotate               ; FBA4
    LDA ($04),Y                 ; FBA6
    CLC                         ; FBA8
    ADC SprDrawY                ; FBA9
    STA OAMBuffer,X             ; FBAB
    INY                         ; FBAE
    LDA ($04),Y                 ; FBAF
    CLC                         ; FBB1
    ADC SprDrawX                ; FBB2
    STA OAMSprites+3,X          ; FBB4
    INY                         ; FBB7
    LDA SprChrSetup             ; FBB8
    AND #$F0                    ; FBBA
    CLC                         ; FBBC
    ADC ($04),Y                 ; FBBD
    STA OAMSprites+1,X          ; FBBF
    INY                         ; FBC2
    LDA SprDrawFlip             ; FBC3
    AND #$21                    ; FBC5
    EOR ($04),Y                 ; FBC7
    STA OAMSprites+2,X          ; FBC9
    INY                         ; FBCC
    LDA SprDrawX                ; FBCD
    SEC                         ; FBCF
    SBC OAMSprites+3,X          ; FBD0
    BCS LFBD7                   ; FBD3
    EOR #$FF                    ; FBD5
LFBD7:
    CMP #$80                    ; FBD7
    BCC LFBE0                   ; FBD9
    LDA #$F4                    ; FBDB
    STA OAMBuffer,X             ; FBDD
LFBE0:
    LDA OAMRotate               ; FBE0
    CLC                         ; FBE2
    ADC #$C4                    ; FBE3
    STA OAMRotate               ; FBE5
    DEC $06                     ; FBE7
    BNE LFBA4                   ; FBE9
    RTS                         ; FBEB
ClrACTFun:
    LDA #$F8                    ; FBEC
    STA OAMBuffer               ; FBEE
    STA OAMSprites+4            ; FBF1
    STA OAMSprites+8            ; FBF4
    STA OAMSprites+12           ; FBF7
    STA OAMSprites+16           ; FBFA
    STA OAMSprites+20           ; FBFD
    STA OAMSprites+24           ; FC00
    STA OAMSprites+28           ; FC03
    STA OAMSprites+32           ; FC06
    STA OAMSprites+36           ; FC09
    STA OAMSprites+40           ; FC0C
    STA OAMSprites+44           ; FC0F
    STA OAMSprites+48           ; FC12
    STA OAMSprites+52           ; FC15
    STA OAMSprites+56           ; FC18
    STA OAMSprites+60           ; FC1B
    STA OAMSprites+64           ; FC1E
    STA OAMSprites+68           ; FC21
    STA OAMSprites+72           ; FC24
    STA OAMSprites+76           ; FC27
    STA OAMSprites+80           ; FC2A
    STA OAMSprites+84           ; FC2D
    STA OAMSprites+88           ; FC30
    STA OAMSprites+92           ; FC33
    STA OAMSprites+96           ; FC36
    STA OAMSprites+100          ; FC39
    STA OAMSprites+104          ; FC3C
    STA OAMSprites+108          ; FC3F
    STA OAMSprites+112          ; FC42
    STA OAMSprites+116          ; FC45
    STA OAMSprites+120          ; FC48
    STA OAMSprites+124          ; FC4B
    STA OAMSprites+128          ; FC4E
    STA OAMSprites+132          ; FC51
    STA OAMSprites+136          ; FC54
    STA OAMSprites+140          ; FC57
    STA OAMSprites+144          ; FC5A
    STA OAMSprites+148          ; FC5D
    STA OAMSprites+152          ; FC60
    STA OAMSprites+156          ; FC63
    STA OAMSprites+160          ; FC66
    STA OAMSprites+164          ; FC69
    STA OAMSprites+168          ; FC6C
    STA OAMSprites+172          ; FC6F
    STA OAMSprites+176          ; FC72
    STA OAMSprites+180          ; FC75
    STA OAMSprites+184          ; FC78
    STA OAMSprites+188          ; FC7B
    STA OAMSprites+192          ; FC7E
    STA OAMSprites+196          ; FC81
    STA OAMSprites+200          ; FC84
    STA OAMSprites+204          ; FC87
    STA OAMSprites+208          ; FC8A
    STA OAMSprites+212          ; FC8D
    STA OAMSprites+216          ; FC90
    STA OAMSprites+220          ; FC93
    STA OAMSprites+224          ; FC96
    STA OAMSprites+228          ; FC99
    STA OAMSprites+232          ; FC9C
    STA OAMSprites+236          ; FC9F
    STA OAMSprites+240          ; FCA2
    STA OAMSprites+244          ; FCA5
    STA OAMSprites+248          ; FCA8
    STA OAMSprites+252          ; FCAB
    LDA OAMRotate               ; FCAE
    CLC                         ; FCB0
    ADC #$4C                    ; FCB1
    STA OAMRotate               ; FCB3
    RTS                         ; FCB5
DrawSpriteByIndex:
    ASL A                       ; FCB6
    TAY                         ; FCB7
    LDA B026_8001,Y             ; FCB8
    STA $04                     ; FCBB
    LDA B026_8001+1,Y           ; FCBD
    STA $05                     ; FCC0
    BCC LFCCE                   ; FCC2
    LDA B026_8101,Y             ; FCC4
    STA $04                     ; FCC7
    LDA B026_8102,Y             ; FCC9
    STA $05                     ; FCCC
LFCCE:
    JSR DrawSpriteRecord        ; FCCE
    RTS                         ; FCD1
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FCD2
    JSR LoadPaletteBlock1       ; FCD5
    JSR LoadPaletteBlock2       ; FCD8
    JSR LoadPaletteBlock3       ; FCDB
    RTS                         ; FCDE
LoadPaletteBlock0:
    LDY #$00                    ; FCDF
    LDX #$00                    ; FCE1
    JSR CopyPaletteBlock        ; FCE3
    RTS                         ; FCE6
LoadPaletteBlock1:
    LDY #$10                    ; FCE7
    LDX #$04                    ; FCE9
    JSR CopyPaletteBlock        ; FCEB
    RTS                         ; FCEE
LoadPaletteBlock2:
    LDY #$20                    ; FCEF
    LDX #$08                    ; FCF1
    JSR CopyPaletteBlock        ; FCF3
    RTS                         ; FCF6
LoadPaletteBlock3:
    LDY #$30                    ; FCF7
    LDX #$0C                    ; FCF9
    JSR CopyPaletteBlock        ; FCFB
    RTS                         ; FCFE
CopyPaletteBlock:
    LDA ($04),Y                 ; FCFF
    STA PaletteBytes+16,X       ; FD01
    INY                         ; FD04
    LDA ($04),Y                 ; FD05
    STA PaletteBytes+17,X       ; FD07
    INY                         ; FD0A
    LDA ($04),Y                 ; FD0B
    STA PaletteBytes+18,X       ; FD0D
    INY                         ; FD10
    LDA ($04),Y                 ; FD11
    STA PaletteBytes+19,X       ; FD13
    INY                         ; FD16
    LDA ($04),Y                 ; FD17
    STA PaletteBytes+48,X       ; FD19
    INY                         ; FD1C
    LDA ($04),Y                 ; FD1D
    STA PaletteBytes+49,X       ; FD1F
    INY                         ; FD22
    LDA ($04),Y                 ; FD23
    STA PaletteBytes+50,X       ; FD25
    INY                         ; FD28
    LDA ($04),Y                 ; FD29
    STA PaletteBytes+51,X       ; FD2B
    INY                         ; FD2E
    LDA ($04),Y                 ; FD2F
    STA PaletteBytes+80,X       ; FD31
    INY                         ; FD34
    LDA ($04),Y                 ; FD35
    STA PaletteBytes+81,X       ; FD37
    INY                         ; FD3A
    LDA ($04),Y                 ; FD3B
    STA PaletteBytes+82,X       ; FD3D
    INY                         ; FD40
    LDA ($04),Y                 ; FD41
    STA PaletteBytes+83,X       ; FD43
    INY                         ; FD46
    LDA ($04),Y                 ; FD47
    STA PaletteBytes+112,X      ; FD49
    INY                         ; FD4C
    LDA ($04),Y                 ; FD4D
    STA PaletteBytes+113,X      ; FD4F
    INY                         ; FD52
    LDA ($04),Y                 ; FD53
    STA PaletteBytes+114,X      ; FD55
    INY                         ; FD58
    LDA ($04),Y                 ; FD59
    STA PaletteBytes+115,X      ; FD5B
    LDA PaletteBuffer,X         ; FD5E
    STA PaletteBytes+16,X       ; FD61
    RTS                         ; FD64
ProMain:
    CLD                         ; FD65
    SEI                         ; FD66
    LDX #$FF                    ; FD67
    TXS                         ; FD69
    LDA #$00                    ; FD6A
    STA PPUCTRL                 ; FD6C
    STA PPUMASK                 ; FD6F
    STA PPUSCROLL               ; FD72
    STA PPUSCROLL               ; FD75
    STA VT_TIMER_IRQOFF         ; FD78
    LDX #$02                    ; FD7B
LFD7D:
    BIT PPUSTATUS               ; FD7D
    BPL LFD7D                   ; FD80
LFD82:
    BIT PPUSTATUS               ; FD82
    BMI LFD82                   ; FD85
    DEX                         ; FD87
    BNE LFD7D                   ; FD88
    LDA #$C0                    ; FD8A
    STA JOY2                    ; FD8C
    LDX #$00                    ; FD8F
    LDA #$3F                    ; FD91
    STA PPUADDR                 ; FD93
    LDA #$00                    ; FD96
    STA PPUADDR                 ; FD98
LFD9B:
    LDA #$3F                    ; FD9B
    STA PPUDATA                 ; FD9D
    DEX                         ; FDA0
    BNE LFD9B                   ; FDA1
    LDA #$20                    ; FDA3
    STA PPUADDR                 ; FDA5
    LDA #$00                    ; FDA8
    STA PPUADDR                 ; FDAA
    LDX #$00                    ; FDAD
    LDY #$00                    ; FDAF
LFDB1:
    LDA #$00                    ; FDB1
    STA PPUDATA                 ; FDB3
    INY                         ; FDB6
    BNE LFDB1                   ; FDB7
    INX                         ; FDB9
    CPX #$10                    ; FDBA
    BNE LFDB1                   ; FDBC
    LDA #$00                    ; FDBE
    LDX #$00                    ; FDC0
LFDC2:
    STA $00,X                   ; FDC2
    STA OAMBuffer,X             ; FDC4
    STA VramQueue,X             ; FDC7
    STA PaletteBuffer,X         ; FDCA
    STA SndMuteRequest,X        ; FDCD
    STA SlotFuseTimer,X         ; FDD0
    STA $0700,X                 ; FDD3
    INX                         ; FDD6
    BNE LFDC2                   ; FDD7
    LDA MenuArg2018             ; FDD9
    STA Reg2018_Shadow          ; FDDC
    LDA MenuArgChrBase          ; FDDE
    STA LaunchChrBase           ; FDE1
    LDA MenuArgSubGame          ; FDE3
    STA LaunchSubGame           ; FDE6
    LDA #$00                    ; FDE8
    STA SND_CHN                 ; FDEA
    LDA #<NMIAPPFun             ; FDED
    STA NMIFunPtr               ; FDEF
    LDA #>NMIAPPFun             ; FDF1
    STA NMIFunPtrHi             ; FDF3
    LDA #<LFEEA                 ; FDF5
    STA IRQFunPtr               ; FDF7
    LDA #>LFEEA                 ; FDF9
    STA IRQFunPtrHi             ; FDFB
    LDA #$00                    ; FDFD
    STA IRQEnable               ; FDFF
    LDA #$FF                    ; FE01
    STA PortC000Val             ; FE03
    LDA #$80                    ; FE05
    STA PPUCTRL                 ; FE07
    LDA #$1E                    ; FE0A
    STA PPUMASK                 ; FE0C
    CLI                         ; FE0F
MainLoop:
    LDA #$80                    ; FE10
    STA NMIFlag                 ; FE12
    LDA #$88                    ; FE14
    STA PPUCTRL_Shadow          ; FE16
    LDA #$00                    ; FE18
    STA PPUMASK_Shadow          ; FE1A
    LDA #$FE                    ; FE1C
    STA SndRequest              ; FE1E
    JSR ClrACTFun               ; FE21
    JSR JmpBiosKeyFun           ; FE24
    JSR RunGame                 ; FE27
    LDA NMIFlag                 ; FE2A
    AND #$7F                    ; FE2C
    STA NMIFlag                 ; FE2E
    JSR WaitNMI                 ; FE30
    JMP MainLoop                ; FE33
NMI:
    PHP                         ; FE36
    PHA                         ; FE37
    TXA                         ; FE38
    PHA                         ; FE39
    TYA                         ; FE3A
    PHA                         ; FE3B
    JSR JmpNMIFunPtr            ; FE3C
    LDA Addr8000Bank            ; FE3F
    PHA                         ; FE41
    LDA #$0C                    ; FE42
    STA Addr8000Bank            ; FE44
    JSR MapRom8000              ; FE46
    JSR UpdateSound             ; FE49
    PLA                         ; FE4C
    STA Addr8000Bank            ; FE4D
    JSR MapRom8000              ; FE4F
    PLA                         ; FE52
    TAY                         ; FE53
    PLA                         ; FE54
    TAX                         ; FE55
    PLA                         ; FE56
    PLP                         ; FE57
    RTI                         ; FE58
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE59
; data region $05FE5C-$05FE5C (unused): bank 02F $FE5C: RTS after JMP (NMIFunPtr) at $FE59; no branch or jump reaches it
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FE5D
    LDA #$00                    ; FE60
    STA NmiClearedBytes         ; FE62
    STA NmiClearedBytes+1       ; FE64
    STA NmiClearedBytes+2       ; FE66
    JSR RestartIrqTimer         ; FE68
    LDA PPUCTRL_Shadow          ; FE6B
    AND #$7F                    ; FE6D
    STA PPUCTRL                 ; FE6F
    LDA PPUMASK_Shadow          ; FE72
    AND #$E7                    ; FE74
    STA PPUMASK                 ; FE76
    LDA NMIFlag                 ; FE79
    AND #$80                    ; FE7B
    BNE LFEB0                   ; FE7D
    LDA FrameCounter            ; FE7F
    CLC                         ; FE81
    ADC #$01                    ; FE82
    STA FrameCounter            ; FE84
    LDA FrameCounterMid         ; FE86
    ADC #$00                    ; FE88
    STA FrameCounterMid         ; FE8A
    LDA FrameCounterHi          ; FE8C
    ADC #$00                    ; FE8E
    STA FrameCounterHi          ; FE90
    JSR WriteChrBanks           ; FE92
    JSR UploadMapRow            ; FE95
    JSR UploadMapColumn         ; FE98
    JSR FlushVramQueue          ; FE9B
    JSR UploadPalette           ; FE9E
    LDA #$00                    ; FEA1
    STA VT_DMACTRL              ; FEA3
    LDA #$00                    ; FEA6
    STA OAMADDR                 ; FEA8
    LDA #$02                    ; FEAB
    STA OAMDMA                  ; FEAD
LFEB0:
    LDA ScrollX                 ; FEB0
    STA PPUSCROLL               ; FEB2
    LDA ScrollY                 ; FEB5
    STA PPUSCROLL               ; FEB7
    LDA Reg4106_Shadow          ; FEBA
    STA VT_4106                 ; FEBC
    LDA Reg2010_Shadow          ; FEBF
    STA VT_GFXCTRL1             ; FEC1
    LDA Reg2018_Shadow          ; FEC4
    STA VT_CHR_VA18             ; FEC6
    LDA PPUCTRL_Shadow          ; FEC9
    ORA #$80                    ; FECB
    STA PPUCTRL                 ; FECD
    LDA PPUMASK_Shadow          ; FED0
    STA PPUMASK                 ; FED2
    RTS                         ; FED5
IRQ:
    PHP                         ; FED6
    PHA                         ; FED7
    TXA                         ; FED8
    PHA                         ; FED9
    TYA                         ; FEDA
    PHA                         ; FEDB
    JSR JmpIRQFunPtr            ; FEDC
    PLA                         ; FEDF
    TAY                         ; FEE0
    PLA                         ; FEE1
    TAX                         ; FEE2
    PLA                         ; FEE3
    PLP                         ; FEE4
    RTI                         ; FEE5
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FEE6
    .byte $60
LFEEA:
    LDY #$0A                    ; FEEA
LFEEC:
    DEY                         ; FEEC
    BNE LFEEC                   ; FEED
    LDA #$00                    ; FEEF
    STA VT_TIMER_IRQOFF         ; FEF1
    LDA IrqPpuAddrHi            ; FEF4
    STA PPUADDR                 ; FEF6
    LDA IrqPpuAddrLo            ; FEF9
    STA PPUADDR                 ; FEFB
    LDA IrqScrollX              ; FEFE
    STA PPUSCROLL               ; FF00
    LDA IrqScrollY              ; FF03
    STA PPUSCROLL               ; FF05
    LDA IrqPPUCTRL              ; FF08
    STA PPUCTRL                 ; FF0A
    LDA IrqPPUMASK              ; FF0D
    STA PPUMASK                 ; FF0F
    RTS                         ; FF12
LFF13:
; data region $05FF13-$05FF13 (table): bank 02F $FF13: the first of the six register values ($00 $00 $00 $00 $08 $00 at $FF13-$FF18) that ReturnToMenu ($FF19) pushes for its RAM stub: LDA $FF13,Y at $FF5B with Y = 0 (LDY #$00 at $FF19, Y unchanged up to there); the other five are read by LDA $FF14,Y-$FF18,Y at $FF5F-$FF6F. No recording ran ReturnToMenu
    .byte $00
LFF14:
    .byte $00
LFF15:
    .byte $00
LFF16:
    .byte $00
LFF17:
    .byte $08
LFF18:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FF19
    CLD                         ; FF1B
    SEI                         ; FF1C
    LDX #$FF                    ; FF1D
    TXS                         ; FF1F
    LDA #$00                    ; FF20
    STA PPUCTRL                 ; FF22
    STA PPUMASK                 ; FF25
    STA PPUSCROLL               ; FF28
    STA PPUSCROLL               ; FF2B
    STA VT_TIMER_IRQOFF         ; FF2E
    LDA #$00                    ; FF31
    STA SND_CHN                 ; FF33
    LDA #$C0                    ; FF36
    STA JOY2                    ; FF38
LFF3B:
    LDA PPUSTATUS               ; FF3B
    BMI LFF3B                   ; FF3E
LFF40:
    LDA PPUSTATUS               ; FF40
    BPL LFF40                   ; FF43
    LDA #$3F                    ; FF45
    STA PPUADDR                 ; FF47
    LDA #$00                    ; FF4A
    STA PPUADDR                 ; FF4C
    LDX #$FF                    ; FF4F
LFF51:
    LDA #$3F                    ; FF51
    STA PPUDATA                 ; FF53
    DEX                         ; FF56
    BPL LFF51                   ; FF57
    TYA                         ; FF59
    PHA                         ; FF5A
    LDA LFF13,Y                 ; FF5B
    PHA                         ; FF5E
    LDA LFF14,Y                 ; FF5F
    PHA                         ; FF62
    LDA LFF15,Y                 ; FF63
    PHA                         ; FF66
    LDA LFF16,Y                 ; FF67
    PHA                         ; FF6A
    LDA LFF17,Y                 ; FF6B
    PHA                         ; FF6E
    LDA LFF18,Y                 ; FF6F
    PHA                         ; FF72
    LDX #$00                    ; FF73
LFF75:
    LDA LFF87,X                 ; FF75
    STA MapRowStrip,X           ; FF78
    INX                         ; FF7B
    TXA                         ; FF7C
    CLC                         ; FF7D
    ADC #$87                    ; FF7E
    CMP #$B3                    ; FF80
    BNE LFF75                   ; FF82
    JMP MapRowStrip             ; FF84
LFF87:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
