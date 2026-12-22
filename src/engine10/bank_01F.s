; Shared engine (10 games) -- bank $01F, file $03E000-$03FFFF, CPU $E000-$FFFF
; code 6594 bytes, CPU data 172, graphics 0, untouched 2145
.segment "BANK_01F"

LE000:
    .byte $0F
LE001:
    .byte $A9
; data region $03E002-$03E027 (unused): five small library routines that nothing calls: a byte stack at $0400 with pointer $0D (init: $0D = $FF; push/pull with X; push/pull with Y), each ending RTS; the same code as at the start of the fixed bank of most games in the ROM; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$04,$86,$0D,$60,$A6,$0D,$BD
    .byte $00,$04,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$04,$84,$0D,$60,$A4,$0D
    .byte $B9,$00,$04,$E6,$0D,$60
RandomNext:
    LDA RandomValue             ; E028
    ASL A                       ; E02A
    ASL A                       ; E02B
    STA $0F                     ; E02C
    ASL A                       ; E02E
    ASL A                       ; E02F
    CLC                         ; E030
    ADC $0F                     ; E031
    SEC                         ; E033
    ADC RandomValue             ; E034
    STA RandomValue             ; E036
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
; waits until frame counter $24 (incremented by the NMI routine) changes
    LDA FrameCount              ; E094
LE096:
    CMP FrameCount              ; E096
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
    LDA PpuCtrlCopy             ; E0B1
    AND #$7F                    ; E0B3
    AND #$FB                    ; E0B5
    STA PPUCTRL                 ; E0B7
    TSX                         ; E0BA
    STX SavedStackPtr           ; E0BB
    LDX #$5F                    ; E0BD
    TXS                         ; E0BF
    LDA #$3F                    ; E0C0
    STA PPUADDR                 ; E0C2
    LDA #$00                    ; E0C5
    STA PPUADDR                 ; E0C7
    PLA                         ; E0CA
    STA PPUDATA                 ; E0CB
    PLA                         ; E0CE
    STA PPUDATA                 ; E0CF
    PLA                         ; E0D2
    STA PPUDATA                 ; E0D3
    PLA                         ; E0D6
    STA PPUDATA                 ; E0D7
    PLA                         ; E0DA
    STA PPUDATA                 ; E0DB
    PLA                         ; E0DE
    STA PPUDATA                 ; E0DF
    PLA                         ; E0E2
    STA PPUDATA                 ; E0E3
    PLA                         ; E0E6
    STA PPUDATA                 ; E0E7
    PLA                         ; E0EA
    STA PPUDATA                 ; E0EB
    PLA                         ; E0EE
    STA PPUDATA                 ; E0EF
    PLA                         ; E0F2
    STA PPUDATA                 ; E0F3
    PLA                         ; E0F6
    STA PPUDATA                 ; E0F7
    PLA                         ; E0FA
    STA PPUDATA                 ; E0FB
    PLA                         ; E0FE
    STA PPUDATA                 ; E0FF
    PLA                         ; E102
    STA PPUDATA                 ; E103
    PLA                         ; E106
    STA PPUDATA                 ; E107
    PLA                         ; E10A
    STA PPUDATA                 ; E10B
    PLA                         ; E10E
    STA PPUDATA                 ; E10F
    PLA                         ; E112
    STA PPUDATA                 ; E113
    PLA                         ; E116
    STA PPUDATA                 ; E117
    PLA                         ; E11A
    STA PPUDATA                 ; E11B
    PLA                         ; E11E
    STA PPUDATA                 ; E11F
    PLA                         ; E122
    STA PPUDATA                 ; E123
    PLA                         ; E126
    STA PPUDATA                 ; E127
    PLA                         ; E12A
    STA PPUDATA                 ; E12B
    PLA                         ; E12E
    STA PPUDATA                 ; E12F
    PLA                         ; E132
    STA PPUDATA                 ; E133
    PLA                         ; E136
    STA PPUDATA                 ; E137
    PLA                         ; E13A
    STA PPUDATA                 ; E13B
    PLA                         ; E13E
    STA PPUDATA                 ; E13F
    PLA                         ; E142
    STA PPUDATA                 ; E143
    PLA                         ; E146
    STA PPUDATA                 ; E147
    LDX SavedStackPtr           ; E14A
    TXS                         ; E14C
    RTS                         ; E14D
FlushVramQueue:
    LDY VramQueueHead           ; E14E
    CPY VramQueueTail           ; E150
    BEQ LE19F                   ; E152
LE154:
    LDA VramQueueBytes,Y        ; E154
    STA PPUADDR                 ; E157
    INY                         ; E15A
    LDA VramQueueBytes,Y        ; E15B
    STA PPUADDR                 ; E15E
    INY                         ; E161
    LDA VramQueueBytes,Y        ; E162
    AND #$80                    ; E165
    BEQ LE172                   ; E167
    LDA PpuCtrlCopy             ; E169
    AND #$7F                    ; E16B
    ORA #$04                    ; E16D
    STA PPUCTRL                 ; E16F
LE172:
    LDA VramQueueBytes,Y        ; E172
    AND #$40                    ; E175
    BEQ LE182                   ; E177
    LDA PpuCtrlCopy             ; E179
    AND #$7F                    ; E17B
    AND #$FB                    ; E17D
    STA PPUCTRL                 ; E17F
LE182:
    LDA VramQueueBytes,Y        ; E182
    AND #$3F                    ; E185
    TAX                         ; E187
    INY                         ; E188
LE189:
    LDA VramQueueBytes,Y        ; E189
    STA PPUDATA                 ; E18C
    INY                         ; E18F
    DEX                         ; E190
    BPL LE189                   ; E191
    CPY VramQueueTail           ; E193
    BNE LE154                   ; E195
    STY VramQueueHead           ; E197
    LDA #$00                    ; E199
    STA VramQueueHead           ; E19B
    STA VramQueueTail           ; E19D
LE19F:
    RTS                         ; E19F
JumpTableA:
    ASL A                       ; E1A0
    TAY                         ; E1A1
    INY                         ; E1A2
    PLA                         ; E1A3
    STA $04                     ; E1A4
    PLA                         ; E1A6
    STA $05                     ; E1A7
    LDA ($04),Y                 ; E1A9
    STA $02                     ; E1AB
    INY                         ; E1AD
    LDA ($04),Y                 ; E1AE
    STA $03                     ; E1B0
    JMP ($0002)                 ; E1B2
SetStateMajor:
    STA MajorState              ; E1B5
    LDA #$00                    ; E1B7
    STA MinorState              ; E1B9
    RTS                         ; E1BB
NextStateMajor:
; data region $03E1BC-$03E1BC (unused): bank 01F $E1BC: opcode of LDA $2D, the first instruction of the kernel routine NextStateMajor $E1BC whose remaining bytes start the unused region at $03E1BD; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $E1BC (the engine only uses SetStateMajor $E1B5); its CPU-read flag alone is the discarded read after the RTS at $E1BB
    .byte $A5
; data region $03E1BD-$03E1E0 (unused): rest of NextStateMajor $E1BC, IncStateMajor $E1CA, SetStateMinor $E1D1, NextStateMinor $E1D4 and IncStateMinor $E1DE (kernel state routines; the engine only uses SetStateMajor $E1B5); none is called: no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $2D,$29,$F0,$18,$69,$10,$85,$2D,$A9,$00,$85,$2C,$60
IncStateMajor:
    .byte $E6,$2D,$A9,$00,$85,$2C,$60
SetStateMinor:
    .byte $85,$2C,$60
NextStateMinor:
    .byte $A5,$2C,$29,$F0,$18,$69,$10,$85,$2C,$60
IncStateMinor:
    .byte $E6,$2C,$60
MapRom8000:
    LDA #$06                    ; E1E1
    STA Mmc3BankSelect          ; E1E3
    STA MMC3_SELECT             ; E1E5
    LDA Bank8000Number          ; E1E8
    STA MMC3_DATA               ; E1EA
    RTS                         ; E1ED
MapRomA000:
    LDA #$07                    ; E1EE
    STA Mmc3BankSelect          ; E1F0
    STA MMC3_SELECT             ; E1F2
    LDA BankA000Number          ; E1F5
    STA MMC3_DATA               ; E1F7
    RTS                         ; E1FA
WriteChrBanks:
    LDA #$00                    ; E1FB
    STA MMC3_SELECT             ; E1FD
    LDA ChrBankRegs             ; E200
    STA MMC3_DATA               ; E202
    LDA #$01                    ; E205
    STA MMC3_SELECT             ; E207
    LDA ChrBankRegs+1           ; E20A
    STA MMC3_DATA               ; E20C
    LDA #$02                    ; E20F
    STA MMC3_SELECT             ; E211
    LDA ChrBankRegs+2           ; E214
    STA MMC3_DATA               ; E216
    LDA #$03                    ; E219
    STA MMC3_SELECT             ; E21B
    LDA ChrBankRegs+3           ; E21E
    STA MMC3_DATA               ; E220
    LDA #$04                    ; E223
    STA MMC3_SELECT             ; E225
    LDA ChrBankRegs+4           ; E228
    STA MMC3_DATA               ; E22A
    LDA #$05                    ; E22D
    STA MMC3_SELECT             ; E22F
    LDA ChrBankRegs+5           ; E232
    STA MMC3_DATA               ; E234
    RTS                         ; E237
BiosKeyFun:
    JSR ReadPadsTwice           ; E238
    RTS                         ; E23B
ReadPadsTwice:
    LDX #$00                    ; E23C
    JSR ReadPadsRaw             ; E23E
    LDX #$02                    ; E241
    JSR ReadPadsRaw             ; E243
    LDA $00                     ; E246
    CMP $02                     ; E248
    BNE LE267                   ; E24A
    LDA $01                     ; E24C
    CMP $03                     ; E24E
    BNE LE267                   ; E250
    LDX #$00                    ; E252
    JSR UpdatePadEdges          ; E254
    INX                         ; E257
UpdatePadEdges:
    LDA $00,X                   ; E258
    STA $0F                     ; E25A
    EOR PadHeld1,X              ; E25C
    AND $00,X                   ; E25E
    STA PadPressed1,X           ; E260
    LDA $0F                     ; E262
    STA PadHeld1,X              ; E264
    RTS                         ; E266
LE267:
    LDA #$00                    ; E267
    STA PadHeld1                ; E269
    STA PadHeld2nd              ; E26B
    STA PadPressed1             ; E26D
    STA PadPressed2nd           ; E26F
    RTS                         ; E271
ReadPadsRaw:
    LDA #$01                    ; E272
    STA JOY1                    ; E274
    LDA #$00                    ; E277
    STA JOY1                    ; E279
    LDY #$08                    ; E27C
LE27E:
    LDA JOY1                    ; E27E
    AND #$01                    ; E281
    STA $04                     ; E283
    LSR A                       ; E285
    ORA $04                     ; E286
    LSR A                       ; E288
    ROL $00,X                   ; E289
    LDA JOY2                    ; E28B
    AND #$01                    ; E28E
    STA $05                     ; E290
    LSR A                       ; E292
    ORA $05                     ; E293
    LSR A                       ; E295
    ROL $01,X                   ; E296
    DEY                         ; E298
    BNE LE27E                   ; E299
    RTS                         ; E29B
LE29C:
    RTS                         ; E29C
UploadMapRow:
; when $83 bit 4 is set: clears it and copies 32 bytes from $0100 (stack page) to PPU address $85/$84, +1 increment
    LDA MapScrollRequest        ; E29D
    AND #$10                    ; E29F
    BEQ LE29C                   ; E2A1
    LDA MapScrollRequest        ; E2A3
    AND #$EF                    ; E2A5
    STA MapScrollRequest        ; E2A7
    LDA PpuCtrlCopy             ; E2A9
    AND #$7F                    ; E2AB
    AND #$FB                    ; E2AD
    STA PPUCTRL                 ; E2AF
    TSX                         ; E2B2
    STX SavedStackPtr           ; E2B3
    LDX #$FF                    ; E2B5
    TXS                         ; E2B7
    LDA MapRowPpuAddr+1         ; E2B8
    STA PPUADDR                 ; E2BA
    LDA MapRowPpuAddr           ; E2BD
    STA PPUADDR                 ; E2BF
    PLA                         ; E2C2
    STA PPUDATA                 ; E2C3
    PLA                         ; E2C6
    STA PPUDATA                 ; E2C7
    PLA                         ; E2CA
    STA PPUDATA                 ; E2CB
    PLA                         ; E2CE
    STA PPUDATA                 ; E2CF
    PLA                         ; E2D2
    STA PPUDATA                 ; E2D3
    PLA                         ; E2D6
    STA PPUDATA                 ; E2D7
    PLA                         ; E2DA
    STA PPUDATA                 ; E2DB
    PLA                         ; E2DE
    STA PPUDATA                 ; E2DF
    PLA                         ; E2E2
    STA PPUDATA                 ; E2E3
    PLA                         ; E2E6
    STA PPUDATA                 ; E2E7
    PLA                         ; E2EA
    STA PPUDATA                 ; E2EB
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
    LDX SavedStackPtr           ; E342
    TXS                         ; E344
    RTS                         ; E345
LE346:
    RTS                         ; E346
UploadMapColumn:
; when $83 bit 5 is set: clears it and copies 30 bytes from $0120 to PPU address $87/$86, +32 increment
    LDA MapScrollRequest        ; E347
    AND #$20                    ; E349
    BEQ LE346                   ; E34B
    LDA MapScrollRequest        ; E34D
    AND #$DF                    ; E34F
    STA MapScrollRequest        ; E351
    LDA PpuCtrlCopy             ; E353
    AND #$7F                    ; E355
    ORA #$04                    ; E357
    STA PPUCTRL                 ; E359
    TSX                         ; E35C
    STX SavedStackPtr           ; E35D
    LDX #$1F                    ; E35F
    TXS                         ; E361
    LDA MapColPpuAddr+1         ; E362
    STA PPUADDR                 ; E364
    LDA MapColPpuAddr           ; E367
    CLC                         ; E369
    ADC #$00                    ; E36A
    STA PPUADDR                 ; E36C
    PLA                         ; E36F
    STA PPUDATA                 ; E370
    PLA                         ; E373
    STA PPUDATA                 ; E374
    PLA                         ; E377
    STA PPUDATA                 ; E378
    PLA                         ; E37B
    STA PPUDATA                 ; E37C
    PLA                         ; E37F
    STA PPUDATA                 ; E380
    PLA                         ; E383
    STA PPUDATA                 ; E384
    PLA                         ; E387
    STA PPUDATA                 ; E388
    PLA                         ; E38B
    STA PPUDATA                 ; E38C
    PLA                         ; E38F
    STA PPUDATA                 ; E390
    PLA                         ; E393
    STA PPUDATA                 ; E394
    PLA                         ; E397
    STA PPUDATA                 ; E398
    PLA                         ; E39B
    STA PPUDATA                 ; E39C
    PLA                         ; E39F
    STA PPUDATA                 ; E3A0
    PLA                         ; E3A3
    STA PPUDATA                 ; E3A4
    PLA                         ; E3A7
    STA PPUDATA                 ; E3A8
    PLA                         ; E3AB
    STA PPUDATA                 ; E3AC
    PLA                         ; E3AF
    STA PPUDATA                 ; E3B0
    PLA                         ; E3B3
    STA PPUDATA                 ; E3B4
    PLA                         ; E3B7
    STA PPUDATA                 ; E3B8
    PLA                         ; E3BB
    STA PPUDATA                 ; E3BC
    PLA                         ; E3BF
    STA PPUDATA                 ; E3C0
    PLA                         ; E3C3
    STA PPUDATA                 ; E3C4
    PLA                         ; E3C7
    STA PPUDATA                 ; E3C8
    PLA                         ; E3CB
    STA PPUDATA                 ; E3CC
    PLA                         ; E3CF
    STA PPUDATA                 ; E3D0
    PLA                         ; E3D3
    STA PPUDATA                 ; E3D4
    PLA                         ; E3D7
    STA PPUDATA                 ; E3D8
    PLA                         ; E3DB
    STA PPUDATA                 ; E3DC
    PLA                         ; E3DF
    STA PPUDATA                 ; E3E0
    PLA                         ; E3E3
    STA PPUDATA                 ; E3E4
    LDX SavedStackPtr           ; E3E7
    TXS                         ; E3E9
    RTS                         ; E3EA
ClearPaletteBuffer:
    LDA #$0E                    ; E3EB
    STA $00                     ; E3ED
    LDA #$60                    ; E3EF
    STA $02                     ; E3F1
    LDA #$01                    ; E3F3
    STA $03                     ; E3F5
    LDA #$40                    ; E3F7
    STA $06                     ; E3F9
    LDA #$00                    ; E3FB
    STA $07                     ; E3FD
    JSR FillMemory              ; E3FF
    RTS                         ; E402
Multiply8x8:
    LDA #$00                    ; E403
    STA $02                     ; E405
    LDY #$08                    ; E407
LE409:
    LSR $00                     ; E409
    BCC LE410                   ; E40B
    CLC                         ; E40D
    ADC $01                     ; E40E
LE410:
    ROR A                       ; E410
    ROR $02                     ; E411
    DEY                         ; E413
    BNE LE409                   ; E414
    STA $03                     ; E416
    RTS                         ; E418
Divide32by16:
    LDA #$00                    ; E419
    STA $06                     ; E41B
    STA $07                     ; E41D
    LDY #$20                    ; E41F
    CLC                         ; E421
    ROL $00                     ; E422
    ROL $01                     ; E424
    ROL $02                     ; E426
    ROL $03                     ; E428
LE42A:
    ROL $06                     ; E42A
    ROL $07                     ; E42C
    BCS LE440                   ; E42E
    LDA $07                     ; E430
    CMP $05                     ; E432
    BEQ LE43A                   ; E434
    BCC LE44D                   ; E436
    BCS LE440                   ; E438
LE43A:
    LDA $06                     ; E43A
    CMP $04                     ; E43C
    BCC LE44D                   ; E43E
LE440:
    LDA $06                     ; E440
    SBC $04                     ; E442
    STA $06                     ; E444
    LDA $07                     ; E446
    SBC $05                     ; E448
    STA $07                     ; E44A
    SEC                         ; E44C
LE44D:
    ROL $00                     ; E44D
    ROL $01                     ; E44F
    ROL $02                     ; E451
    ROL $03                     ; E453
    DEY                         ; E455
    BNE LE42A                   ; E456
    RTS                         ; E458
; data region $03E459-$03E480 (unused): library routine at $E459 that nothing calls: converts the word $06/$07 to five decimal digits at $10-$14 by repeated division (JSR $E419) with the divisor table $E481; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03
    .byte $B9,$81,$E4,$85,$04,$B9,$86,$E4,$85,$05,$20,$19,$E4,$A5,$00,$99
    .byte $10,$00,$C8,$C0,$05,$D0,$DB,$60
; data region $03E481-$03E48A (unused): decimal divisor tables lo/hi at $E481/$E486 (10000, 1000, 100, 10, 1), read only by the unused routine $E459
    .byte $10,$E8,$64,$0A,$01,$27,$03,$00,$00,$00
; data region $03E48B-$03E4A0 (unused): routine at $E48B that nothing calls: adds the word $0E/$0F to the word at $0098 + 2 * $92 (a score); no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $A5,$92,$0A,$A8,$B9,$98,$00,$18,$65,$0E,$99,$98,$00,$B9,$99,$00
    .byte $65,$0F,$99,$99,$00,$60
RestartIrqTimer:
    LDX IrqEnableIndex          ; E4A1
    BEQ LE4AD                   ; E4A3
    LDA IrqLatchValue           ; E4A5
    STA MMC3_IRQ_LATCH          ; E4A7
    STA MMC3_IRQ_RELOAD         ; E4AA
LE4AD:
    LDA #$00                    ; E4AD
    STA MMC3_IRQ_OFF,X          ; E4AF
    RTS                         ; E4B2
HandlePause:
; $3D=0: Start ($32 bit 4) spawns the pause object and sets $3D=$FF; $3D=$80 (set by the pause object): loops drawing objects only until Start, then $3D=0
    LDA PauseState              ; E4B3
    BEQ LE4BC                   ; E4B5
    CMP #$FF                    ; E4B7
    BNE LE4CA                   ; E4B9
    RTS                         ; E4BB
LE4BC:
    LDA PadPressed1             ; E4BC
    AND #$10                    ; E4BE
    BEQ LE4F7                   ; E4C0
    JSR SpawnPauseObject        ; E4C2
    LDA #$FF                    ; E4C5
    STA PauseState              ; E4C7
    RTS                         ; E4C9
LE4CA:
    LDA FrameBusy               ; E4CA
    ORA #$80                    ; E4CC
    STA FrameBusy               ; E4CE
    JSR ClrACTFun               ; E4D0
    JSR BiosKeyFun              ; E4D3
    JSR DrawObjects             ; E4D6
    LDA SubGameNumber           ; E4D9
    AND #$0F                    ; E4DB
    CMP #$03                    ; E4DD
    BCS LE4E4                   ; E4DF
    JSR SilenceSquare1          ; E4E1
