; Sea Destroyer -- bank $1D7, file $3AE000-$3AFFFF, CPU $E000-$FFFF
; code 4736 bytes, CPU data 35, graphics 0, untouched 5480
.segment "BANK_1D7"

; data region $3AE000-$3AE000 (unused): bank number byte: $0E, this bank's number in the game's bank units, like $08 at $1D4:$A000, $0A at $1D5:$8000 and $0C at $1D6:$C000 (the first byte of each program bank); no instruction operand, word or immediate pair reads $E000
    .byte $0E
; data region $3AE001-$3AE027 (unused): five stack helpers on a byte stack at $0600 with its pointer in $0D, which no game in the ROM ever calls: $E001 LDA #$FF / STA $0D (init), $E006 push A (LDX $0D / DEX / STA $0600,X / STX $0D), $E00F pop A, $E017 push A with Y, $E020 pop with Y, each ending RTS; the same bytes follow the first byte of the fixed bank in about 40 games (at $E001 in most, $E00A in the menu) and are never run in any recording; no JSR/JMP operand, word or immediate pair for these entries in banks 1D0-1D7 (the bytes $0F $E0 at $1D5:$8C9B are the end of AND #$0F and the next opcode, not a word)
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
; PPU address $3F00, $4034 = 1, $4014 = $04: DMA the palette buffer at $0400 (kernel UploadPalette)
    LDA PPUCTRL_Shadow          ; E0B1
    AND #$7F                    ; E0B3
    AND #$FB                    ; E0B5
    STA PPUCTRL                 ; E0B7
    LDA #$3F                    ; E0BA
    STA PPUADDR                 ; E0BC
    LDA #$00                    ; E0BF
    STA PPUADDR                 ; E0C1
    LDA #$01                    ; E0C4
    STA VT_DMACTRL              ; E0C6
    LDA #$04                    ; E0C9
    STA OAMDMA                  ; E0CB
    RTS                         ; E0CE
    LDA PPUCTRL_Shadow          ; E0CF
    AND #$7F                    ; E0D1
    AND #$FB                    ; E0D3
    STA PPUCTRL                 ; E0D5
    LDA #$3F                    ; E0D8
    STA PPUADDR                 ; E0DA
    LDA #$01                    ; E0DD
    STA PPUADDR                 ; E0DF
    LDA #$01                    ; E0E2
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
; data region $3AE17A-$3AE189 (unused): three tiny state helpers that nothing calls: $E17A STA StateMinor / RTS, $E17D StateMinor = (StateMinor AND #$F0) + $10 / RTS, $E187 INC StateMinor / RTS (the StateMinor versions of SetStateMajor, NextStateMajor and IncStateMajor just before them); the same bytes are in about 33 games; no JSR/JMP operand, word or immediate pair for $E17A, $E17D or $E187 in banks 1D0-1D7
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
NmiVramBurstColumn:
; NMI: if $87 bit 5, clear it, set VRAM increment 32 and pop 30 bytes from the stack page to the PPU at ($8B/$8A); column twin of NmiVramBurst (bit 4)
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
; data region $3AE366-$3AE369 (code): LDX $39 / TXS / RTS: the end of the unrolled PLA / STA PPUDATA run that decoded code at $E2FA falls into ($E2FB-$E365 are copies.py matches); it puts back the stack pointer saved in $39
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
; NMI: when IRQEnable is set, write PortC000Val to $4101/$4102; then write 0 to $4103+IRQEnable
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
    STA a:Work10,Y              ; E473
    INY                         ; E476
    CPY #$05                    ; E477
    BNE LE452                   ; E479
    RTS                         ; E47B
LE47C:
; data region $3AE47C-$3AE485 (table): place values 10000, 1000, 100, 10, 1: low bytes at $E47C, high bytes at $E481, read by LDA $E47C,Y / LDA $E481,Y at $E460/$E465 (Y = 0-4, CPY #$05 at $E477) in the decimal conversion loop at $E452
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $3AE486-$3AE658 (unused): four library routines that nothing calls, each decoding cleanly to RTS: $E486 adds $0E/$0F to the word $0514 + 2 * $0502, $E49D inserts $00/$01 into the sorted 6-word table at $0516 (score table), $E504 steps a position by $0545/$0546 with the signed table at $0CB0, $E5C5 draws $052F-$052E sprites into $7900/$7B00 from a pattern picked by $053B AND #$0F (table $E659); byte-identical in Quick Shot, Leap, Fun Moves, Free Throws, Chuck Holes, Grow and Mow, Surf's Up, Lawn Gems and Sub Hunter (Jewels runs the first three at $E45F); no JSR/JMP operand, word or immediate pair for these entries in banks 1D0-1D7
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
    .byte $BD,$B0,$0C,$30,$12,$AD,$29,$05,$38,$FD,$B0,$0C,$8D,$29,$05,$B0
    .byte $06,$A5,$18,$49,$01,$85,$18,$BD,$B0,$0C,$10,$14,$BD,$B0,$0C,$49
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
; data region $3AE659-$3AE678 (unused): pointer table of 16 words ($E679 + 32 * n) read only by the uncalled routine $E5C5 (LDA $E659,Y / LDA $E65A,Y at $E5D6/$E5DC, Y = ($053B AND #$0F) * 2)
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
; data region $3AE679-$3AE822 (unused): 16 patterns of 32 bytes ($00/$01), pointed at by the table at $E659 and read through ($02),Y only by the uncalled routine $E5C5 (ORA ($02),Y at $E64C); bytes $E679-$E822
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
; data region $3AE823-$3AE823 (unused): bank 1D7 $E823: byte 10 ($01) of pattern 13 of the 16 x 32-byte $00/$01 pattern table $E679-$E878 that the lines before and after identify as read only by the uncalled routine $E5C5 (ORA ($02),Y at $E64C). Its only read flag is the wrong-page dummy read of the taken BEQ $E923 at $E8F4
    .byte $01
; data region $3AE824-$3AE878 (unused): the rest of the 16 x 32-byte pattern table read only by the uncalled routine $E5C5 (see $E679; ends at $E878)
    .byte $01,$00,$00,$01,$01,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$00,$01,$01,$01
LE839:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01
LE859:
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $01,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01
; data region $3AE879-$3AE8E6 (unused): four routines that nothing calls: $E879 and $E8B4 compute a sprite Y/X from object positions with $E8CB, $E89D subtracts the table $7900 from $08F0,X, $E8CB converts the high nibble of $01 into a bank number in $30 (JSR MapRom8000) and reads ($00) at $8000 + low nibble; all decode cleanly to RTS; $E8CB is called only from $E879 and $E8B4; no JSR/JMP operand, word or immediate pair for $E879, $E89D or $E8B4 in banks 1D0-1D7
    .byte $BD,$C0,$08,$0A,$BD,$A8,$08,$5D,$C0,$08,$69,$00,$85,$01,$BD,$60
    .byte $08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$5D,$C0,$08,$18,$69,$80
    .byte $9D,$F0,$08,$60,$BD,$D8,$08,$38,$E9,$70,$4A,$18,$6D,$2E,$05,$A8
    .byte $BD,$F0,$08,$38,$F9,$00,$79,$9D,$F0,$08,$60,$A9,$48,$85,$01,$BD
    .byte $60,$08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$18,$69,$68,$9D,$D8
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
    JSR SpawnPauseSign          ; E8F6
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
    LDA B1D4_A001,Y             ; E94A
    STA $02                     ; E94D
    LDA B1D4_A001+1,Y           ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    LDA B1D4_A101,Y             ; E956
    STA $02                     ; E959
    LDA B1D4_A101+1,Y           ; E95B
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
; jump through the object's handler pointer ($0B30/$0B48,X) (kernel EVTRunFun)
    LDA ObjHandlerLo,X          ; EA08
    STA $04                     ; EA0B
    LDA ObjHandlerHi,X          ; EA0D
    STA $05                     ; EA10
    JMP ($0004)                 ; EA12
; data region $3AEA15-$3AEA15 (unused): a lone RTS after EVTRunFun's JMP ($0004): no branch, call or word reaches $EA15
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
    LDA #$00                    ; EC48
    STA ObjAccelYFrac,X         ; EC4A
    STA ObjAccelYLo,X           ; EC4D
    STA ObjAccelYHi,X           ; EC50
    RTS                         ; EC53
; data region $3AEC54-$3AEC72 (unused): three object helpers that nothing calls: $EC54 clears $0D28/$0D40/$0D58,X (RTS), $EC60 JSR $EC48 twice (RTS), $EC67 clears the speed bytes $0998/$09B0/$09C8,X (RTS); decode cleanly; the same bytes are in Fire Fight and Jewels; no JSR/JMP operand, word or immediate pair for $EC54 or $EC60 in banks 1D0-1D7, and $EC67 is called only from $EC7F
    .byte $A9,$00,$9D,$28,$0D,$9D,$40,$0D,$9D,$58,$0D,$60,$20,$48,$EC,$20
    .byte $48,$EC,$60,$A9,$00,$9D,$98,$09,$9D,$B0,$09,$9D,$C8,$09,$60
    LDA #$00                    ; EC73
    STA ObjSpeedXFrac,X         ; EC75
    STA ObjSpeedXLo,X           ; EC78
    STA ObjSpeedXHi,X           ; EC7B
    RTS                         ; EC7E
; data region $3AEC7F-$3AECA2 (unused): object helpers that nothing calls: $EC7F JSR $EC67 twice, $EC86 subtracts $0C68,X from $0860,X, $EC91 subtracts $0CB0,X from $08A8,X, $EC9C JSR $EC86 / JSR $EC91; each ends RTS; $EC86 is called only from $EC9C and $EC91 only from $EC9C and the uncalled routines $F288 and $F347; no operand, word or immediate pair in the module's code reaches $EC7F or $EC9C
    .byte $20,$67,$EC,$20,$67,$EC,$60,$BD,$60,$08,$38,$FD,$68,$0C,$9D,$60
    .byte $08,$60,$BD,$A8,$08,$38,$FD,$B0,$0C,$9D,$A8,$08,$60,$20,$86,$EC
    .byte $20,$91,$EC,$60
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
; ClearObject for all 24 slots, ClrACTFun, then hide every sprite
    LDX #$00                    ; ECD4
LECD6:
    JSR ClearObject             ; ECD6
    INX                         ; ECD9
    CPX #$18                    ; ECDA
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
; data region $3AECF0-$3AED03 (unused): bank 1D7 $ECF0-$ED03: the first 20 bytes of the routine at $ECF0 that nothing calls and whose end the next line identifies: STA $04 / LDA #$00 / STA $05 / ASL $04 / ROL $05 / ASL $04 / ROL $05 / LDA $04 / CLC / ADC #$01 / STA opcode (A * 4 + $C001 into $04/$05, then SetObjectSpeed); it decodes as code from the byte after the RTS at $ECEF. No operand or immediate pair in banks 1D0-1D7 gives $ECF0; the one byte pair $F0 $EC, at $90D6 of bank 1D2, lies in the random-looking block $3A4400-$3A6000 that no code reads as pointers. The read flags on $ECF0 and $ED03 are dummy reads (byte after the RTS at $ECEF; wrong-page read of the taken BNE $EE03 at $EDF8)
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$69,$01,$85
; data region $3AED04-$3AED10 (unused): the end of a routine at $ECF0 that nothing calls (object speed from the 4-byte entry A of the table at $C001: STA $04 ... ADC #$C0 / STA $05 / LDY #0 / JSR SetObjectSpeed / RTS); decodes cleanly; its first 20 bytes are the line for $3AECF0; no JSR/JMP operand, word or immediate pair for $ECF0 in banks 1D0-1D7
    .byte $04,$A5,$05,$69,$C0,$85,$05,$A0,$00,$20,$A3,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED11
    STA $06                     ; ED13
    LDA #$01                    ; ED15
    STA $07                     ; ED17
    JSR SpawnObject             ; ED19
    RTS                         ; ED1C
SpawnObjectSlots1to6:
    LDA #$01                    ; ED1D
    STA $06                     ; ED1F
    LDA #$07                    ; ED21
    STA $07                     ; ED23
    JSR SpawnObject             ; ED25
    RTS                         ; ED28
SpawnObjectSlots7to9:
    LDA #$07                    ; ED29
    STA $06                     ; ED2B
    LDA #$0A                    ; ED2D
    STA $07                     ; ED2F
    JSR SpawnObject             ; ED31
    RTS                         ; ED34
SpawnObjectSlots10to12:
    LDA #$0A                    ; ED35
    STA $06                     ; ED37
    LDA #$0D                    ; ED39
    STA $07                     ; ED3B
    JSR SpawnObject             ; ED3D
    RTS                         ; ED40
SpawnObjectSlots13to21:
    LDA #$0D                    ; ED41
    STA $06                     ; ED43
    LDA #$16                    ; ED45
    STA $07                     ; ED47
    JSR SpawnObject             ; ED49
    RTS                         ; ED4C
SpawnObjectSlots22to23:
    LDA #$16                    ; ED4D
    STA $06                     ; ED4F
    LDA #$18                    ; ED51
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
    STA ObjAction,X             ; ED7E
    INY                         ; ED81
    LDA ($04),Y                 ; ED82
    STA ObjAnimSet,X            ; ED84
    INY                         ; ED87
    LDA ($04),Y                 ; ED88
    STA ObjAngle,X              ; ED8A
    INY                         ; ED8D
    LDA ($04),Y                 ; ED8E
    STA ObjYLo,X                ; ED90
    INY                         ; ED93
    LDA ($04),Y                 ; ED94
    STA ObjYHi,X                ; ED96
    INY                         ; ED99
    LDA ($04),Y                 ; ED9A
    STA ObjXLo,X                ; ED9C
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
    STA ObjProBank,X            ; EDC0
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
    STA ObjParent,X             ; EDE6
    LDA #$80                    ; EDE9
    STA ObjConvert,X            ; EDEB
    RTS                         ; EDEE
CheckAnimationEnd:
; Z set when the object is on the last tick ($0938 + 1 = $0950) of the last frame ($0968 + 1 = $0980) of its animation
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
; data region $3AEE04-$3AEE04 (unused): bank 1D7 $EE04: the opcode of LDA $0998,X that begins the routine at $EE04 (OR of the six speed bytes of object X), which the next line identifies and which nothing calls; no operand or pointer in banks 1D0-1D7 gives $EE04 (the byte pair $04 $EE at $AA80 of bank 1D4 lies across decoded instructions). Its only read flag is the dummy read after the RTS at $EE03
    .byte $BD
; data region $3AEE05-$3AEE16 (unused): routine at $EE04 that nothing calls: ORs the six speed bytes $0998-$0A10,X (RTS at $EE16); decodes cleanly; the same bytes are in Fire Fight and Jewels; no JSR/JMP operand, word or immediate pair for $EE04 in banks 1D0-1D7
    .byte $98,$09,$1D,$B0,$09,$1D,$C8,$09,$1D,$E0,$09,$1D,$F8,$09,$1D,$10
    .byte $0A,$60
EmptyRoutine:
; a lone RTS; called with ($04) = $0E02 just before SpawnObjectSlots* calls
    RTS                         ; EE17
; data region $3AEE18-$3AEE18 (unused): bank 1D7 $EE18: the opcode of LDA $0860,X that begins the routine at $EE18 (the position of object X to $12-$15), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1D0-1D7 gives $EE18. Its only read flag is the dummy read after the RTS at $EE17
    .byte $BD
; data region $3AEE19-$3AEE2C (unused): routine at $EE18 that nothing calls: object position $0860/$0878/$08A8/$08C0,X to the probe point $12-$15 (RTS at $EE2C); decodes cleanly; the same bytes are in Fire Fight and Jewels; no JSR/JMP operand, word or immediate pair for $EE18 in banks 1D0-1D7
    .byte $60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$A8,$08,$85,$14,$BD,$C0
    .byte $08,$85,$15,$60
SetProbeAtVerticalEdge:
; probe point $12/$13 = object Y + top or bottom edge ($0B90/$0BC0 by $0920 bit 7) + A (signed); $14/$15 = object X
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
    ADC ObjYLo,X                ; EE47
    STA PointY                  ; EE4A
    LDA ObjYHi,X                ; EE4C
    ADC #$00                    ; EE4F
    STA PointY+1                ; EE51
    LDA PointY                  ; EE53
    CLC                         ; EE55
    ADC $0F                     ; EE56
    STA PointY                  ; EE58
    LDA PointY+1                ; EE5A
    ADC $0E                     ; EE5C
    STA PointY+1                ; EE5E
    LDA ObjXLo,X                ; EE60
    STA PointX                  ; EE63
    LDA ObjXHi,X                ; EE65
    STA PointX+1                ; EE68
    RTS                         ; EE6A
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjFlags,X              ; EE6B
    AND #$80                    ; EE6E
    CMP #$80                    ; EE70
    LDA ObjHitTop,X             ; EE72
    BCC LEE7A                   ; EE75
    LDA ObjHitBottom,X          ; EE77
LEE7A:
    STA $0F                     ; EE7A
    LDA ObjYLo,X                ; EE7C
    SEC                         ; EE7F
    SBC $0F                     ; EE80
    STA PointY                  ; EE82
    LDA ObjYHi,X                ; EE84
    SBC #$00                    ; EE87
    STA PointY+1                ; EE89
    LDA ObjXLo,X                ; EE8B
    STA PointX                  ; EE8E
    LDA ObjXHi,X                ; EE90
    STA PointX+1                ; EE93
    RTS                         ; EE95
; data region $3AEE96-$3AEE9D (unused): start of a probe-point routine at $EE96 that nothing calls (object Y to $12/$13, then X plus the left or right edge by $0920 bit 6, RTS at $EEBC); the rest are copies.py matches; decodes cleanly; no JSR/JMP operand, word or immediate pair for $EE96 in banks 1D0-1D7
    .byte $BD,$60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$20,$09,$29,$40,$C9
    .byte $40,$BD,$D8,$0B,$90,$03,$BD,$A8,$0B,$18,$7D,$A8,$08,$85,$14,$BD
    .byte $C0,$08,$69,$00,$85,$15
    RTS                         ; EEBC
; data region $3AEEBD-$3AEEC4 (unused): start of a probe-point routine at $EEBD that nothing calls (like $EE96, RTS at $EEE7); the rest are copies.py matches; no JSR/JMP operand, word or immediate pair for $EEBD in banks 1D0-1D7
    .byte $BD,$60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$20,$09,$29,$40,$C9
    .byte $40,$BD,$A8,$0B,$90,$03,$BD,$D8,$0B,$85,$0F,$BD,$A8,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$C0,$08,$E9,$00,$85,$15,$60
SetProbeAtCornerAhead:
; probe Y at the top or bottom edge, probe X = object X + left or right edge offset (by $0920 bit 6)
    LDA ObjFlags,X              ; EEE8
    AND #$80                    ; EEEB
    CMP #$80                    ; EEED
    LDA ObjHitBottom,X          ; EEEF
    BCC LEEF7                   ; EEF2
    LDA ObjHitTop,X             ; EEF4
LEEF7:
    CLC                         ; EEF7
    ADC ObjYLo,X                ; EEF8
    STA PointY                  ; EEFB
    LDA ObjYHi,X                ; EEFD
    ADC #$00                    ; EF00
    STA PointY+1                ; EF02
    LDA ObjFlags,X              ; EF04
    AND #$40                    ; EF07
    CMP #$40                    ; EF09
    LDA ObjHitRight,X           ; EF0B
    BCC LEF13                   ; EF0E
    LDA ObjHitLeft,X            ; EF10
LEF13:
    CLC                         ; EF13
    ADC ObjXLo,X                ; EF14
    STA PointX                  ; EF17
    LDA ObjXHi,X                ; EF19
    ADC #$00                    ; EF1C
    STA PointX+1                ; EF1E
    RTS                         ; EF20
SetProbeAtCornerBehind:
; probe Y at the top or bottom edge, probe X = object X - the other edge offset
    LDA ObjFlags,X              ; EF21
    AND #$80                    ; EF24
    CMP #$80                    ; EF26
    LDA ObjHitBottom,X          ; EF28
    BCC LEF30                   ; EF2B
    LDA ObjHitTop,X             ; EF2D
LEF30:
    CLC                         ; EF30
    ADC ObjYLo,X                ; EF31
    STA PointY                  ; EF34
    LDA ObjYHi,X                ; EF36
    ADC #$00                    ; EF39
    STA PointY+1                ; EF3B
    LDA ObjFlags,X              ; EF3D
    AND #$40                    ; EF40
    CMP #$40                    ; EF42
    LDA ObjHitLeft,X            ; EF44
    BCC LEF4C                   ; EF47
    LDA ObjHitRight,X           ; EF49
LEF4C:
    STA $0F                     ; EF4C
    LDA ObjXLo,X                ; EF4E
    SEC                         ; EF51
    SBC $0F                     ; EF52
    STA PointX                  ; EF54
    LDA ObjXHi,X                ; EF56
    SBC #$00                    ; EF59
    STA PointX+1                ; EF5B
    RTS                         ; EF5D
; data region $3AEF5E-$3AEF7A (unused): probe-point routine at $EF5E that nothing calls (Y minus the top or bottom edge by $0920 bit 7, X plus the left or right edge by bit 6; RTS at $EF9A; the rest are copies.py matches); decodes cleanly; no JSR/JMP operand, word or immediate pair for $EF5E in banks 1D0-1D7
    .byte $BD,$20,$09,$29,$80,$C9,$80,$BD,$90,$0B,$90,$03,$BD,$C0,$0B,$85
    .byte $0F,$BD,$60,$08,$38,$E5,$0F,$85,$12,$BD,$78,$08,$E9,$00,$85,$13
    .byte $BD,$20,$09,$29,$40,$C9,$40,$BD,$D8,$0B,$90,$03,$BD,$A8,$0B,$18
    .byte $7D,$A8,$08,$85,$14,$BD,$C0,$08,$69,$00,$85,$15,$60,$BD,$20,$09
    .byte $29,$80,$C9,$80,$BD
; data region $3AEFA3-$3AEFB7 (unused): part of the probe-point routine at $EF9B that nothing calls (like $EF5E, RTS at $EFDB; the other bytes are copies.py matches); no JSR/JMP operand, word or immediate pair for $EF9B in banks 1D0-1D7
    .byte $90,$0B,$90,$03,$BD,$C0,$0B,$85,$0F,$BD,$60,$08,$38,$E5,$0F,$85
    .byte $12,$BD,$78,$08,$E9,$00,$85,$13,$BD,$20,$09,$29,$40,$C9,$40,$BD
    .byte $A8,$0B,$90,$03,$BD,$D8,$0B,$85,$0F,$BD,$A8,$08,$38,$E5,$0F,$85
    .byte $14,$BD,$C0,$08,$E9,$00,$85,$15,$60
GetTileAtProbe:
; $0E = 0; GetLinkedObjectTileAtProbe, else GetMapTileAtProbe
    LDA #$00                    ; EFDC
    STA $0E                     ; EFDE
    JSR GetLinkedObjectTileAtProbe; EFE0
    BCS LEFE8                   ; EFE3
    JSR GetMapTileAtProbe       ; EFE5
LEFE8:
    RTS                         ; EFE8
GetLinkedObjectTileAtProbe:
; object linked in $0DD0,X ($FF none, needs $0AB8 & $30): if the probe is inside its box, $0E = its cell from the table at ($0B60/$0B78), carry set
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
    ADC ObjYLo,Y                ; F00C
    CLC                         ; F00F
    SBC PointY+1                ; F010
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
    ADC ObjYLo,Y                ; F02B
    SEC                         ; F02E
    SBC PointY+1                ; F02F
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
    ADC ObjXLo,Y                ; F04F
    CLC                         ; F052
    SBC PointY                  ; F053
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
    ADC ObjXLo,Y                ; F06E
    SEC                         ; F071
    SBC PointY                  ; F072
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
    LDA ObjProBank,Y            ; F0C5
    STA Addr8000Bank            ; F0C8
    JSR MapRom8000              ; F0CA
    LDA ObjDataPtrLo,Y          ; F0CD
    STA $04                     ; F0D0
    LDA ObjDataPtrHi,Y          ; F0D2
    STA $05                     ; F0D5
    LDY $06                     ; F0D7
    LDA ($04),Y                 ; F0D9
    STA $0E                     ; F0DB
    LDA ObjProBank,X            ; F0DD
    STA Addr8000Bank            ; F0E0
    JSR MapRom8000              ; F0E2
    SEC                         ; F0E5
    RTS                         ; F0E6
GetMapTileAtProbe:
; map bank $81; screen from the probe's high bytes ($6F wide, table ($78)), metatile from the screen, quarter from bit 3 of Y and X via ($7C) -> $0E
    LDA MapBank                 ; F0E7
    STA Addr8000Bank            ; F0E9
    JSR MapRom8000              ; F0EB
    LDA PointY+1                ; F0EE
    STA $00                     ; F0F0
    LDA MapWidth                ; F0F2
    STA $01                     ; F0F4
    JSR Multiply8x8             ; F0F6
    LDA $02                     ; F0F9
    CLC                         ; F0FB
    ADC PointX+1                ; F0FC
    ASL A                       ; F0FE
    TAY                         ; F0FF
    LDA (MapHeaderWord78),Y     ; F100
    STA $04                     ; F102
    INY                         ; F104
    LDA (MapHeaderWord78),Y     ; F105
    STA $05                     ; F107
    LDA PointY                  ; F109
    AND #$F0                    ; F10B
    STA $0F                     ; F10D
    LDA PointX                  ; F10F
    LSR A                       ; F111
    LSR A                       ; F112
    LSR A                       ; F113
    LSR A                       ; F114
    CLC                         ; F115
    ADC $0F                     ; F116
    TAY                         ; F118
    LDA ($04),Y                 ; F119
    STA $04                     ; F11B
    LDA #$00                    ; F11D
    STA $05                     ; F11F
    ASL $04                     ; F121
    ROL $05                     ; F123
    ASL $04                     ; F125
    ROL $05                     ; F127
    LDA $04                     ; F129
    CLC                         ; F12B
    ADC MapHeaderWord7C         ; F12C
    STA $04                     ; F12E
    LDA $05                     ; F130
    ADC MapHeaderWord7C+1       ; F132
    STA $05                     ; F134
    LDA PointY                  ; F136
    AND #$08                    ; F138
    LSR A                       ; F13A
    LSR A                       ; F13B
    STA $0F                     ; F13C
    LDA PointX                  ; F13E
    AND #$08                    ; F140
    LSR A                       ; F142
    LSR A                       ; F143
    LSR A                       ; F144
    CLC                         ; F145
    ADC $0F                     ; F146
    TAY                         ; F148
    LDA ($04),Y                 ; F149
    STA $0E                     ; F14B
    RTS                         ; F14D
    LDA #$00                    ; F14E
    JSR SetProbeAtVerticalEdge  ; F150
    JSR GetTileAtProbe          ; F153
    LDA $0E                     ; F156
    AND #$07                    ; F158
    JSR JumpTableA              ; F15A
; data region $3AF15D-$3AF166 (table): jump table after JumpTableA at $F15A, index $0E AND #$07 = the tile type under the object (types 0-4 have entries): AlignToGroundOnEmpty, AlignToTileTop, AlignToGroundNone, AlignToRisingSlope, AlignToFallingSlope
    .word AlignToGroundOnEmpty  ; F15D
    .word AlignToTileTop        ; F15F
    .word AlignToGroundNone     ; F161
    .word AlignToRisingSlope    ; F163
    .word AlignToFallingSlope   ; F165
AlignToGroundOnEmpty:
; tile type 0 under the object: look 8 pixels up and down for a type 1/3/4 tile and step onto it
    LDA #$F8                    ; F167
    JSR SetProbeAtVerticalEdge  ; F169
    JSR GetTileAtProbe          ; F16C
    LDA $0E                     ; F16F
    AND #$07                    ; F171
    CMP #$03                    ; F173
    BNE LF18C                   ; F175
    LDA ObjYLo,X                ; F177
    CLC                         ; F17A
    ADC #$F8                    ; F17B
    STA ObjYLo,X                ; F17D
    LDA ObjYHi,X                ; F180
    ADC #$FF                    ; F183
    STA ObjYHi,X                ; F185
    JSR AlignToRisingSlope      ; F188
    RTS                         ; F18B
LF18C:
    LDA #$F8                    ; F18C
    JSR SetProbeAtVerticalEdge  ; F18E
    JSR GetTileAtProbe          ; F191
    LDA $0E                     ; F194
    AND #$07                    ; F196
    CMP #$04                    ; F198
    BNE LF1B1                   ; F19A
    LDA ObjYLo,X                ; F19C
    CLC                         ; F19F
    ADC #$F8                    ; F1A0
    STA ObjYLo,X                ; F1A2
    LDA ObjYHi,X                ; F1A5
    ADC #$FF                    ; F1A8
    STA ObjYHi,X                ; F1AA
    JSR AlignToFallingSlope     ; F1AD
    RTS                         ; F1B0
LF1B1:
    LDA #$08                    ; F1B1
    JSR SetProbeAtVerticalEdge  ; F1B3
    JSR GetTileAtProbe          ; F1B6
    LDA $0E                     ; F1B9
    AND #$07                    ; F1BB
    CMP #$01                    ; F1BD
    BNE LF1D6                   ; F1BF
    LDA ObjYLo,X                ; F1C1
    CLC                         ; F1C4
    ADC #$08                    ; F1C5
    STA ObjYLo,X                ; F1C7
    LDA ObjYHi,X                ; F1CA
    ADC #$00                    ; F1CD
    STA ObjYHi,X                ; F1CF
    JSR AlignToTileTop          ; F1D2
    RTS                         ; F1D5
LF1D6:
    LDA #$08                    ; F1D6
    JSR SetProbeAtVerticalEdge  ; F1D8
    JSR GetTileAtProbe          ; F1DB
    LDA $0E                     ; F1DE
    AND #$07                    ; F1E0
    CMP #$03                    ; F1E2
    BNE LF1FB                   ; F1E4
    LDA ObjYLo,X                ; F1E6
    CLC                         ; F1E9
    ADC #$08                    ; F1EA
    STA ObjYLo,X                ; F1EC
    LDA ObjYHi,X                ; F1EF
    ADC #$00                    ; F1F2
    STA ObjYHi,X                ; F1F4
    JSR AlignToRisingSlope      ; F1F7
    RTS                         ; F1FA
LF1FB:
    LDA #$08                    ; F1FB
    JSR SetProbeAtVerticalEdge  ; F1FD
    JSR GetTileAtProbe          ; F200
    LDA $0E                     ; F203
    AND #$07                    ; F205
    CMP #$04                    ; F207
    BNE LF220                   ; F209
    LDA ObjYLo,X                ; F20B
    CLC                         ; F20E
    ADC #$08                    ; F20F
    STA ObjYLo,X                ; F211
    LDA ObjYHi,X                ; F214
    ADC #$00                    ; F217
    STA ObjYHi,X                ; F219
    JSR AlignToFallingSlope     ; F21C
    RTS                         ; F21F
LF220:
    JSR SetProbeAtCornerAhead   ; F220
    JSR GetTileAtProbe          ; F223
    LDA $0E                     ; F226
    AND #$07                    ; F228
    CMP #$01                    ; F22A
    BNE LF232                   ; F22C
    JSR AlignToTileTop          ; F22E
    RTS                         ; F231
LF232:
    JSR SetProbeAtCornerBehind  ; F232
    JSR GetTileAtProbe          ; F235
    LDA $0E                     ; F238
    AND #$07                    ; F23A
    CMP #$01                    ; F23C
    BNE LF244                   ; F23E
    JSR AlignToTileTop          ; F240
    RTS                         ; F243
LF244:
    CLC                         ; F244
    RTS                         ; F245
AlignToTileTop:
; object Y &= $F8; carry set
    LDA ObjYLo,X                ; F246
    AND #$F8                    ; F249
    STA ObjYLo,X                ; F24B
    SEC                         ; F24E
    RTS                         ; F24F
AlignToGroundNone:
; carry clear (tile type 2)
    CLC                         ; F250
    RTS                         ; F251
AlignToRisingSlope:
; object Y = tile top + 7 - (X & 7); carry set
    LDA ObjXLo,X                ; F252
    AND #$07                    ; F255
    STA Work10                  ; F257
    LDA ObjYLo,X                ; F259
    AND #$F8                    ; F25C
    STA Work11                  ; F25E
    LDA Work11                  ; F260
    CLC                         ; F262
    ADC #$07                    ; F263
    SEC                         ; F265
    SBC Work10                  ; F266
    STA ObjYLo,X                ; F268
    SEC                         ; F26B
    RTS                         ; F26C
AlignToFallingSlope:
; object Y = tile top + (X & 7); carry set
    LDA ObjXLo,X                ; F26D
    AND #$07                    ; F270
    STA Work10                  ; F272
    LDA ObjYLo,X                ; F274
    AND #$F8                    ; F277
    STA Work11                  ; F279
    LDA Work11                  ; F27B
    CLC                         ; F27D
    ADC #$00                    ; F27E
    CLC                         ; F280
    ADC Work10                  ; F281
    STA ObjYLo,X                ; F283
    SEC                         ; F286
    RTS                         ; F287
; data region $3AF288-$3AF28A (unused): start of a routine at $F288 that nothing calls (ground and wall probes with $EEE8/$EF21/$EFDC, JSR $EC91/$EC73; RTS at $F2A4/$F2BA/$F2BC; the rest are copies.py matches); decodes cleanly; no JSR/JMP operand, word or immediate pair for $F288 in banks 1D0-1D7
    .byte $BD,$B0,$0C,$C9,$80,$B0,$16,$20,$E8,$EE,$20,$DC,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$91,$EC,$20,$73,$EC,$38,$60,$20,$21,$EF
    .byte $20,$DC,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$91,$EC,$20,$73
    .byte $EC,$38,$60,$18,$60,$A5,$36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09
    .byte $01,$85,$36,$BD
; data region $3AF2CC-$3AF49A (unused): the end of the routine at $F2BD and ten more routines that nothing calls, all decoding cleanly to RTS: $F2D6 and $F2EF (flag bits in $0A28,X/$0920,X), $F323 (when $87 = $80: $F347, $F375, $F3AB, map speeds $7E/$7F from $0C68/$0CB0,X, $F3E1), $F347, $F375, $F3AB, $F3E1 (camera speed limits from the pads $80), $F442, $F45E and $F487 ($09B0/$09C8/$0998,X); same bytes in Fire Fight ($F371...) and Jewels ($F29B...); no JSR/JMP operand, word or immediate pair for $F2BD, $F2D6, $F323, $F442, $F45E or $F487 in banks 1D0-1D7, and the others are called only from these
    .byte $28,$0A,$29,$FD,$09,$01,$9D,$28,$0A,$60,$A5,$36,$29,$02,$F0,$12
    .byte $A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$28,$0A,$29,$FE,$09,$02,$9D
    .byte $28,$0A,$60,$BD,$28,$0A,$29,$01,$F0,$13,$BD,$28,$0A,$29,$FE,$9D
    .byte $28,$0A,$BD,$20,$09,$29,$BF,$29,$FD,$9D,$20,$09,$60,$BD,$28,$0A
    .byte $29,$02,$F0,$12,$BD,$28,$0A,$29,$FD,$9D,$28,$0A,$BD,$20,$09,$09
    .byte $40,$09,$02,$9D,$20,$09,$60,$A5,$87,$C9,$80,$D0,$1D,$20,$47,$F3
    .byte $BD,$28,$0A,$29,$40,$F0,$13,$20,$75,$F3,$20,$AB,$F3,$BD,$68,$0C
    .byte $85,$7E,$BD,$B0,$0C,$85,$7F,$20,$E1,$F3,$60,$BD,$B0,$0C,$C9,$80
    .byte $B0,$10,$20,$E8,$EE,$A5,$12,$C9,$F8,$90,$06,$20,$91,$EC,$20,$73
    .byte $EC,$60,$BD,$B0,$0C,$C9,$80,$90,$F9,$20,$21,$EF,$A5,$12,$C9,$08
    .byte $B0,$06,$20,$91,$EC,$20,$73,$EC,$60,$BD,$68,$0C,$C9,$80,$B0,$13
    .byte $A5,$80,$29,$04,$F0,$07,$BD,$60,$08,$C9,$78,$B0,$06,$A9,$00,$9D
    .byte $68,$0C,$60,$BD,$68,$0C,$C9,$80,$90,$14,$A5,$80,$29,$08,$F0,$09
    .byte $BD,$60,$08,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D,$68,$0C,$60,$BD
    .byte $B0,$0C,$C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$A8,$08,$C9
    .byte $80,$B0,$06,$A9,$00,$9D,$B0,$0C,$60,$BD,$B0,$0C,$C9,$80,$90,$14
    .byte $A5,$80,$29,$02,$F0,$09,$BD,$A8,$08,$C9,$80,$F0,$07,$90,$05,$A9
    .byte $00,$9D,$B0,$0C,$60,$A5,$80,$29,$04,$F0,$13,$BD,$60,$08,$38,$E5
    .byte $7E,$C9,$78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80
    .byte $29,$08,$F0,$11,$BD,$60,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E
    .byte $38,$E9,$01,$85,$7E,$A5,$80,$29,$04,$F0,$13,$BD,$A8,$08,$38,$E5
    .byte $7F,$C9,$80,$F0,$09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80
    .byte $29,$02,$F0,$11,$BD,$A8,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F
    .byte $38,$E9,$01,$85,$7F,$60,$20,$73,$EC,$A5,$36,$29,$01,$F0,$12,$A9
    .byte $00,$9D,$E0,$09,$A9,$01,$9D,$F8,$09,$A9,$00,$9D,$10,$0A,$20,$EF
    .byte $F2,$60,$BD,$B0,$09,$29,$80,$F0,$29,$BD,$60,$08,$38,$E9,$18,$C9
    .byte $08,$B0,$09,$A9,$00,$9D,$B0,$09,$9D,$C8,$09,$60,$A5,$36,$29,$80
    .byte $D0,$08,$A9,$00,$9D,$B0,$09,$9D,$C8,$09,$60,$BD,$B0,$09,$29,$80
    .byte $D0,$0C,$BD,$B0,$09,$C9,$07,$90,$05,$A9,$00,$9D,$98,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F49B
    ORA #$20                    ; F49D
    STA NMIFlag                 ; F49F
    LDX #$00                    ; F4A1
    STX CurObjSlot              ; F4A3
LF4A5:
    LDX CurObjSlot              ; F4A5
    LDA ObjConvert,X            ; F4A7
    AND #$C0                    ; F4AA
    BEQ LF4FF                   ; F4AC
    LDA ObjFrame,X              ; F4AE
    CMP #$FF                    ; F4B1
    BEQ LF4FF                   ; F4B3
    LDA ObjMoveMask,X           ; F4B5
    AND #$80                    ; F4B8
    BNE LF4DC                   ; F4BA
    LDA ObjYLo,X                ; F4BC
    SEC                         ; F4BF
    SBC CameraY                 ; F4C0
    STA ObjDispY,X              ; F4C2
    LDA ObjYHi,X                ; F4C5
    SBC CameraY+1               ; F4C8
    BNE LF4FF                   ; F4CA
    LDA ObjXLo,X                ; F4CC
    SEC                         ; F4CF
    SBC CameraX                 ; F4D0
    STA ObjDispX,X              ; F4D2
    LDA ObjXHi,X                ; F4D5
    SBC CameraX+1               ; F4D8
    BNE LF4FF                   ; F4DA
LF4DC:
    LDA ObjDispY,X              ; F4DC
    STA SpawnY                  ; F4DF
    LDA ObjDispX,X              ; F4E2
    STA SpawnX                  ; F4E5
    LDA ObjFlags,X              ; F4E8
    STA SpawnFlags              ; F4EB
    LDA ObjSpriteAttr,X         ; F4EE
    STA SpawnSpriteAttr         ; F4F1
    LDA ObjFrameBank,X          ; F4F4
    STA Addr8000Bank            ; F4F7
    JSR MapRom8000              ; F4F9
    JSR DrawObject              ; F4FC
LF4FF:
    LDX CurObjSlot              ; F4FF
    INX                         ; F501
    STX CurObjSlot              ; F502
    CPX #$18                    ; F504
    BNE LF4A5                   ; F506
    LDA NMIFlag                 ; F508
    AND #$DF                    ; F50A
    STA NMIFlag                 ; F50C
    RTS                         ; F50E
DrawObject:
; one object from its frame record (pointer table at $8001 in its own bank): on a new frame (bit 7 of $0AB8) SetObjectChrBanks, SetObjectPalettes, SetObjectHitbox; then DrawObjectSprites
    LDA ObjFrame,X              ; F50F
    ASL A                       ; F512
    TAY                         ; F513
    LDA B1D5_8001,Y             ; F514
    STA $04                     ; F517
    LDA B1D5_8001+1,Y           ; F519
    STA $05                     ; F51C
    BCC LF52A                   ; F51E
    LDA B1D5_8101,Y             ; F520
    STA $04                     ; F523
    LDA B1D5_8101+1,Y           ; F525
    STA $05                     ; F528
LF52A:
    LDA ObjHitClass,X           ; F52A
    AND #$80                    ; F52D
    BEQ LF542                   ; F52F
    JSR SetObjectChrBanks       ; F531
    JSR SetObjectPalettes       ; F534
    JSR SetObjectHitbox         ; F537
    LDA ObjHitClass,X           ; F53A
    AND #$7F                    ; F53D
    STA ObjHitClass,X           ; F53F
LF542:
    JSR DrawObjectSprites       ; F542
    RTS                         ; F545
SetObjectHitbox:
    LDY #$0A                    ; F546
    LDA ($04),Y                 ; F548
    STA ObjHitTop,X             ; F54A
    INY                         ; F54D
    LDA ($04),Y                 ; F54E
    STA ObjHitLeft,X            ; F550
    INY                         ; F553
    LDA ($04),Y                 ; F554
    STA ObjHitBottom,X          ; F556
    INY                         ; F559
    LDA ($04),Y                 ; F55A
    STA ObjHitRight,X           ; F55C
    INY                         ; F55F
    LDA ($04),Y                 ; F560
    STA ObjHitTop2,X            ; F562
    INY                         ; F565
    LDA ($04),Y                 ; F566
    STA ObjHitLeft2,X           ; F568
    INY                         ; F56B
    LDA ($04),Y                 ; F56C
    STA ObjHitBottom2,X         ; F56E
    INY                         ; F571
    LDA ($04),Y                 ; F572
    STA ObjHitRight2,X          ; F574
    RTS                         ; F577
SetObjectChrBanks:
    LDY #$00                    ; F578
    LDA ($04),Y                 ; F57A
    STA $00                     ; F57C
    INY                         ; F57E
    LDA ($04),Y                 ; F57F
    STA $01                     ; F581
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
    LSR $01                     ; F597
    ROR $00                     ; F599
    LDA Reg2010_Shadow          ; F59B
    AND #$08                    ; F59D
    BEQ LF5AC                   ; F59F
    LDA LaunchChrBase           ; F5A1
    ASL A                       ; F5A3
    CLC                         ; F5A4
    .byte $69,$00,$18,$65,$00,$85,$00
LF5AC:
    LDA Reg2010_Shadow          ; F5AC
    AND #$08                    ; F5AE
    BNE LF5C0                   ; F5B0
    LDA LaunchChrBase           ; F5B2
    ASL A                       ; F5B4
    CLC                         ; F5B5
    ADC #$00                    ; F5B6
    ASL A                       ; F5B8
    ASL A                       ; F5B9
    ASL A                       ; F5BA
    CLC                         ; F5BB
    ADC $00                     ; F5BC
    STA $00                     ; F5BE
LF5C0:
    LDA SpawnSpriteAttr         ; F5C0
    AND #$07                    ; F5C3
    STA $01                     ; F5C5
    LDA SpawnSpriteAttr         ; F5C7
    AND #$F0                    ; F5CA
    LSR A                       ; F5CC
    LSR A                       ; F5CD
    LSR A                       ; F5CE
    LSR A                       ; F5CF
    LSR A                       ; F5D0
    LSR A                       ; F5D1
    TAY                         ; F5D2
LF5D3:
    LDA $00                     ; F5D3
    STA a:ChrBank1000,Y         ; F5D5
    INY                         ; F5D8
    TYA                         ; F5D9
    AND #$03                    ; F5DA
    TAY                         ; F5DC
    INC $00                     ; F5DD
    DEC $01                     ; F5DF
    BNE LF5D3                   ; F5E1
    RTS                         ; F5E3
SetObjectPalettes:
    LDX #$00                    ; F5E4
    LDY #$02                    ; F5E6
    STY $03                     ; F5E8
SetObjectPalettesNext:
    LDY $03                     ; F5EA
    LDA ($04),Y                 ; F5EC
    STA $00                     ; F5EE
    INY                         ; F5F0
    LDA ($04),Y                 ; F5F1
    STA $01                     ; F5F3
    INY                         ; F5F5
    STY $03                     ; F5F6
    LDA $00                     ; F5F8
    ORA $01                     ; F5FA
    BNE LF601                   ; F5FC
    JMP SetObjectPalettesLoop   ; F5FE
LF601:
    LDA $03                     ; F601
    SEC                         ; F603
    SBC #$04                    ; F604
    ASL A                       ; F606
    CLC                         ; F607
    ADC #$10                    ; F608
    TAX                         ; F60A
    LDY #$00                    ; F60B
    INY                         ; F60D
    INX                         ; F60E
    LDA ($00),Y                 ; F60F
    INY                         ; F611
    STA PaletteBuffer,X         ; F612
    INX                         ; F615
    LDA ($00),Y                 ; F616
    INY                         ; F618
    STA PaletteBuffer,X         ; F619
    INX                         ; F61C
    LDA ($00),Y                 ; F61D
    INY                         ; F61F
    STA PaletteBuffer,X         ; F620
    INX                         ; F623
    TXA                         ; F624
    SEC                         ; F625
    SBC #$04                    ; F626
    CLC                         ; F628
    ADC #$20                    ; F629
    TAX                         ; F62B
    LDA ($00),Y                 ; F62C
    INY                         ; F62E
    STA PaletteBuffer,X         ; F62F
    INX                         ; F632
    LDA ($00),Y                 ; F633
    INY                         ; F635
    STA PaletteBuffer,X         ; F636
    INX                         ; F639
    LDA ($00),Y                 ; F63A
    INY                         ; F63C
    STA PaletteBuffer,X         ; F63D
    INX                         ; F640
    LDA ($00),Y                 ; F641
    INY                         ; F643
    STA PaletteBuffer,X         ; F644
    INX                         ; F647
    TXA                         ; F648
    SEC                         ; F649
    SBC #$04                    ; F64A
    CLC                         ; F64C
    ADC #$20                    ; F64D
    TAX                         ; F64F
    LDA ($00),Y                 ; F650
    INY                         ; F652
    STA PaletteBuffer,X         ; F653
    INX                         ; F656
    LDA ($00),Y                 ; F657
    INY                         ; F659
    STA PaletteBuffer,X         ; F65A
    INX                         ; F65D
    LDA ($00),Y                 ; F65E
    INY                         ; F660
    STA PaletteBuffer,X         ; F661
    INX                         ; F664
    LDA ($00),Y                 ; F665
    INY                         ; F667
    STA PaletteBuffer,X         ; F668
    INX                         ; F66B
    TXA                         ; F66C
    SEC                         ; F66D
    SBC #$04                    ; F66E
    CLC                         ; F670
    ADC #$20                    ; F671
    TAX                         ; F673
    LDA ($00),Y                 ; F674
    INY                         ; F676
    STA PaletteBuffer,X         ; F677
    INX                         ; F67A
    LDA ($00),Y                 ; F67B
    INY                         ; F67D
    STA PaletteBuffer,X         ; F67E
    INX                         ; F681
    LDA ($00),Y                 ; F682
    INY                         ; F684
    STA PaletteBuffer,X         ; F685
    INX                         ; F688
    LDA ($00),Y                 ; F689
    INY                         ; F68B
    STA PaletteBuffer,X         ; F68C
    INX                         ; F68F
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16
    LDY $03                     ; F690
    CPY #$0A                    ; F692
    BEQ LF699                   ; F694
    JMP SetObjectPalettesNext   ; F696
LF699:
    LDX CurObjSlot              ; F699
    RTS                         ; F69B
DrawObjectSprites:
    LDY #$13                    ; F69C
    LDA ($04),Y                 ; F69E
    STA $06                     ; F6A0
    INY                         ; F6A2
LF6A3:
    LDX OAMRotate               ; F6A3
    LDA ($04),Y                 ; F6A5
    CLC                         ; F6A7
    ADC SpawnY                  ; F6A8
    STA OAMBuffer,X             ; F6AB
    INY                         ; F6AE
    LDA ($04),Y                 ; F6AF
    CLC                         ; F6B1
    ADC SpawnX                  ; F6B2
    STA OAMSprites+3,X          ; F6B5
    INY                         ; F6B8
    LDA SpawnSpriteAttr         ; F6B9
    AND #$F0                    ; F6BC
    CLC                         ; F6BE
    ADC ($04),Y                 ; F6BF
    STA OAMSprites+1,X          ; F6C1
    INY                         ; F6C4
    LDA SpawnFlags              ; F6C5
    AND #$21                    ; F6C8
    EOR ($04),Y                 ; F6CA
    STA OAMSprites+2,X          ; F6CC
    INY                         ; F6CF
    LDA SpawnX                  ; F6D0
    SEC                         ; F6D3
    SBC OAMSprites+3,X          ; F6D4
    BCS LF6DB                   ; F6D7
    EOR #$FF                    ; F6D9
LF6DB:
    CMP #$80                    ; F6DB
    BCC LF6E4                   ; F6DD
    LDA #$F4                    ; F6DF
    STA OAMBuffer,X             ; F6E1
LF6E4:
    LDA OAMRotate               ; F6E4
    CLC                         ; F6E6
    ADC #$C4                    ; F6E7
    STA OAMRotate               ; F6E9
    DEC $06                     ; F6EB
    BNE LF6A3                   ; F6ED
    RTS                         ; F6EF
ClrACTFun:
    LDA #$F8                    ; F6F0
    STA OAMBuffer               ; F6F2
    STA OAMSprites+4            ; F6F5
    STA OAMSprites+8            ; F6F8
    STA OAMSprites+12           ; F6FB
    STA OAMSprites+16           ; F6FE
    STA OAMSprites+20           ; F701
    STA OAMSprites+24           ; F704
    STA OAMSprites+28           ; F707
    STA OAMSprites+32           ; F70A
    STA OAMSprites+36           ; F70D
    STA OAMSprites+40           ; F710
    STA OAMSprites+44           ; F713
    STA OAMSprites+48           ; F716
    STA OAMSprites+52           ; F719
    STA OAMSprites+56           ; F71C
    STA OAMSprites+60           ; F71F
    STA OAMSprites+64           ; F722
    STA OAMSprites+68           ; F725
    STA OAMSprites+72           ; F728
    STA OAMSprites+76           ; F72B
    STA OAMSprites+80           ; F72E
    STA OAMSprites+84           ; F731
    STA OAMSprites+88           ; F734
    STA OAMSprites+92           ; F737
    STA OAMSprites+96           ; F73A
    STA OAMSprites+100          ; F73D
    STA OAMSprites+104          ; F740
    STA OAMSprites+108          ; F743
    STA OAMSprites+112          ; F746
    STA OAMSprites+116          ; F749
    STA OAMSprites+120          ; F74C
    STA OAMSprites+124          ; F74F
    STA OAMSprites+128          ; F752
    STA OAMSprites+132          ; F755
    STA OAMSprites+136          ; F758
    STA OAMSprites+140          ; F75B
    STA OAMSprites+144          ; F75E
    STA OAMSprites+148          ; F761
    STA OAMSprites+152          ; F764
    STA OAMSprites+156          ; F767
    STA OAMSprites+160          ; F76A
    STA OAMSprites+164          ; F76D
    STA OAMSprites+168          ; F770
    STA OAMSprites+172          ; F773
    STA OAMSprites+176          ; F776
    STA OAMSprites+180          ; F779
    STA OAMSprites+184          ; F77C
    STA OAMSprites+188          ; F77F
    STA OAMSprites+192          ; F782
    STA OAMSprites+196          ; F785
    STA OAMSprites+200          ; F788
    STA OAMSprites+204          ; F78B
    STA OAMSprites+208          ; F78E
    STA OAMSprites+212          ; F791
    STA OAMSprites+216          ; F794
    STA OAMSprites+220          ; F797
    STA OAMSprites+224          ; F79A
    STA OAMSprites+228          ; F79D
    STA OAMSprites+232          ; F7A0
    STA OAMSprites+236          ; F7A3
    STA OAMSprites+240          ; F7A6
    STA OAMSprites+244          ; F7A9
    STA OAMSprites+248          ; F7AC
    STA OAMSprites+252          ; F7AF
    LDA OAMRotate               ; F7B2
    CLC                         ; F7B4
    ADC #$4C                    ; F7B5
    STA OAMRotate               ; F7B7
    RTS                         ; F7B9
DrawSpriteByIndex:
    ASL A                       ; F7BA
    TAY                         ; F7BB
    LDA $8001,Y                 ; F7BC
    STA $04                     ; F7BF
    LDA $8002,Y                 ; F7C1
    STA $05                     ; F7C4
    BCC LF7D2                   ; F7C6
    LDA $8101,Y                 ; F7C8
    STA $04                     ; F7CB
    LDA $8102,Y                 ; F7CD
    STA $05                     ; F7D0
LF7D2:
    JSR DrawObjectSprites       ; F7D2
    RTS                         ; F7D5
; data region $3AF7D6-$3AF801 (unused): palette loaders that nothing calls: $F7D6 calls $F7E3, $F7EB, $F7F3 and $F7FB, each LDY #$00/$10/$20/$30 / LDX #$00/$04/$08/$0C / JSR CopyPaletteBlock ($F803) / RTS; decode cleanly; no JSR/JMP operand, word or immediate pair for $F7D6 in banks 1D0-1D7 and the others are called only from it
    .byte $20,$E3,$F7,$20,$EB,$F7,$20,$F3,$F7,$20,$FB,$F7,$60,$A0,$00,$A2
    .byte $00,$20,$03,$F8,$60,$A0,$10,$A2,$04,$20,$03,$F8,$60,$A0,$20,$A2
    .byte $08,$20,$03,$F8,$60,$A0,$30,$A2,$0C,$20,$03,$F8,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F803
    STA PaletteBytes+16,X       ; F805
    INY                         ; F808
    LDA ($04),Y                 ; F809
    STA PaletteBytes+17,X       ; F80B
    INY                         ; F80E
    LDA ($04),Y                 ; F80F
    STA PaletteBytes+18,X       ; F811
    INY                         ; F814
    LDA ($04),Y                 ; F815
    STA PaletteBytes+19,X       ; F817
    INY                         ; F81A
    LDA ($04),Y                 ; F81B
    STA PaletteBytes+48,X       ; F81D
    INY                         ; F820
    LDA ($04),Y                 ; F821
    STA PaletteBytes+49,X       ; F823
    INY                         ; F826
    LDA ($04),Y                 ; F827
    STA PaletteBytes+50,X       ; F829
    INY                         ; F82C
    LDA ($04),Y                 ; F82D
    STA PaletteBytes+51,X       ; F82F
    INY                         ; F832
    LDA ($04),Y                 ; F833
    STA PaletteBytes+80,X       ; F835
    INY                         ; F838
    LDA ($04),Y                 ; F839
    STA PaletteBytes+81,X       ; F83B
    INY                         ; F83E
    LDA ($04),Y                 ; F83F
    STA PaletteBytes+82,X       ; F841
    INY                         ; F844
    LDA ($04),Y                 ; F845
    STA PaletteBytes+83,X       ; F847
    INY                         ; F84A
    LDA ($04),Y                 ; F84B
    STA PaletteBytes+112,X      ; F84D
    INY                         ; F850
    LDA ($04),Y                 ; F851
    STA PaletteBytes+113,X      ; F853
    INY                         ; F856
    LDA ($04),Y                 ; F857
    STA PaletteBytes+114,X      ; F859
    INY                         ; F85C
    LDA ($04),Y                 ; F85D
    STA PaletteBytes+115,X      ; F85F
    LDA PaletteBuffer,X         ; F862
    STA PaletteBytes+16,X       ; F865
    RTS                         ; F868
ProMain:
    CLD                         ; F869
    SEI                         ; F86A
    LDX #$FF                    ; F86B
    TXS                         ; F86D
    LDA #$00                    ; F86E
    STA PPUCTRL                 ; F870
    STA PPUMASK                 ; F873
    STA PPUSCROLL               ; F876
    STA PPUSCROLL               ; F879
    STA VT_TIMER_IRQOFF         ; F87C
    LDX #$02                    ; F87F
LF881:
    BIT PPUSTATUS               ; F881
    BPL LF881                   ; F884
LF886:
    BIT PPUSTATUS               ; F886
    BMI LF886                   ; F889
    DEX                         ; F88B
    BNE LF881                   ; F88C
    LDA #$C0                    ; F88E
    STA JOY2                    ; F890
    LDX #$00                    ; F893
    LDA #$3F                    ; F895
    STA PPUADDR                 ; F897
    LDA #$00                    ; F89A
    STA PPUADDR                 ; F89C
LF89F:
    LDA #$3F                    ; F89F
    STA PPUDATA                 ; F8A1
    DEX                         ; F8A4
    BNE LF89F                   ; F8A5
    LDA #$20                    ; F8A7
    STA PPUADDR                 ; F8A9
    LDA #$00                    ; F8AC
    STA PPUADDR                 ; F8AE
    LDX #$00                    ; F8B1
    LDY #$00                    ; F8B3
LF8B5:
    LDA #$00                    ; F8B5
    STA PPUDATA                 ; F8B7
    INY                         ; F8BA
    BNE LF8B5                   ; F8BB
    INX                         ; F8BD
    CPX #$10                    ; F8BE
    BNE LF8B5                   ; F8C0
    LDA #$00                    ; F8C2
    LDX #$00                    ; F8C4
LF8C6:
    STA $00,X                   ; F8C6
    STA OAMBuffer,X             ; F8C8
    STA VramQueue,X             ; F8CB
    STA PaletteBuffer,X         ; F8CE
    STA MapWrap,X               ; F8D1
    STA $0600,X                 ; F8D4
    STA $0700,X                 ; F8D7
    INX                         ; F8DA
    BNE LF8C6                   ; F8DB
    LDA MenuArg2018             ; F8DD
    STA Reg2018_Shadow          ; F8E0
    LDA MenuArgChrBase          ; F8E2
    STA LaunchChrBase           ; F8E5
    LDA MenuArgSubGame          ; F8E7
    STA LaunchSubGame           ; F8EA
    LDA #$00                    ; F8EC
    STA SND_CHN                 ; F8EE
    LDA #<NMIAPPFun             ; F8F1
    STA NMIFunPtr               ; F8F3
    LDA #>NMIAPPFun             ; F8F5
    STA NMIFunPtrHi             ; F8F7
    LDA #<LFAA6                 ; F8F9
    STA IRQFunPtr               ; F8FB
    LDA #>LFAA6                 ; F8FD
    STA IRQFunPtrHi             ; F8FF
    LDA #$00                    ; F901
    STA IRQEnable               ; F903
    LDA #$FF                    ; F905
    STA PortC000Val             ; F907
    LDA #$80                    ; F909
    STA PPUCTRL                 ; F90B
    LDA #$1E                    ; F90E
    STA PPUMASK                 ; F910
    CLI                         ; F913
PM_L0:
    LDA NMIFlag                 ; F914
    ORA #$80                    ; F916
    STA NMIFlag                 ; F918
    JSR ClrACTFun               ; F91A
    JSR BiosKeyFun              ; F91D
    JSR AllEVTCVTFun            ; F920
    JSR AllEVTPosiFun           ; F923
    JSR SpawnMapObjects         ; F926
    JSR RunStateMachine         ; F929
    JSR CheckHitsSlot0With13to21; F92C
    JSR CheckHitsSlots1to6With10to12; F92F
    JSR PlayerRunFun            ; F932
    JSR UpdateMapScroll         ; F935
    JSR AllEVTRunFun            ; F938
    JSR AllEVTActFunBanked      ; F93B
    JSR ClearHitFlags           ; F93E
    JSR DrawObjects             ; F941
    LDA NMIFlag                 ; F944
    AND #$7F                    ; F946
    STA NMIFlag                 ; F948
    JSR WaitNMI                 ; F94A
    JMP PM_L0                   ; F94D
AllEVTCVTFun:
; EVTCVTFun for each of the 24 objects whose $0A28 bit 7 is set, with its program bank ($0BF0) at $A000
    LDX #$00                    ; F950
LF952:
    LDA ObjConvert,X            ; F952
    AND #$80                    ; F955
    BEQ LF964                   ; F957
    LDA ObjProBank,X            ; F959
    STA AddrA000Bank            ; F95C
    JSR MapRomA000              ; F95E
    JSR EVTCVTFun               ; F961
LF964:
    INX                         ; F964
    CPX #$18                    ; F965
    BNE LF952                   ; F967
    RTS                         ; F969
AllEVTPosiFun:
; EVTPosiFun for each of the 24 objects whose $0A28 bit 6 is set
    LDX #$00                    ; F96A
LF96C:
    LDA ObjConvert,X            ; F96C
    AND #$40                    ; F96F
    BEQ LF976                   ; F971
    JSR EVTPosiFun              ; F973
LF976:
    INX                         ; F976
    CPX #$18                    ; F977
    BNE LF96C                   ; F979
    RTS                         ; F97B
PlayerRunFun:
    LDX #$00                    ; F97C
LF97E:
    LDA ObjConvert,X            ; F97E
    AND #$40                    ; F981
    BEQ LF990                   ; F983
    LDA ObjProBank,X            ; F985
    STA AddrA000Bank            ; F988
    JSR MapRomA000              ; F98A
    JSR EVTRunFun               ; F98D
LF990:
    INX                         ; F990
    CPX #$01                    ; F991
    BNE LF97E                   ; F993
    RTS                         ; F995
AllEVTRunFun:
; EVTRunFun for objects 1-23 whose $0A28 bit 6 is set, with their program bank at $A000
    LDX #$01                    ; F996
LF998:
    LDA ObjConvert,X            ; F998
    AND #$40                    ; F99B
    BEQ LF9AA                   ; F99D
    LDA ObjProBank,X            ; F99F
    STA AddrA000Bank            ; F9A2
    JSR MapRomA000              ; F9A4
    JSR EVTRunFun               ; F9A7
LF9AA:
    INX                         ; F9AA
    CPX #$18                    ; F9AB
    BNE LF998                   ; F9AD
    RTS                         ; F9AF
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9B0
    AND #$F7                    ; F9B2
    STA NMIFlag                 ; F9B4
    LDX #$00                    ; F9B6
LF9B8:
    LDA ObjConvert,X            ; F9B8
    AND #$40                    ; F9BB
    BEQ LF9CA                   ; F9BD
    LDA ObjProBank,X            ; F9BF
    STA AddrA000Bank            ; F9C2
    JSR MapRomA000              ; F9C4
    JSR EVTActFun               ; F9C7
LF9CA:
    INX                         ; F9CA
    CPX #$18                    ; F9CB
    BNE LF9B8                   ; F9CD
    RTS                         ; F9CF
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F9D0
LF9D2:
    LDA ObjConvert,X            ; F9D2
    AND #$40                    ; F9D5
    BEQ LF9EC                   ; F9D7
    LDA ObjMoveMask,X           ; F9D9
    AND #$80                    ; F9DC
    BNE LF9EC                   ; F9DE
    LDA ObjYLo,X                ; F9E0
    STA ObjDispY,X              ; F9E3
    LDA ObjXLo,X                ; F9E6
    STA ObjDispX,X              ; F9E9
LF9EC:
    INX                         ; F9EC
    CPX #$18                    ; F9ED
    BNE LF9D2                   ; F9EF
    RTS                         ; F9F1
NMI:
    PHP                         ; F9F2
    PHA                         ; F9F3
    TXA                         ; F9F4
    PHA                         ; F9F5
    TYA                         ; F9F6
    PHA                         ; F9F7
    JSR JmpNMIFunPtr            ; F9F8
    LDA Addr8000Bank            ; F9FB
    PHA                         ; F9FD
    LDA #$0A                    ; F9FE
    STA Addr8000Bank            ; FA00
    JSR MapRom8000              ; FA02
    JSR UpdateSound             ; FA05
    PLA                         ; FA08
    STA Addr8000Bank            ; FA09
    JSR MapRom8000              ; FA0B
    PLA                         ; FA0E
    TAY                         ; FA0F
    PLA                         ; FA10
    TAX                         ; FA11
    PLA                         ; FA12
    PLP                         ; FA13
    RTI                         ; FA14
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA15
; data region $3AFA18-$3AFA18 (unused): a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr): no branch, call or word reaches $FA18
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA19
    LDA #$00                    ; FA1C
    STA NmiClearedBytes         ; FA1E
    STA NmiClearedBytes+1       ; FA20
    STA NmiClearedBytes+2       ; FA22
    JSR RestartIrqTimer         ; FA24
    LDA PPUCTRL_Shadow          ; FA27
    AND #$7F                    ; FA29
    STA PPUCTRL                 ; FA2B
    LDA PPUMASK_Shadow          ; FA2E
    AND #$E7                    ; FA30
    STA PPUMASK                 ; FA32
    LDA NMIFlag                 ; FA35
    AND #$80                    ; FA37
    BNE LFA6C                   ; FA39
    LDA FrameCounter            ; FA3B
    CLC                         ; FA3D
    ADC #$01                    ; FA3E
    STA FrameCounter            ; FA40
    LDA FrameCounterMid         ; FA42
    ADC #$00                    ; FA44
    STA FrameCounterMid         ; FA46
    LDA FrameCounterHi          ; FA48
    ADC #$00                    ; FA4A
    STA FrameCounterHi          ; FA4C
    JSR WriteChrBanks           ; FA4E
    JSR NmiVramBurst            ; FA51
    JSR NmiVramBurstColumn      ; FA54
    JSR FlushVramQueue          ; FA57
    JSR UploadPalette           ; FA5A
    LDA #$00                    ; FA5D
    STA VT_DMACTRL              ; FA5F
    LDA #$00                    ; FA62
    STA OAMADDR                 ; FA64
    LDA #$02                    ; FA67
    STA OAMDMA                  ; FA69
LFA6C:
    LDA ScrollX                 ; FA6C
    STA PPUSCROLL               ; FA6E
    LDA ScrollY                 ; FA71
    STA PPUSCROLL               ; FA73
    LDA Reg4106_Shadow          ; FA76
    STA VT_4106                 ; FA78
    LDA Reg2010_Shadow          ; FA7B
    STA VT_GFXCTRL1             ; FA7D
    LDA Reg2018_Shadow          ; FA80
    STA VT_CHR_VA18             ; FA82
    LDA PPUCTRL_Shadow          ; FA85
    ORA #$80                    ; FA87
    STA PPUCTRL                 ; FA89
    LDA PPUMASK_Shadow          ; FA8C
    STA PPUMASK                 ; FA8E
    RTS                         ; FA91
IRQ:
    PHP                         ; FA92
    PHA                         ; FA93
    TXA                         ; FA94
    PHA                         ; FA95
    TYA                         ; FA96
    PHA                         ; FA97
    JSR JmpIRQFunPtr            ; FA98
    PLA                         ; FA9B
    TAY                         ; FA9C
    PLA                         ; FA9D
    TAX                         ; FA9E
    PLA                         ; FA9F
    PLP                         ; FAA0
    RTI                         ; FAA1
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FAA2
    .byte $60
LFAA6:
    LDY #$0A                    ; FAA6
LFAA8:
    DEY                         ; FAA8
    BNE LFAA8                   ; FAA9
    LDA #$00                    ; FAAB
    STA VT_TIMER_IRQOFF         ; FAAD
    LDA IrqPpuAddrHi            ; FAB0
    STA PPUADDR                 ; FAB2
    LDA IrqPpuAddrLo            ; FAB5
    STA PPUADDR                 ; FAB7
    LDA IrqScrollX              ; FABA
    STA PPUSCROLL               ; FABC
    LDA IrqScrollY              ; FABF
    STA PPUSCROLL               ; FAC1
    LDA IrqPPUCTRL              ; FAC4
    STA PPUCTRL                 ; FAC6
    LDA IrqPPUMASK              ; FAC9
    STA PPUMASK                 ; FACB
    RTS                         ; FACE
LFACF:
    .byte $00
LFAD0:
    .byte $00
LFAD1:
    .byte $00
LFAD2:
    .byte $00
LFAD3:
    .byte $00
LFAD4:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAD5
    CLD                         ; FAD7
    SEI                         ; FAD8
    LDX #$FF                    ; FAD9
    TXS                         ; FADB
    LDA #$00                    ; FADC
    STA PPUCTRL                 ; FADE
    STA PPUMASK                 ; FAE1
    STA PPUSCROLL               ; FAE4
    STA PPUSCROLL               ; FAE7
    STA VT_TIMER_IRQOFF         ; FAEA
    LDA #$00                    ; FAED
    STA SND_CHN                 ; FAEF
    LDA #$C0                    ; FAF2
    STA JOY2                    ; FAF4
LFAF7:
    LDA PPUSTATUS               ; FAF7
    BMI LFAF7                   ; FAFA
LFAFC:
    LDA PPUSTATUS               ; FAFC
    BPL LFAFC                   ; FAFF
    LDA #$3F                    ; FB01
    STA PPUADDR                 ; FB03
    LDA #$00                    ; FB06
    STA PPUADDR                 ; FB08
    LDX #$00                    ; FB0B
LFB0D:
    LDA #$0E                    ; FB0D
    STA PPUDATA                 ; FB0F
    INX                         ; FB12
    BNE LFB0D                   ; FB13
    TYA                         ; FB15
    PHA                         ; FB16
    LDA LFACF,Y                 ; FB17
    PHA                         ; FB1A
    LDA LFAD0,Y                 ; FB1B
    PHA                         ; FB1E
    LDA LFAD1,Y                 ; FB1F
    PHA                         ; FB22
    LDA LFAD2,Y                 ; FB23
    PHA                         ; FB26
    LDA LFAD3,Y                 ; FB27
    PHA                         ; FB2A
    LDA LFAD4,Y                 ; FB2B
    PHA                         ; FB2E
    LDX #$00                    ; FB2F
LFB31:
    LDA LFB43,X                 ; FB31
    STA MapRowStrip,X           ; FB34
    INX                         ; FB37
    TXA                         ; FB38
    CLC                         ; FB39
    ADC #$43                    ; FB3A
    CMP #$6F                    ; FB3C
    BNE LFB31                   ; FB3E
    JMP MapRowStrip             ; FB40
LFB43:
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
LFDFC:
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $3AFFFE-$3AFFFF (table): the 6502 IRQ/BRK vector at $FFFE (the word IRQ, after the NMI and reset vectors that the CPU read); the CPU fetches it only on an IRQ or BRK, which no recording had
    .addr IRQ                   ; FFFE
