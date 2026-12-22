; Fun Moves -- bank $0FF, file $1FE000-$1FFFFF, CPU $E000-$FFFF
; code 5115 bytes, CPU data 86, graphics 0, untouched 5433
.segment "BANK_0FF"

; data region $1FE000-$1FE000 (unused): bank 0FF $E000: bank ID byte, the bank's offset in the module in 4 KB units ($1E; banks $0FC-$0FE hold $18, $1A, $1C at $A000/$8000, the same scheme as Lawn Gems and Jewels); nothing reads it
    .byte $1E
; data region $1FE001-$1FE027 (unused): bank 0FF: five routines on a byte stack at $0600 indexed by $0D that decode cleanly, each ending RTS: $E001 init ($0D = $FF), $E006 push A (DEX/STA $0600,X), $E00F pop (LDA $0600,X/INC), $E017 push and $E020 pop through Y; no JSR/JMP or pointer to $E001-$E027 in the module; the same bytes are unread in Quick Shot, Leap and Free Throws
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
; data region $1FE17A-$1FE189 (unused): bank 0FF: SetStateMinor ($E17A STA $2E / RTS), NextStateMinor ($E17D: $2E & $F0 + $10) and IncStateMinor ($E187 INC $2E), the kernel routines of docs/kernel.md; nothing in Fun Moves calls them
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
NmiVramColumnBurst:
; when $87 bit 5 is set: clears it, sets PPU increment 32 and pushes 30 bytes from the stack page to the PPU address in $8A/$8B (the column partner of NmiVramBurst, bit 4)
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
; data region $1FE2FB-$1FE369 (code): code that decoded code at $E2FA (bank 0FF) branches, falls or calls into; not decoded by disasm.py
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
SetTimerIrq:
; IRQEnable 0: $4103 = 0 (timer IRQ off); else PortC000Val to $4101/$4102 and a write to $4103+IRQEnable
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
; data region $1FE47C-$1FE485 (table): bank 0FF: low bytes ($E47C) and high bytes ($E481) of 10000, 1000, 100, 10, 1, read by the library routine at $E450 (LDA $E47C,Y / LDA $E481,Y, Y = 0-4, dividing by each with Divide32by16), which itself never runs
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $1FE486-$1FE658 (unused): bank 0FF: library routines that decode cleanly, each ending RTS: $E486 (add $0E/$0F to the word at $0514 + 2 * $0502), $E49D (insert $00/$01 into the sorted word list at $0516), $E504 (adds $0545/$0546 into $0528-$052B, flipping $18 on each carry) and $E5C5 (fills $7900,X and $7B00,X from a ROM table at ($04) and the row patterns at $E659); no JSR/JMP or pointer to them in the module; the same 1131 bytes are unread in Leap and Free Throws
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
; data region $1FE659-$1FE878 (unused): bank 0FF: table of 16 words $E679 + 32 * k read by the unused routine $E5C5 (LDA $E659,Y with ($053B & $0F) * 2), and the 16 rows of 32 bytes of 0/1 they point to ($E679-$E878)
    .byte $79,$E6,$99,$E6,$B9,$E6,$D9,$E6,$F9,$E6,$19,$E7,$39,$E7,$59,$E7
    .byte $79,$E7,$99,$E7,$B9,$E7,$D9,$E7,$F9,$E7,$19,$E8,$39,$E8,$59,$E8
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00
    .byte $00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$01,$00,$00,$01
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$01,$00,$01,$00,$00,$00,$01,$00,$01,$00,$00,$01,$00,$00,$00
    .byte $01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$00,$00,$01,$01,$00,$00
    .byte $01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$01,$00,$01,$01,$00,$00
    .byte $01,$01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$01,$00,$01,$00,$00,$01,$01,$00,$01,$01,$00,$01,$01,$00,$00
    .byte $00,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01
    .byte $01,$00,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01
    .byte $01,$00,$01,$01,$01,$01,$01,$00,$01,$00,$01,$00,$00,$01,$01,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01
    .byte $01,$00,$01,$00,$01,$01,$01,$00,$01,$00,$01,$01,$00,$01,$01,$01
    .byte $00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$01,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$01
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00,$01,$00,$00,$01,$01
    .byte $01,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$01
; data region $1FE879-$1FE8E6 (unused): bank 0FF: library routines $E879, $E89D, $E8B4 and $E8CB that decode cleanly to RTS (object screen position from a table in bank ($01 >> 4) + $20 mapped with MapRom8000, read at ($00)); called only by each other; nothing else refers to $E879-$E8E6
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
    BEQ LE934                   ; E8F4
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
    AND #$90                    ; E91B
    BEQ LE8FE                   ; E91D
    LDA #$00                    ; E91F
    STA PauseState              ; E921
    LDA PadPressed              ; E923
    AND #$80                    ; E925
    BEQ LE934                   ; E927
    JSR EnterScoreInRecordTable ; E929
    JSR ResetGameState          ; E92C
    LDA #$41                    ; E92F
    JSR SetStateMajor           ; E931
LE934:
    RTS                         ; E934
    LDA PPUCTRL_Shadow          ; E935
    AND #$7F                    ; E937
    STA PPUCTRL                 ; E939
    JSR ClearPaletteBuffer      ; E93C
    JSR WaitVBlankStart         ; E93F
    JSR UploadPalette           ; E942
    JSR WaitVBlankEnd           ; E945
    LDA PPUCTRL_Shadow          ; E948
    STA PPUCTRL                 ; E94A
    RTS                         ; E94D
LE94E:
    RTS                         ; E94E
EVTCVTFun:
    LDA EVTConvert,X            ; E94F
    AND #$80                    ; E952
    BEQ LE94E                   ; E954
    LDA EVTType,X               ; E956
    ASL A                       ; E959
    TAY                         ; E95A
    LDA B0FC_A001,Y             ; E95B
    STA $02                     ; E95E
    LDA B0FC_A001+1,Y           ; E960
    STA $03                     ; E963
    BCC LE971                   ; E965
    LDA B0FC_A101,Y             ; E967
    STA $02                     ; E96A
    LDA B0FC_A102,Y             ; E96C
    STA $03                     ; E96F
LE971:
    LDA ObjAnimSet,X            ; E971
    AND #$F0                    ; E974
    LSR A                       ; E976
    LSR A                       ; E977
    LSR A                       ; E978
    CLC                         ; E979
    ADC $02                     ; E97A
    STA $02                     ; E97C
    LDA $03                     ; E97E
    ADC #$00                    ; E980
    STA $03                     ; E982
    LDY #$00                    ; E984
    LDA ($02),Y                 ; E986
    STA $04                     ; E988
    INY                         ; E98A
    LDA ($02),Y                 ; E98B
    STA $05                     ; E98D
    LDA ObjAnimSet,X            ; E98F
    AND #$0F                    ; E992
    ASL A                       ; E994
    TAY                         ; E995
    LDA ($04),Y                 ; E996
    STA $02                     ; E998
    INY                         ; E99A
    LDA ($04),Y                 ; E99B
    STA $03                     ; E99D
    LDA EVTAction,X             ; E99F
    ASL A                       ; E9A2
    TAY                         ; E9A3
    BCC LE9AD                   ; E9A4
    LDA $03                     ; E9A6
    CLC                         ; E9A8
    ADC #$01                    ; E9A9
    STA $03                     ; E9AB
LE9AD:
    LDA ($02),Y                 ; E9AD
    STA $04                     ; E9AF
    INY                         ; E9B1
    LDA ($02),Y                 ; E9B2
    STA $05                     ; E9B4
    LDY #$00                    ; E9B6
    LDA ($04),Y                 ; E9B8
    STA ObjHandlerLo,X          ; E9BA
    INY                         ; E9BD
    LDA ($04),Y                 ; E9BE
    STA ObjHandlerHi,X          ; E9C0
    INY                         ; E9C3
    LDA ($04),Y                 ; E9C4
    STA ObjAnimTicks,X          ; E9C6
    INY                         ; E9C9
    LDA ($04),Y                 ; E9CA
    STA ObjAnimFrames,X         ; E9CC
    INY                         ; E9CF
    LDA EVTConvert,X            ; E9D0
    AND #$20                    ; E9D3
    BNE LE9EE                   ; E9D5
    LDA #$00                    ; E9D7
    STA ObjAccelYFrac,X         ; E9D9
    STA ObjAccelYLo,X           ; E9DC
    STA ObjAccelYHi,X           ; E9DF
    STA ObjAccelXFrac,X         ; E9E2
    STA ObjAccelXLo,X           ; E9E5
    STA ObjAccelXHi,X           ; E9E8
    JSR SetObjectSpeed          ; E9EB
LE9EE:
    LDA EVTConvert,X            ; E9EE
    AND #$10                    ; E9F1
    BNE LE9FF                   ; E9F3
    LDA #$00                    ; E9F5
    STA ObjAnimTick,X           ; E9F7
    LDA #$00                    ; E9FA
    STA ObjAnimFrame,X          ; E9FC
