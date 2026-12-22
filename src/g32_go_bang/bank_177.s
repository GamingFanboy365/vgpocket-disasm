; Go Bang -- bank $177, file $2EE000-$2EFFFF, CPU $E000-$FFFF
; code 7086 bytes, CPU data 32, graphics 0, untouched 6076
.segment "BANK_177"

; data region $2EE000-$2EE000 (unused): bank 177 $E000: bank ID byte ($07, bank 7 in the game's numbering); nothing reads it
    .byte $07
; data region $2EE001-$2EE027 (unused): bank 177 $E001-$E027: five kernel routines for a software stack at $0600 with pointer $0D (init $0D = $FF; push A with X; pull with X; push with Y; pull with Y), each ending RTS; nothing calls them; the same bytes start the fixed bank of most games and never run in any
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
    STA $10                     ; E14D
    PLA                         ; E14F
    STA $11                     ; E150
    LDA ($10),Y                 ; E152
    STA $12                     ; E154
    INY                         ; E156
    LDA ($10),Y                 ; E157
    STA $13                     ; E159
    JMP ($0012)                 ; E15B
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
; data region $2EE17A-$2EE189 (unused): bank 177 $E17A-$E189: the kernel's SetStateMinor (STA $2E / RTS), NextStateMinor ($E17D) and IncStateMinor ($E187: INC $2E / RTS), names as in tools/symbols.py; nothing in Go Bang calls them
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
NmiVramBurst:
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
NmiVramColumnBurst:
; when $87 bit 5 is set: clears it, sets PPU increment 32 and pushes 30 bytes from the stack page to the PPU address in $8A/$8B (the column partner of NmiVramBurst, bit 4)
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
; data region $2EE2F9-$2EE2FA (code): code reachable from executed code but not decoded: BEQ fall-through at $E2C8
    STA PPUDATA                 ; E2F9
; data region $2EE2FC-$2EE367 (code): code reachable from executed code but not decoded: STA fall-through at $E2F9, reached by BEQ fall-through at $E2C8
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
    RTS                         ; E3CD
ClearPaletteBuffer:
    LDA #$0E                    ; E3CE
    STA $00                     ; E3D0
    LDA #$00                    ; E3D2
    STA $02                     ; E3D4
    LDA #$04                    ; E3D6
    STA $03                     ; E3D8
    LDA #$40                    ; E3DA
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
    STA a:$0010,Y               ; E45B
    INY                         ; E45E
    CPY #$05                    ; E45F
    BNE LE43E                   ; E461
    RTS                         ; E463
LE464:
; data region $2EE464-$2EE46D (table): bank 177: place values 10000, 1000, 100, 10, 1 for Divide32by16, low bytes at $E464 and high bytes at $E469, read by LDA $E464,Y / LDA $E469,Y at $E44C/$E451 with Y = 0-4 (CPY #$05 at $E45F)
    .byte $10,$E8,$64,$0A,$01
LE469:
    .byte $27,$03,$00,$00,$00
; data region $2EE46E-$2EE483 (unused): bank 177 $E46E-$E483: library routine nothing calls (adds $0E/$0F to the word at $009D + 2 x $97, RTS; Sub Hunter's $E486 with other addresses)
    .byte $A5,$97,$0A,$A8,$B9,$9D,$00,$18,$65,$0E,$99,$9D,$00,$B9,$9E,$00
    .byte $65,$0F,$99,$9E,$00,$60
SetTimerIrq:
; IRQEnable 0: $4103 = 0 (timer IRQ off); else PortC000Val to $4101/$4102 and a write to $4103+IRQEnable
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
LoadStageNumber:
    STA StageNumber             ; E4A8
    LDA #$00                    ; E4AA
    STA StageStartNametable     ; E4AC
    LDA Addr8000Bank            ; E4AE
    PHA                         ; E4B0
    JSR LoadStage               ; E4B1
    PLA                         ; E4B4
    STA Addr8000Bank            ; E4B5
    JSR MapRom8000              ; E4B7
    RTS                         ; E4BA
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
; data region $2EE4E2-$2EE4E6 (unused): bank 177 $E4E2-$E4E6: start of a routine nothing calls (LDA $30 / PHA / JSR $F07C / PLA / STA $30 / JSR MapRom8000 / RTS); no JSR/JMP or word points to $E4E2
    .byte $A5,$30,$48,$20,$7C,$F0,$68,$85,$30,$20,$8A,$E1,$60
ScreenOn:
    LDA PPUMASK_Shadow          ; E4EF
    ORA #$1E                    ; E4F1
    STA PPUMASK_Shadow          ; E4F3
    RTS                         ; E4F5
ScreenOff:
    JSR ClearPaletteBuffer      ; E4F6
    LDA PPUMASK_Shadow          ; E4F9
    AND #$F7                    ; E4FB
    AND #$EF                    ; E4FD
    STA PPUMASK_Shadow          ; E4FF
    RTS                         ; E501
; data region $2EE502-$2EE502 (unused): bank 177 $E502: first byte (LDA opcode) of the routine at $E502 (LDA $18 / ORA #$20 / STA $18 / RTS), which sets bit 5 of the PPUCTRL shadow $18 (8x16 sprites); nothing reaches it: it follows the RTS at $E501, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 170-177 gives $E502; the read flag in the log is only the discarded read after the RTS at $E501; the bytes after it are identified as a copy of kernel code found in other games
    .byte $A5,$18,$09,$20,$85,$18,$60
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E509
    AND #$DF                    ; E50B
    STA PPUCTRL_Shadow          ; E50D
    RTS                         ; E50F
    .byte $A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
JmpClrACTFun:
; a single JMP ClrACTFun
    JMP ClrACTFun               ; E51A
JmpBiosKeyFun:
; a single JMP BiosKeyFun
    JMP BiosKeyFun              ; E51D
EndFrame:
    JSR RandomNext              ; E520
    LDA PadPressed              ; E523
    BEQ LE52A                   ; E525
    JSR RandomNext              ; E527
LE52A:
    LDA NMIFlag                 ; E52A
    AND #$7F                    ; E52C
    STA NMIFlag                 ; E52E
    JSR WaitNMI                 ; E530
    LDA NMIFlag                 ; E533
    ORA #$80                    ; E535
    STA NMIFlag                 ; E537
    RTS                         ; E539
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; E53A
    STA $05                     ; E53C
    STA $04                     ; E53E
    LDA #$00                    ; E540
    STA $0F                     ; E542
    LDA $15                     ; E544
    BPL LE552                   ; E546
    LDA #$FF                    ; E548
    STA $05                     ; E54A
    STA $04                     ; E54C
    LDA #$01                    ; E54E
    STA $0F                     ; E550
LE552:
    LDA $14                     ; E552
    EOR $04                     ; E554
    CLC                         ; E556
    ADC $0F                     ; E557
    STA $00                     ; E559
    LDA $15                     ; E55B
    EOR $05                     ; E55D
    ADC #$00                    ; E55F
    STA $01                     ; E561
    LDA $13                     ; E563
    STA $07                     ; E565
    LDA $12                     ; E567
    STA $06                     ; E569
    LDA Addr8000Bank            ; E56B
    PHA                         ; E56D
    JSR ReadBankedWordTableSigned; E56E
    PLA                         ; E571
    STA Addr8000Bank            ; E572
    JSR MapRom8000              ; E574
    LDA $02                     ; E577
    CLC                         ; E579
    ADC #$80                    ; E57A
    CLC                         ; E57C
    ADC StageStartScrollX       ; E57D
    RTS                         ; E57F
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; E580
    STA $00                     ; E582
    LDA #$00                    ; E584
    STA $01                     ; E586
    LDA $13                     ; E588
    STA $07                     ; E58A
    LDA $12                     ; E58C
    STA $06                     ; E58E
    LDA Addr8000Bank            ; E590
    PHA                         ; E592
    JSR ReadBankedWordTable     ; E593
    PLA                         ; E596
    STA Addr8000Bank            ; E597
    JSR MapRom8000              ; E599
    LDA $02                     ; E59C
    CLC                         ; E59E
    ADC StageStartScrollY       ; E59F
    RTS                         ; E5A1
ReadBankedWordTableSigned:
; ROM bank $20 + ($06/$07 >> 7) at $8000; word at $8000 + 2 * (((($06/$07) >> 3) & $0F) * 256 + ($00/$01 / 4 & $FF)) -> $02/$03, then sign-applied with $04/$05 (EOR mask) and $0F (+1); its caller passes the absolute value of $14/$15 and $12/$13 and adds $80 + $59 to the result
; data region $2EE5A2-$2EE600 (unused): bank 177 $E5A2-$E600: ReadBankedWordTableSigned, kernel code that never runs: its only caller is JSR $E5A2 at $E56E in the kernel's signed table lookup $E53A-$E57F, which nothing calls (no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 170-177 gives $E53A, and the word $E5A2 occurs only as that JSR operand; see the line for its RTS at $E601); decodes cleanly to that RTS
; library code that never runs (static decode, see tools/libcode.py)
    LDA $06                     ; E5A2
    LSR $07                     ; E5A4
    ROR A                       ; E5A6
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
    CLC                         ; E5B9
    ADC #$20                    ; E5BA
    STA Addr8000Bank            ; E5BC
    JSR MapRom8000              ; E5BE
    LSR $01                     ; E5C1
    ROR $00                     ; E5C3
    LSR $01                     ; E5C5
    ROR $00                     ; E5C7
    LSR $07                     ; E5C9
    ROR $06                     ; E5CB
    LSR $07                     ; E5CD
    ROR $06                     ; E5CF
    LSR $07                     ; E5D1
    ROR $06                     ; E5D3
    LDA $06                     ; E5D5
    AND #$0F                    ; E5D7
    STA $01                     ; E5D9
    ASL $00                     ; E5DB
    ROL $01                     ; E5DD
    LDA $01                     ; E5DF
    ORA #$80                    ; E5E1
    STA $01                     ; E5E3
    LDY #$00                    ; E5E5
    LDA ($00),Y                 ; E5E7
    STA $02                     ; E5E9
    INY                         ; E5EB
    LDA ($00),Y                 ; E5EC
    STA $03                     ; E5EE
    LDA $02                     ; E5F0
    EOR $04                     ; E5F2
    CLC                         ; E5F4
    ADC $0F                     ; E5F5
    STA $02                     ; E5F7
    LDA $03                     ; E5F9
    EOR $05                     ; E5FB
    ADC #$00                    ; E5FD
    STA $03                     ; E5FF
; data region $2EE601-$2EE601 (unused): bank 177 $E601: the RTS that ends the kernel routine $E5A2-$E601 (ReadBankedWordTableSigned; STA $03 at $E5FF before it). That routine's only caller is JSR $E5A2 at $E56E in the kernel's signed table lookup $E53A-$E57F, and nothing reaches either routine: no JSR/JMP operand or branch from outside gives an instruction address in $E53A-$E57F, and no pointer word or lo/hi immediate pair in banks 170-177 gives its entry $E53A, and apart from that JSR the same holds for $E5A2-$E601, so this RTS is never executed; the read flag in the log is only the discarded read of the page-crossing BEQ at $E6E9; $E5A2-$E600 carry an earlier note of kind code (decoded statically from that JSR)
    RTS                         ; E601
ReadBankedWordTable:
; ROM bank $20 + $07 / 2 at $8000; word at $8000 + 2 * (((($06/$07) & $1FF) >> 3) * 64 OR ($00/$01 / 4 & $FF)) -> $02/$03; its caller passes $00/$01 = 0 and $12/$13 and adds $58 to the result
; library code that never runs (static decode, see tools/libcode.py)
    LDA $07                     ; E602
    LSR A                       ; E604
    CLC                         ; E605
    ADC #$20                    ; E606
    STA Addr8000Bank            ; E608
    JSR MapRom8000              ; E60A
    LSR $01                     ; E60D
    ROR $00                     ; E60F
    LSR $01                     ; E611
    ROR $00                     ; E613
    LDA $07                     ; E615
    AND #$01                    ; E617
    STA $07                     ; E619
    LSR $07                     ; E61B
    ROR $06                     ; E61D
    LSR $07                     ; E61F
    ROR $06                     ; E621
    LSR $07                     ; E623
    ROR $06                     ; E625
    ASL $06                     ; E627
    ROL $07                     ; E629
    ASL $06                     ; E62B
    ROL $07                     ; E62D
    ASL $06                     ; E62F
    ROL $07                     ; E631
    ASL $06                     ; E633
    ROL $07                     ; E635
    ASL $06                     ; E637
    ROL $07                     ; E639
    ASL $06                     ; E63B
    ROL $07                     ; E63D
    LDA $06                     ; E63F
    ORA $00                     ; E641
    STA $00                     ; E643
    LDA $07                     ; E645
    STA $01                     ; E647
    ASL $00                     ; E649
    ROL $01                     ; E64B
    LDA $01                     ; E64D
    ORA #$80                    ; E64F
    STA $01                     ; E651
    LDY #$00                    ; E653
    LDA ($00),Y                 ; E655
    STA $02                     ; E657
    INY                         ; E659
    LDA ($00),Y                 ; E65A
    STA $03                     ; E65C
    RTS                         ; E65E
LoadStage:
    LDA #$00                    ; E65F
    STA MapScrollRequest        ; E661
    LDA PPUCTRL_Shadow          ; E663
    AND #$7F                    ; E665
    STA PPUCTRL                 ; E667
    LDA PPUMASK_Shadow          ; E66A
    AND #$F7                    ; E66C
    AND #$EF                    ; E66E
    STA PPUMASK                 ; E670
    JSR ClearPaletteBuffer      ; E673
    JSR WaitVBlankStart         ; E676
    JSR UploadPalette           ; E679
    LDA Reg4106_Shadow          ; E67C
    STA VT_4106                 ; E67E
    LDA StageNumber             ; E681
    ASL A                       ; E683
    TAY                         ; E684
    LDA LC001,Y                 ; E685
    STA $04                     ; E688
    LDA LC001+1,Y               ; E68A
    STA $05                     ; E68D
    BCC LE69B                   ; E68F
    LDA LC101,Y                 ; E691
    STA $04                     ; E694
    LDA LC102,Y                 ; E696
    STA $05                     ; E699
LE69B:
    LDY #$00                    ; E69B
    LDA ($04),Y                 ; E69D
    STA StageLayout             ; E69F
    INY                         ; E6A1
    LDA ($04),Y                 ; E6A2
    STA StageGfxBits            ; E6A4
    INY                         ; E6A6
    LDA ($04),Y                 ; E6A7
    STA StageRecordByte2        ; E6A9
    INY                         ; E6AB
    LDA ($04),Y                 ; E6AC
    STA StageRecordByte3        ; E6AE
    INY                         ; E6B0
    LDA ($04),Y                 ; E6B1
    STA StageChrBank0           ; E6B3
    INY                         ; E6B5
    LDA ($04),Y                 ; E6B6
    STA StageChrBank1           ; E6B8
    INY                         ; E6BA
    LDA ($04),Y                 ; E6BB
    STA StageChrHiBits          ; E6BD
    INY                         ; E6BF
    LDA ($04),Y                 ; E6C0
    STA StageRecordByte7        ; E6C2
    INY                         ; E6C4
    LDA ($04),Y                 ; E6C5
    STA StageFirstScreen        ; E6C7
    INY                         ; E6C9
    LDA ($04),Y                 ; E6CA
    STA StageFirstScreen+1      ; E6CC
    INY                         ; E6CE
    LDA ($04),Y                 ; E6CF
    STA StagePalettePtr         ; E6D1
    INY                         ; E6D3
    LDA ($04),Y                 ; E6D4
    STA StagePalettePtr+1       ; E6D6
    LDA Reg2010_Shadow          ; E6D8
    AND #$6D                    ; E6DA
    ORA #$04                    ; E6DC
    ORA StageGfxBits            ; E6DE
    STA Reg2010_Shadow          ; E6E0
    STA VT_GFXCTRL1             ; E6E2
    LDA Reg2010_Shadow          ; E6E5
    AND #$10                    ; E6E7
    BEQ LE701                   ; E6E9
    LDA LaunchChrBase           ; E6EB
    CLC                         ; E6ED
    ADC #$00                    ; E6EE
    ASL A                       ; E6F0
    CLC                         ; E6F1
    ADC StageChrBank0           ; E6F2
    STA StageChrBank0           ; E6F4
    LDA LaunchChrBase           ; E6F6
    CLC                         ; E6F8
    ADC #$00                    ; E6F9
    ASL A                       ; E6FB
    CLC                         ; E6FC
    ADC StageChrBank1           ; E6FD
    STA StageChrBank1           ; E6FF
LE701:
    LDA Reg2010_Shadow          ; E701
    AND #$10                    ; E703
    BNE LE723                   ; E705
    LDA LaunchChrBase           ; E707
    CLC                         ; E709
    ADC #$00                    ; E70A
    ASL A                       ; E70C
    ASL A                       ; E70D
    ASL A                       ; E70E
    ASL A                       ; E70F
    CLC                         ; E710
    ADC StageChrBank0           ; E711
    STA StageChrBank0           ; E713
    LDA LaunchChrBase           ; E715
    CLC                         ; E717
    ADC #$00                    ; E718
    ASL A                       ; E71A
    ASL A                       ; E71B
    ASL A                       ; E71C
    ASL A                       ; E71D
    CLC                         ; E71E
    ADC StageChrBank1           ; E71F
    STA StageChrBank1           ; E721
LE723:
    LDA StageChrBank0           ; E723
    STA ChrBank0000             ; E725
    LDA StageChrBank1           ; E727
    STA ChrBank0800             ; E729
    JSR WriteChrBanks           ; E72B
    LDA Reg2018_Shadow          ; E72E
    AND #$F7                    ; E730
    ORA StageChrHiBits          ; E732
    STA Reg2018_Shadow          ; E734
    STA VT_CHR_VA18             ; E736
    JSR DrawStageNametables     ; E739
    LDA StagePalettePtr         ; E73C
    STA $04                     ; E73E
    LDA StagePalettePtr+1       ; E740
    STA $05                     ; E742
    LDY #$00                    ; E744
    LDX #$00                    ; E746
LE748:
    LDA ($04),Y                 ; E748
    STA PaletteBuffer,X         ; E74A
    INY                         ; E74D
    LDA ($04),Y                 ; E74E
    STA PaletteBytes+128,X      ; E750
    INY                         ; E753
    INX                         ; E754
    CPX #$10                    ; E755
    BNE LE748                   ; E757
    LDX #$00                    ; E759
LE75B:
    LDA ($04),Y                 ; E75B
    STA PaletteBytes+32,X       ; E75D
    INY                         ; E760
    LDA ($04),Y                 ; E761
    STA PaletteBytes+160,X      ; E763
    INY                         ; E766
    INX                         ; E767
    CPX #$10                    ; E768
    BNE LE75B                   ; E76A
    LDX #$00                    ; E76C
LE76E:
    LDA ($04),Y                 ; E76E
    STA PaletteBytes+64,X       ; E770
    INY                         ; E773
    LDA ($04),Y                 ; E774
    STA PaletteBytes+192,X      ; E776
    INY                         ; E779
    INX                         ; E77A
    CPX #$10                    ; E77B
    BNE LE76E                   ; E77D
    LDX #$00                    ; E77F
LE781:
    LDA ($04),Y                 ; E781
    STA PaletteBytes+96,X       ; E783
    INY                         ; E786
    LDA ($04),Y                 ; E787
    STA PaletteBytes+224,X      ; E789
    INY                         ; E78C
    INX                         ; E78D
    CPX #$10                    ; E78E
    BNE LE781                   ; E790
    LDA PaletteBuffer           ; E792
    STA PaletteBytes+8          ; E795
    STA PaletteBytes+16         ; E798
    STA PaletteBytes+24         ; E79B
    LDA StageStartNametable     ; E79E
    AND #$03                    ; E7A0
    STA $0F                     ; E7A2
    LDA PPUCTRL_Shadow          ; E7A4
    AND #$FC                    ; E7A6
    ORA $0F                     ; E7A8
    STA PPUCTRL_Shadow          ; E7AA
    LDA StageStartScrollY       ; E7AC
    STA ScrollY                 ; E7AE
    LDA StageStartScrollX       ; E7B0
    STA ScrollX                 ; E7B2
    JSR WaitVBlankStart         ; E7B4
    JSR UploadPalette           ; E7B7
    LDA ScrollX                 ; E7BA
    STA PPUSCROLL               ; E7BC
    LDA ScrollY                 ; E7BF
    STA PPUSCROLL               ; E7C1
    LDA Reg2010_Shadow          ; E7C4
    STA VT_GFXCTRL1             ; E7C6
    LDA PPUCTRL_Shadow          ; E7C9
    STA PPUCTRL                 ; E7CB
    LDA PPUMASK_Shadow          ; E7CE
    STA PPUMASK                 ; E7D0
    RTS                         ; E7D3
DrawStageNametables:
    LDA StageLayout             ; E7D4
    AND #$03                    ; E7D6
    JSR JumpTableA              ; E7D8
    .word DrawNametablesLayout0 ; E7DB
    .word DrawNametablesLayout1 ; E7DD
    .word DrawNametablesLayout2 ; E7DF
    .word DrawNametablesLayout3 ; E7E1
DrawNametablesLayout0:
    LDA #$00                    ; E7E3
    STA ScreenOffset            ; E7E5
    LDA #$00                    ; E7E7
    STA $00                     ; E7E9
    LDA #$20                    ; E7EB
    STA $01                     ; E7ED
    JSR DrawNametable           ; E7EF
    RTS                         ; E7F2
DrawNametablesLayout1:
    LDA #$00                    ; E7F3
    STA ScreenOffset            ; E7F5
    LDA #$00                    ; E7F7
    STA $00                     ; E7F9
    LDA #$20                    ; E7FB
    STA $01                     ; E7FD
    JSR DrawNametable           ; E7FF
    LDA #$01                    ; E802
    STA ScreenOffset            ; E804
    LDA #$00                    ; E806
    STA $00                     ; E808
    LDA #$2C                    ; E80A
    STA $01                     ; E80C
    JSR DrawNametable           ; E80E
    RTS                         ; E811
DrawNametablesLayout2:
    LDA #$00                    ; E812
    STA ScreenOffset            ; E814
    LDA #$00                    ; E816
    STA $00                     ; E818
    LDA #$20                    ; E81A
    STA $01                     ; E81C
    JSR DrawNametable           ; E81E
    LDA #$01                    ; E821
    STA ScreenOffset            ; E823
    LDA #$00                    ; E825
    STA $00                     ; E827
    LDA #$2C                    ; E829
    STA $01                     ; E82B
    JSR DrawNametable           ; E82D
    RTS                         ; E830
DrawNametablesLayout3:
    LDA #$00                    ; E831
    STA ScreenOffset            ; E833
    LDA #$00                    ; E835
    STA $00                     ; E837
    LDA #$20                    ; E839
    STA $01                     ; E83B
    JSR DrawNametable           ; E83D
    RTS                         ; E840
DrawNametable:
    LDA StageFirstScreen        ; E841
    CLC                         ; E843
    ADC ScreenOffset            ; E844
    STA $06                     ; E846
    LDA StageFirstScreen+1      ; E848
    ADC #$00                    ; E84A
    STA $07                     ; E84C
    LSR $06                     ; E84E
    ROR $07                     ; E850
    LSR $06                     ; E852
    ROR $07                     ; E854
    LSR $06                     ; E856
    ROR $07                     ; E858
    LDA #$03                    ; E85A
    CLC                         ; E85C
    ADC $06                     ; E85D
    STA $02                     ; E85F
    LDA #$00                    ; E861
    CLC                         ; E863
    ADC $07                     ; E864
    STA $03                     ; E866
    LDA $02                     ; E868
    STA Addr8000Bank            ; E86A
    JSR MapRom8000              ; E86C
    LDA StageFirstScreen        ; E86F
    CLC                         ; E871
    ADC ScreenOffset            ; E872
    AND #$07                    ; E874
    STA $07                     ; E876
    LDA StageFirstScreen+1      ; E878
    ADC #$00                    ; E87A
    STA $06                     ; E87C
    ASL $07                     ; E87E
    ASL $07                     ; E880
    LDA $07                     ; E882
    CLC                         ; E884
    ADC #$80                    ; E885
    STA $05                     ; E887
    LDA $06                     ; E889
    STA $04                     ; E88B
    LDA $01                     ; E88D
    STA PPUADDR                 ; E88F
    LDA $00                     ; E892
    STA PPUADDR                 ; E894
    LDA #$00                    ; E897
    STA $06                     ; E899
    LDA #$04                    ; E89B
    STA $07                     ; E89D
    LDY #$00                    ; E89F
LE8A1:
    LDA ($04),Y                 ; E8A1
    STA PPUDATA                 ; E8A3
    LDA $04                     ; E8A6
    CLC                         ; E8A8
    ADC #$01                    ; E8A9
    STA $04                     ; E8AB
    LDA $05                     ; E8AD
    ADC #$00                    ; E8AF
    STA $05                     ; E8B1
    LDA $06                     ; E8B3
    SEC                         ; E8B5
    SBC #$01                    ; E8B6
    STA $06                     ; E8B8
    LDA $07                     ; E8BA
    SBC #$00                    ; E8BC
    STA $07                     ; E8BE
    LDA $06                     ; E8C0
    ORA $07                     ; E8C2
    BNE LE8A1                   ; E8C4
    LDA $04                     ; E8C6
    SEC                         ; E8C8
    SBC #$40                    ; E8C9
    STA $04                     ; E8CB
    LDA $05                     ; E8CD
    SBC #$00                    ; E8CF
    STA $05                     ; E8D1
    LDA $01                     ; E8D3
    AND #$04                    ; E8D5
    STA $00                     ; E8D7
    LDA $01                     ; E8D9
    AND #$08                    ; E8DB
    LSR A                       ; E8DD
    ORA $00                     ; E8DE
    ASL A                       ; E8E0
    ASL A                       ; E8E1
    ASL A                       ; E8E2
    ASL A                       ; E8E3
    TAX                         ; E8E4
    LDY #$00                    ; E8E5
LE8E7:
    LDA ($04),Y                 ; E8E7
    STA AttrTableCopy,X         ; E8E9
    INX                         ; E8EC
    INY                         ; E8ED
    CPY #$40                    ; E8EE
    BNE LE8E7                   ; E8F0
    RTS                         ; E8F2
QueueScreenBlock:
    TYA                         ; E8F3
    PHA                         ; E8F4
    TXA                         ; E8F5
    PHA                         ; E8F6
    LDA Addr8000Bank            ; E8F7
    PHA                         ; E8F9
    LDA $05                     ; E8FA
    LSR A                       ; E8FC
    LSR A                       ; E8FD
    CLC                         ; E8FE
    ADC StageFirstScreen        ; E8FF
    LSR A                       ; E901
    LSR A                       ; E902
    LSR A                       ; E903
    CLC                         ; E904
    ADC #$03                    ; E905
    STA Addr8000Bank            ; E907
    JSR MapRom8000              ; E909
    LDA $05                     ; E90C
    AND #$03                    ; E90E
    STA $01                     ; E910
    LDA $05                     ; E912
    LSR A                       ; E914
    LSR A                       ; E915
    CLC                         ; E916
    ADC StageFirstScreen        ; E917
    AND #$07                    ; E919
    ASL A                       ; E91B
    ASL A                       ; E91C
    CLC                         ; E91D
    ADC $01                     ; E91E
    CLC                         ; E920
    ADC #$80                    ; E921
    STA $05                     ; E923
    LDA $03                     ; E925
    CLC                         ; E927
    AND #$0F                    ; E928
    ADC #$20                    ; E92A
    STA $03                     ; E92C
    LDX #$00                    ; E92E
LE930:
    LDY #$00                    ; E930
    TXA                         ; E932
    PHA                         ; E933
    LDX VramQueueWrite          ; E934
    LDA $03                     ; E936
    STA VramQueue,X             ; E938
    INX                         ; E93B
    LDA $02                     ; E93C
    STA VramQueue,X             ; E93E
    INX                         ; E941
    LDA $06                     ; E942
    SEC                         ; E944
    SBC #$01                    ; E945
    ORA #$40                    ; E947
    STA VramQueue,X             ; E949
    INX                         ; E94C
LE94D:
    LDA ($04),Y                 ; E94D
    STA VramQueue,X             ; E94F
    INX                         ; E952
    INY                         ; E953
    CPY $06                     ; E954
    BNE LE94D                   ; E956
    STX VramQueueWrite          ; E958
    PLA                         ; E95A
    TAX                         ; E95B
    LDA $04                     ; E95C
    CLC                         ; E95E
    ADC #$20                    ; E95F
    STA $04                     ; E961
    LDA $05                     ; E963
    ADC #$00                    ; E965
    STA $05                     ; E967
    LDA $02                     ; E969
    CLC                         ; E96B
    ADC #$20                    ; E96C
    STA $02                     ; E96E
    LDA $03                     ; E970
    ADC #$00                    ; E972
    STA $03                     ; E974
    INX                         ; E976
    CPX $07                     ; E977
    BNE LE930                   ; E979
    PLA                         ; E97B
    STA Addr8000Bank            ; E97C
    JSR MapRom8000              ; E97E
    PLA                         ; E981
    TAX                         ; E982
    PLA                         ; E983
    TAY                         ; E984
    RTS                         ; E985
QueueScreenBlock_2:
    TYA                         ; E986
    PHA                         ; E987
    TXA                         ; E988
    PHA                         ; E989
    LDA Addr8000Bank            ; E98A
    PHA                         ; E98C
    LDA $05                     ; E98D
    LSR A                       ; E98F
    LSR A                       ; E990
    CLC                         ; E991
    ADC StageFirstScreen        ; E992
    LSR A                       ; E994
    LSR A                       ; E995
    LSR A                       ; E996
    CLC                         ; E997
    ADC #$03                    ; E998
    STA Addr8000Bank            ; E99A
    JSR MapRom8000              ; E99C
    LDX #$00                    ; E99F
CopyScreenAttributeRow:
    LDY #$00                    ; E9A1
CopyScreenAttribute:
    TYA                         ; E9A3
    PHA                         ; E9A4
    STA ScreenOffset            ; E9A5
    CLC                         ; E9A7
    ADC $04                     ; E9A8
    STA $00                     ; E9AA
    LDA $05                     ; E9AC
    ADC #$00                    ; E9AE
    AND #$03                    ; E9B0
    STA $01                     ; E9B2
    LSR $01                     ; E9B4
    ROR $00                     ; E9B6
    LSR $01                     ; E9B8
    ROR $00                     ; E9BA
    LSR $01                     ; E9BC
    ROR $00                     ; E9BE
    LSR $01                     ; E9C0
    ROR $00                     ; E9C2
    LSR $01                     ; E9C4
    ROR $00                     ; E9C6
    LSR $01                     ; E9C8
    ROR $00                     ; E9CA
    LSR $01                     ; E9CC
    ROR $00                     ; E9CE
    ASL $00                     ; E9D0
    ASL $00                     ; E9D2
    ASL $00                     ; E9D4
    LDA $04                     ; E9D6
    CLC                         ; E9D8
    ADC ScreenOffset            ; E9D9
    AND #$1F                    ; E9DB
    LSR A                       ; E9DD
    LSR A                       ; E9DE
    CLC                         ; E9DF
    ADC $00                     ; E9E0
    CLC                         ; E9E2
    ADC #$C0                    ; E9E3
    STA $00                     ; E9E5
    LDA #$03                    ; E9E7
    STA $01                     ; E9E9
    LDA $05                     ; E9EB
    LSR A                       ; E9ED
    LSR A                       ; E9EE
    CLC                         ; E9EF
    ADC StageFirstScreen        ; E9F0
    AND #$07                    ; E9F2
    ASL A                       ; E9F4
    ASL A                       ; E9F5
    CLC                         ; E9F6
    ADC $01                     ; E9F7
    CLC                         ; E9F9
    ADC #$80                    ; E9FA
    STA $01                     ; E9FC
    LDY #$00                    ; E9FE
    LDA ($00),Y                 ; EA00
    STA $0E                     ; EA02
    LDA $04                     ; EA04
    CLC                         ; EA06
    ADC ScreenOffset            ; EA07
    AND #$40                    ; EA09
    LSR A                       ; EA0B
    LSR A                       ; EA0C
    LSR A                       ; EA0D
    LSR A                       ; EA0E
    LSR A                       ; EA0F
    STA $0F                     ; EA10
    LDA $04                     ; EA12
    CLC                         ; EA14
    ADC ScreenOffset            ; EA15
    AND #$02                    ; EA17
    LSR A                       ; EA19
    CLC                         ; EA1A
    ADC $0F                     ; EA1B
    TAY                         ; EA1D
    LDA $0E                     ; EA1E
    AND LEB18,Y                 ; EA20
CopyScreenAttributeShift:
    CPY #$00                    ; EA23
    BEQ LEA2D                   ; EA25
    LSR A                       ; EA27
    LSR A                       ; EA28
    DEY                         ; EA29
    JMP CopyScreenAttributeShift; EA2A
LEA2D:
    STA $0F                     ; EA2D
    PLA                         ; EA2F
    TAY                         ; EA30
    CLC                         ; EA31
    ADC $02                     ; EA32
    STA $00                     ; EA34
    LDA $03                     ; EA36
    ADC #$00                    ; EA38
    AND #$03                    ; EA3A
    STA $01                     ; EA3C
    TXA                         ; EA3E
    PHA                         ; EA3F
    TYA                         ; EA40
    PHA                         ; EA41
    LSR $01                     ; EA42
    ROR $00                     ; EA44
    LSR $01                     ; EA46
    ROR $00                     ; EA48
    LSR $01                     ; EA4A
    ROR $00                     ; EA4C
    LSR $01                     ; EA4E
    ROR $00                     ; EA50
    LSR $01                     ; EA52
    ROR $00                     ; EA54
    LSR $01                     ; EA56
    ROR $00                     ; EA58
    LSR $01                     ; EA5A
    ROR $00                     ; EA5C
    ASL $00                     ; EA5E
    ASL $00                     ; EA60
    ASL $00                     ; EA62
    LDA $02                     ; EA64
    CLC                         ; EA66
    ADC ScreenOffset            ; EA67
    AND #$1F                    ; EA69
    LSR A                       ; EA6B
    LSR A                       ; EA6C
    CLC                         ; EA6D
    ADC $00                     ; EA6E
    STA $00                     ; EA70
    LDA $03                     ; EA72
    AND #$04                    ; EA74
    ASL A                       ; EA76
    ASL A                       ; EA77
    ASL A                       ; EA78
    ASL A                       ; EA79
    CLC                         ; EA7A
    ADC $00                     ; EA7B
    TAX                         ; EA7D
    LDA $03                     ; EA7E
    AND #$FC                    ; EA80
    CLC                         ; EA82
    ADC #$03                    ; EA83
    CLC                         ; EA85
    ADC #$20                    ; EA86
    STA $01                     ; EA88
    LDA $00                     ; EA8A
    CLC                         ; EA8C
    ADC #$C0                    ; EA8D
    STA $00                     ; EA8F
    LDA $02                     ; EA91
    CLC                         ; EA93
    ADC ScreenOffset            ; EA94
    AND #$40                    ; EA96
    LSR A                       ; EA98
    LSR A                       ; EA99
    LSR A                       ; EA9A
    LSR A                       ; EA9B
    LSR A                       ; EA9C
    STA $0E                     ; EA9D
    LDA $02                     ; EA9F
    CLC                         ; EAA1
    ADC ScreenOffset            ; EAA2
    AND #$02                    ; EAA4
    LSR A                       ; EAA6
    CLC                         ; EAA7
    ADC $0E                     ; EAA8
    ASL A                       ; EAAA
    ASL A                       ; EAAB
    CLC                         ; EAAC
    ADC $0F                     ; EAAD
    TAY                         ; EAAF
    LDA AttrTableCopy,X         ; EAB0
    AND LEB2C,Y                 ; EAB3
    ORA LEB1C,Y                 ; EAB6
    STA AttrTableCopy,X         ; EAB9
    LDA AttrTableCopy,X         ; EABC
    STA $0E                     ; EABF
    LDX VramQueueWrite          ; EAC1
    LDA $01                     ; EAC3
    STA VramQueue,X             ; EAC5
    INX                         ; EAC8
    LDA $00                     ; EAC9
    STA VramQueue,X             ; EACB
    INX                         ; EACE
    LDA #$40                    ; EACF
    STA VramQueue,X             ; EAD1
    INX                         ; EAD4
    LDA $0E                     ; EAD5
    STA VramQueue,X             ; EAD7
    INX                         ; EADA
    STX VramQueueWrite          ; EADB
    PLA                         ; EADD
    TAY                         ; EADE
    PLA                         ; EADF
    TAX                         ; EAE0
    INY                         ; EAE1
    INY                         ; EAE2
    CPY $06                     ; EAE3
    BEQ LEAEA                   ; EAE5
    JMP CopyScreenAttribute     ; EAE7
LEAEA:
    LDA $04                     ; EAEA
    CLC                         ; EAEC
    ADC #$40                    ; EAED
    STA $04                     ; EAEF
    LDA $05                     ; EAF1
    ADC #$00                    ; EAF3
    STA $05                     ; EAF5
    LDA $02                     ; EAF7
    CLC                         ; EAF9
    ADC #$40                    ; EAFA
    STA $02                     ; EAFC
    LDA $03                     ; EAFE
    ADC #$00                    ; EB00
    STA $03                     ; EB02
    INX                         ; EB04
    INX                         ; EB05
    CPX $07                     ; EB06
    BEQ LEB0D                   ; EB08
    JMP CopyScreenAttributeRow  ; EB0A
LEB0D:
    PLA                         ; EB0D
    STA Addr8000Bank            ; EB0E
    JSR MapRom8000              ; EB10
    PLA                         ; EB13
    TAX                         ; EB14
    PLA                         ; EB15
    TAY                         ; EB16
    RTS                         ; EB17
LEB18:
; data region $2EEB18-$2EEB1B (table): attribute quadrant mask table, 4 entries, read by AND $EB18,Y at $EA20 with Y = quadrant 0-3 (bits $40 and $02 of the position)
    .byte $03,$0C,$30,$C0
LEB1C:
; data region $2EEB1C-$2EEB2B (table): attribute ORA mask table, 16 entries, read by ORA $EB1C,Y at $EAB6 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEB2C:
; data region $2EEB2C-$2EEB3B (table): attribute AND mask table, 16 entries, read by AND $EB2C,Y at $EAB3 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; EB3C
    AND #$7F                    ; EB3E
    STA PPUCTRL                 ; EB40
    LDA PPUMASK_Shadow          ; EB43
    AND #$F7                    ; EB45
    AND #$EF                    ; EB47
    STA PPUMASK                 ; EB49
    JSR ClearPaletteBuffer      ; EB4C
    JSR WaitVBlankStart         ; EB4F
    JSR UploadPalette           ; EB52
    LDA Reg4106_Shadow          ; EB55
    STA VT_4106                 ; EB57
    LDA MapNumber               ; EB5A
    ASL A                       ; EB5C
    TAY                         ; EB5D
    LDA RunGame,Y               ; EB5E
    STA $04                     ; EB61
    LDA RunGame+1,Y             ; EB63
    STA $05                     ; EB66
    BCC LEB74                   ; EB68
    LDA LC21C+1,Y               ; EB6A
    STA $04                     ; EB6D
    LDA LC21E,Y                 ; EB6F
    STA $05                     ; EB72
LEB74:
    LDY #$00                    ; EB74
    LDA ($04),Y                 ; EB76
    STA MapBank                 ; EB78
    INY                         ; EB7A
    LDA ($04),Y                 ; EB7B
    STA MapGfxBits              ; EB7D
    INY                         ; EB7F
    LDA ($04),Y                 ; EB80
    STA $00                     ; EB82
    INY                         ; EB84
    LDA ($04),Y                 ; EB85
    STA $01                     ; EB87
    LDA MapBank                 ; EB89
    STA Addr8000Bank            ; EB8B
    JSR MapRom8000              ; EB8D
    LDY #$00                    ; EB90
    LDA ($00),Y                 ; EB92
    STA MapHeight               ; EB94
    INY                         ; EB96
    LDA ($00),Y                 ; EB97
    STA MapWidth                ; EB99
    INY                         ; EB9B
    LDA ($00),Y                 ; EB9C
    STA MapBottomLimit          ; EB9E
    INY                         ; EBA0
    LDA ($00),Y                 ; EBA1
    STA MapBottomLimit+1        ; EBA3
    INY                         ; EBA5
    LDA ($00),Y                 ; EBA6
    STA MapRightLimit           ; EBA8
    INY                         ; EBAA
    LDA ($00),Y                 ; EBAB
    STA MapRightLimit+1         ; EBAD
    INY                         ; EBAF
    LDA ($00),Y                 ; EBB0
    STA MapChrBank0             ; EBB2
    INY                         ; EBB4
    LDA ($00),Y                 ; EBB5
    STA MapChrBank1             ; EBB7
    INY                         ; EBB9
    LDA ($00),Y                 ; EBBA
    STA MapChrHiBits            ; EBBC
    INY                         ; EBBE
    LDA ($00),Y                 ; EBBF
    STA MapHeaderByte           ; EBC1
    INY                         ; EBC3
    LDA ($00),Y                 ; EBC4
    STA MapScreenTable          ; EBC6
    INY                         ; EBC8
    LDA ($00),Y                 ; EBC9
    STA MapScreenTable+1        ; EBCB
    INY                         ; EBCD
    LDA ($00),Y                 ; EBCE
    STA MapMetatileTable        ; EBD0
    INY                         ; EBD2
    LDA ($00),Y                 ; EBD3
    STA MapMetatileTable+1      ; EBD5
    INY                         ; EBD7
    LDA ($00),Y                 ; EBD8
    STA MapPalettePtr           ; EBDA
    INY                         ; EBDC
    LDA ($00),Y                 ; EBDD
    STA MapPalettePtr+1         ; EBDF
    INY                         ; EBE1
    LDA ($00),Y                 ; EBE2
    STA MapScreenInfoTable      ; EBE4
    INY                         ; EBE6
    LDA ($00),Y                 ; EBE7
    STA MapScreenInfoTable+1    ; EBE9
    INY                         ; EBEB
    LDA ($00),Y                 ; EBEC
    STA MapHeaderWord78         ; EBEE
    INY                         ; EBF0
    LDA ($00),Y                 ; EBF1
    STA MapHeaderWord78+1       ; EBF3
    INY                         ; EBF5
    LDA ($00),Y                 ; EBF6
    STA MapHeaderWord7C         ; EBF8
    INY                         ; EBFA
    LDA ($00),Y                 ; EBFB
    STA MapHeaderWord7C+1       ; EBFD
    LDA #$00                    ; EBFF
    STA ScrollY                 ; EC01
    STA ScrollX                 ; EC03
    STA CamTileRow              ; EC05
    STA CamTileCol              ; EC07
    LDA #$00                    ; EC09
    STA MapClearedWord          ; EC0B
    STA MapClearedWord+1        ; EC0D
    STA MapScrollRequest        ; EC0F
    LDA Reg2010_Shadow          ; EC11
    AND #$6D                    ; EC13
    ORA #$04                    ; EC15
    ORA MapGfxBits              ; EC17
    STA Reg2010_Shadow          ; EC19
    STA VT_GFXCTRL1             ; EC1B
    LDA Reg2010_Shadow          ; EC1E
    AND #$10                    ; EC20
    BEQ LEC3A                   ; EC22
    LDA LaunchChrBase           ; EC24
    CLC                         ; EC26
    ADC #$00                    ; EC27
    ASL A                       ; EC29
    CLC                         ; EC2A
    ADC MapChrBank0             ; EC2B
    STA MapChrBank0             ; EC2D
    LDA LaunchChrBase           ; EC2F
    CLC                         ; EC31
    ADC #$00                    ; EC32
    ASL A                       ; EC34
    CLC                         ; EC35
    ADC MapChrBank1             ; EC36
    STA MapChrBank1             ; EC38
LEC3A:
    LDA Reg2010_Shadow          ; EC3A
    AND #$10                    ; EC3C
    BNE LEC5C                   ; EC3E
    LDA LaunchChrBase           ; EC40
    CLC                         ; EC42
    ADC #$00                    ; EC43
    ASL A                       ; EC45
    ASL A                       ; EC46
    ASL A                       ; EC47
    ASL A                       ; EC48
    CLC                         ; EC49
    ADC MapChrBank0             ; EC4A
    STA MapChrBank0             ; EC4C
    LDA LaunchChrBase           ; EC4E
    CLC                         ; EC50
    ADC #$00                    ; EC51
    ASL A                       ; EC53
    ASL A                       ; EC54
    ASL A                       ; EC55
    ASL A                       ; EC56
    CLC                         ; EC57
    ADC MapChrBank1             ; EC58
    STA MapChrBank1             ; EC5A
LEC5C:
    LDA MapChrBank0             ; EC5C
    STA ChrBank0000             ; EC5E
    LDA MapChrBank1             ; EC60
    STA ChrBank0800             ; EC62
    JSR WriteChrBanks           ; EC64
    LDA Reg2018_Shadow          ; EC67
    AND #$F7                    ; EC69
    ORA MapChrHiBits            ; EC6B
    STA Reg2018_Shadow          ; EC6D
    STA VT_CHR_VA18             ; EC6F
    JSR DrawMapScreen           ; EC72
    LDA CamScreenRow            ; EC75
    STA MapScreenRow            ; EC77
    LDA CamScreenCol            ; EC79
    STA MapScreenCol            ; EC7B
    LDA CamMetaRow              ; EC7D
    STA MapMetaRow              ; EC7F
    LDA CamMetaCol              ; EC81
    STA MapMetaCol              ; EC83
    LDA CamTileRow              ; EC85
    STA MapTileRow              ; EC87
    LDA CamTileCol              ; EC89
    STA MapTileCol              ; EC8B
    JSR GetMapScreenInfo        ; EC8D
    STA MapScrollFlags          ; EC90
    LDA MapPalettePtr           ; EC92
    STA $04                     ; EC94
    LDA MapPalettePtr+1         ; EC96
    STA $05                     ; EC98
    LDY #$00                    ; EC9A
    LDX #$00                    ; EC9C
LEC9E:
    LDA ($04),Y                 ; EC9E
    STA PaletteBuffer,X         ; ECA0
    INY                         ; ECA3
    LDA ($04),Y                 ; ECA4
    STA PaletteBytes+128,X      ; ECA6
    INY                         ; ECA9
    INX                         ; ECAA
    CPX #$10                    ; ECAB
    BNE LEC9E                   ; ECAD
    LDX #$00                    ; ECAF
LECB1:
    LDA ($04),Y                 ; ECB1
    STA PaletteBytes+32,X       ; ECB3
    INY                         ; ECB6
    LDA ($04),Y                 ; ECB7
    STA PaletteBytes+160,X      ; ECB9
    INY                         ; ECBC
    INX                         ; ECBD
    CPX #$10                    ; ECBE
    BNE LECB1                   ; ECC0
    LDX #$00                    ; ECC2
LECC4:
    LDA ($04),Y                 ; ECC4
    STA PaletteBytes+64,X       ; ECC6
    INY                         ; ECC9
    LDA ($04),Y                 ; ECCA
    STA PaletteBytes+192,X      ; ECCC
    INY                         ; ECCF
    INX                         ; ECD0
    CPX #$10                    ; ECD1
    BNE LECC4                   ; ECD3
    LDX #$00                    ; ECD5
LECD7:
    LDA ($04),Y                 ; ECD7
    STA PaletteBytes+96,X       ; ECD9
    INY                         ; ECDC
    LDA ($04),Y                 ; ECDD
    STA PaletteBytes+224,X      ; ECDF
    INY                         ; ECE2
    INX                         ; ECE3
    CPX #$10                    ; ECE4
    BNE LECD7                   ; ECE6
    LDA PaletteBuffer           ; ECE8
    STA PaletteBytes+8          ; ECEB
    STA PaletteBytes+16         ; ECEE
    STA PaletteBytes+24         ; ECF1
    JSR WaitVBlankStart         ; ECF4
    JSR UploadPalette           ; ECF7
    LDA ScrollX                 ; ECFA
    STA PPUSCROLL               ; ECFC
    LDA ScrollY                 ; ECFF
    STA PPUSCROLL               ; ED01
    LDA Reg2010_Shadow          ; ED04
    STA VT_GFXCTRL1             ; ED06
    LDA PPUCTRL_Shadow          ; ED09
    STA PPUCTRL                 ; ED0B
    LDA PPUMASK_Shadow          ; ED0E
    STA PPUMASK                 ; ED10
    RTS                         ; ED13
; data region $2EED14-$2EED21 (unused): bank 177 $ED14-$ED21: the first 14 bytes of the kernel map routine at $ED14, a redraw of the whole map screen from the camera position: LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 (camera row to draw row), LDA #$1E (30 tile rows), then the row loop $ED22-$ED5B (PHA, column position, JSR $EDA5, wait for the frame, next row, BNE $ED22 at $ED5A) and RTS at $ED5C; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 170-177 gives $ED14, and the loop at $ED22 is entered only by its own BNE; no recording runs it (the loop is decoded statically)
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LED22:
    PHA                         ; ED22
    LDA CamScreenCol            ; ED23
    STA MapScreenCol            ; ED25
    LDA CamMetaCol              ; ED27
    STA MapMetaCol              ; ED29
    LDA CamTileCol              ; ED2B
    STA MapTileCol              ; ED2D
    JSR BuildMapRow             ; ED2F
    JSR WaitVBlankStart         ; ED32
    JSR NmiVramBurst            ; ED35
    INC MapTileRow              ; ED38
    LDA MapTileRow              ; ED3A
    CMP #$1E                    ; ED3C
    BNE LED42                   ; ED3E
    LDA #$00                    ; ED40
LED42:
    STA MapTileRow              ; ED42
    AND #$01                    ; ED44
    BNE LED56                   ; ED46
    INC MapMetaRow              ; ED48
    LDA MapMetaRow              ; ED4A
    CMP #$10                    ; ED4C
    BCC LED56                   ; ED4E
    LDA #$00                    ; ED50
    STA MapMetaRow              ; ED52
    INC MapScreenRow            ; ED54
LED56:
    PLA                         ; ED56
    SEC                         ; ED57
    SBC #$01                    ; ED58
    BNE LED22                   ; ED5A
    RTS                         ; ED5C
DrawMapScreen:
    LDA CamScreenCol            ; ED5D
    STA MapScreenCol            ; ED5F
    LDA CamMetaCol              ; ED61
    STA MapMetaCol              ; ED63
    LDA CamTileCol              ; ED65
    STA MapTileCol              ; ED67
    LDA #$20                    ; ED69
LED6B:
    PHA                         ; ED6B
    LDA CamScreenRow            ; ED6C
    STA MapScreenRow            ; ED6E
    LDA CamMetaRow              ; ED70
    STA MapMetaRow              ; ED72
    LDA CamTileRow              ; ED74
    STA MapTileRow              ; ED76
    JSR BuildMapColumn          ; ED78
    JSR WaitVBlankStart         ; ED7B
    JSR NmiVramColumnBurst      ; ED7E
    JSR FlushVramQueue          ; ED81
    INC MapTileCol              ; ED84
    LDA MapTileCol              ; ED86
    AND #$3F                    ; ED88
    STA MapTileCol              ; ED8A
    AND #$01                    ; ED8C
    BNE LED9E                   ; ED8E
    INC MapMetaCol              ; ED90
    LDA MapMetaCol              ; ED92
    CMP #$10                    ; ED94
    BCC LED9E                   ; ED96
    LDA #$00                    ; ED98
    STA MapMetaCol              ; ED9A
    INC MapScreenCol            ; ED9C
LED9E:
    PLA                         ; ED9E
    SEC                         ; ED9F
    SBC #$01                    ; EDA0
    BNE LED6B                   ; EDA2
    RTS                         ; EDA4
BuildMapRow:
    JSR MapRowOffset            ; EDA5
    LDA #$10                    ; EDA8
    STA $10                     ; EDAA
LEDAC:
    JSR MapScreenIndex          ; EDAC
    JSR MapMetatileOffset       ; EDAF
    JSR GetMapMetatile          ; EDB2
    LDA MapTileCol              ; EDB5
    AND #$1F                    ; EDB7
    TAX                         ; EDB9
    LDA ($04),Y                 ; EDBA
    STA MapRowStrip,X           ; EDBC
    INY                         ; EDBF
    INX                         ; EDC0
    LDA ($04),Y                 ; EDC1
    STA MapRowStrip,X           ; EDC3
    JSR SetMetatileAttribute    ; EDC6
    INC MapTileCol              ; EDC9
    INC MapTileCol              ; EDCB
    LDA MapTileCol              ; EDCD
    AND #$1F                    ; EDCF
    STA MapTileCol              ; EDD1
    AND #$01                    ; EDD3
    BNE LEDE5                   ; EDD5
    INC MapMetaCol              ; EDD7
    LDA MapMetaCol              ; EDD9
    CMP #$10                    ; EDDB
    BCC LEDE5                   ; EDDD
    LDA #$00                    ; EDDF
    STA MapMetaCol              ; EDE1
    INC MapScreenCol            ; EDE3
LEDE5:
    DEC $10                     ; EDE5
    BNE LEDAC                   ; EDE7
    LDA MapScrollRequest        ; EDE9
    ORA #$10                    ; EDEB
    STA MapScrollRequest        ; EDED
    LDA MapTileRow              ; EDEF
    STA MapRowPpuAddr           ; EDF1
    LDA #$00                    ; EDF3
    STA MapRowPpuAddr+1         ; EDF5
    ASL MapRowPpuAddr           ; EDF7
    ROL MapRowPpuAddr+1         ; EDF9
    ASL MapRowPpuAddr           ; EDFB
    ROL MapRowPpuAddr+1         ; EDFD
    ASL MapRowPpuAddr           ; EDFF
    ROL MapRowPpuAddr+1         ; EE01
    ASL MapRowPpuAddr           ; EE03
    ROL MapRowPpuAddr+1         ; EE05
    ASL MapRowPpuAddr           ; EE07
    ROL MapRowPpuAddr+1         ; EE09
    LDA MapRowPpuAddr+1         ; EE0B
    CLC                         ; EE0D
    ADC #$20                    ; EE0E
    STA MapRowPpuAddr+1         ; EE10
    LDA #$23                    ; EE12
    STA $01                     ; EE14
    LDA MapTileCol              ; EE16
    LSR A                       ; EE18
    LSR A                       ; EE19
    CLC                         ; EE1A
    ADC #$C0                    ; EE1B
    STA $00                     ; EE1D
    LDA MapTileRow              ; EE1F
    AND #$1C                    ; EE21
    ASL A                       ; EE23
    CLC                         ; EE24
    ADC $00                     ; EE25
    STA $00                     ; EE27
    LDA #$08                    ; EE29
    STA $0F                     ; EE2B
    LDA $00                     ; EE2D
    AND #$3F                    ; EE2F
    TAY                         ; EE31
    LDX VramQueueWrite          ; EE32
LEE34:
    LDA $01                     ; EE34
    STA VramQueue,X             ; EE36
    INX                         ; EE39
    LDA $00                     ; EE3A
    STA VramQueue,X             ; EE3C
    INX                         ; EE3F
    LDA #$00                    ; EE40
    STA VramQueue,X             ; EE42
    INX                         ; EE45
    LDA AttrTableCopy,Y         ; EE46
    STA VramQueue,X             ; EE49
    INX                         ; EE4C
    LDA $00                     ; EE4D
    CLC                         ; EE4F
    ADC #$01                    ; EE50
    STA $00                     ; EE52
    TYA                         ; EE54
    CLC                         ; EE55
    ADC #$01                    ; EE56
    TAY                         ; EE58
    DEC $0F                     ; EE59
    BNE LEE34                   ; EE5B
    STX VramQueueWrite          ; EE5D
    RTS                         ; EE5F
BuildMapColumn:
    JSR MapRowOffset            ; EE60
    LDA #$0F                    ; EE63
    STA $10                     ; EE65
LEE67:
    JSR MapScreenIndex          ; EE67
    JSR MapMetatileOffset       ; EE6A
    JSR GetMapMetatile          ; EE6D
    LDA MapTileRow              ; EE70
    AND #$1F                    ; EE72
    TAX                         ; EE74
    LDA ($04),Y                 ; EE75
    STA MapColumnStrip,X        ; EE77
    INY                         ; EE7A
    INY                         ; EE7B
    INX                         ; EE7C
    LDA ($04),Y                 ; EE7D
    STA MapColumnStrip,X        ; EE7F
    JSR SetMetatileAttribute_2  ; EE82
    INC MapTileRow              ; EE85
    INC MapTileRow              ; EE87
    LDA MapTileRow              ; EE89
    CMP #$1E                    ; EE8B
    BNE LEE91                   ; EE8D
    LDA #$00                    ; EE8F
LEE91:
    STA MapTileRow              ; EE91
    AND #$01                    ; EE93
    BNE LEEA5                   ; EE95
    INC MapMetaRow              ; EE97
    LDA MapMetaRow              ; EE99
    CMP #$10                    ; EE9B
    BCC LEEA5                   ; EE9D
    LDA #$00                    ; EE9F
    STA MapMetaRow              ; EEA1
    INC MapScreenRow            ; EEA3
LEEA5:
    DEC $10                     ; EEA5
    BNE LEE67                   ; EEA7
    LDA MapScrollRequest        ; EEA9
    ORA #$20                    ; EEAB
    STA MapScrollRequest        ; EEAD
    LDA MapTileCol              ; EEAF
    STA MapColPpuAddr           ; EEB1
    LDA #$20                    ; EEB3
    STA MapColPpuAddr+1         ; EEB5
    LDA #$23                    ; EEB7
    STA $01                     ; EEB9
    LDA MapTileCol              ; EEBB
    LSR A                       ; EEBD
    LSR A                       ; EEBE
    CLC                         ; EEBF
    ADC #$C0                    ; EEC0
    STA $00                     ; EEC2
    LDA #$08                    ; EEC4
    STA $0F                     ; EEC6
    LDA MapTileCol              ; EEC8
    LSR A                       ; EECA
    LSR A                       ; EECB
    TAY                         ; EECC
    LDX VramQueueWrite          ; EECD
LEECF:
    LDA $01                     ; EECF
    STA VramQueue,X             ; EED1
    INX                         ; EED4
    LDA $00                     ; EED5
    STA VramQueue,X             ; EED7
    INX                         ; EEDA
    LDA #$00                    ; EEDB
    STA VramQueue,X             ; EEDD
    INX                         ; EEE0
    LDA AttrTableCopy,Y         ; EEE1
    STA VramQueue,X             ; EEE4
    INX                         ; EEE7
    LDA $00                     ; EEE8
    CLC                         ; EEEA
    ADC #$08                    ; EEEB
    STA $00                     ; EEED
    TYA                         ; EEEF
    CLC                         ; EEF0
    ADC #$08                    ; EEF1
    TAY                         ; EEF3
    DEC $0F                     ; EEF4
    BNE LEECF                   ; EEF6
    STX VramQueueWrite          ; EEF8
    RTS                         ; EEFA
MapRowOffset:
    LDA MapScreenRow            ; EEFB
    STA $00                     ; EEFD
    LDA MapWidth                ; EEFF
    ASL A                       ; EF01
    STA $01                     ; EF02
    JSR Multiply8x8             ; EF04
    LDA MapScreenRow            ; EF07
    STA $03                     ; EF09
    RTS                         ; EF0B
MapScreenIndex:
    LDA $02                     ; EF0C
    STA ScreenOffset            ; EF0E
    LDA MapScreenRow            ; EF10
    CMP $03                     ; EF12
    BEQ MapScreenIndexAddX      ; EF14
    BCC LEF26                   ; EF16
    LDA ScreenOffset            ; EF18
    CLC                         ; EF1A
    ADC MapWidth                ; EF1B
    CLC                         ; EF1D
    ADC MapWidth                ; EF1E
    STA ScreenOffset            ; EF20
    JSR MapScreenIndexAddX      ; EF22
    RTS                         ; EF25
LEF26:
    LDA ScreenOffset            ; EF26
    SEC                         ; EF28
    SBC MapWidth                ; EF29
    SEC                         ; EF2B
    SBC MapWidth                ; EF2C
    STA ScreenOffset            ; EF2E
    JSR MapScreenIndexAddX      ; EF30
    RTS                         ; EF33
MapScreenIndexAddX:
    LDA MapScreenCol            ; EF34
    ASL A                       ; EF36
    CLC                         ; EF37
    ADC ScreenOffset            ; EF38
    STA ScreenOffset            ; EF3A
    RTS                         ; EF3C
MapMetatileOffset:
    LDA MapMetaRow              ; EF3D
    ASL A                       ; EF3F
    ASL A                       ; EF40
    ASL A                       ; EF41
    ASL A                       ; EF42
    CLC                         ; EF43
    ADC MapMetaCol              ; EF44
    STA CurObjSlot              ; EF46
    RTS                         ; EF48
GetMapMetatile:
    LDA ScreenOffset            ; EF49
    TAY                         ; EF4B
    LDA (MapScreenTable),Y      ; EF4C
    STA $04                     ; EF4E
    INY                         ; EF50
    LDA (MapScreenTable),Y      ; EF51
    STA $05                     ; EF53
    LDY CurObjSlot              ; EF55
    LDA ($04),Y                 ; EF57
    STA $04                     ; EF59
    STA $00                     ; EF5B
    LDA #$00                    ; EF5D
    STA $05                     ; EF5F
    STA $01                     ; EF61
    ASL $04                     ; EF63
    ROL $05                     ; EF65
    ASL $04                     ; EF67
    ROL $05                     ; EF69
    LDA $04                     ; EF6B
    CLC                         ; EF6D
    ADC $00                     ; EF6E
    STA $04                     ; EF70
    LDA $05                     ; EF72
    ADC $01                     ; EF74
    STA $05                     ; EF76
    LDA $04                     ; EF78
    CLC                         ; EF7A
    ADC MapMetatileTable        ; EF7B
    STA $04                     ; EF7D
    LDA $05                     ; EF7F
    ADC MapMetatileTable+1      ; EF81
    STA $05                     ; EF83
    LDA MapTileRow              ; EF85
    AND #$01                    ; EF87
    ASL A                       ; EF89
    TAY                         ; EF8A
    LDA MapTileCol              ; EF8B
    AND #$01                    ; EF8D
    BEQ LEF92                   ; EF8F
    INY                         ; EF91
LEF92:
    RTS                         ; EF92
; data region $2EEF93-$2EEFA0 (unused): bank 177 $EF93-$EFA0: start of a map routine nothing calls ($EF93-$F006: metatile from the screen table ($78) at row/column $16/$17, two bytes of it stored side by side at $7C00 + offset; RTS at $F006)
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $2EEFBF-$2EF014 (unused): bank 177 $EFBF-$F014: rest of the uncalled map routine at $EF93 and start of its twin at $F007 (the same lookup, the two bytes stored one above the other, Y = 0 and $20; RTS at $F07B), which nothing calls either
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $2EF033-$2EF07B (unused): bank 177 $F033-$F07B: rest of the uncalled map routine at $F007
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
    LDA MapScrollRequest        ; F07C
    CMP #$00                    ; F07E
    BEQ LF0E5                   ; F080
    CMP #$FF                    ; F082
    BEQ LF0E5                   ; F084
    CMP #$80                    ; F086
    BNE LF0E5                   ; F088
    LDA MapInfoBank             ; F08A
    STA Addr8000Bank            ; F08C
    JSR MapRom8000              ; F08E
    JSR UpdateScreenScrollFlags ; F091
    JSR LimitMapScrollX         ; F094
    JSR LimitMapScrollX_2       ; F097
    JSR ApplyMapScroll          ; F09A
    LDA MapBank                 ; F09D
    STA Addr8000Bank            ; F09F
    JSR MapRom8000              ; F0A1
    JSR DrawMapEdgeRight        ; F0A4
    JSR DrawMapEdgeLeft         ; F0A7
    JSR DrawMapEdgeBottom       ; F0AA
    JSR DrawMapEdgeTop          ; F0AD
    JSR MoveMapCamera           ; F0B0
    LDA #$00                    ; F0B3
    STA $01                     ; F0B5
    LDA MapSpeedY               ; F0B7
    BPL LF0BF                   ; F0B9
    LDA #$FF                    ; F0BB
    STA $01                     ; F0BD
LF0BF:
    LDA CameraY                 ; F0BF
    CLC                         ; F0C1
    ADC MapSpeedY               ; F0C2
    STA CameraY                 ; F0C4
    LDA CameraY+1               ; F0C6
    ADC $01                     ; F0C8
    STA CameraY+1               ; F0CA
    LDA #$00                    ; F0CC
    STA $01                     ; F0CE
    LDA MapSpeedX               ; F0D0
    BPL LF0D8                   ; F0D2
    LDA #$FF                    ; F0D4
    STA $01                     ; F0D6
LF0D8:
    LDA CameraX                 ; F0D8
    CLC                         ; F0DA
    ADC MapSpeedX               ; F0DB
    STA CameraX                 ; F0DD
    LDA CameraX+1               ; F0DF
    ADC $01                     ; F0E1
    STA CameraX+1               ; F0E3
LF0E5:
    RTS                         ; F0E5
ApplyMapScroll:
    LDA MapScrollFlags          ; F0E6
    AND #$01                    ; F0E8
    BEQ LF106                   ; F0EA
    LDA MapSpeedX               ; F0EC
    CMP #$80                    ; F0EE
    BCS LF106                   ; F0F0
    LDA ScrollX                 ; F0F2
    CLC                         ; F0F4
    ADC MapSpeedX               ; F0F5
    STA ScrollX                 ; F0F7
    LSR A                       ; F0F9
    LSR A                       ; F0FA
    LSR A                       ; F0FB
    CMP CamTileCol              ; F0FC
    BEQ LF106                   ; F0FE
    LDA MapScrollRequest        ; F100
    ORA #$01                    ; F102
    STA MapScrollRequest        ; F104
LF106:
    LDA MapScrollFlags          ; F106
    AND #$02                    ; F108
    BEQ LF126                   ; F10A
    LDA MapSpeedX               ; F10C
    CMP #$80                    ; F10E
    BCC LF126                   ; F110
    LDA ScrollX                 ; F112
    CLC                         ; F114
    ADC MapSpeedX               ; F115
    STA ScrollX                 ; F117
    LSR A                       ; F119
    LSR A                       ; F11A
    LSR A                       ; F11B
    CMP CamTileCol              ; F11C
    BEQ LF126                   ; F11E
    LDA MapScrollRequest        ; F120
    ORA #$02                    ; F122
    STA MapScrollRequest        ; F124
LF126:
    LDA MapScrollFlags          ; F126
    AND #$04                    ; F128
    BEQ LF14C                   ; F12A
    LDA MapSpeedY               ; F12C
    CMP #$80                    ; F12E
    BCS LF14C                   ; F130
    LDA ScrollY                 ; F132
    CLC                         ; F134
    ADC MapSpeedY               ; F135
    CMP #$F0                    ; F137
    BCC LF13D                   ; F139
    LDA #$00                    ; F13B
LF13D:
    STA ScrollY                 ; F13D
    LSR A                       ; F13F
    LSR A                       ; F140
    LSR A                       ; F141
    CMP CamTileRow              ; F142
    BEQ LF14C                   ; F144
    LDA MapScrollRequest        ; F146
    ORA #$04                    ; F148
    STA MapScrollRequest        ; F14A
LF14C:
    LDA MapScrollFlags          ; F14C
    AND #$08                    ; F14E
    BEQ LF171                   ; F150
    LDA MapSpeedY               ; F152
    CMP #$80                    ; F154
    BCC LF171                   ; F156
    LDA ScrollY                 ; F158
    CLC                         ; F15A
    ADC MapSpeedY               ; F15B
    BCS LF162                   ; F15D
    SEC                         ; F15F
    SBC #$10                    ; F160
LF162:
    STA ScrollY                 ; F162
    LSR A                       ; F164
    LSR A                       ; F165
    LSR A                       ; F166
    CMP CamTileRow              ; F167
    BEQ LF171                   ; F169
    LDA MapScrollRequest        ; F16B
    ORA #$08                    ; F16D
    STA MapScrollRequest        ; F16F
LF171:
    RTS                         ; F171
MoveMapCamera:
    LDA MapScrollRequest        ; F172
    AND #$01                    ; F174
    BEQ LF1A2                   ; F176
    INC CamTileCol              ; F178
    LDA CamTileCol              ; F17A
    AND #$1F                    ; F17C
    STA CamTileCol              ; F17E
    AND #$01                    ; F180
    BNE LF1A2                   ; F182
    INC CamMetaCol              ; F184
    LDA CamMetaCol              ; F186
    CMP #$10                    ; F188
    BCC LF1A2                   ; F18A
    LDA #$00                    ; F18C
    STA CamMetaCol              ; F18E
    INC CamScreenCol            ; F190
    LDA MapWrapFlags            ; F192
    AND #$40                    ; F194
    BEQ LF1A2                   ; F196
    LDA CamScreenCol            ; F198
    CMP MapWidth                ; F19A
    BNE LF1A2                   ; F19C
    LDA #$00                    ; F19E
    STA CamScreenCol            ; F1A0
LF1A2:
    LDA MapScrollRequest        ; F1A2
    AND #$02                    ; F1A4
    BEQ LF1D5                   ; F1A6
    DEC CamTileCol              ; F1A8
    LDA CamTileCol              ; F1AA
    AND #$1F                    ; F1AC
    STA CamTileCol              ; F1AE
    AND #$01                    ; F1B0
    BEQ LF1D5                   ; F1B2
    DEC CamMetaCol              ; F1B4
    LDA CamMetaCol              ; F1B6
    CMP #$FF                    ; F1B8
    BCC LF1D5                   ; F1BA
    LDA #$0F                    ; F1BC
    STA CamMetaCol              ; F1BE
    DEC CamScreenCol            ; F1C0
    LDA MapWrapFlags            ; F1C2
    AND #$40                    ; F1C4
    BEQ LF1D5                   ; F1C6
    LDA CamScreenCol            ; F1C8
    CMP #$FF                    ; F1CA
    BNE LF1D5                   ; F1CC
    LDA MapWidth                ; F1CE
    SEC                         ; F1D0
    SBC #$01                    ; F1D1
    STA CamScreenCol            ; F1D3
LF1D5:
    LDA MapScrollRequest        ; F1D5
    AND #$04                    ; F1D7
    BEQ LF209                   ; F1D9
    INC CamTileRow              ; F1DB
    LDA CamTileRow              ; F1DD
    CMP #$1E                    ; F1DF
    BNE LF1E5                   ; F1E1
    LDA #$00                    ; F1E3
LF1E5:
    STA CamTileRow              ; F1E5
    AND #$01                    ; F1E7
    BNE LF209                   ; F1E9
    INC CamMetaRow              ; F1EB
    LDA CamMetaRow              ; F1ED
    CMP #$10                    ; F1EF
    BCC LF209                   ; F1F1
    LDA #$00                    ; F1F3
    STA CamMetaRow              ; F1F5
    INC CamScreenRow            ; F1F7
    LDA MapWrapFlags            ; F1F9
    AND #$80                    ; F1FB
    BEQ LF209                   ; F1FD
    LDA CamScreenRow            ; F1FF
    CMP MapHeight               ; F201
    BNE LF209                   ; F203
    LDA #$00                    ; F205
    STA CamScreenRow            ; F207
LF209:
    LDA MapScrollRequest        ; F209
    AND #$08                    ; F20B
    BEQ LF240                   ; F20D
    DEC CamTileRow              ; F20F
    LDA CamTileRow              ; F211
    CMP #$FF                    ; F213
    BNE LF219                   ; F215
    LDA #$1D                    ; F217
LF219:
    STA CamTileRow              ; F219
    AND #$01                    ; F21B
    BEQ LF240                   ; F21D
    DEC CamMetaRow              ; F21F
    LDA CamMetaRow              ; F221
    CMP #$FF                    ; F223
    BCC LF240                   ; F225
    LDA #$0F                    ; F227
    STA CamMetaRow              ; F229
    DEC CamScreenRow            ; F22B
    LDA MapWrapFlags            ; F22D
    AND #$80                    ; F22F
    BEQ LF240                   ; F231
    LDA CamScreenRow            ; F233
    CMP #$FF                    ; F235
    BNE LF240                   ; F237
    LDA MapHeight               ; F239
    SEC                         ; F23B
    SBC #$01                    ; F23C
    STA CamScreenRow            ; F23E
LF240:
    RTS                         ; F240
DrawMapEdgeRight:
    LDA MapScrollRequest        ; F241
    AND #$01                    ; F243
    BEQ LF27F                   ; F245
    LDA CamScreenRow            ; F247
    STA MapScreenRow            ; F249
    LDA CamScreenCol            ; F24B
    STA MapScreenCol            ; F24D
    LDA CamMetaRow              ; F24F
    STA MapMetaRow              ; F251
    LDA CamMetaCol              ; F253
    CLC                         ; F255
    ADC #$10                    ; F256
    CMP #$10                    ; F258
    BCC LF26D                   ; F25A
    INC MapScreenCol            ; F25C
    PHA                         ; F25E
    LDA MapScreenCol            ; F25F
    CMP MapWidth                ; F261
    BNE LF269                   ; F263
    LDA #$00                    ; F265
    STA MapScreenCol            ; F267
LF269:
    PLA                         ; F269
    SEC                         ; F26A
    SBC #$10                    ; F26B
LF26D:
    STA MapMetaCol              ; F26D
    LDA CamTileRow              ; F26F
    STA MapTileRow              ; F271
    LDA CamTileCol              ; F273
    CLC                         ; F275
    ADC #$20                    ; F276
    AND #$1F                    ; F278
    STA MapTileCol              ; F27A
    JSR BuildMapColumn          ; F27C
LF27F:
    RTS                         ; F27F
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; F280
    AND #$02                    ; F282
    BEQ LF2A1                   ; F284
    LDA CamScreenRow            ; F286
    STA MapScreenRow            ; F288
    LDA CamScreenCol            ; F28A
    STA MapScreenCol            ; F28C
    LDA CamMetaRow              ; F28E
    STA MapMetaRow              ; F290
    LDA CamMetaCol              ; F292
    STA MapMetaCol              ; F294
    LDA CamTileRow              ; F296
    STA MapTileRow              ; F298
    LDA CamTileCol              ; F29A
    STA MapTileCol              ; F29C
    JSR BuildMapColumn          ; F29E
LF2A1:
    RTS                         ; F2A1
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; F2A2
    AND #$04                    ; F2A4
    BEQ LF2E5                   ; F2A6
    LDA CamScreenRow            ; F2A8
    STA MapScreenRow            ; F2AA
    LDA CamScreenCol            ; F2AC
    STA MapScreenCol            ; F2AE
    LDA CamMetaRow              ; F2B0
    CLC                         ; F2B2
    ADC #$0F                    ; F2B3
    CMP #$10                    ; F2B5
    BCC LF2CA                   ; F2B7
    INC MapScreenRow            ; F2B9
    PHA                         ; F2BB
    LDA MapScreenRow            ; F2BC
    CMP MapHeight               ; F2BE
    BNE LF2C6                   ; F2C0
    LDA #$00                    ; F2C2
    STA MapScreenRow            ; F2C4
LF2C6:
    PLA                         ; F2C6
    SEC                         ; F2C7
    SBC #$10                    ; F2C8
LF2CA:
    STA MapMetaRow              ; F2CA
    LDA CamMetaCol              ; F2CC
    STA MapMetaCol              ; F2CE
    LDA CamTileRow              ; F2D0
    CLC                         ; F2D2
    ADC #$1E                    ; F2D3
    CMP #$1E                    ; F2D5
    BCC LF2DC                   ; F2D7
    SEC                         ; F2D9
    SBC #$1E                    ; F2DA
LF2DC:
    STA MapTileRow              ; F2DC
    LDA CamTileCol              ; F2DE
    STA MapTileCol              ; F2E0
    JSR BuildMapRow             ; F2E2
LF2E5:
    RTS                         ; F2E5
DrawMapEdgeTop:
    LDA MapScrollRequest        ; F2E6
    AND #$08                    ; F2E8
    BEQ LF307                   ; F2EA
    LDA CamScreenRow            ; F2EC
    STA MapScreenRow            ; F2EE
    LDA CamScreenCol            ; F2F0
    STA MapScreenCol            ; F2F2
    LDA CamMetaRow              ; F2F4
    STA MapMetaRow              ; F2F6
    LDA CamMetaCol              ; F2F8
    STA MapMetaCol              ; F2FA
    LDA CamTileRow              ; F2FC
    STA MapTileRow              ; F2FE
    LDA CamTileCol              ; F300
    STA MapTileCol              ; F302
    JSR BuildMapRow             ; F304
LF307:
    RTS                         ; F307
LimitMapScrollX:
    LDA MapWrapFlags            ; F308
    AND #$40                    ; F30A
    BNE LF34B                   ; F30C
    LDA MapSpeedX               ; F30E
    CMP #$80                    ; F310
    BCS LF32D                   ; F312
    LDA #$10                    ; F314
    STA $0F                     ; F316
    JSR CheckMapRightEdge       ; F318
    BCC LF32D                   ; F31B
    LDA ScrollX                 ; F31D
    AND #$0F                    ; F31F
    BEQ LF329                   ; F321
    LDA MapScrollFlags          ; F323
    AND #$01                    ; F325
    BNE LF32D                   ; F327
LF329:
    LDA #$00                    ; F329
    STA MapSpeedX               ; F32B
LF32D:
    LDA MapSpeedX               ; F32D
    CMP #$80                    ; F32F
    BCC LF34B                   ; F331
    LDA CamScreenCol            ; F333
    BNE LF34B                   ; F335
    LDA CamMetaCol              ; F337
    BNE LF34B                   ; F339
    LDA ScrollX                 ; F33B
    AND #$0F                    ; F33D
    BEQ LF347                   ; F33F
    LDA MapScrollFlags          ; F341
    AND #$02                    ; F343
    BNE LF34B                   ; F345
LF347:
    LDA #$00                    ; F347
    STA MapSpeedX               ; F349
LF34B:
    LDA MapWrapFlags            ; F34B
    AND #$80                    ; F34D
    BNE LF38E                   ; F34F
    LDA MapSpeedY               ; F351
    CMP #$80                    ; F353
    BCS LF370                   ; F355
    LDA #$0F                    ; F357
    STA $0F                     ; F359
    JSR CheckMapBottomEdge      ; F35B
    BCC LF370                   ; F35E
    LDA ScrollY                 ; F360
    AND #$0F                    ; F362
    BEQ LF36C                   ; F364
    LDA MapScrollFlags          ; F366
    AND #$04                    ; F368
    BNE LF370                   ; F36A
LF36C:
    LDA #$00                    ; F36C
    STA MapSpeedY               ; F36E
LF370:
    LDA MapSpeedY               ; F370
    CMP #$80                    ; F372
    BCC LF38E                   ; F374
    LDA CamScreenRow            ; F376
    BNE LF38E                   ; F378
    LDA CamMetaRow              ; F37A
    BNE LF38E                   ; F37C
    LDA ScrollY                 ; F37E
    AND #$0F                    ; F380
    BEQ LF38A                   ; F382
    LDA MapScrollFlags          ; F384
    AND #$08                    ; F386
    BNE LF38E                   ; F388
LF38A:
    LDA #$00                    ; F38A
    STA MapSpeedY               ; F38C
LF38E:
    RTS                         ; F38E
GetMapScreenInfo:
    LDA MapScreenRow            ; F38F
    STA $00                     ; F391
    LDA MapWidth                ; F393
    STA $01                     ; F395
    JSR Multiply8x8             ; F397
    LDA $02                     ; F39A
    CLC                         ; F39C
    ADC MapScreenCol            ; F39D
    TAY                         ; F39F
    LDA (MapScreenInfoTable),Y  ; F3A0
    RTS                         ; F3A2
LimitMapScrollX_2:
    LDA MapWrapFlags            ; F3A3
    AND #$40                    ; F3A5
    BNE LF418                   ; F3A7
    LDA MapSpeedX               ; F3A9
    CMP #$80                    ; F3AB
    BCS LF3E2                   ; F3AD
    LDA MapTileCol              ; F3AF
    AND #$01                    ; F3B1
    BEQ LF3E2                   ; F3B3
    LDA ScrollX                 ; F3B5
    CLC                         ; F3B7
    ADC MapSpeedX               ; F3B8
    LSR A                       ; F3BA
    LSR A                       ; F3BB
    LSR A                       ; F3BC
    CMP MapTileCol              ; F3BD
    BEQ LF3E2                   ; F3BF
    LDA #$11                    ; F3C1
    STA $0F                     ; F3C3
    JSR CheckMapRightEdge       ; F3C5
    BCS LF3D9                   ; F3C8
    LDA MapMetaCol              ; F3CA
    CMP #$0F                    ; F3CC
    BCC LF3E2                   ; F3CE
    INC MapScreenCol            ; F3D0
    JSR GetMapScreenInfo        ; F3D2
    AND #$01                    ; F3D5
    BNE LF3E2                   ; F3D7
LF3D9:
    LDA #$08                    ; F3D9
    SEC                         ; F3DB
    SBC ScrollX                 ; F3DC
    AND #$07                    ; F3DE
    STA MapSpeedX               ; F3E0
LF3E2:
    LDA MapSpeedX               ; F3E2
    CMP #$80                    ; F3E4
    BCC LF418                   ; F3E6
    LDA MapTileCol              ; F3E8
    AND #$01                    ; F3EA
    BNE LF418                   ; F3EC
    LDA ScrollX                 ; F3EE
    CLC                         ; F3F0
    ADC MapSpeedX               ; F3F1
    LSR A                       ; F3F3
    LSR A                       ; F3F4
    LSR A                       ; F3F5
    CMP MapTileCol              ; F3F6
    BEQ LF418                   ; F3F8
    LDA MapScreenCol            ; F3FA
    ORA MapMetaCol              ; F3FC
    BEQ LF40D                   ; F3FE
    LDA MapMetaCol              ; F400
    BNE LF418                   ; F402
    DEC MapScreenCol            ; F404
    JSR GetMapScreenInfo        ; F406
    AND #$02                    ; F409
    BNE LF418                   ; F40B
LF40D:
    LDA ScrollX                 ; F40D
    AND #$07                    ; F40F
    EOR #$FF                    ; F411
    CLC                         ; F413
    ADC #$01                    ; F414
    STA MapSpeedX               ; F416
LF418:
    LDA MapWrapFlags            ; F418
    AND #$80                    ; F41A
    BNE LF48D                   ; F41C
    LDA MapSpeedY               ; F41E
    CMP #$80                    ; F420
    BCS LF457                   ; F422
    LDA MapTileRow              ; F424
    AND #$01                    ; F426
    BEQ LF457                   ; F428
    LDA ScrollY                 ; F42A
    CLC                         ; F42C
    ADC MapSpeedY               ; F42D
    LSR A                       ; F42F
    LSR A                       ; F430
    LSR A                       ; F431
    CMP MapTileRow              ; F432
    BEQ LF457                   ; F434
    LDA #$10                    ; F436
    STA $0F                     ; F438
    JSR CheckMapBottomEdge      ; F43A
    BCS LF44E                   ; F43D
    LDA MapMetaRow              ; F43F
    CMP #$0E                    ; F441
    BCC LF457                   ; F443
    INC MapScreenRow            ; F445
    JSR GetMapScreenInfo        ; F447
    AND #$04                    ; F44A
    BNE LF457                   ; F44C
LF44E:
    LDA #$08                    ; F44E
    SEC                         ; F450
    SBC ScrollY                 ; F451
    AND #$07                    ; F453
    STA MapSpeedY               ; F455
LF457:
    LDA MapSpeedY               ; F457
    CMP #$80                    ; F459
    BCC LF48D                   ; F45B
    LDA MapTileRow              ; F45D
    AND #$01                    ; F45F
    BNE LF48D                   ; F461
    LDA ScrollY                 ; F463
    CLC                         ; F465
    ADC MapSpeedY               ; F466
    LSR A                       ; F468
    LSR A                       ; F469
    LSR A                       ; F46A
    CMP MapTileRow              ; F46B
    BEQ LF48D                   ; F46D
    LDA MapScreenRow            ; F46F
    ORA MapMetaRow              ; F471
    BEQ LF482                   ; F473
    LDA MapMetaRow              ; F475
    BNE LF48D                   ; F477
    DEC MapScreenRow            ; F479
    JSR GetMapScreenInfo        ; F47B
    AND #$08                    ; F47E
    BNE LF48D                   ; F480
LF482:
    LDA ScrollY                 ; F482
    AND #$07                    ; F484
    EOR #$FF                    ; F486
    CLC                         ; F488
    ADC #$01                    ; F489
    STA MapSpeedY               ; F48B
LF48D:
    RTS                         ; F48D
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; F48E
    STA MapScreenRow            ; F490
    LDA CamScreenCol            ; F492
    STA MapScreenCol            ; F494
    LDA CamMetaRow              ; F496
    STA MapMetaRow              ; F498
    LDA CamMetaCol              ; F49A
    STA MapMetaCol              ; F49C
    LDA CamTileRow              ; F49E
    STA MapTileRow              ; F4A0
    LDA CamTileCol              ; F4A2
    STA MapTileCol              ; F4A4
    LDA MapScrollFlags          ; F4A6
    AND #$50                    ; F4A8
    BNE LF4EA                   ; F4AA
    LDA MapMetaRow              ; F4AC
    BNE LF4CB                   ; F4AE
    LDA MapTileRow              ; F4B0
    AND #$01                    ; F4B2
    BNE LF4CB                   ; F4B4
    LDA ScrollY                 ; F4B6
    AND #$07                    ; F4B8
    BNE LF4CB                   ; F4BA
    LDA MapScrollFlags          ; F4BC
    AND #$03                    ; F4BE
    STA MapScrollFlags          ; F4C0
    JSR GetMapScreenInfo        ; F4C2
    AND #$0C                    ; F4C5
    ORA MapScrollFlags          ; F4C7
    STA MapScrollFlags          ; F4C9
LF4CB:
    LDA MapMetaCol              ; F4CB
    BNE LF4EA                   ; F4CD
    LDA MapTileCol              ; F4CF
    AND #$01                    ; F4D1
    BNE LF4EA                   ; F4D3
    LDA ScrollX                 ; F4D5
    AND #$07                    ; F4D7
    BNE LF4EA                   ; F4D9
    LDA MapScrollFlags          ; F4DB
    AND #$0C                    ; F4DD
    STA MapScrollFlags          ; F4DF
    JSR GetMapScreenInfo        ; F4E1
    AND #$03                    ; F4E4
    ORA MapScrollFlags          ; F4E6
    STA MapScrollFlags          ; F4E8
LF4EA:
    RTS                         ; F4EA
CheckMapRightEdge:
    LDA CamScreenCol            ; F4EB
    STA $00                     ; F4ED
    LDA #$00                    ; F4EF
    STA $01                     ; F4F1
    ASL $00                     ; F4F3
    ROL $01                     ; F4F5
    ASL $00                     ; F4F7
    ROL $01                     ; F4F9
    ASL $00                     ; F4FB
    ROL $01                     ; F4FD
    ASL $00                     ; F4FF
    ROL $01                     ; F501
    LDA $00                     ; F503
    CLC                         ; F505
    ADC CamMetaCol              ; F506
    STA $00                     ; F508
    LDA $01                     ; F50A
    ADC #$00                    ; F50C
    STA $01                     ; F50E
    LDA $00                     ; F510
    CLC                         ; F512
    ADC $0F                     ; F513
    STA $00                     ; F515
    LDA $01                     ; F517
    ADC #$00                    ; F519
    STA $01                     ; F51B
    LDA $00                     ; F51D
    SEC                         ; F51F
    SBC MapRightLimit           ; F520
    LDA $01                     ; F522
    SBC MapRightLimit+1         ; F524
    RTS                         ; F526
CheckMapBottomEdge:
    LDA CamScreenRow            ; F527
    STA $00                     ; F529
    LDA #$00                    ; F52B
    STA $01                     ; F52D
    ASL $00                     ; F52F
    ROL $01                     ; F531
    ASL $00                     ; F533
    ROL $01                     ; F535
    ASL $00                     ; F537
    ROL $01                     ; F539
    ASL $00                     ; F53B
    ROL $01                     ; F53D
    LDA $00                     ; F53F
    CLC                         ; F541
    ADC CamMetaRow              ; F542
    STA $00                     ; F544
    LDA $01                     ; F546
    ADC #$00                    ; F548
    STA $01                     ; F54A
    LDA $00                     ; F54C
    CLC                         ; F54E
    ADC $0F                     ; F54F
    STA $00                     ; F551
    LDA $01                     ; F553
    ADC #$00                    ; F555
    STA $01                     ; F557
    LDA $00                     ; F559
    SEC                         ; F55B
    SBC MapBottomLimit          ; F55C
    LDA $01                     ; F55E
    SBC MapBottomLimit+1        ; F560
    RTS                         ; F562
SetMetatileAttribute:
    LDA MapTileRow              ; F563
    AND #$1C                    ; F565
    ASL A                       ; F567
    ASL A                       ; F568
    ASL A                       ; F569
    ORA MapTileCol              ; F56A
    LSR A                       ; F56C
    LSR A                       ; F56D
    TAX                         ; F56E
    LDA MapTileCol              ; F56F
    AND #$02                    ; F571
    LSR A                       ; F573
    LSR A                       ; F574
    PHP                         ; F575
    LDA MapTileRow              ; F576
    AND #$02                    ; F578
    LSR A                       ; F57A
    PLP                         ; F57B
    ROL A                       ; F57C
    ASL A                       ; F57D
    ASL A                       ; F57E
    LDY #$04                    ; F57F
    CLC                         ; F581
    ADC ($04),Y                 ; F582
    TAY                         ; F584
    LDA AttrTableCopy,X         ; F585
    AND LF5D1,Y                 ; F588
    ORA LF5C1,Y                 ; F58B
    STA AttrTableCopy,X         ; F58E
    RTS                         ; F591
SetMetatileAttribute_2:
    LDA MapTileRow              ; F592
    AND #$1C                    ; F594
    ASL A                       ; F596
    ASL A                       ; F597
    ASL A                       ; F598
    ORA MapTileCol              ; F599
    LSR A                       ; F59B
    LSR A                       ; F59C
    TAX                         ; F59D
    LDA MapTileCol              ; F59E
    AND #$02                    ; F5A0
    LSR A                       ; F5A2
    LSR A                       ; F5A3
    PHP                         ; F5A4
    LDA MapTileRow              ; F5A5
    AND #$02                    ; F5A7
    LSR A                       ; F5A9
    PLP                         ; F5AA
    ROL A                       ; F5AB
    ASL A                       ; F5AC
    ASL A                       ; F5AD
    LDY #$04                    ; F5AE
    CLC                         ; F5B0
    ADC ($04),Y                 ; F5B1
    TAY                         ; F5B3
    LDA AttrTableCopy,X         ; F5B4
    AND LF5D1,Y                 ; F5B7
    ORA LF5C1,Y                 ; F5BA
    STA AttrTableCopy,X         ; F5BD
    RTS                         ; F5C0
LF5C1:
; data region $2EF5C1-$2EF5D0 (table): attribute ORA mask table, 16 entries, read by ORA $F5C1,Y at $F58B with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF5D1:
; data region $2EF5D1-$2EF5E0 (table): attribute AND mask table, 16 entries, read by AND $F5D1,Y at $F588 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
    LDA Addr8000Bank            ; F5E1
    PHA                         ; F5E3
    LDA MapInfoBank             ; F5E4
    STA Addr8000Bank            ; F5E6
    JSR MapRom8000              ; F5E8
    LDA $13                     ; F5EB
    STA $00                     ; F5ED
    LDA MapWidth                ; F5EF
    STA $01                     ; F5F1
    JSR Multiply8x8             ; F5F3
    LDA $02                     ; F5F6
    CLC                         ; F5F8
    ADC $15                     ; F5F9
    ASL A                       ; F5FB
    TAY                         ; F5FC
    LDA (MapHeaderWord78),Y     ; F5FD
    STA $04                     ; F5FF
    INY                         ; F601
    LDA (MapHeaderWord78),Y     ; F602
    STA $05                     ; F604
    LDA $12                     ; F606
    AND #$F0                    ; F608
    STA $0F                     ; F60A
    LDA $14                     ; F60C
    LSR A                       ; F60E
    LSR A                       ; F60F
    LSR A                       ; F610
    LSR A                       ; F611
    CLC                         ; F612
    ADC $0F                     ; F613
    TAY                         ; F615
    LDA ($04),Y                 ; F616
    STA $04                     ; F618
    LDA #$00                    ; F61A
    STA $05                     ; F61C
    ASL $04                     ; F61E
    ROL $05                     ; F620
    ASL $04                     ; F622
    ROL $05                     ; F624
    LDA $04                     ; F626
    CLC                         ; F628
    ADC MapHeaderWord7C         ; F629
    STA $04                     ; F62B
    LDA $05                     ; F62D
    ADC MapHeaderWord7C+1       ; F62F
    STA $05                     ; F631
    LDA $12                     ; F633
    AND #$08                    ; F635
    LSR A                       ; F637
    LSR A                       ; F638
    STA $0F                     ; F639
    LDA $14                     ; F63B
    AND #$08                    ; F63D
    LSR A                       ; F63F
    LSR A                       ; F640
    LSR A                       ; F641
    CLC                         ; F642
    ADC $0F                     ; F643
    TAY                         ; F645
    LDA ($04),Y                 ; F646
    TAY                         ; F648
    PLA                         ; F649
    STA Addr8000Bank            ; F64A
    JSR MapRom8000              ; F64C
    TYA                         ; F64F
    RTS                         ; F650
; data region $2EF651-$2EF653 (unused): bank 177 $F651-$F653: the first two instructions of the kernel map routine at $F651: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in and return in A the metatile number at the position $12-$15 from the screen table ($72); PLA at $F689 restores the bank, RTS at $F690; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 170-177 gives $F651; $F654, where the static decode starts, is no entry of its own (the PLA at $F689 takes what this PHA pushes); no recording runs it
    .byte $A5,$30,$48
    LDA MapBank                 ; F654
    STA Addr8000Bank            ; F656
    JSR MapRom8000              ; F658
    LDA $13                     ; F65B
    STA $00                     ; F65D
    LDA MapWidth                ; F65F
    STA $01                     ; F661
    JSR Multiply8x8             ; F663
    LDA $02                     ; F666
    CLC                         ; F668
    ADC $15                     ; F669
    ASL A                       ; F66B
    TAY                         ; F66C
    LDA (MapScreenTable),Y      ; F66D
    STA $04                     ; F66F
    INY                         ; F671
    LDA (MapScreenTable),Y      ; F672
    STA $05                     ; F674
    LDA $12                     ; F676
    AND #$F0                    ; F678
    STA $0F                     ; F67A
    LDA $14                     ; F67C
    LSR A                       ; F67E
    LSR A                       ; F67F
    LSR A                       ; F680
    LSR A                       ; F681
    CLC                         ; F682
    ADC $0F                     ; F683
    TAY                         ; F685
    LDA ($04),Y                 ; F686
    TAY                         ; F688
    PLA                         ; F689
    STA Addr8000Bank            ; F68A
    JSR MapRom8000              ; F68C
    TYA                         ; F68F
    RTS                         ; F690
; data region $2EF691-$2EF693 (unused): bank 177 $F691-$F693: the first two instructions of the kernel map routine at $F691: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in, take the screen's metatile at the position $12-$15 from the screen table ($72), multiply it by 5, add the metatile table pointer and return the byte for the quadrant in A; PLA at $F708 restores the bank, RTS at $F70F; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 170-177 gives $F691; $F694, where the static decode starts, is no entry of its own (the PLA at $F708 takes what this PHA pushes); no recording runs it
    .byte $A5,$30,$48
    LDA MapBank                 ; F694
    STA Addr8000Bank            ; F696
    JSR MapRom8000              ; F698
    LDA $13                     ; F69B
    STA $00                     ; F69D
    LDA MapWidth                ; F69F
    STA $01                     ; F6A1
    JSR Multiply8x8             ; F6A3
    LDA $02                     ; F6A6
    CLC                         ; F6A8
    ADC $15                     ; F6A9
    ASL A                       ; F6AB
    TAY                         ; F6AC
    LDA (MapScreenTable),Y      ; F6AD
    STA $04                     ; F6AF
    INY                         ; F6B1
    LDA (MapScreenTable),Y      ; F6B2
    STA $05                     ; F6B4
    LDA $12                     ; F6B6
    AND #$F0                    ; F6B8
    STA $0F                     ; F6BA
    LDA $14                     ; F6BC
    LSR A                       ; F6BE
    LSR A                       ; F6BF
    LSR A                       ; F6C0
    LSR A                       ; F6C1
    CLC                         ; F6C2
    ADC $0F                     ; F6C3
    TAY                         ; F6C5
    LDA ($04),Y                 ; F6C6
    STA $04                     ; F6C8
    STA $0F                     ; F6CA
    LDA #$00                    ; F6CC
    STA $05                     ; F6CE
    ASL $04                     ; F6D0
    ROL $05                     ; F6D2
    ASL $04                     ; F6D4
    ROL $05                     ; F6D6
    LDA $04                     ; F6D8
    CLC                         ; F6DA
    ADC $0F                     ; F6DB
    STA $04                     ; F6DD
    LDA $05                     ; F6DF
    ADC #$00                    ; F6E1
    STA $05                     ; F6E3
    LDA $04                     ; F6E5
    CLC                         ; F6E7
    ADC MapMetatileTable        ; F6E8
    STA $04                     ; F6EA
    LDA $05                     ; F6EC
    ADC MapMetatileTable+1      ; F6EE
    STA $05                     ; F6F0
    LDA $12                     ; F6F2
    AND #$08                    ; F6F4
    LSR A                       ; F6F6
    LSR A                       ; F6F7
    STA $0F                     ; F6F8
    LDA $14                     ; F6FA
    AND #$08                    ; F6FC
    LSR A                       ; F6FE
    LSR A                       ; F6FF
    LSR A                       ; F700
    CLC                         ; F701
    ADC $0F                     ; F702
    TAY                         ; F704
    LDA ($04),Y                 ; F705
    TAY                         ; F707
    PLA                         ; F708
    STA Addr8000Bank            ; F709
    JSR MapRom8000              ; F70B
    TYA                         ; F70E
    RTS                         ; F70F
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; F710
    STA $0F                     ; F712
    LDA $12                     ; F714
    CLC                         ; F716
    ADC ScrollY                 ; F717
    SEC                         ; F719
    SBC CameraY                 ; F71A
    LSR A                       ; F71C
    LSR A                       ; F71D
    LSR A                       ; F71E
    STA $12                     ; F71F
    LDA $14                     ; F721
    CLC                         ; F723
    ADC ScrollX                 ; F724
    SEC                         ; F726
    SBC CameraX                 ; F727
    LSR A                       ; F729
    LSR A                       ; F72A
    LSR A                       ; F72B
    STA $14                     ; F72C
    LDA #$00                    ; F72E
    STA $13                     ; F730
    ASL $12                     ; F732
    ROL $13                     ; F734
    ASL $12                     ; F736
    ROL $13                     ; F738
    ASL $12                     ; F73A
    ROL $13                     ; F73C
    ASL $12                     ; F73E
    ROL $13                     ; F740
    ASL $12                     ; F742
    ROL $13                     ; F744
    LDA $12                     ; F746
    CLC                         ; F748
    ADC $14                     ; F749
    STA $12                     ; F74B
    LDA $13                     ; F74D
    CLC                         ; F74F
    ADC #$20                    ; F750
    STA $13                     ; F752
    LDX VramQueueWrite          ; F754
    LDA $13                     ; F756
    STA VramQueue,X             ; F758
    INX                         ; F75B
    LDA $12                     ; F75C
    STA VramQueue,X             ; F75E
    INX                         ; F761
    LDA #$00                    ; F762
    ORA #$40                    ; F764
    STA VramQueue,X             ; F766
    INX                         ; F769
    LDA $0F                     ; F76A
    STA VramQueue,X             ; F76C
    INX                         ; F76F
    STX VramQueueWrite          ; F770
    .byte $60
DrawObjects:
    LDA NMIFlag                 ; F773
    ORA #$20                    ; F775
    STA NMIFlag                 ; F777
    LDX #$00                    ; F779
    STX CurObjSlot              ; F77B
LF77D:
    LDX CurObjSlot              ; F77D
    LDA $60B8,X                 ; F77F
    AND #$C0                    ; F782
    BEQ LF7D3                   ; F784
    LDA $6058,X                 ; F786
    CMP #$FF                    ; F789
    BEQ LF7D3                   ; F78B
    LDA $60C8,X                 ; F78D
    AND #$80                    ; F790
    BNE LF7B4                   ; F792
    LDA $6020,X                 ; F794
    SEC                         ; F797
    SBC CameraY                 ; F798
    STA $6048,X                 ; F79A
    LDA $6028,X                 ; F79D
    SBC CameraY+1               ; F7A0
    BNE LF7D3                   ; F7A2
    LDA $6038,X                 ; F7A4
    SEC                         ; F7A7
    SBC CameraX                 ; F7A8
    STA $6050,X                 ; F7AA
    LDA $6040,X                 ; F7AD
    SBC CameraX+1               ; F7B0
    BNE LF7D3                   ; F7B2
LF7B4:
    LDA $6048,X                 ; F7B4
    STA SprDrawY                ; F7B7
    LDA $6050,X                 ; F7B9
    STA SprDrawX                ; F7BC
    LDA $6060,X                 ; F7BE
    STA SprDrawFlip             ; F7C1
    LDA $6160,X                 ; F7C3
    STA SprChrSetup             ; F7C6
    LDA $6158,X                 ; F7C8
    STA Addr8000Bank            ; F7CB
    JSR MapRom8000              ; F7CD
    JSR DrawObject              ; F7D0
LF7D3:
    LDX CurObjSlot              ; F7D3
    INX                         ; F7D5
    STX CurObjSlot              ; F7D6
    CPX #$08                    ; F7D8
    BNE LF77D                   ; F7DA
    LDA NMIFlag                 ; F7DC
    AND #$DF                    ; F7DE
    STA NMIFlag                 ; F7E0
    RTS                         ; F7E2
DrawObject:
    LDA $6058,X                 ; F7E3
    ASL A                       ; F7E6
    TAY                         ; F7E7
    LDA $8001,Y                 ; F7E8
    STA $04                     ; F7EB
    LDA $8002,Y                 ; F7ED
    STA $05                     ; F7F0
    BCC LF7FE                   ; F7F2
    LDA $8101,Y                 ; F7F4
    STA $04                     ; F7F7
    LDA $8102,Y                 ; F7F9
    STA $05                     ; F7FC
LF7FE:
    LDA $60E8,X                 ; F7FE
    AND #$80                    ; F801
    BEQ LF816                   ; F803
    JSR SetObjectChrBanks       ; F805
    JSR SetObjectPalettes       ; F808
    JSR SetObjectHitbox         ; F80B
    LDA $60E8,X                 ; F80E
    AND #$7F                    ; F811
    STA $60E8,X                 ; F813
LF816:
    JSR DrawSpriteRecord        ; F816
    RTS                         ; F819
SetObjectHitbox:
    LDY #$0A                    ; F81A
    LDA ($04),Y                 ; F81C
    STA $6130,X                 ; F81E
    INY                         ; F821
    LDA ($04),Y                 ; F822
    STA $6138,X                 ; F824
    INY                         ; F827
    LDA ($04),Y                 ; F828
    STA $6140,X                 ; F82A
    INY                         ; F82D
    LDA ($04),Y                 ; F82E
    STA $6148,X                 ; F830
    INY                         ; F833
    LDA ($04),Y                 ; F834
    STA $61D0,X                 ; F836
    INY                         ; F839
    LDA ($04),Y                 ; F83A
    STA $61D8,X                 ; F83C
    INY                         ; F83F
    LDA ($04),Y                 ; F840
    STA $61E0,X                 ; F842
    INY                         ; F845
    LDA ($04),Y                 ; F846
    STA $61E8,X                 ; F848
    RTS                         ; F84B
SetObjectChrBanks:
    LDY #$00                    ; F84C
    LDA ($04),Y                 ; F84E
    STA $00                     ; F850
    INY                         ; F852
    LDA ($04),Y                 ; F853
    STA $01                     ; F855
SetSpriteChrBanks:
    LSR $01                     ; F857
    ROR $00                     ; F859
    LSR $01                     ; F85B
    ROR $00                     ; F85D
    LSR $01                     ; F85F
    ROR $00                     ; F861
    LSR $01                     ; F863
    ROR $00                     ; F865
    LSR $01                     ; F867
    ROR $00                     ; F869
    LSR $01                     ; F86B
    ROR $00                     ; F86D
    LDA Reg2010_Shadow          ; F86F
    AND #$08                    ; F871
    BEQ LF880                   ; F873
    LDA LaunchChrBase           ; F875
    ASL A                       ; F877
    CLC                         ; F878
    ADC #$02                    ; F879
    CLC                         ; F87B
    ADC $00                     ; F87C
    STA $00                     ; F87E
LF880:
    LDA Reg2010_Shadow          ; F880
    AND #$08                    ; F882
    BNE LF894                   ; F884
    LDA LaunchChrBase           ; F886
    ASL A                       ; F888
    CLC                         ; F889
    ADC #$02                    ; F88A
    ASL A                       ; F88C
    ASL A                       ; F88D
    ASL A                       ; F88E
    CLC                         ; F88F
    ADC $00                     ; F890
    STA $00                     ; F892
LF894:
    LDA SprChrSetup             ; F894
    AND #$07                    ; F896
    STA $01                     ; F898
    LDA SprChrSetup             ; F89A
    AND #$F0                    ; F89C
    LSR A                       ; F89E
    LSR A                       ; F89F
    LSR A                       ; F8A0
    LSR A                       ; F8A1
    LSR A                       ; F8A2
    LSR A                       ; F8A3
    TAY                         ; F8A4
LF8A5:
    LDA $00                     ; F8A5
    STA a:ChrBank1000,Y         ; F8A7
    INY                         ; F8AA
    TYA                         ; F8AB
    AND #$03                    ; F8AC
    TAY                         ; F8AE
    INC $00                     ; F8AF
    DEC $01                     ; F8B1
    BNE LF8A5                   ; F8B3
    RTS                         ; F8B5
SetObjectPalettes:
    LDX #$00                    ; F8B6
    LDY #$02                    ; F8B8
    STY $03                     ; F8BA
SetObjectPalettesNext:
    LDY $03                     ; F8BC
    LDA ($04),Y                 ; F8BE
    STA $00                     ; F8C0
    INY                         ; F8C2
    LDA ($04),Y                 ; F8C3
    STA $01                     ; F8C5
    INY                         ; F8C7
    STY $03                     ; F8C8
    LDA $00                     ; F8CA
    ORA $01                     ; F8CC
    BNE LF8D3                   ; F8CE
    JMP SetObjectPalettesLoop   ; F8D0
LF8D3:
    LDA $03                     ; F8D3
    SEC                         ; F8D5
    SBC #$04                    ; F8D6
    ASL A                       ; F8D8
    CLC                         ; F8D9
    ADC #$10                    ; F8DA
    TAX                         ; F8DC
    LDY #$00                    ; F8DD
    INY                         ; F8DF
    INX                         ; F8E0
    LDA ($00),Y                 ; F8E1
    INY                         ; F8E3
    STA PaletteBuffer,X         ; F8E4
    INX                         ; F8E7
    LDA ($00),Y                 ; F8E8
    INY                         ; F8EA
    STA PaletteBuffer,X         ; F8EB
    INX                         ; F8EE
    LDA ($00),Y                 ; F8EF
    INY                         ; F8F1
    STA PaletteBuffer,X         ; F8F2
    INX                         ; F8F5
    TXA                         ; F8F6
    SEC                         ; F8F7
    SBC #$04                    ; F8F8
    CLC                         ; F8FA
    ADC #$20                    ; F8FB
    TAX                         ; F8FD
    LDA ($00),Y                 ; F8FE
    INY                         ; F900
    STA PaletteBuffer,X         ; F901
    INX                         ; F904
    LDA ($00),Y                 ; F905
    INY                         ; F907
    STA PaletteBuffer,X         ; F908
    INX                         ; F90B
    LDA ($00),Y                 ; F90C
    INY                         ; F90E
    STA PaletteBuffer,X         ; F90F
    INX                         ; F912
    LDA ($00),Y                 ; F913
    INY                         ; F915
    STA PaletteBuffer,X         ; F916
    INX                         ; F919
    TXA                         ; F91A
    SEC                         ; F91B
    SBC #$04                    ; F91C
    CLC                         ; F91E
    ADC #$20                    ; F91F
    TAX                         ; F921
    LDA ($00),Y                 ; F922
    INY                         ; F924
    STA PaletteBuffer,X         ; F925
    INX                         ; F928
    LDA ($00),Y                 ; F929
    INY                         ; F92B
    STA PaletteBuffer,X         ; F92C
    INX                         ; F92F
    LDA ($00),Y                 ; F930
    INY                         ; F932
    STA PaletteBuffer,X         ; F933
    INX                         ; F936
    LDA ($00),Y                 ; F937
    INY                         ; F939
    STA PaletteBuffer,X         ; F93A
    INX                         ; F93D
    TXA                         ; F93E
    SEC                         ; F93F
    SBC #$04                    ; F940
    CLC                         ; F942
    ADC #$20                    ; F943
    TAX                         ; F945
    LDA ($00),Y                 ; F946
    INY                         ; F948
    STA PaletteBuffer,X         ; F949
    INX                         ; F94C
    LDA ($00),Y                 ; F94D
    INY                         ; F94F
    STA PaletteBuffer,X         ; F950
    INX                         ; F953
    LDA ($00),Y                 ; F954
    INY                         ; F956
    STA PaletteBuffer,X         ; F957
    INX                         ; F95A
    LDA ($00),Y                 ; F95B
    INY                         ; F95D
    STA PaletteBuffer,X         ; F95E
    INX                         ; F961
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A (same code as in Paddle Ball)
    LDY $03                     ; F962
    CPY #$0A                    ; F964
    BEQ LF96B                   ; F966
    JMP SetObjectPalettesNext   ; F968
LF96B:
    LDX CurObjSlot              ; F96B
    RTS                         ; F96D
DrawSpriteRecord:
    LDY #$13                    ; F96E
    LDA ($04),Y                 ; F970
    STA $06                     ; F972
    INY                         ; F974
LF975:
    LDX OAMRotate               ; F975
    LDA ($04),Y                 ; F977
    CLC                         ; F979
    ADC SprDrawY                ; F97A
    STA OAMBuffer,X             ; F97C
    INY                         ; F97F
    LDA ($04),Y                 ; F980
    CLC                         ; F982
    ADC SprDrawX                ; F983
    STA OAMSprites+3,X          ; F985
    INY                         ; F988
    LDA SprChrSetup             ; F989
    AND #$F0                    ; F98B
    CLC                         ; F98D
    ADC ($04),Y                 ; F98E
    STA OAMSprites+1,X          ; F990
    INY                         ; F993
    LDA SprDrawFlip             ; F994
    AND #$21                    ; F996
    EOR ($04),Y                 ; F998
    STA OAMSprites+2,X          ; F99A
    INY                         ; F99D
    LDA SprDrawX                ; F99E
    SEC                         ; F9A0
    SBC OAMSprites+3,X          ; F9A1
    BCS LF9A8                   ; F9A4
    EOR #$FF                    ; F9A6
LF9A8:
    CMP #$80                    ; F9A8
    BCC LF9B1                   ; F9AA
    LDA #$F4                    ; F9AC
    STA OAMBuffer,X             ; F9AE
LF9B1:
    LDA OAMRotate               ; F9B1
    CLC                         ; F9B3
    ADC #$C4                    ; F9B4
    STA OAMRotate               ; F9B6
    DEC $06                     ; F9B8
    BNE LF975                   ; F9BA
    RTS                         ; F9BC
ClrACTFun:
    LDA #$F8                    ; F9BD
    STA OAMBuffer               ; F9BF
    STA OAMSprites+4            ; F9C2
    STA OAMSprites+8            ; F9C5
    STA OAMSprites+12           ; F9C8
    STA OAMSprites+16           ; F9CB
    STA OAMSprites+20           ; F9CE
    STA OAMSprites+24           ; F9D1
    STA OAMSprites+28           ; F9D4
    STA OAMSprites+32           ; F9D7
    STA OAMSprites+36           ; F9DA
    STA OAMSprites+40           ; F9DD
    STA OAMSprites+44           ; F9E0
    STA OAMSprites+48           ; F9E3
    STA OAMSprites+52           ; F9E6
    STA OAMSprites+56           ; F9E9
    STA OAMSprites+60           ; F9EC
    STA OAMSprites+64           ; F9EF
    STA OAMSprites+68           ; F9F2
    STA OAMSprites+72           ; F9F5
    STA OAMSprites+76           ; F9F8
    STA OAMSprites+80           ; F9FB
    STA OAMSprites+84           ; F9FE
    STA OAMSprites+88           ; FA01
    STA OAMSprites+92           ; FA04
    STA OAMSprites+96           ; FA07
    STA OAMSprites+100          ; FA0A
    STA OAMSprites+104          ; FA0D
    STA OAMSprites+108          ; FA10
    STA OAMSprites+112          ; FA13
    STA OAMSprites+116          ; FA16
    STA OAMSprites+120          ; FA19
    STA OAMSprites+124          ; FA1C
    STA OAMSprites+128          ; FA1F
    STA OAMSprites+132          ; FA22
    STA OAMSprites+136          ; FA25
    STA OAMSprites+140          ; FA28
    STA OAMSprites+144          ; FA2B
    STA OAMSprites+148          ; FA2E
    STA OAMSprites+152          ; FA31
    STA OAMSprites+156          ; FA34
    STA OAMSprites+160          ; FA37
    STA OAMSprites+164          ; FA3A
    STA OAMSprites+168          ; FA3D
    STA OAMSprites+172          ; FA40
    STA OAMSprites+176          ; FA43
    STA OAMSprites+180          ; FA46
    STA OAMSprites+184          ; FA49
    STA OAMSprites+188          ; FA4C
    STA OAMSprites+192          ; FA4F
    STA OAMSprites+196          ; FA52
    STA OAMSprites+200          ; FA55
    STA OAMSprites+204          ; FA58
    STA OAMSprites+208          ; FA5B
    STA OAMSprites+212          ; FA5E
    STA OAMSprites+216          ; FA61
    STA OAMSprites+220          ; FA64
    STA OAMSprites+224          ; FA67
    STA OAMSprites+228          ; FA6A
    STA OAMSprites+232          ; FA6D
    STA OAMSprites+236          ; FA70
    STA OAMSprites+240          ; FA73
    STA OAMSprites+244          ; FA76
    STA OAMSprites+248          ; FA79
    STA OAMSprites+252          ; FA7C
    LDA OAMRotate               ; FA7F
    CLC                         ; FA81
    ADC #$4C                    ; FA82
    STA OAMRotate               ; FA84
    RTS                         ; FA86
DrawSpriteByIndex:
    ASL A                       ; FA87
    TAY                         ; FA88
    LDA B175_8001,Y             ; FA89
    STA $04                     ; FA8C
    LDA B175_8001+1,Y           ; FA8E
    STA $05                     ; FA91
    BCC LFA9F                   ; FA93
    LDA B175_8101,Y             ; FA95
    STA $04                     ; FA98
    LDA B175_8102,Y             ; FA9A
    STA $05                     ; FA9D
LFA9F:
    JSR DrawSpriteRecord        ; FA9F
    RTS                         ; FAA2
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FAA3
    JSR LoadPaletteBlock1       ; FAA6
    JSR LoadPaletteBlock2       ; FAA9
    JSR LoadPaletteBlock3       ; FAAC
    RTS                         ; FAAF
LoadPaletteBlock0:
    LDY #$00                    ; FAB0
    LDX #$00                    ; FAB2
    JSR CopyPaletteBlock        ; FAB4
    RTS                         ; FAB7
LoadPaletteBlock1:
    LDY #$10                    ; FAB8
    LDX #$04                    ; FABA
    JSR CopyPaletteBlock        ; FABC
    RTS                         ; FABF
LoadPaletteBlock2:
    LDY #$20                    ; FAC0
    LDX #$08                    ; FAC2
    JSR CopyPaletteBlock        ; FAC4
    RTS                         ; FAC7
LoadPaletteBlock3:
    LDY #$30                    ; FAC8
    LDX #$0C                    ; FACA
    JSR CopyPaletteBlock        ; FACC
    RTS                         ; FACF
CopyPaletteBlock:
    LDA ($04),Y                 ; FAD0
    STA PaletteBytes+16,X       ; FAD2
    INY                         ; FAD5
    LDA ($04),Y                 ; FAD6
    STA PaletteBytes+17,X       ; FAD8
    INY                         ; FADB
    LDA ($04),Y                 ; FADC
    STA PaletteBytes+18,X       ; FADE
    INY                         ; FAE1
    LDA ($04),Y                 ; FAE2
    STA PaletteBytes+19,X       ; FAE4
    INY                         ; FAE7
    LDA ($04),Y                 ; FAE8
    STA PaletteBytes+48,X       ; FAEA
    INY                         ; FAED
    LDA ($04),Y                 ; FAEE
    STA PaletteBytes+49,X       ; FAF0
    INY                         ; FAF3
    LDA ($04),Y                 ; FAF4
    STA PaletteBytes+50,X       ; FAF6
    INY                         ; FAF9
    LDA ($04),Y                 ; FAFA
    STA PaletteBytes+51,X       ; FAFC
    INY                         ; FAFF
    LDA ($04),Y                 ; FB00
    STA PaletteBytes+80,X       ; FB02
    INY                         ; FB05
    LDA ($04),Y                 ; FB06
    STA PaletteBytes+81,X       ; FB08
    INY                         ; FB0B
    LDA ($04),Y                 ; FB0C
    STA PaletteBytes+82,X       ; FB0E
    INY                         ; FB11
    LDA ($04),Y                 ; FB12
    STA PaletteBytes+83,X       ; FB14
    INY                         ; FB17
    LDA ($04),Y                 ; FB18
    STA PaletteBytes+112,X      ; FB1A
    INY                         ; FB1D
    LDA ($04),Y                 ; FB1E
    STA PaletteBytes+113,X      ; FB20
    INY                         ; FB23
    LDA ($04),Y                 ; FB24
    STA PaletteBytes+114,X      ; FB26
    INY                         ; FB29
    LDA ($04),Y                 ; FB2A
    STA PaletteBytes+115,X      ; FB2C
    LDA PaletteBuffer,X         ; FB2F
    STA PaletteBytes+16,X       ; FB32
    RTS                         ; FB35
ProMain:
    CLD                         ; FB36
    SEI                         ; FB37
    LDX #$FF                    ; FB38
    TXS                         ; FB3A
    LDA #$00                    ; FB3B
    STA PPUCTRL                 ; FB3D
    STA PPUMASK                 ; FB40
    STA PPUSCROLL               ; FB43
    STA PPUSCROLL               ; FB46
    STA VT_TIMER_IRQOFF         ; FB49
    LDX #$02                    ; FB4C
LFB4E:
    BIT PPUSTATUS               ; FB4E
    BPL LFB4E                   ; FB51
LFB53:
    BIT PPUSTATUS               ; FB53
    BMI LFB53                   ; FB56
    DEX                         ; FB58
    BNE LFB4E                   ; FB59
    LDA #$C0                    ; FB5B
    STA JOY2                    ; FB5D
    LDX #$00                    ; FB60
    LDA #$3F                    ; FB62
    STA PPUADDR                 ; FB64
    LDA #$00                    ; FB67
    STA PPUADDR                 ; FB69
LFB6C:
    LDA #$3F                    ; FB6C
    STA PPUDATA                 ; FB6E
    DEX                         ; FB71
    BNE LFB6C                   ; FB72
    LDA #$20                    ; FB74
    STA PPUADDR                 ; FB76
    LDA #$00                    ; FB79
    STA PPUADDR                 ; FB7B
    LDX #$00                    ; FB7E
    LDY #$00                    ; FB80
LFB82:
    LDA #$00                    ; FB82
    STA PPUDATA                 ; FB84
    INY                         ; FB87
    BNE LFB82                   ; FB88
    INX                         ; FB8A
    CPX #$10                    ; FB8B
    BNE LFB82                   ; FB8D
    LDA #$00                    ; FB8F
    LDX #$00                    ; FB91
LFB93:
    STA $00,X                   ; FB93
    STA OAMBuffer,X             ; FB95
    STA VramQueue,X             ; FB98
    STA PaletteBuffer,X         ; FB9B
    STA SndMuteRequest,X        ; FB9E
    STA $0600,X                 ; FBA1
    STA $0700,X                 ; FBA4
    INX                         ; FBA7
    BNE LFB93                   ; FBA8
    LDA MenuArg2018             ; FBAA
    STA Reg2018_Shadow          ; FBAD
    LDA MenuArgChrBase          ; FBAF
    STA LaunchChrBase           ; FBB2
    LDA MenuArgSubGame          ; FBB4
    STA LaunchSubGame           ; FBB7
    LDA #$00                    ; FBB9
    STA SND_CHN                 ; FBBB
    LDA #<NMIAPPFun             ; FBBE
    STA NMIFunPtr               ; FBC0
    LDA #>NMIAPPFun             ; FBC2
    STA NMIFunPtrHi             ; FBC4
    LDA #<LFCB8                 ; FBC6
    STA IRQFunPtr               ; FBC8
    LDA #>LFCB8                 ; FBCA
    STA IRQFunPtrHi             ; FBCC
    LDA #$00                    ; FBCE
    STA IRQEnable               ; FBD0
    LDA #$FF                    ; FBD2
    STA PortC000Val             ; FBD4
    LDA #$80                    ; FBD6
    STA PPUCTRL                 ; FBD8
    LDA #$1E                    ; FBDB
    STA PPUMASK                 ; FBDD
    CLI                         ; FBE0
MainLoop:
    LDA #$80                    ; FBE1
    STA NMIFlag                 ; FBE3
    LDA #$88                    ; FBE5
    STA PPUCTRL_Shadow          ; FBE7
    LDA #$00                    ; FBE9
    STA PPUMASK_Shadow          ; FBEB
    LDA #$FE                    ; FBED
    STA SndRequest              ; FBEF
    JSR ClrACTFun               ; FBF2
    JSR RunGame                 ; FBF5
    LDA NMIFlag                 ; FBF8
    AND #$7F                    ; FBFA
    STA NMIFlag                 ; FBFC
    JSR WaitNMI                 ; FBFE
    JMP MainLoop                ; FC01
NMI:
    PHP                         ; FC04
    PHA                         ; FC05
    TXA                         ; FC06
    PHA                         ; FC07
    TYA                         ; FC08
    PHA                         ; FC09
    JSR JmpNMIFunPtr            ; FC0A
    LDA Addr8000Bank            ; FC0D
    PHA                         ; FC0F
    LDA #$05                    ; FC10
    STA Addr8000Bank            ; FC12
    JSR MapRom8000              ; FC14
    JSR RunSoundDriver          ; FC17
    PLA                         ; FC1A
    STA Addr8000Bank            ; FC1B
    JSR MapRom8000              ; FC1D
    PLA                         ; FC20
    TAY                         ; FC21
    PLA                         ; FC22
    TAX                         ; FC23
    PLA                         ; FC24
    PLP                         ; FC25
    RTI                         ; FC26
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FC27
; data region $2EFC2A-$2EFC2A (unused): bank 177 $FC2A: RTS after JMP (NMIFunPtr) at $FC27; no branch or jump reaches it
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FC2B
    LDA #$00                    ; FC2E
    STA NmiClearedBytes         ; FC30
    STA NmiClearedBytes+1       ; FC32
    STA NmiClearedBytes+2       ; FC34
    JSR SetTimerIrq             ; FC36
    LDA PPUCTRL_Shadow          ; FC39
    AND #$7F                    ; FC3B
    STA PPUCTRL                 ; FC3D
    LDA PPUMASK_Shadow          ; FC40
    AND #$E7                    ; FC42
    STA PPUMASK                 ; FC44
    LDA NMIFlag                 ; FC47
    AND #$80                    ; FC49
    BNE LFC7E                   ; FC4B
    LDA FrameCounter            ; FC4D
    CLC                         ; FC4F
    ADC #$01                    ; FC50
    STA FrameCounter            ; FC52
    LDA FrameCounterMid         ; FC54
    ADC #$00                    ; FC56
    STA FrameCounterMid         ; FC58
    LDA FrameCounterHi          ; FC5A
    ADC #$00                    ; FC5C
    STA FrameCounterHi          ; FC5E
    JSR WriteChrBanks           ; FC60
    JSR NmiVramBurst            ; FC63
    JSR NmiVramColumnBurst      ; FC66
    JSR FlushVramQueue          ; FC69
    JSR UploadPalette           ; FC6C
    LDA #$00                    ; FC6F
    STA VT_DMACTRL              ; FC71
    LDA #$00                    ; FC74
    STA OAMADDR                 ; FC76
    LDA #$02                    ; FC79
    STA OAMDMA                  ; FC7B
LFC7E:
    LDA ScrollX                 ; FC7E
    STA PPUSCROLL               ; FC80
    LDA ScrollY                 ; FC83
    STA PPUSCROLL               ; FC85
    LDA Reg4106_Shadow          ; FC88
    STA VT_4106                 ; FC8A
    LDA Reg2010_Shadow          ; FC8D
    STA VT_GFXCTRL1             ; FC8F
    LDA Reg2018_Shadow          ; FC92
    STA VT_CHR_VA18             ; FC94
    LDA PPUCTRL_Shadow          ; FC97
    ORA #$80                    ; FC99
    STA PPUCTRL                 ; FC9B
    LDA PPUMASK_Shadow          ; FC9E
    STA PPUMASK                 ; FCA0
    RTS                         ; FCA3
IRQ:
    PHP                         ; FCA4
    PHA                         ; FCA5
    TXA                         ; FCA6
    PHA                         ; FCA7
    TYA                         ; FCA8
    PHA                         ; FCA9
    JSR JmpIRQFunPtr            ; FCAA
    PLA                         ; FCAD
    TAY                         ; FCAE
    PLA                         ; FCAF
    TAX                         ; FCB0
    PLA                         ; FCB1
    PLP                         ; FCB2
    RTI                         ; FCB3
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FCB4
    .byte $60
LFCB8:
    LDY #$0A                    ; FCB8
LFCBA:
    DEY                         ; FCBA
    BNE LFCBA                   ; FCBB
    LDA #$00                    ; FCBD
    STA VT_TIMER_IRQOFF         ; FCBF
    LDA IrqPpuAddrHi            ; FCC2
    STA PPUADDR                 ; FCC4
    LDA IrqPpuAddrLo            ; FCC7
    STA PPUADDR                 ; FCC9
    LDA IrqScrollX              ; FCCC
    STA PPUSCROLL               ; FCCE
    LDA IrqScrollY              ; FCD1
    STA PPUSCROLL               ; FCD3
    LDA IrqPPUCTRL              ; FCD6
    STA PPUCTRL                 ; FCD8
    LDA IrqPPUMASK              ; FCDB
    STA PPUMASK                 ; FCDD
    RTS                         ; FCE0
LFCE1:
; data region $2EFCE1-$2EFCE6 (table): six launch bytes pushed before the return-to-menu stub (LDA $FCE1,Y ... with Y = $00 set at $FCE7)
    .byte $00
LFCE2:
    .byte $00
LFCE3:
    .byte $00
LFCE4:
    .byte $00
LFCE5:
    .byte $08
LFCE6:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FCE7
    CLD                         ; FCE9
    SEI                         ; FCEA
    LDX #$FF                    ; FCEB
    TXS                         ; FCED
    LDA #$00                    ; FCEE
    STA PPUCTRL                 ; FCF0
    STA PPUMASK                 ; FCF3
    STA PPUSCROLL               ; FCF6
    STA PPUSCROLL               ; FCF9
    STA VT_TIMER_IRQOFF         ; FCFC
    LDA #$00                    ; FCFF
    STA SND_CHN                 ; FD01
    LDA #$C0                    ; FD04
    STA JOY2                    ; FD06
LFD09:
    LDA PPUSTATUS               ; FD09
    BMI LFD09                   ; FD0C
LFD0E:
    LDA PPUSTATUS               ; FD0E
    BPL LFD0E                   ; FD11
    LDA #$3F                    ; FD13
    STA PPUADDR                 ; FD15
    LDA #$00                    ; FD18
    STA PPUADDR                 ; FD1A
    LDX #$FF                    ; FD1D
LFD1F:
    LDA #$3F                    ; FD1F
    STA PPUDATA                 ; FD21
    DEX                         ; FD24
    BPL LFD1F                   ; FD25
    TYA                         ; FD27
    PHA                         ; FD28
    LDA LFCE1,Y                 ; FD29
    PHA                         ; FD2C
    LDA LFCE2,Y                 ; FD2D
    PHA                         ; FD30
    LDA LFCE3,Y                 ; FD31
    PHA                         ; FD34
    LDA LFCE4,Y                 ; FD35
    PHA                         ; FD38
    LDA LFCE5,Y                 ; FD39
    PHA                         ; FD3C
    LDA LFCE6,Y                 ; FD3D
    PHA                         ; FD40
    LDX #$00                    ; FD41
LFD43:
    LDA LFD55,X                 ; FD43
    STA MapRowStrip,X           ; FD46
    INX                         ; FD49
    TXA                         ; FD4A
    CLC                         ; FD4B
    ADC #$55                    ; FD4C
    CMP #$81                    ; FD4E
    BNE LFD43                   ; FD50
    JMP MapRowStrip             ; FD52
LFD55:
; data region $2EFD55-$2EFD80 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $FD41 (X = 0 to $2B, LDA $FD55,X) and run there by JMP $0100
    PLA                         ; FD55
    STA VT_OUTERBANK            ; FD56
    PLA                         ; FD59
    STA VT_PRG_SIZE             ; FD5A
    PLA                         ; FD5D
    STA VT_PRG_MIDDLE           ; FD5E
    SEC                         ; FD61
    SBC #$02                    ; FD62
    STA VT_PRG_C000             ; FD64
    SEC                         ; FD67
    SBC #$01                    ; FD68
    STA VT_PRG_A000             ; FD6A
    SEC                         ; FD6D
    SBC #$01                    ; FD6E
    STA VT_PRG_8000             ; FD70
    PLA                         ; FD73
    STA VT_CHR_MASK             ; FD74
    PLA                         ; FD77
    STA VT_CHR_VA18             ; FD78
    LDX #$FF                    ; FD7B
    TXS                         ; FD7D
    JMP (LFFFC)                 ; FD7E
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
LFFFC:
    .addr ProMain               ; FFFC
; data region $2EFFFE-$2EFFFF (other): bank 177 $FFFE: the CPU's IRQ/BRK vector (.addr IRQ); read by the CPU only on an interrupt, which no recording had
    .addr IRQ                   ; FFFE
