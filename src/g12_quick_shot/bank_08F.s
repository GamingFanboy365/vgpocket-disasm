; Quick Shot -- bank $08F, file $11E000-$11FFFF, CPU $E000-$FFFF
; code 4076 bytes, CPU data 84, graphics 0, untouched 5227
.segment "BANK_08F"

; data region $11E000-$11E000 (unused): bank 08F $E000: bank number byte $1E (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .byte $1E
; data region $11E001-$11E027 (unused): bank 08F $E001-$E027: five kernel routines for a software stack at $0600 with pointer $0D (init; push/pull with X; push/pull with Y), each ending RTS; nothing calls them (no JSR/JMP operand or pointer for them in banks 080-08F); the same bytes start the fixed bank of most games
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
; data region $11E17A-$11E189 (unused): bank 08F $E17A-$E189: the kernel's SetStateMinor ($E17A), NextStateMinor ($E17D) and IncStateMinor ($E187); nothing in Quick Shot calls them (no JSR/JMP operand or pointer in banks 080-08F)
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
; NMI: when $87 bit 5 is set (never: dead code), clears it and copies 30 bytes from the stack page to PPU address $8A/$8B with the +32 increment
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
; data region $11E2FB-$11E369 (code): code that decoded code at $E2FA (bank 08F) branches, falls or calls into; not decoded by disasm.py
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
    STA a:HitHalfWidth,Y        ; E473
    INY                         ; E476
    CPY #$05                    ; E477
    BNE LE452                   ; E479
    RTS                         ; E47B
LE47C:
; data region $11E47C-$11E485 (unused): decimal place-value table 10000, 1000, 100, 10, 1 (low bytes at $E47C, high bytes at $E481), read only by LDA $E47C,Y / LDA $E481,Y in the never-run library routine $E43C/$E452, which nothing calls
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $11E486-$11E658 (unused): four library routines that nothing calls ($E486, $E49D, $E504, $E5C5; the same code as Leap's at the same addresses apart from RAM operands), each decoding cleanly to RTS; no JSR/JMP operand, pointer or immediate pair for them in banks 080-08F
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
    .byte $BD,$52,$0B,$30,$12,$AD,$29,$05,$38,$FD,$52,$0B,$8D,$29,$05,$B0
    .byte $06,$A5,$18,$49,$01,$85,$18,$BD,$52,$0B,$10,$14,$BD,$52,$0B,$49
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
; data region $11E659-$11E678 (unused): pointer table of 16 words ($E679 + 32 * n) read only by the uncalled routine $E5C5 (LDA $E659,Y)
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
; data region $11E679-$11E822 (unused): 16 patterns of 32 bytes ($00/$01), pointed at by the table at $E659 and read through ($02),Y only by the uncalled routine $E5C5; bytes $E679-$E822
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
; data region $11E823-$11E823 (unused): bank 08F $E823: byte $1AA ($01) of the 16 x 32-byte pattern table at $E679 that the lines before and after identify, read only by the uncalled routine $E5C5. Its only read flag is the wrong-page dummy read of the taken BEQ $E923 at $E8F4
    .byte $01
; data region $11E824-$11E878 (unused): the rest of the 16 x 32-byte pattern table read only by the uncalled routine $E5C5 (see $E679; ends at $E878)
    .byte $01,$00,$00,$01,$01,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$00,$01,$01,$01
LE839:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01
LE859:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $01,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01
; data region $11E879-$11E8E6 (unused): four routines that nothing calls ($E879, $E89D, $E8B4, $E8CB; the same code as Leap's at the same addresses apart from RAM operands); no JSR/JMP operand, pointer or immediate pair for them in banks 080-08F
    .byte $BD,$88,$08,$0A,$BD,$77,$08,$5D,$88,$08,$69,$00,$85,$01,$BD,$44
    .byte $08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$5D,$88,$08,$18,$69,$80
    .byte $9D,$AA,$08,$60,$BD,$99,$08,$38,$E9,$70,$4A,$18,$6D,$2E,$05,$A8
    .byte $BD,$AA,$08,$38,$F9,$00,$79,$9D,$AA,$08,$60,$A9,$48,$85,$01,$BD
    .byte $44,$08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$18,$69,$68,$9D,$99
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
    JSR SpawnPauseMessage       ; E8F6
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
    LDA ObjConvert,X            ; E93E
    AND #$80                    ; E941
    BEQ LE93D                   ; E943
    LDA EVTType,X               ; E945
    ASL A                       ; E948
    TAY                         ; E949
    LDA B081_A001,Y             ; E94A
    STA $02                     ; E94D
    LDA B081_A001+1,Y           ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    LDA B081_A0FF+2,Y           ; E956
    STA $02                     ; E959
    LDA B081_A102,Y             ; E95B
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
    LDA ObjAction,X             ; E98E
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
    LDA ObjConvert,X            ; E9BF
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
    LDA ObjConvert,X            ; E9DD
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
    STA ObjConvert,X            ; E9FF
    LDA #$FF                    ; EA02
    STA ObjFrame,X              ; EA04
    RTS                         ; EA07
EVTRunFun:
; jumps to the handler of object X ($0A42/$0A53)
    LDA ObjHandlerLo,X          ; EA08
    STA $04                     ; EA0B
    LDA ObjHandlerHi,X          ; EA0D
    STA $05                     ; EA10
    JMP ($0004)                 ; EA12
; data region $11EA15-$11EA15 (unused): RTS byte after JMP ($0004) at $EA12 (the end of RunObjectHandler) that ends the routine before it; no branch, jump or call reaches $EA15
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
    STA ObjMoveMask,X           ; EA31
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
    STA ObjConvert,X            ; EA4F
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
    LDA ObjConvert,X            ; EA8F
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
    LDA ObjConvert,X            ; EAB7
    AND #$20                    ; EABA
    BNE LEACD                   ; EABC
    LDA ObjMoveMask,X           ; EABE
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
    LDA ObjYLo,X                ; EB27
    CLC                         ; EB2A
    ADC ObjStepYLo,X            ; EB2B
    STA ObjYLo,X                ; EB2E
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
    LDA ObjYLo,X                ; EB77
    CLC                         ; EB7A
    ADC ObjStepYLo,X            ; EB7B
    STA ObjYLo,X                ; EB7E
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
    LDA ObjXLo,X                ; EBE4
    CLC                         ; EBE7
    ADC ObjStepXLo,X            ; EBE8
    STA ObjXLo,X                ; EBEB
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
    LDA ObjXLo,X                ; EC34
    CLC                         ; EC37
    ADC ObjStepXLo,X            ; EC38
    STA ObjXLo,X                ; EC3B
    LDA ObjXHi,X                ; EC3E
    ADC ObjStepXHi,X            ; EC41
    STA ObjXHi,X                ; EC44
    RTS                         ; EC47
; data region $11EC48-$11ECA2 (unused): code: the object speed helpers ClearObjectAccelY $EC48, ClearObjectAccelX $EC54, the clear-both $EC60 (JSR $EC48 twice), StopObjectY $EC67, StopObjectX $EC73, $EC7F (JSR $EC67 twice), $EC86, $EC91, $EC9C; called only from each other and from the uncalled collision library at $EE14-$F497 ($F29C, $F2B2, $F356, $F36D, $F43E); no other JSR/JMP operand, pointer or immediate pair for them in banks 080-08F
    .byte $A9,$00,$9D,$74,$0B,$9D,$85,$0B,$9D,$96,$0B,$60,$A9,$00,$9D,$A7
    .byte $0B,$9D,$B8,$0B,$9D,$C9,$0B,$60,$20,$48,$EC,$20,$48,$EC,$60,$A9
    .byte $00,$9D,$21,$09,$9D,$32,$09,$9D,$43,$09,$60,$A9,$00,$9D,$54,$09
    .byte $9D,$65,$09,$9D,$76,$09,$60,$20,$67,$EC,$20,$67,$EC,$60,$BD,$44
    .byte $08,$38,$FD,$1F,$0B,$9D,$44,$08,$60,$BD,$77,$08,$38,$FD,$52,$0B
    .byte $9D,$77,$08,$60,$20,$86,$EC,$20,$91,$EC,$60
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
; ClearObject for the 17 slots, ClrACTFun, all sprites' tile = $FF
    LDX #$00                    ; ECD4
LECD6:
    JSR ClearObject             ; ECD6
    INX                         ; ECD9
    CPX #$11                    ; ECDA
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
; data region $11ECF0-$11ECF0 (unused): bank 08F $ECF0: the opcode of STA $04 that begins the routine at $ECF0, which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 080-08F gives $ECF0. Its only read flag is the dummy read after the RTS at $ECEF
    .byte $85
; data region $11ECF1-$11ED0C (unused): code: routine $ECF0 (from its second byte): A * 4 into $04/$05, Y = 0, JSR SetObjectSpeed $ECA3, RTS; nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 080-08F)
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$A3,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED0D
    STA $06                     ; ED0F
    LDA #$01                    ; ED11
    STA $07                     ; ED13
    JSR SpawnObject             ; ED15
    RTS                         ; ED18
SpawnObjectSlots1to2:
    LDA #$01                    ; ED19
    STA $06                     ; ED1B
    LDA #$03                    ; ED1D
    STA $07                     ; ED1F
    JSR SpawnObject             ; ED21
    RTS                         ; ED24
SpawnObjectSlots3to4:
    LDA #$03                    ; ED25
    STA $06                     ; ED27
    LDA #$05                    ; ED29
    STA $07                     ; ED2B
    JSR SpawnObject             ; ED2D
    RTS                         ; ED30
SpawnObjectSlots5to7:
    LDA #$05                    ; ED31
    STA $06                     ; ED33
    LDA #$08                    ; ED35
    STA $07                     ; ED37
    JSR SpawnObject             ; ED39
    RTS                         ; ED3C
SpawnObjectSlots8to15:
    LDA #$08                    ; ED3D
    STA $06                     ; ED3F
    LDA #$10                    ; ED41
    STA $07                     ; ED43
    JSR SpawnObject             ; ED45
    RTS                         ; ED48
SpawnObjectSlot16:
    LDA #$10                    ; ED49
    STA $06                     ; ED4B
    LDA #$11                    ; ED4D
    STA $07                     ; ED4F
    JSR SpawnObject             ; ED51
    RTS                         ; ED54
SpawnObject:
    STX CurObjSlot              ; ED55
    LDX $06                     ; ED57
LED59:
    LDA EVTType,X               ; ED59
    CMP #$FF                    ; ED5C
    BNE LED67                   ; ED5E
    JSR InitObject              ; ED60
    LDX CurObjSlot              ; ED63
    SEC                         ; ED65
    RTS                         ; ED66
LED67:
    INX                         ; ED67
    CPX $07                     ; ED68
    BNE LED59                   ; ED6A
    LDX CurObjSlot              ; ED6C
    CLC                         ; ED6E
    RTS                         ; ED6F
InitObject:
    LDY #$00                    ; ED70
    LDA ($04),Y                 ; ED72
    STA EVTType,X               ; ED74
    INY                         ; ED77
    LDA ($04),Y                 ; ED78
    STA ObjAction,X             ; ED7A
    INY                         ; ED7D
    LDA ($04),Y                 ; ED7E
    STA ObjAnimSet,X            ; ED80
    INY                         ; ED83
    LDA ($04),Y                 ; ED84
    STA ObjAngle,X              ; ED86
    INY                         ; ED89
    LDA ($04),Y                 ; ED8A
    STA ObjYLo,X                ; ED8C
    INY                         ; ED8F
    LDA ($04),Y                 ; ED90
    STA ObjYHi,X                ; ED92
    INY                         ; ED95
    LDA ($04),Y                 ; ED96
    STA ObjXLo,X                ; ED98
    INY                         ; ED9B
    LDA ($04),Y                 ; ED9C
    STA ObjXHi,X                ; ED9E
    INY                         ; EDA1
    LDA ($04),Y                 ; EDA2
    STA ObjHitClass,X           ; EDA4
    INY                         ; EDA7
    LDA ($04),Y                 ; EDA8
    STA ObjFlags,X              ; EDAA
    INY                         ; EDAD
    LDA ($04),Y                 ; EDAE
    STA ObjHealth,X             ; EDB0
    INY                         ; EDB3
    LDA ($04),Y                 ; EDB4
    STA ObjDamage,X             ; EDB6
    INY                         ; EDB9
    LDA ($04),Y                 ; EDBA
    STA ObjProBank,X            ; EDBC
    INY                         ; EDBF
    LDA ($04),Y                 ; EDC0
    STA ObjFrameBank,X          ; EDC2
    INY                         ; EDC5
    LDA ($04),Y                 ; EDC6
    AND #$F0                    ; EDC8
    ASL A                       ; EDCA
    STA ObjSpriteAttr,X         ; EDCB
    LDA ($04),Y                 ; EDCE
    AND #$08                    ; EDD0
    ORA ObjSpriteAttr,X         ; EDD2
    ORA #$01                    ; EDD5
    STA ObjSpriteAttr,X         ; EDD7
    INY                         ; EDDA
    LDA ($04),Y                 ; EDDB
    STA ObjInitByte15,X         ; EDDD
    LDA CurObjSlot              ; EDE0
    STA ObjParent,X             ; EDE2
    LDA #$80                    ; EDE5
    STA ObjConvert,X            ; EDE7
    RTS                         ; EDEA
CheckAnimationEnding:
; Z set when object X is on the last step of its animation ($08FF + 1 = $0910) and on the last tick ($08DD + 1 = $08EE)
    LDA ObjAnimFrame,X          ; EDEB
    CLC                         ; EDEE
    ADC #$01                    ; EDEF
    CMP ObjAnimFrames,X         ; EDF1
    BNE LEDFF                   ; EDF4
    LDA ObjAnimTick,X           ; EDF6
    CLC                         ; EDF9
    ADC #$01                    ; EDFA
    CMP ObjAnimTicks,X          ; EDFC
LEDFF:
    RTS                         ; EDFF
; data region $11EE00-$11EE00 (unused): bank 08F $EE00: the opcode of LDA $0921,X that begins the routine at $EE00, which the next line identifies and which nothing calls. The bytes $00 $EE occur elsewhere only as values, not pointers: in the period table at $DD3D in bank 08E (... $00 $FD $00 $EE $00 $E1 ...), across the padding and the NMI vector at $FFF9, and in graphics banks. Its only read flag is the dummy read after the RTS at $EDFF
    .byte $BD
; data region $11EE01-$11EE12 (unused): code: routine $EE00 (from its second byte): ORs the object bytes $0921-$0976,X together, RTS; nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 080-08F)
    .byte $21,$09,$1D,$32,$09,$1D,$43,$09,$1D,$54,$09,$1D,$65,$09,$1D,$76
    .byte $09,$60
EmptyRoutineEE13:
; RTS only; called with ($04) = an object record before each spawn (as EmptyRoutineEE17 in Leap)
    RTS                         ; EE13
; data region $11EE14-$11EE90 (unused): code: the hitbox / tile-collision library $EE14-$F497 (GetHitbox*Point, GetCollisionAtPoint, GetMapCollisionAt, CheckObjectOnFloor, SnapObjectToTile, CheckObjectHitsWall and helpers; Leap runs the same code at $EE18-$F4A3); nothing in Quick Shot calls into $EE14-$F497 (no JSR/JMP operand, pointer or immediate pair in banks 080-08F; the matches at $104068/$106DF9/$10906C are inside data); bytes $EE14-$EE90
    .byte $BD,$44,$08,$85,$12,$BD,$55,$08,$85,$13,$BD,$77,$08,$85,$14,$BD
    .byte $88,$08,$85,$15,$60,$85,$0F,$29,$80,$F0,$02,$A9,$FF,$85,$0E,$BD
    .byte $CC,$08,$29,$80,$C9,$80,$BD,$A8,$0A,$90,$03,$BD,$86,$0A,$18,$7D
    .byte $44,$08,$85,$12,$BD,$55,$08,$69,$00,$85,$13,$A5,$12,$18,$65,$0F
    .byte $85,$12,$A5,$13,$65,$0E,$85,$13,$BD,$77,$08,$85,$14,$BD,$88,$08
    .byte $85,$15,$60,$BD,$CC,$08,$29,$80,$C9,$80,$BD,$86,$0A,$90,$03,$BD
    .byte $A8,$0A,$85,$0F,$BD,$44,$08,$38,$E5,$0F,$85,$12,$BD,$55,$08,$E9
    .byte $00,$85,$13,$BD,$77,$08,$85,$14,$BD,$88,$08,$85,$15
    RTS                         ; EE91
; data region $11EE92-$11EEB7 (unused): code: part of the uncalled collision library (see $11EE14); bytes $EE92-$EEB7
    .byte $BD,$44,$08,$85,$12,$BD,$55,$08,$85,$13,$BD,$CC,$08,$29,$40,$C9
    .byte $40,$BD,$B9,$0A,$90,$03,$BD,$97,$0A,$18,$7D,$77,$08,$85,$14,$BD
    .byte $88,$08,$69,$00,$85,$15
    RTS                         ; EEB8
; data region $11EEB9-$11F0A5 (unused): code: part of the uncalled collision library (see $11EE14); bytes $EEB9-$F0A5
    .byte $BD,$44,$08,$85,$12,$BD,$55,$08,$85,$13,$BD,$CC,$08,$29,$40,$C9
    .byte $40,$BD,$97,$0A,$90,$03,$BD,$B9,$0A,$85,$0F,$BD,$77,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$88,$08,$E9,$00,$85,$15,$60,$BD,$CC,$08,$29,$80
    .byte $C9,$80,$BD,$A8,$0A,$90,$03,$BD,$86,$0A,$18,$7D,$44,$08,$85,$12
    .byte $BD,$55,$08,$69,$00,$85,$13,$BD,$CC,$08,$29,$40,$C9,$40,$BD,$B9
    .byte $0A,$90,$03,$BD,$97,$0A,$18,$7D,$77,$08,$85,$14,$BD,$88,$08,$69
    .byte $00,$85,$15,$60,$BD,$CC,$08,$29,$80,$C9,$80,$BD,$A8,$0A,$90,$03
    .byte $BD,$86,$0A,$18,$7D,$44,$08,$85,$12,$BD,$55,$08,$69,$00,$85,$13
    .byte $BD,$CC,$08,$29,$40,$C9,$40,$BD,$97,$0A,$90,$03,$BD,$B9,$0A,$85
    .byte $0F,$BD,$77,$08,$38,$E5,$0F,$85,$14,$BD,$88,$08,$E9,$00,$85,$15
    .byte $60,$BD,$CC,$08,$29,$80,$C9,$80,$BD,$86,$0A,$90,$03,$BD,$A8,$0A
    .byte $85,$0F,$BD,$44,$08,$38,$E5,$0F,$85,$12,$BD,$55,$08,$E9,$00,$85
    .byte $13,$BD,$CC,$08,$29,$40,$C9,$40,$BD,$B9,$0A,$90,$03,$BD,$97,$0A
    .byte $18,$7D,$77,$08,$85,$14,$BD,$88,$08,$69,$00,$85,$15,$60,$BD,$CC
    .byte $08,$29,$80,$C9,$80,$BD,$86,$0A,$90,$03,$BD,$A8,$0A,$85,$0F,$BD
    .byte $44,$08,$38,$E5,$0F,$85,$12,$BD,$55,$08,$E9,$00,$85,$13,$BD,$CC
    .byte $08,$29,$40,$C9,$40,$BD,$97,$0A,$90,$03,$BD,$B9,$0A,$85,$0F,$BD
    .byte $77,$08,$38,$E5,$0F,$85,$14,$BD,$88,$08,$E9,$00,$85,$15,$60,$A9
    .byte $00,$85,$0E,$20,$E5,$EF,$B0,$03,$20,$E3,$F0,$60,$BD,$1E,$0C,$C9
    .byte $FF,$D0,$02,$18,$60,$A8,$B9,$ED,$09,$29,$30,$D0,$02,$18,$60,$B9
    .byte $CC,$08,$29,$80,$C9,$80,$B9,$FC,$0B,$90,$03,$B9,$DA,$0B,$18,$79
    .byte $44,$08,$18,$E5,$13,$B0,$02,$18,$60,$B9,$CC,$08,$29,$80,$C9,$80
    .byte $B9,$DA,$0B,$90,$03,$B9,$FC,$0B,$49,$FF,$18,$69,$01,$18,$79,$44
    .byte $08,$38,$E5,$13,$90,$02,$18,$60,$49,$FF,$18,$69,$01,$4A,$4A,$4A
    .byte $85,$07,$B9,$CC,$08,$29,$40,$C9,$40,$B9,$0D,$0C,$90,$03,$B9,$EB
    .byte $0B,$18,$79,$77,$08,$18,$E5,$12,$B0,$02,$18,$60,$B9,$CC,$08,$29
    .byte $40,$C9,$40,$B9,$EB,$0B,$90,$03,$B9,$FC,$0B,$49,$FF,$18,$69,$01
    .byte $18,$79,$77,$08,$38,$E5,$12,$90,$02,$18,$60,$49,$FF,$18,$69,$01
    .byte $4A,$4A,$4A,$85,$06,$B9,$DA,$0B,$18,$79,$FC,$0B,$4A,$4A,$4A,$85
    .byte $0F,$B9,$CC,$08,$29,$80,$F0,$07,$A5,$0F,$18,$E5,$07,$85,$07,$B9
    .byte $EB,$0B,$18,$79,$0D,$0C,$4A,$4A,$4A,$85,$0E,$B9,$CC,$08,$29,$40
    .byte $F0,$07,$A5,$0E,$18,$E5,$06,$85,$06,$A5,$07,$F0,$0B,$A5,$06,$18
    .byte $65,$0E,$85,$06,$C6,$07,$D0,$F1,$B9
; data region $11F0C2-$11F0DA (unused): code: part of the uncalled collision library (see $11EE14); bytes $F0C2-$F0DA
    .byte $CA,$0A,$85,$30,$20,$8A,$E1,$B9,$64,$0A,$85,$04,$B9,$75,$0A,$85
    .byte $05,$A4,$06,$B1,$04,$85,$0E,$BD,$CA,$0A,$85,$30,$20,$8A,$E1,$38
    .byte $60
    LDA MapBank                 ; F0E3
    STA Addr8000Bank            ; F0E5
    JSR MapRom8000              ; F0E7
    LDA HitCenterY+1            ; F0EA
    STA $00                     ; F0EC
    LDA MapWidth                ; F0EE
    STA $01                     ; F0F0
    JSR Multiply8x8             ; F0F2
    LDA $02                     ; F0F5
    CLC                         ; F0F7
    ADC HitCenterX+1            ; F0F8
    ASL A                       ; F0FA
    TAY                         ; F0FB
    LDA (MapHeaderWord78),Y     ; F0FC
    STA $04                     ; F0FE
    INY                         ; F100
    LDA (MapHeaderWord78),Y     ; F101
    STA $05                     ; F103
    LDA HitCenterY              ; F105
    AND #$F0                    ; F107
    STA $0F                     ; F109
    LDA HitCenterX              ; F10B
    LSR A                       ; F10D
    LSR A                       ; F10E
    LSR A                       ; F10F
    LSR A                       ; F110
    CLC                         ; F111
    ADC $0F                     ; F112
    TAY                         ; F114
    LDA ($04),Y                 ; F115
    STA $04                     ; F117
    LDA #$00                    ; F119
    STA $05                     ; F11B
    ASL $04                     ; F11D
    ROL $05                     ; F11F
    ASL $04                     ; F121
    ROL $05                     ; F123
    LDA $04                     ; F125
    CLC                         ; F127
    ADC MapHeaderWord7C         ; F128
    STA $04                     ; F12A
    LDA $05                     ; F12C
    ADC MapHeaderWord7C+1       ; F12E
    STA $05                     ; F130
    LDA HitCenterY              ; F132
    AND #$08                    ; F134
    LSR A                       ; F136
    LSR A                       ; F137
    STA $0F                     ; F138
    LDA HitCenterX              ; F13A
    AND #$08                    ; F13C
    LSR A                       ; F13E
    LSR A                       ; F13F
    LSR A                       ; F140
    CLC                         ; F141
    ADC $0F                     ; F142
    TAY                         ; F144
    LDA ($04),Y                 ; F145
    STA $0E                     ; F147
    RTS                         ; F149
; data region $11F14A-$11F496 (unused): code: part of the uncalled collision library (see $11EE14); bytes $F14A-$F496
    .byte $A9,$00,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$63
    .byte $F1,$42,$F2,$4C,$F2,$4E,$F2,$69,$F2,$A9,$F8,$20,$29,$EE,$20,$D8
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$44,$08,$18,$69,$F8,$9D
    .byte $44,$08,$BD,$55,$08,$69,$FF,$9D,$55,$08,$20,$4E,$F2,$60,$A9,$F8
    .byte $20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$44
    .byte $08,$18,$69,$F8,$9D,$44,$08,$BD,$55,$08,$69,$FF,$9D,$55,$08,$20
    .byte $69,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$44,$08,$18,$69,$08,$9D,$44,$08,$BD,$55,$08,$69
    .byte $00,$9D,$55,$08,$20,$42,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$44,$08,$18,$69,$08,$9D,$44
    .byte $08,$BD,$55,$08,$69,$00,$9D,$55,$08,$20,$4E,$F2,$60,$A9,$08,$20
    .byte $29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$44,$08
    .byte $18,$69,$08,$9D,$44,$08,$BD,$55,$08,$69,$00,$9D,$55,$08,$20,$69
    .byte $F2,$60,$20,$E4,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04
    .byte $20,$42,$F2,$60,$20,$1D,$EF,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$04,$20,$42,$F2,$60,$18,$60,$BD,$44,$08,$29,$F8,$9D,$44,$08
    .byte $38,$60,$18,$60,$BD,$77,$08,$29,$07,$85,$10,$BD,$44,$08,$29,$F8
    .byte $85,$11,$A5,$11,$18,$69,$07,$38,$E5,$10,$9D,$44,$08,$38,$60,$BD
    .byte $77,$08,$29,$07,$85,$10,$BD,$44,$08,$29,$F8,$85,$11,$A5,$11,$18
    .byte $69,$00,$18,$65,$10,$9D,$44,$08,$38,$60,$BD,$52,$0B,$C9,$80,$B0
    .byte $16,$20,$E4,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20
    .byte $91,$EC,$20,$73,$EC,$38,$60,$20,$1D,$EF,$20,$D8,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$08,$20,$91,$EC,$20,$73,$EC,$38,$60,$18,$60,$A5
    .byte $36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$87,$09
    .byte $29,$FD,$09,$01,$9D,$87,$09,$60,$A5,$36,$29,$02,$F0,$12,$A5,$36
    .byte $29,$FD,$09,$01,$85,$36,$BD,$87,$09,$29,$FE,$09,$02,$9D,$87,$09
    .byte $60,$BD,$87,$09,$29,$01,$F0,$13,$BD,$87,$09,$29,$FE,$9D,$87,$09
    .byte $BD,$CC,$08,$29,$BF,$29,$FD,$9D,$CC,$08,$60,$BD,$87,$09,$29,$02
    .byte $F0,$12,$BD,$87,$09,$29,$FD,$9D,$87,$09,$BD,$CC,$08,$09,$40,$09
    .byte $02,$9D,$CC,$08,$60,$A5,$87,$C9,$80,$D0,$1D,$20,$43,$F3,$BD,$87
    .byte $09,$29,$40,$F0,$13,$20,$71,$F3,$20,$A7,$F3,$BD,$1F,$0B,$85,$7E
    .byte $BD,$52,$0B,$85,$7F,$20,$DD,$F3,$60,$BD,$52,$0B,$C9,$80,$B0,$10
    .byte $20,$E4,$EE,$A5,$12,$C9,$F8,$90,$06,$20,$91,$EC,$20,$73,$EC,$60
    .byte $BD,$52,$0B,$C9,$80,$90,$F9,$20,$1D,$EF,$A5,$12,$C9,$08,$B0,$06
    .byte $20,$91,$EC,$20,$73,$EC,$60,$BD,$1F,$0B,$C9,$80,$B0,$13,$A5,$80
    .byte $29,$04,$F0,$07,$BD,$44,$08,$C9,$78,$B0,$06,$A9,$00,$9D,$1F,$0B
    .byte $60,$BD,$1F,$0B,$C9,$80,$90,$14,$A5,$80,$29,$08,$F0,$09,$BD,$44
    .byte $08,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D,$1F,$0B,$60,$BD,$52,$0B
    .byte $C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$77,$08,$C9,$80,$B0
    .byte $06,$A9,$00,$9D,$52,$0B,$60,$BD,$52,$0B,$C9,$80,$90,$14,$A5,$80
    .byte $29,$02,$F0,$09,$BD,$77,$08,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D
    .byte $52,$0B,$60,$A5,$80,$29,$04,$F0,$13,$BD,$44,$08,$38,$E5,$7E,$C9
    .byte $78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08
    .byte $F0,$11,$BD,$44,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9
    .byte $01,$85,$7E,$A5,$80,$29,$04,$F0,$13,$BD,$77,$08,$38,$E5,$7F,$C9
    .byte $80,$F0,$09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02
    .byte $F0,$11,$BD,$77,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9
    .byte $01,$85,$7F,$60,$20,$73,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D
    .byte $54,$09,$A9,$01,$9D,$65,$09,$A9,$00,$9D,$76,$09,$20,$EB,$F2,$60
    .byte $BD,$32,$09,$29,$80,$F0,$29,$BD,$44,$08,$38,$E9,$18,$C9,$08,$B0
    .byte $09,$A9,$00,$9D,$32,$09,$9D,$43,$09,$60,$A5,$36,$29,$80,$D0,$08
    .byte $A9,$00,$9D,$32,$09,$9D,$43,$09,$60,$BD,$32,$09,$29,$80,$D0,$0C
    .byte $BD,$32,$09,$C9,$07,$90,$05,$A9,$00,$9D,$21,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F497
    ORA #$20                    ; F499
    STA NMIFlag                 ; F49B
    LDX #$00                    ; F49D
    STX CurObjSlot              ; F49F
LF4A1:
    LDX CurObjSlot              ; F4A1
    LDA ObjConvert,X            ; F4A3
    AND #$C0                    ; F4A6
    BEQ LF4FB                   ; F4A8
    LDA ObjFrame,X              ; F4AA
    CMP #$FF                    ; F4AD
    BEQ LF4FB                   ; F4AF
    LDA ObjMoveMask,X           ; F4B1
    AND #$80                    ; F4B4
    BNE LF4D8                   ; F4B6
    LDA ObjYLo,X                ; F4B8
    SEC                         ; F4BB
    SBC CameraY                 ; F4BC
    STA ObjDispY,X              ; F4BE
    LDA ObjYHi,X                ; F4C1
    SBC CameraY+1               ; F4C4
    BNE LF4FB                   ; F4C6
    LDA ObjXLo,X                ; F4C8
    SEC                         ; F4CB
    SBC CameraX                 ; F4CC
    STA ObjDispX,X              ; F4CE
    LDA ObjXHi,X                ; F4D1
    SBC CameraX+1               ; F4D4
    BNE LF4FB                   ; F4D6
LF4D8:
    LDA ObjDispY,X              ; F4D8
    STA SpawnY                  ; F4DB
    LDA ObjDispX,X              ; F4DE
    STA SpawnX                  ; F4E1
    LDA ObjFlags,X              ; F4E4
    STA SpawnFlags              ; F4E7
    LDA ObjSpriteAttr,X         ; F4EA
    STA SpawnSpriteAttr         ; F4ED
    LDA ObjFrameBank,X          ; F4F0
    STA Addr8000Bank            ; F4F3
    JSR MapRom8000              ; F4F5
    JSR DrawObject              ; F4F8
LF4FB:
    LDX CurObjSlot              ; F4FB
    INX                         ; F4FD
    STX CurObjSlot              ; F4FE
    CPX #$11                    ; F500
    BNE LF4A1                   ; F502
    LDA NMIFlag                 ; F504
    AND #$DF                    ; F506
    STA NMIFlag                 ; F508
    RTS                         ; F50A
DrawObject:
; frame record of object X from the table at $8001 by frame $08BB; on a new frame ($09ED bit 7) SetObjectChrBanks, SetObjectPalettes, SetObjectHitbox; then DrawObjectSprites
    LDA ObjFrame,X              ; F50B
    ASL A                       ; F50E
    TAY                         ; F50F
    LDA B080_8001,Y             ; F510
    STA $04                     ; F513
    LDA B080_8001+1,Y           ; F515
    STA $05                     ; F518
    BCC LF526                   ; F51A
    LDA B080_8101,Y             ; F51C
    STA $04                     ; F51F
    LDA B080_8102,Y             ; F521
    STA $05                     ; F524
LF526:
    LDA ObjHitClass,X           ; F526
    AND #$80                    ; F529
    BEQ LF53E                   ; F52B
    JSR SetObjectChrBanks       ; F52D
    JSR SetObjectPalettes       ; F530
    JSR SetObjectHitbox         ; F533
    LDA ObjHitClass,X           ; F536
    AND #$7F                    ; F539
    STA ObjHitClass,X           ; F53B
LF53E:
    JSR DrawObjectSprites       ; F53E
    RTS                         ; F541
SetObjectHitbox:
    LDY #$0A                    ; F542
    LDA ($04),Y                 ; F544
    STA ObjHitTop,X             ; F546
    INY                         ; F549
    LDA ($04),Y                 ; F54A
    STA ObjHitLeft,X            ; F54C
    INY                         ; F54F
    LDA ($04),Y                 ; F550
    STA ObjHitBottom,X          ; F552
    INY                         ; F555
    LDA ($04),Y                 ; F556
    STA ObjHitRight,X           ; F558
    INY                         ; F55B
    LDA ($04),Y                 ; F55C
    STA ObjHitTop2,X            ; F55E
    INY                         ; F561
    LDA ($04),Y                 ; F562
    STA ObjHitLeft2,X           ; F564
    INY                         ; F567
    LDA ($04),Y                 ; F568
    STA ObjHitBottom2,X         ; F56A
    INY                         ; F56D
    LDA ($04),Y                 ; F56E
    STA ObjHitRight2,X          ; F570
    RTS                         ; F573
SetObjectChrBanks:
    LDY #$00                    ; F574
    LDA ($04),Y                 ; F576
    STA $00                     ; F578
    INY                         ; F57A
    LDA ($04),Y                 ; F57B
    STA $01                     ; F57D
    LSR $01                     ; F57F
    ROR $00                     ; F581
    LSR $01                     ; F583
    ROR $00                     ; F585
    LSR $01                     ; F587
    ROR $00                     ; F589
    LSR $01                     ; F58B
    ROR $00                     ; F58D
    LSR $01                     ; F58F
    ROR $00                     ; F591
    LSR $01                     ; F593
    ROR $00                     ; F595
    LDA Reg2010_Shadow          ; F597
    AND #$08                    ; F599
    BEQ LF5A8                   ; F59B
    LDA LaunchChrBase           ; F59D
    ASL A                       ; F59F
    CLC                         ; F5A0
    ADC #$01                    ; F5A1
    CLC                         ; F5A3
    ADC $00                     ; F5A4
    STA $00                     ; F5A6
LF5A8:
    LDA Reg2010_Shadow          ; F5A8
    AND #$08                    ; F5AA
    BNE LF5BC                   ; F5AC
    LDA LaunchChrBase           ; F5AE
    ASL A                       ; F5B0
    CLC                         ; F5B1
    ADC #$01                    ; F5B2
    ASL A                       ; F5B4
    ASL A                       ; F5B5
    ASL A                       ; F5B6
    CLC                         ; F5B7
    ADC $00                     ; F5B8
    STA $00                     ; F5BA
LF5BC:
    LDA SpawnSpriteAttr         ; F5BC
    AND #$07                    ; F5BF
    STA $01                     ; F5C1
    LDA SpawnSpriteAttr         ; F5C3
    AND #$F0                    ; F5C6
    LSR A                       ; F5C8
    LSR A                       ; F5C9
    LSR A                       ; F5CA
    LSR A                       ; F5CB
    LSR A                       ; F5CC
    LSR A                       ; F5CD
    TAY                         ; F5CE
LF5CF:
    LDA $00                     ; F5CF
    STA a:ChrBank1000,Y         ; F5D1
    INY                         ; F5D4
    TYA                         ; F5D5
    AND #$03                    ; F5D6
    TAY                         ; F5D8
    INC $00                     ; F5D9
    DEC $01                     ; F5DB
    BNE LF5CF                   ; F5DD
    RTS                         ; F5DF
SetObjectPalettes:
    LDX #$00                    ; F5E0
    LDY #$02                    ; F5E2
    STY $03                     ; F5E4
SetObjectPalettesNext:
    LDY $03                     ; F5E6
    LDA ($04),Y                 ; F5E8
    STA $00                     ; F5EA
    INY                         ; F5EC
    LDA ($04),Y                 ; F5ED
    STA $01                     ; F5EF
    INY                         ; F5F1
    STY $03                     ; F5F2
    LDA $00                     ; F5F4
    ORA $01                     ; F5F6
    BNE LF5FD                   ; F5F8
    JMP SetObjectPalettesLoop   ; F5FA
LF5FD:
    LDA $03                     ; F5FD
    SEC                         ; F5FF
    SBC #$04                    ; F600
    ASL A                       ; F602
    CLC                         ; F603
    ADC #$10                    ; F604
    TAX                         ; F606
    LDY #$00                    ; F607
    INY                         ; F609
    INX                         ; F60A
    LDA ($00),Y                 ; F60B
    INY                         ; F60D
    STA PaletteBuffer,X         ; F60E
    INX                         ; F611
    LDA ($00),Y                 ; F612
    INY                         ; F614
    STA PaletteBuffer,X         ; F615
    INX                         ; F618
    LDA ($00),Y                 ; F619
    INY                         ; F61B
    STA PaletteBuffer,X         ; F61C
    INX                         ; F61F
    TXA                         ; F620
    SEC                         ; F621
    SBC #$04                    ; F622
    CLC                         ; F624
    ADC #$20                    ; F625
    TAX                         ; F627
    LDA ($00),Y                 ; F628
    INY                         ; F62A
    STA PaletteBuffer,X         ; F62B
    INX                         ; F62E
    LDA ($00),Y                 ; F62F
    INY                         ; F631
    STA PaletteBuffer,X         ; F632
    INX                         ; F635
    LDA ($00),Y                 ; F636
    INY                         ; F638
    STA PaletteBuffer,X         ; F639
    INX                         ; F63C
    LDA ($00),Y                 ; F63D
    INY                         ; F63F
    STA PaletteBuffer,X         ; F640
    INX                         ; F643
    TXA                         ; F644
    SEC                         ; F645
    SBC #$04                    ; F646
    CLC                         ; F648
    ADC #$20                    ; F649
    TAX                         ; F64B
    LDA ($00),Y                 ; F64C
    INY                         ; F64E
    STA PaletteBuffer,X         ; F64F
    INX                         ; F652
    LDA ($00),Y                 ; F653
    INY                         ; F655
    STA PaletteBuffer,X         ; F656
    INX                         ; F659
    LDA ($00),Y                 ; F65A
    INY                         ; F65C
    STA PaletteBuffer,X         ; F65D
    INX                         ; F660
    LDA ($00),Y                 ; F661
    INY                         ; F663
    STA PaletteBuffer,X         ; F664
    INX                         ; F667
    TXA                         ; F668
    SEC                         ; F669
    SBC #$04                    ; F66A
    CLC                         ; F66C
    ADC #$20                    ; F66D
    TAX                         ; F66F
    LDA ($00),Y                 ; F670
    INY                         ; F672
    STA PaletteBuffer,X         ; F673
    INX                         ; F676
    LDA ($00),Y                 ; F677
    INY                         ; F679
    STA PaletteBuffer,X         ; F67A
    INX                         ; F67D
    LDA ($00),Y                 ; F67E
    INY                         ; F680
    STA PaletteBuffer,X         ; F681
    INX                         ; F684
    LDA ($00),Y                 ; F685
    INY                         ; F687
    STA PaletteBuffer,X         ; F688
    INX                         ; F68B
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A (same code as in Paddle Ball)
    LDY $03                     ; F68C
    CPY #$0A                    ; F68E
    BEQ LF695                   ; F690
    JMP SetObjectPalettesNext   ; F692
LF695:
    LDX CurObjSlot              ; F695
    RTS                         ; F697
DrawObjectSprites:
    LDY #$13                    ; F698
    LDA ($04),Y                 ; F69A
    STA $06                     ; F69C
    INY                         ; F69E
LF69F:
    LDX OAMRotate               ; F69F
    LDA ($04),Y                 ; F6A1
    CLC                         ; F6A3
    ADC SpawnY                  ; F6A4
    STA OAMBuffer,X             ; F6A7
    INY                         ; F6AA
    LDA ($04),Y                 ; F6AB
    CLC                         ; F6AD
    ADC SpawnX                  ; F6AE
    STA OAMSprites+3,X          ; F6B1
    INY                         ; F6B4
    LDA SpawnSpriteAttr         ; F6B5
    AND #$F0                    ; F6B8
    CLC                         ; F6BA
    ADC ($04),Y                 ; F6BB
    STA OAMSprites+1,X          ; F6BD
    INY                         ; F6C0
    LDA SpawnFlags              ; F6C1
    AND #$21                    ; F6C4
    EOR ($04),Y                 ; F6C6
    STA OAMSprites+2,X          ; F6C8
    INY                         ; F6CB
    LDA SpawnX                  ; F6CC
    SEC                         ; F6CF
    SBC OAMSprites+3,X          ; F6D0
    BCS LF6D7                   ; F6D3
    EOR #$FF                    ; F6D5
LF6D7:
    CMP #$80                    ; F6D7
    BCC LF6E0                   ; F6D9
    LDA #$F4                    ; F6DB
    STA OAMBuffer,X             ; F6DD
LF6E0:
    LDA OAMRotate               ; F6E0
    CLC                         ; F6E2
    ADC #$C4                    ; F6E3
    STA OAMRotate               ; F6E5
    DEC $06                     ; F6E7
    BNE LF69F                   ; F6E9
    RTS                         ; F6EB
ClrACTFun:
    LDA #$F8                    ; F6EC
    STA OAMBuffer               ; F6EE
    STA OAMSprites+4            ; F6F1
    STA OAMSprites+8            ; F6F4
    STA OAMSprites+12           ; F6F7
    STA OAMSprites+16           ; F6FA
    STA OAMSprites+20           ; F6FD
    STA OAMSprites+24           ; F700
    STA OAMSprites+28           ; F703
    STA OAMSprites+32           ; F706
    STA OAMSprites+36           ; F709
    STA OAMSprites+40           ; F70C
    STA OAMSprites+44           ; F70F
    STA OAMSprites+48           ; F712
    STA OAMSprites+52           ; F715
    STA OAMSprites+56           ; F718
    STA OAMSprites+60           ; F71B
    STA OAMSprites+64           ; F71E
    STA OAMSprites+68           ; F721
    STA OAMSprites+72           ; F724
    STA OAMSprites+76           ; F727
    STA OAMSprites+80           ; F72A
    STA OAMSprites+84           ; F72D
    STA OAMSprites+88           ; F730
    STA OAMSprites+92           ; F733
    STA OAMSprites+96           ; F736
    STA OAMSprites+100          ; F739
    STA OAMSprites+104          ; F73C
    STA OAMSprites+108          ; F73F
    STA OAMSprites+112          ; F742
    STA OAMSprites+116          ; F745
    STA OAMSprites+120          ; F748
    STA OAMSprites+124          ; F74B
    STA OAMSprites+128          ; F74E
    STA OAMSprites+132          ; F751
    STA OAMSprites+136          ; F754
    STA OAMSprites+140          ; F757
    STA OAMSprites+144          ; F75A
    STA OAMSprites+148          ; F75D
    STA OAMSprites+152          ; F760
    STA OAMSprites+156          ; F763
    STA OAMSprites+160          ; F766
    STA OAMSprites+164          ; F769
    STA OAMSprites+168          ; F76C
    STA OAMSprites+172          ; F76F
    STA OAMSprites+176          ; F772
    STA OAMSprites+180          ; F775
    STA OAMSprites+184          ; F778
    STA OAMSprites+188          ; F77B
    STA OAMSprites+192          ; F77E
    STA OAMSprites+196          ; F781
    STA OAMSprites+200          ; F784
    STA OAMSprites+204          ; F787
    STA OAMSprites+208          ; F78A
    STA OAMSprites+212          ; F78D
    STA OAMSprites+216          ; F790
    STA OAMSprites+220          ; F793
    STA OAMSprites+224          ; F796
    STA OAMSprites+228          ; F799
    STA OAMSprites+232          ; F79C
    STA OAMSprites+236          ; F79F
    STA OAMSprites+240          ; F7A2
    STA OAMSprites+244          ; F7A5
    STA OAMSprites+248          ; F7A8
    STA OAMSprites+252          ; F7AB
    LDA OAMRotate               ; F7AE
    CLC                         ; F7B0
    ADC #$4C                    ; F7B1
    STA OAMRotate               ; F7B3
    RTS                         ; F7B5
DrawSpriteByIndex:
    ASL A                       ; F7B6
    TAY                         ; F7B7
    LDA $8001,Y                 ; F7B8
    STA $04                     ; F7BB
    LDA $8002,Y                 ; F7BD
    STA $05                     ; F7C0
    BCC LF7CE                   ; F7C2
    LDA $8101,Y                 ; F7C4
    STA $04                     ; F7C7
    LDA $8102,Y                 ; F7C9
    STA $05                     ; F7CC
LF7CE:
    JSR DrawObjectSprites       ; F7CE
    RTS                         ; F7D1
; library code that never runs (static decode, see tools/libcode.py)
    JSR LoadPaletteBlock0       ; F7D2
    JSR LoadPaletteBlock1       ; F7D5
    JSR LoadPaletteBlock2       ; F7D8
    JSR LoadPaletteBlock3       ; F7DB
    RTS                         ; F7DE
LoadPaletteBlock0:
; library code that never runs (static decode, see tools/libcode.py)
    LDY #$00                    ; F7DF
    LDX #$00                    ; F7E1
    JSR CopyPaletteBlock        ; F7E3
    RTS                         ; F7E6
LoadPaletteBlock1:
; library code that never runs (static decode, see tools/libcode.py)
    LDY #$10                    ; F7E7
    LDX #$04                    ; F7E9
    JSR CopyPaletteBlock        ; F7EB
    RTS                         ; F7EE
LoadPaletteBlock2:
; library code that never runs (static decode, see tools/libcode.py)
    LDY #$20                    ; F7EF
    LDX #$08                    ; F7F1
    JSR CopyPaletteBlock        ; F7F3
    RTS                         ; F7F6
LoadPaletteBlock3:
; same code as LoadPaletteBlock3 in other kernel games: CopyPaletteBlock with Y = $30, X = $0C
; data region $11F7F7-$11F7FD (unused): code: LoadPaletteBlock3 $F7F7-$F7FD (LDY #$30 / LDX #$0C / JSR CopyPaletteBlock / RTS), called only from $F7DB in the uncalled routine $F7D2 (no JSR/JMP operand, pointer or immediate pair for $F7D2 in banks 080-08F; the byte strings matching JSR $F7F7 at $9E01 of banks 084-08A are graphics)
    .byte $A0,$30,$A2,$0C,$20,$FF,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F7FF
    STA PaletteBytes+16,X       ; F801
    INY                         ; F804
    LDA ($04),Y                 ; F805
    STA PaletteBytes+17,X       ; F807
    INY                         ; F80A
    LDA ($04),Y                 ; F80B
    STA PaletteBytes+18,X       ; F80D
    INY                         ; F810
    LDA ($04),Y                 ; F811
    STA PaletteBytes+19,X       ; F813
    INY                         ; F816
    LDA ($04),Y                 ; F817
    STA PaletteBytes+48,X       ; F819
    INY                         ; F81C
    LDA ($04),Y                 ; F81D
    STA PaletteBytes+49,X       ; F81F
    INY                         ; F822
    LDA ($04),Y                 ; F823
    STA PaletteBytes+50,X       ; F825
    INY                         ; F828
    LDA ($04),Y                 ; F829
    STA PaletteBytes+51,X       ; F82B
    INY                         ; F82E
    LDA ($04),Y                 ; F82F
    STA PaletteBytes+80,X       ; F831
    INY                         ; F834
    LDA ($04),Y                 ; F835
    STA PaletteBytes+81,X       ; F837
    INY                         ; F83A
    LDA ($04),Y                 ; F83B
    STA PaletteBytes+82,X       ; F83D
    INY                         ; F840
    LDA ($04),Y                 ; F841
    STA PaletteBytes+83,X       ; F843
    INY                         ; F846
    LDA ($04),Y                 ; F847
    STA PaletteBytes+112,X      ; F849
    INY                         ; F84C
    LDA ($04),Y                 ; F84D
    STA PaletteBytes+113,X      ; F84F
    INY                         ; F852
    LDA ($04),Y                 ; F853
    STA PaletteBytes+114,X      ; F855
    INY                         ; F858
    LDA ($04),Y                 ; F859
    STA PaletteBytes+115,X      ; F85B
    LDA PaletteBuffer,X         ; F85E
    STA PaletteBytes+16,X       ; F861
    RTS                         ; F864
ProMain:
    CLD                         ; F865
    SEI                         ; F866
    LDX #$FF                    ; F867
    TXS                         ; F869
    LDA #$00                    ; F86A
    STA PPUCTRL                 ; F86C
    STA PPUMASK                 ; F86F
    STA PPUSCROLL               ; F872
    STA PPUSCROLL               ; F875
    STA VT_TIMER_IRQOFF         ; F878
    LDX #$02                    ; F87B
LF87D:
    BIT PPUSTATUS               ; F87D
    BPL LF87D                   ; F880
LF882:
    BIT PPUSTATUS               ; F882
    BMI LF882                   ; F885
    DEX                         ; F887
    BNE LF87D                   ; F888
    LDA #$C0                    ; F88A
    STA JOY2                    ; F88C
    LDX #$00                    ; F88F
    LDA #$3F                    ; F891
    STA PPUADDR                 ; F893
    LDA #$00                    ; F896
    STA PPUADDR                 ; F898
LF89B:
    LDA #$3F                    ; F89B
    STA PPUDATA                 ; F89D
    DEX                         ; F8A0
    BNE LF89B                   ; F8A1
    LDA #$20                    ; F8A3
    STA PPUADDR                 ; F8A5
    LDA #$00                    ; F8A8
    STA PPUADDR                 ; F8AA
    LDX #$00                    ; F8AD
    LDY #$00                    ; F8AF
LF8B1:
    LDA #$00                    ; F8B1
    STA PPUDATA                 ; F8B3
    INY                         ; F8B6
    BNE LF8B1                   ; F8B7
    INX                         ; F8B9
    CPX #$10                    ; F8BA
    BNE LF8B1                   ; F8BC
    LDA #$00                    ; F8BE
    LDX #$00                    ; F8C0
LF8C2:
    STA $00,X                   ; F8C2
    STA OAMBuffer,X             ; F8C4
    STA VramQueue,X             ; F8C7
    STA PaletteBuffer,X         ; F8CA
    STA MapWrap,X               ; F8CD
    STA CreatureState,X         ; F8D0
    STA BarrierIndex,X          ; F8D3
    INX                         ; F8D6
    BNE LF8C2                   ; F8D7
    LDA MenuArg2018             ; F8D9
    STA Reg2018_Shadow          ; F8DC
    LDA MenuArgChrBase          ; F8DE
    STA LaunchChrBase           ; F8E1
    LDA MenuArgSubGame          ; F8E3
    STA LaunchSubGame           ; F8E6
    LDA #$00                    ; F8E8
    STA SND_CHN                 ; F8EA
    LDA #<NMIAPPFun             ; F8ED
    STA NMIFunPtr               ; F8EF
    LDA #>NMIAPPFun             ; F8F1
    STA NMIFunPtrHi             ; F8F3
    LDA #<LFAA2                 ; F8F5
    STA IRQFunPtr               ; F8F7
    LDA #>LFAA2                 ; F8F9
    STA IRQFunPtrHi             ; F8FB
    LDA #$00                    ; F8FD
    STA IRQEnable               ; F8FF
    LDA #$FF                    ; F901
    STA PortC000Val             ; F903
    LDA #$80                    ; F905
    STA PPUCTRL                 ; F907
    LDA #$1E                    ; F90A
    STA PPUMASK                 ; F90C
    CLI                         ; F90F
PM_L0:
    LDA NMIFlag                 ; F910
    ORA #$80                    ; F912
    STA NMIFlag                 ; F914
    JSR ClrACTFun               ; F916
    JSR BiosKeyFun              ; F919
    JSR AllEVTCVTFun            ; F91C
    JSR AllEVTPosiFun           ; F91F
    JSR SpawnMapObjects         ; F922
    JSR RunStateMachine         ; F925
    JSR CheckObject0Hits8to15   ; F928
    JSR CheckObjects1to2Hits5to7; F92B
    JSR PlayerRunFun            ; F92E
    JSR UpdateMapScroll         ; F931
    JSR AllEVTRunFun            ; F934
    JSR AllEVTActFunBanked      ; F937
    JSR ClearHitFlags           ; F93A
    JSR DrawObjects             ; F93D
    LDA NMIFlag                 ; F940
    AND #$7F                    ; F942
    STA NMIFlag                 ; F944
    JSR WaitNMI                 ; F946
    JMP PM_L0                   ; F949
AllEVTCVTFun:
; for the 17 objects with $0987 bit 7: map the object's bank $0ACA at $A000, EVTCVTFun
    LDX #$00                    ; F94C
LF94E:
    LDA ObjConvert,X            ; F94E
    AND #$80                    ; F951
    BEQ LF960                   ; F953
    LDA ObjProBank,X            ; F955
    STA AddrA000Bank            ; F958
    JSR MapRomA000              ; F95A
    JSR EVTCVTFun               ; F95D
LF960:
    INX                         ; F960
    CPX #$11                    ; F961
    BNE LF94E                   ; F963
    RTS                         ; F965
AllEVTPosiFun:
; EVTPosiFun for the 17 objects with $0987 bit 6
    LDX #$00                    ; F966
LF968:
    LDA ObjConvert,X            ; F968
    AND #$40                    ; F96B
    BEQ LF972                   ; F96D
    JSR EVTPosiFun              ; F96F
LF972:
    INX                         ; F972
    CPX #$11                    ; F973
    BNE LF968                   ; F975
    RTS                         ; F977
PlayerRunFun:
    LDX #$00                    ; F978
LF97A:
    LDA ObjConvert,X            ; F97A
    AND #$40                    ; F97D
    BEQ LF98C                   ; F97F
    LDA ObjProBank,X            ; F981
    STA AddrA000Bank            ; F984
    JSR MapRomA000              ; F986
    JSR EVTRunFun               ; F989
LF98C:
    INX                         ; F98C
    CPX #$01                    ; F98D
    BNE LF97A                   ; F98F
    RTS                         ; F991
AllEVTRunFun:
; objects 1-16 with $0987 bit 6: map the object's bank $0ACA at $A000, EVTRunFun
    LDX #$01                    ; F992
LF994:
    LDA ObjConvert,X            ; F994
    AND #$40                    ; F997
    BEQ LF9A6                   ; F999
    LDA ObjProBank,X            ; F99B
    STA AddrA000Bank            ; F99E
    JSR MapRomA000              ; F9A0
    JSR EVTRunFun               ; F9A3
LF9A6:
    INX                         ; F9A6
    CPX #$11                    ; F9A7
    BNE LF994                   ; F9A9
    RTS                         ; F9AB
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9AC
    AND #$F7                    ; F9AE
    STA NMIFlag                 ; F9B0
    LDX #$00                    ; F9B2
LF9B4:
    LDA ObjConvert,X            ; F9B4
    AND #$40                    ; F9B7
    BEQ LF9C6                   ; F9B9
    LDA ObjProBank,X            ; F9BB
    STA AddrA000Bank            ; F9BE
    JSR MapRomA000              ; F9C0
    JSR EVTActFun               ; F9C3
LF9C6:
    INX                         ; F9C6
    CPX #$11                    ; F9C7
    BNE LF9B4                   ; F9C9
    RTS                         ; F9CB
; data region $11F9CC-$11F9CC (unused): bank 08F $F9CC: the opcode of LDX #$00 that begins the routine at $F9CC, which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 080-08F gives $F9CC. Its only read flag is the dummy read after the RTS at $F9CB
    .byte $A2
; data region $11F9CD-$11F9ED (unused): code: routine $F9CC (from its second byte; for 17 objects: when bit 6 of $0987,X is set and bit 7 of $09A9,X clear, copy $0844,X to $0899,X and $0877,X to $08AA,X), RTS; nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 080-08F)
    .byte $00,$BD,$87,$09,$29,$40,$F0,$13,$BD,$A9,$09,$29,$80,$D0,$0C,$BD
    .byte $44,$08,$9D,$99,$08,$BD,$77,$08,$9D,$AA,$08,$E8,$E0,$11,$D0,$E1
    .byte $60
NMI:
    PHP                         ; F9EE
    PHA                         ; F9EF
    TXA                         ; F9F0
    PHA                         ; F9F1
    TYA                         ; F9F2
    PHA                         ; F9F3
    JSR JmpNMIFunPtr            ; F9F4
    LDA Addr8000Bank            ; F9F7
    PHA                         ; F9F9
    LDA #$06                    ; F9FA
    STA Addr8000Bank            ; F9FC
    JSR MapRom8000              ; F9FE
    JSR RunSoundDriver          ; FA01
    PLA                         ; FA04
    STA Addr8000Bank            ; FA05
    JSR MapRom8000              ; FA07
    PLA                         ; FA0A
    TAY                         ; FA0B
    PLA                         ; FA0C
    TAX                         ; FA0D
    PLA                         ; FA0E
    PLP                         ; FA0F
    RTI                         ; FA10
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA11
; data region $11FA14-$11FA14 (unused): RTS byte after JMP (NMIFunPtr) at $FA11 that ends the NMI handler; no branch, jump or call reaches $FA14
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA15
    LDA #$00                    ; FA18
    STA NmiClearedBytes         ; FA1A
    STA NmiClearedBytes+1       ; FA1C
    STA NmiClearedBytes+2       ; FA1E
    JSR RestartIrqTimer         ; FA20
    LDA PPUCTRL_Shadow          ; FA23
    AND #$7F                    ; FA25
    STA PPUCTRL                 ; FA27
    LDA PPUMASK_Shadow          ; FA2A
    AND #$E7                    ; FA2C
    STA PPUMASK                 ; FA2E
    LDA NMIFlag                 ; FA31
    AND #$80                    ; FA33
    BNE LFA68                   ; FA35
    LDA FrameCounter            ; FA37
    CLC                         ; FA39
    ADC #$01                    ; FA3A
    STA FrameCounter            ; FA3C
    LDA FrameCounterMid         ; FA3E
    ADC #$00                    ; FA40
    STA FrameCounterMid         ; FA42
    LDA FrameCounterHi          ; FA44
    ADC #$00                    ; FA46
    STA FrameCounterHi          ; FA48
    JSR WriteChrBanks           ; FA4A
    JSR NmiVramBurst            ; FA4D
    JSR UploadMapColumn         ; FA50
    JSR FlushVramQueue          ; FA53
    JSR UploadPalette           ; FA56
    LDA #$00                    ; FA59
    STA VT_DMACTRL              ; FA5B
    LDA #$00                    ; FA5E
    STA OAMADDR                 ; FA60
    LDA #$02                    ; FA63
    STA OAMDMA                  ; FA65
LFA68:
    LDA ScrollX                 ; FA68
    STA PPUSCROLL               ; FA6A
    LDA ScrollY                 ; FA6D
    STA PPUSCROLL               ; FA6F
    LDA Reg4106_Shadow          ; FA72
    STA VT_4106                 ; FA74
    LDA Reg2010_Shadow          ; FA77
    STA VT_GFXCTRL1             ; FA79
    LDA Reg2018_Shadow          ; FA7C
    STA VT_CHR_VA18             ; FA7E
    LDA PPUCTRL_Shadow          ; FA81
    ORA #$80                    ; FA83
    STA PPUCTRL                 ; FA85
    LDA PPUMASK_Shadow          ; FA88
    STA PPUMASK                 ; FA8A
    RTS                         ; FA8D
IRQ:
    PHP                         ; FA8E
    PHA                         ; FA8F
    TXA                         ; FA90
    PHA                         ; FA91
    TYA                         ; FA92
    PHA                         ; FA93
    JSR JmpIRQFunPtr            ; FA94
    PLA                         ; FA97
    TAY                         ; FA98
    PLA                         ; FA99
    TAX                         ; FA9A
    PLA                         ; FA9B
    PLP                         ; FA9C
    RTI                         ; FA9D
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FA9E
; data region $11FAA1-$11FAA1 (unused): RTS byte after JMP (IRQFunPtr) at $FA9E that ends the IRQ handler; no branch, jump or call reaches $FAA1
    .byte $60
LFAA2:
    LDY #$0A                    ; FAA2
LFAA4:
    DEY                         ; FAA4
    BNE LFAA4                   ; FAA5
    LDA #$00                    ; FAA7
    STA VT_TIMER_IRQOFF         ; FAA9
    LDA SplitPpuCtrl            ; FAAC
    STA PPUCTRL                 ; FAAF
    LDA FormationScrollX        ; FAB2
    STA PPUSCROLL               ; FAB5
    LDA #$00                    ; FAB8
    STA PPUSCROLL               ; FABA
    LDA #<LFACD                 ; FABD
    STA IRQFunPtr               ; FABF
    LDA #>LFACD                 ; FAC1
    STA IRQFunPtrHi             ; FAC3
    LDA #$8F                    ; FAC5
    STA PortC000Val             ; FAC7
    JSR RestartIrqTimer         ; FAC9
    RTS                         ; FACC
LFACD:
    LDY #$08                    ; FACD
LFACF:
    DEY                         ; FACF
    BNE LFACF                   ; FAD0
    LDA #$00                    ; FAD2
    STA VT_TIMER_IRQOFF         ; FAD4
    LDA IrqPPUCTRL              ; FAD7
    STA PPUCTRL                 ; FAD9
    LDA #$00                    ; FADC
    STA PPUSCROLL               ; FADE
    LDA #$00                    ; FAE1
    STA PPUSCROLL               ; FAE3
    LDA #<LFAA2                 ; FAE6
    STA IRQFunPtr               ; FAE8
    LDA #>LFAA2                 ; FAEA
    STA IRQFunPtrHi             ; FAEC
    LDA #$26                    ; FAEE
    STA PortC000Val             ; FAF0
    RTS                         ; FAF2
LFAF3:
    .byte $00
LFAF4:
    .byte $00
LFAF5:
    .byte $00
LFAF6:
    .byte $00
LFAF7:
    .byte $00
LFAF8:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAF9
    CLD                         ; FAFB
    SEI                         ; FAFC
    LDX #$FF                    ; FAFD
    TXS                         ; FAFF
    LDA #$00                    ; FB00
    STA PPUCTRL                 ; FB02
    STA PPUMASK                 ; FB05
    STA PPUSCROLL               ; FB08
    STA PPUSCROLL               ; FB0B
    STA VT_TIMER_IRQOFF         ; FB0E
    LDA #$00                    ; FB11
    STA SND_CHN                 ; FB13
    LDA #$C0                    ; FB16
    STA JOY2                    ; FB18
LFB1B:
    LDA PPUSTATUS               ; FB1B
    BMI LFB1B                   ; FB1E
LFB20:
    LDA PPUSTATUS               ; FB20
    BPL LFB20                   ; FB23
    LDA #$3F                    ; FB25
    STA PPUADDR                 ; FB27
    LDA #$00                    ; FB2A
    STA PPUADDR                 ; FB2C
    LDX #$00                    ; FB2F
LFB31:
    LDA #$0E                    ; FB31
    STA PPUDATA                 ; FB33
    INX                         ; FB36
    BNE LFB31                   ; FB37
    TYA                         ; FB39
    PHA                         ; FB3A
    LDA LFAF3,Y                 ; FB3B
    PHA                         ; FB3E
    LDA LFAF4,Y                 ; FB3F
    PHA                         ; FB42
    LDA LFAF5,Y                 ; FB43
    PHA                         ; FB46
    LDA LFAF6,Y                 ; FB47
    PHA                         ; FB4A
    LDA LFAF7,Y                 ; FB4B
    PHA                         ; FB4E
    LDA LFAF8,Y                 ; FB4F
    PHA                         ; FB52
    LDX #$00                    ; FB53
LFB55:
    LDA LFB67,X                 ; FB55
    STA MapRowStrip,X           ; FB58
    INX                         ; FB5B
    TXA                         ; FB5C
    CLC                         ; FB5D
    ADC #$67                    ; FB5E
    CMP #$93                    ; FB60
    BNE LFB55                   ; FB62
    JMP MapRowStrip             ; FB64
LFB67:
    .incbin "baserom.bin", $11FB67, $0493   ; 3% read by CPU
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