LE9FF:
    LDA $04                     ; E9FF
    CLC                         ; EA01
    ADC #$08                    ; EA02
    STA ObjAnimListLo,X         ; EA04
    LDA $05                     ; EA07
    ADC #$00                    ; EA09
    STA ObjAnimListHi,X         ; EA0B
    LDA #$40                    ; EA0E
    STA EVTConvert,X            ; EA10
    LDA #$FF                    ; EA13
    STA ObjFrame,X              ; EA15
    RTS                         ; EA18
EVTRunFun:
    LDA ObjHandlerLo,X          ; EA19
    STA $04                     ; EA1C
    LDA ObjHandlerHi,X          ; EA1E
    STA $05                     ; EA21
    JMP ($0004)                 ; EA23
; data region $1FEA26-$1FEA26 (unused): bank 0FF: a lone RTS after the JMP ($0004) that ends EVTRunFun; no branch or call reaches it
    .byte $60
ClearObject:
    LDA #$FF                    ; EA27
    STA EVTType,X               ; EA29
    LDA #$FF                    ; EA2C
    STA ObjClearMark,X          ; EA2E
    LDA #$FF                    ; EA31
    STA ObjFrame,X              ; EA33
    LDA #$00                    ; EA36
    STA ObjHitClass,X           ; EA38
    LDA #$00                    ; EA3B
    STA ObjHitBy,X              ; EA3D
    LDA #$00                    ; EA40
    STA EVTSpeed,X              ; EA42
    LDA #$00                    ; EA45
    STA ObjAnimSet,X            ; EA47
    LDA #$00                    ; EA4A
    STA ObjHitTop,X             ; EA4C
    LDA #$00                    ; EA4F
    STA ObjHitLeft,X            ; EA51
    LDA #$00                    ; EA54
    STA ObjHitBottom,X          ; EA56
    LDA #$00                    ; EA59
    STA ObjHitRight,X           ; EA5B
    LDA #$00                    ; EA5E
    STA EVTConvert,X            ; EA60
    RTS                         ; EA63
EVTActFun:
    LDA ObjAnimListLo,X         ; EA64
    STA $04                     ; EA67
    LDA ObjAnimListHi,X         ; EA69
    STA $05                     ; EA6C
    LDA ObjAnimFrame,X          ; EA6E
    TAY                         ; EA71
    LDA ($04),Y                 ; EA72
    CMP ObjFrame,X              ; EA74
    BEQ LEAA0                   ; EA77
    LDA ObjSpriteAttr,X         ; EA79
    AND #$08                    ; EA7C
    BEQ LEA87                   ; EA7E
    LDA ObjFrame,X              ; EA80
    CMP #$FF                    ; EA83
    BNE LEA9B                   ; EA85
LEA87:
    LDA NMIFlag                 ; EA87
    AND #$08                    ; EA89
    BNE LEAA0                   ; EA8B
    LDA NMIFlag                 ; EA8D
    ORA #$08                    ; EA8F
    STA NMIFlag                 ; EA91
    LDA ObjHitClass,X           ; EA93
    ORA #$80                    ; EA96
    STA ObjHitClass,X           ; EA98
LEA9B:
    LDA ($04),Y                 ; EA9B
    STA ObjFrame,X              ; EA9D
LEAA0:
    LDA EVTConvert,X            ; EAA0
    AND #$10                    ; EAA3
    BNE LEAC7                   ; EAA5
    LDA ObjAnimTick,X           ; EAA7
    CLC                         ; EAAA
    ADC #$01                    ; EAAB
    CMP ObjAnimTicks,X          ; EAAD
    BCC LEAC4                   ; EAB0
    LDA ObjAnimFrame,X          ; EAB2
    CLC                         ; EAB5
    ADC #$01                    ; EAB6
    CMP ObjAnimFrames,X         ; EAB8
    BCC LEABF                   ; EABB
    LDA #$00                    ; EABD
LEABF:
    STA ObjAnimFrame,X          ; EABF
    LDA #$00                    ; EAC2
LEAC4:
    STA ObjAnimTick,X           ; EAC4
LEAC7:
    RTS                         ; EAC7
EVTPosiFun:
    LDA EVTConvert,X            ; EAC8
    AND #$20                    ; EACB
    BNE LEADE                   ; EACD
    LDA EVTSpeed,X              ; EACF
    AND #$7F                    ; EAD2
    AND FrameCounter            ; EAD4
    BNE LEADE                   ; EAD6
    JSR MoveObjectY             ; EAD8
    JSR MoveObjectX             ; EADB
LEADE:
    RTS                         ; EADE
MoveObjectY:
    LDA ObjFlags,X              ; EADF
    AND #$10                    ; EAE2
    BNE LEB4C                   ; EAE4
    LDA ObjAccelYFrac,X         ; EAE6
    CLC                         ; EAE9
    ADC ObjSpeedYFrac,X         ; EAEA
    STA ObjSpeedYFrac,X         ; EAED
    LDA ObjSpeedYLo,X           ; EAF0
    ADC ObjAccelYLo,X           ; EAF3
    STA ObjSpeedYLo,X           ; EAF6
    LDA ObjSpeedYHi,X           ; EAF9
    ADC ObjAccelYHi,X           ; EAFC
    STA ObjSpeedYHi,X           ; EAFF
    LDA ObjYFrac,X              ; EB02
    CLC                         ; EB05
    ADC ObjSpeedYFrac,X         ; EB06
    STA ObjYFrac,X              ; EB09
    LDA ObjSpeedYLo,X           ; EB0C
    ADC #$00                    ; EB0F
    STA ObjStepYLo,X            ; EB11
    LDA ObjSpeedYHi,X           ; EB14
    ADC #$00                    ; EB17
    STA ObjStepYHi,X            ; EB19
    LDA ObjFlags,X              ; EB1C
    AND #$04                    ; EB1F
    BEQ LEB38                   ; EB21
    LDA ObjStepYLo,X            ; EB23
    EOR #$FF                    ; EB26
    CLC                         ; EB28
    ADC #$01                    ; EB29
    STA ObjStepYLo,X            ; EB2B
    LDA ObjStepYHi,X            ; EB2E
    EOR #$FF                    ; EB31
    ADC #$00                    ; EB33
    STA ObjStepYHi,X            ; EB35
LEB38:
    LDA EVTYPosiL,X             ; EB38
    CLC                         ; EB3B
    ADC ObjStepYLo,X            ; EB3C
    STA EVTYPosiL,X             ; EB3F
    LDA ObjYHi,X                ; EB42
    ADC ObjStepYHi,X            ; EB45
    STA ObjYHi,X                ; EB48
    RTS                         ; EB4B
LEB4C:
    LDA ObjYFrac,X              ; EB4C
    CLC                         ; EB4F
    ADC ObjSpeedYFrac,X         ; EB50
    STA ObjYFrac,X              ; EB53
    LDA ObjSpeedYLo,X           ; EB56
    ADC #$00                    ; EB59
    STA ObjStepYLo,X            ; EB5B
    STA ObjSpeedYLo,X           ; EB5E
    LDA ObjSpeedYHi,X           ; EB61
    ADC #$00                    ; EB64
    STA ObjStepYHi,X            ; EB66
    STA ObjSpeedYHi,X           ; EB69
    LDA ObjFlags,X              ; EB6C
    AND #$04                    ; EB6F
    BEQ LEB88                   ; EB71
    LDA ObjStepYLo,X            ; EB73
    EOR #$FF                    ; EB76
    CLC                         ; EB78
    ADC #$01                    ; EB79
    STA ObjStepYLo,X            ; EB7B
    LDA ObjStepYHi,X            ; EB7E
    EOR #$FF                    ; EB81
    ADC #$00                    ; EB83
    STA ObjStepYHi,X            ; EB85
LEB88:
    LDA EVTYPosiL,X             ; EB88
    CLC                         ; EB8B
    ADC ObjStepYLo,X            ; EB8C
    STA EVTYPosiL,X             ; EB8F
    LDA ObjYHi,X                ; EB92
    ADC ObjStepYHi,X            ; EB95
    STA ObjYHi,X                ; EB98
    RTS                         ; EB9B
MoveObjectX:
    LDA ObjFlags,X              ; EB9C
    AND #$08                    ; EB9F
    BNE LEC09                   ; EBA1
    LDA ObjAccelXFrac,X         ; EBA3
    CLC                         ; EBA6
    ADC ObjSpeedXFrac,X         ; EBA7
    STA ObjSpeedXFrac,X         ; EBAA
    LDA ObjSpeedXLo,X           ; EBAD
    ADC ObjAccelXLo,X           ; EBB0
    STA ObjSpeedXLo,X           ; EBB3
    LDA ObjSpeedXHi,X           ; EBB6
    ADC ObjAccelXHi,X           ; EBB9
    STA ObjSpeedXHi,X           ; EBBC
    LDA ObjXFrac,X              ; EBBF
    CLC                         ; EBC2
    ADC ObjSpeedXFrac,X         ; EBC3
    STA ObjXFrac,X              ; EBC6
    LDA ObjSpeedXLo,X           ; EBC9
    ADC #$00                    ; EBCC
    STA ObjStepXLo,X            ; EBCE
    LDA ObjSpeedXHi,X           ; EBD1
    ADC #$00                    ; EBD4
    STA ObjStepXHi,X            ; EBD6
    LDA ObjFlags,X              ; EBD9
    AND #$02                    ; EBDC
    BEQ LEBF5                   ; EBDE
    LDA ObjStepXLo,X            ; EBE0
    EOR #$FF                    ; EBE3
    CLC                         ; EBE5
    ADC #$01                    ; EBE6
    STA ObjStepXLo,X            ; EBE8
    LDA ObjStepXHi,X            ; EBEB
    EOR #$FF                    ; EBEE
    ADC #$00                    ; EBF0
    STA ObjStepXHi,X            ; EBF2
