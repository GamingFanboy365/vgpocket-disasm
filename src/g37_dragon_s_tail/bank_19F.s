; Dragon's Tail -- bank $19F, file $33E000-$33FFFF, CPU $E000-$FFFF
; code 3497 bytes, CPU data 37, graphics 0, untouched 5820
.segment "BANK_19F"

; data region $33E000-$33E000 (unused): bank number byte: $0E, the first byte of program bank 19F (like $08 at 19C:$8000 and $0C at 19E:$C000); no instruction operand, word or immediate pair in banks 19C-19F reads $E000 (the words at $338938/$33C279 are inside instructions/sprite data)
    .byte $0E
; data region $33E001-$33E027 (unused): five stack helpers on a byte stack at $0600 with its pointer in $0D ($E001 init, $E006 push, $E00F pop, $E017 push with Y, $E020 pop with Y, each ending RTS), byte-identical to Sea Destroyer's $E001-$E027 and found in about 40 games; no JSR/JMP operand, word or immediate pair for these entries in banks 19C-19F ($E001 at $8E2C is in the note period table, $0F $E0 at $866F is AND #$0F and the next opcode)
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
    STA $04                     ; E14D
    PLA                         ; E14F
    STA $05                     ; E150
    LDA ($04),Y                 ; E152
    STA $02                     ; E154
    INY                         ; E156
    LDA ($04),Y                 ; E157
    STA $03                     ; E159
    JMP ($0002)                 ; E15B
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
; data region $33E17A-$33E189 (unused): three tiny state helpers that nothing calls ($E17A STA StateMinor, $E17D StateMinor = (StateMinor AND #$F0) + $10, $E187 INC StateMinor; RTS each), byte-identical to Sea Destroyer's; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E18A
    LSR A                       ; E18C
    STA VT_PRG_8000             ; E18D
    RTS                         ; E190
MapRomA000:
    LDA AddrA000Bank            ; E191
    LSR A                       ; E193
    STA VT_PRG_A000             ; E194
    RTS                         ; E197
WriteChrBanks:
    LDA ChrBank0000             ; E198
    STA VT_CHR_0000             ; E19A
    LDA ChrBank0800             ; E19D
    STA VT_CHR_0800             ; E19F
    LDA ChrBank1000             ; E1A2
    STA VT_CHR_1000             ; E1A4
    LDA ChrBank1400             ; E1A7
    STA VT_CHR_1400             ; E1A9
    LDA ChrBank1800             ; E1AC
    STA VT_CHR_1800             ; E1AE
    LDA ChrBank1C00             ; E1B1
    STA VT_CHR_1C00             ; E1B3
    RTS                         ; E1B6
BiosKeyFun:
    JSR ReadPadsTwice           ; E1B7
    RTS                         ; E1BA
ReadPadsTwice:
    LDX #$00                    ; E1BB
    JSR ReadPadsRaw             ; E1BD
    LDX #$02                    ; E1C0
    JSR ReadPadsRaw             ; E1C2
    LDA $00                     ; E1C5
    CMP $02                     ; E1C7
    BNE ClearPads               ; E1C9
    LDA $01                     ; E1CB
    CMP $03                     ; E1CD
    BNE ClearPads               ; E1CF
    LDX #$00                    ; E1D1
    JSR UpdatePadEdges          ; E1D3
    INX                         ; E1D6
UpdatePadEdges:
    LDA $00,X                   ; E1D7
    STA $0F                     ; E1D9
    EOR PadHeld,X               ; E1DB
    AND $00,X                   ; E1DD
    STA PadPressed,X            ; E1DF
    LDA $0F                     ; E1E1
    STA PadHeld,X               ; E1E3
    RTS                         ; E1E5
ClearPads:
    LDA #$00                    ; E1E6
    STA PadHeld                 ; E1E8
    STA PadHeld2                ; E1EA
    STA PadPressed              ; E1EC
    STA PadPressed2             ; E1EE
    RTS                         ; E1F0
ReadPadsRaw:
    LDA #$01                    ; E1F1
    STA JOY1                    ; E1F3
    LDA #$00                    ; E1F6
    STA JOY1                    ; E1F8
    LDY #$08                    ; E1FB
LE1FD:
    LDA JOY1                    ; E1FD
    AND #$01                    ; E200
    STA $04                     ; E202
    LSR A                       ; E204
    ORA $04                     ; E205
    LSR A                       ; E207
    ROL $00,X                   ; E208
    LDA JOY2                    ; E20A
    AND #$01                    ; E20D
    STA $05                     ; E20F
    LSR A                       ; E211
    ORA $05                     ; E212
    LSR A                       ; E214
    ROL $01,X                   ; E215
    DEY                         ; E217
    BNE LE1FD                   ; E218
    RTS                         ; E21A
LE21B:
    RTS                         ; E21B
NmiVramBurst:
    LDA MapScrollRequest        ; E21C
    AND #$10                    ; E21E
    BEQ LE21B                   ; E220
    LDA MapScrollRequest        ; E222
    AND #$EF                    ; E224
    STA MapScrollRequest        ; E226
    LDA PPUCTRL_Shadow          ; E228
    AND #$7F                    ; E22A
    AND #$FB                    ; E22C
    STA PPUCTRL                 ; E22E
    TSX                         ; E231
    STX NmiSavedSP              ; E232
    LDX #$FF                    ; E234
    TXS                         ; E236
    LDA MapRowPpuAddr+1         ; E237
    STA PPUADDR                 ; E239
    LDA MapRowPpuAddr           ; E23C
    STA PPUADDR                 ; E23E
    PLA                         ; E241
    STA PPUDATA                 ; E242
    PLA                         ; E245
    STA PPUDATA                 ; E246
    PLA                         ; E249
    STA PPUDATA                 ; E24A
    PLA                         ; E24D
    STA PPUDATA                 ; E24E
    PLA                         ; E251
    STA PPUDATA                 ; E252
    PLA                         ; E255
    STA PPUDATA                 ; E256
    PLA                         ; E259
    STA PPUDATA                 ; E25A
    PLA                         ; E25D
    STA PPUDATA                 ; E25E
    PLA                         ; E261
    STA PPUDATA                 ; E262
    PLA                         ; E265
    STA PPUDATA                 ; E266
    PLA                         ; E269
    STA PPUDATA                 ; E26A
    PLA                         ; E26D
    STA PPUDATA                 ; E26E
    PLA                         ; E271
    STA PPUDATA                 ; E272
    PLA                         ; E275
    STA PPUDATA                 ; E276
    PLA                         ; E279
    STA PPUDATA                 ; E27A
    PLA                         ; E27D
    STA PPUDATA                 ; E27E
    PLA                         ; E281
    STA PPUDATA                 ; E282
    PLA                         ; E285
    STA PPUDATA                 ; E286
    PLA                         ; E289
    STA PPUDATA                 ; E28A
    PLA                         ; E28D
    STA PPUDATA                 ; E28E
    PLA                         ; E291
    STA PPUDATA                 ; E292
    PLA                         ; E295
    STA PPUDATA                 ; E296
    PLA                         ; E299
    STA PPUDATA                 ; E29A
    PLA                         ; E29D
    STA PPUDATA                 ; E29E
    PLA                         ; E2A1
    STA PPUDATA                 ; E2A2
    PLA                         ; E2A5
    STA PPUDATA                 ; E2A6
    PLA                         ; E2A9
    STA PPUDATA                 ; E2AA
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
    LDX NmiSavedSP              ; E2C1
    TXS                         ; E2C3
    RTS                         ; E2C4
LE2C5:
    RTS                         ; E2C5
UploadMapColumn:
    LDA MapScrollRequest        ; E2C6
    AND #$20                    ; E2C8
    BEQ LE2C5                   ; E2CA
    LDA MapScrollRequest        ; E2CC
    AND #$DF                    ; E2CE
    STA MapScrollRequest        ; E2D0
    LDA PPUCTRL_Shadow          ; E2D2
    AND #$7F                    ; E2D4
    ORA #$04                    ; E2D6
    STA PPUCTRL                 ; E2D8
    TSX                         ; E2DB
    STX NmiSavedSP              ; E2DC
    LDX #$1F                    ; E2DE
    TXS                         ; E2E0
    LDA MapColPpuAddr+1         ; E2E1
    STA PPUADDR                 ; E2E3
    LDA MapColPpuAddr           ; E2E6
    CLC                         ; E2E8
    ADC #$00                    ; E2E9
    STA PPUADDR                 ; E2EB
    PLA                         ; E2EE
    STA PPUDATA                 ; E2EF
    PLA                         ; E2F2
    STA PPUDATA                 ; E2F3
    PLA                         ; E2F6
    STA PPUDATA                 ; E2F7
    PLA                         ; E2FA
    STA PPUDATA                 ; E2FB
    PLA                         ; E2FE
    STA PPUDATA                 ; E2FF
    PLA                         ; E302
    STA PPUDATA                 ; E303
    PLA                         ; E306
    STA PPUDATA                 ; E307
    PLA                         ; E30A
    STA PPUDATA                 ; E30B
    PLA                         ; E30E
    STA PPUDATA                 ; E30F
    PLA                         ; E312
    STA PPUDATA                 ; E313
    PLA                         ; E316
    STA PPUDATA                 ; E317
    PLA                         ; E31A
    STA PPUDATA                 ; E31B
    PLA                         ; E31E
    STA PPUDATA                 ; E31F
    PLA                         ; E322
    STA PPUDATA                 ; E323
    PLA                         ; E326
    STA PPUDATA                 ; E327
    PLA                         ; E32A
    STA PPUDATA                 ; E32B
    PLA                         ; E32E
    STA PPUDATA                 ; E32F
    PLA                         ; E332
    STA PPUDATA                 ; E333
    PLA                         ; E336
    STA PPUDATA                 ; E337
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
    PLA                         ; E35A
    STA PPUDATA                 ; E35B
    PLA                         ; E35E
    STA PPUDATA                 ; E35F
    PLA                         ; E362
    STA PPUDATA                 ; E363
    LDX NmiSavedSP              ; E366
    TXS                         ; E368
    RTS                         ; E369
GetScrolledTileAddress:
; $04/$05 = $2000 + ((ScrollY + $17) / 8 & 31) * 64 + ((ScrollX + $16) / 8 & 31) * 2; library code, its only caller queues the two tiles $00/$01 there
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E36A
    CLC                         ; E36C
    ADC ScreenOffset            ; E36D
    LSR A                       ; E36F
    LSR A                       ; E370
    LSR A                       ; E371
    AND #$1F                    ; E372
    STA $04                     ; E374
    LDA #$00                    ; E376
    STA $05                     ; E378
    ASL $04                     ; E37A
    ROL $05                     ; E37C
    ASL $04                     ; E37E
    ROL $05                     ; E380
    ASL $04                     ; E382
    ROL $05                     ; E384
    ASL $04                     ; E386
    ROL $05                     ; E388
    ASL $04                     ; E38A
    ROL $05                     ; E38C
    ASL $04                     ; E38E
    ROL $05                     ; E390
    LDA ScrollX                 ; E392
    CLC                         ; E394
    ADC CurObjSlot              ; E395
    LSR A                       ; E397
    LSR A                       ; E398
    LSR A                       ; E399
    AND #$1F                    ; E39A
    ASL A                       ; E39C
    CLC                         ; E39D
    ADC $04                     ; E39E
    STA $04                     ; E3A0
    LDA $05                     ; E3A2
    CLC                         ; E3A4
    ADC #$20                    ; E3A5
    STA $05                     ; E3A7
    RTS                         ; E3A9
; library code that never runs (static decode, see tools/libcode.py)
    JSR GetScrolledTileAddress  ; E3AA
    LDY VramQueueWrite          ; E3AD
    LDA $05                     ; E3AF
    STA VramQueue,Y             ; E3B1
    INY                         ; E3B4
    LDA $04                     ; E3B5
    STA VramQueue,Y             ; E3B7
    INY                         ; E3BA
    LDA #$01                    ; E3BB
    STA VramQueue,Y             ; E3BD
    INY                         ; E3C0
    LDA $00                     ; E3C1
    STA VramQueue,Y             ; E3C3
    INY                         ; E3C6
    LDA $01                     ; E3C7
    STA VramQueue,Y             ; E3C9
    INY                         ; E3CC
    STY VramQueueWrite          ; E3CD
    RTS                         ; E3CF
ClearPaletteBuffer:
    LDA #$0E                    ; E3D0
    STA $00                     ; E3D2
    LDA #$00                    ; E3D4
    STA $02                     ; E3D6
    LDA #$04                    ; E3D8
    STA $03                     ; E3DA
    LDA #$40                    ; E3DC
    STA $06                     ; E3DE
    LDA #$00                    ; E3E0
    STA $07                     ; E3E2
    JSR FillMemory              ; E3E4
    RTS                         ; E3E7
RestartIrqTimer:
    LDX IRQEnable               ; E3E8
    BEQ LE3F4                   ; E3EA
    LDA PortC000Val             ; E3EC
    STA VT_TIMER_PRELOAD        ; E3EE
    STA VT_TIMER_RELOAD         ; E3F1
LE3F4:
    LDA #$00                    ; E3F4
    STA VT_TIMER_IRQOFF,X       ; E3F6
    RTS                         ; E3F9
Multiply8x8:
    LDA #$00                    ; E3FA
    STA $02                     ; E3FC
    LDY #$08                    ; E3FE
LE400:
    LSR $00                     ; E400
    BCC LE407                   ; E402
    CLC                         ; E404
    ADC $01                     ; E405
LE407:
    ROR A                       ; E407
    ROR $02                     ; E408
    DEY                         ; E40A
    BNE LE400                   ; E40B
    STA $03                     ; E40D
    RTS                         ; E40F
Divide32by16:
    LDA #$00                    ; E410
    STA $06                     ; E412
    STA $07                     ; E414
    LDY #$20                    ; E416
    CLC                         ; E418
    ROL $00                     ; E419
    ROL $01                     ; E41B
    ROL $02                     ; E41D
    ROL $03                     ; E41F
LE421:
    ROL $06                     ; E421
    ROL $07                     ; E423
    BCS LE437                   ; E425
    LDA $07                     ; E427
    CMP $05                     ; E429
    BEQ LE431                   ; E42B
    BCC LE444                   ; E42D
    BCS LE437                   ; E42F
LE431:
    LDA $06                     ; E431
    CMP $04                     ; E433
    BCC LE444                   ; E435
LE437:
    LDA $06                     ; E437
    SBC $04                     ; E439
    STA $06                     ; E43B
    LDA $07                     ; E43D
    SBC $05                     ; E43F
    STA $07                     ; E441
    SEC                         ; E443
LE444:
    ROL $00                     ; E444
    ROL $01                     ; E446
    ROL $02                     ; E448
    ROL $03                     ; E44A
    DEY                         ; E44C
    BNE LE421                   ; E44D
    RTS                         ; E44F
; library code that never runs (static decode, see tools/libcode.py)
    LDY #$00                    ; E450
LE452:
    LDA $06                     ; E452
    STA $00                     ; E454
    LDA $07                     ; E456
    STA $01                     ; E458
    LDA #$00                    ; E45A
    STA $02                     ; E45C
    STA $03                     ; E45E
    LDA LE47C,Y                 ; E460
    STA $04                     ; E463
    LDA LE481,Y                 ; E465
    STA $05                     ; E468
    TYA                         ; E46A
    PHA                         ; E46B
    JSR Divide32by16            ; E46C
    PLA                         ; E46F
    TAY                         ; E470
    LDA $00                     ; E471
    STA a:DigitsOut,Y           ; E473
    INY                         ; E476
    CPY #$05                    ; E477
    BNE LE452                   ; E479
    RTS                         ; E47B
LE47C:
; data region $33E47C-$33E485 (unused): place values 10000, 1000, 100, 10, 1 (low bytes $E47C, high bytes $E481), read only by LDA $E47C,Y / LDA $E481,Y at $E460/$E465 in the decimal conversion at $E450, which is library code that never runs (no caller)
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $33E486-$33E658 (unused): four library routines that nothing calls, each decoding cleanly to RTS: $E486 adds $0E/$0F to the word $0526 + 2 * $0514, $E49D inserts $00/$01 into a sorted 6-word table at $0528, $E504 steps a position by $0557, $E5C5 draws sprites into $7900/$7B00 from a pattern picked by $054D AND #$0F (table $E659); the same routines as Sea Destroyer's $E486-$E658 with other RAM addresses; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F (the $9D $E4 at $E9BC/$EC41 are STA abs,X opcodes and operand bytes)
    .byte $AD,$14,$05,$0A,$A8,$B9,$26,$05,$18,$65,$0E,$99,$26,$05,$B9,$27
    .byte $05,$65,$0F,$99,$27,$05,$60,$A9,$05,$85,$17,$A5,$17,$0A,$A8,$A5
    .byte $01,$D9,$29,$05,$90,$0D,$D0,$07,$A5,$00,$D9,$28,$05,$90,$04,$C6
    .byte $17,$10,$E8,$E6,$17,$A5,$17,$C9,$06,$F0,$42,$A9,$05,$85,$16,$A5
    .byte $16,$C5,$17,$F0,$2A,$A5,$16,$38,$E9,$01,$0A,$A8,$B9,$28,$05,$48
    .byte $A5,$16,$0A,$A8,$68,$99,$28,$05,$A5,$16,$38,$E9,$01,$0A,$A8,$B9
    .byte $29,$05,$48,$A5,$16,$0A,$A8,$68,$99,$29,$05,$C6,$16,$D0,$D0,$A5
    .byte $17,$0A,$A8,$A5,$00,$99,$28,$05,$A5,$01,$99,$29,$05,$60,$AD,$3A
    .byte $05,$18,$6D,$57,$05,$8D,$3A,$05,$A9,$00,$69,$00,$85,$0F,$AD,$55
    .byte $05,$29,$01,$D0,$11,$AD,$3B,$05,$38,$E5,$0F,$8D,$3B,$05,$B0,$06
    .byte $A5,$18,$49,$01,$85,$18,$AD,$55,$05,$29,$01,$F0,$11,$AD,$3B,$05
    .byte $18,$65,$0F,$8D,$3B,$05,$90,$06,$A5,$18,$49,$01,$85,$18,$A2,$00
    .byte $BD,$C8,$06,$30,$12,$AD,$3B,$05,$38,$FD,$C8,$06,$8D,$3B,$05,$B0
    .byte $06,$A5,$18,$49,$01,$85,$18,$BD,$C8,$06,$10,$14,$BD,$C8,$06,$49
    .byte $FF,$38,$6D,$3B,$05,$8D,$3B,$05,$90,$06,$A5,$18,$49,$01,$85,$18
    .byte $AD,$3B,$05,$85,$1A,$AD,$3C,$05,$18,$6D,$58,$05,$8D,$3C,$05,$A9
    .byte $00,$69,$00,$85,$0F,$AD,$56,$05,$29,$08,$D0,$12,$AD,$56,$05,$29
    .byte $01,$D0,$0B,$AD,$3D,$05,$F0,$06,$38,$E5,$0F,$8D,$3D,$05,$AD,$56
    .byte $05,$29,$08,$D0,$14,$AD,$56,$05,$29,$01,$F0,$0D,$AD,$3D,$05,$C9
    .byte $10,$B0,$06,$18,$65,$0F,$8D,$3D,$05,$AD,$3D,$05,$85,$1B,$60,$AD
    .byte $4D,$05,$18,$6D,$4E,$05,$8D,$4D,$05,$AD,$4D,$05,$29,$0F,$0A,$A8
    .byte $B9,$59,$E6,$85,$02,$C8,$B9,$59,$E6,$85,$03,$AD,$48,$05,$85,$00
    .byte $AD,$49,$05,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00
    .byte $A5,$01,$49,$FF,$69,$00,$85,$01,$A5,$01,$29,$0F,$18,$69,$30,$85
    .byte $30,$20,$8A,$E1,$A5,$00,$29,$FC,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$05
    .byte $09,$80,$85,$05,$A0,$00,$AE,$40,$05,$B1,$04,$85,$0F,$AD,$49,$05
    .byte $C9,$80,$A5,$0F,$90,$05,$49,$FF,$18,$69,$01,$18,$6D,$42,$05,$9D
    .byte $00,$79,$A5,$18,$29,$FC,$11,$02,$9D,$00,$7B,$C8,$E8,$EC,$41,$05
    .byte $D0,$D7,$60
; data region $33E659-$33E678 (unused): pointer table of 16 words ($E679 + 32 * n) read only by the uncalled routine $E5C5 (LDA $E659,Y at $E5D6/$E5DC, Y = ($054D AND #$0F) * 2)
    .addr LE679                 ; E659
    .addr LE699                 ; E65B
    .addr LE6B9                 ; E65D
    .addr LE6D9                 ; E65F
    .addr LE6F9                 ; E661
    .addr LE719                 ; E663
    .addr LE739                 ; E665
    .addr LE759                 ; E667
    .addr LE779                 ; E669
    .addr LE799                 ; E66B
    .addr LE7B9                 ; E66D
    .addr LE7D9                 ; E66F
    .addr LE7F9                 ; E671
    .addr LE819                 ; E673
    .addr LE839                 ; E675
    .addr LE859                 ; E677
LE679:
; data region $33E679-$33E878 (unused): 16 patterns of 32 bytes ($00/$01), pointed at by the table at $E659 and read through ($02),Y only by the uncalled routine $E5C5 (ORA ($02),Y at $E64C)
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00
LE699:
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00
LE6B9:
    .byte $00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00
LE6D9:
    .byte $00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00
LE6F9:
    .byte $00,$01,$00,$01,$00,$00,$00,$01,$00,$01,$00,$00,$01,$00,$00,$00
    .byte $01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00
LE719:
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$00,$00,$01,$01,$00,$00
    .byte $01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00
LE739:
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$01,$00,$01,$01,$00,$00
    .byte $01,$01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00
LE759:
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$01,$00,$01,$01,$00,$00
    .byte $00,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00
LE779:
    .byte $01,$01,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01
LE799:
    .byte $01,$01,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01
LE7B9:
    .byte $01,$00,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01
LE7D9:
    .byte $01,$00,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01
LE7F9:
    .byte $01,$00,$01,$00,$01,$01,$01,$00,$01,$00,$01,$01,$00,$01,$01,$01
    .byte $00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01
LE819:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$01,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01
LE839:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01
LE859:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $01,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01
; data region $33E879-$33E8E6 (unused): four routines that nothing calls (as in Sea Destroyer): $E879 and $E8B4 compute a sprite Y/X from object positions with $E8CB, $E89D subtracts the table $7900 from $0628,X, $E8CB maps the bank in the high nibble of $01 (JSR $E18A) and reads ($00); all decode cleanly to RTS; $E8CB is called only from $E879 and $E8B4; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $BD,$20,$06,$0A,$BD,$1C,$06,$5D,$20,$06,$69,$00,$85,$01,$BD,$10
    .byte $06,$38,$ED,$46,$05,$85,$00,$20,$CB,$E8,$5D,$20,$06,$18,$69,$80
    .byte $9D,$28,$06,$60,$BD,$24,$06,$38,$E9,$70,$4A,$18,$6D,$40,$05,$A8
    .byte $BD,$28,$06,$38,$F9,$00,$79,$9D,$28,$06,$60,$A9,$48,$85,$01,$BD
    .byte $10,$06,$38,$ED,$46,$05,$85,$00,$20,$CB,$E8,$18,$69,$68,$9D,$24
    .byte $06,$60,$A5,$01,$4A,$4A,$4A,$4A,$18,$69,$20,$85,$30,$20,$8A,$E1
    .byte $A5,$01,$29,$0F,$18,$69,$80,$85,$01,$A0,$00,$B1,$00,$60
; data region $33E8E7-$33E8FA (unused): entry of the library pause routine $E8E7 (LDA $3F; waits for Start through $34 AND #$10, then loops at $E8FB), which nothing calls: the game pauses through its own state $43 (EnterPause $C56D); the word at $33A315 is in a graphics bank; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $A5,$3F,$F0,$05,$C9,$FF,$D0,$0C,$60,$A5,$34,$29,$10,$F0,$27,$A9
    .byte $FF,$85,$3F,$60
LE8FB:
    LDA NMIFlag                 ; E8FB
    ORA #$80                    ; E8FD
    STA NMIFlag                 ; E8FF
    JSR ClrACTFun               ; E901
    JSR BiosKeyFun              ; E904
    JSR DrawObjects             ; E907
    LDA NMIFlag                 ; E90A
    AND #$7F                    ; E90C
    STA NMIFlag                 ; E90E
    JSR WaitNMI                 ; E910
    LDA PadPressed              ; E913
    AND #$10                    ; E915
    BEQ LE8FB                   ; E917
    LDA #$00                    ; E919
    STA PauseState              ; E91B
    RTS                         ; E91D
; data region $33E91E-$33E921 (unused): JSR $E3D0 / RTS after the pause routine, which nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $20,$D0,$E3,$60
LE922:
    RTS                         ; E922
EVTCVTFun:
    LDA ObjConvert,X            ; E923
    AND #$80                    ; E926
    BEQ LE922                   ; E928
    LDA ObjType,X               ; E92A
    ASL A                       ; E92D
    TAY                         ; E92E
    LDA B19D_B801,Y             ; E92F
    STA $02                     ; E932
    LDA B19D_B801+1,Y           ; E934
    STA $03                     ; E937
    BCC LE945                   ; E939
    LDA B19D_B900+1,Y           ; E93B
    STA $02                     ; E93E
    LDA B19D_B900+2,Y           ; E940
    STA $03                     ; E943
LE945:
    LDA ObjAnimSet,X            ; E945
    AND #$F0                    ; E948
    LSR A                       ; E94A
    LSR A                       ; E94B
    LSR A                       ; E94C
    CLC                         ; E94D
    ADC $02                     ; E94E
    STA $02                     ; E950
    LDA $03                     ; E952
    ADC #$00                    ; E954
    STA $03                     ; E956
    LDY #$00                    ; E958
    LDA ($02),Y                 ; E95A
    STA $04                     ; E95C
    INY                         ; E95E
    LDA ($02),Y                 ; E95F
    STA $05                     ; E961
    LDA ObjAnimSet,X            ; E963
    AND #$0F                    ; E966
    ASL A                       ; E968
    TAY                         ; E969
    LDA ($04),Y                 ; E96A
    STA $02                     ; E96C
    INY                         ; E96E
    LDA ($04),Y                 ; E96F
    STA $03                     ; E971
    LDA ObjAction,X             ; E973
    ASL A                       ; E976
    TAY                         ; E977
    BCC LE981                   ; E978
    LDA $03                     ; E97A
    CLC                         ; E97C
    ADC #$01                    ; E97D
    STA $03                     ; E97F
LE981:
    LDA ($02),Y                 ; E981
    STA $04                     ; E983
    INY                         ; E985
    LDA ($02),Y                 ; E986
    STA $05                     ; E988
    LDY #$00                    ; E98A
    LDA ($04),Y                 ; E98C
    STA ObjHandlerLo,X          ; E98E
    INY                         ; E991
    LDA ($04),Y                 ; E992
    STA ObjHandlerHi,X          ; E994
    INY                         ; E997
    LDA ($04),Y                 ; E998
    STA ObjAnimTicks,X          ; E99A
    INY                         ; E99D
    LDA ($04),Y                 ; E99E
    STA ObjAnimFrames,X         ; E9A0
    INY                         ; E9A3
    LDA ObjConvert,X            ; E9A4
    AND #$20                    ; E9A7
    BNE LE9C2                   ; E9A9
    LDA #$00                    ; E9AB
    STA ObjAccelYFrac,X         ; E9AD
    STA ObjAccelYLo,X           ; E9B0
    STA ObjAccelYHi,X           ; E9B3
    STA ObjAccelXFrac,X         ; E9B6
    STA ObjAccelXLo,X           ; E9B9
    STA ObjAccelXHi,X           ; E9BC
    JSR SetObjectSpeed          ; E9BF
LE9C2:
    LDA ObjConvert,X            ; E9C2
    AND #$10                    ; E9C5
    BNE LE9D3                   ; E9C7
    LDA #$00                    ; E9C9
    STA ObjAnimTick,X           ; E9CB
    LDA #$00                    ; E9CE
    STA ObjAnimFrame,X          ; E9D0
LE9D3:
    LDA $04                     ; E9D3
    CLC                         ; E9D5
    ADC #$08                    ; E9D6
    STA ObjAnimListLo,X         ; E9D8
    LDA $05                     ; E9DB
    ADC #$00                    ; E9DD
    STA ObjAnimListHi,X         ; E9DF
    LDA #$40                    ; E9E2
    STA ObjConvert,X            ; E9E4
    LDA #$FF                    ; E9E7
    STA ObjFrame,X              ; E9E9
    RTS                         ; E9EC
EVTRunFun:
; same as EVTRunFun in other modules; JMP to the handler address $0688,X / $068C,X of object X
    LDA ObjHandlerLo,X          ; E9ED
    STA $04                     ; E9F0
    LDA ObjHandlerHi,X          ; E9F2
    STA $05                     ; E9F5
    JMP ($0004)                 ; E9F7
; data region $33E9FA-$33E9FA (unused): a lone RTS after EVTRunFun's JMP ($0004): no branch, call or word reaches $E9FA
    .byte $60
ClearObject:
    LDA #$FF                    ; E9FB
    STA ObjType,X               ; E9FD
    LDA #$FF                    ; EA00
    STA ObjClearMark,X          ; EA02
    LDA #$FF                    ; EA05
    STA ObjFrame,X              ; EA07
    LDA #$00                    ; EA0A
    STA ObjHitClass,X           ; EA0C
    LDA #$00                    ; EA0F
    STA ObjHitBy,X              ; EA11
    LDA #$00                    ; EA14
    STA ObjMoveMask,X           ; EA16
    LDA #$00                    ; EA19
    STA ObjAnimSet,X            ; EA1B
    LDA #$00                    ; EA1E
    STA ObjHitTop,X             ; EA20
    LDA #$00                    ; EA23
    STA ObjHitLeft,X            ; EA25
    LDA #$00                    ; EA28
    STA ObjHitBottom,X          ; EA2A
    LDA #$00                    ; EA2D
    STA ObjHitRight,X           ; EA2F
    LDA #$00                    ; EA32
    STA ObjConvert,X            ; EA34
    RTS                         ; EA37
EVTActFun:
    LDA ObjAnimListLo,X         ; EA38
    STA $04                     ; EA3B
    LDA ObjAnimListHi,X         ; EA3D
    STA $05                     ; EA40
    LDA ObjAnimFrame,X          ; EA42
    TAY                         ; EA45
    LDA ($04),Y                 ; EA46
    CMP ObjFrame,X              ; EA48
    BEQ LEA74                   ; EA4B
    LDA ObjSpriteAttr,X         ; EA4D
    AND #$08                    ; EA50
    BEQ LEA5B                   ; EA52
    LDA ObjFrame,X              ; EA54
    CMP #$FF                    ; EA57
    BNE LEA6F                   ; EA59
LEA5B:
    LDA NMIFlag                 ; EA5B
    AND #$08                    ; EA5D
    BNE LEA74                   ; EA5F
    LDA NMIFlag                 ; EA61
    ORA #$08                    ; EA63
    STA NMIFlag                 ; EA65
    LDA ObjHitClass,X           ; EA67
    ORA #$80                    ; EA6A
    STA ObjHitClass,X           ; EA6C
LEA6F:
    LDA ($04),Y                 ; EA6F
    STA ObjFrame,X              ; EA71
LEA74:
    LDA ObjConvert,X            ; EA74
    AND #$10                    ; EA77
    BNE LEA9B                   ; EA79
    LDA ObjAnimTick,X           ; EA7B
    CLC                         ; EA7E
    ADC #$01                    ; EA7F
    CMP ObjAnimTicks,X          ; EA81
    BCC LEA98                   ; EA84
    LDA ObjAnimFrame,X          ; EA86
    CLC                         ; EA89
    ADC #$01                    ; EA8A
    CMP ObjAnimFrames,X         ; EA8C
    BCC LEA93                   ; EA8F
    LDA #$00                    ; EA91
LEA93:
    STA ObjAnimFrame,X          ; EA93
    LDA #$00                    ; EA96
LEA98:
    STA ObjAnimTick,X           ; EA98
LEA9B:
    RTS                         ; EA9B
; data region $33EA9C-$33EA9C (unused): bank 19F $EA9C: first byte (LDA opcode) of the kernel object-movement routine at $EA9C (LDA $065C,X / AND #$20 / BNE $EAB2 / LDA $0664,X ...), whose only caller is JSR $EA9C at $F943 in the object loop $F93A-$F94B, which nothing reaches: no JSR/JMP operand or branch from outside gives an instruction address in $F93A-$F94B, and no pointer word or lo/hi immediate pair in banks 198-19F gives its entry $F93A; no other JSR/JMP operand, branch, pointer word or lo/hi immediate pair gives $EA9C; the read flag in the log is only the discarded read after the RTS at $EA9B; the bytes after it are noted at $EA9D
    .byte $BD
; data region $33EA9D-$33EC87 (unused): library object-movement helpers that no live code calls, all decoding cleanly to RTS: the rest of $EA9C (JSR $EAB3 and $EB70 for objects with $065C bit 5 clear), called only by the uncalled loop $F93A; $EAB3/$EB70 (speed + acceleration on $0644.. and $0650..), called only from $EA9C; $EC2D, $EC39, $EC45, $EC4C, $EC58, $EC64 (clear speed bytes), $EC6B, $EC76, $EC81 (subtract $06BC/$06C8 from the position); $EC58/$EC76 are called only from the uncalled routines at $F269-$F43E; no JSR/JMP operand or word from known code for any of these entries in banks 19C-19F
    .byte $5C,$06,$29,$20,$D0,$0F,$BD,$64,$06,$29,$7F,$25,$26,$D0,$06,$20
    .byte $B3,$EA,$20,$70,$EB,$60,$BD,$30,$06,$29,$10,$D0,$66,$BD,$D0,$06
    .byte $18,$7D,$44,$06,$9D,$44,$06,$BD,$48,$06,$7D,$D4,$06,$9D,$48,$06
    .byte $BD,$4C,$06,$7D,$D8,$06,$9D,$4C,$06,$BD,$0C,$06,$18,$7D,$44,$06
    .byte $9D,$0C,$06,$BD,$48,$06,$69,$00,$9D,$BC,$06,$BD,$4C,$06,$69,$00
    .byte $9D,$C0,$06,$BD,$30,$06,$29,$04,$F0,$15,$BD,$BC,$06,$49,$FF,$18
    .byte $69,$01,$9D,$BC,$06,$BD,$C0,$06,$49,$FF,$69,$00,$9D,$C0,$06,$BD
    .byte $10,$06,$18,$7D,$BC,$06,$9D,$10,$06,$BD,$14,$06,$7D,$C0,$06,$9D
    .byte $14,$06,$60,$BD,$0C,$06,$18,$7D,$44,$06,$9D,$0C,$06,$BD,$48,$06
    .byte $69,$00,$9D,$BC,$06,$9D,$48,$06,$BD,$4C,$06,$69,$00,$9D,$C0,$06
    .byte $9D,$4C,$06,$BD,$30,$06,$29,$04,$F0,$15,$BD,$BC,$06,$49,$FF,$18
    .byte $69,$01,$9D,$BC,$06,$BD,$C0,$06,$49,$FF,$69,$00,$9D,$C0,$06,$BD
    .byte $10,$06,$18,$7D,$BC,$06,$9D,$10,$06,$BD,$14,$06,$7D,$C0,$06,$9D
    .byte $14,$06,$60,$BD,$30,$06,$29,$08,$D0,$66,$BD,$DC,$06,$18,$7D,$50
    .byte $06,$9D,$50,$06,$BD,$54,$06,$7D,$E0,$06,$9D,$54,$06,$BD,$58,$06
    .byte $7D,$E4,$06,$9D,$58,$06,$BD,$18,$06,$18,$7D,$50,$06,$9D,$18,$06
    .byte $BD,$54,$06,$69,$00,$9D,$C8,$06,$BD,$58,$06,$69,$00,$9D,$CC,$06
    .byte $BD,$30,$06,$29,$02,$F0,$15,$BD,$C8,$06,$49,$FF,$18,$69,$01,$9D
    .byte $C8,$06,$BD,$CC,$06,$49,$FF,$69,$00,$9D,$CC,$06,$BD,$1C,$06,$18
    .byte $7D,$C8,$06,$9D,$1C,$06,$BD,$20,$06,$7D,$CC,$06,$9D,$20,$06,$60
    .byte $BD,$18,$06,$18,$7D,$50,$06,$9D,$18,$06,$BD,$54,$06,$69,$00,$9D
    .byte $C8,$06,$9D,$54,$06,$BD,$58,$06,$69,$00,$9D,$CC,$06,$9D,$58,$06
    .byte $BD,$30,$06,$29,$02,$F0,$15,$BD,$C8,$06,$49,$FF,$18,$69,$01,$9D
    .byte $C8,$06,$BD,$CC,$06,$49,$FF,$69,$00,$9D,$CC,$06,$BD,$1C,$06,$18
    .byte $7D,$C8,$06,$9D,$1C,$06,$BD,$20,$06,$7D,$CC,$06,$9D,$20,$06,$60
    .byte $A9,$00,$9D,$D0,$06,$9D,$D4,$06,$9D,$D8,$06,$60,$A9,$00,$9D,$DC
    .byte $06,$9D,$E0,$06,$9D,$E4,$06,$60,$20,$2D,$EC,$20,$2D,$EC,$60,$A9
    .byte $00,$9D,$44,$06,$9D,$48,$06,$9D,$4C,$06,$60,$A9,$00,$9D,$50,$06
    .byte $9D,$54,$06,$9D,$58,$06,$60,$20,$4C,$EC,$20,$4C,$EC,$60,$BD,$10
    .byte $06,$38,$FD,$BC,$06,$9D,$10,$06,$60,$BD,$1C,$06,$38,$FD,$C8,$06
    .byte $9D,$1C,$06,$60,$20,$6B,$EC,$20,$76,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; EC88
    STA ObjSpeedYHi,X           ; EC8A
    LDA ($04),Y                 ; EC8D
    STA ObjSpeedYFrac,X         ; EC8F
    INY                         ; EC92
    LDA ($04),Y                 ; EC93
    STA ObjSpeedYLo,X           ; EC95
    BPL LEC9F                   ; EC98
    LDA #$FF                    ; EC9A
    STA ObjSpeedYHi,X           ; EC9C
LEC9F:
    INY                         ; EC9F
    LDA #$00                    ; ECA0
    STA ObjSpeedXHi,X           ; ECA2
    LDA ($04),Y                 ; ECA5
    STA ObjSpeedXFrac,X         ; ECA7
    INY                         ; ECAA
    LDA ($04),Y                 ; ECAB
    STA ObjSpeedXLo,X           ; ECAD
    BPL LECB7                   ; ECB0
    LDA #$FF                    ; ECB2
    STA ObjSpeedXHi,X           ; ECB4
LECB7:
    INY                         ; ECB7
    RTS                         ; ECB8
ClearObjectsAndSprites:
; ClearObject for the 4 slots, ClrACTFun, tile $FF in all 64 OAM entries
    LDX #$00                    ; ECB9
LECBB:
    JSR ClearObject             ; ECBB
    INX                         ; ECBE
    CPX #$04                    ; ECBF
    BNE LECBB                   ; ECC1
    JSR ClrACTFun               ; ECC3
    LDX #$00                    ; ECC6
LECC8:
    LDA #$FF                    ; ECC8
    STA OAMSprites+1,X          ; ECCA
    TXA                         ; ECCD
    CLC                         ; ECCE
    ADC #$04                    ; ECCF
    TAX                         ; ECD1
    BNE LECC8                   ; ECD2
    RTS                         ; ECD4
; data region $33ECD5-$33ECD5 (unused): bank 19F $ECD5: first byte (STA opcode) of the routine at $ECD5 (STA $04 / LDA #$00 / STA $05 / ASL $04 / ROL $05 / ASL $04 / ROL $05 / LDA $04 / CLC / STA $04 / LDA $05 / STA $05 / LDY #$00 / JSR $EC88 ...), a kernel helper (A * 4 into $04/$05, then JSR $EC88 with Y = 0); nothing reaches it: it follows the RTS at $ECD4, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 198-19F gives $ECD5; the read flag in the log is only the discarded read after the RTS at $ECD4; the bytes after it are noted at $ECD6
    .byte $85
; data region $33ECD6-$33ECF1 (unused): rest of the routine at $ECD5 (A * 4 into $04/$05, LDY #0, JSR $EC88, RTS) that nothing calls; the same bytes are in about 13 other games; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$88,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ECF2
    STA $06                     ; ECF4
    LDA #$01                    ; ECF6
    STA $07                     ; ECF8
    JSR SpawnObject             ; ECFA
    RTS                         ; ECFD
SpawnObjectSlots1to3:
    LDA #$01                    ; ECFE
    STA $06                     ; ED00
    LDA #$04                    ; ED02
    STA $07                     ; ED04
    JSR SpawnObject             ; ED06
    RTS                         ; ED09
; data region $33ED0A-$33ED0A (unused): bank 19F $ED0A: first byte (LDA opcode) of the routine at $ED0A (LDA #$04 / STA $06 / LDA #$04 / STA $07 / JSR $ED3A / RTS), the first of four spawn wrappers (size 4x4 into $06/$07, JSR $ED3A); nothing reaches it: it follows the RTS at $ED09, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 198-19F gives $ED0A; the read flag in the log is only the discarded read after the RTS at $ED09; the bytes after it are noted at $ED0B
    .byte $A9
; data region $33ED0B-$33ED39 (unused): four spawn wrappers $ED0A, $ED16, $ED22, $ED2E (LDA #$04 / STA $06 / LDA #$04 / STA $07 / JSR $ED3A / RTS) that nothing calls (rest of $ED0A from $ED0B); no JSR/JMP operand, word or immediate pair for it in banks 19C-19F (the words at $333527 etc. are in graphics banks)
    .byte $04,$85,$06,$A9,$04,$85,$07,$20,$3A,$ED,$60,$A9,$04,$85,$06,$A9
    .byte $04,$85,$07,$20,$3A,$ED,$60,$A9,$04,$85,$06,$A9,$04,$85,$07,$20
    .byte $3A,$ED,$60,$A9,$04,$85,$06,$A9,$04,$85,$07,$20,$3A,$ED,$60
SpawnObject:
    STX CurObjSlot              ; ED3A
    LDX $06                     ; ED3C
LED3E:
    LDA ObjType,X               ; ED3E
    CMP #$FF                    ; ED41
    BNE LED4C                   ; ED43
    JSR InitObject              ; ED45
    LDX CurObjSlot              ; ED48
    SEC                         ; ED4A
    RTS                         ; ED4B
LED4C:
    INX                         ; ED4C
    CPX $07                     ; ED4D
    BNE LED3E                   ; ED4F
    LDX CurObjSlot              ; ED51
    CLC                         ; ED53
    RTS                         ; ED54
InitObject:
    LDY #$00                    ; ED55
    LDA ($04),Y                 ; ED57
    STA ObjType,X               ; ED59
    INY                         ; ED5C
    LDA ($04),Y                 ; ED5D
    STA ObjAction,X             ; ED5F
    INY                         ; ED62
    LDA ($04),Y                 ; ED63
    STA ObjAnimSet,X            ; ED65
    INY                         ; ED68
    LDA ($04),Y                 ; ED69
    STA ObjAngle,X              ; ED6B
    INY                         ; ED6E
    LDA ($04),Y                 ; ED6F
    STA ObjYLo,X                ; ED71
    INY                         ; ED74
    LDA ($04),Y                 ; ED75
    STA ObjYHi,X                ; ED77
    INY                         ; ED7A
    LDA ($04),Y                 ; ED7B
    STA ObjXLo,X                ; ED7D
    INY                         ; ED80
    LDA ($04),Y                 ; ED81
    STA ObjXHi,X                ; ED83
    INY                         ; ED86
    LDA ($04),Y                 ; ED87
    STA ObjHitClass,X           ; ED89
    INY                         ; ED8C
    LDA ($04),Y                 ; ED8D
    STA ObjFlags,X              ; ED8F
    INY                         ; ED92
    LDA ($04),Y                 ; ED93
    STA ObjHealth,X             ; ED95
    INY                         ; ED98
    LDA ($04),Y                 ; ED99
    STA ObjDamage,X             ; ED9B
    INY                         ; ED9E
    LDA ($04),Y                 ; ED9F
    STA ObjProBank,X            ; EDA1
    INY                         ; EDA4
    LDA ($04),Y                 ; EDA5
    STA ObjFrameBank,X          ; EDA7
    INY                         ; EDAA
    LDA ($04),Y                 ; EDAB
    AND #$F0                    ; EDAD
    ASL A                       ; EDAF
    STA ObjSpriteAttr,X         ; EDB0
    LDA ($04),Y                 ; EDB3
    AND #$08                    ; EDB5
    ORA ObjSpriteAttr,X         ; EDB7
    ORA #$01                    ; EDBA
    STA ObjSpriteAttr,X         ; EDBC
    INY                         ; EDBF
    LDA ($04),Y                 ; EDC0
    STA ObjInitByte15,X         ; EDC2
    LDA CurObjSlot              ; EDC5
    STA ObjParent,X             ; EDC7
    LDA #$80                    ; EDCA
    STA ObjConvert,X            ; EDCC
    RTS                         ; EDCF
CheckObjectAnimEnd:
; Z set when $063C,X + 1 = $0640,X and $0634,X + 1 = $0638,X
    LDA ObjAnimFrame,X          ; EDD0
    CLC                         ; EDD3
    ADC #$01                    ; EDD4
    CMP ObjAnimFrames,X         ; EDD6
    BNE LEDE4                   ; EDD9
    LDA ObjAnimTick,X           ; EDDB
    CLC                         ; EDDE
    ADC #$01                    ; EDDF
    CMP ObjAnimTicks,X          ; EDE1
LEDE4:
    RTS                         ; EDE4
; data region $33EDE5-$33EDE5 (unused): bank 19F $EDE5: first byte (LDA opcode) of the routine at $EDE5 (LDA $0644,X / ORA $0648,X / ORA $064C,X / ORA $0650,X / ORA $0654,X / ORA $0658,X / RTS), which ORs the six speed bytes of object X ($0644-$0658,X); nothing reaches it: it follows the RTS at $EDE4, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 198-19F gives $EDE5; the read flag in the log is only the discarded read after the RTS at $EDE4; the bytes after it are noted at $EDE6
    .byte $BD
; data region $33EDE6-$33EDF7 (unused): rest of the routine at $EDE5 that ORs the six speed bytes $0644-$0658,X, which nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $44,$06,$1D,$48,$06,$1D,$4C,$06,$1D,$50,$06,$1D,$54,$06,$1D,$58
    .byte $06,$60
EmptyStub:
; a lone RTS, called before every SpawnObject wrapper
    RTS                         ; EDF8
; data region $33EDF9-$33EDF9 (unused): bank 19F $EDF9: first byte (LDA opcode) of the routine at $EDF9 (LDA $0610,X / STA $12 / LDA $0614,X / STA $13 / LDA $061C,X / STA $14 / LDA $0620,X / STA $15 / RTS), which copies the position of object X ($0610/$0614/$061C/$0620,X) to $12-$15; nothing reaches it: it follows the RTS at $EDF8, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 198-19F gives $EDF9; the read flag in the log is only the discarded read after the RTS at $EDF8; the bytes after it are noted at $EDFA
    .byte $BD
; data region $33EDFA-$33EE75 (unused): three probe helpers that no live code calls: the rest of $EDF9 (copies the object position to $12-$15), $EE0E (position plus a signed offset, called only from the uncalled routines at $F12F-$F1DF) and $EE4C (position minus the hitbox edge); decode cleanly; the words $EE4C at $C80F.. are JMP $C8EE opcodes, $EE0E at $3329EB is in a graphics bank
    .byte $10,$06,$85,$12,$BD,$14,$06,$85,$13,$BD,$1C,$06,$85,$14,$BD,$20
    .byte $06,$85,$15,$60,$85,$0F,$29,$80,$F0,$02,$A9,$FF,$85,$0E,$BD,$30
    .byte $06,$29,$80,$C9,$80,$BD,$A0,$06,$90,$03,$BD,$98,$06,$18,$7D,$10
    .byte $06,$85,$12,$BD,$14,$06,$69,$00,$85,$13,$A5,$12,$18,$65,$0F,$85
    .byte $12,$A5,$13,$65,$0E,$85,$13,$BD,$1C,$06,$85,$14,$BD,$20,$06,$85
    .byte $15,$60,$BD,$30,$06,$29,$80,$C9,$80,$BD,$98,$06,$90,$03,$BD,$A0
    .byte $06,$85,$0F,$BD,$10,$06,$38,$E5,$0F,$85,$12,$BD,$14,$06,$E9,$00
    .byte $85,$13,$BD,$1C,$06,$85,$14,$BD,$20,$06,$85,$15
    RTS                         ; EE76
; data region $33EE77-$33EE9C (unused): routine $EE77 that nothing calls (object position plus the hitbox edge into $12-$15); decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $BD,$10,$06,$85,$12,$BD,$14,$06,$85,$13,$BD,$30,$06,$29,$40,$C9
    .byte $40,$BD,$A4,$06,$90,$03,$BD,$9C,$06,$18,$7D,$1C,$06,$85,$14,$BD
    .byte $20,$06,$69,$00,$85,$15
    RTS                         ; EE9D
; data region $33EE9E-$33F08B (unused): map probe routines that no live code calls: $EE9E, $EF3F, $EF7C (no caller), $EEC9, $EF02, $EFBD (called only from the uncalled routines at $F12F-$F43E) and $EFCA (called only from $EFBD), which tests the probe point against another object's box; all decode cleanly; no JSR/JMP operand or word from known code for these entries in banks 19C-19F
    .byte $BD,$10,$06,$85,$12,$BD,$14,$06,$85,$13,$BD,$30,$06,$29,$40,$C9
    .byte $40,$BD,$9C,$06,$90,$03,$BD,$A4,$06,$85,$0F,$BD,$1C,$06,$38,$E5
    .byte $0F,$85,$14,$BD,$20,$06,$E9,$00,$85,$15,$60,$BD,$30,$06,$29,$80
    .byte $C9,$80,$BD,$A0,$06,$90,$03,$BD,$98,$06,$18,$7D,$10,$06,$85,$12
    .byte $BD,$14,$06,$69,$00,$85,$13,$BD,$30,$06,$29,$40,$C9,$40,$BD,$A4
    .byte $06,$90,$03,$BD,$9C,$06,$18,$7D,$1C,$06,$85,$14,$BD,$20,$06,$69
    .byte $00,$85,$15,$60,$BD,$30,$06,$29,$80,$C9,$80,$BD,$A0,$06,$90,$03
    .byte $BD,$98,$06,$18,$7D,$10,$06,$85,$12,$BD,$14,$06,$69,$00,$85,$13
    .byte $BD,$30,$06,$29,$40,$C9,$40,$BD,$9C,$06,$90,$03,$BD,$A4,$06,$85
    .byte $0F,$BD,$1C,$06,$38,$E5,$0F,$85,$14,$BD,$20,$06,$E9,$00,$85,$15
    .byte $60,$BD,$30,$06,$29,$80,$C9,$80,$BD,$98,$06,$90,$03,$BD,$A0,$06
    .byte $85,$0F,$BD,$10,$06,$38,$E5,$0F,$85,$12,$BD,$14,$06,$E9,$00,$85
    .byte $13,$BD,$30,$06,$29,$40,$C9,$40,$BD,$A4,$06,$90,$03,$BD,$9C,$06
    .byte $18,$7D,$1C,$06,$85,$14,$BD,$20,$06,$69,$00,$85,$15,$60,$BD,$30
    .byte $06,$29,$80,$C9,$80,$BD,$98,$06,$90,$03,$BD,$A0,$06,$85,$0F,$BD
    .byte $10,$06,$38,$E5,$0F,$85,$12,$BD,$14,$06,$E9,$00,$85,$13,$BD,$30
    .byte $06,$29,$40,$C9,$40,$BD,$9C,$06,$90,$03,$BD,$A4,$06,$85,$0F,$BD
    .byte $1C,$06,$38,$E5,$0F,$85,$14,$BD,$20,$06,$E9,$00,$85,$15,$60,$A9
    .byte $00,$85,$0E,$20,$CA,$EF,$B0,$03,$20,$C8,$F0,$60,$BD,$F8,$06,$C9
    .byte $FF,$D0,$02,$18,$60,$A8,$B9,$74,$06,$29,$30,$D0,$02,$18,$60,$B9
    .byte $30,$06,$29,$80,$C9,$80,$B9,$F0,$06,$90,$03,$B9,$E8,$06,$18,$79
    .byte $10,$06,$18,$E5,$13,$B0,$02,$18,$60,$B9,$30,$06,$29,$80,$C9,$80
    .byte $B9,$E8,$06,$90,$03,$B9,$F0,$06,$49,$FF,$18,$69,$01,$18,$79,$10
    .byte $06,$38,$E5,$13,$90,$02,$18,$60,$49,$FF,$18,$69,$01,$4A,$4A,$4A
    .byte $85,$07,$B9,$30,$06,$29,$40,$C9,$40,$B9,$F4,$06,$90,$03,$B9,$EC
    .byte $06,$18,$79,$1C,$06,$18,$E5,$12,$B0,$02,$18,$60,$B9,$30,$06,$29
    .byte $40,$C9,$40,$B9,$EC,$06,$90,$03,$B9,$F0,$06,$49,$FF,$18,$69,$01
    .byte $18,$79,$1C,$06,$38,$E5,$12,$90,$02,$18,$60,$49,$FF,$18,$69,$01
    .byte $4A,$4A,$4A,$85,$06,$B9,$E8,$06,$18,$79,$F0,$06,$4A,$4A,$4A,$85
    .byte $0F,$B9,$30,$06,$29,$80,$F0,$07,$A5,$0F,$18,$E5,$07,$85,$07,$B9
    .byte $EC,$06,$18,$79,$F4,$06,$4A,$4A,$4A,$85,$0E,$B9,$30,$06,$29,$40
    .byte $F0,$07,$A5,$0E,$18,$E5,$06,$85,$06,$A5,$07,$F0,$0B,$A5,$06,$18
    .byte $65,$0E,$85,$06,$C6,$07,$D0,$F1,$B9
; data region $33F0A7-$33F0C0 (unused): middle of the routine $EFCA (reads the other object's map pointer $0690/$0694 through JSR $E18A), reached only from the uncalled $EFBD
    .byte $A8,$06,$85,$30,$20,$8A,$E1,$B9,$90,$06,$85,$04,$B9,$94,$06,$85
    .byte $05,$A4,$06,$B1,$04,$85,$0E,$BD,$A8,$06,$85,$30,$20,$8A,$E1,$38
    .byte $60
    LDA MapBank                 ; F0C8
    STA Addr8000Bank            ; F0CA
    JSR MapRom8000              ; F0CC
    LDA MapLookupY+1            ; F0CF
    STA $00                     ; F0D1
    LDA MapWidth                ; F0D3
    STA $01                     ; F0D5
    JSR Multiply8x8             ; F0D7
    LDA $02                     ; F0DA
    CLC                         ; F0DC
    ADC WallListPtr+1           ; F0DD
    ASL A                       ; F0DF
    TAY                         ; F0E0
    LDA (MapHeaderWord78),Y     ; F0E1
    STA $04                     ; F0E3
    INY                         ; F0E5
    LDA (MapHeaderWord78),Y     ; F0E6
    STA $05                     ; F0E8
    LDA MapLookupY              ; F0EA
    AND #$F0                    ; F0EC
    STA $0F                     ; F0EE
    LDA WallListPtr             ; F0F0
    LSR A                       ; F0F2
    LSR A                       ; F0F3
    LSR A                       ; F0F4
    LSR A                       ; F0F5
    CLC                         ; F0F6
    ADC $0F                     ; F0F7
    TAY                         ; F0F9
    LDA ($04),Y                 ; F0FA
    STA $04                     ; F0FC
    LDA #$00                    ; F0FE
    STA $05                     ; F100
    ASL $04                     ; F102
    ROL $05                     ; F104
    ASL $04                     ; F106
    ROL $05                     ; F108
    LDA $04                     ; F10A
    CLC                         ; F10C
    ADC MapHeaderWord7C         ; F10D
    STA $04                     ; F10F
    LDA $05                     ; F111
    ADC MapHeaderWord7C+1       ; F113
    STA $05                     ; F115
    LDA MapLookupY              ; F117
    AND #$08                    ; F119
    LSR A                       ; F11B
    LSR A                       ; F11C
    STA $0F                     ; F11D
    LDA WallListPtr             ; F11F
    AND #$08                    ; F121
    LSR A                       ; F123
    LSR A                       ; F124
    LSR A                       ; F125
    CLC                         ; F126
    ADC $0F                     ; F127
    TAY                         ; F129
    LDA ($04),Y                 ; F12A
    STA $0E                     ; F12C
    RTS                         ; F12E
; data region $33F12F-$33F47B (unused): library map-collision routines that nothing calls: $F12F (dispatches with JSR $E149 to the inline words $F148, $F227, $F231, $F233, $F24E), $F148-$F226, $F227, $F233, $F24E, $F269, $F29E, $F2D0, $F304 (calls $F328/$F356/$F38C/$F3C2), $F423, $F43F and $F468; all decode cleanly; no JSR/JMP operand or word from known code for these entries in banks 19C-19F (the $D0 $F2 at $8932 is BNE $8926 in the sound driver)
    .byte $A9,$00,$20,$0E,$EE,$20,$BD,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$48
    .byte $F1,$27,$F2,$31,$F2,$33,$F2,$4E,$F2,$A9,$F8,$20,$0E,$EE,$20,$BD
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$10,$06,$18,$69,$F8,$9D
    .byte $10,$06,$BD,$14,$06,$69,$FF,$9D,$14,$06,$20,$33,$F2,$60,$A9,$F8
    .byte $20,$0E,$EE,$20,$BD,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$10
    .byte $06,$18,$69,$F8,$9D,$10,$06,$BD,$14,$06,$69,$FF,$9D,$14,$06,$20
    .byte $4E,$F2,$60,$A9,$08,$20,$0E,$EE,$20,$BD,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$10,$06,$18,$69,$08,$9D,$10,$06,$BD,$14,$06,$69
    .byte $00,$9D,$14,$06,$20,$27,$F2,$60,$A9,$08,$20,$0E,$EE,$20,$BD,$EF
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$10,$06,$18,$69,$08,$9D,$10
    .byte $06,$BD,$14,$06,$69,$00,$9D,$14,$06,$20,$33,$F2,$60,$A9,$08,$20
    .byte $0E,$EE,$20,$BD,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$10,$06
    .byte $18,$69,$08,$9D,$10,$06,$BD,$14,$06,$69,$00,$9D,$14,$06,$20,$4E
    .byte $F2,$60,$20,$C9,$EE,$20,$BD,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04
    .byte $20,$27,$F2,$60,$20,$02,$EF,$20,$BD,$EF,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$04,$20,$27,$F2,$60,$18,$60,$BD,$10,$06,$29,$F8,$9D,$10,$06
    .byte $38,$60,$18,$60,$BD,$1C,$06,$29,$07,$85,$10,$BD,$10,$06,$29,$F8
    .byte $85,$11,$A5,$11,$18,$69,$07,$38,$E5,$10,$9D,$10,$06,$38,$60,$BD
    .byte $1C,$06,$29,$07,$85,$10,$BD,$10,$06,$29,$F8,$85,$11,$A5,$11,$18
    .byte $69,$00,$18,$65,$10,$9D,$10,$06,$38,$60,$BD,$C8,$06,$C9,$80,$B0
    .byte $16,$20,$C9,$EE,$20,$BD,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20
    .byte $76,$EC,$20,$58,$EC,$38,$60,$20,$02,$EF,$20,$BD,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$08,$20,$76,$EC,$20,$58,$EC,$38,$60,$18,$60,$A5
    .byte $36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$5C,$06
    .byte $29,$FD,$09,$01,$9D,$5C,$06,$60,$A5,$36,$29,$02,$F0,$12,$A5,$36
    .byte $29,$FD,$09,$01,$85,$36,$BD,$5C,$06,$29,$FE,$09,$02,$9D,$5C,$06
    .byte $60,$BD,$5C,$06,$29,$01,$F0,$13,$BD,$5C,$06,$29,$FE,$9D,$5C,$06
    .byte $BD,$30,$06,$29,$BF,$29,$FD,$9D,$30,$06,$60,$BD,$5C,$06,$29,$02
    .byte $F0,$12,$BD,$5C,$06,$29,$FD,$9D,$5C,$06,$BD,$30,$06,$09,$40,$09
    .byte $02,$9D,$30,$06,$60,$A5,$87,$C9,$80,$D0,$1D,$20,$28,$F3,$BD,$5C
    .byte $06,$29,$40,$F0,$13,$20,$56,$F3,$20,$8C,$F3,$BD,$BC,$06,$85,$7E
    .byte $BD,$C8,$06,$85,$7F,$20,$C2,$F3,$60,$BD,$C8,$06,$C9,$80,$B0,$10
    .byte $20,$C9,$EE,$A5,$12,$C9,$F8,$90,$06,$20,$76,$EC,$20,$58,$EC,$60
    .byte $BD,$C8,$06,$C9,$80,$90,$F9,$20,$02,$EF,$A5,$12,$C9,$08,$B0,$06
    .byte $20,$76,$EC,$20,$58,$EC,$60,$BD,$BC,$06,$C9,$80,$B0,$13,$A5,$80
    .byte $29,$04,$F0,$07,$BD,$10,$06,$C9,$78,$B0,$06,$A9,$00,$9D,$BC,$06
    .byte $60,$BD,$BC,$06,$C9,$80,$90,$14,$A5,$80,$29,$08,$F0,$09,$BD,$10
    .byte $06,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D,$BC,$06,$60,$BD,$C8,$06
    .byte $C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$1C,$06,$C9,$80,$B0
    .byte $06,$A9,$00,$9D,$C8,$06,$60,$BD,$C8,$06,$C9,$80,$90,$14,$A5,$80
    .byte $29,$02,$F0,$09,$BD,$1C,$06,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D
    .byte $C8,$06,$60,$A5,$80,$29,$04,$F0,$13,$BD,$10,$06,$38,$E5,$7E,$C9
    .byte $78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08
    .byte $F0,$11,$BD,$10,$06,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9
    .byte $01,$85,$7E,$A5,$80,$29,$04,$F0,$13,$BD,$1C,$06,$38,$E5,$7F,$C9
    .byte $80,$F0,$09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02
    .byte $F0,$11,$BD,$1C,$06,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9
    .byte $01,$85,$7F,$60,$20,$58,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D
    .byte $50,$06,$A9,$01,$9D,$54,$06,$A9,$00,$9D,$58,$06,$20,$D0,$F2,$60
    .byte $BD,$48,$06,$29,$80,$F0,$29,$BD,$10,$06,$38,$E9,$18,$C9,$08,$B0
    .byte $09,$A9,$00,$9D,$48,$06,$9D,$4C,$06,$60,$A5,$36,$29,$80,$D0,$08
    .byte $A9,$00,$9D,$48,$06,$9D,$4C,$06,$60,$BD,$48,$06,$29,$80,$D0,$0C
    .byte $BD,$48,$06,$C9,$07,$90,$05,$A9,$00,$9D,$44,$06,$60
DrawObjects:
    LDA NMIFlag                 ; F47C
    ORA #$20                    ; F47E
    STA NMIFlag                 ; F480
    LDX #$00                    ; F482
    STX CurObjSlot              ; F484
LF486:
    LDX CurObjSlot              ; F486
    LDA ObjConvert,X            ; F488
    AND #$C0                    ; F48B
    BEQ LF4E0                   ; F48D
    LDA ObjFrame,X              ; F48F
    CMP #$FF                    ; F492
    BEQ LF4E0                   ; F494
    LDA ObjMoveMask,X           ; F496
    AND #$80                    ; F499
    BNE LF4BD                   ; F49B
    LDA ObjYLo,X                ; F49D
    SEC                         ; F4A0
    SBC CameraY                 ; F4A1
    STA ObjDispY,X              ; F4A3
    LDA ObjYHi,X                ; F4A6
    SBC CameraY+1               ; F4A9
    BNE LF4E0                   ; F4AB
    LDA ObjXLo,X                ; F4AD
    SEC                         ; F4B0
    SBC CameraX                 ; F4B1
    STA ObjDispX,X              ; F4B3
    LDA ObjXHi,X                ; F4B6
    SBC CameraX+1               ; F4B9
    BNE LF4E0                   ; F4BB
LF4BD:
    LDA ObjDispY,X              ; F4BD
    STA SpawnY                  ; F4C0
    LDA ObjDispX,X              ; F4C3
    STA SpawnX                  ; F4C6
    LDA ObjFlags,X              ; F4C9
    STA SpawnFlags              ; F4CC
    LDA ObjSpriteAttr,X         ; F4CF
    STA SpawnSpriteAttr         ; F4D2
    LDA ObjFrameBank,X          ; F4D5
    STA Addr8000Bank            ; F4D8
    JSR MapRom8000              ; F4DA
    JSR DrawObject              ; F4DD
LF4E0:
    LDX CurObjSlot              ; F4E0
    INX                         ; F4E2
    STX CurObjSlot              ; F4E3
    CPX #$04                    ; F4E5
    BNE LF486                   ; F4E7
    LDA NMIFlag                 ; F4E9
    AND #$DF                    ; F4EB
    STA NMIFlag                 ; F4ED
    RTS                         ; F4EF
DrawObject:
    LDA ObjFrame,X              ; F4F0
    ASL A                       ; F4F3
    TAY                         ; F4F4
    LDA LC001,Y                 ; F4F5
    STA $04                     ; F4F8
    LDA LC001+1,Y               ; F4FA
    STA $05                     ; F4FD
    BCC LF50B                   ; F4FF
    LDA LC101,Y                 ; F501
    STA $04                     ; F504
    LDA LC102,Y                 ; F506
    STA $05                     ; F509
LF50B:
    LDA ObjHitClass,X           ; F50B
    AND #$80                    ; F50E
    BEQ LF523                   ; F510
    JSR SetObjectChrBanks       ; F512
    JSR SetObjectPalettes       ; F515
    JSR SetObjectHitbox         ; F518
    LDA ObjHitClass,X           ; F51B
    AND #$7F                    ; F51E
    STA ObjHitClass,X           ; F520
LF523:
    JSR DrawObjectSprites       ; F523
    RTS                         ; F526
SetObjectHitbox:
    LDY #$0A                    ; F527
    LDA ($04),Y                 ; F529
    STA ObjHitTop,X             ; F52B
    INY                         ; F52E
    LDA ($04),Y                 ; F52F
    STA ObjHitLeft,X            ; F531
    INY                         ; F534
    LDA ($04),Y                 ; F535
    STA ObjHitBottom,X          ; F537
    INY                         ; F53A
    LDA ($04),Y                 ; F53B
    STA ObjHitRight,X           ; F53D
    INY                         ; F540
    LDA ($04),Y                 ; F541
    STA ObjHitTop2,X            ; F543
    INY                         ; F546
    LDA ($04),Y                 ; F547
    STA ObjHitLeft2,X           ; F549
    INY                         ; F54C
    LDA ($04),Y                 ; F54D
    STA ObjHitBottom2,X         ; F54F
    INY                         ; F552
    LDA ($04),Y                 ; F553
    STA ObjHitRight2,X          ; F555
    RTS                         ; F558
SetObjectChrBanks:
    LDY #$00                    ; F559
    LDA ($04),Y                 ; F55B
    STA $00                     ; F55D
    INY                         ; F55F
    LDA ($04),Y                 ; F560
    STA $01                     ; F562
    LSR $01                     ; F564
    ROR $00                     ; F566
    LSR $01                     ; F568
    ROR $00                     ; F56A
    LSR $01                     ; F56C
    ROR $00                     ; F56E
    LSR $01                     ; F570
    ROR $00                     ; F572
    LSR $01                     ; F574
    ROR $00                     ; F576
    LSR $01                     ; F578
    ROR $00                     ; F57A
    LDA Reg2010_Shadow          ; F57C
    AND #$08                    ; F57E
    BEQ LF58D                   ; F580
    LDA LaunchChrBase           ; F582
    ASL A                       ; F584
    CLC                         ; F585
    ADC #$00                    ; F586
    CLC                         ; F588
    ADC $00                     ; F589
    STA $00                     ; F58B
LF58D:
    LDA Reg2010_Shadow          ; F58D
    AND #$08                    ; F58F
    BNE LF5A1                   ; F591
    LDA LaunchChrBase           ; F593
    ASL A                       ; F595
    CLC                         ; F596
    ADC #$00                    ; F597
    ASL A                       ; F599
    ASL A                       ; F59A
    ASL A                       ; F59B
    CLC                         ; F59C
    ADC $00                     ; F59D
    STA $00                     ; F59F
LF5A1:
    LDA SpawnSpriteAttr         ; F5A1
    AND #$07                    ; F5A4
    STA $01                     ; F5A6
    LDA SpawnSpriteAttr         ; F5A8
    AND #$F0                    ; F5AB
    LSR A                       ; F5AD
    LSR A                       ; F5AE
    LSR A                       ; F5AF
    LSR A                       ; F5B0
    LSR A                       ; F5B1
    LSR A                       ; F5B2
    TAY                         ; F5B3
LF5B4:
    LDA $00                     ; F5B4
    STA a:ChrBank1000,Y         ; F5B6
    INY                         ; F5B9
    TYA                         ; F5BA
    AND #$03                    ; F5BB
    TAY                         ; F5BD
    INC $00                     ; F5BE
    DEC $01                     ; F5C0
    BNE LF5B4                   ; F5C2
    RTS                         ; F5C4
SetObjectPalettes:
    LDX #$00                    ; F5C5
    LDY #$02                    ; F5C7
    STY $03                     ; F5C9
SetObjectPalettesNext:
    LDY $03                     ; F5CB
    LDA ($04),Y                 ; F5CD
    STA $00                     ; F5CF
    INY                         ; F5D1
    LDA ($04),Y                 ; F5D2
    STA $01                     ; F5D4
    INY                         ; F5D6
    STY $03                     ; F5D7
    LDA $00                     ; F5D9
    ORA $01                     ; F5DB
    BNE LF5E2                   ; F5DD
    JMP SetObjectPalettesLoop   ; F5DF
LF5E2:
    LDA $03                     ; F5E2
    SEC                         ; F5E4
    SBC #$04                    ; F5E5
    ASL A                       ; F5E7
    CLC                         ; F5E8
    ADC #$10                    ; F5E9
    TAX                         ; F5EB
    LDY #$00                    ; F5EC
    INY                         ; F5EE
    INX                         ; F5EF
    LDA ($00),Y                 ; F5F0
    INY                         ; F5F2
    STA PaletteBuffer,X         ; F5F3
    INX                         ; F5F6
    LDA ($00),Y                 ; F5F7
    INY                         ; F5F9
    STA PaletteBuffer,X         ; F5FA
    INX                         ; F5FD
    LDA ($00),Y                 ; F5FE
    INY                         ; F600
    STA PaletteBuffer,X         ; F601
    INX                         ; F604
    TXA                         ; F605
    SEC                         ; F606
    SBC #$04                    ; F607
    CLC                         ; F609
    ADC #$20                    ; F60A
    TAX                         ; F60C
    LDA ($00),Y                 ; F60D
    INY                         ; F60F
    STA PaletteBuffer,X         ; F610
    INX                         ; F613
    LDA ($00),Y                 ; F614
    INY                         ; F616
    STA PaletteBuffer,X         ; F617
    INX                         ; F61A
    LDA ($00),Y                 ; F61B
    INY                         ; F61D
    STA PaletteBuffer,X         ; F61E
    INX                         ; F621
    LDA ($00),Y                 ; F622
    INY                         ; F624
    STA PaletteBuffer,X         ; F625
    INX                         ; F628
    TXA                         ; F629
    SEC                         ; F62A
    SBC #$04                    ; F62B
    CLC                         ; F62D
    ADC #$20                    ; F62E
    TAX                         ; F630
    LDA ($00),Y                 ; F631
    INY                         ; F633
    STA PaletteBuffer,X         ; F634
    INX                         ; F637
    LDA ($00),Y                 ; F638
    INY                         ; F63A
    STA PaletteBuffer,X         ; F63B
    INX                         ; F63E
    LDA ($00),Y                 ; F63F
    INY                         ; F641
    STA PaletteBuffer,X         ; F642
    INX                         ; F645
    LDA ($00),Y                 ; F646
    INY                         ; F648
    STA PaletteBuffer,X         ; F649
    INX                         ; F64C
    TXA                         ; F64D
    SEC                         ; F64E
    SBC #$04                    ; F64F
    CLC                         ; F651
    ADC #$20                    ; F652
    TAX                         ; F654
    LDA ($00),Y                 ; F655
    INY                         ; F657
    STA PaletteBuffer,X         ; F658
    INX                         ; F65B
    LDA ($00),Y                 ; F65C
    INY                         ; F65E
    STA PaletteBuffer,X         ; F65F
    INX                         ; F662
    LDA ($00),Y                 ; F663
    INY                         ; F665
    STA PaletteBuffer,X         ; F666
    INX                         ; F669
    LDA ($00),Y                 ; F66A
    INY                         ; F66C
    STA PaletteBuffer,X         ; F66D
    INX                         ; F670
SetObjectPalettesLoop:
; loop test of SetObjectPalettes (same code as in Paddle Ball)
    LDY $03                     ; F671
    CPY #$0A                    ; F673
    BEQ LF67A                   ; F675
    JMP SetObjectPalettesNext   ; F677
LF67A:
    LDX CurObjSlot              ; F67A
    RTS                         ; F67C
DrawObjectSprites:
    LDY #$13                    ; F67D
    LDA ($04),Y                 ; F67F
    STA $06                     ; F681
    INY                         ; F683
LF684:
    LDX OAMRotate               ; F684
    LDA ($04),Y                 ; F686
    CLC                         ; F688
    ADC SpawnY                  ; F689
    STA OAMBuffer,X             ; F68C
    INY                         ; F68F
    LDA ($04),Y                 ; F690
    CLC                         ; F692
    ADC SpawnX                  ; F693
    STA OAMSprites+3,X          ; F696
    INY                         ; F699
    LDA SpawnSpriteAttr         ; F69A
    AND #$F0                    ; F69D
    CLC                         ; F69F
    ADC ($04),Y                 ; F6A0
    STA OAMSprites+1,X          ; F6A2
    INY                         ; F6A5
    LDA SpawnFlags              ; F6A6
    AND #$21                    ; F6A9
    EOR ($04),Y                 ; F6AB
    STA OAMSprites+2,X          ; F6AD
    INY                         ; F6B0
    LDA SpawnX                  ; F6B1
    SEC                         ; F6B4
    SBC OAMSprites+3,X          ; F6B5
    BCS LF6BC                   ; F6B8
    EOR #$FF                    ; F6BA
LF6BC:
    CMP #$80                    ; F6BC
    BCC LF6C5                   ; F6BE
    LDA #$F4                    ; F6C0
    STA OAMBuffer,X             ; F6C2
LF6C5:
    LDA OAMRotate               ; F6C5
    CLC                         ; F6C7
    ADC #$C4                    ; F6C8
    STA OAMRotate               ; F6CA
    DEC $06                     ; F6CC
    BNE LF684                   ; F6CE
    RTS                         ; F6D0
ClrACTFun:
    LDA #$F8                    ; F6D1
    STA OAMBuffer               ; F6D3
    STA OAMSprites+4            ; F6D6
    STA OAMSprites+8            ; F6D9
    STA OAMSprites+12           ; F6DC
    STA OAMSprites+16           ; F6DF
    STA OAMSprites+20           ; F6E2
    STA OAMSprites+24           ; F6E5
    STA OAMSprites+28           ; F6E8
    STA OAMSprites+32           ; F6EB
    STA OAMSprites+36           ; F6EE
    STA OAMSprites+40           ; F6F1
    STA OAMSprites+44           ; F6F4
    STA OAMSprites+48           ; F6F7
    STA OAMSprites+52           ; F6FA
    STA OAMSprites+56           ; F6FD
    STA OAMSprites+60           ; F700
    STA OAMSprites+64           ; F703
    STA OAMSprites+68           ; F706
    STA OAMSprites+72           ; F709
    STA OAMSprites+76           ; F70C
    STA OAMSprites+80           ; F70F
    STA OAMSprites+84           ; F712
    STA OAMSprites+88           ; F715
    STA OAMSprites+92           ; F718
    STA OAMSprites+96           ; F71B
    STA OAMSprites+100          ; F71E
    STA OAMSprites+104          ; F721
    STA OAMSprites+108          ; F724
    STA OAMSprites+112          ; F727
    STA OAMSprites+116          ; F72A
    STA OAMSprites+120          ; F72D
    STA OAMSprites+124          ; F730
    STA OAMSprites+128          ; F733
    STA OAMSprites+132          ; F736
    STA OAMSprites+136          ; F739
    STA OAMSprites+140          ; F73C
    STA OAMSprites+144          ; F73F
    STA OAMSprites+148          ; F742
    STA OAMSprites+152          ; F745
    STA OAMSprites+156          ; F748
    STA OAMSprites+160          ; F74B
    STA OAMSprites+164          ; F74E
    STA OAMSprites+168          ; F751
    STA OAMSprites+172          ; F754
    STA OAMSprites+176          ; F757
    STA OAMSprites+180          ; F75A
    STA OAMSprites+184          ; F75D
    STA OAMSprites+188          ; F760
    STA OAMSprites+192          ; F763
    STA OAMSprites+196          ; F766
    STA OAMSprites+200          ; F769
    STA OAMSprites+204          ; F76C
    STA OAMSprites+208          ; F76F
    STA OAMSprites+212          ; F772
    STA OAMSprites+216          ; F775
    STA OAMSprites+220          ; F778
    STA OAMSprites+224          ; F77B
    STA OAMSprites+228          ; F77E
    STA OAMSprites+232          ; F781
    STA OAMSprites+236          ; F784
    STA OAMSprites+240          ; F787
    STA OAMSprites+244          ; F78A
    STA OAMSprites+248          ; F78D
    STA OAMSprites+252          ; F790
    LDA OAMRotate               ; F793
    CLC                         ; F795
    ADC #$4C                    ; F796
    STA OAMRotate               ; F798
    RTS                         ; F79A
    .byte $0A
; data region $33F79C-$33F7E2 (unused): the rest of $F79B (ASL A / TAY, frame pointer from $C001 or $C101 by carry, JSR DrawObjectSprites) and $F7B7, which calls four palette loaders $F7C4/$F7CC/$F7D4/$F7DC (LDY #$00/$10/$20/$30, LDX #$00/$04/$08/$0C, JSR $F7E4); none is reached by live code; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $A8,$B9,$01,$C0,$85,$04,$B9,$02,$C0,$85,$05,$90,$0A,$B9,$01,$C1
    .byte $85,$04,$B9,$02,$C1,$85,$05,$20,$7D,$F6,$60,$20,$C4,$F7,$20,$CC
    .byte $F7,$20,$D4,$F7,$20,$DC,$F7,$60,$A0,$00,$A2,$00,$20,$E4,$F7,$60
    .byte $A0,$10,$A2,$04,$20,$E4,$F7,$60,$A0,$20,$A2,$08,$20,$E4,$F7,$60
    .byte $A0,$30,$A2,$0C,$20,$E4,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F7E4
    STA PaletteBytes+16,X       ; F7E6
    INY                         ; F7E9
    LDA ($04),Y                 ; F7EA
    STA PaletteBytes+17,X       ; F7EC
    INY                         ; F7EF
    LDA ($04),Y                 ; F7F0
    STA PaletteBytes+18,X       ; F7F2
    INY                         ; F7F5
    LDA ($04),Y                 ; F7F6
    STA PaletteBytes+19,X       ; F7F8
    INY                         ; F7FB
    LDA ($04),Y                 ; F7FC
    STA PaletteBytes+48,X       ; F7FE
    INY                         ; F801
    LDA ($04),Y                 ; F802
    STA PaletteBytes+49,X       ; F804
    INY                         ; F807
    LDA ($04),Y                 ; F808
    STA PaletteBytes+50,X       ; F80A
    INY                         ; F80D
    LDA ($04),Y                 ; F80E
    STA PaletteBytes+51,X       ; F810
    INY                         ; F813
    LDA ($04),Y                 ; F814
    STA PaletteBytes+80,X       ; F816
    INY                         ; F819
    LDA ($04),Y                 ; F81A
    STA PaletteBytes+81,X       ; F81C
    INY                         ; F81F
    LDA ($04),Y                 ; F820
    STA PaletteBytes+82,X       ; F822
    INY                         ; F825
    LDA ($04),Y                 ; F826
    STA PaletteBytes+83,X       ; F828
    INY                         ; F82B
    LDA ($04),Y                 ; F82C
    STA PaletteBytes+112,X      ; F82E
    INY                         ; F831
    LDA ($04),Y                 ; F832
    STA PaletteBytes+113,X      ; F834
    INY                         ; F837
    LDA ($04),Y                 ; F838
    STA PaletteBytes+114,X      ; F83A
    INY                         ; F83D
    LDA ($04),Y                 ; F83E
    STA PaletteBytes+115,X      ; F840
    LDA PaletteBuffer,X         ; F843
    STA PaletteBytes+16,X       ; F846
    RTS                         ; F849
ProMain:
    CLD                         ; F84A
    SEI                         ; F84B
    LDX #$FF                    ; F84C
    TXS                         ; F84E
    LDA #$00                    ; F84F
    STA PPUCTRL                 ; F851
    STA PPUMASK                 ; F854
    STA PPUSCROLL               ; F857
    STA PPUSCROLL               ; F85A
    STA VT_TIMER_IRQOFF         ; F85D
    LDX #$02                    ; F860
LF862:
    BIT PPUSTATUS               ; F862
    BPL LF862                   ; F865
LF867:
    BIT PPUSTATUS               ; F867
    BMI LF867                   ; F86A
    DEX                         ; F86C
    BNE LF862                   ; F86D
    LDA #$C0                    ; F86F
    STA JOY2                    ; F871
    LDX #$00                    ; F874
    LDA #$3F                    ; F876
    STA PPUADDR                 ; F878
    LDA #$00                    ; F87B
    STA PPUADDR                 ; F87D
LF880:
    LDA #$3F                    ; F880
    STA PPUDATA                 ; F882
    DEX                         ; F885
    BNE LF880                   ; F886
    LDA #$20                    ; F888
    STA PPUADDR                 ; F88A
    LDA #$00                    ; F88D
    STA PPUADDR                 ; F88F
    LDX #$00                    ; F892
    LDY #$00                    ; F894
LF896:
    LDA #$00                    ; F896
    STA PPUDATA                 ; F898
    INY                         ; F89B
    BNE LF896                   ; F89C
    INX                         ; F89E
    CPX #$10                    ; F89F
    BNE LF896                   ; F8A1
    LDA #$00                    ; F8A3
    LDY #$00                    ; F8A5
LF8A7:
    STA a:$0000,Y               ; F8A7
    STA OAMBuffer,Y             ; F8AA
    STA VramQueue,Y             ; F8AD
    STA PaletteBuffer,Y         ; F8B0
    STA $0500,Y                 ; F8B3
    STA ObjType,Y               ; F8B6
    STA SndMuteRequest,Y        ; F8B9
    INY                         ; F8BC
    BNE LF8A7                   ; F8BD
    LDA MenuArg2018             ; F8BF
    STA Reg2018_Shadow          ; F8C2
    LDA MenuArgChrBase          ; F8C4
    STA LaunchChrBase           ; F8C7
    LDA MenuArgSubGame          ; F8C9
    STA LaunchSubGame           ; F8CC
    LDA #$00                    ; F8CE
    STA SND_CHN                 ; F8D0
    LDA #<NMIAPPFun             ; F8D3
    STA NMIFunPtr               ; F8D5
    LDA #>NMIAPPFun             ; F8D7
    STA NMIFunPtrHi             ; F8D9
    LDA #<LFABE                 ; F8DB
    STA IRQFunPtr               ; F8DD
    LDA #>LFABE                 ; F8DF
    STA IRQFunPtrHi             ; F8E1
    LDA #$00                    ; F8E3
    STA IRQEnable               ; F8E5
    LDA #$FF                    ; F8E7
    STA PortC000Val             ; F8E9
    LDA #$80                    ; F8EB
    STA PPUCTRL                 ; F8ED
    LDA #$1E                    ; F8F0
    STA PPUMASK                 ; F8F2
    CLI                         ; F8F5
LF8F6:
    LDA NMIFlag                 ; F8F6
    ORA #$80                    ; F8F8
    STA NMIFlag                 ; F8FA
    JSR ClrACTFun               ; F8FC
    JSR BiosKeyFun              ; F8FF
    JSR AllEVTCVTFun            ; F902
    JSR RunStateMachine         ; F905
    JSR PlayerRunFun            ; F908
    JSR AllEVTRunFunFrom1       ; F90B
    JSR AllEVTActFunBanked      ; F90E
    JSR DrawObjects             ; F911
    LDA NMIFlag                 ; F914
    AND #$7F                    ; F916
    STA NMIFlag                 ; F918
    JSR WaitNMI                 ; F91A
    JMP LF8F6                   ; F91D
AllEVTCVTFun:
; same code as AllEVTCVTFun in other modules: EVTCVTFun for each of the 4 objects with $065C bit 7, program bank $06A8 mapped at $A000
    LDX #$00                    ; F920
LF922:
    LDA ObjConvert,X            ; F922
    AND #$80                    ; F925
    BEQ LF934                   ; F927
    LDA ObjProBank,X            ; F929
    STA AddrA000Bank            ; F92C
    JSR MapRomA000              ; F92E
    JSR EVTCVTFun               ; F931
LF934:
    INX                         ; F934
    CPX #$04                    ; F935
    BNE LF922                   ; F937
    RTS                         ; F939
; data region $33F93A-$33F93A (unused): bank 19F $F93A: first byte (LDX opcode) of the routine at $F93A (LDX #$00 / LDA $065C,X / AND #$40 / BEQ $F946 / JSR $EA9C / INX / CPX #$04 / BNE $F93C / RTS), which calls $EA9C for each of the 4 objects with bit 6 of $065C,X set; nothing reaches it: it follows the RTS at $F939, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 198-19F gives $F93A; the read flag in the log is only the discarded read after the RTS at $F939; the bytes after it are noted at $F93B
    .byte $A2
; data region $33F93B-$33F94B (unused): the rest of an object loop at $F93A (for each of 4 objects with $065C bit 6 set, JSR $EA9C) that nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $00,$BD,$5C,$06,$29,$40,$F0,$03,$20,$9C,$EA,$E8,$E0,$04,$D0,$F1
    .byte $60
PlayerRunFun:
    LDX #$00                    ; F94C
LF94E:
    LDA ObjConvert,X            ; F94E
    AND #$40                    ; F951
    BEQ LF960                   ; F953
    LDA ObjProBank,X            ; F955
    STA AddrA000Bank            ; F958
    JSR MapRomA000              ; F95A
    JSR EVTRunFun               ; F95D
LF960:
    INX                         ; F960
    CPX #$01                    ; F961
    BNE LF94E                   ; F963
    RTS                         ; F965
AllEVTRunFunFrom1:
; EVTRunFun for objects 1-3 with $065C bit 6, program bank $06A8 mapped first (object 0 runs in PlayerRunFun)
    LDX #$01                    ; F966
LF968:
    LDA ObjConvert,X            ; F968
    AND #$40                    ; F96B
    BEQ LF97A                   ; F96D
    LDA ObjProBank,X            ; F96F
    STA AddrA000Bank            ; F972
    JSR MapRomA000              ; F974
    JSR EVTRunFun               ; F977
LF97A:
    INX                         ; F97A
    CPX #$04                    ; F97B
    BNE LF968                   ; F97D
    RTS                         ; F97F
AllEVTActFunBanked:
    LDA NMIFlag                 ; F980
    AND #$F7                    ; F982
    STA NMIFlag                 ; F984
    LDX #$00                    ; F986
LF988:
    LDA ObjConvert,X            ; F988
    AND #$40                    ; F98B
    BEQ LF99A                   ; F98D
    LDA ObjProBank,X            ; F98F
    STA AddrA000Bank            ; F992
    JSR MapRomA000              ; F994
    JSR EVTActFun               ; F997
LF99A:
    INX                         ; F99A
    CPX #$04                    ; F99B
    BNE LF988                   ; F99D
    RTS                         ; F99F
; data region $33F9A0-$33F9A0 (unused): bank 19F $F9A0: first byte (LDX opcode) of the routine at $F9A0 (LDX #$00 / LDA $065C,X / AND #$40 / BEQ $F9BC / LDA $0664,X / AND #$80 / BNE $F9BC / LDA $0610,X / STA $0624,X / LDA $061C,X / STA $0628,X / INX / CPX #$04 / BNE $F9A2 ...), which copies $0610/$061C to $0624/$0628 for each of the 4 objects with bit 6 of $065C,X set and bit 7 of $0664,X clear; nothing reaches it: it follows the RTS at $F99F, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 198-19F gives $F9A0; the read flag in the log is only the discarded read after the RTS at $F99F; the bytes after it are noted at $F9A1
    .byte $A2
; data region $33F9A1-$33F9C1 (unused): the rest of an object loop at $F9A0 (copies $0610/$061C to $0624/$0628 for objects with $065C bit 6 set and $0664 bit 7 clear) that nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $00,$BD,$5C,$06,$29,$40,$F0,$13,$BD,$64,$06,$29,$80,$D0,$0C,$BD
    .byte $10,$06,$9D,$24,$06,$BD,$1C,$06,$9D,$28,$06,$E8,$E0,$04,$D0,$E1
    .byte $60
NMI:
    PHP                         ; F9C2
    PHA                         ; F9C3
    TXA                         ; F9C4
    PHA                         ; F9C5
    TYA                         ; F9C6
    PHA                         ; F9C7
    JSR JmpNMIFunPtr            ; F9C8
    LDA Addr8000Bank            ; F9CB
    PHA                         ; F9CD
    LDA #$08                    ; F9CE
    STA Addr8000Bank            ; F9D0
    JSR MapRom8000              ; F9D2
    JSR UpdateSound             ; F9D5
    PLA                         ; F9D8
    STA Addr8000Bank            ; F9D9
    JSR MapRom8000              ; F9DB
    PLA                         ; F9DE
    TAY                         ; F9DF
    PLA                         ; F9E0
    TAX                         ; F9E1
    PLA                         ; F9E2
    PLP                         ; F9E3
    RTI                         ; F9E4
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F9E5
; data region $33F9E8-$33F9E8 (unused): a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr): no branch, call or word reaches $F9E8
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F9E9
    LDA #$00                    ; F9EC
    STA NmiClearedBytes         ; F9EE
    STA NmiClearedBytes+1       ; F9F0
    STA NmiClearedBytes+2       ; F9F2
    JSR RestartIrqTimer         ; F9F4
    LDA PPUCTRL_Shadow          ; F9F7
    AND #$7F                    ; F9F9
    STA PPUCTRL                 ; F9FB
    LDA PPUMASK_Shadow          ; F9FE
    AND #$E7                    ; FA00
    STA PPUMASK                 ; FA02
    LDA NMIFlag                 ; FA05
    AND #$80                    ; FA07
    BNE LFA3F                   ; FA09
    LDA FrameCounter            ; FA0B
    CLC                         ; FA0D
    ADC #$01                    ; FA0E
    STA FrameCounter            ; FA10
    LDA FrameCounterMid         ; FA12
    ADC #$00                    ; FA14
    STA FrameCounterMid         ; FA16
    LDA FrameCounterHi          ; FA18
    ADC #$00                    ; FA1A
    STA FrameCounterHi          ; FA1C
    JSR WriteChrBanks           ; FA1E
    JSR NmiVramBurst            ; FA21
    JSR UploadMapColumn         ; FA24
    JSR FlushVramQueue          ; FA27
    JSR NmiDrawDragon           ; FA2A
    JSR UploadPalette           ; FA2D
    LDA #$00                    ; FA30
    STA VT_DMACTRL              ; FA32
    LDA #$00                    ; FA35
    STA OAMADDR                 ; FA37
    LDA #$02                    ; FA3A
    STA OAMDMA                  ; FA3C
LFA3F:
    LDA ScrollX                 ; FA3F
    STA PPUSCROLL               ; FA41
    LDA ScrollY                 ; FA44
    STA PPUSCROLL               ; FA46
    LDA Reg4106_Shadow          ; FA49
    STA VT_4106                 ; FA4B
    LDA Reg2010_Shadow          ; FA4E
    STA VT_GFXCTRL1             ; FA50
    LDA Reg2018_Shadow          ; FA53
    STA VT_CHR_VA18             ; FA55
    LDA PPUCTRL_Shadow          ; FA58
    ORA #$80                    ; FA5A
    STA PPUCTRL                 ; FA5C
    LDA PPUMASK_Shadow          ; FA5F
    STA PPUMASK                 ; FA61
    RTS                         ; FA64
NmiDrawDragon:
; NMI: while $05B2 is set, writes tile 0 at the old tail address $0B00/$0B01 (unless the dragon just grew, $05A0 = 1), then every segment tile $0900+n to its PPU address $0B02+2n
    LDA DrawDragonOn            ; FA65
    CMP #$00                    ; FA68
    BEQ LFAA9                   ; FA6A
    LDA KeepTailTile            ; FA6C
    CMP #$01                    ; FA6F
    BEQ LFA86                   ; FA71
    LDY #$00                    ; FA73
    LDA SegmentPpuAddr          ; FA75
    STA PPUADDR                 ; FA78
    LDA SegmentPpuAddr+1        ; FA7B
    STA PPUADDR                 ; FA7E
    LDA #$00                    ; FA81
    STA PPUDATA                 ; FA83
LFA86:
    LDY #$02                    ; FA86
    LDX #$00                    ; FA88
LFA8A:
    LDA SegmentTiles,X          ; FA8A
    CMP #$FF                    ; FA8D
    BEQ LFAA9                   ; FA8F
    LDA SegmentPpuAddr,Y        ; FA91
    STA PPUADDR                 ; FA94
    LDA SegmentPpuAddr+1,Y      ; FA97
    STA PPUADDR                 ; FA9A
    LDA SegmentTiles,X          ; FA9D
    STA PPUDATA                 ; FAA0
    INY                         ; FAA3
    INY                         ; FAA4
    INX                         ; FAA5
    JMP LFA8A                   ; FAA6
LFAA9:
    RTS                         ; FAA9
IRQ:
    PHP                         ; FAAA
    PHA                         ; FAAB
    TXA                         ; FAAC
    PHA                         ; FAAD
    TYA                         ; FAAE
    PHA                         ; FAAF
    JSR JmpIRQFunPtr            ; FAB0
    PLA                         ; FAB3
    TAY                         ; FAB4
    PLA                         ; FAB5
    TAX                         ; FAB6
    PLA                         ; FAB7
    PLP                         ; FAB8
    RTI                         ; FAB9
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FABA
    .byte $60
LFABE:
    LDY #$0A                    ; FABE
LFAC0:
    DEY                         ; FAC0
    BNE LFAC0                   ; FAC1
    LDA #$00                    ; FAC3
    STA VT_TIMER_IRQOFF         ; FAC5
    LDA IrqPpuAddrHi            ; FAC8
    STA PPUADDR                 ; FACA
    LDA IrqPpuAddrLo            ; FACD
    STA PPUADDR                 ; FACF
    LDA IrqScrollX              ; FAD2
    STA PPUSCROLL               ; FAD4
    LDA IrqScrollY              ; FAD7
    STA PPUSCROLL               ; FAD9
    LDA IrqPPUCTRL              ; FADC
    STA PPUCTRL                 ; FADE
    LDA IrqPPUMASK              ; FAE1
    STA PPUMASK                 ; FAE3
    RTS                         ; FAE6
LFAE7:
    .byte $00
LFAE8:
    .byte $00
LFAE9:
    .byte $00
LFAEA:
    .byte $00
LFAEB:
    .byte $00
LFAEC:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAED
    CLD                         ; FAEF
    SEI                         ; FAF0
    LDX #$FF                    ; FAF1
    TXS                         ; FAF3
    LDA #$00                    ; FAF4
    STA PPUCTRL                 ; FAF6
    STA PPUMASK                 ; FAF9
    STA PPUSCROLL               ; FAFC
    STA PPUSCROLL               ; FAFF
    STA VT_TIMER_IRQOFF         ; FB02
    LDA #$00                    ; FB05
    STA SND_CHN                 ; FB07
    LDA #$C0                    ; FB0A
    STA JOY2                    ; FB0C
LFB0F:
    LDA PPUSTATUS               ; FB0F
    BMI LFB0F                   ; FB12
LFB14:
    LDA PPUSTATUS               ; FB14
    BPL LFB14                   ; FB17
    LDA #$3F                    ; FB19
    STA PPUADDR                 ; FB1B
    LDA #$00                    ; FB1E
    STA PPUADDR                 ; FB20
    LDX #$00                    ; FB23
LFB25:
    LDA #$0E                    ; FB25
    STA PPUDATA                 ; FB27
    INX                         ; FB2A
    BNE LFB25                   ; FB2B
    TYA                         ; FB2D
    PHA                         ; FB2E
    LDA LFAE7,Y                 ; FB2F
    PHA                         ; FB32
    LDA LFAE8,Y                 ; FB33
    PHA                         ; FB36
    LDA LFAE9,Y                 ; FB37
    PHA                         ; FB3A
    LDA LFAEA,Y                 ; FB3B
    PHA                         ; FB3E
    LDA LFAEB,Y                 ; FB3F
    PHA                         ; FB42
    LDA LFAEC,Y                 ; FB43
    PHA                         ; FB46
    LDX #$00                    ; FB47
LFB49:
    LDA LFB5B,X                 ; FB49
    STA ReturnStub,X            ; FB4C
    INX                         ; FB4F
    TXA                         ; FB50
    CLC                         ; FB51
    ADC #$5B                    ; FB52
    CMP #$87                    ; FB54
    BNE LFB49                   ; FB56
    JMP ReturnStub              ; FB58
LFB5B:
    .incbin "baserom.bin", $33FB5B, $049F   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $33FFFE-$33FFFF (table): the 6502 IRQ/BRK vector at $FFFE (the word IRQ, after the NMI and reset vectors that the CPU read); the CPU fetches it only on an IRQ or BRK, which no recording had
    .addr IRQ                   ; FFFE
