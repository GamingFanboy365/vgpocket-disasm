; Leap -- bank $09F, file $13E000-$13FFFF, CPU $E000-$FFFF
; code 5467 bytes, CPU data 60, graphics 0, untouched 4385
.segment "BANK_09F"

; data region $13E000-$13E000 (unused): bank 09F $E000: bank number byte $1E (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .byte $1E
; data region $13E001-$13E027 (unused): bank 09F $E001-$E027: five kernel routines for a software stack at $0600 with pointer $0D (init $0D = $FF; push/pull with X; push/pull with Y), each ending RTS; nothing calls them (no JSR/JMP operand or pointer for them in banks 090-09F); the same bytes start the fixed bank of most games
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
WaitVBlankEnd:
    LDA PPUSTATUS               ; E0A6
    BPL WaitVBlankEnd           ; E0A9
LE0AB:
    LDA PPUSTATUS               ; E0AB
    BMI LE0AB                   ; E0AE
    RTS                         ; E0B0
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
; NMI: if $87 bit 4 is set, pushes a buffered row to the PPU address $89/$88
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
NmiVramBurstColumn:
; NMI: if $87 bit 5 is set, pushes a buffered column with +32 increment to $8B/$8A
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
    .byte $60
ClearPaletteBuffer:
    LDA #$0E                    ; E3D0
    STA $00                     ; E3D2
    LDA #$00                    ; E3D4
    STA $02                     ; E3D6
    LDA #$04                    ; E3D8
    STA $03                     ; E3DA
    LDA #$80                    ; E3DC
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
    STA a:HitHalfWidth,Y        ; E473
    INY                         ; E476
    CPY #$05                    ; E477
    BNE LE452                   ; E479
    RTS                         ; E47B
LE47C:
; data region $13E47C-$13E485 (unused): decimal place-value table 10000, 1000, 100, 10, 1 (low bytes at $E47C, high bytes at $E481), read only by LDA $E47C,Y / LDA $E481,Y at $E460/$E465 (Y = 0-4) in the never-run library routine $E43C/$E452, which nothing calls
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $13E486-$13E658 (unused): four library routines that nothing calls, each decoding cleanly to RTS: $E486 adds $0E/$0F to the word $0514 + 2 * $0502, $E49D inserts $00/$01 into the sorted 6-word table at $0516 (score table), $E504 steps a position by $0545/$0546 with the signed table at $0B20, $E5C5 draws $052F-$052E sprites into $7900/$7B00 from a pattern picked by $053B AND #$0F (table $E659); the same routines as Sea Destroyer $E486-$E658 (operands differ only inside $E504); no JSR/JMP operand, word or immediate pair for these entries in banks 090-09F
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
    .byte $BD,$20,$0B,$30,$12,$AD,$29,$05,$38,$FD,$20,$0B,$8D,$29,$05,$B0
    .byte $06,$A5,$18,$49,$01,$85,$18,$BD,$20,$0B,$10,$14,$BD,$20,$0B,$49
    .byte $FF,$38,$6D,$29,$05,$8D,$29,$05,$90,$06,$A5,$18,$49,$01,$85,$18
    .byte $AD,$29,$05,$85,$1A,$AD,$2A,$05,$18,$6D,$46,$05,$8D,$2A,$05,$A9
    .byte $00,$69,$00,$85,$0F,$AD,$44,$05,$29,$08,$D0,$12,$AD,$44,$05,$29
    .byte $01,$D0,$0B,$AD,$2B,$05,$F0,$06,$38,$E5,$0F,$8D,$2B,$05,$AD,$44
    .byte $05,$29,$08,$D0,$14,$AD,$44,$05,$29,$01,$F0,$0D,$AD,$2B,$05,$C9
    .byte $10,$B0,$06,$18,$65,$0F,$8D,$2B,$05,$AD,$2B,$05,$85,$1B,$60,$AD
    .byte $3B,$05,$18,$6D,$3C,$05,$8D,$3B,$05,$AD,$3B,$05,$29,$0F,$0A,$A8
    .byte $B9,$59,$E6,$85,$02,$C8,$B9,$59,$E6,$85,$03,$AD,$36,$05,$85,$00
    .byte $AD,$37,$05,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00
    .byte $A5,$01,$49,$FF,$69,$00,$85,$01,$A5,$01,$29,$0F,$18,$69,$30,$85
    .byte $30,$20,$8A,$E1,$A5,$00,$29,$FC,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$05
    .byte $09,$80,$85,$05,$A0,$00,$AE,$2E,$05,$B1,$04,$85,$0F,$AD,$37,$05
    .byte $C9,$80,$A5,$0F,$90,$05,$49,$FF,$18,$69,$01,$18,$6D,$30,$05,$9D
    .byte $00,$79,$A5,$18,$29,$FC,$11,$02,$9D,$00,$7B,$C8,$E8,$EC,$2F,$05
    .byte $D0,$D7,$60
; data region $13E659-$13E678 (unused): pointer table of 16 words ($E679 + 32 * n) read only by the uncalled routine $E5C5 (LDA $E659,Y at $E5D6 and again after INY at $E5DC, Y = ($053B AND #$0F) * 2)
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
; data region $13E679-$13E822 (unused): 16 patterns of 32 bytes ($00/$01), pointed at by the table at $E659 and read through ($02),Y only by the uncalled routine $E5C5 (ORA ($02),Y at $E64C); bytes $E679-$E822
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
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00
; data region $13E823-$13E823 (unused): bank 09F $E823: one byte ($01) inside the 16 patterns of 32 bytes ($00/$01) at $E679-$E878, noted on both sides ($E679 and $E824): read only through ($02),Y by the uncalled routine $E5C5 (pointer table $E659); no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $E823 and no branch targets it (the byte pair $23,$E8 at file $132461 is in bank 099, which holds no code (graphics or data); the byte pair $23,$E8 at file $13252F is in bank 099, which holds no code (graphics or data)); its only flag in the recordings is the discarded read of the page-crossing branch at $E8F4
    .byte $01
; data region $13E824-$13E878 (unused): the rest of the 16 x 32-byte pattern table read only by the uncalled routine $E5C5 (see $E679; ends at $E878)
    .byte $01,$00,$00,$01,$01,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$00,$01,$01,$01
LE839:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01
LE859:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $01,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01
; data region $13E879-$13E8E6 (unused): four routines that nothing calls: $E879 and $E8B4 compute a sprite Y/X from object positions ($0840/$0870/$0880, $0534) with $E8CB, $E89D subtracts the table $7900 from $08A0,X, $E8CB converts the high nibble of $01 into a bank number in $30 (JSR $E18A) and reads at $8000 + low nibble; all decode cleanly to RTS; $E8CB is called only from $E890 and $E8C1; no JSR/JMP operand or pointer for $E879, $E89D or $E8B4 in the code banks (two word matches for $E8B4 lie in the x86 leftover bank 099)
    .byte $BD,$80,$08,$0A,$BD,$70,$08,$5D,$80,$08,$69,$00,$85,$01,$BD,$40
    .byte $08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$5D,$80,$08,$18,$69,$80
    .byte $9D,$A0,$08,$60,$BD,$90,$08,$38,$E9,$70,$4A,$18,$6D,$2E,$05,$A8
    .byte $BD,$A0,$08,$38,$F9,$00,$79,$9D,$A0,$08,$60,$A9,$48,$85,$01,$BD
    .byte $40,$08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$18,$69,$68,$9D,$90
    .byte $08,$60,$A5,$01,$4A,$4A,$4A,$4A,$18,$69,$20,$85,$30,$20,$8A,$E1
    .byte $A5,$01,$29,$0F,$18,$69,$80,$85,$01,$A0,$00,$B1,$00,$60
HandlePause:
    LDA PauseState              ; E8E7
    BEQ LE8F0                   ; E8E9
    CMP #$FF                    ; E8EB
    BNE LE8FE                   ; E8ED
    RTS                         ; E8EF
LE8F0:
    LDA PadPressed              ; E8F0
    AND #$10                    ; E8F2
    BEQ LE923                   ; E8F4
    JSR SpawnPauseObject        ; E8F6
    LDA #$FF                    ; E8F9
    STA PauseState              ; E8FB
    RTS                         ; E8FD
LE8FE:
    LDA NMIFlag                 ; E8FE
    ORA #$80                    ; E900
    STA NMIFlag                 ; E902
    JSR ClrACTFun               ; E904
    JSR BiosKeyFun              ; E907
    JSR DrawObjects             ; E90A
    JSR SilenceSquare1          ; E90D
    LDA NMIFlag                 ; E910
    AND #$7F                    ; E912
    STA NMIFlag                 ; E914
    JSR WaitNMI                 ; E916
    LDA PadPressed              ; E919
    AND #$10                    ; E91B
    BEQ LE8FE                   ; E91D
    LDA #$00                    ; E91F
    STA PauseState              ; E921
LE923:
    RTS                         ; E923
    LDA PPUCTRL_Shadow          ; E924
    AND #$7F                    ; E926
    STA PPUCTRL                 ; E928
    JSR ClearPaletteBuffer      ; E92B
    JSR WaitVBlankStart         ; E92E
    JSR UploadPalette           ; E931
    JSR WaitVBlankEnd           ; E934
    LDA PPUCTRL_Shadow          ; E937
    STA PPUCTRL                 ; E939
    RTS                         ; E93C
LE93D:
    RTS                         ; E93D
EVTCVTFun:
    LDA EVTConvert,X            ; E93E
    AND #$80                    ; E941
    BEQ LE93D                   ; E943
    LDA EVTType,X               ; E945
    ASL A                       ; E948
    TAY                         ; E949
    LDA B097_A001,Y             ; E94A
    STA $02                     ; E94D
    LDA B097_A001+1,Y           ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    LDA B097_A101,Y             ; E956
    STA $02                     ; E959
    LDA B097_A102,Y             ; E95B
    STA $03                     ; E95E
LE960:
    LDA ObjAnimSet,X            ; E960
    AND #$F0                    ; E963
    LSR A                       ; E965
    LSR A                       ; E966
    LSR A                       ; E967
    CLC                         ; E968
    ADC $02                     ; E969
    STA $02                     ; E96B
    LDA $03                     ; E96D
    ADC #$00                    ; E96F
    STA $03                     ; E971
    LDY #$00                    ; E973
    LDA ($02),Y                 ; E975
    STA $04                     ; E977
    INY                         ; E979
    LDA ($02),Y                 ; E97A
    STA $05                     ; E97C
    LDA ObjAnimSet,X            ; E97E
    AND #$0F                    ; E981
    ASL A                       ; E983
    TAY                         ; E984
    LDA ($04),Y                 ; E985
    STA $02                     ; E987
    INY                         ; E989
    LDA ($04),Y                 ; E98A
    STA $03                     ; E98C
    LDA EVTAction,X             ; E98E
    ASL A                       ; E991
    TAY                         ; E992
    BCC LE99C                   ; E993
    LDA $03                     ; E995
    CLC                         ; E997
    ADC #$01                    ; E998
    STA $03                     ; E99A
LE99C:
    LDA ($02),Y                 ; E99C
    STA $04                     ; E99E
    INY                         ; E9A0
    LDA ($02),Y                 ; E9A1
    STA $05                     ; E9A3
    LDY #$00                    ; E9A5
    LDA ($04),Y                 ; E9A7
    STA ObjHandlerLo,X          ; E9A9
    INY                         ; E9AC
    LDA ($04),Y                 ; E9AD
    STA ObjHandlerHi,X          ; E9AF
    INY                         ; E9B2
    LDA ($04),Y                 ; E9B3
    STA ObjAnimTicks,X          ; E9B5
    INY                         ; E9B8
    LDA ($04),Y                 ; E9B9
    STA ObjAnimFrames,X         ; E9BB
    INY                         ; E9BE
    LDA EVTConvert,X            ; E9BF
    AND #$20                    ; E9C2
    BNE LE9DD                   ; E9C4
    LDA #$00                    ; E9C6
    STA ObjAccelYFrac,X         ; E9C8
    STA ObjAccelYLo,X           ; E9CB
    STA ObjAccelYHi,X           ; E9CE
    STA ObjAccelXFrac,X         ; E9D1
    STA ObjAccelXLo,X           ; E9D4
    STA ObjAccelXHi,X           ; E9D7
    JSR SetObjectSpeed          ; E9DA
LE9DD:
    LDA EVTConvert,X            ; E9DD
    AND #$10                    ; E9E0
    BNE LE9EE                   ; E9E2
    LDA #$00                    ; E9E4
    STA ObjAnimTick,X           ; E9E6
    LDA #$00                    ; E9E9
    STA ObjAnimFrame,X          ; E9EB
LE9EE:
    LDA $04                     ; E9EE
    CLC                         ; E9F0
    ADC #$08                    ; E9F1
    STA ObjAnimListLo,X         ; E9F3
    LDA $05                     ; E9F6
    ADC #$00                    ; E9F8
    STA ObjAnimListHi,X         ; E9FA
    LDA #$40                    ; E9FD
    STA EVTConvert,X            ; E9FF
    LDA #$FF                    ; EA02
    STA ObjFrame,X              ; EA04
    RTS                         ; EA07
EVTRunFun:
    LDA ObjHandlerLo,X          ; EA08
    STA $04                     ; EA0B
    LDA ObjHandlerHi,X          ; EA0D
    STA $05                     ; EA10
    JMP ($0004)                 ; EA12
; data region $13EA15-$13EA15 (unused): RTS byte after JMP ($0004) at $EA12 (the end of RunObjectHandler) that ends the routine before it; no branch, jump or call reaches $EA15
    .byte $60
ClearObject:
    LDA #$FF                    ; EA16
    STA EVTType,X               ; EA18
    LDA #$FF                    ; EA1B
    STA ObjClearMark,X          ; EA1D
    LDA #$FF                    ; EA20
    STA ObjFrame,X              ; EA22
    LDA #$00                    ; EA25
    STA ObjHitClass,X           ; EA27
    LDA #$00                    ; EA2A
    STA ObjHitBy,X              ; EA2C
    LDA #$00                    ; EA2F
    STA EVTSpeed,X              ; EA31
    LDA #$00                    ; EA34
    STA ObjAnimSet,X            ; EA36
    LDA #$00                    ; EA39
    STA ObjHitTop,X             ; EA3B
    LDA #$00                    ; EA3E
    STA ObjHitLeft,X            ; EA40
    LDA #$00                    ; EA43
    STA ObjHitBottom,X          ; EA45
    LDA #$00                    ; EA48
    STA ObjHitRight,X           ; EA4A
    LDA #$00                    ; EA4D
    STA EVTConvert,X            ; EA4F
    RTS                         ; EA52
EVTActFun:
    LDA ObjAnimListLo,X         ; EA53
    STA $04                     ; EA56
    LDA ObjAnimListHi,X         ; EA58
    STA $05                     ; EA5B
    LDA ObjAnimFrame,X          ; EA5D
    TAY                         ; EA60
    LDA ($04),Y                 ; EA61
    CMP ObjFrame,X              ; EA63
    BEQ LEA8F                   ; EA66
    LDA ObjSpriteAttr,X         ; EA68
    AND #$08                    ; EA6B
    BEQ LEA76                   ; EA6D
    LDA ObjFrame,X              ; EA6F
    CMP #$FF                    ; EA72
    BNE LEA8A                   ; EA74
LEA76:
    LDA NMIFlag                 ; EA76
    AND #$08                    ; EA78
    BNE LEA8F                   ; EA7A
    LDA NMIFlag                 ; EA7C
    ORA #$08                    ; EA7E
    STA NMIFlag                 ; EA80
    LDA ObjHitClass,X           ; EA82
    ORA #$80                    ; EA85
    STA ObjHitClass,X           ; EA87
LEA8A:
    LDA ($04),Y                 ; EA8A
    STA ObjFrame,X              ; EA8C
LEA8F:
    LDA EVTConvert,X            ; EA8F
    AND #$10                    ; EA92
    BNE LEAB6                   ; EA94
    LDA ObjAnimTick,X           ; EA96
    CLC                         ; EA99
    ADC #$01                    ; EA9A
    CMP ObjAnimTicks,X          ; EA9C
    BCC LEAB3                   ; EA9F
    LDA ObjAnimFrame,X          ; EAA1
    CLC                         ; EAA4
    ADC #$01                    ; EAA5
    CMP ObjAnimFrames,X         ; EAA7
    BCC LEAAE                   ; EAAA
    LDA #$00                    ; EAAC
LEAAE:
    STA ObjAnimFrame,X          ; EAAE
    LDA #$00                    ; EAB1
LEAB3:
    STA ObjAnimTick,X           ; EAB3
LEAB6:
    RTS                         ; EAB6
EVTPosiFun:
    LDA EVTConvert,X            ; EAB7
    AND #$20                    ; EABA
    BNE LEACD                   ; EABC
    LDA EVTSpeed,X              ; EABE
    AND #$7F                    ; EAC1
    AND FrameCounter            ; EAC3
    BNE LEACD                   ; EAC5
    JSR MoveObjectY             ; EAC7
    JSR MoveObjectX             ; EACA
LEACD:
    RTS                         ; EACD
MoveObjectY:
    LDA ObjFlags,X              ; EACE
    AND #$10                    ; EAD1
    BNE LEB3B                   ; EAD3
    LDA ObjAccelYFrac,X         ; EAD5
    CLC                         ; EAD8
    ADC ObjSpeedYFrac,X         ; EAD9
    STA ObjSpeedYFrac,X         ; EADC
    LDA ObjSpeedYLo,X           ; EADF
    ADC ObjAccelYLo,X           ; EAE2
    STA ObjSpeedYLo,X           ; EAE5
    LDA ObjSpeedYHi,X           ; EAE8
    ADC ObjAccelYHi,X           ; EAEB
    STA ObjSpeedYHi,X           ; EAEE
    LDA ObjYFrac,X              ; EAF1
    CLC                         ; EAF4
    ADC ObjSpeedYFrac,X         ; EAF5
    STA ObjYFrac,X              ; EAF8
    LDA ObjSpeedYLo,X           ; EAFB
    ADC #$00                    ; EAFE
    STA ObjStepYLo,X            ; EB00
    LDA ObjSpeedYHi,X           ; EB03
    ADC #$00                    ; EB06
    STA ObjStepYHi,X            ; EB08
    LDA ObjFlags,X              ; EB0B
    AND #$04                    ; EB0E
    BEQ LEB27                   ; EB10
    LDA ObjStepYLo,X            ; EB12
    EOR #$FF                    ; EB15
    CLC                         ; EB17
    ADC #$01                    ; EB18
    STA ObjStepYLo,X            ; EB1A
    LDA ObjStepYHi,X            ; EB1D
    EOR #$FF                    ; EB20
    ADC #$00                    ; EB22
    STA ObjStepYHi,X            ; EB24
LEB27:
    LDA EVTYPosiL,X             ; EB27
    CLC                         ; EB2A
    ADC ObjStepYLo,X            ; EB2B
    STA EVTYPosiL,X             ; EB2E
    LDA ObjYHi,X                ; EB31
    ADC ObjStepYHi,X            ; EB34
    STA ObjYHi,X                ; EB37
    RTS                         ; EB3A
LEB3B:
    LDA ObjYFrac,X              ; EB3B
    CLC                         ; EB3E
    ADC ObjSpeedYFrac,X         ; EB3F
    STA ObjYFrac,X              ; EB42
    LDA ObjSpeedYLo,X           ; EB45
    ADC #$00                    ; EB48
    STA ObjStepYLo,X            ; EB4A
    STA ObjSpeedYLo,X           ; EB4D
    LDA ObjSpeedYHi,X           ; EB50
    ADC #$00                    ; EB53
    STA ObjStepYHi,X            ; EB55
    STA ObjSpeedYHi,X           ; EB58
    LDA ObjFlags,X              ; EB5B
    AND #$04                    ; EB5E
    BEQ LEB77                   ; EB60
    LDA ObjStepYLo,X            ; EB62
    EOR #$FF                    ; EB65
    CLC                         ; EB67
    ADC #$01                    ; EB68
    STA ObjStepYLo,X            ; EB6A
    LDA ObjStepYHi,X            ; EB6D
    EOR #$FF                    ; EB70
    ADC #$00                    ; EB72
    STA ObjStepYHi,X            ; EB74
LEB77:
    LDA EVTYPosiL,X             ; EB77
    CLC                         ; EB7A
    ADC ObjStepYLo,X            ; EB7B
    STA EVTYPosiL,X             ; EB7E
    LDA ObjYHi,X                ; EB81
    ADC ObjStepYHi,X            ; EB84
    STA ObjYHi,X                ; EB87
    RTS                         ; EB8A
MoveObjectX:
    LDA ObjFlags,X              ; EB8B
    AND #$08                    ; EB8E
    BNE LEBF8                   ; EB90
    LDA ObjAccelXFrac,X         ; EB92
    CLC                         ; EB95
    ADC ObjSpeedXFrac,X         ; EB96
    STA ObjSpeedXFrac,X         ; EB99
    LDA ObjSpeedXLo,X           ; EB9C
    ADC ObjAccelXLo,X           ; EB9F
    STA ObjSpeedXLo,X           ; EBA2
    LDA ObjSpeedXHi,X           ; EBA5
    ADC ObjAccelXHi,X           ; EBA8
    STA ObjSpeedXHi,X           ; EBAB
    LDA ObjXFrac,X              ; EBAE
    CLC                         ; EBB1
    ADC ObjSpeedXFrac,X         ; EBB2
    STA ObjXFrac,X              ; EBB5
    LDA ObjSpeedXLo,X           ; EBB8
    ADC #$00                    ; EBBB
    STA ObjStepXLo,X            ; EBBD
    LDA ObjSpeedXHi,X           ; EBC0
    ADC #$00                    ; EBC3
    STA ObjStepXHi,X            ; EBC5
    LDA ObjFlags,X              ; EBC8
    AND #$02                    ; EBCB
    BEQ LEBE4                   ; EBCD
    LDA ObjStepXLo,X            ; EBCF
    EOR #$FF                    ; EBD2
    CLC                         ; EBD4
    ADC #$01                    ; EBD5
    STA ObjStepXLo,X            ; EBD7
    LDA ObjStepXHi,X            ; EBDA
    EOR #$FF                    ; EBDD
    ADC #$00                    ; EBDF
    STA ObjStepXHi,X            ; EBE1
LEBE4:
    LDA EVTXPosiL,X             ; EBE4
    CLC                         ; EBE7
    ADC ObjStepXLo,X            ; EBE8
    STA EVTXPosiL,X             ; EBEB
    LDA ObjXHi,X                ; EBEE
    ADC ObjStepXHi,X            ; EBF1
    STA ObjXHi,X                ; EBF4
    RTS                         ; EBF7
LEBF8:
    LDA ObjXFrac,X              ; EBF8
    CLC                         ; EBFB
    ADC ObjSpeedXFrac,X         ; EBFC
    STA ObjXFrac,X              ; EBFF
    LDA ObjSpeedXLo,X           ; EC02
    ADC #$00                    ; EC05
    STA ObjStepXLo,X            ; EC07
    STA ObjSpeedXLo,X           ; EC0A
    LDA ObjSpeedXHi,X           ; EC0D
    ADC #$00                    ; EC10
    STA ObjStepXHi,X            ; EC12
    STA ObjSpeedXHi,X           ; EC15
    LDA ObjFlags,X              ; EC18
    AND #$02                    ; EC1B
    BEQ LEC34                   ; EC1D
    LDA ObjStepXLo,X            ; EC1F
    EOR #$FF                    ; EC22
    CLC                         ; EC24
    ADC #$01                    ; EC25
    STA ObjStepXLo,X            ; EC27
    LDA ObjStepXHi,X            ; EC2A
    EOR #$FF                    ; EC2D
    ADC #$00                    ; EC2F
    STA ObjStepXHi,X            ; EC31
LEC34:
    LDA EVTXPosiL,X             ; EC34
    CLC                         ; EC37
    ADC ObjStepXLo,X            ; EC38
    STA EVTXPosiL,X             ; EC3B
    LDA ObjXHi,X                ; EC3E
    ADC ObjStepXHi,X            ; EC41
    STA ObjXHi,X                ; EC44
    RTS                         ; EC47
ClearObjectAccelY:
; clears the Y acceleration $0B40/$0B50/$0B60 of object X
    LDA #$00                    ; EC48
    STA ObjAccelYFrac,X         ; EC4A
    STA ObjAccelYLo,X           ; EC4D
    STA ObjAccelYHi,X           ; EC50
    RTS                         ; EC53
    LDA #$00                    ; EC54
    STA ObjAccelXFrac,X         ; EC56
    STA ObjAccelXLo,X           ; EC59
    STA ObjAccelXHi,X           ; EC5C
    RTS                         ; EC5F
; data region $13EC60-$13EC66 (unused): code: the "clear both" routine $EC5F (from its second byte): JSR $EC48 / JSR $EC48 / RTS, which calls the Y routine twice (docs/unused.md); nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $20,$48,$EC,$20,$48,$EC,$60
StopObjectY:
    LDA #$00                    ; EC67
    STA ObjSpeedYFrac,X         ; EC69
    STA ObjSpeedYLo,X           ; EC6C
    STA ObjSpeedYHi,X           ; EC6F
    RTS                         ; EC72
StopObjectX:
    LDA #$00                    ; EC73
    STA ObjSpeedXFrac,X         ; EC75
    STA ObjSpeedXLo,X           ; EC78
    STA ObjSpeedXHi,X           ; EC7B
    RTS                         ; EC7E
; data region $13EC7F-$13EC7F (unused): bank 09F $EC7F: opcode byte ($20) of JSR $EC67, the first instruction of the routine $EC7F-$EC85 that nothing calls (JSR $EC67, JSR $EC67, RTS), the rest of which is noted at $EC80; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $EC7F and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EC7E
    .byte $20
; data region $13EC80-$13EC90 (unused): code: the "clear both" routine $EC7F (from its second byte; JSR $EC67 twice / RTS) and the routine $EC86 (Y position $0840,X minus $0AF0,X, RTS); nothing calls $EC7F, and $EC86 only from $EC9C (no JSR/JMP operand, pointer or immediate pair for them in banks 090-09F)
    .byte $67,$EC,$20,$67,$EC,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40,$08
    .byte $60
UndoObjectMoveX:
; X position -= the X step $0B20,X
    LDA EVTXPosiL,X             ; EC91
    SEC                         ; EC94
    SBC ObjStepXLo,X            ; EC95
    STA EVTXPosiL,X             ; EC98
    RTS                         ; EC9B
; data region $13EC9C-$13EC9C (unused): bank 09F $EC9C: opcode byte ($20) of JSR $EC86, the first instruction of the routine $EC9C-$ECA2 that nothing calls (JSR $EC86, JSR $EC91, RTS), the rest of which is noted at $EC9D; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $EC9C and no branch targets it (the bytes $70,$08 at $EC92, which would be a BVS to it, are the operand of the executed LDA $0870,X at $EC91); its only flag in the recordings is the discarded read after the RTS at $EC9B
    .byte $20
; data region $13EC9D-$13ECA2 (unused): code: routine $EC9C (from its second byte): JSR $EC86 / JSR $EC91 / RTS; nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $86,$EC,$20,$91,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; ECA3
    STA ObjSpeedYHi,X           ; ECA5
    LDA ($04),Y                 ; ECA8
    STA ObjSpeedYFrac,X         ; ECAA
    INY                         ; ECAD
    LDA ($04),Y                 ; ECAE
    STA ObjSpeedYLo,X           ; ECB0
    BPL LECBA                   ; ECB3
    LDA #$FF                    ; ECB5
    STA ObjSpeedYHi,X           ; ECB7
LECBA:
    INY                         ; ECBA
    LDA #$00                    ; ECBB
    STA ObjSpeedXHi,X           ; ECBD
    LDA ($04),Y                 ; ECC0
    STA ObjSpeedXFrac,X         ; ECC2
    INY                         ; ECC5
    LDA ($04),Y                 ; ECC6
    STA ObjSpeedXLo,X           ; ECC8
    BPL LECD2                   ; ECCB
    LDA #$FF                    ; ECCD
    STA ObjSpeedXHi,X           ; ECCF
LECD2:
    INY                         ; ECD2
    RTS                         ; ECD3
ClearAllObjects:
    LDX #$00                    ; ECD4
LECD6:
    JSR ClearObject             ; ECD6
    INX                         ; ECD9
    CPX #$10                    ; ECDA
    BNE LECD6                   ; ECDC
    JSR ClrACTFun               ; ECDE
    LDX #$00                    ; ECE1
LECE3:
    LDA #$FF                    ; ECE3
    STA OAMSprites+1,X          ; ECE5
    TXA                         ; ECE8
    CLC                         ; ECE9
    ADC #$04                    ; ECEA
    TAX                         ; ECEC
    BNE LECE3                   ; ECED
    RTS                         ; ECEF
; data region $13ECF0-$13ED03 (unused): bank 09F $ECF0-$ED03: start of the routine $ECF0 that nothing calls (STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, CLC, ADC #$01 and the opcode of STA $04 at $ED03: the start of A * 4 + $C001 into $04/$05); the rest is noted at $ED04; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $ECF0 and no branch targets it; no instruction in it ran in the recordings: the two flags are discarded reads, $ECF0 after the RTS at $ECEF and $ED03 from the page-crossing branch at $EDF8
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$69,$01,$85
; data region $13ED04-$13ED10 (unused): code: part of the routine $ECF0 (A * 4 + $C001 into $04/$05, then JSR $ECA3 ...), which nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $04,$A5,$05,$69,$C0,$85,$05,$A0,$00,$20,$A3,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED11
    STA $06                     ; ED13
    LDA #$01                    ; ED15
    STA $07                     ; ED17
    JSR SpawnObject             ; ED19
    RTS                         ; ED1C
SpawnObjectSlots1to11:
    LDA #$01                    ; ED1D
    STA $06                     ; ED1F
    LDA #$0C                    ; ED21
    STA $07                     ; ED23
    JSR SpawnObject             ; ED25
    RTS                         ; ED28
SpawnObjectSlot12:
    LDA #$0C                    ; ED29
    STA $06                     ; ED2B
    LDA #$0D                    ; ED2D
    STA $07                     ; ED2F
    JSR SpawnObject             ; ED31
    RTS                         ; ED34
; data region $13ED35-$13ED4C (unused): code: two spawn wrappers $ED35 and $ED41 (slot range $0D-$0E and $0E-$0F into $06/$07, JSR $ED59, RTS) next to the used ones; nothing calls them (no JSR/JMP operand, pointer or immediate pair for them in banks 090-09F)
    .byte $A9,$0D,$85,$06,$A9,$0E,$85,$07,$20,$59,$ED,$60,$A9,$0E,$85,$06
    .byte $A9,$0F,$85,$07,$20,$59,$ED,$60
SpawnObjectSlot15:
    LDA #$0F                    ; ED4D
    STA $06                     ; ED4F
    LDA #$10                    ; ED51
    STA $07                     ; ED53
    JSR SpawnObject             ; ED55
    RTS                         ; ED58
SpawnObject:
    STX CurObjSlot              ; ED59
    LDX $06                     ; ED5B
LED5D:
    LDA EVTType,X               ; ED5D
    CMP #$FF                    ; ED60
    BNE LED6B                   ; ED62
    JSR InitObject              ; ED64
    LDX CurObjSlot              ; ED67
    SEC                         ; ED69
    RTS                         ; ED6A
LED6B:
    INX                         ; ED6B
    CPX $07                     ; ED6C
    BNE LED5D                   ; ED6E
    LDX CurObjSlot              ; ED70
    CLC                         ; ED72
    RTS                         ; ED73
InitObject:
    LDY #$00                    ; ED74
    LDA ($04),Y                 ; ED76
    STA EVTType,X               ; ED78
    INY                         ; ED7B
    LDA ($04),Y                 ; ED7C
    STA EVTAction,X             ; ED7E
    INY                         ; ED81
    LDA ($04),Y                 ; ED82
    STA ObjAnimSet,X            ; ED84
    INY                         ; ED87
    LDA ($04),Y                 ; ED88
    STA EVTAngle,X              ; ED8A
    INY                         ; ED8D
    LDA ($04),Y                 ; ED8E
    STA EVTYPosiL,X             ; ED90
    INY                         ; ED93
    LDA ($04),Y                 ; ED94
    STA ObjYHi,X                ; ED96
    INY                         ; ED99
    LDA ($04),Y                 ; ED9A
    STA EVTXPosiL,X             ; ED9C
    INY                         ; ED9F
    LDA ($04),Y                 ; EDA0
    STA ObjXHi,X                ; EDA2
    INY                         ; EDA5
    LDA ($04),Y                 ; EDA6
    STA ObjHitClass,X           ; EDA8
    INY                         ; EDAB
    LDA ($04),Y                 ; EDAC
    STA ObjFlags,X              ; EDAE
    INY                         ; EDB1
    LDA ($04),Y                 ; EDB2
    STA ObjHealth,X             ; EDB4
    INY                         ; EDB7
    LDA ($04),Y                 ; EDB8
    STA ObjDamage,X             ; EDBA
    INY                         ; EDBD
    LDA ($04),Y                 ; EDBE
    STA EVTPROBank,X            ; EDC0
    INY                         ; EDC3
    LDA ($04),Y                 ; EDC4
    STA ObjFrameBank,X          ; EDC6
    INY                         ; EDC9
    LDA ($04),Y                 ; EDCA
    AND #$F0                    ; EDCC
    ASL A                       ; EDCE
    STA ObjSpriteAttr,X         ; EDCF
    LDA ($04),Y                 ; EDD2
    AND #$08                    ; EDD4
    ORA ObjSpriteAttr,X         ; EDD6
    ORA #$01                    ; EDD9
    STA ObjSpriteAttr,X         ; EDDB
    INY                         ; EDDE
    LDA ($04),Y                 ; EDDF
    STA ObjInitByte15,X         ; EDE1
    LDA CurObjSlot              ; EDE4
    STA EVTParent,X             ; EDE6
    LDA #$80                    ; EDE9
    STA EVTConvert,X            ; EDEB
    RTS                         ; EDEE
CheckAnimationEnd:
; Z set when the animation is on its last tick ($08D0+1 = $08E0) of its last frame ($08F0+1 = $0900)
    LDA ObjAnimFrame,X          ; EDEF
    CLC                         ; EDF2
    ADC #$01                    ; EDF3
    CMP ObjAnimFrames,X         ; EDF5
    BNE LEE03                   ; EDF8
    LDA ObjAnimTick,X           ; EDFA
    CLC                         ; EDFD
    ADC #$01                    ; EDFE
    CMP ObjAnimTicks,X          ; EE00
LEE03:
    RTS                         ; EE03
; data region $13EE04-$13EE04 (unused): bank 09F $EE04: opcode byte ($BD) of LDA $0910,X, the first instruction of the routine $EE04-$EE16 that nothing calls (LDA $0910,X, ORA $0920,X, ORA $0930,X, ORA $0940,X, ORA $0950,X, ORA $0960,X, RTS), the rest of which is noted at $EE05; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $EE04 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EE03
    .byte $BD
; data region $13EE05-$13EE16 (unused): code: routine $EE04 (from its second byte): ORs the speed and acceleration bytes $0910-$0960,X together, RTS; nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D,$60
    .byte $09,$60
EmptyRoutineEE17:
; RTS only; called with ($04) = an object record before each spawn
    RTS                         ; EE17
; data region $13EE18-$13EE18 (unused): bank 09F $EE18: opcode byte ($BD) of LDA $0840,X, the first instruction of the routine $EE18-$EE2C that nothing calls (LDA $0840,X, STA $12, LDA $0850,X, STA $13, LDA $0870,X, STA $14, LDA $0880,X, STA $15, RTS), the rest of which is noted at $EE19; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $EE18 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EE17
    .byte $BD
; data region $13EE19-$13EE2C (unused): code: routine $EE18 (from its second byte): copies the object Y $0840/$0850 and X $0870/$0880 to $12-$15, RTS; nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD,$80
    .byte $08,$85,$15,$60
GetHitboxBottomPoint:
; $12/$13 = Y + hitbox bottom ($0A80) + A, $14/$15 = X
    STA $0F                     ; EE2D
    AND #$80                    ; EE2F
    BEQ LEE35                   ; EE31
    LDA #$FF                    ; EE33
LEE35:
    STA $0E                     ; EE35
    LDA ObjFlags,X              ; EE37
    AND #$80                    ; EE3A
    CMP #$80                    ; EE3C
    LDA ObjHitBottom,X          ; EE3E
    BCC LEE46                   ; EE41
    LDA ObjHitTop,X             ; EE43
LEE46:
    CLC                         ; EE46
    ADC EVTYPosiL,X             ; EE47
    STA HitCenterY              ; EE4A
    LDA ObjYHi,X                ; EE4C
    ADC #$00                    ; EE4F
    STA HitCenterY+1            ; EE51
    LDA HitCenterY              ; EE53
    CLC                         ; EE55
    ADC $0F                     ; EE56
    STA HitCenterY              ; EE58
    LDA HitCenterY+1            ; EE5A
    ADC $0E                     ; EE5C
    STA HitCenterY+1            ; EE5E
    LDA EVTXPosiL,X             ; EE60
    STA HitCenterX              ; EE63
    LDA ObjXHi,X                ; EE65
    STA HitCenterX+1            ; EE68
    RTS                         ; EE6A
GetHitboxTopPoint:
; $12/$13 = Y - hitbox top ($0A60), $14/$15 = X
    LDA ObjFlags,X              ; EE6B
    AND #$80                    ; EE6E
    CMP #$80                    ; EE70
    LDA ObjHitTop,X             ; EE72
    BCC LEE7A                   ; EE75
    LDA ObjHitBottom,X          ; EE77
LEE7A:
    STA $0F                     ; EE7A
    LDA EVTYPosiL,X             ; EE7C
    SEC                         ; EE7F
    SBC $0F                     ; EE80
    STA HitCenterY              ; EE82
    LDA ObjYHi,X                ; EE84
    SBC #$00                    ; EE87
    STA HitCenterY+1            ; EE89
    LDA EVTXPosiL,X             ; EE8B
    STA HitCenterX              ; EE8E
    LDA ObjXHi,X                ; EE90
    STA HitCenterX+1            ; EE93
    RTS                         ; EE95
; data region $13EE96-$13EE96 (unused): bank 09F $EE96: opcode byte ($BD) of LDA $0840,X, the first instruction of the routine $EE96-$EEBC that nothing calls (LDA $0840,X, STA $12, LDA $0850,X, STA $13, LDA $08C0,X, AND #$40, CMP #$40, LDA $0A90,X, ... STA $15, RTS), the rest of which is noted at $EE97; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $EE96 and no branch targets it (the bytes $70,$08 at $EE8C, which would be a BVS to it, are the operand of the executed LDA $0870,X at $EE8B); its only flag in the recordings is the discarded read after the RTS at $EE95
    .byte $BD
; data region $13EE97-$13EE9D (unused): code: start of the routine $EE96 (from its second byte; object Y to $12/$13, then the X of the side given by the facing bit into $14/$15, RTS at $EEBC); nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9,$40
    .byte $BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD,$80
    .byte $08,$69,$00,$85,$15
    RTS                         ; EEBC
; data region $13EEBD-$13EEC4 (unused): code: start of the routine $EEBD (object Y to $12/$13, then the X of the side given by the facing bit); nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
GetHitboxBottomRight:
; Y + bottom ($0A80), X + right ($0A90); top/bottom and left/right swap with the flip bits of $08C0
    LDA ObjFlags,X              ; EEE8
    AND #$80                    ; EEEB
    CMP #$80                    ; EEED
    LDA ObjHitBottom,X          ; EEEF
    BCC LEEF7                   ; EEF2
    LDA ObjHitTop,X             ; EEF4
LEEF7:
    CLC                         ; EEF7
    ADC EVTYPosiL,X             ; EEF8
    STA HitCenterY              ; EEFB
    LDA ObjYHi,X                ; EEFD
    ADC #$00                    ; EF00
    STA HitCenterY+1            ; EF02
    LDA ObjFlags,X              ; EF04
    AND #$40                    ; EF07
    CMP #$40                    ; EF09
    LDA ObjHitRight,X           ; EF0B
    BCC LEF13                   ; EF0E
    LDA ObjHitLeft,X            ; EF10
LEF13:
    CLC                         ; EF13
    ADC EVTXPosiL,X             ; EF14
    STA HitCenterX              ; EF17
    LDA ObjXHi,X                ; EF19
    ADC #$00                    ; EF1C
    STA HitCenterX+1            ; EF1E
    RTS                         ; EF20
GetHitboxBottomLeft:
; Y + bottom ($0A80), X - left ($0A70)
    LDA ObjFlags,X              ; EF21
    AND #$80                    ; EF24
    CMP #$80                    ; EF26
    LDA ObjHitBottom,X          ; EF28
    BCC LEF30                   ; EF2B
    LDA ObjHitTop,X             ; EF2D
LEF30:
    CLC                         ; EF30
    ADC EVTYPosiL,X             ; EF31
    STA HitCenterY              ; EF34
    LDA ObjYHi,X                ; EF36
    ADC #$00                    ; EF39
    STA HitCenterY+1            ; EF3B
    LDA ObjFlags,X              ; EF3D
    AND #$40                    ; EF40
    CMP #$40                    ; EF42
    LDA ObjHitLeft,X            ; EF44
    BCC LEF4C                   ; EF47
    LDA ObjHitRight,X           ; EF49
LEF4C:
    STA $0F                     ; EF4C
    LDA EVTXPosiL,X             ; EF4E
    SEC                         ; EF51
    SBC $0F                     ; EF52
    STA HitCenterX              ; EF54
    LDA ObjXHi,X                ; EF56
    SBC #$00                    ; EF59
    STA HitCenterX+1            ; EF5B
    RTS                         ; EF5D
GetHitboxTopRight:
; Y - top ($0A60), X + right ($0A90)
    LDA ObjFlags,X              ; EF5E
    AND #$80                    ; EF61
    CMP #$80                    ; EF63
    LDA ObjHitTop,X             ; EF65
    BCC LEF6D                   ; EF68
    LDA ObjHitBottom,X          ; EF6A
LEF6D:
    STA $0F                     ; EF6D
    LDA EVTYPosiL,X             ; EF6F
    SEC                         ; EF72
    SBC $0F                     ; EF73
    STA HitCenterY              ; EF75
    LDA ObjYHi,X                ; EF77
    SBC #$00                    ; EF7A
    STA HitCenterY+1            ; EF7C
    LDA ObjFlags,X              ; EF7E
    AND #$40                    ; EF81
    CMP #$40                    ; EF83
    LDA ObjHitRight,X           ; EF85
    BCC LEF8D                   ; EF88
    LDA ObjHitLeft,X            ; EF8A
LEF8D:
    CLC                         ; EF8D
    ADC EVTXPosiL,X             ; EF8E
    STA HitCenterX              ; EF91
    LDA ObjXHi,X                ; EF93
    ADC #$00                    ; EF96
    STA HitCenterX+1            ; EF98
    RTS                         ; EF9A
GetHitboxTopLeft:
; Y - top ($0A60), X - left ($0A70)
    LDA ObjFlags,X              ; EF9B
    AND #$80                    ; EF9E
    CMP #$80                    ; EFA0
    LDA ObjHitTop,X             ; EFA2
    BCC LEFAA                   ; EFA5
    LDA ObjHitBottom,X          ; EFA7
LEFAA:
    STA $0F                     ; EFAA
    LDA EVTYPosiL,X             ; EFAC
    SEC                         ; EFAF
    SBC $0F                     ; EFB0
    STA HitCenterY              ; EFB2
    LDA ObjYHi,X                ; EFB4
    SBC #$00                    ; EFB7
    STA HitCenterY+1            ; EFB9
    LDA ObjFlags,X              ; EFBB
    AND #$40                    ; EFBE
    CMP #$40                    ; EFC0
    LDA ObjHitLeft,X            ; EFC2
    BCC LEFCA                   ; EFC5
    LDA ObjHitRight,X           ; EFC7
LEFCA:
    STA $0F                     ; EFCA
    LDA EVTXPosiL,X             ; EFCC
    SEC                         ; EFCF
    SBC $0F                     ; EFD0
    STA HitCenterX              ; EFD2
    LDA ObjXHi,X                ; EFD4
    SBC #$00                    ; EFD7
    STA HitCenterX+1            ; EFD9
    RTS                         ; EFDB
GetCollisionAtPoint:
; $0E = collision attribute at $12-$15: from the object in $0BE0,X if the point is on it (GetObjectCollisionAt), else from the map (GetMapCollisionAt)
    LDA #$00                    ; EFDC
    STA $0E                     ; EFDE
    JSR GetObjectCollisionAt    ; EFE0
    BCS LEFE8                   ; EFE3
    JSR GetMapCollisionAt       ; EFE5
LEFE8:
    RTS                         ; EFE8
GetObjectCollisionAt:
; tests the point against the box ($0BA0-$0BD0) of object $0BE0,X and reads its attribute map ($0A40/$0A50); carry set if found
    LDA ObjClearMark,X          ; EFE9
    CMP #$FF                    ; EFEC
    BNE LEFF2                   ; EFEE
    CLC                         ; EFF0
    RTS                         ; EFF1
LEFF2:
    TAY                         ; EFF2
    LDA ObjHitClass,Y           ; EFF3
    AND #$30                    ; EFF6
    BNE LEFFC                   ; EFF8
    CLC                         ; EFFA
    RTS                         ; EFFB
LEFFC:
    LDA ObjFlags,Y              ; EFFC
    AND #$80                    ; EFFF
    CMP #$80                    ; F001
    LDA ObjHitBottom2,Y         ; F003
    BCC LF00B                   ; F006
    LDA ObjHitTop2,Y            ; F008
LF00B:
    CLC                         ; F00B
    ADC EVTYPosiL,Y             ; F00C
    CLC                         ; F00F
    SBC HitCenterY+1            ; F010
    BCS LF016                   ; F012
    CLC                         ; F014
    RTS                         ; F015
LF016:
    LDA ObjFlags,Y              ; F016
    AND #$80                    ; F019
    CMP #$80                    ; F01B
    LDA ObjHitTop2,Y            ; F01D
    BCC LF025                   ; F020
    LDA ObjHitBottom2,Y         ; F022
LF025:
    EOR #$FF                    ; F025
    CLC                         ; F027
    ADC #$01                    ; F028
    CLC                         ; F02A
    ADC EVTYPosiL,Y             ; F02B
    SEC                         ; F02E
    SBC HitCenterY+1            ; F02F
    BCC LF035                   ; F031
    CLC                         ; F033
    RTS                         ; F034
LF035:
    EOR #$FF                    ; F035
    CLC                         ; F037
    ADC #$01                    ; F038
    LSR A                       ; F03A
    LSR A                       ; F03B
    LSR A                       ; F03C
    STA $07                     ; F03D
    LDA ObjFlags,Y              ; F03F
    AND #$40                    ; F042
    CMP #$40                    ; F044
    LDA ObjHitRight2,Y          ; F046
    BCC LF04E                   ; F049
    LDA ObjHitLeft2,Y           ; F04B
LF04E:
    CLC                         ; F04E
    ADC EVTXPosiL,Y             ; F04F
    CLC                         ; F052
    SBC HitCenterY              ; F053
    BCS LF059                   ; F055
    CLC                         ; F057
    RTS                         ; F058
LF059:
    LDA ObjFlags,Y              ; F059
    AND #$40                    ; F05C
    CMP #$40                    ; F05E
    LDA ObjHitLeft2,Y           ; F060
    BCC LF068                   ; F063
    LDA ObjHitBottom2,Y         ; F065
LF068:
    EOR #$FF                    ; F068
    CLC                         ; F06A
    ADC #$01                    ; F06B
    CLC                         ; F06D
    ADC EVTXPosiL,Y             ; F06E
    SEC                         ; F071
    SBC HitCenterY              ; F072
    BCC LF078                   ; F074
    CLC                         ; F076
    RTS                         ; F077
LF078:
    EOR #$FF                    ; F078
    CLC                         ; F07A
    ADC #$01                    ; F07B
    LSR A                       ; F07D
    LSR A                       ; F07E
    LSR A                       ; F07F
    STA $06                     ; F080
    LDA ObjHitTop2,Y            ; F082
    CLC                         ; F085
    ADC ObjHitBottom2,Y         ; F086
    LSR A                       ; F089
    LSR A                       ; F08A
    LSR A                       ; F08B
    STA $0F                     ; F08C
    LDA ObjFlags,Y              ; F08E
    AND #$80                    ; F091
    BEQ LF09C                   ; F093
    LDA $0F                     ; F095
    CLC                         ; F097
    SBC $07                     ; F098
    STA $07                     ; F09A
LF09C:
    LDA ObjHitLeft2,Y           ; F09C
    CLC                         ; F09F
    ADC ObjHitRight2,Y          ; F0A0
    LSR A                       ; F0A3
    LSR A                       ; F0A4
    LSR A                       ; F0A5
    STA $0E                     ; F0A6
    LDA ObjFlags,Y              ; F0A8
    AND #$40                    ; F0AB
    BEQ LF0B6                   ; F0AD
    LDA $0E                     ; F0AF
    CLC                         ; F0B1
    SBC $06                     ; F0B2
    STA $06                     ; F0B4
LF0B6:
    LDA $07                     ; F0B6
    BEQ LF0C5                   ; F0B8
    LDA $06                     ; F0BA
    CLC                         ; F0BC
    ADC $0E                     ; F0BD
    STA $06                     ; F0BF
    DEC $07                     ; F0C1
    BNE LF0B6                   ; F0C3
LF0C5:
    LDA EVTPROBank,Y            ; F0C5
    STA Addr8000Bank            ; F0C8
    JSR MapRom8000              ; F0CA
    LDA ObjDataPtrLo,Y          ; F0CD
    STA $04                     ; F0D0
    LDA ObjDataPtrHi,Y          ; F0D2
    STA $05                     ; F0D5
    LDY $06                     ; F0D7
    LDA ($04),Y                 ; F0D9
    STA $0E                     ; F0DB
    LDA EVTPROBank,X            ; F0DD
    STA Addr8000Bank            ; F0E0
    JSR MapRom8000              ; F0E2
    SEC                         ; F0E5
    RTS                         ; F0E6
GetMapCollisionAt:
; map bank $81, screen pointers ($78), metatiles ($7C): the attribute of the 8x8 quarter of the metatile at the point
    LDA HitCenterY+1            ; F0E7
    BPL LF0EC                   ; F0E9
    RTS                         ; F0EB
LF0EC:
    LDA HitCenterX+1            ; F0EC
    BPL LF0F0                   ; F0EE
LF0F0:
    LDA MapBank                 ; F0F0
    STA Addr8000Bank            ; F0F2
    JSR MapRom8000              ; F0F4
    LDA HitCenterY+1            ; F0F7
    STA $00                     ; F0F9
    LDA MapWidth                ; F0FB
    STA $01                     ; F0FD
    JSR Multiply8x8             ; F0FF
    LDA $02                     ; F102
    CLC                         ; F104
    ADC HitCenterX+1            ; F105
    ASL A                       ; F107
    TAY                         ; F108
    LDA (MapHeaderWord78),Y     ; F109
    STA $04                     ; F10B
    INY                         ; F10D
    LDA (MapHeaderWord78),Y     ; F10E
    STA $05                     ; F110
    LDA HitCenterY              ; F112
    AND #$F0                    ; F114
    STA $0F                     ; F116
    LDA HitCenterX              ; F118
    LSR A                       ; F11A
    LSR A                       ; F11B
    LSR A                       ; F11C
    LSR A                       ; F11D
    CLC                         ; F11E
    ADC $0F                     ; F11F
    TAY                         ; F121
    LDA ($04),Y                 ; F122
    STA $04                     ; F124
    LDA #$00                    ; F126
    STA $05                     ; F128
    ASL $04                     ; F12A
    ROL $05                     ; F12C
    ASL $04                     ; F12E
    ROL $05                     ; F130
    LDA $04                     ; F132
    CLC                         ; F134
    ADC MapHeaderWord7C         ; F135
    STA $04                     ; F137
    LDA $05                     ; F139
    ADC MapHeaderWord7C+1       ; F13B
    STA $05                     ; F13D
    LDA HitCenterY              ; F13F
    AND #$08                    ; F141
    LSR A                       ; F143
    LSR A                       ; F144
    STA $0F                     ; F145
    LDA HitCenterX              ; F147
    AND #$08                    ; F149
    LSR A                       ; F14B
    LSR A                       ; F14C
    LSR A                       ; F14D
    CLC                         ; F14E
    ADC $0F                     ; F14F
    TAY                         ; F151
    LDA ($04),Y                 ; F152
    STA $0E                     ; F154
    RTS                         ; F156
CheckObjectOnFloor:
; attribute under the object's bottom: floor snaps Y to the tile (carry set), slopes set Y from X, empty checks 8 px around (table at $F166)
    LDA #$00                    ; F157
    JSR GetHitboxBottomPoint    ; F159
    JSR GetCollisionAtPoint     ; F15C
    LDA $0E                     ; F15F
    AND #$07                    ; F161
    JSR JumpTableA              ; F163
    .word CheckFloorAroundEmpty ; F166
    .word SnapObjectToTile      ; F168
; data region $13F16A-$13F16F (table): entries 2-4 of the CheckObjectOnFloor jump table $F166 (JumpTableA with the collision attribute AND #$07; 5 words up to the code at $F170)
    .word NoFloor               ; F16A
    .word SnapToSlopeUpRight    ; F16C
    .word SnapToSlopeDownRight  ; F16E
CheckFloorAroundEmpty:
; attribute 0 of CheckObjectOnFloor: looks 8 px above and below and under both bottom corners
    LDA #$F8                    ; F170
    JSR GetHitboxBottomPoint    ; F172
    JSR GetCollisionAtPoint     ; F175
    LDA $0E                     ; F178
    AND #$07                    ; F17A
    CMP #$03                    ; F17C
    BNE LF195                   ; F17E
    LDA EVTYPosiL,X             ; F180
    CLC                         ; F183
    ADC #$F8                    ; F184
    STA EVTYPosiL,X             ; F186
    LDA ObjYHi,X                ; F189
    ADC #$FF                    ; F18C
    STA ObjYHi,X                ; F18E
    JSR SnapToSlopeUpRight      ; F191
    RTS                         ; F194
LF195:
    LDA #$F8                    ; F195
    JSR GetHitboxBottomPoint    ; F197
    JSR GetCollisionAtPoint     ; F19A
    LDA $0E                     ; F19D
    AND #$07                    ; F19F
    CMP #$04                    ; F1A1
    BNE LF1BA                   ; F1A3
    LDA EVTYPosiL,X             ; F1A5
    CLC                         ; F1A8
    ADC #$F8                    ; F1A9
    STA EVTYPosiL,X             ; F1AB
    LDA ObjYHi,X                ; F1AE
    ADC #$FF                    ; F1B1
    STA ObjYHi,X                ; F1B3
    JSR SnapToSlopeDownRight    ; F1B6
    RTS                         ; F1B9
LF1BA:
    LDA #$08                    ; F1BA
    JSR GetHitboxBottomPoint    ; F1BC
    JSR GetCollisionAtPoint     ; F1BF
    LDA $0E                     ; F1C2
    AND #$07                    ; F1C4
    CMP #$01                    ; F1C6
    BNE LF1DF                   ; F1C8
    LDA EVTYPosiL,X             ; F1CA
    CLC                         ; F1CD
    ADC #$08                    ; F1CE
    STA EVTYPosiL,X             ; F1D0
    LDA ObjYHi,X                ; F1D3
    ADC #$00                    ; F1D6
    STA ObjYHi,X                ; F1D8
    JSR SnapObjectToTile        ; F1DB
    RTS                         ; F1DE
LF1DF:
    LDA #$08                    ; F1DF
    JSR GetHitboxBottomPoint    ; F1E1
    JSR GetCollisionAtPoint     ; F1E4
    LDA $0E                     ; F1E7
    AND #$07                    ; F1E9
    CMP #$03                    ; F1EB
    BNE LF204                   ; F1ED
    LDA EVTYPosiL,X             ; F1EF
    CLC                         ; F1F2
    ADC #$08                    ; F1F3
    STA EVTYPosiL,X             ; F1F5
    LDA ObjYHi,X                ; F1F8
    ADC #$00                    ; F1FB
    STA ObjYHi,X                ; F1FD
    JSR SnapToSlopeUpRight      ; F200
    RTS                         ; F203
LF204:
    LDA #$08                    ; F204
    JSR GetHitboxBottomPoint    ; F206
    JSR GetCollisionAtPoint     ; F209
    LDA $0E                     ; F20C
    AND #$07                    ; F20E
    CMP #$04                    ; F210
    BNE LF229                   ; F212
    LDA EVTYPosiL,X             ; F214
    CLC                         ; F217
    ADC #$08                    ; F218
    STA EVTYPosiL,X             ; F21A
    LDA ObjYHi,X                ; F21D
    ADC #$00                    ; F220
    STA ObjYHi,X                ; F222
    JSR SnapToSlopeDownRight    ; F225
    RTS                         ; F228
LF229:
    JSR GetHitboxBottomRight    ; F229
    JSR GetCollisionAtPoint     ; F22C
    LDA $0E                     ; F22F
    AND #$07                    ; F231
    CMP #$01                    ; F233
    BNE LF23B                   ; F235
    JSR SnapObjectToTile        ; F237
    RTS                         ; F23A
LF23B:
    JSR GetHitboxBottomLeft     ; F23B
    JSR GetCollisionAtPoint     ; F23E
    LDA $0E                     ; F241
    AND #$07                    ; F243
    CMP #$01                    ; F245
    BNE LF24D                   ; F247
    JSR SnapObjectToTile        ; F249
    RTS                         ; F24C
LF24D:
    CLC                         ; F24D
    RTS                         ; F24E
SnapObjectToTile:
; Y &= $F8, carry set
    LDA EVTYPosiL,X             ; F24F
    AND #$F8                    ; F252
    STA EVTYPosiL,X             ; F254
    SEC                         ; F257
    RTS                         ; F258
NoFloor:
; attribute 2 of CheckObjectOnFloor: carry clear
    CLC                         ; F259
    RTS                         ; F25A
SnapToSlopeUpRight:
; Y = (Y & $F8) + 7 - (X & 7), carry set
    LDA EVTXPosiL,X             ; F25B
    AND #$07                    ; F25E
    STA HitHalfWidth            ; F260
    LDA EVTYPosiL,X             ; F262
    AND #$F8                    ; F265
    STA ScratchByte11           ; F267
    LDA ScratchByte11           ; F269
    CLC                         ; F26B
    ADC #$07                    ; F26C
    SEC                         ; F26E
    SBC HitHalfWidth            ; F26F
    STA EVTYPosiL,X             ; F271
    SEC                         ; F274
    RTS                         ; F275
SnapToSlopeDownRight:
; Y = (Y & $F8) + (X & 7), carry set
    LDA EVTXPosiL,X             ; F276
    AND #$07                    ; F279
    STA HitHalfWidth            ; F27B
    LDA EVTYPosiL,X             ; F27D
    AND #$F8                    ; F280
    STA ScratchByte11           ; F282
    LDA ScratchByte11           ; F284
    CLC                         ; F286
    ADC #$00                    ; F287
    CLC                         ; F289
    ADC HitHalfWidth            ; F28A
    STA EVTYPosiL,X             ; F28C
    SEC                         ; F28F
    RTS                         ; F290
CheckObjectHitsWall:
; by the sign of the X step $0B20, the bottom right or left point; on attribute 2 UndoObjectMoveX and StopObjectX, carry set
    LDA ObjStepXLo,X            ; F291
    CMP #$80                    ; F294
    BCS LF2AE                   ; F296
    JSR GetHitboxBottomRight    ; F298
    JSR GetCollisionAtPoint     ; F29B
    LDA $0E                     ; F29E
    AND #$07                    ; F2A0
    CMP #$02                    ; F2A2
    BNE LF2C4                   ; F2A4
    JSR UndoObjectMoveX         ; F2A6
    JSR StopObjectX             ; F2A9
    SEC                         ; F2AC
    RTS                         ; F2AD
LF2AE:
    JSR GetHitboxBottomLeft     ; F2AE
    JSR GetCollisionAtPoint     ; F2B1
    LDA $0E                     ; F2B4
    AND #$07                    ; F2B6
    CMP #$02                    ; F2B8
    BNE LF2C4                   ; F2BA
    JSR UndoObjectMoveX         ; F2BC
    JSR StopObjectX             ; F2BF
    SEC                         ; F2C2
    RTS                         ; F2C3
LF2C4:
    CLC                         ; F2C4
    RTS                         ; F2C5
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F2C6
    AND #$01                    ; F2C8
    BEQ LF2DF                   ; F2CA
    LDA PadHeld                 ; F2CC
    AND #$FD                    ; F2CE
    ORA #$01                    ; F2D0
    STA PadHeld                 ; F2D2
    LDA EVTConvert,X            ; F2D4
    AND #$FD                    ; F2D7
    ORA #$01                    ; F2D9
    STA EVTConvert,X            ; F2DB
    RTS                         ; F2DE
LF2DF:
    LDA PadHeld                 ; F2DF
    AND #$02                    ; F2E1
    BEQ LF2F7                   ; F2E3
    LDA PadHeld                 ; F2E5
    AND #$FD                    ; F2E7
    ORA #$01                    ; F2E9
    STA PadHeld                 ; F2EB
    LDA EVTConvert,X            ; F2ED
    AND #$FE                    ; F2F0
    ORA #$02                    ; F2F2
    STA EVTConvert,X            ; F2F4
LF2F7:
    RTS                         ; F2F7
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F2F8
    AND #$01                    ; F2FB
    BEQ LF312                   ; F2FD
    LDA EVTConvert,X            ; F2FF
    AND #$FE                    ; F302
    STA EVTConvert,X            ; F304
    LDA ObjFlags,X              ; F307
    AND #$BF                    ; F30A
    AND #$FD                    ; F30C
    STA ObjFlags,X              ; F30E
    RTS                         ; F311
LF312:
    LDA EVTConvert,X            ; F312
    AND #$02                    ; F315
    BEQ LF32B                   ; F317
    LDA EVTConvert,X            ; F319
    AND #$FD                    ; F31C
    STA EVTConvert,X            ; F31E
    LDA ObjFlags,X              ; F321
    ORA #$40                    ; F324
    ORA #$02                    ; F326
    STA ObjFlags,X              ; F328
LF32B:
    RTS                         ; F32B
; data region $13F32C-$13F37D (unused): code: the routines $F32C, $F350 and $F367 (when $87 = $80: JSR $F350, and with bit 6 of $0970,X JSR $F37E/$F3B4 and $0AF0,X/$0B20,X into $7E/$7F); nothing calls $F32C, and $F350 only from it (no JSR/JMP operand, pointer or immediate pair for $F32C or $F367 in banks 090-09F)
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$50,$F3,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$7E,$F3,$20,$B4,$F3,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$EA,$F3,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$E8,$EE,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$91,$EC,$20,$73,$EC,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$21,$EF,$A5,$12,$C9,$08,$B0,$06,$20,$91,$EC,$20,$73
    .byte $EC,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepYLo,X            ; F37E
    CMP #$80                    ; F381
    BCS LF398                   ; F383
    LDA MapScrollFlags          ; F385
    AND #$04                    ; F387
    BEQ LF392                   ; F389
    LDA EVTYPosiL,X             ; F38B
    CMP #$78                    ; F38E
    BCS LF398                   ; F390
LF392:
    LDA #$00                    ; F392
    STA ObjStepYLo,X            ; F394
    RTS                         ; F397
LF398:
    LDA ObjStepYLo,X            ; F398
    CMP #$80                    ; F39B
    BCC LF3B3                   ; F39D
    LDA MapScrollFlags          ; F39F
    AND #$08                    ; F3A1
    BEQ LF3AE                   ; F3A3
    LDA EVTYPosiL,X             ; F3A5
    CMP #$78                    ; F3A8
    BEQ LF3B3                   ; F3AA
    BCC LF3B3                   ; F3AC
LF3AE:
    LDA #$00                    ; F3AE
    STA ObjStepYLo,X            ; F3B0
LF3B3:
    RTS                         ; F3B3
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F3B4
    CMP #$80                    ; F3B7
    BCS LF3CE                   ; F3B9
    LDA MapScrollFlags          ; F3BB
    AND #$01                    ; F3BD
    BEQ LF3C8                   ; F3BF
    LDA EVTXPosiL,X             ; F3C1
    CMP #$80                    ; F3C4
    BCS LF3CE                   ; F3C6
LF3C8:
    LDA #$00                    ; F3C8
    STA ObjStepXLo,X            ; F3CA
    RTS                         ; F3CD
LF3CE:
    LDA ObjStepXLo,X            ; F3CE
    CMP #$80                    ; F3D1
    BCC LF3E9                   ; F3D3
    LDA MapScrollFlags          ; F3D5
    AND #$02                    ; F3D7
    BEQ LF3E4                   ; F3D9
    LDA EVTXPosiL,X             ; F3DB
    CMP #$80                    ; F3DE
    BEQ LF3E9                   ; F3E0
    BCC LF3E9                   ; F3E2
LF3E4:
    LDA #$00                    ; F3E4
    STA ObjStepXLo,X            ; F3E6
LF3E9:
    RTS                         ; F3E9
; data region $13F3EA-$13F40B (unused): code: routine $F3EA (with bit 2 of $80: adds 1 to $7E when the object Y $0840,X minus $7E is above $78; more such steps for the other bits of $80), called only from $F34C in the uncalled routine $F32C
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F3EA
    AND #$04                    ; F3EC
    BEQ LF403                   ; F3EE
    LDA EVTYPosiL,X             ; F3F0
    SEC                         ; F3F3
    SBC MapSpeedY               ; F3F4
    CMP #$78                    ; F3F6
    BEQ LF403                   ; F3F8
    BCC LF403                   ; F3FA
    LDA MapSpeedY               ; F3FC
    CLC                         ; F3FE
    ADC #$01                    ; F3FF
    STA MapSpeedY               ; F401
LF403:
    LDA MapScrollFlags          ; F403
    AND #$08                    ; F405
    BEQ LF41A                   ; F407
    LDA EVTYPosiL,X             ; F409
    SEC                         ; F40C
; data region $13F40D-$13F466 (unused): code: rest of the routine $F3EA and the routine $F44B, called only from the uncalled routine $F32C or not at all (no JSR/JMP operand, pointer or immediate pair for $F44B in banks 090-09F)
    SBC MapSpeedY               ; F40D
    CMP #$78                    ; F40F
    BCS LF41A                   ; F411
    LDA MapSpeedY               ; F413
    SEC                         ; F415
    SBC #$01                    ; F416
    STA MapSpeedY               ; F418
LF41A:
    LDA MapScrollFlags          ; F41A
    AND #$04                    ; F41C
    BEQ LF433                   ; F41E
    LDA EVTXPosiL,X             ; F420
    SEC                         ; F423
    SBC MapSpeedX               ; F424
    CMP #$80                    ; F426
    BEQ LF433                   ; F428
    BCC LF433                   ; F42A
    LDA MapSpeedX               ; F42C
    CLC                         ; F42E
    ADC #$01                    ; F42F
    STA MapSpeedX               ; F431
LF433:
    LDA MapScrollFlags          ; F433
    AND #$02                    ; F435
    BEQ LF44A                   ; F437
    LDA EVTXPosiL,X             ; F439
    SEC                         ; F43C
    SBC MapSpeedX               ; F43D
    CMP #$80                    ; F43F
    BCS LF44A                   ; F441
    LDA MapSpeedX               ; F443
    SEC                         ; F445
    SBC #$01                    ; F446
    STA MapSpeedX               ; F448
LF44A:
    RTS                         ; F44A
    .byte $20,$73,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9,$01
    .byte $9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$F8,$F2,$60
; data region $13F467-$13F48F (unused): code: routine $F467 (with bit 7 of $0920,X clear: object Y $0840,X compared with $18 and $08, Y speed $0920/$0930 cleared; with bit 7 of $36 the same; RTS at $F480/$F48F), which nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjSpeedYLo,X           ; F467
    AND #$80                    ; F46A
    BEQ LF497                   ; F46C
    LDA EVTYPosiL,X             ; F46E
    SEC                         ; F471
    SBC #$18                    ; F472
    CMP #$08                    ; F474
    BCS LF481                   ; F476
    LDA #$00                    ; F478
    STA ObjSpeedYLo,X           ; F47A
    STA ObjSpeedYHi,X           ; F47D
    RTS                         ; F480
LF481:
    LDA PadHeld                 ; F481
    AND #$80                    ; F483
    BNE LF48F                   ; F485
    LDA #$00                    ; F487
    STA ObjSpeedYLo,X           ; F489
    STA ObjSpeedYHi,X           ; F48C
LF48F:
    RTS                         ; F48F
; data region $13F490-$13F496 (unused): code: entry $F490 (LDA $0920,X / AND #$80 / BNE) in front of the used code at $F497; nothing calls $F490 (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF497:
; data region $13F497-$13F4A3 (unused): code: the shared end at $F497-$F4A3 of the uncalled routines $F467 and $F490 (LDA $0920,X / AND #$07 / BNE / clear $0910,X / RTS), reached only from them
    LDA ObjSpeedYLo,X           ; F497
    CMP #$07                    ; F49A
    BCC LF4A3                   ; F49C
    LDA #$00                    ; F49E
    STA ObjSpeedYFrac,X         ; F4A0
LF4A3:
    RTS                         ; F4A3
DrawObjects:
    LDA NMIFlag                 ; F4A4
    ORA #$20                    ; F4A6
    STA NMIFlag                 ; F4A8
    LDX #$00                    ; F4AA
    STX CurObjSlot              ; F4AC
LF4AE:
    LDX CurObjSlot              ; F4AE
    LDA EVTConvert,X            ; F4B0
    AND #$C0                    ; F4B3
    BEQ LF50C                   ; F4B5
    LDA ObjFrame,X              ; F4B7
    CMP #$FF                    ; F4BA
    BEQ LF50C                   ; F4BC
    LDA EVTSpeed,X              ; F4BE
    AND #$80                    ; F4C1
    BNE LF4E9                   ; F4C3
    LDA EVTYPosiL,X             ; F4C5
    SEC                         ; F4C8
    SBC CameraY                 ; F4C9
    STA EVTDispY,X              ; F4CB
    LDA ObjYHi,X                ; F4CE
    SBC CameraY+1               ; F4D1
    BEQ LF4D9                   ; F4D3
    CMP #$E0                    ; F4D5
    BNE LF50C                   ; F4D7
LF4D9:
    LDA EVTXPosiL,X             ; F4D9
    SEC                         ; F4DC
    SBC CameraX                 ; F4DD
    STA EVTDispX,X              ; F4DF
    LDA ObjXHi,X                ; F4E2
    SBC CameraX+1               ; F4E5
    BNE LF50C                   ; F4E7
LF4E9:
    LDA EVTDispY,X              ; F4E9
    STA SpawnY                  ; F4EC
    LDA EVTDispX,X              ; F4EF
    STA SpawnX                  ; F4F2
    LDA ObjFlags,X              ; F4F5
    STA SpawnFlags              ; F4F8
    LDA ObjSpriteAttr,X         ; F4FB
    STA SpawnSpriteAttr         ; F4FE
    LDA ObjFrameBank,X          ; F501
    STA Addr8000Bank            ; F504
    JSR MapRom8000              ; F506
    JSR DrawObject              ; F509
LF50C:
    LDX CurObjSlot              ; F50C
    INX                         ; F50E
    STX CurObjSlot              ; F50F
    CPX #$10                    ; F511
    BNE LF4AE                   ; F513
    LDA NMIFlag                 ; F515
    AND #$DF                    ; F517
    STA NMIFlag                 ; F519
    RTS                         ; F51B
DrawObject:
    LDA ObjFrame,X              ; F51C
    ASL A                       ; F51F
    TAY                         ; F520
    LDA B096_8001,Y             ; F521
    STA $04                     ; F524
    LDA B096_8001+1,Y           ; F526
    STA $05                     ; F529
    BCC LF537                   ; F52B
    LDA B096_8101,Y             ; F52D
    STA $04                     ; F530
    LDA B096_8102,Y             ; F532
    STA $05                     ; F535
LF537:
    LDA ObjHitClass,X           ; F537
    AND #$80                    ; F53A
    BEQ LF54F                   ; F53C
    JSR SetObjectChrBanks       ; F53E
    JSR SetObjectPalettes       ; F541
    JSR SetObjectHitbox         ; F544
    LDA ObjHitClass,X           ; F547
    AND #$7F                    ; F54A
    STA ObjHitClass,X           ; F54C
LF54F:
    JSR DrawObjectSprites       ; F54F
    RTS                         ; F552
SetObjectHitbox:
    LDY #$0A                    ; F553
    LDA ($04),Y                 ; F555
    STA ObjHitTop,X             ; F557
    INY                         ; F55A
    LDA ($04),Y                 ; F55B
    STA ObjHitLeft,X            ; F55D
    INY                         ; F560
    LDA ($04),Y                 ; F561
    STA ObjHitBottom,X          ; F563
    INY                         ; F566
    LDA ($04),Y                 ; F567
    STA ObjHitRight,X           ; F569
    INY                         ; F56C
    LDA ($04),Y                 ; F56D
    STA ObjHitTop2,X            ; F56F
    INY                         ; F572
    LDA ($04),Y                 ; F573
    STA ObjHitLeft2,X           ; F575
    INY                         ; F578
    LDA ($04),Y                 ; F579
    STA ObjHitBottom2,X         ; F57B
    INY                         ; F57E
    LDA ($04),Y                 ; F57F
    STA ObjHitRight2,X          ; F581
    RTS                         ; F584
SetObjectChrBanks:
    LDY #$00                    ; F585
    LDA ($04),Y                 ; F587
    STA $00                     ; F589
    INY                         ; F58B
    LDA ($04),Y                 ; F58C
    STA $01                     ; F58E
    LSR $01                     ; F590
    ROR $00                     ; F592
    LSR $01                     ; F594
    ROR $00                     ; F596
    LSR $01                     ; F598
    ROR $00                     ; F59A
    LSR $01                     ; F59C
    ROR $00                     ; F59E
    LSR $01                     ; F5A0
    ROR $00                     ; F5A2
    LSR $01                     ; F5A4
    ROR $00                     ; F5A6
    LDA Reg2010_Shadow          ; F5A8
    AND #$08                    ; F5AA
    BEQ LF5B9                   ; F5AC
    LDA LaunchChrBase           ; F5AE
    ASL A                       ; F5B0
    CLC                         ; F5B1
    ADC #$06                    ; F5B2
    CLC                         ; F5B4
    ADC $00                     ; F5B5
    STA $00                     ; F5B7
LF5B9:
    LDA Reg2010_Shadow          ; F5B9
    AND #$08                    ; F5BB
    BNE LF5CD                   ; F5BD
    LDA LaunchChrBase           ; F5BF
    ASL A                       ; F5C1
    CLC                         ; F5C2
    ADC #$06                    ; F5C3
    ASL A                       ; F5C5
    ASL A                       ; F5C6
    ASL A                       ; F5C7
    CLC                         ; F5C8
    ADC $00                     ; F5C9
    STA $00                     ; F5CB
LF5CD:
    LDA SpawnSpriteAttr         ; F5CD
    AND #$07                    ; F5D0
    STA $01                     ; F5D2
    LDA SpawnSpriteAttr         ; F5D4
    AND #$F0                    ; F5D7
    LSR A                       ; F5D9
    LSR A                       ; F5DA
    LSR A                       ; F5DB
    LSR A                       ; F5DC
    LSR A                       ; F5DD
    LSR A                       ; F5DE
    TAY                         ; F5DF
LF5E0:
    LDA $00                     ; F5E0
    STA a:ChrBank1000,Y         ; F5E2
    INY                         ; F5E5
    TYA                         ; F5E6
    AND #$03                    ; F5E7
    TAY                         ; F5E9
    INC $00                     ; F5EA
    DEC $01                     ; F5EC
    BNE LF5E0                   ; F5EE
    RTS                         ; F5F0
SetObjectPalettes:
    LDX #$00                    ; F5F1
    LDY #$02                    ; F5F3
    STY $03                     ; F5F5
SetObjectPalettesNext:
    LDY $03                     ; F5F7
    LDA ($04),Y                 ; F5F9
    STA $00                     ; F5FB
    INY                         ; F5FD
    LDA ($04),Y                 ; F5FE
    STA $01                     ; F600
    INY                         ; F602
    STY $03                     ; F603
    LDA $00                     ; F605
    ORA $01                     ; F607
    BNE LF60E                   ; F609
    JMP SetObjectPalettesLoop   ; F60B
LF60E:
    LDA $03                     ; F60E
    SEC                         ; F610
    SBC #$04                    ; F611
    ASL A                       ; F613
    CLC                         ; F614
    ADC #$10                    ; F615
    TAX                         ; F617
    LDY #$00                    ; F618
    INY                         ; F61A
    INX                         ; F61B
    LDA ($00),Y                 ; F61C
    INY                         ; F61E
    STA PaletteBuffer,X         ; F61F
    INX                         ; F622
    LDA ($00),Y                 ; F623
    INY                         ; F625
    STA PaletteBuffer,X         ; F626
    INX                         ; F629
    LDA ($00),Y                 ; F62A
    INY                         ; F62C
    STA PaletteBuffer,X         ; F62D
    INX                         ; F630
    TXA                         ; F631
    SEC                         ; F632
    SBC #$04                    ; F633
    CLC                         ; F635
    ADC #$20                    ; F636
    TAX                         ; F638
    LDA ($00),Y                 ; F639
    INY                         ; F63B
    STA PaletteBuffer,X         ; F63C
    INX                         ; F63F
    LDA ($00),Y                 ; F640
    INY                         ; F642
    STA PaletteBuffer,X         ; F643
    INX                         ; F646
    LDA ($00),Y                 ; F647
    INY                         ; F649
    STA PaletteBuffer,X         ; F64A
    INX                         ; F64D
    LDA ($00),Y                 ; F64E
    INY                         ; F650
    STA PaletteBuffer,X         ; F651
    INX                         ; F654
    TXA                         ; F655
    SEC                         ; F656
    SBC #$04                    ; F657
    CLC                         ; F659
    ADC #$20                    ; F65A
    TAX                         ; F65C
    LDA ($00),Y                 ; F65D
    INY                         ; F65F
    STA PaletteBuffer,X         ; F660
    INX                         ; F663
    LDA ($00),Y                 ; F664
    INY                         ; F666
    STA PaletteBuffer,X         ; F667
    INX                         ; F66A
    LDA ($00),Y                 ; F66B
    INY                         ; F66D
    STA PaletteBuffer,X         ; F66E
    INX                         ; F671
    LDA ($00),Y                 ; F672
    INY                         ; F674
    STA PaletteBuffer,X         ; F675
    INX                         ; F678
    TXA                         ; F679
    SEC                         ; F67A
    SBC #$04                    ; F67B
    CLC                         ; F67D
    ADC #$20                    ; F67E
    TAX                         ; F680
    LDA ($00),Y                 ; F681
    INY                         ; F683
    STA PaletteBuffer,X         ; F684
    INX                         ; F687
    LDA ($00),Y                 ; F688
    INY                         ; F68A
    STA PaletteBuffer,X         ; F68B
    INX                         ; F68E
    LDA ($00),Y                 ; F68F
    INY                         ; F691
    STA PaletteBuffer,X         ; F692
    INX                         ; F695
    LDA ($00),Y                 ; F696
    INY                         ; F698
    STA PaletteBuffer,X         ; F699
    INX                         ; F69C
SetObjectPalettesLoop:
; loop test of SetObjectPalettes (same code as in Paddle Ball)
    LDY $03                     ; F69D
    CPY #$0A                    ; F69F
    BEQ LF6A6                   ; F6A1
    JMP SetObjectPalettesNext   ; F6A3
LF6A6:
    LDX CurObjSlot              ; F6A6
    RTS                         ; F6A8
DrawObjectSprites:
    LDY #$13                    ; F6A9
    LDA ($04),Y                 ; F6AB
    STA $06                     ; F6AD
    INY                         ; F6AF
LF6B0:
    LDX OAMRotate               ; F6B0
    LDA ($04),Y                 ; F6B2
    CLC                         ; F6B4
    ADC SpawnY                  ; F6B5
    STA OAMBuffer,X             ; F6B8
    INY                         ; F6BB
    LDA ($04),Y                 ; F6BC
    CLC                         ; F6BE
    ADC SpawnX                  ; F6BF
    STA OAMSprites+3,X          ; F6C2
    INY                         ; F6C5
    LDA SpawnSpriteAttr         ; F6C6
    AND #$F0                    ; F6C9
    CLC                         ; F6CB
    ADC ($04),Y                 ; F6CC
    STA OAMSprites+1,X          ; F6CE
    INY                         ; F6D1
    LDA SpawnFlags              ; F6D2
    AND #$21                    ; F6D5
    EOR ($04),Y                 ; F6D7
    STA OAMSprites+2,X          ; F6D9
    INY                         ; F6DC
    LDA SpawnX                  ; F6DD
    SEC                         ; F6E0
    SBC OAMSprites+3,X          ; F6E1
    BCS LF6E8                   ; F6E4
    EOR #$FF                    ; F6E6
LF6E8:
    CMP #$80                    ; F6E8
    BCC LF6F1                   ; F6EA
    LDA #$F4                    ; F6EC
    STA OAMBuffer,X             ; F6EE
LF6F1:
    LDA OAMRotate               ; F6F1
    CLC                         ; F6F3
    ADC #$C4                    ; F6F4
    STA OAMRotate               ; F6F6
    DEC $06                     ; F6F8
    BNE LF6B0                   ; F6FA
    RTS                         ; F6FC
ClrACTFun:
    LDA #$F8                    ; F6FD
    STA OAMBuffer               ; F6FF
    STA OAMSprites+4            ; F702
    STA OAMSprites+8            ; F705
    STA OAMSprites+12           ; F708
    STA OAMSprites+16           ; F70B
    STA OAMSprites+20           ; F70E
    STA OAMSprites+24           ; F711
    STA OAMSprites+28           ; F714
    STA OAMSprites+32           ; F717
    STA OAMSprites+36           ; F71A
    STA OAMSprites+40           ; F71D
    STA OAMSprites+44           ; F720
    STA OAMSprites+48           ; F723
    STA OAMSprites+52           ; F726
    STA OAMSprites+56           ; F729
    STA OAMSprites+60           ; F72C
    STA OAMSprites+64           ; F72F
    STA OAMSprites+68           ; F732
    STA OAMSprites+72           ; F735
    STA OAMSprites+76           ; F738
    STA OAMSprites+80           ; F73B
    STA OAMSprites+84           ; F73E
    STA OAMSprites+88           ; F741
    STA OAMSprites+92           ; F744
    STA OAMSprites+96           ; F747
    STA OAMSprites+100          ; F74A
    STA OAMSprites+104          ; F74D
    STA OAMSprites+108          ; F750
    STA OAMSprites+112          ; F753
    STA OAMSprites+116          ; F756
    STA OAMSprites+120          ; F759
    STA OAMSprites+124          ; F75C
    STA OAMSprites+128          ; F75F
    STA OAMSprites+132          ; F762
    STA OAMSprites+136          ; F765
    STA OAMSprites+140          ; F768
    STA OAMSprites+144          ; F76B
    STA OAMSprites+148          ; F76E
    STA OAMSprites+152          ; F771
    STA OAMSprites+156          ; F774
    STA OAMSprites+160          ; F777
    STA OAMSprites+164          ; F77A
    STA OAMSprites+168          ; F77D
    STA OAMSprites+172          ; F780
    STA OAMSprites+176          ; F783
    STA OAMSprites+180          ; F786
    STA OAMSprites+184          ; F789
    STA OAMSprites+188          ; F78C
    STA OAMSprites+192          ; F78F
    STA OAMSprites+196          ; F792
    STA OAMSprites+200          ; F795
    STA OAMSprites+204          ; F798
    STA OAMSprites+208          ; F79B
    STA OAMSprites+212          ; F79E
    STA OAMSprites+216          ; F7A1
    STA OAMSprites+220          ; F7A4
    STA OAMSprites+224          ; F7A7
    STA OAMSprites+228          ; F7AA
    STA OAMSprites+232          ; F7AD
    STA OAMSprites+236          ; F7B0
    STA OAMSprites+240          ; F7B3
    STA OAMSprites+244          ; F7B6
    STA OAMSprites+248          ; F7B9
    STA OAMSprites+252          ; F7BC
    LDA OAMRotate               ; F7BF
    CLC                         ; F7C1
    ADC #$4C                    ; F7C2
    STA OAMRotate               ; F7C4
    RTS                         ; F7C6
DrawSpriteByIndex:
    ASL A                       ; F7C7
    TAY                         ; F7C8
    LDA $8001,Y                 ; F7C9
    STA $04                     ; F7CC
    LDA $8002,Y                 ; F7CE
    STA $05                     ; F7D1
    BCC LF7DF                   ; F7D3
    LDA $8101,Y                 ; F7D5
    STA $04                     ; F7D8
    LDA $8102,Y                 ; F7DA
    STA $05                     ; F7DD
LF7DF:
    JSR DrawObjectSprites       ; F7DF
    RTS                         ; F7E2
; data region $13F7E3-$13F80E (unused): code: routine $F7E3 (JSR $F7F0, $F7F8, $F800, $F808, RTS) and those four routines (LDY #0/$10/$20/$30, LDX #0/4/8/$C, JSR CopyPaletteBlock $F810, RTS), copying four palette blocks from ($04); nothing calls $F7E3, and the four only from it (no JSR/JMP operand, pointer or immediate pair for $F7E3 in banks 090-09F)
    .byte $20,$F0,$F7,$20,$F8,$F7,$20,$00,$F8,$20,$08,$F8,$60,$A0,$00,$A2
    .byte $00,$20,$10,$F8,$60,$A0,$10,$A2,$04,$20,$10,$F8,$60,$A0,$20,$A2
    .byte $08,$20,$10,$F8,$60,$A0,$30,$A2,$0C,$20,$10,$F8,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F810
    STA PaletteBytes+16,X       ; F812
    INY                         ; F815
    LDA ($04),Y                 ; F816
    STA PaletteBytes+17,X       ; F818
    INY                         ; F81B
    LDA ($04),Y                 ; F81C
    STA PaletteBytes+18,X       ; F81E
    INY                         ; F821
    LDA ($04),Y                 ; F822
    STA PaletteBytes+19,X       ; F824
    INY                         ; F827
    LDA ($04),Y                 ; F828
    STA PaletteBytes+48,X       ; F82A
    INY                         ; F82D
    LDA ($04),Y                 ; F82E
    STA PaletteBytes+49,X       ; F830
    INY                         ; F833
    LDA ($04),Y                 ; F834
    STA PaletteBytes+50,X       ; F836
    INY                         ; F839
    LDA ($04),Y                 ; F83A
    STA PaletteBytes+51,X       ; F83C
    INY                         ; F83F
    LDA ($04),Y                 ; F840
    STA PaletteBytes+80,X       ; F842
    INY                         ; F845
    LDA ($04),Y                 ; F846
    STA PaletteBytes+81,X       ; F848
    INY                         ; F84B
    LDA ($04),Y                 ; F84C
    STA PaletteBytes+82,X       ; F84E
    INY                         ; F851
    LDA ($04),Y                 ; F852
    STA PaletteBytes+83,X       ; F854
    INY                         ; F857
    LDA ($04),Y                 ; F858
    STA PaletteBytes+112,X      ; F85A
    INY                         ; F85D
    LDA ($04),Y                 ; F85E
    STA PaletteBytes+113,X      ; F860
    INY                         ; F863
    LDA ($04),Y                 ; F864
    STA PaletteBytes+114,X      ; F866
    INY                         ; F869
    LDA ($04),Y                 ; F86A
    STA PaletteBytes+115,X      ; F86C
    LDA PaletteBuffer,X         ; F86F
    STA PaletteBytes+16,X       ; F872
    RTS                         ; F875
ProMain:
    CLD                         ; F876
    SEI                         ; F877
    LDX #$FF                    ; F878
    TXS                         ; F87A
    LDA #$00                    ; F87B
    STA PPUCTRL                 ; F87D
    STA PPUMASK                 ; F880
    STA PPUSCROLL               ; F883
    STA PPUSCROLL               ; F886
    STA VT_TIMER_IRQOFF         ; F889
    LDX #$02                    ; F88C
LF88E:
    BIT PPUSTATUS               ; F88E
    BPL LF88E                   ; F891
LF893:
    BIT PPUSTATUS               ; F893
    BMI LF893                   ; F896
    DEX                         ; F898
    BNE LF88E                   ; F899
    LDA #$C0                    ; F89B
    STA JOY2                    ; F89D
    LDX #$00                    ; F8A0
    LDA #$3F                    ; F8A2
    STA PPUADDR                 ; F8A4
    LDA #$00                    ; F8A7
    STA PPUADDR                 ; F8A9
LF8AC:
    LDA #$3F                    ; F8AC
    STA PPUDATA                 ; F8AE
    DEX                         ; F8B1
    BNE LF8AC                   ; F8B2
    LDA #$20                    ; F8B4
    STA PPUADDR                 ; F8B6
    LDA #$00                    ; F8B9
    STA PPUADDR                 ; F8BB
    LDX #$00                    ; F8BE
    LDY #$00                    ; F8C0
LF8C2:
    LDA #$00                    ; F8C2
    STA PPUDATA                 ; F8C4
    INY                         ; F8C7
    BNE LF8C2                   ; F8C8
    INX                         ; F8CA
    CPX #$10                    ; F8CB
    BNE LF8C2                   ; F8CD
    LDA #$00                    ; F8CF
    LDX #$00                    ; F8D1
LF8D3:
    STA $00,X                   ; F8D3
    STA OAMBuffer,X             ; F8D5
    STA VramQueue,X             ; F8D8
    STA PaletteBuffer,X         ; F8DB
    STA MapWrapFlags,X          ; F8DE
    STA $0600,X                 ; F8E1
    STA $0700,X                 ; F8E4
    INX                         ; F8E7
    BNE LF8D3                   ; F8E8
    LDA MenuArg2018             ; F8EA
    STA Reg2018_Shadow          ; F8ED
    LDA MenuArgChrBase          ; F8EF
    STA LaunchChrBase           ; F8F2
    LDA MenuArgSubGame          ; F8F4
    STA LaunchSubGame           ; F8F7
    LDA #$00                    ; F8F9
    STA SND_CHN                 ; F8FB
    LDA #<NMIAPPFun             ; F8FE
    STA NMIFunPtr               ; F900
    LDA #>NMIAPPFun             ; F902
    STA NMIFunPtrHi             ; F904
    LDA #<LFAE9                 ; F906
    STA IRQFunPtr               ; F908
    LDA #>LFAE9                 ; F90A
    STA IRQFunPtrHi             ; F90C
    LDA #$00                    ; F90E
    STA IRQEnable               ; F910
    LDA #$FF                    ; F912
    STA PortC000Val             ; F914
    LDA #$80                    ; F916
    STA PPUCTRL                 ; F918
    LDA #$1E                    ; F91B
    STA PPUMASK                 ; F91D
    CLI                         ; F920
PM_L0:
    LDA NMIFlag                 ; F921
    ORA #$80                    ; F923
    STA NMIFlag                 ; F925
    JSR ClrACTFun               ; F927
    JSR BiosKeyFun              ; F92A
    JSR AllEVTCVTFun            ; F92D
    JSR AllEVTPosiFun           ; F930
    LDA CameraY+1               ; F933
    AND #$1F                    ; F935
    STA CameraY+1               ; F937
    LDY #$00                    ; F939
LF93B:
    LDA ObjYHi,Y                ; F93B
    AND #$1F                    ; F93E
    STA ObjYHi,Y                ; F940
    INY                         ; F943
    CPY #$10                    ; F944
    BNE LF93B                   ; F946
    JSR SpawnMapObjects         ; F948
    JSR RunStateMachine         ; F94B
    JSR CheckPlayerHits         ; F94E
    JSR PlayerRunFun            ; F951
    JSR UpdateMapScroll         ; F954
    LDA CameraY+1               ; F957
    AND #$1F                    ; F959
    STA CameraY+1               ; F95B
    LDY #$00                    ; F95D
LF95F:
    LDA ObjYHi,Y                ; F95F
    AND #$1F                    ; F962
    STA ObjYHi,Y                ; F964
    INY                         ; F967
    CPY #$10                    ; F968
    BNE LF95F                   ; F96A
    JSR AllEVTRunFunFrom1       ; F96C
    JSR AllEVTActFunBanked      ; F96F
    JSR ClearHitFlags           ; F972
    LDY #$00                    ; F975
LF977:
    LDA ObjYHi,Y                ; F977
    AND #$1F                    ; F97A
    STA ObjYHi,Y                ; F97C
    INY                         ; F97F
    CPY #$10                    ; F980
    BNE LF977                   ; F982
    JSR DrawObjects             ; F984
    LDA NMIFlag                 ; F987
    AND #$7F                    ; F989
    STA NMIFlag                 ; F98B
    JSR WaitNMI                 ; F98D
    JMP PM_L0                   ; F990
AllEVTCVTFun:
    LDX #$00                    ; F993
LF995:
    LDA EVTConvert,X            ; F995
    AND #$80                    ; F998
    BEQ LF9A7                   ; F99A
    LDA EVTPROBank,X            ; F99C
    STA AddrA000Bank            ; F99F
    JSR MapRomA000              ; F9A1
    JSR EVTCVTFun               ; F9A4
LF9A7:
    INX                         ; F9A7
    CPX #$10                    ; F9A8
    BNE LF995                   ; F9AA
    RTS                         ; F9AC
AllEVTPosiFun:
    LDX #$00                    ; F9AD
LF9AF:
    LDA EVTConvert,X            ; F9AF
    AND #$40                    ; F9B2
    BEQ LF9B9                   ; F9B4
    JSR EVTPosiFun              ; F9B6
LF9B9:
    INX                         ; F9B9
    CPX #$10                    ; F9BA
    BNE LF9AF                   ; F9BC
    RTS                         ; F9BE
PlayerRunFun:
    LDX #$00                    ; F9BF
LF9C1:
    LDA EVTConvert,X            ; F9C1
    AND #$40                    ; F9C4
    BEQ LF9D3                   ; F9C6
    LDA EVTPROBank,X            ; F9C8
    STA AddrA000Bank            ; F9CB
    JSR MapRomA000              ; F9CD
    JSR EVTRunFun               ; F9D0
LF9D3:
    INX                         ; F9D3
    CPX #$01                    ; F9D4
    BNE LF9C1                   ; F9D6
    RTS                         ; F9D8
AllEVTRunFunFrom1:
    LDX #$01                    ; F9D9
LF9DB:
    LDA EVTConvert,X            ; F9DB
    AND #$40                    ; F9DE
    BEQ LF9ED                   ; F9E0
    LDA EVTPROBank,X            ; F9E2
    STA AddrA000Bank            ; F9E5
    JSR MapRomA000              ; F9E7
    JSR EVTRunFun               ; F9EA
LF9ED:
    INX                         ; F9ED
    CPX #$10                    ; F9EE
    BNE LF9DB                   ; F9F0
    RTS                         ; F9F2
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9F3
    AND #$F7                    ; F9F5
    STA NMIFlag                 ; F9F7
    LDX #$00                    ; F9F9
LF9FB:
    LDA EVTConvert,X            ; F9FB
    AND #$40                    ; F9FE
    BEQ LFA0D                   ; FA00
    LDA EVTPROBank,X            ; FA02
    STA AddrA000Bank            ; FA05
    JSR MapRomA000              ; FA07
    JSR EVTActFun               ; FA0A
LFA0D:
    INX                         ; FA0D
    CPX #$10                    ; FA0E
    BNE LF9FB                   ; FA10
    RTS                         ; FA12
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; FA13
LFA15:
    LDA EVTConvert,X            ; FA15
    AND #$40                    ; FA18
    BEQ LFA2F                   ; FA1A
    LDA EVTSpeed,X              ; FA1C
    AND #$80                    ; FA1F
    BNE LFA2F                   ; FA21
    LDA EVTYPosiL,X             ; FA23
    STA EVTDispY,X              ; FA26
    LDA EVTXPosiL,X             ; FA29
    STA EVTDispX,X              ; FA2C
LFA2F:
    INX                         ; FA2F
    CPX #$10                    ; FA30
    BNE LFA15                   ; FA32
    RTS                         ; FA34
NMI:
    PHP                         ; FA35
    PHA                         ; FA36
    TXA                         ; FA37
    PHA                         ; FA38
    TYA                         ; FA39
    PHA                         ; FA3A
    JSR JmpNMIFunPtr            ; FA3B
    LDA Addr8000Bank            ; FA3E
    PHA                         ; FA40
    LDA #$0A                    ; FA41
    STA Addr8000Bank            ; FA43
    JSR MapRom8000              ; FA45
    JSR UpdateSound             ; FA48
    PLA                         ; FA4B
    STA Addr8000Bank            ; FA4C
    JSR MapRom8000              ; FA4E
    PLA                         ; FA51
    TAY                         ; FA52
    PLA                         ; FA53
    TAX                         ; FA54
    PLA                         ; FA55
    PLP                         ; FA56
    RTI                         ; FA57
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA58
; data region $13FA5B-$13FA5B (unused): RTS byte after JMP (NMIFunPtr) at $FA58 that ends JmpNMIFunPtr; no branch, jump or call reaches $FA5B
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA5C
    LDA #$00                    ; FA5F
    STA NmiClearedBytes         ; FA61
    STA NmiClearedBytes+1       ; FA63
    STA NmiClearedBytes+2       ; FA65
    JSR RestartIrqTimer         ; FA67
    LDA PPUCTRL_Shadow          ; FA6A
    AND #$7F                    ; FA6C
    STA PPUCTRL                 ; FA6E
    LDA PPUMASK_Shadow          ; FA71
    AND #$E7                    ; FA73
    STA PPUMASK                 ; FA75
    LDA NMIFlag                 ; FA78
    AND #$80                    ; FA7A
    BNE LFAAF                   ; FA7C
    LDA FrameCounter            ; FA7E
    CLC                         ; FA80
    ADC #$01                    ; FA81
    STA FrameCounter            ; FA83
    LDA FrameCounterMid         ; FA85
    ADC #$00                    ; FA87
    STA FrameCounterMid         ; FA89
    LDA FrameCounterHi          ; FA8B
    ADC #$00                    ; FA8D
    STA FrameCounterHi          ; FA8F
    JSR WriteChrBanks           ; FA91
    JSR NmiVramBurst            ; FA94
    JSR NmiVramBurstColumn      ; FA97
    JSR FlushVramQueue          ; FA9A
    JSR UploadPalette           ; FA9D
    LDA #$00                    ; FAA0
    STA VT_DMACTRL              ; FAA2
    LDA #$00                    ; FAA5
    STA OAMADDR                 ; FAA7
    LDA #$02                    ; FAAA
    STA OAMDMA                  ; FAAC
LFAAF:
    LDA ScrollX                 ; FAAF
    STA PPUSCROLL               ; FAB1
    LDA ScrollY                 ; FAB4
    STA PPUSCROLL               ; FAB6
    LDA Reg4106_Shadow          ; FAB9
    STA VT_4106                 ; FABB
    LDA Reg2010_Shadow          ; FABE
    STA VT_GFXCTRL1             ; FAC0
    LDA Reg2018_Shadow          ; FAC3
    STA VT_CHR_VA18             ; FAC5
    LDA PPUCTRL_Shadow          ; FAC8
    ORA #$80                    ; FACA
    STA PPUCTRL                 ; FACC
    LDA PPUMASK_Shadow          ; FACF
    STA PPUMASK                 ; FAD1
    RTS                         ; FAD4
IRQ:
    PHP                         ; FAD5
    PHA                         ; FAD6
    TXA                         ; FAD7
    PHA                         ; FAD8
    TYA                         ; FAD9
    PHA                         ; FADA
    JSR JmpIRQFunPtr            ; FADB
    PLA                         ; FADE
    TAY                         ; FADF
    PLA                         ; FAE0
    TAX                         ; FAE1
    PLA                         ; FAE2
    PLP                         ; FAE3
    RTI                         ; FAE4
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FAE5
; data region $13FAE8-$13FAE8 (unused): RTS byte after JMP (IRQFunPtr) at $FAE5 that ends JmpIRQFunPtr; no branch, jump or call reaches $FAE8
    .byte $60
LFAE9:
    LDY #$09                    ; FAE9
LFAEB:
    DEY                         ; FAEB
    BNE LFAEB                   ; FAEC
    LDA #$00                    ; FAEE
    STA VT_TIMER_IRQOFF         ; FAF0
    LDA IrqPpuAddrHi            ; FAF3
    STA PPUADDR                 ; FAF5
    LDA IrqPpuAddrLo            ; FAF8
    STA PPUADDR                 ; FAFA
    LDA IrqScrollX              ; FAFD
    STA PPUSCROLL               ; FAFF
    LDA IrqScrollY              ; FB02
    STA PPUSCROLL               ; FB04
    LDA IrqPPUCTRL              ; FB07
    STA PPUCTRL                 ; FB09
    LDA IrqPPUMASK              ; FB0C
    STA PPUMASK                 ; FB0E
    RTS                         ; FB11
LFB12:
    .byte $00
LFB13:
    .byte $00
LFB14:
    .byte $00
LFB15:
    .byte $00
LFB16:
    .byte $00
LFB17:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FB18
    CLD                         ; FB1A
    SEI                         ; FB1B
    LDX #$FF                    ; FB1C
    TXS                         ; FB1E
    LDA #$00                    ; FB1F
    STA PPUCTRL                 ; FB21
    STA PPUMASK                 ; FB24
    STA PPUSCROLL               ; FB27
    STA PPUSCROLL               ; FB2A
    STA VT_TIMER_IRQOFF         ; FB2D
    LDA #$00                    ; FB30
    STA SND_CHN                 ; FB32
    LDA #$C0                    ; FB35
    STA JOY2                    ; FB37
LFB3A:
    LDA PPUSTATUS               ; FB3A
    BMI LFB3A                   ; FB3D
LFB3F:
    LDA PPUSTATUS               ; FB3F
    BPL LFB3F                   ; FB42
    LDA #$3F                    ; FB44
    STA PPUADDR                 ; FB46
    LDA #$00                    ; FB49
    STA PPUADDR                 ; FB4B
    LDX #$00                    ; FB4E
LFB50:
    LDA #$0E                    ; FB50
    STA PPUDATA                 ; FB52
    INX                         ; FB55
    BNE LFB50                   ; FB56
    TYA                         ; FB58
    PHA                         ; FB59
    LDA LFB12,Y                 ; FB5A
    PHA                         ; FB5D
    LDA LFB13,Y                 ; FB5E
    PHA                         ; FB61
    LDA LFB14,Y                 ; FB62
    PHA                         ; FB65
    LDA LFB15,Y                 ; FB66
    PHA                         ; FB69
    LDA LFB16,Y                 ; FB6A
    PHA                         ; FB6D
    LDA LFB17,Y                 ; FB6E
    PHA                         ; FB71
    LDX #$00                    ; FB72
LFB74:
    LDA LFB86,X                 ; FB74
    STA MapRowStrip,X           ; FB77
    INX                         ; FB7A
    TXA                         ; FB7B
    CLC                         ; FB7C
    ADC #$86                    ; FB7D
    CMP #$B2                    ; FB7F
    BNE LFB74                   ; FB81
    JMP MapRowStrip             ; FB83
LFB86:
    .incbin "baserom.bin", $13FB86, $0474   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
