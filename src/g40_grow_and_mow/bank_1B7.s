; Grow and Mow -- bank $1B7, file $36E000-$36FFFF, CPU $E000-$FFFF
; code 5330 bytes, CPU data 87, graphics 0, untouched 5340
.segment "BANK_1B7"

; data region $36E000-$36E000 (unused): bank 1B7 $E000: bank ID byte, the bank's offset in the module in 4 KB units ($0E; bank 1B3 holds $06 at $A000 and 1B5 $0A at $8000); nothing reads it
    .byte $0E
; data region $36E001-$36E027 (unused): bank 1B7: five routines on a byte stack at $0600 indexed by $0D that decode cleanly, each ending RTS ($E001 init, $E006 push A, $E00F pop, $E017 push and $E020 pop through Y), the same bytes at the same addresses as the unread ones in Fun Moves ($0FF:$E001); no JSR/JMP or pointer to $E001-$E027 in the module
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
; data region $36E17A-$36E189 (unused): bank 1B7: SetStateMinor ($E17A), NextStateMinor ($E17D) and IncStateMinor ($E187), the kernel routines of docs/kernel.md, same bytes and addresses as in Fun Moves; nothing in Grow and Mow calls them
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
; data region $36E2FB-$36E2FC (code): code reachable from executed code but not decoded: BEQ fall-through at $E2CA
    STA PPUDATA                 ; E2FB
; data region $36E2FE-$36E369 (code): code reachable from executed code but not decoded: STA fall-through at $E2FB, reached by BEQ fall-through at $E2CA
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
    STA a:JumpTablePtr,Y        ; E473
    INY                         ; E476
    CPY #$05                    ; E477
    BNE LE452                   ; E479
    RTS                         ; E47B
LE47C:
; data region $36E47C-$36E485 (table): bank 1B7: low bytes ($E47C) and high bytes ($E481) of 10000, 1000, 100, 10, 1, read by the library routine at $E450 (LDA $E47C,Y / LDA $E481,Y, Y = 0-4), which itself never runs; same bytes and addresses as in Fun Moves
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $36E486-$36E658 (unused): bank 1B7: library routines $E486, $E49D, $E504 and $E5C5 that decode cleanly, each ending RTS, the same bytes at the same addresses as the unread ones in Fun Moves ($0FF:$E486, which describes them); no JSR/JMP or pointer to them in the module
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
; data region $36E659-$36E822 (unused): bank 1B7: table of 16 words $E679 + 32 * k read by the unused routine $E5C5 (LDA $E659,Y), and the first of the 16 rows of 32 bytes of 0/1 they point to ($E679-$E878); the same bytes as in Fun Moves ($0FF:$E659); $E823 is identified elsewhere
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
    .byte $01,$00,$01,$00,$01,$01,$00,$00,$01,$00
; data region $36E823-$36E823 (unused): bank 1B7 $E823: byte 10 of row 13 ($E819-$E838) of the 16 rows of 32 bytes of 0/1 at $E679-$E878, which are reached only through the word table $E659 (word 13 at $E673 = $E819); that table is read only by the kernel routine $E5C5, which nothing reaches (no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 1B0-1B7 gives $E5C5); the read flag in the log is only the discarded read of the page-crossing BEQ at $E8F4; the rows around it are noted at $E659 and $E824
    .byte $01
; data region $36E824-$36E878 (unused): bank 1B7: the rest of the rows of 0/1 at $E679-$E878 pointed to by the unused word table $E659 (see $36E659)
    .byte $01,$00,$00,$01,$01,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$00,$01,$01,$01,$01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00
    .byte $01,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$00,$00,$01,$01,$01,$00,$01,$00,$01,$01,$00,$00,$01,$00,$00
    .byte $01,$00,$00,$01,$01,$01,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01
; data region $36E879-$36E8E6 (unused): bank 1B7: library routines $E879, $E89D, $E8B4 and $E8CB that decode cleanly to RTS (object screen position from a table in another bank), called only by each other; the same bytes and addresses as in Fun Moves ($0FF:$E879); nothing else refers to $E879-$E8E6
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
    LDA EVTConvert,X            ; E93E
    AND #$80                    ; E941
    BEQ LE93D                   ; E943
    LDA EVTType,X               ; E945
    ASL A                       ; E948
    TAY                         ; E949
    LDA B1B3_A001,Y             ; E94A
    STA $02                     ; E94D
    LDA B1B3_A001+1,Y           ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    LDA B1B3_A100+1,Y           ; E956
    STA $02                     ; E959
    LDA B1B3_A100+2,Y           ; E95B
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
; data region $36EA15-$36EA15 (unused): bank 1B7: a lone RTS after the JMP ($0004) that ends EVTRunFun; no branch or call reaches it (Fun Moves $0FF:$EA26)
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
; data region $36EC60-$36EC66 (unused): bank 1B7: library routine $EC60 (JSR $EC48 / JSR $EC48 / RTS, clearing the Y acceleration twice), the same routine as $EC71 in Fun Moves; nothing calls it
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
; data region $36EC7F-$36EC7F (unused): bank 1B7 $EC7F: first byte (JSR opcode) of the routine at $EC7F (JSR $EC67 / JSR $EC67 / RTS), which calls $EC67 twice; nothing reaches it: it follows the RTS at $EC7E, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 1B0-1B7 gives $EC7F; the read flag in the log is only the discarded read after the RTS at $EC7E; the bytes after it are noted at $EC80
    .byte $20
; data region $36EC80-$36EC90 (unused): bank 1B7: the rest of library routine $EC7F (JSR StopObjectY twice / RTS, its first byte identified) and routine $EC86 (EVTXPosiL - $0AF0,X / RTS), decoding cleanly; nothing calls $EC7F, and $EC86 is called only by the routine at $EC9C (JSR $EC86, JSR $EC91, RTS), which nothing calls (no JSR/JMP operand or word gives $EC9C) (Fun Moves $0FF:$EC90)
    .byte $67,$EC,$20,$67,$EC,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40,$08
    .byte $60
UndoObjectMoveX:
; same code as UndoObjectMoveX in Leap: X position $0870,X -= the X step $0B20,X
    LDA EVTXPosiL,X             ; EC91
    SEC                         ; EC94
    SBC ObjStepXLo,X            ; EC95
    STA EVTXPosiL,X             ; EC98
    RTS                         ; EC9B
