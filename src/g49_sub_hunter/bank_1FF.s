; Sub Hunter -- bank $1FF, file $3FE000-$3FFFFF, CPU $E000-$FFFF
; code 5046 bytes, CPU data 33, graphics 0, untouched 5633
.segment "BANK_1FF"

; data region $3FE000-$3FE000 (unused): bank 1FF $E000: bank ID byte ($0E, the number the game would store in Addr8000Bank for this bank; see $3F6000); nothing reads it
    .byte $0E
; data region $3FE001-$3FE027 (unused): bank 1FF $E001-$E027: five kernel routines for a software stack at $0600 with pointer $0D (init $0D = $FF; push A with X; pull with X; push with Y; pull with Y), each ending RTS; nothing calls them; the same bytes start the fixed bank of most games and never run in any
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
; data region $3FE17A-$3FE189 (unused): bank 1FF $E17A-$E189: the kernel's SetStateMinor (STA $2E / RTS), NextStateMinor ($E17D: next multiple of $10) and IncStateMinor ($E187: INC $2E / RTS), names as in tools/symbols.py; nothing in Sub Hunter calls them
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
    STA a:HitHalfWidth,Y        ; E473
    INY                         ; E476
    CPY #$05                    ; E477
    BNE LE452                   ; E479
    RTS                         ; E47B
