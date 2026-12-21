; Free Throws -- bank $13F, file $27E000-$27FFFF, CPU $E000-$FFFF
; code 5292 bytes, CPU data 34, graphics 0, untouched 5544
.segment "BANK_13F"

; data region $27E000-$27E027 (unused): bank number byte $1E (twice the bank's place in the program block, like $1C at $13E:$C000), then five small library routines that nothing calls: a byte stack at $0600 with pointer $0D (init $0D = $FF; push/pull with X; push/pull with Y), each ending RTS; the same bytes start the fixed bank of almost every game in the ROM; no operand, word or immediate pair for $E000-$E027 in banks 138-13F (the words that match are in graphics or in the note period table)
    .byte $1E,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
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
; copies the VRAM update list at $0300 (read pointer VramQueueRead, write pointer VramQueueWrite) to the PPU: address, flags (bit 7 +32 increment), count, data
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
; data region $27E17A-$27E189 (unused): never-run code from $E17A (after the RTS at $E179): STA $2E, RTS, LDA $2E, AND #$F0, CLC, ADC #$10, STA $2E, RTS, INC $2E, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives its entry points $E17A, $E17D, $E187 (the instructions after each RTS/JMP), and no decoded code branches into it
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
; NMI: when $87 bit 5 is set, clears it and pops 30 bytes from the stack page into PPU column ($8B/$8A) with the +32 increment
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
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
; data region $27E366-$27E369 (unused): never-run code inside a routine whose bytes before $E366 are identified: LDX $39, TXS, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives an address in it, and no decoded code branches into it
    .byte $A6,$39,$9A,$60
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
; IRQEnable set: PortC000Val to $4101/$4102 and write $4103+IRQEnable (IRQ on); otherwise write $4103 (IRQ off)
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
; data region $27E47C-$27E485 (unused): divisor tables of the never-run decimal conversion routine $E450 (library code): low bytes $E47C ($10,$E8,$64,$0A,$01) and high bytes $E481 ($27,$03,$00,$00,$00), i.e. 10000, 1000, 100, 10, 1, read only by its LDA $E47C,Y / LDA $E481,Y (Y = 0-4)
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $27E486-$27E658 (unused): never-run library code, four routines after the decimal tables: $E486 (add $0E/$0F to the word $0514 + 2*$0502; RTS $E49C), $E49D (insert the word $00/$01 into the sorted 6-word list $0516; RTS $E503), $E504 (adds $0545 to $0528 and $0546 to $052A with the carries into $0529/$052B by the direction bits of $0543/$0544 and $0B20,X, flipping bit 0 of $18 on each overflow; RTS $E5C4) and $E5C5 (build the line tables $7900,X/$7B00,X from ($04) and the 32-byte row $E659[($053B & $0F)]; RTS $E658); the same bytes at the same address in Surf's Up ($1E7:$E486) and $A0 bytes higher in Fire Fight ($07F:$E526); decode with legal opcodes after the identified decimal routine; no JSR/JMP operand, word or immediate pair in banks 138-13F gives $E486, $E49D, $E504 or $E5C5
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
; data region $27E659-$27E678 (unused): 16 words $E679, $E699 ... $E859 (32 bytes apart): the row pointer table of the never-run routine $E5C5, read by its LDA $E659,Y / $E659+1,Y (Y = ($053B & $0F) * 2)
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
; data region $27E679-$27E878 (unused): 16 rows of 32 bytes ($00/$01) pointed to by the table $E659, read only through ($02),Y at $E64C in the never-run routine $E5C5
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
; data region $27E879-$27E8E6 (unused): never-run library code after the row table: $E879 (EOR/ADC on $0870/$0880, JSR $E8CB, result to $08A0,X; RTS $E89C), $E89D ($08A0,X minus $7900 at the row of $0890,X; RTS $E8B3), $E8B4 (JSR $E8CB with $01 = $48, result + $68 to $0890,X; RTS $E8CA) and $E8CB (maps bank ($01 >> 4) + $20 with MapRom8000 $E18A, reads ($00) in $8000-$8FFF; RTS $E8E6); the same bytes in Surf's Up ($1E7:$E879) and, relocated, in Fire Fight ($07F:$E919); no JSR/JMP operand, word or immediate pair in banks 138-13F gives these addresses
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
    LDA B13B_A001,Y             ; E94A
    STA $02                     ; E94D
    LDA B13B_A001+1,Y           ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    LDA B13B_A101,Y             ; E956
    STA $02                     ; E959
    LDA B13B_A102,Y             ; E95B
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
    RTS                         ; EA02
EVTRunFun:
    LDA ObjHandlerLo,X          ; EA03
    STA $04                     ; EA06
    LDA ObjHandlerHi,X          ; EA08
    STA $05                     ; EA0B
    JMP ($0004)                 ; EA0D
; data region $27EA10-$27EA10 (unused): RTS after the JMP ($0004) at $EA0D that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $EA10)
    .byte $60
ClearObject:
    LDA #$FF                    ; EA11
    STA EVTType,X               ; EA13
    LDA #$FF                    ; EA16
    STA ObjClearMark,X          ; EA18
    LDA #$FF                    ; EA1B
    STA ObjFrame,X              ; EA1D
    LDA #$00                    ; EA20
    STA ObjHitClass,X           ; EA22
    LDA #$00                    ; EA25
    STA ObjHitBy,X              ; EA27
    LDA #$00                    ; EA2A
    STA EVTSpeed,X              ; EA2C
    LDA #$00                    ; EA2F
    STA ObjAnimSet,X            ; EA31
    LDA #$00                    ; EA34
    STA ObjHitTop,X             ; EA36
    LDA #$00                    ; EA39
    STA ObjHitLeft,X            ; EA3B
    LDA #$00                    ; EA3E
    STA ObjHitBottom,X          ; EA40
    LDA #$00                    ; EA43
    STA ObjHitRight,X           ; EA45
    LDA #$00                    ; EA48
    STA EVTConvert,X            ; EA4A
    RTS                         ; EA4D
EVTActFun:
    LDA ObjAnimListLo,X         ; EA4E
    STA $04                     ; EA51
    LDA ObjAnimListHi,X         ; EA53
    STA $05                     ; EA56
    LDA ObjAnimFrame,X          ; EA58
    TAY                         ; EA5B
    LDA ($04),Y                 ; EA5C
    CMP ObjFrame,X              ; EA5E
    BEQ LEA8A                   ; EA61
    LDA ObjSpriteAttr,X         ; EA63
    AND #$08                    ; EA66
    BEQ LEA71                   ; EA68
    LDA ObjFrame,X              ; EA6A
    CMP #$FF                    ; EA6D
    BNE LEA85                   ; EA6F
LEA71:
    LDA NMIFlag                 ; EA71
    AND #$08                    ; EA73
    BNE LEA8A                   ; EA75
    LDA NMIFlag                 ; EA77
    ORA #$08                    ; EA79
    STA NMIFlag                 ; EA7B
    LDA ObjHitClass,X           ; EA7D
    ORA #$80                    ; EA80
    STA ObjHitClass,X           ; EA82
LEA85:
    LDA ($04),Y                 ; EA85
    STA ObjFrame,X              ; EA87
LEA8A:
    LDA EVTConvert,X            ; EA8A
    AND #$10                    ; EA8D
    BNE LEAB1                   ; EA8F
    LDA ObjAnimTick,X           ; EA91
    CLC                         ; EA94
    ADC #$01                    ; EA95
    CMP ObjAnimTicks,X          ; EA97
    BCC LEAAE                   ; EA9A
    LDA ObjAnimFrame,X          ; EA9C
    CLC                         ; EA9F
    ADC #$01                    ; EAA0
    CMP ObjAnimFrames,X         ; EAA2
    BCC LEAA9                   ; EAA5
    LDA #$00                    ; EAA7
LEAA9:
    STA ObjAnimFrame,X          ; EAA9
    LDA #$00                    ; EAAC
LEAAE:
    STA ObjAnimTick,X           ; EAAE
LEAB1:
    RTS                         ; EAB1
EVTPosiFun:
    LDA EVTConvert,X            ; EAB2
    AND #$20                    ; EAB5
    BNE LEAC8                   ; EAB7
    LDA EVTSpeed,X              ; EAB9
    AND #$7F                    ; EABC
    AND FrameCounter            ; EABE
    BNE LEAC8                   ; EAC0
    JSR MoveObjectY             ; EAC2
    JSR MoveObjectX             ; EAC5
LEAC8:
    RTS                         ; EAC8
MoveObjectY:
    LDA ObjFlags,X              ; EAC9
    AND #$10                    ; EACC
    BNE LEB36                   ; EACE
    LDA ObjAccelYFrac,X         ; EAD0
    CLC                         ; EAD3
    ADC ObjSpeedYFrac,X         ; EAD4
    STA ObjSpeedYFrac,X         ; EAD7
    LDA ObjSpeedYLo,X           ; EADA
    ADC ObjAccelYLo,X           ; EADD
    STA ObjSpeedYLo,X           ; EAE0
    LDA ObjSpeedYHi,X           ; EAE3
    ADC ObjAccelYHi,X           ; EAE6
    STA ObjSpeedYHi,X           ; EAE9
    LDA ObjYFrac,X              ; EAEC
    CLC                         ; EAEF
    ADC ObjSpeedYFrac,X         ; EAF0
    STA ObjYFrac,X              ; EAF3
    LDA ObjSpeedYLo,X           ; EAF6
    ADC #$00                    ; EAF9
    STA ObjStepYLo,X            ; EAFB
    LDA ObjSpeedYHi,X           ; EAFE
    ADC #$00                    ; EB01
    STA ObjStepYHi,X            ; EB03
    LDA ObjFlags,X              ; EB06
    AND #$04                    ; EB09
    BEQ LEB22                   ; EB0B
    LDA ObjStepYLo,X            ; EB0D
    EOR #$FF                    ; EB10
    CLC                         ; EB12
    ADC #$01                    ; EB13
    STA ObjStepYLo,X            ; EB15
    LDA ObjStepYHi,X            ; EB18
    EOR #$FF                    ; EB1B
    ADC #$00                    ; EB1D
    STA ObjStepYHi,X            ; EB1F
LEB22:
    LDA EVTYPosiL,X             ; EB22
    CLC                         ; EB25
    ADC ObjStepYLo,X            ; EB26
    STA EVTYPosiL,X             ; EB29
    LDA ObjYHi,X                ; EB2C
    ADC ObjStepYHi,X            ; EB2F
    STA ObjYHi,X                ; EB32
    RTS                         ; EB35
LEB36:
    LDA ObjYFrac,X              ; EB36
    CLC                         ; EB39
    ADC ObjSpeedYFrac,X         ; EB3A
    STA ObjYFrac,X              ; EB3D
    LDA ObjSpeedYLo,X           ; EB40
    ADC #$00                    ; EB43
    STA ObjStepYLo,X            ; EB45
    STA ObjSpeedYLo,X           ; EB48
    LDA ObjSpeedYHi,X           ; EB4B
    ADC #$00                    ; EB4E
    STA ObjStepYHi,X            ; EB50
    STA ObjSpeedYHi,X           ; EB53
    LDA ObjFlags,X              ; EB56
    AND #$04                    ; EB59
    BEQ LEB72                   ; EB5B
    LDA ObjStepYLo,X            ; EB5D
    EOR #$FF                    ; EB60
    CLC                         ; EB62
    ADC #$01                    ; EB63
    STA ObjStepYLo,X            ; EB65
    LDA ObjStepYHi,X            ; EB68
    EOR #$FF                    ; EB6B
    ADC #$00                    ; EB6D
    STA ObjStepYHi,X            ; EB6F
LEB72:
    LDA EVTYPosiL,X             ; EB72
    CLC                         ; EB75
    ADC ObjStepYLo,X            ; EB76
    STA EVTYPosiL,X             ; EB79
    LDA ObjYHi,X                ; EB7C
    ADC ObjStepYHi,X            ; EB7F
    STA ObjYHi,X                ; EB82
    RTS                         ; EB85
