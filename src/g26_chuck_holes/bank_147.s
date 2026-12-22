; Chuck Holes -- bank $147, file $28E000-$28FFFF, CPU $E000-$FFFF
; code 4263 bytes, CPU data 38, graphics 4, untouched 5508
.segment "BANK_147"

; data region $28E000-$28E000 (unused): bank 147 $E000: bank ID byte ($0E, the bank's offset in the module in 4 KB units, see $282000); nothing reads it
    .byte $0E
; data region $28E001-$28E027 (unused): bank 147: five routines on a byte stack at $0600 indexed by $0D, each ending RTS, the same bytes at the same addresses as the unread ones in Fun Moves ($0FF:$E001); no JSR/JMP or pointer to $E001-$E027 in the module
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
; data region $28E17A-$28E189 (unused): bank 147: SetStateMinor ($E17A), NextStateMinor ($E17D) and IncStateMinor ($E187), the kernel routines of docs/kernel.md, same bytes and addresses as in Fun Moves; nothing in Chuck Holes calls them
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
; as UploadMapColumn in Fungi with the request bit 5 in $87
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
; data region $28E2FB-$28E369 (code): code that decoded code at $E2FA (bank 147) branches, falls or calls into; not decoded by disasm.py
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
; if IRQEnable: PortC000Val to VT_TIMER_PRELOAD and VT_TIMER_RELOAD, else write VT_TIMER_IRQOFF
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
; data region $28E47C-$28E485 (table): bank 147: low bytes ($E47C) and high bytes ($E481) of 10000, 1000, 100, 10, 1, read by the library routine at $E450 (LDA $E47C,Y / LDA $E481,Y, Y = 0-4), which itself never runs; same bytes and addresses as in Fun Moves
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $28E486-$28E658 (unused): bank 147: library routines $E486, $E49D, $E504 and $E5C5 that decode cleanly, each ending RTS, the same code at the same addresses as the unread ones in Fun Moves ($0FF:$E486), with this kernel's RAM addresses ($0D14 for $0B20); no JSR/JMP or pointer to them in the module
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
    .byte $BD,$14,$0D,$30,$12,$AD,$29,$05,$38,$FD,$14,$0D,$8D,$29,$05,$B0
    .byte $06,$A5,$18,$49,$01,$85,$18,$BD,$14,$0D,$10,$14,$BD,$14,$0D,$49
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
; data region $28E659-$28E81F (unused): bank 147: table of 16 words $E679 + 32 * k read by the unused routine $E5C5 (LDA $E659,Y), and the rows of 0/1 they point to ($E679-$E878), the same bytes as in Fun Moves ($0FF:$E659); $E820 is identified elsewhere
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
    .byte $01,$00,$01,$00,$01,$01,$00
; data region $28E820-$28E820 (unused): bank 147 $E820: one byte ($00) inside the 16 rows of 32 bytes ($00/$01) at $E679-$E878, noted on both sides ($E659 and $E821): read only through the word table $E659 by the unused routine $E5C5; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $E820 and no branch targets it (the 5 places where the bytes $20,$E8 occur in decoded code are the opcode and low operand byte of JSR instructions); its only flag in the recordings is the discarded read of the page-crossing branch at $E8F4
    .byte $00
; data region $28E821-$28E878 (unused): bank 147: the rest of the rows of 0/1 at $E679-$E878 pointed to by the unused word table $E659 (see $28E659)
    .byte $01,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$01,$01,$01,$01,$00,$01,$00,$01,$01,$00,$00
    .byte $01,$00,$00,$01,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$01,$00,$01,$00,$01,$01,$00,$00
    .byte $01,$00,$00,$01,$00,$00,$01,$01,$01,$00,$00,$00,$01,$01,$01,$01
    .byte $01,$00,$00,$00,$00,$00,$00,$01
; data region $28E879-$28E8E6 (unused): bank 147: library routines $E879, $E89D, $E8B4 and $E8CB (object screen position from a table in another bank), decoding cleanly to RTS and called only by each other, the same code as in Fun Moves ($0FF:$E879) with this kernel's 26-slot RAM addresses; nothing else refers to $E879-$E8E6
    .byte $BD,$D0,$08,$0A,$BD,$B6,$08,$5D,$D0,$08,$69,$00,$85,$01,$BD,$68
    .byte $08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$5D,$D0,$08,$18,$69,$80
    .byte $9D,$04,$09,$60,$BD,$EA,$08,$38,$E9,$70,$4A,$18,$6D,$2E,$05,$A8
    .byte $BD,$04,$09,$38,$F9,$00,$79,$9D,$04,$09,$60,$A9,$48,$85,$01,$BD
    .byte $68,$08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$18,$69,$68,$9D,$EA
    .byte $08,$60,$A5,$01,$4A,$4A,$4A,$4A,$18,$69,$20,$85,$30,$20,$8A,$E1
    .byte $A5,$01,$29,$0F,$18,$69,$80,$85,$01,$A0,$00,$B1,$00,$60
HandlePause:
; Start toggles $3F; while paused, read the pads and draw the objects without running them
    LDA PauseState              ; E8E7
    BEQ LE8F0                   ; E8E9
    CMP #$FF                    ; E8EB
    BNE LE8FE                   ; E8ED
    RTS                         ; E8EF
LE8F0:
    LDA PadPressed              ; E8F0
    AND #$10                    ; E8F2
    BEQ LE920                   ; E8F4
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
    LDA NMIFlag                 ; E90D
    AND #$7F                    ; E90F
    STA NMIFlag                 ; E911
    JSR WaitNMI                 ; E913
    LDA PadPressed              ; E916
    AND #$10                    ; E918
    BEQ LE8FE                   ; E91A
    LDA #$00                    ; E91C
    STA PauseState              ; E91E
LE920:
    RTS                         ; E920
    LDA PPUCTRL_Shadow          ; E921
    AND #$7F                    ; E923
    STA PPUCTRL                 ; E925
    JSR ClearPaletteBuffer      ; E928
    JSR WaitVBlankStart         ; E92B
    JSR UploadPalette           ; E92E
    JSR WaitVBlankEnd           ; E931
    LDA PPUCTRL_Shadow          ; E934
    STA PPUCTRL                 ; E936
    RTS                         ; E939
LE93A:
    RTS                         ; E93A
EVTCVTFun:
    LDA ObjConvert,X            ; E93B
    AND #$80                    ; E93E
    BEQ LE93A                   ; E940
    LDA EVTType,X               ; E942
    ASL A                       ; E945
    TAY                         ; E946
    LDA B141_A001,Y             ; E947
    STA $02                     ; E94A
    LDA B141_A001+1,Y           ; E94C
    STA $03                     ; E94F
    BCC LE95D                   ; E951
    LDA B141_A101,Y             ; E953
    STA $02                     ; E956
    LDA B141_A101+1,Y           ; E958
    STA $03                     ; E95B
LE95D:
    LDA ObjAnimSet,X            ; E95D
    AND #$F0                    ; E960
    LSR A                       ; E962
    LSR A                       ; E963
    LSR A                       ; E964
    CLC                         ; E965
    ADC $02                     ; E966
    STA $02                     ; E968
    LDA $03                     ; E96A
    ADC #$00                    ; E96C
    STA $03                     ; E96E
    LDY #$00                    ; E970
    LDA ($02),Y                 ; E972
    STA $04                     ; E974
    INY                         ; E976
    LDA ($02),Y                 ; E977
    STA $05                     ; E979
    LDA ObjAnimSet,X            ; E97B
    AND #$0F                    ; E97E
    ASL A                       ; E980
    TAY                         ; E981
    LDA ($04),Y                 ; E982
    STA $02                     ; E984
    INY                         ; E986
    LDA ($04),Y                 ; E987
    STA $03                     ; E989
    LDA ObjAction,X             ; E98B
    ASL A                       ; E98E
    TAY                         ; E98F
    BCC LE999                   ; E990
    LDA $03                     ; E992
    CLC                         ; E994
    ADC #$01                    ; E995
    STA $03                     ; E997
LE999:
    LDA ($02),Y                 ; E999
    STA $04                     ; E99B
    INY                         ; E99D
    LDA ($02),Y                 ; E99E
    STA $05                     ; E9A0
    LDY #$00                    ; E9A2
    LDA ($04),Y                 ; E9A4
    STA ObjHandlerLo,X          ; E9A6
    INY                         ; E9A9
    LDA ($04),Y                 ; E9AA
    STA ObjHandlerHi,X          ; E9AC
    INY                         ; E9AF
    LDA ($04),Y                 ; E9B0
    STA ObjAnimTicks,X          ; E9B2
    INY                         ; E9B5
    LDA ($04),Y                 ; E9B6
    STA ObjAnimFrames,X         ; E9B8
    INY                         ; E9BB
    LDA ObjConvert,X            ; E9BC
    AND #$20                    ; E9BF
    BNE LE9DA                   ; E9C1
    LDA #$00                    ; E9C3
    STA ObjAccelYFrac,X         ; E9C5
    STA ObjAccelYLo,X           ; E9C8
    STA ObjAccelYHi,X           ; E9CB
    STA ObjAccelXFrac,X         ; E9CE
    STA ObjAccelXLo,X           ; E9D1
    STA ObjAccelXHi,X           ; E9D4
    JSR SetObjectSpeed          ; E9D7
LE9DA:
    LDA ObjConvert,X            ; E9DA
    AND #$10                    ; E9DD
    BNE LE9EB                   ; E9DF
    LDA #$00                    ; E9E1
    STA ObjAnimTick,X           ; E9E3
    LDA #$00                    ; E9E6
    STA ObjAnimFrame,X          ; E9E8
LE9EB:
    LDA $04                     ; E9EB
    CLC                         ; E9ED
    ADC #$08                    ; E9EE
    STA ObjAnimListLo,X         ; E9F0
    LDA $05                     ; E9F3
    ADC #$00                    ; E9F5
    STA ObjAnimListHi,X         ; E9F7
    LDA #$40                    ; E9FA
    STA ObjConvert,X            ; E9FC
    RTS                         ; E9FF
EVTRunFun:
; jumps to the object's handler ($0B74/$0B8E)
    LDA ObjHandlerLo,X          ; EA00
    STA $04                     ; EA03
    LDA ObjHandlerHi,X          ; EA05
    STA $05                     ; EA08
    JMP ($0004)                 ; EA0A
; data region $28EA0D-$28EA0D (unused): bank 147: a lone RTS after the JMP ($0004) that ends EVTRunFun; no branch or call reaches it
    .byte $60
ClearObject:
    LDA #$FF                    ; EA0E
    STA EVTType,X               ; EA10
    LDA #$FF                    ; EA13
    STA ObjClearMark,X          ; EA15
    LDA #$FF                    ; EA18
    STA ObjFrame,X              ; EA1A
    LDA #$00                    ; EA1D
    STA ObjHitClass,X           ; EA1F
    LDA #$00                    ; EA22
    STA ObjHitBy,X              ; EA24
    LDA #$00                    ; EA27
    STA ObjMoveMask,X           ; EA29
    LDA #$00                    ; EA2C
    STA ObjAnimSet,X            ; EA2E
    LDA #$00                    ; EA31
    STA ObjHitTop,X             ; EA33
    LDA #$00                    ; EA36
    STA ObjHitLeft,X            ; EA38
    LDA #$00                    ; EA3B
    STA ObjHitBottom,X          ; EA3D
    LDA #$00                    ; EA40
    STA ObjHitRight,X           ; EA42
    LDA #$00                    ; EA45
    STA ObjConvert,X            ; EA47
    RTS                         ; EA4A
EVTActFun:
    LDA ObjAnimListLo,X         ; EA4B
    STA $04                     ; EA4E
    LDA ObjAnimListHi,X         ; EA50
    STA $05                     ; EA53
    LDA ObjAnimFrame,X          ; EA55
    TAY                         ; EA58
    LDA ($04),Y                 ; EA59
    CMP ObjFrame,X              ; EA5B
    BEQ LEA87                   ; EA5E
    LDA ObjSpriteAttr,X         ; EA60
    AND #$08                    ; EA63
    BEQ LEA6E                   ; EA65
    LDA ObjFrame,X              ; EA67
    CMP #$FF                    ; EA6A
    BNE LEA82                   ; EA6C
LEA6E:
    LDA NMIFlag                 ; EA6E
    AND #$08                    ; EA70
    BNE LEA87                   ; EA72
    LDA NMIFlag                 ; EA74
    ORA #$08                    ; EA76
    STA NMIFlag                 ; EA78
    LDA ObjHitClass,X           ; EA7A
    ORA #$80                    ; EA7D
    STA ObjHitClass,X           ; EA7F
LEA82:
    LDA ($04),Y                 ; EA82
    STA ObjFrame,X              ; EA84
LEA87:
    LDA ObjConvert,X            ; EA87
    AND #$10                    ; EA8A
    BNE LEAAE                   ; EA8C
    LDA ObjAnimTick,X           ; EA8E
    CLC                         ; EA91
    ADC #$01                    ; EA92
    CMP ObjAnimTicks,X          ; EA94
    BCC LEAAB                   ; EA97
    LDA ObjAnimFrame,X          ; EA99
    CLC                         ; EA9C
    ADC #$01                    ; EA9D
    CMP ObjAnimFrames,X         ; EA9F
    BCC LEAA6                   ; EAA2
    LDA #$00                    ; EAA4
LEAA6:
    STA ObjAnimFrame,X          ; EAA6
    LDA #$00                    ; EAA9
LEAAB:
    STA ObjAnimTick,X           ; EAAB
LEAAE:
    RTS                         ; EAAE
EVTPosiFun:
    LDA ObjConvert,X            ; EAAF
    AND #$20                    ; EAB2
    BNE LEAC5                   ; EAB4
    LDA ObjMoveMask,X           ; EAB6
    AND #$7F                    ; EAB9
    AND FrameCounter            ; EABB
    BNE LEAC5                   ; EABD
    JSR MoveObjectY             ; EABF
    JSR MoveObjectX             ; EAC2
LEAC5:
    RTS                         ; EAC5
MoveObjectY:
    LDA ObjFlags,X              ; EAC6
    AND #$10                    ; EAC9
    BNE LEB33                   ; EACB
    LDA ObjAccelYFrac,X         ; EACD
    CLC                         ; EAD0
    ADC ObjSpeedYFrac,X         ; EAD1
    STA ObjSpeedYFrac,X         ; EAD4
    LDA ObjSpeedYLo,X           ; EAD7
    ADC ObjAccelYLo,X           ; EADA
    STA ObjSpeedYLo,X           ; EADD
    LDA ObjSpeedYHi,X           ; EAE0
    ADC ObjAccelYHi,X           ; EAE3
    STA ObjSpeedYHi,X           ; EAE6
    LDA ObjYFrac,X              ; EAE9
    CLC                         ; EAEC
    ADC ObjSpeedYFrac,X         ; EAED
    STA ObjYFrac,X              ; EAF0
    LDA ObjSpeedYLo,X           ; EAF3
    ADC #$00                    ; EAF6
    STA ObjStepYLo,X            ; EAF8
    LDA ObjSpeedYHi,X           ; EAFB
    ADC #$00                    ; EAFE
    STA ObjStepYHi,X            ; EB00
    LDA ObjFlags,X              ; EB03
    AND #$04                    ; EB06
    BEQ LEB1F                   ; EB08
    LDA ObjStepYLo,X            ; EB0A
    EOR #$FF                    ; EB0D
    CLC                         ; EB0F
    ADC #$01                    ; EB10
    STA ObjStepYLo,X            ; EB12
    LDA ObjStepYHi,X            ; EB15
    EOR #$FF                    ; EB18
    ADC #$00                    ; EB1A
    STA ObjStepYHi,X            ; EB1C
LEB1F:
    LDA ObjYLo,X                ; EB1F
    CLC                         ; EB22
    ADC ObjStepYLo,X            ; EB23
    STA ObjYLo,X                ; EB26
    LDA ObjYHi,X                ; EB29
    ADC ObjStepYHi,X            ; EB2C
    STA ObjYHi,X                ; EB2F
    RTS                         ; EB32
LEB33:
    LDA ObjYFrac,X              ; EB33
    CLC                         ; EB36
    ADC ObjSpeedYFrac,X         ; EB37
    STA ObjYFrac,X              ; EB3A
    LDA ObjSpeedYLo,X           ; EB3D
    ADC #$00                    ; EB40
    STA ObjStepYLo,X            ; EB42
    STA ObjSpeedYLo,X           ; EB45
    LDA ObjSpeedYHi,X           ; EB48
    ADC #$00                    ; EB4B
    STA ObjStepYHi,X            ; EB4D
    STA ObjSpeedYHi,X           ; EB50
    LDA ObjFlags,X              ; EB53
    AND #$04                    ; EB56
    BEQ LEB6F                   ; EB58
    LDA ObjStepYLo,X            ; EB5A
    EOR #$FF                    ; EB5D
    CLC                         ; EB5F
    ADC #$01                    ; EB60
    STA ObjStepYLo,X            ; EB62
    LDA ObjStepYHi,X            ; EB65
    EOR #$FF                    ; EB68
    ADC #$00                    ; EB6A
    STA ObjStepYHi,X            ; EB6C
LEB6F:
    LDA ObjYLo,X                ; EB6F
    CLC                         ; EB72
    ADC ObjStepYLo,X            ; EB73
    STA ObjYLo,X                ; EB76
    LDA ObjYHi,X                ; EB79
    ADC ObjStepYHi,X            ; EB7C
    STA ObjYHi,X                ; EB7F
    RTS                         ; EB82
MoveObjectX:
    LDA ObjFlags,X              ; EB83
    AND #$08                    ; EB86
    BNE LEBF0                   ; EB88
    LDA ObjAccelXFrac,X         ; EB8A
    CLC                         ; EB8D
    ADC ObjSpeedXFrac,X         ; EB8E
    STA ObjSpeedXFrac,X         ; EB91
    LDA ObjSpeedXLo,X           ; EB94
    ADC ObjAccelXLo,X           ; EB97
    STA ObjSpeedXLo,X           ; EB9A
    LDA ObjSpeedXHi,X           ; EB9D
    ADC ObjAccelXHi,X           ; EBA0
    STA ObjSpeedXHi,X           ; EBA3
    LDA ObjXFrac,X              ; EBA6
    CLC                         ; EBA9
    ADC ObjSpeedXFrac,X         ; EBAA
    STA ObjXFrac,X              ; EBAD
    LDA ObjSpeedXLo,X           ; EBB0
    ADC #$00                    ; EBB3
    STA ObjStepXLo,X            ; EBB5
    LDA ObjSpeedXHi,X           ; EBB8
    ADC #$00                    ; EBBB
    STA ObjStepXHi,X            ; EBBD
    LDA ObjFlags,X              ; EBC0
    AND #$02                    ; EBC3
    BEQ LEBDC                   ; EBC5
    LDA ObjStepXLo,X            ; EBC7
    EOR #$FF                    ; EBCA
    CLC                         ; EBCC
    ADC #$01                    ; EBCD
    STA ObjStepXLo,X            ; EBCF
    LDA ObjStepXHi,X            ; EBD2
    EOR #$FF                    ; EBD5
    ADC #$00                    ; EBD7
    STA ObjStepXHi,X            ; EBD9
LEBDC:
    LDA ObjXLo,X                ; EBDC
    CLC                         ; EBDF
    ADC ObjStepXLo,X            ; EBE0
    STA ObjXLo,X                ; EBE3
    LDA ObjXHi,X                ; EBE6
    ADC ObjStepXHi,X            ; EBE9
    STA ObjXHi,X                ; EBEC
    RTS                         ; EBEF
LEBF0:
    LDA ObjXFrac,X              ; EBF0
    CLC                         ; EBF3
    ADC ObjSpeedXFrac,X         ; EBF4
    STA ObjXFrac,X              ; EBF7
    LDA ObjSpeedXLo,X           ; EBFA
    ADC #$00                    ; EBFD
    STA ObjStepXLo,X            ; EBFF
    STA ObjSpeedXLo,X           ; EC02
    LDA ObjSpeedXHi,X           ; EC05
    ADC #$00                    ; EC08
    STA ObjStepXHi,X            ; EC0A
    STA ObjSpeedXHi,X           ; EC0D
    LDA ObjFlags,X              ; EC10
    AND #$02                    ; EC13
    BEQ LEC2C                   ; EC15
    LDA ObjStepXLo,X            ; EC17
    EOR #$FF                    ; EC1A
    CLC                         ; EC1C
    ADC #$01                    ; EC1D
    STA ObjStepXLo,X            ; EC1F
    LDA ObjStepXHi,X            ; EC22
    EOR #$FF                    ; EC25
    ADC #$00                    ; EC27
    STA ObjStepXHi,X            ; EC29
LEC2C:
    LDA ObjXLo,X                ; EC2C
    CLC                         ; EC2F
    ADC ObjStepXLo,X            ; EC30
    STA ObjXLo,X                ; EC33
    LDA ObjXHi,X                ; EC36
    ADC ObjStepXHi,X            ; EC39
    STA ObjXHi,X                ; EC3C
    RTS                         ; EC3F
; data region $28EC40-$28EC5E (unused): bank 147: library routines $EC40 (clear the Y acceleration $0D48/$0D62/$0D7C,X), $EC4C (clear the X acceleration $0D96/$0DB0/$0DCA,X) and $EC58 (JSR $EC40 twice), each RTS; nothing calls them
    .byte $A9,$00,$9D,$48,$0D,$9D,$62,$0D,$9D,$7C,$0D,$60,$A9,$00,$9D,$96
    .byte $0D,$9D,$B0,$0D,$9D,$CA,$0D,$60,$20,$40,$EC,$20,$40,$EC,$60
StopObjectY:
; clears the Y speed $09BA/$09D4/$09EE (written by SetObjectSpeed)
    LDA #$00                    ; EC5F
    STA ObjSpeedYFrac,X         ; EC61
    STA ObjSpeedYLo,X           ; EC64
    STA ObjSpeedYHi,X           ; EC67
    RTS                         ; EC6A
StopObjectX:
; clears the X speed $0A08/$0A22/$0A3C
    LDA #$00                    ; EC6B
    STA ObjSpeedXFrac,X         ; EC6D
    STA ObjSpeedXLo,X           ; EC70
    STA ObjSpeedXHi,X           ; EC73
    RTS                         ; EC76
; data region $28EC77-$28EC77 (unused): bank 147 $EC77: opcode byte ($20) of JSR $EC5F, the first instruction of the routine $EC77-$EC7D that nothing calls (JSR $EC5F, JSR $EC5F, RTS), the rest of which is noted at $EC78; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $EC77 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EC76
    .byte $20
; data region $28EC78-$28EC9A (unused): bank 147: the rest of library routine $EC77 (JSR StopObjectY twice / RTS, its first byte is the line for $28EC77), $EC7E (ObjYLo - ObjStepYLo), $EC89 (ObjXLo - ObjStepXLo) and $EC94 (JSR $EC7E / JSR $EC89), each RTS; $EC89 is called only by the unused routines at $F38C-$F478; nothing calls the others
    .byte $5F,$EC,$20,$5F,$EC,$60,$BD,$68,$08,$38,$FD,$C6,$0C,$9D,$68,$08
    .byte $60,$BD,$B6,$08,$38,$FD,$14,$0D,$9D,$B6,$08,$60,$20,$7E,$EC,$20
    .byte $89,$EC,$60
SetObjectSpeed:
; 26-slot SetObjectSpeed: Y and X speed from ($04),Y
    LDA #$00                    ; EC9B
    STA ObjSpeedYHi,X           ; EC9D
    LDA ($04),Y                 ; ECA0
    STA ObjSpeedYFrac,X         ; ECA2
    INY                         ; ECA5
    LDA ($04),Y                 ; ECA6
    STA ObjSpeedYLo,X           ; ECA8
    BPL LECB2                   ; ECAB
    LDA #$FF                    ; ECAD
    STA ObjSpeedYHi,X           ; ECAF
LECB2:
    INY                         ; ECB2
    LDA #$00                    ; ECB3
    STA ObjSpeedXHi,X           ; ECB5
    LDA ($04),Y                 ; ECB8
    STA ObjSpeedXFrac,X         ; ECBA
    INY                         ; ECBD
    LDA ($04),Y                 ; ECBE
    STA ObjSpeedXLo,X           ; ECC0
    BPL LECCA                   ; ECC3
    LDA #$FF                    ; ECC5
    STA ObjSpeedXHi,X           ; ECC7
LECCA:
    INY                         ; ECCA
    RTS                         ; ECCB
ClearAllObjects:
; ClearObject for all 26 slots, ClrACTFun, sprite tiles $FF
    LDX #$00                    ; ECCC
LECCE:
    JSR ClearObject             ; ECCE
    INX                         ; ECD1
    CPX #$1A                    ; ECD2
    BNE LECCE                   ; ECD4
    JSR ClrACTFun               ; ECD6
    LDX #$00                    ; ECD9
LECDB:
    LDA #$FF                    ; ECDB
    STA OAMSprites+1,X          ; ECDD
    TXA                         ; ECE0
    CLC                         ; ECE1
    ADC #$04                    ; ECE2
    TAX                         ; ECE4
    BNE LECDB                   ; ECE5
    RTS                         ; ECE7
; data region $28ECE8-$28ECE8 (unused): bank 147 $ECE8: opcode byte ($85) of STA $04, the first instruction of the routine $ECE8-$ED04 that nothing calls (STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, ... JSR $EC9B, RTS), the rest of which is noted at $ECE9; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $ECE8 and no branch targets it (the bytes $E8,$EC at $E652 are an the INX at $E652 and the opcode of CPX $052F at $E653 in the unused routine $E5C5); its only flag in the recordings is the discarded read after the RTS at $ECE7
    .byte $85
; data region $28ECE9-$28ED04 (unused): bank 147: library routine $ECE8 (A * 4 into $04/$05, LDY #0, JSR SetObjectSpeed $EC9B, RTS; its first byte is the line for $28ECE8); nothing calls it (Fun Moves $0FF:$ED01)
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$9B,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED05
    STA $06                     ; ED07
    LDA #$01                    ; ED09
    STA $07                     ; ED0B
    JSR SpawnObject             ; ED0D
    RTS                         ; ED10
SpawnObjectSlots1to13:
    LDA #$01                    ; ED11
    STA $06                     ; ED13
    LDA #$0E                    ; ED15
    STA $07                     ; ED17
    JSR SpawnObject             ; ED19
    RTS                         ; ED1C
SpawnObjectSlots14to19:
    LDA #$0E                    ; ED1D
    STA $06                     ; ED1F
    LDA #$14                    ; ED21
    STA $07                     ; ED23
    JSR SpawnObject             ; ED25
    RTS                         ; ED28
SpawnObjectSlots20to23:
    LDA #$14                    ; ED29
    STA $06                     ; ED2B
    LDA #$18                    ; ED2D
    STA $07                     ; ED2F
    JSR SpawnObject             ; ED31
    RTS                         ; ED34
; data region $28ED35-$28ED35 (unused): bank 147 $ED35: opcode byte ($A9) of LDA #$18, the first instruction of the routine $ED35-$ED40 that nothing calls (LDA #$18, STA $06, LDA #$19, STA $07, JSR $ED4D, RTS), the rest of which is noted at $ED36; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $ED35 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $ED34
    .byte $A9
; data region $28ED36-$28ED4C (unused): bank 147: the rest of library routine $ED35 (slot range $06 = $18, $07 = $19, JSR SpawnObject $ED4D / RTS, its first byte is the line for $28ED35) and $ED41 ($06 = $19, $07 = $1A), like SpawnObjectSlots20to23 before them; nothing calls them
    .byte $18,$85,$06,$A9,$19,$85,$07,$20,$4D,$ED,$60,$A9,$19,$85,$06,$A9
    .byte $1A,$85,$07,$20,$4D,$ED,$60
SpawnObject:
    STX CurObjSlot              ; ED4D
    LDX $06                     ; ED4F
LED51:
    LDA EVTType,X               ; ED51
    CMP #$FF                    ; ED54
    BNE LED5F                   ; ED56
    JSR InitObject              ; ED58
    LDX CurObjSlot              ; ED5B
    SEC                         ; ED5D
    RTS                         ; ED5E
LED5F:
    INX                         ; ED5F
    CPX $07                     ; ED60
    BNE LED51                   ; ED62
    LDX CurObjSlot              ; ED64
    CLC                         ; ED66
    RTS                         ; ED67
InitObject:
    LDY #$00                    ; ED68
    LDA ($04),Y                 ; ED6A
    STA EVTType,X               ; ED6C
    INY                         ; ED6F
    LDA ($04),Y                 ; ED70
    STA ObjAction,X             ; ED72
    INY                         ; ED75
    LDA ($04),Y                 ; ED76
    STA ObjAnimSet,X            ; ED78
    INY                         ; ED7B
    LDA ($04),Y                 ; ED7C
    STA ObjAngle,X              ; ED7E
    INY                         ; ED81
    LDA ($04),Y                 ; ED82
    STA ObjYLo,X                ; ED84
    INY                         ; ED87
    LDA ($04),Y                 ; ED88
    STA ObjYHi,X                ; ED8A
    INY                         ; ED8D
    LDA ($04),Y                 ; ED8E
    STA ObjXLo,X                ; ED90
    INY                         ; ED93
    LDA ($04),Y                 ; ED94
    STA ObjXHi,X                ; ED96
    INY                         ; ED99
    LDA ($04),Y                 ; ED9A
    STA ObjHitClass,X           ; ED9C
    INY                         ; ED9F
    LDA ($04),Y                 ; EDA0
    STA ObjFlags,X              ; EDA2
    INY                         ; EDA5
    LDA ($04),Y                 ; EDA6
    STA ObjHealth,X             ; EDA8
    INY                         ; EDAB
    LDA ($04),Y                 ; EDAC
    STA ObjDamage,X             ; EDAE
    INY                         ; EDB1
    LDA ($04),Y                 ; EDB2
    STA ObjProBank,X            ; EDB4
    INY                         ; EDB7
    LDA ($04),Y                 ; EDB8
    STA ObjFrameBank,X          ; EDBA
    INY                         ; EDBD
    LDA ($04),Y                 ; EDBE
    AND #$F0                    ; EDC0
    ASL A                       ; EDC2
    STA ObjSpriteAttr,X         ; EDC3
    LDA ($04),Y                 ; EDC6
    AND #$08                    ; EDC8
    ORA ObjSpriteAttr,X         ; EDCA
    ORA #$01                    ; EDCD
    STA ObjSpriteAttr,X         ; EDCF
    INY                         ; EDD2
    LDA ($04),Y                 ; EDD3
    STA ObjInitByte15,X         ; EDD5
    LDA CurObjSlot              ; EDD8
    STA ObjParent,X             ; EDDA
    LDA #$80                    ; EDDD
    STA ObjConvert,X            ; EDDF
    RTS                         ; EDE2
CheckAnimLastTick:
; Z set when the object is on its last frame ($0986+1 = $09A0) and its last delay tick ($0952+1 = $096C)
    LDA ObjAnimFrame,X          ; EDE3
    CLC                         ; EDE6
    ADC #$01                    ; EDE7
    CMP ObjAnimFrames,X         ; EDE9
    BNE LEDF7                   ; EDEC
    LDA ObjAnimTick,X           ; EDEE
    CLC                         ; EDF1
    ADC #$01                    ; EDF2
    CMP ObjAnimTicks,X          ; EDF4
LEDF7:
    RTS                         ; EDF7
; data region $28EDF8-$28EDF8 (unused): bank 147 $EDF8: opcode byte ($BD) of LDA $09BA,X, the first instruction of the routine $EDF8-$EE0A that nothing calls (LDA $09BA,X, ORA $09D4,X, ORA $09EE,X, ORA $0A08,X, ORA $0A22,X, ORA $0A3C,X, RTS), the rest of which is noted at $EDF9; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $EDF8 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EDF7
    .byte $BD
; data region $28EDF9-$28EE0A (unused): bank 147: library routine $EDF8 (OR of the speed bytes $09BA-$0A3C,X / RTS, its first byte is the line for $28EDF8); nothing calls it (Fun Moves $0FF:$EE11)
    .byte $BA,$09,$1D,$D4,$09,$1D,$EE,$09,$1D,$08,$0A,$1D,$22,$0A,$1D,$3C
    .byte $0A,$60
EmptyHook:
; RTS only
    RTS                         ; EE0B
; data region $28EE0C-$28EE0C (unused): bank 147 $EE0C: opcode byte ($BD) of LDA $0868,X, the first instruction of the routine $EE0C-$EE20 that nothing calls (LDA $0868,X, STA $12, LDA $0882,X, STA $13, LDA $08B6,X, STA $14, LDA $08D0,X, STA $15, RTS), the rest of which is noted at $EE0D; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $EE0C and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $EE0B
    .byte $BD
; data region $28EE0D-$28EE88 (unused): bank 147: the rest of library routine $EE0C (object position into $12-$15; its first byte is the line for $28EE0C) and $EE21 (position + hitbox bottom or top by the flip bit + A into $12/$13) and $EE5F (position - hitbox top/bottom), hitbox point routines decoding cleanly to RTS (at $EE20, $EE5E, $EE89); $EE21 is called only by the unused collision routines at $F252-$F323; nothing calls $EE0C/$EE5F
    .byte $68,$08,$85,$12,$BD,$82,$08,$85,$13,$BD,$B6,$08,$85,$14,$BD,$D0
    .byte $08,$85,$15,$60,$85,$0F,$29,$80,$F0,$02,$A9,$FF,$85,$0E,$BD,$38
    .byte $09,$29,$80,$C9,$80,$BD,$10,$0C,$90,$03,$BD,$DC,$0B,$18,$7D,$68
    .byte $08,$85,$12,$BD,$82,$08,$69,$00,$85,$13,$A5,$12,$18,$65,$0F,$85
    .byte $12,$A5,$13,$65,$0E,$85,$13,$BD,$B6,$08,$85,$14,$BD,$D0,$08,$85
    .byte $15,$60,$BD,$38,$09,$29,$80,$C9,$80,$BD,$DC,$0B,$90,$03,$BD,$10
    .byte $0C,$85,$0F,$BD,$68,$08,$38,$E5,$0F,$85,$12,$BD,$82,$08,$E9,$00
    .byte $85,$13,$BD,$B6,$08,$85,$14,$BD,$D0,$08,$85,$15
    RTS                         ; EE89
; data region $28EE8A-$28EEAF (unused): bank 147: library routine $EE8A (object Y into $12/$13, X + hitbox right/left by the flip bit 6 into $14/$15), RTS at $EEB0 identified; nothing calls it
    .byte $BD,$68,$08,$85,$12,$BD,$82,$08,$85,$13,$BD,$38,$09,$29,$40,$C9
    .byte $40,$BD,$2A,$0C,$90,$03,$BD,$F6,$0B,$18,$7D,$B6,$08,$85,$14,$BD
    .byte $D0,$08,$69,$00,$85,$15
    RTS                         ; EEB0
; data region $28EEB1-$28F09D (unused): bank 147: library hitbox point routines $EEB1 (left edge), $EEDC (bottom-right), $EF15 (bottom-left), $EF52 (top-right), $EF8F (top-left), each into $12-$15 / RTS, and $EFD0 (LDA #0 / STA $0E / JSR $EFDD / BCS / JSR $F0DB / RTS) with $EFDD (the tile under point $12-$15 of the object's partner $0E4C,X, read from that object's tile map ($0BA8/$0BC2,Y) in its bank $0C44,Y, carry set when found) up to $F09D; $EEDC/$EF15/$EFD0 are called only by the unused collision routines at $F252-$F478; nothing calls the others
    .byte $BD,$68,$08,$85,$12,$BD,$82,$08,$85,$13,$BD,$38,$09,$29,$40,$C9
    .byte $40,$BD,$F6,$0B,$90,$03,$BD,$2A,$0C,$85,$0F,$BD,$B6,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$D0,$08,$E9,$00,$85,$15,$60,$BD,$38,$09,$29,$80
    .byte $C9,$80,$BD,$10,$0C,$90,$03,$BD,$DC,$0B,$18,$7D,$68,$08,$85,$12
    .byte $BD,$82,$08,$69,$00,$85,$13,$BD,$38,$09,$29,$40,$C9,$40,$BD,$2A
    .byte $0C,$90,$03,$BD,$F6,$0B,$18,$7D,$B6,$08,$85,$14,$BD,$D0,$08,$69
    .byte $00,$85,$15,$60,$BD,$38,$09,$29,$80,$C9,$80,$BD,$10,$0C,$90,$03
    .byte $BD,$DC,$0B,$18,$7D,$68,$08,$85,$12,$BD,$82,$08,$69,$00,$85,$13
    .byte $BD,$38,$09,$29,$40,$C9,$40,$BD,$F6,$0B,$90,$03,$BD,$2A,$0C,$85
    .byte $0F,$BD,$B6,$08,$38,$E5,$0F,$85,$14,$BD,$D0,$08,$E9,$00,$85,$15
    .byte $60,$BD,$38,$09,$29,$80,$C9,$80,$BD,$DC,$0B,$90,$03,$BD,$10,$0C
    .byte $85,$0F,$BD,$68,$08,$38,$E5,$0F,$85,$12,$BD,$82,$08,$E9,$00,$85
    .byte $13,$BD,$38,$09,$29,$40,$C9,$40,$BD,$2A,$0C,$90,$03,$BD,$F6,$0B
    .byte $18,$7D,$B6,$08,$85,$14,$BD,$D0,$08,$69,$00,$85,$15,$60,$BD,$38
    .byte $09,$29,$80,$C9,$80,$BD,$DC,$0B,$90,$03,$BD,$10,$0C,$85,$0F,$BD
    .byte $68,$08,$38,$E5,$0F,$85,$12,$BD,$82,$08,$E9,$00,$85,$13,$BD,$38
    .byte $09,$29,$40,$C9,$40,$BD,$F6,$0B,$90,$03,$BD,$2A,$0C,$85,$0F,$BD
    .byte $B6,$08,$38,$E5,$0F,$85,$14,$BD,$D0,$08,$E9,$00,$85,$15,$60,$A9
    .byte $00,$85,$0E,$20,$DD,$EF,$B0,$03,$20,$DB,$F0,$60,$BD,$4C,$0E,$C9
    .byte $FF,$D0,$02,$18,$60,$A8,$B9,$F2,$0A,$29,$30,$D0,$02,$18,$60,$B9
    .byte $38,$09,$29,$80,$C9,$80,$B9,$18,$0E,$90,$03,$B9,$E4,$0D,$18,$79
    .byte $68,$08,$18,$E5,$13,$B0,$02,$18,$60,$B9,$38,$09,$29,$80,$C9,$80
    .byte $B9,$E4,$0D,$90,$03,$B9,$18,$0E,$49,$FF,$18,$69,$01,$18,$79,$68
    .byte $08,$38,$E5,$13,$90,$02,$18,$60,$49,$FF,$18,$69,$01,$4A,$4A,$4A
    .byte $85,$07,$B9,$38,$09,$29,$40,$C9,$40,$B9,$32,$0E,$90,$03,$B9,$FE
    .byte $0D,$18,$79,$B6,$08,$18,$E5,$12,$B0,$02,$18,$60,$B9,$38,$09,$29
    .byte $40,$C9,$40,$B9,$FE,$0D,$90,$03,$B9,$18,$0E,$49,$FF,$18,$69,$01
    .byte $18,$79,$B6,$08,$38,$E5,$12,$90,$02,$18,$60,$49,$FF,$18,$69,$01
    .byte $4A,$4A,$4A,$85,$06,$B9,$E4,$0D,$18,$79,$18,$0E,$4A,$4A,$4A,$85
    .byte $0F,$B9,$38,$09,$29,$80,$F0,$07,$A5,$0F,$18,$E5,$07,$85,$07,$B9
    .byte $FE,$0D,$18,$79,$32,$0E,$4A,$4A,$4A,$85,$0E,$B9,$38,$09,$29,$40
    .byte $F0,$07,$A5,$0E,$18,$E5,$06,$85,$06,$A5,$07,$F0,$0B,$A5,$06,$18
    .byte $65,$0E,$85,$06,$C6,$07,$D0,$F1,$B9
; data region $28F0BA-$28F0D3 (unused): bank 147: the end of $EFDD (map its bank with MapRom8000, read the tile at ($04),$06 into $0E, map back the object's own bank); see $28EEB1; the bytes between are identified as copies
    .byte $44,$0C,$85,$30,$20,$8A,$E1,$B9,$A8,$0B,$85,$04,$B9,$C2,$0B,$85
    .byte $05,$A4,$06,$B1,$04,$85,$0E,$BD,$44,$0C,$85,$30,$20,$8A,$E1,$38
    .byte $60
    LDA MapBank                 ; F0DB
    STA Addr8000Bank            ; F0DD
    JSR MapRom8000              ; F0DF
    LDA HitCenterY+1            ; F0E2
    STA $00                     ; F0E4
    LDA MapWidth                ; F0E6
    STA $01                     ; F0E8
    JSR Multiply8x8             ; F0EA
    LDA $02                     ; F0ED
    CLC                         ; F0EF
    ADC HitCenterX+1            ; F0F0
    ASL A                       ; F0F2
    TAY                         ; F0F3
    LDA (MapHeaderWord78),Y     ; F0F4
    STA $04                     ; F0F6
    INY                         ; F0F8
    LDA (MapHeaderWord78),Y     ; F0F9
    STA $05                     ; F0FB
    LDA HitCenterY              ; F0FD
    AND #$F0                    ; F0FF
    STA $0F                     ; F101
    LDA HitCenterX              ; F103
    LSR A                       ; F105
    LSR A                       ; F106
    LSR A                       ; F107
    LSR A                       ; F108
    CLC                         ; F109
    ADC $0F                     ; F10A
    TAY                         ; F10C
    LDA ($04),Y                 ; F10D
    STA $04                     ; F10F
    LDA #$00                    ; F111
    STA $05                     ; F113
    ASL $04                     ; F115
    ROL $05                     ; F117
    ASL $04                     ; F119
    ROL $05                     ; F11B
    LDA $04                     ; F11D
    CLC                         ; F11F
    ADC MapHeaderWord7C         ; F120
    STA $04                     ; F122
    LDA $05                     ; F124
    ADC MapHeaderWord7C+1       ; F126
    STA $05                     ; F128
    LDA HitCenterY              ; F12A
    AND #$08                    ; F12C
    LSR A                       ; F12E
    LSR A                       ; F12F
    STA $0F                     ; F130
    LDA HitCenterX              ; F132
    AND #$08                    ; F134
    LSR A                       ; F136
    LSR A                       ; F137
    LSR A                       ; F138
    CLC                         ; F139
    ADC $0F                     ; F13A
    TAY                         ; F13C
    LDA ($04),Y                 ; F13D
    STA $0E                     ; F13F
    RTS                         ; F141
    LDA MapBank                 ; F142
    STA Addr8000Bank            ; F144
    JSR MapRom8000              ; F146
    LDA HitCenterY+1            ; F149
    STA $00                     ; F14B
    LDA MapWidth                ; F14D
    STA $01                     ; F14F
    JSR Multiply8x8             ; F151
    LDA $02                     ; F154
    CLC                         ; F156
    ADC HitCenterX+1            ; F157
    ASL A                       ; F159
    TAY                         ; F15A
    LDA (MapScreenTable),Y      ; F15B
    STA $04                     ; F15D
    INY                         ; F15F
    LDA (MapScreenTable),Y      ; F160
    STA $05                     ; F162
    LDA HitCenterY              ; F164
    AND #$F0                    ; F166
    STA $0F                     ; F168
    LDA HitCenterX              ; F16A
    LSR A                       ; F16C
    LSR A                       ; F16D
    LSR A                       ; F16E
    LSR A                       ; F16F
    CLC                         ; F170
    ADC $0F                     ; F171
    TAY                         ; F173
    LDA ($04),Y                 ; F174
    STA $0E                     ; F176
    RTS                         ; F178
    LDA MapBank                 ; F179
    STA Addr8000Bank            ; F17B
    JSR MapRom8000              ; F17D
    LDA HitCenterY+1            ; F180
    STA $00                     ; F182
    LDA MapWidth                ; F184
    STA $01                     ; F186
    JSR Multiply8x8             ; F188
    LDA $02                     ; F18B
    CLC                         ; F18D
    ADC HitCenterX+1            ; F18E
    ASL A                       ; F190
    TAY                         ; F191
    LDA (MapScreenTable),Y      ; F192
    STA $04                     ; F194
    INY                         ; F196
    LDA (MapScreenTable),Y      ; F197
    STA $05                     ; F199
    LDA HitCenterY              ; F19B
    AND #$F0                    ; F19D
    STA $0F                     ; F19F
    LDA HitCenterX              ; F1A1
    LSR A                       ; F1A3
    LSR A                       ; F1A4
    LSR A                       ; F1A5
    LSR A                       ; F1A6
    CLC                         ; F1A7
    ADC $0F                     ; F1A8
    TAY                         ; F1AA
    LDA ($04),Y                 ; F1AB
    STA $04                     ; F1AD
    STA $0F                     ; F1AF
    LDA #$00                    ; F1B1
    STA $05                     ; F1B3
    ASL $04                     ; F1B5
    ROL $05                     ; F1B7
    ASL $04                     ; F1B9
    ROL $05                     ; F1BB
    LDA $04                     ; F1BD
    CLC                         ; F1BF
    ADC $0F                     ; F1C0
    STA $04                     ; F1C2
    LDA $05                     ; F1C4
    ADC #$00                    ; F1C6
    STA $05                     ; F1C8
    LDA $04                     ; F1CA
    CLC                         ; F1CC
    ADC MapMetatileTable        ; F1CD
    STA $04                     ; F1CF
    LDA $05                     ; F1D1
    ADC MapMetatileTable+1      ; F1D3
    STA $05                     ; F1D5
    LDA HitCenterY              ; F1D7
    AND #$08                    ; F1D9
    LSR A                       ; F1DB
    LSR A                       ; F1DC
    STA $0F                     ; F1DD
    LDA HitCenterX              ; F1DF
    AND #$08                    ; F1E1
    LSR A                       ; F1E3
    LSR A                       ; F1E4
    LSR A                       ; F1E5
    CLC                         ; F1E6
    ADC $0F                     ; F1E7
    TAY                         ; F1E9
    LDA ($04),Y                 ; F1EA
    STA $0E                     ; F1EC
    RTS                         ; F1EE
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; F1EF
    STA $0F                     ; F1F1
    LDA HitCenterY              ; F1F3
    CLC                         ; F1F5
    ADC ScrollY                 ; F1F6
    SEC                         ; F1F8
    SBC CameraY                 ; F1F9
    LSR A                       ; F1FB
    LSR A                       ; F1FC
    LSR A                       ; F1FD
    STA HitCenterY              ; F1FE
    LDA HitCenterX              ; F200
    CLC                         ; F202
    ADC ScrollX                 ; F203
    SEC                         ; F205
    SBC CameraX                 ; F206
    LSR A                       ; F208
    LSR A                       ; F209
    LSR A                       ; F20A
    STA HitCenterX              ; F20B
    LDA #$00                    ; F20D
    STA HitCenterY+1            ; F20F
    ASL HitCenterY              ; F211
    ROL HitCenterY+1            ; F213
    ASL HitCenterY              ; F215
    ROL HitCenterY+1            ; F217
    ASL HitCenterY              ; F219
    ROL HitCenterY+1            ; F21B
    ASL HitCenterY              ; F21D
    ROL HitCenterY+1            ; F21F
    ASL HitCenterY              ; F221
    ROL HitCenterY+1            ; F223
    LDA HitCenterY              ; F225
    CLC                         ; F227
    ADC HitCenterX              ; F228
    STA HitCenterY              ; F22A
    LDA HitCenterY+1            ; F22C
    CLC                         ; F22E
    ADC #$20                    ; F22F
    STA HitCenterY+1            ; F231
    LDX VramQueueWrite          ; F233
    LDA HitCenterY+1            ; F235
    STA VramQueue,X             ; F237
    INX                         ; F23A
    LDA HitCenterY              ; F23B
    STA VramQueue,X             ; F23D
    INX                         ; F240
    LDA #$00                    ; F241
    ORA #$40                    ; F243
    STA VramQueue,X             ; F245
    INX                         ; F248
    LDA $0F                     ; F249
    STA VramQueue,X             ; F24B
    INX                         ; F24E
    STX VramQueueWrite          ; F24F
    RTS                         ; F251
; data region $28F252-$28F502 (unused): bank 147: unused object-against-object-map collision routines that decode cleanly, each RTS: $F252 (tile class under the object by $EE21/$EFD0, then JumpTableA on it with its table at $F261: $F26B, $F34A, $F354, $F356, $F371), $F26B, $F290, $F2B5, $F2DA, $F2FF (snap the object 8 pixels up or down), $F324, $F336, $F34A, $F356, $F371, $F38C, $F3A9 (StopObjectX on side contact), $F3C1, $F3F3, $F40D (direction bits in $36 and ObjConvert), $F427 (camera follow while $87 = $80: $F44B, $F462, $F479, $F493, $F4AF, $F4C9, $F4E5 moving the camera $7E/$7F toward the object by the pad bits $80); no JSR/JMP operand, word or immediate pair gives $F252, $F427 or the other entries from outside this group; the same library as Fun Moves $0FF:$F15B-$F46A
    .byte $A9,$00,$20,$21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$6B
    .byte $F2,$4A,$F3,$54,$F3,$56,$F3,$71,$F3,$A9,$F8,$20,$21,$EE,$20,$D0
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$68,$08,$18,$69,$F8,$9D
    .byte $68,$08,$BD,$82,$08,$69,$FF,$9D,$82,$08,$20,$56,$F3,$60,$A9,$F8
    .byte $20,$21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$68
    .byte $08,$18,$69,$F8,$9D,$68,$08,$BD,$82,$08,$69,$FF,$9D,$82,$08,$20
    .byte $71,$F3,$60,$A9,$08,$20,$21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$68,$08,$18,$69,$08,$9D,$68,$08,$BD,$82,$08,$69
    .byte $00,$9D,$82,$08,$20,$4A,$F3,$60,$A9,$08,$20,$21,$EE,$20,$D0,$EF
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$68,$08,$18,$69,$08,$9D,$68
    .byte $08,$BD,$82,$08,$69,$00,$9D,$82,$08,$20,$56,$F3,$60,$A9,$08,$20
    .byte $21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$68,$08
    .byte $18,$69,$08,$9D,$68,$08,$BD,$82,$08,$69,$00,$9D,$82,$08,$20,$71
    .byte $F3,$60,$20,$DC,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04
    .byte $20,$4A,$F3,$60,$20,$15,$EF,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$04,$20,$4A,$F3,$60,$18,$60,$BD,$68,$08,$29,$F8,$9D,$68,$08
    .byte $38,$60,$18,$60,$BD,$B6,$08,$29,$07,$85,$10,$BD,$68,$08,$29,$F8
    .byte $85,$11,$A5,$11,$18,$69,$07,$38,$E5,$10,$9D,$68,$08,$38,$60,$BD
    .byte $B6,$08,$29,$07,$85,$10,$BD,$68,$08,$29,$F8,$85,$11,$A5,$11,$18
    .byte $69,$00,$18,$65,$10,$9D,$68,$08,$38,$60,$BD,$14,$0D,$C9,$80,$B0
    .byte $16,$20,$DC,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20
    .byte $89,$EC,$20,$6B,$EC,$38,$60,$20,$15,$EF,$20,$D0,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$08,$20,$89,$EC,$20,$6B,$EC,$38,$60,$18,$60,$A5
    .byte $36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$56,$0A
    .byte $29,$FD,$09,$01,$9D,$56,$0A,$60,$A5,$36,$29,$02,$F0,$12,$A5,$36
    .byte $29,$FD,$09,$01,$85,$36,$BD,$56,$0A,$29,$FE,$09,$02,$9D,$56,$0A
    .byte $60,$BD,$56,$0A,$29,$01,$F0,$13,$BD,$56,$0A,$29,$FE,$9D,$56,$0A
    .byte $BD,$38,$09,$29,$BF,$29,$FD,$9D,$38,$09,$60,$BD,$56,$0A,$29,$02
    .byte $F0,$12,$BD,$56,$0A,$29,$FD,$9D,$56,$0A,$BD,$38,$09,$09,$40,$09
    .byte $02,$9D,$38,$09,$60,$A5,$87,$C9,$80,$D0,$1D,$20,$4B,$F4,$BD,$56
    .byte $0A,$29,$40,$F0,$13,$20,$79,$F4,$20,$AF,$F4,$BD,$C6,$0C,$85,$7E
    .byte $BD,$14,$0D,$85,$7F,$20,$E5,$F4,$60,$BD,$14,$0D,$C9,$80,$B0,$10
    .byte $20,$DC,$EE,$A5,$12,$C9,$F8,$90,$06,$20,$89,$EC,$20,$6B,$EC,$60
    .byte $BD,$14,$0D,$C9,$80,$90,$F9,$20,$15,$EF,$A5,$12,$C9,$08,$B0,$06
    .byte $20,$89,$EC,$20,$6B,$EC,$60,$BD,$C6,$0C,$C9,$80,$B0,$13,$A5,$80
    .byte $29,$04,$F0,$07,$BD,$68,$08,$C9,$78,$B0,$06,$A9,$00,$9D,$C6,$0C
    .byte $60,$BD,$C6,$0C,$C9,$80,$90,$14,$A5,$80,$29,$08,$F0,$09,$BD,$68
    .byte $08,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D,$C6,$0C,$60,$BD,$14,$0D
    .byte $C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$B6,$08,$C9,$80,$B0
    .byte $06,$A9,$00,$9D,$14,$0D,$60,$BD,$14,$0D,$C9,$80,$90,$14,$A5,$80
    .byte $29,$02,$F0,$09,$BD,$B6,$08,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D
    .byte $14,$0D,$60,$A5,$80,$29,$04,$F0,$13,$BD,$68,$08,$38,$E5,$7E,$C9
    .byte $78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08
    .byte $F0
; data region $28F503-$28F503 (unused): bank 147 $F503: operand byte ($11) of BEQ $F515 at $F502 in the never-run routine $F4E5 (LDA $80, AND #$04, BEQ $F4FE, LDA $0868,X, SEC, SBC $7E, CMP #$78, ... $F4FE LDA $80, AND #$08, BEQ $F515, ...), between the two notes $F252 and $F504 that cover the unused object-against-map collision routines; $F4E5 is called only by JSR $F4E5 at $F447 inside that never-run block: no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $F4E5 anywhere else and no branch targets it (the pair at $F448 is that JSR operand); the byte is not an instruction start, and its only flag in the recordings is the discarded read of the page-crossing branch at $F5B0
    .byte $11
; data region $28F504-$28F59E (unused): bank 147: the rest of $F4E5 and library routines $F546 (StopObjectX, then with $36 bit 0 set the X speed to 1 and JSR $F3F3), $F562 and $F58B (clear the Y speed by its sign and $36 bit 7), each RTS; nothing calls them; $F503 is identified
    .byte $BD,$68,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9,$01,$85
    .byte $7E,$A5,$80,$29,$04,$F0,$13,$BD,$B6,$08,$38,$E5,$7F,$C9,$80,$F0
    .byte $09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02,$F0,$11
    .byte $BD,$B6,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9,$01,$85
    .byte $7F,$60,$20,$6B,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$08,$0A
    .byte $A9,$01,$9D,$22,$0A,$A9,$00,$9D,$3C,$0A,$20,$F3,$F3,$60,$BD,$D4
    .byte $09,$29,$80,$F0,$29,$BD,$68,$08,$38,$E9,$18,$C9,$08,$B0,$09,$A9
    .byte $00,$9D,$D4,$09,$9D,$EE,$09,$60,$A5,$36,$29,$80,$D0,$08,$A9,$00
    .byte $9D,$D4,$09,$9D,$EE,$09,$60,$BD,$D4,$09,$29,$80,$D0,$0C,$BD,$D4
    .byte $09,$C9,$07,$90,$05,$A9,$00,$9D,$BA,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F59F
    ORA #$20                    ; F5A1
    STA NMIFlag                 ; F5A3
    LDX #$00                    ; F5A5
    STX CurObjSlot              ; F5A7
LF5A9:
    LDX CurObjSlot              ; F5A9
    LDA ObjConvert,X            ; F5AB
    AND #$C0                    ; F5AE
    BEQ LF603                   ; F5B0
    LDA ObjFrame,X              ; F5B2
    CMP #$FF                    ; F5B5
    BEQ LF603                   ; F5B7
    LDA ObjMoveMask,X           ; F5B9
    AND #$80                    ; F5BC
    BNE LF5E0                   ; F5BE
    LDA ObjYLo,X                ; F5C0
    SEC                         ; F5C3
    SBC CameraY                 ; F5C4
    STA ObjDispY,X              ; F5C6
    LDA ObjYHi,X                ; F5C9
    SBC CameraY+1               ; F5CC
    BNE LF603                   ; F5CE
    LDA ObjXLo,X                ; F5D0
    SEC                         ; F5D3
    SBC CameraX                 ; F5D4
    STA ObjDispX,X              ; F5D6
    LDA ObjXHi,X                ; F5D9
    SBC CameraX+1               ; F5DC
    BNE LF603                   ; F5DE
LF5E0:
    LDA ObjDispY,X              ; F5E0
    STA SpawnY                  ; F5E3
    LDA ObjDispX,X              ; F5E6
    STA SpawnX                  ; F5E9
    LDA ObjFlags,X              ; F5EC
    STA SpawnFlags              ; F5EF
    LDA ObjSpriteAttr,X         ; F5F2
    STA SpawnSpriteAttr         ; F5F5
    LDA ObjFrameBank,X          ; F5F8
    STA Addr8000Bank            ; F5FB
    JSR MapRom8000              ; F5FD
    JSR DrawObjectFrame         ; F600
LF603:
    LDX CurObjSlot              ; F603
    INX                         ; F605
    STX CurObjSlot              ; F606
    CPX #$1A                    ; F608
    BNE LF5A9                   ; F60A
    LDA NMIFlag                 ; F60C
    AND #$DF                    ; F60E
    STA NMIFlag                 ; F610
    RTS                         ; F612
DrawObjectFrame:
; frame record from the table at $8001 by frame $091E; then the sprite set-up and DrawObjectSprites
    LDA ObjFrame,X              ; F613
    ASL A                       ; F616
    TAY                         ; F617
    LDA B140_8001,Y             ; F618
    STA $04                     ; F61B
    LDA B140_8001+1,Y           ; F61D
    STA $05                     ; F620
    BCC LF62E                   ; F622
    LDA B140_8101,Y             ; F624
    STA $04                     ; F627
    LDA B140_8102,Y             ; F629
    STA $05                     ; F62C
LF62E:
    LDA ObjHitClass,X           ; F62E
    AND #$80                    ; F631
    BEQ LF646                   ; F633
    JSR SetObjectChrBanks       ; F635
    JSR SetObjectPalettes       ; F638
    JSR SetObjectHitbox         ; F63B
    LDA ObjHitClass,X           ; F63E
    AND #$7F                    ; F641
    STA ObjHitClass,X           ; F643
LF646:
    JSR DrawObjectSprites       ; F646
    RTS                         ; F649
SetObjectHitbox:
    LDY #$0A                    ; F64A
    LDA ($04),Y                 ; F64C
    STA ObjHitTop,X             ; F64E
    INY                         ; F651
    LDA ($04),Y                 ; F652
    STA ObjHitLeft,X            ; F654
    INY                         ; F657
    LDA ($04),Y                 ; F658
    STA ObjHitBottom,X          ; F65A
    INY                         ; F65D
    LDA ($04),Y                 ; F65E
    STA ObjHitRight,X           ; F660
    INY                         ; F663
    LDA ($04),Y                 ; F664
    STA ObjHitTop2,X            ; F666
    INY                         ; F669
    LDA ($04),Y                 ; F66A
    STA ObjHitLeft2,X           ; F66C
    INY                         ; F66F
    LDA ($04),Y                 ; F670
    STA ObjHitBottom2,X         ; F672
    INY                         ; F675
    LDA ($04),Y                 ; F676
    STA ObjHitRight2,X          ; F678
    RTS                         ; F67B
SetObjectChrBanks:
    LDY #$00                    ; F67C
    LDA ($04),Y                 ; F67E
    STA $00                     ; F680
    INY                         ; F682
    LDA ($04),Y                 ; F683
    STA $01                     ; F685
    LSR $01                     ; F687
    ROR $00                     ; F689
    LSR $01                     ; F68B
    ROR $00                     ; F68D
    LSR $01                     ; F68F
    ROR $00                     ; F691
    LSR $01                     ; F693
    ROR $00                     ; F695
    LSR $01                     ; F697
    ROR $00                     ; F699
    LSR $01                     ; F69B
    ROR $00                     ; F69D
    LDA Reg2010_Shadow          ; F69F
    AND #$08                    ; F6A1
    BEQ LF6B0                   ; F6A3
    LDA LaunchChrBase           ; F6A5
    ASL A                       ; F6A7
    CLC                         ; F6A8
    ADC #$01                    ; F6A9
    CLC                         ; F6AB
    ADC $00                     ; F6AC
    STA $00                     ; F6AE
LF6B0:
    LDA Reg2010_Shadow          ; F6B0
    AND #$08                    ; F6B2
    BNE LF6C4                   ; F6B4
    LDA LaunchChrBase           ; F6B6
    ASL A                       ; F6B8
    CLC                         ; F6B9
    ADC #$01                    ; F6BA
    ASL A                       ; F6BC
    ASL A                       ; F6BD
    ASL A                       ; F6BE
    CLC                         ; F6BF
    ADC $00                     ; F6C0
    STA $00                     ; F6C2
LF6C4:
    LDA SpawnSpriteAttr         ; F6C4
    AND #$07                    ; F6C7
    STA $01                     ; F6C9
    LDA SpawnSpriteAttr         ; F6CB
    AND #$F0                    ; F6CE
    LSR A                       ; F6D0
    LSR A                       ; F6D1
    LSR A                       ; F6D2
    LSR A                       ; F6D3
    LSR A                       ; F6D4
    LSR A                       ; F6D5
    TAY                         ; F6D6
LF6D7:
    LDA $00                     ; F6D7
    STA a:ChrBank1000,Y         ; F6D9
    INY                         ; F6DC
    TYA                         ; F6DD
    AND #$03                    ; F6DE
    TAY                         ; F6E0
    INC $00                     ; F6E1
    DEC $01                     ; F6E3
    BNE LF6D7                   ; F6E5
    RTS                         ; F6E7
SetObjectPalettes:
    LDX #$00                    ; F6E8
    LDY #$02                    ; F6EA
    STY $03                     ; F6EC
SetObjectPalettesNext:
    LDY $03                     ; F6EE
    LDA ($04),Y                 ; F6F0
    STA $00                     ; F6F2
    INY                         ; F6F4
    LDA ($04),Y                 ; F6F5
    STA $01                     ; F6F7
    INY                         ; F6F9
    STY $03                     ; F6FA
    LDA $00                     ; F6FC
    ORA $01                     ; F6FE
    BNE LF705                   ; F700
    JMP LF794                   ; F702
LF705:
    LDA $03                     ; F705
    SEC                         ; F707
    SBC #$04                    ; F708
    ASL A                       ; F70A
    CLC                         ; F70B
    ADC #$10                    ; F70C
    TAX                         ; F70E
    LDY #$00                    ; F70F
    INY                         ; F711
    INX                         ; F712
    LDA ($00),Y                 ; F713
    INY                         ; F715
    STA PaletteBuffer,X         ; F716
    INX                         ; F719
    LDA ($00),Y                 ; F71A
    INY                         ; F71C
    STA PaletteBuffer,X         ; F71D
    INX                         ; F720
    LDA ($00),Y                 ; F721
    INY                         ; F723
    STA PaletteBuffer,X         ; F724
    INX                         ; F727
    TXA                         ; F728
    SEC                         ; F729
    SBC #$04                    ; F72A
    CLC                         ; F72C
    ADC #$20                    ; F72D
    TAX                         ; F72F
    LDA ($00),Y                 ; F730
    INY                         ; F732
    STA PaletteBuffer,X         ; F733
    INX                         ; F736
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
    TXA                         ; F74C
    SEC                         ; F74D
    SBC #$04                    ; F74E
    CLC                         ; F750
    ADC #$20                    ; F751
    TAX                         ; F753
    LDA ($00),Y                 ; F754
    INY                         ; F756
    STA PaletteBuffer,X         ; F757
    INX                         ; F75A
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
    TXA                         ; F770
    SEC                         ; F771
    SBC #$04                    ; F772
    CLC                         ; F774
    ADC #$20                    ; F775
    TAX                         ; F777
    LDA ($00),Y                 ; F778
    INY                         ; F77A
    STA PaletteBuffer,X         ; F77B
    INX                         ; F77E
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
LF794:
    LDY $03                     ; F794
    CPY #$0A                    ; F796
    BEQ LF79D                   ; F798
    JMP SetObjectPalettesNext   ; F79A
LF79D:
    LDX CurObjSlot              ; F79D
    RTS                         ; F79F
DrawObjectSprites:
    LDY #$13                    ; F7A0
    LDA ($04),Y                 ; F7A2
    STA $06                     ; F7A4
    INY                         ; F7A6
LF7A7:
    LDX OAMRotate               ; F7A7
    LDA ($04),Y                 ; F7A9
    CLC                         ; F7AB
    ADC SpawnY                  ; F7AC
    STA OAMBuffer,X             ; F7AF
    INY                         ; F7B2
    LDA ($04),Y                 ; F7B3
    CLC                         ; F7B5
    ADC SpawnX                  ; F7B6
    STA OAMSprites+3,X          ; F7B9
    INY                         ; F7BC
    LDA SpawnSpriteAttr         ; F7BD
    AND #$F0                    ; F7C0
    CLC                         ; F7C2
    ADC ($04),Y                 ; F7C3
    STA OAMSprites+1,X          ; F7C5
    INY                         ; F7C8
    LDA SpawnFlags              ; F7C9
    AND #$21                    ; F7CC
    EOR ($04),Y                 ; F7CE
    STA OAMSprites+2,X          ; F7D0
    INY                         ; F7D3
    LDA SpawnX                  ; F7D4
    SEC                         ; F7D7
    SBC OAMSprites+3,X          ; F7D8
    BCS LF7DF                   ; F7DB
    EOR #$FF                    ; F7DD
LF7DF:
    CMP #$80                    ; F7DF
    BCC LF7E8                   ; F7E1
    LDA #$F4                    ; F7E3
    STA OAMBuffer,X             ; F7E5
LF7E8:
    LDA OAMRotate               ; F7E8
    CLC                         ; F7EA
    ADC #$C4                    ; F7EB
    STA OAMRotate               ; F7ED
    DEC $06                     ; F7EF
    BNE LF7A7                   ; F7F1
    RTS                         ; F7F3
ClrACTFun:
    LDA #$F8                    ; F7F4
    STA OAMBuffer               ; F7F6
    STA OAMSprites+4            ; F7F9
    STA OAMSprites+8            ; F7FC
    STA OAMSprites+12           ; F7FF
    STA OAMSprites+16           ; F802
    STA OAMSprites+20           ; F805
    STA OAMSprites+24           ; F808
    STA OAMSprites+28           ; F80B
    STA OAMSprites+32           ; F80E
    STA OAMSprites+36           ; F811
    STA OAMSprites+40           ; F814
    STA OAMSprites+44           ; F817
    STA OAMSprites+48           ; F81A
    STA OAMSprites+52           ; F81D
    STA OAMSprites+56           ; F820
    STA OAMSprites+60           ; F823
    STA OAMSprites+64           ; F826
    STA OAMSprites+68           ; F829
    STA OAMSprites+72           ; F82C
    STA OAMSprites+76           ; F82F
    STA OAMSprites+80           ; F832
    STA OAMSprites+84           ; F835
    STA OAMSprites+88           ; F838
    STA OAMSprites+92           ; F83B
    STA OAMSprites+96           ; F83E
    STA OAMSprites+100          ; F841
    STA OAMSprites+104          ; F844
    STA OAMSprites+108          ; F847
    STA OAMSprites+112          ; F84A
    STA OAMSprites+116          ; F84D
    STA OAMSprites+120          ; F850
    STA OAMSprites+124          ; F853
    STA OAMSprites+128          ; F856
    STA OAMSprites+132          ; F859
    STA OAMSprites+136          ; F85C
    STA OAMSprites+140          ; F85F
    STA OAMSprites+144          ; F862
    STA OAMSprites+148          ; F865
    STA OAMSprites+152          ; F868
    STA OAMSprites+156          ; F86B
    STA OAMSprites+160          ; F86E
    STA OAMSprites+164          ; F871
    STA OAMSprites+168          ; F874
    STA OAMSprites+172          ; F877
    STA OAMSprites+176          ; F87A
    STA OAMSprites+180          ; F87D
    STA OAMSprites+184          ; F880
    STA OAMSprites+188          ; F883
    STA OAMSprites+192          ; F886
    STA OAMSprites+196          ; F889
    STA OAMSprites+200          ; F88C
    STA OAMSprites+204          ; F88F
    STA OAMSprites+208          ; F892
    STA OAMSprites+212          ; F895
    STA OAMSprites+216          ; F898
    STA OAMSprites+220          ; F89B
    STA OAMSprites+224          ; F89E
    STA OAMSprites+228          ; F8A1
    STA OAMSprites+232          ; F8A4
    STA OAMSprites+236          ; F8A7
    STA OAMSprites+240          ; F8AA
    STA OAMSprites+244          ; F8AD
    STA OAMSprites+248          ; F8B0
    STA OAMSprites+252          ; F8B3
    LDA OAMRotate               ; F8B6
    CLC                         ; F8B8
    ADC #$4C                    ; F8B9
    STA OAMRotate               ; F8BB
    RTS                         ; F8BD
DrawSpriteByIndex:
    ASL A                       ; F8BE
    TAY                         ; F8BF
    LDA $8001,Y                 ; F8C0
    STA $04                     ; F8C3
    LDA $8002,Y                 ; F8C5
    STA $05                     ; F8C8
    BCC LF8D6                   ; F8CA
    LDA $8101,Y                 ; F8CC
    STA $04                     ; F8CF
    LDA $8102,Y                 ; F8D1
    STA $05                     ; F8D4
LF8D6:
    JSR DrawObjectSprites       ; F8D6
    RTS                         ; F8D9
; data region $28F8DA-$28F904 (unused): bank 147: library routines $F8DA (JSR $F8E7/$F8EF/$F8F7/$F8FF) and those four (Y = $00/$10/$20/$30, X = 0/4/8/12, JSR CopyPaletteBlock $F907), all RTS; no JSR/JMP or pointer to $F8DA-$F906 in the module (Fun Moves $0FF:$F7E3)
    .byte $20,$E7,$F8,$20,$EF,$F8,$20,$F7,$F8,$20,$FF,$F8,$60,$A0,$00,$A2
    .byte $00,$20,$07,$F9,$60,$A0,$10,$A2,$04,$20,$07,$F9,$60,$A0,$20,$A2
    .byte $08,$20,$07,$F9,$60,$A0,$30,$A2,$0C,$20,$07,$F9,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F907
    STA PaletteBytes+16,X       ; F909
    INY                         ; F90C
    LDA ($04),Y                 ; F90D
    STA PaletteBytes+17,X       ; F90F
    INY                         ; F912
    LDA ($04),Y                 ; F913
    STA PaletteBytes+18,X       ; F915
    INY                         ; F918
    LDA ($04),Y                 ; F919
    STA PaletteBytes+19,X       ; F91B
    INY                         ; F91E
    LDA ($04),Y                 ; F91F
    STA PaletteBytes+48,X       ; F921
    INY                         ; F924
    LDA ($04),Y                 ; F925
    STA PaletteBytes+49,X       ; F927
    INY                         ; F92A
    LDA ($04),Y                 ; F92B
    STA PaletteBytes+50,X       ; F92D
    INY                         ; F930
    LDA ($04),Y                 ; F931
    STA PaletteBytes+51,X       ; F933
    INY                         ; F936
    LDA ($04),Y                 ; F937
    STA PaletteBytes+80,X       ; F939
    INY                         ; F93C
    LDA ($04),Y                 ; F93D
    STA PaletteBytes+81,X       ; F93F
    INY                         ; F942
    LDA ($04),Y                 ; F943
    STA PaletteBytes+82,X       ; F945
    INY                         ; F948
    LDA ($04),Y                 ; F949
    STA PaletteBytes+83,X       ; F94B
    INY                         ; F94E
    LDA ($04),Y                 ; F94F
    STA PaletteBytes+112,X      ; F951
    INY                         ; F954
    LDA ($04),Y                 ; F955
    STA PaletteBytes+113,X      ; F957
    INY                         ; F95A
    LDA ($04),Y                 ; F95B
    STA PaletteBytes+114,X      ; F95D
    INY                         ; F960
    LDA ($04),Y                 ; F961
    STA PaletteBytes+115,X      ; F963
    LDA PaletteBuffer,X         ; F966
    STA PaletteBytes+16,X       ; F969
    RTS                         ; F96C
ProMain:
    CLD                         ; F96D
    SEI                         ; F96E
    LDX #$FF                    ; F96F
    TXS                         ; F971
    LDA #$00                    ; F972
    STA PPUCTRL                 ; F974
    STA PPUMASK                 ; F977
    STA PPUSCROLL               ; F97A
    STA PPUSCROLL               ; F97D
    STA VT_TIMER_IRQOFF         ; F980
    LDX #$02                    ; F983
LF985:
    BIT PPUSTATUS               ; F985
    BPL LF985                   ; F988
LF98A:
    BIT PPUSTATUS               ; F98A
    BMI LF98A                   ; F98D
    DEX                         ; F98F
    BNE LF985                   ; F990
    LDA #$C0                    ; F992
    STA JOY2                    ; F994
    LDX #$00                    ; F997
    LDA #$3F                    ; F999
    STA PPUADDR                 ; F99B
    LDA #$00                    ; F99E
    STA PPUADDR                 ; F9A0
LF9A3:
    LDA #$3F                    ; F9A3
    STA PPUDATA                 ; F9A5
    DEX                         ; F9A8
    BNE LF9A3                   ; F9A9
    LDA #$20                    ; F9AB
    STA PPUADDR                 ; F9AD
    LDA #$00                    ; F9B0
    STA PPUADDR                 ; F9B2
    LDX #$00                    ; F9B5
    LDY #$00                    ; F9B7
LF9B9:
    LDA #$00                    ; F9B9
    STA PPUDATA                 ; F9BB
    INY                         ; F9BE
    BNE LF9B9                   ; F9BF
    INX                         ; F9C1
    CPX #$10                    ; F9C2
    BNE LF9B9                   ; F9C4
    LDA #$00                    ; F9C6
    LDX #$00                    ; F9C8
LF9CA:
    STA $00,X                   ; F9CA
    STA OAMBuffer,X             ; F9CC
    STA VramQueue,X             ; F9CF
    STA PaletteBuffer,X         ; F9D2
    STA $0500,X                 ; F9D5
    STA LevelGrid,X             ; F9D8
    STA $0700,X                 ; F9DB
    INX                         ; F9DE
    BNE LF9CA                   ; F9DF
    LDA MenuArg2018             ; F9E1
    STA Reg2018_Shadow          ; F9E4
    LDA MenuArgChrBase          ; F9E6
    STA LaunchChrBase           ; F9E9
    LDA MenuArgSubGame          ; F9EB
    STA LaunchSubGame           ; F9EE
    LDA #$00                    ; F9F0
    STA SND_CHN                 ; F9F2
    LDA #<NMIAPPFun             ; F9F5
    STA NMIFunPtr               ; F9F7
    LDA #>NMIAPPFun             ; F9F9
    STA NMIFunPtrHi             ; F9FB
    LDA #<LFBAA                 ; F9FD
    STA IRQFunPtr               ; F9FF
    LDA #>LFBAA                 ; FA01
    STA IRQFunPtrHi             ; FA03
    LDA #$00                    ; FA05
    STA IRQEnable               ; FA07
    LDA #$FF                    ; FA09
    STA PortC000Val             ; FA0B
    LDA #$80                    ; FA0D
    STA PPUCTRL                 ; FA0F
    LDA #$1E                    ; FA12
    STA PPUMASK                 ; FA14
    CLI                         ; FA17
PM_L0:
    LDA NMIFlag                 ; FA18
    ORA #$80                    ; FA1A
    STA NMIFlag                 ; FA1C
    JSR ClrACTFun               ; FA1E
    JSR BiosKeyFun              ; FA21
    JSR AllEVTCVTFun            ; FA24
    JSR AllEVTPosiFun           ; FA27
    JSR RunStateMachine         ; FA2A
    JSR CheckHitsSlot0vs1to13   ; FA2D
    JSR CheckHitsSlot0vs14to19  ; FA30
    JSR CheckHitsSlots1to13vs14to19; FA33
    JSR PlayerRunFun            ; FA36
    LDA $9000                   ; FA39
    JSR AllEVTRunFunFrom1       ; FA3C
    JSR AllEVTActFunBanked      ; FA3F
    JSR ClearHitFlags           ; FA42
    JSR DrawObjects             ; FA45
    LDA NMIFlag                 ; FA48
    AND #$7F                    ; FA4A
    STA NMIFlag                 ; FA4C
    JSR WaitNMI                 ; FA4E
    JMP PM_L0                   ; FA51
AllEVTCVTFun:
; EVTCVTFun for each of the 26 objects with EVTConvert ($0A56) bit 7, program bank ($0C44) mapped first
    LDX #$00                    ; FA54
LFA56:
    LDA ObjConvert,X            ; FA56
    AND #$80                    ; FA59
    BEQ LFA68                   ; FA5B
    LDA ObjProBank,X            ; FA5D
    STA AddrA000Bank            ; FA60
    JSR MapRomA000              ; FA62
    JSR EVTCVTFun               ; FA65
LFA68:
    INX                         ; FA68
    CPX #$1A                    ; FA69
    BNE LFA56                   ; FA6B
    RTS                         ; FA6D
AllEVTPosiFun:
; EVTPosiFun for each of the 26 objects with EVTConvert bit 6
    LDX #$00                    ; FA6E
LFA70:
    LDA ObjConvert,X            ; FA70
    AND #$40                    ; FA73
    BEQ LFA7A                   ; FA75
    JSR EVTPosiFun              ; FA77
LFA7A:
    INX                         ; FA7A
    CPX #$1A                    ; FA7B
    BNE LFA70                   ; FA7D
    RTS                         ; FA7F
PlayerRunFun:
    LDX #$00                    ; FA80
LFA82:
    LDA ObjConvert,X            ; FA82
    AND #$40                    ; FA85
    BEQ LFA94                   ; FA87
    LDA ObjProBank,X            ; FA89
    STA AddrA000Bank            ; FA8C
    JSR MapRomA000              ; FA8E
    JSR EVTRunFun               ; FA91
LFA94:
    INX                         ; FA94
    CPX #$01                    ; FA95
    BNE LFA82                   ; FA97
    RTS                         ; FA99
AllEVTRunFunFrom1:
; EVTRunFun for objects 1-25 with EVTConvert bit 6, program bank mapped first
    LDX #$01                    ; FA9A
LFA9C:
    LDA ObjConvert,X            ; FA9C
    AND #$40                    ; FA9F
    BEQ LFAAE                   ; FAA1
    LDA ObjProBank,X            ; FAA3
    STA AddrA000Bank            ; FAA6
    JSR MapRomA000              ; FAA8
    JSR EVTRunFun               ; FAAB
LFAAE:
    INX                         ; FAAE
    CPX #$1A                    ; FAAF
    BNE LFA9C                   ; FAB1
    RTS                         ; FAB3
AllEVTActFunBanked:
    LDA NMIFlag                 ; FAB4
    AND #$F7                    ; FAB6
    STA NMIFlag                 ; FAB8
    LDX #$00                    ; FABA
LFABC:
    LDA ObjConvert,X            ; FABC
    AND #$40                    ; FABF
    BEQ LFACE                   ; FAC1
    LDA ObjProBank,X            ; FAC3
    STA AddrA000Bank            ; FAC6
    JSR MapRomA000              ; FAC8
    JSR EVTActFun               ; FACB
LFACE:
    INX                         ; FACE
    CPX #$1A                    ; FACF
    BNE LFABC                   ; FAD1
    RTS                         ; FAD3
; data region $28FAD4-$28FAD4 (unused): bank 147 $FAD4: opcode byte ($A2) of LDX #$00, the first instruction of the routine $FAD4-$FAF5 that nothing calls (LDX #$00, LDA $0A56,X, AND #$40, BEQ $FAF0, LDA $0A8A,X, AND #$80, BNE $FAF0, LDA $0868,X, ... BNE $FAD6, RTS), the rest of which is noted at $FAD5; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $FAD4 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $FAD3
    .byte $A2
; data region $28FAD5-$28FAF5 (unused): bank 147: library routine $FAD4 (its first byte is the line for $28FAD4): for each of the 26 objects with ObjConvert bit 6 and ObjMoveMask bit 7 clear, copy ObjYLo/ObjXLo into ObjDispY/ObjDispX; RTS at $FAF5; nothing calls it
    .byte $00,$BD,$56,$0A,$29,$40,$F0,$13,$BD,$8A,$0A,$29,$80,$D0,$0C,$BD
    .byte $68,$08,$9D,$EA,$08,$BD,$B6,$08,$9D,$04,$09,$E8,$E0,$1A,$D0,$E1
    .byte $60
NMI:
    PHP                         ; FAF6
    PHA                         ; FAF7
    TXA                         ; FAF8
    PHA                         ; FAF9
    TYA                         ; FAFA
    PHA                         ; FAFB
    JSR JmpNMIFunPtr            ; FAFC
    LDA Addr8000Bank            ; FAFF
    PHA                         ; FB01
    LDA #$00                    ; FB02
    STA Addr8000Bank            ; FB04
    JSR MapRom8000              ; FB06
    JSR UpdateSound             ; FB09
    PLA                         ; FB0C
    STA Addr8000Bank            ; FB0D
    JSR MapRom8000              ; FB0F
    PLA                         ; FB12
    TAY                         ; FB13
    PLA                         ; FB14
    TAX                         ; FB15
    PLA                         ; FB16
    PLP                         ; FB17
    RTI                         ; FB18
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FB19
; data region $28FB1C-$28FB1C (unused): bank 147: a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr); no branch or call reaches it
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FB1D
    LDA #$00                    ; FB20
    STA NmiClearedBytes         ; FB22
    STA NmiClearedBytes+1       ; FB24
    STA NmiClearedBytes+2       ; FB26
    JSR RestartIrqTimer         ; FB28
    LDA PPUCTRL_Shadow          ; FB2B
    AND #$7F                    ; FB2D
    STA PPUCTRL                 ; FB2F
    LDA PPUMASK_Shadow          ; FB32
    AND #$E7                    ; FB34
    STA PPUMASK                 ; FB36
    LDA NMIFlag                 ; FB39
    AND #$80                    ; FB3B
    BNE LFB70                   ; FB3D
    LDA FrameCounter            ; FB3F
    CLC                         ; FB41
    ADC #$01                    ; FB42
    STA FrameCounter            ; FB44
    LDA FrameCounterMid         ; FB46
    ADC #$00                    ; FB48
    STA FrameCounterMid         ; FB4A
    LDA FrameCounterHi          ; FB4C
    ADC #$00                    ; FB4E
    STA FrameCounterHi          ; FB50
    JSR WriteChrBanks           ; FB52
    JSR NmiVramBurst            ; FB55
    JSR UploadMapColumn         ; FB58
    JSR FlushVramQueue          ; FB5B
    JSR UploadPalette           ; FB5E
    LDA #$00                    ; FB61
    STA VT_DMACTRL              ; FB63
    LDA #$00                    ; FB66
    STA OAMADDR                 ; FB68
    LDA #$02                    ; FB6B
    STA OAMDMA                  ; FB6D
LFB70:
    LDA ScrollX                 ; FB70
    STA PPUSCROLL               ; FB72
    LDA ScrollY                 ; FB75
    STA PPUSCROLL               ; FB77
    LDA Reg4106_Shadow          ; FB7A
    STA VT_4106                 ; FB7C
    LDA Reg2010_Shadow          ; FB7F
    STA VT_GFXCTRL1             ; FB81
    LDA Reg2018_Shadow          ; FB84
    STA VT_CHR_VA18             ; FB86
    LDA PPUCTRL_Shadow          ; FB89
    ORA #$80                    ; FB8B
    STA PPUCTRL                 ; FB8D
    LDA PPUMASK_Shadow          ; FB90
    STA PPUMASK                 ; FB92
    RTS                         ; FB95
IRQ:
    PHP                         ; FB96
    PHA                         ; FB97
    TXA                         ; FB98
    PHA                         ; FB99
    TYA                         ; FB9A
    PHA                         ; FB9B
    JSR JmpIRQFunPtr            ; FB9C
    PLA                         ; FB9F
    TAY                         ; FBA0
    PLA                         ; FBA1
    TAX                         ; FBA2
    PLA                         ; FBA3
    PLP                         ; FBA4
    RTI                         ; FBA5
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FBA6
    .byte $60
LFBAA:
    LDY #$0A                    ; FBAA
LFBAC:
    DEY                         ; FBAC
    BNE LFBAC                   ; FBAD
    LDA #$00                    ; FBAF
    STA VT_TIMER_IRQOFF         ; FBB1
    LDA IrqPpuAddrHi            ; FBB4
    STA PPUADDR                 ; FBB6
    LDA IrqPpuAddrLo            ; FBB9
    STA PPUADDR                 ; FBBB
    LDA IrqScrollX              ; FBBE
    STA PPUSCROLL               ; FBC0
    LDA IrqScrollY              ; FBC3
    STA PPUSCROLL               ; FBC5
    LDA IrqPPUCTRL              ; FBC8
    STA PPUCTRL                 ; FBCA
    LDA IrqPPUMASK              ; FBCD
    STA PPUMASK                 ; FBCF
    RTS                         ; FBD2
LFBD3:
    .byte $00
LFBD4:
    .byte $00
LFBD5:
    .byte $00
LFBD6:
    .byte $00
LFBD7:
    .byte $00
LFBD8:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FBD9
    CLD                         ; FBDB
    SEI                         ; FBDC
    LDX #$FF                    ; FBDD
    TXS                         ; FBDF
    LDA #$00                    ; FBE0
    STA PPUCTRL                 ; FBE2
    STA PPUMASK                 ; FBE5
    STA PPUSCROLL               ; FBE8
    STA PPUSCROLL               ; FBEB
    STA VT_TIMER_IRQOFF         ; FBEE
    LDA #$00                    ; FBF1
    STA SND_CHN                 ; FBF3
    LDA #$C0                    ; FBF6
    STA JOY2                    ; FBF8
LFBFB:
    LDA PPUSTATUS               ; FBFB
    BMI LFBFB                   ; FBFE
LFC00:
    LDA PPUSTATUS               ; FC00
    BPL LFC00                   ; FC03
    LDA #$3F                    ; FC05
    STA PPUADDR                 ; FC07
    LDA #$00                    ; FC0A
    STA PPUADDR                 ; FC0C
    LDX #$00                    ; FC0F
LFC11:
    LDA #$0E                    ; FC11
    STA PPUDATA                 ; FC13
    INX                         ; FC16
    BNE LFC11                   ; FC17
    TYA                         ; FC19
    PHA                         ; FC1A
    LDA LFBD3,Y                 ; FC1B
    PHA                         ; FC1E
    LDA LFBD4,Y                 ; FC1F
    PHA                         ; FC22
    LDA LFBD5,Y                 ; FC23
    PHA                         ; FC26
    LDA LFBD6,Y                 ; FC27
    PHA                         ; FC2A
    LDA LFBD7,Y                 ; FC2B
    PHA                         ; FC2E
    LDA LFBD8,Y                 ; FC2F
    PHA                         ; FC32
    LDX #$00                    ; FC33
LFC35:
    LDA LFC47,X                 ; FC35
    STA ReturnStub,X            ; FC38
    INX                         ; FC3B
    TXA                         ; FC3C
    CLC                         ; FC3D
    ADC #$47                    ; FC3E
    CMP #$73                    ; FC40
    BNE LFC35                   ; FC42
    JMP ReturnStub              ; FC44
LFC47:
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $28FFFE-$28FFFF (table): bank 147: the IRQ/BRK vector ($FFFE -> IRQ $FB96), read by the CPU only when an IRQ or BRK happens, which no recording did
    .addr IRQ                   ; FFFE
