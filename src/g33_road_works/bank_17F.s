; Road Works -- bank $17F, file $2FE000-$2FFFFF, CPU $E000-$FFFF
; code 2970 bytes, CPU data 20, graphics 0, untouched 6882
.segment "BANK_17F"

; data region $2FE000-$2FE000 (unused): bank 17F $E000: bank number byte $07 (Road Works numbers its banks 0-7); nothing reads the byte
    .byte $07
; data region $2FE001-$2FE027 (unused): bank 17F $E001-$E027: five kernel routines for a software stack at $0600 with pointer $0D (init; push/pull with X; push/pull with Y), each ending RTS; the same bytes start the fixed bank of most games; nothing calls them (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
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
    LDA #$05                    ; E0C9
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
    LDA #$05                    ; E0E7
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
; data region $2FE17A-$2FE189 (unused): bank 17F $E17A-$E189: the kernel's SetStateMinor ($E17A: STA $2E / RTS), NextStateMinor ($E17D) and IncStateMinor ($E187: INC $2E / RTS); nothing calls them (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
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
UploadMapColumn:
; $87 bit 5: clears it and copies the column strip from the stack page to PPU address $8A/$8B with +32 increment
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
    RTS                         ; E3CD
ClearPaletteBuffer:
; FillMemory $0500-$053F with $0E (this game's palette buffer is at $0500)
    LDA #$0E                    ; E3CE
    STA $00                     ; E3D0
    LDA #$00                    ; E3D2
    STA $02                     ; E3D4
    LDA #$05                    ; E3D6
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
    STA a:HitHalfWidth,Y        ; E45B
    INY                         ; E45E
    CPY #$05                    ; E45F
    BNE LE43E                   ; E461
    RTS                         ; E463
LE464:
; data region $2FE464-$2FE483 (unused): $E464-$E483: the decimal place-value table 10000, 1000, 100, 10, 1 (low bytes $E464, high bytes $E469), read only by LDA $E464,Y / LDA $E469,Y at $E44C/$E451 in the never-run library routine $E43C/$E43E, which nothing calls, and the routine $E46E (adds $0E/$0F to the word $009C + 2 * $96, RTS), which nothing calls (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $10,$E8,$64,$0A,$01
LE469:
    .byte $27,$03,$00,$00,$00,$A5,$96,$0A,$A8,$B9,$9C,$00,$18,$65,$0E,$99
    .byte $9C,$00,$B9,$9D,$00,$65,$0F,$99,$9D,$00,$60
UpdateTimerIrq:
; X = IRQEnable; when it is not 0 writes $1F to VT_TIMER_PRELOAD/RELOAD; then writes 0 to VT_TIMER_IRQOFF + X; called at the end of the NMI routine (17F:F5F8)
    LDX IRQEnable               ; E484
    BEQ LE490                   ; E486
    LDA PortC000Val             ; E488
    STA VT_TIMER_PRELOAD        ; E48A
    STA VT_TIMER_RELOAD         ; E48D
LE490:
    LDA #$00                    ; E490
    STA VT_TIMER_IRQOFF,X       ; E492
    RTS                         ; E495
    LDA PPUCTRL_Shadow          ; E496
    AND #$7F                    ; E498
    STA PPUCTRL                 ; E49A
    JSR ClearPaletteBuffer      ; E49D
    JSR WaitVBlankStart         ; E4A0
    JSR UploadPalette           ; E4A3
    JSR WaitVBlankEnd           ; E4A6
    LDA PPUCTRL_Shadow          ; E4A9
    STA PPUCTRL                 ; E4AB
    RTS                         ; E4AE
; data region $2FE4AF-$2FE4B9 (unused): code: (bytes $E4AF-$E4B9; the parts of $E4B0 at $E4BA-$E4D3, $E4D5-$E4F1 and $E503-$E51C are already identified) part of the kernel object library, whose 8-slot object tables are at $6000-$61FF in Road Works (no instruction in $E4B0-$EFE0 ran in the recordings; the game never runs this object engine): $E4AF (RTS, the exit of $E4B0), $E4B0 (init of a slot from the type tables at $A001/$A101 in the $A000 bank: record pointer $6110/$6118, animation counters, speeds cleared) and $E57F (JMP through the slot's handler $6110/$6118, RTS after it at $E58C); called only from the uncalled loops at $F4A2-$F53B (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $60,$BD,$B8,$60,$29,$80,$F0,$F8,$BD,$00,$60,$0A,$A8,$B9,$01,$A0
    .byte $85,$02,$B9,$02,$A0,$85,$03,$90,$0A,$B9,$01,$A1,$85,$02,$B9,$02
    .byte $A1,$85,$03,$BD,$10
; data region $2FE4D4-$2FE4D4 (unused): code: byte $E4D4 of the uncalled slot-init routine $E4B0 of the kernel object library ($6000 object tables, see $2FE4AF) (see $2FE4AF)
    .byte $60,$29,$F0,$4A,$4A,$4A,$18,$65,$02,$85,$02,$A5,$03,$69,$00,$85
    .byte $03,$A0,$00,$B1,$02,$85,$04,$C8,$B1,$02,$85,$05,$BD,$10
; data region $2FE4F2-$2FE502 (unused): code: bytes $E4F2-$E502 of the uncalled slot-init routine $E4B0 of the kernel object library ($6000 object tables, see $2FE4AF) (see $2FE4AF)
    .byte $60,$29,$0F,$0A,$A8,$B1,$04,$85,$02,$C8,$B1,$04,$85,$03,$BD,$08
    .byte $60,$0A,$A8,$90,$07,$A5,$03,$18,$69,$01,$85,$03,$B1,$02,$85,$04
    .byte $C8,$B1,$02,$85,$05,$A0,$00,$B1,$04,$9D,$10
; data region $2FE51D-$2FE58C (unused): code: the rest of the uncalled slot-init routine $E4B0 ($E51D-$E57E) and $E57F (JMP through the slot handler $6110/$6118, RTS after it at $E58C) of the kernel object library ($6000 object tables, see $2FE4AF) (see $2FE4AF)
    .byte $61,$C8,$B1,$04,$9D,$18,$61,$C8,$A9,$00,$9D,$68,$60,$B1,$04,$9D
    .byte $70,$60,$C8,$A9,$00,$9D,$78,$60,$B1,$04,$9D,$80,$60,$C8,$A9,$00
    .byte $9D,$A0,$61,$9D,$A8,$61,$9D,$B0,$61,$9D,$B8,$61,$9D,$C0,$61,$9D
    .byte $C8,$61,$BD,$B8,$60,$29,$20,$D0,$03,$20,$15,$E8,$A9,$00,$9D,$68
    .byte $60,$BD,$B8,$60,$29,$10,$D0,$05,$A9,$00,$9D,$78,$60,$A5,$04,$18
    .byte $69,$08,$9D,$00,$61,$A5,$05,$69,$00,$9D,$08,$61,$A9,$40,$9D,$B8
    .byte $60,$60,$BD,$10,$61,$85,$04,$BD,$18,$61,$85,$05,$6C,$04,$00,$60
; data region $2FE58D-$2FE6FC (unused): code: $E58D (frees a slot: $6000/$6058 = $FF and its flags cleared), $E5C5 (animation step from the frame list $6100/$6108), $E629 (moves a slot: JSR $E640 / JSR $E6FD), $E640 and $E6AD (Y and X position plus speed and acceleration) of the kernel object library ($6000 object tables, see $2FE4AF); called only from each other and from the uncalled code at $E846 and $F4A2-$F53B (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $A9,$FF,$9D,$00,$60,$A9,$FF,$9D,$58,$60,$A9,$00,$9D,$E8,$60,$A9
    .byte $00,$9D,$F0,$60,$A9,$00,$9D,$C8,$60,$A9,$00,$9D,$10,$60,$A9,$00
    .byte $9D,$30,$61,$A9,$00,$9D,$38,$61,$A9,$00,$9D,$40,$61,$A9,$00,$9D
    .byte $48,$61,$A9,$00,$9D,$B8,$60,$60,$BD,$00,$61,$85,$04,$BD,$08,$61
    .byte $85,$05,$BD,$78,$60,$A8,$B1,$04,$DD,$58,$60,$F0,$27,$BD,$60,$61
    .byte $29,$08,$F0,$07,$BD,$58,$60,$C9,$FF,$D0,$14,$A5,$3E,$29,$08,$D0
    .byte $13,$A5,$3E,$09,$08,$85,$3E,$BD,$E8,$60,$09,$80,$9D,$E8,$60,$B1
    .byte $04,$9D,$58,$60,$BD,$B8,$60,$29,$10,$D0,$20,$BD,$68,$60,$18,$69
    .byte $01,$DD,$70,$60,$90,$12,$BD,$78,$60,$18,$69,$01,$DD,$80,$60,$90
    .byte $02,$A9,$00,$9D,$78,$60,$A9,$00,$9D,$68,$60,$60,$BD,$B8,$60,$29
    .byte $20,$D0,$0F,$BD,$C8,$60,$29,$7F,$25,$26,$D0,$06,$20,$40,$E6,$20
    .byte $FD,$E6,$60,$BD,$60,$60,$29,$10,$D0,$66,$BD,$A0,$61,$18,$7D,$88
    .byte $60,$9D,$88,$60,$BD,$90,$60,$7D,$A8,$61,$9D,$90,$60,$BD,$98,$60
    .byte $7D,$B0,$61,$9D,$98,$60,$BD,$18,$60,$18,$7D,$88,$60,$9D,$18,$60
    .byte $BD,$90,$60,$69,$00,$9D,$78,$61,$BD,$98,$60,$69,$00,$9D,$80,$61
    .byte $BD,$60,$60,$29,$04,$F0,$15,$BD,$78,$61,$49,$FF,$18,$69,$01,$9D
    .byte $78,$61,$BD,$80,$61,$49,$FF,$69,$00,$9D,$80,$61,$BD,$20,$60,$18
    .byte $7D,$78,$61,$9D,$20,$60,$BD,$28,$60,$7D,$80,$61,$9D,$28,$60,$60
    .byte $BD,$18,$60,$18,$7D,$88,$60,$9D,$18,$60,$BD,$90,$60,$69,$00,$9D
    .byte $78,$61,$9D,$90,$60,$BD,$98,$60,$69,$00,$9D,$80,$61,$9D,$98,$60
    .byte $BD,$60,$60,$29,$04,$F0,$15,$BD,$78,$61,$49,$FF,$18,$69,$01,$9D
    .byte $78,$61,$BD,$80,$61,$49,$FF,$69,$00,$9D,$80,$61,$BD,$20,$60,$18
    .byte $7D,$78,$61,$9D,$20,$60,$BD,$28,$60,$7D,$80,$61,$9D,$28,$60,$60
; data region $2FE6FD-$2FE87D (unused): code: the rest of the kernel object library ($6000 object tables, see $2FE4AF): $E6FD/$E76A (the other axis of $E640/$E6AD), the speed and acceleration clearers $E7BA, $E7C6, $E7D2 (JSR $E7BA twice), $E7D9, $E7E5, $E7F1 (JSR $E7D9 twice), $E7F8, $E803, $E80E, $E815 (speeds from a 6-byte record at ($04),Y), $E846 (frees all 8 slots with JSR $E58D), $E851 (A * 4 + $C001 record, JSR $E815) and $E872 (JSR $E8BA with $06/$07 = $0100); none is called from used code (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $BD,$60,$60,$29,$08,$D0,$66,$BD,$B8,$61,$18,$7D,$A0,$60,$9D,$A0
    .byte $60,$BD,$A8,$60,$7D,$C0,$61,$9D,$A8,$60,$BD,$B0,$60,$7D,$C8,$61
    .byte $9D,$B0,$60,$BD,$30,$60,$18,$7D,$A0,$60,$9D,$30,$60,$BD,$A8,$60
    .byte $69,$00,$9D,$90,$61,$BD,$B0,$60,$69,$00,$9D,$98,$61,$BD,$60,$60
    .byte $29,$02,$F0,$15,$BD,$90,$61,$49,$FF,$18,$69,$01,$9D,$90,$61,$BD
    .byte $98,$61,$49,$FF,$69,$00,$9D,$98,$61,$BD,$38,$60,$18,$7D,$90,$61
    .byte $9D,$38,$60,$BD,$40,$60,$7D,$98,$61,$9D,$40,$60,$60,$BD,$30,$60
    .byte $18,$7D,$A0,$60,$9D,$30,$60,$BD,$A8,$60,$69,$00,$9D,$90,$61,$9D
    .byte $A8,$60,$BD,$B0,$60,$69,$00,$9D,$98,$61,$9D,$B0,$60,$BD,$60,$60
    .byte $29,$02,$F0,$15,$BD,$90,$61,$49,$FF,$18,$69,$01,$9D,$90,$61,$BD
    .byte $98,$61,$49,$FF,$69,$00,$9D,$98,$61,$BD,$38,$60,$18,$7D,$90,$61
    .byte $9D,$38,$60,$BD,$40,$60,$7D,$98,$61,$9D,$40,$60,$60,$A9,$00,$9D
    .byte $A0,$61,$9D,$A8,$61,$9D,$B0,$61,$60,$A9,$00,$9D,$B8,$61,$9D,$C0
    .byte $61,$9D,$C8,$61,$60,$20,$BA,$E7,$20,$BA,$E7,$60,$A9,$00,$9D,$88
    .byte $60,$9D,$90,$60,$9D,$98,$60,$60,$A9,$00,$9D,$A0,$60,$9D,$A8,$60
    .byte $9D,$B0,$60,$60,$20,$D9,$E7,$20,$D9,$E7,$60,$BD,$20,$60,$38,$FD
    .byte $78,$61,$9D,$20,$60,$60,$BD,$38,$60,$38,$FD,$90,$61,$9D,$38,$60
    .byte $60,$20,$F8,$E7,$20,$03,$E8,$60,$A9,$00,$9D,$98,$60,$B1,$04,$9D
    .byte $88,$60,$C8,$B1,$04,$9D,$90,$60,$10,$05,$A9,$FF,$9D,$98,$60,$C8
    .byte $A9,$00,$9D,$B0,$60,$B1,$04,$9D,$A0,$60,$C8,$B1,$04,$9D,$A8,$60
    .byte $10,$05,$A9,$FF,$9D,$B0,$60,$C8,$60,$A2,$00,$20,$8D,$E5,$E8,$E0
    .byte $08,$D0,$F8,$60,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$69,$01,$85,$04,$A5,$05,$69,$C0,$85,$05,$A0
    .byte $00,$20,$15,$E8,$60,$A9,$00,$85,$06,$A9,$01,$85,$07,$20,$BA,$E8
    .byte $60
SpawnObjectSlots1to5:
    LDA #$01                    ; E87E
    STA $06                     ; E880
    LDA #$06                    ; E882
    STA $07                     ; E884
    JSR SpawnObject             ; E886
    RTS                         ; E889
SpawnObjectSlots6to7:
    LDA #$06                    ; E88A
    STA $06                     ; E88C
    LDA #$08                    ; E88E
    STA $07                     ; E890
    JSR SpawnObject             ; E892
    RTS                         ; E895
    LDA #$08                    ; E896
    STA $06                     ; E898
    LDA #$08                    ; E89A
    STA $07                     ; E89C
    JSR SpawnObject             ; E89E
    RTS                         ; E8A1
    LDA #$08                    ; E8A2
    STA $06                     ; E8A4
    LDA #$08                    ; E8A6
    STA $07                     ; E8A8
    JSR SpawnObject             ; E8AA
    RTS                         ; E8AD
SpawnObjectFromSlot8:
; SpawnObject with $06 = $07 = 8: tries slot 8, and as the range is empty the scan only stops when X wraps back to 8
    LDA #$08                    ; E8AE
    STA $06                     ; E8B0
    LDA #$08                    ; E8B2
    STA $07                     ; E8B4
    JSR SpawnObject             ; E8B6
    RTS                         ; E8B9
SpawnObject:
    STX CurObjSlot              ; E8BA
    LDX $06                     ; E8BC
LE8BE:
    LDA $6000,X                 ; E8BE
    CMP #$FF                    ; E8C1
    BNE LE8CC                   ; E8C3
    JSR InitObject              ; E8C5
    LDX CurObjSlot              ; E8C8
    SEC                         ; E8CA
    RTS                         ; E8CB
LE8CC:
    INX                         ; E8CC
    CPX $07                     ; E8CD
    BNE LE8BE                   ; E8CF
    LDX CurObjSlot              ; E8D1
    CLC                         ; E8D3
    RTS                         ; E8D4
InitObject:
    LDY #$00                    ; E8D5
    LDA ($04),Y                 ; E8D7
    STA $6000,X                 ; E8D9
    INY                         ; E8DC
    LDA ($04),Y                 ; E8DD
    STA $6008,X                 ; E8DF
    INY                         ; E8E2
    LDA ($04),Y                 ; E8E3
    STA $6010,X                 ; E8E5
    INY                         ; E8E8
    LDA ($04),Y                 ; E8E9
    STA $60D0,X                 ; E8EB
    INY                         ; E8EE
    LDA ($04),Y                 ; E8EF
    STA $6020,X                 ; E8F1
    INY                         ; E8F4
    LDA ($04),Y                 ; E8F5
    STA $6028,X                 ; E8F7
    INY                         ; E8FA
    LDA ($04),Y                 ; E8FB
    STA $6038,X                 ; E8FD
    INY                         ; E900
    LDA ($04),Y                 ; E901
    STA $6040,X                 ; E903
    INY                         ; E906
    LDA ($04),Y                 ; E907
    STA $60E8,X                 ; E909
    INY                         ; E90C
    LDA ($04),Y                 ; E90D
    STA $6060,X                 ; E90F
    INY                         ; E912
    LDA ($04),Y                 ; E913
    STA $60D8,X                 ; E915
    INY                         ; E918
    LDA ($04),Y                 ; E919
    STA $60E0,X                 ; E91B
    INY                         ; E91E
    LDA ($04),Y                 ; E91F
    STA $6150,X                 ; E921
    INY                         ; E924
    LDA ($04),Y                 ; E925
    STA $6158,X                 ; E927
    INY                         ; E92A
    LDA ($04),Y                 ; E92B
    STA $6160,X                 ; E92D
    INY                         ; E930
    LDA ($04),Y                 ; E931
    STA $6168,X                 ; E933
    LDA CurObjSlot              ; E936
    STA $60C0,X                 ; E938
    LDA #$80                    ; E93B
    STA $60B8,X                 ; E93D
    RTS                         ; E940
; data region $2FE941-$2FE968 (unused): code: $E941 (animation at its last frame test), $E956 (ORs the six speed bytes $6088-$60B0,X, RTS) of the kernel object library ($6000 object tables, see $2FE4AF); nothing calls them (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $BD,$78,$60,$18,$69,$01,$DD,$80,$60,$D0,$09,$BD,$68,$60,$18,$69
    .byte $01,$DD,$70,$60,$60,$BD,$88,$60,$1D,$90,$60,$1D,$98,$60,$1D,$A0
    .byte $60,$1D,$A8,$60,$1D,$B0,$60,$60
DoNothing:
; RTS (followed by two more RTS); called before each spawn in SpawnRecord*
    RTS                         ; E969
; data region $2FE96A-$2FE9D3 (unused): code: hitbox-point routines of the kernel object library ($6000 object tables, see $2FE4AF) ($E96A: position to $12-$15; $E97F, $E9AA, $E9D5, $E9FC, $EA27, $EA60, $EA9D, $EADA: hitbox edge or corner points from $6020-$6040 and $6130-$6148,X into $12-$15) and the map-collision lookups $EB1B, $EB28, $EB31, $EB3B-$EBE9 (object index $61F0, map pointer $6120/$6128); called only from each other and from the uncalled code at $EC8D-$EFE0 (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $BD,$20,$60,$85,$12,$BD,$28,$60,$85,$13,$BD,$38,$60,$85,$14,$BD
    .byte $40,$60,$85,$15,$60,$85,$0F,$BD,$60,$60,$29,$80,$C9,$80,$BD,$40
    .byte $61,$90,$03,$BD,$30,$61,$18,$7D,$20,$60,$65,$0F,$85,$12,$BD,$28
    .byte $60,$69,$00,$85,$13,$BD,$38,$60,$85,$14,$BD,$40,$60,$85,$15,$60
    .byte $BD,$60,$60,$29,$80,$C9,$80,$BD,$30,$61,$90,$03,$BD,$40,$61,$85
    .byte $0F,$BD,$20,$60,$38,$E5,$0F,$85,$12,$BD,$28,$60,$E9,$00,$85,$13
    .byte $BD,$38,$60,$85,$14,$BD,$40,$60,$85,$15
    RTS                         ; E9D4
; data region $2FE9D5-$2FE9FA (unused): code: part of the hitbox-point routine $E9D5 of the kernel object library ($6000 object tables, see $2FE4AF) (see $2FE96A)
    .byte $BD,$20,$60,$85,$12,$BD,$28,$60,$85,$13,$BD,$60,$60,$29,$40,$C9
    .byte $40,$BD,$48,$61,$90,$03,$BD,$38,$61,$18,$7D,$38,$60,$85,$14,$BD
    .byte $40,$60,$69,$00,$85,$15
    RTS                         ; E9FB
; data region $2FE9FC-$2FEBE9 (unused): code: the hitbox-point routines $E9FC-$EADA and the map-collision lookups $EB1B-$EBE9 of the kernel object library ($6000 object tables, see $2FE4AF) (see $2FE96A)
    .byte $BD,$20,$60,$85,$12,$BD,$28,$60,$85,$13,$BD,$60,$60,$29,$40,$C9
    .byte $40,$BD,$38,$61,$90,$03,$BD,$48,$61,$85,$0F,$BD,$38,$60,$38,$E5
    .byte $0F,$85,$14,$BD,$40,$60,$E9,$00,$85,$15,$60,$BD,$60,$60,$29,$80
    .byte $C9,$80,$BD,$40,$61,$90,$03,$BD,$30,$61,$18,$7D,$20,$60,$85,$12
    .byte $BD,$28,$60,$69,$00,$85,$13,$BD,$60,$60,$29,$40,$C9,$40,$BD,$48
    .byte $61,$90,$03,$BD,$38,$61,$18,$7D,$38,$60,$85,$14,$BD,$40,$60,$69
    .byte $00,$85,$15,$60,$BD,$60,$60,$29,$80,$C9,$80,$BD,$40,$61,$90,$03
    .byte $BD,$30,$61,$18,$7D,$20,$60,$85,$12,$BD,$28,$60,$69,$00,$85,$13
    .byte $BD,$60,$60,$29,$40,$C9,$40,$BD,$38,$61,$90,$03,$BD,$48,$61,$85
    .byte $0F,$BD,$38,$60,$38,$E5,$0F,$85,$12,$BD,$40,$60,$E9,$00,$85,$13
    .byte $60,$BD,$60,$60,$29,$80,$C9,$80,$BD,$30,$61,$90,$03,$BD,$40,$61
    .byte $85,$0F,$BD,$20,$60,$38,$E5,$0F,$85,$12,$BD,$28,$60,$E9,$00,$85
    .byte $13,$BD,$60,$60,$29,$40,$C9,$40,$BD,$48,$61,$90,$03,$BD,$38,$61
    .byte $18,$7D,$38,$60,$85,$14,$BD,$40,$60,$69,$00,$85,$15,$60,$BD,$60
    .byte $60,$29,$80,$C9,$80,$BD,$30,$61,$90,$03,$BD,$40,$61,$85,$0F,$BD
    .byte $20,$60,$38,$E5,$0F,$85,$12,$BD,$28,$60,$E9,$00,$85,$13,$BD,$60
    .byte $60,$29,$40,$C9,$40,$BD,$38,$61,$90,$03,$BD,$48,$61,$85,$0F,$BD
    .byte $38,$60,$38,$E5,$0F,$85,$14,$BD,$40,$60,$E9,$00,$85,$15,$60,$A9
    .byte $00,$85,$0E,$20,$28,$EB,$B0,$03,$20,$26,$EC,$60,$BD,$F0,$61,$C9
    .byte $FF,$D0,$02,$18,$60,$A8,$B9,$E8,$60,$29,$30,$D0,$02,$18,$60,$B9
    .byte $60,$60,$29,$80,$C9,$80,$B9,$E0,$61,$90,$03,$B9,$D0,$61,$18,$79
    .byte $20,$60,$18,$E5,$13,$B0,$02,$18,$60,$B9,$60,$60,$29,$80,$C9,$80
    .byte $B9,$D0,$61,$90,$03,$B9,$E0,$61,$49,$FF,$18,$69,$01,$18,$79,$20
    .byte $60,$38,$E5,$13,$90,$02,$18,$60,$49,$FF,$18,$69,$01,$4A,$4A,$4A
    .byte $85,$07,$B9,$60,$60,$29,$40,$C9,$40,$B9,$E8,$61,$90,$03,$B9,$D8
    .byte $61,$18,$79,$38,$60,$18,$E5,$12,$B0,$02,$18,$60,$B9,$60,$60,$29
    .byte $40,$C9,$40,$B9,$D8,$61,$90,$03,$B9,$E0,$61,$49,$FF,$18,$69,$01
    .byte $18,$79,$38,$60,$38,$E5,$12,$90,$02,$18,$60,$49,$FF,$18,$69,$01
    .byte $4A,$4A,$4A,$85,$06,$B9,$D0,$61,$18,$79,$E0,$61,$4A,$4A,$4A,$85
    .byte $0F,$B9,$60,$60,$29,$80,$F0,$07,$A5,$0F,$18,$E5,$07,$85,$07,$B9
    .byte $D8,$61,$18,$79,$E8,$61,$4A,$4A,$4A,$85,$0E,$B9,$60,$60,$29,$40
    .byte $F0,$07,$A5,$0E,$18,$E5,$06,$85,$06,$A5,$07,$F0,$0B,$A5,$06,$18
    .byte $65,$0E,$85,$06,$C6,$07,$D0,$F1,$B9,$50
; data region $2FEC06-$2FEC25 (unused): code: end of the map-collision lookup that starts at $EB3B (reads the map entry through $6120/$6128,Y into $0E with the slot's bank $6150 mapped by JSR $E18A, SEC / RTS at $EC25); called only from the uncalled code of the $6000 object system (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $61,$85,$30,$20,$8A,$E1,$B9,$20,$61,$85,$04,$B9,$28,$61,$85,$05
    .byte $A4,$06,$B1,$04,$85,$0E,$BD,$50,$61,$85,$30,$20,$8A,$E1,$38,$60
    LDA MapBank                 ; EC26
    STA Addr8000Bank            ; EC28
    JSR MapRom8000              ; EC2A
    LDA HitCenterY+1            ; EC2D
    STA $00                     ; EC2F
    LDA MapWidth                ; EC31
    STA $01                     ; EC33
    JSR Multiply8x8             ; EC35
    LDA $02                     ; EC38
    CLC                         ; EC3A
    ADC HitCenterX+1            ; EC3B
    ASL A                       ; EC3D
    TAY                         ; EC3E
    LDA (MapHeaderWord78),Y     ; EC3F
    STA $04                     ; EC41
    INY                         ; EC43
    LDA (MapHeaderWord78),Y     ; EC44
    STA $05                     ; EC46
    LDA HitCenterY              ; EC48
    AND #$F0                    ; EC4A
    STA $0F                     ; EC4C
    LDA HitCenterX              ; EC4E
    LSR A                       ; EC50
    LSR A                       ; EC51
    LSR A                       ; EC52
    LSR A                       ; EC53
    CLC                         ; EC54
    ADC $0F                     ; EC55
    TAY                         ; EC57
    LDA ($04),Y                 ; EC58
    STA $04                     ; EC5A
    LDA #$00                    ; EC5C
    STA $05                     ; EC5E
    ASL $04                     ; EC60
    ROL $05                     ; EC62
    ASL $04                     ; EC64
    ROL $05                     ; EC66
    LDA $04                     ; EC68
    CLC                         ; EC6A
    ADC MapHeaderWord7C         ; EC6B
    STA $04                     ; EC6D
    LDA $05                     ; EC6F
    ADC MapHeaderWord7C+1       ; EC71
    STA $05                     ; EC73
    LDA HitCenterY              ; EC75
    AND #$08                    ; EC77
    LSR A                       ; EC79
    LSR A                       ; EC7A
    STA $0F                     ; EC7B
    LDA HitCenterX              ; EC7D
    AND #$08                    ; EC7F
    LSR A                       ; EC81
    LSR A                       ; EC82
    LSR A                       ; EC83
    CLC                         ; EC84
    ADC $0F                     ; EC85
    TAY                         ; EC87
    LDA ($04),Y                 ; EC88
    STA $0E                     ; EC8A
    RTS                         ; EC8C
; data region $2FEC8D-$2FEFE0 (unused): code: wall/floor checks of the kernel object library ($6000 object tables, see $2FE4AF) ($EC8D-$ED5B: JSR $E97F or $EA27/$EA60, JSR $EB1B and the snap routines $ED5D, $ED7C, $EDA1 through the word table at $EC9E), $EDC6, $EDE3, $EDFB, $EE14, $EE2D, $EE47, the scroll-follow routine $EE61 (JSR $EE85/$EEB3/$EEE9/$EF1F with $7E/$7F, as in other games' unused scroll code) and $EF80-$EFE0; called only from each other (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $A9,$00,$20,$7F,$E9,$20,$1B,$EB,$A5,$0E,$29,$07,$20,$49,$E1,$A6
    .byte $EC,$5D,$ED,$7A,$ED,$7C,$ED,$A1,$ED,$A9,$F8,$20,$7F,$E9,$20,$1B
    .byte $EB,$A5,$0E,$29,$07,$C9,$03,$D0,$0D,$BD,$20,$60,$18,$69,$F8,$9D
    .byte $20,$60,$20,$7C,$ED,$60,$A9,$F8,$20,$7F,$E9,$20,$1B,$EB,$A5,$0E
    .byte $29,$07,$C9,$04,$D0,$0D,$BD,$20,$60,$18,$69,$F8,$9D,$20,$60,$20
    .byte $A1,$ED,$60,$A9,$08,$20,$7F,$E9,$20,$1B,$EB,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$0D,$BD,$20,$60,$18,$69,$08,$9D,$20,$60,$20,$5D,$ED,$60
    .byte $A9,$08,$20,$7F,$E9,$20,$1B,$EB,$A5,$0E,$29,$07,$C9,$03,$D0,$0D
    .byte $BD,$20,$60,$18,$69,$08,$9D,$20,$60,$20,$7C,$ED,$60,$A9,$08,$20
    .byte $7F,$E9,$20,$1B,$EB,$A5,$0E,$29,$07,$C9,$04,$D0,$0D,$BD,$20,$60
    .byte $18,$69,$08,$9D,$20,$60,$20,$A1,$ED,$60,$20,$27,$EA,$20,$1B,$EB
    .byte $A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$5D,$ED,$60,$20,$60,$EA,$20
    .byte $1B,$EB,$A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$5D,$ED,$60,$18,$60
    .byte $BD,$F0,$61,$C9,$FF,$D0,$14,$BD,$20,$60,$18,$65,$1B,$29,$07,$49
    .byte $FF,$18,$69,$01,$18,$7D,$20,$60,$9D,$20,$60,$38,$60,$18,$60,$BD
    .byte $38,$60,$18,$65,$1A,$29,$07,$85,$10,$BD,$20,$60,$18,$65,$1B,$29
    .byte $07,$85,$11,$BD,$20,$60,$18,$69,$07,$38,$E5,$11,$38,$E5,$10,$9D
    .byte $20,$60,$38,$60,$BD,$38,$60,$18,$65,$1A,$29,$07,$85,$10,$BD,$20
    .byte $60,$18,$65,$1B,$29,$07,$85,$11,$BD,$20,$60,$18,$69,$00,$38,$E5
    .byte $11,$18,$65,$10,$9D,$20,$60,$38,$60,$BD,$90,$61,$C9,$80,$B0,$16
    .byte $20,$27,$EA,$20,$1B,$EB,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20,$03
    .byte $E8,$20,$E5,$E7,$38,$60,$20,$60,$EA,$20,$1B,$EB,$A5,$0E,$29,$07
    .byte $C9,$02,$D0,$08,$20,$03,$E8,$20,$E5,$E7,$38,$60,$18,$60,$A5,$36
    .byte $29,$01,$F0,$13,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$B8,$60,$29
    .byte $FD,$09,$01,$9D,$B8,$60,$60,$A5,$36,$29,$02,$F0,$12,$A5,$36,$29
    .byte $FD,$09,$01,$85,$36,$BD,$B8,$60,$29,$FE,$09,$02,$9D,$B8,$60,$60
    .byte $BD,$B8,$60,$29,$01,$F0,$13,$BD,$B8,$60,$29,$FE,$9D,$B8,$60,$BD
    .byte $60,$60,$29,$BF,$29,$FD,$9D,$60,$60,$60,$BD,$B8,$60,$29,$02,$F0
    .byte $12,$BD,$B8,$60,$29,$FD,$9D,$B8,$60,$BD,$60,$60,$09,$40,$09,$02
    .byte $9D,$60,$60,$60,$A5,$87,$C9,$80,$D0,$1D,$20,$85,$EE,$BD,$B8,$60
    .byte $29,$40,$F0,$13,$20,$B3,$EE,$20,$E9,$EE,$BD,$78,$61,$85,$7E,$BD
    .byte $90,$61,$85,$7F,$20,$1F,$EF,$60,$BD,$90,$61,$C9,$80,$B0,$10,$20
    .byte $27,$EA,$A5,$12,$C9,$F8,$90,$06,$20,$03,$E8,$20,$E5,$E7,$60,$BD
    .byte $90,$61,$C9,$80,$90,$F9,$20,$60,$EA,$A5,$12,$C9,$08,$B0,$06,$20
    .byte $03,$E8,$20,$E5,$E7,$60,$BD,$78,$61,$C9,$80,$B0,$13,$A5,$80,$29
    .byte $04,$F0,$07,$BD,$20,$60,$C9,$78,$B0,$06,$A9,$00,$9D,$78,$61,$60
    .byte $BD,$78,$61,$C9,$80,$90,$14,$A5,$80,$29,$08,$F0,$09,$BD,$20,$60
    .byte $C9,$78,$F0,$07,$90,$05,$A9,$00,$9D,$78,$61,$60,$BD,$90,$61,$C9
    .byte $80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$38,$60,$C9,$80,$B0,$06
    .byte $A9,$00,$9D,$90,$61,$60,$BD,$90,$61,$C9,$80,$90,$14,$A5,$80,$29
    .byte $02,$F0,$09,$BD,$38,$60,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D,$90
    .byte $61,$60,$A5,$80,$29,$04,$F0,$13,$BD,$20,$60,$38,$E5,$7E,$C9,$78
    .byte $F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08,$F0
    .byte $11,$BD,$20,$60,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9,$01
    .byte $85,$7E,$A5,$80,$29,$04,$F0,$13,$BD,$38,$60,$38,$E5,$7F,$C9,$80
    .byte $F0,$09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02,$F0
    .byte $11,$BD,$38,$60,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9,$01
    .byte $85,$7F,$60,$20,$E5,$E7,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$A0
    .byte $60,$A9,$01,$9D,$A8,$60,$A9,$00,$9D,$B0,$60,$20,$2D,$EE,$60,$BD
    .byte $90,$60,$29,$80,$F0,$29,$BD,$20,$60,$38,$E9,$18,$C9,$08,$B0,$09
    .byte $A9,$00,$9D,$90,$60,$9D,$98,$60,$60,$A5,$36,$29,$80,$D0,$08,$A9
    .byte $00,$9D,$90,$60,$9D,$98,$60,$60,$BD,$90,$60,$29,$80,$D0,$0C,$BD
    .byte $90,$60,$C9,$07,$90,$05,$A9,$00,$9D,$88,$60,$60,$A9,$00,$85,$0E
    .byte $20,$E1,$EF,$60
    LDA MapBank                 ; EFE1
    STA Addr8000Bank            ; EFE3
    JSR MapRom8000              ; EFE5
    LDA HitCenterY+1            ; EFE8
    STA $00                     ; EFEA
    LDA MapWidth                ; EFEC
    STA $01                     ; EFEE
    JSR Multiply8x8             ; EFF0
    LDA $02                     ; EFF3
    CLC                         ; EFF5
    ADC HitCenterX+1            ; EFF6
    ASL A                       ; EFF8
    TAY                         ; EFF9
    LDA (MapScreenTable),Y      ; EFFA
    STA $04                     ; EFFC
    INY                         ; EFFE
    LDA (MapScreenTable),Y      ; EFFF
    STA $05                     ; F001
    LDA HitCenterY              ; F003
    AND #$F0                    ; F005
    STA $0F                     ; F007
    LDA HitCenterX              ; F009
    LSR A                       ; F00B
    LSR A                       ; F00C
    LSR A                       ; F00D
    LSR A                       ; F00E
    CLC                         ; F00F
    ADC $0F                     ; F010
    TAY                         ; F012
    LDA ($04),Y                 ; F013
    STA $0E                     ; F015
    RTS                         ; F017
DrawObjects:
    LDA NMIFlag                 ; F018
    ORA #$20                    ; F01A
    STA NMIFlag                 ; F01C
    LDX #$00                    ; F01E
    STX CurObjSlot              ; F020
LF022:
    LDX CurObjSlot              ; F022
    LDA $60B8,X                 ; F024
    AND #$C0                    ; F027
    BEQ LF078                   ; F029
    LDA $6058,X                 ; F02B
    CMP #$FF                    ; F02E
    BEQ LF078                   ; F030
    LDA $60C8,X                 ; F032
    AND #$80                    ; F035
    BNE LF059                   ; F037
    LDA $6020,X                 ; F039
    SEC                         ; F03C
    SBC CameraY                 ; F03D
    STA $6048,X                 ; F03F
    LDA $6028,X                 ; F042
    SBC CameraY+1               ; F045
    BNE LF078                   ; F047
    LDA $6038,X                 ; F049
    SEC                         ; F04C
    SBC CameraX                 ; F04D
    STA $6050,X                 ; F04F
    LDA $6040,X                 ; F052
    SBC CameraX+1               ; F055
    BNE LF078                   ; F057
LF059:
    LDA $6048,X                 ; F059
    STA SpawnY                  ; F05C
    LDA $6050,X                 ; F05E
    STA SpawnX                  ; F061
    LDA $6060,X                 ; F063
    STA SpawnFlags              ; F066
    LDA $6160,X                 ; F068
    STA SpawnSpriteAttr         ; F06B
    LDA $6158,X                 ; F06D
    STA Addr8000Bank            ; F070
    JSR MapRom8000              ; F072
    JSR DrawObject              ; F075
LF078:
    LDX CurObjSlot              ; F078
    INX                         ; F07A
    STX CurObjSlot              ; F07B
    CPX #$08                    ; F07D
    BNE LF022                   ; F07F
    LDA NMIFlag                 ; F081
    AND #$DF                    ; F083
    STA NMIFlag                 ; F085
    RTS                         ; F087
DrawObject:
    LDA $6058,X                 ; F088
    ASL A                       ; F08B
    TAY                         ; F08C
    LDA $8001,Y                 ; F08D
    STA $04                     ; F090
    LDA $8002,Y                 ; F092
    STA $05                     ; F095
    BCC LF0A3                   ; F097
    LDA $8101,Y                 ; F099
    STA $04                     ; F09C
    LDA $8102,Y                 ; F09E
    STA $05                     ; F0A1
LF0A3:
    LDA $60E8,X                 ; F0A3
    AND #$80                    ; F0A6
    BEQ LF0BB                   ; F0A8
    JSR SetObjectChrBanks       ; F0AA
    JSR SetObjectPalettes       ; F0AD
    JSR SetObjectHitbox         ; F0B0
    LDA $60E8,X                 ; F0B3
    AND #$7F                    ; F0B6
    STA $60E8,X                 ; F0B8
LF0BB:
    JSR DrawSpriteRecord        ; F0BB
    RTS                         ; F0BE
SetObjectHitbox:
    LDY #$0A                    ; F0BF
    LDA ($04),Y                 ; F0C1
    STA $6130,X                 ; F0C3
    INY                         ; F0C6
    LDA ($04),Y                 ; F0C7
    STA $6138,X                 ; F0C9
    INY                         ; F0CC
    LDA ($04),Y                 ; F0CD
    STA $6140,X                 ; F0CF
    INY                         ; F0D2
    LDA ($04),Y                 ; F0D3
    STA $6148,X                 ; F0D5
    INY                         ; F0D8
    LDA ($04),Y                 ; F0D9
    STA $61D0,X                 ; F0DB
    INY                         ; F0DE
    LDA ($04),Y                 ; F0DF
    STA $61D8,X                 ; F0E1
    INY                         ; F0E4
    LDA ($04),Y                 ; F0E5
    STA $61E0,X                 ; F0E7
    INY                         ; F0EA
    LDA ($04),Y                 ; F0EB
    STA $61E8,X                 ; F0ED
    RTS                         ; F0F0
SetObjectChrBanks:
    LDY #$00                    ; F0F1
    LDA ($04),Y                 ; F0F3
    STA $00                     ; F0F5
    INY                         ; F0F7
    LDA ($04),Y                 ; F0F8
    STA $01                     ; F0FA
SetSpriteChrBanks:
    LSR $01                     ; F0FC
    ROR $00                     ; F0FE
    LSR $01                     ; F100
    ROR $00                     ; F102
    LSR $01                     ; F104
    ROR $00                     ; F106
    LSR $01                     ; F108
    ROR $00                     ; F10A
    LSR $01                     ; F10C
    ROR $00                     ; F10E
    LSR $01                     ; F110
    ROR $00                     ; F112
    LDA Reg2010_Shadow          ; F114
    AND #$08                    ; F116
    BEQ LF125                   ; F118
    LDA LaunchChrBase           ; F11A
    ASL A                       ; F11C
    CLC                         ; F11D
    ADC #$01                    ; F11E
    CLC                         ; F120
    ADC $00                     ; F121
    STA $00                     ; F123
LF125:
    LDA Reg2010_Shadow          ; F125
    AND #$08                    ; F127
    BNE LF139                   ; F129
    LDA LaunchChrBase           ; F12B
    ASL A                       ; F12D
    CLC                         ; F12E
    ADC #$01                    ; F12F
    ASL A                       ; F131
    ASL A                       ; F132
    ASL A                       ; F133
    CLC                         ; F134
    ADC $00                     ; F135
    STA $00                     ; F137
LF139:
    LDA SpawnSpriteAttr         ; F139
    AND #$07                    ; F13B
    STA $01                     ; F13D
    LDA SpawnSpriteAttr         ; F13F
    AND #$F0                    ; F141
    LSR A                       ; F143
    LSR A                       ; F144
    LSR A                       ; F145
    LSR A                       ; F146
    LSR A                       ; F147
    LSR A                       ; F148
    TAY                         ; F149
LF14A:
    LDA $00                     ; F14A
    STA a:ChrBank1000,Y         ; F14C
    INY                         ; F14F
    TYA                         ; F150
    AND #$03                    ; F151
    TAY                         ; F153
    INC $00                     ; F154
    DEC $01                     ; F156
    BNE LF14A                   ; F158
    RTS                         ; F15A
SetObjectPalettes:
    LDX #$00                    ; F15B
    LDY #$02                    ; F15D
    STY $03                     ; F15F
SetObjectPalettesNext:
    LDY $03                     ; F161
    LDA ($04),Y                 ; F163
    STA $00                     ; F165
    INY                         ; F167
    LDA ($04),Y                 ; F168
    STA $01                     ; F16A
    INY                         ; F16C
    STY $03                     ; F16D
    LDA $00                     ; F16F
    ORA $01                     ; F171
    BNE LF178                   ; F173
    JMP LF207                   ; F175
LF178:
    LDA $03                     ; F178
    SEC                         ; F17A
    SBC #$04                    ; F17B
    ASL A                       ; F17D
    CLC                         ; F17E
    ADC #$10                    ; F17F
    TAX                         ; F181
    LDY #$00                    ; F182
    INY                         ; F184
    INX                         ; F185
    LDA ($00),Y                 ; F186
    INY                         ; F188
    STA PaletteBytes,X          ; F189
    INX                         ; F18C
    LDA ($00),Y                 ; F18D
    INY                         ; F18F
    STA PaletteBytes,X          ; F190
    INX                         ; F193
    LDA ($00),Y                 ; F194
    INY                         ; F196
    STA PaletteBytes,X          ; F197
    INX                         ; F19A
    TXA                         ; F19B
    SEC                         ; F19C
    SBC #$04                    ; F19D
    CLC                         ; F19F
    ADC #$20                    ; F1A0
    TAX                         ; F1A2
    LDA ($00),Y                 ; F1A3
    INY                         ; F1A5
    STA PaletteBytes,X          ; F1A6
    INX                         ; F1A9
    LDA ($00),Y                 ; F1AA
    INY                         ; F1AC
    STA PaletteBytes,X          ; F1AD
    INX                         ; F1B0
    LDA ($00),Y                 ; F1B1
    INY                         ; F1B3
    STA PaletteBytes,X          ; F1B4
    INX                         ; F1B7
    LDA ($00),Y                 ; F1B8
    INY                         ; F1BA
    STA PaletteBytes,X          ; F1BB
    INX                         ; F1BE
    TXA                         ; F1BF
    SEC                         ; F1C0
    SBC #$04                    ; F1C1
    CLC                         ; F1C3
    ADC #$20                    ; F1C4
    TAX                         ; F1C6
    LDA ($00),Y                 ; F1C7
    INY                         ; F1C9
    STA PaletteBytes,X          ; F1CA
    INX                         ; F1CD
    LDA ($00),Y                 ; F1CE
    INY                         ; F1D0
    STA PaletteBytes,X          ; F1D1
    INX                         ; F1D4
    LDA ($00),Y                 ; F1D5
    INY                         ; F1D7
    STA PaletteBytes,X          ; F1D8
    INX                         ; F1DB
    LDA ($00),Y                 ; F1DC
    INY                         ; F1DE
    STA PaletteBytes,X          ; F1DF
    INX                         ; F1E2
    TXA                         ; F1E3
    SEC                         ; F1E4
    SBC #$04                    ; F1E5
    CLC                         ; F1E7
    ADC #$20                    ; F1E8
    TAX                         ; F1EA
    LDA ($00),Y                 ; F1EB
    INY                         ; F1ED
    STA PaletteBytes,X          ; F1EE
    INX                         ; F1F1
    LDA ($00),Y                 ; F1F2
    INY                         ; F1F4
    STA PaletteBytes,X          ; F1F5
    INX                         ; F1F8
    LDA ($00),Y                 ; F1F9
    INY                         ; F1FB
    STA PaletteBytes,X          ; F1FC
    INX                         ; F1FF
    LDA ($00),Y                 ; F200
    INY                         ; F202
    STA PaletteBytes,X          ; F203
    INX                         ; F206
LF207:
    LDY $03                     ; F207
    CPY #$0A                    ; F209
    BEQ LF210                   ; F20B
    JMP SetObjectPalettesNext   ; F20D
LF210:
    LDX CurObjSlot              ; F210
    RTS                         ; F212
DrawSpriteRecord:
    LDY #$13                    ; F213
    LDA ($04),Y                 ; F215
    STA $06                     ; F217
    INY                         ; F219
LF21A:
    LDX OAMRotate               ; F21A
    LDA ($04),Y                 ; F21C
    CLC                         ; F21E
    ADC SpawnY                  ; F21F
    STA OAMBuffer,X             ; F221
    INY                         ; F224
    LDA ($04),Y                 ; F225
    CLC                         ; F227
    ADC SpawnX                  ; F228
    STA OAMSprites+3,X          ; F22A
    INY                         ; F22D
    LDA SpawnSpriteAttr         ; F22E
    AND #$F0                    ; F230
    CLC                         ; F232
    ADC ($04),Y                 ; F233
    STA OAMSprites+1,X          ; F235
    INY                         ; F238
    LDA SpawnFlags              ; F239
    AND #$21                    ; F23B
    EOR ($04),Y                 ; F23D
    STA OAMSprites+2,X          ; F23F
    INY                         ; F242
    LDA SpawnX                  ; F243
    SEC                         ; F245
    SBC OAMSprites+3,X          ; F246
    BCS LF24D                   ; F249
    EOR #$FF                    ; F24B
LF24D:
    CMP #$80                    ; F24D
    BCC LF256                   ; F24F
    LDA #$F4                    ; F251
    STA OAMBuffer,X             ; F253
LF256:
    LDA OAMRotate               ; F256
    CLC                         ; F258
    ADC #$C4                    ; F259
    STA OAMRotate               ; F25B
    DEC $06                     ; F25D
    BNE LF21A                   ; F25F
    RTS                         ; F261
ClrACTFun:
    LDA #$F8                    ; F262
    STA OAMBuffer               ; F264
    STA OAMSprites+4            ; F267
    STA OAMSprites+8            ; F26A
    STA OAMSprites+12           ; F26D
    STA OAMSprites+16           ; F270
    STA OAMSprites+20           ; F273
    STA OAMSprites+24           ; F276
    STA OAMSprites+28           ; F279
    STA OAMSprites+32           ; F27C
    STA OAMSprites+36           ; F27F
    STA OAMSprites+40           ; F282
    STA OAMSprites+44           ; F285
    STA OAMSprites+48           ; F288
    STA OAMSprites+52           ; F28B
    STA OAMSprites+56           ; F28E
    STA OAMSprites+60           ; F291
    STA OAMSprites+64           ; F294
    STA OAMSprites+68           ; F297
    STA OAMSprites+72           ; F29A
    STA OAMSprites+76           ; F29D
    STA OAMSprites+80           ; F2A0
    STA OAMSprites+84           ; F2A3
    STA OAMSprites+88           ; F2A6
    STA OAMSprites+92           ; F2A9
    STA OAMSprites+96           ; F2AC
    STA OAMSprites+100          ; F2AF
    STA OAMSprites+104          ; F2B2
    STA OAMSprites+108          ; F2B5
    STA OAMSprites+112          ; F2B8
    STA OAMSprites+116          ; F2BB
    STA OAMSprites+120          ; F2BE
    STA OAMSprites+124          ; F2C1
    STA OAMSprites+128          ; F2C4
    STA OAMSprites+132          ; F2C7
    STA OAMSprites+136          ; F2CA
    STA OAMSprites+140          ; F2CD
    STA OAMSprites+144          ; F2D0
    STA OAMSprites+148          ; F2D3
    STA OAMSprites+152          ; F2D6
    STA OAMSprites+156          ; F2D9
    STA OAMSprites+160          ; F2DC
    STA OAMSprites+164          ; F2DF
    STA OAMSprites+168          ; F2E2
    STA OAMSprites+172          ; F2E5
    STA OAMSprites+176          ; F2E8
    STA OAMSprites+180          ; F2EB
    STA OAMSprites+184          ; F2EE
    STA OAMSprites+188          ; F2F1
    STA OAMSprites+192          ; F2F4
    STA OAMSprites+196          ; F2F7
    STA OAMSprites+200          ; F2FA
    STA OAMSprites+204          ; F2FD
    STA OAMSprites+208          ; F300
    STA OAMSprites+212          ; F303
    STA OAMSprites+216          ; F306
    STA OAMSprites+220          ; F309
    STA OAMSprites+224          ; F30C
    STA OAMSprites+228          ; F30F
    STA OAMSprites+232          ; F312
    STA OAMSprites+236          ; F315
    STA OAMSprites+240          ; F318
    STA OAMSprites+244          ; F31B
    STA OAMSprites+248          ; F31E
    STA OAMSprites+252          ; F321
    LDA OAMRotate               ; F324
    CLC                         ; F326
    ADC #$4C                    ; F327
    STA OAMRotate               ; F329
    RTS                         ; F32B
DrawSpriteByIndex:
    ASL A                       ; F32C
    TAY                         ; F32D
    LDA B17D_8001,Y             ; F32E
    STA $04                     ; F331
    LDA B17D_8001+1,Y           ; F333
    STA $05                     ; F336
    BCC LF344                   ; F338
    LDA B17D_8101,Y             ; F33A
    STA $04                     ; F33D
    LDA B17D_8102,Y             ; F33F
    STA $05                     ; F342
LF344:
    JSR DrawSpriteRecord        ; F344
    RTS                         ; F347
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; F348
    JSR LoadPaletteBlock1       ; F34B
    JSR LoadPaletteBlock2       ; F34E
    JSR LoadPaletteBlock3       ; F351
    RTS                         ; F354
LoadPaletteBlock0:
; CopyPaletteBlock with Y = 0, X = 0 (kernel LoadPaletteBlocks part)
    LDY #$00                    ; F355
    LDX #$00                    ; F357
    JSR CopyPaletteBlock        ; F359
    RTS                         ; F35C
LoadPaletteBlock1:
; CopyPaletteBlock with Y = $10, X = 4
    LDY #$10                    ; F35D
    LDX #$04                    ; F35F
    JSR CopyPaletteBlock        ; F361
    RTS                         ; F364
LoadPaletteBlock2:
; CopyPaletteBlock with Y = $20, X = 8
    LDY #$20                    ; F365
    LDX #$08                    ; F367
    JSR CopyPaletteBlock        ; F369
    RTS                         ; F36C
LoadPaletteBlock3:
; CopyPaletteBlock with Y = $30, X = $0C
    LDY #$30                    ; F36D
    LDX #$0C                    ; F36F
    JSR CopyPaletteBlock        ; F371
    RTS                         ; F374
CopyPaletteBlock:
    LDA ($04),Y                 ; F375
    STA PaletteBytes+16,X       ; F377
    INY                         ; F37A
    LDA ($04),Y                 ; F37B
    STA PaletteBytes+17,X       ; F37D
    INY                         ; F380
    LDA ($04),Y                 ; F381
    STA PaletteBytes+18,X       ; F383
    INY                         ; F386
    LDA ($04),Y                 ; F387
    STA PaletteBytes+19,X       ; F389
    INY                         ; F38C
    LDA ($04),Y                 ; F38D
    STA PaletteBytes+48,X       ; F38F
    INY                         ; F392
    LDA ($04),Y                 ; F393
    STA PaletteBytes+49,X       ; F395
    INY                         ; F398
    LDA ($04),Y                 ; F399
    STA PaletteBytes+50,X       ; F39B
    INY                         ; F39E
    LDA ($04),Y                 ; F39F
    STA PaletteBytes+51,X       ; F3A1
    INY                         ; F3A4
    LDA ($04),Y                 ; F3A5
    STA PaletteBytes+80,X       ; F3A7
    INY                         ; F3AA
    LDA ($04),Y                 ; F3AB
    STA PaletteBytes+81,X       ; F3AD
    INY                         ; F3B0
    LDA ($04),Y                 ; F3B1
    STA PaletteBytes+82,X       ; F3B3
    INY                         ; F3B6
    LDA ($04),Y                 ; F3B7
    STA PaletteBytes+83,X       ; F3B9
    INY                         ; F3BC
    LDA ($04),Y                 ; F3BD
    STA PaletteBytes+112,X      ; F3BF
    INY                         ; F3C2
    LDA ($04),Y                 ; F3C3
    STA PaletteBytes+113,X      ; F3C5
    INY                         ; F3C8
    LDA ($04),Y                 ; F3C9
    STA PaletteBytes+114,X      ; F3CB
    INY                         ; F3CE
    LDA ($04),Y                 ; F3CF
    STA PaletteBytes+115,X      ; F3D1
    LDA PaletteBytes,X          ; F3D4
    STA PaletteBytes+16,X       ; F3D7
    RTS                         ; F3DA
ProMain:
    CLD                         ; F3DB
    SEI                         ; F3DC
    LDX #$FF                    ; F3DD
    TXS                         ; F3DF
    LDA #$00                    ; F3E0
    STA PPUCTRL                 ; F3E2
    STA PPUMASK                 ; F3E5
    STA PPUSCROLL               ; F3E8
    STA PPUSCROLL               ; F3EB
    STA VT_TIMER_IRQOFF         ; F3EE
    LDX #$02                    ; F3F1
LF3F3:
    BIT PPUSTATUS               ; F3F3
    BPL LF3F3                   ; F3F6
LF3F8:
    BIT PPUSTATUS               ; F3F8
    BMI LF3F8                   ; F3FB
    DEX                         ; F3FD
    BNE LF3F3                   ; F3FE
    LDA #$C0                    ; F400
    STA JOY2                    ; F402
    LDX #$00                    ; F405
    LDA #$3F                    ; F407
    STA PPUADDR                 ; F409
    LDA #$00                    ; F40C
    STA PPUADDR                 ; F40E
LF411:
    LDA #$3F                    ; F411
    STA PPUDATA                 ; F413
    DEX                         ; F416
    BNE LF411                   ; F417
    LDA #$20                    ; F419
    STA PPUADDR                 ; F41B
    LDA #$00                    ; F41E
    STA PPUADDR                 ; F420
    LDX #$00                    ; F423
    LDY #$00                    ; F425
LF427:
    LDA #$00                    ; F427
    STA PPUDATA                 ; F429
    INY                         ; F42C
    BNE LF427                   ; F42D
    INX                         ; F42F
    CPX #$10                    ; F430
    BNE LF427                   ; F432
    LDA #$00                    ; F434
    LDX #$00                    ; F436
LF438:
    STA $00,X                   ; F438
    STA OAMBuffer,X             ; F43A
    STA VramQueue,X             ; F43D
    STA PaletteBuffer,X         ; F440
    STA PaletteBytes,X          ; F443
    STA $0600,X                 ; F446
    STA FieldGrid,X             ; F449
    INX                         ; F44C
    BNE LF438                   ; F44D
    LDA MenuArg2018             ; F44F
    STA Reg2018_Shadow          ; F452
    LDA MenuArgChrBase          ; F454
    STA LaunchChrBase           ; F457
    LDA MenuArgSubGame          ; F459
    STA LaunchSubGame           ; F45C
    LDA #$00                    ; F45E
    STA SND_CHN                 ; F460
    LDA #<LF577                 ; F463
    STA NMIFunPtr               ; F465
    LDA #>LF577                 ; F467
    STA NMIFunPtrHi             ; F469
    LDA #<LF5FC                 ; F46B
    STA IRQFunPtr               ; F46D
    LDA #>LF5FC                 ; F46F
    STA IRQFunPtrHi             ; F471
    LDA #$00                    ; F473
    STA IRQEnable               ; F475
    LDA #$FF                    ; F477
    STA PortC000Val             ; F479
    LDA #$80                    ; F47B
    STA PPUCTRL                 ; F47D
    LDA #$1E                    ; F480
    STA PPUMASK                 ; F482
    CLI                         ; F485
LF486:
    LDA #$80                    ; F486
    STA NMIFlag                 ; F488
    JSR ClrACTFun               ; F48A
    JSR BiosKeyFun              ; F48D
    JSR RunGameFrame            ; F490
    JSR UpdateMapScroll         ; F493
    LDA NMIFlag                 ; F496
    AND #$7F                    ; F498
    STA NMIFlag                 ; F49A
    JSR WaitNMI                 ; F49C
    JMP LF486                   ; F49F
; data region $2FF4A2-$2FF4F2 (unused): code: the per-frame loops of the kernel object library ($6000 object tables, see $2FE4AF): $F4A2 (for 8 slots with bit 7 of $60B8: map bank $6150 into $A000, JSR $E4B0), $F4BC (JSR $E629), $F4CE and $F4E8 (slot 0, slots 1-7: JSR $E57F), $F502 (clears bit 3 of $3E, JSR $E5C5) and $F51A (for 8 slots: copy $6020/$6038 to $6048/$6050); nothing calls them (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $A2,$00,$BD,$B8,$60,$29,$80,$F0,$0B,$BD,$50,$61,$85,$31,$20,$90
    .byte $E1,$20,$B0,$E4,$E8,$E0,$08,$D0,$E9,$60,$A2,$00,$BD,$B8,$60,$29
    .byte $40,$F0,$03,$20,$29,$E6,$E8,$E0,$08,$D0,$F1,$60,$A2,$00,$BD,$B8
    .byte $60,$29,$40,$F0,$0B,$BD,$50,$61,$85,$31,$20,$90,$E1,$20,$7F,$E5
    .byte $E8,$E0,$01,$D0,$E9,$60,$A2,$01,$BD,$B8,$60,$29,$40,$F0,$0B,$BD
    .byte $50
; data region $2FF4F3-$2FF4F3 (unused): code: bank 17F $F4F3, the high operand byte of LDA $6150,X at $F4F1 inside the uncalled kernel loop $F4E8 (slots 1-7: JSR $E57F), between the regions at $2FF4A2 and $2FF4F4 that cover the rest of the loop; its only CPU-read flag is the discarded read of the taken branch at $F3FE (page crossing)
    .byte $61
; data region $2FF4F4-$2FF53B (unused): code: rest of the uncalled per-frame loops $F4E8, $F502 and $F51A of the kernel object library ($6000 object tables, see $2FE4AF) (see $2FF4A2)
    .byte $85,$31,$20,$90,$E1,$20,$7F,$E5,$E8,$E0,$08,$D0,$E9,$60,$A5,$3E
    .byte $29,$F7,$85,$3E,$A2,$00,$BD,$B8,$60,$29,$40,$F0,$03,$20,$C5,$E5
    .byte $E8,$E0,$08,$D0,$F1,$60,$A2,$00,$BD,$B8,$60,$29,$40,$F0,$13,$BD
    .byte $C8,$60,$29,$80,$D0,$0C,$BD,$20,$60,$9D,$48,$60,$BD,$38,$60,$9D
    .byte $50,$60,$E8,$E0,$08,$D0,$E1,$60
NMI:
    PHP                         ; F53C
    PHA                         ; F53D
    TXA                         ; F53E
    PHA                         ; F53F
    TYA                         ; F540
    PHA                         ; F541
    JSR JmpNMIFunPtr            ; F542
    LDA Addr8000Bank            ; F545
    PHA                         ; F547
    LDA #$05                    ; F548
    STA Addr8000Bank            ; F54A
    JSR MapRom8000              ; F54C
    JSR RunSoundDriver          ; F54F
    PLA                         ; F552
    STA Addr8000Bank            ; F553
    JSR MapRom8000              ; F555
    PLA                         ; F558
    TAY                         ; F559
    PLA                         ; F55A
    TAX                         ; F55B
    PLA                         ; F55C
    PLP                         ; F55D
    RTI                         ; F55E
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F55F
; data region $2FF562-$2FF562 (unused): RTS byte after JMP (NMIFunPtr) at $F55F that ends the NMI handler; no branch, jump or call reaches $F562
    .byte $60
IRQ:
    PHP                         ; F563
    PHA                         ; F564
    TXA                         ; F565
    PHA                         ; F566
    TYA                         ; F567
    PHA                         ; F568
    JSR JmpIRQFunPtr            ; F569
    PLA                         ; F56C
    TAY                         ; F56D
    PLA                         ; F56E
    TAX                         ; F56F
    PLA                         ; F570
    PLP                         ; F571
    RTI                         ; F572
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; F573
; data region $2FF576-$2FF576 (unused): RTS byte after JMP ($003A) (IRQFunPtr) at $F573 that ends JmpIRQFunPtr; no branch, jump or call reaches $F576
    .byte $60
LF577:
    LDA PPUSTATUS               ; F577
    LDA #$00                    ; F57A
    STA NmiClearedBytes         ; F57C
    STA NmiClearedBytes+1       ; F57E
    STA NmiClearedBytes+2       ; F580
    LDA FrameCounter            ; F582
    CLC                         ; F584
    ADC #$01                    ; F585
    STA FrameCounter            ; F587
    LDA FrameCounterMid         ; F589
    ADC #$00                    ; F58B
    STA FrameCounterMid         ; F58D
    LDA FrameCounterHi          ; F58F
    ADC #$00                    ; F591
    STA FrameCounterHi          ; F593
    JSR WriteChrBanks           ; F595
    LDA NMIFlag                 ; F598
    AND #$80                    ; F59A
    BNE LF5F8                   ; F59C
    LDA NMIFlag                 ; F59E
    ORA #$80                    ; F5A0
    STA NMIFlag                 ; F5A2
    LDA PPUCTRL_Shadow          ; F5A4
    AND #$7F                    ; F5A6
    STA PPUCTRL                 ; F5A8
    LDA PPUMASK_Shadow          ; F5AB
    AND #$E7                    ; F5AD
    STA PPUMASK                 ; F5AF
    JSR NmiVramBurst            ; F5B2
    JSR UploadMapColumn         ; F5B5
    JSR FlushVramQueue          ; F5B8
    JSR UploadPalette           ; F5BB
    LDA #$00                    ; F5BE
    STA VT_DMACTRL              ; F5C0
    LDA #$00                    ; F5C3
    STA OAMADDR                 ; F5C5
    LDA #$02                    ; F5C8
    STA OAMDMA                  ; F5CA
    LDA ScrollX                 ; F5CD
    STA PPUSCROLL               ; F5CF
    LDA ScrollY                 ; F5D2
    STA PPUSCROLL               ; F5D4
    LDA Reg4106_Shadow          ; F5D7
    STA MMC3_MIRROR             ; F5D9
    LDA Reg2010_Shadow          ; F5DC
    STA VT_GFXCTRL1             ; F5DE
    LDA Reg2018_Shadow          ; F5E1
    STA VT_CHR_VA18             ; F5E3
    LDA PPUCTRL_Shadow          ; F5E6
    ORA #$80                    ; F5E8
    STA PPUCTRL                 ; F5EA
    LDA PPUMASK_Shadow          ; F5ED
    STA PPUMASK                 ; F5EF
    LDA NMIFlag                 ; F5F2
    AND #$7F                    ; F5F4
    STA NMIFlag                 ; F5F6
LF5F8:
    JSR UpdateTimerIrq          ; F5F8
    RTS                         ; F5FB
LF5FC:
    LDY #$0A                    ; F5FC
LF5FE:
    DEY                         ; F5FE
    BNE LF5FE                   ; F5FF
    LDA #$00                    ; F601
    STA VT_TIMER_IRQOFF         ; F603
    LDA IrqPpuAddrHi            ; F606
    STA PPUADDR                 ; F608
    LDA IrqPpuAddrLo            ; F60B
    STA PPUADDR                 ; F60D
    LDA IrqScrollX              ; F610
    STA PPUSCROLL               ; F612
    LDA IrqScrollY              ; F615
    STA PPUSCROLL               ; F617
    LDA IrqPPUCTRL              ; F61A
    STA PPUCTRL                 ; F61C
    LDA IrqPPUMASK              ; F61F
    STA PPUMASK                 ; F621
    RTS                         ; F624
LF625:
    .byte $00
LF626:
    .byte $00
LF627:
    .byte $00
LF628:
    .byte $00
LF629:
    .byte $00
LF62A:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; F62B
    CLD                         ; F62D
    SEI                         ; F62E
    LDX #$FF                    ; F62F
    TXS                         ; F631
    LDA #$00                    ; F632
    STA PPUCTRL                 ; F634
    STA PPUMASK                 ; F637
    STA PPUSCROLL               ; F63A
    STA PPUSCROLL               ; F63D
    STA VT_TIMER_IRQOFF         ; F640
    LDA #$00                    ; F643
    STA SND_CHN                 ; F645
    LDA #$C0                    ; F648
    STA JOY2                    ; F64A
LF64D:
    LDA PPUSTATUS               ; F64D
    BMI LF64D                   ; F650
LF652:
    LDA PPUSTATUS               ; F652
    BPL LF652                   ; F655
    LDA #$3F                    ; F657
    STA PPUADDR                 ; F659
    LDA #$00                    ; F65C
    STA PPUADDR                 ; F65E
    LDX #$00                    ; F661
LF663:
    LDA #$0E                    ; F663
    STA PPUDATA                 ; F665
    INX                         ; F668
    BNE LF663                   ; F669
    TYA                         ; F66B
    PHA                         ; F66C
    LDA LF625,Y                 ; F66D
    PHA                         ; F670
    LDA LF626,Y                 ; F671
    PHA                         ; F674
    LDA LF627,Y                 ; F675
    PHA                         ; F678
    LDA LF628,Y                 ; F679
    PHA                         ; F67C
    LDA LF629,Y                 ; F67D
    PHA                         ; F680
    LDA LF62A,Y                 ; F681
    PHA                         ; F684
    LDX #$00                    ; F685
LF687:
    LDA LF699,X                 ; F687
    STA MapRowStrip,X           ; F68A
    INX                         ; F68D
    TXA                         ; F68E
    CLC                         ; F68F
    ADC #$99                    ; F690
    CMP #$C5                    ; F692
    BNE LF687                   ; F694
    JMP MapRowStrip             ; F696
LF699:
    .incbin "baserom.bin", $2FF699, $0961   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $2FFFFE-$2FFFFF (other): bank 17F $FFFE: the CPU's IRQ/BRK vector (.addr IRQ $F563); read by the CPU only on an interrupt, which no recording had
    .addr IRQ                   ; FFFE