MoveObjectX:
    LDA ObjFlags,X              ; EB86
    AND #$08                    ; EB89
    BNE LEBF3                   ; EB8B
    LDA ObjAccelXFrac,X         ; EB8D
    CLC                         ; EB90
    ADC ObjSpeedXFrac,X         ; EB91
    STA ObjSpeedXFrac,X         ; EB94
    LDA ObjSpeedXLo,X           ; EB97
    ADC ObjAccelXLo,X           ; EB9A
    STA ObjSpeedXLo,X           ; EB9D
    LDA ObjSpeedXHi,X           ; EBA0
    ADC ObjAccelXHi,X           ; EBA3
    STA ObjSpeedXHi,X           ; EBA6
    LDA ObjXFrac,X              ; EBA9
    CLC                         ; EBAC
    ADC ObjSpeedXFrac,X         ; EBAD
    STA ObjXFrac,X              ; EBB0
    LDA ObjSpeedXLo,X           ; EBB3
    ADC #$00                    ; EBB6
    STA ObjStepXLo,X            ; EBB8
    LDA ObjSpeedXHi,X           ; EBBB
    ADC #$00                    ; EBBE
    STA ObjStepXHi,X            ; EBC0
    LDA ObjFlags,X              ; EBC3
    AND #$02                    ; EBC6
    BEQ LEBDF                   ; EBC8
    LDA ObjStepXLo,X            ; EBCA
    EOR #$FF                    ; EBCD
    CLC                         ; EBCF
    ADC #$01                    ; EBD0
    STA ObjStepXLo,X            ; EBD2
    LDA ObjStepXHi,X            ; EBD5
    EOR #$FF                    ; EBD8
    ADC #$00                    ; EBDA
    STA ObjStepXHi,X            ; EBDC
LEBDF:
    LDA EVTXPosiL,X             ; EBDF
    CLC                         ; EBE2
    ADC ObjStepXLo,X            ; EBE3
    STA EVTXPosiL,X             ; EBE6
    LDA ObjXHi,X                ; EBE9
    ADC ObjStepXHi,X            ; EBEC
    STA ObjXHi,X                ; EBEF
    RTS                         ; EBF2
LEBF3:
    LDA ObjXFrac,X              ; EBF3
    CLC                         ; EBF6
    ADC ObjSpeedXFrac,X         ; EBF7
    STA ObjXFrac,X              ; EBFA
    LDA ObjSpeedXLo,X           ; EBFD
    ADC #$00                    ; EC00
    STA ObjStepXLo,X            ; EC02
    STA ObjSpeedXLo,X           ; EC05
    LDA ObjSpeedXHi,X           ; EC08
    ADC #$00                    ; EC0B
    STA ObjStepXHi,X            ; EC0D
    STA ObjSpeedXHi,X           ; EC10
    LDA ObjFlags,X              ; EC13
    AND #$02                    ; EC16
    BEQ LEC2F                   ; EC18
    LDA ObjStepXLo,X            ; EC1A
    EOR #$FF                    ; EC1D
    CLC                         ; EC1F
    ADC #$01                    ; EC20
    STA ObjStepXLo,X            ; EC22
    LDA ObjStepXHi,X            ; EC25
    EOR #$FF                    ; EC28
    ADC #$00                    ; EC2A
    STA ObjStepXHi,X            ; EC2C
LEC2F:
    LDA EVTXPosiL,X             ; EC2F
    CLC                         ; EC32
    ADC ObjStepXLo,X            ; EC33
    STA EVTXPosiL,X             ; EC36
    LDA ObjXHi,X                ; EC39
    ADC ObjStepXHi,X            ; EC3C
    STA ObjXHi,X                ; EC3F
    RTS                         ; EC42
    LDA #$00                    ; EC43
    STA ObjAccelYFrac,X         ; EC45
    STA ObjAccelYLo,X           ; EC48
    STA ObjAccelYHi,X           ; EC4B
    RTS                         ; EC4E
    LDA #$00                    ; EC4F
    STA ObjAccelXFrac,X         ; EC51
    STA ObjAccelXLo,X           ; EC54
    STA ObjAccelXHi,X           ; EC57
    RTS                         ; EC5A
; data region $27EC5B-$27EC61 (unused): never-run code from $EC5B (after the RTS at $EC5A): JSR $EC43, JSR $EC43, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $EC5B, and no decoded code branches into it
    .byte $20,$43,$EC,$20,$43,$EC,$60
StopObjectY:
    LDA #$00                    ; EC62
    STA ObjSpeedYFrac,X         ; EC64
    STA ObjSpeedYLo,X           ; EC67
    STA ObjSpeedYHi,X           ; EC6A
    RTS                         ; EC6D
StopObjectX:
    LDA #$00                    ; EC6E
    STA ObjSpeedXFrac,X         ; EC70
    STA ObjSpeedXLo,X           ; EC73
    STA ObjSpeedXHi,X           ; EC76
    RTS                         ; EC79
; data region $27EC7A-$27EC8B (unused): never-run code from $EC7A (after the RTS at $EC79): JSR $EC62, JSR $EC62, RTS, LDA $0840,X, SEC, SBC $0AF0,X, STA $0840,X, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives its entry points $EC7A, $EC81 (the instructions after each RTS/JMP) other than JSRs in never-run code at $EC97, and no decoded code branches into it
    .byte $20,$62,$EC,$20,$62,$EC,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40
    .byte $08,$60
    LDA EVTXPosiL,X             ; EC8C
    SEC                         ; EC8F
    SBC ObjStepXLo,X            ; EC90
    STA EVTXPosiL,X             ; EC93
    RTS                         ; EC96
; data region $27EC97-$27EC9D (unused): never-run code from $EC97 (after the RTS at $EC96): JSR $EC81, JSR $EC8C, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $EC97, and no decoded code branches into it
    .byte $20,$81,$EC,$20,$8C,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; EC9E
    STA ObjSpeedYHi,X           ; ECA0
    LDA ($04),Y                 ; ECA3
    STA ObjSpeedYFrac,X         ; ECA5
    INY                         ; ECA8
    LDA ($04),Y                 ; ECA9
    STA ObjSpeedYLo,X           ; ECAB
    BPL LECB5                   ; ECAE
    LDA #$FF                    ; ECB0
    STA ObjSpeedYHi,X           ; ECB2
LECB5:
    INY                         ; ECB5
    LDA #$00                    ; ECB6
    STA ObjSpeedXHi,X           ; ECB8
    LDA ($04),Y                 ; ECBB
    STA ObjSpeedXFrac,X         ; ECBD
    INY                         ; ECC0
    LDA ($04),Y                 ; ECC1
    STA ObjSpeedXLo,X           ; ECC3
    BPL LECCD                   ; ECC6
    LDA #$FF                    ; ECC8
    STA ObjSpeedXHi,X           ; ECCA
LECCD:
    INY                         ; ECCD
    RTS                         ; ECCE
ClearAllObjects:
    LDX #$00                    ; ECCF
LECD1:
    JSR ClearObject             ; ECD1
    INX                         ; ECD4
    CPX #$10                    ; ECD5
    BNE LECD1                   ; ECD7
    JSR ClrACTFun               ; ECD9
    LDX #$00                    ; ECDC
LECDE:
    LDA #$FF                    ; ECDE
    STA OAMSprites+1,X          ; ECE0
    TXA                         ; ECE3
    CLC                         ; ECE4
    ADC #$04                    ; ECE5
    TAX                         ; ECE7
    BNE LECDE                   ; ECE8
    RTS                         ; ECEA
; data region $27ECEB-$27ECEB (unused): bank 13F $ECEB: the opcode of STA $04 that begins the never-run library routine in the next line (A * 4 + $C001 into $04/$05, JSR $EC9E; it starts on the byte after the RTS at $ECEA); no operand, word or immediate pair in banks 138-13F gives $ECEB. Its only read flag is the dummy read after that RTS
    .byte $85
; data region $27ECEC-$27ED0B (unused): never-run code inside a routine whose bytes before $ECEC are identified: (operand of STA $04), LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, CLC, ADC #$01, STA $04, LDA $05, ADC #$C0, STA $05, LDY #$00, JSR $EC9E, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives an address in it, and no decoded code branches into it
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $69,$01,$85,$04,$A5,$05,$69,$C0,$85,$05,$A0,$00,$20,$9E,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED0C
    STA $06                     ; ED0E
    LDA #$01                    ; ED10
    STA $07                     ; ED12
    JSR SpawnObject             ; ED14
    RTS                         ; ED17
SpawnObjectSlots1to3:
    LDA #$01                    ; ED18
    STA $06                     ; ED1A
    LDA #$04                    ; ED1C
    STA $07                     ; ED1E
    JSR SpawnObject             ; ED20
    RTS                         ; ED23
SpawnObjectSlot4:
    LDA #$04                    ; ED24
    STA $06                     ; ED26
    LDA #$05                    ; ED28
    STA $07                     ; ED2A
    JSR SpawnObject             ; ED2C
    RTS                         ; ED2F
; data region $27ED30-$27ED30 (unused): bank 13F $ED30: the opcode of LDA #$05 that begins the never-run library routine in the next line (LDA #$05 / STA $06 / LDA #$0E / STA $07 / JSR $ED54 / RTS; it starts on the byte after the RTS at $ED2F); no operand, word or immediate pair in banks 138-13F gives $ED30. Its only read flag is the dummy read after that RTS
    .byte $A9