LE4E4:
    LDA FrameBusy               ; E4E4
    AND #$7F                    ; E4E6
    STA FrameBusy               ; E4E8
    JSR WaitNMI                 ; E4EA
    LDA PadPressed1             ; E4ED
    AND #$10                    ; E4EF
    BEQ LE4CA                   ; E4F1
    LDA #$00                    ; E4F3
    STA PauseState              ; E4F5
LE4F7:
    RTS                         ; E4F7
BlackOutPalette:
; ClearPaletteBuffer, then UploadPalette inside vblank with NMI off
    LDA PpuCtrlCopy             ; E4F8
    AND #$7F                    ; E4FA
    STA PPUCTRL                 ; E4FC
    JSR ClearPaletteBuffer      ; E4FF
    JSR WaitVBlankStart         ; E502
    JSR UploadPalette           ; E505
    JSR WaitVBlankEnd           ; E508
    LDA PpuCtrlCopy             ; E50B
    STA PPUCTRL                 ; E50D
    RTS                         ; E510
SpawnPauseObject:
; jump table on sub-game ($90 & $0F): each entry spawns the PAUSE object or does nothing
    LDA SubGameNumber           ; E511
    AND #$0F                    ; E513
    JSR JumpTableA              ; E515
; data region $03E518-$03E519 (table): entry 0 (sub-game 0, Bandit Racer: SpawnPauseObjectBanditRacer) of the SpawnPauseObject jump table at $E518, indexed by SubGameNumber & $0F
    .word SpawnPauseObjectBanditRacer; E518
    .word SpawnPauseObjectMotorRally; E51A
    .word SpawnPauseObjectRiverRacing; E51C
    .word SpawnPauseObjectAirWar; E51E
    .word SpawnPauseObjectAeroEngine; E520
    .word SpawnPauseObjectButterflyCatch; E522
    .word SpawnPauseObjectPipelines; E524
    .word SpawnPauseObjectBirdDroppings; E526
    .word SpawnPauseObjectGoBall; E528
    .word SpawnPauseObjectSpinBall; E52A
SpawnPauseObjectBanditRacer:
; sub-game 0: SpawnPauseRecord type $09, banks $01/$02, palette $04
    LDA #$09                    ; E52C
    STA $00                     ; E52E
    LDA #$01                    ; E530
    STA $04                     ; E532
    LDA #$02                    ; E534
    STA $05                     ; E536
    LDA #$04                    ; E538
    STA $01                     ; E53A
    JSR SpawnPauseRecord        ; E53C
    RTS                         ; E53F
SpawnPauseObjectMotorRally:
; sub-game 1: SpawnPauseRecord type $07, banks $03/$00, $0560=$41
    LDA #$07                    ; E540
    STA $00                     ; E542
    LDA #$03                    ; E544
    STA $04                     ; E546
    LDA #$00                    ; E548
    STA $05                     ; E54A
    LDA #$41                    ; E54C
    STA $01                     ; E54E
    JSR SpawnPauseRecord        ; E550
    RTS                         ; E553
SpawnPauseObjectRiverRacing:
; sub-game 2: SpawnPauseRecord type $08, banks $04/$00
    LDA #$08                    ; E554
    STA $00                     ; E556
    LDA #$04                    ; E558
    STA $04                     ; E55A
    LDA #$00                    ; E55C
    STA $05                     ; E55E
    LDA #$04                    ; E560
    STA $01                     ; E562
    JSR SpawnPauseRecord        ; E564
    RTS                         ; E567
SpawnPauseObjectAirWar:
; sub-game 3: RTS only (Air War draws its own PAUSE)
    RTS                         ; E568
SpawnPauseObjectAeroEngine:
; sub-game 4: RTS only
    RTS                         ; E569
SpawnPauseObjectButterflyCatch:
; sub-game 5: RTS only
    RTS                         ; E56A
SpawnPauseObjectPipelines:
; sub-game 6: SpawnPauseRecord type $09, banks $09/$02
    LDA #$09                    ; E56B
    STA $00                     ; E56D
    LDA #$09                    ; E56F
    STA $04                     ; E571
    LDA #$02                    ; E573
    STA $05                     ; E575
    LDA #$04                    ; E577
    STA $01                     ; E579
    JSR SpawnPauseRecord        ; E57B
    RTS                         ; E57E
; data region $03E57F-$03E57F (unused): bank 01F $E57F: an RTS ($60) between the RTS at $E57E that ends SpawnPauseObjectPipelines and the RTS stub SpawnPauseObjectBirdDroppings $E580: none of the ten words of the SpawnPauseObject jump table $E518 gives $E57F (they give $E52C, $E540, $E554, $E568-$E56B, $E580, $E581 and $E595) and no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $E57F; certain: never reached; inferred: one more per-sub-game RTS stub, like the three at $E568-$E56A
    .byte $60
SpawnPauseObjectBirdDroppings:
; sub-game 7: RTS only
    RTS                         ; E580
SpawnPauseObjectGoBall:
; sub-game 8: SpawnPauseRecord type $0A, banks $06/$07
    LDA #$0A                    ; E581
    STA $00                     ; E583
    LDA #$06                    ; E585
    STA $04                     ; E587
    LDA #$07                    ; E589
    STA $05                     ; E58B
    LDA #$04                    ; E58D
    STA $01                     ; E58F
    JSR SpawnPauseRecord        ; E591
    RTS                         ; E594
SpawnPauseObjectSpinBall:
; sub-game 9: SpawnPauseRecord type $0A, banks $0B/$0A
    LDA #$0A                    ; E595
    STA $00                     ; E597
    LDA #$0B                    ; E599
    STA $04                     ; E59B
    LDA #$0A                    ; E59D
    STA $05                     ; E59F
    LDA #$04                    ; E5A1
    STA $01                     ; E5A3
    JSR SpawnPauseRecord        ; E5A5
    RTS                         ; E5A8
SpawnPauseRecord:
; builds a 16-byte object record at $A0 (type $00, banks $04/$05, $0560 from $01) at object 0's position, then SpawnObjectSlots1to5
    LDY #$00                    ; E5A9
    LDA $00                     ; E5AB
    STA ObjRecord               ; E5AD
    LDA #$00                    ; E5AF
    STA ObjRecord+1             ; E5B1
    LDA #$00                    ; E5B3
    STA ObjRecord+2             ; E5B5
    LDA #$00                    ; E5B7
    STA ObjRecord+3             ; E5B9
    LDA ObjYLo,Y                ; E5BB
    STA ObjRecord+4             ; E5BE
    LDA ObjYHi,Y                ; E5C0
    STA ObjRecord+5             ; E5C3
    LDA ObjXLo,Y                ; E5C5
    STA ObjRecord+6             ; E5C8
    LDA ObjXHi,Y                ; E5CA
    STA ObjRecord+7             ; E5CD
    LDA #$00                    ; E5CF
    STA ObjRecord+8             ; E5D1
    LDA #$00                    ; E5D3
    STA ObjRecord+9             ; E5D5
    LDA #$FF                    ; E5D7
    STA ObjRecord+10            ; E5D9
    LDA #$00                    ; E5DB
    STA ObjRecord+11            ; E5DD
    LDA $04                     ; E5DF
    STA ObjRecord+12            ; E5E1
    LDA $05                     ; E5E3
    STA ObjRecord+13            ; E5E5
    LDA $01                     ; E5E7
    STA ObjRecord+14            ; E5E9
    LDA #$00                    ; E5EB
    STA ObjRecord+15            ; E5ED
    LDA #$A0                    ; E5EF
    STA $04                     ; E5F1
    LDA #$00                    ; E5F3
    STA $05                     ; E5F5
    JSR DoNothing               ; E5F7
    JSR SpawnObjectSlots1to5    ; E5FA
    RTS                         ; E5FD
CheckPowerOff:
; CheckPowerSwitch then UpdateIdleTimer; called from the sound driver in bank $0C every NMI
    JSR CheckPowerSwitch        ; E5FE
    JSR UpdateIdleTimer         ; E601
    RTS                         ; E604
CheckPowerSwitch:
; when $412C bit 7 differs from $0FF0: writes $04 to $411C and clears the warm-boot signature $0FFC-$0FFF (as the menu does)
    LDA PowerSwitchState        ; E605
    EOR VT_412C                 ; E608
    AND #$80                    ; E60B
    BEQ LE643                   ; E60D
    LDA VT_412C                 ; E60F
    AND #$80                    ; E612
    STA PowerSwitchState        ; E614
    LDA PowerSwitchState        ; E617
    AND #$80                    ; E61A
    BNE LE63D                   ; E61C
    LDA PowerPressTime          ; E61E
    CMP PowerShortPress         ; E621
    BCS LE629                   ; E624
    JMP $BF8F                   ; E626
LE629:
    LDA #$04                    ; E629
    STA VT_411C                 ; E62B
    LDA #$00                    ; E62E
    STA WarmBootSignature       ; E630
    STA WarmBootSignature+1     ; E633
    STA WarmBootSignature+2     ; E636
    STA WarmBootSignature+3     ; E639
    RTS                         ; E63C
LE63D:
    LDA #$00                    ; E63D
    STA PowerPressTime          ; E63F
    RTS                         ; E642
LE643:
    LDA PowerSwitchState        ; E643
    BEQ LE652                   ; E646
    LDA PowerPressTime          ; E648
    CMP #$FF                    ; E64B
    BEQ LE652                   ; E64D
    INC PowerPressTime          ; E64F
LE652:
    RTS                         ; E652
UpdateIdleTimer:
; any held button ($34) clears $0FF2/$0FF3; otherwise counts up and at the limit $0FF6/$0FF7 writes $04 to $411C
    LDA VT_412C                 ; E653
    AND #$80                    ; E656
    BNE LE69D                   ; E658
    LDA PadHeld1                ; E65A
    BEQ LE667                   ; E65C
    LDA #$00                    ; E65E
    STA IdleTimer               ; E660
    STA IdleTimer+1             ; E663
    RTS                         ; E666
LE667:
    LDA IdleTimer               ; E667
    CLC                         ; E66A
    ADC #$01                    ; E66B
    STA IdleTimer               ; E66D
    LDA IdleTimer+1             ; E670
    ADC #$00                    ; E673
    STA IdleTimer+1             ; E675
    LDA IdleTimer+1             ; E678
    CMP IdleLimit+1             ; E67B
    BCC LE69D                   ; E67E
    BNE LE68A                   ; E680
    LDA IdleTimer               ; E682
    CMP IdleLimit               ; E685
    BCC LE69D                   ; E688
LE68A:
    LDA #$04                    ; E68A
    STA VT_411C                 ; E68C
    LDA #$00                    ; E68F
    STA WarmBootSignature       ; E691
    STA WarmBootSignature+1     ; E694
    STA WarmBootSignature+2     ; E697
    STA WarmBootSignature+3     ; E69A
LE69D:
    RTS                         ; E69D
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
LE6CA:
    RTS                         ; E6CA
EVTCVTFun:
    LDA ObjConvert,X            ; E6CB
    AND #$80                    ; E6CE
    BEQ LE6CA                   ; E6D0
    LDA ObjType,X               ; E6D2
    ASL A                       ; E6D5
    TAY                         ; E6D6
    LDA SubGameObjectTypes,Y    ; E6D7
    STA $02                     ; E6DA
    LDA SubGameObjectTypes+$1,Y ; E6DC
    STA $03                     ; E6DF
    BCC LE6ED                   ; E6E1
    LDA SubGameObjectTypes+$100,Y; E6E3
    STA $02                     ; E6E6
    LDA SubGameObjectTypes+$101,Y; E6E8
    STA $03                     ; E6EB
LE6ED:
    LDA ObjAnimSet,X            ; E6ED
    AND #$F0                    ; E6F0
    LSR A                       ; E6F2
    LSR A                       ; E6F3
    LSR A                       ; E6F4
    CLC                         ; E6F5
    ADC $02                     ; E6F6
    STA $02                     ; E6F8
    LDA $03                     ; E6FA
    ADC #$00                    ; E6FC
    STA $03                     ; E6FE
    LDY #$00                    ; E700
    LDA ($02),Y                 ; E702
    STA $04                     ; E704
    INY                         ; E706
    LDA ($02),Y                 ; E707
    STA $05                     ; E709
    LDA ObjAnimSet,X            ; E70B
    AND #$0F                    ; E70E
    ASL A                       ; E710
    TAY                         ; E711
    LDA ($04),Y                 ; E712
    STA $02                     ; E714
    INY                         ; E716
    LDA ($04),Y                 ; E717
    STA $03                     ; E719
    LDA ObjAction,X             ; E71B
    ASL A                       ; E71E
    TAY                         ; E71F
    BCC LE729                   ; E720
    LDA $03                     ; E722
    CLC                         ; E724
    ADC #$01                    ; E725
    STA $03                     ; E727
LE729:
    LDA ($02),Y                 ; E729
    STA $04                     ; E72B
    INY                         ; E72D
    LDA ($02),Y                 ; E72E
    STA $05                     ; E730
    LDY #$00                    ; E732
    LDA ($04),Y                 ; E734
    STA ObjHandlerLo,X          ; E736
    INY                         ; E739
    LDA ($04),Y                 ; E73A
    STA ObjHandlerHi,X          ; E73C
    INY                         ; E73F
    LDA #$00                    ; E740
    STA ObjAnimTick,X           ; E742
    LDA ($04),Y                 ; E745
    STA ObjAnimTicks,X          ; E747
    INY                         ; E74A
    LDA #$00                    ; E74B
    STA ObjAnimFrame,X          ; E74D
    LDA ($04),Y                 ; E750
    STA ObjAnimFrames,X         ; E752
    INY                         ; E755
    LDA #$00                    ; E756
    STA ObjAccelYFrac,X         ; E758
    STA ObjAccelYLo,X           ; E75B
    STA ObjAccelYHi,X           ; E75E
    STA ObjAccelXFrac,X         ; E761
    STA ObjAccelXLo,X           ; E764
    STA ObjAccelXHi,X           ; E767
    LDA ObjConvert,X            ; E76A
    AND #$20                    ; E76D
    BNE LE774                   ; E76F
    JSR SetObjectSpeed          ; E771
LE774:
    LDA #$00                    ; E774
    STA ObjAnimTick,X           ; E776
    LDA ObjConvert,X            ; E779
    AND #$10                    ; E77C
    BNE LE785                   ; E77E
    LDA #$00                    ; E780
    STA ObjAnimFrame,X          ; E782
LE785:
    LDA $04                     ; E785
    CLC                         ; E787
    ADC #$08                    ; E788
    STA ObjAnimListLo,X         ; E78A
    LDA $05                     ; E78D
    ADC #$00                    ; E78F
    STA ObjAnimListHi,X         ; E791
    LDA #$40                    ; E794
    STA ObjConvert,X            ; E796
    RTS                         ; E799
EVTRunFun:
    LDA ObjHandlerLo,X          ; E79A
    STA $04                     ; E79D
    LDA ObjHandlerHi,X          ; E79F
    STA $05                     ; E7A2
    JMP ($0004)                 ; E7A4
; data region $03E7A7-$03E7A7 (unused): RTS after JMP ($0004) in EVTRunFun: never reached
    .byte $60
ClearObject:
    LDA #$FF                    ; E7A8
    STA ObjType,X               ; E7AA
    LDA #$FF                    ; E7AD
    STA ObjFrame,X              ; E7AF
    LDA #$00                    ; E7B2
    STA ObjHitClass,X           ; E7B4
    LDA #$00                    ; E7B7
    STA ObjHitBy,X              ; E7B9
    LDA #$00                    ; E7BC
    STA ObjMoveMask,X           ; E7BE
    LDA #$00                    ; E7C1
    STA ObjAnimSet,X            ; E7C3
    LDA #$00                    ; E7C6
    STA ObjHitTop,X             ; E7C8
    LDA #$00                    ; E7CB
    STA ObjHitLeft,X            ; E7CD
    LDA #$00                    ; E7D0
    STA ObjHitBottom,X          ; E7D2
    LDA #$00                    ; E7D5
    STA ObjHitRight,X           ; E7D7
    LDA #$00                    ; E7DA
    STA ObjConvert,X            ; E7DC
    RTS                         ; E7DF
EVTActFun:
    LDA ObjAnimListLo,X         ; E7E0
    STA $04                     ; E7E3
    LDA ObjAnimListHi,X         ; E7E5
    STA $05                     ; E7E8
    LDA ObjAnimFrame,X          ; E7EA
    TAY                         ; E7ED
    LDA ($04),Y                 ; E7EE
    CMP ObjFrame,X              ; E7F0
    BEQ LE81C                   ; E7F3
    LDA ObjSpriteAttr,X         ; E7F5
    AND #$08                    ; E7F8
    BEQ LE803                   ; E7FA
    LDA ObjFrame,X              ; E7FC
    CMP #$FF                    ; E7FF
    BNE LE817                   ; E801
LE803:
    LDA FrameBusy               ; E803
    AND #$08                    ; E805
    BNE LE81C                   ; E807
    LDA FrameBusy               ; E809
    ORA #$08                    ; E80B
    STA FrameBusy               ; E80D
    LDA ObjHitClass,X           ; E80F
    ORA #$80                    ; E812
    STA ObjHitClass,X           ; E814
LE817:
    LDA ($04),Y                 ; E817
    STA ObjFrame,X              ; E819
LE81C:
    LDA ObjConvert,X            ; E81C
    AND #$10                    ; E81F
    BNE LE843                   ; E821
    LDA ObjAnimTick,X           ; E823
    CLC                         ; E826
    ADC #$01                    ; E827
    CMP ObjAnimTicks,X          ; E829
    BCC LE840                   ; E82C
    LDA ObjAnimFrame,X          ; E82E
    CLC                         ; E831
    ADC #$01                    ; E832
    CMP ObjAnimFrames,X         ; E834
    BCC LE83B                   ; E837
    LDA #$00                    ; E839
LE83B:
    STA ObjAnimFrame,X          ; E83B
    LDA #$00                    ; E83E
LE840:
    STA ObjAnimTick,X           ; E840
LE843:
    RTS                         ; E843
EVTPosiFun:
    LDA ObjConvert,X            ; E844
    AND #$20                    ; E847
    BNE LE85A                   ; E849
    LDA ObjMoveMask,X           ; E84B
    AND #$7F                    ; E84E
    AND FrameCount              ; E850
    BNE LE85A                   ; E852
    JSR MoveObjectY             ; E854
    JSR MoveObjectX             ; E857
LE85A:
    RTS                         ; E85A
MoveObjectY:
    LDA ObjFlags,X              ; E85B
    AND #$10                    ; E85E
    BNE LE8C8                   ; E860
    LDA ObjAccelYFrac,X         ; E862
    CLC                         ; E865
    ADC ObjSpeedYFrac,X         ; E866
    STA ObjSpeedYFrac,X         ; E869
    LDA ObjSpeedYLo,X           ; E86C
    ADC ObjAccelYLo,X           ; E86F
    STA ObjSpeedYLo,X           ; E872
    LDA ObjSpeedYHi,X           ; E875
    ADC ObjAccelYHi,X           ; E878
    STA ObjSpeedYHi,X           ; E87B
    LDA ObjYFrac,X              ; E87E
    CLC                         ; E881
    ADC ObjSpeedYFrac,X         ; E882
    STA ObjYFrac,X              ; E885
    LDA ObjSpeedYLo,X           ; E888
    ADC #$00                    ; E88B
    STA ObjStepYLo,X            ; E88D
    LDA ObjSpeedYHi,X           ; E890
    ADC #$00                    ; E893
    STA ObjStepYHi,X            ; E895
    LDA ObjFlags,X              ; E898
    AND #$04                    ; E89B
    BEQ LE8B4                   ; E89D
    LDA ObjStepYLo,X            ; E89F
    EOR #$FF                    ; E8A2
    CLC                         ; E8A4
    ADC #$01                    ; E8A5
    STA ObjStepYLo,X            ; E8A7
    LDA ObjStepYHi,X            ; E8AA
    EOR #$FF                    ; E8AD
    ADC #$00                    ; E8AF
    STA ObjStepYHi,X            ; E8B1
LE8B4:
    LDA ObjYLo,X                ; E8B4
    CLC                         ; E8B7
    ADC ObjStepYLo,X            ; E8B8
    STA ObjYLo,X                ; E8BB
    LDA ObjYHi,X                ; E8BE
    ADC ObjStepYHi,X            ; E8C1
    STA ObjYHi,X                ; E8C4
    RTS                         ; E8C7
LE8C8:
    LDA ObjYFrac,X              ; E8C8
    CLC                         ; E8CB
    ADC ObjSpeedYFrac,X         ; E8CC
    STA ObjYFrac,X              ; E8CF
    LDA ObjSpeedYLo,X           ; E8D2
    ADC #$00                    ; E8D5
    STA ObjStepYLo,X            ; E8D7
    STA ObjSpeedYLo,X           ; E8DA
    LDA ObjSpeedYHi,X           ; E8DD
    ADC #$00                    ; E8E0
    STA ObjStepYHi,X            ; E8E2
    STA ObjSpeedYHi,X           ; E8E5
    LDA ObjFlags,X              ; E8E8
    AND #$04                    ; E8EB
    BEQ LE904                   ; E8ED
    LDA ObjStepYLo,X            ; E8EF
    EOR #$FF                    ; E8F2
    CLC                         ; E8F4
    ADC #$01                    ; E8F5
    STA ObjStepYLo,X            ; E8F7
    LDA ObjStepYHi,X            ; E8FA
    EOR #$FF                    ; E8FD
    ADC #$00                    ; E8FF
    STA ObjStepYHi,X            ; E901