LE47C:
; data region $3FE47C-$3FE485 (table): bank 1FF: place values 10000, 1000, 100, 10, 1 for Divide32by16, low bytes at $E47C and high bytes at $E481, read by LDA $E47C,Y / LDA $E481,Y at $E460/$E465 with Y = 0-4 (CPY #$05 at $E477)
    .byte $10,$E8,$64,$0A,$01
LE481:
    .byte $27,$03,$00,$00,$00
; data region $3FE486-$3FE658 (unused): bank 1FF $E486-$E658: four library routines nothing calls ($E486 adds $0E/$0F to the word $0514+2*$0502; $E49D inserts $00/$01 into the sorted word list $0516-$0521; $E504 updates $0528-$052B and $18 from $0543-$0546 and $0B20; $E5C5 fills $7900/$7B00 rows through the table at $E659); decode cleanly to RTS; the same bytes are in Leap, Fun Moves, Free Throws and others, never run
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
; data region $3FE659-$3FE678 (unused): bank 1FF $E659-$E678: 16 words $E679-$E859 read only by the unused routine at $E5C5 (LDA $E659,Y with Y = 2 x ($053B AND $0F))
    .byte $79,$E6,$99,$E6,$B9,$E6,$D9,$E6,$F9,$E6,$19,$E7,$39,$E7,$59,$E7
    .byte $79,$E7,$99,$E7,$B9,$E7,$D9,$E7,$F9,$E7,$19,$E8,$39,$E8,$59,$E8
; data region $3FE679-$3FE878 (unused): bank 1FF $E679-$E878: the 16 patterns of 32 bytes (values 0 and 1) that the words at $E659 point to, read only by the unused routine at $E5C5 (LDA ($02),Y)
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
; data region $3FE879-$3FE8E6 (unused): bank 1FF $E879-$E8E6: four library routines nothing calls ($E879, $E89D, $E8B4 and $E8CB, which maps the bank in $01's high nibble + $20 and reads ($00)); decode cleanly to RTS; the same bytes are in Leap, Fun Moves, Free Throws, Grow and Mow, Surf's Up and Lawn Gems, never run
    .byte $BD,$80,$08,$0A,$BD,$70,$08,$5D,$80,$08,$69,$00,$85,$01,$BD,$40
    .byte $08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$5D,$80,$08,$18,$69,$80
    .byte $9D,$A0,$08,$60,$BD,$90,$08,$38,$E9,$70,$4A,$18,$6D,$2E,$05,$A8
    .byte $BD,$A0,$08,$38,$F9,$00,$79,$9D,$A0,$08,$60,$A9,$48,$85,$01,$BD
    .byte $40,$08,$38,$ED,$34,$05,$85,$00,$20,$CB,$E8,$18,$69,$68,$9D,$90
    .byte $08,$60,$A5,$01,$4A,$4A,$4A,$4A,$18,$69,$20,$85,$30,$20,$8A,$E1
    .byte $A5,$01,$29,$0F,$18,$69,$80,$85,$01,$A0,$00,$B1,$00,$60
; data region $3FE8E7-$3FE8FD (unused): bank 1FF $E8E7-$E8FD: head of the kernel's HandlePause (dummy LDA $8000, Start sets $3F = $FF; the rest from $E8FE is decoded); nothing calls $E8E7
    .byte $AD,$00,$80,$A5,$3F,$F0,$05,$C9,$FF,$D0,$0C,$60,$A5,$34,$29,$10
    .byte $F0,$27,$A9,$FF,$85,$3F,$60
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
    LDA EVTConvert,X            ; E93B
    AND #$80                    ; E93E
    BEQ LE93A                   ; E940
    LDA EVTType,X               ; E942
    ASL A                       ; E945
    TAY                         ; E946
    LDA B1FD_A001,Y             ; E947
    STA $02                     ; E94A
    LDA B1FD_A001+1,Y           ; E94C
    STA $03                     ; E94F
    BCC LE95D                   ; E951
    LDA B1FD_A0FF+2,Y           ; E953
    STA $02                     ; E956
    LDA B1FD_A102,Y             ; E958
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
    LDA EVTAction,X             ; E98B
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
    LDA EVTConvert,X            ; E9BC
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
    LDA EVTConvert,X            ; E9DA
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
    STA EVTConvert,X            ; E9FC
    LDA #$FF                    ; E9FF
    STA ObjFrame,X              ; EA01
    RTS                         ; EA04
EVTRunFun:
    LDA ObjHandlerLo,X          ; EA05
    STA $04                     ; EA08
    LDA ObjHandlerHi,X          ; EA0A
    STA $05                     ; EA0D
    JMP ($0004)                 ; EA0F
; data region $3FEA12-$3FEA12 (unused): bank 1FF $EA12: RTS after JMP ($0004) at $EA0F; no branch or jump reaches it
    .byte $60
ClearObject:
    LDA #$FF                    ; EA13
    STA EVTType,X               ; EA15
    LDA #$FF                    ; EA18
    STA ObjClearMark,X          ; EA1A
    LDA #$FF                    ; EA1D
    STA ObjFrame,X              ; EA1F
    LDA #$00                    ; EA22
    STA ObjHitClass,X           ; EA24
    LDA #$00                    ; EA27
    STA ObjHitBy,X              ; EA29
    LDA #$00                    ; EA2C
    STA EVTSpeed,X              ; EA2E
    LDA #$00                    ; EA31
    STA ObjAnimSet,X            ; EA33
    LDA #$00                    ; EA36
    STA ObjHitTop,X             ; EA38
    LDA #$00                    ; EA3B
    STA ObjHitLeft,X            ; EA3D
    LDA #$00                    ; EA40
    STA ObjHitBottom,X          ; EA42
    LDA #$00                    ; EA45
    STA ObjHitRight,X           ; EA47
    LDA #$00                    ; EA4A
    STA EVTConvert,X            ; EA4C
    RTS                         ; EA4F
EVTActFun:
    LDA ObjAnimListLo,X         ; EA50
    STA $04                     ; EA53
    LDA ObjAnimListHi,X         ; EA55
    STA $05                     ; EA58
    LDA ObjAnimFrame,X          ; EA5A
    TAY                         ; EA5D
    LDA ($04),Y                 ; EA5E
    CMP ObjFrame,X              ; EA60
    BEQ LEA8C                   ; EA63
    LDA ObjSpriteAttr,X         ; EA65
    AND #$08                    ; EA68
    BEQ LEA73                   ; EA6A
    LDA ObjFrame,X              ; EA6C
    CMP #$FF                    ; EA6F
    BNE LEA87                   ; EA71
LEA73:
    LDA NMIFlag                 ; EA73
    AND #$08                    ; EA75
    BNE LEA8C                   ; EA77
    LDA NMIFlag                 ; EA79
    ORA #$08                    ; EA7B
    STA NMIFlag                 ; EA7D
    LDA ObjHitClass,X           ; EA7F
    ORA #$80                    ; EA82
    STA ObjHitClass,X           ; EA84
LEA87:
    LDA ($04),Y                 ; EA87
    STA ObjFrame,X              ; EA89
LEA8C:
    LDA EVTConvert,X            ; EA8C
    AND #$10                    ; EA8F
    BNE LEAB3                   ; EA91
    LDA ObjAnimTick,X           ; EA93
    CLC                         ; EA96
    ADC #$01                    ; EA97
    CMP ObjAnimTicks,X          ; EA99
    BCC LEAB0                   ; EA9C
    LDA ObjAnimFrame,X          ; EA9E
    CLC                         ; EAA1
    ADC #$01                    ; EAA2
    CMP ObjAnimFrames,X         ; EAA4
    BCC LEAAB                   ; EAA7
    LDA #$00                    ; EAA9
LEAAB:
    STA ObjAnimFrame,X          ; EAAB
    LDA #$00                    ; EAAE
LEAB0:
    STA ObjAnimTick,X           ; EAB0
LEAB3:
    RTS                         ; EAB3
EVTPosiFun:
    LDA EVTConvert,X            ; EAB4
    AND #$20                    ; EAB7
    BNE LEACA                   ; EAB9
    LDA EVTSpeed,X              ; EABB
    AND #$7F                    ; EABE
    AND FrameCounter            ; EAC0
    BNE LEACA                   ; EAC2
    JSR MoveObjectY             ; EAC4
    JSR MoveObjectX             ; EAC7
LEACA:
    RTS                         ; EACA
MoveObjectY:
    LDA ObjFlags,X              ; EACB
    AND #$10                    ; EACE
    BNE LEB38                   ; EAD0
    LDA ObjAccelYFrac,X         ; EAD2
    CLC                         ; EAD5
    ADC ObjSpeedYFrac,X         ; EAD6
    STA ObjSpeedYFrac,X         ; EAD9
    LDA ObjSpeedYLo,X           ; EADC
    ADC ObjAccelYLo,X           ; EADF
    STA ObjSpeedYLo,X           ; EAE2
    LDA ObjSpeedYHi,X           ; EAE5
    ADC ObjAccelYHi,X           ; EAE8
    STA ObjSpeedYHi,X           ; EAEB
    LDA ObjYFrac,X              ; EAEE
    CLC                         ; EAF1
    ADC ObjSpeedYFrac,X         ; EAF2
    STA ObjYFrac,X              ; EAF5
    LDA ObjSpeedYLo,X           ; EAF8
    ADC #$00                    ; EAFB
    STA ObjStepYLo,X            ; EAFD
    LDA ObjSpeedYHi,X           ; EB00
    ADC #$00                    ; EB03
    STA ObjStepYHi,X            ; EB05
    LDA ObjFlags,X              ; EB08
    AND #$04                    ; EB0B
    BEQ LEB24                   ; EB0D
    LDA ObjStepYLo,X            ; EB0F
    EOR #$FF                    ; EB12
    CLC                         ; EB14
    ADC #$01                    ; EB15
    STA ObjStepYLo,X            ; EB17
    LDA ObjStepYHi,X            ; EB1A
    EOR #$FF                    ; EB1D
    ADC #$00                    ; EB1F
    STA ObjStepYHi,X            ; EB21
LEB24:
    LDA EVTYPosiL,X             ; EB24
    CLC                         ; EB27
    ADC ObjStepYLo,X            ; EB28
    STA EVTYPosiL,X             ; EB2B
    LDA ObjYHi,X                ; EB2E
    ADC ObjStepYHi,X            ; EB31
    STA ObjYHi,X                ; EB34
    RTS                         ; EB37
LEB38:
    LDA ObjYFrac,X              ; EB38
    CLC                         ; EB3B
    ADC ObjSpeedYFrac,X         ; EB3C
    STA ObjYFrac,X              ; EB3F
    LDA ObjSpeedYLo,X           ; EB42
    ADC #$00                    ; EB45
    STA ObjStepYLo,X            ; EB47
    STA ObjSpeedYLo,X           ; EB4A
    LDA ObjSpeedYHi,X           ; EB4D
    ADC #$00                    ; EB50
    STA ObjStepYHi,X            ; EB52
    STA ObjSpeedYHi,X           ; EB55
    LDA ObjFlags,X              ; EB58
    AND #$04                    ; EB5B
    BEQ LEB74                   ; EB5D
    LDA ObjStepYLo,X            ; EB5F
    EOR #$FF                    ; EB62
    CLC                         ; EB64
    ADC #$01                    ; EB65
    STA ObjStepYLo,X            ; EB67
    LDA ObjStepYHi,X            ; EB6A
    EOR #$FF                    ; EB6D
    ADC #$00                    ; EB6F
    STA ObjStepYHi,X            ; EB71
LEB74:
    LDA EVTYPosiL,X             ; EB74
    CLC                         ; EB77
    ADC ObjStepYLo,X            ; EB78
    STA EVTYPosiL,X             ; EB7B
    LDA ObjYHi,X                ; EB7E
    ADC ObjStepYHi,X            ; EB81
    STA ObjYHi,X                ; EB84
    RTS                         ; EB87
MoveObjectX:
    LDA ObjFlags,X              ; EB88
    AND #$08                    ; EB8B
    BNE LEBF5                   ; EB8D
    LDA ObjAccelXFrac,X         ; EB8F
    CLC                         ; EB92
    ADC ObjSpeedXFrac,X         ; EB93
    STA ObjSpeedXFrac,X         ; EB96
    LDA ObjSpeedXLo,X           ; EB99
    ADC ObjAccelXLo,X           ; EB9C
    STA ObjSpeedXLo,X           ; EB9F
    LDA ObjSpeedXHi,X           ; EBA2
    ADC ObjAccelXHi,X           ; EBA5
    STA ObjSpeedXHi,X           ; EBA8
    LDA ObjXFrac,X              ; EBAB
    CLC                         ; EBAE
    ADC ObjSpeedXFrac,X         ; EBAF
    STA ObjXFrac,X              ; EBB2
    LDA ObjSpeedXLo,X           ; EBB5
    ADC #$00                    ; EBB8
    STA ObjStepXLo,X            ; EBBA
    LDA ObjSpeedXHi,X           ; EBBD
    ADC #$00                    ; EBC0
    STA ObjStepXHi,X            ; EBC2
    LDA ObjFlags,X              ; EBC5
    AND #$02                    ; EBC8
    BEQ LEBE1                   ; EBCA
    LDA ObjStepXLo,X            ; EBCC
    EOR #$FF                    ; EBCF
    CLC                         ; EBD1
    ADC #$01                    ; EBD2
    STA ObjStepXLo,X            ; EBD4
    LDA ObjStepXHi,X            ; EBD7
    EOR #$FF                    ; EBDA
    ADC #$00                    ; EBDC
    STA ObjStepXHi,X            ; EBDE
LEBE1:
    LDA EVTXPosiL,X             ; EBE1
    CLC                         ; EBE4
    ADC ObjStepXLo,X            ; EBE5
    STA EVTXPosiL,X             ; EBE8
    LDA ObjXHi,X                ; EBEB
    ADC ObjStepXHi,X            ; EBEE
    STA ObjXHi,X                ; EBF1
    RTS                         ; EBF4
LEBF5:
    LDA ObjXFrac,X              ; EBF5
    CLC                         ; EBF8
    ADC ObjSpeedXFrac,X         ; EBF9
    STA ObjXFrac,X              ; EBFC
    LDA ObjSpeedXLo,X           ; EBFF
    ADC #$00                    ; EC02
    STA ObjStepXLo,X            ; EC04
    STA ObjSpeedXLo,X           ; EC07
    LDA ObjSpeedXHi,X           ; EC0A
    ADC #$00                    ; EC0D
    STA ObjStepXHi,X            ; EC0F
    STA ObjSpeedXHi,X           ; EC12
    LDA ObjFlags,X              ; EC15
    AND #$02                    ; EC18
    BEQ LEC31                   ; EC1A
    LDA ObjStepXLo,X            ; EC1C
    EOR #$FF                    ; EC1F
    CLC                         ; EC21
    ADC #$01                    ; EC22
    STA ObjStepXLo,X            ; EC24
    LDA ObjStepXHi,X            ; EC27
    EOR #$FF                    ; EC2A
    ADC #$00                    ; EC2C
    STA ObjStepXHi,X            ; EC2E
LEC31:
    LDA EVTXPosiL,X             ; EC31
    CLC                         ; EC34
    ADC ObjStepXLo,X            ; EC35
    STA EVTXPosiL,X             ; EC38
    LDA ObjXHi,X                ; EC3B
    ADC ObjStepXHi,X            ; EC3E
    STA ObjXHi,X                ; EC41
    RTS                         ; EC44
    LDA #$00                    ; EC45
    STA ObjAccelYFrac,X         ; EC47
    STA ObjAccelYLo,X           ; EC4A
    STA ObjAccelYHi,X           ; EC4D
    RTS                         ; EC50
    LDA #$00                    ; EC51
    STA ObjAccelXFrac,X         ; EC53
    STA ObjAccelXLo,X           ; EC56
    STA ObjAccelXHi,X           ; EC59
    RTS                         ; EC5C
; data region $3FEC5D-$3FEC63 (unused): bank 1FF $EC5D-$EC63: JSR $EC45 (ClearObjectAccelY) twice and RTS, the never-called "clear both" routine of docs/unused.md
    .byte $20,$45,$EC,$20,$45,$EC,$60
StopObjectY:
    LDA #$00                    ; EC64
    STA ObjSpeedYFrac,X         ; EC66
    STA ObjSpeedYLo,X           ; EC69
    STA ObjSpeedYHi,X           ; EC6C
    RTS                         ; EC6F
StopObjectX:
    LDA #$00                    ; EC70
    STA ObjSpeedXFrac,X         ; EC72
    STA ObjSpeedXLo,X           ; EC75
    STA ObjSpeedXHi,X           ; EC78
    RTS                         ; EC7B
; data region $3FEC7C-$3FEC7C (unused): bank 1FF $EC7C: the opcode of JSR $EC64 that begins the library routine at $EC7C (JSR StopObjectY twice / RTS), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1F8-1FF gives $EC7C. Its only read flag is the dummy read after the RTS at $EC7B
    .byte $20
; data region $3FEC7D-$3FEC8D (unused): bank 1FF $EC7D-$EC8D: rest of the never-called JSR StopObjectY / JSR StopObjectY / RTS at $EC7C (docs/unused.md) and the routine $EC83 (EVTYPosiL -= $0AF0,X, RTS), called only from the unused $EC99
    .byte $64,$EC,$20,$64,$EC,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40,$08
    .byte $60
    LDA EVTXPosiL,X             ; EC8E
    SEC                         ; EC91
    SBC ObjStepXLo,X            ; EC92
    STA EVTXPosiL,X             ; EC95
    RTS                         ; EC98
; data region $3FEC99-$3FEC9F (unused): bank 1FF $EC99-$EC9F: JSR $EC83 / JSR $EC8E / RTS (step both axes back); nothing calls it
    .byte $20,$83,$EC,$20,$8E,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; ECA0
    STA ObjSpeedYHi,X           ; ECA2
    LDA ($04),Y                 ; ECA5
    STA ObjSpeedYFrac,X         ; ECA7
    INY                         ; ECAA
    LDA ($04),Y                 ; ECAB
    STA ObjSpeedYLo,X           ; ECAD
    BPL LECB7                   ; ECB0
    LDA #$FF                    ; ECB2
    STA ObjSpeedYHi,X           ; ECB4
LECB7:
    INY                         ; ECB7
    LDA #$00                    ; ECB8
    STA ObjSpeedXHi,X           ; ECBA
    LDA ($04),Y                 ; ECBD
    STA ObjSpeedXFrac,X         ; ECBF
    INY                         ; ECC2
    LDA ($04),Y                 ; ECC3
    STA ObjSpeedXLo,X           ; ECC5
    BPL LECCF                   ; ECC8
    LDA #$FF                    ; ECCA
    STA ObjSpeedXHi,X           ; ECCC
LECCF:
    INY                         ; ECCF
    RTS                         ; ECD0
ClearAllObjects:
    LDX #$00                    ; ECD1
LECD3:
    JSR ClearObject             ; ECD3
    INX                         ; ECD6
    CPX #$10                    ; ECD7
    BNE LECD3                   ; ECD9
    JSR ClrACTFun               ; ECDB
    LDX #$00                    ; ECDE
LECE0:
    LDA #$FF                    ; ECE0
    STA OAMSprites+1,X          ; ECE2
    TXA                         ; ECE5
    CLC                         ; ECE6
    ADC #$04                    ; ECE7
    TAX                         ; ECE9
    BNE LECE0                   ; ECEA
    RTS                         ; ECEC
; data region $3FECED-$3FECED (unused): bank 1FF $ECED: the opcode of STA $04 that begins the library routine at $ECED (A * 4 into $04/$05 by two ASL $04 / ROL $05, SetObjectSpeed), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1F8-1FF gives $ECED. Its only read flag is the dummy read after the RTS at $ECEC
    .byte $85
; data region $3FECEE-$3FED09 (unused): bank 1FF $ECEE-$ED09: rest of the routine at $ECED (A x 4 into $04/$05 by two ASL $04 / ROL $05, LDY #0, JSR SetObjectSpeed, RTS); nothing calls $ECED
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$A0,$EC,$60
SpawnObjectSlots0to1:
    LDA #$00                    ; ED0A
    STA $06                     ; ED0C
    LDA #$02                    ; ED0E
    STA $07                     ; ED10
    JSR SpawnObject             ; ED12
    RTS                         ; ED15
SpawnObjectSlots2to8:
    LDA #$02                    ; ED16
    STA $06                     ; ED18
    LDA #$09                    ; ED1A
    STA $07                     ; ED1C
    JSR SpawnObject             ; ED1E
    RTS                         ; ED21
SpawnObjectSlots9to13:
    LDA #$09                    ; ED22
    STA $06                     ; ED24
    LDA #$0E                    ; ED26
    STA $07                     ; ED28
    JSR SpawnObject             ; ED2A
    RTS                         ; ED2D
; data region $3FED2E-$3FED2E (unused): bank 1FF $ED2E: the opcode of LDA #$0E that begins the first of the three SpawnObject wrappers at $ED2E, $ED3A and $ED46, which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1F8-1FF gives $ED2E. Its only read flag is the dummy read after the RTS at $ED2D
    .byte $A9
; data region $3FED2F-$3FED51 (unused): bank 1FF $ED2F-$ED51: three SpawnObject wrappers ($06/$07 = $0E/$0F, $0F/$0F (an empty range) and $0F/$10, JSR SpawnObject, RTS); nothing calls them
    .byte $0E,$85,$06,$A9,$0F,$85,$07,$20,$52,$ED,$60,$A9,$0F,$85,$06,$A9
    .byte $0F,$85,$07,$20,$52,$ED,$60,$A9,$0F,$85,$06,$A9,$10,$85,$07,$20
    .byte $52,$ED,$60
SpawnObject:
    STX CurObjSlot              ; ED52
    LDX $06                     ; ED54
LED56:
    LDA EVTType,X               ; ED56
    CMP #$FF                    ; ED59
    BNE LED64                   ; ED5B
    JSR InitObject              ; ED5D
    LDX CurObjSlot              ; ED60
    SEC                         ; ED62
    RTS                         ; ED63
LED64:
    INX                         ; ED64
    CPX $07                     ; ED65
    BNE LED56                   ; ED67
    LDX CurObjSlot              ; ED69
    CLC                         ; ED6B
    RTS                         ; ED6C
InitObject:
    LDY #$00                    ; ED6D
    LDA ($04),Y                 ; ED6F
    STA EVTType,X               ; ED71
    INY                         ; ED74
    LDA ($04),Y                 ; ED75
    STA EVTAction,X             ; ED77
    INY                         ; ED7A
    LDA ($04),Y                 ; ED7B
    STA ObjAnimSet,X            ; ED7D
    INY                         ; ED80
    LDA ($04),Y                 ; ED81
    STA EVTAngle,X              ; ED83
    INY                         ; ED86
    LDA ($04),Y                 ; ED87
    STA EVTYPosiL,X             ; ED89
    INY                         ; ED8C
    LDA ($04),Y                 ; ED8D
    STA ObjYHi,X                ; ED8F
    INY                         ; ED92
    LDA ($04),Y                 ; ED93
    STA EVTXPosiL,X             ; ED95
    INY                         ; ED98
    LDA ($04),Y                 ; ED99
    STA ObjXHi,X                ; ED9B
    INY                         ; ED9E
    LDA ($04),Y                 ; ED9F
    STA ObjHitClass,X           ; EDA1
    INY                         ; EDA4
    LDA ($04),Y                 ; EDA5
    STA ObjFlags,X              ; EDA7
    INY                         ; EDAA
    LDA ($04),Y                 ; EDAB
    STA ObjHealth,X             ; EDAD
    INY                         ; EDB0
    LDA ($04),Y                 ; EDB1
    STA ObjDamage,X             ; EDB3
    INY                         ; EDB6
    LDA ($04),Y                 ; EDB7
    STA EVTPROBank,X            ; EDB9
    INY                         ; EDBC
    LDA ($04),Y                 ; EDBD
    STA ObjFrameBank,X          ; EDBF
    INY                         ; EDC2
    LDA ($04),Y                 ; EDC3
    AND #$F0                    ; EDC5
    ASL A                       ; EDC7
    STA ObjSpriteAttr,X         ; EDC8
    LDA ($04),Y                 ; EDCB
    AND #$08                    ; EDCD
    ORA ObjSpriteAttr,X         ; EDCF
    ORA #$01                    ; EDD2
    STA ObjSpriteAttr,X         ; EDD4
    INY                         ; EDD7
    LDA ($04),Y                 ; EDD8
    STA ObjInitByte15,X         ; EDDA
    LDA CurObjSlot              ; EDDD
    STA EVTParent,X             ; EDDF
    LDA #$80                    ; EDE2
    STA EVTConvert,X            ; EDE4
    RTS                         ; EDE7
CheckAnimLastTick:
; Z set when object X is on the last frame ($08F0+1 = $0900) and the last tick of it ($08D0+1 = $08E0); same code as in Free Throws and other games
    LDA ObjAnimFrame,X          ; EDE8
    CLC                         ; EDEB
    ADC #$01                    ; EDEC
    CMP ObjAnimFrames,X         ; EDEE
    BNE LEDFC                   ; EDF1
    LDA ObjAnimTick,X           ; EDF3
    CLC                         ; EDF6
    ADC #$01                    ; EDF7
    CMP ObjAnimTicks,X          ; EDF9
LEDFC:
    RTS                         ; EDFC
; data region $3FEDFD-$3FEDFD (unused): bank 1FF $EDFD: the opcode of LDA $0910,X that begins the library routine at $EDFD (OR of the six speed bytes of object X), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1F8-1FF gives $EDFD. Its only read flag is the dummy read after the RTS at $EDFC
    .byte $BD
; data region $3FEDFE-$3FEE0F (unused): bank 1FF $EDFE-$EE0F: rest of the routine at $EDFD (OR of $0910-$0960,X, RTS); nothing calls it
    .byte $10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D,$60
    .byte $09,$60
EmptyRoutine:
; a lone RTS; called with ($04) = $0C02 just before each SpawnObjectSlots* call
    RTS                         ; EE10
; data region $3FEE11-$3FEE11 (unused): bank 1FF $EE11: the opcode of LDA $0840,X that begins the library routine at $EE11 (the position of object X to $12-$15), which the next line identifies and which nothing calls; no operand or pointer in banks 1F8-1FF gives $EE11 (the byte pair $11 $EE at $8945 of bank 1FB is the operand of BEQ $8957 and the opcode of INC $0C82). Its only read flag is the dummy read after the RTS at $EE10
    .byte $BD
; data region $3FEE12-$3FEE25 (unused): bank 1FF $EE12-$EE25: rest of the routine at $EE11 ($0840/$0850,X to $12/$13 and $0870/$0880,X to $14/$15, RTS); nothing calls it
    .byte $40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD,$80
    .byte $08,$85,$15,$60
    STA $0F                     ; EE26
    AND #$80                    ; EE28
    BEQ LEE2E                   ; EE2A
    LDA #$FF                    ; EE2C
LEE2E:
    STA $0E                     ; EE2E
    LDA ObjFlags,X              ; EE30
    AND #$80                    ; EE33
    CMP #$80                    ; EE35
    LDA ObjHitBottom,X          ; EE37
    BCC LEE3F                   ; EE3A
    LDA ObjHitTop,X             ; EE3C
LEE3F:
    CLC                         ; EE3F
    ADC EVTYPosiL,X             ; EE40
    STA HitCenterY              ; EE43
    LDA ObjYHi,X                ; EE45
    ADC #$00                    ; EE48
    STA HitCenterY+1            ; EE4A
    LDA HitCenterY              ; EE4C
    CLC                         ; EE4E
    ADC $0F                     ; EE4F
    STA HitCenterY              ; EE51
    LDA HitCenterY+1            ; EE53
    ADC $0E                     ; EE55
    STA HitCenterY+1            ; EE57
    LDA EVTXPosiL,X             ; EE59
    STA HitCenterX              ; EE5C
    LDA ObjXHi,X                ; EE5E
    STA HitCenterX+1            ; EE61
    RTS                         ; EE63
    LDA ObjFlags,X              ; EE64
    AND #$80                    ; EE67
    CMP #$80                    ; EE69
    LDA ObjHitTop,X             ; EE6B
    BCC LEE73                   ; EE6E
    LDA ObjHitBottom,X          ; EE70
LEE73:
    STA $0F                     ; EE73
    LDA EVTYPosiL,X             ; EE75
    SEC                         ; EE78
    SBC $0F                     ; EE79
    STA HitCenterY              ; EE7B
    LDA ObjYHi,X                ; EE7D
    SBC #$00                    ; EE80
    STA HitCenterY+1            ; EE82
    LDA EVTXPosiL,X             ; EE84
    STA HitCenterX              ; EE87
    LDA ObjXHi,X                ; EE89
    STA HitCenterX+1            ; EE8C
    RTS                         ; EE8E
; data region $3FEE8F-$3FEE96 (unused): bank 1FF $EE8F-$EE96: start of the hit-centre routine at $EE8F (position plus a hitbox offset by the object's flip bit into $12-$15, RTS at $EEB5); nothing calls it
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; EEB5
; data region $3FEEB6-$3FEEBD (unused): bank 1FF $EEB6-$EEBD: start of the mirrored hit-centre routine at $EEB6 (RTS at $EEE0); nothing calls it
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA ObjFlags,X              ; EEE1
    AND #$80                    ; EEE4
    CMP #$80                    ; EEE6
    LDA ObjHitBottom,X          ; EEE8
    BCC LEEF0                   ; EEEB
    LDA ObjHitTop,X             ; EEED
LEEF0:
    CLC                         ; EEF0
    ADC EVTYPosiL,X             ; EEF1
    STA HitCenterY              ; EEF4
    LDA ObjYHi,X                ; EEF6
    ADC #$00                    ; EEF9
    STA HitCenterY+1            ; EEFB
    LDA ObjFlags,X              ; EEFD
    AND #$40                    ; EF00
    CMP #$40                    ; EF02
    LDA ObjHitRight,X           ; EF04
    BCC LEF0C                   ; EF07
    LDA ObjHitLeft,X            ; EF09
LEF0C:
    CLC                         ; EF0C
    ADC EVTXPosiL,X             ; EF0D
    STA HitCenterX              ; EF10
    LDA ObjXHi,X                ; EF12
    ADC #$00                    ; EF15
    STA HitCenterX+1            ; EF17
    RTS                         ; EF19
    LDA ObjFlags,X              ; EF1A
    AND #$80                    ; EF1D
    CMP #$80                    ; EF1F
    LDA ObjHitBottom,X          ; EF21
    BCC LEF29                   ; EF24
    LDA ObjHitTop,X             ; EF26
LEF29:
    CLC                         ; EF29
    ADC EVTYPosiL,X             ; EF2A
    STA HitCenterY              ; EF2D
    LDA ObjYHi,X                ; EF2F
    ADC #$00                    ; EF32
    STA HitCenterY+1            ; EF34
    LDA ObjFlags,X              ; EF36
    AND #$40                    ; EF39
    CMP #$40                    ; EF3B
    LDA ObjHitLeft,X            ; EF3D
    BCC LEF45                   ; EF40
    LDA ObjHitRight,X           ; EF42
LEF45:
    STA $0F                     ; EF45
    LDA EVTXPosiL,X             ; EF47
    SEC                         ; EF4A
    SBC $0F                     ; EF4B
    STA HitCenterX              ; EF4D
    LDA ObjXHi,X                ; EF4F
    SBC #$00                    ; EF52
    STA HitCenterX+1            ; EF54
    RTS                         ; EF56
    LDA ObjFlags,X              ; EF57
    AND #$80                    ; EF5A
    CMP #$80                    ; EF5C
    LDA ObjHitTop,X             ; EF5E
    BCC LEF66                   ; EF61
    LDA ObjHitBottom,X          ; EF63
LEF66:
    STA $0F                     ; EF66
    LDA EVTYPosiL,X             ; EF68
    SEC                         ; EF6B
    SBC $0F                     ; EF6C
    STA HitCenterY              ; EF6E
    LDA ObjYHi,X                ; EF70
    SBC #$00                    ; EF73
    STA HitCenterY+1            ; EF75
    LDA ObjFlags,X              ; EF77
    AND #$40                    ; EF7A
    CMP #$40                    ; EF7C
    LDA ObjHitRight,X           ; EF7E
    BCC LEF86                   ; EF81
    LDA ObjHitLeft,X            ; EF83
LEF86:
    CLC                         ; EF86
    ADC EVTXPosiL,X             ; EF87
    STA HitCenterX              ; EF8A
    LDA ObjXHi,X                ; EF8C
    ADC #$00                    ; EF8F
    STA HitCenterX+1            ; EF91
    RTS                         ; EF93
    LDA ObjFlags,X              ; EF94
    AND #$80                    ; EF97
    CMP #$80                    ; EF99
    LDA ObjHitTop,X             ; EF9B
    BCC LEFA3                   ; EF9E
    LDA ObjHitBottom,X          ; EFA0
LEFA3:
    STA $0F                     ; EFA3
    LDA EVTYPosiL,X             ; EFA5
    SEC                         ; EFA8
    SBC $0F                     ; EFA9
    STA HitCenterY              ; EFAB
    LDA ObjYHi,X                ; EFAD
    SBC #$00                    ; EFB0
    STA HitCenterY+1            ; EFB2
    LDA ObjFlags,X              ; EFB4
    AND #$40                    ; EFB7
    CMP #$40                    ; EFB9
    LDA ObjHitLeft,X            ; EFBB
    BCC LEFC3                   ; EFBE
    LDA ObjHitRight,X           ; EFC0
LEFC3:
    STA $0F                     ; EFC3
    LDA EVTXPosiL,X             ; EFC5
    SEC                         ; EFC8
    SBC $0F                     ; EFC9
    STA HitCenterX              ; EFCB
    LDA ObjXHi,X                ; EFCD
    SBC #$00                    ; EFD0
    STA HitCenterX+1            ; EFD2
    RTS                         ; EFD4
; data region $3FEFD5-$3FEFDF (unused): bank 1FF $EFD5-$EFDF: routine $EFD5 ($0E = 0, JSR $EFE2, JSR $F0E0 unless carry is set, RTS), called only from the unused tile-collision routines at $F147-$F2B5
    .byte $A9,$00,$85,$0E,$20,$E2,$EF,$B0,$03,$20,$E0,$F0,$60
    LDA ObjClearMark,X          ; EFE2
    CMP #$FF                    ; EFE5
    BNE LEFEB                   ; EFE7
    CLC                         ; EFE9
    RTS                         ; EFEA
LEFEB:
    TAY                         ; EFEB
    LDA ObjHitClass,Y           ; EFEC
    AND #$30                    ; EFEF
    BNE LEFF5                   ; EFF1
    CLC                         ; EFF3
    RTS                         ; EFF4
LEFF5:
    LDA ObjFlags,Y              ; EFF5
    AND #$80                    ; EFF8
    CMP #$80                    ; EFFA
    LDA ObjHitBottom2,Y         ; EFFC
    BCC LF004                   ; EFFF
    LDA ObjHitTop2,Y            ; F001
LF004:
    CLC                         ; F004
    ADC EVTYPosiL,Y             ; F005
    CLC                         ; F008
    SBC HitCenterY+1            ; F009
    BCS LF00F                   ; F00B
    CLC                         ; F00D
    RTS                         ; F00E
LF00F:
    LDA ObjFlags,Y              ; F00F
    AND #$80                    ; F012
    CMP #$80                    ; F014
    LDA ObjHitTop2,Y            ; F016
    BCC LF01E                   ; F019
    LDA ObjHitBottom2,Y         ; F01B
LF01E:
    EOR #$FF                    ; F01E
    CLC                         ; F020
    ADC #$01                    ; F021
    CLC                         ; F023
    ADC EVTYPosiL,Y             ; F024
    SEC                         ; F027
    SBC HitCenterY+1            ; F028
    BCC LF02E                   ; F02A
    CLC                         ; F02C
    RTS                         ; F02D
LF02E:
    EOR #$FF                    ; F02E
    CLC                         ; F030
    ADC #$01                    ; F031
    LSR A                       ; F033
    LSR A                       ; F034
    LSR A                       ; F035
    STA $07                     ; F036
    LDA ObjFlags,Y              ; F038
    AND #$40                    ; F03B
    CMP #$40                    ; F03D
    LDA ObjHitRight2,Y          ; F03F
    BCC LF047                   ; F042
    LDA ObjHitLeft2,Y           ; F044
LF047:
    CLC                         ; F047
    ADC EVTXPosiL,Y             ; F048
    CLC                         ; F04B
    SBC HitCenterY              ; F04C
    BCS LF052                   ; F04E
    CLC                         ; F050
    RTS                         ; F051
LF052:
    LDA ObjFlags,Y              ; F052
    AND #$40                    ; F055
    CMP #$40                    ; F057
    LDA ObjHitLeft2,Y           ; F059
    BCC LF061                   ; F05C
    LDA ObjHitBottom2,Y         ; F05E
LF061:
    EOR #$FF                    ; F061
    CLC                         ; F063
    ADC #$01                    ; F064
    CLC                         ; F066
    ADC EVTXPosiL,Y             ; F067
    SEC                         ; F06A
    SBC HitCenterY              ; F06B
    BCC LF071                   ; F06D
    CLC                         ; F06F
    RTS                         ; F070
LF071:
    EOR #$FF                    ; F071
    CLC                         ; F073
    ADC #$01                    ; F074
    LSR A                       ; F076
    LSR A                       ; F077
    LSR A                       ; F078
    STA $06                     ; F079
    LDA ObjHitTop2,Y            ; F07B
    CLC                         ; F07E
    ADC ObjHitBottom2,Y         ; F07F
    LSR A                       ; F082
    LSR A                       ; F083
    LSR A                       ; F084
    STA $0F                     ; F085
    LDA ObjFlags,Y              ; F087
    AND #$80                    ; F08A
    BEQ LF095                   ; F08C
    LDA $0F                     ; F08E
    CLC                         ; F090
    SBC $07                     ; F091
    STA $07                     ; F093
LF095:
    LDA ObjHitLeft2,Y           ; F095
    CLC                         ; F098
    ADC ObjHitRight2,Y          ; F099
    LSR A                       ; F09C
    LSR A                       ; F09D
    LSR A                       ; F09E
    STA $0E                     ; F09F
    LDA ObjFlags,Y              ; F0A1
    AND #$40                    ; F0A4
    BEQ LF0AF                   ; F0A6
    LDA $0E                     ; F0A8
    CLC                         ; F0AA
    SBC $06                     ; F0AB
    STA $06                     ; F0AD
LF0AF:
    LDA $07                     ; F0AF
    BEQ LF0BE                   ; F0B1
    LDA $06                     ; F0B3
    CLC                         ; F0B5
    ADC $0E                     ; F0B6
    STA $06                     ; F0B8
    DEC $07                     ; F0BA
    BNE LF0AF                   ; F0BC
LF0BE:
    LDA EVTPROBank,Y            ; F0BE
    STA Addr8000Bank            ; F0C1
    JSR MapRom8000              ; F0C3
    LDA ObjDataPtrLo,Y          ; F0C6
    STA $04                     ; F0C9
    LDA ObjDataPtrHi,Y          ; F0CB
    STA $05                     ; F0CE
    LDY $06                     ; F0D0
    LDA ($04),Y                 ; F0D2
    STA $0E                     ; F0D4
    LDA EVTPROBank,X            ; F0D6
    STA Addr8000Bank            ; F0D9
    JSR MapRom8000              ; F0DB
    SEC                         ; F0DE
    RTS                         ; F0DF
    LDA MapBank                 ; F0E0
    STA Addr8000Bank            ; F0E2
    JSR MapRom8000              ; F0E4
    LDA HitCenterY+1            ; F0E7
    STA $00                     ; F0E9
    LDA MapWidth                ; F0EB
    STA $01                     ; F0ED
    JSR Multiply8x8             ; F0EF
    LDA $02                     ; F0F2
    CLC                         ; F0F4
    ADC HitCenterX+1            ; F0F5
    ASL A                       ; F0F7
    TAY                         ; F0F8
    LDA (MapHeaderWord78),Y     ; F0F9
    STA $04                     ; F0FB
    INY                         ; F0FD
    LDA (MapHeaderWord78),Y     ; F0FE
    STA $05                     ; F100
    LDA HitCenterY              ; F102
    AND #$F0                    ; F104
    STA $0F                     ; F106
    LDA HitCenterX              ; F108
    LSR A                       ; F10A
    LSR A                       ; F10B
    LSR A                       ; F10C
    LSR A                       ; F10D
    CLC                         ; F10E
    ADC $0F                     ; F10F
    TAY                         ; F111
    LDA ($04),Y                 ; F112
    STA $04                     ; F114
    LDA #$00                    ; F116
    STA $05                     ; F118
    ASL $04                     ; F11A
    ROL $05                     ; F11C
    ASL $04                     ; F11E
    ROL $05                     ; F120
    LDA $04                     ; F122
    CLC                         ; F124
    ADC MapHeaderWord7C         ; F125
    STA $04                     ; F127
    LDA $05                     ; F129
    ADC MapHeaderWord7C+1       ; F12B
    STA $05                     ; F12D
    LDA HitCenterY              ; F12F
    AND #$08                    ; F131
    LSR A                       ; F133
    LSR A                       ; F134
    STA $0F                     ; F135
    LDA HitCenterX              ; F137
    AND #$08                    ; F139
    LSR A                       ; F13B
    LSR A                       ; F13C
    LSR A                       ; F13D
    CLC                         ; F13E
    ADC $0F                     ; F13F
    TAY                         ; F141
    LDA ($04),Y                 ; F142
    STA $0E                     ; F144
    RTS                         ; F146
; data region $3FF147-$3FF166 (unused): bank 1FF $F147-$F166: part of the kernel's tile-collision routines $F147-$F2B5 (entries $F147 with a JumpTableA on the tile attribute $0E AND 7 to $F160/$F23F/$F249/$F24B/$F266, $F160, $F185, $F1AA, $F1CF, $F1F4, $F219, $F22B, $F281, $F29E); nothing in Sub Hunter calls any of them and they never ran; Leap runs the same code at $13F291
    .byte $A9,$00,$20,$26,$EE,$20,$D5,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$60
    .byte $F1,$3F,$F2,$49,$F2,$4B,$F2,$66,$F2,$A9,$F8,$20,$26,$EE,$20,$D5
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D
    .byte $40,$08,$BD,$50,$08,$69,$FF,$9D,$50,$08,$20
; data region $3FF182-$3FF18B (unused): bank 1FF $F182-$F18B: part of the unused tile-collision routines $F147-$F2B5 (see $3FF147)
    .byte $4B,$F2,$60,$A9,$F8,$20,$26,$EE,$20,$D5,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69
    .byte $FF,$9D,$50,$08,$20
; data region $3FF1A7-$3FF1B0 (unused): bank 1FF $F1A7-$F1B0: part of the unused tile-collision routines $F147-$F2B5 (see $3FF147)
    .byte $66,$F2,$60,$A9,$08,$20,$26,$EE,$20,$D5,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $3FF1CC-$3FF1D5 (unused): bank 1FF $F1CC-$F1D5: part of the unused tile-collision routines $F147-$F2B5 (see $3FF147)
    .byte $3F,$F2,$60,$A9,$08,$20,$26,$EE,$20,$D5,$EF,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $3FF1F1-$3FF1FA (unused): bank 1FF $F1F1-$F1FA: part of the unused tile-collision routines $F147-$F2B5 (see $3FF147)
    .byte $4B,$F2,$60,$A9,$08,$20,$26,$EE,$20,$D5,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20
; data region $3FF216-$3FF23A (unused): bank 1FF $F216-$F23A: part of the unused tile-collision routines $F147-$F2B5 (see $3FF147)
    .byte $66,$F2,$60,$20,$E1,$EE,$20,$D5,$EF,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$3F,$F2,$60,$20,$1A,$EF,$20,$D5,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$3F,$F2,$60,$18,$60
    LDA EVTYPosiL,X             ; F23F
    AND #$F8                    ; F242
    STA EVTYPosiL,X             ; F244
    SEC                         ; F247
    RTS                         ; F248
    .byte $18,$60
    LDA EVTXPosiL,X             ; F24B
    AND #$07                    ; F24E
    STA HitHalfWidth            ; F250
    LDA EVTYPosiL,X             ; F252
    AND #$F8                    ; F255
    STA $11                     ; F257
    LDA $11                     ; F259
    CLC                         ; F25B
    ADC #$07                    ; F25C
    SEC                         ; F25E
    SBC HitHalfWidth            ; F25F
    STA EVTYPosiL,X             ; F261
    SEC                         ; F264
    RTS                         ; F265
    LDA EVTXPosiL,X             ; F266
    AND #$07                    ; F269
    STA HitHalfWidth            ; F26B
    LDA EVTYPosiL,X             ; F26D
    AND #$F8                    ; F270
    STA $11                     ; F272
    LDA $11                     ; F274
    CLC                         ; F276
    ADC #$00                    ; F277
    CLC                         ; F279
    ADC HitHalfWidth            ; F27A
    STA EVTYPosiL,X             ; F27C
    SEC                         ; F27F
    RTS                         ; F280
; data region $3FF281-$3FF2B5 (unused): bank 1FF $F281-$F2B5: part of the unused tile-collision routines $F147-$F2B5 (see $3FF147)
    .byte $BD,$20,$0B,$C9,$80,$B0,$16,$20,$E1,$EE,$20,$D5,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$8E,$EC,$20,$70,$EC,$38,$60,$20,$1A,$EF
    .byte $20,$D5,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$8E,$EC,$20,$70
    .byte $EC,$38,$60,$18,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F2B6
    AND #$01                    ; F2B8
    BEQ LF2CF                   ; F2BA
    LDA PadHeld                 ; F2BC
    AND #$FD                    ; F2BE
    ORA #$01                    ; F2C0
    STA PadHeld                 ; F2C2
    LDA EVTConvert,X            ; F2C4
    AND #$FD                    ; F2C7
    ORA #$01                    ; F2C9
    STA EVTConvert,X            ; F2CB
    RTS                         ; F2CE
LF2CF:
    LDA PadHeld                 ; F2CF
    AND #$02                    ; F2D1
    BEQ LF2E7                   ; F2D3
    LDA PadHeld                 ; F2D5
    AND #$FD                    ; F2D7
    ORA #$01                    ; F2D9
    STA PadHeld                 ; F2DB
    LDA EVTConvert,X            ; F2DD
    AND #$FE                    ; F2E0
    ORA #$02                    ; F2E2
    STA EVTConvert,X            ; F2E4
LF2E7:
    RTS                         ; F2E7
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F2E8
    AND #$01                    ; F2EB
    BEQ LF302                   ; F2ED
    LDA EVTConvert,X            ; F2EF
    AND #$FE                    ; F2F2
    STA EVTConvert,X            ; F2F4
    LDA ObjFlags,X              ; F2F7
    AND #$BF                    ; F2FA
    AND #$FD                    ; F2FC
    STA ObjFlags,X              ; F2FE
    RTS                         ; F301
LF302:
    LDA EVTConvert,X            ; F302
    AND #$02                    ; F305
    BEQ LF31B                   ; F307
    LDA EVTConvert,X            ; F309
    AND #$FD                    ; F30C
    STA EVTConvert,X            ; F30E
    LDA ObjFlags,X              ; F311
    ORA #$40                    ; F314
    ORA #$02                    ; F316
    STA ObjFlags,X              ; F318
LF31B:
    RTS                         ; F31B
; data region $3FF31C-$3FF36D (unused): bank 1FF $F31C-$F36D: three library routines nothing calls ($F31C: when $87 = $80 and the object's $0970 bit 6, JSR $F36E/$F3A4 and copy its speeds to $7E/$7F; $F340 and $F357 step the object back and stop it when $12 >= $F8 or < $08); decode cleanly to RTS; never run
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$40,$F3,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$6E,$F3,$20,$A4,$F3,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$DA,$F3,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$E1,$EE,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$8E,$EC,$20,$70,$EC,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$1A,$EF,$A5,$12,$C9,$08,$B0,$06,$20,$8E,$EC,$20,$70
    .byte $EC,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepYLo,X            ; F36E
    CMP #$80                    ; F371
    BCS LF388                   ; F373
    LDA MapScrollFlags          ; F375
    AND #$04                    ; F377
    BEQ LF382                   ; F379
    LDA EVTYPosiL,X             ; F37B
    CMP #$78                    ; F37E
    BCS LF388                   ; F380
LF382:
    LDA #$00                    ; F382
    STA ObjStepYLo,X            ; F384
    RTS                         ; F387
LF388:
    LDA ObjStepYLo,X            ; F388
    CMP #$80                    ; F38B
    BCC LF3A3                   ; F38D
    LDA MapScrollFlags          ; F38F
    AND #$08                    ; F391
    BEQ LF39E                   ; F393
    LDA EVTYPosiL,X             ; F395
    CMP #$78                    ; F398
    BEQ LF3A3                   ; F39A
    BCC LF3A3                   ; F39C
LF39E:
    LDA #$00                    ; F39E
    STA ObjStepYLo,X            ; F3A0
LF3A3:
    RTS                         ; F3A3
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjStepXLo,X            ; F3A4
    CMP #$80                    ; F3A7
    BCS LF3BE                   ; F3A9
    LDA MapScrollFlags          ; F3AB
    AND #$01                    ; F3AD
    BEQ LF3B8                   ; F3AF
    LDA EVTXPosiL,X             ; F3B1
    CMP #$80                    ; F3B4
    BCS LF3BE                   ; F3B6
LF3B8:
    LDA #$00                    ; F3B8
    STA ObjStepXLo,X            ; F3BA
    RTS                         ; F3BD
LF3BE:
    LDA ObjStepXLo,X            ; F3BE
    CMP #$80                    ; F3C1
    BCC LF3D9                   ; F3C3
    LDA MapScrollFlags          ; F3C5
    AND #$02                    ; F3C7
    BEQ LF3D4                   ; F3C9
    LDA EVTXPosiL,X             ; F3CB
    CMP #$80                    ; F3CE
    BEQ LF3D9                   ; F3D0
    BCC LF3D9                   ; F3D2
LF3D4:
    LDA #$00                    ; F3D4
    STA ObjStepXLo,X            ; F3D6
LF3D9:
    RTS                         ; F3D9
; library code that never runs (static decode, see tools/libcode.py)
    LDA MapScrollFlags          ; F3DA
    AND #$04                    ; F3DC
    BEQ LF3F3                   ; F3DE
    LDA EVTYPosiL,X             ; F3E0
    SEC                         ; F3E3
    SBC MapSpeedY               ; F3E4
    CMP #$78                    ; F3E6
    BEQ LF3F3                   ; F3E8
    BCC LF3F3                   ; F3EA
    LDA MapSpeedY               ; F3EC
    CLC                         ; F3EE
    ADC #$01                    ; F3EF
    STA MapSpeedY               ; F3F1
LF3F3:
    LDA MapScrollFlags          ; F3F3
    AND #$08                    ; F3F5
    BEQ LF40A                   ; F3F7
    LDA EVTYPosiL,X             ; F3F9
    SEC                         ; F3FC
    SBC MapSpeedY               ; F3FD
    CMP #$78                    ; F3FF
    BCS LF40A                   ; F401
    LDA MapSpeedY               ; F403
    SEC                         ; F405
    SBC #$01                    ; F406
    STA MapSpeedY               ; F408
LF40A:
    LDA MapScrollFlags          ; F40A
    AND #$04                    ; F40C
    BEQ LF423                   ; F40E
    LDA EVTXPosiL,X             ; F410
    SEC                         ; F413
    SBC MapSpeedX               ; F414
    CMP #$80                    ; F416
    BEQ LF423                   ; F418
    BCC LF423                   ; F41A
    LDA MapSpeedX               ; F41C
    CLC                         ; F41E
    ADC #$01                    ; F41F
    STA MapSpeedX               ; F421
LF423:
    LDA MapScrollFlags          ; F423
    AND #$02                    ; F425
    BEQ LF43A                   ; F427
    LDA EVTXPosiL,X             ; F429
    SEC                         ; F42C
    SBC MapSpeedX               ; F42D
    CMP #$80                    ; F42F
    BCS LF43A                   ; F431
    LDA MapSpeedX               ; F433
    SEC                         ; F435
    SBC #$01                    ; F436
    STA MapSpeedX               ; F438
LF43A:
    RTS                         ; F43A
; data region $3FF43B-$3FF456 (unused): bank 1FF $F43B-$F456: library routine nothing calls (JSR $EC70; on $36 bit 0 set the object's $0940-$0960 and JSR $F2E8; RTS)
    .byte $20,$70,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9,$01
    .byte $9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$E8,$F2,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjSpeedYLo,X           ; F457
    AND #$80                    ; F45A
    BEQ LF487                   ; F45C
    LDA EVTYPosiL,X             ; F45E
    SEC                         ; F461
    SBC #$18                    ; F462
    CMP #$08                    ; F464
    BCS LF471                   ; F466
    LDA #$00                    ; F468
    STA ObjSpeedYLo,X           ; F46A
    STA ObjSpeedYHi,X           ; F46D
    RTS                         ; F470
LF471:
    LDA PadHeld                 ; F471
    AND #$80                    ; F473
    BNE LF47F                   ; F475
    LDA #$00                    ; F477
    STA ObjSpeedYLo,X           ; F479
    STA ObjSpeedYHi,X           ; F47C
LF47F:
    RTS                         ; F47F
; data region $3FF480-$3FF486 (unused): bank 1FF $F480-$F486: head of the library routine at $F480 (LDA $0920,X / AND #$80 / BNE); the rest from $F487 is decoded; nothing calls $F480
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF487:
    LDA ObjSpeedYLo,X           ; F487
    CMP #$07                    ; F48A
    BCC LF493                   ; F48C
    LDA #$00                    ; F48E
    STA ObjSpeedYFrac,X         ; F490
LF493:
    RTS                         ; F493
DrawObjects:
    LDA NMIFlag                 ; F494
    ORA #$20                    ; F496
    STA NMIFlag                 ; F498
    LDX #$00                    ; F49A
    STX CurObjSlot              ; F49C
LF49E:
    LDX CurObjSlot              ; F49E
    LDA EVTConvert,X            ; F4A0
    AND #$C0                    ; F4A3
    BEQ LF4F8                   ; F4A5
    LDA ObjFrame,X              ; F4A7
    CMP #$FF                    ; F4AA
    BEQ LF4F8                   ; F4AC
    LDA EVTSpeed,X              ; F4AE
    AND #$80                    ; F4B1
    BNE LF4D5                   ; F4B3
    LDA EVTYPosiL,X             ; F4B5
    SEC                         ; F4B8
    SBC CameraY                 ; F4B9
    STA EVTDispY,X              ; F4BB
    LDA ObjYHi,X                ; F4BE
    SBC CameraY+1               ; F4C1
    BNE LF4F8                   ; F4C3
    LDA EVTXPosiL,X             ; F4C5
    SEC                         ; F4C8
    SBC CameraX                 ; F4C9
    STA EVTDispX,X              ; F4CB
    LDA ObjXHi,X                ; F4CE
    SBC CameraX+1               ; F4D1
    BNE LF4F8                   ; F4D3
LF4D5:
    LDA EVTDispY,X              ; F4D5
    STA SpawnY                  ; F4D8
    LDA EVTDispX,X              ; F4DB
    STA SpawnX                  ; F4DE
    LDA ObjFlags,X              ; F4E1
    STA SpawnFlags              ; F4E4
    LDA ObjSpriteAttr,X         ; F4E7
    STA SpawnSpriteAttr         ; F4EA
    LDA ObjFrameBank,X          ; F4ED
    STA Addr8000Bank            ; F4F0
    JSR MapRom8000              ; F4F2
    JSR DrawObject              ; F4F5
LF4F8:
    LDX CurObjSlot              ; F4F8
    INX                         ; F4FA
    STX CurObjSlot              ; F4FB
    CPX #$10                    ; F4FD
    BNE LF49E                   ; F4FF
    LDA NMIFlag                 ; F501
    AND #$DF                    ; F503
    STA NMIFlag                 ; F505
    RTS                         ; F507
DrawObject:
    LDA ObjFrame,X              ; F508
    ASL A                       ; F50B
    TAY                         ; F50C
    LDA B1FC_9000,Y             ; F50D
    STA $04                     ; F510
    LDA B1FC_9000+1,Y           ; F512
    STA $05                     ; F515
    BCC LF523                   ; F517
    LDA B1FC_9100,Y             ; F519
    STA $04                     ; F51C
    LDA B1FC_9101,Y             ; F51E
    STA $05                     ; F521
LF523:
    LDA ObjHitClass,X           ; F523
    AND #$80                    ; F526
    BEQ LF53B                   ; F528
    JSR SetObjectChrBanks       ; F52A
    JSR SetObjectPalettes       ; F52D
    JSR SetObjectHitbox         ; F530
    LDA ObjHitClass,X           ; F533
    AND #$7F                    ; F536
    STA ObjHitClass,X           ; F538
LF53B:
    JSR DrawObjectSprites       ; F53B
    RTS                         ; F53E
SetObjectHitbox:
    LDY #$0A                    ; F53F
    LDA ($04),Y                 ; F541
    STA ObjHitTop,X             ; F543
    INY                         ; F546
    LDA ($04),Y                 ; F547
    STA ObjHitLeft,X            ; F549
    INY                         ; F54C
    LDA ($04),Y                 ; F54D
    STA ObjHitBottom,X          ; F54F
    INY                         ; F552
    LDA ($04),Y                 ; F553
    STA ObjHitRight,X           ; F555
    INY                         ; F558
    LDA ($04),Y                 ; F559
    STA ObjHitTop2,X            ; F55B
    INY                         ; F55E
    LDA ($04),Y                 ; F55F
    STA ObjHitLeft2,X           ; F561
    INY                         ; F564
    LDA ($04),Y                 ; F565
    STA ObjHitBottom2,X         ; F567
    INY                         ; F56A
    LDA ($04),Y                 ; F56B
    STA ObjHitRight2,X          ; F56D
    RTS                         ; F570
SetObjectChrBanks:
    LDY #$00                    ; F571
    LDA ($04),Y                 ; F573
    STA $00                     ; F575
    INY                         ; F577
    LDA ($04),Y                 ; F578
    STA $01                     ; F57A
    LSR $01                     ; F57C
    ROR $00                     ; F57E
    LSR $01                     ; F580
    ROR $00                     ; F582
    LSR $01                     ; F584
    ROR $00                     ; F586
    LSR $01                     ; F588
    ROR $00                     ; F58A
    LSR $01                     ; F58C
    ROR $00                     ; F58E
    LSR $01                     ; F590
    ROR $00                     ; F592
    LDA Reg2010_Shadow          ; F594
    AND #$08                    ; F596
    BEQ LF5A5                   ; F598
    LDA LaunchChrBase           ; F59A
    ASL A                       ; F59C
    CLC                         ; F59D
    ADC #$01                    ; F59E
    CLC                         ; F5A0
    ADC $00                     ; F5A1
    STA $00                     ; F5A3
LF5A5:
    LDA Reg2010_Shadow          ; F5A5
    AND #$08                    ; F5A7
    BNE LF5B9                   ; F5A9
    LDA LaunchChrBase           ; F5AB
    ASL A                       ; F5AD
    CLC                         ; F5AE
    ADC #$01                    ; F5AF
    ASL A                       ; F5B1
    ASL A                       ; F5B2
    ASL A                       ; F5B3
    CLC                         ; F5B4
    ADC $00                     ; F5B5
    STA $00                     ; F5B7
LF5B9:
    LDA SpawnSpriteAttr         ; F5B9
    AND #$07                    ; F5BC
    STA $01                     ; F5BE
    LDA SpawnSpriteAttr         ; F5C0
    AND #$F0                    ; F5C3
    LSR A                       ; F5C5
    LSR A                       ; F5C6
    LSR A                       ; F5C7
    LSR A                       ; F5C8
    LSR A                       ; F5C9
    LSR A                       ; F5CA
    TAY                         ; F5CB
LF5CC:
    LDA $00                     ; F5CC
    STA a:ChrBank1000,Y         ; F5CE
    INY                         ; F5D1
    TYA                         ; F5D2
    AND #$03                    ; F5D3
    TAY                         ; F5D5
    INC $00                     ; F5D6
    DEC $01                     ; F5D8
    BNE LF5CC                   ; F5DA
    RTS                         ; F5DC
SetObjectPalettes:
    LDX #$00                    ; F5DD
    LDY #$02                    ; F5DF
    STY $03                     ; F5E1
SetObjectPalettesNext:
    LDY $03                     ; F5E3
    LDA ($04),Y                 ; F5E5
    STA $00                     ; F5E7
    INY                         ; F5E9
    LDA ($04),Y                 ; F5EA
    STA $01                     ; F5EC
    INY                         ; F5EE
    STY $03                     ; F5EF
    LDA $00                     ; F5F1
    ORA $01                     ; F5F3
    BNE LF5FA                   ; F5F5
    JMP SetObjectPalettesLoop   ; F5F7
LF5FA:
    LDA $03                     ; F5FA
    SEC                         ; F5FC
    SBC #$04                    ; F5FD
    ASL A                       ; F5FF
    CLC                         ; F600
    ADC #$10                    ; F601
    TAX                         ; F603
    LDY #$00                    ; F604
    INY                         ; F606
    INX                         ; F607
    LDA ($00),Y                 ; F608
    INY                         ; F60A
    STA PaletteBuffer,X         ; F60B
    INX                         ; F60E
    LDA ($00),Y                 ; F60F
    INY                         ; F611
    STA PaletteBuffer,X         ; F612
    INX                         ; F615
    LDA ($00),Y                 ; F616
    INY                         ; F618
    STA PaletteBuffer,X         ; F619
    INX                         ; F61C
    TXA                         ; F61D
    SEC                         ; F61E
    SBC #$04                    ; F61F
    CLC                         ; F621
    ADC #$20                    ; F622
    TAX                         ; F624
    LDA ($00),Y                 ; F625
    INY                         ; F627
    STA PaletteBuffer,X         ; F628
    INX                         ; F62B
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
    TXA                         ; F641
    SEC                         ; F642
    SBC #$04                    ; F643
    CLC                         ; F645
    ADC #$20                    ; F646
    TAX                         ; F648
    LDA ($00),Y                 ; F649
    INY                         ; F64B
    STA PaletteBuffer,X         ; F64C
    INX                         ; F64F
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
    TXA                         ; F665
    SEC                         ; F666
    SBC #$04                    ; F667
    CLC                         ; F669
    ADC #$20                    ; F66A
    TAX                         ; F66C
    LDA ($00),Y                 ; F66D
    INY                         ; F66F
    STA PaletteBuffer,X         ; F670
    INX                         ; F673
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
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16
    LDY $03                     ; F689
    CPY #$0A                    ; F68B
    BEQ LF692                   ; F68D
    JMP SetObjectPalettesNext   ; F68F
LF692:
    LDX CurObjSlot              ; F692
    RTS                         ; F694
DrawObjectSprites:
    LDY #$13                    ; F695
    LDA ($04),Y                 ; F697
    STA $06                     ; F699
    INY                         ; F69B
LF69C:
    LDX OAMRotate               ; F69C
    LDA ($04),Y                 ; F69E
    CLC                         ; F6A0
    ADC SpawnY                  ; F6A1
    STA OAMBuffer,X             ; F6A4
    INY                         ; F6A7
    LDA ($04),Y                 ; F6A8
    CLC                         ; F6AA
    ADC SpawnX                  ; F6AB
    STA OAMSprites+3,X          ; F6AE
    INY                         ; F6B1
    LDA SpawnSpriteAttr         ; F6B2
    AND #$F0                    ; F6B5
    CLC                         ; F6B7
    ADC ($04),Y                 ; F6B8
    STA OAMSprites+1,X          ; F6BA
    INY                         ; F6BD
    LDA SpawnFlags              ; F6BE
    AND #$21                    ; F6C1
    EOR ($04),Y                 ; F6C3
    STA OAMSprites+2,X          ; F6C5
    INY                         ; F6C8
    LDA SpawnX                  ; F6C9
    SEC                         ; F6CC
    SBC OAMSprites+3,X          ; F6CD
    BCS LF6D4                   ; F6D0
    EOR #$FF                    ; F6D2
LF6D4:
    CMP #$80                    ; F6D4
    BCC LF6DD                   ; F6D6
    LDA #$F4                    ; F6D8
    STA OAMBuffer,X             ; F6DA
LF6DD:
    LDA OAMRotate               ; F6DD
    CLC                         ; F6DF
    ADC #$C4                    ; F6E0
    STA OAMRotate               ; F6E2
    DEC $06                     ; F6E4
    BNE LF69C                   ; F6E6
    RTS                         ; F6E8
ClrACTFun:
    LDA #$F8                    ; F6E9
    STA OAMBuffer               ; F6EB
    STA OAMSprites+4            ; F6EE
    STA OAMSprites+8            ; F6F1
    STA OAMSprites+12           ; F6F4
    STA OAMSprites+16           ; F6F7
    STA OAMSprites+20           ; F6FA
    STA OAMSprites+24           ; F6FD
    STA OAMSprites+28           ; F700
    STA OAMSprites+32           ; F703
    STA OAMSprites+36           ; F706
    STA OAMSprites+40           ; F709
    STA OAMSprites+44           ; F70C
    STA OAMSprites+48           ; F70F
    STA OAMSprites+52           ; F712
    STA OAMSprites+56           ; F715
    STA OAMSprites+60           ; F718
    STA OAMSprites+64           ; F71B
    STA OAMSprites+68           ; F71E
    STA OAMSprites+72           ; F721
    STA OAMSprites+76           ; F724
    STA OAMSprites+80           ; F727
    STA OAMSprites+84           ; F72A
    STA OAMSprites+88           ; F72D
    STA OAMSprites+92           ; F730
    STA OAMSprites+96           ; F733
    STA OAMSprites+100          ; F736
    STA OAMSprites+104          ; F739
    STA OAMSprites+108          ; F73C
    STA OAMSprites+112          ; F73F
    STA OAMSprites+116          ; F742
    STA OAMSprites+120          ; F745
    STA OAMSprites+124          ; F748
    STA OAMSprites+128          ; F74B
    STA OAMSprites+132          ; F74E
    STA OAMSprites+136          ; F751
    STA OAMSprites+140          ; F754
    STA OAMSprites+144          ; F757
    STA OAMSprites+148          ; F75A
    STA OAMSprites+152          ; F75D
    STA OAMSprites+156          ; F760
    STA OAMSprites+160          ; F763
    STA OAMSprites+164          ; F766
    STA OAMSprites+168          ; F769
    STA OAMSprites+172          ; F76C
    STA OAMSprites+176          ; F76F
    STA OAMSprites+180          ; F772
    STA OAMSprites+184          ; F775
    STA OAMSprites+188          ; F778
    STA OAMSprites+192          ; F77B
    STA OAMSprites+196          ; F77E
    STA OAMSprites+200          ; F781
    STA OAMSprites+204          ; F784
    STA OAMSprites+208          ; F787
    STA OAMSprites+212          ; F78A
    STA OAMSprites+216          ; F78D
    STA OAMSprites+220          ; F790
    STA OAMSprites+224          ; F793
    STA OAMSprites+228          ; F796
    STA OAMSprites+232          ; F799
    STA OAMSprites+236          ; F79C
    STA OAMSprites+240          ; F79F
    STA OAMSprites+244          ; F7A2
    STA OAMSprites+248          ; F7A5
    STA OAMSprites+252          ; F7A8
    LDA OAMRotate               ; F7AB
    CLC                         ; F7AD
    ADC #$4C                    ; F7AE
    STA OAMRotate               ; F7B0
    RTS                         ; F7B2
DrawSpriteByIndex:
    ASL A                       ; F7B3
    TAY                         ; F7B4
    LDA $9000,Y                 ; F7B5
    STA $04                     ; F7B8
    LDA $9001,Y                 ; F7BA
    STA $05                     ; F7BD
    BCC LF7CB                   ; F7BF
    LDA $9100,Y                 ; F7C1
    STA $04                     ; F7C4
    LDA $9101,Y                 ; F7C6
    STA $05                     ; F7C9
LF7CB:
    JSR DrawObjectSprites       ; F7CB
    RTS                         ; F7CE
; data region $3FF7CF-$3FF7FA (unused): bank 1FF $F7CF-$F7FB: LoadPaletteBlocks-style routine $F7CF (JSR $F7DC/$F7E4/$F7EC/$F7F4, RTS) and its four helpers (Y/X = $00/$00, $10/$04, $20/$08, $30/$0C, JSR CopyPaletteBlock, RTS); nothing calls them; the helpers run in Fungi, Sky Fighter, Road Race and Matching Diamonds
    .byte $20,$DC,$F7,$20,$E4,$F7,$20,$EC,$F7,$20,$F4,$F7,$60,$A0,$00,$A2
    .byte $00,$20,$FC,$F7,$60,$A0,$10,$A2,$04,$20,$FC,$F7,$60,$A0,$20,$A2
    .byte $08,$20,$FC,$F7,$60,$A0,$30,$A2,$0C,$20,$FC,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F7FC
    STA PaletteBytes+16,X       ; F7FE
    INY                         ; F801
    LDA ($04),Y                 ; F802
    STA PaletteBytes+17,X       ; F804
    INY                         ; F807
    LDA ($04),Y                 ; F808
    STA PaletteBytes+18,X       ; F80A
    INY                         ; F80D
    LDA ($04),Y                 ; F80E
    STA PaletteBytes+19,X       ; F810
    INY                         ; F813
    LDA ($04),Y                 ; F814
    STA PaletteBytes+48,X       ; F816
    INY                         ; F819
    LDA ($04),Y                 ; F81A
    STA PaletteBytes+49,X       ; F81C
    INY                         ; F81F
    LDA ($04),Y                 ; F820
    STA PaletteBytes+50,X       ; F822
    INY                         ; F825
    LDA ($04),Y                 ; F826
    STA PaletteBytes+51,X       ; F828
    INY                         ; F82B
    LDA ($04),Y                 ; F82C
    STA PaletteBytes+80,X       ; F82E
    INY                         ; F831
    LDA ($04),Y                 ; F832
    STA PaletteBytes+81,X       ; F834
    INY                         ; F837
    LDA ($04),Y                 ; F838
    STA PaletteBytes+82,X       ; F83A
    INY                         ; F83D
    LDA ($04),Y                 ; F83E
    STA PaletteBytes+83,X       ; F840
    INY                         ; F843
    LDA ($04),Y                 ; F844
    STA PaletteBytes+112,X      ; F846
    INY                         ; F849
    LDA ($04),Y                 ; F84A
    STA PaletteBytes+113,X      ; F84C
    INY                         ; F84F
    LDA ($04),Y                 ; F850
    STA PaletteBytes+114,X      ; F852
    INY                         ; F855
    LDA ($04),Y                 ; F856
    STA PaletteBytes+115,X      ; F858
    LDA PaletteBuffer,X         ; F85B
    STA PaletteBytes+16,X       ; F85E
    RTS                         ; F861
ProMain:
    CLD                         ; F862
    SEI                         ; F863
    LDX #$FF                    ; F864
    TXS                         ; F866
    LDA #$00                    ; F867
    STA PPUCTRL                 ; F869
    STA PPUMASK                 ; F86C
    STA PPUSCROLL               ; F86F
    STA PPUSCROLL               ; F872
    STA VT_TIMER_IRQOFF         ; F875
    LDX #$02                    ; F878
LF87A:
    BIT PPUSTATUS               ; F87A
    BPL LF87A                   ; F87D
LF87F:
    BIT PPUSTATUS               ; F87F
    BMI LF87F                   ; F882
    DEX                         ; F884
    BNE LF87A                   ; F885
    LDA #$C0                    ; F887
    STA JOY2                    ; F889
    LDX #$00                    ; F88C
    LDA #$3F                    ; F88E
    STA PPUADDR                 ; F890
    LDA #$00                    ; F893
    STA PPUADDR                 ; F895
LF898:
    LDA #$3F                    ; F898
    STA PPUDATA                 ; F89A
    DEX                         ; F89D
    BNE LF898                   ; F89E
    LDA #$20                    ; F8A0
    STA PPUADDR                 ; F8A2
    LDA #$00                    ; F8A5
    STA PPUADDR                 ; F8A7
    LDX #$00                    ; F8AA
    LDY #$00                    ; F8AC
LF8AE:
    LDA #$00                    ; F8AE
    STA PPUDATA                 ; F8B0
    INY                         ; F8B3
    BNE LF8AE                   ; F8B4
    INX                         ; F8B6
    CPX #$10                    ; F8B7
    BNE LF8AE                   ; F8B9
    LDA #$00                    ; F8BB
    LDX #$00                    ; F8BD
LF8BF:
    STA $00,X                   ; F8BF
    STA OAMBuffer,X             ; F8C1
    STA VramQueue,X             ; F8C4
    STA PaletteBuffer,X         ; F8C7
    STA $0500,X                 ; F8CA
    STA ComBoard+44,X           ; F8CD
    STA $0700,X                 ; F8D0
    INX                         ; F8D3
    BNE LF8BF                   ; F8D4
    LDA MenuArg2018             ; F8D6
    STA Reg2018_Shadow          ; F8D9
    LDA MenuArgChrBase          ; F8DB
    STA LaunchChrBase           ; F8DE
    LDA MenuArgSubGame          ; F8E0
    STA LaunchSubGame           ; F8E3
    LDA #$00                    ; F8E5
    STA SND_CHN                 ; F8E7
    LDA #<NMIAPPFun             ; F8EA
    STA NMIFunPtr               ; F8EC
    LDA #>NMIAPPFun             ; F8EE
    STA NMIFunPtrHi             ; F8F0
    LDA #<LFA94                 ; F8F2
    STA IRQFunPtr               ; F8F4
    LDA #>LFA94                 ; F8F6
    STA IRQFunPtrHi             ; F8F8
    LDA #$00                    ; F8FA
    STA IRQEnable               ; F8FC
    LDA #$FF                    ; F8FE
    STA PortC000Val             ; F900
    LDA #$80                    ; F902
    STA PPUCTRL                 ; F904
    LDA #$1E                    ; F907
    STA PPUMASK                 ; F909
    CLI                         ; F90C
PM_L0:
    LDA NMIFlag                 ; F90D
    ORA #$80                    ; F90F
    STA NMIFlag                 ; F911
    JSR ClrACTFun               ; F913
    JSR BiosKeyFun              ; F916
    JSR AllEVTCVTFun            ; F919
    JSR AllEVTPosiFun           ; F91C
    JSR RunStateMachineBanked   ; F91F
    JSR CheckHitsSlots0to1With2to8; F922
    JSR CheckHitsSlots0to1With9to13; F925
    JSR CheckHitsSlots2to8With9to13; F928
    JSR PlayerRunFun            ; F92B
    JSR AllEVTRunFun            ; F92E
    JSR AllEVTActFun            ; F931
    JSR ClearHitFlags           ; F934
    JSR DrawObjects             ; F937
    LDA NMIFlag                 ; F93A
    AND #$7F                    ; F93C
    STA NMIFlag                 ; F93E
    JSR WaitNMI                 ; F940
    JMP PM_L0                   ; F943
AllEVTCVTFun:
    LDX #$00                    ; F946
LF948:
    LDA EVTConvert,X            ; F948
    AND #$80                    ; F94B
    BEQ LF95A                   ; F94D
    LDA EVTPROBank,X            ; F94F
    STA AddrA000Bank            ; F952
    JSR MapRomA000              ; F954
    JSR EVTCVTFun               ; F957
LF95A:
    INX                         ; F95A
    CPX #$10                    ; F95B
    BNE LF948                   ; F95D
    RTS                         ; F95F
AllEVTPosiFun:
    LDX #$00                    ; F960
LF962:
    LDA EVTConvert,X            ; F962
    AND #$40                    ; F965
    BEQ LF96C                   ; F967
    JSR EVTPosiFun              ; F969
LF96C:
    INX                         ; F96C
    CPX #$10                    ; F96D
    BNE LF962                   ; F96F
    RTS                         ; F971
PlayerRunFun:
    LDX #$00                    ; F972
LF974:
    LDA EVTConvert,X            ; F974
    AND #$40                    ; F977
    BEQ LF986                   ; F979
    LDA EVTPROBank,X            ; F97B
    STA AddrA000Bank            ; F97E
    JSR MapRomA000              ; F980
    JSR EVTRunFun               ; F983
LF986:
    INX                         ; F986
    CPX #$02                    ; F987
    BNE LF974                   ; F989
    RTS                         ; F98B
AllEVTRunFun:
    LDX #$02                    ; F98C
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
    CPX #$10                    ; F9A1
    BNE LF98E                   ; F9A3
    RTS                         ; F9A5
AllEVTActFun:
    LDA NMIFlag                 ; F9A6
    AND #$F7                    ; F9A8
    STA NMIFlag                 ; F9AA
    LDX #$00                    ; F9AC
LF9AE:
    LDA EVTConvert,X            ; F9AE
    AND #$40                    ; F9B1
    BEQ LF9B8                   ; F9B3
    JSR EVTActFun               ; F9B5
LF9B8:
    INX                         ; F9B8
    CPX #$10                    ; F9B9
    BNE LF9AE                   ; F9BB
    RTS                         ; F9BD
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F9BE
LF9C0:
    LDA EVTConvert,X            ; F9C0
    AND #$40                    ; F9C3
    BEQ LF9DA                   ; F9C5
    LDA EVTSpeed,X              ; F9C7
    AND #$80                    ; F9CA
    BNE LF9DA                   ; F9CC
    LDA EVTYPosiL,X             ; F9CE
    STA EVTDispY,X              ; F9D1
    LDA EVTXPosiL,X             ; F9D4
    STA EVTDispX,X              ; F9D7
LF9DA:
    INX                         ; F9DA
    CPX #$10                    ; F9DB
    BNE LF9C0                   ; F9DD
    RTS                         ; F9DF
NMI:
    PHP                         ; F9E0
    PHA                         ; F9E1
    TXA                         ; F9E2
    PHA                         ; F9E3
    TYA                         ; F9E4
    PHA                         ; F9E5
    JSR JmpNMIFunPtr            ; F9E6
    LDA Addr8000Bank            ; F9E9
    PHA                         ; F9EB
    LDA #$06                    ; F9EC
    STA Addr8000Bank            ; F9EE
    JSR MapRom8000              ; F9F0
    JSR UpdateSound             ; F9F3
    PLA                         ; F9F6
    STA Addr8000Bank            ; F9F7
    JSR MapRom8000              ; F9F9
    PLA                         ; F9FC
    TAY                         ; F9FD
    PLA                         ; F9FE
    TAX                         ; F9FF
    PLA                         ; FA00
    PLP                         ; FA01
    RTI                         ; FA02
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA03
; data region $3FFA06-$3FFA06 (unused): bank 1FF $FA06: RTS after JMP (NMIFunPtr) at $FA03; no branch or jump reaches it
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA07
    LDA #$00                    ; FA0A
    STA NmiClearedBytes         ; FA0C
    STA NmiClearedBytes+1       ; FA0E
    STA NmiClearedBytes+2       ; FA10
    JSR RestartIrqTimer         ; FA12
    LDA PPUCTRL_Shadow          ; FA15
    AND #$7F                    ; FA17
    STA PPUCTRL                 ; FA19
    LDA PPUMASK_Shadow          ; FA1C
    AND #$E7                    ; FA1E
    STA PPUMASK                 ; FA20
    LDA NMIFlag                 ; FA23
    AND #$80                    ; FA25
    BNE LFA5A                   ; FA27
    LDA FrameCounter            ; FA29
    CLC                         ; FA2B
    ADC #$01                    ; FA2C
    STA FrameCounter            ; FA2E
    LDA FrameCounterMid         ; FA30
    ADC #$00                    ; FA32
    STA FrameCounterMid         ; FA34
    LDA FrameCounterHi          ; FA36
    ADC #$00                    ; FA38
    STA FrameCounterHi          ; FA3A
    JSR WriteChrBanks           ; FA3C
    JSR NmiVramBurst            ; FA3F
    JSR NmiVramBurstColumn      ; FA42
    JSR FlushVramQueue          ; FA45
    JSR UploadPalette           ; FA48
    LDA #$00                    ; FA4B
    STA VT_DMACTRL              ; FA4D
    LDA #$00                    ; FA50
    STA OAMADDR                 ; FA52
    LDA #$02                    ; FA55
    STA OAMDMA                  ; FA57
LFA5A:
    LDA ScrollX                 ; FA5A
    STA PPUSCROLL               ; FA5C
    LDA ScrollY                 ; FA5F
    STA PPUSCROLL               ; FA61
    LDA Reg4106_Shadow          ; FA64
    STA VT_4106                 ; FA66
    LDA Reg2010_Shadow          ; FA69
    STA VT_GFXCTRL1             ; FA6B
    LDA Reg2018_Shadow          ; FA6E
    STA VT_CHR_VA18             ; FA70
    LDA PPUCTRL_Shadow          ; FA73
    ORA #$80                    ; FA75
    STA PPUCTRL                 ; FA77
    LDA PPUMASK_Shadow          ; FA7A
    STA PPUMASK                 ; FA7C
    RTS                         ; FA7F
IRQ:
    PHP                         ; FA80
    PHA                         ; FA81
    TXA                         ; FA82
    PHA                         ; FA83
    TYA                         ; FA84
    PHA                         ; FA85
    JSR JmpIRQFunPtr            ; FA86
    PLA                         ; FA89
    TAY                         ; FA8A
    PLA                         ; FA8B
    TAX                         ; FA8C
    PLA                         ; FA8D
    PLP                         ; FA8E
    RTI                         ; FA8F
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FA90
; data region $3FFA93-$3FFA93 (unused): bank 1FF $FA93: RTS after JMP (IRQFunPtr) at $FA90; no branch or jump reaches it
    .byte $60
LFA94:
    LDY #$09                    ; FA94
LFA96:
    DEY                         ; FA96
    BNE LFA96                   ; FA97
    LDA #$00                    ; FA99
    STA VT_TIMER_IRQOFF         ; FA9B
    LDA IrqPpuAddrHi            ; FA9E
    STA PPUADDR                 ; FAA0
    LDA IrqPpuAddrLo            ; FAA3
    STA PPUADDR                 ; FAA5
    LDA IrqScrollX              ; FAA8
    STA PPUSCROLL               ; FAAA
    LDA IrqScrollY              ; FAAD
    STA PPUSCROLL               ; FAAF
    LDA IrqPPUCTRL              ; FAB2
    STA PPUCTRL                 ; FAB4
    LDA IrqPPUMASK              ; FAB7
    STA PPUMASK                 ; FAB9
    RTS                         ; FABC
LFABD:
    .byte $00
LFABE:
    .byte $00
LFABF:
    .byte $00
LFAC0:
    .byte $00
LFAC1:
    .byte $00
LFAC2:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAC3
    CLD                         ; FAC5
    SEI                         ; FAC6
    LDX #$FF                    ; FAC7
    TXS                         ; FAC9
    LDA #$00                    ; FACA
    STA PPUCTRL                 ; FACC
    STA PPUMASK                 ; FACF
    STA PPUSCROLL               ; FAD2
    STA PPUSCROLL               ; FAD5
    STA VT_TIMER_IRQOFF         ; FAD8
    LDA #$00                    ; FADB
    STA SND_CHN                 ; FADD
    LDA #$C0                    ; FAE0
    STA JOY2                    ; FAE2
LFAE5:
    LDA PPUSTATUS               ; FAE5
    BMI LFAE5                   ; FAE8
LFAEA:
    LDA PPUSTATUS               ; FAEA
    BPL LFAEA                   ; FAED
    LDA #$3F                    ; FAEF
    STA PPUADDR                 ; FAF1
    LDA #$00                    ; FAF4
    STA PPUADDR                 ; FAF6
    LDX #$00                    ; FAF9
LFAFB:
    LDA #$0E                    ; FAFB
    STA PPUDATA                 ; FAFD
    INX                         ; FB00
    BNE LFAFB                   ; FB01
    TYA                         ; FB03
    PHA                         ; FB04
    LDA LFABD,Y                 ; FB05
    PHA                         ; FB08
    LDA LFABE,Y                 ; FB09
    PHA                         ; FB0C
    LDA LFABF,Y                 ; FB0D
    PHA                         ; FB10
    LDA LFAC0,Y                 ; FB11
    PHA                         ; FB14
    LDA LFAC1,Y                 ; FB15
    PHA                         ; FB18
    LDA LFAC2,Y                 ; FB19
    PHA                         ; FB1C
    LDX #$00                    ; FB1D
LFB1F:
    LDA LFB31,X                 ; FB1F
    STA ReturnStub,X            ; FB22
    INX                         ; FB25
    TXA                         ; FB26
    CLC                         ; FB27
    ADC #$31                    ; FB28
    CMP #$5D                    ; FB2A
    BNE LFB1F                   ; FB2C
    JMP ReturnStub              ; FB2E
LFB31:
    .incbin "baserom.bin", $3FFB31, $04C9   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $3FFFFE-$3FFFFF (other): bank 1FF $FFFE: the CPU's IRQ/BRK vector (.addr IRQ $FA80); read by the CPU only on an interrupt, which no recording had
    .addr IRQ                   ; FFFE