LEBF5:
    LDA EVTXPosiL,X             ; EBF5
    CLC                         ; EBF8
    ADC ObjStepXLo,X            ; EBF9
    STA EVTXPosiL,X             ; EBFC
    LDA ObjXHi,X                ; EBFF
    ADC ObjStepXHi,X            ; EC02
    STA ObjXHi,X                ; EC05
    RTS                         ; EC08
LEC09:
    LDA ObjXFrac,X              ; EC09
    CLC                         ; EC0C
    ADC ObjSpeedXFrac,X         ; EC0D
    STA ObjXFrac,X              ; EC10
    LDA ObjSpeedXLo,X           ; EC13
    ADC #$00                    ; EC16
    STA ObjStepXLo,X            ; EC18
    STA ObjSpeedXLo,X           ; EC1B
    LDA ObjSpeedXHi,X           ; EC1E
    ADC #$00                    ; EC21
    STA ObjStepXHi,X            ; EC23
    STA ObjSpeedXHi,X           ; EC26
    LDA ObjFlags,X              ; EC29
    AND #$02                    ; EC2C
    BEQ LEC45                   ; EC2E
    LDA ObjStepXLo,X            ; EC30
    EOR #$FF                    ; EC33
    CLC                         ; EC35
    ADC #$01                    ; EC36
    STA ObjStepXLo,X            ; EC38
    LDA ObjStepXHi,X            ; EC3B
    EOR #$FF                    ; EC3E
    ADC #$00                    ; EC40
    STA ObjStepXHi,X            ; EC42
LEC45:
    LDA EVTXPosiL,X             ; EC45
    CLC                         ; EC48
    ADC ObjStepXLo,X            ; EC49
    STA EVTXPosiL,X             ; EC4C
    LDA ObjXHi,X                ; EC4F
    ADC ObjStepXHi,X            ; EC52
    STA ObjXHi,X                ; EC55
    RTS                         ; EC58
    LDA #$00                    ; EC59
    STA ObjAccelYFrac,X         ; EC5B
    STA ObjAccelYLo,X           ; EC5E
    STA ObjAccelYHi,X           ; EC61
    RTS                         ; EC64
    LDA #$00                    ; EC65
    STA ObjAccelXFrac,X         ; EC67
    STA ObjAccelXLo,X           ; EC6A
    STA ObjAccelXHi,X           ; EC6D
    RTS                         ; EC70
; data region $1FEC71-$1FEC77 (unused): bank 0FF: library routine $EC71 (JSR $EC59 / JSR $EC59 / RTS, clearing the Y acceleration twice); nothing calls it
    .byte $20,$59,$EC,$20,$59,$EC,$60
StopObjectY:
    LDA #$00                    ; EC78
    STA ObjSpeedYFrac,X         ; EC7A
    STA ObjSpeedYLo,X           ; EC7D
    STA ObjSpeedYHi,X           ; EC80
    RTS                         ; EC83
StopObjectX:
    LDA #$00                    ; EC84
    STA ObjSpeedXFrac,X         ; EC86
    STA ObjSpeedXLo,X           ; EC89
    STA ObjSpeedXHi,X           ; EC8C
    RTS                         ; EC8F
; data region $1FEC90-$1FEC90 (unused): bank 0FF $EC90: the opcode of JSR $EC78 that begins the library routine at $EC90 (JSR StopObjectY twice / RTS), which the next line identifies and which nothing calls. The bytes $90 $EC at $9005 in bank 0FB lie across two words of a pointer table ($90D0, $90EC), not a pointer to $EC90. Its only read flag is the dummy read after the RTS at $EC8F
    .byte $20
; data region $1FEC91-$1FECA1 (unused): bank 0FF: library routines $EC90 (JSR StopObjectY twice / RTS) and $EC97 (EVTYPosiL - $0AF0,X / RTS), decoding cleanly; nothing calls them
    .byte $78,$EC,$20,$78,$EC,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40,$08
    .byte $60
    LDA EVTXPosiL,X             ; ECA2
    SEC                         ; ECA5
    SBC ObjStepXLo,X            ; ECA6
    STA EVTXPosiL,X             ; ECA9
    RTS                         ; ECAC
; data region $1FECAD-$1FECB3 (unused): bank 0FF: library routine $ECAD (JSR $EC97 / JSR $ECA2 / RTS); nothing calls it
    .byte $20,$97,$EC,$20,$A2,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; ECB4
    STA ObjSpeedYHi,X           ; ECB6
    LDA ($04),Y                 ; ECB9
    STA ObjSpeedYFrac,X         ; ECBB
    INY                         ; ECBE
    LDA ($04),Y                 ; ECBF
    STA ObjSpeedYLo,X           ; ECC1
    BPL LECCB                   ; ECC4
    LDA #$FF                    ; ECC6
    STA ObjSpeedYHi,X           ; ECC8
LECCB:
    INY                         ; ECCB
    LDA #$00                    ; ECCC
    STA ObjSpeedXHi,X           ; ECCE
    LDA ($04),Y                 ; ECD1
    STA ObjSpeedXFrac,X         ; ECD3
    INY                         ; ECD6
    LDA ($04),Y                 ; ECD7
    STA ObjSpeedXLo,X           ; ECD9
    BPL LECE3                   ; ECDC
    LDA #$FF                    ; ECDE
    STA ObjSpeedXHi,X           ; ECE0
LECE3:
    INY                         ; ECE3
    RTS                         ; ECE4
ClearAllObjects:
    LDX #$00                    ; ECE5
LECE7:
    JSR ClearObject             ; ECE7
    INX                         ; ECEA
    CPX #$10                    ; ECEB
    BNE LECE7                   ; ECED
    JSR ClrACTFun               ; ECEF
    LDX #$00                    ; ECF2
LECF4:
    LDA #$FF                    ; ECF4
    STA OAMSprites+1,X          ; ECF6
    TXA                         ; ECF9
    CLC                         ; ECFA
    ADC #$04                    ; ECFB
    TAX                         ; ECFD
    BNE LECF4                   ; ECFE
    RTS                         ; ED00
; data region $1FED01-$1FED01 (unused): bank 0FF $ED01: the opcode of STA $04 that begins the library routine at $ED01 (A * 4 into $04/$05, SetObjectSpeed), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 0F0-0FF gives $ED01. Its only read flag is the dummy read after the RTS at $ED00
    .byte $85