LE904:
    LDA ObjYLo,X                ; E904
    CLC                         ; E907
    ADC ObjStepYLo,X            ; E908
    STA ObjYLo,X                ; E90B
    LDA ObjYHi,X                ; E90E
    ADC ObjStepYHi,X            ; E911
    STA ObjYHi,X                ; E914
    RTS                         ; E917
MoveObjectX:
    LDA ObjFlags,X              ; E918
    AND #$08                    ; E91B
    BNE LE985                   ; E91D
    LDA ObjAccelXFrac,X         ; E91F
    CLC                         ; E922
    ADC ObjSpeedXFrac,X         ; E923
    STA ObjSpeedXFrac,X         ; E926
    LDA ObjSpeedXLo,X           ; E929
    ADC ObjAccelXLo,X           ; E92C
    STA ObjSpeedXLo,X           ; E92F
    LDA ObjSpeedXHi,X           ; E932
    ADC ObjAccelXHi,X           ; E935
    STA ObjSpeedXHi,X           ; E938
    LDA ObjXFrac,X              ; E93B
    CLC                         ; E93E
    ADC ObjSpeedXFrac,X         ; E93F
    STA ObjXFrac,X              ; E942
    LDA ObjSpeedXLo,X           ; E945
    ADC #$00                    ; E948
    STA ObjStepXLo,X            ; E94A
    LDA ObjSpeedXHi,X           ; E94D
    ADC #$00                    ; E950
    STA ObjStepXHi,X            ; E952
    LDA ObjFlags,X              ; E955
    AND #$02                    ; E958
    BEQ LE971                   ; E95A
    LDA ObjStepXLo,X            ; E95C
    EOR #$FF                    ; E95F
    CLC                         ; E961
    ADC #$01                    ; E962
    STA ObjStepXLo,X            ; E964
    LDA ObjStepXHi,X            ; E967
    EOR #$FF                    ; E96A
    ADC #$00                    ; E96C
    STA ObjStepXHi,X            ; E96E
LE971:
    LDA ObjXLo,X                ; E971
    CLC                         ; E974
    ADC ObjStepXLo,X            ; E975
    STA ObjXLo,X                ; E978
    LDA ObjXHi,X                ; E97B
    ADC ObjStepXHi,X            ; E97E
    STA ObjXHi,X                ; E981
    RTS                         ; E984
LE985:
    LDA ObjXFrac,X              ; E985
    CLC                         ; E988
    ADC ObjSpeedXFrac,X         ; E989
    STA ObjXFrac,X              ; E98C
    LDA ObjSpeedXLo,X           ; E98F
    ADC #$00                    ; E992
    STA ObjStepXLo,X            ; E994
    STA ObjSpeedXLo,X           ; E997
    LDA ObjSpeedXHi,X           ; E99A
    ADC #$00                    ; E99D
    STA ObjStepXHi,X            ; E99F
    STA ObjSpeedXHi,X           ; E9A2
    LDA ObjFlags,X              ; E9A5
    AND #$02                    ; E9A8
    BEQ LE9C1                   ; E9AA
    LDA ObjStepXLo,X            ; E9AC
    EOR #$FF                    ; E9AF
    CLC                         ; E9B1
    ADC #$01                    ; E9B2
    STA ObjStepXLo,X            ; E9B4
    LDA ObjStepXHi,X            ; E9B7
    EOR #$FF                    ; E9BA
    ADC #$00                    ; E9BC
    STA ObjStepXHi,X            ; E9BE
LE9C1:
    LDA ObjXLo,X                ; E9C1
    CLC                         ; E9C4
    ADC ObjStepXLo,X            ; E9C5
    STA ObjXLo,X                ; E9C8
    LDA ObjXHi,X                ; E9CB
    ADC ObjStepXHi,X            ; E9CE
    STA ObjXHi,X                ; E9D1
    RTS                         ; E9D4
ClearObjectAccelY:
    LDA #$00                    ; E9D5
    STA ObjAccelYFrac,X         ; E9D7
    STA ObjAccelYLo,X           ; E9DA
    STA ObjAccelYHi,X           ; E9DD
    RTS                         ; E9E0
ClearObjectAccelX:
    LDA #$00                    ; E9E1
    STA ObjAccelXFrac,X         ; E9E3
    STA ObjAccelXLo,X           ; E9E6
    STA ObjAccelXHi,X           ; E9E9
    RTS                         ; E9EC
; data region $03E9ED-$03E9ED (unused): bank 01F $E9ED: opcode of JSR ClearObjectAccelY $E9D5, the first instruction of the routine $E9ED whose remaining bytes are the unused region at $03E9EE; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $E9ED; its CPU-read flag alone is the discarded read after the RTS at $E9EC
    .byte $20
; data region $03E9EE-$03E9F3 (unused): routine at $E9ED that nothing calls: JSR ClearObjectAccelY twice, RTS; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $D5,$E9,$20,$D5,$E9,$60
StopObjectY:
    LDA #$00                    ; E9F4
    STA ObjSpeedYFrac,X         ; E9F6
    STA ObjSpeedYLo,X           ; E9F9
    STA ObjSpeedYHi,X           ; E9FC
    RTS                         ; E9FF
StopObjectX:
    LDA #$00                    ; EA00
    STA ObjSpeedXFrac,X         ; EA02
    STA ObjSpeedXLo,X           ; EA05
    STA ObjSpeedXHi,X           ; EA08
    RTS                         ; EA0B
; data region $03EA0C-$03EA0C (unused): bank 01F $EA0C: opcode of JSR StopObjectY $E9F4, the first instruction of the routine $EA0C whose remaining bytes are the unused region at $03EA0D; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $EA0C; its CPU-read flag alone is the discarded read after the RTS at $EA0B
    .byte $20
; data region $03EA0D-$03EA12 (unused): routine at $EA0C that nothing calls: JSR StopObjectY twice, RTS; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $F4,$E9,$20,$F4,$E9,$60
UndoMoveObjectY:
; Y position $0420 -= last Y step $0578
    LDA ObjYLo,X                ; EA13
    SEC                         ; EA16
    SBC ObjStepYLo,X            ; EA17
    STA ObjYLo,X                ; EA1A
    RTS                         ; EA1D
UndoMoveObjectX:
; X position $0438 -= last X step $0590
    LDA ObjXLo,X                ; EA1E
    SEC                         ; EA21
    SBC ObjStepXLo,X            ; EA22
    STA ObjXLo,X                ; EA25
    RTS                         ; EA28
; data region $03EA29-$03EA29 (unused): bank 01F $EA29: opcode of JSR UndoMoveObjectY $EA13, the first instruction of the routine $EA29 whose remaining bytes are the unused region at $03EA2A; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $EA29; its CPU-read flag alone is the discarded read after the RTS at $EA28
    .byte $20
; data region $03EA2A-$03EA2F (unused): routine at $EA29 that nothing calls: JSR UndoMoveObjectY, JSR UndoMoveObjectX, RTS; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $13,$EA,$20,$1E,$EA,$60
SetObjectSpeed:
    LDA #$00                    ; EA30
    STA ObjSpeedYHi,X           ; EA32
    LDA ($04),Y                 ; EA35
    STA ObjSpeedYFrac,X         ; EA37
    INY                         ; EA3A
    LDA ($04),Y                 ; EA3B
    STA ObjSpeedYLo,X           ; EA3D
    BPL LEA47                   ; EA40
    LDA #$FF                    ; EA42
    STA ObjSpeedYHi,X           ; EA44
LEA47:
    INY                         ; EA47
    LDA #$00                    ; EA48
    STA ObjSpeedXHi,X           ; EA4A
    LDA ($04),Y                 ; EA4D
    STA ObjSpeedXFrac,X         ; EA4F
    INY                         ; EA52
    LDA ($04),Y                 ; EA53
    STA ObjSpeedXLo,X           ; EA55
    BPL LEA5F                   ; EA58
    LDA #$FF                    ; EA5A
    STA ObjSpeedXHi,X           ; EA5C
LEA5F:
    INY                         ; EA5F
    RTS                         ; EA60
ClearAllObjects:
    LDX #$00                    ; EA61
LEA63:
    JSR ClearObject             ; EA63
    INX                         ; EA66
    CPX #$08                    ; EA67
    BNE LEA63                   ; EA69
    RTS                         ; EA6B
; data region $03EA6C-$03EA6C (unused): bank 01F $EA6C: opcode of STA $04, the first instruction of the routine $EA6C (pointer = A * 4, then the speed setter $EA30) whose remaining bytes are the unused region at $03EA6D; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $EA6C; its CPU-read flag alone is the discarded read after the RTS at $EA6B
    .byte $85
; data region $03EA6D-$03EA88 (unused): routine at $EA6C that nothing calls: pointer ($04) = A * 4 (with no table base added) and JSR $EA30 with Y = 0 (set object speed from ($04)); the same code as $EB05 in Egg Catcher; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$30,$EA,$60
SpawnObjectSlot0:
    LDA #$00                    ; EA89
    STA $06                     ; EA8B
    LDA #$01                    ; EA8D
    STA $07                     ; EA8F
    JSR SpawnObject             ; EA91
    RTS                         ; EA94
SpawnObjectSlots1to5:
    LDA #$01                    ; EA95
    STA $06                     ; EA97
    LDA #$06                    ; EA99
    STA $07                     ; EA9B
    JSR SpawnObject             ; EA9D
    RTS                         ; EAA0
SpawnObjectSlots6to7:
    LDA #$06                    ; EAA1
    STA $06                     ; EAA3
    LDA #$08                    ; EAA5
    STA $07                     ; EAA7
    JSR SpawnObject             ; EAA9
    RTS                         ; EAAC
    LDA #$08                    ; EAAD
    STA $06                     ; EAAF
    LDA #$08                    ; EAB1
    STA $07                     ; EAB3
    JSR SpawnObject             ; EAB5
    RTS                         ; EAB8
    LDA #$08                    ; EAB9
    STA $06                     ; EABB
    LDA #$08                    ; EABD
    STA $07                     ; EABF
    JSR SpawnObject             ; EAC1
    RTS                         ; EAC4
SpawnObjectNoSlots:
; SpawnObject with $06=$07=8: no slot in range, so the loop runs X from 8 through 255 and 0-7 reading $0408-$04FF/$0400-$0407 as types (bug)
    LDA #$08                    ; EAC5
    STA $06                     ; EAC7
    LDA #$08                    ; EAC9
    STA $07                     ; EACB
    JSR SpawnObject             ; EACD
    RTS                         ; EAD0
SpawnObject:
    STX CurObjSlot              ; EAD1
    LDX $06                     ; EAD3
LEAD5:
    LDA ObjType,X               ; EAD5
    CMP #$FF                    ; EAD8
    BNE LEAE3                   ; EADA
    JSR InitObject              ; EADC
    LDX CurObjSlot              ; EADF
    SEC                         ; EAE1
    RTS                         ; EAE2
LEAE3:
    INX                         ; EAE3
    CPX $07                     ; EAE4
    BNE LEAD5                   ; EAE6
    LDX CurObjSlot              ; EAE8
    CLC                         ; EAEA
    RTS                         ; EAEB
InitObject:
    LDY #$00                    ; EAEC
    LDA ($04),Y                 ; EAEE
    STA ObjType,X               ; EAF0
    INY                         ; EAF3
    LDA ($04),Y                 ; EAF4
    STA ObjAction,X             ; EAF6
    INY                         ; EAF9
    LDA ($04),Y                 ; EAFA
    STA ObjAnimSet,X            ; EAFC
    INY                         ; EAFF
    LDA ($04),Y                 ; EB00
    STA ObjAngle,X              ; EB02
    INY                         ; EB05
    LDA ($04),Y                 ; EB06
    STA ObjYLo,X                ; EB08
    INY                         ; EB0B
    LDA ($04),Y                 ; EB0C
    STA ObjYHi,X                ; EB0E
    INY                         ; EB11
    LDA ($04),Y                 ; EB12
    STA ObjXLo,X                ; EB14
    INY                         ; EB17
    LDA ($04),Y                 ; EB18
    STA ObjXHi,X                ; EB1A
    INY                         ; EB1D
    LDA ($04),Y                 ; EB1E
    STA ObjHitClass,X           ; EB20
    INY                         ; EB23
    LDA ($04),Y                 ; EB24
    STA ObjFlags,X              ; EB26
    INY                         ; EB29
    LDA ($04),Y                 ; EB2A
    STA ObjHealth,X             ; EB2C
    INY                         ; EB2F
    LDA ($04),Y                 ; EB30
    STA ObjDamage,X             ; EB32
    INY                         ; EB35
    LDA ($04),Y                 ; EB36
    STA ObjProBank,X            ; EB38
    INY                         ; EB3B
    LDA ($04),Y                 ; EB3C
    STA ObjFrameBank,X          ; EB3E
    INY                         ; EB41
    LDA ($04),Y                 ; EB42
    STA ObjSpriteAttr,X         ; EB44
    INY                         ; EB47
    LDA ($04),Y                 ; EB48
    STA ObjInitByte15,X         ; EB4A
    LDA CurObjSlot              ; EB4D
    STA ObjParent,X             ; EB4F
    LDA #$80                    ; EB52
    STA ObjConvert,X            ; EB54
    RTS                         ; EB57
CheckAnimLastTick:
; Z set when both the frame index $0478 and the tick $0468 are one short of their counts $0480/$0470 (animation about to wrap)
    LDA ObjAnimFrame,X          ; EB58
    CLC                         ; EB5B
    ADC #$01                    ; EB5C
    CMP ObjAnimFrames,X         ; EB5E
    BNE LEB6C                   ; EB61
    LDA ObjAnimTick,X           ; EB63
    CLC                         ; EB66
    ADC #$01                    ; EB67
    CMP ObjAnimTicks,X          ; EB69
LEB6C:
    RTS                         ; EB6C
; data region $03EB6D-$03EB6D (unused): bank 01F $EB6D: opcode of LDA $0488,X, the first instruction of the routine $EB6D (OR of the six speed bytes of object X) whose remaining bytes are the unused region at $03EB6E; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $EB6D; its CPU-read flag alone is the discarded read after the RTS at $EB6C
    .byte $BD
; data region $03EB6E-$03EB7F (unused): routine at $EB6D that nothing calls: OR of the six speed bytes $0488-$04B0 of object X (is it moving), RTS; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $88,$04,$1D,$90,$04,$1D,$98,$04,$1D,$A0,$04,$1D,$A8,$04,$1D,$B0
    .byte $04,$60
DoNothing:
; a lone RTS; every object spawn calls it just before SpawnObject*
    RTS                         ; EB80
GetObjectPosition:
    LDA ObjYLo,X                ; EB81
    STA HitCenterY              ; EB84
    LDA ObjYHi,X                ; EB86
    STA HitCenterY+1            ; EB89
    LDA ObjXLo,X                ; EB8B
    STA HitCenterX              ; EB8E
    LDA ObjXHi,X                ; EB90
    STA HitCenterX+1            ; EB93
    RTS                         ; EB95
GetObjectBottomPoint:
; $12/$13 = Y + A + bottom extent ($0540, $0530 if V-flipped), $14/$15 = X
    STA $0F                     ; EB96
    LDA ObjFlags,X              ; EB98
    AND #$80                    ; EB9B
    CMP #$80                    ; EB9D
    LDA ObjHitBottom,X          ; EB9F
    BCC LEBA7                   ; EBA2
    LDA ObjHitTop,X             ; EBA4
LEBA7:
    CLC                         ; EBA7
    ADC ObjYLo,X                ; EBA8
    ADC $0F                     ; EBAB
    STA HitCenterY              ; EBAD
    LDA ObjYHi,X                ; EBAF
    ADC #$00                    ; EBB2
    STA HitCenterY+1            ; EBB4
    LDA ObjXLo,X                ; EBB6
    STA HitCenterX              ; EBB9
    LDA ObjXHi,X                ; EBBB
    STA HitCenterX+1            ; EBBE
    RTS                         ; EBC0
GetObjectTopPoint:
; $12/$13 = Y - top extent ($0530, $0540 if V-flipped), $14/$15 = X
    LDA ObjFlags,X              ; EBC1
    AND #$80                    ; EBC4
    CMP #$80                    ; EBC6
    LDA ObjHitTop,X             ; EBC8
    BCC LEBD0                   ; EBCB
    LDA ObjHitBottom,X          ; EBCD
LEBD0:
    STA $0F                     ; EBD0
    LDA ObjYLo,X                ; EBD2
    SEC                         ; EBD5
    SBC $0F                     ; EBD6
    STA HitCenterY              ; EBD8
    LDA ObjYHi,X                ; EBDA
    SBC #$00                    ; EBDD
    STA HitCenterY+1            ; EBDF
    LDA ObjXLo,X                ; EBE1
    STA HitCenterX              ; EBE4
    LDA ObjXHi,X                ; EBE6
    STA HitCenterX+1            ; EBE9
    RTS                         ; EBEB
GetObjectRightPoint:
; $12/$13 = Y, $14/$15 = X + right extent ($0548, $0538 if H-flipped)
    LDA ObjYLo,X                ; EBEC
    STA HitCenterY              ; EBEF
    LDA ObjYHi,X                ; EBF1
    STA HitCenterY+1            ; EBF4
    LDA ObjFlags,X              ; EBF6
    AND #$40                    ; EBF9
    CMP #$40                    ; EBFB
    LDA ObjHitRight,X           ; EBFD
    BCC LEC05                   ; EC00
    LDA ObjHitLeft,X            ; EC02
LEC05:
    CLC                         ; EC05
    ADC ObjXLo,X                ; EC06
    STA HitCenterX              ; EC09
    LDA ObjXHi,X                ; EC0B
    ADC #$00                    ; EC0E
    STA HitCenterX+1            ; EC10
    RTS                         ; EC12
GetObjectLeftPoint:
; $12/$13 = Y, $14/$15 = X - left extent ($0538, $0548 if H-flipped)
    LDA ObjYLo,X                ; EC13
    STA HitCenterY              ; EC16
    LDA ObjYHi,X                ; EC18
    STA HitCenterY+1            ; EC1B
    LDA ObjFlags,X              ; EC1D
    AND #$40                    ; EC20
    CMP #$40                    ; EC22
    LDA ObjHitLeft,X            ; EC24
    BCC LEC2C                   ; EC27
    LDA ObjHitRight,X           ; EC29
LEC2C:
    STA $0F                     ; EC2C
    LDA ObjXLo,X                ; EC2E
    SEC                         ; EC31
    SBC $0F                     ; EC32
    STA HitCenterX              ; EC34
    LDA ObjXHi,X                ; EC36
    SBC #$00                    ; EC39
    STA HitCenterX+1            ; EC3B
    RTS                         ; EC3D
