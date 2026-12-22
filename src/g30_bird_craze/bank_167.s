; Bird Craze -- bank $167, file $2CE000-$2CFFFF, CPU $E000-$FFFF
; code 7093 bytes, CPU data 47, graphics 0, untouched 5703
.segment "BANK_167"

; data region $2CE000-$2CE000 (unused): bank number byte: the first byte of each of the module's last banks holds that bank's index in the module ($165: 5, $166: 6, $167: 7; Fungi's bank $02F holds 15 and the other games built this way do the same); no instruction or recording reads $8000/$C000/$E000 of these banks
    .byte $07
; data region $2CE001-$2CE027 (unused): code: five small routines for a byte stack at $0600 with pointer $0D (init $E001: $0D = $FF; push/pop with X at $E006/$E00F, with Y at $E017/$E020), the same bytes as at $E001 in Fungi, Quick Shot, Leap and others; no JSR/JMP or pointer to them in the module's banks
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
    STA HitHalfWidth            ; E14D
    PLA                         ; E14F
    STA $11                     ; E150
    LDA (HitHalfWidth),Y        ; E152
    STA HitCenterY              ; E154
    INY                         ; E156
    LDA (HitHalfWidth),Y        ; E157
    STA HitCenterY+1            ; E159
    JMP (HitCenterY)            ; E15B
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
; data region $2CE17A-$2CE189 (unused): code: the kernel's SetStateMinor ($E17A), NextStateMinor ($E17D) and IncStateMinor ($E187), the same code as in Sub Hunter ($E17A-$E189); nothing calls them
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
; NMI: when $87 bit 5 is set, clears it and pops 30 bytes from the stack page into PPU column ($8B/$8A) with the +32 increment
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
; data region $2CE2F9-$2CE2FA (code): code reachable from executed code but not decoded: BEQ fall-through at $E2C8
    STA PPUDATA                 ; E2F9
; data region $2CE2FC-$2CE367 (code): code reachable from executed code but not decoded: STA fall-through at $E2F9, reached by BEQ fall-through at $E2C8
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
    STA a:HitHalfWidth,Y        ; E45B
    INY                         ; E45E
    CPY #$05                    ; E45F
    BNE LE43E                   ; E461
    RTS                         ; E463
LE464:
; data region $2CE464-$2CE46D (unused): decimal place-value table 10000, 1000, 100, 10, 1 (low bytes at $E464, high bytes at $E469), read only by the never-run library routine at $E43C (LDA $E464,Y / $E469,Y, Y = 0-4, for Divide32by16), which nothing calls
    .byte $10,$E8,$64,$0A,$01
LE469:
    .byte $27,$03,$00,$00,$00
; data region $2CE46E-$2CE483 (unused): code: LDA $97 / ASL / TAY / adds the word in $0E/$0F to the word at $009D,Y / RTS; no JSR/JMP or pointer to $E46E in the module's banks
    .byte $A5,$97,$0A,$A8,$B9,$9D,$00,$18,$65,$0E,$99,$9D,$00,$B9,$9E,$00
    .byte $65,$0F,$99,$9E,$00,$60
RestartIrqTimer:
; IRQEnable set: PortC000Val to $4101/$4102 and write $4103+IRQEnable (IRQ on); otherwise write $4103 (IRQ off)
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
    STX SpawnX                  ; E497
    STY SpawnY                  ; E499
    LDA #$00                    ; E49B
    STA SpawnFlags              ; E49D
    LDA #$0C                    ; E49F
    STA SpawnSpriteAttr         ; E4A1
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
; data region $2CE4E2-$2CE4E6 (unused): code: LDA Addr8000Bank / PHA / JSR $F083 (the map scroll update) / PLA / STA / JSR MapRom8000 / RTS, the map-update wrapper next to the LoadMap wrapper at $E4BB; nothing calls it
    .byte $A5,$30,$48,$20,$83,$F0,$68,$85,$30,$20,$8A,$E1,$60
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
; data region $2CE502-$2CE502 (unused): code: first byte of LDA PPUCTRL_Shadow / ORA #$20 / STA / RTS (8x16 sprites), the counterpart of SetSprites8x8 at $E509; nothing calls it
    .byte $A5,$18,$09,$20,$85,$18,$60
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E509
    AND #$DF                    ; E50B
    STA PPUCTRL_Shadow          ; E50D
    RTS                         ; E50F
    .byte $A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
JmpClrACTFun:
; JMP ClrACTFun
    JMP ClrACTFun               ; E51A
JmpBiosKeyFun:
; JMP BiosKeyFun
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
    LDA HitCenterX+1            ; E544
    BPL LE552                   ; E546
    LDA #$FF                    ; E548
    STA $05                     ; E54A
    STA $04                     ; E54C
    LDA #$01                    ; E54E
    STA $0F                     ; E550
LE552:
    LDA HitCenterX              ; E552
    EOR $04                     ; E554
    CLC                         ; E556
    ADC $0F                     ; E557
    STA $00                     ; E559
    LDA HitCenterX+1            ; E55B
    EOR $05                     ; E55D
    ADC #$00                    ; E55F
    STA $01                     ; E561
    LDA HitCenterY+1            ; E563
    STA $07                     ; E565
    LDA HitCenterY              ; E567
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
    LDA HitCenterY+1            ; E588
    STA $07                     ; E58A
    LDA HitCenterY              ; E58C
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
    LDA LC100+1,Y               ; E691
    STA $04                     ; E694
    LDA LC100+2,Y               ; E696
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
; data region $2CEB18-$2CEB18 (table): bank 167 $EB18: entry 0 ($03) of the 4-byte attribute mask table at $EB18 ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $EB18,Y at $EA20 in the attribute part of the kernel's screen block routine $E986-$EB17 with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $EA09, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $EA17): Y = 0 is the top-left quadrant; the routine runs in this game (JSR $E986 at 166:$C6F5 is executed in the recordings, and entries 1-3 at $EB19 have real read flags), so this entry is read by the same instruction whenever a copied cell is a top-left quadrant; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $EB17 sets it too
    .byte $03,$0C,$30,$C0
LEB1C:
    .byte $00,$01
; data region $2CEB1E-$2CEB2B (table): attribute ORA mask table, 16 entries, read by ORA $EB1C,Y at $EAB6 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEB2C:
    .byte $FC,$FC
; data region $2CEB2E-$2CEB3B (table): attribute AND mask table, 16 entries, read by AND $EB2C,Y at $EAB3 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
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
    LDA LC08F,Y                 ; EB5E
    STA $04                     ; EB61
    LDA LC08F+1,Y               ; EB63
    STA $05                     ; EB66
    BCC LEB74                   ; EB68
    LDA LC18E+1,Y               ; EB6A
    STA $04                     ; EB6D
    LDA LC18E+2,Y               ; EB6F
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
    STA MapScrollUnused         ; EC0B
    STA MapScrollUnused+1       ; EC0D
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
    LDA MapPalettePtr           ; EC75
    STA $04                     ; EC77
    LDA MapPalettePtr+1         ; EC79
    STA $05                     ; EC7B
    LDY #$00                    ; EC7D
    LDX #$00                    ; EC7F
LEC81:
    LDA ($04),Y                 ; EC81
    STA PaletteBuffer,X         ; EC83
    INY                         ; EC86
    LDA ($04),Y                 ; EC87
    STA PaletteBytes+128,X      ; EC89
    INY                         ; EC8C
    INX                         ; EC8D
    CPX #$10                    ; EC8E
    BNE LEC81                   ; EC90
    LDX #$00                    ; EC92
LEC94:
    LDA ($04),Y                 ; EC94
    STA PaletteBytes+32,X       ; EC96
    INY                         ; EC99
    LDA ($04),Y                 ; EC9A
    STA PaletteBytes+160,X      ; EC9C
    INY                         ; EC9F
    INX                         ; ECA0
    CPX #$10                    ; ECA1
    BNE LEC94                   ; ECA3
    LDX #$00                    ; ECA5
LECA7:
    LDA ($04),Y                 ; ECA7
    STA PaletteBytes+64,X       ; ECA9
    INY                         ; ECAC
    LDA ($04),Y                 ; ECAD
    STA PaletteBytes+192,X      ; ECAF
    INY                         ; ECB2
    INX                         ; ECB3
    CPX #$10                    ; ECB4
    BNE LECA7                   ; ECB6
    LDX #$00                    ; ECB8
LECBA:
    LDA ($04),Y                 ; ECBA
    STA PaletteBytes+96,X       ; ECBC
    INY                         ; ECBF
    LDA ($04),Y                 ; ECC0
    STA PaletteBytes+224,X      ; ECC2
    INY                         ; ECC5
    INX                         ; ECC6
    CPX #$10                    ; ECC7
    BNE LECBA                   ; ECC9
    LDA PaletteBuffer           ; ECCB
    STA PaletteBytes+8          ; ECCE
    STA PaletteBytes+16         ; ECD1
    STA PaletteBytes+24         ; ECD4
    JSR WaitVBlankStart         ; ECD7
    JSR UploadPalette           ; ECDA
    LDA ScrollX                 ; ECDD
    STA PPUSCROLL               ; ECDF
    LDA ScrollY                 ; ECE2
    STA PPUSCROLL               ; ECE4
    LDA Reg2010_Shadow          ; ECE7
    STA VT_GFXCTRL1             ; ECE9
    LDA PPUCTRL_Shadow          ; ECEC
    STA PPUCTRL                 ; ECEE
    LDA PPUMASK_Shadow          ; ECF1
    STA PPUMASK                 ; ECF3
    LDA MapBlockBank            ; ECF6
    STA Addr8000Bank            ; ECF8
    JSR MapRom8000              ; ECFA
    LDA CamScreenRow            ; ECFD
    STA MapScreenRow            ; ECFF
    LDA CamScreenCol            ; ED01
    STA MapScreenCol            ; ED03
    LDA CamMetaRow              ; ED05
    STA MapMetaRow              ; ED07
    LDA CamMetaCol              ; ED09
    STA MapMetaCol              ; ED0B
    LDA CamTileRow              ; ED0D
    STA MapTileRow              ; ED0F
    LDA CamTileCol              ; ED11
    STA MapTileCol              ; ED13
    JSR GetMapScreenInfo        ; ED15
    STA MapScrollFlags          ; ED18
    RTS                         ; ED1A
; data region $2CED1B-$2CED28 (unused): bank 167 $ED1B-$ED28: the first 14 bytes of the kernel map routine at $ED1B, a redraw of the whole map screen from the camera position: LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 (camera row to draw row), LDA #$1E (30 tile rows), then the row loop $ED29-$ED62 (PHA, column position, JSR $EDAC, wait for the frame, next row, BNE $ED29 at $ED61) and RTS at $ED63; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 160-167 gives $ED1B, and the loop at $ED29 is entered only by its own BNE; no recording runs it (the loop is decoded statically)
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LED29:
    PHA                         ; ED29
    LDA CamScreenCol            ; ED2A
    STA MapScreenCol            ; ED2C
    LDA CamMetaCol              ; ED2E
    STA MapMetaCol              ; ED30
    LDA CamTileCol              ; ED32
    STA MapTileCol              ; ED34
    JSR BuildMapRow             ; ED36
    JSR WaitVBlankStart         ; ED39
    JSR NmiVramBurst            ; ED3C
    INC MapTileRow              ; ED3F
    LDA MapTileRow              ; ED41
    CMP #$1E                    ; ED43
    BNE LED49                   ; ED45
    LDA #$00                    ; ED47
LED49:
    STA MapTileRow              ; ED49
    AND #$01                    ; ED4B
    BNE LED5D                   ; ED4D
    INC MapMetaRow              ; ED4F
    LDA MapMetaRow              ; ED51
    CMP #$10                    ; ED53
    BCC LED5D                   ; ED55
    LDA #$00                    ; ED57
    STA MapMetaRow              ; ED59
    INC MapScreenRow            ; ED5B
LED5D:
    PLA                         ; ED5D
    SEC                         ; ED5E
    SBC #$01                    ; ED5F
    BNE LED29                   ; ED61
    RTS                         ; ED63
DrawMapScreen:
    LDA CamScreenCol            ; ED64
    STA MapScreenCol            ; ED66
    LDA CamMetaCol              ; ED68
    STA MapMetaCol              ; ED6A
    LDA CamTileCol              ; ED6C
    STA MapTileCol              ; ED6E
    LDA #$20                    ; ED70
LED72:
    PHA                         ; ED72
    LDA CamScreenRow            ; ED73
    STA MapScreenRow            ; ED75
    LDA CamMetaRow              ; ED77
    STA MapMetaRow              ; ED79
    LDA CamTileRow              ; ED7B
    STA MapTileRow              ; ED7D
    JSR BuildMapColumn          ; ED7F
    JSR WaitVBlankStart         ; ED82
    JSR UploadMapColumn         ; ED85
    JSR FlushVramQueue          ; ED88
    INC MapTileCol              ; ED8B
    LDA MapTileCol              ; ED8D
    AND #$3F                    ; ED8F
    STA MapTileCol              ; ED91
    AND #$01                    ; ED93
    BNE LEDA5                   ; ED95
    INC MapMetaCol              ; ED97
    LDA MapMetaCol              ; ED99
    CMP #$10                    ; ED9B
    BCC LEDA5                   ; ED9D
    LDA #$00                    ; ED9F
    STA MapMetaCol              ; EDA1
    INC MapScreenCol            ; EDA3
LEDA5:
    PLA                         ; EDA5
    SEC                         ; EDA6
    SBC #$01                    ; EDA7
    BNE LED72                   ; EDA9
    RTS                         ; EDAB
BuildMapRow:
    JSR MapRowOffset            ; EDAC
    LDA #$10                    ; EDAF
    STA HitHalfWidth            ; EDB1
LEDB3:
    JSR MapScreenIndex          ; EDB3
    JSR MapMetatileOffset       ; EDB6
    JSR GetMapMetatile          ; EDB9
    LDA MapTileCol              ; EDBC
    AND #$1F                    ; EDBE
    TAX                         ; EDC0
    LDA ($04),Y                 ; EDC1
    STA ReturnStub,X            ; EDC3
    INY                         ; EDC6
    INX                         ; EDC7
    LDA ($04),Y                 ; EDC8
    STA ReturnStub,X            ; EDCA
    JSR SetMetatileAttribute    ; EDCD
    INC MapTileCol              ; EDD0
    INC MapTileCol              ; EDD2
    LDA MapTileCol              ; EDD4
    AND #$1F                    ; EDD6
    STA MapTileCol              ; EDD8
    AND #$01                    ; EDDA
    BNE LEDEC                   ; EDDC
    INC MapMetaCol              ; EDDE
    LDA MapMetaCol              ; EDE0
    CMP #$10                    ; EDE2
    BCC LEDEC                   ; EDE4
    LDA #$00                    ; EDE6
    STA MapMetaCol              ; EDE8
    INC MapScreenCol            ; EDEA
LEDEC:
    DEC HitHalfWidth            ; EDEC
    BNE LEDB3                   ; EDEE
    LDA MapScrollRequest        ; EDF0
    ORA #$10                    ; EDF2
    STA MapScrollRequest        ; EDF4
    LDA MapTileRow              ; EDF6
    STA MapRowPpuAddr           ; EDF8
    LDA #$00                    ; EDFA
    STA MapRowPpuAddr+1         ; EDFC
    ASL MapRowPpuAddr           ; EDFE
    ROL MapRowPpuAddr+1         ; EE00
    ASL MapRowPpuAddr           ; EE02
    ROL MapRowPpuAddr+1         ; EE04
    ASL MapRowPpuAddr           ; EE06
    ROL MapRowPpuAddr+1         ; EE08
    ASL MapRowPpuAddr           ; EE0A
    ROL MapRowPpuAddr+1         ; EE0C
    ASL MapRowPpuAddr           ; EE0E
    ROL MapRowPpuAddr+1         ; EE10
    LDA MapRowPpuAddr+1         ; EE12
    CLC                         ; EE14
    ADC #$20                    ; EE15
    STA MapRowPpuAddr+1         ; EE17
    LDA #$23                    ; EE19
    STA $01                     ; EE1B
    LDA MapTileCol              ; EE1D
    LSR A                       ; EE1F
    LSR A                       ; EE20
    CLC                         ; EE21
    ADC #$C0                    ; EE22
    STA $00                     ; EE24
    LDA MapTileRow              ; EE26
    AND #$1C                    ; EE28
    ASL A                       ; EE2A
    CLC                         ; EE2B
    ADC $00                     ; EE2C
    STA $00                     ; EE2E
    LDA #$08                    ; EE30
    STA $0F                     ; EE32
    LDA $00                     ; EE34
    AND #$3F                    ; EE36
    TAY                         ; EE38
    LDX VramQueueWrite          ; EE39
LEE3B:
    LDA $01                     ; EE3B
    STA VramQueue,X             ; EE3D
    INX                         ; EE40
    LDA $00                     ; EE41
    STA VramQueue,X             ; EE43
    INX                         ; EE46
    LDA #$00                    ; EE47
    STA VramQueue,X             ; EE49
    INX                         ; EE4C
    LDA AttrTableCopy,Y         ; EE4D
    STA VramQueue,X             ; EE50
    INX                         ; EE53
    LDA $00                     ; EE54
    CLC                         ; EE56
    ADC #$01                    ; EE57
    STA $00                     ; EE59
    TYA                         ; EE5B
    CLC                         ; EE5C
    ADC #$01                    ; EE5D
    TAY                         ; EE5F
    DEC $0F                     ; EE60
    BNE LEE3B                   ; EE62
    STX VramQueueWrite          ; EE64
    RTS                         ; EE66
BuildMapColumn:
    JSR MapRowOffset            ; EE67
    LDA #$0F                    ; EE6A
    STA HitHalfWidth            ; EE6C
LEE6E:
    JSR MapScreenIndex          ; EE6E
    JSR MapMetatileOffset       ; EE71
    JSR GetMapMetatile          ; EE74
    LDA MapTileRow              ; EE77
    AND #$1F                    ; EE79
    TAX                         ; EE7B
    LDA ($04),Y                 ; EE7C
    STA ReturnStub+32,X         ; EE7E
    INY                         ; EE81
    INY                         ; EE82
    INX                         ; EE83
    LDA ($04),Y                 ; EE84
    STA ReturnStub+32,X         ; EE86
    JSR SetMetatileAttribute_2  ; EE89
    INC MapTileRow              ; EE8C
    INC MapTileRow              ; EE8E
    LDA MapTileRow              ; EE90
    CMP #$1E                    ; EE92
    BNE LEE98                   ; EE94
    LDA #$00                    ; EE96
LEE98:
    STA MapTileRow              ; EE98
    AND #$01                    ; EE9A
    BNE LEEAC                   ; EE9C
    INC MapMetaRow              ; EE9E
    LDA MapMetaRow              ; EEA0
    CMP #$10                    ; EEA2
    BCC LEEAC                   ; EEA4
    LDA #$00                    ; EEA6
    STA MapMetaRow              ; EEA8
    INC MapScreenRow            ; EEAA
LEEAC:
    DEC HitHalfWidth            ; EEAC
    BNE LEE6E                   ; EEAE
    LDA MapScrollRequest        ; EEB0
    ORA #$20                    ; EEB2
    STA MapScrollRequest        ; EEB4
    LDA MapTileCol              ; EEB6
    STA MapColPpuAddr           ; EEB8
    LDA #$20                    ; EEBA
    STA MapColPpuAddr+1         ; EEBC
    LDA #$23                    ; EEBE
    STA $01                     ; EEC0
    LDA MapTileCol              ; EEC2
    LSR A                       ; EEC4
    LSR A                       ; EEC5
    CLC                         ; EEC6
    ADC #$C0                    ; EEC7
    STA $00                     ; EEC9
    LDA #$08                    ; EECB
    STA $0F                     ; EECD
    LDA MapTileCol              ; EECF
    LSR A                       ; EED1
    LSR A                       ; EED2
    TAY                         ; EED3
    LDX VramQueueWrite          ; EED4
LEED6:
    LDA $01                     ; EED6
    STA VramQueue,X             ; EED8
    INX                         ; EEDB
    LDA $00                     ; EEDC
    STA VramQueue,X             ; EEDE
    INX                         ; EEE1
    LDA #$00                    ; EEE2
    STA VramQueue,X             ; EEE4
    INX                         ; EEE7
    LDA AttrTableCopy,Y         ; EEE8
    STA VramQueue,X             ; EEEB
    INX                         ; EEEE
    LDA $00                     ; EEEF
    CLC                         ; EEF1
    ADC #$08                    ; EEF2
    STA $00                     ; EEF4
    TYA                         ; EEF6
    CLC                         ; EEF7
    ADC #$08                    ; EEF8
    TAY                         ; EEFA
    DEC $0F                     ; EEFB
    BNE LEED6                   ; EEFD
    STX VramQueueWrite          ; EEFF
    RTS                         ; EF01
MapRowOffset:
    LDA MapScreenRow            ; EF02
    STA $00                     ; EF04
    LDA MapWidth                ; EF06
    ASL A                       ; EF08
    STA $01                     ; EF09
    JSR Multiply8x8             ; EF0B
    LDA MapScreenRow            ; EF0E
    STA $03                     ; EF10
    RTS                         ; EF12
MapScreenIndex:
    LDA $02                     ; EF13
    STA ScreenOffset            ; EF15
    LDA MapScreenRow            ; EF17
    CMP $03                     ; EF19
    BEQ MapScreenIndexAddX      ; EF1B
    BCC LEF2D                   ; EF1D
    LDA ScreenOffset            ; EF1F
    CLC                         ; EF21
    ADC MapWidth                ; EF22
    CLC                         ; EF24
    ADC MapWidth                ; EF25
    STA ScreenOffset            ; EF27
    JSR MapScreenIndexAddX      ; EF29
    RTS                         ; EF2C
LEF2D:
    LDA ScreenOffset            ; EF2D
    SEC                         ; EF2F
    SBC MapWidth                ; EF30
    SEC                         ; EF32
    SBC MapWidth                ; EF33
    STA ScreenOffset            ; EF35
    JSR MapScreenIndexAddX      ; EF37
    RTS                         ; EF3A
MapScreenIndexAddX:
    LDA MapScreenCol            ; EF3B
    ASL A                       ; EF3D
    CLC                         ; EF3E
    ADC ScreenOffset            ; EF3F
    STA ScreenOffset            ; EF41
    RTS                         ; EF43
MapMetatileOffset:
    LDA MapMetaRow              ; EF44
    ASL A                       ; EF46
    ASL A                       ; EF47
    ASL A                       ; EF48
    ASL A                       ; EF49
    CLC                         ; EF4A
    ADC MapMetaCol              ; EF4B
    STA CurObjSlot              ; EF4D
    RTS                         ; EF4F
GetMapMetatile:
    LDA ScreenOffset            ; EF50
    TAY                         ; EF52
    LDA (MapScreenTable),Y      ; EF53
    STA $04                     ; EF55
    INY                         ; EF57
    LDA (MapScreenTable),Y      ; EF58
    STA $05                     ; EF5A
    LDY CurObjSlot              ; EF5C
    LDA ($04),Y                 ; EF5E
    STA $04                     ; EF60
    STA $00                     ; EF62
    LDA #$00                    ; EF64
    STA $05                     ; EF66
    STA $01                     ; EF68
    ASL $04                     ; EF6A
    ROL $05                     ; EF6C
    ASL $04                     ; EF6E
    ROL $05                     ; EF70
    LDA $04                     ; EF72
    CLC                         ; EF74
    ADC $00                     ; EF75
    STA $04                     ; EF77
    LDA $05                     ; EF79
    ADC $01                     ; EF7B
    STA $05                     ; EF7D
    LDA $04                     ; EF7F
    CLC                         ; EF81
    ADC MapMetatileTable        ; EF82
    STA $04                     ; EF84
    LDA $05                     ; EF86
    ADC MapMetatileTable+1      ; EF88
    STA $05                     ; EF8A
    LDA MapTileRow              ; EF8C
    AND #$01                    ; EF8E
    ASL A                       ; EF90
    TAY                         ; EF91
    LDA MapTileCol              ; EF92
    AND #$01                    ; EF94
    BEQ LEF99                   ; EF96
    INY                         ; EF98
LEF99:
    RTS                         ; EF99
; data region $2CEF9A-$2CEFA7 (unused): code: a map scroller routine: takes the metatile number at ($78)[$17] + $16, finds its 4-byte record from the word at $7C, and stores the record tile pair for the row/column parity of $68/$69 at $7C00 + $68*32 + $69 and +1; decodes cleanly to RTS at $F00D, the same bytes as at $CDEC in Quick Shot and at $EF9A in Matching Diamonds, Globs and Rainbows; no JSR/JMP or pointer to $EF9A in the module's banks (the bytes between are identified copies)
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $2CEFC6-$2CF00D (unused): rest of the routine at $EF9A: code: a map scroller routine: takes the metatile number at ($78)[$17] + $16, finds its 4-byte record from the word at $7C, and stores the record tile pair for the row/column parity of $68/$69 at $7C00 + $68*32 + $69 and +1; decodes cleanly to RTS at $F00D, the same bytes as at $CDEC in Quick Shot and at $EF9A in Matching Diamonds, Globs and Rainbows; no JSR/JMP or pointer to $EF9A in the module's banks
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60
; data region $2CF00E-$2CF01B (unused): code: start of the companion routine at $F00E (the same, but stores the tile and the one below it, record +Y and +Y+2, at +$00 and +$20; RTS at $F082), the same bytes as at $CE60 in Quick Shot; no JSR/JMP or pointer to $F00E in the module's banks
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $2CF03A-$2CF082 (unused): code: rest of the companion routine at $F00E (stores the tile and the one below it at +$00 and +$20), ends RTS at $F082, the same bytes as at $CE60 in Quick Shot; no JSR/JMP or pointer to $F00E in the module's banks
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
    LDA MapScrollRequest        ; F083
    CMP #$00                    ; F085
    BEQ LF0EC                   ; F087
    CMP #$FF                    ; F089
    BEQ LF0EC                   ; F08B
    CMP #$80                    ; F08D
    BNE LF0EC                   ; F08F
    LDA MapBlockBank            ; F091
    STA Addr8000Bank            ; F093
    JSR MapRom8000              ; F095
    JSR UpdateScreenScrollFlags ; F098
    JSR LimitMapScrollX         ; F09B
    JSR LimitMapScrollX_2       ; F09E
    JSR ApplyMapScroll          ; F0A1
    LDA MapBank                 ; F0A4
    STA Addr8000Bank            ; F0A6
    JSR MapRom8000              ; F0A8
    JSR DrawMapEdgeRight        ; F0AB
    JSR DrawMapEdgeLeft         ; F0AE
    JSR DrawMapEdgeBottom       ; F0B1
    JSR DrawMapEdgeTop          ; F0B4
    JSR MoveMapCamera           ; F0B7
    LDA #$00                    ; F0BA
    STA $01                     ; F0BC
    LDA MapSpeedY               ; F0BE
    BPL LF0C6                   ; F0C0
    LDA #$FF                    ; F0C2
    STA $01                     ; F0C4
LF0C6:
    LDA CameraY                 ; F0C6
    CLC                         ; F0C8
    ADC MapSpeedY               ; F0C9
    STA CameraY                 ; F0CB
    LDA CameraY+1               ; F0CD
    ADC $01                     ; F0CF
    STA CameraY+1               ; F0D1
    LDA #$00                    ; F0D3
    STA $01                     ; F0D5
    LDA MapSpeedX               ; F0D7
    BPL LF0DF                   ; F0D9
    LDA #$FF                    ; F0DB
    STA $01                     ; F0DD
LF0DF:
    LDA CameraX                 ; F0DF
    CLC                         ; F0E1
    ADC MapSpeedX               ; F0E2
    STA CameraX                 ; F0E4
    LDA CameraX+1               ; F0E6
    ADC $01                     ; F0E8
    STA CameraX+1               ; F0EA
LF0EC:
    RTS                         ; F0EC
ApplyMapScroll:
    LDA MapScrollFlags          ; F0ED
    AND #$01                    ; F0EF
    BEQ LF10D                   ; F0F1
    LDA MapSpeedX               ; F0F3
    CMP #$80                    ; F0F5
    BCS LF10D                   ; F0F7
    LDA ScrollX                 ; F0F9
    CLC                         ; F0FB
    ADC MapSpeedX               ; F0FC
    STA ScrollX                 ; F0FE
    LSR A                       ; F100
    LSR A                       ; F101
    LSR A                       ; F102
    CMP CamTileCol              ; F103
    BEQ LF10D                   ; F105
    LDA MapScrollRequest        ; F107
    ORA #$01                    ; F109
    STA MapScrollRequest        ; F10B
LF10D:
    LDA MapScrollFlags          ; F10D
    AND #$02                    ; F10F
    BEQ LF12D                   ; F111
    LDA MapSpeedX               ; F113
    CMP #$80                    ; F115
    BCC LF12D                   ; F117
    LDA ScrollX                 ; F119
    CLC                         ; F11B
    ADC MapSpeedX               ; F11C
    STA ScrollX                 ; F11E
    LSR A                       ; F120
    LSR A                       ; F121
    LSR A                       ; F122
    CMP CamTileCol              ; F123
    BEQ LF12D                   ; F125
    LDA MapScrollRequest        ; F127
    ORA #$02                    ; F129
    STA MapScrollRequest        ; F12B
LF12D:
    LDA MapScrollFlags          ; F12D
    AND #$04                    ; F12F
    BEQ LF153                   ; F131
    LDA MapSpeedY               ; F133
    CMP #$80                    ; F135
    BCS LF153                   ; F137
    LDA ScrollY                 ; F139
    CLC                         ; F13B
    ADC MapSpeedY               ; F13C
    CMP #$F0                    ; F13E
    BCC LF144                   ; F140
    LDA #$00                    ; F142
LF144:
    STA ScrollY                 ; F144
    LSR A                       ; F146
    LSR A                       ; F147
    LSR A                       ; F148
    CMP CamTileRow              ; F149
    BEQ LF153                   ; F14B
    LDA MapScrollRequest        ; F14D
    ORA #$04                    ; F14F
    STA MapScrollRequest        ; F151
LF153:
    LDA MapScrollFlags          ; F153
    AND #$08                    ; F155
    BEQ LF178                   ; F157
    LDA MapSpeedY               ; F159
    CMP #$80                    ; F15B
    BCC LF178                   ; F15D
    LDA ScrollY                 ; F15F
    CLC                         ; F161
    ADC MapSpeedY               ; F162
    BCS LF169                   ; F164
    SEC                         ; F166
    SBC #$10                    ; F167
LF169:
    STA ScrollY                 ; F169
    LSR A                       ; F16B
    LSR A                       ; F16C
    LSR A                       ; F16D
    CMP CamTileRow              ; F16E
    BEQ LF178                   ; F170
    LDA MapScrollRequest        ; F172
    ORA #$08                    ; F174
    STA MapScrollRequest        ; F176
LF178:
    RTS                         ; F178
MoveMapCamera:
    LDA MapScrollRequest        ; F179
    AND #$01                    ; F17B
    BEQ LF1A9                   ; F17D
    INC CamTileCol              ; F17F
    LDA CamTileCol              ; F181
    AND #$1F                    ; F183
    STA CamTileCol              ; F185
    AND #$01                    ; F187
    BNE LF1A9                   ; F189
    INC CamMetaCol              ; F18B
    LDA CamMetaCol              ; F18D
    CMP #$10                    ; F18F
    BCC LF1A9                   ; F191
    LDA #$00                    ; F193
    STA CamMetaCol              ; F195
    INC CamScreenCol            ; F197
    LDA MapWrap                 ; F199
    AND #$40                    ; F19B
    BEQ LF1A9                   ; F19D
    LDA CamScreenCol            ; F19F
    CMP MapWidth                ; F1A1
    BNE LF1A9                   ; F1A3
    LDA #$00                    ; F1A5
    STA CamScreenCol            ; F1A7
LF1A9:
    LDA MapScrollRequest        ; F1A9
    AND #$02                    ; F1AB
    BEQ LF1DC                   ; F1AD
    DEC CamTileCol              ; F1AF
    LDA CamTileCol              ; F1B1
    AND #$1F                    ; F1B3
    STA CamTileCol              ; F1B5
    AND #$01                    ; F1B7
    BEQ LF1DC                   ; F1B9
    DEC CamMetaCol              ; F1BB
    LDA CamMetaCol              ; F1BD
    CMP #$FF                    ; F1BF
    BCC LF1DC                   ; F1C1
    LDA #$0F                    ; F1C3
    STA CamMetaCol              ; F1C5
    DEC CamScreenCol            ; F1C7
    LDA MapWrap                 ; F1C9
    AND #$40                    ; F1CB
    BEQ LF1DC                   ; F1CD
    LDA CamScreenCol            ; F1CF
    CMP #$FF                    ; F1D1
    BNE LF1DC                   ; F1D3
    LDA MapWidth                ; F1D5
    SEC                         ; F1D7
    SBC #$01                    ; F1D8
    STA CamScreenCol            ; F1DA
LF1DC:
    LDA MapScrollRequest        ; F1DC
    AND #$04                    ; F1DE
    BEQ LF210                   ; F1E0
    INC CamTileRow              ; F1E2
    LDA CamTileRow              ; F1E4
    CMP #$1E                    ; F1E6
    BNE LF1EC                   ; F1E8
    LDA #$00                    ; F1EA
LF1EC:
    STA CamTileRow              ; F1EC
    AND #$01                    ; F1EE
    BNE LF210                   ; F1F0
    INC CamMetaRow              ; F1F2
    LDA CamMetaRow              ; F1F4
    CMP #$10                    ; F1F6
    BCC LF210                   ; F1F8
    LDA #$00                    ; F1FA
    STA CamMetaRow              ; F1FC
    INC CamScreenRow            ; F1FE
    LDA MapWrap                 ; F200
    AND #$80                    ; F202
    BEQ LF210                   ; F204
    LDA CamScreenRow            ; F206
    CMP MapHeight               ; F208
    BNE LF210                   ; F20A
    LDA #$00                    ; F20C
    STA CamScreenRow            ; F20E
LF210:
    LDA MapScrollRequest        ; F210
    AND #$08                    ; F212
    BEQ LF247                   ; F214
    DEC CamTileRow              ; F216
    LDA CamTileRow              ; F218
    CMP #$FF                    ; F21A
    BNE LF220                   ; F21C
    LDA #$1D                    ; F21E
LF220:
    STA CamTileRow              ; F220
    AND #$01                    ; F222
    BEQ LF247                   ; F224
    DEC CamMetaRow              ; F226
    LDA CamMetaRow              ; F228
    CMP #$FF                    ; F22A
    BCC LF247                   ; F22C
    LDA #$0F                    ; F22E
    STA CamMetaRow              ; F230
    DEC CamScreenRow            ; F232
    LDA MapWrap                 ; F234
    AND #$80                    ; F236
    BEQ LF247                   ; F238
    LDA CamScreenRow            ; F23A
    CMP #$FF                    ; F23C
    BNE LF247                   ; F23E
    LDA MapHeight               ; F240
    SEC                         ; F242
    SBC #$01                    ; F243
    STA CamScreenRow            ; F245
LF247:
    RTS                         ; F247
DrawMapEdgeRight:
    LDA MapScrollRequest        ; F248
    AND #$01                    ; F24A
    BEQ LF286                   ; F24C
    LDA CamScreenRow            ; F24E
    STA MapScreenRow            ; F250
    LDA CamScreenCol            ; F252
    STA MapScreenCol            ; F254
    LDA CamMetaRow              ; F256
    STA MapMetaRow              ; F258
    LDA CamMetaCol              ; F25A
    CLC                         ; F25C
    ADC #$10                    ; F25D
    CMP #$10                    ; F25F
    BCC LF274                   ; F261
    INC MapScreenCol            ; F263
    PHA                         ; F265
    LDA MapScreenCol            ; F266
    CMP MapWidth                ; F268
    BNE LF270                   ; F26A
    LDA #$00                    ; F26C
    STA MapScreenCol            ; F26E
LF270:
    PLA                         ; F270
    SEC                         ; F271
    SBC #$10                    ; F272
LF274:
    STA MapMetaCol              ; F274
    LDA CamTileRow              ; F276
    STA MapTileRow              ; F278
    LDA CamTileCol              ; F27A
    CLC                         ; F27C
    ADC #$20                    ; F27D
    AND #$1F                    ; F27F
    STA MapTileCol              ; F281
    JSR BuildMapColumn          ; F283
LF286:
    RTS                         ; F286
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; F287
    AND #$02                    ; F289
    BEQ LF2A8                   ; F28B
    LDA CamScreenRow            ; F28D
    STA MapScreenRow            ; F28F
    LDA CamScreenCol            ; F291
    STA MapScreenCol            ; F293
    LDA CamMetaRow              ; F295
    STA MapMetaRow              ; F297
    LDA CamMetaCol              ; F299
    STA MapMetaCol              ; F29B
    LDA CamTileRow              ; F29D
    STA MapTileRow              ; F29F
    LDA CamTileCol              ; F2A1
    STA MapTileCol              ; F2A3
    JSR BuildMapColumn          ; F2A5
LF2A8:
    RTS                         ; F2A8
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; F2A9
    AND #$04                    ; F2AB
    BEQ LF2EC                   ; F2AD
    LDA CamScreenRow            ; F2AF
    STA MapScreenRow            ; F2B1
    LDA CamScreenCol            ; F2B3
    STA MapScreenCol            ; F2B5
    LDA CamMetaRow              ; F2B7
    CLC                         ; F2B9
    ADC #$0F                    ; F2BA
    CMP #$10                    ; F2BC
    BCC LF2D1                   ; F2BE
    INC MapScreenRow            ; F2C0
    PHA                         ; F2C2
    LDA MapScreenRow            ; F2C3
    CMP MapHeight               ; F2C5
    BNE LF2CD                   ; F2C7
    LDA #$00                    ; F2C9
    STA MapScreenRow            ; F2CB
LF2CD:
    PLA                         ; F2CD
    SEC                         ; F2CE
    SBC #$10                    ; F2CF
LF2D1:
    STA MapMetaRow              ; F2D1
    LDA CamMetaCol              ; F2D3
    STA MapMetaCol              ; F2D5
    LDA CamTileRow              ; F2D7
    CLC                         ; F2D9
    ADC #$1E                    ; F2DA
    CMP #$1E                    ; F2DC
    BCC LF2E3                   ; F2DE
    SEC                         ; F2E0
    SBC #$1E                    ; F2E1
LF2E3:
    STA MapTileRow              ; F2E3
    LDA CamTileCol              ; F2E5
    STA MapTileCol              ; F2E7
    JSR BuildMapRow             ; F2E9
LF2EC:
    RTS                         ; F2EC
DrawMapEdgeTop:
    LDA MapScrollRequest        ; F2ED
    AND #$08                    ; F2EF
    BEQ LF30E                   ; F2F1
    LDA CamScreenRow            ; F2F3
    STA MapScreenRow            ; F2F5
    LDA CamScreenCol            ; F2F7
    STA MapScreenCol            ; F2F9
    LDA CamMetaRow              ; F2FB
    STA MapMetaRow              ; F2FD
    LDA CamMetaCol              ; F2FF
    STA MapMetaCol              ; F301
    LDA CamTileRow              ; F303
    STA MapTileRow              ; F305
    LDA CamTileCol              ; F307
    STA MapTileCol              ; F309
    JSR BuildMapRow             ; F30B
LF30E:
    RTS                         ; F30E
LimitMapScrollX:
    LDA MapWrap                 ; F30F
    AND #$40                    ; F311
    BNE LF352                   ; F313
    LDA MapSpeedX               ; F315
    CMP #$80                    ; F317
    BCS LF334                   ; F319
    LDA #$10                    ; F31B
    STA $0F                     ; F31D
    JSR CheckMapRightEdge       ; F31F
    BCC LF334                   ; F322
    LDA ScrollX                 ; F324
    AND #$0F                    ; F326
    BEQ LF330                   ; F328
    LDA MapScrollFlags          ; F32A
    AND #$01                    ; F32C
    BNE LF334                   ; F32E
LF330:
    LDA #$00                    ; F330
    STA MapSpeedX               ; F332
LF334:
    LDA MapSpeedX               ; F334
    CMP #$80                    ; F336
    BCC LF352                   ; F338
    LDA CamScreenCol            ; F33A
    BNE LF352                   ; F33C
    LDA CamMetaCol              ; F33E
    BNE LF352                   ; F340
    LDA ScrollX                 ; F342
    AND #$0F                    ; F344
    BEQ LF34E                   ; F346
    LDA MapScrollFlags          ; F348
    AND #$02                    ; F34A
    BNE LF352                   ; F34C
LF34E:
    LDA #$00                    ; F34E
    STA MapSpeedX               ; F350
LF352:
    LDA MapWrap                 ; F352
    AND #$80                    ; F354
    BNE LF395                   ; F356
    LDA MapSpeedY               ; F358
    CMP #$80                    ; F35A
    BCS LF377                   ; F35C
    LDA #$0F                    ; F35E
    STA $0F                     ; F360
    JSR CheckMapBottomEdge      ; F362
    BCC LF377                   ; F365
    LDA ScrollY                 ; F367
    AND #$0F                    ; F369
    BEQ LF373                   ; F36B
    LDA MapScrollFlags          ; F36D
    AND #$04                    ; F36F
    BNE LF377                   ; F371
LF373:
    LDA #$00                    ; F373
    STA MapSpeedY               ; F375
LF377:
    LDA MapSpeedY               ; F377
    CMP #$80                    ; F379
    BCC LF395                   ; F37B
    LDA CamScreenRow            ; F37D
    BNE LF395                   ; F37F
    LDA CamMetaRow              ; F381
    BNE LF395                   ; F383
    LDA ScrollY                 ; F385
    AND #$0F                    ; F387
    BEQ LF391                   ; F389
    LDA MapScrollFlags          ; F38B
    AND #$08                    ; F38D
    BNE LF395                   ; F38F
LF391:
    LDA #$00                    ; F391
    STA MapSpeedY               ; F393
LF395:
    RTS                         ; F395
GetMapScreenInfo:
    LDA MapScreenRow            ; F396
    STA $00                     ; F398
    LDA MapWidth                ; F39A
    STA $01                     ; F39C
    JSR Multiply8x8             ; F39E
    LDA $02                     ; F3A1
    CLC                         ; F3A3
    ADC MapScreenCol            ; F3A4
    TAY                         ; F3A6
    LDA (MapScreenInfoTable),Y  ; F3A7
    RTS                         ; F3A9
LimitMapScrollX_2:
    LDA MapWrap                 ; F3AA
    AND #$40                    ; F3AC
    BNE LF41F                   ; F3AE
    LDA MapSpeedX               ; F3B0
    CMP #$80                    ; F3B2
    BCS LF3E9                   ; F3B4
    LDA MapTileCol              ; F3B6
    AND #$01                    ; F3B8
    BEQ LF3E9                   ; F3BA
    LDA ScrollX                 ; F3BC
    CLC                         ; F3BE
    ADC MapSpeedX               ; F3BF
    LSR A                       ; F3C1
    LSR A                       ; F3C2
    LSR A                       ; F3C3
    CMP MapTileCol              ; F3C4
    BEQ LF3E9                   ; F3C6
    LDA #$11                    ; F3C8
    STA $0F                     ; F3CA
    JSR CheckMapRightEdge       ; F3CC
    BCS LF3E0                   ; F3CF
    LDA MapMetaCol              ; F3D1
    CMP #$0F                    ; F3D3
    BCC LF3E9                   ; F3D5
    INC MapScreenCol            ; F3D7
    JSR GetMapScreenInfo        ; F3D9
    AND #$01                    ; F3DC
    BNE LF3E9                   ; F3DE
LF3E0:
    LDA #$08                    ; F3E0
    SEC                         ; F3E2
    SBC ScrollX                 ; F3E3
    AND #$07                    ; F3E5
    STA MapSpeedX               ; F3E7
LF3E9:
    LDA MapSpeedX               ; F3E9
    CMP #$80                    ; F3EB
    BCC LF41F                   ; F3ED
    LDA MapTileCol              ; F3EF
    AND #$01                    ; F3F1
    BNE LF41F                   ; F3F3
    LDA ScrollX                 ; F3F5
    CLC                         ; F3F7
    ADC MapSpeedX               ; F3F8
    LSR A                       ; F3FA
    LSR A                       ; F3FB
    LSR A                       ; F3FC
    CMP MapTileCol              ; F3FD
    BEQ LF41F                   ; F3FF
    LDA MapScreenCol            ; F401
    ORA MapMetaCol              ; F403
    BEQ LF414                   ; F405
    LDA MapMetaCol              ; F407
    BNE LF41F                   ; F409
    DEC MapScreenCol            ; F40B
    JSR GetMapScreenInfo        ; F40D
    AND #$02                    ; F410
    BNE LF41F                   ; F412
LF414:
    LDA ScrollX                 ; F414
    AND #$07                    ; F416
    EOR #$FF                    ; F418
    CLC                         ; F41A
    ADC #$01                    ; F41B
    STA MapSpeedX               ; F41D
LF41F:
    LDA MapWrap                 ; F41F
    AND #$80                    ; F421
    BNE LF494                   ; F423
    LDA MapSpeedY               ; F425
    CMP #$80                    ; F427
    BCS LF45E                   ; F429
    LDA MapTileRow              ; F42B
    AND #$01                    ; F42D
    BEQ LF45E                   ; F42F
    LDA ScrollY                 ; F431
    CLC                         ; F433
    ADC MapSpeedY               ; F434
    LSR A                       ; F436
    LSR A                       ; F437
    LSR A                       ; F438
    CMP MapTileRow              ; F439
    BEQ LF45E                   ; F43B
    LDA #$10                    ; F43D
    STA $0F                     ; F43F
    JSR CheckMapBottomEdge      ; F441
    BCS LF455                   ; F444
    LDA MapMetaRow              ; F446
    CMP #$0E                    ; F448
    BCC LF45E                   ; F44A
    INC MapScreenRow            ; F44C
    JSR GetMapScreenInfo        ; F44E
    AND #$04                    ; F451
    BNE LF45E                   ; F453
LF455:
    LDA #$08                    ; F455
    SEC                         ; F457
    SBC ScrollY                 ; F458
    AND #$07                    ; F45A
    STA MapSpeedY               ; F45C
LF45E:
    LDA MapSpeedY               ; F45E
    CMP #$80                    ; F460
    BCC LF494                   ; F462
    LDA MapTileRow              ; F464
    AND #$01                    ; F466
    BNE LF494                   ; F468
    LDA ScrollY                 ; F46A
    CLC                         ; F46C
    ADC MapSpeedY               ; F46D
    LSR A                       ; F46F
    LSR A                       ; F470
    LSR A                       ; F471
    CMP MapTileRow              ; F472
    BEQ LF494                   ; F474
    LDA MapScreenRow            ; F476
    ORA MapMetaRow              ; F478
    BEQ LF489                   ; F47A
    LDA MapMetaRow              ; F47C
    BNE LF494                   ; F47E
    DEC MapScreenRow            ; F480
    JSR GetMapScreenInfo        ; F482
    AND #$08                    ; F485
    BNE LF494                   ; F487
LF489:
    LDA ScrollY                 ; F489
    AND #$07                    ; F48B
    EOR #$FF                    ; F48D
    CLC                         ; F48F
    ADC #$01                    ; F490
    STA MapSpeedY               ; F492
LF494:
    RTS                         ; F494
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; F495
    STA MapScreenRow            ; F497
    LDA CamScreenCol            ; F499
    STA MapScreenCol            ; F49B
    LDA CamMetaRow              ; F49D
    STA MapMetaRow              ; F49F
    LDA CamMetaCol              ; F4A1
    STA MapMetaCol              ; F4A3
    LDA CamTileRow              ; F4A5
    STA MapTileRow              ; F4A7
    LDA CamTileCol              ; F4A9
    STA MapTileCol              ; F4AB
    LDA MapScrollFlags          ; F4AD
    AND #$80                    ; F4AF
    BNE LF4F1                   ; F4B1
    LDA MapMetaRow              ; F4B3
    BNE LF4D2                   ; F4B5
    LDA MapTileRow              ; F4B7
    AND #$01                    ; F4B9
    BNE LF4D2                   ; F4BB
    LDA ScrollY                 ; F4BD
    AND #$07                    ; F4BF
    BNE LF4D2                   ; F4C1
    LDA MapScrollFlags          ; F4C3
    AND #$03                    ; F4C5
    STA MapScrollFlags          ; F4C7
    JSR GetMapScreenInfo        ; F4C9
    AND #$0C                    ; F4CC
    ORA MapScrollFlags          ; F4CE
    STA MapScrollFlags          ; F4D0
LF4D2:
    LDA MapMetaCol              ; F4D2
    BNE LF4F1                   ; F4D4
    LDA MapTileCol              ; F4D6
    AND #$01                    ; F4D8
    BNE LF4F1                   ; F4DA
    LDA ScrollX                 ; F4DC
    AND #$07                    ; F4DE
    BNE LF4F1                   ; F4E0
    LDA MapScrollFlags          ; F4E2
    AND #$0C                    ; F4E4
    STA MapScrollFlags          ; F4E6
    JSR GetMapScreenInfo        ; F4E8
    AND #$03                    ; F4EB
    ORA MapScrollFlags          ; F4ED
    STA MapScrollFlags          ; F4EF
LF4F1:
    RTS                         ; F4F1
CheckMapRightEdge:
    LDA CamScreenCol            ; F4F2
    STA $00                     ; F4F4
    LDA #$00                    ; F4F6
    STA $01                     ; F4F8
    ASL $00                     ; F4FA
    ROL $01                     ; F4FC
    ASL $00                     ; F4FE
    ROL $01                     ; F500
    ASL $00                     ; F502
    ROL $01                     ; F504
    ASL $00                     ; F506
    ROL $01                     ; F508
    LDA $00                     ; F50A
    CLC                         ; F50C
    ADC CamMetaCol              ; F50D
    STA $00                     ; F50F
    LDA $01                     ; F511
    ADC #$00                    ; F513
    STA $01                     ; F515
    LDA $00                     ; F517
    CLC                         ; F519
    ADC $0F                     ; F51A
    STA $00                     ; F51C
    LDA $01                     ; F51E
    ADC #$00                    ; F520
    STA $01                     ; F522
    LDA $00                     ; F524
    SEC                         ; F526
    SBC MapRightLimit           ; F527
    LDA $01                     ; F529
    SBC MapRightLimit+1         ; F52B
    RTS                         ; F52D
CheckMapBottomEdge:
    LDA CamScreenRow            ; F52E
    STA $00                     ; F530
    LDA #$00                    ; F532
    STA $01                     ; F534
    ASL $00                     ; F536
    ROL $01                     ; F538
    ASL $00                     ; F53A
    ROL $01                     ; F53C
    ASL $00                     ; F53E
    ROL $01                     ; F540
    ASL $00                     ; F542
    ROL $01                     ; F544
    LDA $00                     ; F546
    CLC                         ; F548
    ADC CamMetaRow              ; F549
    STA $00                     ; F54B
    LDA $01                     ; F54D
    ADC #$00                    ; F54F
    STA $01                     ; F551
    LDA $00                     ; F553
    CLC                         ; F555
    ADC $0F                     ; F556
    STA $00                     ; F558
    LDA $01                     ; F55A
    ADC #$00                    ; F55C
    STA $01                     ; F55E
    LDA $00                     ; F560
    SEC                         ; F562
    SBC MapBottomLimit          ; F563
    LDA $01                     ; F565
    SBC MapBottomLimit+1        ; F567
    RTS                         ; F569
SetMetatileAttribute:
    LDA MapTileRow              ; F56A
    AND #$1C                    ; F56C
    ASL A                       ; F56E
    ASL A                       ; F56F
    ASL A                       ; F570
    ORA MapTileCol              ; F571
    LSR A                       ; F573
    LSR A                       ; F574
    TAX                         ; F575
    LDA MapTileCol              ; F576
    AND #$02                    ; F578
    LSR A                       ; F57A
    LSR A                       ; F57B
    PHP                         ; F57C
    LDA MapTileRow              ; F57D
    AND #$02                    ; F57F
    LSR A                       ; F581
    PLP                         ; F582
    ROL A                       ; F583
    ASL A                       ; F584
    ASL A                       ; F585
    LDY #$04                    ; F586
    CLC                         ; F588
    ADC ($04),Y                 ; F589
    TAY                         ; F58B
    LDA AttrTableCopy,X         ; F58C
    AND LF5D8,Y                 ; F58F
    ORA LF5C8,Y                 ; F592
    STA AttrTableCopy,X         ; F595
    RTS                         ; F598
SetMetatileAttribute_2:
    LDA MapTileRow              ; F599
    AND #$1C                    ; F59B
    ASL A                       ; F59D
    ASL A                       ; F59E
    ASL A                       ; F59F
    ORA MapTileCol              ; F5A0
    LSR A                       ; F5A2
    LSR A                       ; F5A3
    TAX                         ; F5A4
    LDA MapTileCol              ; F5A5
    AND #$02                    ; F5A7
    LSR A                       ; F5A9
    LSR A                       ; F5AA
    PHP                         ; F5AB
    LDA MapTileRow              ; F5AC
    AND #$02                    ; F5AE
    LSR A                       ; F5B0
    PLP                         ; F5B1
    ROL A                       ; F5B2
    ASL A                       ; F5B3
    ASL A                       ; F5B4
    LDY #$04                    ; F5B5
    CLC                         ; F5B7
    ADC ($04),Y                 ; F5B8
    TAY                         ; F5BA
    LDA AttrTableCopy,X         ; F5BB
    AND LF5D8,Y                 ; F5BE
    ORA LF5C8,Y                 ; F5C1
    STA AttrTableCopy,X         ; F5C4
    RTS                         ; F5C7
LF5C8:
; data region $2CF5C8-$2CF5D7 (table): attribute ORA mask table, 16 entries, read by ORA $F5C8,Y at $F592 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF5D8:
; data region $2CF5D8-$2CF5E7 (table): attribute AND mask table, 16 entries, read by AND $F5D8,Y at $F58F with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
    LDA Addr8000Bank            ; F5E8
    PHA                         ; F5EA
    LDA MapBlockBank            ; F5EB
    STA Addr8000Bank            ; F5ED
    JSR MapRom8000              ; F5EF
    LDA HitCenterY+1            ; F5F2
    STA $00                     ; F5F4
    LDA MapWidth                ; F5F6
    STA $01                     ; F5F8
    JSR Multiply8x8             ; F5FA
    LDA $02                     ; F5FD
    CLC                         ; F5FF
    ADC HitCenterX+1            ; F600
    ASL A                       ; F602
    TAY                         ; F603
    LDA (MapHeaderWord78),Y     ; F604
    STA $04                     ; F606
    INY                         ; F608
    LDA (MapHeaderWord78),Y     ; F609
    STA $05                     ; F60B
    LDA HitCenterY              ; F60D
    AND #$F0                    ; F60F
    STA $0F                     ; F611
    LDA HitCenterX              ; F613
    LSR A                       ; F615
    LSR A                       ; F616
    LSR A                       ; F617
    LSR A                       ; F618
    CLC                         ; F619
    ADC $0F                     ; F61A
    TAY                         ; F61C
    LDA ($04),Y                 ; F61D
    STA $04                     ; F61F
    LDA #$00                    ; F621
    STA $05                     ; F623
    ASL $04                     ; F625
    ROL $05                     ; F627
    ASL $04                     ; F629
    ROL $05                     ; F62B
    LDA $04                     ; F62D
    CLC                         ; F62F
    ADC MapHeaderWord7C         ; F630
    STA $04                     ; F632
    LDA $05                     ; F634
    ADC MapHeaderWord7C+1       ; F636
    STA $05                     ; F638
    LDA HitCenterY              ; F63A
    AND #$08                    ; F63C
    LSR A                       ; F63E
    LSR A                       ; F63F
    STA $0F                     ; F640
    LDA HitCenterX              ; F642
    AND #$08                    ; F644
    LSR A                       ; F646
    LSR A                       ; F647
    LSR A                       ; F648
    CLC                         ; F649
    ADC $0F                     ; F64A
    TAY                         ; F64C
    LDA ($04),Y                 ; F64D
    TAY                         ; F64F
    PLA                         ; F650
    STA Addr8000Bank            ; F651
    JSR MapRom8000              ; F653
    TYA                         ; F656
    RTS                         ; F657
; data region $2CF658-$2CF65A (unused): bank 167 $F658-$F65A: the first two instructions of the kernel map routine at $F658: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in and return in A the metatile number at the position $12-$15 from the screen table ($72); PLA at $F690 restores the bank, RTS at $F697; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 160-167 gives $F658; $F65B, where the static decode starts, is no entry of its own (the PLA at $F690 takes what this PHA pushes); no recording runs it
    .byte $A5,$30,$48
    LDA MapBank                 ; F65B
    STA Addr8000Bank            ; F65D
    JSR MapRom8000              ; F65F
    LDA HitCenterY+1            ; F662
    STA $00                     ; F664
    LDA MapWidth                ; F666
    STA $01                     ; F668
    JSR Multiply8x8             ; F66A
    LDA $02                     ; F66D
    CLC                         ; F66F
    ADC HitCenterX+1            ; F670
    ASL A                       ; F672
    TAY                         ; F673
    LDA (MapScreenTable),Y      ; F674
    STA $04                     ; F676
    INY                         ; F678
    LDA (MapScreenTable),Y      ; F679
    STA $05                     ; F67B
    LDA HitCenterY              ; F67D
    AND #$F0                    ; F67F
    STA $0F                     ; F681
    LDA HitCenterX              ; F683
    LSR A                       ; F685
    LSR A                       ; F686
    LSR A                       ; F687
    LSR A                       ; F688
    CLC                         ; F689
    ADC $0F                     ; F68A
    TAY                         ; F68C
    LDA ($04),Y                 ; F68D
    TAY                         ; F68F
    PLA                         ; F690
    STA Addr8000Bank            ; F691
    JSR MapRom8000              ; F693
    TYA                         ; F696
    RTS                         ; F697
; data region $2CF698-$2CF69A (unused): bank 167 $F698-$F69A: the first two instructions of the kernel map routine at $F698: LDA $30 / PHA (keep the bank mapped at $8000), then map bank $81 in, take the screen's metatile at the position $12-$15 from the screen table ($72), multiply it by 5, add the metatile table pointer and return the byte for the quadrant in A; PLA at $F70F restores the bank, RTS at $F716; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 160-167 gives $F698; $F69B, where the static decode starts, is no entry of its own (the PLA at $F70F takes what this PHA pushes); no recording runs it
    .byte $A5,$30,$48
    LDA MapBank                 ; F69B
    STA Addr8000Bank            ; F69D
    JSR MapRom8000              ; F69F
    LDA HitCenterY+1            ; F6A2
    STA $00                     ; F6A4
    LDA MapWidth                ; F6A6
    STA $01                     ; F6A8
    JSR Multiply8x8             ; F6AA
    LDA $02                     ; F6AD
    CLC                         ; F6AF
    ADC HitCenterX+1            ; F6B0
    ASL A                       ; F6B2
    TAY                         ; F6B3
    LDA (MapScreenTable),Y      ; F6B4
    STA $04                     ; F6B6
    INY                         ; F6B8
    LDA (MapScreenTable),Y      ; F6B9
    STA $05                     ; F6BB
    LDA HitCenterY              ; F6BD
    AND #$F0                    ; F6BF
    STA $0F                     ; F6C1
    LDA HitCenterX              ; F6C3
    LSR A                       ; F6C5
    LSR A                       ; F6C6
    LSR A                       ; F6C7
    LSR A                       ; F6C8
    CLC                         ; F6C9
    ADC $0F                     ; F6CA
    TAY                         ; F6CC
    LDA ($04),Y                 ; F6CD
    STA $04                     ; F6CF
    STA $0F                     ; F6D1
    LDA #$00                    ; F6D3
    STA $05                     ; F6D5
    ASL $04                     ; F6D7
    ROL $05                     ; F6D9
    ASL $04                     ; F6DB
    ROL $05                     ; F6DD
    LDA $04                     ; F6DF
    CLC                         ; F6E1
    ADC $0F                     ; F6E2
    STA $04                     ; F6E4
    LDA $05                     ; F6E6
    ADC #$00                    ; F6E8
    STA $05                     ; F6EA
    LDA $04                     ; F6EC
    CLC                         ; F6EE
    ADC MapMetatileTable        ; F6EF
    STA $04                     ; F6F1
    LDA $05                     ; F6F3
    ADC MapMetatileTable+1      ; F6F5
    STA $05                     ; F6F7
    LDA HitCenterY              ; F6F9
    AND #$08                    ; F6FB
    LSR A                       ; F6FD
    LSR A                       ; F6FE
    STA $0F                     ; F6FF
    LDA HitCenterX              ; F701
    AND #$08                    ; F703
    LSR A                       ; F705
    LSR A                       ; F706
    LSR A                       ; F707
    CLC                         ; F708
    ADC $0F                     ; F709
    TAY                         ; F70B
    LDA ($04),Y                 ; F70C
    TAY                         ; F70E
    PLA                         ; F70F
    STA Addr8000Bank            ; F710
    JSR MapRom8000              ; F712
    TYA                         ; F715
    RTS                         ; F716
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; F717
    STA $0F                     ; F719
    LDA HitCenterY              ; F71B
    CLC                         ; F71D
    ADC ScrollY                 ; F71E
    SEC                         ; F720
    SBC CameraY                 ; F721
    LSR A                       ; F723
    LSR A                       ; F724
    LSR A                       ; F725
    STA HitCenterY              ; F726
    LDA HitCenterX              ; F728
    CLC                         ; F72A
    ADC ScrollX                 ; F72B
    SEC                         ; F72D
    SBC CameraX                 ; F72E
    LSR A                       ; F730
    LSR A                       ; F731
    LSR A                       ; F732
    STA HitCenterX              ; F733
    LDA #$00                    ; F735
    STA HitCenterY+1            ; F737
    ASL HitCenterY              ; F739
    ROL HitCenterY+1            ; F73B
    ASL HitCenterY              ; F73D
    ROL HitCenterY+1            ; F73F
    ASL HitCenterY              ; F741
    ROL HitCenterY+1            ; F743
    ASL HitCenterY              ; F745
    ROL HitCenterY+1            ; F747
    ASL HitCenterY              ; F749
    ROL HitCenterY+1            ; F74B
    LDA HitCenterY              ; F74D
    CLC                         ; F74F
    ADC HitCenterX              ; F750
    STA HitCenterY              ; F752
    LDA HitCenterY+1            ; F754
    CLC                         ; F756
    ADC #$20                    ; F757
    STA HitCenterY+1            ; F759
    LDX VramQueueWrite          ; F75B
    LDA HitCenterY+1            ; F75D
    STA VramQueue,X             ; F75F
    INX                         ; F762
    LDA HitCenterY              ; F763
    STA VramQueue,X             ; F765
    INX                         ; F768
    LDA #$00                    ; F769
    ORA #$40                    ; F76B
    STA VramQueue,X             ; F76D
    INX                         ; F770
    LDA $0F                     ; F771
    STA VramQueue,X             ; F773
    INX                         ; F776
    STX VramQueueWrite          ; F777
    .byte $60
DrawObjects:
    LDA NMIFlag                 ; F77A
    ORA #$20                    ; F77C
    STA NMIFlag                 ; F77E
    LDX #$00                    ; F780
    STX CurObjSlot              ; F782
LF784:
    LDX CurObjSlot              ; F784
    LDA $60B8,X                 ; F786
    AND #$C0                    ; F789
    BEQ LF7DA                   ; F78B
    LDA $6058,X                 ; F78D
    CMP #$FF                    ; F790
    BEQ LF7DA                   ; F792
    LDA $60C8,X                 ; F794
    AND #$80                    ; F797
    BNE LF7BB                   ; F799
    LDA $6020,X                 ; F79B
    SEC                         ; F79E
    SBC CameraY                 ; F79F
    STA $6048,X                 ; F7A1
    LDA $6028,X                 ; F7A4
    SBC CameraY+1               ; F7A7
    BNE LF7DA                   ; F7A9
    LDA $6038,X                 ; F7AB
    SEC                         ; F7AE
    SBC CameraX                 ; F7AF
    STA $6050,X                 ; F7B1
    LDA $6040,X                 ; F7B4
    SBC CameraX+1               ; F7B7
    BNE LF7DA                   ; F7B9
LF7BB:
    LDA $6048,X                 ; F7BB
    STA SpawnY                  ; F7BE
    LDA $6050,X                 ; F7C0
    STA SpawnX                  ; F7C3
    LDA $6060,X                 ; F7C5
    STA SpawnFlags              ; F7C8
    LDA $6160,X                 ; F7CA
    STA SpawnSpriteAttr         ; F7CD
    LDA $6158,X                 ; F7CF
    STA Addr8000Bank            ; F7D2
    JSR MapRom8000              ; F7D4
    JSR DrawObject              ; F7D7
LF7DA:
    LDX CurObjSlot              ; F7DA
    INX                         ; F7DC
    STX CurObjSlot              ; F7DD
    CPX #$08                    ; F7DF
    BNE LF784                   ; F7E1
    LDA NMIFlag                 ; F7E3
    AND #$DF                    ; F7E5
    STA NMIFlag                 ; F7E7
    RTS                         ; F7E9
DrawObject:
    LDA $6058,X                 ; F7EA
    ASL A                       ; F7ED
    TAY                         ; F7EE
    LDA $8001,Y                 ; F7EF
    STA $04                     ; F7F2
    LDA $8002,Y                 ; F7F4
    STA $05                     ; F7F7
    BCC LF805                   ; F7F9
    LDA $8101,Y                 ; F7FB
    STA $04                     ; F7FE
    LDA $8102,Y                 ; F800
    STA $05                     ; F803
LF805:
    LDA $60E8,X                 ; F805
    AND #$80                    ; F808
    BEQ LF81D                   ; F80A
    JSR SetObjectChrBanks       ; F80C
    JSR SetObjectPalettes       ; F80F
    JSR SetObjectHitbox         ; F812
    LDA $60E8,X                 ; F815
    AND #$7F                    ; F818
    STA $60E8,X                 ; F81A
LF81D:
    JSR DrawSpriteRecord        ; F81D
    RTS                         ; F820
SetObjectHitbox:
    LDY #$0A                    ; F821
    LDA ($04),Y                 ; F823
    STA $6130,X                 ; F825
    INY                         ; F828
    LDA ($04),Y                 ; F829
    STA $6138,X                 ; F82B
    INY                         ; F82E
    LDA ($04),Y                 ; F82F
    STA $6140,X                 ; F831
    INY                         ; F834
    LDA ($04),Y                 ; F835
    STA $6148,X                 ; F837
    INY                         ; F83A
    LDA ($04),Y                 ; F83B
    STA $61D0,X                 ; F83D
    INY                         ; F840
    LDA ($04),Y                 ; F841
    STA $61D8,X                 ; F843
    INY                         ; F846
    LDA ($04),Y                 ; F847
    STA $61E0,X                 ; F849
    INY                         ; F84C
    LDA ($04),Y                 ; F84D
    STA $61E8,X                 ; F84F
    RTS                         ; F852
SetObjectChrBanks:
    LDY #$00                    ; F853
    LDA ($04),Y                 ; F855
    STA $00                     ; F857
    INY                         ; F859
    LDA ($04),Y                 ; F85A
    STA $01                     ; F85C
SetSpriteChrBanks:
    LSR $01                     ; F85E
    ROR $00                     ; F860
    LSR $01                     ; F862
    ROR $00                     ; F864
    LSR $01                     ; F866
    ROR $00                     ; F868
    LSR $01                     ; F86A
    ROR $00                     ; F86C
    LSR $01                     ; F86E
    ROR $00                     ; F870
    LSR $01                     ; F872
    ROR $00                     ; F874
    LDA Reg2010_Shadow          ; F876
    AND #$08                    ; F878
    BEQ LF887                   ; F87A
    LDA LaunchChrBase           ; F87C
    ASL A                       ; F87E
    CLC                         ; F87F
    ADC #$02                    ; F880
    CLC                         ; F882
    ADC $00                     ; F883
    STA $00                     ; F885
LF887:
    LDA Reg2010_Shadow          ; F887
    AND #$08                    ; F889
    BNE LF89B                   ; F88B
    LDA LaunchChrBase           ; F88D
    ASL A                       ; F88F
    CLC                         ; F890
    ADC #$02                    ; F891
    ASL A                       ; F893
    ASL A                       ; F894
    ASL A                       ; F895
    CLC                         ; F896
    ADC $00                     ; F897
    STA $00                     ; F899
LF89B:
    LDA SpawnSpriteAttr         ; F89B
    AND #$07                    ; F89D
    STA $01                     ; F89F
    LDA SpawnSpriteAttr         ; F8A1
    AND #$F0                    ; F8A3
    LSR A                       ; F8A5
    LSR A                       ; F8A6
    LSR A                       ; F8A7
    LSR A                       ; F8A8
    LSR A                       ; F8A9
    LSR A                       ; F8AA
    TAY                         ; F8AB
LF8AC:
    LDA $00                     ; F8AC
    STA a:ChrBank1000,Y         ; F8AE
    INY                         ; F8B1
    TYA                         ; F8B2
    AND #$03                    ; F8B3
    TAY                         ; F8B5
    INC $00                     ; F8B6
    DEC $01                     ; F8B8
    BNE LF8AC                   ; F8BA
    RTS                         ; F8BC
SetObjectPalettes:
    LDX #$00                    ; F8BD
    LDY #$02                    ; F8BF
    STY $03                     ; F8C1
SetObjectPalettesNext:
    LDY $03                     ; F8C3
    LDA ($04),Y                 ; F8C5
    STA $00                     ; F8C7
    INY                         ; F8C9
    LDA ($04),Y                 ; F8CA
    STA $01                     ; F8CC
    INY                         ; F8CE
    STY $03                     ; F8CF
    LDA $00                     ; F8D1
    ORA $01                     ; F8D3
    BNE LF8DA                   ; F8D5
    JMP SetObjectPalettesLoop   ; F8D7
LF8DA:
    LDA $03                     ; F8DA
    SEC                         ; F8DC
    SBC #$04                    ; F8DD
    ASL A                       ; F8DF
    CLC                         ; F8E0
    ADC #$10                    ; F8E1
    TAX                         ; F8E3
    LDY #$00                    ; F8E4
    INY                         ; F8E6
    INX                         ; F8E7
    LDA ($00),Y                 ; F8E8
    INY                         ; F8EA
    STA PaletteBuffer,X         ; F8EB
    INX                         ; F8EE
    LDA ($00),Y                 ; F8EF
    INY                         ; F8F1
    STA PaletteBuffer,X         ; F8F2
    INX                         ; F8F5
    LDA ($00),Y                 ; F8F6
    INY                         ; F8F8
    STA PaletteBuffer,X         ; F8F9
    INX                         ; F8FC
    TXA                         ; F8FD
    SEC                         ; F8FE
    SBC #$04                    ; F8FF
    CLC                         ; F901
    ADC #$20                    ; F902
    TAX                         ; F904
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
    LDA ($00),Y                 ; F91A
    INY                         ; F91C
    STA PaletteBuffer,X         ; F91D
    INX                         ; F920
    TXA                         ; F921
    SEC                         ; F922
    SBC #$04                    ; F923
    CLC                         ; F925
    ADC #$20                    ; F926
    TAX                         ; F928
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
    LDA ($00),Y                 ; F93E
    INY                         ; F940
    STA PaletteBuffer,X         ; F941
    INX                         ; F944
    TXA                         ; F945
    SEC                         ; F946
    SBC #$04                    ; F947
    CLC                         ; F949
    ADC #$20                    ; F94A
    TAX                         ; F94C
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
    LDA ($00),Y                 ; F962
    INY                         ; F964
    STA PaletteBuffer,X         ; F965
    INX                         ; F968
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16 (same code as in other games)
    LDY $03                     ; F969
    CPY #$0A                    ; F96B
    BEQ LF972                   ; F96D
    JMP SetObjectPalettesNext   ; F96F
LF972:
    LDX CurObjSlot              ; F972
    RTS                         ; F974
DrawSpriteRecord:
    LDY #$13                    ; F975
    LDA ($04),Y                 ; F977
    STA $06                     ; F979
    INY                         ; F97B
LF97C:
    LDX OAMRotate               ; F97C
    LDA ($04),Y                 ; F97E
    CLC                         ; F980
    ADC SpawnY                  ; F981
    STA OAMBuffer,X             ; F983
    INY                         ; F986
    LDA ($04),Y                 ; F987
    CLC                         ; F989
    ADC SpawnX                  ; F98A
    STA OAMSprites+3,X          ; F98C
    INY                         ; F98F
    LDA SpawnSpriteAttr         ; F990
    AND #$F0                    ; F992
    CLC                         ; F994
    ADC ($04),Y                 ; F995
    STA OAMSprites+1,X          ; F997
    INY                         ; F99A
    LDA SpawnFlags              ; F99B
    AND #$21                    ; F99D
    EOR ($04),Y                 ; F99F
    STA OAMSprites+2,X          ; F9A1
    INY                         ; F9A4
    LDA SpawnX                  ; F9A5
    SEC                         ; F9A7
    SBC OAMSprites+3,X          ; F9A8
    BCS LF9AF                   ; F9AB
    EOR #$FF                    ; F9AD
LF9AF:
    CMP #$80                    ; F9AF
    BCC LF9B8                   ; F9B1
    LDA #$F4                    ; F9B3
    STA OAMBuffer,X             ; F9B5
LF9B8:
    LDA OAMRotate               ; F9B8
    CLC                         ; F9BA
    ADC #$C4                    ; F9BB
    STA OAMRotate               ; F9BD
    DEC $06                     ; F9BF
    BNE LF97C                   ; F9C1
    RTS                         ; F9C3
ClrACTFun:
    LDA #$F8                    ; F9C4
    STA OAMBuffer               ; F9C6
    STA OAMSprites+4            ; F9C9
    STA OAMSprites+8            ; F9CC
    STA OAMSprites+12           ; F9CF
    STA OAMSprites+16           ; F9D2
    STA OAMSprites+20           ; F9D5
    STA OAMSprites+24           ; F9D8
    STA OAMSprites+28           ; F9DB
    STA OAMSprites+32           ; F9DE
    STA OAMSprites+36           ; F9E1
    STA OAMSprites+40           ; F9E4
    STA OAMSprites+44           ; F9E7
    STA OAMSprites+48           ; F9EA
    STA OAMSprites+52           ; F9ED
    STA OAMSprites+56           ; F9F0
    STA OAMSprites+60           ; F9F3
    STA OAMSprites+64           ; F9F6
    STA OAMSprites+68           ; F9F9
    STA OAMSprites+72           ; F9FC
    STA OAMSprites+76           ; F9FF
    STA OAMSprites+80           ; FA02
    STA OAMSprites+84           ; FA05
    STA OAMSprites+88           ; FA08
    STA OAMSprites+92           ; FA0B
    STA OAMSprites+96           ; FA0E
    STA OAMSprites+100          ; FA11
    STA OAMSprites+104          ; FA14
    STA OAMSprites+108          ; FA17
    STA OAMSprites+112          ; FA1A
    STA OAMSprites+116          ; FA1D
    STA OAMSprites+120          ; FA20
    STA OAMSprites+124          ; FA23
    STA OAMSprites+128          ; FA26
    STA OAMSprites+132          ; FA29
    STA OAMSprites+136          ; FA2C
    STA OAMSprites+140          ; FA2F
    STA OAMSprites+144          ; FA32
    STA OAMSprites+148          ; FA35
    STA OAMSprites+152          ; FA38
    STA OAMSprites+156          ; FA3B
    STA OAMSprites+160          ; FA3E
    STA OAMSprites+164          ; FA41
    STA OAMSprites+168          ; FA44
    STA OAMSprites+172          ; FA47
    STA OAMSprites+176          ; FA4A
    STA OAMSprites+180          ; FA4D
    STA OAMSprites+184          ; FA50
    STA OAMSprites+188          ; FA53
    STA OAMSprites+192          ; FA56
    STA OAMSprites+196          ; FA59
    STA OAMSprites+200          ; FA5C
    STA OAMSprites+204          ; FA5F
    STA OAMSprites+208          ; FA62
    STA OAMSprites+212          ; FA65
    STA OAMSprites+216          ; FA68
    STA OAMSprites+220          ; FA6B
    STA OAMSprites+224          ; FA6E
    STA OAMSprites+228          ; FA71
    STA OAMSprites+232          ; FA74
    STA OAMSprites+236          ; FA77
    STA OAMSprites+240          ; FA7A
    STA OAMSprites+244          ; FA7D
    STA OAMSprites+248          ; FA80
    STA OAMSprites+252          ; FA83
    LDA OAMRotate               ; FA86
    CLC                         ; FA88
    ADC #$4C                    ; FA89
    STA OAMRotate               ; FA8B
    RTS                         ; FA8D
DrawSpriteByIndex:
    ASL A                       ; FA8E
    TAY                         ; FA8F
    LDA B165_8001,Y             ; FA90
    STA $04                     ; FA93
    LDA B165_8001+1,Y           ; FA95
    STA $05                     ; FA98
    BCC LFAA6                   ; FA9A
    LDA B165_8101,Y             ; FA9C
    STA $04                     ; FA9F
    LDA B165_8102,Y             ; FAA1
    STA $05                     ; FAA4
LFAA6:
    JSR DrawSpriteRecord        ; FAA6
    RTS                         ; FAA9
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FAAA
    JSR LoadPaletteBlock1       ; FAAD
    JSR LoadPaletteBlock2       ; FAB0
    JSR LoadPaletteBlock3       ; FAB3
    RTS                         ; FAB6
LoadPaletteBlock0:
    LDY #$00                    ; FAB7
    LDX #$00                    ; FAB9
    JSR CopyPaletteBlock        ; FABB
    RTS                         ; FABE
LoadPaletteBlock1:
    LDY #$10                    ; FABF
    LDX #$04                    ; FAC1
    JSR CopyPaletteBlock        ; FAC3
    RTS                         ; FAC6
LoadPaletteBlock2:
    LDY #$20                    ; FAC7
    LDX #$08                    ; FAC9
    JSR CopyPaletteBlock        ; FACB
    RTS                         ; FACE
LoadPaletteBlock3:
    LDY #$30                    ; FACF
    LDX #$0C                    ; FAD1
    JSR CopyPaletteBlock        ; FAD3
    RTS                         ; FAD6
CopyPaletteBlock:
    LDA ($04),Y                 ; FAD7
    STA PaletteBytes+16,X       ; FAD9
    INY                         ; FADC
    LDA ($04),Y                 ; FADD
    STA PaletteBytes+17,X       ; FADF
    INY                         ; FAE2
    LDA ($04),Y                 ; FAE3
    STA PaletteBytes+18,X       ; FAE5
    INY                         ; FAE8
    LDA ($04),Y                 ; FAE9
    STA PaletteBytes+19,X       ; FAEB
    INY                         ; FAEE
    LDA ($04),Y                 ; FAEF
    STA PaletteBytes+48,X       ; FAF1
    INY                         ; FAF4
    LDA ($04),Y                 ; FAF5
    STA PaletteBytes+49,X       ; FAF7
    INY                         ; FAFA
    LDA ($04),Y                 ; FAFB
    STA PaletteBytes+50,X       ; FAFD
    INY                         ; FB00
    LDA ($04),Y                 ; FB01
    STA PaletteBytes+51,X       ; FB03
    INY                         ; FB06
    LDA ($04),Y                 ; FB07
    STA PaletteBytes+80,X       ; FB09
    INY                         ; FB0C
    LDA ($04),Y                 ; FB0D
    STA PaletteBytes+81,X       ; FB0F
    INY                         ; FB12
    LDA ($04),Y                 ; FB13
    STA PaletteBytes+82,X       ; FB15
    INY                         ; FB18
    LDA ($04),Y                 ; FB19
    STA PaletteBytes+83,X       ; FB1B
    INY                         ; FB1E
    LDA ($04),Y                 ; FB1F
    STA PaletteBytes+112,X      ; FB21
    INY                         ; FB24
    LDA ($04),Y                 ; FB25
    STA PaletteBytes+113,X      ; FB27
    INY                         ; FB2A
    LDA ($04),Y                 ; FB2B
    STA PaletteBytes+114,X      ; FB2D
    INY                         ; FB30
    LDA ($04),Y                 ; FB31
    STA PaletteBytes+115,X      ; FB33
    LDA PaletteBuffer,X         ; FB36
    STA PaletteBytes+16,X       ; FB39
    RTS                         ; FB3C
ProMain:
    CLD                         ; FB3D
    SEI                         ; FB3E
    LDX #$FF                    ; FB3F
    TXS                         ; FB41
    LDA #$00                    ; FB42
    STA PPUCTRL                 ; FB44
    STA PPUMASK                 ; FB47
    STA PPUSCROLL               ; FB4A
    STA PPUSCROLL               ; FB4D
    STA VT_TIMER_IRQOFF         ; FB50
    LDX #$02                    ; FB53
LFB55:
    BIT PPUSTATUS               ; FB55
    BPL LFB55                   ; FB58
LFB5A:
    BIT PPUSTATUS               ; FB5A
    BMI LFB5A                   ; FB5D
    DEX                         ; FB5F
    BNE LFB55                   ; FB60
    LDA #$C0                    ; FB62
    STA JOY2                    ; FB64
    LDX #$00                    ; FB67
    LDA #$3F                    ; FB69
    STA PPUADDR                 ; FB6B
    LDA #$00                    ; FB6E
    STA PPUADDR                 ; FB70
LFB73:
    LDA #$3F                    ; FB73
    STA PPUDATA                 ; FB75
    DEX                         ; FB78
    BNE LFB73                   ; FB79
    LDA #$20                    ; FB7B
    STA PPUADDR                 ; FB7D
    LDA #$00                    ; FB80
    STA PPUADDR                 ; FB82
    LDX #$00                    ; FB85
    LDY #$00                    ; FB87
LFB89:
    LDA #$00                    ; FB89
    STA PPUDATA                 ; FB8B
    INY                         ; FB8E
    BNE LFB89                   ; FB8F
    INX                         ; FB91
    CPX #$10                    ; FB92
    BNE LFB89                   ; FB94
    LDA #$00                    ; FB96
    LDX #$00                    ; FB98
LFB9A:
    STA $00,X                   ; FB9A
    STA OAMBuffer,X             ; FB9C
    STA VramQueue,X             ; FB9F
    STA PaletteBuffer,X         ; FBA2
    STA SndMuteRequest,X        ; FBA5
    STA $0600,X                 ; FBA8
    STA $0700,X                 ; FBAB
    INX                         ; FBAE
    BNE LFB9A                   ; FBAF
    LDA MenuArg2018             ; FBB1
    STA Reg2018_Shadow          ; FBB4
    LDA MenuArgChrBase          ; FBB6
    STA LaunchChrBase           ; FBB9
    LDA MenuArgSubGame          ; FBBB
    STA LaunchSubGame           ; FBBE
    LDA #$00                    ; FBC0
    STA SND_CHN                 ; FBC2
    LDA #<NMIAPPFun             ; FBC5
    STA NMIFunPtr               ; FBC7
    LDA #>NMIAPPFun             ; FBC9
    STA NMIFunPtrHi             ; FBCB
    LDA #<LFCBF                 ; FBCD
    STA IRQFunPtr               ; FBCF
    LDA #>LFCBF                 ; FBD1
    STA IRQFunPtrHi             ; FBD3
    LDA #$00                    ; FBD5
    STA IRQEnable               ; FBD7
    LDA #$FF                    ; FBD9
    STA PortC000Val             ; FBDB
    LDA #$80                    ; FBDD
    STA PPUCTRL                 ; FBDF
    LDA #$1E                    ; FBE2
    STA PPUMASK                 ; FBE4
    CLI                         ; FBE7
MainLoop:
    LDA #$80                    ; FBE8
    STA NMIFlag                 ; FBEA
    LDA #$88                    ; FBEC
    STA PPUCTRL_Shadow          ; FBEE
    LDA #$00                    ; FBF0
    STA PPUMASK_Shadow          ; FBF2
    LDA #$FE                    ; FBF4
    STA SndRequest              ; FBF6
    JSR ClrACTFun               ; FBF9
    JSR GameMain                ; FBFC
    LDA NMIFlag                 ; FBFF
    AND #$7F                    ; FC01
    STA NMIFlag                 ; FC03
    JSR WaitNMI                 ; FC05
    JMP MainLoop                ; FC08
NMI:
    PHP                         ; FC0B
    PHA                         ; FC0C
    TXA                         ; FC0D
    PHA                         ; FC0E
    TYA                         ; FC0F
    PHA                         ; FC10
    JSR JmpNMIFunPtr            ; FC11
    LDA Addr8000Bank            ; FC14
    PHA                         ; FC16
    LDA #$05                    ; FC17
    STA Addr8000Bank            ; FC19
    JSR MapRom8000              ; FC1B
    JSR UpdateSound             ; FC1E
    PLA                         ; FC21
    STA Addr8000Bank            ; FC22
    JSR MapRom8000              ; FC24
    PLA                         ; FC27
    TAY                         ; FC28
    PLA                         ; FC29
    TAX                         ; FC2A
    PLA                         ; FC2B
    PLP                         ; FC2C
    RTI                         ; FC2D
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FC2E
; data region $2CFC31-$2CFC31 (unused): RTS after JMP (NMIFunPtr) at $FC2E, never reached because the indirect jump always leaves (the same JMP/RTS pair as in Sub Hunter $FA03)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FC32
    LDA #$00                    ; FC35
    STA NmiClearedBytes         ; FC37
    STA NmiClearedBytes+1       ; FC39
    STA NmiClearedBytes+2       ; FC3B
    JSR RestartIrqTimer         ; FC3D
    LDA PPUCTRL_Shadow          ; FC40
    AND #$7F                    ; FC42
    STA PPUCTRL                 ; FC44
    LDA PPUMASK_Shadow          ; FC47
    AND #$E7                    ; FC49
    STA PPUMASK                 ; FC4B
    LDA NMIFlag                 ; FC4E
    AND #$80                    ; FC50
    BNE LFC85                   ; FC52
    LDA FrameCounter            ; FC54
    CLC                         ; FC56
    ADC #$01                    ; FC57
    STA FrameCounter            ; FC59
    LDA FrameCounterMid         ; FC5B
    ADC #$00                    ; FC5D
    STA FrameCounterMid         ; FC5F
    LDA FrameCounterHi          ; FC61
    ADC #$00                    ; FC63
    STA FrameCounterHi          ; FC65
    JSR WriteChrBanks           ; FC67
    JSR NmiVramBurst            ; FC6A
    JSR UploadMapColumn         ; FC6D
    JSR FlushVramQueue          ; FC70
    JSR UploadPalette           ; FC73
    LDA #$00                    ; FC76
    STA VT_DMACTRL              ; FC78
    LDA #$00                    ; FC7B
    STA OAMADDR                 ; FC7D
    LDA #$02                    ; FC80
    STA OAMDMA                  ; FC82
LFC85:
    LDA ScrollX                 ; FC85
    STA PPUSCROLL               ; FC87
    LDA ScrollY                 ; FC8A
    STA PPUSCROLL               ; FC8C
    LDA Reg4106_Shadow          ; FC8F
    STA VT_4106                 ; FC91
    LDA Reg2010_Shadow          ; FC94
    STA VT_GFXCTRL1             ; FC96
    LDA Reg2018_Shadow          ; FC99
    STA VT_CHR_VA18             ; FC9B
    LDA PPUCTRL_Shadow          ; FC9E
    ORA #$80                    ; FCA0
    STA PPUCTRL                 ; FCA2
    LDA PPUMASK_Shadow          ; FCA5
    STA PPUMASK                 ; FCA7
    RTS                         ; FCAA
IRQ:
    PHP                         ; FCAB
    PHA                         ; FCAC
    TXA                         ; FCAD
    PHA                         ; FCAE
    TYA                         ; FCAF
    PHA                         ; FCB0
    JSR JmpIRQFunPtr            ; FCB1
    PLA                         ; FCB4
    TAY                         ; FCB5
    PLA                         ; FCB6
    TAX                         ; FCB7
    PLA                         ; FCB8
    PLP                         ; FCB9
    RTI                         ; FCBA
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FCBB
    .byte $60
LFCBF:
    LDY #$0A                    ; FCBF
LFCC1:
    DEY                         ; FCC1
    BNE LFCC1                   ; FCC2
    LDA #$00                    ; FCC4
    STA VT_TIMER_IRQOFF         ; FCC6
    LDA IrqPpuAddrHi            ; FCC9
    STA PPUADDR                 ; FCCB
    LDA IrqPpuAddrLo            ; FCCE
    STA PPUADDR                 ; FCD0
    LDA IrqScrollX              ; FCD3
    STA PPUSCROLL               ; FCD5
    LDA IrqScrollY              ; FCD8
    STA PPUSCROLL               ; FCDA
    LDA IrqPPUCTRL              ; FCDD
    STA PPUCTRL                 ; FCDF
    LDA IrqPPUMASK              ; FCE2
    STA PPUMASK                 ; FCE4
    RTS                         ; FCE7
LFCE8:
; data region $2CFCE8-$2CFCED (table): six launch bytes pushed before the return-to-menu stub (LDA $FCE8,Y ... with Y = $00 set at $FCEE)
    .byte $00
LFCE9:
    .byte $00
LFCEA:
    .byte $00
LFCEB:
    .byte $00
LFCEC:
    .byte $08
LFCED:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FCEE
    CLD                         ; FCF0
    SEI                         ; FCF1
    LDX #$FF                    ; FCF2
    TXS                         ; FCF4
    LDA #$00                    ; FCF5
    STA PPUCTRL                 ; FCF7
    STA PPUMASK                 ; FCFA
    STA PPUSCROLL               ; FCFD
    STA PPUSCROLL               ; FD00
    STA VT_TIMER_IRQOFF         ; FD03
    LDA #$00                    ; FD06
    STA SND_CHN                 ; FD08
    LDA #$C0                    ; FD0B
    STA JOY2                    ; FD0D
LFD10:
    LDA PPUSTATUS               ; FD10
    BMI LFD10                   ; FD13
LFD15:
    LDA PPUSTATUS               ; FD15
    BPL LFD15                   ; FD18
    LDA #$3F                    ; FD1A
    STA PPUADDR                 ; FD1C
    LDA #$00                    ; FD1F
    STA PPUADDR                 ; FD21
    LDX #$FF                    ; FD24
LFD26:
    LDA #$3F                    ; FD26
    STA PPUDATA                 ; FD28
    DEX                         ; FD2B
    BPL LFD26                   ; FD2C
    TYA                         ; FD2E
    PHA                         ; FD2F
    LDA LFCE8,Y                 ; FD30
    PHA                         ; FD33
    LDA LFCE9,Y                 ; FD34
    PHA                         ; FD37
    LDA LFCEA,Y                 ; FD38
    PHA                         ; FD3B
    LDA LFCEB,Y                 ; FD3C
    PHA                         ; FD3F
    LDA LFCEC,Y                 ; FD40
    PHA                         ; FD43
    LDA LFCED,Y                 ; FD44
    PHA                         ; FD47
    LDX #$00                    ; FD48
LFD4A:
    LDA LFD5C,X                 ; FD4A
    STA ReturnStub,X            ; FD4D
    INX                         ; FD50
    TXA                         ; FD51
    CLC                         ; FD52
    ADC #$5C                    ; FD53
    CMP #$88                    ; FD55
    BNE LFD4A                   ; FD57
    JMP ReturnStub              ; FD59
LFD5C:
; data region $2CFD5C-$2CFD87 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $FD48 (X = 0 to $2B, LDA $FD5C,X) and run there by JMP $0100
    PLA                         ; FD5C
    STA VT_OUTERBANK            ; FD5D
    PLA                         ; FD60
    STA VT_PRG_SIZE             ; FD61
    PLA                         ; FD64
    STA VT_PRG_MIDDLE           ; FD65
    SEC                         ; FD68
    SBC #$02                    ; FD69
    STA VT_PRG_C000             ; FD6B
    SEC                         ; FD6E
    SBC #$01                    ; FD6F
    STA VT_PRG_A000             ; FD71
    SEC                         ; FD74
    SBC #$01                    ; FD75
    STA VT_PRG_8000             ; FD77
    PLA                         ; FD7A
    STA VT_CHR_MASK             ; FD7B
    PLA                         ; FD7E
    STA VT_CHR_VA18             ; FD7F
    LDX #$FF                    ; FD82
    TXS                         ; FD84
    JMP (LFFFC)                 ; FD85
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
    .byte $00,$00
    .addr NMI                   ; FFFA
LFFFC:
    .addr ProMain               ; FFFC
; data region $2CFFFE-$2CFFFF (table): IRQ/BRK vector, pointing at IRQ $FCAB: the CPU reads it on a timer IRQ (enabled by RestartIrqTimer $E484 when IRQEnable is set) or BRK; none happened in the recordings
    .addr IRQ                   ; FFFE