; data region $27ED31-$27ED47 (unused): never-run code inside a routine whose bytes before $ED31 are identified: (operand of LDA #$05), STA $06, LDA #$0E, STA $07, JSR $ED54, RTS, LDA #$0E, STA $06, LDA #$0F, STA $07, JSR $ED54, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $ED3C, and no decoded code branches into it
    .byte $05,$85,$06,$A9,$0E,$85,$07,$20,$54,$ED,$60,$A9,$0E,$85,$06,$A9
    .byte $0F,$85,$07,$20,$54,$ED,$60
SpawnObjectSlot15:
    LDA #$0F                    ; ED48
    STA $06                     ; ED4A
    LDA #$10                    ; ED4C
    STA $07                     ; ED4E
    JSR SpawnObject             ; ED50
    RTS                         ; ED53
SpawnObject:
    STX CurObjSlot              ; ED54
    LDX $06                     ; ED56
LED58:
    LDA EVTType,X               ; ED58
    CMP #$FF                    ; ED5B
    BNE LED66                   ; ED5D
    JSR InitObject              ; ED5F
    LDX CurObjSlot              ; ED62
    SEC                         ; ED64
    RTS                         ; ED65
LED66:
    INX                         ; ED66
    CPX $07                     ; ED67
    BNE LED58                   ; ED69
    LDX CurObjSlot              ; ED6B
    CLC                         ; ED6D
    RTS                         ; ED6E
InitObject:
    LDY #$00                    ; ED6F
    LDA ($04),Y                 ; ED71
    STA EVTType,X               ; ED73
    INY                         ; ED76
    LDA ($04),Y                 ; ED77
    STA EVTAction,X             ; ED79
    INY                         ; ED7C
    LDA ($04),Y                 ; ED7D
    STA ObjAnimSet,X            ; ED7F
    INY                         ; ED82
    LDA ($04),Y                 ; ED83
    STA EVTAngle,X              ; ED85
    INY                         ; ED88
    LDA ($04),Y                 ; ED89
    STA EVTYPosiL,X             ; ED8B
    INY                         ; ED8E
    LDA ($04),Y                 ; ED8F
    STA ObjYHi,X                ; ED91
    INY                         ; ED94
    LDA ($04),Y                 ; ED95
    STA EVTXPosiL,X             ; ED97
    INY                         ; ED9A
    LDA ($04),Y                 ; ED9B
    STA ObjXHi,X                ; ED9D
    INY                         ; EDA0
    LDA ($04),Y                 ; EDA1
    STA ObjHitClass,X           ; EDA3
    INY                         ; EDA6
    LDA ($04),Y                 ; EDA7
    STA ObjFlags,X              ; EDA9
    INY                         ; EDAC
    LDA ($04),Y                 ; EDAD
    STA ObjHealth,X             ; EDAF
    INY                         ; EDB2
    LDA ($04),Y                 ; EDB3
    STA ObjDamage,X             ; EDB5
    INY                         ; EDB8
    LDA ($04),Y                 ; EDB9
    STA EVTPROBank,X            ; EDBB
    INY                         ; EDBE
    LDA ($04),Y                 ; EDBF
    STA ObjFrameBank,X          ; EDC1
    INY                         ; EDC4
    LDA ($04),Y                 ; EDC5
    AND #$F0                    ; EDC7
    ASL A                       ; EDC9
    STA ObjSpriteAttr,X         ; EDCA
    LDA ($04),Y                 ; EDCD
    AND #$08                    ; EDCF
    ORA ObjSpriteAttr,X         ; EDD1
    ORA #$01                    ; EDD4
    STA ObjSpriteAttr,X         ; EDD6
    INY                         ; EDD9
    LDA ($04),Y                 ; EDDA
    STA ObjInitByte15,X         ; EDDC
    LDA CurObjSlot              ; EDDF
    STA EVTParent,X             ; EDE1
    LDA #$80                    ; EDE4
    STA EVTConvert,X            ; EDE6
    RTS                         ; EDE9
CheckAnimLastTick:
; Z set when object X is on the last frame ($08F0+1 = $0900) and the last tick of it ($08D0+1 = $08E0)
    LDA ObjAnimFrame,X          ; EDEA
    CLC                         ; EDED
    ADC #$01                    ; EDEE
    CMP ObjAnimFrames,X         ; EDF0
    BNE LEDFE                   ; EDF3
    LDA ObjAnimTick,X           ; EDF5
    CLC                         ; EDF8
    ADC #$01                    ; EDF9
    CMP ObjAnimTicks,X          ; EDFB
LEDFE:
    RTS                         ; EDFE
; data region $27EDFF-$27EDFF (unused): bank 13F $EDFF: the opcode of LDA $0910,X that begins the never-run library routine in the next line (OR of the six speed bytes $0910-$0960 of object X, RTS; it starts on the byte after the RTS at $EDFE); no operand, word or immediate pair in banks 138-13F gives $EDFF. Its only read flag is the dummy read after that RTS
    .byte $BD
; data region $27EE00-$27EE11 (unused): never-run code inside a routine whose bytes before $EE00 are identified: (operand of LDA $0910,X), ORA $0920,X, ORA $0930,X, ORA $0940,X, ORA $0950,X, ORA $0960,X, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives an address in it, and no decoded code branches into it
    .byte $10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D,$60
    .byte $09,$60
EmptyRoutine:
; a lone RTS; called before every SpawnObject wrapper call of the game and of the map records
    RTS                         ; EE12
; data region $27EE13-$27EE13 (unused): bank 13F $EE13: the opcode of LDA $0840,X that begins the never-run library routine in the next line (the position of object X to $12-$15, RTS; it starts on the byte after the RTS at $EE12); no operand, word or immediate pair in banks 138-13F gives $EE13. Its only read flag is the dummy read after that RTS
    .byte $BD
; data region $27EE14-$27EE27 (unused): never-run code inside a routine whose bytes before $EE14 are identified: (operand of LDA $0840,X), STA $12, LDA $0850,X, STA $13, LDA $0870,X, STA $14, LDA $0880,X, STA $15, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives an address in it, and no decoded code branches into it
    .byte $40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD,$80
    .byte $08,$85,$15,$60
    STA $0F                     ; EE28
    AND #$80                    ; EE2A
    BEQ LEE30                   ; EE2C
    LDA #$FF                    ; EE2E
LEE30:
    STA $0E                     ; EE30
    LDA ObjFlags,X              ; EE32
    AND #$80                    ; EE35
    CMP #$80                    ; EE37
    LDA ObjHitBottom,X          ; EE39
    BCC LEE41                   ; EE3C
    LDA ObjHitTop,X             ; EE3E
LEE41:
    CLC                         ; EE41
    ADC EVTYPosiL,X             ; EE42
    STA HitCenterY              ; EE45
    LDA ObjYHi,X                ; EE47
    ADC #$00                    ; EE4A
    STA HitCenterY+1            ; EE4C
    LDA HitCenterY              ; EE4E
    CLC                         ; EE50
    ADC $0F                     ; EE51
    STA HitCenterY              ; EE53
    LDA HitCenterY+1            ; EE55
    ADC $0E                     ; EE57
    STA HitCenterY+1            ; EE59
    LDA EVTXPosiL,X             ; EE5B
    STA HitCenterX              ; EE5E
    LDA ObjXHi,X                ; EE60
    STA HitCenterX+1            ; EE63
    RTS                         ; EE65
    LDA ObjFlags,X              ; EE66
    AND #$80                    ; EE69
    CMP #$80                    ; EE6B
    LDA ObjHitTop,X             ; EE6D
    BCC LEE75                   ; EE70
    LDA ObjHitBottom,X          ; EE72
LEE75:
    STA $0F                     ; EE75
    LDA EVTYPosiL,X             ; EE77
    SEC                         ; EE7A
    SBC $0F                     ; EE7B
    STA HitCenterY              ; EE7D
    LDA ObjYHi,X                ; EE7F
    SBC #$00                    ; EE82
    STA HitCenterY+1            ; EE84
    LDA EVTXPosiL,X             ; EE86
    STA HitCenterX              ; EE89
    LDA ObjXHi,X                ; EE8B
    STA HitCenterX+1            ; EE8E
    RTS                         ; EE90
; data region $27EE91-$27EE98 (unused): never-run code from $EE91 (after the RTS at $EE90): LDA $0840,X, STA $12, LDA $0850,X (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $EE91, and no decoded code branches into it
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; EEB7
; data region $27EEB8-$27EEBF (unused): never-run code from $EEB8 (after the RTS at $EEB7): LDA $0840,X, STA $12, LDA $0850,X (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $EEB8, and no decoded code branches into it
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA ObjFlags,X              ; EEE3
    AND #$80                    ; EEE6
    CMP #$80                    ; EEE8
    LDA ObjHitBottom,X          ; EEEA
    BCC LEEF2                   ; EEED
    LDA ObjHitTop,X             ; EEEF
LEEF2:
    CLC                         ; EEF2
    ADC EVTYPosiL,X             ; EEF3
    STA HitCenterY              ; EEF6
    LDA ObjYHi,X                ; EEF8
    ADC #$00                    ; EEFB
    STA HitCenterY+1            ; EEFD
    LDA ObjFlags,X              ; EEFF
    AND #$40                    ; EF02
    CMP #$40                    ; EF04
    LDA ObjHitRight,X           ; EF06
    BCC LEF0E                   ; EF09
    LDA ObjHitLeft,X            ; EF0B
LEF0E:
    CLC                         ; EF0E
    ADC EVTXPosiL,X             ; EF0F
    STA HitCenterX              ; EF12
    LDA ObjXHi,X                ; EF14
    ADC #$00                    ; EF17
    STA HitCenterX+1            ; EF19
    RTS                         ; EF1B
    LDA ObjFlags,X              ; EF1C
    AND #$80                    ; EF1F
    CMP #$80                    ; EF21
    LDA ObjHitBottom,X          ; EF23
    BCC LEF2B                   ; EF26
    LDA ObjHitTop,X             ; EF28
LEF2B:
    CLC                         ; EF2B
    ADC EVTYPosiL,X             ; EF2C
    STA HitCenterY              ; EF2F
    LDA ObjYHi,X                ; EF31
    ADC #$00                    ; EF34
    STA HitCenterY+1            ; EF36
    LDA ObjFlags,X              ; EF38
    AND #$40                    ; EF3B
    CMP #$40                    ; EF3D
    LDA ObjHitLeft,X            ; EF3F
    BCC LEF47                   ; EF42
    LDA ObjHitRight,X           ; EF44
LEF47:
    STA $0F                     ; EF47
    LDA EVTXPosiL,X             ; EF49
    SEC                         ; EF4C
    SBC $0F                     ; EF4D
    STA HitCenterX              ; EF4F
    LDA ObjXHi,X                ; EF51
    SBC #$00                    ; EF54
    STA HitCenterX+1            ; EF56
    RTS                         ; EF58
    LDA ObjFlags,X              ; EF59
    AND #$80                    ; EF5C
    CMP #$80                    ; EF5E
    LDA ObjHitTop,X             ; EF60
    BCC LEF68                   ; EF63
    LDA ObjHitBottom,X          ; EF65
LEF68:
    STA $0F                     ; EF68
    LDA EVTYPosiL,X             ; EF6A
    SEC                         ; EF6D
    SBC $0F                     ; EF6E
    STA HitCenterY              ; EF70
    LDA ObjYHi,X                ; EF72
    SBC #$00                    ; EF75
    STA HitCenterY+1            ; EF77
    LDA ObjFlags,X              ; EF79
    AND #$40                    ; EF7C
    CMP #$40                    ; EF7E
    LDA ObjHitRight,X           ; EF80
    BCC LEF88                   ; EF83
    LDA ObjHitLeft,X            ; EF85
LEF88:
    CLC                         ; EF88
    ADC EVTXPosiL,X             ; EF89
    STA HitCenterX              ; EF8C
    LDA ObjXHi,X                ; EF8E
    ADC #$00                    ; EF91
    STA HitCenterX+1            ; EF93
    RTS                         ; EF95
    LDA ObjFlags,X              ; EF96
    AND #$80                    ; EF99
    CMP #$80                    ; EF9B
    LDA ObjHitTop,X             ; EF9D
    BCC LEFA5                   ; EFA0
    LDA ObjHitBottom,X          ; EFA2
LEFA5:
    STA $0F                     ; EFA5
    LDA EVTYPosiL,X             ; EFA7
    SEC                         ; EFAA
    SBC $0F                     ; EFAB
    STA HitCenterY              ; EFAD
    LDA ObjYHi,X                ; EFAF
    SBC #$00                    ; EFB2
    STA HitCenterY+1            ; EFB4
    LDA ObjFlags,X              ; EFB6
    AND #$40                    ; EFB9
    CMP #$40                    ; EFBB
    LDA ObjHitLeft,X            ; EFBD
    BCC LEFC5                   ; EFC0
    LDA ObjHitRight,X           ; EFC2
LEFC5:
    STA $0F                     ; EFC5
    LDA EVTXPosiL,X             ; EFC7
    SEC                         ; EFCA
    SBC $0F                     ; EFCB
    STA HitCenterX              ; EFCD
    LDA ObjXHi,X                ; EFCF
    SBC #$00                    ; EFD2
    STA HitCenterX+1            ; EFD4
    RTS                         ; EFD6
; data region $27EFD7-$27EFE1 (unused): never-run code from $EFD7 (after the RTS at $EFD6): LDA #$00, STA $0E, JSR $EFE4, BCS $EFE3, JSR $F0E2 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $EFD7 other than JSRs in never-run code at $DE74, $DE85, $DE96, $F25E, $F277, $F29C, $F2C1, $F2E6, $F30B, $F32E, $F340, $F39D, $F3B3, and no decoded code branches into it
    .byte $A9,$00,$85,$0E,$20,$E4,$EF,$B0,$03,$20,$E2,$F0,$60
    LDA ObjClearMark,X          ; EFE4
    CMP #$FF                    ; EFE7
    BNE LEFED                   ; EFE9
    CLC                         ; EFEB
    RTS                         ; EFEC
LEFED:
    TAY                         ; EFED
    LDA ObjHitClass,Y           ; EFEE
    AND #$30                    ; EFF1
    BNE LEFF7                   ; EFF3
    CLC                         ; EFF5
    RTS                         ; EFF6
LEFF7:
    LDA ObjFlags,Y              ; EFF7
    AND #$80                    ; EFFA
    CMP #$80                    ; EFFC
    LDA ObjHitBottom2,Y         ; EFFE
    BCC LF006                   ; F001
    LDA ObjHitTop2,Y            ; F003
LF006:
    CLC                         ; F006
    ADC EVTYPosiL,Y             ; F007
    CLC                         ; F00A
    SBC HitCenterY+1            ; F00B
    BCS LF011                   ; F00D
    CLC                         ; F00F
    RTS                         ; F010
LF011:
    LDA ObjFlags,Y              ; F011
    AND #$80                    ; F014
    CMP #$80                    ; F016
    LDA ObjHitTop2,Y            ; F018
    BCC LF020                   ; F01B
    LDA ObjHitBottom2,Y         ; F01D
LF020:
    EOR #$FF                    ; F020
    CLC                         ; F022
    ADC #$01                    ; F023
    CLC                         ; F025
    ADC EVTYPosiL,Y             ; F026
    SEC                         ; F029
    SBC HitCenterY+1            ; F02A
    BCC LF030                   ; F02C
    CLC                         ; F02E
    RTS                         ; F02F
LF030:
    EOR #$FF                    ; F030
    CLC                         ; F032
    ADC #$01                    ; F033
    LSR A                       ; F035
    LSR A                       ; F036
    LSR A                       ; F037
    STA $07                     ; F038
    LDA ObjFlags,Y              ; F03A
    AND #$40                    ; F03D
    CMP #$40                    ; F03F
    LDA ObjHitRight2,Y          ; F041
    BCC LF049                   ; F044
    LDA ObjHitLeft2,Y           ; F046
LF049:
    CLC                         ; F049
    ADC EVTXPosiL,Y             ; F04A
    CLC                         ; F04D
    SBC HitCenterY              ; F04E
    BCS LF054                   ; F050
    CLC                         ; F052
    RTS                         ; F053
LF054:
    LDA ObjFlags,Y              ; F054
    AND #$40                    ; F057
    CMP #$40                    ; F059
    LDA ObjHitLeft2,Y           ; F05B
    BCC LF063                   ; F05E
    LDA ObjHitBottom2,Y         ; F060
LF063:
    EOR #$FF                    ; F063
    CLC                         ; F065
    ADC #$01                    ; F066
    CLC                         ; F068
    ADC EVTXPosiL,Y             ; F069
    SEC                         ; F06C
    SBC HitCenterY              ; F06D
    BCC LF073                   ; F06F
    CLC                         ; F071
    RTS                         ; F072
LF073:
    EOR #$FF                    ; F073
    CLC                         ; F075
    ADC #$01                    ; F076
    LSR A                       ; F078
    LSR A                       ; F079
    LSR A                       ; F07A
    STA $06                     ; F07B
    LDA ObjHitTop2,Y            ; F07D
    CLC                         ; F080
    ADC ObjHitBottom2,Y         ; F081
    LSR A                       ; F084
    LSR A                       ; F085
    LSR A                       ; F086
    STA $0F                     ; F087
    LDA ObjFlags,Y              ; F089
    AND #$80                    ; F08C
    BEQ LF097                   ; F08E
    LDA $0F                     ; F090
    CLC                         ; F092
    SBC $07                     ; F093
    STA $07                     ; F095
LF097:
    LDA ObjHitLeft2,Y           ; F097
    CLC                         ; F09A
    ADC ObjHitRight2,Y          ; F09B
    LSR A                       ; F09E
    LSR A                       ; F09F
    LSR A                       ; F0A0
    STA $0E                     ; F0A1
    LDA ObjFlags,Y              ; F0A3
    AND #$40                    ; F0A6
    BEQ LF0B1                   ; F0A8
    LDA $0E                     ; F0AA
    CLC                         ; F0AC
    SBC $06                     ; F0AD
    STA $06                     ; F0AF
LF0B1:
    LDA $07                     ; F0B1
    BEQ LF0C0                   ; F0B3
    LDA $06                     ; F0B5
    CLC                         ; F0B7
    ADC $0E                     ; F0B8
    STA $06                     ; F0BA
    DEC $07                     ; F0BC
    BNE LF0B1                   ; F0BE
LF0C0:
    LDA EVTPROBank,Y            ; F0C0
    STA Addr8000Bank            ; F0C3
    JSR MapRom8000              ; F0C5
    LDA ObjDataPtrLo,Y          ; F0C8
    STA $04                     ; F0CB
    LDA ObjDataPtrHi,Y          ; F0CD
    STA $05                     ; F0D0
    LDY $06                     ; F0D2
    LDA ($04),Y                 ; F0D4
    STA $0E                     ; F0D6
    LDA EVTPROBank,X            ; F0D8
    STA Addr8000Bank            ; F0DB
    JSR MapRom8000              ; F0DD
    SEC                         ; F0E0
    RTS                         ; F0E1
    LDA MapBank                 ; F0E2
    STA Addr8000Bank            ; F0E4
    JSR MapRom8000              ; F0E6
    LDA HitCenterY+1            ; F0E9
    STA $00                     ; F0EB
    LDA MapWidth                ; F0ED
    STA $01                     ; F0EF
    JSR Multiply8x8             ; F0F1
    LDA $02                     ; F0F4
    CLC                         ; F0F6
    ADC HitCenterX+1            ; F0F7
    ASL A                       ; F0F9
    TAY                         ; F0FA
    LDA (MapHeaderWord78),Y     ; F0FB
    STA $04                     ; F0FD
    INY                         ; F0FF
    LDA (MapHeaderWord78),Y     ; F100
    STA $05                     ; F102
    LDA HitCenterY              ; F104
    AND #$F0                    ; F106
    STA $0F                     ; F108
    LDA HitCenterX              ; F10A
    LSR A                       ; F10C
    LSR A                       ; F10D
    LSR A                       ; F10E
    LSR A                       ; F10F
    CLC                         ; F110
    ADC $0F                     ; F111
    TAY                         ; F113
    LDA ($04),Y                 ; F114
    STA $04                     ; F116
    LDA #$00                    ; F118
    STA $05                     ; F11A
    ASL $04                     ; F11C
    ROL $05                     ; F11E
    ASL $04                     ; F120
    ROL $05                     ; F122
    LDA $04                     ; F124
    CLC                         ; F126
    ADC MapHeaderWord7C         ; F127
    STA $04                     ; F129
    LDA $05                     ; F12B
    ADC MapHeaderWord7C+1       ; F12D
    STA $05                     ; F12F
    LDA HitCenterY              ; F131
    AND #$08                    ; F133
    LSR A                       ; F135
    LSR A                       ; F136
    STA $0F                     ; F137
    LDA HitCenterX              ; F139
    AND #$08                    ; F13B
    LSR A                       ; F13D
    LSR A                       ; F13E
    LSR A                       ; F13F
    CLC                         ; F140
    ADC $0F                     ; F141
    TAY                         ; F143
    LDA ($04),Y                 ; F144
    STA $0E                     ; F146
    RTS                         ; F148
    LDA MapBank                 ; F149
    STA Addr8000Bank            ; F14B
    JSR MapRom8000              ; F14D
    LDA HitCenterY+1            ; F150
    STA $00                     ; F152
    LDA MapWidth                ; F154
    STA $01                     ; F156
    JSR Multiply8x8             ; F158
    LDA $02                     ; F15B
    CLC                         ; F15D
    ADC HitCenterX+1            ; F15E
    ASL A                       ; F160
    TAY                         ; F161
    LDA (MapScreenTable),Y      ; F162
    STA $04                     ; F164
    INY                         ; F166
    LDA (MapScreenTable),Y      ; F167
    STA $05                     ; F169
    LDA HitCenterY              ; F16B
    AND #$F0                    ; F16D
    STA $0F                     ; F16F
    LDA HitCenterX              ; F171
    LSR A                       ; F173
    LSR A                       ; F174
    LSR A                       ; F175
    LSR A                       ; F176
    CLC                         ; F177
    ADC $0F                     ; F178
    TAY                         ; F17A
    LDA ($04),Y                 ; F17B
    STA $0E                     ; F17D
    RTS                         ; F17F
    LDA MapBank                 ; F180
    STA Addr8000Bank            ; F182
    JSR MapRom8000              ; F184
    LDA HitCenterY+1            ; F187
    STA $00                     ; F189
    LDA MapWidth                ; F18B
    STA $01                     ; F18D
    JSR Multiply8x8             ; F18F
    LDA $02                     ; F192
    CLC                         ; F194
    ADC HitCenterX+1            ; F195
    ASL A                       ; F197
    TAY                         ; F198
    LDA (MapScreenTable),Y      ; F199
    STA $04                     ; F19B
    INY                         ; F19D
    LDA (MapScreenTable),Y      ; F19E
    STA $05                     ; F1A0
    LDA HitCenterY              ; F1A2
    AND #$F0                    ; F1A4
    STA $0F                     ; F1A6
    LDA HitCenterX              ; F1A8
    LSR A                       ; F1AA
    LSR A                       ; F1AB
    LSR A                       ; F1AC
    LSR A                       ; F1AD
    CLC                         ; F1AE
    ADC $0F                     ; F1AF
    TAY                         ; F1B1
    LDA ($04),Y                 ; F1B2
    STA $04                     ; F1B4
    STA $0F                     ; F1B6
    LDA #$00                    ; F1B8
    STA $05                     ; F1BA
    ASL $04                     ; F1BC
    ROL $05                     ; F1BE
    ASL $04                     ; F1C0
    ROL $05                     ; F1C2
    LDA $04                     ; F1C4
    CLC                         ; F1C6
    ADC $0F                     ; F1C7
    STA $04                     ; F1C9
    LDA $05                     ; F1CB
    ADC #$00                    ; F1CD
    STA $05                     ; F1CF
    LDA $04                     ; F1D1
    CLC                         ; F1D3
    ADC MapMetatileTable        ; F1D4
    STA $04                     ; F1D6
    LDA $05                     ; F1D8
    ADC MapMetatileTable+1      ; F1DA
    STA $05                     ; F1DC
    LDA HitCenterY              ; F1DE
    AND #$08                    ; F1E0
    LSR A                       ; F1E2
    LSR A                       ; F1E3
    STA $0F                     ; F1E4
    LDA HitCenterX              ; F1E6
    AND #$08                    ; F1E8
    LSR A                       ; F1EA
    LSR A                       ; F1EB
    LSR A                       ; F1EC
    CLC                         ; F1ED
    ADC $0F                     ; F1EE
    TAY                         ; F1F0
    LDA ($04),Y                 ; F1F1
    STA $0E                     ; F1F3
    RTS                         ; F1F5
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; F1F6
    STA $0F                     ; F1F8
    LDA HitCenterY              ; F1FA
    CLC                         ; F1FC
    ADC ScrollY                 ; F1FD
    SEC                         ; F1FF
    SBC CameraY                 ; F200
    LSR A                       ; F202
    LSR A                       ; F203
    LSR A                       ; F204
    STA HitCenterY              ; F205
    LDA HitCenterX              ; F207
    CLC                         ; F209
    ADC ScrollX                 ; F20A
    SEC                         ; F20C
    SBC CameraX                 ; F20D
    LSR A                       ; F20F
    LSR A                       ; F210
    LSR A                       ; F211
    STA HitCenterX              ; F212
    LDA #$00                    ; F214
    STA HitCenterY+1            ; F216
    ASL HitCenterY              ; F218
    ROL HitCenterY+1            ; F21A
    ASL HitCenterY              ; F21C
    ROL HitCenterY+1            ; F21E
    ASL HitCenterY              ; F220
    ROL HitCenterY+1            ; F222
    ASL HitCenterY              ; F224
    ROL HitCenterY+1            ; F226
    ASL HitCenterY              ; F228
    ROL HitCenterY+1            ; F22A
    LDA HitCenterY              ; F22C
    CLC                         ; F22E
    ADC HitCenterX              ; F22F
    STA HitCenterY              ; F231
    LDA HitCenterY+1            ; F233
    CLC                         ; F235
    ADC #$20                    ; F236
    STA HitCenterY+1            ; F238
    LDX VramQueueWrite          ; F23A
    LDA HitCenterY+1            ; F23C
    STA VramQueue,X             ; F23E
    INX                         ; F241
    LDA HitCenterY              ; F242
    STA VramQueue,X             ; F244
    INX                         ; F247
    LDA #$00                    ; F248
    ORA #$40                    ; F24A
    STA VramQueue,X             ; F24C
    INX                         ; F24F
    LDA $0F                     ; F250
    STA VramQueue,X             ; F252
    INX                         ; F255
    STX VramQueueWrite          ; F256
    RTS                         ; F258
; data region $27F259-$27F267 (unused): never-run code (after the RTS at $F258): LDA #0, JSR $EE28, JSR $EFD7, LDA $0E, AND #7, JSR JumpTableA; no JSR/JMP operand, word or immediate pair in banks 138-13F gives $F259
    .byte $A9,$00,$20,$28,$EE,$20,$D7,$EF,$A5,$0E,$29,$07,$20,$49,$E1
; data region $27F268-$27F271 (unused): the five words after JSR JumpTableA at $F265 in the never-run routine $F259 ($F272, $F351, $F35B, $F35D, $F378), index $0E & 7
    .byte $72,$F2,$51,$F3,$5B,$F3,$5D,$F3,$78,$F3
; data region $27F272-$27F278 (unused): never-run code: entry 0 of the jump table $F268 (LDA #$F8, JSR $EE28, then JSR $EFD7 whose operand continues into the identified copy after it)
    .byte $A9,$F8,$20,$28,$EE,$20,$D7,$EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15
    .byte $BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69,$FF,$9D,$50
    .byte $08,$20
; data region $27F294-$27F29D (unused): never-run code inside a routine whose bytes before $F294 are identified: (operand of JSR $F35D), RTS, LDA #$F8, JSR $EE28, JSR $EFD7 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $F297, and no decoded code branches into it
    .byte $5D,$F3,$60,$A9,$F8,$20,$28,$EE,$20,$D7,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69
    .byte $FF,$9D,$50,$08,$20
; data region $27F2B9-$27F2C2 (unused): never-run code inside a routine whose bytes before $F2B9 are identified: (operand of JSR $F378), RTS, LDA #$08, JSR $EE28, JSR $EFD7 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $F2BC, and no decoded code branches into it
    .byte $78,$F3,$60,$A9,$08,$20,$28,$EE,$20,$D7,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $27F2DE-$27F2E7 (unused): never-run code inside a routine whose bytes before $F2DE are identified: (operand of JSR $F351), RTS, LDA #$08, JSR $EE28, JSR $EFD7 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $F2E1, and no decoded code branches into it
    .byte $51,$F3,$60,$A9,$08,$20,$28,$EE,$20,$D7,$EF,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $27F303-$27F30C (unused): never-run code inside a routine whose bytes before $F303 are identified: (operand of JSR $F35D), RTS, LDA #$08, JSR $EE28, JSR $EFD7 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $F306, and no decoded code branches into it
    .byte $5D,$F3,$60,$A9,$08,$20,$28,$EE,$20,$D7,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $27F328-$27F34D (unused): never-run code inside a routine whose bytes before $F328 are identified: (operand of JSR $F378), RTS, JSR $EEE3, JSR $EFD7, LDA $0E, AND #$07, CMP #$01, BNE $F33D, JSR $F351, RTS, JSR $EF1C, JSR $EFD7, LDA $0E, AND #$07, CMP #$01, BNE $F34F, JSR $F351 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives its entry points $F32B, $F33D (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $78,$F3,$60,$20,$E3,$EE,$20,$D7,$EF,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$51,$F3,$60,$20,$1C,$EF,$20,$D7,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$51,$F3,$60,$18,$60
    LDA EVTYPosiL,X             ; F351
    AND #$F8                    ; F354
    STA EVTYPosiL,X             ; F356
    SEC                         ; F359
    RTS                         ; F35A
    .byte $18,$60
    LDA EVTXPosiL,X             ; F35D
    AND #$07                    ; F360
    STA HitHalfWidth            ; F362
    LDA EVTYPosiL,X             ; F364
    AND #$F8                    ; F367
    STA $11                     ; F369
    LDA $11                     ; F36B
    CLC                         ; F36D
    ADC #$07                    ; F36E
    SEC                         ; F370
    SBC HitHalfWidth            ; F371
    STA EVTYPosiL,X             ; F373
    SEC                         ; F376
    RTS                         ; F377
    LDA EVTXPosiL,X             ; F378
    AND #$07                    ; F37B
    STA HitHalfWidth            ; F37D
    LDA EVTYPosiL,X             ; F37F
    AND #$F8                    ; F382
    STA $11                     ; F384
    LDA $11                     ; F386
    CLC                         ; F388
    ADC #$00                    ; F389
    CLC                         ; F38B
    ADC HitHalfWidth            ; F38C
    STA EVTYPosiL,X             ; F38E
    SEC                         ; F391
    RTS                         ; F392
; data region $27F393-$27F3C7 (unused): never-run code from $F393 (after the RTS at $F392): LDA $0B20,X, CMP #$80, BCS $F3B0, JSR $EEE3, JSR $EFD7, LDA $0E, AND #$07, CMP #$02, BNE $F3C6, JSR $EC8C, JSR $EC6E, SEC, RTS, JSR $EF1C, JSR $EFD7, LDA $0E, AND #$07, CMP #$02, BNE $F3C6, JSR $EC8C, JSR $EC6E, SEC, RTS, CLC, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives its entry points $F393, $F3B0, $F3C6 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $BD,$20,$0B,$C9,$80,$B0,$16,$20,$E3,$EE,$20,$D7,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$8C,$EC,$20,$6E,$EC,$38,$60,$20,$1C,$EF
    .byte $20,$D7,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$8C,$EC,$20,$6E
    .byte $EC,$38,$60,$18,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F3C8
    AND #$01                    ; F3CA
    BEQ LF3E1                   ; F3CC
    LDA PadHeld                 ; F3CE
    AND #$FD                    ; F3D0
    ORA #$01                    ; F3D2
    STA PadHeld                 ; F3D4
    LDA EVTConvert,X            ; F3D6
    AND #$FD                    ; F3D9
    ORA #$01                    ; F3DB
    STA EVTConvert,X            ; F3DD
    RTS                         ; F3E0
LF3E1:
    LDA PadHeld                 ; F3E1
    AND #$02                    ; F3E3
    BEQ LF3F9                   ; F3E5
    LDA PadHeld                 ; F3E7
    AND #$FD                    ; F3E9
    ORA #$01                    ; F3EB
    STA PadHeld                 ; F3ED
    LDA EVTConvert,X            ; F3EF
    AND #$FE                    ; F3F2
    ORA #$02                    ; F3F4
    STA EVTConvert,X            ; F3F6
LF3F9:
    RTS                         ; F3F9
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F3FA
    AND #$01                    ; F3FD
    BEQ LF414                   ; F3FF
    LDA EVTConvert,X            ; F401
    AND #$FE                    ; F404
    STA EVTConvert,X            ; F406
    LDA ObjFlags,X              ; F409
    AND #$BF                    ; F40C
    AND #$FD                    ; F40E
    STA ObjFlags,X              ; F410
    RTS                         ; F413
LF414:
    LDA EVTConvert,X            ; F414
    AND #$02                    ; F417
    BEQ LF42D                   ; F419
    LDA EVTConvert,X            ; F41B
    AND #$FD                    ; F41E
    STA EVTConvert,X            ; F420
    LDA ObjFlags,X              ; F423
    ORA #$40                    ; F426
    ORA #$02                    ; F428
    STA ObjFlags,X              ; F42A
LF42D:
    RTS                         ; F42D
; data region $27F42E-$27F47F (unused): never-run code from $F42E (after the RTS at $F42D): LDA $87, CMP #$80, BNE $F451, JSR $F452, LDA $0970,X, AND #$40, BEQ $F451, JSR $F480, JSR $F4B6, LDA $0AF0,X, STA $7E, LDA $0B20,X, STA $7F, JSR $F4EC, RTS, LDA $0B20,X, CMP #$80, BCS $F469, JSR $EEE3, LDA $12, CMP #$F8 ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives its entry points $F42E, $F452, $F469 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$52,$F4,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$80,$F4,$20,$B6,$F4,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$EC,$F4,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$E3,$EE,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$8C,$EC,$20,$6E,$EC,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$1C,$EF,$A5,$12,$C9,$08,$B0,$06,$20,$8C,$EC,$20,$6E
    .byte $EC,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepYLo,X            ; F480
    CMP #$80                    ; F483
    BCS LF49A                   ; F485
    LDA MapScrollFlags          ; F487
    AND #$04                    ; F489
    BEQ LF494                   ; F48B
    LDA EVTYPosiL,X             ; F48D
    CMP #$78                    ; F490
    BCS LF49A                   ; F492
LF494:
    LDA #$00                    ; F494
    STA ObjStepYLo,X            ; F496
    RTS                         ; F499
LF49A:
    LDA ObjStepYLo,X            ; F49A
    CMP #$80                    ; F49D
    BCC LF4B5                   ; F49F
    LDA MapScrollFlags          ; F4A1
    AND #$08                    ; F4A3
    BEQ LF4B0                   ; F4A5
    LDA EVTYPosiL,X             ; F4A7
    CMP #$78                    ; F4AA
    BEQ LF4B5                   ; F4AC
    BCC LF4B5                   ; F4AE
LF4B0:
    LDA #$00                    ; F4B0
    STA ObjStepYLo,X            ; F4B2
LF4B5:
    RTS                         ; F4B5
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F4B6
    CMP #$80                    ; F4B9
    BCS LF4D0                   ; F4BB
    LDA MapScrollFlags          ; F4BD
    AND #$01                    ; F4BF
    BEQ LF4CA                   ; F4C1
    LDA EVTXPosiL,X             ; F4C3
    CMP #$80                    ; F4C6
    BCS LF4D0                   ; F4C8
LF4CA:
    LDA #$00                    ; F4CA
    STA ObjStepXLo,X            ; F4CC
    RTS                         ; F4CF
LF4D0:
    LDA ObjStepXLo,X            ; F4D0
    CMP #$80                    ; F4D3
    BCC LF4EB                   ; F4D5
    LDA MapScrollFlags          ; F4D7
    AND #$02                    ; F4D9
    BEQ LF4E6                   ; F4DB
    LDA EVTXPosiL,X             ; F4DD
    CMP #$80                    ; F4E0
    BEQ LF4EB                   ; F4E2
    BCC LF4EB                   ; F4E4
LF4E6:
    LDA #$00                    ; F4E6
    STA ObjStepXLo,X            ; F4E8
LF4EB:
    RTS                         ; F4EB
; data region $27F4EC-$27F509 (unused): never-run code (after the RTS at $F4EB): LDA $80, AND #4, BEQ; if $0840,X - $7E is above $78 then $7E plus 1; LDA $80, AND #8, BEQ (its operand is identified); called only from the never-run routine $F42E (JSR $F4EC); no other JSR/JMP operand, word or immediate pair in banks 138-13F gives $F4EC
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F4EC
    AND #$04                    ; F4EE
    BEQ LF505                   ; F4F0
    LDA EVTYPosiL,X             ; F4F2
    SEC                         ; F4F5
    SBC MapSpeedY               ; F4F6
    CMP #$78                    ; F4F8
    BEQ LF505                   ; F4FA
    BCC LF505                   ; F4FC
    LDA MapSpeedY               ; F4FE
    CLC                         ; F500
    ADC #$01                    ; F501
    STA MapSpeedY               ; F503
LF505:
    LDA MapScrollFlags          ; F505
    AND #$08                    ; F507
    BEQ LF51C                   ; F509
; data region $27F50B-$27F568 (unused): never-run code inside a routine whose bytes before $F50B are identified: LDA $0840,X, SEC, SBC $7E, CMP #$78, BCS $F51C, LDA $7E, SEC, SBC #$01, STA $7E, LDA $80, AND #$04, BEQ $F535, LDA $0870,X, SEC, SBC $7F, CMP #$80, BEQ $F535, BCC $F535, LDA $7F, CLC, ADC #$01, STA $7F, LDA $80, AND #$02 ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $F54D, and no decoded code branches into it
    LDA EVTYPosiL,X             ; F50B
    SEC                         ; F50E
    SBC MapSpeedY               ; F50F
    CMP #$78                    ; F511
    BCS LF51C                   ; F513
    LDA MapSpeedY               ; F515
    SEC                         ; F517
    SBC #$01                    ; F518
    STA MapSpeedY               ; F51A
LF51C:
    LDA MapScrollFlags          ; F51C
    AND #$04                    ; F51E
    BEQ LF535                   ; F520
    LDA EVTXPosiL,X             ; F522
    SEC                         ; F525
    SBC MapSpeedX               ; F526
    CMP #$80                    ; F528
    BEQ LF535                   ; F52A
    BCC LF535                   ; F52C
    LDA MapSpeedX               ; F52E
    CLC                         ; F530
    ADC #$01                    ; F531
    STA MapSpeedX               ; F533
LF535:
    LDA MapScrollFlags          ; F535
    AND #$02                    ; F537
    BEQ LF54C                   ; F539
    LDA EVTXPosiL,X             ; F53B
    SEC                         ; F53E
    SBC MapSpeedX               ; F53F
    CMP #$80                    ; F541
    BCS LF54C                   ; F543
    LDA MapSpeedX               ; F545
    SEC                         ; F547
    SBC #$01                    ; F548
    STA MapSpeedX               ; F54A
LF54C:
    RTS                         ; F54C
    .byte $20,$6E,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9,$01
    .byte $9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$FA,$F3,$60
; data region $27F569-$27F591 (unused): never-run code from $F569 (after the RTS at $F568): LDA ObjSpeedYLo,X, AND #$80, BEQ $F599, LDA EVTYPosiL,X, SEC, SBC #$18, CMP #$08, BCS $F583, clear $0920,X/$0930,X, RTS; $F583 LDA $36, AND #$80, BNE $F591, clear $0920,X/$0930,X, RTS (as the source decodes it); no JSR/JMP operand, word or immediate pair for $F569 in banks 138-13F and no decoded code branches into it
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjSpeedYLo,X           ; F569
    AND #$80                    ; F56C
    BEQ LF599                   ; F56E
    LDA EVTYPosiL,X             ; F570
    SEC                         ; F573
    SBC #$18                    ; F574
    CMP #$08                    ; F576
    BCS LF583                   ; F578
    LDA #$00                    ; F57A
    STA ObjSpeedYLo,X           ; F57C
    STA ObjSpeedYHi,X           ; F57F
    RTS                         ; F582
LF583:
    LDA PadHeld                 ; F583
    AND #$80                    ; F585
    BNE LF591                   ; F587
    LDA #$00                    ; F589
    STA ObjSpeedYLo,X           ; F58B
    STA ObjSpeedYHi,X           ; F58E
LF591:
    RTS                         ; F591
; data region $27F592-$27F598 (unused): never-run code from $F592 (after the RTS at $F591): LDA $0920,X, AND #$80, BNE $F5A5 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $F592, and no decoded code branches into it
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF599:
; data region $27F599-$27F5A5 (unused): never-run code $F599-$F5A5 (the branch target of $F56E and $F597 in the never-run code before it): LDA $0920,X, CMP #$07, BCC $F5A5, LDA #$00, STA $0910,X, RTS; no JSR/JMP operand, word or immediate pair for $F599 in banks 138-13F
    LDA ObjSpeedYLo,X           ; F599
    CMP #$07                    ; F59C
    BCC LF5A5                   ; F59E
    LDA #$00                    ; F5A0
    STA ObjSpeedYFrac,X         ; F5A2
LF5A5:
    RTS                         ; F5A5
DrawObjects:
    LDA NMIFlag                 ; F5A6
    ORA #$20                    ; F5A8
    STA NMIFlag                 ; F5AA
    LDX #$00                    ; F5AC
    STX CurObjSlot              ; F5AE
LF5B0:
    LDX CurObjSlot              ; F5B0
    LDA EVTConvert,X            ; F5B2
    AND #$C0                    ; F5B5
    BEQ LF60A                   ; F5B7
    LDA ObjFrame,X              ; F5B9
    CMP #$FF                    ; F5BC
    BEQ LF60A                   ; F5BE
    LDA EVTSpeed,X              ; F5C0
    AND #$80                    ; F5C3
    BNE LF5E7                   ; F5C5
    LDA EVTYPosiL,X             ; F5C7
    SEC                         ; F5CA
    SBC CameraY                 ; F5CB
    STA EVTDispY,X              ; F5CD
    LDA ObjYHi,X                ; F5D0
    SBC CameraY+1               ; F5D3
    BNE LF60A                   ; F5D5
    LDA EVTXPosiL,X             ; F5D7
    SEC                         ; F5DA
    SBC CameraX                 ; F5DB
    STA EVTDispX,X              ; F5DD
    LDA ObjXHi,X                ; F5E0
    SBC CameraX+1               ; F5E3
    BNE LF60A                   ; F5E5
LF5E7:
    LDA EVTDispY,X              ; F5E7
    STA SpawnY                  ; F5EA
    LDA EVTDispX,X              ; F5ED
    STA SpawnX                  ; F5F0
    LDA ObjFlags,X              ; F5F3
    STA SpawnFlags              ; F5F6
    LDA ObjSpriteAttr,X         ; F5F9
    STA SpawnSpriteAttr         ; F5FC
    LDA ObjFrameBank,X          ; F5FF
    STA Addr8000Bank            ; F602
    JSR MapRom8000              ; F604
    JSR DrawObject              ; F607
LF60A:
    LDX CurObjSlot              ; F60A
    INX                         ; F60C
    STX CurObjSlot              ; F60D
    CPX #$10                    ; F60F
    BNE LF5B0                   ; F611
    LDA NMIFlag                 ; F613
    AND #$DF                    ; F615
    STA NMIFlag                 ; F617
    RTS                         ; F619
DrawObject:
    LDA ObjFrame,X              ; F61A
    ASL A                       ; F61D
    TAY                         ; F61E
    LDA B13C_9800,Y             ; F61F
    STA $04                     ; F622
    LDA B13C_9800+1,Y           ; F624
    STA $05                     ; F627
    BCC LF635                   ; F629
    LDA B13C_9900,Y             ; F62B
    STA $04                     ; F62E
    LDA B13C_9901,Y             ; F630
    STA $05                     ; F633
LF635:
    LDA ObjHitClass,X           ; F635
    AND #$80                    ; F638
    BEQ LF64D                   ; F63A
    JSR SetObjectChrBanks       ; F63C
    JSR SetObjectPalettes       ; F63F
    JSR SetObjectHitbox         ; F642
    LDA ObjHitClass,X           ; F645
    AND #$7F                    ; F648
    STA ObjHitClass,X           ; F64A
LF64D:
    JSR DrawObjectSprites       ; F64D
    RTS                         ; F650
SetObjectHitbox:
    LDY #$0A                    ; F651
    LDA ($04),Y                 ; F653
    STA ObjHitTop,X             ; F655
    INY                         ; F658
    LDA ($04),Y                 ; F659
    STA ObjHitLeft,X            ; F65B
    INY                         ; F65E
    LDA ($04),Y                 ; F65F
    STA ObjHitBottom,X          ; F661
    INY                         ; F664
    LDA ($04),Y                 ; F665
    STA ObjHitRight,X           ; F667
    INY                         ; F66A
    LDA ($04),Y                 ; F66B
    STA ObjHitTop2,X            ; F66D
    INY                         ; F670
    LDA ($04),Y                 ; F671
    STA ObjHitLeft2,X           ; F673
    INY                         ; F676
    LDA ($04),Y                 ; F677
    STA ObjHitBottom2,X         ; F679
    INY                         ; F67C
    LDA ($04),Y                 ; F67D
    STA ObjHitRight2,X          ; F67F
    RTS                         ; F682
SetObjectChrBanks:
    LDY #$00                    ; F683
    LDA ($04),Y                 ; F685
    STA $00                     ; F687
    INY                         ; F689
    LDA ($04),Y                 ; F68A
    STA $01                     ; F68C
SetSpriteChrBanks:
    LSR $01                     ; F68E
    ROR $00                     ; F690
    LSR $01                     ; F692
    ROR $00                     ; F694
    LSR $01                     ; F696
    ROR $00                     ; F698
    LSR $01                     ; F69A
    ROR $00                     ; F69C
    LSR $01                     ; F69E
    ROR $00                     ; F6A0
    LSR $01                     ; F6A2
    ROR $00                     ; F6A4
    LDA Reg2010_Shadow          ; F6A6
    AND #$08                    ; F6A8
    BEQ LF6B7                   ; F6AA
    LDA LaunchChrBase           ; F6AC
    ASL A                       ; F6AE
    CLC                         ; F6AF
    .byte $69,$02,$18,$65,$00,$85,$00
LF6B7:
    LDA Reg2010_Shadow          ; F6B7
    AND #$08                    ; F6B9
    BNE LF6CB                   ; F6BB
    LDA LaunchChrBase           ; F6BD
    ASL A                       ; F6BF
    CLC                         ; F6C0
    ADC #$02                    ; F6C1
    ASL A                       ; F6C3
    ASL A                       ; F6C4
    ASL A                       ; F6C5
    CLC                         ; F6C6
    ADC $00                     ; F6C7
    STA $00                     ; F6C9
LF6CB:
    LDA SpawnSpriteAttr         ; F6CB
    AND #$07                    ; F6CE
    STA $01                     ; F6D0
    LDA SpawnSpriteAttr         ; F6D2
    AND #$F0                    ; F6D5
    LSR A                       ; F6D7
    LSR A                       ; F6D8
    LSR A                       ; F6D9
    LSR A                       ; F6DA
    LSR A                       ; F6DB
    LSR A                       ; F6DC
    TAY                         ; F6DD
LF6DE:
    LDA $00                     ; F6DE
    STA a:ChrBank1000,Y         ; F6E0
    INY                         ; F6E3
    TYA                         ; F6E4
    AND #$03                    ; F6E5
    TAY                         ; F6E7
    INC $00                     ; F6E8
    DEC $01                     ; F6EA
    BNE LF6DE                   ; F6EC
    RTS                         ; F6EE
SetObjectPalettes:
    LDX #$00                    ; F6EF
    LDY #$02                    ; F6F1
    STY $03                     ; F6F3
SetObjectPalettesNext:
    LDY $03                     ; F6F5
    LDA ($04),Y                 ; F6F7
    STA $00                     ; F6F9
    INY                         ; F6FB
    LDA ($04),Y                 ; F6FC
    STA $01                     ; F6FE
    INY                         ; F700
    STY $03                     ; F701
    LDA $00                     ; F703
    ORA $01                     ; F705
    BNE LF70C                   ; F707
    JMP SetObjectPalettesLoop   ; F709
LF70C:
    LDA $03                     ; F70C
    SEC                         ; F70E
    SBC #$04                    ; F70F
    ASL A                       ; F711
    CLC                         ; F712
    ADC #$10                    ; F713
    TAX                         ; F715
    LDY #$00                    ; F716
    INY                         ; F718
    INX                         ; F719
    LDA ($00),Y                 ; F71A
    INY                         ; F71C
    STA PaletteBuffer,X         ; F71D
    INX                         ; F720
    LDA ($00),Y                 ; F721
    INY                         ; F723
    STA PaletteBuffer,X         ; F724
    INX                         ; F727
    LDA ($00),Y                 ; F728
    INY                         ; F72A
    STA PaletteBuffer,X         ; F72B
    INX                         ; F72E
    TXA                         ; F72F
    SEC                         ; F730
    SBC #$04                    ; F731
    CLC                         ; F733
    ADC #$20                    ; F734
    TAX                         ; F736
    LDA ($00),Y                 ; F737
    INY                         ; F739
    STA PaletteBuffer,X         ; F73A
    INX                         ; F73D
    LDA ($00),Y                 ; F73E
    INY                         ; F740
    STA PaletteBuffer,X         ; F741
    INX                         ; F744
    LDA ($00),Y                 ; F745
    INY                         ; F747
    STA PaletteBuffer,X         ; F748
    INX                         ; F74B
    LDA ($00),Y                 ; F74C
    INY                         ; F74E
    STA PaletteBuffer,X         ; F74F
    INX                         ; F752
    TXA                         ; F753
    SEC                         ; F754
    SBC #$04                    ; F755
    CLC                         ; F757
    ADC #$20                    ; F758
    TAX                         ; F75A
    LDA ($00),Y                 ; F75B
    INY                         ; F75D
    STA PaletteBuffer,X         ; F75E
    INX                         ; F761
    LDA ($00),Y                 ; F762
    INY                         ; F764
    STA PaletteBuffer,X         ; F765
    INX                         ; F768
    LDA ($00),Y                 ; F769
    INY                         ; F76B
    STA PaletteBuffer,X         ; F76C
    INX                         ; F76F
    LDA ($00),Y                 ; F770
    INY                         ; F772
    STA PaletteBuffer,X         ; F773
    INX                         ; F776
    TXA                         ; F777
    SEC                         ; F778
    SBC #$04                    ; F779
    CLC                         ; F77B
    ADC #$20                    ; F77C
    TAX                         ; F77E
    LDA ($00),Y                 ; F77F
    INY                         ; F781
    STA PaletteBuffer,X         ; F782
    INX                         ; F785
    LDA ($00),Y                 ; F786
    INY                         ; F788
    STA PaletteBuffer,X         ; F789
    INX                         ; F78C
    LDA ($00),Y                 ; F78D
    INY                         ; F78F
    STA PaletteBuffer,X         ; F790
    INX                         ; F793
    LDA ($00),Y                 ; F794
    INY                         ; F796
    STA PaletteBuffer,X         ; F797
    INX                         ; F79A
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16 (same code as in other games)
    LDY $03                     ; F79B
    CPY #$0A                    ; F79D
    BEQ LF7A4                   ; F79F
    JMP SetObjectPalettesNext   ; F7A1
LF7A4:
    LDX CurObjSlot              ; F7A4
    RTS                         ; F7A6
DrawObjectSprites:
    LDY #$13                    ; F7A7
    LDA ($04),Y                 ; F7A9
    STA $06                     ; F7AB
    INY                         ; F7AD
LF7AE:
    LDX OAMRotate               ; F7AE
    LDA ($04),Y                 ; F7B0
    CLC                         ; F7B2
    ADC SpawnY                  ; F7B3
    STA OAMBuffer,X             ; F7B6
    INY                         ; F7B9
    LDA ($04),Y                 ; F7BA
    CLC                         ; F7BC
    ADC SpawnX                  ; F7BD
    STA OAMSprites+3,X          ; F7C0
    INY                         ; F7C3
    LDA SpawnSpriteAttr         ; F7C4
    AND #$F0                    ; F7C7
    CLC                         ; F7C9
    ADC ($04),Y                 ; F7CA
    STA OAMSprites+1,X          ; F7CC
    INY                         ; F7CF
    LDA SpawnFlags              ; F7D0
    AND #$21                    ; F7D3
    EOR ($04),Y                 ; F7D5
    STA OAMSprites+2,X          ; F7D7
    INY                         ; F7DA
    LDA SpawnX                  ; F7DB
    SEC                         ; F7DE
    SBC OAMSprites+3,X          ; F7DF
    BCS LF7E6                   ; F7E2
    EOR #$FF                    ; F7E4
LF7E6:
    CMP #$80                    ; F7E6
    BCC LF7EF                   ; F7E8
    LDA #$F4                    ; F7EA
    STA OAMBuffer,X             ; F7EC
LF7EF:
    LDA OAMRotate               ; F7EF
    CLC                         ; F7F1
    ADC #$C4                    ; F7F2
    STA OAMRotate               ; F7F4
    DEC $06                     ; F7F6
    BNE LF7AE                   ; F7F8
    RTS                         ; F7FA
ClrACTFun:
    LDA #$F8                    ; F7FB
    STA OAMBuffer               ; F7FD
    STA OAMSprites+4            ; F800
    STA OAMSprites+8            ; F803
    STA OAMSprites+12           ; F806
    STA OAMSprites+16           ; F809
    STA OAMSprites+20           ; F80C
    STA OAMSprites+24           ; F80F
    STA OAMSprites+28           ; F812
    STA OAMSprites+32           ; F815
    STA OAMSprites+36           ; F818
    STA OAMSprites+40           ; F81B
    STA OAMSprites+44           ; F81E
    STA OAMSprites+48           ; F821
    STA OAMSprites+52           ; F824
    STA OAMSprites+56           ; F827
    STA OAMSprites+60           ; F82A
    STA OAMSprites+64           ; F82D
    STA OAMSprites+68           ; F830
    STA OAMSprites+72           ; F833
    STA OAMSprites+76           ; F836
    STA OAMSprites+80           ; F839
    STA OAMSprites+84           ; F83C
    STA OAMSprites+88           ; F83F
    STA OAMSprites+92           ; F842
    STA OAMSprites+96           ; F845
    STA OAMSprites+100          ; F848
    STA OAMSprites+104          ; F84B
    STA OAMSprites+108          ; F84E
    STA OAMSprites+112          ; F851
    STA OAMSprites+116          ; F854
    STA OAMSprites+120          ; F857
    STA OAMSprites+124          ; F85A
    STA OAMSprites+128          ; F85D
    STA OAMSprites+132          ; F860
    STA OAMSprites+136          ; F863
    STA OAMSprites+140          ; F866
    STA OAMSprites+144          ; F869
    STA OAMSprites+148          ; F86C
    STA OAMSprites+152          ; F86F
    STA OAMSprites+156          ; F872
    STA OAMSprites+160          ; F875
    STA OAMSprites+164          ; F878
    STA OAMSprites+168          ; F87B
    STA OAMSprites+172          ; F87E
    STA OAMSprites+176          ; F881
    STA OAMSprites+180          ; F884
    STA OAMSprites+184          ; F887
    STA OAMSprites+188          ; F88A
    STA OAMSprites+192          ; F88D
    STA OAMSprites+196          ; F890
    STA OAMSprites+200          ; F893
    STA OAMSprites+204          ; F896
    STA OAMSprites+208          ; F899
    STA OAMSprites+212          ; F89C
    STA OAMSprites+216          ; F89F
    STA OAMSprites+220          ; F8A2
    STA OAMSprites+224          ; F8A5
    STA OAMSprites+228          ; F8A8
    STA OAMSprites+232          ; F8AB
    STA OAMSprites+236          ; F8AE
    STA OAMSprites+240          ; F8B1
    STA OAMSprites+244          ; F8B4
    STA OAMSprites+248          ; F8B7
    STA OAMSprites+252          ; F8BA
    LDA OAMRotate               ; F8BD
    CLC                         ; F8BF
    ADC #$4C                    ; F8C0
    STA OAMRotate               ; F8C2
    RTS                         ; F8C4
DrawSpriteByIndex:
    ASL A                       ; F8C5
    TAY                         ; F8C6
    LDA B13C_9800,Y             ; F8C7
    STA $04                     ; F8CA
    LDA B13C_9800+1,Y           ; F8CC
    STA $05                     ; F8CF
    BCC LF8DD                   ; F8D1
    LDA B13C_9900,Y             ; F8D3
    STA $04                     ; F8D6
    LDA B13C_9901,Y             ; F8D8
    STA $05                     ; F8DB
LF8DD:
    JSR DrawObjectSprites       ; F8DD
    RTS                         ; F8E0
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; F8E1
    JSR LoadPaletteBlock1       ; F8E4
    JSR LoadPaletteBlock2       ; F8E7
    JSR LoadPaletteBlock3       ; F8EA
    RTS                         ; F8ED
LoadPaletteBlock0:
    LDY #$00                    ; F8EE
    LDX #$00                    ; F8F0
    JSR CopyPaletteBlock        ; F8F2
    RTS                         ; F8F5
LoadPaletteBlock1:
    LDY #$10                    ; F8F6
    LDX #$04                    ; F8F8
    JSR CopyPaletteBlock        ; F8FA
    RTS                         ; F8FD
LoadPaletteBlock2:
    LDY #$20                    ; F8FE
    LDX #$08                    ; F900
    JSR CopyPaletteBlock        ; F902
    RTS                         ; F905
LoadPaletteBlock3:
    LDY #$30                    ; F906
    LDX #$0C                    ; F908
    JSR CopyPaletteBlock        ; F90A
    RTS                         ; F90D
CopyPaletteBlock:
    LDA ($04),Y                 ; F90E
    STA PaletteBytes+16,X       ; F910
    INY                         ; F913
    LDA ($04),Y                 ; F914
    STA PaletteBytes+17,X       ; F916
    INY                         ; F919
    LDA ($04),Y                 ; F91A
    STA PaletteBytes+18,X       ; F91C
    INY                         ; F91F
    LDA ($04),Y                 ; F920
    STA PaletteBytes+19,X       ; F922
    INY                         ; F925
    LDA ($04),Y                 ; F926
    STA PaletteBytes+48,X       ; F928
    INY                         ; F92B
    LDA ($04),Y                 ; F92C
    STA PaletteBytes+49,X       ; F92E
    INY                         ; F931
    LDA ($04),Y                 ; F932
    STA PaletteBytes+50,X       ; F934
    INY                         ; F937
    LDA ($04),Y                 ; F938
    STA PaletteBytes+51,X       ; F93A
    INY                         ; F93D
    LDA ($04),Y                 ; F93E
    STA PaletteBytes+80,X       ; F940
    INY                         ; F943
    LDA ($04),Y                 ; F944
    STA PaletteBytes+81,X       ; F946
    INY                         ; F949
    LDA ($04),Y                 ; F94A
    STA PaletteBytes+82,X       ; F94C
    INY                         ; F94F
    LDA ($04),Y                 ; F950
    STA PaletteBytes+83,X       ; F952
    INY                         ; F955
    LDA ($04),Y                 ; F956
    STA PaletteBytes+112,X      ; F958
    INY                         ; F95B
    LDA ($04),Y                 ; F95C
    STA PaletteBytes+113,X      ; F95E
    INY                         ; F961
    LDA ($04),Y                 ; F962
    STA PaletteBytes+114,X      ; F964
    INY                         ; F967
    LDA ($04),Y                 ; F968
    STA PaletteBytes+115,X      ; F96A
    LDA PaletteBuffer,X         ; F96D
    STA PaletteBytes+16,X       ; F970
    RTS                         ; F973
ProMain:
    CLD                         ; F974
    SEI                         ; F975
    LDX #$FF                    ; F976
    TXS                         ; F978
    LDA #$00                    ; F979
    STA PPUCTRL                 ; F97B
    STA PPUMASK                 ; F97E
    STA PPUSCROLL               ; F981
    STA PPUSCROLL               ; F984
    STA VT_TIMER_IRQOFF         ; F987
    LDX #$02                    ; F98A
LF98C:
    BIT PPUSTATUS               ; F98C
    BPL LF98C                   ; F98F
LF991:
    BIT PPUSTATUS               ; F991
    BMI LF991                   ; F994
    DEX                         ; F996
    BNE LF98C                   ; F997
    LDA #$C0                    ; F999
    STA JOY2                    ; F99B
    LDX #$00                    ; F99E
    LDA #$3F                    ; F9A0
    STA PPUADDR                 ; F9A2
    LDA #$00                    ; F9A5
    STA PPUADDR                 ; F9A7
LF9AA:
    LDA #$3F                    ; F9AA
    STA PPUDATA                 ; F9AC
    DEX                         ; F9AF
    BNE LF9AA                   ; F9B0
    LDA #$20                    ; F9B2
    STA PPUADDR                 ; F9B4
    LDA #$00                    ; F9B7
    STA PPUADDR                 ; F9B9
    LDX #$00                    ; F9BC
    LDY #$00                    ; F9BE
LF9C0:
    LDA #$00                    ; F9C0
    STA PPUDATA                 ; F9C2
    INY                         ; F9C5
    BNE LF9C0                   ; F9C6
    INX                         ; F9C8
    CPX #$10                    ; F9C9
    BNE LF9C0                   ; F9CB
    LDA #$00                    ; F9CD
    LDX #$00                    ; F9CF
LF9D1:
    STA $00,X                   ; F9D1
    STA OAMBuffer,X             ; F9D3
    STA VramQueue,X             ; F9D6
    STA PaletteBuffer,X         ; F9D9
    STA MapWrap,X               ; F9DC
    STA $0600,X                 ; F9DF
    STA $0700,X                 ; F9E2
    INX                         ; F9E5
    BNE LF9D1                   ; F9E6
    LDA MenuArg2018             ; F9E8
    STA Reg2018_Shadow          ; F9EB
    LDA MenuArgChrBase          ; F9ED
    STA LaunchChrBase           ; F9F0
    LDA MenuArgSubGame          ; F9F2
    STA LaunchSubGame           ; F9F5
    LDA #$00                    ; F9F7
    STA SND_CHN                 ; F9F9
    LDA #<NMIAPPFun             ; F9FC
    STA NMIFunPtr               ; F9FE
    LDA #>NMIAPPFun             ; FA00
    STA NMIFunPtrHi             ; FA02
    LDA #<LFBB4                 ; FA04
    STA IRQFunPtr               ; FA06
    LDA #>LFBB4                 ; FA08
    STA IRQFunPtrHi             ; FA0A
    LDA #$00                    ; FA0C
    STA IRQEnable               ; FA0E
    LDA #$FF                    ; FA10
    STA PortC000Val             ; FA12
    LDA #$80                    ; FA14
    STA PPUCTRL                 ; FA16
    LDA #$1E                    ; FA19
    STA PPUMASK                 ; FA1B
    CLI                         ; FA1E
PM_L0:
    LDA NMIFlag                 ; FA1F
    ORA #$80                    ; FA21
    STA NMIFlag                 ; FA23
    JSR ClrACTFun               ; FA25
    JSR BiosKeyFun              ; FA28
    JSR AllEVTCVTFun            ; FA2B
    JSR AllEVTPosiFun           ; FA2E
    JSR SpawnMapObjects         ; FA31
    JSR RunStateMachine         ; FA34
    JSR CheckPlayerHits         ; FA37
    JSR CheckPlayerHitsObject4  ; FA3A
    JSR CheckObjectsHitObject4  ; FA3D
    JSR PlayerRunFun            ; FA40
    JSR UpdateMapScroll         ; FA43
    JSR AllEVTRunFunFrom1       ; FA46
    JSR AllEVTActFunBanked      ; FA49
    JSR ClearHitFlags           ; FA4C
    JSR DrawObjects             ; FA4F
    LDA NMIFlag                 ; FA52
    AND #$7F                    ; FA54
    STA NMIFlag                 ; FA56
    JSR WaitNMI                 ; FA58
    JMP PM_L0                   ; FA5B
AllEVTCVTFun:
    LDX #$00                    ; FA5E
LFA60:
    LDA EVTConvert,X            ; FA60
    AND #$80                    ; FA63
    BEQ LFA72                   ; FA65
    LDA EVTPROBank,X            ; FA67
    STA AddrA000Bank            ; FA6A
    JSR MapRomA000              ; FA6C
    JSR EVTCVTFun               ; FA6F
LFA72:
    INX                         ; FA72
    CPX #$10                    ; FA73
    BNE LFA60                   ; FA75
    RTS                         ; FA77
AllEVTPosiFun:
    LDX #$00                    ; FA78
LFA7A:
    LDA EVTConvert,X            ; FA7A
    AND #$40                    ; FA7D
    BEQ LFA84                   ; FA7F
    JSR EVTPosiFun              ; FA81
LFA84:
    INX                         ; FA84
    CPX #$10                    ; FA85
    BNE LFA7A                   ; FA87
    RTS                         ; FA89
PlayerRunFun:
    LDX #$00                    ; FA8A
LFA8C:
    LDA EVTConvert,X            ; FA8C
    AND #$40                    ; FA8F
    BEQ LFA9E                   ; FA91
    LDA EVTPROBank,X            ; FA93
    STA AddrA000Bank            ; FA96
    JSR MapRomA000              ; FA98
    JSR EVTRunFun               ; FA9B
LFA9E:
    INX                         ; FA9E
    CPX #$01                    ; FA9F
    BNE LFA8C                   ; FAA1
    RTS                         ; FAA3
AllEVTRunFunFrom1:
    LDX #$01                    ; FAA4
LFAA6:
    LDA EVTConvert,X            ; FAA6
    AND #$40                    ; FAA9
    BEQ LFAB8                   ; FAAB
    LDA EVTPROBank,X            ; FAAD
    STA AddrA000Bank            ; FAB0
    JSR MapRomA000              ; FAB2
    JSR EVTRunFun               ; FAB5
LFAB8:
    INX                         ; FAB8
    CPX #$10                    ; FAB9
    BNE LFAA6                   ; FABB
    RTS                         ; FABD
AllEVTActFunBanked:
    LDA NMIFlag                 ; FABE
    AND #$F7                    ; FAC0
    STA NMIFlag                 ; FAC2
    LDX #$00                    ; FAC4
LFAC6:
    LDA EVTConvert,X            ; FAC6
    AND #$40                    ; FAC9
    BEQ LFAD8                   ; FACB
    LDA EVTPROBank,X            ; FACD
    STA AddrA000Bank            ; FAD0
    JSR MapRomA000              ; FAD2
    JSR EVTActFun               ; FAD5
LFAD8:
    INX                         ; FAD8
    CPX #$10                    ; FAD9
    BNE LFAC6                   ; FADB
    RTS                         ; FADD
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; FADE
LFAE0:
    LDA EVTConvert,X            ; FAE0
    AND #$40                    ; FAE3
    BEQ LFAFA                   ; FAE5
    LDA EVTSpeed,X              ; FAE7
    AND #$80                    ; FAEA
    BNE LFAFA                   ; FAEC
    LDA EVTYPosiL,X             ; FAEE
    STA EVTDispY,X              ; FAF1
    LDA EVTXPosiL,X             ; FAF4
    STA EVTDispX,X              ; FAF7
LFAFA:
    INX                         ; FAFA
    CPX #$10                    ; FAFB
    BNE LFAE0                   ; FAFD
    RTS                         ; FAFF
NMI:
    PHP                         ; FB00
    PHA                         ; FB01
    TXA                         ; FB02
    PHA                         ; FB03
    TYA                         ; FB04
    PHA                         ; FB05
    JSR JmpNMIFunPtr            ; FB06
    LDA Addr8000Bank            ; FB09
    PHA                         ; FB0B
    LDA #$0A                    ; FB0C
    STA Addr8000Bank            ; FB0E
    JSR MapRom8000              ; FB10
    JSR UpdateSound             ; FB13
    PLA                         ; FB16
    STA Addr8000Bank            ; FB17
    JSR MapRom8000              ; FB19
    PLA                         ; FB1C
    TAY                         ; FB1D
    PLA                         ; FB1E
    TAX                         ; FB1F
    PLA                         ; FB20
    PLP                         ; FB21
    RTI                         ; FB22
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FB23
; data region $27FB26-$27FB26 (unused): RTS after the JMP ($003C) at $FB23 that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $FB26)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FB27
    LDA #$00                    ; FB2A
    STA NmiClearedBytes         ; FB2C
    STA NmiClearedBytes+1       ; FB2E
    STA NmiClearedBytes+2       ; FB30
    JSR RestartIrqTimer         ; FB32
    LDA PPUCTRL_Shadow          ; FB35
    AND #$7F                    ; FB37
    STA PPUCTRL                 ; FB39
    LDA PPUMASK_Shadow          ; FB3C
    AND #$E7                    ; FB3E
    STA PPUMASK                 ; FB40
    LDA NMIFlag                 ; FB43
    AND #$80                    ; FB45
    BNE LFB7A                   ; FB47
    LDA FrameCounter            ; FB49
    CLC                         ; FB4B
    ADC #$01                    ; FB4C
    STA FrameCounter            ; FB4E
    LDA FrameCounterMid         ; FB50
    ADC #$00                    ; FB52
    STA FrameCounterMid         ; FB54
    LDA FrameCounterHi          ; FB56
    ADC #$00                    ; FB58
    STA FrameCounterHi          ; FB5A
    JSR WriteChrBanks           ; FB5C
    JSR NmiVramBurst            ; FB5F
    JSR UploadMapColumn         ; FB62
    JSR FlushVramQueue          ; FB65
    JSR UploadPalette           ; FB68
    LDA #$00                    ; FB6B
    STA VT_DMACTRL              ; FB6D
    LDA #$00                    ; FB70
    STA OAMADDR                 ; FB72
    LDA #$02                    ; FB75
    STA OAMDMA                  ; FB77
LFB7A:
    LDA ScrollX                 ; FB7A
    STA PPUSCROLL               ; FB7C
    LDA ScrollY                 ; FB7F
    STA PPUSCROLL               ; FB81
    LDA Reg4106_Shadow          ; FB84
    STA VT_4106                 ; FB86
    LDA Reg2010_Shadow          ; FB89
    STA VT_GFXCTRL1             ; FB8B
    LDA Reg2018_Shadow          ; FB8E
    STA VT_CHR_VA18             ; FB90
    LDA PPUCTRL_Shadow          ; FB93
    ORA #$80                    ; FB95
    STA PPUCTRL                 ; FB97
    LDA PPUMASK_Shadow          ; FB9A
    STA PPUMASK                 ; FB9C
    RTS                         ; FB9F
IRQ:
    PHP                         ; FBA0
    PHA                         ; FBA1
    TXA                         ; FBA2
    PHA                         ; FBA3
    TYA                         ; FBA4
    PHA                         ; FBA5
    JSR JmpIRQFunPtr            ; FBA6
    PLA                         ; FBA9
    TAY                         ; FBAA
    PLA                         ; FBAB
    TAX                         ; FBAC
    PLA                         ; FBAD
    PLP                         ; FBAE
    RTI                         ; FBAF
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FBB0
    .byte $60
LFBB4:
    LDY #$0A                    ; FBB4
LFBB6:
    DEY                         ; FBB6
    BNE LFBB6                   ; FBB7
    LDA #$00                    ; FBB9
    STA VT_TIMER_IRQOFF         ; FBBB
    LDA IrqPpuAddrHi            ; FBBE
    STA PPUADDR                 ; FBC0
    LDA IrqPpuAddrLo            ; FBC3
    STA PPUADDR                 ; FBC5
    LDA IrqScrollX              ; FBC8
    STA PPUSCROLL               ; FBCA
    LDA IrqScrollY              ; FBCD
    STA PPUSCROLL               ; FBCF
    LDA IrqPPUCTRL              ; FBD2
    STA PPUCTRL                 ; FBD4
    LDA IrqPPUMASK              ; FBD7
    STA PPUMASK                 ; FBD9
    RTS                         ; FBDC
LFBDD:
    .byte $00
LFBDE:
    .byte $00
LFBDF:
    .byte $00
LFBE0:
    .byte $00
LFBE1:
    .byte $00
LFBE2:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FBE3
    CLD                         ; FBE5
    SEI                         ; FBE6
    LDX #$FF                    ; FBE7
    TXS                         ; FBE9
    LDA #$00                    ; FBEA
    STA PPUCTRL                 ; FBEC
    STA PPUMASK                 ; FBEF
    STA PPUSCROLL               ; FBF2
    STA PPUSCROLL               ; FBF5
    STA VT_TIMER_IRQOFF         ; FBF8
    LDA #$00                    ; FBFB
    STA SND_CHN                 ; FBFD
    LDA #$C0                    ; FC00
    STA JOY2                    ; FC02
LFC05:
    LDA PPUSTATUS               ; FC05
    BMI LFC05                   ; FC08
LFC0A:
    LDA PPUSTATUS               ; FC0A
    BPL LFC0A                   ; FC0D
    LDA #$3F                    ; FC0F
    STA PPUADDR                 ; FC11
    LDA #$00                    ; FC14
    STA PPUADDR                 ; FC16
    LDX #$00                    ; FC19
LFC1B:
    LDA #$0E                    ; FC1B
    STA PPUDATA                 ; FC1D
    INX                         ; FC20
    BNE LFC1B                   ; FC21
    TYA                         ; FC23
    PHA                         ; FC24
    LDA LFBDD,Y                 ; FC25
    PHA                         ; FC28
    LDA LFBDE,Y                 ; FC29
    PHA                         ; FC2C
    LDA LFBDF,Y                 ; FC2D
    PHA                         ; FC30
    LDA LFBE0,Y                 ; FC31
    PHA                         ; FC34
    LDA LFBE1,Y                 ; FC35
    PHA                         ; FC38
    LDA LFBE2,Y                 ; FC39
    PHA                         ; FC3C
    LDX #$00                    ; FC3D
LFC3F:
    LDA LFC51,X                 ; FC3F
    STA MapRowStrip,X           ; FC42
    INX                         ; FC45
    TXA                         ; FC46
    CLC                         ; FC47
    ADC #$51                    ; FC48
    CMP #$7D                    ; FC4A
    BNE LFC3F                   ; FC4C
    JMP MapRowStrip             ; FC4E
LFC51:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $27FFFE-$27FFFF (table): IRQ/BRK vector word $FBA0 (IRQ), read by the CPU on an interrupt, not by code
    .addr IRQ                   ; FFFE