; data region $36EC9C-$36ECA2 (unused): bank 1B7 $EC9C-$ECA2: the kernel routine JSR $EC86 / JSR $EC91 / RTS (subtracts $0AF0,X and $0B20,X from the object position bytes), which nothing reaches: it follows the RTS at $EC9B, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 1B0-1B7 gives $EC9C, $EC9F or $ECA2; no recording reads or runs these bytes (no flags in the log)
    .byte $20,$86,$EC,$20,$91,$EC,$60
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
; data region $36ECF0-$36ECF0 (unused): bank 1B7 $ECF0: first byte (STA opcode) of the routine at $ECF0 (STA $04 / LDA #$00 / STA $05 / ASL $04 / ROL $05 / ASL $04 / ROL $05 / LDA $04 / CLC / STA $04 / LDA $05 / STA $05 / LDY #$00 / JSR $ECA3 ...), a kernel helper (A * 4 into $04/$05, then JSR $ECA3 with Y = 0); nothing reaches it: it follows the RTS at $ECEF, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 1B0-1B7 gives $ECF0; the read flag in the log is only the discarded read after the RTS at $ECEF; the bytes after it are noted at $ECF1
    .byte $85
; data region $36ECF1-$36ED0C (unused): bank 1B7: library routine $ECF0 (A * 4 into $04/$05, LDY #0, JSR SetObjectSpeed $ECA3, RTS; its first byte is identified as a copy); nothing calls it (Fun Moves $0FF:$ED01)
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$A3,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED0D
    STA $06                     ; ED0F
    LDA #$01                    ; ED11
    STA $07                     ; ED13
    JSR SpawnObject             ; ED15
    RTS                         ; ED18
SpawnObjectSlots1to13:
    LDA #$01                    ; ED19
    STA $06                     ; ED1B
    LDA #$0E                    ; ED1D
    STA $07                     ; ED1F
    JSR SpawnObject             ; ED21
    RTS                         ; ED24
SpawnObjectSlot14:
    LDA #$0E                    ; ED25
    STA $06                     ; ED27
    LDA #$0F                    ; ED29
    STA $07                     ; ED2B
    JSR SpawnObject             ; ED2D
    RTS                         ; ED30
; data region $36ED31-$36ED32 (unused): bank 1B7 $ED31-$ED32: the LDA #$0F that starts library routine $ED31 (slot range $06 = $07 = $0F, JSR SpawnObject $ED55 / RTS), like the SpawnObjectSlot routines around it; the rest of it is identified as a copy; nothing calls it
    .byte $A9,$0F,$85,$06,$A9,$0F,$85,$07,$20,$55,$ED,$60,$A9,$0F,$85,$06
    .byte $A9,$0F,$85,$07,$20,$55,$ED,$60
SpawnObjectSlot15:
    LDA #$0F                    ; ED49
    STA $06                     ; ED4B
    LDA #$10                    ; ED4D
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
    STA EVTAction,X             ; ED7A
    INY                         ; ED7D
    LDA ($04),Y                 ; ED7E
    STA ObjAnimSet,X            ; ED80
    INY                         ; ED83
    LDA ($04),Y                 ; ED84
    STA EVTAngle,X              ; ED86
    INY                         ; ED89
    LDA ($04),Y                 ; ED8A
    STA EVTYPosiL,X             ; ED8C
    INY                         ; ED8F
    LDA ($04),Y                 ; ED90
    STA ObjYHi,X                ; ED92
    INY                         ; ED95
    LDA ($04),Y                 ; ED96
    STA EVTXPosiL,X             ; ED98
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
    STA EVTPROBank,X            ; EDBC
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
    STA EVTParent,X             ; EDE2
    LDA #$80                    ; EDE5
    STA EVTConvert,X            ; EDE7
    RTS                         ; EDEA
CheckAnimationEnd:
; Z set when the object is on the last tick ($0938 + 1 = $0950) of the last frame ($0968 + 1 = $0980) of its animation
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
; data region $36EE00-$36EE12 (unused): bank 1B7: library routine $EE00 (OR of $0910-$0960,X / RTS), the same bytes as $EE11 in Fun Moves; nothing calls it
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
EmptyRoutine:
; a lone RTS, called before each spawn
    RTS                         ; EE13
; data region $36EE14-$36EE14 (unused): bank 1B7 $EE14: first byte (LDA opcode) of the routine at $EE14 (LDA $0840,X / STA $12 / LDA $0850,X / STA $13 / LDA $0870,X / STA $14 / LDA $0880,X / STA $15 / RTS), which copies the position of object X ($0840/$0850/$0870/$0880,X) to $12-$15; nothing reaches it: it follows the RTS at $EE13, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 1B0-1B7 gives $EE14; the read flag in the log is only the discarded read after the RTS at $EE13; the bytes after it are noted at $EE15
    .byte $BD
; data region $36EE15-$36EE28 (unused): bank 1B7: library routine $EE14 (copy $0840/$0850/$0870/$0880,X to $12-$15 / RTS, its first byte identified), decoding cleanly; nothing calls it
    .byte $40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD,$80
    .byte $08,$85,$15,$60
SetProbeAtVerticalEdge:
; probe point $12/$13 = object Y + top or bottom edge ($0B90/$0BC0 by $0920 bit 7) + A (signed); $14/$15 = object X
    STA $0F                     ; EE29
    AND #$80                    ; EE2B
    BEQ LEE31                   ; EE2D
    LDA #$FF                    ; EE2F
LEE31:
    STA $0E                     ; EE31
    LDA ObjFlags,X              ; EE33
    AND #$80                    ; EE36
    CMP #$80                    ; EE38
    LDA ObjHitBottom,X          ; EE3A
    BCC LEE42                   ; EE3D
    LDA ObjHitTop,X             ; EE3F
LEE42:
    CLC                         ; EE42
    ADC EVTYPosiL,X             ; EE43
    STA JumpTarget              ; EE46
    LDA ObjYHi,X                ; EE48
    ADC #$00                    ; EE4B
    STA JumpTarget+1            ; EE4D
    LDA JumpTarget              ; EE4F
    CLC                         ; EE51
    ADC $0F                     ; EE52
    STA JumpTarget              ; EE54
    LDA JumpTarget+1            ; EE56
    ADC $0E                     ; EE58
    STA JumpTarget+1            ; EE5A
    LDA EVTXPosiL,X             ; EE5C
    STA ProbeX                  ; EE5F
    LDA ObjXHi,X                ; EE61
    STA ProbeX+1                ; EE64
    RTS                         ; EE66
    LDA ObjFlags,X              ; EE67
    AND #$80                    ; EE6A
    CMP #$80                    ; EE6C
    LDA ObjHitTop,X             ; EE6E
    BCC LEE76                   ; EE71
    LDA ObjHitBottom,X          ; EE73
LEE76:
    STA $0F                     ; EE76
    LDA EVTYPosiL,X             ; EE78
    SEC                         ; EE7B
    SBC $0F                     ; EE7C
    STA JumpTarget              ; EE7E
    LDA ObjYHi,X                ; EE80
    SBC #$00                    ; EE83
    STA JumpTarget+1            ; EE85
    LDA EVTXPosiL,X             ; EE87
    STA ProbeX                  ; EE8A
    LDA ObjXHi,X                ; EE8C
    STA ProbeX+1                ; EE8F
    RTS                         ; EE91
; data region $36EE92-$36EE99 (unused): bank 1B7: the start of library routine $EE92 (hitbox centre of object X), which falls into decoded code; nothing calls it (Fun Moves $0FF:$EEA3)
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; EEB8
; data region $36EEB9-$36EEC0 (unused): bank 1B7: the start of library routine $EEB9 (the mirror of $EE92); nothing calls it (Fun Moves $0FF:$EECA)
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
SetProbeAtCornerAhead:
; probe Y at the top or bottom edge, probe X = object X + left or right edge offset (by $0920 bit 6)
    LDA ObjFlags,X              ; EEE4
    AND #$80                    ; EEE7
    CMP #$80                    ; EEE9
    LDA ObjHitBottom,X          ; EEEB
    BCC LEEF3                   ; EEEE
    LDA ObjHitTop,X             ; EEF0
LEEF3:
    CLC                         ; EEF3
    ADC EVTYPosiL,X             ; EEF4
    STA JumpTarget              ; EEF7
    LDA ObjYHi,X                ; EEF9
    ADC #$00                    ; EEFC
    STA JumpTarget+1            ; EEFE
    LDA ObjFlags,X              ; EF00
    AND #$40                    ; EF03
    CMP #$40                    ; EF05
    LDA ObjHitRight,X           ; EF07
    BCC LEF0F                   ; EF0A
    LDA ObjHitLeft,X            ; EF0C
LEF0F:
    CLC                         ; EF0F
    ADC EVTXPosiL,X             ; EF10
    STA ProbeX                  ; EF13
    LDA ObjXHi,X                ; EF15
    ADC #$00                    ; EF18
    STA ProbeX+1                ; EF1A
    RTS                         ; EF1C
SetProbeAtCornerBehind:
; probe Y at the top or bottom edge, probe X = object X - the other edge offset
    LDA ObjFlags,X              ; EF1D
    AND #$80                    ; EF20
    CMP #$80                    ; EF22
    LDA ObjHitBottom,X          ; EF24
    BCC LEF2C                   ; EF27
    LDA ObjHitTop,X             ; EF29
LEF2C:
    CLC                         ; EF2C
    ADC EVTYPosiL,X             ; EF2D
    STA JumpTarget              ; EF30
    LDA ObjYHi,X                ; EF32
    ADC #$00                    ; EF35
    STA JumpTarget+1            ; EF37
    LDA ObjFlags,X              ; EF39
    AND #$40                    ; EF3C
    CMP #$40                    ; EF3E
    LDA ObjHitLeft,X            ; EF40
    BCC LEF48                   ; EF43
    LDA ObjHitRight,X           ; EF45
LEF48:
    STA $0F                     ; EF48
    LDA EVTXPosiL,X             ; EF4A
    SEC                         ; EF4D
    SBC $0F                     ; EF4E
    STA ProbeX                  ; EF50
    LDA ObjXHi,X                ; EF52
    SBC #$00                    ; EF55
    STA ProbeX+1                ; EF57
    RTS                         ; EF59
    LDA ObjFlags,X              ; EF5A
    AND #$80                    ; EF5D
    CMP #$80                    ; EF5F
    LDA ObjHitTop,X             ; EF61
    BCC LEF69                   ; EF64
    LDA ObjHitBottom,X          ; EF66
LEF69:
    STA $0F                     ; EF69
    LDA EVTYPosiL,X             ; EF6B
    SEC                         ; EF6E
    SBC $0F                     ; EF6F
    STA JumpTarget              ; EF71
    LDA ObjYHi,X                ; EF73
    SBC #$00                    ; EF76
    STA JumpTarget+1            ; EF78
    LDA ObjFlags,X              ; EF7A
    AND #$40                    ; EF7D
    CMP #$40                    ; EF7F
    LDA ObjHitRight,X           ; EF81
    BCC LEF89                   ; EF84
    LDA ObjHitLeft,X            ; EF86
LEF89:
    CLC                         ; EF89
    ADC EVTXPosiL,X             ; EF8A
    STA ProbeX                  ; EF8D
    LDA ObjXHi,X                ; EF8F
    ADC #$00                    ; EF92
    STA ProbeX+1                ; EF94
    RTS                         ; EF96
    LDA ObjFlags,X              ; EF97
    AND #$80                    ; EF9A
    CMP #$80                    ; EF9C
    LDA ObjHitTop,X             ; EF9E
    BCC LEFA6                   ; EFA1
    LDA ObjHitBottom,X          ; EFA3
LEFA6:
    STA $0F                     ; EFA6
    LDA EVTYPosiL,X             ; EFA8
    SEC                         ; EFAB
    SBC $0F                     ; EFAC
    STA JumpTarget              ; EFAE
    LDA ObjYHi,X                ; EFB0
    SBC #$00                    ; EFB3
    STA JumpTarget+1            ; EFB5
    LDA ObjFlags,X              ; EFB7
    AND #$40                    ; EFBA
    CMP #$40                    ; EFBC
    LDA ObjHitLeft,X            ; EFBE
    BCC LEFC6                   ; EFC1
    LDA ObjHitRight,X           ; EFC3
LEFC6:
    STA $0F                     ; EFC6
    LDA EVTXPosiL,X             ; EFC8
    SEC                         ; EFCB
    SBC $0F                     ; EFCC
    STA ProbeX                  ; EFCE
    LDA ObjXHi,X                ; EFD0
    SBC #$00                    ; EFD3
    STA ProbeX+1                ; EFD5
    RTS                         ; EFD7
GetCollisionAtPoint:
; same code as GetCollisionAtPoint in Leap: $0E = 0, the attribute at $12-$15 from the object in $0BE0,X (carry set) or else from the map
; data region $36EFD8-$36EFE2 (unused): bank 1B7: library routine $EFD8 (LDA #0 / STA $0E / JSR $EFE5 / BCS / JSR $F0E3 / RTS: the map tile class under an object), called only by the never-run collision routines at $F14A-$F2B8 (JSRs at $F14F, $F168, $F18D, $F1B2, $F1D7, $F1FC, $F21F, $F231, $F28E, $F2A4; none of them ran or is called from run code) (Fun Moves $0FF:$EFE9)
    .byte $A9,$00,$85,$0E,$20,$E5,$EF,$B0,$03,$20,$E3,$F0,$60
GetLinkedObjectTileAtProbe:
; object linked in $0DD0,X ($FF none, needs $0AB8 & $30): if the probe is inside its box, $0E = its cell from the table at ($0B60/$0B78), carry set
    LDA ObjClearMark,X          ; EFE5
    CMP #$FF                    ; EFE8
    BNE LEFEE                   ; EFEA
    CLC                         ; EFEC
    RTS                         ; EFED
LEFEE:
    TAY                         ; EFEE
    LDA ObjHitClass,Y           ; EFEF
    AND #$30                    ; EFF2
    BNE LEFF8                   ; EFF4
    CLC                         ; EFF6
    RTS                         ; EFF7
LEFF8:
    LDA ObjFlags,Y              ; EFF8
    AND #$80                    ; EFFB
    CMP #$80                    ; EFFD
    LDA ObjHitBottom2,Y         ; EFFF
    BCC LF007                   ; F002
    LDA ObjHitTop2,Y            ; F004
LF007:
    CLC                         ; F007
    ADC EVTYPosiL,Y             ; F008
    CLC                         ; F00B
    SBC JumpTarget+1            ; F00C
    BCS LF012                   ; F00E
    CLC                         ; F010
    RTS                         ; F011
LF012:
    LDA ObjFlags,Y              ; F012
    AND #$80                    ; F015
    CMP #$80                    ; F017
    LDA ObjHitTop2,Y            ; F019
    BCC LF021                   ; F01C
    LDA ObjHitBottom2,Y         ; F01E
LF021:
    EOR #$FF                    ; F021
    CLC                         ; F023
    ADC #$01                    ; F024
    CLC                         ; F026
    ADC EVTYPosiL,Y             ; F027
    SEC                         ; F02A
    SBC JumpTarget+1            ; F02B
    BCC LF031                   ; F02D
    CLC                         ; F02F
    RTS                         ; F030
LF031:
    EOR #$FF                    ; F031
    CLC                         ; F033
    ADC #$01                    ; F034
    LSR A                       ; F036
    LSR A                       ; F037
    LSR A                       ; F038
    STA $07                     ; F039
    LDA ObjFlags,Y              ; F03B
    AND #$40                    ; F03E
    CMP #$40                    ; F040
    LDA ObjHitRight2,Y          ; F042
    BCC LF04A                   ; F045
    LDA ObjHitLeft2,Y           ; F047
LF04A:
    CLC                         ; F04A
    ADC EVTXPosiL,Y             ; F04B
    CLC                         ; F04E
    SBC JumpTarget              ; F04F
    BCS LF055                   ; F051
    CLC                         ; F053
    RTS                         ; F054
LF055:
    LDA ObjFlags,Y              ; F055
    AND #$40                    ; F058
    CMP #$40                    ; F05A
    LDA ObjHitLeft2,Y           ; F05C
    BCC LF064                   ; F05F
    LDA ObjHitBottom2,Y         ; F061
LF064:
    EOR #$FF                    ; F064
    CLC                         ; F066
    ADC #$01                    ; F067
    CLC                         ; F069
    ADC EVTXPosiL,Y             ; F06A
    SEC                         ; F06D
    SBC JumpTarget              ; F06E
    BCC LF074                   ; F070
    CLC                         ; F072
    RTS                         ; F073
LF074:
    EOR #$FF                    ; F074
    CLC                         ; F076
    ADC #$01                    ; F077
    LSR A                       ; F079
    LSR A                       ; F07A
    LSR A                       ; F07B
    STA $06                     ; F07C
    LDA ObjHitTop2,Y            ; F07E
    CLC                         ; F081
    ADC ObjHitBottom2,Y         ; F082
    LSR A                       ; F085
    LSR A                       ; F086
    LSR A                       ; F087
    STA $0F                     ; F088
    LDA ObjFlags,Y              ; F08A
    AND #$80                    ; F08D
    BEQ LF098                   ; F08F
    LDA $0F                     ; F091
    CLC                         ; F093
    SBC $07                     ; F094
    STA $07                     ; F096
LF098:
    LDA ObjHitLeft2,Y           ; F098
    CLC                         ; F09B
    ADC ObjHitRight2,Y          ; F09C
    LSR A                       ; F09F
    LSR A                       ; F0A0
    LSR A                       ; F0A1
    STA $0E                     ; F0A2
    LDA ObjFlags,Y              ; F0A4
    AND #$40                    ; F0A7
    BEQ LF0B2                   ; F0A9
    LDA $0E                     ; F0AB
    CLC                         ; F0AD
    SBC $06                     ; F0AE
    STA $06                     ; F0B0
LF0B2:
    LDA $07                     ; F0B2
    BEQ LF0C1                   ; F0B4
    LDA $06                     ; F0B6
    CLC                         ; F0B8
    ADC $0E                     ; F0B9
    STA $06                     ; F0BB
    DEC $07                     ; F0BD
    BNE LF0B2                   ; F0BF
LF0C1:
    LDA EVTPROBank,Y            ; F0C1
    STA Addr8000Bank            ; F0C4
    JSR MapRom8000              ; F0C6
    LDA ObjDataPtrLo,Y          ; F0C9
    STA $04                     ; F0CC
    LDA ObjDataPtrHi,Y          ; F0CE
    STA $05                     ; F0D1
    LDY $06                     ; F0D3
    LDA ($04),Y                 ; F0D5
    STA $0E                     ; F0D7
    LDA EVTPROBank,X            ; F0D9
    STA Addr8000Bank            ; F0DC
    JSR MapRom8000              ; F0DE
    SEC                         ; F0E1
    RTS                         ; F0E2
GetMapTileAtProbe:
; map bank $81; screen from the probe's high bytes ($6F wide, table ($78)), metatile from the screen, quarter from bit 3 of Y and X via ($7C) -> $0E
    LDA MapBank                 ; F0E3
    STA Addr8000Bank            ; F0E5
    JSR MapRom8000              ; F0E7
    LDA JumpTarget+1            ; F0EA
    STA $00                     ; F0EC
    LDA MapWidth                ; F0EE
    STA $01                     ; F0F0
    JSR Multiply8x8             ; F0F2
    LDA $02                     ; F0F5
    CLC                         ; F0F7
    ADC ProbeX+1                ; F0F8
    ASL A                       ; F0FA
    TAY                         ; F0FB
    LDA (MapHeaderWord78),Y     ; F0FC
    STA $04                     ; F0FE
    INY                         ; F100
    LDA (MapHeaderWord78),Y     ; F101
    STA $05                     ; F103
    LDA JumpTarget              ; F105
    AND #$F0                    ; F107
    STA $0F                     ; F109
    LDA ProbeX                  ; F10B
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
    LDA JumpTarget              ; F132
    AND #$08                    ; F134
    LSR A                       ; F136
    LSR A                       ; F137
    STA $0F                     ; F138
    LDA ProbeX                  ; F13A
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
; data region $36F14A-$36F169 (unused): bank 1B7: library routine $F14A (map tile class under the object by $EE29/$EFD8, then JumpTableA on it with its table at $F159: $F163, $F242, $F24C, $F24E, $F269) and the start of $F163; nothing calls $F14A (Fun Moves $0FF:$F15B)
    .byte $A9,$00,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$63
    .byte $F1,$42,$F2,$4C,$F2,$4E,$F2,$69,$F2,$A9,$F8,$20,$29,$EE,$20,$D8
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D
    .byte $40,$08,$BD,$50,$08,$69,$FF,$9D,$50,$08,$20
; data region $36F185-$36F18E (unused): bank 1B7: part of the unused map collision routines $F163-$F241 (snap the object 8 pixels up/down by the tile class); the other bytes are identified as copies (Fun Moves $0FF:$F196)
    .byte $4E,$F2,$60,$A9,$F8,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69
    .byte $FF,$9D,$50,$08,$20
; data region $36F1AA-$36F1B3 (unused): bank 1B7: part of the unused map collision routines $F163-$F241 (see $36F185)
    .byte $69,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $36F1CF-$36F1D8 (unused): bank 1B7: part of the unused map collision routines $F163-$F241 (see $36F185)
    .byte $42,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $36F1F4-$36F1FD (unused): bank 1B7: part of the unused map collision routines $F163-$F241 (see $36F185)
    .byte $4E,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $36F219-$36F23D (unused): bank 1B7: part of the unused map collision routines: $F1F7 (tile class 4 below) and $F21C (class 1 left or right), CLC/RTS at $F240; nothing calls them (Fun Moves $0FF:$F22A)
    .byte $69,$F2,$60,$20,$E4,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$42,$F2,$60,$20,$1D,$EF,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$42,$F2,$60,$18,$60
AlignToTileTop:
; object Y &= $F8; carry set
    LDA EVTYPosiL,X             ; F242
    AND #$F8                    ; F245
    STA EVTYPosiL,X             ; F247
    SEC                         ; F24A
    RTS                         ; F24B
    .byte $18,$60
    LDA EVTXPosiL,X             ; F24E
    AND #$07                    ; F251
    STA JumpTablePtr            ; F253
    LDA EVTYPosiL,X             ; F255
    AND #$F8                    ; F258
    STA JumpTablePtr+1          ; F25A
    LDA JumpTablePtr+1          ; F25C
    CLC                         ; F25E
    ADC #$07                    ; F25F
    SEC                         ; F261
    SBC JumpTablePtr            ; F262
    STA EVTYPosiL,X             ; F264
    SEC                         ; F267
    RTS                         ; F268
    LDA EVTXPosiL,X             ; F269
    AND #$07                    ; F26C
    STA JumpTablePtr            ; F26E
    LDA EVTYPosiL,X             ; F270
    AND #$F8                    ; F273
    STA JumpTablePtr+1          ; F275
    LDA JumpTablePtr+1          ; F277
    CLC                         ; F279
    ADC #$00                    ; F27A
    CLC                         ; F27C
    ADC JumpTablePtr            ; F27D
    STA EVTYPosiL,X             ; F27F
    SEC                         ; F282
    RTS                         ; F283
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F284
    CMP #$80                    ; F287
    BCS LF2A1                   ; F289
    JSR SetProbeAtCornerAhead   ; F28B
    JSR GetCollisionAtPoint     ; F28E
    LDA $0E                     ; F291
    AND #$07                    ; F293
    CMP #$02                    ; F295
    BNE LF2B7                   ; F297
    JSR UndoObjectMoveX         ; F299
    JSR StopObjectX             ; F29C
    SEC                         ; F29F
    RTS                         ; F2A0
LF2A1:
    JSR SetProbeAtCornerBehind  ; F2A1
    JSR GetCollisionAtPoint     ; F2A4
    LDA $0E                     ; F2A7
    AND #$07                    ; F2A9
    CMP #$02                    ; F2AB
    BNE LF2B7                   ; F2AD
    JSR UndoObjectMoveX         ; F2AF
    JSR StopObjectX             ; F2B2
    SEC                         ; F2B5
    RTS                         ; F2B6
LF2B7:
    CLC                         ; F2B7
    RTS                         ; F2B8
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F2B9
    AND #$01                    ; F2BB
    BEQ LF2D2                   ; F2BD
    LDA PadHeld                 ; F2BF
    AND #$FD                    ; F2C1
    ORA #$01                    ; F2C3
    STA PadHeld                 ; F2C5
    LDA EVTConvert,X            ; F2C7
    AND #$FD                    ; F2CA
    ORA #$01                    ; F2CC
    STA EVTConvert,X            ; F2CE
    RTS                         ; F2D1
LF2D2:
    LDA PadHeld                 ; F2D2
    AND #$02                    ; F2D4
    BEQ LF2EA                   ; F2D6
    LDA PadHeld                 ; F2D8
    AND #$FD                    ; F2DA
    ORA #$01                    ; F2DC
    STA PadHeld                 ; F2DE
    LDA EVTConvert,X            ; F2E0
    AND #$FE                    ; F2E3
    ORA #$02                    ; F2E5
    STA EVTConvert,X            ; F2E7
LF2EA:
    RTS                         ; F2EA
ApplyObjectFacing:
; same logic as ApplyObjectFacing in the shared engine: EVTConvert bit 0 clears the H-flip bits $40/$02 of $08C0, bit 1 sets them; the request bit is cleared
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F2EB
    AND #$01                    ; F2EE
    BEQ LF305                   ; F2F0
    LDA EVTConvert,X            ; F2F2
    AND #$FE                    ; F2F5
    STA EVTConvert,X            ; F2F7
    LDA ObjFlags,X              ; F2FA
    AND #$BF                    ; F2FD
    AND #$FD                    ; F2FF
    STA ObjFlags,X              ; F301
    RTS                         ; F304
LF305:
    LDA EVTConvert,X            ; F305
    AND #$02                    ; F308
    BEQ LF31E                   ; F30A
    LDA EVTConvert,X            ; F30C
    AND #$FD                    ; F30F
    STA EVTConvert,X            ; F311
    LDA ObjFlags,X              ; F314
    ORA #$40                    ; F317
    ORA #$02                    ; F319
    STA ObjFlags,X              ; F31B
LF31E:
    RTS                         ; F31E
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollRequest        ; F31F
    CMP #$80                    ; F321
    BNE LF342                   ; F323
    JSR StopObjectAtScreenEdge  ; F325
    LDA EVTConvert,X            ; F328
    AND #$40                    ; F32B
    BEQ LF342                   ; F32D
    JSR ClearStepYUnlessScrolling; F32F
    JSR ClearStepXUnlessScrolling; F332
    LDA ObjStepYLo,X            ; F335
    STA MapSpeedY               ; F338
    LDA ObjStepXLo,X            ; F33A
    STA MapSpeedX               ; F33D
    JSR NudgeScrollSpeedsToObject; F33F
LF342:
    RTS                         ; F342
StopObjectAtScreenEdge:
; by the sign of the X step $0B20: bottom-right point (GetHitboxBottomRight) at $F8 or more, or bottom-left point below 8 -> UndoObjectMoveX and StopObjectX; it compares $12, the point's Y, not its X $14
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F343
    CMP #$80                    ; F346
    BCS LF35A                   ; F348
    JSR SetProbeAtCornerAhead   ; F34A
    LDA JumpTarget              ; F34D
    CMP #$F8                    ; F34F
    BCC LF359                   ; F351
    JSR UndoObjectMoveX         ; F353
    JSR StopObjectX             ; F356
LF359:
    RTS                         ; F359
LF35A:
    LDA ObjStepXLo,X            ; F35A
    CMP #$80                    ; F35D
    BCC LF35A                   ; F35F
    JSR SetProbeAtCornerBehind  ; F361
    LDA JumpTarget              ; F364
    CMP #$08                    ; F366
    BCS LF370                   ; F368
    JSR UndoObjectMoveX         ; F36A
    JSR StopObjectX             ; F36D
LF370:
    RTS                         ; F370
ClearStepYUnlessScrolling:
; Y step $0AF0,X kept only when the screen can scroll that way ($80 bit 2 down / bit 3 up) and the object is past Y $78; else cleared (its caller then uses it as the scroll speed $7E)
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepYLo,X            ; F371
    CMP #$80                    ; F374
    BCS LF38B                   ; F376
    LDA MapScrollFlags          ; F378
    AND #$04                    ; F37A
    BEQ LF385                   ; F37C
    LDA EVTYPosiL,X             ; F37E
    CMP #$78                    ; F381
    BCS LF38B                   ; F383
LF385:
    LDA #$00                    ; F385
    STA ObjStepYLo,X            ; F387
    RTS                         ; F38A
LF38B:
    LDA ObjStepYLo,X            ; F38B
    CMP #$80                    ; F38E
    BCC LF3A6                   ; F390
    LDA MapScrollFlags          ; F392
    AND #$08                    ; F394
    BEQ LF3A1                   ; F396
    LDA EVTYPosiL,X             ; F398
    CMP #$78                    ; F39B
    BEQ LF3A6                   ; F39D
    BCC LF3A6                   ; F39F
LF3A1:
    LDA #$00                    ; F3A1
    STA ObjStepYLo,X            ; F3A3
LF3A6:
    RTS                         ; F3A6
ClearStepXUnlessScrolling:
; X step $0B20,X kept only when the screen can scroll that way ($80 bit 0 right / bit 1 left) and the object is past X $80; else cleared (its caller then uses it as the scroll speed $7F)
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F3A7
    CMP #$80                    ; F3AA
    BCS LF3C1                   ; F3AC
    LDA MapScrollFlags          ; F3AE
    AND #$01                    ; F3B0
    BEQ LF3BB                   ; F3B2
    LDA EVTXPosiL,X             ; F3B4
    CMP #$80                    ; F3B7
    BCS LF3C1                   ; F3B9
LF3BB:
    LDA #$00                    ; F3BB
    STA ObjStepXLo,X            ; F3BD
    RTS                         ; F3C0
LF3C1:
    LDA ObjStepXLo,X            ; F3C1
    CMP #$80                    ; F3C4
    BCC LF3DC                   ; F3C6
    LDA MapScrollFlags          ; F3C8
    AND #$02                    ; F3CA
    BEQ LF3D7                   ; F3CC
    LDA EVTXPosiL,X             ; F3CE
    CMP #$80                    ; F3D1
    BEQ LF3DC                   ; F3D3
    BCC LF3DC                   ; F3D5
LF3D7:
    LDA #$00                    ; F3D7
    STA ObjStepXLo,X            ; F3D9
LF3DC:
    RTS                         ; F3DC
NudgeScrollSpeedsToObject:
; scroll speeds $7E/$7F +1 or -1 while the object minus the speed is past Y $78 / X $80 and $80 allows that direction; the X increase tests $80 bit 2 (down) where bit 0 would be expected
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F3DD
    AND #$04                    ; F3DF
    BEQ LF3F6                   ; F3E1
    LDA EVTYPosiL,X             ; F3E3
    SEC                         ; F3E6
    SBC MapSpeedY               ; F3E7
    CMP #$78                    ; F3E9
    BEQ LF3F6                   ; F3EB
    BCC LF3F6                   ; F3ED
    LDA MapSpeedY               ; F3EF
    CLC                         ; F3F1
    ADC #$01                    ; F3F2
    STA MapSpeedY               ; F3F4
LF3F6:
    LDA MapScrollFlags          ; F3F6
    AND #$08                    ; F3F8
    BEQ LF40D                   ; F3FA
    LDA EVTYPosiL,X             ; F3FC
    SEC                         ; F3FF
    SBC MapSpeedY               ; F400
    CMP #$78                    ; F402
    BCS LF40D                   ; F404
    LDA MapSpeedY               ; F406
    SEC                         ; F408
    SBC #$01                    ; F409
    STA MapSpeedY               ; F40B
LF40D:
    LDA MapScrollFlags          ; F40D
    AND #$04                    ; F40F
    BEQ LF426                   ; F411
    LDA EVTXPosiL,X             ; F413
    SEC                         ; F416
    SBC MapSpeedX               ; F417
    CMP #$80                    ; F419
    BEQ LF426                   ; F41B
    BCC LF426                   ; F41D
    LDA MapSpeedX               ; F41F
    CLC                         ; F421
    ADC #$01                    ; F422
    STA MapSpeedX               ; F424
LF426:
    LDA MapScrollFlags          ; F426
    AND #$02                    ; F428
    BEQ LF43D                   ; F42A
    LDA EVTXPosiL,X             ; F42C
    SEC                         ; F42F
    SBC MapSpeedX               ; F430
    CMP #$80                    ; F432
    BCS LF43D                   ; F434
    LDA MapSpeedX               ; F436
    SEC                         ; F438
    SBC #$01                    ; F439
    STA MapSpeedX               ; F43B
LF43D:
    RTS                         ; F43D
; library code that never runs (static decode, see tools/libcode.py)
    JSR StopObjectX             ; F43E
    LDA PadHeld                 ; F441
    AND #$01                    ; F443
    BEQ LF459                   ; F445
    LDA #$00                    ; F447
    STA ObjSpeedXFrac,X         ; F449
    LDA #$01                    ; F44C
    STA ObjSpeedXLo,X           ; F44E
    LDA #$00                    ; F451
    STA ObjSpeedXHi,X           ; F453
    JSR ApplyObjectFacing       ; F456
LF459:
    RTS                         ; F459
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjSpeedYLo,X           ; F45A
    AND #$80                    ; F45D
    BEQ LF48A                   ; F45F
    LDA EVTYPosiL,X             ; F461
    SEC                         ; F464
    SBC #$18                    ; F465
    CMP #$08                    ; F467
    BCS LF474                   ; F469
    LDA #$00                    ; F46B
    STA ObjSpeedYLo,X           ; F46D
    STA ObjSpeedYHi,X           ; F470
    RTS                         ; F473
LF474:
    LDA PadHeld                 ; F474
    AND #$80                    ; F476
    BNE LF482                   ; F478
    LDA #$00                    ; F47A
    STA ObjSpeedYLo,X           ; F47C
    STA ObjSpeedYHi,X           ; F47F
LF482:
    RTS                         ; F482
; data region $36F483-$36F489 (unused): bank 1B7: the entry of a library routine at $F483 (LDA $0920,X / AND #$80 / BNE) that falls into decoded code at $F48A; nothing calls $F483 (Fun Moves $0FF:$F494)
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF48A:
    LDA ObjSpeedYLo,X           ; F48A
    CMP #$07                    ; F48D
    BCC LF496                   ; F48F
    LDA #$00                    ; F491
    STA ObjSpeedYFrac,X         ; F493
LF496:
    RTS                         ; F496
DrawObjects:
    LDA NMIFlag                 ; F497
    ORA #$20                    ; F499
    STA NMIFlag                 ; F49B
    LDX #$00                    ; F49D
    STX CurObjSlot              ; F49F
LF4A1:
    LDX CurObjSlot              ; F4A1
    LDA EVTConvert,X            ; F4A3
    AND #$C0                    ; F4A6
    BEQ LF4FB                   ; F4A8
    LDA ObjFrame,X              ; F4AA
    CMP #$FF                    ; F4AD
    BEQ LF4FB                   ; F4AF
    LDA EVTSpeed,X              ; F4B1
    AND #$80                    ; F4B4
    BNE LF4D8                   ; F4B6
    LDA EVTYPosiL,X             ; F4B8
    SEC                         ; F4BB
    SBC CameraY                 ; F4BC
    STA EVTDispY,X              ; F4BE
    LDA ObjYHi,X                ; F4C1
    SBC CameraY+1               ; F4C4
    BNE LF4FB                   ; F4C6
    LDA EVTXPosiL,X             ; F4C8
    SEC                         ; F4CB
    SBC CameraX                 ; F4CC
    STA EVTDispX,X              ; F4CE
    LDA ObjXHi,X                ; F4D1
    SBC CameraX+1               ; F4D4
    BNE LF4FB                   ; F4D6
LF4D8:
    LDA EVTDispY,X              ; F4D8
    STA SpawnY                  ; F4DB
    LDA EVTDispX,X              ; F4DE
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
    CPX #$10                    ; F500
    BNE LF4A1                   ; F502
    LDA NMIFlag                 ; F504
    AND #$DF                    ; F506
    STA NMIFlag                 ; F508
    RTS                         ; F50A
DrawObject:
    LDA ObjFrame,X              ; F50B
    ASL A                       ; F50E
    TAY                         ; F50F
    LDA B1B5_8001,Y             ; F510
    STA $04                     ; F513
    LDA B1B5_8001+1,Y           ; F515
    STA $05                     ; F518
    BCC LF526                   ; F51A
    LDA B1B5_8101,Y             ; F51C
    STA $04                     ; F51F
    LDA B1B5_8102,Y             ; F521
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
    ADC #$02                    ; F5A1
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
    ADC #$02                    ; F5B2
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
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16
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
; data region $36F7F7-$36F7FD (unused): bank 1B7: the fourth palette-block routine $F7F7 (Y = $30, X = $0C, JSR CopyPaletteBlock $F7FF; its RTS is identified), called only by $F7D2, which nothing calls; the rest of $F7D2-$F7FE is identified as copies (Fun Moves $0FF:$F7E3)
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
    STA Unused0500,X            ; F8CD
    STA LawnGrid,X              ; F8D0
    STA $0700,X                 ; F8D3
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
    LDA #<LFA99                 ; F8F5
    STA IRQFunPtr               ; F8F7
    LDA #>LFA99                 ; F8F9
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
    JSR PlayerRunFun            ; F928
    LDA $9000                   ; F92B
    JSR AllEVTRunFunFrom1       ; F92E
    JSR AllEVTActFunBanked      ; F931
    JSR DrawObjects             ; F934
    LDA NMIFlag                 ; F937
    AND #$7F                    ; F939
    STA NMIFlag                 ; F93B
    JSR WaitNMI                 ; F93D
    JMP PM_L0                   ; F940
AllEVTCVTFun:
    LDX #$00                    ; F943
LF945:
    LDA EVTConvert,X            ; F945
    AND #$80                    ; F948
    BEQ LF957                   ; F94A
    LDA EVTPROBank,X            ; F94C
    STA AddrA000Bank            ; F94F
    JSR MapRomA000              ; F951
    JSR EVTCVTFun               ; F954
LF957:
    INX                         ; F957
    CPX #$10                    ; F958
    BNE LF945                   ; F95A
    RTS                         ; F95C
AllEVTPosiFun:
    LDX #$00                    ; F95D
LF95F:
    LDA EVTConvert,X            ; F95F
    AND #$40                    ; F962
    BEQ LF969                   ; F964
    JSR EVTPosiFun              ; F966
LF969:
    INX                         ; F969
    CPX #$10                    ; F96A
    BNE LF95F                   ; F96C
    RTS                         ; F96E
PlayerRunFun:
    LDX #$00                    ; F96F
LF971:
    LDA EVTConvert,X            ; F971
    AND #$40                    ; F974
    BEQ LF983                   ; F976
    LDA EVTPROBank,X            ; F978
    STA AddrA000Bank            ; F97B
    JSR MapRomA000              ; F97D
    JSR EVTRunFun               ; F980
LF983:
    INX                         ; F983
    CPX #$01                    ; F984
    BNE LF971                   ; F986
    RTS                         ; F988
AllEVTRunFunFrom1:
    LDX #$01                    ; F989
LF98B:
    LDA EVTConvert,X            ; F98B
    AND #$40                    ; F98E
    BEQ LF99D                   ; F990
    LDA EVTPROBank,X            ; F992
    STA AddrA000Bank            ; F995
    JSR MapRomA000              ; F997
    JSR EVTRunFun               ; F99A
LF99D:
    INX                         ; F99D
    CPX #$10                    ; F99E
    BNE LF98B                   ; F9A0
    RTS                         ; F9A2
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9A3
    AND #$F7                    ; F9A5
    STA NMIFlag                 ; F9A7
    LDX #$00                    ; F9A9
LF9AB:
    LDA EVTConvert,X            ; F9AB
    AND #$40                    ; F9AE
    BEQ LF9BD                   ; F9B0
    LDA EVTPROBank,X            ; F9B2
    STA AddrA000Bank            ; F9B5
    JSR MapRomA000              ; F9B7
    JSR EVTActFun               ; F9BA
LF9BD:
    INX                         ; F9BD
    CPX #$10                    ; F9BE
    BNE LF9AB                   ; F9C0
    RTS                         ; F9C2
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F9C3
LF9C5:
    LDA EVTConvert,X            ; F9C5
    AND #$40                    ; F9C8
    BEQ LF9DF                   ; F9CA
    LDA EVTSpeed,X              ; F9CC
    AND #$80                    ; F9CF
    BNE LF9DF                   ; F9D1
    LDA EVTYPosiL,X             ; F9D3
    STA EVTDispY,X              ; F9D6
    LDA EVTXPosiL,X             ; F9D9
    STA EVTDispX,X              ; F9DC
LF9DF:
    INX                         ; F9DF
    CPX #$10                    ; F9E0
    BNE LF9C5                   ; F9E2
    RTS                         ; F9E4
NMI:
    PHP                         ; F9E5
    PHA                         ; F9E6
    TXA                         ; F9E7
    PHA                         ; F9E8
    TYA                         ; F9E9
    PHA                         ; F9EA
    JSR JmpNMIFunPtr            ; F9EB
    LDA Addr8000Bank            ; F9EE
    PHA                         ; F9F0
    LDA #$0A                    ; F9F1
    STA Addr8000Bank            ; F9F3
    JSR MapRom8000              ; F9F5
    JSR UpdateSound             ; F9F8
    PLA                         ; F9FB
    STA Addr8000Bank            ; F9FC
    JSR MapRom8000              ; F9FE
    PLA                         ; FA01
    TAY                         ; FA02
    PLA                         ; FA03
    TAX                         ; FA04
    PLA                         ; FA05
    PLP                         ; FA06
    RTI                         ; FA07
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA08
; data region $36FA0B-$36FA0B (unused): bank 1B7: a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr); no branch or call reaches it
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA0C
    LDA #$00                    ; FA0F
    STA NmiClearedBytes         ; FA11
    STA NmiClearedBytes+1       ; FA13
    STA NmiClearedBytes+2       ; FA15
    JSR RestartIrqTimer         ; FA17
    LDA PPUCTRL_Shadow          ; FA1A
    AND #$7F                    ; FA1C
    STA PPUCTRL                 ; FA1E
    LDA PPUMASK_Shadow          ; FA21
    AND #$E7                    ; FA23
    STA PPUMASK                 ; FA25
    LDA NMIFlag                 ; FA28
    AND #$80                    ; FA2A
    BNE LFA5F                   ; FA2C
    LDA FrameCounter            ; FA2E
    CLC                         ; FA30
    ADC #$01                    ; FA31
    STA FrameCounter            ; FA33
    LDA FrameCounterMid         ; FA35
    ADC #$00                    ; FA37
    STA FrameCounterMid         ; FA39
    LDA FrameCounterHi          ; FA3B
    ADC #$00                    ; FA3D
    STA FrameCounterHi          ; FA3F
    JSR WriteChrBanks           ; FA41
    JSR NmiVramBurst            ; FA44
    JSR NmiVramBurstColumn      ; FA47
    JSR FlushVramQueue          ; FA4A
    JSR UploadPalette           ; FA4D
    LDA #$00                    ; FA50
    STA VT_DMACTRL              ; FA52
    LDA #$00                    ; FA55
    STA OAMADDR                 ; FA57
    LDA #$02                    ; FA5A
    STA OAMDMA                  ; FA5C
LFA5F:
    LDA ScrollX                 ; FA5F
    STA PPUSCROLL               ; FA61
    LDA ScrollY                 ; FA64
    STA PPUSCROLL               ; FA66
    LDA Reg4106_Shadow          ; FA69
    STA VT_4106                 ; FA6B
    LDA Reg2010_Shadow          ; FA6E
    STA VT_GFXCTRL1             ; FA70
    LDA Reg2018_Shadow          ; FA73
    STA VT_CHR_VA18             ; FA75
    LDA PPUCTRL_Shadow          ; FA78
    ORA #$80                    ; FA7A
    STA PPUCTRL                 ; FA7C
    LDA PPUMASK_Shadow          ; FA7F
    STA PPUMASK                 ; FA81
    RTS                         ; FA84
IRQ:
    PHP                         ; FA85
    PHA                         ; FA86
    TXA                         ; FA87
    PHA                         ; FA88
    TYA                         ; FA89
    PHA                         ; FA8A
    JSR JmpIRQFunPtr            ; FA8B
    PLA                         ; FA8E
    TAY                         ; FA8F
    PLA                         ; FA90
    TAX                         ; FA91
    PLA                         ; FA92
    PLP                         ; FA93
    RTI                         ; FA94
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FA95
    .byte $60
LFA99:
    LDY #$0A                    ; FA99
LFA9B:
    DEY                         ; FA9B
    BNE LFA9B                   ; FA9C
    LDA #$00                    ; FA9E
    STA VT_TIMER_IRQOFF         ; FAA0
    LDA IrqPpuAddrHi            ; FAA3
    STA PPUADDR                 ; FAA5
    LDA IrqPpuAddrLo            ; FAA8
    STA PPUADDR                 ; FAAA
    LDA IrqScrollX              ; FAAD
    STA PPUSCROLL               ; FAAF
    LDA IrqScrollY              ; FAB2
    STA PPUSCROLL               ; FAB4
    LDA IrqPPUCTRL              ; FAB7
    STA PPUCTRL                 ; FAB9
    LDA IrqPPUMASK              ; FABC
    STA PPUMASK                 ; FABE
    RTS                         ; FAC1
LFAC2:
; data region $36FAC2-$36FAC7 (table): six launch bytes pushed before the return-to-menu stub (LDA $FAC2,Y ... with Y = $00 set at $FAC8)
    .byte $00
LFAC3:
    .byte $00
LFAC4:
    .byte $00
LFAC5:
    .byte $00
LFAC6:
    .byte $00
LFAC7:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAC8
    CLD                         ; FACA
    SEI                         ; FACB
    LDX #$FF                    ; FACC
    TXS                         ; FACE
    LDA #$00                    ; FACF
    STA PPUCTRL                 ; FAD1
    STA PPUMASK                 ; FAD4
    STA PPUSCROLL               ; FAD7
    STA PPUSCROLL               ; FADA
    STA VT_TIMER_IRQOFF         ; FADD
    LDA #$00                    ; FAE0
    STA SND_CHN                 ; FAE2
    LDA #$C0                    ; FAE5
    STA JOY2                    ; FAE7
LFAEA:
    LDA PPUSTATUS               ; FAEA
    BMI LFAEA                   ; FAED
LFAEF:
    LDA PPUSTATUS               ; FAEF
    BPL LFAEF                   ; FAF2
    LDA #$3F                    ; FAF4
    STA PPUADDR                 ; FAF6
    LDA #$00                    ; FAF9
    STA PPUADDR                 ; FAFB
    LDX #$00                    ; FAFE
LFB00:
    LDA #$0E                    ; FB00
    STA PPUDATA                 ; FB02
    INX                         ; FB05
    BNE LFB00                   ; FB06
    TYA                         ; FB08
    PHA                         ; FB09
    LDA LFAC2,Y                 ; FB0A
    PHA                         ; FB0D
    LDA LFAC3,Y                 ; FB0E
    PHA                         ; FB11
    LDA LFAC4,Y                 ; FB12
    PHA                         ; FB15
    LDA LFAC5,Y                 ; FB16
    PHA                         ; FB19
    LDA LFAC6,Y                 ; FB1A
    PHA                         ; FB1D
    LDA LFAC7,Y                 ; FB1E
    PHA                         ; FB21
    LDX #$00                    ; FB22
LFB24:
    LDA LFB36,X                 ; FB24
    STA ReturnStub,X            ; FB27
    INX                         ; FB2A
    TXA                         ; FB2B
    CLC                         ; FB2C
    ADC #$36                    ; FB2D
    CMP #$62                    ; FB2F
    BNE LFB24                   ; FB31
    JMP ReturnStub              ; FB33
LFB36:
; data region $36FB36-$36FB61 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $FB22 (X = 0 to $2B, LDA $FB36,X) and run there by JMP $0100
    PLA                         ; FB36
    STA VT_OUTERBANK            ; FB37
    PLA                         ; FB3A
    STA VT_PRG_SIZE             ; FB3B
    PLA                         ; FB3E
    STA VT_PRG_MIDDLE           ; FB3F
    SEC                         ; FB42
    SBC #$02                    ; FB43
    STA VT_PRG_C000             ; FB45
    SEC                         ; FB48
    SBC #$01                    ; FB49
    STA VT_PRG_A000             ; FB4B
    SEC                         ; FB4E
    SBC #$01                    ; FB4F
    STA VT_PRG_8000             ; FB51
    PLA                         ; FB54
    STA VT_CHR_MASK             ; FB55
    PLA                         ; FB58
    STA VT_CHR_VA18             ; FB59
    LDX #$FF                    ; FB5C
    TXS                         ; FB5E
    JMP (LFFFC)                 ; FB5F
    .incbin "baserom.bin", $36FB62, $0498   ; never accessed in recorded play
    .addr NMI                   ; FFFA
LFFFC:
    .addr ProMain               ; FFFC
; data region $36FFFE-$36FFFF (table): bank 1B7: the IRQ/BRK vector ($FFFE -> IRQ $FA85), read by the CPU only when an IRQ or BRK happens, which no recording did
    .addr IRQ                   ; FFFE
