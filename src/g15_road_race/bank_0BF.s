; Road Race -- bank $0BF, file $17E000-$17FFFF, CPU $E000-$FFFF
; code 7056 bytes, CPU data 62, graphics 68, untouched 3840
.segment "BANK_0BF"

; data region $17E000-$17E000 (unused): bank 0BF $E000: bank number byte $0F (the bank's index in the module); never read in the recordings and no instruction has it as operand
    .byte $0F
; data region $17E001-$17E027 (unused): bank 0BF $E001-$E027: five kernel routines for a software stack at $0600 with pointer $0D (init $0D = $FF; push/pull with X; push/pull with Y), each ending RTS; nothing calls them (no JSR/JMP operand or pointer for them in banks 0B0-0BF)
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
    STA JumpTablePtr            ; E14D
    PLA                         ; E14F
    STA JumpTablePtr+1          ; E150
    LDA (JumpTablePtr),Y        ; E152
    STA JumpTarget              ; E154
    INY                         ; E156
    LDA (JumpTablePtr),Y        ; E157
    STA JumpTarget+1            ; E159
    JMP (JumpTarget)            ; E15B
SetStateMajor:
    STA StateMajor              ; E15E
    LDA #$00                    ; E160
    STA StateMinor              ; E162
    RTS                         ; E164
NextStateMajor:
; data region $17E165-$17E179 (unused): bank 0BF $E165-$E179: the kernel's NextStateMajor ($E165: StateMajor AND #$F0 plus $10, StateMinor 0) and IncStateMajor ($E173: INC StateMajor, StateMinor 0), the same bytes as Leap $E165-$E179; nothing in Road Race calls them (no JSR/JMP operand or pointer for them in banks 0B0-0BF)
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
; data region $17E17A-$17E189 (unused): bank 0BF $E17A-$E189: the kernel's SetStateMinor (STA $2E / RTS), NextStateMinor ($E17D) and IncStateMinor ($E187: INC $2E / RTS); nothing in Road Race calls them (no JSR/JMP operand or pointer for them in banks 0B0-0BF)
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
; same code as NmiVramBurst in the other kernel games: when $87 bit 4 is set, pushes the row buffer from the stack page to the PPU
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
    STA PPUDATA                 ; E2F9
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
    .byte $60
ClearPaletteBuffer:
    LDA #$0E                    ; E3CE
    STA $00                     ; E3D0
    LDA #$00                    ; E3D2
    STA $02                     ; E3D4
    LDA #$04                    ; E3D6
    STA $03                     ; E3D8
    LDA #$80                    ; E3DA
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
    STA a:JumpTablePtr,Y        ; E45B
    INY                         ; E45E
    CPY #$05                    ; E45F
    BNE LE43E                   ; E461
    RTS                         ; E463
LE464:
; data region $17E464-$17E46D (unused): decimal place-value table 10000, 1000, 100, 10, 1 (low bytes at $E464, high bytes at $E469), read only by LDA $E464,Y / LDA $E469,Y in the never-run library routine $E43C (Y = 0-4), which nothing calls
    .byte $10,$E8,$64,$0A,$01
LE469:
    .byte $27,$03,$00,$00,$00
; data region $17E46E-$17E483 (unused): code: library routine $E46E (adds $0E/$0F to the word $009D + 2 * $97, RTS), which nothing calls (no JSR/JMP operand or pointer for it in banks 0B0-0BF)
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
LoadMapNumber:
; A = map $5C; camera position from $8C-$8F to $5E/$5F/$62/$63; LoadMap with the $8000 bank kept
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
UpdateMapScrollKeepBank:
; UpdateMapScroll with the $8000 bank kept
    LDA Addr8000Bank            ; E4E2
    PHA                         ; E4E4
    JSR UpdateMapScroll         ; E4E5
    PLA                         ; E4E8
    STA Addr8000Bank            ; E4E9
    JSR MapRom8000              ; E4EB
    RTS                         ; E4EE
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
SetSprites8x16:
    LDA PPUCTRL_Shadow          ; E502
    ORA #$20                    ; E504
    STA PPUCTRL_Shadow          ; E506
    RTS                         ; E508
; data region $17E509-$17E509 (unused): bank 0BF $E509: first byte (LDA opcode) of the routine at $E509 (LDA $18 / AND #$DF / STA $18 / RTS), which clears bit 5 of the PPUCTRL shadow $18 (8x8 sprites); nothing reaches it: it follows the RTS at $E508, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0B0-0BF gives $E509; the read flag in the log is only the discarded read after the RTS at $E508; the bytes after it are noted at $E50A
    .byte $A5
; data region $17E50A-$17E50F (unused): code: routine $E509 (from its second byte): LDA $18 / AND #$DF / STA $18 / RTS; nothing calls it (no JSR/JMP operand or pointer for it in banks 0B0-0BF)
    .byte $18,$29,$DF,$85,$18,$60
RequestSoundStop:
; $05CD = $FE (the sound driver stops every channel)
    LDA #$FE                    ; E510
    STA SndRequest              ; E512
    RTS                         ; E515
; data region $17E516-$17E516 (unused): bank 0BF $E516: first byte (STA opcode) of the routine at $E516 (STA $05CD / RTS), which stores A as the sound request $05CD; nothing reaches it: it follows the RTS at $E515, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0B0-0BF gives $E516; the read flag in the log is only the discarded read after the RTS at $E515; the bytes after it are noted at $E517
    .byte $8D
; data region $17E517-$17E519 (unused): code: routine $E516 (from its second byte): STA $05CD / RTS; nothing calls it (no JSR/JMP operand or pointer for it in banks 0B0-0BF)
    .byte $CD,$05,$60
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
    LDA MapProbeX+1             ; E544
    BPL LE552                   ; E546
    LDA #$FF                    ; E548
    STA $05                     ; E54A
    STA $04                     ; E54C
    LDA #$01                    ; E54E
    STA $0F                     ; E550
LE552:
    LDA MapProbeX               ; E552
    EOR $04                     ; E554
    CLC                         ; E556
    ADC $0F                     ; E557
    STA $00                     ; E559
    LDA MapProbeX+1             ; E55B
    EOR $05                     ; E55D
    ADC #$00                    ; E55F
    STA $01                     ; E561
    LDA JumpTarget+1            ; E563
    STA $07                     ; E565
    LDA JumpTarget              ; E567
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
    LDA JumpTarget+1            ; E588
    STA $07                     ; E58A
    LDA JumpTarget              ; E58C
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
; data region $17E5A2-$17E600 (unused): code: ReadBankedWordTableSigned ($E5A2-$E600), called only by the JSR at $E56E inside the never-run library routine $E53A (no JSR/JMP operand or pointer for $E53A in banks 0B0-0BF); decodes cleanly to its RTS at $E600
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
    LDA #$0A                    ; E85A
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
    ADC #$0A                    ; E905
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
    ADC #$0A                    ; E998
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
; data region $17EB18-$17EB18 (unused): bank 0BF $EB18: entry 0 ($03) of the 4-byte attribute mask table at $EB18 ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $EB18,Y at $EA20 in the attribute part of the kernel's screen block routine $E986-$EB17 with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $EA09, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $EA17): Y = 0 is the top-left quadrant; in this game the routine is never run: nothing reaches that routine: no JSR/JMP operand or branch from outside gives an instruction address in $E986-$EB17, and no pointer word or lo/hi immediate pair in banks 0B0-0BF gives its entry $E986; no recording reads the table (no read flag on $EB18-$EB1B); entries 1-3 at $EB19 are counted as copies of bytes that other games read
    .byte $03,$0C,$30,$C0
LEB1C:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEB2C:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
; map $5C: bank $81 and the map header (as LoadMap in docs/kernel.md), with the screen off
    LDA PPUCTRL_Shadow          ; EB3C
    AND #$7F                    ; EB3E
    STA PPUCTRL                 ; EB40
    JSR ClearPaletteBuffer      ; EB43
    JSR WaitVBlankStart         ; EB46
    JSR UploadPalette           ; EB49
    LDA Reg4106_Shadow          ; EB4C
    STA VT_4106                 ; EB4E
    LDA MapNumber               ; EB51
    ASL A                       ; EB53
    TAY                         ; EB54
    LDA LC11D,Y                 ; EB55
    STA $04                     ; EB58
    LDA LC11D+1,Y               ; EB5A
    STA $05                     ; EB5D
    BCC LEB6B                   ; EB5F
    LDA LC21C+1,Y               ; EB61
    STA $04                     ; EB64
    LDA LC21C+2,Y               ; EB66
    STA $05                     ; EB69
LEB6B:
    LDY #$00                    ; EB6B
    LDA ($04),Y                 ; EB6D
    STA MapBank                 ; EB6F
    INY                         ; EB71
    LDA ($04),Y                 ; EB72
    STA MapGfxBits              ; EB74
    INY                         ; EB76
    LDA ($04),Y                 ; EB77
    STA $00                     ; EB79
    INY                         ; EB7B
    LDA ($04),Y                 ; EB7C
    STA $01                     ; EB7E
    LDA MapBank                 ; EB80
    STA Addr8000Bank            ; EB82
    JSR MapRom8000              ; EB84
    LDY #$00                    ; EB87
    LDA ($00),Y                 ; EB89
    STA MapHeight               ; EB8B
    INY                         ; EB8D
    LDA ($00),Y                 ; EB8E
    STA MapWidth                ; EB90
    INY                         ; EB92
    LDA ($00),Y                 ; EB93
    STA MapBottomLimit          ; EB95
    INY                         ; EB97
    LDA ($00),Y                 ; EB98
    STA MapBottomLimit+1        ; EB9A
    INY                         ; EB9C
    LDA ($00),Y                 ; EB9D
    STA MapRightLimit           ; EB9F
    INY                         ; EBA1
    LDA ($00),Y                 ; EBA2
    STA MapRightLimit+1         ; EBA4
    INY                         ; EBA6
    LDA ($00),Y                 ; EBA7
    STA MapChrBank0             ; EBA9
    INY                         ; EBAB
    LDA ($00),Y                 ; EBAC
    STA MapChrBank1             ; EBAE
    INY                         ; EBB0
    LDA ($00),Y                 ; EBB1
    STA MapChrHiBits            ; EBB3
    INY                         ; EBB5
    LDA ($00),Y                 ; EBB6
    STA MapHeaderByte           ; EBB8
    INY                         ; EBBA
    LDA ($00),Y                 ; EBBB
    STA MapScreenTable          ; EBBD
    INY                         ; EBBF
    LDA ($00),Y                 ; EBC0
    STA MapScreenTable+1        ; EBC2
    INY                         ; EBC4
    LDA ($00),Y                 ; EBC5
    STA MapMetatileTable        ; EBC7
    INY                         ; EBC9
    LDA ($00),Y                 ; EBCA
    STA MapMetatileTable+1      ; EBCC
    INY                         ; EBCE
    LDA ($00),Y                 ; EBCF
    STA MapPalettePtr           ; EBD1
    INY                         ; EBD3
    LDA ($00),Y                 ; EBD4
    STA MapPalettePtr+1         ; EBD6
    INY                         ; EBD8
    LDA ($00),Y                 ; EBD9
    STA MapScreenInfoTable      ; EBDB
    INY                         ; EBDD
    LDA ($00),Y                 ; EBDE
    STA MapScreenInfoTable+1    ; EBE0
    INY                         ; EBE2
    LDA ($00),Y                 ; EBE3
    STA MapHeaderWord78         ; EBE5
    INY                         ; EBE7
    LDA ($00),Y                 ; EBE8
    STA MapHeaderWord78+1       ; EBEA
    INY                         ; EBEC
    LDA ($00),Y                 ; EBED
    STA MapHeaderWord7C         ; EBEF
    INY                         ; EBF1
    LDA ($00),Y                 ; EBF2
    STA MapHeaderWord7C+1       ; EBF4
    LDA #$00                    ; EBF6
    STA ScrollY                 ; EBF8
    STA ScrollX                 ; EBFA
    STA CamTileRow              ; EBFC
    STA CamTileCol              ; EBFE
    LDA #$00                    ; EC00
    STA MapScrollUnused         ; EC02
    STA MapScrollUnused+1       ; EC04
    STA MapScrollRequest        ; EC06
    LDA Reg2010_Shadow          ; EC08
    AND #$6D                    ; EC0A
    ORA #$04                    ; EC0C
    ORA MapGfxBits              ; EC0E
    STA Reg2010_Shadow          ; EC10
    STA VT_GFXCTRL1             ; EC12
    LDA Reg2010_Shadow          ; EC15
    AND #$10                    ; EC17
    BEQ LEC31                   ; EC19
    LDA LaunchChrBase           ; EC1B
    CLC                         ; EC1D
    ADC #$01                    ; EC1E
    ASL A                       ; EC20
    CLC                         ; EC21
    ADC MapChrBank0             ; EC22
    STA MapChrBank0             ; EC24
    LDA LaunchChrBase           ; EC26
    CLC                         ; EC28
    ADC #$01                    ; EC29
    ASL A                       ; EC2B
    CLC                         ; EC2C
    ADC MapChrBank1             ; EC2D
    STA MapChrBank1             ; EC2F
LEC31:
    LDA Reg2010_Shadow          ; EC31
    AND #$10                    ; EC33
    BNE LEC53                   ; EC35
    LDA LaunchChrBase           ; EC37
    CLC                         ; EC39
    ADC #$01                    ; EC3A
    ASL A                       ; EC3C
    ASL A                       ; EC3D
    ASL A                       ; EC3E
    ASL A                       ; EC3F
    CLC                         ; EC40
    ADC MapChrBank0             ; EC41
    STA MapChrBank0             ; EC43
    LDA LaunchChrBase           ; EC45
    CLC                         ; EC47
    ADC #$01                    ; EC48
    ASL A                       ; EC4A
    ASL A                       ; EC4B
    ASL A                       ; EC4C
    ASL A                       ; EC4D
    CLC                         ; EC4E
    ADC MapChrBank1             ; EC4F
    STA MapChrBank1             ; EC51
LEC53:
    LDA MapChrBank0             ; EC53
    STA ChrBank0000             ; EC55
    LDA MapChrBank1             ; EC57
    STA ChrBank0800             ; EC59
    JSR WriteChrBanks           ; EC5B
    LDA Reg2018_Shadow          ; EC5E
    AND #$F7                    ; EC60
    ORA MapChrHiBits            ; EC62
    STA Reg2018_Shadow          ; EC64
    STA VT_CHR_VA18             ; EC66
    JSR DrawMapScreen           ; EC69
    LDA MapPalettePtr           ; EC6C
    STA $04                     ; EC6E
    LDA MapPalettePtr+1         ; EC70
    STA $05                     ; EC72
    LDY #$00                    ; EC74
    LDX #$00                    ; EC76
LEC78:
    LDA ($04),Y                 ; EC78
    STA PaletteBuffer,X         ; EC7A
    INY                         ; EC7D
    LDA ($04),Y                 ; EC7E
    STA PaletteBytes+128,X      ; EC80
    INY                         ; EC83
    INX                         ; EC84
    CPX #$10                    ; EC85
    BNE LEC78                   ; EC87
    LDX #$00                    ; EC89
LEC8B:
    LDA ($04),Y                 ; EC8B
    STA PaletteBytes+32,X       ; EC8D
    INY                         ; EC90
    LDA ($04),Y                 ; EC91
    STA PaletteBytes+160,X      ; EC93
    INY                         ; EC96
    INX                         ; EC97
    CPX #$10                    ; EC98
    BNE LEC8B                   ; EC9A
    LDX #$00                    ; EC9C
LEC9E:
    LDA ($04),Y                 ; EC9E
    STA PaletteBytes+64,X       ; ECA0
    INY                         ; ECA3
    LDA ($04),Y                 ; ECA4
    STA PaletteBytes+192,X      ; ECA6
    INY                         ; ECA9
    INX                         ; ECAA
    CPX #$10                    ; ECAB
    BNE LEC9E                   ; ECAD
    LDX #$00                    ; ECAF
LECB1:
    LDA ($04),Y                 ; ECB1
    STA PaletteBytes+96,X       ; ECB3
    INY                         ; ECB6
    LDA ($04),Y                 ; ECB7
    STA PaletteBytes+224,X      ; ECB9
    INY                         ; ECBC
    INX                         ; ECBD
    CPX #$10                    ; ECBE
    BNE LECB1                   ; ECC0
    LDA PaletteBuffer           ; ECC2
    STA PaletteBytes+8          ; ECC5
    STA PaletteBytes+16         ; ECC8
    STA PaletteBytes+24         ; ECCB
    JSR WaitVBlankStart         ; ECCE
    JSR UploadPalette           ; ECD1
    LDA ScrollX                 ; ECD4
    STA PPUSCROLL               ; ECD6
    LDA ScrollY                 ; ECD9
    STA PPUSCROLL               ; ECDB
    LDA Reg2010_Shadow          ; ECDE
    STA VT_GFXCTRL1             ; ECE0
    LDA PPUCTRL_Shadow          ; ECE3
    STA PPUCTRL                 ; ECE5
    LDA PPUMASK_Shadow          ; ECE8
    STA PPUMASK                 ; ECEA
    LDA MapBlockBank            ; ECED
    STA Addr8000Bank            ; ECEF
    JSR MapRom8000              ; ECF1
    LDA CamScreenRow            ; ECF4
    STA MapScreenRow            ; ECF6
    LDA CamScreenCol            ; ECF8
    STA MapScreenCol            ; ECFA
    LDA CamMetaRow              ; ECFC
    STA MapMetaRow              ; ECFE
    LDA CamMetaCol              ; ED00
    STA MapMetaCol              ; ED02
    LDA CamTileRow              ; ED04
    STA MapTileRow              ; ED06
    LDA CamTileCol              ; ED08
    STA MapTileCol              ; ED0A
    JSR GetMapScreenInfo        ; ED0C
    STA MapScrollFlags          ; ED0F
    RTS                         ; ED11
; data region $17ED12-$17ED12 (unused): bank 0BF $ED12: first byte (LDA opcode) of the kernel map routine at $ED12, a redraw of the whole map screen from the camera position: LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 (camera row to draw row), LDA #$1E (30 tile rows), then the row loop $ED20-$ED59 (PHA, column position, JSR $EDA3, wait for the frame, next row, BNE $ED20 at $ED58) and RTS at $ED5A; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0B0-0BF gives $ED12, and the loop at $ED20 is entered only by its own BNE; the read flag in the log is only the discarded read after the RTS at $ED11; the rest of the head is noted at $ED13
    .byte $A5
; data region $17ED13-$17ED1F (unused): code: start of the routine $ED12 (from its second byte; the same code as Leap $CD22): copies the camera position $5E/$62/$66 to the draw position $60/$64/$68 and pushes 30 before its row loop; nothing calls $ED12 (no JSR/JMP operand or pointer for it in banks 0B0-0BF)
    .byte $5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LED20:
    PHA                         ; ED20
    LDA CamScreenCol            ; ED21
    STA MapScreenCol            ; ED23
    LDA CamMetaCol              ; ED25
    STA MapMetaCol              ; ED27
    LDA CamTileCol              ; ED29
    STA MapTileCol              ; ED2B
    JSR BuildMapRow             ; ED2D
    JSR WaitVBlankStart         ; ED30
    JSR NmiVramBurst            ; ED33
    INC MapTileRow              ; ED36
    LDA MapTileRow              ; ED38
    CMP #$1E                    ; ED3A
    BNE LED40                   ; ED3C
    LDA #$00                    ; ED3E
LED40:
    STA MapTileRow              ; ED40
    AND #$01                    ; ED42
    BNE LED54                   ; ED44
    INC MapMetaRow              ; ED46
    LDA MapMetaRow              ; ED48
    CMP #$10                    ; ED4A
    BCC LED54                   ; ED4C
    LDA #$00                    ; ED4E
    STA MapMetaRow              ; ED50
    INC MapScreenRow            ; ED52
LED54:
    PLA                         ; ED54
    SEC                         ; ED55
    SBC #$01                    ; ED56
    BNE LED20                   ; ED58
    RTS                         ; ED5A
DrawMapScreen:
    LDA CamScreenCol            ; ED5B
    STA MapScreenCol            ; ED5D
    LDA CamMetaCol              ; ED5F
    STA MapMetaCol              ; ED61
    LDA CamTileCol              ; ED63
    STA MapTileCol              ; ED65
    LDA #$20                    ; ED67
LED69:
    PHA                         ; ED69
    LDA CamScreenRow            ; ED6A
    STA MapScreenRow            ; ED6C
    LDA CamMetaRow              ; ED6E
    STA MapMetaRow              ; ED70
    LDA CamTileRow              ; ED72
    STA MapTileRow              ; ED74
    JSR BuildMapColumn          ; ED76
    JSR WaitVBlankStart         ; ED79
    JSR NmiVramColumnBurst      ; ED7C
    JSR FlushVramQueue          ; ED7F
    INC MapTileCol              ; ED82
    LDA MapTileCol              ; ED84
    AND #$3F                    ; ED86
    STA MapTileCol              ; ED88
    AND #$01                    ; ED8A
    BNE LED9C                   ; ED8C
    INC MapMetaCol              ; ED8E
    LDA MapMetaCol              ; ED90
    CMP #$10                    ; ED92
    BCC LED9C                   ; ED94
    LDA #$00                    ; ED96
    STA MapMetaCol              ; ED98
    INC MapScreenCol            ; ED9A
LED9C:
    PLA                         ; ED9C
    SEC                         ; ED9D
    SBC #$01                    ; ED9E
    BNE LED69                   ; EDA0
    RTS                         ; EDA2
BuildMapRow:
    JSR MapRowOffset            ; EDA3
    LDA #$10                    ; EDA6
    STA JumpTablePtr            ; EDA8
LEDAA:
    JSR MapScreenIndex          ; EDAA
    JSR MapMetatileOffset       ; EDAD
    JSR GetMapMetatile          ; EDB0
    LDA MapTileCol              ; EDB3
    AND #$1F                    ; EDB5
    TAX                         ; EDB7
    LDA ($04),Y                 ; EDB8
    STA MapRowStrip,X           ; EDBA
    INY                         ; EDBD
    INX                         ; EDBE
    LDA ($04),Y                 ; EDBF
    STA MapRowStrip,X           ; EDC1
    JSR SetMetatileAttribute    ; EDC4
    INC MapTileCol              ; EDC7
    INC MapTileCol              ; EDC9
    LDA MapTileCol              ; EDCB
    AND #$1F                    ; EDCD
    STA MapTileCol              ; EDCF
    AND #$01                    ; EDD1
    BNE LEDE3                   ; EDD3
    INC MapMetaCol              ; EDD5
    LDA MapMetaCol              ; EDD7
    CMP #$10                    ; EDD9
    BCC LEDE3                   ; EDDB
    LDA #$00                    ; EDDD
    STA MapMetaCol              ; EDDF
    INC MapScreenCol            ; EDE1
LEDE3:
    DEC JumpTablePtr            ; EDE3
    BNE LEDAA                   ; EDE5
    LDA MapScrollRequest        ; EDE7
    ORA #$10                    ; EDE9
    STA MapScrollRequest        ; EDEB
    LDA MapTileRow              ; EDED
    STA MapRowPpuAddr           ; EDEF
    LDA #$00                    ; EDF1
    STA MapRowPpuAddr+1         ; EDF3
    ASL MapRowPpuAddr           ; EDF5
    ROL MapRowPpuAddr+1         ; EDF7
    ASL MapRowPpuAddr           ; EDF9
    ROL MapRowPpuAddr+1         ; EDFB
    ASL MapRowPpuAddr           ; EDFD
    ROL MapRowPpuAddr+1         ; EDFF
    ASL MapRowPpuAddr           ; EE01
    ROL MapRowPpuAddr+1         ; EE03
    ASL MapRowPpuAddr           ; EE05
    ROL MapRowPpuAddr+1         ; EE07
    LDA MapRowPpuAddr+1         ; EE09
    CLC                         ; EE0B
    ADC #$20                    ; EE0C
    STA MapRowPpuAddr+1         ; EE0E
    LDA #$23                    ; EE10
    STA $01                     ; EE12
    LDA MapTileCol              ; EE14
    LSR A                       ; EE16
    LSR A                       ; EE17
    CLC                         ; EE18
    ADC #$C0                    ; EE19
    STA $00                     ; EE1B
    LDA MapTileRow              ; EE1D
    AND #$1C                    ; EE1F
    ASL A                       ; EE21
    CLC                         ; EE22
    ADC $00                     ; EE23
    STA $00                     ; EE25
    LDA #$08                    ; EE27
    STA $0F                     ; EE29
    LDA $00                     ; EE2B
    AND #$3F                    ; EE2D
    TAY                         ; EE2F
    LDX VramQueueWrite          ; EE30
LEE32:
    LDA $01                     ; EE32
    STA VramQueue,X             ; EE34
    INX                         ; EE37
    LDA $00                     ; EE38
    STA VramQueue,X             ; EE3A
    INX                         ; EE3D
    LDA #$00                    ; EE3E
    STA VramQueue,X             ; EE40
    INX                         ; EE43
    LDA AttrTableCopy,Y         ; EE44
    STA VramQueue,X             ; EE47
    INX                         ; EE4A
    LDA $00                     ; EE4B
    CLC                         ; EE4D
    ADC #$01                    ; EE4E
    STA $00                     ; EE50
    TYA                         ; EE52
    CLC                         ; EE53
    ADC #$01                    ; EE54
    TAY                         ; EE56
    DEC $0F                     ; EE57
    BNE LEE32                   ; EE59
    STX VramQueueWrite          ; EE5B
    RTS                         ; EE5D
BuildMapColumn:
    JSR MapRowOffset            ; EE5E
    LDA #$0F                    ; EE61
    STA JumpTablePtr            ; EE63
LEE65:
    JSR MapScreenIndex          ; EE65
    JSR MapMetatileOffset       ; EE68
    JSR GetMapMetatile          ; EE6B
    LDA MapTileRow              ; EE6E
    AND #$1F                    ; EE70
    TAX                         ; EE72
    LDA ($04),Y                 ; EE73
    STA MapColumnStrip,X        ; EE75
    INY                         ; EE78
    INY                         ; EE79
    INX                         ; EE7A
    LDA ($04),Y                 ; EE7B
    STA MapColumnStrip,X        ; EE7D
    JSR SetMetatileAttribute_2  ; EE80
    INC MapTileRow              ; EE83
    INC MapTileRow              ; EE85
    LDA MapTileRow              ; EE87
    CMP #$1E                    ; EE89
    BNE LEE8F                   ; EE8B
    LDA #$00                    ; EE8D
LEE8F:
    STA MapTileRow              ; EE8F
    AND #$01                    ; EE91
    BNE LEEA3                   ; EE93
    INC MapMetaRow              ; EE95
    LDA MapMetaRow              ; EE97
    CMP #$10                    ; EE99
    BCC LEEA3                   ; EE9B
    LDA #$00                    ; EE9D
    STA MapMetaRow              ; EE9F
    INC MapScreenRow            ; EEA1
LEEA3:
    DEC JumpTablePtr            ; EEA3
    BNE LEE65                   ; EEA5
    LDA MapScrollRequest        ; EEA7
    ORA #$20                    ; EEA9
    STA MapScrollRequest        ; EEAB
    LDA MapTileCol              ; EEAD
    STA MapColPpuAddr           ; EEAF
    LDA #$20                    ; EEB1
    STA MapColPpuAddr+1         ; EEB3
    LDA #$23                    ; EEB5
    STA $01                     ; EEB7
    LDA MapTileCol              ; EEB9
    LSR A                       ; EEBB
    LSR A                       ; EEBC
    CLC                         ; EEBD
    ADC #$C0                    ; EEBE
    STA $00                     ; EEC0
    LDA #$08                    ; EEC2
    STA $0F                     ; EEC4
    LDA MapTileCol              ; EEC6
    LSR A                       ; EEC8
    LSR A                       ; EEC9
    TAY                         ; EECA
    LDX VramQueueWrite          ; EECB
LEECD:
    LDA $01                     ; EECD
    STA VramQueue,X             ; EECF
    INX                         ; EED2
    LDA $00                     ; EED3
    STA VramQueue,X             ; EED5
    INX                         ; EED8
    LDA #$00                    ; EED9
    STA VramQueue,X             ; EEDB
    INX                         ; EEDE
    LDA AttrTableCopy,Y         ; EEDF
    STA VramQueue,X             ; EEE2
    INX                         ; EEE5
    LDA $00                     ; EEE6
    CLC                         ; EEE8
    ADC #$08                    ; EEE9
    STA $00                     ; EEEB
    TYA                         ; EEED
    CLC                         ; EEEE
    ADC #$08                    ; EEEF
    TAY                         ; EEF1
    DEC $0F                     ; EEF2
    BNE LEECD                   ; EEF4
    STX VramQueueWrite          ; EEF6
    RTS                         ; EEF8
MapRowOffset:
    LDA MapScreenRow            ; EEF9
    STA $00                     ; EEFB
    LDA MapWidth                ; EEFD
    ASL A                       ; EEFF
    STA $01                     ; EF00
    JSR Multiply8x8             ; EF02
    LDA MapScreenRow            ; EF05
    STA $03                     ; EF07
    RTS                         ; EF09
MapScreenIndex:
; same code as MapScreenIndex in the other kernel games
    LDA $02                     ; EF0A
    STA ScreenOffset            ; EF0C
    LDA MapScreenRow            ; EF0E
    CMP $03                     ; EF10
    BEQ MapScreenIndexAddX      ; EF12
    BCC LEF24                   ; EF14
    LDA ScreenOffset            ; EF16
    CLC                         ; EF18
    ADC MapWidth                ; EF19
    CLC                         ; EF1B
    ADC MapWidth                ; EF1C
    STA ScreenOffset            ; EF1E
    JSR MapScreenIndexAddX      ; EF20
    RTS                         ; EF23
LEF24:
    LDA ScreenOffset            ; EF24
    SEC                         ; EF26
    SBC MapWidth                ; EF27
    SEC                         ; EF29
    SBC MapWidth                ; EF2A
    STA ScreenOffset            ; EF2C
    JSR MapScreenIndexAddX      ; EF2E
    RTS                         ; EF31
MapScreenIndexAddX:
    LDA MapScreenCol            ; EF32
    ASL A                       ; EF34
    CLC                         ; EF35
    ADC ScreenOffset            ; EF36
    STA ScreenOffset            ; EF38
    RTS                         ; EF3A
MapMetatileOffset:
    LDA MapMetaRow              ; EF3B
    ASL A                       ; EF3D
    ASL A                       ; EF3E
    ASL A                       ; EF3F
    ASL A                       ; EF40
    CLC                         ; EF41
    ADC MapMetaCol              ; EF42
    STA CurObjSlot              ; EF44
    RTS                         ; EF46
GetMapMetatile:
    LDA ScreenOffset            ; EF47
    TAY                         ; EF49
    LDA (MapScreenTable),Y      ; EF4A
    STA $04                     ; EF4C
    INY                         ; EF4E
    LDA (MapScreenTable),Y      ; EF4F
    STA $05                     ; EF51
    LDY CurObjSlot              ; EF53
    LDA ($04),Y                 ; EF55
    STA $04                     ; EF57
    STA $00                     ; EF59
    LDA #$00                    ; EF5B
    STA $05                     ; EF5D
    STA $01                     ; EF5F
    ASL $04                     ; EF61
    ROL $05                     ; EF63
    ASL $04                     ; EF65
    ROL $05                     ; EF67
    LDA $04                     ; EF69
    CLC                         ; EF6B
    ADC $00                     ; EF6C
    STA $04                     ; EF6E
    LDA $05                     ; EF70
    ADC $01                     ; EF72
    STA $05                     ; EF74
    LDA $04                     ; EF76
    CLC                         ; EF78
    ADC MapMetatileTable        ; EF79
    STA $04                     ; EF7B
    LDA $05                     ; EF7D
    ADC MapMetatileTable+1      ; EF7F
    STA $05                     ; EF81
    LDA MapTileRow              ; EF83
    AND #$01                    ; EF85
    ASL A                       ; EF87
    TAY                         ; EF88
    LDA MapTileCol              ; EF89
    AND #$01                    ; EF8B
    BEQ LEF90                   ; EF8D
    INY                         ; EF8F
LEF90:
    RTS                         ; EF90
; data region $17EF91-$17EF91 (unused): bank 0BF $EF91: first byte (LDA opcode) of the routine at $EF91 (LDA $17 / TAY / LDA ($78),Y / STA $04 / INY / LDA ($78),Y / STA $05 / LDY $16 / LDA ($04),Y / STA $04 / LDA #$00 / STA $05 / ASL $04 / ROL $05 ...), a kernel map routine (metatile from the screen table ($78) at the row/column in $17/$16, two bytes of it stored side by side at $7C00 + offset); nothing reaches it: it follows the RTS at $EF90, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0B0-0BF gives $EF91; the read flag in the log is only the discarded read after the RTS at $EF90; the bytes after it are noted at $EF92
    .byte $A5
; data region $17EF92-$17EF9E (unused): bank 0BF $EF92-$EF9E: start of a map routine nothing calls ($EF91-$F004: metatile from the screen table ($78) at row/column $16/$17, two bytes of it stored side by side at $7C00 + offset); no JSR/JMP operand or pointer for $EF91 in banks 0B0-0BF
    .byte $17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04,$85
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $17EFBD-$17F003 (unused): bank 0BF $EFBD-$F003: rest of the uncalled map routine at $EF91
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04
; data region $17F004-$17F004 (unused): bank 0BF $F004: the RTS that ends the kernel map routine $EF91-$F004 (STA ($04),Y at $F002 before it), which nothing reaches: no JSR/JMP operand or branch from outside gives an instruction address in $EF91-$F004, and no pointer word or lo/hi immediate pair in banks 0B0-0BF gives its entry $EF91, nor this RTS (not counted: the byte pairs at 0BC:$812C, 0BC:$82BC, 0BC:$82C0, 0BC:$82E0, 0BC:$82E4: bytes $04 $F0 of 4-byte sprite entries in the frame records of bank 0BC (read by DrawSpriteRecord), not a pointer); the read flag in the log is only the discarded read of the page-crossing BEQ at $F0E8; the routine is noted at $EF91-$F003 and the twin routine after it at $F005
    .byte $60
; data region $17F005-$17F012 (unused): bank 0BF $F005-$F012: start of the twin map routine $F005 (the same lookup, the two bytes stored one above the other; RTS at $F079), which nothing calls (no JSR/JMP operand or pointer for it in banks 0B0-0BF; the word matches for $F005 are $05F0 operands)
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $17F031-$17F079 (unused): bank 0BF $F031-$F079: rest of the uncalled map routine at $F005
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 is $80: UpdateScreenScrollFlags, LimitMapScrollX, ApplyMapScroll, MoveMapCamera and the four DrawMapEdge routines, in the map banks
    LDA MapScrollRequest        ; F07A
    CMP #$00                    ; F07C
    BEQ LF0E3                   ; F07E
    CMP #$FF                    ; F080
    BEQ LF0E3                   ; F082
    CMP #$80                    ; F084
    BNE LF0E3                   ; F086
    LDA MapBlockBank            ; F088
    STA Addr8000Bank            ; F08A
    JSR MapRom8000              ; F08C
    JSR UpdateScreenScrollFlags ; F08F
    JSR LimitMapScrollX         ; F092
    JSR LimitMapScrollX_2       ; F095
    JSR ApplyMapScroll          ; F098
    JSR MoveMapCamera           ; F09B
    LDA MapBank                 ; F09E
    STA Addr8000Bank            ; F0A0
    JSR MapRom8000              ; F0A2
    JSR DrawMapEdgeRight        ; F0A5
    JSR DrawMapEdgeLeft         ; F0A8
    JSR DrawMapEdgeBottom       ; F0AB
    JSR DrawMapEdgeTop          ; F0AE
    LDA #$00                    ; F0B1
    STA $01                     ; F0B3
    LDA MapSpeedY               ; F0B5
    BPL LF0BD                   ; F0B7
    LDA #$FF                    ; F0B9
    STA $01                     ; F0BB
LF0BD:
    LDA CameraY                 ; F0BD
    CLC                         ; F0BF
    ADC MapSpeedY               ; F0C0
    STA CameraY                 ; F0C2
    LDA CameraY+1               ; F0C4
    ADC $01                     ; F0C6
    STA CameraY+1               ; F0C8
    LDA #$00                    ; F0CA
    STA $01                     ; F0CC
    LDA MapSpeedX               ; F0CE
    BPL LF0D6                   ; F0D0
    LDA #$FF                    ; F0D2
    STA $01                     ; F0D4
LF0D6:
    LDA CameraX                 ; F0D6
    CLC                         ; F0D8
    ADC MapSpeedX               ; F0D9
    STA CameraX                 ; F0DB
    LDA CameraX+1               ; F0DD
    ADC $01                     ; F0DF
    STA CameraX+1               ; F0E1
LF0E3:
    RTS                         ; F0E3
ApplyMapScroll:
    LDA MapScrollFlags          ; F0E4
    AND #$01                    ; F0E6
    BEQ LF104                   ; F0E8
    LDA MapSpeedX               ; F0EA
    CMP #$80                    ; F0EC
    BCS LF104                   ; F0EE
    LDA ScrollX                 ; F0F0
    CLC                         ; F0F2
    ADC MapSpeedX               ; F0F3
    STA ScrollX                 ; F0F5
    LSR A                       ; F0F7
    LSR A                       ; F0F8
    LSR A                       ; F0F9
    CMP CamTileCol              ; F0FA
    BEQ LF104                   ; F0FC
    LDA MapScrollRequest        ; F0FE
    ORA #$01                    ; F100
    STA MapScrollRequest        ; F102
LF104:
    LDA MapScrollFlags          ; F104
    AND #$02                    ; F106
    BEQ LF124                   ; F108
    LDA MapSpeedX               ; F10A
    CMP #$80                    ; F10C
    BCC LF124                   ; F10E
    LDA ScrollX                 ; F110
    CLC                         ; F112
    ADC MapSpeedX               ; F113
    STA ScrollX                 ; F115
    LSR A                       ; F117
    LSR A                       ; F118
    LSR A                       ; F119
    CMP CamTileCol              ; F11A
    BEQ LF124                   ; F11C
    LDA MapScrollRequest        ; F11E
    ORA #$02                    ; F120
    STA MapScrollRequest        ; F122
LF124:
    LDA MapScrollFlags          ; F124
    AND #$04                    ; F126
    BEQ LF14A                   ; F128
    LDA MapSpeedY               ; F12A
    CMP #$80                    ; F12C
    BCS LF14A                   ; F12E
    LDA ScrollY                 ; F130
    CLC                         ; F132
    ADC MapSpeedY               ; F133
    CMP #$F0                    ; F135
    BCC LF13B                   ; F137
    LDA #$00                    ; F139
LF13B:
    STA ScrollY                 ; F13B
    LSR A                       ; F13D
    LSR A                       ; F13E
    LSR A                       ; F13F
    CMP CamTileRow              ; F140
    BEQ LF14A                   ; F142
    LDA MapScrollRequest        ; F144
    ORA #$04                    ; F146
    STA MapScrollRequest        ; F148
LF14A:
    LDA MapScrollFlags          ; F14A
    AND #$08                    ; F14C
    BEQ LF16F                   ; F14E
    LDA MapSpeedY               ; F150
    CMP #$80                    ; F152
    BCC LF16F                   ; F154
    LDA ScrollY                 ; F156
    CLC                         ; F158
    ADC MapSpeedY               ; F159
    BCS LF160                   ; F15B
    SEC                         ; F15D
    SBC #$10                    ; F15E
LF160:
    STA ScrollY                 ; F160
    LSR A                       ; F162
    LSR A                       ; F163
    LSR A                       ; F164
    CMP CamTileRow              ; F165
    BEQ LF16F                   ; F167
    LDA MapScrollRequest        ; F169
    ORA #$08                    ; F16B
    STA MapScrollRequest        ; F16D
LF16F:
    RTS                         ; F16F
MoveMapCamera:
; same code as MoveMapCamera in the other kernel games: steps the camera for the request bits in $87
    LDA MapScrollRequest        ; F170
    AND #$01                    ; F172
    BEQ LF1A0                   ; F174
    INC CamTileCol              ; F176
    LDA CamTileCol              ; F178
    AND #$1F                    ; F17A
    STA CamTileCol              ; F17C
    AND #$01                    ; F17E
    BNE LF1A0                   ; F180
    INC CamMetaCol              ; F182
    LDA CamMetaCol              ; F184
    CMP #$10                    ; F186
    BCC LF1A0                   ; F188
    LDA #$00                    ; F18A
    STA CamMetaCol              ; F18C
    INC CamScreenCol            ; F18E
    LDA MapWrap                 ; F190
    AND #$40                    ; F192
    BEQ LF1A0                   ; F194
    LDA CamScreenCol            ; F196
    CMP MapWidth                ; F198
    BNE LF1A0                   ; F19A
    LDA #$00                    ; F19C
    STA CamScreenCol            ; F19E
LF1A0:
    LDA MapScrollRequest        ; F1A0
    AND #$02                    ; F1A2
    BEQ LF1D3                   ; F1A4
    DEC CamTileCol              ; F1A6
    LDA CamTileCol              ; F1A8
    AND #$1F                    ; F1AA
    STA CamTileCol              ; F1AC
    AND #$01                    ; F1AE
    BEQ LF1D3                   ; F1B0
    DEC CamMetaCol              ; F1B2
    LDA CamMetaCol              ; F1B4
    CMP #$FF                    ; F1B6
    BCC LF1D3                   ; F1B8
    LDA #$0F                    ; F1BA
    STA CamMetaCol              ; F1BC
    DEC CamScreenCol            ; F1BE
    LDA MapWrap                 ; F1C0
    AND #$40                    ; F1C2
    BEQ LF1D3                   ; F1C4
    LDA CamScreenCol            ; F1C6
    CMP #$FF                    ; F1C8
    BNE LF1D3                   ; F1CA
    LDA MapWidth                ; F1CC
    SEC                         ; F1CE
    SBC #$01                    ; F1CF
    STA CamScreenCol            ; F1D1
LF1D3:
    LDA MapScrollRequest        ; F1D3
    AND #$04                    ; F1D5
    BEQ LF207                   ; F1D7
    INC CamTileRow              ; F1D9
    LDA CamTileRow              ; F1DB
    CMP #$1E                    ; F1DD
    BNE LF1E3                   ; F1DF
    LDA #$00                    ; F1E1
LF1E3:
    STA CamTileRow              ; F1E3
    AND #$01                    ; F1E5
    BNE LF207                   ; F1E7
    INC CamMetaRow              ; F1E9
    LDA CamMetaRow              ; F1EB
    CMP #$10                    ; F1ED
    BCC LF207                   ; F1EF
    LDA #$00                    ; F1F1
    STA CamMetaRow              ; F1F3
    INC CamScreenRow            ; F1F5
    LDA MapWrap                 ; F1F7
    AND #$80                    ; F1F9
    BEQ LF207                   ; F1FB
    LDA CamScreenRow            ; F1FD
    CMP MapHeight               ; F1FF
    BNE LF207                   ; F201
    LDA #$00                    ; F203
    .byte $85,$5E
LF207:
    LDA MapScrollRequest        ; F207
    AND #$08                    ; F209
    BEQ LF23E                   ; F20B
    DEC CamTileRow              ; F20D
    LDA CamTileRow              ; F20F
    CMP #$FF                    ; F211
    BNE LF217                   ; F213
    LDA #$1D                    ; F215
LF217:
    STA CamTileRow              ; F217
    AND #$01                    ; F219
    BEQ LF23E                   ; F21B
    DEC CamMetaRow              ; F21D
    LDA CamMetaRow              ; F21F
    CMP #$FF                    ; F221
    BCC LF23E                   ; F223
    LDA #$0F                    ; F225
    STA CamMetaRow              ; F227
    DEC CamScreenRow            ; F229
    LDA MapWrap                 ; F22B
    AND #$80                    ; F22D
    BEQ LF23E                   ; F22F
    LDA CamScreenRow            ; F231
    CMP #$FF                    ; F233
    BNE LF23E                   ; F235
    LDA MapHeight               ; F237
    SEC                         ; F239
    SBC #$01                    ; F23A
    STA CamScreenRow            ; F23C
LF23E:
    RTS                         ; F23E
DrawMapEdgeRight:
; same code as DrawMapEdgeRight in the other kernel games
    LDA MapScrollRequest        ; F23F
    AND #$01                    ; F241
    BEQ LF27D                   ; F243
    LDA CamScreenRow            ; F245
    STA MapScreenRow            ; F247
    LDA CamScreenCol            ; F249
    STA MapScreenCol            ; F24B
    LDA CamMetaRow              ; F24D
    STA MapMetaRow              ; F24F
    LDA CamMetaCol              ; F251
    CLC                         ; F253
    ADC #$10                    ; F254
    CMP #$10                    ; F256
    BCC LF26B                   ; F258
    INC MapScreenCol            ; F25A
    PHA                         ; F25C
    LDA MapScreenCol            ; F25D
    CMP MapWidth                ; F25F
    BNE LF267                   ; F261
    LDA #$00                    ; F263
    STA MapScreenCol            ; F265
LF267:
    PLA                         ; F267
    SEC                         ; F268
    SBC #$10                    ; F269
LF26B:
    STA MapMetaCol              ; F26B
    LDA CamTileRow              ; F26D
    STA MapTileRow              ; F26F
    LDA CamTileCol              ; F271
    CLC                         ; F273
    ADC #$20                    ; F274
    AND #$1F                    ; F276
    STA MapTileCol              ; F278
    JSR BuildMapColumn          ; F27A
LF27D:
    RTS                         ; F27D
DrawMapEdgeLeft:
; same code as DrawMapEdgeLeft in the other kernel games
    LDA MapScrollRequest        ; F27E
    AND #$02                    ; F280
    BEQ LF29F                   ; F282
    LDA CamScreenRow            ; F284
    STA MapScreenRow            ; F286
    LDA CamScreenCol            ; F288
    STA MapScreenCol            ; F28A
    LDA CamMetaRow              ; F28C
    STA MapMetaRow              ; F28E
    LDA CamMetaCol              ; F290
    STA MapMetaCol              ; F292
    LDA CamTileRow              ; F294
    STA MapTileRow              ; F296
    LDA CamTileCol              ; F298
    STA MapTileCol              ; F29A
    JSR BuildMapColumn          ; F29C
LF29F:
    RTS                         ; F29F
DrawMapEdgeBottom:
; same code as DrawMapEdgeBottom in the other kernel games
    LDA MapScrollRequest        ; F2A0
    AND #$04                    ; F2A2
    BEQ LF2E3                   ; F2A4
    LDA CamScreenRow            ; F2A6
    STA MapScreenRow            ; F2A8
    LDA CamScreenCol            ; F2AA
    STA MapScreenCol            ; F2AC
    LDA CamMetaRow              ; F2AE
    CLC                         ; F2B0
    ADC #$0F                    ; F2B1
    CMP #$10                    ; F2B3
    BCC LF2C8                   ; F2B5
    INC MapScreenRow            ; F2B7
    PHA                         ; F2B9
    LDA MapScreenRow            ; F2BA
    CMP MapHeight               ; F2BC
    BNE LF2C4                   ; F2BE
    LDA #$00                    ; F2C0
    STA MapScreenRow            ; F2C2
LF2C4:
    PLA                         ; F2C4
    SEC                         ; F2C5
    SBC #$10                    ; F2C6
LF2C8:
    STA MapMetaRow              ; F2C8
    LDA CamMetaCol              ; F2CA
    STA MapMetaCol              ; F2CC
    LDA CamTileRow              ; F2CE
    CLC                         ; F2D0
    ADC #$1E                    ; F2D1
    CMP #$1E                    ; F2D3
    BCC LF2DA                   ; F2D5
    SEC                         ; F2D7
    SBC #$1E                    ; F2D8
LF2DA:
    STA MapTileRow              ; F2DA
    LDA CamTileCol              ; F2DC
    STA MapTileCol              ; F2DE
    JSR BuildMapRow             ; F2E0
LF2E3:
    RTS                         ; F2E3
DrawMapEdgeTop:
    LDA MapScrollRequest        ; F2E4
    AND #$08                    ; F2E6
    BEQ LF305                   ; F2E8
    LDA CamScreenRow            ; F2EA
    STA MapScreenRow            ; F2EC
    LDA CamScreenCol            ; F2EE
    STA MapScreenCol            ; F2F0
    LDA CamMetaRow              ; F2F2
    STA MapMetaRow              ; F2F4
    LDA CamMetaCol              ; F2F6
    STA MapMetaCol              ; F2F8
    LDA CamTileRow              ; F2FA
    STA MapTileRow              ; F2FC
    LDA CamTileCol              ; F2FE
    STA MapTileCol              ; F300
    JSR BuildMapRow             ; F302
LF305:
    RTS                         ; F305
LimitMapScrollX:
    LDA MapWrap                 ; F306
    AND #$40                    ; F308
    BNE LF349                   ; F30A
    LDA MapSpeedX               ; F30C
    CMP #$80                    ; F30E
    BCS LF32B                   ; F310
    LDA #$10                    ; F312
    STA $0F                     ; F314
    JSR CheckMapRightEdge       ; F316
    BCC LF32B                   ; F319
    LDA ScrollX                 ; F31B
    AND #$0F                    ; F31D
    BEQ LF327                   ; F31F
    LDA MapScrollFlags          ; F321
    AND #$01                    ; F323
    BNE LF32B                   ; F325
LF327:
    LDA #$00                    ; F327
    STA MapSpeedX               ; F329
LF32B:
    LDA MapSpeedX               ; F32B
    CMP #$80                    ; F32D
    BCC LF349                   ; F32F
    LDA CamScreenCol            ; F331
    BNE LF349                   ; F333
    LDA CamMetaCol              ; F335
    BNE LF349                   ; F337
    LDA ScrollX                 ; F339
    AND #$0F                    ; F33B
    BEQ LF345                   ; F33D
    LDA MapScrollFlags          ; F33F
    AND #$02                    ; F341
    BNE LF349                   ; F343
LF345:
    LDA #$00                    ; F345
    STA MapSpeedX               ; F347
LF349:
    LDA MapWrap                 ; F349
    AND #$80                    ; F34B
    BNE LF38C                   ; F34D
    LDA MapSpeedY               ; F34F
    CMP #$80                    ; F351
    BCS LF36E                   ; F353
    LDA #$0F                    ; F355
    STA $0F                     ; F357
    JSR CheckMapBottomEdge      ; F359
    BCC LF36E                   ; F35C
    LDA ScrollY                 ; F35E
    AND #$0F                    ; F360
    BEQ LF36A                   ; F362
    LDA MapScrollFlags          ; F364
    AND #$04                    ; F366
    BNE LF36E                   ; F368
LF36A:
    LDA #$00                    ; F36A
    STA MapSpeedY               ; F36C
LF36E:
    LDA MapSpeedY               ; F36E
    CMP #$80                    ; F370
    BCC LF38C                   ; F372
    LDA CamScreenRow            ; F374
    BNE LF38C                   ; F376
    LDA CamMetaRow              ; F378
    BNE LF38C                   ; F37A
    LDA ScrollY                 ; F37C
    AND #$0F                    ; F37E
    BEQ LF388                   ; F380
    LDA MapScrollFlags          ; F382
    AND #$08                    ; F384
    BNE LF38C                   ; F386
LF388:
    LDA #$00                    ; F388
    STA MapSpeedY               ; F38A
LF38C:
    RTS                         ; F38C
GetMapScreenInfo:
    LDA MapScreenRow            ; F38D
    STA $00                     ; F38F
    LDA MapWidth                ; F391
    STA $01                     ; F393
    JSR Multiply8x8             ; F395
    LDA $02                     ; F398
    CLC                         ; F39A
    ADC MapScreenCol            ; F39B
    TAY                         ; F39D
    LDA (MapScreenInfoTable),Y  ; F39E
    RTS                         ; F3A0
LimitMapScrollX_2:
; same code as LimitMapScrollX_2 in the other kernel games
    LDA MapWrap                 ; F3A1
    AND #$40                    ; F3A3
    BNE LF416                   ; F3A5
    LDA MapSpeedX               ; F3A7
    CMP #$80                    ; F3A9
    BCS LF3E0                   ; F3AB
    LDA MapTileCol              ; F3AD
    AND #$01                    ; F3AF
    BEQ LF3E0                   ; F3B1
    LDA ScrollX                 ; F3B3
    CLC                         ; F3B5
    ADC MapSpeedX               ; F3B6
    LSR A                       ; F3B8
    LSR A                       ; F3B9
    LSR A                       ; F3BA
    CMP MapTileCol              ; F3BB
    BEQ LF3E0                   ; F3BD
    LDA #$11                    ; F3BF
    STA $0F                     ; F3C1
    JSR CheckMapRightEdge       ; F3C3
    BCS LF3D7                   ; F3C6
    LDA MapMetaCol              ; F3C8
    CMP #$0F                    ; F3CA
    BCC LF3E0                   ; F3CC
    INC MapScreenCol            ; F3CE
    JSR GetMapScreenInfo        ; F3D0
    AND #$01                    ; F3D3
    BNE LF3E0                   ; F3D5
LF3D7:
    LDA #$08                    ; F3D7
    SEC                         ; F3D9
    SBC ScrollX                 ; F3DA
    AND #$07                    ; F3DC
    STA MapSpeedX               ; F3DE
LF3E0:
    LDA MapSpeedX               ; F3E0
    CMP #$80                    ; F3E2
    BCC LF416                   ; F3E4
    LDA MapTileCol              ; F3E6
    AND #$01                    ; F3E8
    BNE LF416                   ; F3EA
    LDA ScrollX                 ; F3EC
    CLC                         ; F3EE
    ADC MapSpeedX               ; F3EF
    LSR A                       ; F3F1
    LSR A                       ; F3F2
    LSR A                       ; F3F3
    CMP MapTileCol              ; F3F4
    BEQ LF416                   ; F3F6
    LDA MapScreenCol            ; F3F8
    ORA MapMetaCol              ; F3FA
    BEQ LF40B                   ; F3FC
    LDA MapMetaCol              ; F3FE
    BNE LF416                   ; F400
    DEC MapScreenCol            ; F402
    JSR GetMapScreenInfo        ; F404
    AND #$02                    ; F407
    BNE LF416                   ; F409
LF40B:
    LDA ScrollX                 ; F40B
    AND #$07                    ; F40D
    EOR #$FF                    ; F40F
    CLC                         ; F411
    ADC #$01                    ; F412
    STA MapSpeedX               ; F414
LF416:
    LDA MapWrap                 ; F416
    AND #$80                    ; F418
    BNE LF48B                   ; F41A
    LDA MapSpeedY               ; F41C
    CMP #$80                    ; F41E
    BCS LF455                   ; F420
    LDA MapTileRow              ; F422
    AND #$01                    ; F424
    BEQ LF455                   ; F426
    LDA ScrollY                 ; F428
    CLC                         ; F42A
    ADC MapSpeedY               ; F42B
    LSR A                       ; F42D
    LSR A                       ; F42E
    LSR A                       ; F42F
    CMP MapTileRow              ; F430
    BEQ LF455                   ; F432
    LDA #$10                    ; F434
    STA $0F                     ; F436
    JSR CheckMapBottomEdge      ; F438
    BCS LF44C                   ; F43B
    LDA MapMetaRow              ; F43D
    CMP #$0E                    ; F43F
    BCC LF455                   ; F441
    INC MapScreenRow            ; F443
    JSR GetMapScreenInfo        ; F445
    AND #$04                    ; F448
    BNE LF455                   ; F44A
LF44C:
    LDA #$08                    ; F44C
    SEC                         ; F44E
    SBC ScrollY                 ; F44F
    AND #$07                    ; F451
    STA MapSpeedY               ; F453
LF455:
    LDA MapSpeedY               ; F455
    CMP #$80                    ; F457
    BCC LF48B                   ; F459
    LDA MapTileRow              ; F45B
    AND #$01                    ; F45D
    BNE LF48B                   ; F45F
    LDA ScrollY                 ; F461
    CLC                         ; F463
    ADC MapSpeedY               ; F464
    LSR A                       ; F466
    LSR A                       ; F467
    LSR A                       ; F468
    CMP MapTileRow              ; F469
    BEQ LF48B                   ; F46B
    LDA MapScreenRow            ; F46D
    ORA MapMetaRow              ; F46F
    BEQ LF480                   ; F471
    LDA MapMetaRow              ; F473
    BNE LF48B                   ; F475
    DEC MapScreenRow            ; F477
    JSR GetMapScreenInfo        ; F479
    AND #$08                    ; F47C
    BNE LF48B                   ; F47E
LF480:
    LDA ScrollY                 ; F480
    AND #$07                    ; F482
    EOR #$FF                    ; F484
    CLC                         ; F486
    ADC #$01                    ; F487
    STA MapSpeedY               ; F489
LF48B:
    RTS                         ; F48B
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; F48C
    STA MapScreenRow            ; F48E
    LDA CamScreenCol            ; F490
    STA MapScreenCol            ; F492
    LDA CamMetaRow              ; F494
    STA MapMetaRow              ; F496
    LDA CamMetaCol              ; F498
    STA MapMetaCol              ; F49A
    LDA CamTileRow              ; F49C
    STA MapTileRow              ; F49E
    LDA CamTileCol              ; F4A0
    STA MapTileCol              ; F4A2
    LDA MapScrollFlags          ; F4A4
    AND #$80                    ; F4A6
    BNE LF4E8                   ; F4A8
    LDA MapMetaRow              ; F4AA
    BNE LF4C9                   ; F4AC
    LDA MapTileRow              ; F4AE
    AND #$01                    ; F4B0
    BNE LF4C9                   ; F4B2
    LDA ScrollY                 ; F4B4
    AND #$07                    ; F4B6
    BNE LF4C9                   ; F4B8
    LDA MapScrollFlags          ; F4BA
    AND #$03                    ; F4BC
    STA MapScrollFlags          ; F4BE
    JSR GetMapScreenInfo        ; F4C0
    AND #$0C                    ; F4C3
    ORA MapScrollFlags          ; F4C5
    STA MapScrollFlags          ; F4C7
LF4C9:
    LDA MapMetaCol              ; F4C9
    BNE LF4E8                   ; F4CB
    LDA MapTileCol              ; F4CD
    AND #$01                    ; F4CF
    BNE LF4E8                   ; F4D1
    LDA ScrollX                 ; F4D3
    AND #$07                    ; F4D5
    BNE LF4E8                   ; F4D7
    LDA MapScrollFlags          ; F4D9
    AND #$0C                    ; F4DB
    STA MapScrollFlags          ; F4DD
    JSR GetMapScreenInfo        ; F4DF
    AND #$03                    ; F4E2
    ORA MapScrollFlags          ; F4E4
    STA MapScrollFlags          ; F4E6
LF4E8:
    RTS                         ; F4E8
CheckMapRightEdge:
    LDA CamScreenCol            ; F4E9
    STA $00                     ; F4EB
    LDA #$00                    ; F4ED
    STA $01                     ; F4EF
    ASL $00                     ; F4F1
    ROL $01                     ; F4F3
    ASL $00                     ; F4F5
    ROL $01                     ; F4F7
    ASL $00                     ; F4F9
    ROL $01                     ; F4FB
    ASL $00                     ; F4FD
    ROL $01                     ; F4FF
    LDA $00                     ; F501
    CLC                         ; F503
    ADC CamMetaCol              ; F504
    STA $00                     ; F506
    LDA $01                     ; F508
    ADC #$00                    ; F50A
    STA $01                     ; F50C
    LDA $00                     ; F50E
    CLC                         ; F510
    ADC $0F                     ; F511
    STA $00                     ; F513
    LDA $01                     ; F515
    ADC #$00                    ; F517
    STA $01                     ; F519
    LDA $00                     ; F51B
    SEC                         ; F51D
    SBC MapRightLimit           ; F51E
    LDA $01                     ; F520
    SBC MapRightLimit+1         ; F522
    RTS                         ; F524
CheckMapBottomEdge:
    LDA CamScreenRow            ; F525
    STA $00                     ; F527
    LDA #$00                    ; F529
    STA $01                     ; F52B
    ASL $00                     ; F52D
    ROL $01                     ; F52F
    ASL $00                     ; F531
    ROL $01                     ; F533
    ASL $00                     ; F535
    ROL $01                     ; F537
    ASL $00                     ; F539
    ROL $01                     ; F53B
    LDA $00                     ; F53D
    CLC                         ; F53F
    ADC CamMetaRow              ; F540
    STA $00                     ; F542
    LDA $01                     ; F544
    ADC #$00                    ; F546
    STA $01                     ; F548
    LDA $00                     ; F54A
    CLC                         ; F54C
    ADC $0F                     ; F54D
    STA $00                     ; F54F
    LDA $01                     ; F551
    ADC #$00                    ; F553
    STA $01                     ; F555
    LDA $00                     ; F557
    SEC                         ; F559
    SBC MapBottomLimit          ; F55A
    LDA $01                     ; F55C
    SBC MapBottomLimit+1        ; F55E
    RTS                         ; F560
SetMetatileAttribute:
    LDA MapTileRow              ; F561
    AND #$1C                    ; F563
    ASL A                       ; F565
    ASL A                       ; F566
    ASL A                       ; F567
    ORA MapTileCol              ; F568
    LSR A                       ; F56A
    LSR A                       ; F56B
    TAX                         ; F56C
    LDA MapTileCol              ; F56D
    AND #$02                    ; F56F
    LSR A                       ; F571
    LSR A                       ; F572
    PHP                         ; F573
    LDA MapTileRow              ; F574
    AND #$02                    ; F576
    LSR A                       ; F578
    PLP                         ; F579
    ROL A                       ; F57A
    ASL A                       ; F57B
    ASL A                       ; F57C
    LDY #$04                    ; F57D
    CLC                         ; F57F
    ADC ($04),Y                 ; F580
    TAY                         ; F582
    LDA AttrTableCopy,X         ; F583
    AND LF5CF,Y                 ; F586
    ORA LF5BF,Y                 ; F589
    STA AttrTableCopy,X         ; F58C
    RTS                         ; F58F
SetMetatileAttribute_2:
    LDA MapTileRow              ; F590
    AND #$1C                    ; F592
    ASL A                       ; F594
    ASL A                       ; F595
    ASL A                       ; F596
    ORA MapTileCol              ; F597
    LSR A                       ; F599
    LSR A                       ; F59A
    TAX                         ; F59B
    LDA MapTileCol              ; F59C
    AND #$02                    ; F59E
    LSR A                       ; F5A0
    LSR A                       ; F5A1
    PHP                         ; F5A2
    LDA MapTileRow              ; F5A3
    AND #$02                    ; F5A5
    LSR A                       ; F5A7
    PLP                         ; F5A8
    ROL A                       ; F5A9
    ASL A                       ; F5AA
    ASL A                       ; F5AB
    LDY #$04                    ; F5AC
    CLC                         ; F5AE
    ADC ($04),Y                 ; F5AF
    TAY                         ; F5B1
    LDA AttrTableCopy,X         ; F5B2
    AND LF5CF,Y                 ; F5B5
    ORA LF5BF,Y                 ; F5B8
    STA AttrTableCopy,X         ; F5BB
    RTS                         ; F5BE
LF5BF:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF5CF:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
GetMapPropertyAt:
; value of the 8x8 cell at map position $12/$13 (Y) and $14/$15 (X) in the property map of bank $94 (screen table at ($78), 2x2 blocks at ($7C)); returned in A
    LDA Addr8000Bank            ; F5DF
    PHA                         ; F5E1
    LDA MapBlockBank            ; F5E2
    STA Addr8000Bank            ; F5E4
    JSR MapRom8000              ; F5E6
    LDA JumpTarget+1            ; F5E9
    STA $00                     ; F5EB
    LDA MapWidth                ; F5ED
    STA $01                     ; F5EF
    JSR Multiply8x8             ; F5F1
    LDA $02                     ; F5F4
    CLC                         ; F5F6
    ADC MapProbeX+1             ; F5F7
    ASL A                       ; F5F9
    TAY                         ; F5FA
    LDA (MapHeaderWord78),Y     ; F5FB
    STA $04                     ; F5FD
    INY                         ; F5FF
    LDA (MapHeaderWord78),Y     ; F600
    STA $05                     ; F602
    LDA JumpTarget              ; F604
    AND #$F0                    ; F606
    STA $0F                     ; F608
    LDA MapProbeX               ; F60A
    LSR A                       ; F60C
    LSR A                       ; F60D
    LSR A                       ; F60E
    LSR A                       ; F60F
    CLC                         ; F610
    ADC $0F                     ; F611
    TAY                         ; F613
    LDA ($04),Y                 ; F614
    STA $04                     ; F616
    LDA #$00                    ; F618
    STA $05                     ; F61A
    ASL $04                     ; F61C
    ROL $05                     ; F61E
    ASL $04                     ; F620
    ROL $05                     ; F622
    LDA $04                     ; F624
    CLC                         ; F626
    ADC MapHeaderWord7C         ; F627
    STA $04                     ; F629
    LDA $05                     ; F62B
    ADC MapHeaderWord7C+1       ; F62D
    STA $05                     ; F62F
    LDA JumpTarget              ; F631
    AND #$08                    ; F633
    LSR A                       ; F635
    LSR A                       ; F636
    STA $0F                     ; F637
    LDA MapProbeX               ; F639
    AND #$08                    ; F63B
    LSR A                       ; F63D
    LSR A                       ; F63E
    LSR A                       ; F63F
    CLC                         ; F640
    ADC $0F                     ; F641
    TAY                         ; F643
    LDA ($04),Y                 ; F644
    TAY                         ; F646
    PLA                         ; F647
    STA Addr8000Bank            ; F648
    JSR MapRom8000              ; F64A
    TYA                         ; F64D
    RTS                         ; F64E
; data region $17F64F-$17F64F (unused): bank 0BF $F64F: first byte (LDA opcode) of the kernel map routine at $F64F: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in and return in A the metatile number at the position $12-$15 from the screen table ($72); PLA at $F687 restores the bank, RTS at $F68E; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0B0-0BF gives $F64F; $F652, where the static decode starts, is no entry of its own (the PLA at $F687 takes what this PHA pushes); the read flag in the log is only the discarded read after the RTS at $F64E; the next two bytes are noted at $F650
    .byte $A5
; data region $17F650-$17F651 (unused): code: the LDA $30 operand and PHA of the routine $F64F (saves $30, maps bank $81 with JSR $E18A ...), which nothing calls (no JSR/JMP operand or pointer for $F64F in banks 0B0-0BF)
    .byte $30,$48
    LDA MapBank                 ; F652
    STA Addr8000Bank            ; F654
    JSR MapRom8000              ; F656
    LDA JumpTarget+1            ; F659
    STA $00                     ; F65B
    LDA MapWidth                ; F65D
    STA $01                     ; F65F
    JSR Multiply8x8             ; F661
    LDA $02                     ; F664
    CLC                         ; F666
    ADC MapProbeX+1             ; F667
    ASL A                       ; F669
    TAY                         ; F66A
    LDA (MapScreenTable),Y      ; F66B
    STA $04                     ; F66D
    INY                         ; F66F
    LDA (MapScreenTable),Y      ; F670
    STA $05                     ; F672
    LDA JumpTarget              ; F674
    AND #$F0                    ; F676
    STA $0F                     ; F678
    LDA MapProbeX               ; F67A
    LSR A                       ; F67C
    LSR A                       ; F67D
    LSR A                       ; F67E
    LSR A                       ; F67F
    CLC                         ; F680
    ADC $0F                     ; F681
    TAY                         ; F683
    LDA ($04),Y                 ; F684
    TAY                         ; F686
    PLA                         ; F687
    STA Addr8000Bank            ; F688
    JSR MapRom8000              ; F68A
    TYA                         ; F68D
    RTS                         ; F68E
; data region $17F68F-$17F691 (unused): bank 0BF $F68F-$F691: the first two instructions of the kernel map routine at $F68F: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in, take the screen's metatile at the position $12-$15 from the screen table ($72), multiply it by 5, add the metatile table pointer and return the byte for the quadrant in A; PLA at $F706 restores the bank, RTS at $F70D; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0B0-0BF gives $F68F; $F692, where the static decode starts, is no entry of its own (the PLA at $F706 takes what this PHA pushes); no recording runs it
    .byte $A5,$30,$48
    LDA MapBank                 ; F692
    STA Addr8000Bank            ; F694
    JSR MapRom8000              ; F696
    LDA JumpTarget+1            ; F699
    STA $00                     ; F69B
    LDA MapWidth                ; F69D
    STA $01                     ; F69F
    JSR Multiply8x8             ; F6A1
    LDA $02                     ; F6A4
    CLC                         ; F6A6
    ADC MapProbeX+1             ; F6A7
    ASL A                       ; F6A9
    TAY                         ; F6AA
    LDA (MapScreenTable),Y      ; F6AB
    STA $04                     ; F6AD
    INY                         ; F6AF
    LDA (MapScreenTable),Y      ; F6B0
    STA $05                     ; F6B2
    LDA JumpTarget              ; F6B4
    AND #$F0                    ; F6B6
    STA $0F                     ; F6B8
    LDA MapProbeX               ; F6BA
    LSR A                       ; F6BC
    LSR A                       ; F6BD
    LSR A                       ; F6BE
    LSR A                       ; F6BF
    CLC                         ; F6C0
    ADC $0F                     ; F6C1
    TAY                         ; F6C3
    LDA ($04),Y                 ; F6C4
    STA $04                     ; F6C6
    STA $0F                     ; F6C8
    LDA #$00                    ; F6CA
    STA $05                     ; F6CC
    ASL $04                     ; F6CE
    ROL $05                     ; F6D0
    ASL $04                     ; F6D2
    ROL $05                     ; F6D4
    LDA $04                     ; F6D6
    CLC                         ; F6D8
    ADC $0F                     ; F6D9
    STA $04                     ; F6DB
    LDA $05                     ; F6DD
    ADC #$00                    ; F6DF
    STA $05                     ; F6E1
    LDA $04                     ; F6E3
    CLC                         ; F6E5
    ADC MapMetatileTable        ; F6E6
    STA $04                     ; F6E8
    LDA $05                     ; F6EA
    ADC MapMetatileTable+1      ; F6EC
    STA $05                     ; F6EE
    LDA JumpTarget              ; F6F0
    AND #$08                    ; F6F2
    LSR A                       ; F6F4
    LSR A                       ; F6F5
    STA $0F                     ; F6F6
    LDA MapProbeX               ; F6F8
    AND #$08                    ; F6FA
    LSR A                       ; F6FC
    LSR A                       ; F6FD
    LSR A                       ; F6FE
    CLC                         ; F6FF
    ADC $0F                     ; F700
    TAY                         ; F702
    LDA ($04),Y                 ; F703
    TAY                         ; F705
    PLA                         ; F706
    STA Addr8000Bank            ; F707
    JSR MapRom8000              ; F709
    TYA                         ; F70C
    RTS                         ; F70D
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; F70E
    STA $0F                     ; F710
    LDA JumpTarget              ; F712
    CLC                         ; F714
    ADC ScrollY                 ; F715
    SEC                         ; F717
    SBC CameraY                 ; F718
    LSR A                       ; F71A
    LSR A                       ; F71B
    LSR A                       ; F71C
    STA JumpTarget              ; F71D
    LDA MapProbeX               ; F71F
    CLC                         ; F721
    ADC ScrollX                 ; F722
    SEC                         ; F724
    SBC CameraX                 ; F725
    LSR A                       ; F727
    LSR A                       ; F728
    LSR A                       ; F729
    STA MapProbeX               ; F72A
    LDA #$00                    ; F72C
    STA JumpTarget+1            ; F72E
    ASL JumpTarget              ; F730
    ROL JumpTarget+1            ; F732
    ASL JumpTarget              ; F734
    ROL JumpTarget+1            ; F736
    ASL JumpTarget              ; F738
    ROL JumpTarget+1            ; F73A
    ASL JumpTarget              ; F73C
    ROL JumpTarget+1            ; F73E
    ASL JumpTarget              ; F740
    ROL JumpTarget+1            ; F742
    LDA JumpTarget              ; F744
    CLC                         ; F746
    ADC MapProbeX               ; F747
    STA JumpTarget              ; F749
    LDA JumpTarget+1            ; F74B
    CLC                         ; F74D
    ADC #$20                    ; F74E
    STA JumpTarget+1            ; F750
    LDX VramQueueWrite          ; F752
    LDA JumpTarget+1            ; F754
    STA VramQueue,X             ; F756
    INX                         ; F759
    LDA JumpTarget              ; F75A
    STA VramQueue,X             ; F75C
    INX                         ; F75F
    LDA #$00                    ; F760
    ORA #$40                    ; F762
    STA VramQueue,X             ; F764
    INX                         ; F767
    LDA $0F                     ; F768
    STA VramQueue,X             ; F76A
    INX                         ; F76D
    STX VramQueueWrite          ; F76E
    .byte $60
DrawObjects:
    LDA NMIFlag                 ; F771
    ORA #$20                    ; F773
    STA NMIFlag                 ; F775
    LDX #$00                    ; F777
    STX CurObjSlot              ; F779
LF77B:
    LDX CurObjSlot              ; F77B
    LDA $60B8,X                 ; F77D
    AND #$C0                    ; F780
    BEQ LF7D1                   ; F782
    LDA $6058,X                 ; F784
    CMP #$FF                    ; F787
    BEQ LF7D1                   ; F789
    LDA $60C8,X                 ; F78B
    AND #$80                    ; F78E
    BNE LF7B2                   ; F790
    LDA $6020,X                 ; F792
    SEC                         ; F795
    SBC CameraY                 ; F796
    STA $6048,X                 ; F798
    LDA $6028,X                 ; F79B
    SBC CameraY+1               ; F79E
    BNE LF7D1                   ; F7A0
    LDA $6038,X                 ; F7A2
    SEC                         ; F7A5
    SBC CameraX                 ; F7A6
    STA $6050,X                 ; F7A8
    LDA $6040,X                 ; F7AB
    SBC CameraX+1               ; F7AE
    BNE LF7D1                   ; F7B0
LF7B2:
    LDA $6048,X                 ; F7B2
    STA SprDrawY                ; F7B5
    LDA $6050,X                 ; F7B7
    STA SprDrawX                ; F7BA
    LDA $6060,X                 ; F7BC
    STA SprDrawFlip             ; F7BF
    LDA $6160,X                 ; F7C1
    STA SprChrSetup             ; F7C4
    LDA $6158,X                 ; F7C6
    STA Addr8000Bank            ; F7C9
    JSR MapRom8000              ; F7CB
    JSR DrawObject              ; F7CE
LF7D1:
    LDX CurObjSlot              ; F7D1
    INX                         ; F7D3
    STX CurObjSlot              ; F7D4
    CPX #$08                    ; F7D6
    BNE LF77B                   ; F7D8
    LDA NMIFlag                 ; F7DA
    AND #$DF                    ; F7DC
    STA NMIFlag                 ; F7DE
    RTS                         ; F7E0
DrawObject:
    LDA $6058,X                 ; F7E1
    ASL A                       ; F7E4
    TAY                         ; F7E5
    LDA $8001,Y                 ; F7E6
    STA $04                     ; F7E9
    LDA $8002,Y                 ; F7EB
    STA $05                     ; F7EE
    BCC LF7FC                   ; F7F0
    LDA $8101,Y                 ; F7F2
    STA $04                     ; F7F5
    LDA $8102,Y                 ; F7F7
    STA $05                     ; F7FA
LF7FC:
    LDA $60E8,X                 ; F7FC
    AND #$80                    ; F7FF
    BEQ LF814                   ; F801
    JSR SetObjectChrBanks       ; F803
    JSR SetObjectPalettes       ; F806
    JSR SetObjectHitbox         ; F809
    LDA $60E8,X                 ; F80C
    AND #$7F                    ; F80F
    STA $60E8,X                 ; F811
LF814:
    JSR DrawSpriteRecord        ; F814
    RTS                         ; F817
SetObjectHitbox:
    LDY #$0A                    ; F818
    LDA ($04),Y                 ; F81A
    STA $6130,X                 ; F81C
    INY                         ; F81F
    LDA ($04),Y                 ; F820
    STA $6138,X                 ; F822
    INY                         ; F825
    LDA ($04),Y                 ; F826
    STA $6140,X                 ; F828
    INY                         ; F82B
    LDA ($04),Y                 ; F82C
    STA $6148,X                 ; F82E
    INY                         ; F831
    LDA ($04),Y                 ; F832
    STA $61D0,X                 ; F834
    INY                         ; F837
    LDA ($04),Y                 ; F838
    STA $61D8,X                 ; F83A
    INY                         ; F83D
    LDA ($04),Y                 ; F83E
    STA $61E0,X                 ; F840
    INY                         ; F843
    LDA ($04),Y                 ; F844
    STA $61E8,X                 ; F846
    RTS                         ; F849
SetObjectChrBanks:
    LDY #$00                    ; F84A
    LDA ($04),Y                 ; F84C
    STA $00                     ; F84E
    INY                         ; F850
    LDA ($04),Y                 ; F851
    STA $01                     ; F853
SetSpriteChrBanks:
    LSR $01                     ; F855
    ROR $00                     ; F857
    LSR $01                     ; F859
    ROR $00                     ; F85B
    LSR $01                     ; F85D
    ROR $00                     ; F85F
    LSR $01                     ; F861
    ROR $00                     ; F863
    LSR $01                     ; F865
    ROR $00                     ; F867
    LSR $01                     ; F869
    ROR $00                     ; F86B
    LDA Reg2010_Shadow          ; F86D
    AND #$08                    ; F86F
    BEQ LF87E                   ; F871
    LDA LaunchChrBase           ; F873
    ASL A                       ; F875
    CLC                         ; F876
    ADC #$04                    ; F877
    CLC                         ; F879
    ADC $00                     ; F87A
    STA $00                     ; F87C
LF87E:
    LDA Reg2010_Shadow          ; F87E
    AND #$08                    ; F880
    BNE LF892                   ; F882
    LDA LaunchChrBase           ; F884
    ASL A                       ; F886
    CLC                         ; F887
    ADC #$04                    ; F888
    ASL A                       ; F88A
    ASL A                       ; F88B
    ASL A                       ; F88C
    CLC                         ; F88D
    ADC $00                     ; F88E
    STA $00                     ; F890
LF892:
    LDA SprChrSetup             ; F892
    AND #$07                    ; F894
    STA $01                     ; F896
    LDA SprChrSetup             ; F898
    AND #$F0                    ; F89A
    LSR A                       ; F89C
    LSR A                       ; F89D
    LSR A                       ; F89E
    LSR A                       ; F89F
    LSR A                       ; F8A0
    LSR A                       ; F8A1
    TAY                         ; F8A2
LF8A3:
    LDA $00                     ; F8A3
    STA a:ChrBank1000,Y         ; F8A5
    INY                         ; F8A8
    TYA                         ; F8A9
    AND #$03                    ; F8AA
    TAY                         ; F8AC
    INC $00                     ; F8AD
    DEC $01                     ; F8AF
    BNE LF8A3                   ; F8B1
    RTS                         ; F8B3
SetObjectPalettes:
    LDX #$00                    ; F8B4
    LDY #$02                    ; F8B6
    STY $03                     ; F8B8
SetObjectPalettesNext:
    LDY $03                     ; F8BA
    LDA ($04),Y                 ; F8BC
    STA $00                     ; F8BE
    INY                         ; F8C0
    LDA ($04),Y                 ; F8C1
    STA $01                     ; F8C3
    INY                         ; F8C5
    STY $03                     ; F8C6
    LDA $00                     ; F8C8
    ORA $01                     ; F8CA
    BNE LF8D1                   ; F8CC
    JMP LF960                   ; F8CE
LF8D1:
    LDA $03                     ; F8D1
    SEC                         ; F8D3
    SBC #$04                    ; F8D4
    ASL A                       ; F8D6
    CLC                         ; F8D7
    ADC #$10                    ; F8D8
    TAX                         ; F8DA
    LDY #$00                    ; F8DB
    INY                         ; F8DD
    INX                         ; F8DE
    LDA ($00),Y                 ; F8DF
    INY                         ; F8E1
    STA PaletteBuffer,X         ; F8E2
    INX                         ; F8E5
    LDA ($00),Y                 ; F8E6
    INY                         ; F8E8
    STA PaletteBuffer,X         ; F8E9
    INX                         ; F8EC
    LDA ($00),Y                 ; F8ED
    INY                         ; F8EF
    STA PaletteBuffer,X         ; F8F0
    INX                         ; F8F3
    TXA                         ; F8F4
    SEC                         ; F8F5
    SBC #$04                    ; F8F6
    CLC                         ; F8F8
    ADC #$20                    ; F8F9
    TAX                         ; F8FB
    LDA ($00),Y                 ; F8FC
    INY                         ; F8FE
    STA PaletteBuffer,X         ; F8FF
    INX                         ; F902
    LDA ($00),Y                 ; F903
    INY                         ; F905
    STA PaletteBuffer,X         ; F906
    INX                         ; F909
    LDA ($00),Y                 ; F90A
    INY                         ; F90C
    STA PaletteBuffer,X         ; F90D
    INX                         ; F910
    LDA ($00),Y                 ; F911
    INY                         ; F913
    STA PaletteBuffer,X         ; F914
    INX                         ; F917
    TXA                         ; F918
    SEC                         ; F919
    SBC #$04                    ; F91A
    CLC                         ; F91C
    ADC #$20                    ; F91D
    TAX                         ; F91F
    LDA ($00),Y                 ; F920
    INY                         ; F922
    STA PaletteBuffer,X         ; F923
    INX                         ; F926
    LDA ($00),Y                 ; F927
    INY                         ; F929
    STA PaletteBuffer,X         ; F92A
    INX                         ; F92D
    LDA ($00),Y                 ; F92E
    INY                         ; F930
    STA PaletteBuffer,X         ; F931
    INX                         ; F934
    LDA ($00),Y                 ; F935
    INY                         ; F937
    STA PaletteBuffer,X         ; F938
    INX                         ; F93B
    TXA                         ; F93C
    SEC                         ; F93D
    SBC #$04                    ; F93E
    CLC                         ; F940
    ADC #$20                    ; F941
    TAX                         ; F943
    LDA ($00),Y                 ; F944
    INY                         ; F946
    STA PaletteBuffer,X         ; F947
    INX                         ; F94A
    LDA ($00),Y                 ; F94B
    INY                         ; F94D
    STA PaletteBuffer,X         ; F94E
    INX                         ; F951
    LDA ($00),Y                 ; F952
    INY                         ; F954
    STA PaletteBuffer,X         ; F955
    INX                         ; F958
    LDA ($00),Y                 ; F959
    INY                         ; F95B
    STA PaletteBuffer,X         ; F95C
    INX                         ; F95F
LF960:
    LDY $03                     ; F960
    CPY #$0A                    ; F962
    BEQ LF969                   ; F964
    JMP SetObjectPalettesNext   ; F966
LF969:
    LDX CurObjSlot              ; F969
    RTS                         ; F96B
DrawSpriteRecord:
    LDY #$13                    ; F96C
    LDA ($04),Y                 ; F96E
    STA $06                     ; F970
    INY                         ; F972
LF973:
    LDX OAMRotate               ; F973
    LDA ($04),Y                 ; F975
    CLC                         ; F977
    ADC SprDrawY                ; F978
    STA OAMBuffer,X             ; F97A
    INY                         ; F97D
    LDA ($04),Y                 ; F97E
    CLC                         ; F980
    ADC SprDrawX                ; F981
    STA OAMSprites+3,X          ; F983
    INY                         ; F986
    LDA SprChrSetup             ; F987
    AND #$F0                    ; F989
    CLC                         ; F98B
    ADC ($04),Y                 ; F98C
    STA OAMSprites+1,X          ; F98E
    INY                         ; F991
    LDA SprDrawFlip             ; F992
    AND #$21                    ; F994
    EOR ($04),Y                 ; F996
    STA OAMSprites+2,X          ; F998
    INY                         ; F99B
    LDA SprDrawX                ; F99C
    SEC                         ; F99E
    SBC OAMSprites+3,X          ; F99F
    BCS LF9A6                   ; F9A2
    EOR #$FF                    ; F9A4
LF9A6:
    CMP #$80                    ; F9A6
    BCC LF9AF                   ; F9A8
    LDA #$F4                    ; F9AA
    STA OAMBuffer,X             ; F9AC
LF9AF:
    LDA OAMRotate               ; F9AF
    CLC                         ; F9B1
    ADC #$04                    ; F9B2
    STA OAMRotate               ; F9B4
    DEC $06                     ; F9B6
    BNE LF973                   ; F9B8
    RTS                         ; F9BA
ClrACTFun:
    LDA #$F8                    ; F9BB
    STA OAMBuffer               ; F9BD
    STA OAMSprites+4            ; F9C0
    STA OAMSprites+8            ; F9C3
    STA OAMSprites+12           ; F9C6
    STA OAMSprites+16           ; F9C9
    STA OAMSprites+20           ; F9CC
    STA OAMSprites+24           ; F9CF
    STA OAMSprites+28           ; F9D2
    STA OAMSprites+32           ; F9D5
    STA OAMSprites+36           ; F9D8
    STA OAMSprites+40           ; F9DB
    STA OAMSprites+44           ; F9DE
    STA OAMSprites+48           ; F9E1
    STA OAMSprites+52           ; F9E4
    STA OAMSprites+56           ; F9E7
    STA OAMSprites+60           ; F9EA
    STA OAMSprites+64           ; F9ED
    STA OAMSprites+68           ; F9F0
    STA OAMSprites+72           ; F9F3
    STA OAMSprites+76           ; F9F6
    STA OAMSprites+80           ; F9F9
    STA OAMSprites+84           ; F9FC
    STA OAMSprites+88           ; F9FF
    STA OAMSprites+92           ; FA02
    STA OAMSprites+96           ; FA05
    STA OAMSprites+100          ; FA08
    STA OAMSprites+104          ; FA0B
    STA OAMSprites+108          ; FA0E
    STA OAMSprites+112          ; FA11
    STA OAMSprites+116          ; FA14
    STA OAMSprites+120          ; FA17
    STA OAMSprites+124          ; FA1A
    STA OAMSprites+128          ; FA1D
    STA OAMSprites+132          ; FA20
    STA OAMSprites+136          ; FA23
    STA OAMSprites+140          ; FA26
    STA OAMSprites+144          ; FA29
    STA OAMSprites+148          ; FA2C
    STA OAMSprites+152          ; FA2F
    STA OAMSprites+156          ; FA32
    STA OAMSprites+160          ; FA35
    STA OAMSprites+164          ; FA38
    STA OAMSprites+168          ; FA3B
    STA OAMSprites+172          ; FA3E
    STA OAMSprites+176          ; FA41
    STA OAMSprites+180          ; FA44
    STA OAMSprites+184          ; FA47
    STA OAMSprites+188          ; FA4A
    STA OAMSprites+192          ; FA4D
    STA OAMSprites+196          ; FA50
    STA OAMSprites+200          ; FA53
    STA OAMSprites+204          ; FA56
    STA OAMSprites+208          ; FA59
    STA OAMSprites+212          ; FA5C
    STA OAMSprites+216          ; FA5F
    STA OAMSprites+220          ; FA62
    STA OAMSprites+224          ; FA65
    STA OAMSprites+228          ; FA68
    STA OAMSprites+232          ; FA6B
    STA OAMSprites+236          ; FA6E
    STA OAMSprites+240          ; FA71
    STA OAMSprites+244          ; FA74
    STA OAMSprites+248          ; FA77
    STA OAMSprites+252          ; FA7A
    LDA #$00                    ; FA7D
    STA OAMRotate               ; FA7F
    RTS                         ; FA81
DrawSpriteByIndex:
    ASL A                       ; FA82
    TAY                         ; FA83
    LDA B0BC_8001,Y             ; FA84
    STA $04                     ; FA87
    LDA B0BC_8001+1,Y           ; FA89
    STA $05                     ; FA8C
    BCC LFA9A                   ; FA8E
    LDA B0BC_8101,Y             ; FA90
    STA $04                     ; FA93
    LDA B0BC_8102,Y             ; FA95
    STA $05                     ; FA98
LFA9A:
    JSR DrawSpriteRecord        ; FA9A
    RTS                         ; FA9D
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FA9E
    JSR LoadPaletteBlock1       ; FAA1
    JSR LoadPaletteBlock2       ; FAA4
    JSR LoadPaletteBlock3       ; FAA7
    RTS                         ; FAAA
LoadPaletteBlock0:
    LDY #$00                    ; FAAB
    LDX #$00                    ; FAAD
    JSR CopyPaletteBlock        ; FAAF
    RTS                         ; FAB2
LoadPaletteBlock1:
    LDY #$10                    ; FAB3
    LDX #$04                    ; FAB5
    JSR CopyPaletteBlock        ; FAB7
    RTS                         ; FABA
LoadPaletteBlock2:
    LDY #$20                    ; FABB
    LDX #$08                    ; FABD
    JSR CopyPaletteBlock        ; FABF
    RTS                         ; FAC2
LoadPaletteBlock3:
    LDY #$30                    ; FAC3
    LDX #$0C                    ; FAC5
    JSR CopyPaletteBlock        ; FAC7
    RTS                         ; FACA
CopyPaletteBlock:
    LDA ($04),Y                 ; FACB
    STA PaletteBytes+16,X       ; FACD
    INY                         ; FAD0
    LDA ($04),Y                 ; FAD1
    STA PaletteBytes+17,X       ; FAD3
    INY                         ; FAD6
    LDA ($04),Y                 ; FAD7
    STA PaletteBytes+18,X       ; FAD9
    INY                         ; FADC
    LDA ($04),Y                 ; FADD
    STA PaletteBytes+19,X       ; FADF
    INY                         ; FAE2
    LDA ($04),Y                 ; FAE3
    STA PaletteBytes+48,X       ; FAE5
    INY                         ; FAE8
    LDA ($04),Y                 ; FAE9
    STA PaletteBytes+49,X       ; FAEB
    INY                         ; FAEE
    LDA ($04),Y                 ; FAEF
    STA PaletteBytes+50,X       ; FAF1
    INY                         ; FAF4
    LDA ($04),Y                 ; FAF5
    STA PaletteBytes+51,X       ; FAF7
    INY                         ; FAFA
    LDA ($04),Y                 ; FAFB
    STA PaletteBytes+80,X       ; FAFD
    INY                         ; FB00
    LDA ($04),Y                 ; FB01
    STA PaletteBytes+81,X       ; FB03
    INY                         ; FB06
    LDA ($04),Y                 ; FB07
    STA PaletteBytes+82,X       ; FB09
    INY                         ; FB0C
    LDA ($04),Y                 ; FB0D
    STA PaletteBytes+83,X       ; FB0F
    INY                         ; FB12
    LDA ($04),Y                 ; FB13
    STA PaletteBytes+112,X      ; FB15
    INY                         ; FB18
    LDA ($04),Y                 ; FB19
    STA PaletteBytes+113,X      ; FB1B
    INY                         ; FB1E
    LDA ($04),Y                 ; FB1F
    STA PaletteBytes+114,X      ; FB21
    INY                         ; FB24
    LDA ($04),Y                 ; FB25
    STA PaletteBytes+115,X      ; FB27
    LDA PaletteBuffer,X         ; FB2A
    STA PaletteBytes+16,X       ; FB2D
    RTS                         ; FB30
ProMain:
    CLD                         ; FB31
    SEI                         ; FB32
    LDX #$FF                    ; FB33
    TXS                         ; FB35
    LDA #$00                    ; FB36
    STA PPUCTRL                 ; FB38
    STA PPUMASK                 ; FB3B
    STA PPUSCROLL               ; FB3E
    STA PPUSCROLL               ; FB41
    STA VT_TIMER_IRQOFF         ; FB44
    LDX #$02                    ; FB47
LFB49:
    BIT PPUSTATUS               ; FB49
    BPL LFB49                   ; FB4C
LFB4E:
    BIT PPUSTATUS               ; FB4E
    BMI LFB4E                   ; FB51
    DEX                         ; FB53
    BNE LFB49                   ; FB54
    LDA #$C0                    ; FB56
    STA JOY2                    ; FB58
    LDX #$00                    ; FB5B
    LDA #$3F                    ; FB5D
    STA PPUADDR                 ; FB5F
    LDA #$00                    ; FB62
    STA PPUADDR                 ; FB64
LFB67:
    LDA #$3F                    ; FB67
    STA PPUDATA                 ; FB69
    DEX                         ; FB6C
    BNE LFB67                   ; FB6D
    LDA #$20                    ; FB6F
    STA PPUADDR                 ; FB71
    LDA #$00                    ; FB74
    STA PPUADDR                 ; FB76
    LDX #$00                    ; FB79
    LDY #$00                    ; FB7B
LFB7D:
    LDA #$00                    ; FB7D
    STA PPUDATA                 ; FB7F
    INY                         ; FB82
    BNE LFB7D                   ; FB83
    INX                         ; FB85
    CPX #$10                    ; FB86
    BNE LFB7D                   ; FB88
    LDA #$00                    ; FB8A
    LDX #$00                    ; FB8C
LFB8E:
    STA $00,X                   ; FB8E
    STA OAMBuffer,X             ; FB90
    STA VramQueue,X             ; FB93
    STA PaletteBuffer,X         ; FB96
    STA SndMuteRequest,X        ; FB99
    STA CarSideSpeed,X          ; FB9C
    STA RoadObjWeaveTimer,X     ; FB9F
    INX                         ; FBA2
    BNE LFB8E                   ; FBA3
    LDA MenuArg2018             ; FBA5
    STA Reg2018_Shadow          ; FBA8
    LDA MenuArgChrBase          ; FBAA
    STA LaunchChrBase           ; FBAD
    LDA MenuArgSubGame          ; FBAF
    STA LaunchSubGame           ; FBB2
    LDA #$00                    ; FBB4
    STA SND_CHN                 ; FBB6
    LDA #<NMIAPPFun             ; FBB9
    STA NMIFunPtr               ; FBBB
    LDA #>NMIAPPFun             ; FBBD
    STA NMIFunPtrHi             ; FBBF
    LDA #<LFCB6                 ; FBC1
    STA IRQFunPtr               ; FBC3
    LDA #>LFCB6                 ; FBC5
    STA IRQFunPtrHi             ; FBC7
    LDA #$00                    ; FBC9
    STA IRQEnable               ; FBCB
    LDA #$FF                    ; FBCD
    STA PortC000Val             ; FBCF
    LDA #$80                    ; FBD1
    STA PPUCTRL                 ; FBD3
    LDA #$1E                    ; FBD6
    STA PPUMASK                 ; FBD8
    CLI                         ; FBDB
LFBDC:
    LDA #$80                    ; FBDC
    STA NMIFlag                 ; FBDE
    LDA #$88                    ; FBE0
    STA PPUCTRL_Shadow          ; FBE2
    LDA #$00                    ; FBE4
    STA PPUMASK_Shadow          ; FBE6
    LDA $5050                   ; FBE8
    LDA #$FE                    ; FBEB
    STA SndRequest              ; FBED
    JSR ClrACTFun               ; FBF0
    JSR RunGame                 ; FBF3
    LDA NMIFlag                 ; FBF6
    AND #$7F                    ; FBF8
    STA NMIFlag                 ; FBFA
    JSR WaitNMI                 ; FBFC
    JMP LFBDC                   ; FBFF
NMI:
    PHP                         ; FC02
    PHA                         ; FC03
    TXA                         ; FC04
    PHA                         ; FC05
    TYA                         ; FC06
    PHA                         ; FC07
    JSR JmpNMIFunPtr            ; FC08
    LDA Addr8000Bank            ; FC0B
    PHA                         ; FC0D
    LDA #$0C                    ; FC0E
    STA Addr8000Bank            ; FC10
    JSR MapRom8000              ; FC12
    JSR RunSoundDriver          ; FC15
    PLA                         ; FC18
    STA Addr8000Bank            ; FC19
    JSR MapRom8000              ; FC1B
    PLA                         ; FC1E
    TAY                         ; FC1F
    PLA                         ; FC20
    TAX                         ; FC21
    PLA                         ; FC22
    PLP                         ; FC23
    RTI                         ; FC24
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FC25
; data region $17FC28-$17FC28 (unused): RTS byte after JMP (NMIFunPtr) at $FC25 that ends JmpNMIFunPtr; no branch, jump or call reaches $FC28
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FC29
    LDA #$00                    ; FC2C
    STA NmiClearedBytes         ; FC2E
    STA NmiClearedBytes+1       ; FC30
    STA NmiClearedBytes+2       ; FC32
    JSR SetTimerIrq             ; FC34
    LDA PPUCTRL_Shadow          ; FC37
    AND #$7F                    ; FC39
    STA PPUCTRL                 ; FC3B
    LDA PPUMASK_Shadow          ; FC3E
    AND #$E7                    ; FC40
    STA PPUMASK                 ; FC42
    LDA NMIFlag                 ; FC45
    AND #$80                    ; FC47
    BNE LFC7C                   ; FC49
    LDA FrameCounter            ; FC4B
    CLC                         ; FC4D
    ADC #$01                    ; FC4E
    STA FrameCounter            ; FC50
    LDA FrameCounterMid         ; FC52
    ADC #$00                    ; FC54
    STA FrameCounterMid         ; FC56
    LDA FrameCounterHi          ; FC58
    ADC #$00                    ; FC5A
    STA FrameCounterHi          ; FC5C
    JSR WriteChrBanks           ; FC5E
    JSR NmiVramBurst            ; FC61
    JSR NmiVramColumnBurst      ; FC64
    JSR FlushVramQueue          ; FC67
    JSR UploadPalette           ; FC6A
    LDA #$00                    ; FC6D
    STA VT_DMACTRL              ; FC6F
    LDA #$00                    ; FC72
    STA OAMADDR                 ; FC74
    LDA #$02                    ; FC77
    STA OAMDMA                  ; FC79
LFC7C:
    LDA ScrollX                 ; FC7C
    STA PPUSCROLL               ; FC7E
    LDA ScrollY                 ; FC81
    STA PPUSCROLL               ; FC83
    LDA Reg4106_Shadow          ; FC86
    STA VT_4106                 ; FC88
    LDA Reg2010_Shadow          ; FC8B
    STA VT_GFXCTRL1             ; FC8D
    LDA Reg2018_Shadow          ; FC90
    STA VT_CHR_VA18             ; FC92
    LDA PPUCTRL_Shadow          ; FC95
    ORA #$80                    ; FC97
    STA PPUCTRL                 ; FC99
    LDA PPUMASK_Shadow          ; FC9C
    STA PPUMASK                 ; FC9E
    RTS                         ; FCA1
IRQ:
    PHP                         ; FCA2
    PHA                         ; FCA3
    TXA                         ; FCA4
    PHA                         ; FCA5
    TYA                         ; FCA6
    PHA                         ; FCA7
    JSR JmpIRQFunPtr            ; FCA8
    PLA                         ; FCAB
    TAY                         ; FCAC
    PLA                         ; FCAD
    TAX                         ; FCAE
    PLA                         ; FCAF
    PLP                         ; FCB0
    RTI                         ; FCB1
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FCB2
    .byte $60
LFCB6:
    LDY #$0A                    ; FCB6
LFCB8:
    DEY                         ; FCB8
    BNE LFCB8                   ; FCB9
    LDA #$00                    ; FCBB
    STA VT_TIMER_IRQOFF         ; FCBD
    LDA IrqPpuAddrHi            ; FCC0
    STA PPUADDR                 ; FCC2
    LDA IrqPpuAddrLo            ; FCC5
    STA PPUADDR                 ; FCC7
    LDA IrqScrollX              ; FCCA
    STA PPUSCROLL               ; FCCC
    LDA IrqScrollY              ; FCCF
    STA PPUSCROLL               ; FCD1
    LDA IrqPPUCTRL              ; FCD4
    STA PPUCTRL                 ; FCD6
    LDA IrqPPUMASK              ; FCD9
    STA PPUMASK                 ; FCDB
    RTS                         ; FCDE
LFCDF:
    .byte $00
LFCE0:
    .byte $00
LFCE1:
    .byte $00
LFCE2:
    .byte $00
LFCE3:
    .byte $00
LFCE4:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FCE5
    CLD                         ; FCE7
    SEI                         ; FCE8
    LDX #$FF                    ; FCE9
    TXS                         ; FCEB
    LDA #$00                    ; FCEC
    STA PPUCTRL                 ; FCEE
    STA PPUMASK                 ; FCF1
    STA PPUSCROLL               ; FCF4
    STA PPUSCROLL               ; FCF7
    STA VT_TIMER_IRQOFF         ; FCFA
    LDA #$00                    ; FCFD
    STA SND_CHN                 ; FCFF
    LDA #$C0                    ; FD02
    STA JOY2                    ; FD04
LFD07:
    LDA PPUSTATUS               ; FD07
    BMI LFD07                   ; FD0A
LFD0C:
    LDA PPUSTATUS               ; FD0C
    BPL LFD0C                   ; FD0F
    LDA #$3F                    ; FD11
    STA PPUADDR                 ; FD13
    LDA #$00                    ; FD16
    STA PPUADDR                 ; FD18
    LDX #$00                    ; FD1B
LFD1D:
    LDA #$0E                    ; FD1D
    STA PPUDATA                 ; FD1F
    INX                         ; FD22
    BNE LFD1D                   ; FD23
    TYA                         ; FD25
    PHA                         ; FD26
    LDA LFCDF,Y                 ; FD27
    PHA                         ; FD2A
    LDA LFCE0,Y                 ; FD2B
    PHA                         ; FD2E
    LDA LFCE1,Y                 ; FD2F
    PHA                         ; FD32
    LDA LFCE2,Y                 ; FD33
    PHA                         ; FD36
    LDA LFCE3,Y                 ; FD37
    PHA                         ; FD3A
    LDA LFCE4,Y                 ; FD3B
    PHA                         ; FD3E
    LDX #$00                    ; FD3F
LFD41:
    LDA LFD53,X                 ; FD41
    STA MapRowStrip,X           ; FD44
    INX                         ; FD47
    TXA                         ; FD48
    CLC                         ; FD49
    ADC #$53                    ; FD4A
    CMP #$7F                    ; FD4C
    BNE LFD41                   ; FD4E
    JMP MapRowStrip             ; FD50
LFD53:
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
    .byte $00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