; data region $03EC3E-$03EC3E (unused): bank 01F $EC3E: opcode of LDA $0460,X, the first instruction of the routine $EC3E (the object's point ahead) whose remaining bytes start the unused region at $03EC3F: its only callers are the JSR $EC3E at $EF4E, $EFE4 and $F0A3, all inside the kernel object-against-map collision code that nothing calls (unused regions at $03EEA5 and $03F079); its CPU-read flag alone is the discarded read after the RTS at $EC3D
    .byte $BD
; data region $03EC3F-$03EC56 (unused): routines $EC3E and $EC77 (the object's point ahead to the right and left, by the facing bit $0460 and the widths $0530/$0540), called only from the kernel object-against-map collision code (points ahead of the object at $EC3E/$EC77, GetObjectBottomPoint and GetCollisionAtPoint, the metatile class & 7 through JumpTableA, snap or stop the object): its entries $EEA4, $EEDA, $EEF7, $EF14, $EF31, $EFDD, $F02B, $F05E, $F078 and $F1B3-$F1DC have no caller (no operand, data word or immediate pair in banks 010-01F apart from their own jump tables); the same code as $EC3E-$F2AB in Egg Catcher
    .byte $60,$04,$29,$80,$C9,$80,$BD,$40,$05,$90,$03,$BD,$30,$05,$18,$7D
    .byte $20,$04,$85,$12,$BD,$28,$04,$69,$00,$85,$13,$BD,$60,$04,$29,$40
    .byte $C9,$40,$BD,$48,$05,$90,$03,$BD,$38,$05,$18,$7D,$38,$04,$85,$14
    .byte $BD,$40,$04,$69,$00,$85,$15,$60,$BD,$60,$04,$29,$80,$C9,$80,$BD
; data region $03EC7F-$03EC8F (unused): routines $EC3E and $EC77 (the object's point ahead to the right and left, by the facing bit $0460 and the widths $0530/$0540), called only from the kernel object-against-map collision code (points ahead of the object at $EC3E/$EC77, GetObjectBottomPoint and GetCollisionAtPoint, the metatile class & 7 through JumpTableA, snap or stop the object): its entries $EEA4, $EEDA, $EEF7, $EF14, $EF31, $EFDD, $F02B, $F05E, $F078 and $F1B3-$F1DC have no caller (no operand, data word or immediate pair in banks 010-01F apart from their own jump tables); the same code as $EC3E-$F2AB in Egg Catcher
    .byte $40,$05,$90,$03,$BD,$30,$05,$18,$7D,$20,$04,$85,$12,$BD,$28,$04
    .byte $69,$00,$85,$13,$BD,$60,$04,$29,$40,$C9,$40,$BD,$38,$05,$90,$03
    .byte $BD,$48,$05,$85,$0F,$BD,$38,$04,$38,$E5,$0F,$85
; data region $03ECAB-$03ECB2 (unused): routines $EC3E and $EC77 (the object's point ahead to the right and left, by the facing bit $0460 and the widths $0530/$0540), called only from the kernel object-against-map collision code (points ahead of the object at $EC3E/$EC77, GetObjectBottomPoint and GetCollisionAtPoint, the metatile class & 7 through JumpTableA, snap or stop the object): its entries $EEA4, $EEDA, $EEF7, $EF14, $EF31, $EFDD, $F02B, $F05E, $F078 and $F1B3-$F1DC have no caller (no operand, data word or immediate pair in banks 010-01F apart from their own jump tables); the same code as $EC3E-$F2AB in Egg Catcher
    .byte $12,$BD,$40,$04,$E9,$00,$85,$13,$60
GetObjectTopRightPoint:
; $12/$13 = Y - top extent, $14/$15 = X + right extent
    LDA ObjFlags,X              ; ECB4
    AND #$80                    ; ECB7
    CMP #$80                    ; ECB9
    LDA ObjHitTop,X             ; ECBB
    BCC LECC3                   ; ECBE
    LDA ObjHitBottom,X          ; ECC0
LECC3:
    STA $0F                     ; ECC3
    LDA ObjYLo,X                ; ECC5
    SEC                         ; ECC8
    SBC $0F                     ; ECC9
    STA HitCenterY              ; ECCB
    LDA ObjYHi,X                ; ECCD
    SBC #$00                    ; ECD0
    STA HitCenterY+1            ; ECD2
    LDA ObjFlags,X              ; ECD4
    AND #$40                    ; ECD7
    CMP #$40                    ; ECD9
    LDA ObjHitRight,X           ; ECDB
    BCC LECE3                   ; ECDE
    LDA ObjHitLeft,X            ; ECE0
LECE3:
    CLC                         ; ECE3
    ADC ObjXLo,X                ; ECE4
    STA HitCenterX              ; ECE7
    LDA ObjXHi,X                ; ECE9
    ADC #$00                    ; ECEC
    STA HitCenterX+1            ; ECEE
    RTS                         ; ECF0
GetObjectTopLeftPoint:
; $12/$13 = Y - top extent, $14/$15 = X - left extent
    LDA ObjFlags,X              ; ECF1
    AND #$80                    ; ECF4
    CMP #$80                    ; ECF6
    LDA ObjHitTop,X             ; ECF8
    BCC LED00                   ; ECFB
    LDA ObjHitBottom,X          ; ECFD
LED00:
    STA $0F                     ; ED00
    LDA ObjYLo,X                ; ED02
    SEC                         ; ED05
    SBC $0F                     ; ED06
    STA HitCenterY              ; ED08
    LDA ObjYHi,X                ; ED0A
    SBC #$00                    ; ED0D
    STA HitCenterY+1            ; ED0F
    LDA ObjFlags,X              ; ED11
    AND #$40                    ; ED14
    CMP #$40                    ; ED16
    LDA ObjHitLeft,X            ; ED18
    BCC LED20                   ; ED1B
    LDA ObjHitRight,X           ; ED1D
LED20:
    STA $0F                     ; ED20
    LDA ObjXLo,X                ; ED22
    SEC                         ; ED25
    SBC $0F                     ; ED26
    STA HitCenterX              ; ED28
    LDA ObjXHi,X                ; ED2A
    SBC #$00                    ; ED2D
    STA HitCenterX+1            ; ED2F
    RTS                         ; ED31
GetCollisionAtPoint:
; $0E = collision byte at point $12-$15: from the touching object's own map (GetObjectMapCollision), else the background map (GetMapCollision)
    LDA #$00                    ; ED32
    STA $0E                     ; ED34
    JSR GetObjectMapCollision   ; ED36
    BCS LED3E                   ; ED39
    JSR GetMapCollision         ; ED3B
LED3E:
    RTS                         ; ED3E
GetObjectMapCollision:
; object $05F0,X with $04E8 bits 4-5: tests the point against its hitbox and reads its collision table ($0520/$0528 in bank $0550); carry set if found
    LDA ObjClearMark,X          ; ED3F
    CMP #$FF                    ; ED42
    BNE LED48                   ; ED44
    CLC                         ; ED46
    RTS                         ; ED47
LED48:
    TAY                         ; ED48
    LDA ObjHitClass,Y           ; ED49
    AND #$30                    ; ED4C
    BNE LED52                   ; ED4E
    CLC                         ; ED50
    RTS                         ; ED51
LED52:
    LDA ObjFlags,Y              ; ED52
    AND #$80                    ; ED55
    CMP #$80                    ; ED57
    LDA ObjHitBottom2,Y         ; ED59
    BCC LED61                   ; ED5C
    LDA ObjHitTop2,Y            ; ED5E
LED61:
    CLC                         ; ED61
    ADC ObjYLo,Y                ; ED62
    CLC                         ; ED65
    SBC HitCenterY+1            ; ED66
    BCS LED6C                   ; ED68
    CLC                         ; ED6A
    RTS                         ; ED6B
LED6C:
    LDA ObjFlags,Y              ; ED6C
    AND #$80                    ; ED6F
    CMP #$80                    ; ED71
    LDA ObjHitTop2,Y            ; ED73
    BCC LED7B                   ; ED76
    LDA ObjHitBottom2,Y         ; ED78
LED7B:
    EOR #$FF                    ; ED7B
    CLC                         ; ED7D
    ADC #$01                    ; ED7E
    CLC                         ; ED80
    ADC ObjYLo,Y                ; ED81
    SEC                         ; ED84
    SBC HitCenterY+1            ; ED85
    BCC LED8B                   ; ED87
    CLC                         ; ED89
    RTS                         ; ED8A
LED8B:
    EOR #$FF                    ; ED8B
    CLC                         ; ED8D
    ADC #$01                    ; ED8E
    LSR A                       ; ED90
    LSR A                       ; ED91
    LSR A                       ; ED92
    STA $07                     ; ED93
    LDA ObjFlags,Y              ; ED95
    AND #$40                    ; ED98
    CMP #$40                    ; ED9A
    LDA ObjHitRight2,Y          ; ED9C
    BCC LEDA4                   ; ED9F
    LDA ObjHitLeft2,Y           ; EDA1
LEDA4:
    CLC                         ; EDA4
    ADC ObjXLo,Y                ; EDA5
    CLC                         ; EDA8
    SBC HitCenterY              ; EDA9
    BCS LEDAF                   ; EDAB
    CLC                         ; EDAD
    RTS                         ; EDAE
LEDAF:
    LDA ObjFlags,Y              ; EDAF
    AND #$40                    ; EDB2
    CMP #$40                    ; EDB4
    LDA ObjHitLeft2,Y           ; EDB6
    BCC LEDBE                   ; EDB9
    LDA ObjHitBottom2,Y         ; EDBB
LEDBE:
    EOR #$FF                    ; EDBE
    CLC                         ; EDC0
    ADC #$01                    ; EDC1
    CLC                         ; EDC3
    ADC ObjXLo,Y                ; EDC4
    SEC                         ; EDC7
    SBC HitCenterY              ; EDC8
    BCC LEDCE                   ; EDCA
    CLC                         ; EDCC
    RTS                         ; EDCD
LEDCE:
    EOR #$FF                    ; EDCE
    CLC                         ; EDD0
    ADC #$01                    ; EDD1
    LSR A                       ; EDD3
    LSR A                       ; EDD4
    LSR A                       ; EDD5
    STA $06                     ; EDD6
    LDA ObjHitTop2,Y            ; EDD8
    CLC                         ; EDDB
    ADC ObjHitBottom2,Y         ; EDDC
    LSR A                       ; EDDF
    LSR A                       ; EDE0
    LSR A                       ; EDE1
    STA $0F                     ; EDE2
    LDA ObjFlags,Y              ; EDE4
    AND #$80                    ; EDE7
    BEQ LEDF2                   ; EDE9
    LDA $0F                     ; EDEB
    CLC                         ; EDED
    SBC $07                     ; EDEE
    STA $07                     ; EDF0
LEDF2:
    LDA ObjHitLeft2,Y           ; EDF2
    CLC                         ; EDF5
    ADC ObjHitRight2,Y          ; EDF6
    LSR A                       ; EDF9
    LSR A                       ; EDFA
    LSR A                       ; EDFB
    STA $0E                     ; EDFC
    LDA ObjFlags,Y              ; EDFE
    AND #$40                    ; EE01
    BEQ LEE0C                   ; EE03
    LDA $0E                     ; EE05
    CLC                         ; EE07
    SBC $06                     ; EE08
    STA $06                     ; EE0A
LEE0C:
    LDA $07                     ; EE0C
    BEQ LEE1B                   ; EE0E
    LDA $06                     ; EE10
    CLC                         ; EE12
    ADC $0E                     ; EE13
    STA $06                     ; EE15
    DEC $07                     ; EE17
    BNE LEE0C                   ; EE19
LEE1B:
    LDA ObjProBank,Y            ; EE1B
    STA Bank8000Number          ; EE1E
    JSR MapRom8000              ; EE20
    LDA ObjDataPtrLo,Y          ; EE23
    STA $04                     ; EE26
    LDA ObjDataPtrHi,Y          ; EE28
    STA $05                     ; EE2B
    LDY $06                     ; EE2D
    LDA ($04),Y                 ; EE2F
    STA $0E                     ; EE31
    LDA ObjProBank,X            ; EE33
    STA Bank8000Number          ; EE36
    JSR MapRom8000              ; EE38
    SEC                         ; EE3B
    RTS                         ; EE3C
GetMapCollision:
; map bank $7D: screen ($13 * width $6B + $15) from table ($74), metatile at ($12,$14), quadrant from bit 3 of each, table ($78) -> $0E
    LDA MapBank                 ; EE3D
    STA Bank8000Number          ; EE3F
    JSR MapRom8000              ; EE41
    LDA HitCenterY+1            ; EE44
    STA $00                     ; EE46
    LDA MapWidth                ; EE48
    STA $01                     ; EE4A
    JSR Multiply8x8             ; EE4C
    LDA $02                     ; EE4F
    CLC                         ; EE51
    ADC HitCenterX+1            ; EE52
    ASL A                       ; EE54
    TAY                         ; EE55
    LDA (MapCollisionScreens),Y ; EE56
    STA $04                     ; EE58
    INY                         ; EE5A
    LDA (MapCollisionScreens),Y ; EE5B
    STA $05                     ; EE5D
    LDA HitCenterY              ; EE5F
    AND #$F0                    ; EE61
    STA $0F                     ; EE63
    LDA HitCenterX              ; EE65
    LSR A                       ; EE67
    LSR A                       ; EE68
    LSR A                       ; EE69
    LSR A                       ; EE6A
    CLC                         ; EE6B
    ADC $0F                     ; EE6C
    TAY                         ; EE6E
    LDA ($04),Y                 ; EE6F
    STA $04                     ; EE71
    LDA #$00                    ; EE73
    STA $05                     ; EE75
    ASL $04                     ; EE77
    ROL $05                     ; EE79
    ASL $04                     ; EE7B
    ROL $05                     ; EE7D
    LDA $04                     ; EE7F
    CLC                         ; EE81
    ADC MapCollisionBase        ; EE82
    STA $04                     ; EE84
    LDA $05                     ; EE86
    ADC MapCollisionBase+1      ; EE88
    STA $05                     ; EE8A
    LDA HitCenterY              ; EE8C
    AND #$08                    ; EE8E
    LSR A                       ; EE90
    LSR A                       ; EE91
    STA $0F                     ; EE92
    LDA HitCenterX              ; EE94
    AND #$08                    ; EE96
    LSR A                       ; EE98
    LSR A                       ; EE99
    LSR A                       ; EE9A
    CLC                         ; EE9B
    ADC $0F                     ; EE9C
    TAY                         ; EE9E
    LDA ($04),Y                 ; EE9F
    STA $0E                     ; EEA1
    RTS                         ; EEA3
; data region $03EEA4-$03EEA4 (unused): bank 01F $EEA4: opcode of LDA #$00, the first instruction of the entry $EEA4 of the kernel object-against-map collision code whose remaining bytes are the unused region at $03EEA5; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $EEA4; its CPU-read flag alone is the discarded read after the RTS at $EEA3
    .byte $A9
; data region $03EEA5-$03F011 (unused): part of the kernel object-against-map collision code (points ahead of the object at $EC3E/$EC77, GetObjectBottomPoint and GetCollisionAtPoint, the metatile class & 7 through JumpTableA, snap or stop the object): its entries $EEA4, $EEDA, $EEF7, $EF14, $EF31, $EFDD, $F02B, $F05E, $F078 and $F1B3-$F1DC have no caller (no operand, data word or immediate pair in banks 010-01F apart from their own jump tables); the same code as $EC3E-$F2AB in Egg Catcher
    .byte $00,$20,$96,$EB,$20,$32,$ED,$A5,$0E,$29,$07,$20,$A0,$E1,$BD,$EE
    .byte $74,$EF,$91,$EF,$93,$EF,$B8,$EF,$A9,$F8,$20,$96,$EB,$20,$32,$ED
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$0D,$BD,$20,$04,$18,$69,$F8,$9D,$20
    .byte $04,$20,$93,$EF,$60,$A9,$F8,$20,$96,$EB,$20,$32,$ED,$A5,$0E,$29
    .byte $07,$C9,$04,$D0,$0D,$BD,$20,$04,$18,$69,$F8,$9D,$20,$04,$20,$B8
    .byte $EF,$60,$A9,$08,$20,$96,$EB,$20,$32,$ED,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$0D,$BD,$20,$04,$18,$69,$08,$9D,$20,$04,$20,$74,$EF,$60,$A9
    .byte $08,$20,$96,$EB,$20,$32,$ED,$A5,$0E,$29,$07,$C9,$03,$D0,$0D,$BD
    .byte $20,$04,$18,$69,$08,$9D,$20,$04,$20,$93,$EF,$60,$A9,$08,$20,$96
    .byte $EB,$20,$32,$ED,$A5,$0E,$29,$07,$C9,$04,$D0,$0D,$BD,$20,$04,$18
    .byte $69,$08,$9D,$20,$04,$20,$B8,$EF,$60,$20,$3E,$EC,$20,$32,$ED,$A5
    .byte $0E,$29,$07,$C9,$01,$D0,$04,$20,$74,$EF,$60,$20,$77,$EC,$20,$32
    .byte $ED,$A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$74,$EF,$60,$18,$60,$BD
    .byte $F0,$05,$C9,$FF,$D0,$14,$BD,$20,$04,$18,$65,$1B,$29,$07,$49,$FF
    .byte $18,$69,$01,$18,$7D,$20,$04,$9D,$20,$04,$38,$60,$18,$60,$BD,$38
    .byte $04,$18,$65,$1A,$29,$07,$85,$10,$BD,$20,$04,$18,$65,$1B,$29,$07
    .byte $85,$11,$BD,$20,$04,$18,$69,$07,$38,$E5,$11,$38,$E5,$10,$9D,$20
    .byte $04,$38,$60,$BD,$38,$04,$18,$65,$1A,$29,$07,$85,$10,$BD,$20,$04
    .byte $18,$65,$1B,$29,$07,$85,$11,$BD,$20,$04,$18,$69,$00,$38,$E5,$11
    .byte $18,$65,$10,$9D,$20,$04,$38,$60,$BD,$90,$05,$C9,$80,$B0,$16,$20
    .byte $3E,$EC,$20,$32,$ED,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20,$1E,$EA
    .byte $20,$00,$EA,$38,$60,$20,$77,$EC,$20,$32,$ED,$A5,$0E,$29,$07,$C9
    .byte $02,$D0,$08,$20,$1E,$EA,$20,$00,$EA,$38,$60,$18,$60
ReadPadFacing:
; Right held: sets $04B8 bit 0; Left held: sets $04B8 bit 1; both branches rewrite $34 as Right-only (AND #$FD ORA #$01; the Left branch looks like a copy-paste slip)
    LDA PadHeld1                ; F012
    AND #$01                    ; F014
    BEQ LF02B                   ; F016
    LDA PadHeld1                ; F018
    AND #$FD                    ; F01A
    ORA #$01                    ; F01C
    STA PadHeld1                ; F01E
    LDA ObjConvert,X            ; F020
    AND #$FD                    ; F023
    ORA #$01                    ; F025
    STA ObjConvert,X            ; F027
    RTS                         ; F02A
LF02B:
    LDA PadHeld1                ; F02B
    AND #$02                    ; F02D
    BEQ LF043                   ; F02F
    LDA PadHeld1                ; F031
    AND #$FD                    ; F033
    ORA #$01                    ; F035
    STA PadHeld1                ; F037
    LDA ObjConvert,X            ; F039
    AND #$FE                    ; F03C
    ORA #$02                    ; F03E
    STA ObjConvert,X            ; F040
LF043:
    RTS                         ; F043
ApplyObjectFacing:
; $04B8 bit 0: clear H-flip bits $40/$02 of $0460; bit 1: set them; clears the request bit
    LDA ObjConvert,X            ; F044
    AND #$01                    ; F047
    BEQ LF05E                   ; F049
    LDA ObjConvert,X            ; F04B
    AND #$FE                    ; F04E
    STA ObjConvert,X            ; F050
    LDA ObjFlags,X              ; F053
    AND #$BF                    ; F056
    AND #$FD                    ; F058
    STA ObjFlags,X              ; F05A
    RTS                         ; F05D
LF05E:
    LDA ObjConvert,X            ; F05E
    AND #$02                    ; F061
    BEQ LF077                   ; F063
    LDA ObjConvert,X            ; F065
    AND #$FD                    ; F068
    STA ObjConvert,X            ; F06A
    LDA ObjFlags,X              ; F06D
    ORA #$40                    ; F070
    ORA #$02                    ; F072
    STA ObjFlags,X              ; F074
LF077:
    RTS                         ; F077
; data region $03F078-$03F078 (unused): bank 01F $F078: opcode of LDA $83, the first instruction of the entry $F078 of the kernel object-against-map collision code whose remaining bytes are the unused region at $03F079; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $F078 (the byte pairs $78,$F0 at $F0F5 and $F143 are CMP #$78 / BEQ inside that code); its CPU-read flag alone is the discarded read after the RTS at $F077
    .byte $A5
; data region $03F079-$03F1EF (unused): part of the kernel object-against-map collision code (points ahead of the object at $EC3E/$EC77, GetObjectBottomPoint and GetCollisionAtPoint, the metatile class & 7 through JumpTableA, snap or stop the object): its entries $EEA4, $EEDA, $EEF7, $EF14, $EF31, $EFDD, $F02B, $F05E, $F078 and $F1B3-$F1DC have no caller (no operand, data word or immediate pair in banks 010-01F apart from their own jump tables); the same code as $EC3E-$F2AB in Egg Catcher
    .byte $83,$C9,$80,$D0,$1D,$20,$9C,$F0,$BD,$B8,$04,$29,$40,$F0,$13,$20
    .byte $CA,$F0,$20,$00,$F1,$BD,$78,$05,$85,$7A,$BD,$90,$05,$85,$7B,$20
    .byte $36,$F1,$60,$BD,$90,$05,$C9,$80,$B0,$10,$20,$3E,$EC,$A5,$12,$C9
    .byte $F8,$90,$06,$20,$1E,$EA,$20,$00,$EA,$60,$BD,$90,$05,$C9,$80,$90
    .byte $F9,$20,$77,$EC,$A5,$12,$C9,$08,$B0,$06,$20,$1E,$EA,$20,$00,$EA
    .byte $60,$BD,$78,$05,$C9,$80,$B0,$13,$A5,$7C,$29,$04,$F0,$07,$BD,$20
    .byte $04,$C9,$78,$B0,$06,$A9,$00,$9D,$78,$05,$60,$BD,$78,$05,$C9,$80
    .byte $90,$14,$A5,$7C,$29,$08,$F0,$09,$BD,$20,$04,$C9,$78,$F0,$07,$90
    .byte $05,$A9,$00,$9D,$78,$05,$60,$BD,$90,$05,$C9,$80,$B0,$13,$A5,$7C
    .byte $29,$01,$F0,$07,$BD,$38,$04,$C9,$80,$B0,$06,$A9,$00,$9D,$90,$05
    .byte $60,$BD,$90,$05,$C9,$80,$90,$14,$A5,$7C,$29,$02,$F0,$09,$BD,$38
    .byte $04,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D,$90,$05,$60,$A5,$7C,$29
    .byte $04,$F0,$13,$BD,$20,$04,$38,$E5,$7A,$C9,$78,$F0,$09,$90,$07,$A5
    .byte $7A,$18,$69,$01,$85,$7A,$A5,$7C,$29,$08,$F0,$11,$BD,$20,$04,$38
    .byte $E5,$7A,$C9,$78,$B0,$07,$A5,$7A,$38,$E9,$01,$85,$7A,$A5,$7C,$29
    .byte $04,$F0,$13,$BD,$38,$04,$38,$E5,$7B,$C9,$80,$F0,$09,$90,$07,$A5
    .byte $7B,$18,$69,$01,$85,$7B,$A5,$7C,$29,$02,$F0,$11,$BD,$38,$04,$38
    .byte $E5,$7B,$C9,$80,$B0,$07,$A5,$7B,$38,$E9,$01,$85,$7B,$60,$20,$00
    .byte $EA,$A5,$34,$29,$01,$F0,$12,$A9,$00,$9D,$A0,$04,$A9,$01,$9D,$A8
    .byte $04,$A9,$00,$9D,$B0,$04,$20,$44,$F0,$60,$BD,$90,$04,$29,$80,$F0
    .byte $29,$BD,$20,$04,$38,$E9,$18,$C9,$08,$B0,$09,$A9,$00,$9D,$90,$04
    .byte $9D,$98,$04,$60,$A5,$34,$29,$80,$D0,$08,$A9,$00,$9D,$90,$04,$9D
    .byte $98,$04,$60,$BD,$90,$04,$29,$80,$D0,$0C,$BD,$90,$04,$C9,$07,$90
    .byte $05,$A9,$00,$9D,$88,$04,$60
GetMetatileAtPoint:
; $0E = 0, then GetMetatileAtPointRaw
    LDA #$00                    ; F1F0
    STA $0E                     ; F1F2
    JSR GetMetatileAtPointRaw   ; F1F4
    RTS                         ; F1F7
GetMetatileAtPointRaw:
; map bank $7D: screen ($13 * $6B + $15) from table ($6E), metatile byte at ($12 & $F0) + ($14 >> 4) -> $0E
    LDA MapBank                 ; F1F8
    STA Bank8000Number          ; F1FA
    JSR MapRom8000              ; F1FC
    LDA HitCenterY+1            ; F1FF
    STA $00                     ; F201
    LDA MapWidth                ; F203
    STA $01                     ; F205
    JSR Multiply8x8             ; F207
    LDA $02                     ; F20A
    CLC                         ; F20C
    ADC HitCenterX+1            ; F20D
    ASL A                       ; F20F
    TAY                         ; F210
    LDA (MapScreenTable),Y      ; F211
    STA $04                     ; F213
    INY                         ; F215
    LDA (MapScreenTable),Y      ; F216
    STA $05                     ; F218
    LDA HitCenterY              ; F21A
    AND #$F0                    ; F21C
    STA $0F                     ; F21E
    LDA HitCenterX              ; F220
    LSR A                       ; F222
    LSR A                       ; F223
    LSR A                       ; F224
    LSR A                       ; F225
    CLC                         ; F226
    ADC $0F                     ; F227
    TAY                         ; F229
    LDA ($04),Y                 ; F22A
    STA $0E                     ; F22C
    RTS                         ; F22E
DrawObjects:
    LDA FrameBusy               ; F22F
    ORA #$20                    ; F231
    STA FrameBusy               ; F233
    LDX #$00                    ; F235
    STX CurObjSlot              ; F237
LF239:
    LDX CurObjSlot              ; F239
    LDA ObjConvert,X            ; F23B
    AND #$C0                    ; F23E
    BEQ LF28F                   ; F240
    LDA ObjFrame,X              ; F242
    CMP #$FF                    ; F245
    BEQ LF28F                   ; F247
    LDA ObjMoveMask,X           ; F249
    AND #$80                    ; F24C
    BNE LF270                   ; F24E
    LDA ObjYLo,X                ; F250
    SEC                         ; F253
    SBC CameraY                 ; F254
    STA ObjDispY,X              ; F256
    LDA ObjYHi,X                ; F259
    SBC CameraY+1               ; F25C
    BNE LF28F                   ; F25E
    LDA ObjXLo,X                ; F260
    SEC                         ; F263
    SBC CameraX                 ; F264
    STA ObjDispX,X              ; F266
    LDA ObjXHi,X                ; F269
    SBC CameraX+1               ; F26C
    BNE LF28F                   ; F26E
LF270:
    LDA ObjDispY,X              ; F270
    STA ObjRecord+4             ; F273
    LDA ObjDispX,X              ; F275
    STA ObjRecord+6             ; F278
    LDA ObjFlags,X              ; F27A
    STA ObjRecord+9             ; F27D
    LDA ObjSpriteAttr,X         ; F27F
    STA ObjRecord+14            ; F282
    LDA ObjFrameBank,X          ; F284
    STA Bank8000Number          ; F287
    JSR MapRom8000              ; F289
    JSR DrawObject              ; F28C
LF28F:
    LDX CurObjSlot              ; F28F
    INX                         ; F291
    STX CurObjSlot              ; F292
    CPX #$08                    ; F294
    BNE LF239                   ; F296
    LDA FrameBusy               ; F298
    AND #$DF                    ; F29A
    STA FrameBusy               ; F29C
    RTS                         ; F29E
DrawObject:
    LDA ObjFrame,X              ; F29F
    ASL A                       ; F2A2
    TAY                         ; F2A3
    LDA SpriteFrames,Y          ; F2A4
    STA $04                     ; F2A7
    LDA SpriteFrames+$1,Y       ; F2A9
    STA $05                     ; F2AC
    BCC LF2BA                   ; F2AE
    LDA SpriteFrames+$100,Y     ; F2B0
    STA $04                     ; F2B3
    LDA SpriteFrames+$101,Y     ; F2B5
    STA $05                     ; F2B8
LF2BA:
    LDA ObjHitClass,X           ; F2BA
    AND #$80                    ; F2BD
    BEQ LF2D2                   ; F2BF
    JSR SetObjectChrBanks       ; F2C1
    JSR SetObjectPalettes       ; F2C4
    JSR SetObjectHitbox         ; F2C7
    LDA ObjHitClass,X           ; F2CA
    AND #$7F                    ; F2CD
    STA ObjHitClass,X           ; F2CF
LF2D2:
    JSR DrawSpriteRecord        ; F2D2
    RTS                         ; F2D5
SetObjectHitbox:
    LDY #$0A                    ; F2D6
    LDA ($04),Y                 ; F2D8
    STA ObjHitTop,X             ; F2DA
    INY                         ; F2DD
    LDA ($04),Y                 ; F2DE
    STA ObjHitLeft,X            ; F2E0
    INY                         ; F2E3
    LDA ($04),Y                 ; F2E4
    STA ObjHitBottom,X          ; F2E6
    INY                         ; F2E9
    LDA ($04),Y                 ; F2EA
    STA ObjHitRight,X           ; F2EC
    INY                         ; F2EF
    LDA ($04),Y                 ; F2F0
    STA ObjHitTop2,X            ; F2F2
    INY                         ; F2F5
    LDA ($04),Y                 ; F2F6
    STA ObjHitLeft2,X           ; F2F8
    INY                         ; F2FB
    LDA ($04),Y                 ; F2FC
    STA ObjHitBottom2,X         ; F2FE
    INY                         ; F301
    LDA ($04),Y                 ; F302
    STA ObjHitRight2,X          ; F304
    RTS                         ; F307
SetObjectChrBanks:
    LDY #$00                    ; F308
    LDA ($04),Y                 ; F30A
    STA $00                     ; F30C
    INY                         ; F30E
    LDA ($04),Y                 ; F30F
    STA $01                     ; F311
SetSpriteChrBanks:
    LSR $01                     ; F313
    ROR $00                     ; F315
    LSR $01                     ; F317
    ROR $00                     ; F319
    LSR $01                     ; F31B
    ROR $00                     ; F31D
    LSR $01                     ; F31F
    ROR $00                     ; F321
    LSR $01                     ; F323
    ROR $00                     ; F325
    LSR $01                     ; F327
    ROR $00                     ; F329
    LDA $00                     ; F32B
    CLC                         ; F32D
    ADC #$20                    ; F32E
    STA $00                     ; F330
    LDA ObjRecord+14            ; F332
    AND #$07                    ; F334
    STA $01                     ; F336
    LDA ObjRecord+14            ; F338
    AND #$F0                    ; F33A
    LSR A                       ; F33C
    LSR A                       ; F33D
    LSR A                       ; F33E
    LSR A                       ; F33F
    LSR A                       ; F340
    LSR A                       ; F341
    TAY                         ; F342
LF343:
    LDA $00                     ; F343
    STA a:ChrBankRegs+2,Y       ; F345
    INY                         ; F348
    TYA                         ; F349
    AND #$03                    ; F34A
    TAY                         ; F34C
    INC $00                     ; F34D
    DEC $01                     ; F34F
    BNE LF343                   ; F351
    RTS                         ; F353
SetObjectPalettes:
    LDX #$00                    ; F354
    LDY #$02                    ; F356
    STY $03                     ; F358
SetObjectPalettesNext:
    LDY $03                     ; F35A
    LDA ($04),Y                 ; F35C
    STA $00                     ; F35E
    INY                         ; F360
    LDA ($04),Y                 ; F361
    STA $01                     ; F363
    INY                         ; F365
    STY $03                     ; F366
    LDA $00                     ; F368
    ORA $01                     ; F36A
    BEQ LF390                   ; F36C
    LDA $03                     ; F36E
    SEC                         ; F370
    SBC #$04                    ; F371
    ASL A                       ; F373
    CLC                         ; F374
    ADC #$10                    ; F375
    TAX                         ; F377
    LDY #$01                    ; F378
    INX                         ; F37A
    LDA ($00),Y                 ; F37B
    INY                         ; F37D
    STA PaletteCopy,X           ; F37E
    INX                         ; F381
    LDA ($00),Y                 ; F382
    INY                         ; F384
    STA PaletteCopy,X           ; F385
    INX                         ; F388
    LDA ($00),Y                 ; F389
    INY                         ; F38B
    STA PaletteCopy,X           ; F38C
    INX                         ; F38F
LF390:
    LDY $03                     ; F390
    CPY #$0A                    ; F392
    BNE SetObjectPalettesNext   ; F394
    LDX CurObjSlot              ; F396
    RTS                         ; F398
DrawSpriteRecord:
    LDY #$13                    ; F399
    LDA ($04),Y                 ; F39B
    STA $06                     ; F39D
    INY                         ; F39F
LF3A0:
    LDX OamRotateIndex          ; F3A0
    LDA ($04),Y                 ; F3A2
    CLC                         ; F3A4
    ADC ObjRecord+4             ; F3A5
    STA OAMSprites,X            ; F3A7
    INY                         ; F3AA
    LDA ($04),Y                 ; F3AB
    CLC                         ; F3AD
    ADC ObjRecord+6             ; F3AE
    STA OAMSprites+3,X          ; F3B0
    INY                         ; F3B3
    LDA ObjRecord+14            ; F3B4
    AND #$F0                    ; F3B6
    CLC                         ; F3B8
    ADC ($04),Y                 ; F3B9
    STA OAMSprites+1,X          ; F3BB
    INY                         ; F3BE
    LDA ObjRecord+9             ; F3BF
    AND #$01                    ; F3C1
    EOR ($04),Y                 ; F3C3
    STA OAMSprites+2,X          ; F3C5
    INY                         ; F3C8
    LDA ObjRecord+6             ; F3C9
    SEC                         ; F3CB
    SBC OAMSprites+3,X          ; F3CC
    BCS LF3D3                   ; F3CF
    EOR #$FF                    ; F3D1
LF3D3:
    CMP #$80                    ; F3D3
    BCC LF3DC                   ; F3D5
    LDA #$F4                    ; F3D7
    STA OAMSprites,X            ; F3D9
LF3DC:
    LDA OamRotateIndex          ; F3DC
    CLC                         ; F3DE
    ADC #$C4                    ; F3DF
    STA OamRotateIndex          ; F3E1
    DEC $06                     ; F3E3
    BNE LF3A0                   ; F3E5
    RTS                         ; F3E7
ClrACTFun:
    LDA #$F8                    ; F3E8
    STA OAMSprites              ; F3EA
    STA OAMSprites+4            ; F3ED
    STA OAMSprites+8            ; F3F0
    STA OAMSprites+12           ; F3F3
    STA OAMSprites+16           ; F3F6
    STA OAMSprites+20           ; F3F9
    STA OAMSprites+24           ; F3FC
    STA OAMSprites+28           ; F3FF
    STA OAMSprites+32           ; F402
    STA OAMSprites+36           ; F405
    STA OAMSprites+40           ; F408
    STA OAMSprites+44           ; F40B
    STA OAMSprites+48           ; F40E
    STA OAMSprites+52           ; F411
    STA OAMSprites+56           ; F414
    STA OAMSprites+60           ; F417
    STA OAMSprites+64           ; F41A
    STA OAMSprites+68           ; F41D
    STA OAMSprites+72           ; F420
    STA OAMSprites+76           ; F423
    STA OAMSprites+80           ; F426
    STA OAMSprites+84           ; F429
    STA OAMSprites+88           ; F42C
    STA OAMSprites+92           ; F42F
    STA OAMSprites+96           ; F432
    STA OAMSprites+100          ; F435
    STA OAMSprites+104          ; F438
    STA OAMSprites+108          ; F43B
    STA OAMSprites+112          ; F43E
    STA OAMSprites+116          ; F441
    STA OAMSprites+120          ; F444
    STA OAMSprites+124          ; F447
    STA OAMSprites+128          ; F44A
    STA OAMSprites+132          ; F44D
    STA OAMSprites+136          ; F450
    STA OAMSprites+140          ; F453
    STA OAMSprites+144          ; F456
    STA OAMSprites+148          ; F459
    STA OAMSprites+152          ; F45C
    STA OAMSprites+156          ; F45F
    STA OAMSprites+160          ; F462
    STA OAMSprites+164          ; F465
    STA OAMSprites+168          ; F468
    STA OAMSprites+172          ; F46B
    STA OAMSprites+176          ; F46E
    STA OAMSprites+180          ; F471
    STA OAMSprites+184          ; F474
    STA OAMSprites+188          ; F477
    STA OAMSprites+192          ; F47A
    STA OAMSprites+196          ; F47D
    STA OAMSprites+200          ; F480
    STA OAMSprites+204          ; F483
    STA OAMSprites+208          ; F486
    STA OAMSprites+212          ; F489
    STA OAMSprites+216          ; F48C
    STA OAMSprites+220          ; F48F
    STA OAMSprites+224          ; F492
    STA OAMSprites+228          ; F495
    STA OAMSprites+232          ; F498
    STA OAMSprites+236          ; F49B
    STA OAMSprites+240          ; F49E
    STA OAMSprites+244          ; F4A1
    STA OAMSprites+248          ; F4A4
    STA OAMSprites+252          ; F4A7
    LDA OamRotateIndex          ; F4AA
    CLC                         ; F4AC
    ADC #$4C                    ; F4AD
    STA OamRotateIndex          ; F4AF
    RTS                         ; F4B1
DrawSpriteByIndex:
    ASL A                       ; F4B2
    TAY                         ; F4B3
    LDA SpriteFrames,Y          ; F4B4
    STA $04                     ; F4B7
    LDA SpriteFrames+$1,Y       ; F4B9
    STA $05                     ; F4BC
    BCC LF4CA                   ; F4BE
    LDA SpriteFrames+$100,Y     ; F4C0
    STA $04                     ; F4C3
    LDA SpriteFrames+$101,Y     ; F4C5
    STA $05                     ; F4C8
LF4CA:
    JSR DrawSpriteRecord        ; F4CA
    RTS                         ; F4CD
LoadSpritePalettes:
; 16 bytes from ($04) to $0170 (sprite palettes), then copies the backdrop $0160 into $0170/$0174/$0178/$017C
    LDA #$60                    ; F4CE
    CLC                         ; F4D0
    ADC #$10                    ; F4D1
    STA $02                     ; F4D3
    LDA #$01                    ; F4D5
    ADC #$00                    ; F4D7
    STA $03                     ; F4D9
    LDA #$10                    ; F4DB
    STA $06                     ; F4DD
    LDA #$00                    ; F4DF
    STA $07                     ; F4E1
    JSR CopyMemory              ; F4E3
    LDA PaletteCopy             ; F4E6
    STA PaletteCopy+16          ; F4E9
    LDA PaletteCopy+4           ; F4EC
    STA PaletteCopy+20          ; F4EF
    LDA PaletteCopy+8           ; F4F2
    STA PaletteCopy+24          ; F4F5
    LDA PaletteCopy+12          ; F4F8
    STA PaletteCopy+28          ; F4FB
    RTS                         ; F4FE
ProMain:
    CLD                         ; F4FF
    SEI                         ; F500
    LDX #$FF                    ; F501
    TXS                         ; F503
    LDA #$00                    ; F504
    STA PPUCTRL                 ; F506
    STA PPUMASK                 ; F509
    STA PPUSCROLL               ; F50C
    STA PPUSCROLL               ; F50F
    STA MMC3_IRQ_OFF            ; F512
    LDX #$02                    ; F515
LF517:
    BIT PPUSTATUS               ; F517
    BPL LF517                   ; F51A
LF51C:
    BIT PPUSTATUS               ; F51C
    BMI LF51C                   ; F51F
    DEX                         ; F521
    BNE LF517                   ; F522
    LDA #$C0                    ; F524
    STA JOY2                    ; F526
    LDX #$1F                    ; F529
    LDA #$3F                    ; F52B
    STA PPUADDR                 ; F52D
    LDA #$00                    ; F530
    STA PPUADDR                 ; F532
LF535:
    LDA #$0E                    ; F535
    STA PPUDATA                 ; F537
    DEX                         ; F53A
    BNE LF535                   ; F53B
    LDA #$00                    ; F53D
    STA PPUADDR                 ; F53F
    LDA #$00                    ; F542
    STA PPUADDR                 ; F544
    LDX #$00                    ; F547
    LDY #$00                    ; F549
LF54B:
    LDA #$00                    ; F54B
    STA PPUDATA                 ; F54D
    INY                         ; F550
    BNE LF54B                   ; F551
    INX                         ; F553
    CPX #$30                    ; F554
    BNE LF54B                   ; F556
    LDA #$00                    ; F558
    LDX #$00                    ; F55A
LF55C:
    STA $00,X                   ; F55C
    STA OAMSprites,X            ; F55E
    STA VramQueueBytes,X        ; F561
    STA ObjType,X               ; F564
    STA ObjAnimListLo,X         ; F567
    STA $0600,X                 ; F56A
    STA SndMuteRequest,X        ; F56D
    INX                         ; F570
    BNE LF55C                   ; F571
    LDA MenuArgSubGame          ; F573
    STA SubGameNumber           ; F576
    LDA #$00                    ; F578
    STA SND_CHN                 ; F57A
    LDA #<DefaultNMIHook        ; F57D
    STA NmiHookPtr              ; F57F
    LDA #>DefaultNMIHook        ; F581
    STA NmiHookPtr+1            ; F583
    LDA #<LF885                 ; F585
    STA IrqHookPtr              ; F587
    LDA #>LF885                 ; F589
    STA IrqHookPtr+1            ; F58B
    LDA #$00                    ; F58D
    STA IrqEnableIndex          ; F58F
    LDA #$FF                    ; F591
    STA IrqLatchValue           ; F593
    LDA #$80                    ; F595
    STA PPUCTRL                 ; F597
    LDA #$1E                    ; F59A
    STA PPUMASK                 ; F59C
    CLI                         ; F59F
MainLoop:
; ProMain's frame loop: pads, objects, map objects, RunStateMachine, hit checks, PlayerRunFun, map scroll, objects 1-7, DrawObjects, WaitNMI
    LDA #$80                    ; F5A0
    STA FrameBusy               ; F5A2
    JSR ClrACTFun               ; F5A4
    JSR BiosKeyFun              ; F5A7
    JSR AllEVTCVTFun            ; F5AA
    JSR AllEVTPosiFun           ; F5AD
    JSR SpawnMapObjects         ; F5B0
    JSR RunStateMachine         ; F5B3
    JSR CheckPlayerHitsSlots1to5; F5B6
    JSR CheckPlayerHitsSlots6to7; F5B9
    JSR CheckSlots1to5HitSlots6to7; F5BC
    JSR PlayerRunFun            ; F5BF
    JSR UpdateMapScroll         ; F5C2
    JSR AllEVTRunFunFrom1       ; F5C5
    JSR AllEVTActFun            ; F5C8
    JSR ClearHitFlags           ; F5CB
    JSR DrawObjects             ; F5CE
    LDA FrameBusy               ; F5D1
    AND #$7F                    ; F5D3
    STA FrameBusy               ; F5D5
    JSR WaitNMI                 ; F5D7
    JMP MainLoop                ; F5DA
AllEVTCVTFun:
    LDX #$00                    ; F5DD
LF5DF:
    LDA ObjConvert,X            ; F5DF
    AND #$80                    ; F5E2
    BEQ LF5F1                   ; F5E4
    LDA ObjProBank,X            ; F5E6
    STA BankA000Number          ; F5E9
    JSR MapRomA000              ; F5EB
    JSR EVTCVTFun               ; F5EE
LF5F1:
    INX                         ; F5F1
    CPX #$08                    ; F5F2
    BNE LF5DF                   ; F5F4
    RTS                         ; F5F6
AllEVTPosiFun:
    LDX #$00                    ; F5F7
LF5F9:
    LDA ObjConvert,X            ; F5F9
    AND #$40                    ; F5FC
    BEQ LF603                   ; F5FE
LF600:
    JSR EVTPosiFun              ; F600
LF603:
    INX                         ; F603
    CPX #$08                    ; F604
    BNE LF5F9                   ; F606
    RTS                         ; F608
PlayerRunFun:
    LDX #$00                    ; F609
LF60B:
    LDA ObjConvert,X            ; F60B
    AND #$40                    ; F60E
    BEQ LF61D                   ; F610
    LDA ObjProBank,X            ; F612
    STA BankA000Number          ; F615
    JSR MapRomA000              ; F617
    JSR EVTRunFun               ; F61A
LF61D:
    INX                         ; F61D
    CPX #$01                    ; F61E
    BNE LF60B                   ; F620
    RTS                         ; F622
AllEVTRunFunFrom1:
    LDX #$01                    ; F623
LF625:
    LDA ObjConvert,X            ; F625
    AND #$40                    ; F628
    BEQ LF637                   ; F62A
    LDA ObjProBank,X            ; F62C
    STA BankA000Number          ; F62F
    JSR MapRomA000              ; F631
    JSR EVTRunFun               ; F634
LF637:
    INX                         ; F637
    CPX #$08                    ; F638
    BNE LF625                   ; F63A
    RTS                         ; F63C
AllEVTActFun:
    LDA FrameBusy               ; F63D
    AND #$F7                    ; F63F
    STA FrameBusy               ; F641
    LDX #$00                    ; F643
LF645:
    LDA ObjConvert,X            ; F645
    AND #$40                    ; F648
    BEQ LF64F                   ; F64A
    JSR EVTActFun               ; F64C
LF64F:
    INX                         ; F64F
    CPX #$08                    ; F650
    BNE LF645                   ; F652
    RTS                         ; F654
; data region $03F655-$03F655 (unused): bank 01F $F655: opcode of LDX #$00, the first instruction of the routine $F655 (old positions of the 8 objects) whose remaining bytes are the unused region at $03F656; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $F655; its CPU-read flag alone is the discarded read after the RTS at $F654
    .byte $A2
; data region $03F656-$03F676 (unused): routine at $F655 that nothing calls: for the 8 objects with bit 6 of $04B8,X set and bit 7 of $04C8,X clear, copies $0420,X/$0438,X to $0448,X/$0450,X (old position); no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $00,$BD,$B8,$04,$29,$40,$F0,$13,$BD,$C8,$04,$29,$80,$D0,$0C,$BD
    .byte $20,$04,$9D,$48,$04,$BD,$38,$04,$9D,$50,$04,$E8,$E0,$08,$D0,$E1
    .byte $60
NMI:
    PHP                         ; F677
    PHA                         ; F678
    TXA                         ; F679
    PHA                         ; F67A
    TYA                         ; F67B
    PHA                         ; F67C
    JSR JmpNMIHook              ; F67D
    LDA BankA000Number          ; F680
    PHA                         ; F682
    LDA #$07                    ; F683
    STA MMC3_SELECT             ; F685
    LDA #$0C                    ; F688
    STA MMC3_DATA               ; F68A
    JSR UpdateSound             ; F68D
    LDA #$07                    ; F690
    STA MMC3_SELECT             ; F692
    PLA                         ; F695
    STA MMC3_DATA               ; F696
    LDA Mmc3BankSelect          ; F699
    STA MMC3_SELECT             ; F69B
    PLA                         ; F69E
    TAY                         ; F69F
    PLA                         ; F6A0
    TAX                         ; F6A1
    PLA                         ; F6A2
    PLP                         ; F6A3
    RTI                         ; F6A4
JmpNMIHook:
; JMP ($3A); the NMI calls it (ProMain puts $F6C2 in $3A)
    JMP (NmiHookPtr)            ; F6A5
; data region $03F6A8-$03F6A8 (unused): RTS after JMP (NmiHookPtr) in JmpNMIHook: never reached
    .byte $60
IRQ:
    PHP                         ; F6A9
    PHA                         ; F6AA
    TXA                         ; F6AB
    PHA                         ; F6AC
    TYA                         ; F6AD
    PHA                         ; F6AE
    JSR JmpIRQHook              ; F6AF
    LDA Mmc3BankSelect          ; F6B2
    STA MMC3_SELECT             ; F6B4
    PLA                         ; F6B7
    TAY                         ; F6B8
    PLA                         ; F6B9
    TAX                         ; F6BA
    PLA                         ; F6BB
    PLP                         ; F6BC
    RTI                         ; F6BD
JmpIRQHook:
; JMP ($38); the IRQ calls it
    JMP (IrqHookPtr)            ; F6BE
; data region $03F6C1-$03F6C1 (unused): RTS after JMP (IrqHookPtr) in JmpIRQHook: never reached
    .byte $60
DefaultNMIHook:
    LDA PPUSTATUS               ; F6C2
    LDA #$00                    ; F6C5
    STA IrqLineCount            ; F6C7
    STA NmiClearedByte28        ; F6C9
    STA NmiClearedByte29        ; F6CB
    LDA FrameCount              ; F6CD
    CLC                         ; F6CF
    ADC #$01                    ; F6D0
    STA FrameCount              ; F6D2
    LDA FrameCount+1            ; F6D4
    ADC #$00                    ; F6D6
    STA FrameCount+1            ; F6D8
    LDA FrameCount+2            ; F6DA
    ADC #$00                    ; F6DC
    STA FrameCount+2            ; F6DE
    JSR WriteChrBanks           ; F6E0
    LDA FrameBusy               ; F6E3
    AND #$80                    ; F6E5
    BNE LF734                   ; F6E7
    LDA FrameBusy               ; F6E9
    ORA #$80                    ; F6EB
    STA FrameBusy               ; F6ED
    LDA PpuCtrlCopy             ; F6EF
    AND #$7F                    ; F6F1
    STA PPUCTRL                 ; F6F3
    LDA PpuMaskCopy             ; F6F6
    AND #$E7                    ; F6F8
    STA PPUMASK                 ; F6FA
    JSR UploadMapRow            ; F6FD
    JSR UploadMapColumn         ; F700
    JSR FlushVramQueue          ; F703
    JSR UploadPalette           ; F706
    LDA #$00                    ; F709
    STA OAMADDR                 ; F70B
    LDA #$02                    ; F70E
    STA OAMDMA                  ; F710
    LDA ScrollXPos              ; F713
    STA PPUSCROLL               ; F715
    LDA ScrollYPos              ; F718
    STA PPUSCROLL               ; F71A
    LDA MirroringValue          ; F71D
    STA MMC3_MIRROR             ; F71F
    LDA PpuCtrlCopy             ; F722
    ORA #$80                    ; F724
    STA PPUCTRL                 ; F726
    LDA PpuMaskCopy             ; F729
    STA PPUMASK                 ; F72B
    LDA FrameBusy               ; F72E
    AND #$7F                    ; F730
    STA FrameBusy               ; F732
LF734:
    JSR RestartIrqTimer         ; F734
    RTS                         ; F737
DefaultIRQHook:
    LDY #$16                    ; F738
LF73A:
    DEY                         ; F73A
    BNE LF73A                   ; F73B
    LDA #$00                    ; F73D
    STA MMC3_IRQ_OFF            ; F73F
    LDA IrqPpuAddrHi            ; F742
    STA PPUADDR                 ; F744
    LDA IrqPpuAddrLo            ; F747
    STA PPUADDR                 ; F749
    LDA IrqScrollX              ; F74C
    STA PPUSCROLL               ; F74E
    LDA IrqScrollY              ; F751
    STA PPUSCROLL               ; F753
    LDA IrqPPUCTRL              ; F756
    STA PPUCTRL                 ; F758
    LDA IrqPPUMASK              ; F75B
    STA PPUMASK                 ; F75D
    RTS                         ; F760
; data region $03F761-$03F761 (unused): bank 01F $F761: an RTS ($60) between the RTS at $F760 that ends DefaultIRQHook $F738 and IRQHookMotorRally $F762: the SubGameIRQHooks words at $C25E-$C271 give $F738, $F762, $F81C and $F84E only, and no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $F761; a filler byte in front of the next hook, like $F81B and $F880-$F884
    .byte $60
IRQHookMotorRally:
    LDY #$05                    ; F762
LF764:
    DEY                         ; F764
    BNE LF764                   ; F765
    LDA #$00                    ; F767
    STA MMC3_IRQ_OFF            ; F769
    LDA IrqPpuAddrHi            ; F76C
    STA PPUADDR                 ; F76E
    LDA IrqPpuAddrLo            ; F771
    STA PPUADDR                 ; F773
LF776:
    LDY IrqLineCount            ; F776
    LDA $0640,Y                 ; F778
    STA PPUSCROLL               ; F77B
    LDA #$00                    ; F77E
    STA PPUSCROLL               ; F780
    LDA $0600,Y                 ; F783
    STA PPUCTRL                 ; F786
    NOP                         ; F789
    NOP                         ; F78A
    NOP                         ; F78B
    NOP                         ; F78C
    NOP                         ; F78D
    NOP                         ; F78E
    NOP                         ; F78F
    NOP                         ; F790
    NOP                         ; F791
    NOP                         ; F792
    NOP                         ; F793
    NOP                         ; F794
    NOP                         ; F795
    NOP                         ; F796
    NOP                         ; F797
    NOP                         ; F798
    NOP                         ; F799
    NOP                         ; F79A
    NOP                         ; F79B
    NOP                         ; F79C
    NOP                         ; F79D
    NOP                         ; F79E
    NOP                         ; F79F
    NOP                         ; F7A0
    NOP                         ; F7A1
    NOP                         ; F7A2
    NOP                         ; F7A3
    NOP                         ; F7A4
    NOP                         ; F7A5
    NOP                         ; F7A6
    NOP                         ; F7A7
    NOP                         ; F7A8
    NOP                         ; F7A9
    NOP                         ; F7AA
    NOP                         ; F7AB
    NOP                         ; F7AC
    NOP                         ; F7AD
    NOP                         ; F7AE
    NOP                         ; F7AF
    NOP                         ; F7B0
    NOP                         ; F7B1
    NOP                         ; F7B2
    NOP                         ; F7B3
    NOP                         ; F7B4
    NOP                         ; F7B5
    NOP                         ; F7B6
    NOP                         ; F7B7
    NOP                         ; F7B8
    NOP                         ; F7B9
    NOP                         ; F7BA
    NOP                         ; F7BB
    NOP                         ; F7BC
    NOP                         ; F7BD
    NOP                         ; F7BE
    NOP                         ; F7BF
    NOP                         ; F7C0
    NOP                         ; F7C1
    NOP                         ; F7C2
    NOP                         ; F7C3
    NOP                         ; F7C4
    NOP                         ; F7C5
    NOP                         ; F7C6
    NOP                         ; F7C7
    NOP                         ; F7C8
    NOP                         ; F7C9
    NOP                         ; F7CA
    NOP                         ; F7CB
    NOP                         ; F7CC
    NOP                         ; F7CD
    NOP                         ; F7CE
    NOP                         ; F7CF
    NOP                         ; F7D0
    NOP                         ; F7D1
    NOP                         ; F7D2
    NOP                         ; F7D3
    NOP                         ; F7D4
    NOP                         ; F7D5
    NOP                         ; F7D6
    NOP                         ; F7D7
    NOP                         ; F7D8
    NOP                         ; F7D9
    NOP                         ; F7DA
    NOP                         ; F7DB
    NOP                         ; F7DC
    NOP                         ; F7DD
    NOP                         ; F7DE
    NOP                         ; F7DF
    NOP                         ; F7E0
    NOP                         ; F7E1
    NOP                         ; F7E2
    NOP                         ; F7E3
    NOP                         ; F7E4
    NOP                         ; F7E5
    NOP                         ; F7E6
    INC IrqLineCount            ; F7E7
    LDA IrqLineCount            ; F7E9
    CMP #$1F                    ; F7EB
    BNE LF776                   ; F7ED
    LDA #$00                    ; F7EF
    STA MMC3_SELECT             ; F7F1
    LDA ChrBankRegs             ; F7F4
    CLC                         ; F7F6
    ADC #$04                    ; F7F7
    STA MMC3_DATA               ; F7F9
    LDA #$01                    ; F7FC
    STA MMC3_SELECT             ; F7FE
    LDA ChrBankRegs+1           ; F801
    CLC                         ; F803
    ADC #$04                    ; F804
    STA MMC3_DATA               ; F806
    LDA PpuCtrlCopy             ; F809
    AND #$FC                    ; F80B
    ORA #$03                    ; F80D
    STA PPUCTRL                 ; F80F
    LDA #$00                    ; F812
    STA PPUSCROLL               ; F814
    STA PPUSCROLL               ; F817
    RTS                         ; F81A
; data region $03F81B-$03F81B (unused): bank 01F $F81B: an RTS ($60) between the RTS at $F81A that ends IRQHookMotorRally and IRQHookAirWar $F81C (the SubGameIRQHooks word at $C264): no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $F81B; a filler byte in front of the next hook, like $F761 and $F880-$F884
    .byte $60
IRQHookAirWar:
    LDA #$00                    ; F81C
    STA MMC3_IRQ_OFF            ; F81E
    STA MMC3_IRQ_ON             ; F821
    LDA IrqEnableIndex          ; F824
    BNE LF829                   ; F826
    RTS                         ; F828
LF829:
    LDY #$16                    ; F829
LF82B:
    DEY                         ; F82B
    BNE LF82B                   ; F82C
    LDA #$1F                    ; F82E
    STA MMC3_IRQ_LATCH          ; F830
    LDA #$AF                    ; F833
    STA PPUCTRL                 ; F835
    LDA #$0E                    ; F838
    STA PPUMASK                 ; F83A
    LDA #$2C                    ; F83D
    STA PPUADDR                 ; F83F
    LDA #$00                    ; F842
    STA PPUADDR                 ; F844
    STA PPUSCROLL               ; F847
    STA PPUSCROLL               ; F84A
    RTS                         ; F84D
IRQHookAeroEngine:
    LDA #$00                    ; F84E
    STA MMC3_IRQ_OFF            ; F850
    STA MMC3_IRQ_ON             ; F853
    LDA IrqEnableIndex          ; F856
    BNE LF85B                   ; F858
    RTS                         ; F85A
LF85B:
    LDY #$16                    ; F85B
LF85D:
    DEY                         ; F85D
    BNE LF85D                   ; F85E
    LDA #$2F                    ; F860
    STA MMC3_IRQ_LATCH          ; F862
    LDA #$AF                    ; F865
    STA PPUCTRL                 ; F867
    LDA #$0E                    ; F86A
    STA PPUMASK                 ; F86C
    LDA #$2C                    ; F86F
    STA PPUADDR                 ; F871
    LDA #$00                    ; F874
    STA PPUADDR                 ; F876
    STA PPUSCROLL               ; F879
    STA PPUSCROLL               ; F87C
    RTS                         ; F87F
; data region $03F880-$03F880 (unused): bank 01F $F880: first of the five $60 (RTS) filler bytes $F880-$F884 after the RTS at $F87F, the rest of which are the region at $03F881: no JSR/JMP operand or table word at a pointer position gives $F880 (the many byte pairs $80,$F8 in banks 015-017 are sprite offset data, and the #$80 / #$F8 immediates at $F585/$F589 and $AD43/$AD48 are unrelated values)
    .byte $60
; data region $03F881-$03F884 (other): $60 (RTS) filler bytes between routines (after the RTS at $F87F)
    .byte $60,$60,$60,$60
LF885:
; data region $03F885-$03F88E (code): IRQ hook routine at $F885 (delay loop, MMC3 IRQ off, CHR registers 0/1 = $3F + 4 and $40 + 4), whose address the reset code puts in IrqHookPtr (LDA #$85 / LDA #$F8 at $F585/$F589) until StateMajor4 installs the sub-game's hook
    LDY #$16                    ; F885
LF887:
    DEY                         ; F887
    BNE LF887                   ; F888
    LDA #$00                    ; F88A
    STA MMC3_IRQ_OFF            ; F88C
    LDA #$00                    ; F88F
    STA MMC3_SELECT             ; F891
    LDA ChrBankRegs             ; F894
    CLC                         ; F896
    ADC #$04                    ; F897
    STA MMC3_DATA               ; F899
    LDA #$01                    ; F89C
    STA MMC3_SELECT             ; F89E
    LDA ChrBankRegs+1           ; F8A1
    CLC                         ; F8A3
    ADC #$04                    ; F8A4
    STA MMC3_DATA               ; F8A6
; data region $03F8A9-$03F8A9 (code): IRQ hook routine at $F885 (delay loop, MMC3 IRQ off, CHR registers 0/1 = $3F + 4 and $40 + 4), whose address the reset code puts in IrqHookPtr (LDA #$85 / LDA #$F8 at $F585/$F589) until StateMajor4 installs the sub-game's hook
    RTS                         ; F8A9
; data region $03F8AA-$03F8AC (other): $60 (RTS) filler bytes between the IRQ hook $F885 (RTS at $F8A9) and NMIHookAirWar $F8AD
    .byte $60,$60,$60
NMIHookAirWar:
    LDA PPUSTATUS               ; F8AD
    LDA #$00                    ; F8B0
    STA IrqLineCount            ; F8B2
    STA NmiClearedByte28        ; F8B4
    STA NmiClearedByte29        ; F8B6
    LDA FrameCount              ; F8B8
    CLC                         ; F8BA
    ADC #$01                    ; F8BB
    STA FrameCount              ; F8BD
    LDA FrameCount+1            ; F8BF
    ADC #$00                    ; F8C1
    STA FrameCount+1            ; F8C3
    LDA FrameCount+2            ; F8C5
    ADC #$00                    ; F8C7
    STA FrameCount+2            ; F8C9
    JSR WriteChrBanks           ; F8CB
    LDA FrameBusy               ; F8CE
    CMP #$01                    ; F8D0
    BNE LF8FF                   ; F8D2
    LDA #$00                    ; F8D4
    STA FrameBusy               ; F8D6
    LDA PpuCtrlCopy             ; F8D8
    AND #$7F                    ; F8DA
    STA PPUCTRL                 ; F8DC
    LDA PpuMaskCopy             ; F8DF
    AND #$E7                    ; F8E1
    STA PPUMASK                 ; F8E3
    JSR UploadMapRow            ; F8E6
    JSR UploadMapColumn         ; F8E9
    JSR FlushVramQueue          ; F8EC
    JSR UploadPalette           ; F8EF
    JSR AirWarUpdateStatusBar   ; F8F2
    LDA #$00                    ; F8F5
    STA OAMADDR                 ; F8F7
    LDA #$02                    ; F8FA
    STA OAMDMA                  ; F8FC
LF8FF:
    JSR RestartIrqTimerAirWar   ; F8FF
    LDA ScrollXPos              ; F902
    STA PPUSCROLL               ; F904
    LDA ScrollYPos              ; F907
    STA PPUSCROLL               ; F909
    LDA MirroringValue          ; F90C
    STA MMC3_MIRROR             ; F90E
    LDA PpuCtrlCopy             ; F911
    ORA #$80                    ; F913
    STA PPUCTRL                 ; F915
    LDA PpuMaskCopy             ; F918
    STA PPUMASK                 ; F91A
    RTS                         ; F91D
RestartIrqTimerAirWar:
; $45 != 0: latch $D0, reload $45; then $E000+$45 (disable or enable)
    LDX IrqEnableIndex          ; F91E
    BEQ LF92A                   ; F920
    LDA #$D0                    ; F922
    STA MMC3_IRQ_LATCH          ; F924
    STX MMC3_IRQ_RELOAD         ; F927
LF92A:
    LDA #$00                    ; F92A
    STA MMC3_IRQ_OFF,X          ; F92C
    RTS                         ; F92F
NMIHookAeroEngine:
    LDA PPUSTATUS               ; F930
    LDA FrameCount              ; F933
    CLC                         ; F935
    ADC #$01                    ; F936
    STA FrameCount              ; F938
    LDA FrameCount+1            ; F93A
    ADC #$00                    ; F93C
    STA FrameCount+1            ; F93E
    LDA FrameCount+2            ; F940
    ADC #$00                    ; F942
    STA FrameCount+2            ; F944
    LDA FrameBusy               ; F946
    CMP #$01                    ; F948
    BNE LF977                   ; F94A
    LDA #$00                    ; F94C
    STA FrameBusy               ; F94E
    LDA PpuCtrlCopy             ; F950
    AND #$7F                    ; F952
    STA PPUCTRL                 ; F954
    LDA PpuMaskCopy             ; F957
    AND #$E7                    ; F959
    STA PPUMASK                 ; F95B
    JSR UploadMapRow            ; F95E
    JSR UploadMapColumn         ; F961
    JSR FlushVramQueue          ; F964
    JSR UploadPalette           ; F967
    JSR AeroEngineUpdateStatusBar; F96A
    LDA #$00                    ; F96D
    STA OAMADDR                 ; F96F
    LDA #$02                    ; F972
    STA OAMDMA                  ; F974
LF977:
    JSR RestartIrqTimerAeroEngine; F977
    LDA ScrollXPos              ; F97A
    STA PPUSCROLL               ; F97C
    LDA ScrollYPos              ; F97F
    STA PPUSCROLL               ; F981
    JSR WriteChrBanks           ; F984
    LDA MirroringValue          ; F987
    STA MMC3_MIRROR             ; F989
    LDA PpuCtrlCopy             ; F98C
    ORA #$80                    ; F98E
    STA PPUCTRL                 ; F990
    LDA PpuMaskCopy             ; F993
    STA PPUMASK                 ; F995
    RTS                         ; F998
RestartIrqTimerAeroEngine:
; $45 != 0: latch $C0, reload $45; then $E000+$45
    LDX IrqEnableIndex          ; F999
    BEQ LF9A5                   ; F99B
    LDA #$C0                    ; F99D
    STA MMC3_IRQ_LATCH          ; F99F
    STX MMC3_IRQ_RELOAD         ; F9A2
LF9A5:
    LDA #$00                    ; F9A5
    STA MMC3_IRQ_OFF,X          ; F9A7
    RTS                         ; F9AA
; data region $03F9AB-$03F9AB (unused): bank 01F $F9AB: first of the five $60 (RTS) filler bytes $F9AB-$F9AF between the RTS at $F9AA and JumpTableY $F9B0, the rest of which are the region at $03F9AC: no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $F9AB (the byte pair $AB,$F9 at bank 01C $AA04 is inside the stream-command table words $AAF9, $AB06, $AAF9)
    .byte $60
; data region $03F9AC-$03F9AF (other): $60 (RTS) filler bytes between the routine ending with RTS at $F9AA and JumpTableY $F9B0
    .byte $60,$60,$60,$60
JumpTableY:
    STY ShooterLoopCount        ; F9B0
    ASL A                       ; F9B2
    TAY                         ; F9B3
    INY                         ; F9B4
    PLA                         ; F9B5
    STA $04                     ; F9B6
    PLA                         ; F9B8
    STA $05                     ; F9B9
    LDA ($04),Y                 ; F9BB
    STA $02                     ; F9BD
    INY                         ; F9BF
    LDA ($04),Y                 ; F9C0
    STA $03                     ; F9C2
    LDY ShooterLoopCount        ; F9C4
    JMP ($0002)                 ; F9C6
JmpE0:
; JMP ($E0): calls the routine whose address the caller put in $E0/$E1
    JMP (WorkVecX)              ; F9C9
InitShooter:
; clears counters $066B-$066D/$0643/$0668, sprite CHR banks $41-$44 from base $0672, InitShooterPlayer, $0663=4, clears $9D/$D8/$D9/$DD
    LDX #$00                    ; F9CC
    STX $066C                   ; F9CE
    STX $066D                   ; F9D1
    STX $0643                   ; F9D4
    STX $0668                   ; F9D7
    INX                         ; F9DA
    STX $066B                   ; F9DB
    LDA #$00                    ; F9DE
    CLC                         ; F9E0
    ADC $0672                   ; F9E1
    STA ChrBankRegs+4           ; F9E4
    CLC                         ; F9E6
    ADC #$01                    ; F9E7
    STA ChrBankRegs+5           ; F9E9
    CLC                         ; F9EB
    ADC #$01                    ; F9EC
    STA ChrBankRegs+2           ; F9EE
    CLC                         ; F9F0
    ADC #$01                    ; F9F1
    STA ChrBankRegs+3           ; F9F3
    JSR WriteChrBanks           ; F9F5
    LDA #$02                    ; F9F8
    STA PlayerMoveSpeed         ; F9FA
    JSR InitShooterPlayer       ; F9FC
    LDA #$04                    ; F9FF
    STA $0663                   ; FA01
    LDA #$00                    ; FA04
    STA InvincibleTimer         ; FA06
    STA PowerUpKind             ; FA08
    STA ShotPower               ; FA0A
    STA ShooterPaused           ; FA0C
    RTS                         ; FA0E
InitShooterPlayer:
; player record $98-$9C: flags $8A, type 0, frame 5, X=$80, Y=$80; $D8/$D9 (power) cleared
    LDX #$00                    ; FA0F
    STX ShotPower               ; FA11
    STX PowerUpKind             ; FA13
    LDA #$8A                    ; FA15
    STA ShooterPlayerFlags      ; FA17
    LDA #$00                    ; FA19
    STA ShooterPlayerType       ; FA1B
    LDA #$05                    ; FA1D
    STA ShooterPlayerFrame      ; FA1F
    LDA #$80                    ; FA21
    STA ShooterPlayerX          ; FA23
    LDA #$80                    ; FA25
    STA ShooterPlayerY          ; FA27
    RTS                         ; FA29
BeginShooterFrame:
; stirs the random pair $0641/$0642, resets the free-slot search starts $0644/$0646 to $0F, INC $9F (frame count)
    LDA $0641                   ; FA2A
    CLC                         ; FA2D
    ADC #$13                    ; FA2E
    EOR $0642                   ; FA30
    STA $0641                   ; FA33
    CLC                         ; FA36
    ADC $0642                   ; FA37
    ADC #$61                    ; FA3A
    STA $0642                   ; FA3C
    LDA #$0F                    ; FA3F
    STA $0644                   ; FA41
    STA $0646                   ; FA44
    INC ShooterFrameCount       ; FA47
    RTS                         ; FA49
; data region $03FA4A-$03FA4A (unused): bank 01F $FA4A: opcode of LDX #$00, the first instruction of the routine $FA4A (hide all 64 sprites, OAM DMA) whose remaining bytes are the unused region at $03FA4B; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $FA4A; its CPU-read flag alone is the discarded read after the RTS at $FA49
    .byte $A2
; data region $03FA4B-$03FA5E (unused): routine at $FA4A that nothing calls: Y = $F8 in all 64 OAM buffer entries at $0200, then OAM DMA from page 2 ($4014); no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $00,$A9,$F8,$9D,$00,$02,$E8,$E8,$E8,$E8,$E0,$00,$D0,$F3,$A9,$02
    .byte $8D,$14,$40,$60
LFA5F:
    RTS                         ; FA5F
HideRemainingSprites:
; from sprite count $CA up to 64: Y=$F8 at OAM offset $CC (stepping $C4)
    LDA SpriteCount             ; FA60
    CMP #$40                    ; FA62
    BCS LFA5F                   ; FA64
    LDX OamOffset               ; FA66
    LDA #$F8                    ; FA68
    STA OAMSprites,X            ; FA6A
    LDA OamOffset               ; FA6D
    CLC                         ; FA6F
    ADC #$C4                    ; FA70
    STA OamOffset               ; FA72
    LDA SpriteCount             ; FA74
    CLC                         ; FA76
    ADC #$01                    ; FA77
    STA SpriteCount             ; FA79
    JMP HideRemainingSprites    ; FA7B
StartSpriteCycle:
; $CB += $4C (multiple of 4), $CC = $CB - $C4: first OAM offset of this frame's rotating order
    LDA OamRotateBase           ; FA7E
    CLC                         ; FA80
    ADC #$4C                    ; FA81
    AND #$FC                    ; FA83
    STA OamRotateBase           ; FA85
    SEC                         ; FA87
    SBC #$C4                    ; FA88
    STA OamOffset               ; FA8A
    RTS                         ; FA8C
LFA8D:
    RTS                         ; FA8D
DrawMetasprite:
; sprite list at ($12) (Y, tile, attr, X; $80 ends) at $DB/$DC, attribute bits $EC/$ED, clipped to the screen, into OAM at $CC (count $CA)
    LDA SpriteCount             ; FA8E
    CMP #$40                    ; FA90
    BCS LFA8D                   ; FA92
    LDA #$00                    ; FA94
    STA MetaspriteX+1           ; FA96
    STA MetaspriteY+1           ; FA98
    LDA DrawX                   ; FA9A
    STA MetaspriteX             ; FA9C
    LDA DrawY                   ; FA9E
    STA MetaspriteY             ; FAA0
    LDY #$00                    ; FAA2
LFAA4:
    LDX OamOffset               ; FAA4
    LDA (HitCenterY),Y          ; FAA6
    CMP #$80                    ; FAA8
    BEQ LFA8D                   ; FAAA
    BCS LFAC7                   ; FAAC
    LDA MetaspriteY             ; FAAE
    CLC                         ; FAB0
    ADC (HitCenterY),Y          ; FAB1
    STA SpriteYWork             ; FAB3
    LDA MetaspriteY+1           ; FAB5
    ADC #$00                    ; FAB7
    BNE LFADA                   ; FAB9
    LDA SpriteYWork             ; FABB
    CMP #$F0                    ; FABD
    BCC LFAC4                   ; FABF
    JMP LFADA                   ; FAC1
LFAC4:
    JMP LFB14                   ; FAC4
LFAC7:
    LDA MetaspriteY             ; FAC7
    CLC                         ; FAC9
    ADC (HitCenterY),Y          ; FACA
    STA SpriteYWork             ; FACC
    LDA MetaspriteY+1           ; FACE
    ADC #$FF                    ; FAD0
    BNE LFADA                   ; FAD2
    LDA SpriteYWork             ; FAD4
    CMP #$F0                    ; FAD6
    BCC LFAC4                   ; FAD8
LFADA:
    INY                         ; FADA
    INY                         ; FADB
    INY                         ; FADC
    INY                         ; FADD
    JMP LFAA4                   ; FADE
LFAE1:
    STA OAMSprites,X            ; FAE1
    DEX                         ; FAE4
    DEY                         ; FAE5
    LDA (HitCenterY),Y          ; FAE6
    CLC                         ; FAE8
    ADC SpriteAttrBits+1        ; FAE9
    AND #$DF                    ; FAEB
    STA OAMSprites,X            ; FAED
    CMP #$FE                    ; FAF0
    BNE LFAF4                   ; FAF2
LFAF4:
    DEY                         ; FAF4
    DEX                         ; FAF5
    LDA (HitCenterY),Y          ; FAF6
    CLC                         ; FAF8
    ADC SpriteAttrBits          ; FAF9
    STA OAMSprites,X            ; FAFB
    INY                         ; FAFE
    INY                         ; FAFF
    INY                         ; FB00
    LDA OamOffset               ; FB01
    CLC                         ; FB03
    ADC #$C4                    ; FB04
    STA OamOffset               ; FB06
    LDA SpriteCount             ; FB08
    CLC                         ; FB0A
    ADC #$01                    ; FB0B
    STA SpriteCount             ; FB0D
    CMP #$40                    ; FB0F
    BNE LFAA4                   ; FB11
    RTS                         ; FB13
LFB14:
    LDA SpriteYWork             ; FB14
    STA OAMSprites,X            ; FB16
    INX                         ; FB19
    INX                         ; FB1A
    INX                         ; FB1B
    INY                         ; FB1C
    INY                         ; FB1D
    INY                         ; FB1E
    LDA (HitCenterY),Y          ; FB1F
    STA SpriteXWork             ; FB21
    CMP #$80                    ; FB23
    BCS LFB3D                   ; FB25
    LDA MetaspriteX             ; FB27
    CLC                         ; FB29
    ADC (HitCenterY),Y          ; FB2A
    STA SpriteXWork             ; FB2C
    LDA MetaspriteX+1           ; FB2E
    ADC #$00                    ; FB30
    BNE LFB50                   ; FB32
    LDA SpriteXWork             ; FB34
    CMP #$F9                    ; FB36
    BCC LFAE1                   ; FB38
    JMP LFB50                   ; FB3A
LFB3D:
    LDA MetaspriteX             ; FB3D
    CLC                         ; FB3F
    ADC (HitCenterY),Y          ; FB40
    STA SpriteXWork             ; FB42
    LDA MetaspriteX+1           ; FB44
    ADC #$FF                    ; FB46
    BNE LFB50                   ; FB48
    LDA SpriteXWork             ; FB4A
    CMP #$F9                    ; FB4C
    BCC LFAE1                   ; FB4E
LFB50:
    INY                         ; FB50
    JMP LFAA4                   ; FB51
FindFreeShotSlots:
; finds A free slots (bit 7 clear) among $A0-$AB, indices into $0683+; N set if not enough
    STA ShooterLoopCount        ; FB54
    LDY #$0B                    ; FB56
LFB58:
    LDA a:ObjRecord,Y           ; FB58
    BMI LFB68                   ; FB5B
    TYA                         ; FB5D
    LDY ShooterLoopCount        ; FB5E
    STA $0683,Y                 ; FB60
    TAY                         ; FB63
    DEC ShooterLoopCount        ; FB64
    BEQ LFB6B                   ; FB66
LFB68:
    DEY                         ; FB68
    BPL LFB58                   ; FB69
LFB6B:
    RTS                         ; FB6B
FindFreeEnemySlot:
; X = highest free slot (bit 7 clear) among $B0-$BF from $0644 down, saved in $0644; negative if none
    LDX $0644                   ; FB6C
    BMI LFB7B                   ; FB6F
LFB71:
    LDA EngineSpeedOld,X        ; FB71
    BPL LFB78                   ; FB73
    DEX                         ; FB75
    BPL LFB71                   ; FB76
LFB78:
    STX $0644                   ; FB78
LFB7B:
    RTS                         ; FB7B
FindFreeBulletSlot:
; Y = highest free slot among $0580-$058F from $0646 down; negative if none
    LDY $0646                   ; FB7C
    BMI LFB8C                   ; FB7F
LFB81:
    LDA ObjStepYHi,Y            ; FB81
    BPL LFB89                   ; FB84
    DEY                         ; FB86
    BPL LFB81                   ; FB87
LFB89:
    STY $0646                   ; FB89
LFB8C:
    RTS                         ; FB8C
FindFreeBulletSlots:
; finds A free slots (bit 7 clear) among the bullets $0580-$058F from $0646 down, indices into $0683+; N set if not enough
    LDY $0646                   ; FB8D
    BMI LFBA7                   ; FB90
    STA ShooterLoopCount        ; FB92
LFB94:
    LDA ObjStepYHi,Y            ; FB94
    BMI LFBA4                   ; FB97
    TYA                         ; FB99
    LDY ShooterLoopCount        ; FB9A
    STA $0683,Y                 ; FB9C
    TAY                         ; FB9F
    DEC ShooterLoopCount        ; FBA0
    BEQ LFBA7                   ; FBA2
LFBA4:
    DEY                         ; FBA4
    BPL LFB94                   ; FBA5
LFBA7:
    RTS                         ; FBA7
FindFreeEnemySlotY:
; as FindFreeEnemySlot but in Y
    LDY $0644                   ; FBA8
    BMI LFBB8                   ; FBAB
LFBAD:
    LDA a:EngineSpeedOld,Y      ; FBAD
    BPL LFBB5                   ; FBB0
    DEY                         ; FBB2
    BPL LFBAD                   ; FBB3
LFBB5:
    STY $0644                   ; FBB5
LFBB8:
    RTS                         ; FBB8
SpawnWaveFormation:
; wave command: AllocEnemyGraphics, then SpawnWaveEnemies, then AdvanceWaveScript by 3
    JSR AllocEnemyGraphics      ; FBB9
    BCS LFBC1                   ; FBBC
    JSR SpawnWaveEnemies        ; FBBE
LFBC1:
    LDA #$03                    ; FBC1
    JMP AdvanceWaveScript       ; FBC3
LFBC6:
    RTS                         ; FBC6
AllocEnemyGraphics:
; AllocEnemyChrBank then AllocEnemyPalette; $EA = CHR-bank bits | palette number; carry set if none free
    JSR AllocEnemyChrBank       ; FBC7
    BCS LFBC6                   ; FBCA
    JSR AllocEnemyPalette       ; FBCC
    BCS LFBC6                   ; FBCF
    LDA WorkHalfWidth           ; FBD1
    ORA WorkHalfHeight          ; FBD3
    STA WorkHalfWidth           ; FBD5
    CLC                         ; FBD7
    RTS                         ; FBD8
LFBD9:
    SEC                         ; FBD9
    RTS                         ; FBDA
LFBDB:
    LDX #$0F                    ; FBDB
LFBDD:
    LDA EngineSpeedOld,X        ; FBDD
    BPL LFBE7                   ; FBDF
; data region $03FBE1-$03FBE1 (code): bank 01F $FBE1: opcode of AND #$0C, between BPL $FBE7 at $FBDF and the code region at $03FBE2 (its operand, then CMP #$04 / BEQ $FBD9): the fall-through taken for enemies with bit 7 of $B0,X set; its CPU-read flag alone is the discarded read of the taken branch at $FB38 (page crossing)
    AND #$0C                    ; FBE1
    CMP #$04                    ; FBE3
    BEQ LFBD9                   ; FBE5
LFBE7:
    LDA ObjStepYHi,X            ; FBE7
    BPL LFBF2                   ; FBEA
    AND #$0C                    ; FBEC
    CMP #$04                    ; FBEE
    BEQ LFBD9                   ; FBF0
LFBF2:
    DEX                         ; FBF2
    BPL LFBDD                   ; FBF3
    LDY #$00                    ; FBF5
    LDA (WorkX),Y               ; FBF7
    CLC                         ; FBF9
    ADC $0672                   ; FBFA
    STA ChrBankRegs+3           ; FBFD
LFBFF:
    LDA #$04                    ; FBFF
    STA WorkHalfWidth           ; FC01
    CLC                         ; FC03
    RTS                         ; FC04
AllocEnemyChrBank:
; the record's ($E8) CHR bank + $0672 already in $41 or $42, else a slot no live enemy/bullet uses (types in $B0/$0580 bits 2-3); $EA = $00 or $04
    LDY #$00                    ; FC05
    LDA (WorkX),Y               ; FC07
    CLC                         ; FC09
    ADC $0672                   ; FC0A
    CMP ChrBankRegs+2           ; FC0D
    BNE LFC14                   ; FC0F
    JMP LFC3E                   ; FC11
LFC14:
    CMP ChrBankRegs+3           ; FC14
    BNE LFC1B                   ; FC16
    JMP LFBFF                   ; FC18
LFC1B:
    LDX #$0F                    ; FC1B
LFC1D:
    LDA EngineSpeedOld,X        ; FC1D
    BPL LFC28                   ; FC1F
    AND #$0C                    ; FC21
    BNE LFC28                   ; FC23
    JMP LFBDB                   ; FC25
LFC28:
    LDA ObjStepYHi,X            ; FC28
    BPL LFC31                   ; FC2B
    AND #$0C                    ; FC2D
    BEQ LFBDB                   ; FC2F
LFC31:
    DEX                         ; FC31
    BPL LFC1D                   ; FC32
    LDY #$00                    ; FC34
    LDA (WorkX),Y               ; FC36
    CLC                         ; FC38
    ADC $0672                   ; FC39
    STA ChrBankRegs+2           ; FC3C
LFC3E:
    LDA #$00                    ; FC3E
    STA WorkHalfWidth           ; FC40
    CLC                         ; FC42
    RTS                         ; FC43
SetEnemyPalette1:
; record bytes 1-3 to sprite palette 1 ($0175-$0177) and its copy $064C; $EB = 1
    LDY #$01                    ; FC44
    LDA (WorkX),Y               ; FC46
    STA PaletteCopy+21          ; FC48
    STA $064C                   ; FC4B
    INY                         ; FC4E
    LDA (WorkX),Y               ; FC4F
    STA PaletteCopy+22          ; FC51
    STA $064D                   ; FC54
    INY                         ; FC57
    LDA (WorkX),Y               ; FC58
    STA PaletteCopy+23          ; FC5A
    STA $064E                   ; FC5D
    LDA #$01                    ; FC60
    STA WorkHalfHeight          ; FC62
    CLC                         ; FC64
    RTS                         ; FC65
AllocEnemyPalette:
; reuses sprite palette 3, 2, 1 or 0 if its colours equal the record's (ComparePaletteEntry), else a palette no live object uses (CountPaletteUsers)
    TXA                         ; FC66
    PHA                         ; FC67
    LDX #$0D                    ; FC68
    JSR ComparePaletteEntry     ; FC6A
    PLA                         ; FC6D
    TAX                         ; FC6E
    BCC LFC77                   ; FC6F
    LDA #$03                    ; FC71
    STA WorkHalfHeight          ; FC73
    CLC                         ; FC75
    RTS                         ; FC76
LFC77:
    TXA                         ; FC77
    PHA                         ; FC78
    LDX #$09                    ; FC79
    JSR ComparePaletteEntry     ; FC7B
    PLA                         ; FC7E
    TAX                         ; FC7F
    BCC LFC88                   ; FC80
    LDA #$02                    ; FC82
    STA WorkHalfHeight          ; FC84
    CLC                         ; FC86
    RTS                         ; FC87
LFC88:
    TXA                         ; FC88
    PHA                         ; FC89
    LDX #$05                    ; FC8A
    JSR ComparePaletteEntry     ; FC8C
    PLA                         ; FC8F
    TAX                         ; FC90
    BCC LFC96                   ; FC91
    JMP SetEnemyPalette1        ; FC93
LFC96:
    TXA                         ; FC96
    PHA                         ; FC97
    LDX #$01                    ; FC98
    JSR ComparePaletteEntry     ; FC9A
    PLA                         ; FC9D
    TAX                         ; FC9E
    BCC LFCA4                   ; FC9F
    JMP SetEnemyPalette0        ; FCA1
LFCA4:
    JSR CountPaletteUsers       ; FCA4
    LDA WorkVecX+1              ; FCA7
    BEQ SetEnemyPalette1        ; FCA9
    LDA WorkVecX                ; FCAB
    BEQ SetEnemyPalette0        ; FCAD
    SEC                         ; FCAF
    RTS                         ; FCB0
SetEnemyPalette0:
; record bytes 1-3 to sprite palette 0 ($0171-$0173) and its copy $0648; $EB = 0
    LDY #$01                    ; FCB1
    LDA (WorkX),Y               ; FCB3
    STA PaletteCopy+17          ; FCB5
    STA $0648                   ; FCB8
    INY                         ; FCBB
    LDA (WorkX),Y               ; FCBC
    STA PaletteCopy+18          ; FCBE
    STA $0649                   ; FCC1
    INY                         ; FCC4
    LDA (WorkX),Y               ; FCC5
    STA PaletteCopy+19          ; FCC7
    STA $064A                   ; FCCA
    LDA #$00                    ; FCCD
    STA WorkHalfHeight          ; FCCF
    CLC                         ; FCD1
    RTS                         ; FCD2
CountPaletteUsers:
; $E0/$E1 = number of live enemies ($B0) and bullets ($0580) using palette 0 / 1
    LDA #$00                    ; FCD3
    STA WorkVecX                ; FCD5
    STA WorkVecX+1              ; FCD7
    LDY #$0F                    ; FCD9
LFCDB:
    LDA a:EngineSpeedOld,Y      ; FCDB
    BPL LFCE5                   ; FCDE
    AND #$03                    ; FCE0
    TAX                         ; FCE2
    INC WorkVecX,X              ; FCE3
LFCE5:
    LDA ObjStepYHi,Y            ; FCE5
    BPL LFCEF                   ; FCE8
    AND #$03                    ; FCEA
    TAX                         ; FCEC
    INC WorkVecX,X              ; FCED
LFCEF:
    DEY                         ; FCEF
    BPL LFCDB                   ; FCF0
    RTS                         ; FCF2
LFCF3:
    CLC                         ; FCF3
    RTS                         ; FCF4
ComparePaletteEntry:
; carry set if record ($E8) bytes 1-3 equal $0170+X..$0172+X
    LDY #$01                    ; FCF5
    LDA (WorkX),Y               ; FCF7
    CMP PaletteCopy+16,X        ; FCF9
    BNE LFCF3                   ; FCFC
    INY                         ; FCFE
    LDA (WorkX),Y               ; FCFF
    CMP PaletteCopy+17,X        ; FD01
    BNE LFCF3                   ; FD04
    INY                         ; FD06
    LDA (WorkX),Y               ; FD07
    CMP PaletteCopy+18,X        ; FD09
    BNE LFCF3                   ; FD0C
    SEC                         ; FD0E
    RTS                         ; FD0F
SpawnWaveEnemies:
; for each set bit of the 15-bit mask at script ($CD)+1: FindFreeEnemySlot and SpawnWaveEnemy (bit number in $D0)
    LDY #$01                    ; FD10
    LDA (WaveScriptPtr),Y       ; FD12
    STA WorkVecX                ; FD14
    INY                         ; FD16
    LDA (WaveScriptPtr),Y       ; FD17
    STA WorkVecX+1              ; FD19
    LDA #$0F                    ; FD1B
    STA ShooterLoopCount        ; FD1D
LFD1F:
    LSR WorkVecX+1              ; FD1F
    ROR WorkVecX                ; FD21
    BCC LFD2D                   ; FD23
    JSR FindFreeEnemySlot       ; FD25
    BMI LFD31                   ; FD28
    JSR SpawnWaveEnemy          ; FD2A
LFD2D:
    DEC ShooterLoopCount        ; FD2D
    BPL LFD1F                   ; FD2F
LFD31:
    RTS                         ; FD31
InitEnemyFromRecord:
; slot X from record ($E8)+Y: flags|$EA into $B0,X, type $0480, $04D0, $0510, $0550, $0560, $0530, $0540; clears $0490/$0520/$04C0/$0500/$0570
    LDA (WorkX),Y               ; FD32
    ORA WorkHalfWidth           ; FD34
    STA EngineSpeedOld,X        ; FD36
    INY                         ; FD38
    LDA (WorkX),Y               ; FD39
    STA ObjAnimFrames,X         ; FD3B
    INY                         ; FD3E
    LDA (WorkX),Y               ; FD3F
    STA ObjAngle,X              ; FD41
    INY                         ; FD44
    LDA (WorkX),Y               ; FD45
    STA ObjHandlerLo,X          ; FD47
    INY                         ; FD4A
    LDA (WorkX),Y               ; FD4B
    STA ObjProBank,X            ; FD4D
    INY                         ; FD50
    LDA (WorkX),Y               ; FD51
    STA ObjSpriteAttr,X         ; FD53
    INY                         ; FD56
    LDA (WorkX),Y               ; FD57
    STA ObjHitTop,X             ; FD59
    INY                         ; FD5C
    LDA (WorkX),Y               ; FD5D
    STA ObjHitBottom,X          ; FD5F
    LDA #$00                    ; FD62
    STA ObjSpeedYLo,X           ; FD64
    STA ObjDataPtrLo,X          ; FD67
    STA ObjParent,X             ; FD6A
    STA ObjAnimListLo,X         ; FD6D
    STA ObjShooterByte46,X      ; FD70
    RTS                         ; FD73
SpawnWaveEnemy:
; InitEnemyFromRecord, then the record's entry mode (byte 4) through the table at $FD91 places it by the bit number $D0
    LDY #$05                    ; FD74
    JSR InitEnemyFromRecord     ; FD76
    LDY #$04                    ; FD79
    LDA (WorkX),Y               ; FD7B
    CMP #$FF                    ; FD7D
    BNE LFD82                   ; FD7F
    RTS                         ; FD81
LFD82:
    ASL A                       ; FD82
    TAY                         ; FD83
    LDA LFD91,Y                 ; FD84
    STA WorkStepY               ; FD87
    LDA LFD91+1,Y               ; FD89
    STA WorkStepY+1             ; FD8C
    JMP (WorkStepY)             ; FD8E
LFD91:
    .addr LFD9E                 ; FD91
    .addr LFDBA                 ; FD93
    .addr LFDCA                 ; FD95
    .addr LFDDB                 ; FD97
; data region $03FD99-$03FD9D (unused): bank 01F $FD99-$FD9D: entries 4 ($FDEC) and 5 ($FD9D) of the entry-mode table $FD91 that SpawnWaveEnemy $FD84/$FD89 indexes by byte 4 of the enemy record, and the bare RTS $FD9D of mode 5: no formation record uses entry modes 1, 4 or 5: the 22 records passed to SpawnWaveFormation $FBB9 (bank 015 $B519-$B63E: modes 0, 2, 3; bank 016 $B2FE-$B3BE: mode 3; found from every JMP $FBB9 and its LDA/STA $E8/$E9 pair) have byte 4 = 0, 2 or 3
    .addr LFDEC                 ; FD99
    .addr LFD9D                 ; FD9B
LFD9D:
    .byte $60
LFD9E:
    LDA ShooterLoopCount        ; FD9E
    ASL A                       ; FDA0
    ASL A                       ; FDA1
    ASL A                       ; FDA2
    ASL A                       ; FDA3
    ADC #$08                    ; FDA4
    STA ObjSpeedXHi,X           ; FDA6
    LDA EngineSpeedOld,X        ; FDA9
    AND #$40                    ; FDAB
    BEQ LFDB6                   ; FDAD
    LDA ScrollYPos              ; FDAF
    CLC                         ; FDB1
    ADC #$08                    ; FDB2
    AND #$0F                    ; FDB4
LFDB6:
    STA ObjHitBy,X              ; FDB6
    RTS                         ; FDB9
LFDBA:
; data region $03FDBA-$03FDBA (unused): bank 01F $FDBA: opcode of LDA $D0, the first instruction of the mode-1 placement routine $FDBA of SpawnWaveEnemy whose remaining bytes are the unused region at $03FDBB: reached only through entry 1 (word at $FD93) of the table $FD91 (LDA $FD91,Y at $FD84 with Y = 2 * the formation record's byte 4), and no formation record has entry mode 1 (see $03FDBB); its CPU-read flag alone is the discarded read after the RTS at $FDB9
    .byte $A5
; data region $03FDBB-$03FDC9 (unused): bank 01F $FDBB-$FDC9: rest of the mode-1 placement routine $FDBA of SpawnWaveEnemy (LDA $D0 / ASL x3 / ADC #$08 / STA $04B0,X / LDA #$D4 / STA $04F0,X / RTS), reached only through entry 1 of the table $FD91: no formation record uses entry modes 1, 4 or 5: the 22 records passed to SpawnWaveFormation $FBB9 (bank 015 $B519-$B63E: modes 0, 2, 3; bank 016 $B2FE-$B3BE: mode 3; found from every JMP $FBB9 and its LDA/STA $E8/$E9 pair) have byte 4 = 0, 2 or 3
    .byte $D0,$0A,$0A,$0A,$69,$08,$9D,$B0,$04,$A9,$D4,$9D,$F0,$04,$60
LFDCA:
    LDA #$08                    ; FDCA
    STA ObjSpeedXHi,X           ; FDCC
    LDA ShooterLoopCount        ; FDCF
    ASL A                       ; FDD1
    ASL A                       ; FDD2
    ASL A                       ; FDD3
    ASL A                       ; FDD4
    ADC #$08                    ; FDD5
    STA ObjHitBy,X              ; FDD7
    RTS                         ; FDDA
LFDDB:
    LDA #$F8                    ; FDDB
    STA ObjSpeedXHi,X           ; FDDD
    LDA ShooterLoopCount        ; FDE0
    ASL A                       ; FDE2
    ASL A                       ; FDE3
    ASL A                       ; FDE4
    ASL A                       ; FDE5
    ADC #$08                    ; FDE6
    STA ObjHitBy,X              ; FDE8
    RTS                         ; FDEB
LFDEC:
; data region $03FDEC-$03FDF3 (unused): bank 01F $FDEC-$FDF3: LDA $D0 / ASL x4 / ADC #$08, the start of the mode-4 placement routine $FDEC of SpawnWaveEnemy whose remaining bytes are the unused region at $03FDF4: reached only through entry 4 (word at $FD99) of the table $FD91 (LDA $FD91,Y at $FD84 with Y = 2 * the formation record's byte 4), and no formation record has entry mode 4 (see $03FDF4); the CPU-read flags on $FDEC and $FDF3 are discarded reads (after the RTS at $FDEB; the taken branch at $FD0C, page crossing)
    .byte $A5,$D0,$0A,$0A,$0A,$0A,$69,$08
; data region $03FDF4-$03FDFC (unused): bank 01F $FDF4-$FDFC: rest of the mode-4 placement routine $FDEC of SpawnWaveEnemy (LDA $D0 / ASL x4 / ADC #$08 / STA $04B0,X / LDA $E2 / STA $04F0,X / RTS), reached only through entry 4 of the table $FD91: no formation record uses entry modes 1, 4 or 5: the 22 records passed to SpawnWaveFormation $FBB9 (bank 015 $B519-$B63E: modes 0, 2, 3; bank 016 $B2FE-$B3BE: mode 3; found from every JMP $FBB9 and its LDA/STA $E8/$E9 pair) have byte 4 = 0, 2 or 3
    .byte $9D,$B0,$04,$A5,$E2,$9D,$F0,$04,$60
SetBulletVelocity:
; $E0-$E3 into bullet Y's X speed $0610/$0620 and Y speed $05D0/$05E0
    LDA WorkVecX                ; FDFD
    STA $0610,Y                 ; FDFF
    LDA WorkVecX+1              ; FE02
    STA $0620,Y                 ; FE04
    LDA WorkVecY                ; FE07
    STA ObjHitTop2,Y            ; FE09
    LDA WorkVecY+1              ; FE0C
    STA ObjHitBottom2,Y         ; FE0E
    RTS                         ; FE11
PlaceBulletAtEnemy:
; bullet Y at enemy X's position ($04B0 -> $0600, $04F0 -> $05C0), flags $0580 = $8E, type $0590 and frame $05A0 = 0, fractions cleared
    LDA ObjSpeedXHi,X           ; FE12
    STA $0600,Y                 ; FE15
    LDA ObjHitBy,X              ; FE18
    STA ObjAccelXLo,Y           ; FE1B
    LDA #$8E                    ; FE1E
    STA ObjStepYHi,Y            ; FE20
    LDA #$00                    ; FE23
    STA ObjStepXLo,Y            ; FE25
    STA ObjAccelYFrac,Y         ; FE28
    STA ObjClearMark,Y          ; FE2B
    STA ObjAccelYHi,Y           ; FE2E
    STA $0630,Y                 ; FE31
    RTS                         ; FE34
StepEnemyAnimation:
; A = frames (high nibble) and delay (low nibble): counts $0520 up to the delay, then $0490 up to the frame count; A=1 when it wraps
    PHA                         ; FE35
    LSR A                       ; FE36
    LSR A                       ; FE37
    LSR A                       ; FE38
    LSR A                       ; FE39
    STA ShooterLoopCount        ; FE3A
    PLA                         ; FE3C
    AND #$0F                    ; FE3D
    SEC                         ; FE3F
    SBC ObjDataPtrLo,X          ; FE40
    BNE LFE5F                   ; FE43
    STA ObjDataPtrLo,X          ; FE45
    LDA ShooterLoopCount        ; FE48
    SEC                         ; FE4A
    SBC ObjSpeedYLo,X           ; FE4B
    BNE LFE56                   ; FE4E
    STA ObjSpeedYLo,X           ; FE50
    LDA #$01                    ; FE53
    RTS                         ; FE55
LFE56:
    INC ObjSpeedYLo,X           ; FE56
    LDA ObjSpeedYLo,X           ; FE59
    CMP ShooterLoopCount        ; FE5C
    RTS                         ; FE5E
LFE5F:
    INC ObjDataPtrLo,X          ; FE5F
    RTS                         ; FE62
; data region $03FE63-$03FE63 (other): bank 01F $FE63: opcode of PHA, the first byte of a routine $FE63-$FE8A that nothing calls (A's high nibble to $D0, low nibble against the counter $0520,X, then DEC $0490,X and compare with $D0: an animation countdown); no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $FE63; as data it can be read: AirWarGetRandomOffset $ABF0 (bank 015) builds its pointer as low byte $D8 + $0642 (and $D8 + $0641), high byte $FE with the carry dropped, and reads LDA ($E0),Y at $ABFE/$AC0A, so with the random bytes $0641/$0642 (stirred each frame at $FA2A-$FA3C) any byte of page $FE can be fetched as a random offset, which accounts for the CPU-read flags on the rest of this routine although it never runs
    .byte $48,$4A,$4A,$4A,$4A,$85,$D0,$68,$29,$0F,$38,$FD,$20,$05,$D0,$14
    .byte $9D,$20,$05,$BD,$90,$04,$D0,$03,$A9,$01,$60,$DE,$90,$04,$BD,$90
    .byte $04,$C5,$D0,$60,$FE,$20,$05,$60
AdvanceWaveScript:
; wave script pointer $CD/$CE += A
    CLC                         ; FE8B
    ADC WaveScriptPtr           ; FE8C
    STA WaveScriptPtr           ; FE8E
    BCC LFE94                   ; FE90
; data region $03FE92-$03FE93 (code): bank 01F $FE92-$FE93: INC $CE, the fall-through of the executed BCC $FE94 at $FE90 in AdvanceWaveScript's add ($FE8B: CLC / ADC $CD / STA $CD / BCC / INC $CE / RTS): the carry into the script pointer's high byte, which no recording needed. The read flags are not table reads: $FE92 has the opcode read after the taken branch, and both bytes lie in page $FE, any byte of which AirWarGetRandomOffset $ABF0 can fetch as a random number (see the line for $03FE63)
    INC WaveScriptPtr+1         ; FE92
LFE94:
    RTS                         ; FE94
StepWaveScript:
; wave script pointer $CD/$CE + 1
    INC WaveScriptPtr           ; FE95
    BNE LFE9B                   ; FE97
; data region $03FE99-$03FE9A (code): bank 01F $FE99-$FE9A: INC $CE, the fall-through of the executed BNE $FE9B at $FE97 (INC $CD / BNE / INC $CE / RTS at $FE95: the script pointer plus one), the carry into the high byte, which no recording needed. The read flags are not table reads: $FE99 has the opcode read after the taken branch, and both bytes lie in page $FE, which AirWarGetRandomOffset $ABF0 reads as random numbers (see the line for $03FE63)
    INC WaveScriptPtr+1         ; FE99
LFE9B:
    RTS                         ; FE9B
AddEnemySpeedX:
; $04C0/$04D0,X += A
    CLC                         ; FE9C
    ADC ObjParent,X             ; FE9D
    STA ObjParent,X             ; FEA0
    BCC LFEA8                   ; FEA3
    INC ObjAngle,X              ; FEA5
LFEA8:
    RTS                         ; FEA8
SubEnemySpeedX:
; $04C0/$04D0,X -= A
    STA ShooterLoopCount        ; FEA9
    LDA ObjParent,X             ; FEAB
    SEC                         ; FEAE
    SBC ShooterLoopCount        ; FEAF
    STA ObjParent,X             ; FEB1
    BCS LFEB9                   ; FEB4
    DEC ObjAngle,X              ; FEB6
LFEB9:
    RTS                         ; FEB9
AddEnemySpeedY:
; $0500/$0510,X += A
    CLC                         ; FEBA
    ADC ObjAnimListLo,X         ; FEBB
    STA ObjAnimListLo,X         ; FEBE
    BCC LFEC6                   ; FEC1
    INC ObjHandlerLo,X          ; FEC3
LFEC6:
    RTS                         ; FEC6
SubEnemySpeedY:
; $0500/$0510,X -= A
    STA PadPressed2nd           ; FEC7
    LDA ObjAnimListLo,X         ; FEC9
    SEC                         ; FECC
    SBC PadPressed2nd           ; FECD
    STA ObjAnimListLo,X         ; FECF
    BCS LFED7                   ; FED2
    DEC ObjHandlerLo,X          ; FED4
LFED7:
    RTS                         ; FED7
; data region $03FED8-$03FED8 (other): bank 01F $FED8: first byte ($00) of the note period table $FED8 (words $0000, $06AE, $064E, $05F3, ...), which no instruction addresses as a table; it is the base that AirWarGetRandomOffset $ABF0 (bank 015) uses for random numbers: LDA #$D8 / CLC / ADC $0642 (and $0641) into the pointer's low byte, LDA #$FE into its high byte, LDA ($E0),Y at $ABFE/$AC0A; the byte is read when the random byte is 0 and Y = 0, or when the low byte wraps; certain: the pointer arithmetic; inferred: that the table was meant as note periods (its values are the usual NES period list)
    .byte $00,$00,$AE,$06,$4E,$06,$F3,$05,$9E,$05,$4D,$05,$01,$05,$B9,$04
    .byte $75,$04,$35,$04,$F9,$03,$BF,$03,$8A,$03,$57,$03,$27,$03,$F9,$02
    .byte $CF,$02,$A6,$02,$80,$02,$5C,$02,$3A,$02,$1A,$02,$FC,$01,$DF,$01
    .byte $C5,$01,$AB,$01,$93,$01,$7C,$01,$67,$01,$53,$01,$40,$01,$2E,$01
    .byte $1D,$01,$0D,$01,$FE,$00,$EF,$00,$E2,$00,$D5,$00,$C9,$00,$BE,$00
    .byte $B3,$00,$A9,$00,$A0,$00,$97,$00,$8E,$00,$86,$00,$7F,$00,$77,$00
    .byte $71,$00,$6A,$00,$64,$00,$5F,$00,$59,$00,$54,$00,$50,$00,$4B,$00
    .byte $47,$00,$43,$00,$3F,$00,$3B,$00,$38,$00,$35,$00,$32,$00,$2F,$00
    .byte $2C,$00,$2A,$00,$28,$00,$25,$00,$23,$00,$21,$00,$1F,$00,$1D,$00
    .byte $1C,$00,$1A,$00,$19,$00,$17,$00,$16,$00,$15,$00,$14,$00,$12,$00
    .byte $11,$00,$10,$00,$0F,$00,$0E,$00,$0E,$00,$FF,$FF,$00,$10,$04,$00
    .byte $05,$04,$04,$10,$0A,$15,$01,$16,$0A,$01,$15,$16,$03,$17,$17,$04
    .byte $1C,$1C,$04,$22,$22,$01,$2A,$2A,$01,$2B,$2B,$01,$2C,$2C,$04,$39
    .byte $39,$0A,$48,$48,$13,$4F,$2C,$0A,$39,$17,$07,$1C,$4F,$01,$50,$50
    .byte $01,$51,$51,$01,$52,$52,$01,$53,$53,$01,$54,$2C,$01,$39,$0A,$04
    .byte $15,$54,$05,$5C,$5C,$05,$66,$66,$05,$6F,$6F,$02,$7C,$2C,$06,$39
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