; data region $1FED02-$1FED1D (unused): bank 0FF: library routine $ED01 (A * 4 into $04/$05, LDY #0, JSR SetObjectSpeed, RTS; its first byte is the line for $1FED01); nothing calls it
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$B4,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED1E
    STA $06                     ; ED20
    LDA #$01                    ; ED22
    STA $07                     ; ED24
    JSR SpawnObject             ; ED26
    RTS                         ; ED29
SpawnObjectSlots1to13:
    LDA #$01                    ; ED2A
    STA $06                     ; ED2C
    LDA #$0E                    ; ED2E
    STA $07                     ; ED30
    JSR SpawnObject             ; ED32
    RTS                         ; ED35
SpawnObjectSlot14:
    LDA #$0E                    ; ED36
    STA $06                     ; ED38
    LDA #$0F                    ; ED3A
    STA $07                     ; ED3C
    JSR SpawnObject             ; ED3E
    RTS                         ; ED41
; data region $1FED42-$1FED59 (unused): bank 0FF: two library routines $ED42 and $ED4E (slot range $06 = $07 = $0F, JSR $ED66 / RTS), like the SpawnObjectSlot routines after them; nothing calls them
    .byte $A9,$0F,$85,$06,$A9,$0F,$85,$07,$20,$66,$ED,$60,$A9,$0F,$85,$06
    .byte $A9,$0F,$85,$07,$20,$66,$ED,$60
SpawnObjectSlot15:
    LDA #$0F                    ; ED5A
    STA $06                     ; ED5C
    LDA #$10                    ; ED5E
    STA $07                     ; ED60
    JSR SpawnObject             ; ED62
    RTS                         ; ED65
SpawnObject:
    STX CurObjSlot              ; ED66
    LDX $06                     ; ED68
LED6A:
    LDA EVTType,X               ; ED6A
    CMP #$FF                    ; ED6D
    BNE LED78                   ; ED6F
    JSR InitObject              ; ED71
    LDX CurObjSlot              ; ED74
    SEC                         ; ED76
    RTS                         ; ED77
LED78:
    INX                         ; ED78
    CPX $07                     ; ED79
    BNE LED6A                   ; ED7B
    LDX CurObjSlot              ; ED7D
    CLC                         ; ED7F
    RTS                         ; ED80
InitObject:
    LDY #$00                    ; ED81
    LDA ($04),Y                 ; ED83
    STA EVTType,X               ; ED85
    INY                         ; ED88
    LDA ($04),Y                 ; ED89
    STA EVTAction,X             ; ED8B
    INY                         ; ED8E
    LDA ($04),Y                 ; ED8F
    STA ObjAnimSet,X            ; ED91
    INY                         ; ED94
    LDA ($04),Y                 ; ED95
    STA EVTAngle,X              ; ED97
    INY                         ; ED9A
    LDA ($04),Y                 ; ED9B
    STA EVTYPosiL,X             ; ED9D
    INY                         ; EDA0
    LDA ($04),Y                 ; EDA1
    STA ObjYHi,X                ; EDA3
    INY                         ; EDA6
    LDA ($04),Y                 ; EDA7
    STA EVTXPosiL,X             ; EDA9
    INY                         ; EDAC
    LDA ($04),Y                 ; EDAD
    STA ObjXHi,X                ; EDAF
    INY                         ; EDB2
    LDA ($04),Y                 ; EDB3
    STA ObjHitClass,X           ; EDB5
    INY                         ; EDB8
    LDA ($04),Y                 ; EDB9
    STA ObjFlags,X              ; EDBB
    INY                         ; EDBE
    LDA ($04),Y                 ; EDBF
    STA ObjHealth,X             ; EDC1
    INY                         ; EDC4
    LDA ($04),Y                 ; EDC5
    STA ObjDamage,X             ; EDC7
    INY                         ; EDCA
    LDA ($04),Y                 ; EDCB
    STA EVTPROBank,X            ; EDCD
    INY                         ; EDD0
    LDA ($04),Y                 ; EDD1
    STA ObjFrameBank,X          ; EDD3
    INY                         ; EDD6
    LDA ($04),Y                 ; EDD7
    AND #$F0                    ; EDD9
    ASL A                       ; EDDB
    STA ObjSpriteAttr,X         ; EDDC
    LDA ($04),Y                 ; EDDF
    AND #$08                    ; EDE1
    ORA ObjSpriteAttr,X         ; EDE3
    ORA #$01                    ; EDE6
    STA ObjSpriteAttr,X         ; EDE8
    INY                         ; EDEB
    LDA ($04),Y                 ; EDEC
    STA ObjInitByte15,X         ; EDEE
    LDA CurObjSlot              ; EDF1
    STA EVTParent,X             ; EDF3
    LDA #$80                    ; EDF6
    STA EVTConvert,X            ; EDF8
    RTS                         ; EDFB
    LDA ObjAnimFrame,X          ; EDFC
    CLC                         ; EDFF
    ADC #$01                    ; EE00
    CMP ObjAnimFrames,X         ; EE02
    BNE LEE10                   ; EE05
    LDA ObjAnimTick,X           ; EE07
    CLC                         ; EE0A
    ADC #$01                    ; EE0B
    CMP ObjAnimTicks,X          ; EE0D
LEE10:
    RTS                         ; EE10
; data region $1FEE11-$1FEE23 (unused): bank 0FF: library routine $EE11 (OR of $0910-$0960,X / RTS), the same bytes as decoded code in Leap, Free Throws, Egg Catcher and Bull's Eye; nothing in Fun Moves calls it
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
EmptyRoutine:
; a lone RTS, called by the SpawnMapObject* routines just before the SpawnObject* call
    RTS                         ; EE24
; data region $1FEE25-$1FEE39 (unused): bank 0FF $EE25-$EE39: a library routine that nothing calls: LDA $0840,X / STA $12 / LDA $0850,X / STA $13 / LDA $0870,X / STA $14 / LDA $0880,X / STA $15 / RTS (the position of object X to the probe point $12-$15); it decodes as code from the byte after the RTS at $EE24 to its own RTS at $EE39, the same routine as Egg Catcher's $EC29 and Sub Hunter's $EE11; no operand, word or immediate pair in banks 0F0-0FF gives $EE25
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD
    .byte $80,$08,$85,$15,$60
    STA $0F                     ; EE3A
    AND #$80                    ; EE3C
    BEQ LEE42                   ; EE3E
    LDA #$FF                    ; EE40
LEE42:
    STA $0E                     ; EE42
    LDA ObjFlags,X              ; EE44
    AND #$80                    ; EE47
    CMP #$80                    ; EE49
    LDA ObjHitBottom,X          ; EE4B
    BCC LEE53                   ; EE4E
    LDA ObjHitTop,X             ; EE50
LEE53:
    CLC                         ; EE53
    ADC EVTYPosiL,X             ; EE54
    STA HitCenterY              ; EE57
    LDA ObjYHi,X                ; EE59
    ADC #$00                    ; EE5C
    STA HitCenterY+1            ; EE5E
    LDA HitCenterY              ; EE60
    CLC                         ; EE62
    ADC $0F                     ; EE63
    STA HitCenterY              ; EE65
    LDA HitCenterY+1            ; EE67
    ADC $0E                     ; EE69
    STA HitCenterY+1            ; EE6B
    LDA EVTXPosiL,X             ; EE6D
    STA HitCenterX              ; EE70
    LDA ObjXHi,X                ; EE72
    STA HitCenterX+1            ; EE75
    RTS                         ; EE77
    LDA ObjFlags,X              ; EE78
    AND #$80                    ; EE7B
    CMP #$80                    ; EE7D
    LDA ObjHitTop,X             ; EE7F
    BCC LEE87                   ; EE82
    LDA ObjHitBottom,X          ; EE84
LEE87:
    STA $0F                     ; EE87
    LDA EVTYPosiL,X             ; EE89
    SEC                         ; EE8C
    SBC $0F                     ; EE8D
    STA HitCenterY              ; EE8F
    LDA ObjYHi,X                ; EE91
    SBC #$00                    ; EE94
    STA HitCenterY+1            ; EE96
    LDA EVTXPosiL,X             ; EE98
    STA HitCenterX              ; EE9B
    LDA ObjXHi,X                ; EE9D
    STA HitCenterX+1            ; EEA0
    RTS                         ; EEA2
; data region $1FEEA3-$1FEEAA (unused): bank 0FF: the start of library routine $EEA3 (hitbox centre of object X: $0840/$0850 into $12/$13, then X from $0A70/$0A90 by the facing bit), which falls into the decoded RTS at $EEC9; nothing calls $EEA3
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; EEC9
; data region $1FEECA-$1FEED1 (unused): bank 0FF: the start of library routine $EECA (the mirror of $EEA3, RTS at $EEF4); nothing calls $EECA
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA ObjFlags,X              ; EEF5
    AND #$80                    ; EEF8
    CMP #$80                    ; EEFA
    LDA ObjHitBottom,X          ; EEFC
    BCC LEF04                   ; EEFF
    LDA ObjHitTop,X             ; EF01
LEF04:
    CLC                         ; EF04
    ADC EVTYPosiL,X             ; EF05
    STA HitCenterY              ; EF08
    LDA ObjYHi,X                ; EF0A
    ADC #$00                    ; EF0D
    STA HitCenterY+1            ; EF0F
    LDA ObjFlags,X              ; EF11
    AND #$40                    ; EF14
    CMP #$40                    ; EF16
    LDA ObjHitRight,X           ; EF18
    BCC LEF20                   ; EF1B
    LDA ObjHitLeft,X            ; EF1D
LEF20:
    CLC                         ; EF20
    ADC EVTXPosiL,X             ; EF21
    STA HitCenterX              ; EF24
    LDA ObjXHi,X                ; EF26
    ADC #$00                    ; EF29
    STA HitCenterX+1            ; EF2B
    RTS                         ; EF2D
    LDA ObjFlags,X              ; EF2E
    AND #$80                    ; EF31
    CMP #$80                    ; EF33
    LDA ObjHitBottom,X          ; EF35
    BCC LEF3D                   ; EF38
    LDA ObjHitTop,X             ; EF3A
LEF3D:
    CLC                         ; EF3D
    ADC EVTYPosiL,X             ; EF3E
    STA HitCenterY              ; EF41
    LDA ObjYHi,X                ; EF43
    ADC #$00                    ; EF46
    STA HitCenterY+1            ; EF48
    LDA ObjFlags,X              ; EF4A
    AND #$40                    ; EF4D
    CMP #$40                    ; EF4F
    LDA ObjHitLeft,X            ; EF51
    BCC LEF59                   ; EF54
    LDA ObjHitRight,X           ; EF56
LEF59:
    STA $0F                     ; EF59
    LDA EVTXPosiL,X             ; EF5B
    SEC                         ; EF5E
    SBC $0F                     ; EF5F
    STA HitCenterX              ; EF61
    LDA ObjXHi,X                ; EF63
    SBC #$00                    ; EF66
    STA HitCenterX+1            ; EF68
    RTS                         ; EF6A
    LDA ObjFlags,X              ; EF6B
    AND #$80                    ; EF6E
    CMP #$80                    ; EF70
    LDA ObjHitTop,X             ; EF72
    BCC LEF7A                   ; EF75
    LDA ObjHitBottom,X          ; EF77
LEF7A:
    STA $0F                     ; EF7A
    LDA EVTYPosiL,X             ; EF7C
    SEC                         ; EF7F
    SBC $0F                     ; EF80
    STA HitCenterY              ; EF82
    LDA ObjYHi,X                ; EF84
    SBC #$00                    ; EF87
    STA HitCenterY+1            ; EF89
    LDA ObjFlags,X              ; EF8B
    AND #$40                    ; EF8E
    CMP #$40                    ; EF90
    LDA ObjHitRight,X           ; EF92
    BCC LEF9A                   ; EF95
    LDA ObjHitLeft,X            ; EF97
LEF9A:
    CLC                         ; EF9A
    ADC EVTXPosiL,X             ; EF9B
    STA HitCenterX              ; EF9E
    LDA ObjXHi,X                ; EFA0
    ADC #$00                    ; EFA3
    STA HitCenterX+1            ; EFA5
    RTS                         ; EFA7
    LDA ObjFlags,X              ; EFA8
    AND #$80                    ; EFAB
    CMP #$80                    ; EFAD
    LDA ObjHitTop,X             ; EFAF
    BCC LEFB7                   ; EFB2
    LDA ObjHitBottom,X          ; EFB4
LEFB7:
    STA $0F                     ; EFB7
    LDA EVTYPosiL,X             ; EFB9
    SEC                         ; EFBC
    SBC $0F                     ; EFBD
    STA HitCenterY              ; EFBF
    LDA ObjYHi,X                ; EFC1
    SBC #$00                    ; EFC4
    STA HitCenterY+1            ; EFC6
    LDA ObjFlags,X              ; EFC8
    AND #$40                    ; EFCB
    CMP #$40                    ; EFCD
    LDA ObjHitLeft,X            ; EFCF
    BCC LEFD7                   ; EFD2
    LDA ObjHitRight,X           ; EFD4
LEFD7:
    STA $0F                     ; EFD7
    LDA EVTXPosiL,X             ; EFD9
    SEC                         ; EFDC
    SBC $0F                     ; EFDD
    STA HitCenterX              ; EFDF
    LDA ObjXHi,X                ; EFE1
    SBC #$00                    ; EFE4
    STA HitCenterX+1            ; EFE6
    RTS                         ; EFE8
; data region $1FEFE9-$1FEFF3 (unused): bank 0FF: library routine $EFE9 (LDA #0 / STA $0E / JSR $EFF6 / BCS / JSR $F0F4 / RTS: the map tile class under an object), called only by the unused collision routines at $F15B-$F2C9
    .byte $A9,$00,$85,$0E,$20,$F6,$EF,$B0,$03,$20,$F4,$F0,$60
    LDA ObjClearMark,X          ; EFF6
    CMP #$FF                    ; EFF9
    BNE LEFFF                   ; EFFB
    CLC                         ; EFFD
    RTS                         ; EFFE
LEFFF:
    TAY                         ; EFFF
    LDA ObjHitClass,Y           ; F000
    AND #$30                    ; F003
    BNE LF009                   ; F005
    CLC                         ; F007
    RTS                         ; F008
LF009:
    LDA ObjFlags,Y              ; F009
    AND #$80                    ; F00C
    CMP #$80                    ; F00E
    LDA ObjHitBottom2,Y         ; F010
    BCC LF018                   ; F013
    LDA ObjHitTop2,Y            ; F015
LF018:
    CLC                         ; F018
    ADC EVTYPosiL,Y             ; F019
    CLC                         ; F01C
    SBC HitCenterY+1            ; F01D
    BCS LF023                   ; F01F
    CLC                         ; F021
    RTS                         ; F022
LF023:
    LDA ObjFlags,Y              ; F023
    AND #$80                    ; F026
    CMP #$80                    ; F028
    LDA ObjHitTop2,Y            ; F02A
    BCC LF032                   ; F02D
    LDA ObjHitBottom2,Y         ; F02F
LF032:
    EOR #$FF                    ; F032
    CLC                         ; F034
    ADC #$01                    ; F035
    CLC                         ; F037
    ADC EVTYPosiL,Y             ; F038
    SEC                         ; F03B
    SBC HitCenterY+1            ; F03C
    BCC LF042                   ; F03E
    CLC                         ; F040
    RTS                         ; F041
LF042:
    EOR #$FF                    ; F042
    CLC                         ; F044
    ADC #$01                    ; F045
    LSR A                       ; F047
    LSR A                       ; F048
    LSR A                       ; F049
    STA $07                     ; F04A
    LDA ObjFlags,Y              ; F04C
    AND #$40                    ; F04F
    CMP #$40                    ; F051
    LDA ObjHitRight2,Y          ; F053
    BCC LF05B                   ; F056
    LDA ObjHitLeft2,Y           ; F058
LF05B:
    CLC                         ; F05B
    ADC EVTXPosiL,Y             ; F05C
    CLC                         ; F05F
    SBC HitCenterY              ; F060
    BCS LF066                   ; F062
    CLC                         ; F064
    RTS                         ; F065
LF066:
    LDA ObjFlags,Y              ; F066
    AND #$40                    ; F069
    CMP #$40                    ; F06B
    LDA ObjHitLeft2,Y           ; F06D
    BCC LF075                   ; F070
    LDA ObjHitBottom2,Y         ; F072
LF075:
    EOR #$FF                    ; F075
    CLC                         ; F077
    ADC #$01                    ; F078
    CLC                         ; F07A
    ADC EVTXPosiL,Y             ; F07B
    SEC                         ; F07E
    SBC HitCenterY              ; F07F
    BCC LF085                   ; F081
    CLC                         ; F083
    RTS                         ; F084
LF085:
    EOR #$FF                    ; F085
    CLC                         ; F087
    ADC #$01                    ; F088
    LSR A                       ; F08A
    LSR A                       ; F08B
    LSR A                       ; F08C
    STA $06                     ; F08D
    LDA ObjHitTop2,Y            ; F08F
    CLC                         ; F092
    ADC ObjHitBottom2,Y         ; F093
    LSR A                       ; F096
    LSR A                       ; F097
    LSR A                       ; F098
    STA $0F                     ; F099
    LDA ObjFlags,Y              ; F09B
    AND #$80                    ; F09E
    BEQ LF0A9                   ; F0A0
    LDA $0F                     ; F0A2
    CLC                         ; F0A4
    SBC $07                     ; F0A5
    STA $07                     ; F0A7
LF0A9:
    LDA ObjHitLeft2,Y           ; F0A9
    CLC                         ; F0AC
    ADC ObjHitRight2,Y          ; F0AD
    LSR A                       ; F0B0
    LSR A                       ; F0B1
    LSR A                       ; F0B2
    STA $0E                     ; F0B3
    LDA ObjFlags,Y              ; F0B5
    AND #$40                    ; F0B8
    BEQ LF0C3                   ; F0BA
    LDA $0E                     ; F0BC
    CLC                         ; F0BE
    SBC $06                     ; F0BF
    STA $06                     ; F0C1
LF0C3:
    LDA $07                     ; F0C3
    BEQ LF0D2                   ; F0C5
    LDA $06                     ; F0C7
    CLC                         ; F0C9
    ADC $0E                     ; F0CA
    STA $06                     ; F0CC
    DEC $07                     ; F0CE
    BNE LF0C3                   ; F0D0
LF0D2:
    LDA EVTPROBank,Y            ; F0D2
    STA Addr8000Bank            ; F0D5
    JSR MapRom8000              ; F0D7
    LDA ObjDataPtrLo,Y          ; F0DA
    STA $04                     ; F0DD
    LDA ObjDataPtrHi,Y          ; F0DF
    STA $05                     ; F0E2
    LDY $06                     ; F0E4
    LDA ($04),Y                 ; F0E6
    STA $0E                     ; F0E8
    LDA EVTPROBank,X            ; F0EA
    STA Addr8000Bank            ; F0ED
    JSR MapRom8000              ; F0EF
    SEC                         ; F0F2
    RTS                         ; F0F3
    LDA MapBank                 ; F0F4
    STA Addr8000Bank            ; F0F6
    JSR MapRom8000              ; F0F8
    LDA HitCenterY+1            ; F0FB
    STA $00                     ; F0FD
    LDA MapWidth                ; F0FF
    STA $01                     ; F101
    JSR Multiply8x8             ; F103
    LDA $02                     ; F106
    CLC                         ; F108
    ADC HitCenterX+1            ; F109
    ASL A                       ; F10B
    TAY                         ; F10C
    LDA (MapHeaderWord78),Y     ; F10D
    STA $04                     ; F10F
    INY                         ; F111
    LDA (MapHeaderWord78),Y     ; F112
    STA $05                     ; F114
    LDA HitCenterY              ; F116
    AND #$F0                    ; F118
    STA $0F                     ; F11A
    LDA HitCenterX              ; F11C
    LSR A                       ; F11E
    LSR A                       ; F11F
    LSR A                       ; F120
    LSR A                       ; F121
    CLC                         ; F122
    ADC $0F                     ; F123
    TAY                         ; F125
    LDA ($04),Y                 ; F126
    STA $04                     ; F128
    LDA #$00                    ; F12A
    STA $05                     ; F12C
    ASL $04                     ; F12E
    ROL $05                     ; F130
    ASL $04                     ; F132
    ROL $05                     ; F134
    LDA $04                     ; F136
    CLC                         ; F138
    ADC MapHeaderWord7C         ; F139
    STA $04                     ; F13B
    LDA $05                     ; F13D
    ADC MapHeaderWord7C+1       ; F13F
    STA $05                     ; F141
    LDA HitCenterY              ; F143
    AND #$08                    ; F145
    LSR A                       ; F147
    LSR A                       ; F148
    STA $0F                     ; F149
    LDA HitCenterX              ; F14B
    AND #$08                    ; F14D
    LSR A                       ; F14F
    LSR A                       ; F150
    LSR A                       ; F151
    CLC                         ; F152
    ADC $0F                     ; F153
    TAY                         ; F155
    LDA ($04),Y                 ; F156
    STA $0E                     ; F158
    RTS                         ; F15A
; data region $1FF15B-$1FF17A (unused): bank 0FF: library routine $F15B (map tile class under the object by $EE3A/$EFE9, then JumpTableA on it with its table at $F16A: $F174, $F253, $F25D, $F25F, $F27A) and the start of $F174; nothing calls $F15B
    .byte $A9,$00,$20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$74
    .byte $F1,$53,$F2,$5D,$F2,$5F,$F2,$7A,$F2,$A9,$F8,$20,$3A,$EE,$20,$E9
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D
    .byte $40,$08,$BD,$50,$08,$69,$FF,$9D,$50,$08,$20
; data region $1FF196-$1FF19F (unused): bank 0FF: part of the unused map collision routines $F174-$F252 (snap the object 8 pixels up/down and JSR $F25F/$F27A/$F253 by the tile class); the other bytes of them are identified as copies
    .byte $5F,$F2,$60,$A9,$F8,$20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69
    .byte $FF,$9D,$50,$08,$20
; data region $1FF1BB-$1FF1C4 (unused): bank 0FF: part of the unused map collision routines $F174-$F252 (see $F196)
    .byte $7A,$F2,$60,$A9,$08,$20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $1FF1E0-$1FF1E9 (unused): bank 0FF: part of the unused map collision routines $F174-$F252 (see $F196)
    .byte $53,$F2,$60,$A9,$08,$20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $1FF205-$1FF20E (unused): bank 0FF: part of the unused map collision routines $F174-$F252 (see $F196)
    .byte $5F,$F2,$60,$A9,$08,$20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $1FF22A-$1FF24E (unused): bank 0FF: part of the unused map collision routines: $F208 (tile class 4 below) and $F22D (class 1 left or right by $EEF5/$EF2E, CLC/RTS at $F251); nothing calls them
    .byte $7A,$F2,$60,$20,$F5,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$53,$F2,$60,$20,$2E,$EF,$20,$E9,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$53,$F2,$60,$18,$60
    LDA EVTYPosiL,X             ; F253
    AND #$F8                    ; F256
    STA EVTYPosiL,X             ; F258
    SEC                         ; F25B
    RTS                         ; F25C
    .byte $18,$60
    LDA EVTXPosiL,X             ; F25F
    AND #$07                    ; F262
    STA HitHalfWidth            ; F264
    LDA EVTYPosiL,X             ; F266
    AND #$F8                    ; F269
    STA SnapScratch             ; F26B
    LDA SnapScratch             ; F26D
    CLC                         ; F26F
    ADC #$07                    ; F270
    SEC                         ; F272
    SBC HitHalfWidth            ; F273
    STA EVTYPosiL,X             ; F275
    SEC                         ; F278
    RTS                         ; F279
    LDA EVTXPosiL,X             ; F27A
    AND #$07                    ; F27D
    STA HitHalfWidth            ; F27F
    LDA EVTYPosiL,X             ; F281
    AND #$F8                    ; F284
    STA SnapScratch             ; F286
    LDA SnapScratch             ; F288
    CLC                         ; F28A
    ADC #$00                    ; F28B
    CLC                         ; F28D
    ADC HitHalfWidth            ; F28E
    STA EVTYPosiL,X             ; F290
    SEC                         ; F293
    RTS                         ; F294
; data region $1FF295-$1FF2C9 (unused): bank 0FF: library routine $F295 (by the sign of $0B20,X test the tile class 2 on the left or right, JSR $ECA2/$EC84, SEC or CLC / RTS); nothing calls it
    .byte $BD,$20,$0B,$C9,$80,$B0,$16,$20,$F5,$EE,$20,$E9,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$A2,$EC,$20,$84,$EC,$38,$60,$20,$2E,$EF
    .byte $20,$E9,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$A2,$EC,$20,$84
    .byte $EC,$38,$60,$18,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F2CA
    AND #$01                    ; F2CC
    BEQ LF2E3                   ; F2CE
    LDA PadHeld                 ; F2D0
    AND #$FD                    ; F2D2
    ORA #$01                    ; F2D4
    STA PadHeld                 ; F2D6
    LDA EVTConvert,X            ; F2D8
    AND #$FD                    ; F2DB
    ORA #$01                    ; F2DD
    STA EVTConvert,X            ; F2DF
    RTS                         ; F2E2
LF2E3:
    LDA PadHeld                 ; F2E3
    AND #$02                    ; F2E5
    BEQ LF2FB                   ; F2E7
    LDA PadHeld                 ; F2E9
    AND #$FD                    ; F2EB
    ORA #$01                    ; F2ED
    STA PadHeld                 ; F2EF
    LDA EVTConvert,X            ; F2F1
    AND #$FE                    ; F2F4
    ORA #$02                    ; F2F6
    STA EVTConvert,X            ; F2F8
LF2FB:
    RTS                         ; F2FB
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F2FC
    AND #$01                    ; F2FF
    BEQ LF316                   ; F301
    LDA EVTConvert,X            ; F303
    AND #$FE                    ; F306
    STA EVTConvert,X            ; F308
    LDA ObjFlags,X              ; F30B
    AND #$BF                    ; F30E
    AND #$FD                    ; F310
    STA ObjFlags,X              ; F312
    RTS                         ; F315
LF316:
    LDA EVTConvert,X            ; F316
    AND #$02                    ; F319
    BEQ LF32F                   ; F31B
    LDA EVTConvert,X            ; F31D
    AND #$FD                    ; F320
    STA EVTConvert,X            ; F322
    LDA ObjFlags,X              ; F325
    ORA #$40                    ; F328
    ORA #$02                    ; F32A
    STA ObjFlags,X              ; F32C
LF32F:
    RTS                         ; F32F
; data region $1FF330-$1FF381 (unused): bank 0FF: library routines $F330 (camera follow: only while $87 = $80, JSR $F354/$F382/$F3B8/$F3EE) and $F354 (stop at the map's side edge); decode cleanly to RTS; nothing calls $F330 (the JSRs to $F354 come from it)
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$54,$F3,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$82,$F3,$20,$B8,$F3,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$EE,$F3,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$F5,$EE,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$A2,$EC,$20,$84,$EC,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$2E,$EF,$A5,$12,$C9,$08,$B0,$06,$20,$A2,$EC,$20,$84
    .byte $EC,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepYLo,X            ; F382
    CMP #$80                    ; F385
    BCS LF39C                   ; F387
    LDA MapScrollFlags          ; F389
    AND #$04                    ; F38B
    BEQ LF396                   ; F38D
    LDA EVTYPosiL,X             ; F38F
    CMP #$78                    ; F392
    BCS LF39C                   ; F394
LF396:
    LDA #$00                    ; F396
    STA ObjStepYLo,X            ; F398
    RTS                         ; F39B
LF39C:
    LDA ObjStepYLo,X            ; F39C
    CMP #$80                    ; F39F
    BCC LF3B7                   ; F3A1
    LDA MapScrollFlags          ; F3A3
    AND #$08                    ; F3A5
    BEQ LF3B2                   ; F3A7
    LDA EVTYPosiL,X             ; F3A9
    CMP #$78                    ; F3AC
    BEQ LF3B7                   ; F3AE
    BCC LF3B7                   ; F3B0
LF3B2:
    LDA #$00                    ; F3B2
    STA ObjStepYLo,X            ; F3B4
LF3B7:
    RTS                         ; F3B7
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F3B8
    CMP #$80                    ; F3BB
    BCS LF3D2                   ; F3BD
    LDA MapScrollFlags          ; F3BF
    AND #$01                    ; F3C1
    BEQ LF3CC                   ; F3C3
    LDA EVTXPosiL,X             ; F3C5
    CMP #$80                    ; F3C8
    BCS LF3D2                   ; F3CA
LF3CC:
    LDA #$00                    ; F3CC
    STA ObjStepXLo,X            ; F3CE
    RTS                         ; F3D1
LF3D2:
    LDA ObjStepXLo,X            ; F3D2
    CMP #$80                    ; F3D5
    BCC LF3ED                   ; F3D7
    LDA MapScrollFlags          ; F3D9
    AND #$02                    ; F3DB
    BEQ LF3E8                   ; F3DD
    LDA EVTXPosiL,X             ; F3DF
    CMP #$80                    ; F3E2
    BEQ LF3ED                   ; F3E4
    BCC LF3ED                   ; F3E6
LF3E8:
    LDA #$00                    ; F3E8
    STA ObjStepXLo,X            ; F3EA
LF3ED:
    RTS                         ; F3ED
; data region $1FF3EE-$1FF40B (unused): bank 0FF: library routine $F3EE (move the camera speed $7E/$7F toward the object by scroll request bits $80), decoding cleanly to RTS at $F44E; called only by the unused $F330
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F3EE
    AND #$04                    ; F3F0
    BEQ LF407                   ; F3F2
    LDA EVTYPosiL,X             ; F3F4
    SEC                         ; F3F7
    SBC MapSpeedY               ; F3F8
    CMP #$78                    ; F3FA
    BEQ LF407                   ; F3FC
    BCC LF407                   ; F3FE
    LDA MapSpeedY               ; F400
    CLC                         ; F402
    ADC #$01                    ; F403
    STA MapSpeedY               ; F405
LF407:
    LDA MapScrollFlags          ; F407
    AND #$08                    ; F409
    BEQ LF41E                   ; F40B
; data region $1FF40D-$1FF46A (unused): bank 0FF: the rest of $F3EE and library routine $F44F (StopObjectX, then with pad bit 0 held: $0940/$0950/$0960 = 0/1/0 and JSR $F2FC; RTS at $F46A); nothing calls $F44F
    LDA EVTYPosiL,X             ; F40D
    SEC                         ; F410
    SBC MapSpeedY               ; F411
    CMP #$78                    ; F413
    BCS LF41E                   ; F415
    LDA MapSpeedY               ; F417
    SEC                         ; F419
    SBC #$01                    ; F41A
    STA MapSpeedY               ; F41C
LF41E:
    LDA MapScrollFlags          ; F41E
    AND #$04                    ; F420
    BEQ LF437                   ; F422
    LDA EVTXPosiL,X             ; F424
    SEC                         ; F427
    SBC MapSpeedX               ; F428
    CMP #$80                    ; F42A
    BEQ LF437                   ; F42C
    BCC LF437                   ; F42E
    LDA MapSpeedX               ; F430
    CLC                         ; F432
    ADC #$01                    ; F433
    STA MapSpeedX               ; F435
LF437:
    LDA MapScrollFlags          ; F437
    AND #$02                    ; F439
    BEQ LF44E                   ; F43B
    LDA EVTXPosiL,X             ; F43D
    SEC                         ; F440
    SBC MapSpeedX               ; F441
    CMP #$80                    ; F443
    BCS LF44E                   ; F445
    LDA MapSpeedX               ; F447
    SEC                         ; F449
    SBC #$01                    ; F44A
    STA MapSpeedX               ; F44C
LF44E:
    RTS                         ; F44E
    .byte $20,$84,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9,$01
    .byte $9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$FC,$F2,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjSpeedYLo,X           ; F46B
    AND #$80                    ; F46E
    BEQ LF49B                   ; F470
    LDA EVTYPosiL,X             ; F472
    SEC                         ; F475
    SBC #$18                    ; F476
    CMP #$08                    ; F478
    BCS LF485                   ; F47A
    LDA #$00                    ; F47C
    STA ObjSpeedYLo,X           ; F47E
    STA ObjSpeedYHi,X           ; F481
    RTS                         ; F484
LF485:
    LDA PadHeld                 ; F485
    AND #$80                    ; F487
    BNE LF493                   ; F489
    LDA #$00                    ; F48B
    STA ObjSpeedYLo,X           ; F48D
    STA ObjSpeedYHi,X           ; F490
LF493:
    RTS                         ; F493
; data region $1FF494-$1FF49A (unused): bank 0FF: the entry of a library routine at $F494 (LDA $0920,X / AND #$80 / BNE $F4A7) that falls into the decoded code at $F49B; nothing calls $F494
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF49B:
    LDA ObjSpeedYLo,X           ; F49B
    CMP #$07                    ; F49E
    BCC LF4A7                   ; F4A0
    LDA #$00                    ; F4A2
    STA ObjSpeedYFrac,X         ; F4A4
LF4A7:
    RTS                         ; F4A7
DrawObjects:
    LDA NMIFlag                 ; F4A8
    ORA #$20                    ; F4AA
    STA NMIFlag                 ; F4AC
    LDX #$00                    ; F4AE
    STX CurObjSlot              ; F4B0
LF4B2:
    LDX CurObjSlot              ; F4B2
    LDA EVTConvert,X            ; F4B4
    AND #$C0                    ; F4B7
    BEQ LF50C                   ; F4B9
    LDA ObjFrame,X              ; F4BB
    CMP #$FF                    ; F4BE
    BEQ LF50C                   ; F4C0
    LDA EVTSpeed,X              ; F4C2
    AND #$80                    ; F4C5
    BNE LF4E9                   ; F4C7
    LDA EVTYPosiL,X             ; F4C9
    SEC                         ; F4CC
    SBC CameraY                 ; F4CD
    STA EVTDispY,X              ; F4CF
    LDA ObjYHi,X                ; F4D2
    SBC CameraY+1               ; F4D5
    BNE LF50C                   ; F4D7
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
    BNE LF4B2                   ; F513
    LDA NMIFlag                 ; F515
    AND #$DF                    ; F517
    STA NMIFlag                 ; F519
    RTS                         ; F51B
DrawObject:
    LDA ObjFrame,X              ; F51C
    ASL A                       ; F51F
    TAY                         ; F520
    LDA B0FB_9000,Y             ; F521
    STA $04                     ; F524
    LDA B0FB_9000+1,Y           ; F526
    STA $05                     ; F529
    BCC LF537                   ; F52B
    LDA B0FB_9100,Y             ; F52D
    STA $04                     ; F530
    LDA B0FB_9101,Y             ; F532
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
    ADC #$04                    ; F5B2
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
    ADC #$04                    ; F5C3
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
    JMP LF69D                   ; F60B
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
LF69D:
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
    LDA $9000,Y                 ; F7C9
    STA $04                     ; F7CC
    LDA $9001,Y                 ; F7CE
    STA $05                     ; F7D1
    BCC LF7DF                   ; F7D3
    LDA $9100,Y                 ; F7D5
    STA $04                     ; F7D8
    LDA $9101,Y                 ; F7DA
    STA $05                     ; F7DD
LF7DF:
    JSR DrawObjectSprites       ; F7DF
    RTS                         ; F7E2
; data region $1FF7E3-$1FF80F (unused): bank 0FF: library routines $F7E3 (JSR $F7F0/$F7F8/$F800/$F808) and those four (Y = $00/$10/$20/$30, X = 0/4/8/12, JSR CopyPaletteBlock), all RTS; no JSR/JMP or pointer to $F7E3-$F80F in the module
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
    STA RowAboveCells+16,X      ; F8E1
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
    LDA #<LFAB6                 ; F906
    STA IRQFunPtr               ; F908
    LDA #>LFAB6                 ; F90A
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
    JSR SpawnMapObjects         ; F933
    JSR RunStateMachine         ; F936
    JSR CheckPlayerHitsSlots1to13; F939
    JSR PlayerRunFun            ; F93C
    JSR UpdateMapScroll         ; F93F
    LDA $9000                   ; F942
    JSR AllEVTRunFunFrom1       ; F945
    JSR AllEVTActFunBanked      ; F948
    JSR ClearHitFlags           ; F94B
    LDA B0FC_A000               ; F94E
    JSR DrawObjects             ; F951
    LDA NMIFlag                 ; F954
    AND #$7F                    ; F956
    STA NMIFlag                 ; F958
    JSR WaitNMI                 ; F95A
    JMP PM_L0                   ; F95D
AllEVTCVTFun:
    LDX #$00                    ; F960
LF962:
    LDA EVTConvert,X            ; F962
    AND #$80                    ; F965
    BEQ LF974                   ; F967
    LDA EVTPROBank,X            ; F969
    STA AddrA000Bank            ; F96C
    JSR MapRomA000              ; F96E
    JSR EVTCVTFun               ; F971
LF974:
    INX                         ; F974
    CPX #$10                    ; F975
    BNE LF962                   ; F977
    RTS                         ; F979
AllEVTPosiFun:
    LDX #$00                    ; F97A
LF97C:
    LDA EVTConvert,X            ; F97C
    AND #$40                    ; F97F
    BEQ LF986                   ; F981
    JSR EVTPosiFun              ; F983
LF986:
    INX                         ; F986
    CPX #$10                    ; F987
    BNE LF97C                   ; F989
    RTS                         ; F98B
PlayerRunFun:
    LDX #$00                    ; F98C
LF98E:
    LDA EVTConvert,X            ; F98E
    AND #$40                    ; F991
    BEQ LF9A0                   ; F993
    LDA EVTPROBank,X            ; F995
    STA AddrA000Bank            ; F998
    JSR MapRomA000              ; F99A
    JSR EVTRunFun               ; F99D
LF9A0:
    INX                         ; F9A0
    CPX #$01                    ; F9A1
    BNE LF98E                   ; F9A3
    RTS                         ; F9A5
AllEVTRunFunFrom1:
    LDX #$01                    ; F9A6
LF9A8:
    LDA EVTConvert,X            ; F9A8
    AND #$40                    ; F9AB
    BEQ LF9BA                   ; F9AD
    LDA EVTPROBank,X            ; F9AF
    STA AddrA000Bank            ; F9B2
    JSR MapRomA000              ; F9B4
    JSR EVTRunFun               ; F9B7
LF9BA:
    INX                         ; F9BA
    CPX #$10                    ; F9BB
    BNE LF9A8                   ; F9BD
    RTS                         ; F9BF
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9C0
    AND #$F7                    ; F9C2
    STA NMIFlag                 ; F9C4
    LDX #$00                    ; F9C6
LF9C8:
    LDA EVTConvert,X            ; F9C8
    AND #$40                    ; F9CB
    BEQ LF9DA                   ; F9CD
    LDA EVTPROBank,X            ; F9CF
    STA AddrA000Bank            ; F9D2
    JSR MapRomA000              ; F9D4
    JSR EVTActFun               ; F9D7
LF9DA:
    INX                         ; F9DA
    CPX #$10                    ; F9DB
    BNE LF9C8                   ; F9DD
    RTS                         ; F9DF
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F9E0
LF9E2:
    LDA EVTConvert,X            ; F9E2
    AND #$40                    ; F9E5
    BEQ LF9FC                   ; F9E7
    LDA EVTSpeed,X              ; F9E9
    AND #$80                    ; F9EC
    BNE LF9FC                   ; F9EE
    LDA EVTYPosiL,X             ; F9F0
    STA EVTDispY,X              ; F9F3
    LDA EVTXPosiL,X             ; F9F6
    STA EVTDispX,X              ; F9F9
LF9FC:
    INX                         ; F9FC
    CPX #$10                    ; F9FD
    BNE LF9E2                   ; F9FF
    RTS                         ; FA01
NMI:
    PHP                         ; FA02
    PHA                         ; FA03
    TXA                         ; FA04
    PHA                         ; FA05
    TYA                         ; FA06
    PHA                         ; FA07
    JSR JmpNMIFunPtr            ; FA08
    LDA Addr8000Bank            ; FA0B
    PHA                         ; FA0D
    LDA #$1A                    ; FA0E
    STA Addr8000Bank            ; FA10
    JSR MapRom8000              ; FA12
    JSR RunSoundDriver          ; FA15
    PLA                         ; FA18
    STA Addr8000Bank            ; FA19
    JSR MapRom8000              ; FA1B
    PLA                         ; FA1E
    TAY                         ; FA1F
    PLA                         ; FA20
    TAX                         ; FA21
    PLA                         ; FA22
    PLP                         ; FA23
    RTI                         ; FA24
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA25
; data region $1FFA28-$1FFA28 (unused): bank 0FF: a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr); no branch or call reaches it
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA29
    LDA #$00                    ; FA2C
    STA NmiClearedBytes         ; FA2E
    STA NmiClearedBytes+1       ; FA30
    STA NmiClearedBytes+2       ; FA32
    JSR SetTimerIrq             ; FA34
    LDA PPUCTRL_Shadow          ; FA37
    AND #$7F                    ; FA39
    STA PPUCTRL                 ; FA3B
    LDA PPUMASK_Shadow          ; FA3E
    AND #$E7                    ; FA40
    STA PPUMASK                 ; FA42
    LDA NMIFlag                 ; FA45
    AND #$80                    ; FA47
    BNE LFA7C                   ; FA49
    LDA FrameCounter            ; FA4B
    CLC                         ; FA4D
    ADC #$01                    ; FA4E
    STA FrameCounter            ; FA50
    LDA FrameCounterMid         ; FA52
    ADC #$00                    ; FA54
    STA FrameCounterMid         ; FA56
    LDA FrameCounterHi          ; FA58
    ADC #$00                    ; FA5A
    STA FrameCounterHi          ; FA5C
    JSR WriteChrBanks           ; FA5E
    JSR NmiVramBurst            ; FA61
    JSR NmiVramColumnBurst      ; FA64
    JSR FlushVramQueue          ; FA67
    JSR UploadPalette           ; FA6A
    LDA #$00                    ; FA6D
    STA VT_DMACTRL              ; FA6F
    LDA #$00                    ; FA72
    STA OAMADDR                 ; FA74
    LDA #$02                    ; FA77
    STA OAMDMA                  ; FA79
LFA7C:
    LDA ScrollX                 ; FA7C
    STA PPUSCROLL               ; FA7E
    LDA ScrollY                 ; FA81
    STA PPUSCROLL               ; FA83
    LDA Reg4106_Shadow          ; FA86
    STA VT_4106                 ; FA88
    LDA Reg2010_Shadow          ; FA8B
    STA VT_GFXCTRL1             ; FA8D
    LDA Reg2018_Shadow          ; FA90
    STA VT_CHR_VA18             ; FA92
    LDA PPUCTRL_Shadow          ; FA95
    ORA #$80                    ; FA97
    STA PPUCTRL                 ; FA99
    LDA PPUMASK_Shadow          ; FA9C
    STA PPUMASK                 ; FA9E
    RTS                         ; FAA1
IRQ:
    PHP                         ; FAA2
    PHA                         ; FAA3
    TXA                         ; FAA4
    PHA                         ; FAA5
    TYA                         ; FAA6
    PHA                         ; FAA7
    JSR JmpIRQFunPtr            ; FAA8
    PLA                         ; FAAB
    TAY                         ; FAAC
    PLA                         ; FAAD
    TAX                         ; FAAE
    PLA                         ; FAAF
    PLP                         ; FAB0
    RTI                         ; FAB1
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FAB2
    .byte $60
LFAB6:
    LDY #$0A                    ; FAB6
LFAB8:
    DEY                         ; FAB8
    BNE LFAB8                   ; FAB9
    LDA #$00                    ; FABB
    STA VT_TIMER_IRQOFF         ; FABD
    LDA IrqPpuAddrHi            ; FAC0
    STA PPUADDR                 ; FAC2
    LDA IrqPpuAddrLo            ; FAC5
    STA PPUADDR                 ; FAC7
    LDA IrqScrollX              ; FACA
    STA PPUSCROLL               ; FACC
    LDA IrqScrollY              ; FACF
    STA PPUSCROLL               ; FAD1
    LDA IrqPPUCTRL              ; FAD4
    STA PPUCTRL                 ; FAD6
    LDA IrqPPUMASK              ; FAD9
    STA PPUMASK                 ; FADB
    RTS                         ; FADE
LFADF:
    .byte $00
LFAE0:
    .byte $00
LFAE1:
    .byte $00
LFAE2:
    .byte $00
LFAE3:
    .byte $00
LFAE4:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAE5
    CLD                         ; FAE7
    SEI                         ; FAE8
    LDX #$FF                    ; FAE9
    TXS                         ; FAEB
    LDA #$00                    ; FAEC
    STA PPUCTRL                 ; FAEE
    STA PPUMASK                 ; FAF1
    STA PPUSCROLL               ; FAF4
    STA PPUSCROLL               ; FAF7
    STA VT_TIMER_IRQOFF         ; FAFA
    LDA #$00                    ; FAFD
    STA SND_CHN                 ; FAFF
    LDA #$C0                    ; FB02
    STA JOY2                    ; FB04
LFB07:
    LDA PPUSTATUS               ; FB07
    BMI LFB07                   ; FB0A
LFB0C:
    LDA PPUSTATUS               ; FB0C
    BPL LFB0C                   ; FB0F
    LDA #$3F                    ; FB11
    STA PPUADDR                 ; FB13
    LDA #$00                    ; FB16
    STA PPUADDR                 ; FB18
    LDX #$00                    ; FB1B
LFB1D:
    LDA #$0E                    ; FB1D
    STA PPUDATA                 ; FB1F
    INX                         ; FB22
    BNE LFB1D                   ; FB23
    TYA                         ; FB25
    PHA                         ; FB26
    LDA LFADF,Y                 ; FB27
    PHA                         ; FB2A
    LDA LFAE0,Y                 ; FB2B
    PHA                         ; FB2E
    LDA LFAE1,Y                 ; FB2F
    PHA                         ; FB32
    LDA LFAE2,Y                 ; FB33
    PHA                         ; FB36
    LDA LFAE3,Y                 ; FB37
    PHA                         ; FB3A
    LDA LFAE4,Y                 ; FB3B
    PHA                         ; FB3E
    LDX #$00                    ; FB3F
LFB41:
    LDA LFB53,X                 ; FB41
    STA MapRowStrip,X           ; FB44
    INX                         ; FB47
    TXA                         ; FB48
    CLC                         ; FB49
    ADC #$53                    ; FB4A
    CMP #$7F                    ; FB4C
    BNE LFB41                   ; FB4E
    JMP MapRowStrip             ; FB50
LFB53:
    .incbin "baserom.bin", $1FFB53, $04A7   ; 3% read by CPU
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $1FFFFE-$1FFFFF (table): bank 0FF: the IRQ/BRK vector ($FFFE -> IRQ $FAA2), read by the CPU only when an IRQ or BRK happens, which no recording did
    .addr IRQ                   ; FFFE
