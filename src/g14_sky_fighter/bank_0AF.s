; Sky Fighter -- bank $0AF, file $15E000-$15FFFF, CPU $E000-$FFFF
; code 6938 bytes, CPU data 554, graphics 64, untouched 4191
.segment "BANK_0AF"

; data region $15E000-$15E027 (unused): bank number byte $0F (the bank's place in the program block, $0AF - $A0), then five small library routines that nothing calls: a byte stack at $0600 with pointer $0D (init $0D = $FF; push/pull with X; push/pull with Y), each ending RTS; the same bytes start the fixed bank of almost every game in the ROM; no operand, word or immediate pair gives $E000-$E027 in banks 0AC-0AF (the one word hit, $E00F at $94F7, is the AND #$0F / CPX operand pair)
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
; data region $15E17A-$15E189 (unused): never-run code from $E17A (after the RTS at $E179): STA $2E, RTS, LDA $2E, AND #$F0, CLC, ADC #$10, STA $2E, RTS, INC $2E, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives its entry points $E17A, $E17D, $E187 (the instructions after each RTS/JMP), and no decoded code branches into it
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
    JSR ReadPadsTwice           ; E1B5
    RTS                         ; E1B8
ReadPadsTwice:
    LDX #$00                    ; E1B9
    JSR ReadPadsRaw             ; E1BB
    LDX #$02                    ; E1BE
    JSR ReadPadsRaw             ; E1C0
    LDA $00                     ; E1C3
    CMP $02                     ; E1C5
    BNE ClearPads               ; E1C7
    LDA $01                     ; E1C9
    CMP $03                     ; E1CB
    BNE ClearPads               ; E1CD
    LDX #$00                    ; E1CF
    JSR UpdatePadEdges          ; E1D1
    INX                         ; E1D4
UpdatePadEdges:
    LDA $00,X                   ; E1D5
    STA $0F                     ; E1D7
    EOR PadHeld,X               ; E1D9
    AND $00,X                   ; E1DB
    STA PadPressed,X            ; E1DD
    LDA $0F                     ; E1DF
    STA PadHeld,X               ; E1E1
    RTS                         ; E1E3
ClearPads:
    LDA #$00                    ; E1E4
    STA PadHeld                 ; E1E6
    STA PadHeld2                ; E1E8
    STA PadPressed              ; E1EA
    STA PadPressed2             ; E1EC
    RTS                         ; E1EE
ReadPadsRaw:
    LDA #$01                    ; E1EF
    STA JOY1                    ; E1F1
    LDA #$00                    ; E1F4
    STA JOY1                    ; E1F6
    LDY #$08                    ; E1F9
LE1FB:
    LDA JOY1                    ; E1FB
    AND #$01                    ; E1FE
    STA $04                     ; E200
    LSR A                       ; E202
    ORA $04                     ; E203
    LSR A                       ; E205
    ROL $00,X                   ; E206
    LDA JOY2                    ; E208
    AND #$01                    ; E20B
    STA $05                     ; E20D
    LSR A                       ; E20F
    ORA $05                     ; E210
    LSR A                       ; E212
    ROL $01,X                   ; E213
    DEY                         ; E215
    BNE LE1FB                   ; E216
    RTS                         ; E218
LE219:
    RTS                         ; E219
UploadMapRow:
; $87 bit 4: copies the row strip to PPU address $88/$89 with +1 increment
    LDA MapScrollRequest        ; E21A
    AND #$10                    ; E21C
    BEQ LE219                   ; E21E
    LDA MapScrollRequest        ; E220
    AND #$EF                    ; E222
    STA MapScrollRequest        ; E224
    LDA PPUCTRL_Shadow          ; E226
    AND #$7F                    ; E228
    AND #$FB                    ; E22A
    STA PPUCTRL                 ; E22C
    TSX                         ; E22F
    STX NmiSavedSP              ; E230
    LDX #$FF                    ; E232
    TXS                         ; E234
    LDA MapRowPpuAddr+1         ; E235
    STA PPUADDR                 ; E237
    LDA MapRowPpuAddr           ; E23A
    STA PPUADDR                 ; E23C
    PLA                         ; E23F
    STA PPUDATA                 ; E240
    PLA                         ; E243
    STA PPUDATA                 ; E244
    PLA                         ; E247
    STA PPUDATA                 ; E248
    PLA                         ; E24B
    STA PPUDATA                 ; E24C
    PLA                         ; E24F
    STA PPUDATA                 ; E250
    PLA                         ; E253
    STA PPUDATA                 ; E254
    PLA                         ; E257
    STA PPUDATA                 ; E258
    PLA                         ; E25B
    STA PPUDATA                 ; E25C
    PLA                         ; E25F
    STA PPUDATA                 ; E260
    PLA                         ; E263
    STA PPUDATA                 ; E264
    PLA                         ; E267
    STA PPUDATA                 ; E268
    PLA                         ; E26B
    STA PPUDATA                 ; E26C
    PLA                         ; E26F
    STA PPUDATA                 ; E270
    PLA                         ; E273
    STA PPUDATA                 ; E274
    PLA                         ; E277
    STA PPUDATA                 ; E278
    PLA                         ; E27B
    STA PPUDATA                 ; E27C
    PLA                         ; E27F
    STA PPUDATA                 ; E280
    PLA                         ; E283
    STA PPUDATA                 ; E284
    PLA                         ; E287
    STA PPUDATA                 ; E288
    PLA                         ; E28B
    STA PPUDATA                 ; E28C
    PLA                         ; E28F
    STA PPUDATA                 ; E290
    PLA                         ; E293
    STA PPUDATA                 ; E294
    PLA                         ; E297
    STA PPUDATA                 ; E298
    PLA                         ; E29B
    STA PPUDATA                 ; E29C
    PLA                         ; E29F
    STA PPUDATA                 ; E2A0
    PLA                         ; E2A3
    STA PPUDATA                 ; E2A4
    PLA                         ; E2A7
    STA PPUDATA                 ; E2A8
    PLA                         ; E2AB
    STA PPUDATA                 ; E2AC
    PLA                         ; E2AF
    STA PPUDATA                 ; E2B0
    PLA                         ; E2B3
    STA PPUDATA                 ; E2B4
    PLA                         ; E2B7
    STA PPUDATA                 ; E2B8
    PLA                         ; E2BB
    STA PPUDATA                 ; E2BC
    LDX NmiSavedSP              ; E2BF
    TXS                         ; E2C1
    RTS                         ; E2C2
LE2C3:
    RTS                         ; E2C3
UploadMapColumn:
; $87 bit 5: copies the column strip to PPU address $8A/$8B with +32 increment
    LDA MapScrollRequest        ; E2C4
    AND #$20                    ; E2C6
    BEQ LE2C3                   ; E2C8
    LDA MapScrollRequest        ; E2CA
    AND #$DF                    ; E2CC
    STA MapScrollRequest        ; E2CE
    LDA PPUCTRL_Shadow          ; E2D0
    AND #$7F                    ; E2D2
    ORA #$04                    ; E2D4
    STA PPUCTRL                 ; E2D6
    TSX                         ; E2D9
    STX NmiSavedSP              ; E2DA
    LDX #$1F                    ; E2DC
    TXS                         ; E2DE
    LDA MapColPpuAddr+1         ; E2DF
    STA PPUADDR                 ; E2E1
    LDA MapColPpuAddr           ; E2E4
    CLC                         ; E2E6
    ADC #$00                    ; E2E7
    STA PPUADDR                 ; E2E9
    PLA                         ; E2EC
    STA PPUDATA                 ; E2ED
    PLA                         ; E2F0
    STA PPUDATA                 ; E2F1
    PLA                         ; E2F4
    STA PPUDATA                 ; E2F5
    PLA                         ; E2F8
    STA PPUDATA                 ; E2F9
    PLA                         ; E2FC
    STA PPUDATA                 ; E2FD
    PLA                         ; E300
    STA PPUDATA                 ; E301
    PLA                         ; E304
    STA PPUDATA                 ; E305
    PLA                         ; E308
    STA PPUDATA                 ; E309
    PLA                         ; E30C
    STA PPUDATA                 ; E30D
    PLA                         ; E310
    STA PPUDATA                 ; E311
    PLA                         ; E314
    STA PPUDATA                 ; E315
    PLA                         ; E318
    STA PPUDATA                 ; E319
    PLA                         ; E31C
    STA PPUDATA                 ; E31D
    PLA                         ; E320
    STA PPUDATA                 ; E321
    PLA                         ; E324
    STA PPUDATA                 ; E325
    PLA                         ; E328
    STA PPUDATA                 ; E329
    PLA                         ; E32C
    STA PPUDATA                 ; E32D
    PLA                         ; E330
    STA PPUDATA                 ; E331
    PLA                         ; E334
    STA PPUDATA                 ; E335
    PLA                         ; E338
    STA PPUDATA                 ; E339
    PLA                         ; E33C
    STA PPUDATA                 ; E33D
    PLA                         ; E340
    STA PPUDATA                 ; E341
    PLA                         ; E344
    STA PPUDATA                 ; E345
    PLA                         ; E348
    STA PPUDATA                 ; E349
    PLA                         ; E34C
    STA PPUDATA                 ; E34D
    PLA                         ; E350
    STA PPUDATA                 ; E351
    PLA                         ; E354
    STA PPUDATA                 ; E355
    PLA                         ; E358
    STA PPUDATA                 ; E359
    PLA                         ; E35C
    STA PPUDATA                 ; E35D
    PLA                         ; E360
    STA PPUDATA                 ; E361
    LDX NmiSavedSP              ; E364
    TXS                         ; E366
    RTS                         ; E367
GetScrolledTileAddress:
; $04/$05 = $2000 + ((ScrollY + $17) / 8 & 31) * 64 + ((ScrollX + $16) / 8 & 31) * 2; library code, its only caller queues the two tiles $00/$01 there
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E368
    CLC                         ; E36A
    ADC ScreenOffset            ; E36B
    LSR A                       ; E36D
    LSR A                       ; E36E
    LSR A                       ; E36F
    AND #$1F                    ; E370
    STA $04                     ; E372
    LDA #$00                    ; E374
    STA $05                     ; E376
    ASL $04                     ; E378
    ROL $05                     ; E37A
    ASL $04                     ; E37C
    ROL $05                     ; E37E
    ASL $04                     ; E380
    ROL $05                     ; E382
    ASL $04                     ; E384
    ROL $05                     ; E386
    ASL $04                     ; E388
    ROL $05                     ; E38A
    ASL $04                     ; E38C
    ROL $05                     ; E38E
    LDA ScrollX                 ; E390
    CLC                         ; E392
    ADC CurObjSlot              ; E393
    LSR A                       ; E395
    LSR A                       ; E396
    LSR A                       ; E397
    AND #$1F                    ; E398
    ASL A                       ; E39A
    CLC                         ; E39B
    ADC $04                     ; E39C
    STA $04                     ; E39E
    LDA $05                     ; E3A0
    CLC                         ; E3A2
    ADC #$20                    ; E3A3
    STA $05                     ; E3A5
    RTS                         ; E3A7
; library code that never runs (static decode, see tools/libcode.py)
    JSR GetScrolledTileAddress  ; E3A8
    LDY VramQueueWrite          ; E3AB
    LDA $05                     ; E3AD
    STA VramQueue,Y             ; E3AF
    INY                         ; E3B2
    LDA $04                     ; E3B3
    STA VramQueue,Y             ; E3B5
    INY                         ; E3B8
    LDA #$01                    ; E3B9
    STA VramQueue,Y             ; E3BB
    INY                         ; E3BE
    LDA $00                     ; E3BF
    STA VramQueue,Y             ; E3C1
    INY                         ; E3C4
    LDA $01                     ; E3C5
    STA VramQueue,Y             ; E3C7
    INY                         ; E3CA
    STY VramQueueWrite          ; E3CB
    .byte $60
ClearPaletteBuffer:
    LDA #$0E                    ; E3CE
    STA $00                     ; E3D0
    LDA #$00                    ; E3D2
    STA $02                     ; E3D4
    LDA #$04                    ; E3D6
    STA $03                     ; E3D8
    LDA #$80                    ; E3DA
    STA $06                     ; E3DC
    LDA #$00                    ; E3DE
    STA $07                     ; E3E0
    JSR FillMemory              ; E3E2
    RTS                         ; E3E5
Multiply8x8:
    LDA #$00                    ; E3E6
    STA $02                     ; E3E8
    LDY #$08                    ; E3EA
LE3EC:
    LSR $00                     ; E3EC
    BCC LE3F3                   ; E3EE
    CLC                         ; E3F0
    ADC $01                     ; E3F1
LE3F3:
    ROR A                       ; E3F3
    ROR $02                     ; E3F4
    DEY                         ; E3F6
    BNE LE3EC                   ; E3F7
    STA $03                     ; E3F9
    RTS                         ; E3FB
Divide32by16:
    LDA #$00                    ; E3FC
    STA $06                     ; E3FE
    STA $07                     ; E400
    LDY #$20                    ; E402
    CLC                         ; E404
    ROL $00                     ; E405
    ROL $01                     ; E407
    ROL $02                     ; E409
    ROL $03                     ; E40B
LE40D:
    ROL $06                     ; E40D
    ROL $07                     ; E40F
    BCS LE423                   ; E411
    LDA $07                     ; E413
    CMP $05                     ; E415
    BEQ LE41D                   ; E417
    BCC LE430                   ; E419
    BCS LE423                   ; E41B
LE41D:
    LDA $06                     ; E41D
    CMP $04                     ; E41F
    BCC LE430                   ; E421
LE423:
    LDA $06                     ; E423
    SBC $04                     ; E425
    STA $06                     ; E427
    LDA $07                     ; E429
    SBC $05                     ; E42B
    STA $07                     ; E42D
    SEC                         ; E42F
LE430:
    ROL $00                     ; E430
    ROL $01                     ; E432
    ROL $02                     ; E434
    ROL $03                     ; E436
    DEY                         ; E438
    BNE LE40D                   ; E439
    RTS                         ; E43B
; library code that never runs (static decode, see tools/libcode.py)
    LDY #$00                    ; E43C
LE43E:
    LDA $06                     ; E43E
    STA $00                     ; E440
    LDA $07                     ; E442
    STA $01                     ; E444
    LDA #$00                    ; E446
    STA $02                     ; E448
    STA $03                     ; E44A
    LDA LE464,Y                 ; E44C
    STA $04                     ; E44F
    LDA LE469,Y                 ; E451
    STA $05                     ; E454
    JSR Divide32by16            ; E456
    LDA $00                     ; E459
    STA a:JumpTablePtr,Y        ; E45B
    INY                         ; E45E
    CPY #$05                    ; E45F
    BNE LE43E                   ; E461
    RTS                         ; E463
LE464:
; data region $15E464-$15E46D (unused): powers-of-ten table (10000, 1000, 100, 10, 1 as low bytes $E464-$E468 and high bytes $E469-$E46D), read only by LDA $E464,Y/$E469,Y at $E44C/$E451 (Y = 0-4) in the decimal conversion library routine at $E43C, which never runs (see tools/libcode.py) and which nothing calls
    .byte $10,$E8,$64,$0A,$01
LE469:
    .byte $27,$03,$00,$00,$00
; data region $15E46E-$15E483 (unused): uncalled routine at $E46E: LDA $97, ASL, TAY, LDA $009D,Y, CLC, ADC $0E, STA $009D,Y, LDA $009E,Y, ADC $0F, STA $009E,Y, RTS (adds $0E/$0F to a 16-bit word in a zero-page table); no JSR/JMP operand, word or immediate pair in banks 0A0-0AF gives $E46E
    .byte $A5,$97,$0A,$A8,$B9,$9D,$00,$18,$65,$0E,$99,$9D,$00,$B9,$9E,$00
    .byte $65,$0F,$99,$9E,$00,$60
UpdateTimerIrq:
; X = IRQEnable; when it is not 0 writes $1F to VT_TIMER_PRELOAD/RELOAD; then writes 0 to VT_TIMER_IRQOFF + X (off when 0, $4104 IRQ on when 1); called at the end of the NMI routine (0AF:FC38)
    LDX IRQEnable               ; E484
    BEQ LE490                   ; E486
    LDA PortC000Val             ; E488
    STA VT_TIMER_PRELOAD        ; E48A
    STA VT_TIMER_RELOAD         ; E48D
LE490:
    LDA #$00                    ; E490
    STA VT_TIMER_IRQOFF,X       ; E492
    RTS                         ; E495
DrawSpriteAt:
    PHA                         ; E496
    STX SprDrawX                ; E497
    STY SprDrawY                ; E499
    LDA #$00                    ; E49B
    STA SprDrawFlip             ; E49D
    LDA #$0C                    ; E49F
    STA SprChrSetup             ; E4A1
    PLA                         ; E4A3
    JSR DrawSpriteByIndex       ; E4A4
    RTS                         ; E4A7
; data region $15E4A8-$15E4A8 (unused): bank 0AF $E4A8: first byte (STA opcode) of the routine at $E4A8 (STA $52 / LDA #$00 / STA $55 / LDA $30 / PHA / JSR $E662 / PLA / STA $30 / JSR $E18A / RTS), a kernel wrapper that stores A in $52, clears $55 and calls $E662 with the bank at $8000 saved (LDA $30 / PHA) and restored; nothing reaches it: it follows the RTS at $E4A7, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $E4A8; the read flag in the log is only the discarded read after the RTS at $E4A7; the bytes after it are noted at $E4A9
    .byte $85
; data region $15E4A9-$15E4B2 (unused): never-run code inside a routine whose bytes before $E4A9 are identified: (operand of STA $52), LDA #$00, STA $55, LDA $30, PHA, JSR $E662 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives an address in it, and no decoded code branches into it
    .byte $52,$A9,$00,$85,$55,$A5,$30,$48,$20,$62,$E6,$68,$85,$30,$20,$8A
    .byte $E1,$60
LoadMapAtCamera:
; A -> $5C; camera $8C-$8F -> $5E/$5F/$62/$63; LoadMap with the $8000 bank saved and restored
    STA MapNumber               ; E4BB
    LDA CameraY+1               ; E4BD
    STA CamScreenRow            ; E4BF
    LDA CameraY                 ; E4C1
    LSR A                       ; E4C3
    LSR A                       ; E4C4
    LSR A                       ; E4C5
    LSR A                       ; E4C6
    STA CamMetaRow              ; E4C7
    LDA CameraX+1               ; E4C9
    STA CamScreenCol            ; E4CB
    LDA CameraX                 ; E4CD
    LSR A                       ; E4CF
    LSR A                       ; E4D0
    LSR A                       ; E4D1
    LSR A                       ; E4D2
    STA CamMetaCol              ; E4D3
    LDA Addr8000Bank            ; E4D5
    PHA                         ; E4D7
    JSR LoadMap                 ; E4D8
    PLA                         ; E4DB
    STA Addr8000Bank            ; E4DC
    JSR MapRom8000              ; E4DE
    RTS                         ; E4E1
UpdateMapScrollBanked:
; UpdateMapScroll with the $8000 bank saved and restored
    LDA Addr8000Bank            ; E4E2
    PHA                         ; E4E4
    JSR UpdateMapScroll         ; E4E5
    PLA                         ; E4E8
    STA Addr8000Bank            ; E4E9
    JSR MapRom8000              ; E4EB
    RTS                         ; E4EE
ScreenOn:
    LDA PPUMASK_Shadow          ; E4EF
    ORA #$1E                    ; E4F1
    STA PPUMASK_Shadow          ; E4F3
    RTS                         ; E4F5
BlackOutAndEndFrame:
; ClearPaletteBuffer, rendering bits off, EndFrame
    JSR ClearPaletteBuffer      ; E4F6
    LDA PPUMASK_Shadow          ; E4F9
    AND #$F7                    ; E4FB
    AND #$EF                    ; E4FD
    STA PPUMASK_Shadow          ; E4FF
    JSR EndFrame                ; E501
    RTS                         ; E504
SetSprites8x16:
    LDA PPUCTRL_Shadow          ; E505
    ORA #$20                    ; E507
    STA PPUCTRL_Shadow          ; E509
    RTS                         ; E50B
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E50C
    AND #$DF                    ; E50E
    STA PPUCTRL_Shadow          ; E510
    RTS                         ; E512
; data region $15E513-$15E51C (unused): never-run code from $E513 (after the RTS at $E512): LDA #$FE, STA $05CD, RTS, STA $05CD, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives its entry points $E513, $E519 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
JmpClrACTFun:
; only JMP ClrACTFun
    JMP ClrACTFun               ; E51D
JmpBiosKeyFun:
; only JMP BiosKeyFun
    JMP BiosKeyFun              ; E520
EndFrame:
    JSR RandomNext              ; E523
    LDA PadPressed              ; E526
    BEQ LE52D                   ; E528
    JSR RandomNext              ; E52A
LE52D:
    LDA NMIFlag                 ; E52D
    AND #$7F                    ; E52F
    STA NMIFlag                 ; E531
    JSR WaitNMI                 ; E533
    LDA NMIFlag                 ; E536
    ORA #$80                    ; E538
    STA NMIFlag                 ; E53A
    RTS                         ; E53C
; data region $15E53D-$15E53D (unused): bank 0AF $E53D: first byte (LDA opcode) of the routine at $E53D (LDA #$00 / STA $05 / STA $04 / LDA #$00 / STA $0F / LDA $15 / BPL $E555 / LDA #$FF / STA $05 / STA $04 / LDA #$01 / STA $0F / LDA $14 / EOR $04 ...), the kernel's signed table lookup (sign of $15 into $04/$05/$0F, absolute value of $14/$15 into $00/$01, then the banked word-table read); nothing reaches it: it follows the RTS at $E53C, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $E53D; the read flag in the log is only the discarded read after the RTS at $E53C; the bytes after it are noted at $E53E
    .byte $A9
; data region $15E53E-$15E5A4 (unused): never-run code inside a routine whose bytes before $E53E are identified: (operand of LDA #$00), STA $05, STA $04, LDA #$00, STA $0F, LDA $15, BPL $E555, LDA #$FF, STA $05, STA $04, LDA #$01, STA $0F, LDA $14, EOR $04, CLC, ADC $0F, STA $00, LDA $15, EOR $05, ADC #$00, STA $01, LDA $13, STA $07 ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives $E583, and no decoded code branches into it
    .byte $00,$85,$05,$85,$04,$A9,$00,$85,$0F,$A5,$15,$10,$0A,$A9,$FF,$85
    .byte $05,$85,$04,$A9,$01,$85,$0F,$A5,$14,$45,$04,$18,$65,$0F,$85,$00
    .byte $A5,$15,$45,$05,$69,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85,$06
    .byte $A5,$30,$48,$20,$A5,$E5,$68,$85,$30,$20,$8A,$E1,$A5,$02,$18,$69
    .byte $80,$18,$65,$59,$60,$A9,$00,$85,$00,$A9,$00,$85,$01,$A5,$13,$85
    .byte $07,$A5,$12,$85,$06,$A5,$30,$48,$20,$05,$E6,$68,$85,$30,$20,$8A
    .byte $E1,$A5,$02,$18,$65,$58,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $06                     ; E5A5
    LSR $07                     ; E5A7
    ROR A                       ; E5A9
    LSR $07                     ; E5AA
    ROR A                       ; E5AC
    LSR $07                     ; E5AD
    ROR A                       ; E5AF
    LSR $07                     ; E5B0
    ROR A                       ; E5B2
    LSR $07                     ; E5B3
    ROR A                       ; E5B5
    LSR $07                     ; E5B6
    ROR A                       ; E5B8
    LSR $07                     ; E5B9
    ROR A                       ; E5BB
    CLC                         ; E5BC
    ADC #$20                    ; E5BD
    STA Addr8000Bank            ; E5BF
    JSR MapRom8000              ; E5C1
    LSR $01                     ; E5C4
    ROR $00                     ; E5C6
    LSR $01                     ; E5C8
    ROR $00                     ; E5CA
    LSR $07                     ; E5CC
    ROR $06                     ; E5CE
    LSR $07                     ; E5D0
    ROR $06                     ; E5D2
    LSR $07                     ; E5D4
    ROR $06                     ; E5D6
    LDA $06                     ; E5D8
    AND #$0F                    ; E5DA
    STA $01                     ; E5DC
    ASL $00                     ; E5DE
    ROL $01                     ; E5E0
    LDA $01                     ; E5E2
    ORA #$80                    ; E5E4
    STA $01                     ; E5E6
    LDY #$00                    ; E5E8
    LDA ($00),Y                 ; E5EA
    STA $02                     ; E5EC
    INY                         ; E5EE
    LDA ($00),Y                 ; E5EF
    STA $03                     ; E5F1
    LDA $02                     ; E5F3
    EOR $04                     ; E5F5
    CLC                         ; E5F7
    ADC $0F                     ; E5F8
    STA $02                     ; E5FA
    LDA $03                     ; E5FC
    EOR $05                     ; E5FE
    ADC #$00                    ; E600
    STA $03                     ; E602
    RTS                         ; E604
; library code that never runs (static decode, see tools/libcode.py)
    LDA $07                     ; E605
    LSR A                       ; E607
    CLC                         ; E608
    ADC #$20                    ; E609
    STA Addr8000Bank            ; E60B
    JSR MapRom8000              ; E60D
    LSR $01                     ; E610
    ROR $00                     ; E612
    LSR $01                     ; E614
    ROR $00                     ; E616
    LDA $07                     ; E618
    AND #$01                    ; E61A
    STA $07                     ; E61C
    LSR $07                     ; E61E
    ROR $06                     ; E620
    LSR $07                     ; E622
    ROR $06                     ; E624
    LSR $07                     ; E626
    ROR $06                     ; E628
    ASL $06                     ; E62A
    ROL $07                     ; E62C
    ASL $06                     ; E62E
    ROL $07                     ; E630
    ASL $06                     ; E632
    ROL $07                     ; E634
    ASL $06                     ; E636
    ROL $07                     ; E638
    ASL $06                     ; E63A
    ROL $07                     ; E63C
    ASL $06                     ; E63E
    ROL $07                     ; E640
    LDA $06                     ; E642
    ORA $00                     ; E644
    STA $00                     ; E646
    LDA $07                     ; E648
    STA $01                     ; E64A
    ASL $00                     ; E64C
    ROL $01                     ; E64E
    LDA $01                     ; E650
    ORA #$80                    ; E652
    STA $01                     ; E654
    LDY #$00                    ; E656
    LDA ($00),Y                 ; E658
    STA $02                     ; E65A
    INY                         ; E65C
    LDA ($00),Y                 ; E65D
    STA $03                     ; E65F
    RTS                         ; E661
LoadStage:
    LDA #$00                    ; E662
    STA MapScrollRequest        ; E664
    LDA PPUCTRL_Shadow          ; E666
    AND #$7F                    ; E668
    STA PPUCTRL                 ; E66A
    LDA PPUMASK_Shadow          ; E66D
    AND #$F7                    ; E66F
    AND #$EF                    ; E671
    STA PPUMASK                 ; E673
    JSR ClearPaletteBuffer      ; E676
    JSR WaitVBlankStart         ; E679
    JSR UploadPalette           ; E67C
    LDA Reg4106_Shadow          ; E67F
    STA VT_4106                 ; E681
    LDA StageNumber             ; E684
    ASL A                       ; E686
    TAY                         ; E687
    LDA LC001,Y                 ; E688
    STA $04                     ; E68B
    LDA LC001+1,Y               ; E68D
    STA $05                     ; E690
    BCC LE69E                   ; E692
    LDA LC101,Y                 ; E694
    STA $04                     ; E697
    LDA LC101+1,Y               ; E699
    STA $05                     ; E69C
LE69E:
    LDY #$00                    ; E69E
    LDA ($04),Y                 ; E6A0
    STA StageLayout             ; E6A2
    INY                         ; E6A4
    LDA ($04),Y                 ; E6A5
    STA StageGfxBits            ; E6A7
    INY                         ; E6A9
    LDA ($04),Y                 ; E6AA
    STA StageRecordByte2        ; E6AC
    INY                         ; E6AE
    LDA ($04),Y                 ; E6AF
    STA StageRecordByte3        ; E6B1
    INY                         ; E6B3
    LDA ($04),Y                 ; E6B4
    STA StageChrBank0           ; E6B6
    INY                         ; E6B8
    LDA ($04),Y                 ; E6B9
    STA StageChrBank1           ; E6BB
    INY                         ; E6BD
    LDA ($04),Y                 ; E6BE
    STA StageChrHiBits          ; E6C0
    INY                         ; E6C2
    LDA ($04),Y                 ; E6C3
    STA StageRecordByte7        ; E6C5
    INY                         ; E6C7
    LDA ($04),Y                 ; E6C8
    STA StageFirstScreen        ; E6CA
    INY                         ; E6CC
    LDA ($04),Y                 ; E6CD
    STA StageFirstScreen+1      ; E6CF
    INY                         ; E6D1
    LDA ($04),Y                 ; E6D2
    STA StagePalettePtr         ; E6D4
    INY                         ; E6D6
    LDA ($04),Y                 ; E6D7
    STA StagePalettePtr+1       ; E6D9
    LDA Reg2010_Shadow          ; E6DB
    AND #$6D                    ; E6DD
    ORA #$04                    ; E6DF
    ORA StageGfxBits            ; E6E1
    STA Reg2010_Shadow          ; E6E3
    STA VT_GFXCTRL1             ; E6E5
    LDA Reg2010_Shadow          ; E6E8
    AND #$10                    ; E6EA
    BEQ LE704                   ; E6EC
    LDA LaunchChrBase           ; E6EE
    CLC                         ; E6F0
    ADC #$00                    ; E6F1
    ASL A                       ; E6F3
    CLC                         ; E6F4
    ADC StageChrBank0           ; E6F5
    STA StageChrBank0           ; E6F7
    LDA LaunchChrBase           ; E6F9
    CLC                         ; E6FB
    ADC #$00                    ; E6FC
    ASL A                       ; E6FE
    CLC                         ; E6FF
    ADC StageChrBank1           ; E700
    STA StageChrBank1           ; E702
LE704:
    LDA Reg2010_Shadow          ; E704
    AND #$10                    ; E706
    BNE LE726                   ; E708
    LDA LaunchChrBase           ; E70A
    CLC                         ; E70C
    ADC #$00                    ; E70D
    ASL A                       ; E70F
    ASL A                       ; E710
    ASL A                       ; E711
    ASL A                       ; E712
    CLC                         ; E713
    ADC StageChrBank0           ; E714
    STA StageChrBank0           ; E716
    LDA LaunchChrBase           ; E718
    CLC                         ; E71A
    ADC #$00                    ; E71B
    ASL A                       ; E71D
    ASL A                       ; E71E
    ASL A                       ; E71F
    ASL A                       ; E720
    CLC                         ; E721
    ADC StageChrBank1           ; E722
    STA StageChrBank1           ; E724
LE726:
    LDA StageChrBank0           ; E726
    STA ChrBank0000             ; E728
    LDA StageChrBank1           ; E72A
    STA ChrBank0800             ; E72C
    JSR WriteChrBanks           ; E72E
    LDA Reg2018_Shadow          ; E731
    AND #$F7                    ; E733
    ORA StageChrHiBits          ; E735
    STA Reg2018_Shadow          ; E737
    STA VT_CHR_VA18             ; E739
    JSR DrawStageNametables     ; E73C
    LDA StagePalettePtr         ; E73F
    STA $04                     ; E741
    LDA StagePalettePtr+1       ; E743
    STA $05                     ; E745
    LDY #$00                    ; E747
    LDX #$00                    ; E749
LE74B:
    LDA ($04),Y                 ; E74B
    STA PaletteBuffer,X         ; E74D
    INY                         ; E750
    LDA ($04),Y                 ; E751
    STA PaletteBytes+128,X      ; E753
    INY                         ; E756
    INX                         ; E757
    CPX #$10                    ; E758
    BNE LE74B                   ; E75A
    LDX #$00                    ; E75C
LE75E:
    LDA ($04),Y                 ; E75E
    STA PaletteBytes+32,X       ; E760
    INY                         ; E763
    LDA ($04),Y                 ; E764
    STA PaletteBytes+160,X      ; E766
    INY                         ; E769
    INX                         ; E76A
    CPX #$10                    ; E76B
    BNE LE75E                   ; E76D
    LDX #$00                    ; E76F
LE771:
    LDA ($04),Y                 ; E771
    STA PaletteBytes+64,X       ; E773
    INY                         ; E776
    LDA ($04),Y                 ; E777
    STA PaletteBytes+192,X      ; E779
    INY                         ; E77C
    INX                         ; E77D
    CPX #$10                    ; E77E
    BNE LE771                   ; E780
    LDX #$00                    ; E782
LE784:
    LDA ($04),Y                 ; E784
    STA PaletteBytes+96,X       ; E786
    INY                         ; E789
    LDA ($04),Y                 ; E78A
    STA PaletteBytes+224,X      ; E78C
    INY                         ; E78F
    INX                         ; E790
    CPX #$10                    ; E791
    BNE LE784                   ; E793
    LDA PaletteBuffer           ; E795
    STA PaletteBytes+8          ; E798
    STA PaletteBytes+16         ; E79B
    STA PaletteBytes+24         ; E79E
    LDA StageStartNametable     ; E7A1
    AND #$03                    ; E7A3
    STA $0F                     ; E7A5
    LDA PPUCTRL_Shadow          ; E7A7
    AND #$FC                    ; E7A9
    ORA $0F                     ; E7AB
    STA PPUCTRL_Shadow          ; E7AD
    LDA StageStartScrollY       ; E7AF
    STA ScrollY                 ; E7B1
    LDA StageStartScrollX       ; E7B3
    STA ScrollX                 ; E7B5
    JSR WaitVBlankStart         ; E7B7
    JSR UploadPalette           ; E7BA
    LDA ScrollX                 ; E7BD
    STA PPUSCROLL               ; E7BF
    LDA ScrollY                 ; E7C2
    STA PPUSCROLL               ; E7C4
    LDA Reg2010_Shadow          ; E7C7
    STA VT_GFXCTRL1             ; E7C9
    LDA PPUCTRL_Shadow          ; E7CC
    STA PPUCTRL                 ; E7CE
    LDA PPUMASK_Shadow          ; E7D1
    STA PPUMASK                 ; E7D3
    RTS                         ; E7D6
DrawStageNametables:
    LDA StageLayout             ; E7D7
    AND #$03                    ; E7D9
    JSR JumpTableA              ; E7DB
; data region $15E7DE-$15E7E5 (unused): jump table of 4 words after JSR JumpTableA at $E7DB in DrawStageNametables (StageLayout AND #$03), read by JumpTableA ($E152/$E157); DrawStageNametables is called only by LoadStage (JSR at $E73C), which only the uncalled routine at $E4A8 calls (JSR $E662 at $E4B1), so these words are never read; Sky Fighter loads its stages with LoadMap
    .word DrawNametablesLayout0 ; E7DE
    .word DrawNametablesLayout1 ; E7E0
    .word DrawNametablesLayout2 ; E7E2
    .word DrawNametablesLayout3 ; E7E4
DrawNametablesLayout0:
    LDA #$00                    ; E7E6
    STA ScreenOffset            ; E7E8
    LDA #$00                    ; E7EA
    STA $00                     ; E7EC
    LDA #$20                    ; E7EE
    STA $01                     ; E7F0
    JSR DrawNametable           ; E7F2
    RTS                         ; E7F5
DrawNametablesLayout1:
    LDA #$00                    ; E7F6
    STA ScreenOffset            ; E7F8
    LDA #$00                    ; E7FA
    STA $00                     ; E7FC
    LDA #$20                    ; E7FE
    STA $01                     ; E800
    JSR DrawNametable           ; E802
    LDA #$01                    ; E805
    STA ScreenOffset            ; E807
    LDA #$00                    ; E809
    STA $00                     ; E80B
    LDA #$2C                    ; E80D
    STA $01                     ; E80F
    JSR DrawNametable           ; E811
    RTS                         ; E814
DrawNametablesLayout2:
    LDA #$00                    ; E815
    STA ScreenOffset            ; E817
    LDA #$00                    ; E819
    STA $00                     ; E81B
    LDA #$20                    ; E81D
    STA $01                     ; E81F
    JSR DrawNametable           ; E821
    LDA #$01                    ; E824
    STA ScreenOffset            ; E826
    LDA #$00                    ; E828
    STA $00                     ; E82A
    LDA #$2C                    ; E82C
    STA $01                     ; E82E
    JSR DrawNametable           ; E830
    RTS                         ; E833
DrawNametablesLayout3:
    LDA #$00                    ; E834
    STA ScreenOffset            ; E836
    LDA #$00                    ; E838
    STA $00                     ; E83A
    LDA #$20                    ; E83C
    STA $01                     ; E83E
    JSR DrawNametable           ; E840
    RTS                         ; E843
DrawNametable:
    LDA StageFirstScreen        ; E844
    CLC                         ; E846
    ADC ScreenOffset            ; E847
    STA $06                     ; E849
    LDA StageFirstScreen+1      ; E84B
    ADC #$00                    ; E84D
    STA $07                     ; E84F
    LSR $06                     ; E851
    ROR $07                     ; E853
    LSR $06                     ; E855
    ROR $07                     ; E857
    LSR $06                     ; E859
    ROR $07                     ; E85B
    LDA #$0A                    ; E85D
    CLC                         ; E85F
    ADC $06                     ; E860
    STA $02                     ; E862
    LDA #$00                    ; E864
    CLC                         ; E866
    ADC $07                     ; E867
    STA $03                     ; E869
    LDA $02                     ; E86B
    STA Addr8000Bank            ; E86D
    JSR MapRom8000              ; E86F
    LDA StageFirstScreen        ; E872
    CLC                         ; E874
    ADC ScreenOffset            ; E875
    AND #$07                    ; E877
    STA $07                     ; E879
    LDA StageFirstScreen+1      ; E87B
    ADC #$00                    ; E87D
    STA $06                     ; E87F
    ASL $07                     ; E881
    ASL $07                     ; E883
    LDA $07                     ; E885
    CLC                         ; E887
    ADC #$80                    ; E888
    STA $05                     ; E88A
    LDA $06                     ; E88C
    STA $04                     ; E88E
    LDA $01                     ; E890
    STA PPUADDR                 ; E892
    LDA $00                     ; E895
    STA PPUADDR                 ; E897
    LDA #$00                    ; E89A
    STA $06                     ; E89C
    LDA #$04                    ; E89E
    STA $07                     ; E8A0
    LDY #$00                    ; E8A2
LE8A4:
    LDA ($04),Y                 ; E8A4
    STA PPUDATA                 ; E8A6
    LDA $04                     ; E8A9
    CLC                         ; E8AB
    ADC #$01                    ; E8AC
    STA $04                     ; E8AE
    LDA $05                     ; E8B0
    ADC #$00                    ; E8B2
    STA $05                     ; E8B4
    LDA $06                     ; E8B6
    SEC                         ; E8B8
    SBC #$01                    ; E8B9
    STA $06                     ; E8BB
    LDA $07                     ; E8BD
    SBC #$00                    ; E8BF
    STA $07                     ; E8C1
    LDA $06                     ; E8C3
    ORA $07                     ; E8C5
    BNE LE8A4                   ; E8C7
    LDA $04                     ; E8C9
    SEC                         ; E8CB
    SBC #$40                    ; E8CC
    STA $04                     ; E8CE
    LDA $05                     ; E8D0
    SBC #$00                    ; E8D2
    STA $05                     ; E8D4
    LDA $01                     ; E8D6
    AND #$04                    ; E8D8
    STA $00                     ; E8DA
    LDA $01                     ; E8DC
    AND #$08                    ; E8DE
    LSR A                       ; E8E0
    ORA $00                     ; E8E1
    ASL A                       ; E8E3
    ASL A                       ; E8E4
    ASL A                       ; E8E5
    ASL A                       ; E8E6
    TAX                         ; E8E7
    LDY #$00                    ; E8E8
LE8EA:
    LDA ($04),Y                 ; E8EA
    STA AttrTableCopy,X         ; E8EC
    INX                         ; E8EF
    INY                         ; E8F0
    CPY #$40                    ; E8F1
    BNE LE8EA                   ; E8F3
    RTS                         ; E8F5
QueueScreenBlock:
    TYA                         ; E8F6
    PHA                         ; E8F7
    TXA                         ; E8F8
    PHA                         ; E8F9
    LDA Addr8000Bank            ; E8FA
    PHA                         ; E8FC
    LDA $05                     ; E8FD
    LSR A                       ; E8FF
    LSR A                       ; E900
    CLC                         ; E901
    ADC StageFirstScreen        ; E902
    LSR A                       ; E904
    LSR A                       ; E905
    LSR A                       ; E906
    CLC                         ; E907
    ADC #$0A                    ; E908
    STA Addr8000Bank            ; E90A
    JSR MapRom8000              ; E90C
    LDA $05                     ; E90F
    AND #$03                    ; E911
    STA $01                     ; E913
    LDA $05                     ; E915
    LSR A                       ; E917
    LSR A                       ; E918
    CLC                         ; E919
    ADC StageFirstScreen        ; E91A
    AND #$07                    ; E91C
    ASL A                       ; E91E
    ASL A                       ; E91F
    CLC                         ; E920
    ADC $01                     ; E921
    CLC                         ; E923
    ADC #$80                    ; E924
    STA $05                     ; E926
    LDA $03                     ; E928
    CLC                         ; E92A
    AND #$0F                    ; E92B
    ADC #$20                    ; E92D
    STA $03                     ; E92F
    LDX #$00                    ; E931
LE933:
    LDY #$00                    ; E933
    TXA                         ; E935
    PHA                         ; E936
    LDX VramQueueWrite          ; E937
    LDA $03                     ; E939
    STA VramQueue,X             ; E93B
    INX                         ; E93E
    LDA $02                     ; E93F
    STA VramQueue,X             ; E941
    INX                         ; E944
    LDA $06                     ; E945
    SEC                         ; E947
    SBC #$01                    ; E948
    ORA #$40                    ; E94A
    STA VramQueue,X             ; E94C
    INX                         ; E94F
LE950:
    LDA ($04),Y                 ; E950
    STA VramQueue,X             ; E952
    INX                         ; E955
    INY                         ; E956
    CPY $06                     ; E957
    BNE LE950                   ; E959
    STX VramQueueWrite          ; E95B
    PLA                         ; E95D
    TAX                         ; E95E
    LDA $04                     ; E95F
    CLC                         ; E961
    ADC #$20                    ; E962
    STA $04                     ; E964
    LDA $05                     ; E966
    ADC #$00                    ; E968
    STA $05                     ; E96A
    LDA $02                     ; E96C
    CLC                         ; E96E
    ADC #$20                    ; E96F
    STA $02                     ; E971
    LDA $03                     ; E973
    ADC #$00                    ; E975
    STA $03                     ; E977
    INX                         ; E979
    CPX $07                     ; E97A
    BNE LE933                   ; E97C
    PLA                         ; E97E
    STA Addr8000Bank            ; E97F
    JSR MapRom8000              ; E981
    PLA                         ; E984
    TAX                         ; E985
    PLA                         ; E986
    TAY                         ; E987
    RTS                         ; E988
QueueScreenBlock_2:
    TYA                         ; E989
    PHA                         ; E98A
    TXA                         ; E98B
    PHA                         ; E98C
    LDA Addr8000Bank            ; E98D
    PHA                         ; E98F
    LDA $05                     ; E990
    LSR A                       ; E992
    LSR A                       ; E993
    CLC                         ; E994
    ADC StageFirstScreen        ; E995
    LSR A                       ; E997
    LSR A                       ; E998
    LSR A                       ; E999
    CLC                         ; E99A
    ADC #$0A                    ; E99B
    STA Addr8000Bank            ; E99D
    JSR MapRom8000              ; E99F
    LDX #$00                    ; E9A2
CopyScreenAttributeRow:
    LDY #$00                    ; E9A4
CopyScreenAttribute:
    TYA                         ; E9A6
    PHA                         ; E9A7
    STA ScreenOffset            ; E9A8
    CLC                         ; E9AA
    ADC $04                     ; E9AB
    STA $00                     ; E9AD
    LDA $05                     ; E9AF
    ADC #$00                    ; E9B1
    AND #$03                    ; E9B3
    STA $01                     ; E9B5
    LSR $01                     ; E9B7
    ROR $00                     ; E9B9
    LSR $01                     ; E9BB
    ROR $00                     ; E9BD
    LSR $01                     ; E9BF
    ROR $00                     ; E9C1
    LSR $01                     ; E9C3
    ROR $00                     ; E9C5
    LSR $01                     ; E9C7
    ROR $00                     ; E9C9
    LSR $01                     ; E9CB
    ROR $00                     ; E9CD
    LSR $01                     ; E9CF
    ROR $00                     ; E9D1
    ASL $00                     ; E9D3
    ASL $00                     ; E9D5
    ASL $00                     ; E9D7
    LDA $04                     ; E9D9
    CLC                         ; E9DB
    ADC ScreenOffset            ; E9DC
    AND #$1F                    ; E9DE
    LSR A                       ; E9E0
    LSR A                       ; E9E1
    CLC                         ; E9E2
    ADC $00                     ; E9E3
    CLC                         ; E9E5
    ADC #$C0                    ; E9E6
    STA $00                     ; E9E8
    LDA #$03                    ; E9EA
    STA $01                     ; E9EC
    LDA $05                     ; E9EE
    LSR A                       ; E9F0
    LSR A                       ; E9F1
    CLC                         ; E9F2
    ADC StageFirstScreen        ; E9F3
    AND #$07                    ; E9F5
    ASL A                       ; E9F7
    ASL A                       ; E9F8
    CLC                         ; E9F9
    ADC $01                     ; E9FA
    CLC                         ; E9FC
    ADC #$80                    ; E9FD
    STA $01                     ; E9FF
    LDY #$00                    ; EA01
    LDA ($00),Y                 ; EA03
    STA $0E                     ; EA05
    LDA $04                     ; EA07
    CLC                         ; EA09
    ADC ScreenOffset            ; EA0A
    AND #$40                    ; EA0C
    LSR A                       ; EA0E
    LSR A                       ; EA0F
    LSR A                       ; EA10
    LSR A                       ; EA11
    LSR A                       ; EA12
    STA $0F                     ; EA13
    LDA $04                     ; EA15
    CLC                         ; EA17
    ADC ScreenOffset            ; EA18
    AND #$02                    ; EA1A
    LSR A                       ; EA1C
    CLC                         ; EA1D
    ADC $0F                     ; EA1E
    TAY                         ; EA20
    LDA $0E                     ; EA21
    AND LEB1B,Y                 ; EA23
CopyScreenAttributeShift:
    CPY #$00                    ; EA26
    BEQ LEA30                   ; EA28
    LSR A                       ; EA2A
    LSR A                       ; EA2B
    DEY                         ; EA2C
    JMP CopyScreenAttributeShift; EA2D
LEA30:
    STA $0F                     ; EA30
    PLA                         ; EA32
    TAY                         ; EA33
    CLC                         ; EA34
    ADC $02                     ; EA35
    STA $00                     ; EA37
    LDA $03                     ; EA39
    ADC #$00                    ; EA3B
    AND #$03                    ; EA3D
    STA $01                     ; EA3F
    TXA                         ; EA41
    PHA                         ; EA42
    TYA                         ; EA43
    PHA                         ; EA44
    LSR $01                     ; EA45
    ROR $00                     ; EA47
    LSR $01                     ; EA49
    ROR $00                     ; EA4B
    LSR $01                     ; EA4D
    ROR $00                     ; EA4F
    LSR $01                     ; EA51
    ROR $00                     ; EA53
    LSR $01                     ; EA55
    ROR $00                     ; EA57
    LSR $01                     ; EA59
    ROR $00                     ; EA5B
    LSR $01                     ; EA5D
    ROR $00                     ; EA5F
    ASL $00                     ; EA61
    ASL $00                     ; EA63
    ASL $00                     ; EA65
    LDA $02                     ; EA67
    CLC                         ; EA69
    ADC ScreenOffset            ; EA6A
    AND #$1F                    ; EA6C
    LSR A                       ; EA6E
    LSR A                       ; EA6F
    CLC                         ; EA70
    ADC $00                     ; EA71
    STA $00                     ; EA73
    LDA $03                     ; EA75
    AND #$04                    ; EA77
    ASL A                       ; EA79
    ASL A                       ; EA7A
    ASL A                       ; EA7B
    ASL A                       ; EA7C
    CLC                         ; EA7D
    ADC $00                     ; EA7E
    TAX                         ; EA80
    LDA $03                     ; EA81
    AND #$FC                    ; EA83
    CLC                         ; EA85
    ADC #$03                    ; EA86
    CLC                         ; EA88
    ADC #$20                    ; EA89
    STA $01                     ; EA8B
    LDA $00                     ; EA8D
    CLC                         ; EA8F
    ADC #$C0                    ; EA90
    STA $00                     ; EA92
    LDA $02                     ; EA94
    CLC                         ; EA96
    ADC ScreenOffset            ; EA97
    AND #$40                    ; EA99
    LSR A                       ; EA9B
    LSR A                       ; EA9C
    LSR A                       ; EA9D
    LSR A                       ; EA9E
    LSR A                       ; EA9F
    STA $0E                     ; EAA0
    LDA $02                     ; EAA2
    CLC                         ; EAA4
    ADC ScreenOffset            ; EAA5
    AND #$02                    ; EAA7
    LSR A                       ; EAA9
    CLC                         ; EAAA
    ADC $0E                     ; EAAB
    ASL A                       ; EAAD
    ASL A                       ; EAAE
    CLC                         ; EAAF
    ADC $0F                     ; EAB0
    TAY                         ; EAB2
    LDA AttrTableCopy,X         ; EAB3
    AND LEB2F,Y                 ; EAB6
    ORA LEB1F,Y                 ; EAB9
    STA AttrTableCopy,X         ; EABC
    LDA AttrTableCopy,X         ; EABF
    STA $0E                     ; EAC2
    LDX VramQueueWrite          ; EAC4
    LDA $01                     ; EAC6
    STA VramQueue,X             ; EAC8
    INX                         ; EACB
    LDA $00                     ; EACC
    STA VramQueue,X             ; EACE
    INX                         ; EAD1
    LDA #$40                    ; EAD2
    STA VramQueue,X             ; EAD4
    INX                         ; EAD7
    LDA $0E                     ; EAD8
    STA VramQueue,X             ; EADA
    INX                         ; EADD
    STX VramQueueWrite          ; EADE
    PLA                         ; EAE0
    TAY                         ; EAE1
    PLA                         ; EAE2
    TAX                         ; EAE3
    INY                         ; EAE4
    INY                         ; EAE5
    CPY $06                     ; EAE6
    BEQ LEAED                   ; EAE8
    JMP CopyScreenAttribute     ; EAEA
LEAED:
    LDA $04                     ; EAED
    CLC                         ; EAEF
    ADC #$40                    ; EAF0
    STA $04                     ; EAF2
    LDA $05                     ; EAF4
    ADC #$00                    ; EAF6
    STA $05                     ; EAF8
    LDA $02                     ; EAFA
    CLC                         ; EAFC
    ADC #$40                    ; EAFD
    STA $02                     ; EAFF
    LDA $03                     ; EB01
    ADC #$00                    ; EB03
    STA $03                     ; EB05
    INX                         ; EB07
    INX                         ; EB08
    CPX $07                     ; EB09
    BEQ LEB10                   ; EB0B
    JMP CopyScreenAttributeRow  ; EB0D
LEB10:
    PLA                         ; EB10
    STA Addr8000Bank            ; EB11
    JSR MapRom8000              ; EB13
    PLA                         ; EB16
    TAX                         ; EB17
    PLA                         ; EB18
    TAY                         ; EB19
    RTS                         ; EB1A
LEB1B:
; data region $15EB1B-$15EB1B (unused): bank 0AF $EB1B: entry 0 ($03) of the 4-byte attribute mask table at $EB1B ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $EB1B,Y at $EA23 in the attribute part of the kernel's screen block routine $E989-$EB1A with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $EA0C, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $EA1A): Y = 0 is the top-left quadrant; in this game the routine is never run: nothing reaches that routine: no JSR/JMP operand or branch from outside gives an instruction address in $E989-$EB1A, and no pointer word or lo/hi immediate pair in banks 0A0-0AF gives its entry $E989; no recording reads the table (no read flag on $EB1B-$EB1E); entries 1-3 at $EB1C are counted as copies of bytes that other games read
    .byte $03,$0C,$30,$C0
LEB1F:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEB2F:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
; same code as the kernel LoadMap of other games, but calls ScreenOn instead of blanking
    LDA PPUCTRL_Shadow          ; EB3F
    AND #$7F                    ; EB41
    STA PPUCTRL                 ; EB43
    JSR ScreenOn                ; EB46
    LDA PPUMASK_Shadow          ; EB49
    STA PPUMASK                 ; EB4B
    JSR ClearPaletteBuffer      ; EB4E
    JSR WaitVBlankStart         ; EB51
    JSR UploadPalette           ; EB54
    LDA Reg4106_Shadow          ; EB57
    STA VT_4106                 ; EB59
    LDA MapNumber               ; EB5C
    ASL A                       ; EB5E
    TAY                         ; EB5F
    LDA LC08F,Y                 ; EB60
    STA $04                     ; EB63
    LDA LC08F+1,Y               ; EB65
    STA $05                     ; EB68
    BCC LEB76                   ; EB6A
    LDA LC18F,Y                 ; EB6C
    STA $04                     ; EB6F
    LDA LC18F+1,Y               ; EB71
    STA $05                     ; EB74
LEB76:
    LDY #$00                    ; EB76
    LDA ($04),Y                 ; EB78
    STA MapBank                 ; EB7A
    INY                         ; EB7C
    LDA ($04),Y                 ; EB7D
    STA MapGfxBits              ; EB7F
    INY                         ; EB81
    LDA ($04),Y                 ; EB82
    STA $00                     ; EB84
    INY                         ; EB86
    LDA ($04),Y                 ; EB87
    STA $01                     ; EB89
    LDA MapBank                 ; EB8B
    STA Addr8000Bank            ; EB8D
    JSR MapRom8000              ; EB8F
    LDY #$00                    ; EB92
    LDA ($00),Y                 ; EB94
    STA MapHeight               ; EB96
    INY                         ; EB98
    LDA ($00),Y                 ; EB99
    STA MapWidth                ; EB9B
    INY                         ; EB9D
    LDA ($00),Y                 ; EB9E
    STA MapBottomLimit          ; EBA0
    INY                         ; EBA2
    LDA ($00),Y                 ; EBA3
    STA MapBottomLimit+1        ; EBA5
    INY                         ; EBA7
    LDA ($00),Y                 ; EBA8
    STA MapRightLimit           ; EBAA
    INY                         ; EBAC
    LDA ($00),Y                 ; EBAD
    STA MapRightLimit+1         ; EBAF
    INY                         ; EBB1
    LDA ($00),Y                 ; EBB2
    STA MapChrBank0             ; EBB4
    INY                         ; EBB6
    LDA ($00),Y                 ; EBB7
    STA MapChrBank1             ; EBB9
    INY                         ; EBBB
    LDA ($00),Y                 ; EBBC
    STA MapChrHiBits            ; EBBE
    INY                         ; EBC0
    LDA ($00),Y                 ; EBC1
    STA MapHeaderByte           ; EBC3
    INY                         ; EBC5
    LDA ($00),Y                 ; EBC6
    STA MapScreenTable          ; EBC8
    INY                         ; EBCA
    LDA ($00),Y                 ; EBCB
    STA MapScreenTable+1        ; EBCD
    INY                         ; EBCF
    LDA ($00),Y                 ; EBD0
    STA MapMetatileTable        ; EBD2
    INY                         ; EBD4
    LDA ($00),Y                 ; EBD5
    STA MapMetatileTable+1      ; EBD7
    INY                         ; EBD9
    LDA ($00),Y                 ; EBDA
    STA MapPalettePtr           ; EBDC
    INY                         ; EBDE
    LDA ($00),Y                 ; EBDF
    STA MapPalettePtr+1         ; EBE1
    INY                         ; EBE3
    LDA ($00),Y                 ; EBE4
    STA MapScreenInfoTable      ; EBE6
    INY                         ; EBE8
    LDA ($00),Y                 ; EBE9
    STA MapScreenInfoTable+1    ; EBEB
    INY                         ; EBED
    LDA ($00),Y                 ; EBEE
    STA MapHeaderWord78         ; EBF0
    INY                         ; EBF2
    LDA ($00),Y                 ; EBF3
    STA MapHeaderWord78+1       ; EBF5
    INY                         ; EBF7
    LDA ($00),Y                 ; EBF8
    STA MapHeaderWord7C         ; EBFA
    INY                         ; EBFC
    LDA ($00),Y                 ; EBFD
    STA MapHeaderWord7C+1       ; EBFF
    LDA #$00                    ; EC01
    STA ScrollY                 ; EC03
    STA ScrollX                 ; EC05
    STA CamTileRow              ; EC07
    STA CamTileCol              ; EC09
    LDA #$00                    ; EC0B
    STA MapScrollUnused         ; EC0D
    STA MapScrollUnused+1       ; EC0F
    STA MapScrollRequest        ; EC11
    LDA Reg2010_Shadow          ; EC13
    AND #$6D                    ; EC15
    ORA #$04                    ; EC17
    ORA MapGfxBits              ; EC19
    STA Reg2010_Shadow          ; EC1B
    STA VT_GFXCTRL1             ; EC1D
    LDA Reg2010_Shadow          ; EC20
    AND #$10                    ; EC22
    BEQ LEC3C                   ; EC24
    LDA LaunchChrBase           ; EC26
    CLC                         ; EC28
    ADC #$00                    ; EC29
    ASL A                       ; EC2B
    CLC                         ; EC2C
    ADC MapChrBank0             ; EC2D
    STA MapChrBank0             ; EC2F
    LDA LaunchChrBase           ; EC31
    CLC                         ; EC33
    ADC #$00                    ; EC34
    ASL A                       ; EC36
    CLC                         ; EC37
    ADC MapChrBank1             ; EC38
    STA MapChrBank1             ; EC3A
LEC3C:
    LDA Reg2010_Shadow          ; EC3C
    AND #$10                    ; EC3E
    BNE LEC5E                   ; EC40
    LDA LaunchChrBase           ; EC42
    CLC                         ; EC44
    ADC #$00                    ; EC45
    ASL A                       ; EC47
    ASL A                       ; EC48
    ASL A                       ; EC49
    ASL A                       ; EC4A
    CLC                         ; EC4B
    ADC MapChrBank0             ; EC4C
    STA MapChrBank0             ; EC4E
    LDA LaunchChrBase           ; EC50
    CLC                         ; EC52
    ADC #$00                    ; EC53
    ASL A                       ; EC55
    ASL A                       ; EC56
    ASL A                       ; EC57
    ASL A                       ; EC58
    CLC                         ; EC59
    ADC MapChrBank1             ; EC5A
    STA MapChrBank1             ; EC5C
LEC5E:
    LDA MapChrBank0             ; EC5E
    STA ChrBank0000             ; EC60
    LDA MapChrBank1             ; EC62
    STA ChrBank0800             ; EC64
    JSR WriteChrBanks           ; EC66
    LDA Reg2018_Shadow          ; EC69
    AND #$F7                    ; EC6B
    ORA MapChrHiBits            ; EC6D
    STA Reg2018_Shadow          ; EC6F
    STA VT_CHR_VA18             ; EC71
    JSR DrawMapScreen           ; EC74
    LDA CamScreenRow            ; EC77
    STA MapScreenRow            ; EC79
    LDA CamScreenCol            ; EC7B
    STA MapScreenCol            ; EC7D
    LDA CamMetaRow              ; EC7F
    STA MapMetaRow              ; EC81
    LDA CamMetaCol              ; EC83
    STA MapMetaCol              ; EC85
    LDA CamTileRow              ; EC87
    STA MapTileRow              ; EC89
    LDA CamTileCol              ; EC8B
    STA MapTileCol              ; EC8D
    JSR GetMapScreenInfo        ; EC8F
    STA MapScrollFlags          ; EC92
    LDA MapPalettePtr           ; EC94
    STA $04                     ; EC96
    LDA MapPalettePtr+1         ; EC98
    STA $05                     ; EC9A
    LDY #$00                    ; EC9C
    LDX #$00                    ; EC9E
LECA0:
    LDA ($04),Y                 ; ECA0
    STA PaletteBuffer,X         ; ECA2
    INY                         ; ECA5
    LDA ($04),Y                 ; ECA6
    STA PaletteBytes+128,X      ; ECA8
    INY                         ; ECAB
    INX                         ; ECAC
    CPX #$10                    ; ECAD
    BNE LECA0                   ; ECAF
    LDX #$00                    ; ECB1
LECB3:
    LDA ($04),Y                 ; ECB3
    STA PaletteBytes+32,X       ; ECB5
    INY                         ; ECB8
    LDA ($04),Y                 ; ECB9
    STA PaletteBytes+160,X      ; ECBB
    INY                         ; ECBE
    INX                         ; ECBF
    CPX #$10                    ; ECC0
    BNE LECB3                   ; ECC2
    LDX #$00                    ; ECC4
LECC6:
    LDA ($04),Y                 ; ECC6
    STA PaletteBytes+64,X       ; ECC8
    INY                         ; ECCB
    LDA ($04),Y                 ; ECCC
    STA PaletteBytes+192,X      ; ECCE
    INY                         ; ECD1
    INX                         ; ECD2
    CPX #$10                    ; ECD3
    BNE LECC6                   ; ECD5
    LDX #$00                    ; ECD7
LECD9:
    LDA ($04),Y                 ; ECD9
    STA PaletteBytes+96,X       ; ECDB
    INY                         ; ECDE
    LDA ($04),Y                 ; ECDF
    STA PaletteBytes+224,X      ; ECE1
    INY                         ; ECE4
    INX                         ; ECE5
    CPX #$10                    ; ECE6
    BNE LECD9                   ; ECE8
    LDA PaletteBuffer           ; ECEA
    STA PaletteBytes+8          ; ECED
    STA PaletteBytes+16         ; ECF0
    STA PaletteBytes+24         ; ECF3
    JSR WaitVBlankStart         ; ECF6
    JSR UploadPalette           ; ECF9
    LDA ScrollX                 ; ECFC
    STA PPUSCROLL               ; ECFE
    LDA ScrollY                 ; ED01
    STA PPUSCROLL               ; ED03
    LDA Reg2010_Shadow          ; ED06
    STA VT_GFXCTRL1             ; ED08
    LDA PPUCTRL_Shadow          ; ED0B
    STA PPUCTRL                 ; ED0D
    LDA PPUMASK_Shadow          ; ED10
    STA PPUMASK                 ; ED12
    RTS                         ; ED15
; data region $15ED16-$15ED16 (unused): bank 0AF $ED16: first byte (LDA opcode) of the kernel map routine at $ED16, a redraw of the whole map screen from the camera position: LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 (camera row to draw row), LDA #$1E (30 tile rows), then the row loop $ED24-$ED5D (PHA, column position, JSR $EDA7, wait for the frame, next row, BNE $ED24 at $ED5C) and RTS at $ED5E; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $ED16, and the loop at $ED24 is entered only by its own BNE; the read flag in the log is only the discarded read after the RTS at $ED15; the rest of the head is noted at $ED17
    .byte $A5
; data region $15ED17-$15ED23 (unused): never-run code inside a routine whose bytes before $ED17 are identified: (operand of LDA $5E), STA $60, LDA $62, STA $64, LDA $66, STA $68, LDA #$1E (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives an address in it, and no decoded code branches into it
    .byte $5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LED24:
    PHA                         ; ED24
    LDA CamScreenCol            ; ED25
    STA MapScreenCol            ; ED27
    LDA CamMetaCol              ; ED29
    STA MapMetaCol              ; ED2B
    LDA CamTileCol              ; ED2D
    STA MapTileCol              ; ED2F
    JSR BuildMapRow             ; ED31
    JSR WaitVBlankStart         ; ED34
    JSR UploadMapRow            ; ED37
    INC MapTileRow              ; ED3A
    LDA MapTileRow              ; ED3C
    CMP #$1E                    ; ED3E
    BNE LED44                   ; ED40
    LDA #$00                    ; ED42
LED44:
    STA MapTileRow              ; ED44
    AND #$01                    ; ED46
    BNE LED58                   ; ED48
    INC MapMetaRow              ; ED4A
    LDA MapMetaRow              ; ED4C
    CMP #$10                    ; ED4E
    BCC LED58                   ; ED50
    LDA #$00                    ; ED52
    STA MapMetaRow              ; ED54
    INC MapScreenRow            ; ED56
LED58:
    PLA                         ; ED58
    SEC                         ; ED59
    SBC #$01                    ; ED5A
    BNE LED24                   ; ED5C
    RTS                         ; ED5E
DrawMapScreen:
    LDA CamScreenCol            ; ED5F
    STA MapScreenCol            ; ED61
    LDA CamMetaCol              ; ED63
    STA MapMetaCol              ; ED65
    LDA CamTileCol              ; ED67
    STA MapTileCol              ; ED69
    LDA #$20                    ; ED6B
LED6D:
    PHA                         ; ED6D
    LDA CamScreenRow            ; ED6E
    STA MapScreenRow            ; ED70
    LDA CamMetaRow              ; ED72
    STA MapMetaRow              ; ED74
    LDA CamTileRow              ; ED76
    STA MapTileRow              ; ED78
    JSR BuildMapColumn          ; ED7A
    JSR WaitVBlankStart         ; ED7D
    JSR UploadMapColumn         ; ED80
    JSR FlushVramQueue          ; ED83
    INC MapTileCol              ; ED86
    LDA MapTileCol              ; ED88
    AND #$3F                    ; ED8A
    STA MapTileCol              ; ED8C
    AND #$01                    ; ED8E
    BNE LEDA0                   ; ED90
    INC MapMetaCol              ; ED92
    LDA MapMetaCol              ; ED94
    CMP #$10                    ; ED96
    BCC LEDA0                   ; ED98
    LDA #$00                    ; ED9A
    STA MapMetaCol              ; ED9C
    INC MapScreenCol            ; ED9E
LEDA0:
    PLA                         ; EDA0
    SEC                         ; EDA1
    SBC #$01                    ; EDA2
    BNE LED6D                   ; EDA4
    RTS                         ; EDA6
BuildMapRow:
    JSR MapRowOffset            ; EDA7
    LDA #$10                    ; EDAA
    STA JumpTablePtr            ; EDAC
LEDAE:
    JSR MapScreenIndex          ; EDAE
    JSR MapMetatileOffset       ; EDB1
    JSR GetMapMetatile          ; EDB4
    LDA MapTileCol              ; EDB7
    AND #$1F                    ; EDB9
    TAX                         ; EDBB
    LDA ($04),Y                 ; EDBC
    STA MapRowStrip,X           ; EDBE
    INY                         ; EDC1
    INX                         ; EDC2
    LDA ($04),Y                 ; EDC3
    STA MapRowStrip,X           ; EDC5
    JSR SetMetatileAttribute    ; EDC8
    INC MapTileCol              ; EDCB
    INC MapTileCol              ; EDCD
    LDA MapTileCol              ; EDCF
    AND #$1F                    ; EDD1
    STA MapTileCol              ; EDD3
    AND #$01                    ; EDD5
    BNE LEDE7                   ; EDD7
    INC MapMetaCol              ; EDD9
    LDA MapMetaCol              ; EDDB
    CMP #$10                    ; EDDD
    BCC LEDE7                   ; EDDF
    LDA #$00                    ; EDE1
    STA MapMetaCol              ; EDE3
    INC MapScreenCol            ; EDE5
LEDE7:
    DEC JumpTablePtr            ; EDE7
    BNE LEDAE                   ; EDE9
    LDA MapScrollRequest        ; EDEB
    ORA #$10                    ; EDED
    STA MapScrollRequest        ; EDEF
    LDA MapTileRow              ; EDF1
    STA MapRowPpuAddr           ; EDF3
    LDA #$00                    ; EDF5
    STA MapRowPpuAddr+1         ; EDF7
    ASL MapRowPpuAddr           ; EDF9
    ROL MapRowPpuAddr+1         ; EDFB
    ASL MapRowPpuAddr           ; EDFD
    ROL MapRowPpuAddr+1         ; EDFF
    ASL MapRowPpuAddr           ; EE01
    ROL MapRowPpuAddr+1         ; EE03
    ASL MapRowPpuAddr           ; EE05
    ROL MapRowPpuAddr+1         ; EE07
    ASL MapRowPpuAddr           ; EE09
    ROL MapRowPpuAddr+1         ; EE0B
    LDA MapRowPpuAddr+1         ; EE0D
    CLC                         ; EE0F
    ADC #$20                    ; EE10
    STA MapRowPpuAddr+1         ; EE12
    LDA #$23                    ; EE14
    STA $01                     ; EE16
    LDA MapTileCol              ; EE18
    LSR A                       ; EE1A
    LSR A                       ; EE1B
    CLC                         ; EE1C
    ADC #$C0                    ; EE1D
    STA $00                     ; EE1F
    LDA MapTileRow              ; EE21
    AND #$1C                    ; EE23
    ASL A                       ; EE25
    CLC                         ; EE26
    ADC $00                     ; EE27
    STA $00                     ; EE29
    LDA #$08                    ; EE2B
    STA $0F                     ; EE2D
    LDA $00                     ; EE2F
    AND #$3F                    ; EE31
    TAY                         ; EE33
    LDX VramQueueWrite          ; EE34
LEE36:
    LDA $01                     ; EE36
    STA VramQueue,X             ; EE38
    INX                         ; EE3B
    LDA $00                     ; EE3C
    STA VramQueue,X             ; EE3E
    INX                         ; EE41
    LDA #$00                    ; EE42
    STA VramQueue,X             ; EE44
    INX                         ; EE47
    LDA AttrTableCopy,Y         ; EE48
    STA VramQueue,X             ; EE4B
    INX                         ; EE4E
    LDA $00                     ; EE4F
    CLC                         ; EE51
    ADC #$01                    ; EE52
    STA $00                     ; EE54
    TYA                         ; EE56
    CLC                         ; EE57
    ADC #$01                    ; EE58
    TAY                         ; EE5A
    DEC $0F                     ; EE5B
    BNE LEE36                   ; EE5D
    STX VramQueueWrite          ; EE5F
    RTS                         ; EE61
BuildMapColumn:
    JSR MapRowOffset            ; EE62
    LDA #$0F                    ; EE65
    STA JumpTablePtr            ; EE67
LEE69:
    JSR MapScreenIndex          ; EE69
    JSR MapMetatileOffset       ; EE6C
    JSR GetMapMetatile          ; EE6F
    LDA MapTileRow              ; EE72
    AND #$1F                    ; EE74
    TAX                         ; EE76
    LDA ($04),Y                 ; EE77
    STA MapColumnStrip,X        ; EE79
    INY                         ; EE7C
    INY                         ; EE7D
    INX                         ; EE7E
    LDA ($04),Y                 ; EE7F
    STA MapColumnStrip,X        ; EE81
    JSR SetMetatileAttribute_2  ; EE84
    INC MapTileRow              ; EE87
    INC MapTileRow              ; EE89
    LDA MapTileRow              ; EE8B
    CMP #$1E                    ; EE8D
    BNE LEE93                   ; EE8F
    LDA #$00                    ; EE91
LEE93:
    STA MapTileRow              ; EE93
    AND #$01                    ; EE95
    BNE LEEA7                   ; EE97
    INC MapMetaRow              ; EE99
    LDA MapMetaRow              ; EE9B
    CMP #$10                    ; EE9D
    BCC LEEA7                   ; EE9F
    LDA #$00                    ; EEA1
    STA MapMetaRow              ; EEA3
    INC MapScreenRow            ; EEA5
LEEA7:
    DEC JumpTablePtr            ; EEA7
    BNE LEE69                   ; EEA9
    LDA MapScrollRequest        ; EEAB
    ORA #$20                    ; EEAD
    STA MapScrollRequest        ; EEAF
    LDA MapTileCol              ; EEB1
    STA MapColPpuAddr           ; EEB3
    LDA #$20                    ; EEB5
    STA MapColPpuAddr+1         ; EEB7
    LDA #$23                    ; EEB9
    STA $01                     ; EEBB
    LDA MapTileCol              ; EEBD
    LSR A                       ; EEBF
    LSR A                       ; EEC0
    CLC                         ; EEC1
    ADC #$C0                    ; EEC2
    STA $00                     ; EEC4
    LDA #$08                    ; EEC6
    STA $0F                     ; EEC8
    LDA MapTileCol              ; EECA
    LSR A                       ; EECC
    LSR A                       ; EECD
    TAY                         ; EECE
    LDX VramQueueWrite          ; EECF
LEED1:
    LDA $01                     ; EED1
    STA VramQueue,X             ; EED3
    INX                         ; EED6
    LDA $00                     ; EED7
    STA VramQueue,X             ; EED9
    INX                         ; EEDC
    LDA #$00                    ; EEDD
    STA VramQueue,X             ; EEDF
    INX                         ; EEE2
    LDA AttrTableCopy,Y         ; EEE3
    STA VramQueue,X             ; EEE6
    INX                         ; EEE9
    LDA $00                     ; EEEA
    CLC                         ; EEEC
    ADC #$08                    ; EEED
    STA $00                     ; EEEF
    TYA                         ; EEF1
    CLC                         ; EEF2
    ADC #$08                    ; EEF3
    TAY                         ; EEF5
    DEC $0F                     ; EEF6
    BNE LEED1                   ; EEF8
    STX VramQueueWrite          ; EEFA
    RTS                         ; EEFC
MapRowOffset:
    LDA MapScreenRow            ; EEFD
    STA $00                     ; EEFF
    LDA MapWidth                ; EF01
    ASL A                       ; EF03
    STA $01                     ; EF04
    JSR Multiply8x8             ; EF06
    LDA MapScreenRow            ; EF09
    STA $03                     ; EF0B
    RTS                         ; EF0D
MapScreenIndex:
; matches MapScreenIndex of the map library (Matching Diamonds)
    LDA $02                     ; EF0E
    STA ScreenOffset            ; EF10
    LDA MapScreenRow            ; EF12
    CMP $03                     ; EF14
    BEQ MapScreenIndexAddX      ; EF16
    BCC LEF28                   ; EF18
    LDA ScreenOffset            ; EF1A
    CLC                         ; EF1C
    ADC MapWidth                ; EF1D
    CLC                         ; EF1F
    ADC MapWidth                ; EF20
    STA ScreenOffset            ; EF22
    JSR MapScreenIndexAddX      ; EF24
    RTS                         ; EF27
LEF28:
    LDA ScreenOffset            ; EF28
    SEC                         ; EF2A
    SBC MapWidth                ; EF2B
    SEC                         ; EF2D
    SBC MapWidth                ; EF2E
    STA ScreenOffset            ; EF30
    JSR MapScreenIndexAddX      ; EF32
    RTS                         ; EF35
MapScreenIndexAddX:
    LDA MapScreenCol            ; EF36
    ASL A                       ; EF38
    CLC                         ; EF39
    ADC ScreenOffset            ; EF3A
    STA ScreenOffset            ; EF3C
    RTS                         ; EF3E
MapMetatileOffset:
    LDA MapMetaRow              ; EF3F
    ASL A                       ; EF41
    ASL A                       ; EF42
    ASL A                       ; EF43
    ASL A                       ; EF44
    CLC                         ; EF45
    ADC MapMetaCol              ; EF46
    STA CurObjSlot              ; EF48
    RTS                         ; EF4A
GetMapMetatile:
    LDA ScreenOffset            ; EF4B
    TAY                         ; EF4D
    LDA (MapScreenTable),Y      ; EF4E
    STA $04                     ; EF50
    INY                         ; EF52
    LDA (MapScreenTable),Y      ; EF53
    STA $05                     ; EF55
    LDY CurObjSlot              ; EF57
    LDA ($04),Y                 ; EF59
    STA $04                     ; EF5B
    STA $00                     ; EF5D
    LDA #$00                    ; EF5F
    STA $05                     ; EF61
    STA $01                     ; EF63
    ASL $04                     ; EF65
    ROL $05                     ; EF67
    ASL $04                     ; EF69
    ROL $05                     ; EF6B
    LDA $04                     ; EF6D
    CLC                         ; EF6F
    ADC $00                     ; EF70
    STA $04                     ; EF72
    LDA $05                     ; EF74
    ADC $01                     ; EF76
    STA $05                     ; EF78
    LDA $04                     ; EF7A
    CLC                         ; EF7C
    ADC MapMetatileTable        ; EF7D
    STA $04                     ; EF7F
    LDA $05                     ; EF81
    ADC MapMetatileTable+1      ; EF83
    STA $05                     ; EF85
    LDA MapTileRow              ; EF87
    AND #$01                    ; EF89
    ASL A                       ; EF8B
    TAY                         ; EF8C
    LDA MapTileCol              ; EF8D
    AND #$01                    ; EF8F
    BEQ LEF94                   ; EF91
    INY                         ; EF93
LEF94:
    RTS                         ; EF94
; data region $15EF95-$15EF95 (unused): bank 0AF $EF95: first byte (LDA opcode) of the routine at $EF95 (LDA $17 / TAY / LDA ($78),Y / STA $04 / INY / LDA ($78),Y / STA $05 / LDY $16 / LDA ($04),Y / STA $04 / LDA #$00 / STA $05 / ASL $04 / ROL $05 ...), a kernel map routine (metatile from the screen table ($78) at the row/column in $17/$16); nothing reaches it: it follows the RTS at $EF94, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $EF95; the read flag in the log is only the discarded read after the RTS at $EF94; the bytes after it are noted at $EF96
    .byte $A5
; data region $15EF96-$15EFA2 (unused): never-run code inside a routine whose bytes before $EF96 are identified: (operand of LDA $17), TAY, LDA ($78),Y, STA $04, INY, LDA ($78),Y, STA $05, LDY $16 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives an address in it, and no decoded code branches into it
    .byte $17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04,$85
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $15EFC1-$15F016 (unused): never-run code inside a routine whose bytes before $EFC1 are identified: (operand of LDA $68), AND #$01, ASL, TAY, LDA $69, AND #$01, BEQ $EFCD, INY, LDA ($04),Y, PHA, INY, LDA ($04),Y, PHA, LDA $68, STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives $F009, and no decoded code branches into it
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $15F035-$15F07D (unused): never-run code inside a routine whose bytes before $F035 are identified: (operand of LDA $68), AND #$01, ASL, TAY, LDA $69, AND #$01, BEQ $F041, INY, LDA ($04),Y, PHA, INY, INY, LDA ($04),Y, PHA, LDA $68, STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04 ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 0A0-0AF outside this run gives an address in it, and no decoded code branches into it
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; runs the map scroll when $87 = $80: ApplyMapScroll, MoveMapCamera, edge drawing
    LDA MapScrollRequest        ; F07E
    CMP #$00                    ; F080
    BEQ LF0E7                   ; F082
    CMP #$FF                    ; F084
    BEQ LF0E7                   ; F086
    CMP #$80                    ; F088
    BNE LF0E7                   ; F08A
    LDA MapBlockBank            ; F08C
    STA Addr8000Bank            ; F08E
    JSR MapRom8000              ; F090
    JSR UpdateScreenScrollFlags ; F093
    JSR LimitMapScrollX         ; F096
    JSR ClampMapScrollSpeeds    ; F099
    JSR ApplyMapScroll          ; F09C
    LDA MapBank                 ; F09F
    STA Addr8000Bank            ; F0A1
    JSR MapRom8000              ; F0A3
    JSR DrawMapEdgeRight        ; F0A6
    JSR DrawMapEdgeLeft         ; F0A9
    JSR DrawMapEdgeBottom       ; F0AC
    JSR DrawMapEdgeTop          ; F0AF
    JSR MoveMapCamera           ; F0B2
    LDA #$00                    ; F0B5
    STA $01                     ; F0B7
    LDA MapSpeedY               ; F0B9
    BPL LF0C1                   ; F0BB
    LDA #$FF                    ; F0BD
    STA $01                     ; F0BF
LF0C1:
    LDA CameraY                 ; F0C1
    CLC                         ; F0C3
    ADC MapSpeedY               ; F0C4
    STA CameraY                 ; F0C6
    LDA CameraY+1               ; F0C8
    ADC $01                     ; F0CA
    STA CameraY+1               ; F0CC
    LDA #$00                    ; F0CE
    STA $01                     ; F0D0
    LDA MapSpeedX               ; F0D2
    BPL LF0DA                   ; F0D4
    LDA #$FF                    ; F0D6
    STA $01                     ; F0D8
LF0DA:
    LDA CameraX                 ; F0DA
    CLC                         ; F0DC
    ADC MapSpeedX               ; F0DD
    STA CameraX                 ; F0DF
    LDA CameraX+1               ; F0E1
    ADC $01                     ; F0E3
    STA CameraX+1               ; F0E5
LF0E7:
    RTS                         ; F0E7
ApplyMapScroll:
    LDA MapScrollFlags          ; F0E8
    AND #$01                    ; F0EA
    BEQ LF108                   ; F0EC
    LDA MapSpeedX               ; F0EE
    CMP #$80                    ; F0F0
    BCS LF108                   ; F0F2
    LDA ScrollX                 ; F0F4
    CLC                         ; F0F6
    ADC MapSpeedX               ; F0F7
    STA ScrollX                 ; F0F9
    LSR A                       ; F0FB
    LSR A                       ; F0FC
    LSR A                       ; F0FD
    CMP CamTileCol              ; F0FE
    BEQ LF108                   ; F100
    LDA MapScrollRequest        ; F102
    ORA #$01                    ; F104
    STA MapScrollRequest        ; F106
LF108:
    LDA MapScrollFlags          ; F108
    AND #$02                    ; F10A
    BEQ LF128                   ; F10C
    LDA MapSpeedX               ; F10E
    CMP #$80                    ; F110
    BCC LF128                   ; F112
    LDA ScrollX                 ; F114
    CLC                         ; F116
    ADC MapSpeedX               ; F117
    STA ScrollX                 ; F119
    LSR A                       ; F11B
    LSR A                       ; F11C
    LSR A                       ; F11D
    CMP CamTileCol              ; F11E
    BEQ LF128                   ; F120
    LDA MapScrollRequest        ; F122
    ORA #$02                    ; F124
    STA MapScrollRequest        ; F126
LF128:
    LDA MapScrollFlags          ; F128
    AND #$04                    ; F12A
    BEQ LF14E                   ; F12C
    LDA MapSpeedY               ; F12E
    CMP #$80                    ; F130
    BCS LF14E                   ; F132
    LDA ScrollY                 ; F134
    CLC                         ; F136
    ADC MapSpeedY               ; F137
    CMP #$F0                    ; F139
    BCC LF13F                   ; F13B
    LDA #$00                    ; F13D
LF13F:
    STA ScrollY                 ; F13F
    LSR A                       ; F141
    LSR A                       ; F142
    LSR A                       ; F143
    CMP CamTileRow              ; F144
    BEQ LF14E                   ; F146
    LDA MapScrollRequest        ; F148
    ORA #$04                    ; F14A
    STA MapScrollRequest        ; F14C
LF14E:
    LDA MapScrollFlags          ; F14E
    AND #$08                    ; F150
    BEQ LF173                   ; F152
    LDA MapSpeedY               ; F154
    CMP #$80                    ; F156
    BCC LF173                   ; F158
    LDA ScrollY                 ; F15A
    CLC                         ; F15C
    ADC MapSpeedY               ; F15D
    BCS LF164                   ; F15F
    SEC                         ; F161
    SBC #$10                    ; F162
LF164:
    STA ScrollY                 ; F164
    LSR A                       ; F166
    LSR A                       ; F167
    LSR A                       ; F168
    CMP CamTileRow              ; F169
    BEQ LF173                   ; F16B
    LDA MapScrollRequest        ; F16D
    ORA #$08                    ; F16F
    STA MapScrollRequest        ; F171
LF173:
    RTS                         ; F173
MoveMapCamera:
; map library routine (same code as in Matching Diamonds)
    LDA MapScrollRequest        ; F174
    AND #$01                    ; F176
    BEQ LF1A4                   ; F178
    INC CamTileCol              ; F17A
    LDA CamTileCol              ; F17C
    AND #$1F                    ; F17E
    STA CamTileCol              ; F180
    AND #$01                    ; F182
    BNE LF1A4                   ; F184
    INC CamMetaCol              ; F186
    LDA CamMetaCol              ; F188
    CMP #$10                    ; F18A
    BCC LF1A4                   ; F18C
    LDA #$00                    ; F18E
    STA CamMetaCol              ; F190
    INC CamScreenCol            ; F192
    LDA MapWrap                 ; F194
    AND #$40                    ; F196
    BEQ LF1A4                   ; F198
    LDA CamScreenCol            ; F19A
    CMP MapWidth                ; F19C
    BNE LF1A4                   ; F19E
    LDA #$00                    ; F1A0
    STA CamScreenCol            ; F1A2
LF1A4:
    LDA MapScrollRequest        ; F1A4
    AND #$02                    ; F1A6
    BEQ LF1D7                   ; F1A8
    DEC CamTileCol              ; F1AA
    LDA CamTileCol              ; F1AC
    AND #$1F                    ; F1AE
    STA CamTileCol              ; F1B0
    AND #$01                    ; F1B2
    BEQ LF1D7                   ; F1B4
    DEC CamMetaCol              ; F1B6
    LDA CamMetaCol              ; F1B8
    CMP #$FF                    ; F1BA
    BCC LF1D7                   ; F1BC
    LDA #$0F                    ; F1BE
    STA CamMetaCol              ; F1C0
    DEC CamScreenCol            ; F1C2
    LDA MapWrap                 ; F1C4
    AND #$40                    ; F1C6
    BEQ LF1D7                   ; F1C8
    LDA CamScreenCol            ; F1CA
    CMP #$FF                    ; F1CC
    BNE LF1D7                   ; F1CE
    LDA MapWidth                ; F1D0
    SEC                         ; F1D2
    SBC #$01                    ; F1D3
    STA CamScreenCol            ; F1D5
LF1D7:
    LDA MapScrollRequest        ; F1D7
    AND #$04                    ; F1D9
    BEQ LF20B                   ; F1DB
    INC CamTileRow              ; F1DD
    LDA CamTileRow              ; F1DF
    CMP #$1E                    ; F1E1
    BNE LF1E7                   ; F1E3
    LDA #$00                    ; F1E5
LF1E7:
    STA CamTileRow              ; F1E7
    AND #$01                    ; F1E9
    BNE LF20B                   ; F1EB
    INC CamMetaRow              ; F1ED
    LDA CamMetaRow              ; F1EF
    CMP #$10                    ; F1F1
    BCC LF20B                   ; F1F3
    LDA #$00                    ; F1F5
    STA CamMetaRow              ; F1F7
    INC CamScreenRow            ; F1F9
    LDA MapWrap                 ; F1FB
    AND #$80                    ; F1FD
    BEQ LF20B                   ; F1FF
    LDA CamScreenRow            ; F201
    CMP MapHeight               ; F203
    BNE LF20B                   ; F205
    LDA #$00                    ; F207
    .byte $85,$5E
LF20B:
    LDA MapScrollRequest        ; F20B
    AND #$08                    ; F20D
    BEQ LF242                   ; F20F
    DEC CamTileRow              ; F211
    LDA CamTileRow              ; F213
    CMP #$FF                    ; F215
    BNE LF21B                   ; F217
    LDA #$1D                    ; F219
LF21B:
    STA CamTileRow              ; F21B
    AND #$01                    ; F21D
    BEQ LF242                   ; F21F
    DEC CamMetaRow              ; F221
    LDA CamMetaRow              ; F223
    CMP #$FF                    ; F225
    BCC LF242                   ; F227
    LDA #$0F                    ; F229
    STA CamMetaRow              ; F22B
    DEC CamScreenRow            ; F22D
    LDA MapWrap                 ; F22F
    AND #$80                    ; F231
    BEQ LF242                   ; F233
    LDA CamScreenRow            ; F235
    CMP #$FF                    ; F237
    BNE LF242                   ; F239
    LDA MapHeight               ; F23B
    SEC                         ; F23D
    SBC #$01                    ; F23E
    STA CamScreenRow            ; F240
LF242:
    RTS                         ; F242
DrawMapEdgeRight:
; map library routine
    LDA MapScrollRequest        ; F243
    AND #$01                    ; F245
    BEQ LF281                   ; F247
    LDA CamScreenRow            ; F249
    STA MapScreenRow            ; F24B
    LDA CamScreenCol            ; F24D
    STA MapScreenCol            ; F24F
    LDA CamMetaRow              ; F251
    STA MapMetaRow              ; F253
    LDA CamMetaCol              ; F255
    CLC                         ; F257
    ADC #$10                    ; F258
    CMP #$10                    ; F25A
    BCC LF26F                   ; F25C
    INC MapScreenCol            ; F25E
    PHA                         ; F260
    LDA MapScreenCol            ; F261
    CMP MapWidth                ; F263
    BNE LF26B                   ; F265
    LDA #$00                    ; F267
    STA MapScreenCol            ; F269
LF26B:
    PLA                         ; F26B
    SEC                         ; F26C
    SBC #$10                    ; F26D
LF26F:
    STA MapMetaCol              ; F26F
    LDA CamTileRow              ; F271
    STA MapTileRow              ; F273
    LDA CamTileCol              ; F275
    CLC                         ; F277
    ADC #$20                    ; F278
    AND #$1F                    ; F27A
    STA MapTileCol              ; F27C
    JSR BuildMapColumn          ; F27E
LF281:
    RTS                         ; F281
DrawMapEdgeLeft:
; map library routine
    LDA MapScrollRequest        ; F282
    AND #$02                    ; F284
    BEQ LF2A3                   ; F286
    LDA CamScreenRow            ; F288
    STA MapScreenRow            ; F28A
    LDA CamScreenCol            ; F28C
    STA MapScreenCol            ; F28E
    LDA CamMetaRow              ; F290
    STA MapMetaRow              ; F292
    LDA CamMetaCol              ; F294
    STA MapMetaCol              ; F296
    LDA CamTileRow              ; F298
    STA MapTileRow              ; F29A
    LDA CamTileCol              ; F29C
    STA MapTileCol              ; F29E
    JSR BuildMapColumn          ; F2A0
LF2A3:
    RTS                         ; F2A3
DrawMapEdgeBottom:
; map library routine
    LDA MapScrollRequest        ; F2A4
    AND #$04                    ; F2A6
    BEQ LF2E7                   ; F2A8
    LDA CamScreenRow            ; F2AA
    STA MapScreenRow            ; F2AC
    LDA CamScreenCol            ; F2AE
    STA MapScreenCol            ; F2B0
    LDA CamMetaRow              ; F2B2
    CLC                         ; F2B4
    ADC #$0F                    ; F2B5
    CMP #$10                    ; F2B7
    BCC LF2CC                   ; F2B9
    INC MapScreenRow            ; F2BB
    PHA                         ; F2BD
    LDA MapScreenRow            ; F2BE
    CMP MapHeight               ; F2C0
    BNE LF2C8                   ; F2C2
    LDA #$00                    ; F2C4
    STA MapScreenRow            ; F2C6
LF2C8:
    PLA                         ; F2C8
    SEC                         ; F2C9
    SBC #$10                    ; F2CA
LF2CC:
    STA MapMetaRow              ; F2CC
    LDA CamMetaCol              ; F2CE
    STA MapMetaCol              ; F2D0
    LDA CamTileRow              ; F2D2
    CLC                         ; F2D4
    ADC #$1E                    ; F2D5
    CMP #$1E                    ; F2D7
    BCC LF2DE                   ; F2D9
    SEC                         ; F2DB
    SBC #$1E                    ; F2DC
LF2DE:
    STA MapTileRow              ; F2DE
    LDA CamTileCol              ; F2E0
    STA MapTileCol              ; F2E2
    JSR BuildMapRow             ; F2E4
LF2E7:
    RTS                         ; F2E7
DrawMapEdgeTop:
    LDA MapScrollRequest        ; F2E8
    AND #$08                    ; F2EA
    BEQ LF309                   ; F2EC
    LDA CamScreenRow            ; F2EE
    STA MapScreenRow            ; F2F0
    LDA CamScreenCol            ; F2F2
    STA MapScreenCol            ; F2F4
    LDA CamMetaRow              ; F2F6
    STA MapMetaRow              ; F2F8
    LDA CamMetaCol              ; F2FA
    STA MapMetaCol              ; F2FC
    LDA CamTileRow              ; F2FE
    STA MapTileRow              ; F300
    LDA CamTileCol              ; F302
    STA MapTileCol              ; F304
    JSR BuildMapRow             ; F306
LF309:
    RTS                         ; F309
LimitMapScrollX:
    LDA MapWrap                 ; F30A
    AND #$40                    ; F30C
    BNE LF34D                   ; F30E
    LDA MapSpeedX               ; F310
    CMP #$80                    ; F312
    BCS LF32F                   ; F314
    LDA #$10                    ; F316
    STA $0F                     ; F318
    JSR CheckMapRightEdge       ; F31A
    BCC LF32F                   ; F31D
    LDA ScrollX                 ; F31F
    AND #$0F                    ; F321
    BEQ LF32B                   ; F323
    LDA MapScrollFlags          ; F325
    AND #$01                    ; F327
    BNE LF32F                   ; F329
LF32B:
    LDA #$00                    ; F32B
    STA MapSpeedX               ; F32D
LF32F:
    LDA MapSpeedX               ; F32F
    CMP #$80                    ; F331
    BCC LF34D                   ; F333
    LDA CamScreenCol            ; F335
    BNE LF34D                   ; F337
    LDA CamMetaCol              ; F339
    BNE LF34D                   ; F33B
    LDA ScrollX                 ; F33D
    AND #$0F                    ; F33F
    BEQ LF349                   ; F341
    LDA MapScrollFlags          ; F343
    AND #$02                    ; F345
    BNE LF34D                   ; F347
LF349:
    LDA #$00                    ; F349
    STA MapSpeedX               ; F34B
LF34D:
    LDA MapWrap                 ; F34D
    AND #$80                    ; F34F
    BNE LF390                   ; F351
    LDA MapSpeedY               ; F353
    CMP #$80                    ; F355
    BCS LF372                   ; F357
    LDA #$0F                    ; F359
    STA $0F                     ; F35B
    JSR CheckMapBottomEdge      ; F35D
    BCC LF372                   ; F360
    LDA ScrollY                 ; F362
    AND #$0F                    ; F364
    BEQ LF36E                   ; F366
    LDA MapScrollFlags          ; F368
    AND #$04                    ; F36A
    BNE LF372                   ; F36C
LF36E:
    LDA #$00                    ; F36E
    STA MapSpeedY               ; F370
LF372:
    LDA MapSpeedY               ; F372
    CMP #$80                    ; F374
    BCC LF390                   ; F376
    LDA CamScreenRow            ; F378
    BNE LF390                   ; F37A
    LDA CamMetaRow              ; F37C
    BNE LF390                   ; F37E
    LDA ScrollY                 ; F380
    AND #$0F                    ; F382
    BEQ LF38C                   ; F384
    LDA MapScrollFlags          ; F386
    AND #$08                    ; F388
    BNE LF390                   ; F38A
LF38C:
    LDA #$00                    ; F38C
    STA MapSpeedY               ; F38E
LF390:
    RTS                         ; F390
GetMapScreenInfo:
    LDA MapScreenRow            ; F391
    STA $00                     ; F393
    LDA MapWidth                ; F395
    STA $01                     ; F397
    JSR Multiply8x8             ; F399
    LDA $02                     ; F39C
    CLC                         ; F39E
    ADC MapScreenCol            ; F39F
    TAY                         ; F3A1
    LDA (MapScreenInfoTable),Y  ; F3A2
    RTS                         ; F3A4
ClampMapScrollSpeeds:
; clamps $7F then $7E unless $95 bit 6/7 set (LimitMapScrollX variant)
    LDA MapWrap                 ; F3A5
    AND #$40                    ; F3A7
    BNE LF41A                   ; F3A9
    LDA MapSpeedX               ; F3AB
    CMP #$80                    ; F3AD
    BCS LF3E4                   ; F3AF
    LDA MapTileCol              ; F3B1
    AND #$01                    ; F3B3
    BEQ LF3E4                   ; F3B5
    LDA ScrollX                 ; F3B7
    CLC                         ; F3B9
    ADC MapSpeedX               ; F3BA
    LSR A                       ; F3BC
    LSR A                       ; F3BD
    LSR A                       ; F3BE
    CMP MapTileCol              ; F3BF
    BEQ LF3E4                   ; F3C1
    LDA #$11                    ; F3C3
    STA $0F                     ; F3C5
    JSR CheckMapRightEdge       ; F3C7
    BCS LF3DB                   ; F3CA
    LDA MapMetaCol              ; F3CC
    CMP #$0F                    ; F3CE
    BCC LF3E4                   ; F3D0
    INC MapScreenCol            ; F3D2
    JSR GetMapScreenInfo        ; F3D4
    AND #$01                    ; F3D7
    BNE LF3E4                   ; F3D9
LF3DB:
    LDA #$08                    ; F3DB
    SEC                         ; F3DD
    SBC ScrollX                 ; F3DE
    AND #$07                    ; F3E0
    STA MapSpeedX               ; F3E2
LF3E4:
    LDA MapSpeedX               ; F3E4
    CMP #$80                    ; F3E6
    BCC LF41A                   ; F3E8
    LDA MapTileCol              ; F3EA
    AND #$01                    ; F3EC
    BNE LF41A                   ; F3EE
    LDA ScrollX                 ; F3F0
    CLC                         ; F3F2
    ADC MapSpeedX               ; F3F3
    LSR A                       ; F3F5
    LSR A                       ; F3F6
    LSR A                       ; F3F7
    CMP MapTileCol              ; F3F8
    BEQ LF41A                   ; F3FA
    LDA MapScreenCol            ; F3FC
    ORA MapMetaCol              ; F3FE
    BEQ LF40F                   ; F400
    LDA MapMetaCol              ; F402
    BNE LF41A                   ; F404
    DEC MapScreenCol            ; F406
    JSR GetMapScreenInfo        ; F408
    AND #$02                    ; F40B
    BNE LF41A                   ; F40D
LF40F:
    LDA ScrollX                 ; F40F
    AND #$07                    ; F411
    EOR #$FF                    ; F413
    CLC                         ; F415
    ADC #$01                    ; F416
    STA MapSpeedX               ; F418
LF41A:
    LDA MapWrap                 ; F41A
    AND #$80                    ; F41C
    BNE LF48F                   ; F41E
    LDA MapSpeedY               ; F420
    CMP #$80                    ; F422
    BCS LF459                   ; F424
    LDA MapTileRow              ; F426
    AND #$01                    ; F428
    BEQ LF459                   ; F42A
    LDA ScrollY                 ; F42C
    CLC                         ; F42E
    ADC MapSpeedY               ; F42F
    LSR A                       ; F431
    LSR A                       ; F432
    LSR A                       ; F433
    CMP MapTileRow              ; F434
    BEQ LF459                   ; F436
    LDA #$10                    ; F438
    STA $0F                     ; F43A
    JSR CheckMapBottomEdge      ; F43C
    BCS LF450                   ; F43F
    LDA MapMetaRow              ; F441
    CMP #$0E                    ; F443
    BCC LF459                   ; F445
    INC MapScreenRow            ; F447
    JSR GetMapScreenInfo        ; F449
    AND #$04                    ; F44C
    BNE LF459                   ; F44E
LF450:
    LDA #$08                    ; F450
    SEC                         ; F452
    SBC ScrollY                 ; F453
    AND #$07                    ; F455
    STA MapSpeedY               ; F457
LF459:
    LDA MapSpeedY               ; F459
    CMP #$80                    ; F45B
    BCC LF48F                   ; F45D
    LDA MapTileRow              ; F45F
    AND #$01                    ; F461
    BNE LF48F                   ; F463
    LDA ScrollY                 ; F465
    CLC                         ; F467
    ADC MapSpeedY               ; F468
    LSR A                       ; F46A
    LSR A                       ; F46B
    LSR A                       ; F46C
    CMP MapTileRow              ; F46D
    BEQ LF48F                   ; F46F
    LDA MapScreenRow            ; F471
    ORA MapMetaRow              ; F473
    BEQ LF484                   ; F475
    LDA MapMetaRow              ; F477
    BNE LF48F                   ; F479
    DEC MapScreenRow            ; F47B
    JSR GetMapScreenInfo        ; F47D
    AND #$08                    ; F480
    BNE LF48F                   ; F482
LF484:
    LDA ScrollY                 ; F484
    AND #$07                    ; F486
    EOR #$FF                    ; F488
    CLC                         ; F48A
    ADC #$01                    ; F48B
    STA MapSpeedY               ; F48D
LF48F:
    RTS                         ; F48F
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; F490
    STA MapScreenRow            ; F492
    LDA CamScreenCol            ; F494
    STA MapScreenCol            ; F496
    LDA CamMetaRow              ; F498
    STA MapMetaRow              ; F49A
    LDA CamMetaCol              ; F49C
    STA MapMetaCol              ; F49E
    LDA CamTileRow              ; F4A0
    STA MapTileRow              ; F4A2
    LDA CamTileCol              ; F4A4
    STA MapTileCol              ; F4A6
    LDA MapScrollFlags          ; F4A8
    AND #$50                    ; F4AA
    BNE LF4EC                   ; F4AC
    LDA MapMetaRow              ; F4AE
    BNE LF4CD                   ; F4B0
    LDA MapTileRow              ; F4B2
    AND #$01                    ; F4B4
    BNE LF4CD                   ; F4B6
    LDA ScrollY                 ; F4B8
    AND #$07                    ; F4BA
    BNE LF4CD                   ; F4BC
    LDA MapScrollFlags          ; F4BE
    AND #$03                    ; F4C0
    STA MapScrollFlags          ; F4C2
    JSR GetMapScreenInfo        ; F4C4
    AND #$0C                    ; F4C7
    ORA MapScrollFlags          ; F4C9
    STA MapScrollFlags          ; F4CB
LF4CD:
    LDA MapMetaCol              ; F4CD
    BNE LF4EC                   ; F4CF
    LDA MapTileCol              ; F4D1
    AND #$01                    ; F4D3
    BNE LF4EC                   ; F4D5
    LDA ScrollX                 ; F4D7
    AND #$07                    ; F4D9
    BNE LF4EC                   ; F4DB
    LDA MapScrollFlags          ; F4DD
    AND #$0C                    ; F4DF
    STA MapScrollFlags          ; F4E1
    JSR GetMapScreenInfo        ; F4E3
    AND #$03                    ; F4E6
    ORA MapScrollFlags          ; F4E8
    STA MapScrollFlags          ; F4EA
LF4EC:
    RTS                         ; F4EC
CheckMapRightEdge:
    LDA CamScreenCol            ; F4ED
    STA $00                     ; F4EF
    LDA #$00                    ; F4F1
    STA $01                     ; F4F3
    ASL $00                     ; F4F5
    ROL $01                     ; F4F7
    ASL $00                     ; F4F9
    ROL $01                     ; F4FB
    ASL $00                     ; F4FD
    ROL $01                     ; F4FF
    ASL $00                     ; F501
    ROL $01                     ; F503
    LDA $00                     ; F505
    CLC                         ; F507
    ADC CamMetaCol              ; F508
    STA $00                     ; F50A
    LDA $01                     ; F50C
    ADC #$00                    ; F50E
    STA $01                     ; F510
    LDA $00                     ; F512
    CLC                         ; F514
    ADC $0F                     ; F515
    STA $00                     ; F517
    LDA $01                     ; F519
    ADC #$00                    ; F51B
    STA $01                     ; F51D
    LDA $00                     ; F51F
    SEC                         ; F521
    SBC MapRightLimit           ; F522
    LDA $01                     ; F524
    SBC MapRightLimit+1         ; F526
    RTS                         ; F528
CheckMapBottomEdge:
    LDA CamScreenRow            ; F529
    STA $00                     ; F52B
    LDA #$00                    ; F52D
    STA $01                     ; F52F
    ASL $00                     ; F531
    ROL $01                     ; F533
    ASL $00                     ; F535
    ROL $01                     ; F537
    ASL $00                     ; F539
    ROL $01                     ; F53B
    ASL $00                     ; F53D
    ROL $01                     ; F53F
    LDA $00                     ; F541
    CLC                         ; F543
    ADC CamMetaRow              ; F544
    STA $00                     ; F546
    LDA $01                     ; F548
    ADC #$00                    ; F54A
    STA $01                     ; F54C
    LDA $00                     ; F54E
    CLC                         ; F550
    ADC $0F                     ; F551
    STA $00                     ; F553
    LDA $01                     ; F555
    ADC #$00                    ; F557
    STA $01                     ; F559
    LDA $00                     ; F55B
    SEC                         ; F55D
    SBC MapBottomLimit          ; F55E
    LDA $01                     ; F560
    SBC MapBottomLimit+1        ; F562
    RTS                         ; F564
SetMetatileAttribute:
    LDA MapTileRow              ; F565
    AND #$1C                    ; F567
    ASL A                       ; F569
    ASL A                       ; F56A
    ASL A                       ; F56B
    ORA MapTileCol              ; F56C
    LSR A                       ; F56E
    LSR A                       ; F56F
    TAX                         ; F570
    LDA MapTileCol              ; F571
    AND #$02                    ; F573
    LSR A                       ; F575
    LSR A                       ; F576
    PHP                         ; F577
    LDA MapTileRow              ; F578
    AND #$02                    ; F57A
    LSR A                       ; F57C
    PLP                         ; F57D
    ROL A                       ; F57E
    ASL A                       ; F57F
    ASL A                       ; F580
    LDY #$04                    ; F581
    CLC                         ; F583
    ADC ($04),Y                 ; F584
    TAY                         ; F586
    LDA AttrTableCopy,X         ; F587
    AND LF5D3,Y                 ; F58A
    ORA LF5C3,Y                 ; F58D
    STA AttrTableCopy,X         ; F590
    RTS                         ; F593
SetMetatileAttribute_2:
    LDA MapTileRow              ; F594
    AND #$1C                    ; F596
    ASL A                       ; F598
    ASL A                       ; F599
    ASL A                       ; F59A
    ORA MapTileCol              ; F59B
    LSR A                       ; F59D
    LSR A                       ; F59E
    TAX                         ; F59F
    LDA MapTileCol              ; F5A0
    AND #$02                    ; F5A2
    LSR A                       ; F5A4
    LSR A                       ; F5A5
    PHP                         ; F5A6
    LDA MapTileRow              ; F5A7
    AND #$02                    ; F5A9
    LSR A                       ; F5AB
    PLP                         ; F5AC
    ROL A                       ; F5AD
    ASL A                       ; F5AE
    ASL A                       ; F5AF
    LDY #$04                    ; F5B0
    CLC                         ; F5B2
    ADC ($04),Y                 ; F5B3
    TAY                         ; F5B5
    LDA AttrTableCopy,X         ; F5B6
    AND LF5D3,Y                 ; F5B9
    ORA LF5C3,Y                 ; F5BC
    STA AttrTableCopy,X         ; F5BF
    RTS                         ; F5C2
LF5C3:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF5D3:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
    LDA Addr8000Bank            ; F5E3
    PHA                         ; F5E5
    LDA MapBlockBank            ; F5E6
    STA Addr8000Bank            ; F5E8
    JSR MapRom8000              ; F5EA
    LDA JumpTarget+1            ; F5ED
    STA $00                     ; F5EF
    LDA MapWidth                ; F5F1
    STA $01                     ; F5F3
    JSR Multiply8x8             ; F5F5
    LDA $02                     ; F5F8
    CLC                         ; F5FA
    ADC $15                     ; F5FB
    ASL A                       ; F5FD
    TAY                         ; F5FE
    LDA (MapHeaderWord78),Y     ; F5FF
    STA $04                     ; F601
    INY                         ; F603
    LDA (MapHeaderWord78),Y     ; F604
    STA $05                     ; F606
    LDA JumpTarget              ; F608
    AND #$F0                    ; F60A
    STA $0F                     ; F60C
    LDA $14                     ; F60E
    LSR A                       ; F610
    LSR A                       ; F611
    LSR A                       ; F612
    LSR A                       ; F613
    CLC                         ; F614
    ADC $0F                     ; F615
    TAY                         ; F617
    LDA ($04),Y                 ; F618
    STA $04                     ; F61A
    LDA #$00                    ; F61C
    STA $05                     ; F61E
    ASL $04                     ; F620
    ROL $05                     ; F622
    ASL $04                     ; F624
    ROL $05                     ; F626
    LDA $04                     ; F628
    CLC                         ; F62A
    ADC MapHeaderWord7C         ; F62B
    STA $04                     ; F62D
    LDA $05                     ; F62F
    ADC MapHeaderWord7C+1       ; F631
    STA $05                     ; F633
    LDA JumpTarget              ; F635
    AND #$08                    ; F637
    LSR A                       ; F639
    LSR A                       ; F63A
    STA $0F                     ; F63B
    LDA $14                     ; F63D
    AND #$08                    ; F63F
    LSR A                       ; F641
    LSR A                       ; F642
    LSR A                       ; F643
    CLC                         ; F644
    ADC $0F                     ; F645
    TAY                         ; F647
    LDA ($04),Y                 ; F648
    TAY                         ; F64A
    PLA                         ; F64B
    STA Addr8000Bank            ; F64C
    JSR MapRom8000              ; F64E
    TYA                         ; F651
    RTS                         ; F652
; data region $15F653-$15F655 (unused): bank 0AF $F653-$F655: the first two instructions of the kernel map routine at $F653: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in and return in A the metatile number at the position $12-$15 from the screen table ($72); PLA at $F68B restores the bank, RTS at $F692; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $F653; $F656, where the static decode starts, is no entry of its own (the PLA at $F68B takes what this PHA pushes); no recording runs it
    .byte $A5,$30,$48
    LDA MapBank                 ; F656
    STA Addr8000Bank            ; F658
    JSR MapRom8000              ; F65A
    LDA JumpTarget+1            ; F65D
    STA $00                     ; F65F
    LDA MapWidth                ; F661
    STA $01                     ; F663
    JSR Multiply8x8             ; F665
    LDA $02                     ; F668
    CLC                         ; F66A
    ADC $15                     ; F66B
    ASL A                       ; F66D
    TAY                         ; F66E
    LDA (MapScreenTable),Y      ; F66F
    STA $04                     ; F671
    INY                         ; F673
    LDA (MapScreenTable),Y      ; F674
    STA $05                     ; F676
    LDA JumpTarget              ; F678
    AND #$F0                    ; F67A
    STA $0F                     ; F67C
    LDA $14                     ; F67E
    LSR A                       ; F680
    LSR A                       ; F681
    LSR A                       ; F682
    LSR A                       ; F683
    CLC                         ; F684
    ADC $0F                     ; F685
    TAY                         ; F687
    LDA ($04),Y                 ; F688
    TAY                         ; F68A
    PLA                         ; F68B
    STA Addr8000Bank            ; F68C
    JSR MapRom8000              ; F68E
    TYA                         ; F691
    RTS                         ; F692
; data region $15F693-$15F695 (unused): bank 0AF $F693-$F695: the first two instructions of the kernel map routine at $F693: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in, take the screen's metatile at the position $12-$15 from the screen table ($72), multiply it by 5, add the metatile table pointer and return the byte for the quadrant in A; PLA at $F70A restores the bank, RTS at $F711; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0A0-0AF gives $F693; $F696, where the static decode starts, is no entry of its own (the PLA at $F70A takes what this PHA pushes); no recording runs it
    .byte $A5,$30,$48
    LDA MapBank                 ; F696
    STA Addr8000Bank            ; F698
    JSR MapRom8000              ; F69A
    LDA JumpTarget+1            ; F69D
    STA $00                     ; F69F
    LDA MapWidth                ; F6A1
    STA $01                     ; F6A3
    JSR Multiply8x8             ; F6A5
    LDA $02                     ; F6A8
    CLC                         ; F6AA
    ADC $15                     ; F6AB
    ASL A                       ; F6AD
    TAY                         ; F6AE
    LDA (MapScreenTable),Y      ; F6AF
    STA $04                     ; F6B1
    INY                         ; F6B3
    LDA (MapScreenTable),Y      ; F6B4
    STA $05                     ; F6B6
    LDA JumpTarget              ; F6B8
    AND #$F0                    ; F6BA
    STA $0F                     ; F6BC
    LDA $14                     ; F6BE
    LSR A                       ; F6C0
    LSR A                       ; F6C1
    LSR A                       ; F6C2
    LSR A                       ; F6C3
    CLC                         ; F6C4
    ADC $0F                     ; F6C5
    TAY                         ; F6C7
    LDA ($04),Y                 ; F6C8
    STA $04                     ; F6CA
    STA $0F                     ; F6CC
    LDA #$00                    ; F6CE
    STA $05                     ; F6D0
    ASL $04                     ; F6D2
    ROL $05                     ; F6D4
    ASL $04                     ; F6D6
    ROL $05                     ; F6D8
    LDA $04                     ; F6DA
    CLC                         ; F6DC
    ADC $0F                     ; F6DD
    STA $04                     ; F6DF
    LDA $05                     ; F6E1
    ADC #$00                    ; F6E3
    STA $05                     ; F6E5
    LDA $04                     ; F6E7
    CLC                         ; F6E9
    ADC MapMetatileTable        ; F6EA
    STA $04                     ; F6EC
    LDA $05                     ; F6EE
    ADC MapMetatileTable+1      ; F6F0
    STA $05                     ; F6F2
    LDA JumpTarget              ; F6F4
    AND #$08                    ; F6F6
    LSR A                       ; F6F8
    LSR A                       ; F6F9
    STA $0F                     ; F6FA
    LDA $14                     ; F6FC
    AND #$08                    ; F6FE
    LSR A                       ; F700
    LSR A                       ; F701
    LSR A                       ; F702
    CLC                         ; F703
    ADC $0F                     ; F704
    TAY                         ; F706
    LDA ($04),Y                 ; F707
    TAY                         ; F709
    PLA                         ; F70A
    STA Addr8000Bank            ; F70B
    JSR MapRom8000              ; F70D
    TYA                         ; F710
    RTS                         ; F711
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; F712
    STA $0F                     ; F714
    LDA JumpTarget              ; F716
    CLC                         ; F718
    ADC ScrollY                 ; F719
    SEC                         ; F71B
    SBC CameraY                 ; F71C
    LSR A                       ; F71E
    LSR A                       ; F71F
    LSR A                       ; F720
    STA JumpTarget              ; F721
    LDA $14                     ; F723
    CLC                         ; F725
    ADC ScrollX                 ; F726
    SEC                         ; F728
    SBC CameraX                 ; F729
    LSR A                       ; F72B
    LSR A                       ; F72C
    LSR A                       ; F72D
    STA $14                     ; F72E
    LDA #$00                    ; F730
    STA JumpTarget+1            ; F732
    ASL JumpTarget              ; F734
    ROL JumpTarget+1            ; F736
    ASL JumpTarget              ; F738
    ROL JumpTarget+1            ; F73A
    ASL JumpTarget              ; F73C
    ROL JumpTarget+1            ; F73E
    ASL JumpTarget              ; F740
    ROL JumpTarget+1            ; F742
    ASL JumpTarget              ; F744
    ROL JumpTarget+1            ; F746
    LDA JumpTarget              ; F748
    CLC                         ; F74A
    ADC $14                     ; F74B
    STA JumpTarget              ; F74D
    LDA JumpTarget+1            ; F74F
    CLC                         ; F751
    ADC #$20                    ; F752
    STA JumpTarget+1            ; F754
    LDX VramQueueWrite          ; F756
    LDA JumpTarget+1            ; F758
    STA VramQueue,X             ; F75A
    INX                         ; F75D
    LDA JumpTarget              ; F75E
    STA VramQueue,X             ; F760
    INX                         ; F763
    LDA #$00                    ; F764
    ORA #$40                    ; F766
    STA VramQueue,X             ; F768
    INX                         ; F76B
    LDA $0F                     ; F76C
    STA VramQueue,X             ; F76E
    INX                         ; F771
    STX VramQueueWrite          ; F772
    .byte $60
DrawObjects:
    LDA NMIFlag                 ; F775
    ORA #$20                    ; F777
    STA NMIFlag                 ; F779
    LDX #$00                    ; F77B
    STX CurObjSlot              ; F77D
LF77F:
    LDX CurObjSlot              ; F77F
    LDA $60B8,X                 ; F781
    AND #$C0                    ; F784
    BEQ LF7D5                   ; F786
    LDA $6058,X                 ; F788
    CMP #$FF                    ; F78B
    BEQ LF7D5                   ; F78D
    LDA $60C8,X                 ; F78F
    AND #$80                    ; F792
    BNE LF7B6                   ; F794
    LDA $6020,X                 ; F796
    SEC                         ; F799
    SBC CameraY                 ; F79A
    STA $6048,X                 ; F79C
    LDA $6028,X                 ; F79F
    SBC CameraY+1               ; F7A2
    BNE LF7D5                   ; F7A4
    LDA $6038,X                 ; F7A6
    SEC                         ; F7A9
    SBC CameraX                 ; F7AA
    STA $6050,X                 ; F7AC
    LDA $6040,X                 ; F7AF
    SBC CameraX+1               ; F7B2
    BNE LF7D5                   ; F7B4
LF7B6:
    LDA $6048,X                 ; F7B6
    STA SprDrawY                ; F7B9
    LDA $6050,X                 ; F7BB
    STA SprDrawX                ; F7BE
    LDA $6060,X                 ; F7C0
    STA SprDrawFlip             ; F7C3
    LDA $6160,X                 ; F7C5
    STA SprChrSetup             ; F7C8
    LDA $6158,X                 ; F7CA
    STA Addr8000Bank            ; F7CD
    JSR MapRom8000              ; F7CF
    JSR DrawObject              ; F7D2
LF7D5:
    LDX CurObjSlot              ; F7D5
    INX                         ; F7D7
    STX CurObjSlot              ; F7D8
    CPX #$08                    ; F7DA
    BNE LF77F                   ; F7DC
    LDA NMIFlag                 ; F7DE
    AND #$DF                    ; F7E0
    STA NMIFlag                 ; F7E2
    RTS                         ; F7E4
DrawObject:
    LDA $6058,X                 ; F7E5
    ASL A                       ; F7E8
    TAY                         ; F7E9
    LDA $8001,Y                 ; F7EA
    STA $04                     ; F7ED
    LDA $8002,Y                 ; F7EF
    STA $05                     ; F7F2
    BCC LF800                   ; F7F4
    LDA $8101,Y                 ; F7F6
    STA $04                     ; F7F9
    LDA $8102,Y                 ; F7FB
    STA $05                     ; F7FE
LF800:
    LDA $60E8,X                 ; F800
    AND #$80                    ; F803
    BEQ LF818                   ; F805
    JSR SetObjectChrBanks       ; F807
    JSR SetObjectPalettes       ; F80A
    JSR SetObjectHitbox         ; F80D
    LDA $60E8,X                 ; F810
    AND #$7F                    ; F813
    STA $60E8,X                 ; F815
LF818:
    JSR DrawSpriteRecord        ; F818
    RTS                         ; F81B
SetObjectHitbox:
    LDY #$0A                    ; F81C
    LDA ($04),Y                 ; F81E
    STA $6130,X                 ; F820
    INY                         ; F823
    LDA ($04),Y                 ; F824
    STA $6138,X                 ; F826
    INY                         ; F829
    LDA ($04),Y                 ; F82A
    STA $6140,X                 ; F82C
    INY                         ; F82F
    LDA ($04),Y                 ; F830
    STA $6148,X                 ; F832
    INY                         ; F835
    LDA ($04),Y                 ; F836
    STA $61D0,X                 ; F838
    INY                         ; F83B
    LDA ($04),Y                 ; F83C
    STA $61D8,X                 ; F83E
    INY                         ; F841
    LDA ($04),Y                 ; F842
    STA $61E0,X                 ; F844
    INY                         ; F847
    LDA ($04),Y                 ; F848
    STA $61E8,X                 ; F84A
    RTS                         ; F84D
SetObjectChrBanks:
    LDY #$00                    ; F84E
    LDA ($04),Y                 ; F850
    STA $00                     ; F852
    INY                         ; F854
    LDA ($04),Y                 ; F855
    STA $01                     ; F857
SetSpriteChrBanks:
    LSR $01                     ; F859
    ROR $00                     ; F85B
    LSR $01                     ; F85D
    ROR $00                     ; F85F
    LSR $01                     ; F861
    ROR $00                     ; F863
    LSR $01                     ; F865
    ROR $00                     ; F867
    LSR $01                     ; F869
    ROR $00                     ; F86B
    LSR $01                     ; F86D
    ROR $00                     ; F86F
    LDA Reg2010_Shadow          ; F871
    AND #$08                    ; F873
    BEQ LF882                   ; F875
    LDA LaunchChrBase           ; F877
    ASL A                       ; F879
    CLC                         ; F87A
    ADC #$04                    ; F87B
    CLC                         ; F87D
    ADC $00                     ; F87E
    STA $00                     ; F880
LF882:
    LDA Reg2010_Shadow          ; F882
    AND #$08                    ; F884
    BNE LF896                   ; F886
    LDA LaunchChrBase           ; F888
    ASL A                       ; F88A
    CLC                         ; F88B
    ADC #$04                    ; F88C
    ASL A                       ; F88E
    ASL A                       ; F88F
    ASL A                       ; F890
    CLC                         ; F891
    ADC $00                     ; F892
    STA $00                     ; F894
LF896:
    LDA SprChrSetup             ; F896
    AND #$07                    ; F898
    STA $01                     ; F89A
    LDA SprChrSetup             ; F89C
    AND #$F0                    ; F89E
    LSR A                       ; F8A0
    LSR A                       ; F8A1
    LSR A                       ; F8A2
    LSR A                       ; F8A3
    LSR A                       ; F8A4
    LSR A                       ; F8A5
    TAY                         ; F8A6
LF8A7:
    LDA $00                     ; F8A7
    STA a:ChrBank1000,Y         ; F8A9
    INY                         ; F8AC
    TYA                         ; F8AD
    AND #$03                    ; F8AE
    TAY                         ; F8B0
    INC $00                     ; F8B1
    DEC $01                     ; F8B3
    BNE LF8A7                   ; F8B5
    RTS                         ; F8B7
SetObjectPalettes:
    LDX #$00                    ; F8B8
    LDY #$02                    ; F8BA
    STY $03                     ; F8BC
SetObjectPalettesNext:
    LDY $03                     ; F8BE
    LDA ($04),Y                 ; F8C0
    STA $00                     ; F8C2
    INY                         ; F8C4
    LDA ($04),Y                 ; F8C5
    STA $01                     ; F8C7
    INY                         ; F8C9
    STY $03                     ; F8CA
    LDA $00                     ; F8CC
    ORA $01                     ; F8CE
    BNE LF8D5                   ; F8D0
    JMP LF964                   ; F8D2
LF8D5:
    LDA $03                     ; F8D5
    SEC                         ; F8D7
    SBC #$04                    ; F8D8
    ASL A                       ; F8DA
    CLC                         ; F8DB
    ADC #$10                    ; F8DC
    TAX                         ; F8DE
    LDY #$00                    ; F8DF
    INY                         ; F8E1
    INX                         ; F8E2
    LDA ($00),Y                 ; F8E3
    INY                         ; F8E5
    STA PaletteBuffer,X         ; F8E6
    INX                         ; F8E9
    LDA ($00),Y                 ; F8EA
    INY                         ; F8EC
    STA PaletteBuffer,X         ; F8ED
    INX                         ; F8F0
    LDA ($00),Y                 ; F8F1
    INY                         ; F8F3
    STA PaletteBuffer,X         ; F8F4
    INX                         ; F8F7
    TXA                         ; F8F8
    SEC                         ; F8F9
    SBC #$04                    ; F8FA
    CLC                         ; F8FC
    ADC #$20                    ; F8FD
    TAX                         ; F8FF
    LDA ($00),Y                 ; F900
    INY                         ; F902
    STA PaletteBuffer,X         ; F903
    INX                         ; F906
    LDA ($00),Y                 ; F907
    INY                         ; F909
    STA PaletteBuffer,X         ; F90A
    INX                         ; F90D
    LDA ($00),Y                 ; F90E
    INY                         ; F910
    STA PaletteBuffer,X         ; F911
    INX                         ; F914
    LDA ($00),Y                 ; F915
    INY                         ; F917
    STA PaletteBuffer,X         ; F918
    INX                         ; F91B
    TXA                         ; F91C
    SEC                         ; F91D
    SBC #$04                    ; F91E
    CLC                         ; F920
    ADC #$20                    ; F921
    TAX                         ; F923
    LDA ($00),Y                 ; F924
    INY                         ; F926
    STA PaletteBuffer,X         ; F927
    INX                         ; F92A
    LDA ($00),Y                 ; F92B
    INY                         ; F92D
    STA PaletteBuffer,X         ; F92E
    INX                         ; F931
    LDA ($00),Y                 ; F932
    INY                         ; F934
    STA PaletteBuffer,X         ; F935
    INX                         ; F938
    LDA ($00),Y                 ; F939
    INY                         ; F93B
    STA PaletteBuffer,X         ; F93C
    INX                         ; F93F
    TXA                         ; F940
    SEC                         ; F941
    SBC #$04                    ; F942
    CLC                         ; F944
    ADC #$20                    ; F945
    TAX                         ; F947
    LDA ($00),Y                 ; F948
    INY                         ; F94A
    STA PaletteBuffer,X         ; F94B
    INX                         ; F94E
    LDA ($00),Y                 ; F94F
    INY                         ; F951
    STA PaletteBuffer,X         ; F952
    INX                         ; F955
    LDA ($00),Y                 ; F956
    INY                         ; F958
    STA PaletteBuffer,X         ; F959
    INX                         ; F95C
    LDA ($00),Y                 ; F95D
    INY                         ; F95F
    STA PaletteBuffer,X         ; F960
    INX                         ; F963
LF964:
    LDY $03                     ; F964
    CPY #$0A                    ; F966
    BEQ LF96D                   ; F968
    JMP SetObjectPalettesNext   ; F96A
LF96D:
    LDX CurObjSlot              ; F96D
    RTS                         ; F96F
DrawSpriteRecord:
    LDY #$13                    ; F970
    LDA ($04),Y                 ; F972
    STA $06                     ; F974
    INY                         ; F976
LF977:
    LDX OAMRotate               ; F977
    LDA ($04),Y                 ; F979
    CLC                         ; F97B
    ADC SprDrawY                ; F97C
    STA OAMBuffer,X             ; F97E
    INY                         ; F981
    LDA ($04),Y                 ; F982
    CLC                         ; F984
    ADC SprDrawX                ; F985
    STA OAMSprites+3,X          ; F987
    INY                         ; F98A
    LDA SprChrSetup             ; F98B
    AND #$F0                    ; F98D
    CLC                         ; F98F
    ADC ($04),Y                 ; F990
    STA OAMSprites+1,X          ; F992
    INY                         ; F995
    LDA SprDrawFlip             ; F996
    AND #$21                    ; F998
    EOR ($04),Y                 ; F99A
    STA OAMSprites+2,X          ; F99C
    INY                         ; F99F
    LDA SprDrawX                ; F9A0
    SEC                         ; F9A2
    SBC OAMSprites+3,X          ; F9A3
    BCS LF9AA                   ; F9A6
    EOR #$FF                    ; F9A8
LF9AA:
    CMP #$80                    ; F9AA
    BCC LF9B3                   ; F9AC
    LDA #$F4                    ; F9AE
    STA OAMBuffer,X             ; F9B0
LF9B3:
    LDA OAMRotate               ; F9B3
    CLC                         ; F9B5
    ADC #$C4                    ; F9B6
    STA OAMRotate               ; F9B8
    DEC $06                     ; F9BA
    BNE LF977                   ; F9BC
    RTS                         ; F9BE
ClrACTFun:
    LDA #$F8                    ; F9BF
    STA OAMBuffer               ; F9C1
    STA OAMSprites+4            ; F9C4
    STA OAMSprites+8            ; F9C7
    STA OAMSprites+12           ; F9CA
    STA OAMSprites+16           ; F9CD
    STA OAMSprites+20           ; F9D0
    STA OAMSprites+24           ; F9D3
    STA OAMSprites+28           ; F9D6
    STA OAMSprites+32           ; F9D9
    STA OAMSprites+36           ; F9DC
    STA OAMSprites+40           ; F9DF
    STA OAMSprites+44           ; F9E2
    STA OAMSprites+48           ; F9E5
    STA OAMSprites+52           ; F9E8
    STA OAMSprites+56           ; F9EB
    STA OAMSprites+60           ; F9EE
    STA OAMSprites+64           ; F9F1
    STA OAMSprites+68           ; F9F4
    STA OAMSprites+72           ; F9F7
    STA OAMSprites+76           ; F9FA
    STA OAMSprites+80           ; F9FD
    STA OAMSprites+84           ; FA00
    STA OAMSprites+88           ; FA03
    STA OAMSprites+92           ; FA06
    STA OAMSprites+96           ; FA09
    STA OAMSprites+100          ; FA0C
    STA OAMSprites+104          ; FA0F
    STA OAMSprites+108          ; FA12
    STA OAMSprites+112          ; FA15
    STA OAMSprites+116          ; FA18
    STA OAMSprites+120          ; FA1B
    STA OAMSprites+124          ; FA1E
    STA OAMSprites+128          ; FA21
    STA OAMSprites+132          ; FA24
    STA OAMSprites+136          ; FA27
    STA OAMSprites+140          ; FA2A
    STA OAMSprites+144          ; FA2D
    STA OAMSprites+148          ; FA30
    STA OAMSprites+152          ; FA33
    STA OAMSprites+156          ; FA36
    STA OAMSprites+160          ; FA39
    STA OAMSprites+164          ; FA3C
    STA OAMSprites+168          ; FA3F
    STA OAMSprites+172          ; FA42
    STA OAMSprites+176          ; FA45
    STA OAMSprites+180          ; FA48
    STA OAMSprites+184          ; FA4B
    STA OAMSprites+188          ; FA4E
    STA OAMSprites+192          ; FA51
    STA OAMSprites+196          ; FA54
    STA OAMSprites+200          ; FA57
    STA OAMSprites+204          ; FA5A
    STA OAMSprites+208          ; FA5D
    STA OAMSprites+212          ; FA60
    STA OAMSprites+216          ; FA63
    STA OAMSprites+220          ; FA66
    STA OAMSprites+224          ; FA69
    STA OAMSprites+228          ; FA6C
    STA OAMSprites+232          ; FA6F
    STA OAMSprites+236          ; FA72
    STA OAMSprites+240          ; FA75
    STA OAMSprites+244          ; FA78
    STA OAMSprites+248          ; FA7B
    STA OAMSprites+252          ; FA7E
    LDA OAMRotate               ; FA81
    CLC                         ; FA83
    ADC #$4C                    ; FA84
    STA OAMRotate               ; FA86
    RTS                         ; FA88
DrawSpriteByIndex:
    ASL A                       ; FA89
    TAY                         ; FA8A
    LDA B0AC_8001,Y             ; FA8B
    STA $04                     ; FA8E
    LDA B0AC_8001+1,Y           ; FA90
    STA $05                     ; FA93
    BCC LFAA1                   ; FA95
    LDA B0AC_8101,Y             ; FA97
    STA $04                     ; FA9A
    LDA B0AC_8102,Y             ; FA9C
    STA $05                     ; FA9F
LFAA1:
    JSR DrawSpriteRecord        ; FAA1
    RTS                         ; FAA4
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FAA5
    JSR LoadPaletteBlock1       ; FAA8
    JSR LoadPaletteBlock2       ; FAAB
    JSR LoadPaletteBlock3       ; FAAE
    RTS                         ; FAB1
LoadPaletteBlock0:
    LDY #$00                    ; FAB2
    LDX #$00                    ; FAB4
    JSR CopyPaletteBlock        ; FAB6
    RTS                         ; FAB9
LoadPaletteBlock1:
    LDY #$10                    ; FABA
    LDX #$04                    ; FABC
    JSR CopyPaletteBlock        ; FABE
    RTS                         ; FAC1
LoadPaletteBlock2:
    LDY #$20                    ; FAC2
    LDX #$08                    ; FAC4
    JSR CopyPaletteBlock        ; FAC6
    RTS                         ; FAC9
LoadPaletteBlock3:
    LDY #$30                    ; FACA
    LDX #$0C                    ; FACC
    JSR CopyPaletteBlock        ; FACE
    RTS                         ; FAD1
CopyPaletteBlock:
    LDA ($04),Y                 ; FAD2
    STA PaletteBytes+16,X       ; FAD4
    INY                         ; FAD7
    LDA ($04),Y                 ; FAD8
    STA PaletteBytes+17,X       ; FADA
    INY                         ; FADD
    LDA ($04),Y                 ; FADE
    STA PaletteBytes+18,X       ; FAE0
    INY                         ; FAE3
    LDA ($04),Y                 ; FAE4
    STA PaletteBytes+19,X       ; FAE6
    INY                         ; FAE9
    LDA ($04),Y                 ; FAEA
    STA PaletteBytes+48,X       ; FAEC
    INY                         ; FAEF
    LDA ($04),Y                 ; FAF0
    STA PaletteBytes+49,X       ; FAF2
    INY                         ; FAF5
    LDA ($04),Y                 ; FAF6
    STA PaletteBytes+50,X       ; FAF8
    INY                         ; FAFB
    LDA ($04),Y                 ; FAFC
    STA PaletteBytes+51,X       ; FAFE
    INY                         ; FB01
    LDA ($04),Y                 ; FB02
    STA PaletteBytes+80,X       ; FB04
    INY                         ; FB07
    LDA ($04),Y                 ; FB08
    STA PaletteBytes+81,X       ; FB0A
    INY                         ; FB0D
    LDA ($04),Y                 ; FB0E
    STA PaletteBytes+82,X       ; FB10
    INY                         ; FB13
    LDA ($04),Y                 ; FB14
    STA PaletteBytes+83,X       ; FB16
    INY                         ; FB19
    LDA ($04),Y                 ; FB1A
    STA PaletteBytes+112,X      ; FB1C
    INY                         ; FB1F
    LDA ($04),Y                 ; FB20
    STA PaletteBytes+113,X      ; FB22
    INY                         ; FB25
    LDA ($04),Y                 ; FB26
    STA PaletteBytes+114,X      ; FB28
    INY                         ; FB2B
    LDA ($04),Y                 ; FB2C
    STA PaletteBytes+115,X      ; FB2E
    LDA PaletteBuffer,X         ; FB31
    STA PaletteBytes+16,X       ; FB34
    RTS                         ; FB37
ProMain:
    CLD                         ; FB38
    SEI                         ; FB39
    LDX #$FF                    ; FB3A
    TXS                         ; FB3C
    LDA #$00                    ; FB3D
    STA PPUCTRL                 ; FB3F
    STA PPUMASK                 ; FB42
    STA PPUSCROLL               ; FB45
    STA PPUSCROLL               ; FB48
    STA VT_TIMER_IRQOFF         ; FB4B
    LDX #$02                    ; FB4E
LFB50:
    BIT PPUSTATUS               ; FB50
    BPL LFB50                   ; FB53
LFB55:
    BIT PPUSTATUS               ; FB55
    BMI LFB55                   ; FB58
    DEX                         ; FB5A
    BNE LFB50                   ; FB5B
    LDA #$C0                    ; FB5D
    STA JOY2                    ; FB5F
    LDX #$00                    ; FB62
    LDA #$3F                    ; FB64
    STA PPUADDR                 ; FB66
    LDA #$00                    ; FB69
    STA PPUADDR                 ; FB6B
LFB6E:
    LDA #$3F                    ; FB6E
    STA PPUDATA                 ; FB70
    DEX                         ; FB73
    BNE LFB6E                   ; FB74
    LDA #$20                    ; FB76
    STA PPUADDR                 ; FB78
    LDA #$00                    ; FB7B
    STA PPUADDR                 ; FB7D
    LDX #$00                    ; FB80
    LDY #$00                    ; FB82
LFB84:
    LDA #$00                    ; FB84
    STA PPUDATA                 ; FB86
    INY                         ; FB89
    BNE LFB84                   ; FB8A
    INX                         ; FB8C
    CPX #$10                    ; FB8D
    BNE LFB84                   ; FB8F
    LDA #$00                    ; FB91
    LDX #$00                    ; FB93
LFB95:
    STA $00,X                   ; FB95
    STA OAMBuffer,X             ; FB97
    STA VramQueue,X             ; FB9A
    STA PaletteBuffer,X         ; FB9D
    STA SndMuteRequest,X        ; FBA0
    STA PlayerX,X               ; FBA3
    STA $0700,X                 ; FBA6
    INX                         ; FBA9
    BNE LFB95                   ; FBAA
    LDA MenuArg2018             ; FBAC
    STA Reg2018_Shadow          ; FBAF
    LDA MenuArgChrBase          ; FBB1
    STA LaunchChrBase           ; FBB4
    LDA MenuArgSubGame          ; FBB6
    STA LaunchSubGame           ; FBB9
    LDA #$00                    ; FBBB
    STA SND_CHN                 ; FBBD
    LDA #<NMIAPPFun             ; FBC0
    STA NMIFunPtr               ; FBC2
    LDA #>NMIAPPFun             ; FBC4
    STA NMIFunPtrHi             ; FBC6
    LDA #<LFCBA                 ; FBC8
    STA IRQFunPtr               ; FBCA
    LDA #>LFCBA                 ; FBCC
    STA IRQFunPtrHi             ; FBCE
    LDA #$00                    ; FBD0
    STA IRQEnable               ; FBD2
    LDA #$FF                    ; FBD4
    STA PortC000Val             ; FBD6
    LDA #$80                    ; FBD8
    STA PPUCTRL                 ; FBDA
    LDA #$1E                    ; FBDD
    STA PPUMASK                 ; FBDF
    CLI                         ; FBE2
MainLoop:
    LDA #$80                    ; FBE3
    STA NMIFlag                 ; FBE5
    LDA #$88                    ; FBE7
    STA PPUCTRL_Shadow          ; FBE9
    LDA #$00                    ; FBEB
    STA PPUMASK_Shadow          ; FBED
    LDA #$FE                    ; FBEF
    STA SndRequest              ; FBF1
    JSR ClrACTFun               ; FBF4
    JSR RunGame                 ; FBF7
    LDA NMIFlag                 ; FBFA
    AND #$7F                    ; FBFC
    STA NMIFlag                 ; FBFE
    JSR WaitNMI                 ; FC00
    JMP MainLoop                ; FC03
NMI:
    PHP                         ; FC06
    PHA                         ; FC07
    TXA                         ; FC08
    PHA                         ; FC09
    TYA                         ; FC0A
    PHA                         ; FC0B
    JSR JmpNMIFunPtr            ; FC0C
    LDA Addr8000Bank            ; FC0F
    PHA                         ; FC11
    LDA #$0C                    ; FC12
    STA Addr8000Bank            ; FC14
    JSR MapRom8000              ; FC16
    JSR RunSoundDriver          ; FC19
    PLA                         ; FC1C
    STA Addr8000Bank            ; FC1D
    JSR MapRom8000              ; FC1F
    PLA                         ; FC22
    TAY                         ; FC23
    PLA                         ; FC24
    TAX                         ; FC25
    PLA                         ; FC26
    PLP                         ; FC27
    RTI                         ; FC28
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FC29
; data region $15FC2C-$15FC2C (unused): RTS after the JMP ($003C) at $FC29 that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $FC2C)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FC2D
    LDA #$00                    ; FC30
    STA NmiClearedBytes         ; FC32
    STA NmiClearedBytes+1       ; FC34
    STA NmiClearedBytes+2       ; FC36
    JSR UpdateTimerIrq          ; FC38
    LDA PPUCTRL_Shadow          ; FC3B
    AND #$7F                    ; FC3D
    STA PPUCTRL                 ; FC3F
    LDA PPUMASK_Shadow          ; FC42
    AND #$E7                    ; FC44
    STA PPUMASK                 ; FC46
    LDA NMIFlag                 ; FC49
    AND #$80                    ; FC4B
    BNE LFC80                   ; FC4D
    LDA FrameCounter            ; FC4F
    CLC                         ; FC51
    ADC #$01                    ; FC52
    STA FrameCounter            ; FC54
    LDA FrameCounterMid         ; FC56
    ADC #$00                    ; FC58
    STA FrameCounterMid         ; FC5A
    LDA FrameCounterHi          ; FC5C
    ADC #$00                    ; FC5E
    STA FrameCounterHi          ; FC60
    JSR WriteChrBanks           ; FC62
    JSR UploadMapRow            ; FC65
    JSR UploadMapColumn         ; FC68
    JSR FlushVramQueue          ; FC6B
    JSR UploadPalette           ; FC6E
    LDA #$00                    ; FC71
    STA VT_DMACTRL              ; FC73
    LDA #$00                    ; FC76
    STA OAMADDR                 ; FC78
    LDA #$02                    ; FC7B
    STA OAMDMA                  ; FC7D
LFC80:
    LDA ScrollX                 ; FC80
    STA PPUSCROLL               ; FC82
    LDA ScrollY                 ; FC85
    STA PPUSCROLL               ; FC87
    LDA Reg4106_Shadow          ; FC8A
    STA VT_4106                 ; FC8C
    LDA Reg2010_Shadow          ; FC8F
    STA VT_GFXCTRL1             ; FC91
    LDA Reg2018_Shadow          ; FC94
    STA VT_CHR_VA18             ; FC96
    LDA PPUCTRL_Shadow          ; FC99
    ORA #$80                    ; FC9B
    STA PPUCTRL                 ; FC9D
    LDA PPUMASK_Shadow          ; FCA0
    STA PPUMASK                 ; FCA2
    RTS                         ; FCA5
IRQ:
    PHP                         ; FCA6
    PHA                         ; FCA7
    TXA                         ; FCA8
    PHA                         ; FCA9
    TYA                         ; FCAA
    PHA                         ; FCAB
    JSR JmpIRQFunPtr            ; FCAC
    PLA                         ; FCAF
    TAY                         ; FCB0
    PLA                         ; FCB1
    TAX                         ; FCB2
    PLA                         ; FCB3
    PLP                         ; FCB4
    RTI                         ; FCB5
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FCB6
    .byte $60
LFCBA:
    LDY #$0A                    ; FCBA
LFCBC:
    DEY                         ; FCBC
    BNE LFCBC                   ; FCBD
    LDA #$00                    ; FCBF
    STA VT_TIMER_IRQOFF         ; FCC1
    LDA IrqPpuAddrHi            ; FCC4
    STA PPUADDR                 ; FCC6
    LDA IrqPpuAddrLo            ; FCC9
    STA PPUADDR                 ; FCCB
    LDA IrqScrollX              ; FCCE
    STA PPUSCROLL               ; FCD0
    LDA IrqScrollY              ; FCD3
    STA PPUSCROLL               ; FCD5
    LDA IrqPPUCTRL              ; FCD8
    STA PPUCTRL                 ; FCDA
    LDA IrqPPUMASK              ; FCDD
    STA PPUMASK                 ; FCDF
    RTS                         ; FCE2
LFCE3:
    .byte $00
LFCE4:
    .byte $00
LFCE5:
    .byte $00
LFCE6:
    .byte $00
LFCE7:
    .byte $00
LFCE8:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FCE9
    CLD                         ; FCEB
    SEI                         ; FCEC
    LDX #$FF                    ; FCED
    TXS                         ; FCEF
    LDA #$00                    ; FCF0
    STA PPUCTRL                 ; FCF2
    STA PPUMASK                 ; FCF5
    STA PPUSCROLL               ; FCF8
    STA PPUSCROLL               ; FCFB
    STA VT_TIMER_IRQOFF         ; FCFE
    LDA #$00                    ; FD01
    STA SND_CHN                 ; FD03
    LDA #$C0                    ; FD06
    STA JOY2                    ; FD08
LFD0B:
    LDA PPUSTATUS               ; FD0B
    BMI LFD0B                   ; FD0E
LFD10:
    LDA PPUSTATUS               ; FD10
    BPL LFD10                   ; FD13
    LDA #$3F                    ; FD15
    STA PPUADDR                 ; FD17
    LDA #$00                    ; FD1A
    STA PPUADDR                 ; FD1C
    LDX #$00                    ; FD1F
LFD21:
    LDA #$0E                    ; FD21
    STA PPUDATA                 ; FD23
    INX                         ; FD26
    BNE LFD21                   ; FD27
    TYA                         ; FD29
    PHA                         ; FD2A
    LDA LFCE3,Y                 ; FD2B
    PHA                         ; FD2E
    LDA LFCE4,Y                 ; FD2F
    PHA                         ; FD32
    LDA LFCE5,Y                 ; FD33
    PHA                         ; FD36
    LDA LFCE6,Y                 ; FD37
    PHA                         ; FD3A
    LDA LFCE7,Y                 ; FD3B
    PHA                         ; FD3E
    LDA LFCE8,Y                 ; FD3F
    PHA                         ; FD42
    LDX #$00                    ; FD43
LFD45:
    LDA LFD57,X                 ; FD45
    STA MapRowStrip,X           ; FD48
    INX                         ; FD4B
    TXA                         ; FD4C
    CLC                         ; FD4D
    ADC #$57                    ; FD4E
    CMP #$83                    ; FD50
    BNE LFD45                   ; FD52
    JMP MapRowStrip             ; FD54
LFD57:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
LFD83:
    .byte $00,$05
    .addr LFD87                 ; FD85
LFD87:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
LFD99:
    .byte $00,$05
    .addr LFD9D                 ; FD9B
LFD9D:
    .byte $02,$8E,$7E,$FF
LFDA1:
    .byte $00,$04
    .addr LFDA5                 ; FDA3
LFDA5:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F
; data region $15FDB8-$15FDB8 (sound): end byte $FF of the stream at $FDA5 (sound 7: sound pointer table entry 7 = header $FDA1, channel 4), read by the sound driver when the stream ends; the stream was cut off before its end in recorded play
    .byte $FF
LFDB9:
    .byte $01,$04
    .addr LFDC0                 ; FDBB
    .byte $05
    .addr LFDF0                 ; FDBE
LFDC0:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
LFDF0:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
LFE2F:
    .byte $00,$05
    .addr LFE33                 ; FE31
LFE33:
    .byte $03,$EA,$EF,$0A,$ED,$01,$EF,$05,$ED,$ED,$EE,$ED,$EE,$ED,$EE,$ED
    .byte $9E,$8D,$7E,$6D,$5E,$4D,$3E,$2D,$1E,$1D,$FF
LFE4E:
    .byte $02,$00
    .addr LFE58                 ; FE50
    .byte $01
    .addr LFECE                 ; FE53
    .byte $02
    .addr LFF25                 ; FE56
LFE58:
    .byte $E9,$30,$EA,$02,$D7,$B1,$17,$72,$E3,$90,$00,$E4,$B0,$E3,$00,$E4
    .byte $90,$E3,$00,$E4,$B0,$E3,$00,$41,$41,$41,$41,$90,$50,$40,$50,$E4
    .byte $90,$E3,$50,$40,$50,$21,$21,$21,$21,$70,$40,$30,$40,$E4,$B0,$E3
    .byte $40,$30,$40,$B0,$70,$40,$50,$E4,$B0,$E3,$70,$40,$50,$E4,$91,$E3
    .byte $01,$41,$91,$71,$51,$41,$21,$40,$40,$E2,$01,$E3,$41,$B1,$00,$00
    .byte $91,$B1,$71,$E4,$90,$90,$E3,$51,$70,$50,$40,$20,$41,$01,$E4,$91
    .byte $B1,$90,$91,$E3,$50,$70,$50,$40,$20,$41,$41,$41,$41,$93,$C3,$C3
    .byte $C3,$FE,$FF
    .addr LFE58                 ; FECB
; data region $15FECD-$15FECD (unused): $FD after the FE FF jump word $FE58 at $FECB that ends the stream $FE58 (sound $28): the jump is always taken, so the $FD is never read
    .byte $FD
LFECE:
    .byte $EA,$02,$D7,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$01,$41,$91,$41,$21
    .byte $41,$71,$41,$71,$41,$01,$41,$71,$21,$51,$21,$41,$41,$C1,$41,$C1
    .byte $21,$51,$41,$71,$01,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$91,$41
    .byte $01,$41,$FE,$FF
    .addr LFECE                 ; FF22
; data region $15FF24-$15FF24 (unused): $FD after the FE FF jump word $FECE at $FF22 (stream $FECE of sound $28), never read
    .byte $FD
LFF25:
    .byte $EA,$02,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$01,$C1,$01
    .byte $C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$01,$C1,$C1,$01,$01,$C1,$41
    .byte $C1,$01,$C1,$C1,$41,$FE,$FF
    .addr LFF25                 ; FF6C
; data region $15FF6E-$15FF6E (unused): $FD after the FE FF jump word $FF25 at $FF6C (stream $FF25 of sound $28), never read
    .byte $FD
LFF6F:
    .byte $00,$04
    .addr LFF73                 ; FF71
LFF73:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
; data region $15FF84-$15FFBF (other): $00 fill after the last sound stream ($FF73-$FF83, sound 10) before the vectors
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
