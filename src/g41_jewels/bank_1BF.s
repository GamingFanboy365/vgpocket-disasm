; Jewels -- bank $1BF, file $37E000-$37FFFF, CPU $E000-$FFFF
; code 4179 bytes, CPU data 38, graphics 0, untouched 5413
.segment "BANK_1BF"

; data region $37E000-$37E000 (unused): bank number byte: the first byte of each of the module's last banks holds the bank's offset in the module in 4 KB units ($1BD: $0A, $1BF: $0E; $1B9 holds $00 and $1BA $FF, graphics); nothing reads it
    .byte $0E
RandomNext:
    LDA RandomSeed              ; E001
    ASL A                       ; E003
    ASL A                       ; E004
    STA $0F                     ; E005
    ASL A                       ; E007
    ASL A                       ; E008
    CLC                         ; E009
    ADC $0F                     ; E00A
    SEC                         ; E00C
    ADC RandomSeed              ; E00D
    STA RandomSeed              ; E00F
    RTS                         ; E011
CopyMemory:
    LDY #$00                    ; E012
LE014:
    LDA ($04),Y                 ; E014
    STA ($02),Y                 ; E016
    LDA $04                     ; E018
    CLC                         ; E01A
    ADC #$01                    ; E01B
    STA $04                     ; E01D
    LDA $05                     ; E01F
    ADC #$00                    ; E021
    STA $05                     ; E023
    LDA $02                     ; E025
    CLC                         ; E027
    ADC #$01                    ; E028
    STA $02                     ; E02A
    LDA $03                     ; E02C
    ADC #$00                    ; E02E
    STA $03                     ; E030
    LDA $06                     ; E032
    SEC                         ; E034
    SBC #$01                    ; E035
    STA $06                     ; E037
    LDA $07                     ; E039
    SBC #$00                    ; E03B
    STA $07                     ; E03D
    LDA $06                     ; E03F
    ORA $07                     ; E041
    BNE LE014                   ; E043
    RTS                         ; E045
FillMemory:
    LDY #$00                    ; E046
LE048:
    LDA $00                     ; E048
    STA ($02),Y                 ; E04A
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
    BNE LE048                   ; E06A
    RTS                         ; E06C
WaitNMI:
    LDA FrameCounter            ; E06D
LE06F:
    CMP FrameCounter            ; E06F
    BEQ LE06F                   ; E071
    RTS                         ; E073
WaitVBlankStart:
    LDA PPUSTATUS               ; E074
    BMI WaitVBlankStart         ; E077
LE079:
    LDA PPUSTATUS               ; E079
    BPL LE079                   ; E07C
    RTS                         ; E07E
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
UploadPalette:
    LDA PPUCTRL_Shadow          ; E08A
    AND #$7F                    ; E08C
    AND #$FB                    ; E08E
    STA PPUCTRL                 ; E090
    LDA #$3F                    ; E093
    STA PPUADDR                 ; E095
    LDA #$00                    ; E098
    STA PPUADDR                 ; E09A
    LDA #$0F                    ; E09D
    STA VT_DMACTRL              ; E09F
    LDA #$04                    ; E0A2
    STA OAMDMA                  ; E0A4
    RTS                         ; E0A7
UploadPaletteAlt:
    LDA PPUCTRL_Shadow          ; E0A8
    AND #$7F                    ; E0AA
    AND #$FB                    ; E0AC
    STA PPUCTRL                 ; E0AE
    LDA #$3F                    ; E0B1
    STA PPUADDR                 ; E0B3
    LDA #$01                    ; E0B6
    STA PPUADDR                 ; E0B8
    LDA #$0F                    ; E0BB
    STA VT_DMACTRL              ; E0BD
    LDA #$04                    ; E0C0
    STA OAMDMA                  ; E0C2
    LDA #$3F                    ; E0C5
    STA PPUADDR                 ; E0C7
    LDA #$FF                    ; E0CA
    STA PPUADDR                 ; E0CC
    LDA PaletteBytes+255        ; E0CF
    STA PPUDATA                 ; E0D2
    RTS                         ; E0D5
FlushVramQueue:
    LDY VramQueueRead           ; E0D6
    CPY VramQueueWrite          ; E0D8
    BEQ LE121                   ; E0DA
LE0DC:
    LDA VramQueue,Y             ; E0DC
    STA PPUADDR                 ; E0DF
    INY                         ; E0E2
    LDA VramQueue,Y             ; E0E3
    STA PPUADDR                 ; E0E6
    INY                         ; E0E9
    LDA VramQueue,Y             ; E0EA
    AND #$80                    ; E0ED
    BEQ LE0FA                   ; E0EF
    LDA PPUCTRL_Shadow          ; E0F1
    AND #$7F                    ; E0F3
    ORA #$04                    ; E0F5
    STA PPUCTRL                 ; E0F7
LE0FA:
    LDA VramQueue,Y             ; E0FA
    AND #$40                    ; E0FD
    BEQ LE10A                   ; E0FF
    LDA PPUCTRL_Shadow          ; E101
    AND #$7F                    ; E103
    AND #$FB                    ; E105
    STA PPUCTRL                 ; E107
LE10A:
    LDA VramQueue,Y             ; E10A
    AND #$3F                    ; E10D
    TAX                         ; E10F
    INY                         ; E110
LE111:
    LDA VramQueue,Y             ; E111
    STA PPUDATA                 ; E114
    INY                         ; E117
    DEX                         ; E118
    BPL LE111                   ; E119
    CPY VramQueueWrite          ; E11B
    BNE LE0DC                   ; E11D
    STY VramQueueRead           ; E11F
LE121:
    RTS                         ; E121
JumpTableA:
    ASL A                       ; E122
    TAY                         ; E123
    INY                         ; E124
    PLA                         ; E125
    STA $04                     ; E126
    PLA                         ; E128
    STA $05                     ; E129
    LDA ($04),Y                 ; E12B
    STA $02                     ; E12D
    INY                         ; E12F
    LDA ($04),Y                 ; E130
    STA $03                     ; E132
    JMP ($0002)                 ; E134
SetStateMajor:
    STA StateMajor              ; E137
    LDA #$00                    ; E139
    STA StateMinor              ; E13B
    RTS                         ; E13D
NextStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    LDA StateMajor              ; E13E
    AND #$F0                    ; E140
    CLC                         ; E142
    ADC #$10                    ; E143
    STA StateMajor              ; E145
    LDA #$00                    ; E147
    STA StateMinor              ; E149
    RTS                         ; E14B
IncStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    INC StateMajor              ; E14C
    LDA #$00                    ; E14E
    STA StateMinor              ; E150
    RTS                         ; E152
; data region $37E153-$37E162 (unused): code: the kernel's SetStateMinor ($E153), NextStateMinor ($E156) and IncStateMinor ($E160), the same code as in Sub Hunter ($E17A-$E189); nothing calls them
    .byte $85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E163
    LSR A                       ; E165
    STA VT_PRG_8000             ; E166
    RTS                         ; E169
MapRomA000:
    LDA AddrA000Bank            ; E16A
    LSR A                       ; E16C
    STA VT_PRG_A000             ; E16D
    RTS                         ; E170
WriteChrBanks:
    LDA ChrBank0000             ; E171
    STA VT_CHR_0000             ; E173
    LDA ChrBank0800             ; E176
    STA VT_CHR_0800             ; E178
    LDA ChrBank1000             ; E17B
    STA VT_CHR_1000             ; E17D
    LDA ChrBank1400             ; E180
    STA VT_CHR_1400             ; E182
    LDA ChrBank1800             ; E185
    STA VT_CHR_1800             ; E187
    LDA ChrBank1C00             ; E18A
    STA VT_CHR_1C00             ; E18C
    RTS                         ; E18F
BiosKeyFun:
    JSR ReadPadsTwice           ; E190
    RTS                         ; E193
ReadPadsTwice:
    LDX #$00                    ; E194
    JSR ReadPadsRaw             ; E196
    LDX #$02                    ; E199
    JSR ReadPadsRaw             ; E19B
    LDA $00                     ; E19E
    CMP $02                     ; E1A0
    BNE ClearPads               ; E1A2
    LDA $01                     ; E1A4
    CMP $03                     ; E1A6
    BNE ClearPads               ; E1A8
    LDX #$00                    ; E1AA
    JSR UpdatePadEdges          ; E1AC
    INX                         ; E1AF
UpdatePadEdges:
    LDA $00,X                   ; E1B0
    STA $0F                     ; E1B2
    EOR PadHeld,X               ; E1B4
    AND $00,X                   ; E1B6
    STA PadPressed,X            ; E1B8
    LDA $0F                     ; E1BA
    STA PadHeld,X               ; E1BC
    RTS                         ; E1BE
ClearPads:
    LDA #$00                    ; E1BF
    STA PadHeld                 ; E1C1
    STA PadHeld2                ; E1C3
    STA PadPressed              ; E1C5
    STA PadPressed2             ; E1C7
    RTS                         ; E1C9
ReadPadsRaw:
    LDA #$01                    ; E1CA
    STA JOY1                    ; E1CC
    LDA #$00                    ; E1CF
    STA JOY1                    ; E1D1
    LDY #$08                    ; E1D4
LE1D6:
    LDA JOY1                    ; E1D6
    AND #$01                    ; E1D9
    STA $04                     ; E1DB
    LSR A                       ; E1DD
    ORA $04                     ; E1DE
    LSR A                       ; E1E0
    ROL $00,X                   ; E1E1
    LDA JOY2                    ; E1E3
    AND #$01                    ; E1E6
    STA $05                     ; E1E8
    LSR A                       ; E1EA
    ORA $05                     ; E1EB
    LSR A                       ; E1ED
    ROL $01,X                   ; E1EE
    DEY                         ; E1F0
    BNE LE1D6                   ; E1F1
    RTS                         ; E1F3
LE1F4:
    RTS                         ; E1F4
NmiVramBurst:
    LDA MapScrollRequest        ; E1F5
    AND #$10                    ; E1F7
    BEQ LE1F4                   ; E1F9
    LDA MapScrollRequest        ; E1FB
    AND #$EF                    ; E1FD
    STA MapScrollRequest        ; E1FF
    LDA PPUCTRL_Shadow          ; E201
    AND #$7F                    ; E203
    AND #$FB                    ; E205
    STA PPUCTRL                 ; E207
    TSX                         ; E20A
    STX NmiSavedSP              ; E20B
    LDX #$FF                    ; E20D
    TXS                         ; E20F
    LDA MapRowPpuAddr+1         ; E210
    STA PPUADDR                 ; E212
    LDA MapRowPpuAddr           ; E215
    STA PPUADDR                 ; E217
    PLA                         ; E21A
    STA PPUDATA                 ; E21B
    PLA                         ; E21E
    STA PPUDATA                 ; E21F
    PLA                         ; E222
    STA PPUDATA                 ; E223
    PLA                         ; E226
    STA PPUDATA                 ; E227
    PLA                         ; E22A
    STA PPUDATA                 ; E22B
    PLA                         ; E22E
    STA PPUDATA                 ; E22F
    PLA                         ; E232
    STA PPUDATA                 ; E233
    PLA                         ; E236
    STA PPUDATA                 ; E237
    PLA                         ; E23A
    STA PPUDATA                 ; E23B
    PLA                         ; E23E
    STA PPUDATA                 ; E23F
    PLA                         ; E242
    STA PPUDATA                 ; E243
    PLA                         ; E246
    STA PPUDATA                 ; E247
    PLA                         ; E24A
    STA PPUDATA                 ; E24B
    PLA                         ; E24E
    STA PPUDATA                 ; E24F
    PLA                         ; E252
    STA PPUDATA                 ; E253
    PLA                         ; E256
    STA PPUDATA                 ; E257
    PLA                         ; E25A
    STA PPUDATA                 ; E25B
    PLA                         ; E25E
    STA PPUDATA                 ; E25F
    PLA                         ; E262
    STA PPUDATA                 ; E263
    PLA                         ; E266
    STA PPUDATA                 ; E267
    PLA                         ; E26A
    STA PPUDATA                 ; E26B
    PLA                         ; E26E
    STA PPUDATA                 ; E26F
    PLA                         ; E272
    STA PPUDATA                 ; E273
    PLA                         ; E276
    STA PPUDATA                 ; E277
    PLA                         ; E27A
    STA PPUDATA                 ; E27B
    PLA                         ; E27E
    STA PPUDATA                 ; E27F
    PLA                         ; E282
    STA PPUDATA                 ; E283
    PLA                         ; E286
    STA PPUDATA                 ; E287
    PLA                         ; E28A
    STA PPUDATA                 ; E28B
    PLA                         ; E28E
    STA PPUDATA                 ; E28F
    PLA                         ; E292
    STA PPUDATA                 ; E293
    PLA                         ; E296
    STA PPUDATA                 ; E297
    LDX NmiSavedSP              ; E29A
    TXS                         ; E29C
    RTS                         ; E29D
LE29E:
    RTS                         ; E29E
UploadMapColumn:
; as UploadMapColumn in Fungi with the request bit 5 in $87
    LDA MapScrollRequest        ; E29F
    AND #$20                    ; E2A1
    BEQ LE29E                   ; E2A3
    LDA MapScrollRequest        ; E2A5
    AND #$DF                    ; E2A7
    STA MapScrollRequest        ; E2A9
    LDA PPUCTRL_Shadow          ; E2AB
    AND #$7F                    ; E2AD
    ORA #$04                    ; E2AF
    STA PPUCTRL                 ; E2B1
    TSX                         ; E2B4
    STX NmiSavedSP              ; E2B5
    LDX #$1F                    ; E2B7
    TXS                         ; E2B9
    LDA MapColPpuAddr+1         ; E2BA
    STA PPUADDR                 ; E2BC
    LDA MapColPpuAddr           ; E2BF
    CLC                         ; E2C1
    ADC #$00                    ; E2C2
    STA PPUADDR                 ; E2C4
    PLA                         ; E2C7
    STA PPUDATA                 ; E2C8
    PLA                         ; E2CB
    STA PPUDATA                 ; E2CC
    PLA                         ; E2CF
    STA PPUDATA                 ; E2D0
    PLA                         ; E2D3
    STA PPUDATA                 ; E2D4
    PLA                         ; E2D7
    STA PPUDATA                 ; E2D8
    PLA                         ; E2DB
    STA PPUDATA                 ; E2DC
    PLA                         ; E2DF
    STA PPUDATA                 ; E2E0
    PLA                         ; E2E3
    STA PPUDATA                 ; E2E4
    PLA                         ; E2E7
    STA PPUDATA                 ; E2E8
    PLA                         ; E2EB
    STA PPUDATA                 ; E2EC
    PLA                         ; E2EF
    STA PPUDATA                 ; E2F0
    PLA                         ; E2F3
    STA PPUDATA                 ; E2F4
    PLA                         ; E2F7
    STA PPUDATA                 ; E2F8
    PLA                         ; E2FB
    STA PPUDATA                 ; E2FC
    PLA                         ; E2FF
    STA PPUDATA                 ; E300
    PLA                         ; E303
    STA PPUDATA                 ; E304
    PLA                         ; E307
    STA PPUDATA                 ; E308
    PLA                         ; E30B
    STA PPUDATA                 ; E30C
    PLA                         ; E30F
    STA PPUDATA                 ; E310
    PLA                         ; E313
    STA PPUDATA                 ; E314
    PLA                         ; E317
    STA PPUDATA                 ; E318
    PLA                         ; E31B
    STA PPUDATA                 ; E31C
    PLA                         ; E31F
    STA PPUDATA                 ; E320
    PLA                         ; E323
    STA PPUDATA                 ; E324
    PLA                         ; E327
    STA PPUDATA                 ; E328
    PLA                         ; E32B
    STA PPUDATA                 ; E32C
    PLA                         ; E32F
    STA PPUDATA                 ; E330
    PLA                         ; E333
    STA PPUDATA                 ; E334
    PLA                         ; E337
    STA PPUDATA                 ; E338
    PLA                         ; E33B
    STA PPUDATA                 ; E33C
    LDX NmiSavedSP              ; E33F
    TXS                         ; E341
    RTS                         ; E342
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E343
    CLC                         ; E345
    ADC ScreenOffset            ; E346
    LSR A                       ; E348
    LSR A                       ; E349
    LSR A                       ; E34A
    AND #$1F                    ; E34B
    STA $04                     ; E34D
    LDA #$00                    ; E34F
    STA $05                     ; E351
    ASL $04                     ; E353
    ROL $05                     ; E355
    ASL $04                     ; E357
    ROL $05                     ; E359
    ASL $04                     ; E35B
    ROL $05                     ; E35D
    ASL $04                     ; E35F
    ROL $05                     ; E361
    ASL $04                     ; E363
    ROL $05                     ; E365
    ASL $04                     ; E367
    ROL $05                     ; E369
    LDA ScrollX                 ; E36B
    CLC                         ; E36D
    ADC CurObjSlot              ; E36E
    LSR A                       ; E370
    LSR A                       ; E371
    LSR A                       ; E372
    AND #$1F                    ; E373
    ASL A                       ; E375
    CLC                         ; E376
    ADC $04                     ; E377
    STA $04                     ; E379
    LDA $05                     ; E37B
    CLC                         ; E37D
    ADC #$20                    ; E37E
    STA $05                     ; E380
    RTS                         ; E382
; data region $37E383-$37E3A8 (unused): code: JSR $E343 (the never-run library routine that turns a position into a PPU address in $04/$05), then one VRAM queue entry at $0300 + $2D (address, length 1, the bytes in $00/$01), RTS; no JSR/JMP or pointer to $E383 in the module's banks
    .byte $20,$43,$E3,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03
    .byte $C8,$A9,$01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99
    .byte $00,$03,$C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; E3A9
    STA $00                     ; E3AB
    LDA #$00                    ; E3AD
    STA $02                     ; E3AF
    LDA #$04                    ; E3B1
    STA $03                     ; E3B3
    LDA #$40                    ; E3B5
    STA $06                     ; E3B7
    LDA #$00                    ; E3B9
    STA $07                     ; E3BB
    JSR FillMemory              ; E3BD
    RTS                         ; E3C0
RestartIrqTimer:
    LDX IRQEnable               ; E3C1
    BEQ LE3CD                   ; E3C3
    LDA PortC000Val             ; E3C5
    STA VT_TIMER_PRELOAD        ; E3C7
    STA VT_TIMER_RELOAD         ; E3CA
LE3CD:
    LDA #$00                    ; E3CD
    STA VT_TIMER_IRQOFF,X       ; E3CF
    RTS                         ; E3D2
Multiply8x8:
    LDA #$00                    ; E3D3
    STA $02                     ; E3D5
    LDY #$08                    ; E3D7
LE3D9:
    LSR $00                     ; E3D9
    BCC LE3E0                   ; E3DB
    CLC                         ; E3DD
    ADC $01                     ; E3DE
LE3E0:
    ROR A                       ; E3E0
    ROR $02                     ; E3E1
    DEY                         ; E3E3
    BNE LE3D9                   ; E3E4
    STA $03                     ; E3E6
    RTS                         ; E3E8
Divide32by16:
    LDA #$00                    ; E3E9
    STA $06                     ; E3EB
    STA $07                     ; E3ED
    LDY #$20                    ; E3EF
    CLC                         ; E3F1
    ROL $00                     ; E3F2
    ROL $01                     ; E3F4
    ROL $02                     ; E3F6
    ROL $03                     ; E3F8
LE3FA:
    ROL $06                     ; E3FA
    ROL $07                     ; E3FC
    BCS LE410                   ; E3FE
    LDA $07                     ; E400
    CMP $05                     ; E402
    BEQ LE40A                   ; E404
    BCC LE41D                   ; E406
    BCS LE410                   ; E408
LE40A:
    LDA $06                     ; E40A
    CMP $04                     ; E40C
    BCC LE41D                   ; E40E
LE410:
    LDA $06                     ; E410
    SBC $04                     ; E412
    STA $06                     ; E414
    LDA $07                     ; E416
    SBC $05                     ; E418
    STA $07                     ; E41A
    SEC                         ; E41C
LE41D:
    ROL $00                     ; E41D
    ROL $01                     ; E41F
    ROL $02                     ; E421
    ROL $03                     ; E423
    DEY                         ; E425
    BNE LE3FA                   ; E426
    RTS                         ; E428
; data region $37E429-$37E4FA (unused): code: bank 1BF $E429-$E4FA, kernel library routines that Jewels never calls, decoding on instruction boundaries to the region at $37E4FB: $E429 splits the word $06/$07 into five decimal digits in $10-$14 (LDY #$00; divisor from the tables $E455 = $10,$E8,$64,$0A,$01 and $E45A = $27,$03,$00,$00,$00, i.e. 10000, 1000, 100, 10, 1; JSR Divide32by16 $E3E9; CPY #$05, RTS at $E454; the two 5-byte tables are read only by its LDA $E455,Y / LDA $E45A,Y); $E45F adds $0E/$0F to the word $0514 + 2 * $0502 (RTS $E475); $E476 inserts $00/$01 into the sorted 6-word table at $0516 (score table, RTS $E4DC); $E4DD-$E4FA is the start of the routine that the region at $37E4FB continues (adds $0545 to $0528). The last three are the same bytes as the uncalled Leap routines $E486, $E49D and $E504. No JSR/JMP operand, jump table word or lo/hi immediate pair for $E429, $E45F, $E476 or $E4DD in banks 1B8-1BF; the CPU-read flags on $E429 and $E4FA are discarded reads (after the RTS at $E428, end of the divide; the taken BNE at $E426 to $E3FA reads $E4FA)
    .byte $A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03
    .byte $B9,$55,$E4,$85,$04,$B9,$5A,$E4,$85,$05,$98,$48,$20,$E9,$E3,$68
    .byte $A8,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$D7,$60,$10,$E8,$64,$0A
    .byte $01,$27,$03,$00,$00,$00,$AD,$02,$05,$0A,$A8,$B9,$14,$05,$18,$65
    .byte $0E,$99,$14,$05,$B9,$15,$05,$65,$0F,$99,$15,$05,$60,$A9,$05,$85
    .byte $17,$A5,$17,$0A,$A8,$A5,$01,$D9,$17,$05,$90,$0D,$D0,$07,$A5,$00
    .byte $D9,$16,$05,$90,$04,$C6,$17,$10,$E8,$E6,$17,$A5,$17,$C9,$06,$F0
    .byte $42,$A9,$05,$85,$16,$A5,$16,$C5,$17,$F0,$2A,$A5,$16,$38,$E9,$01
    .byte $0A,$A8,$B9,$16,$05,$48,$A5,$16,$0A,$A8,$68,$99,$16,$05,$A5,$16
    .byte $38,$E9,$01,$0A,$A8,$B9,$17,$05,$48,$A5,$16,$0A,$A8,$68,$99,$17
    .byte $05,$C6,$16,$D0,$D0,$A5,$17,$0A,$A8,$A5,$00,$99,$16,$05,$A5,$01
    .byte $99,$17,$05,$60,$AD,$28,$05,$18,$6D,$45,$05,$8D,$28,$05,$A9,$00
    .byte $69,$00,$85,$0F,$AD,$43,$05,$29,$01,$D0,$11,$AD,$29,$05,$38,$E5
    .byte $0F,$8D
; data region $37E4FB-$37E59D (unused): code: the rest of a routine at $E4DD (adds $0545 to $0528, carries into $0529 up or down by bit 0 of $0543, flips bit 0 of $18 on a wrap, then subtracts the per-object values at $0CB0 ... and puts the result into $1B), RTS at $E59D; the same library code as at $E504/$E5C5 in Sub Hunter and twelve other games, called in none of them; no JSR/JMP or pointer to $E4DD, $E59E, $E852, $E876 or $E88D in the module's banks
    .byte $29,$05,$B0,$06,$A5,$18,$49,$01,$85,$18,$AD,$43,$05,$29,$01,$F0
    .byte $11,$AD,$29,$05,$18,$65,$0F,$8D,$29,$05,$90,$06,$A5,$18,$49,$01
    .byte $85,$18,$A2,$00,$BD,$B0,$0C,$30,$12,$AD,$29,$05,$38,$FD,$B0,$0C
    .byte $8D,$29,$05,$B0,$06,$A5,$18,$49,$01,$85,$18,$BD,$B0,$0C,$10,$14
    .byte $BD,$B0,$0C,$49,$FF,$38,$6D,$29,$05,$8D,$29,$05,$90,$06,$A5,$18
    .byte $49,$01,$85,$18,$AD,$29,$05,$85,$1A,$AD,$2A,$05,$18,$6D,$46,$05
    .byte $8D,$2A,$05,$A9,$00,$69,$00,$85,$0F,$AD,$44,$05,$29,$08,$D0,$12
    .byte $AD,$44,$05,$29,$01,$D0,$0B,$AD,$2B,$05,$F0,$06,$38,$E5,$0F,$8D
    .byte $2B,$05,$AD,$44,$05,$29,$08,$D0,$14,$AD,$44,$05,$29,$01,$F0,$0D
    .byte $AD,$2B,$05,$C9,$10,$B0,$06,$18,$65,$0F,$8D,$2B,$05,$AD,$2B,$05
    .byte $85,$1B,$60
; data region $37E59E-$37E631 (unused): code: a routine that steps the phase $053B by $053C, picks one of 16 tables through the words at $E632 and writes per-line values for lines $052E-$052F into $7900,X (the table byte, negated when $0537 >= $80, plus $0530) and $7B00,X (bits of $18 with the table byte); RTS at $E631; the same library code as at $E504/$E5C5 in Sub Hunter and twelve other games, called in none of them; no JSR/JMP or pointer to $E4DD, $E59E, $E852, $E876 or $E88D in the module's banks
    .byte $AD,$3B,$05,$18,$6D,$3C,$05,$8D,$3B,$05,$AD,$3B,$05,$29,$0F,$0A
    .byte $A8,$B9,$32,$E6,$85,$02,$C8,$B9,$32,$E6,$85,$03,$AD,$36,$05,$85
    .byte $00,$AD,$37,$05,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85
    .byte $00,$A5,$01,$49,$FF,$69,$00,$85,$01,$A5,$01,$29,$0F,$18,$69,$30
    .byte $85,$30,$20,$63,$E1,$A5,$00,$29,$FC,$85,$04,$A9,$00,$85,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $05,$09,$80,$85,$05,$A0,$00,$AE,$2E,$05,$B1,$04,$85,$0F,$AD,$37
    .byte $05,$C9,$80,$A5,$0F,$90,$05,$49,$FF,$18,$69,$01,$18,$6D,$30,$05
    .byte $9D,$00,$79,$A5,$18,$29,$FC,$11,$02,$9D,$00,$7B,$C8,$E8,$EC,$2F
    .byte $05,$D0,$D7,$60
; data region $37E632-$37E651 (unused): table of 16 words $E652, $E672 ... $E832 (32 bytes apart), read only by the uncalled routine at $E59E (LDA $E632,Y at $E5AF/$E5B5)
    .byte $52,$E6,$72,$E6,$92,$E6,$B2,$E6,$D2,$E6,$F2,$E6,$12,$E7,$32,$E7
    .byte $52,$E7,$72,$E7,$92,$E7,$B2,$E7,$D2,$E7,$F2,$E7,$12,$E8,$32,$E8
; data region $37E652-$37E851 (unused): 16 tables of 32 bytes of 0 and 1 (each a slightly shifted pattern of the one before), pointed at by the words at $E632 and read only by the uncalled routine at $E59E through ($02),Y/($04),Y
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
; data region $37E852-$37E8BF (unused): code: four small routines at $E852, $E876, $E88D and $E8A4 (object values at $0860/$08A8/$08C0/$08D8/$08F0 against $0534 and the line table at $7900; $E8A4 maps bank $20 + ($01 >> 4) at $8000 and reads a byte at ($00)), each ending RTS; $E8A4 is called only from $E869 and $E89A; the same library code as at $E504/$E5C5 in Sub Hunter and twelve other games, called in none of them; no JSR/JMP or pointer to $E4DD, $E59E, $E852, $E876 or $E88D in the module's banks
    .byte $BD,$C0,$08,$0A,$BD,$A8,$08,$5D,$C0,$08,$69,$00,$85,$01,$BD,$60
    .byte $08,$38,$ED,$34,$05,$85,$00,$20,$A4,$E8,$5D,$C0,$08,$18,$69,$80
    .byte $9D,$F0,$08,$60,$BD,$D8,$08,$38,$E9,$70,$4A,$18,$6D,$2E,$05,$A8
    .byte $BD,$F0,$08,$38,$F9,$00,$79,$9D,$F0,$08,$60,$A9,$48,$85,$01,$BD
    .byte $60,$08,$38,$ED,$34,$05,$85,$00,$20,$A4,$E8,$18,$69,$68,$9D,$D8
    .byte $08,$60,$A5,$01,$4A,$4A,$4A,$4A,$18,$69,$20,$85,$30,$20,$63,$E1
    .byte $A5,$01,$29,$0F,$18,$69,$80,$85,$01,$A0,$00,$B1,$00,$60
; data region $37E8C0-$37E8D3 (unused): code: the start of the kernel's HandlePause ($E8C0: Start toggles $3F; its loop at $E8D4 is decoded), the same routine as HandlePause in Fire Fight ($E9A4); no JSR/JMP or pointer to $E8C0 in the module's banks
    .byte $A5,$3F,$F0,$05,$C9,$FF,$D0,$0C,$60,$A5,$34,$29,$10,$F0,$27,$A9
    .byte $FF,$85,$3F,$60
LE8D4:
    LDA NMIFlag                 ; E8D4
    ORA #$80                    ; E8D6
    STA NMIFlag                 ; E8D8
    JSR ClrACTFun               ; E8DA
    JSR BiosKeyFun              ; E8DD
    JSR DrawObjects             ; E8E0
    LDA NMIFlag                 ; E8E3
    AND #$7F                    ; E8E5
    STA NMIFlag                 ; E8E7
    JSR WaitNMI                 ; E8E9
    LDA PadPressed              ; E8EC
    AND #$10                    ; E8EE
    BEQ LE8D4                   ; E8F0
    LDA #$00                    ; E8F2
    STA PauseState              ; E8F4
    RTS                         ; E8F6
; data region $37E8F7-$37E908 (unused): code: a routine at $E8F7 (NMI off through PPUCTRL, ClearPaletteBuffer, WaitVBlankStart $E074, $E07F, UploadPalette $E08A, PPUCTRL back, RTS at $E90F); no JSR/JMP or pointer to $E8F7 in the module's banks
    .byte $A5,$18,$29,$7F,$8D,$00,$20,$20,$A9,$E3,$20,$74,$E0,$20,$8A,$E0
    .byte $20,$7F,$E0,$A5,$18,$8D,$00,$20,$60
LE910:
    RTS                         ; E910
EVTCVTFun:
    LDA ObjConvert,X            ; E911
    AND #$80                    ; E914
    BEQ LE910                   ; E916
    LDA EVTType,X               ; E918
    ASL A                       ; E91B
    TAY                         ; E91C
    LDA B1BD_A001,Y             ; E91D
    STA $02                     ; E920
    LDA B1BD_A001+1,Y           ; E922
    STA $03                     ; E925
    BCC LE933                   ; E927
    LDA B1BD_A100+1,Y           ; E929
    STA $02                     ; E92C
    LDA B1BD_A102,Y             ; E92E
    STA $03                     ; E931
LE933:
    LDA ObjAnimSet,X            ; E933
    AND #$F0                    ; E936
    LSR A                       ; E938
    LSR A                       ; E939
    LSR A                       ; E93A
    CLC                         ; E93B
    ADC $02                     ; E93C
    STA $02                     ; E93E
    LDA $03                     ; E940
    ADC #$00                    ; E942
    STA $03                     ; E944
    LDY #$00                    ; E946
    LDA ($02),Y                 ; E948
    STA $04                     ; E94A
    INY                         ; E94C
    LDA ($02),Y                 ; E94D
    STA $05                     ; E94F
    LDA ObjAnimSet,X            ; E951
    AND #$0F                    ; E954
    ASL A                       ; E956
    TAY                         ; E957
    LDA ($04),Y                 ; E958
    STA $02                     ; E95A
    INY                         ; E95C
    LDA ($04),Y                 ; E95D
    STA $03                     ; E95F
    LDA ObjAction,X             ; E961
    ASL A                       ; E964
    TAY                         ; E965
    BCC LE96F                   ; E966
    LDA $03                     ; E968
    CLC                         ; E96A
    ADC #$01                    ; E96B
    STA $03                     ; E96D
LE96F:
    LDA ($02),Y                 ; E96F
    STA $04                     ; E971
    INY                         ; E973
    LDA ($02),Y                 ; E974
    STA $05                     ; E976
    LDY #$00                    ; E978
    LDA ($04),Y                 ; E97A
    STA ObjHandlerLo,X          ; E97C
    INY                         ; E97F
    LDA ($04),Y                 ; E980
    STA ObjHandlerHi,X          ; E982
    INY                         ; E985
    LDA ($04),Y                 ; E986
    STA ObjAnimTicks,X          ; E988
    INY                         ; E98B
    LDA ($04),Y                 ; E98C
    STA ObjAnimFrames,X         ; E98E
    INY                         ; E991
    LDA ObjConvert,X            ; E992
    AND #$20                    ; E995
    BNE LE9B0                   ; E997
    LDA #$00                    ; E999
    STA ObjAccelYFrac,X         ; E99B
    STA ObjAccelYLo,X           ; E99E
    STA ObjAccelYHi,X           ; E9A1
    STA ObjAccelXFrac,X         ; E9A4
    STA ObjAccelXLo,X           ; E9A7
    STA ObjAccelXHi,X           ; E9AA
    JSR SetObjectSpeed          ; E9AD
LE9B0:
    LDA ObjConvert,X            ; E9B0
    AND #$10                    ; E9B3
    BNE LE9C1                   ; E9B5
    LDA #$00                    ; E9B7
    STA ObjAnimTick,X           ; E9B9
    LDA #$00                    ; E9BC
    STA ObjAnimFrame,X          ; E9BE
LE9C1:
    LDA $04                     ; E9C1
    CLC                         ; E9C3
    ADC #$08                    ; E9C4
    STA ObjAnimListLo,X         ; E9C6
    LDA $05                     ; E9C9
    ADC #$00                    ; E9CB
    STA ObjAnimListHi,X         ; E9CD
    LDA #$40                    ; E9D0
    STA ObjConvert,X            ; E9D2
    LDA #$FF                    ; E9D5
    STA ObjFrame,X              ; E9D7
    RTS                         ; E9DA
EVTRunFun:
; jumps to the object's handler ($0B30/$0B48)
    LDA ObjHandlerLo,X          ; E9DB
    STA $04                     ; E9DE
    LDA ObjHandlerHi,X          ; E9E0
    STA $05                     ; E9E3
    JMP ($0004)                 ; E9E5
; data region $37E9E8-$37E9E8 (unused): RTS after JMP ($0004) at $E9E5 in the object handler dispatcher, never reached because the indirect jump always leaves
    .byte $60
ClearObject:
    LDA #$FF                    ; E9E9
    STA EVTType,X               ; E9EB
    LDA #$FF                    ; E9EE
    STA ObjClearMark,X          ; E9F0
    LDA #$FF                    ; E9F3
    STA ObjFrame,X              ; E9F5
    LDA #$00                    ; E9F8
    STA ObjHitClass,X           ; E9FA
    LDA #$00                    ; E9FD
    STA ObjHitBy,X              ; E9FF
    LDA #$00                    ; EA02
    STA ObjMoveMask,X           ; EA04
    LDA #$00                    ; EA07
    STA ObjAnimSet,X            ; EA09
    LDA #$00                    ; EA0C
    STA ObjHitTop,X             ; EA0E
    LDA #$00                    ; EA11
    STA ObjHitLeft,X            ; EA13
    LDA #$00                    ; EA16
    STA ObjHitBottom,X          ; EA18
    LDA #$00                    ; EA1B
    STA ObjHitRight,X           ; EA1D
    LDA #$00                    ; EA20
    STA ObjConvert,X            ; EA22
    RTS                         ; EA25
EVTActFun:
    LDA ObjAnimListLo,X         ; EA26
    STA $04                     ; EA29
    LDA ObjAnimListHi,X         ; EA2B
    STA $05                     ; EA2E
    LDA ObjAnimFrame,X          ; EA30
    TAY                         ; EA33
    LDA ($04),Y                 ; EA34
    CMP ObjFrame,X              ; EA36
    BEQ LEA62                   ; EA39
    LDA ObjSpriteAttr,X         ; EA3B
    AND #$08                    ; EA3E
    BEQ LEA49                   ; EA40
    LDA ObjFrame,X              ; EA42
    CMP #$FF                    ; EA45
    BNE LEA5D                   ; EA47
LEA49:
    LDA NMIFlag                 ; EA49
    AND #$08                    ; EA4B
    BNE LEA62                   ; EA4D
    LDA NMIFlag                 ; EA4F
    ORA #$08                    ; EA51
    STA NMIFlag                 ; EA53
    LDA ObjHitClass,X           ; EA55
    ORA #$80                    ; EA58
    STA ObjHitClass,X           ; EA5A
LEA5D:
    LDA ($04),Y                 ; EA5D
    STA ObjFrame,X              ; EA5F
LEA62:
    LDA ObjConvert,X            ; EA62
    AND #$10                    ; EA65
    BNE LEA89                   ; EA67
    LDA ObjAnimTick,X           ; EA69
    CLC                         ; EA6C
    ADC #$01                    ; EA6D
    CMP ObjAnimTicks,X          ; EA6F
    BCC LEA86                   ; EA72
    LDA ObjAnimFrame,X          ; EA74
    CLC                         ; EA77
    ADC #$01                    ; EA78
    CMP ObjAnimFrames,X         ; EA7A
    BCC LEA81                   ; EA7D
    LDA #$00                    ; EA7F
LEA81:
    STA ObjAnimFrame,X          ; EA81
    LDA #$00                    ; EA84
LEA86:
    STA ObjAnimTick,X           ; EA86
LEA89:
    RTS                         ; EA89
EVTPosiFun:
    LDA ObjConvert,X            ; EA8A
    AND #$20                    ; EA8D
    BNE LEAA0                   ; EA8F
    LDA ObjMoveMask,X           ; EA91
    AND #$7F                    ; EA94
    AND FrameCounter            ; EA96
    BNE LEAA0                   ; EA98
    JSR MoveObjectY             ; EA9A
    JSR MoveObjectX             ; EA9D
LEAA0:
    RTS                         ; EAA0
MoveObjectY:
    LDA ObjFlags,X              ; EAA1
    AND #$10                    ; EAA4
    BNE LEB0E                   ; EAA6
    LDA ObjAccelYFrac,X         ; EAA8
    CLC                         ; EAAB
    ADC ObjSpeedYFrac,X         ; EAAC
    STA ObjSpeedYFrac,X         ; EAAF
    LDA ObjSpeedYLo,X           ; EAB2
    ADC ObjAccelYLo,X           ; EAB5
    STA ObjSpeedYLo,X           ; EAB8
    LDA ObjSpeedYHi,X           ; EABB
    ADC ObjAccelYHi,X           ; EABE
    STA ObjSpeedYHi,X           ; EAC1
    LDA ObjYFrac,X              ; EAC4
    CLC                         ; EAC7
    ADC ObjSpeedYFrac,X         ; EAC8
    STA ObjYFrac,X              ; EACB
    LDA ObjSpeedYLo,X           ; EACE
    ADC #$00                    ; EAD1
    STA ObjStepYLo,X            ; EAD3
    LDA ObjSpeedYHi,X           ; EAD6
    ADC #$00                    ; EAD9
    STA ObjStepYHi,X            ; EADB
    LDA ObjFlags,X              ; EADE
    AND #$04                    ; EAE1
    BEQ LEAFA                   ; EAE3
    LDA ObjStepYLo,X            ; EAE5
    EOR #$FF                    ; EAE8
    CLC                         ; EAEA
    ADC #$01                    ; EAEB
    STA ObjStepYLo,X            ; EAED
    LDA ObjStepYHi,X            ; EAF0
    EOR #$FF                    ; EAF3
    ADC #$00                    ; EAF5
    STA ObjStepYHi,X            ; EAF7
LEAFA:
    LDA ObjYLo,X                ; EAFA
    CLC                         ; EAFD
    ADC ObjStepYLo,X            ; EAFE
    STA ObjYLo,X                ; EB01
    LDA ObjYHi,X                ; EB04
    ADC ObjStepYHi,X            ; EB07
    STA ObjYHi,X                ; EB0A
    RTS                         ; EB0D
LEB0E:
    LDA ObjYFrac,X              ; EB0E
    CLC                         ; EB11
    ADC ObjSpeedYFrac,X         ; EB12
    STA ObjYFrac,X              ; EB15
    LDA ObjSpeedYLo,X           ; EB18
    ADC #$00                    ; EB1B
    STA ObjStepYLo,X            ; EB1D
    STA ObjSpeedYLo,X           ; EB20
    LDA ObjSpeedYHi,X           ; EB23
    ADC #$00                    ; EB26
    STA ObjStepYHi,X            ; EB28
    STA ObjSpeedYHi,X           ; EB2B
    LDA ObjFlags,X              ; EB2E
    AND #$04                    ; EB31
    BEQ LEB4A                   ; EB33
    LDA ObjStepYLo,X            ; EB35
    EOR #$FF                    ; EB38
    CLC                         ; EB3A
    ADC #$01                    ; EB3B
    STA ObjStepYLo,X            ; EB3D
    LDA ObjStepYHi,X            ; EB40
    EOR #$FF                    ; EB43
    ADC #$00                    ; EB45
    STA ObjStepYHi,X            ; EB47
LEB4A:
    LDA ObjYLo,X                ; EB4A
    CLC                         ; EB4D
    ADC ObjStepYLo,X            ; EB4E
    STA ObjYLo,X                ; EB51
    LDA ObjYHi,X                ; EB54
    ADC ObjStepYHi,X            ; EB57
    STA ObjYHi,X                ; EB5A
    RTS                         ; EB5D
MoveObjectX:
    LDA ObjFlags,X              ; EB5E
    AND #$08                    ; EB61
    BNE LEBCB                   ; EB63
    LDA ObjAccelXFrac,X         ; EB65
    CLC                         ; EB68
    ADC ObjSpeedXFrac,X         ; EB69
    STA ObjSpeedXFrac,X         ; EB6C
    LDA ObjSpeedXLo,X           ; EB6F
    ADC ObjAccelXLo,X           ; EB72
    STA ObjSpeedXLo,X           ; EB75
    LDA ObjSpeedXHi,X           ; EB78
    ADC ObjAccelXHi,X           ; EB7B
    STA ObjSpeedXHi,X           ; EB7E
    LDA ObjXFrac,X              ; EB81
    CLC                         ; EB84
    ADC ObjSpeedXFrac,X         ; EB85
    STA ObjXFrac,X              ; EB88
    LDA ObjSpeedXLo,X           ; EB8B
    ADC #$00                    ; EB8E
    STA ObjStepXLo,X            ; EB90
    LDA ObjSpeedXHi,X           ; EB93
    ADC #$00                    ; EB96
    STA ObjStepXHi,X            ; EB98
    LDA ObjFlags,X              ; EB9B
    AND #$02                    ; EB9E
    BEQ LEBB7                   ; EBA0
    LDA ObjStepXLo,X            ; EBA2
    EOR #$FF                    ; EBA5
    CLC                         ; EBA7
    ADC #$01                    ; EBA8
    STA ObjStepXLo,X            ; EBAA
    LDA ObjStepXHi,X            ; EBAD
    EOR #$FF                    ; EBB0
    ADC #$00                    ; EBB2
    STA ObjStepXHi,X            ; EBB4
LEBB7:
    LDA ObjXLo,X                ; EBB7
    CLC                         ; EBBA
    ADC ObjStepXLo,X            ; EBBB
    STA ObjXLo,X                ; EBBE
    LDA ObjXHi,X                ; EBC1
    ADC ObjStepXHi,X            ; EBC4
    STA ObjXHi,X                ; EBC7
    RTS                         ; EBCA
LEBCB:
    LDA ObjXFrac,X              ; EBCB
    CLC                         ; EBCE
    ADC ObjSpeedXFrac,X         ; EBCF
    STA ObjXFrac,X              ; EBD2
    LDA ObjSpeedXLo,X           ; EBD5
    ADC #$00                    ; EBD8
    STA ObjStepXLo,X            ; EBDA
    STA ObjSpeedXLo,X           ; EBDD
    LDA ObjSpeedXHi,X           ; EBE0
    ADC #$00                    ; EBE3
    STA ObjStepXHi,X            ; EBE5
    STA ObjSpeedXHi,X           ; EBE8
    LDA ObjFlags,X              ; EBEB
    AND #$02                    ; EBEE
    BEQ LEC07                   ; EBF0
    LDA ObjStepXLo,X            ; EBF2
    EOR #$FF                    ; EBF5
    CLC                         ; EBF7
    ADC #$01                    ; EBF8
    STA ObjStepXLo,X            ; EBFA
    LDA ObjStepXHi,X            ; EBFD
    EOR #$FF                    ; EC00
    ADC #$00                    ; EC02
    STA ObjStepXHi,X            ; EC04
LEC07:
    LDA ObjXLo,X                ; EC07
    CLC                         ; EC0A
    ADC ObjStepXLo,X            ; EC0B
    STA ObjXLo,X                ; EC0E
    LDA ObjXHi,X                ; EC11
    ADC ObjStepXHi,X            ; EC14
    STA ObjXHi,X                ; EC17
    RTS                         ; EC1A
    LDA #$00                    ; EC1B
    STA ObjAccelYFrac,X         ; EC1D
    STA ObjAccelYLo,X           ; EC20
    STA ObjAccelYHi,X           ; EC23
    RTS                         ; EC26
; data region $37EC27-$37EC45 (unused): code: three kernel object helpers that nothing calls: $EC27 clears the X acceleration ($0D28/$0D40/$0D58), $EC33 is JSR $EC1B / JSR $EC1B / RTS (the never-called pair that clears the Y acceleration twice, docs/kernel.md), $EC3A clears the Y speed ($0998/$09B0/$09C8), called only from $EC52
    .byte $A9,$00,$9D,$28,$0D,$9D,$40,$0D,$9D,$58,$0D,$60,$20,$1B,$EC,$20
    .byte $1B,$EC,$60,$A9,$00,$9D,$98,$09,$9D,$B0,$09,$9D,$C8,$09,$60
    LDA #$00                    ; EC46
    STA ObjSpeedXFrac,X         ; EC48
    STA ObjSpeedXLo,X           ; EC4B
    STA ObjSpeedXHi,X           ; EC4E
    RTS                         ; EC51
; data region $37EC52-$37EC75 (unused): code: four kernel object helpers: $EC52 JSR $EC3A twice / RTS (the never-called stop-Y-twice pair), $EC59 and $EC64 subtract the current Y and X steps ($0C68,X and $0CB0,X) from the positions ($0860,X and $08A8,X), $EC6F calls both; $EC59 is called only from $EC6F and $EC64 only from $EC6F and the uncalled map routines at $F257-$F46A
    .byte $20,$3A,$EC,$20,$3A,$EC,$60,$BD,$60,$08,$38,$FD,$68,$0C,$9D,$60
    .byte $08,$60,$BD,$A8,$08,$38,$FD,$B0,$0C,$9D,$A8,$08,$60,$20,$59,$EC
    .byte $20,$64,$EC,$60
SetObjectSpeed:
; 24-slot SetObjectSpeed: Y speed $0998/$09B0/$09C8 and X speed $09E0/$09F8/$0A10 from ($04),Y
    LDA #$00                    ; EC76
    STA ObjSpeedYHi,X           ; EC78
    LDA ($04),Y                 ; EC7B
    STA ObjSpeedYFrac,X         ; EC7D
    INY                         ; EC80
    LDA ($04),Y                 ; EC81
    STA ObjSpeedYLo,X           ; EC83
    BPL LEC8D                   ; EC86
    LDA #$FF                    ; EC88
    STA ObjSpeedYHi,X           ; EC8A
LEC8D:
    INY                         ; EC8D
    LDA #$00                    ; EC8E
    STA ObjSpeedXHi,X           ; EC90
    LDA ($04),Y                 ; EC93
    STA ObjSpeedXFrac,X         ; EC95
    INY                         ; EC98
    LDA ($04),Y                 ; EC99
    STA ObjSpeedXLo,X           ; EC9B
    BPL LECA5                   ; EC9E
    LDA #$FF                    ; ECA0
    STA ObjSpeedXHi,X           ; ECA2
LECA5:
    INY                         ; ECA5
    RTS                         ; ECA6
ClearAllObjects:
; ClearObject for all 24 slots, ClrACTFun, sprite tiles $FF
    LDX #$00                    ; ECA7
LECA9:
    JSR ClearObject             ; ECA9
    INX                         ; ECAC
    CPX #$18                    ; ECAD
    BNE LECA9                   ; ECAF
    JSR ClrACTFun               ; ECB1
    LDX #$00                    ; ECB4
LECB6:
    LDA #$FF                    ; ECB6
    STA OAMSprites+1,X          ; ECB8
    TXA                         ; ECBB
    CLC                         ; ECBC
    ADC #$04                    ; ECBD
    TAX                         ; ECBF
    BNE LECB6                   ; ECC0
    RTS                         ; ECC2
; data region $37ECC3-$37ECC3 (unused): code: bank 1BF $ECC3, the opcode of STA $04, first byte of the uncalled routine $ECC3-$ECDF (see $37ECC4); its only CPU-read flag is the discarded read after the RTS at $ECC2; no JSR/JMP operand, jump table word or lo/hi immediate pair for $ECC3 in banks 1B8-1BF
    .byte $85
; data region $37ECC4-$37ECDF (unused): code: the routine at $ECC3 (STA $04, times 4 into $04/$05, LDY #$00, JSR SetObjectSpeed $EC76, RTS); no JSR/JMP or pointer to $ECC3 in the module's banks
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $85,$04,$A5,$05,$85,$05,$A0,$00,$20,$76,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ECE0
    STA $06                     ; ECE2
    LDA #$01                    ; ECE4
    STA $07                     ; ECE6
    JSR SpawnObject             ; ECE8
    RTS                         ; ECEB
SpawnObjectSlots1to10:
    LDA #$01                    ; ECEC
    STA $06                     ; ECEE
    LDA #$0B                    ; ECF0
    STA $07                     ; ECF2
    JSR SpawnObject             ; ECF4
    RTS                         ; ECF7
SpawnObjectSlots11to12:
    LDA #$0B                    ; ECF8
    STA $06                     ; ECFA
    LDA #$0D                    ; ECFC
    STA $07                     ; ECFE
    JSR SpawnObject             ; ED00
    RTS                         ; ED03
; data region $37ED04-$37ED1B (unused): code: SpawnObject wrappers for slot 13 ($ED04: $06 = $0D, $07 = $0E) and slots 14-15 ($ED10: $0E-$10), JSR SpawnObject $ED28 / RTS, next to the used SpawnObjectSlots1to10/11to12/18to23; no JSR/JMP or pointer to $ED04 or $ED10
    .byte $A9,$0D,$85,$06,$A9,$0E,$85,$07,$20,$28,$ED,$60,$A9,$0E,$85,$06
    .byte $A9,$10,$85,$07,$20,$28,$ED,$60
SpawnObjectSlots18to23:
    LDA #$12                    ; ED1C
    STA $06                     ; ED1E
    LDA #$18                    ; ED20
    STA $07                     ; ED22
    JSR SpawnObject             ; ED24
    RTS                         ; ED27
SpawnObject:
    STX CurObjSlot              ; ED28
    LDX $06                     ; ED2A
LED2C:
    LDA EVTType,X               ; ED2C
    CMP #$FF                    ; ED2F
    BNE LED3A                   ; ED31
    JSR InitObject              ; ED33
    LDX CurObjSlot              ; ED36
    SEC                         ; ED38
    RTS                         ; ED39
LED3A:
    INX                         ; ED3A
    CPX $07                     ; ED3B
    BNE LED2C                   ; ED3D
    LDX CurObjSlot              ; ED3F
    CLC                         ; ED41
    RTS                         ; ED42
InitObject:
    LDY #$00                    ; ED43
    LDA ($04),Y                 ; ED45
    STA EVTType,X               ; ED47
    INY                         ; ED4A
    LDA ($04),Y                 ; ED4B
    STA ObjAction,X             ; ED4D
    INY                         ; ED50
    LDA ($04),Y                 ; ED51
    STA ObjAnimSet,X            ; ED53
    INY                         ; ED56
    LDA ($04),Y                 ; ED57
    STA ObjAngle,X              ; ED59
    INY                         ; ED5C
    LDA ($04),Y                 ; ED5D
    STA ObjYLo,X                ; ED5F
    INY                         ; ED62
    LDA ($04),Y                 ; ED63
    STA ObjYHi,X                ; ED65
    INY                         ; ED68
    LDA ($04),Y                 ; ED69
    STA ObjXLo,X                ; ED6B
    INY                         ; ED6E
    LDA ($04),Y                 ; ED6F
    STA ObjXHi,X                ; ED71
    INY                         ; ED74
    LDA ($04),Y                 ; ED75
    STA ObjHitClass,X           ; ED77
    INY                         ; ED7A
    LDA ($04),Y                 ; ED7B
    STA ObjFlags,X              ; ED7D
    INY                         ; ED80
    LDA ($04),Y                 ; ED81
    STA ObjHealth,X             ; ED83
    INY                         ; ED86
    LDA ($04),Y                 ; ED87
    STA ObjDamage,X             ; ED89
    INY                         ; ED8C
    LDA ($04),Y                 ; ED8D
    STA ObjProBank,X            ; ED8F
    INY                         ; ED92
    LDA ($04),Y                 ; ED93
    STA ObjFrameBank,X          ; ED95
    INY                         ; ED98
    LDA ($04),Y                 ; ED99
    AND #$F0                    ; ED9B
    ASL A                       ; ED9D
    STA ObjSpriteAttr,X         ; ED9E
    LDA ($04),Y                 ; EDA1
    AND #$08                    ; EDA3
    ORA ObjSpriteAttr,X         ; EDA5
    ORA #$01                    ; EDA8
    STA ObjSpriteAttr,X         ; EDAA
    INY                         ; EDAD
    LDA ($04),Y                 ; EDAE
    STA ObjInitByte15,X         ; EDB0
    LDA CurObjSlot              ; EDB3
    STA ObjParent,X             ; EDB5
    LDA #$80                    ; EDB8
    STA ObjConvert,X            ; EDBA
    RTS                         ; EDBD
    LDA ObjAnimFrame,X          ; EDBE
    CLC                         ; EDC1
    ADC #$01                    ; EDC2
    CMP ObjAnimFrames,X         ; EDC4
    BNE LEDD2                   ; EDC7
    LDA ObjAnimTick,X           ; EDC9
    CLC                         ; EDCC
    ADC #$01                    ; EDCD
    CMP ObjAnimTicks,X          ; EDCF
LEDD2:
    RTS                         ; EDD2
; data region $37EDD3-$37EDE5 (unused): code: LDA $0998,X / ORA the other five speed bytes / RTS at $EDD3 (nonzero while the object moves); no JSR/JMP or pointer to $EDD3 in the module's banks
    .byte $BD,$98,$09,$1D,$B0,$09,$1D,$C8,$09,$1D,$E0,$09,$1D,$F8,$09,$1D
    .byte $10,$0A,$60
EmptyHook:
; RTS only
    RTS                         ; EDE6
; data region $37EDE7-$37EDFB (unused): code: bank 1BF $EDE7-$EDFB, a kernel object routine that Jewels never calls: LDA ObjYLo,X / STA $12 / LDA ObjYHi,X / STA $13 / LDA ObjXLo,X / STA $14 / LDA ObjXHi,X / STA $15 / RTS (the object's position copied to $12-$15), between the uncalled routine at $EDD3 (RTS $EDE6) and the decoded code at $EDFC; the same bytes as Fire Fight $EEBD and Sea Destroyer $EE18; no JSR/JMP operand, jump table word or lo/hi immediate pair for $EDE7 in banks 1B8-1BF, and no recording executes or reads it
    .byte $BD,$60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$A8,$08,$85,$14,$BD
    .byte $C0,$08,$85,$15,$60
    STA $0F                     ; EDFC
    AND #$80                    ; EDFE
    BEQ LEE04                   ; EE00
    LDA #$FF                    ; EE02
LEE04:
    STA $0E                     ; EE04
    LDA ObjFlags,X              ; EE06
    AND #$80                    ; EE09
    CMP #$80                    ; EE0B
    LDA ObjHitBottom,X          ; EE0D
    BCC LEE15                   ; EE10
    LDA ObjHitTop,X             ; EE12
LEE15:
    CLC                         ; EE15
    ADC ObjYLo,X                ; EE16
    STA HitCenterY              ; EE19
    LDA ObjYHi,X                ; EE1B
    ADC #$00                    ; EE1E
    STA HitCenterY+1            ; EE20
    LDA HitCenterY              ; EE22
    CLC                         ; EE24
    ADC $0F                     ; EE25
    STA HitCenterY              ; EE27
    LDA HitCenterY+1            ; EE29
    ADC $0E                     ; EE2B
    STA HitCenterY+1            ; EE2D
    LDA ObjXLo,X                ; EE2F
    STA HitCenterX              ; EE32
    LDA ObjXHi,X                ; EE34
    STA HitCenterX+1            ; EE37
    RTS                         ; EE39
; library code that never runs (static decode, see tools/libcode.py)
    LDA ObjFlags,X              ; EE3A
    AND #$80                    ; EE3D
    CMP #$80                    ; EE3F
    LDA ObjHitTop,X             ; EE41
    BCC LEE49                   ; EE44
    LDA ObjHitBottom,X          ; EE46
LEE49:
    STA $0F                     ; EE49
    LDA ObjYLo,X                ; EE4B
    SEC                         ; EE4E
    SBC $0F                     ; EE4F
    STA HitCenterY              ; EE51
    LDA ObjYHi,X                ; EE53
    SBC #$00                    ; EE56
    STA HitCenterY+1            ; EE58
    LDA ObjXLo,X                ; EE5A
    STA HitCenterX              ; EE5D
    LDA ObjXHi,X                ; EE5F
    STA HitCenterX+1            ; EE62
    RTS                         ; EE64
; data region $37EE65-$37EE6C (unused): code: start of a hit-centre routine at $EE65 (Y position into $12/$13, X plus the hitbox side chosen by bit 6 of $0920 into $14/$15, RTS at $EE8B); no JSR/JMP or pointer to $EE65
    .byte $BD,$60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$20,$09,$29,$40,$C9
    .byte $40,$BD,$D8,$0B,$90,$03,$BD,$A8,$0B,$18,$7D,$A8,$08,$85,$14,$BD
    .byte $C0,$08,$69,$00,$85,$15
    RTS                         ; EE8B
; data region $37EE8C-$37EE93 (unused): code: start of a hit-centre routine at $EE8C (the left-side variant, RTS at $EEB6); no JSR/JMP or pointer to $EE8C
    .byte $BD,$60,$08,$85,$12,$BD,$78,$08,$85,$13,$BD,$20,$09,$29,$40,$C9
    .byte $40,$BD,$A8,$0B,$90,$03,$BD,$D8,$0B,$85,$0F,$BD,$A8,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$C0,$08,$E9,$00,$85,$15,$60
    LDA ObjFlags,X              ; EEB7
    AND #$80                    ; EEBA
    CMP #$80                    ; EEBC
    LDA ObjHitBottom,X          ; EEBE
    BCC LEEC6                   ; EEC1
    LDA ObjHitTop,X             ; EEC3
LEEC6:
    CLC                         ; EEC6
    ADC ObjYLo,X                ; EEC7
    STA HitCenterY              ; EECA
    LDA ObjYHi,X                ; EECC
    ADC #$00                    ; EECF
    STA HitCenterY+1            ; EED1
    LDA ObjFlags,X              ; EED3
    AND #$40                    ; EED6
    CMP #$40                    ; EED8
    LDA ObjHitRight,X           ; EEDA
    BCC LEEE2                   ; EEDD
    LDA ObjHitLeft,X            ; EEDF
LEEE2:
    CLC                         ; EEE2
    ADC ObjXLo,X                ; EEE3
    STA HitCenterX              ; EEE6
    LDA ObjXHi,X                ; EEE8
    ADC #$00                    ; EEEB
    STA HitCenterX+1            ; EEED
    RTS                         ; EEEF
    LDA ObjFlags,X              ; EEF0
    AND #$80                    ; EEF3
    CMP #$80                    ; EEF5
    LDA ObjHitBottom,X          ; EEF7
    BCC LEEFF                   ; EEFA
    LDA ObjHitTop,X             ; EEFC
LEEFF:
    CLC                         ; EEFF
    ADC ObjYLo,X                ; EF00
    STA HitCenterY              ; EF03
    LDA ObjYHi,X                ; EF05
    ADC #$00                    ; EF08
    STA HitCenterY+1            ; EF0A
    LDA ObjFlags,X              ; EF0C
    AND #$40                    ; EF0F
    CMP #$40                    ; EF11
    LDA ObjHitLeft,X            ; EF13
    BCC LEF1B                   ; EF16
    LDA ObjHitRight,X           ; EF18
LEF1B:
    STA $0F                     ; EF1B
    LDA ObjXLo,X                ; EF1D
    SEC                         ; EF20
    SBC $0F                     ; EF21
    STA HitCenterX              ; EF23
    LDA ObjXHi,X                ; EF25
    SBC #$00                    ; EF28
    STA HitCenterX+1            ; EF2A
    RTS                         ; EF2C
; data region $37EF2D-$37EF49 (unused): code: start of a hit-centre routine at $EF2D (Y minus the hitbox top or bottom by bit 7 of $0920 into $12/$13, X plus a side into $14/$15, RTS at $EF69), part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $BD,$20,$09,$29,$80,$C9,$80,$BD,$90,$0B,$90,$03,$BD,$C0,$0B,$85
    .byte $0F,$BD,$60,$08,$38,$E5,$0F,$85,$12,$BD,$78,$08,$E9,$00,$85,$13
    .byte $BD,$20,$09,$29,$40,$C9,$40,$BD,$D8,$0B,$90,$03,$BD,$A8,$0B,$18
    .byte $7D,$A8,$08,$85,$14,$BD,$C0,$08,$69,$00,$85,$15,$60,$BD,$20,$09
    .byte $29,$80,$C9,$80,$BD
; data region $37EF72-$37EF86 (unused): code: part of the hit-centre routine at $EF6A (the other-side variant, RTS at $EFAA), part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $90,$0B,$90,$03,$BD,$C0,$0B,$85,$0F,$BD,$60,$08,$38,$E5,$0F,$85
    .byte $12,$BD,$78,$08,$E9,$00,$85,$13,$BD,$20,$09,$29,$40,$C9,$40,$BD
    .byte $A8,$0B,$90,$03,$BD,$D8,$0B,$85,$0F,$BD,$A8,$08,$38,$E5,$0F,$85
    .byte $14,$BD,$C0,$08,$E9,$00,$85,$15,$60
; data region $37EFAB-$37EFB5 (unused): code: the routine at $EFAB (LDA #$00 / STA $0E / JSR $EFB8 / BCS / JSR $F0B6 / RTS), part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $A9,$00,$85,$0E,$20,$B8,$EF,$B0,$03,$20,$B6,$F0,$60
    LDA ObjClearMark,X          ; EFB8
    CMP #$FF                    ; EFBB
    BNE LEFC1                   ; EFBD
    CLC                         ; EFBF
    RTS                         ; EFC0
LEFC1:
    TAY                         ; EFC1
    LDA ObjHitClass,Y           ; EFC2
    AND #$30                    ; EFC5
    BNE LEFCB                   ; EFC7
    CLC                         ; EFC9
    RTS                         ; EFCA
LEFCB:
    LDA ObjFlags,Y              ; EFCB
    AND #$80                    ; EFCE
    CMP #$80                    ; EFD0
    LDA ObjHitBottom2,Y         ; EFD2
    BCC LEFDA                   ; EFD5
    LDA ObjHitTop2,Y            ; EFD7
LEFDA:
    CLC                         ; EFDA
    ADC ObjYLo,Y                ; EFDB
    CLC                         ; EFDE
    SBC HitCenterY+1            ; EFDF
    BCS LEFE5                   ; EFE1
    CLC                         ; EFE3
    RTS                         ; EFE4
LEFE5:
    LDA ObjFlags,Y              ; EFE5
    AND #$80                    ; EFE8
    CMP #$80                    ; EFEA
    LDA ObjHitTop2,Y            ; EFEC
    BCC LEFF4                   ; EFEF
    LDA ObjHitBottom2,Y         ; EFF1
LEFF4:
    EOR #$FF                    ; EFF4
    CLC                         ; EFF6
    ADC #$01                    ; EFF7
    CLC                         ; EFF9
    ADC ObjYLo,Y                ; EFFA
    SEC                         ; EFFD
    SBC HitCenterY+1            ; EFFE
    BCC LF004                   ; F000
    CLC                         ; F002
    RTS                         ; F003
LF004:
    EOR #$FF                    ; F004
    CLC                         ; F006
    ADC #$01                    ; F007
    LSR A                       ; F009
    LSR A                       ; F00A
    LSR A                       ; F00B
    STA $07                     ; F00C
    LDA ObjFlags,Y              ; F00E
    AND #$40                    ; F011
    CMP #$40                    ; F013
    LDA ObjHitRight2,Y          ; F015
    BCC LF01D                   ; F018
    LDA ObjHitLeft2,Y           ; F01A
LF01D:
    CLC                         ; F01D
    ADC ObjXLo,Y                ; F01E
    CLC                         ; F021
    SBC HitCenterY              ; F022
    BCS LF028                   ; F024
    CLC                         ; F026
    RTS                         ; F027
LF028:
    LDA ObjFlags,Y              ; F028
    AND #$40                    ; F02B
    CMP #$40                    ; F02D
    LDA ObjHitLeft2,Y           ; F02F
    BCC LF037                   ; F032
    LDA ObjHitBottom2,Y         ; F034
LF037:
    EOR #$FF                    ; F037
    CLC                         ; F039
    ADC #$01                    ; F03A
    CLC                         ; F03C
    ADC ObjXLo,Y                ; F03D
    SEC                         ; F040
    SBC HitCenterY              ; F041
    BCC LF047                   ; F043
    CLC                         ; F045
    RTS                         ; F046
LF047:
    EOR #$FF                    ; F047
    CLC                         ; F049
    ADC #$01                    ; F04A
    LSR A                       ; F04C
    LSR A                       ; F04D
    LSR A                       ; F04E
    STA $06                     ; F04F
    LDA ObjHitTop2,Y            ; F051
    CLC                         ; F054
    .byte $79,$A0,$0D,$4A,$4A,$4A,$85,$0F,$B9,$20,$09,$29,$80,$F0,$07,$A5
    .byte $0F,$18,$E5,$07,$85,$07,$B9,$88,$0D,$18,$79,$B8,$0D,$4A,$4A,$4A
    .byte $85,$0E,$B9,$20,$09,$29,$40,$F0,$07,$A5,$0E,$18,$E5,$06,$85,$06
    .byte $A5,$07,$F0,$0B,$A5,$06,$18,$65,$0E,$85,$06,$C6,$07,$D0,$F1,$B9
    .byte $F0,$0B,$85,$30,$20
; data region $37F09A-$37F0C6 (unused): code: the end of the overlap routine at $EFB8 (RTS at $F0B5) and the start of $F0B6 (maps a bank with JSR $E163, reads the map tile under the object through ($78) and ($04) into $0E), part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $63,$E1,$B9,$60,$0B,$85,$04,$B9,$78,$0B,$85,$05,$A4,$06,$B1,$04
    .byte $85,$0E,$BD,$F0,$0B,$85,$30,$20,$63,$E1,$38,$60,$A5,$81,$85,$30
    .byte $20,$63,$E1,$A5,$13,$85,$00,$A5,$6F,$85,$01,$20,$D3,$E3,$A5,$02
    .byte $18,$65,$15,$0A,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A5,$12
    .byte $29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5,$12,$29,$08,$4A
    .byte $4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A,$18,$65,$0F,$A8,$B1,$04
    .byte $85,$0E,$60,$A9,$00,$20
; data region $37F120-$37F13C (unused): code: the routine at $F11D (JSR $EDFC / JSR $EFAB / LDA $0E / AND #$07 / JSR JumpTableA with the words $F136, $F215, $F21F, $F221, $F23C) and the start of $F136, part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $FC,$ED,$20,$AB,$EF,$A5,$0E,$29,$07,$20,$22,$E1,$36,$F1,$15,$F2
    .byte $1F,$F2,$21,$F2,$3C,$F2,$A9,$F8,$20,$FC,$ED,$20,$AB,$EF,$A5,$0E
    .byte $29,$07,$C9,$03,$D0,$15,$BD,$60,$08,$18,$69,$F8,$9D,$60,$08,$BD
    .byte $78,$08,$69,$FF,$9D,$78,$08,$20
; data region $37F158-$37F161 (unused): code: the end of $F136 (JSR $F221 / RTS) and the start of $F15B, part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $21,$F2,$60,$A9,$F8,$20,$FC,$ED,$20,$AB,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$60,$08,$18,$69,$F8,$9D,$60,$08,$BD,$78,$08,$69
    .byte $FF,$9D,$78,$08,$20
; data region $37F17D-$37F186 (unused): code: the end of $F15B (JSR $F23C / RTS) and the start of $F180, part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $3C,$F2,$60,$A9,$08,$20,$FC,$ED,$20,$AB,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$60,$08,$18,$69,$08,$9D,$60,$08,$BD,$78,$08,$69
    .byte $00,$9D,$78,$08,$20
; data region $37F1A2-$37F1AB (unused): code: the end of $F180 (JSR $F215 / RTS) and the start of $F1A5, part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $15,$F2,$60,$A9,$08,$20,$FC,$ED,$20,$AB,$EF,$A5,$0E,$29,$07,$C9
    .byte $03,$D0,$15,$BD,$60,$08,$18,$69,$08,$9D,$60,$08,$BD,$78,$08,$69
    .byte $00,$9D,$78,$08,$20
; data region $37F1C7-$37F1D0 (unused): code: the end of $F1A5 (JSR $F221 / RTS) and the start of $F1CA, part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $21,$F2,$60,$A9,$08,$20,$FC,$ED,$20,$AB,$EF,$A5,$0E,$29,$07,$C9
    .byte $04,$D0,$15,$BD,$60,$08,$18,$69,$08,$9D,$60,$08,$BD,$78,$08,$69
    .byte $00,$9D,$78,$08,$20
; data region $37F1EC-$37F210 (unused): code: the end of $F1CA and the routines at $F1EF and $F201 (JSR $EEB7 or $EEF0 / JSR $EFAB / tile type 1 -> JSR $F215), part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $3C,$F2,$60,$20,$B7,$EE,$20,$AB,$EF,$A5,$0E,$29,$07,$C9,$01,$D0
    .byte $04,$20,$15,$F2,$60,$20,$F0,$EE,$20,$AB,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$04,$20,$15,$F2,$60,$18,$60
    LDA ObjYLo,X                ; F215
    AND #$F8                    ; F218
    STA ObjYLo,X                ; F21A
    SEC                         ; F21D
    RTS                         ; F21E
    .byte $18,$60
    LDA ObjXLo,X                ; F221
    AND #$07                    ; F224
    STA HitHalfWidth            ; F226
    LDA ObjYLo,X                ; F228
    AND #$F8                    ; F22B
    STA $11                     ; F22D
    LDA $11                     ; F22F
    CLC                         ; F231
    ADC #$07                    ; F232
    SEC                         ; F234
    SBC HitHalfWidth            ; F235
    STA ObjYLo,X                ; F237
    SEC                         ; F23A
    RTS                         ; F23B
    LDA ObjXLo,X                ; F23C
    AND #$07                    ; F23F
    STA HitHalfWidth            ; F241
    LDA ObjYLo,X                ; F243
    AND #$F8                    ; F246
    STA $11                     ; F248
    LDA $11                     ; F24A
    CLC                         ; F24C
    ADC #$00                    ; F24D
    CLC                         ; F24F
    ADC HitHalfWidth            ; F250
    STA ObjYLo,X                ; F252
    SEC                         ; F255
    RTS                         ; F256
; data region $37F257-$37F3C4 (unused): code: the routines at $F257 (tile type 2 under the object: stop it, JSR $EC64/$EC46, carry set), $F28C, $F2A5, $F2BE, $F2D8 (pad and flag bits in $36/$0A28/$0920), $F2F2 (when $87 = $80: $F316, $F344, $F37A, $F3B0 for the camera speeds $7E/$7F), $F316, $F32D, $F344, $F35E, $F37A, $F394 and the start of $F3B0, part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $BD,$B0,$0C,$C9,$80,$B0,$16,$20,$B7,$EE,$20,$AB,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$64,$EC,$20,$46,$EC,$38,$60,$20,$F0,$EE
    .byte $20,$AB,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$64,$EC,$20,$46
    .byte $EC,$38,$60,$18,$60,$A5,$36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09
    .byte $01,$85,$36,$BD,$28,$0A,$29,$FD,$09,$01,$9D,$28,$0A,$60,$A5,$36
    .byte $29,$02,$F0,$12,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$28,$0A,$29
    .byte $FE,$09,$02,$9D,$28,$0A,$60,$BD,$28,$0A,$29,$01,$F0,$13,$BD,$28
    .byte $0A,$29,$FE,$9D,$28,$0A,$BD,$20,$09,$29,$BF,$29,$FD,$9D,$20,$09
    .byte $60,$BD,$28,$0A,$29,$02,$F0,$12,$BD,$28,$0A,$29,$FD,$9D,$28,$0A
    .byte $BD,$20,$09,$09,$40,$09,$02,$9D,$20,$09,$60,$A5,$87,$C9,$80,$D0
    .byte $1D,$20,$16,$F3,$BD,$28,$0A,$29,$40,$F0,$13,$20,$44,$F3,$20,$7A
    .byte $F3,$BD,$68,$0C,$85,$7E,$BD,$B0,$0C,$85,$7F,$20,$B0,$F3,$60,$BD
    .byte $B0,$0C,$C9,$80,$B0,$10,$20,$B7,$EE,$A5,$12,$C9,$F8,$90,$06,$20
    .byte $64,$EC,$20,$46,$EC,$60,$BD,$B0,$0C,$C9,$80,$90,$F9,$20,$F0,$EE
    .byte $A5,$12,$C9,$08,$B0,$06,$20,$64,$EC,$20,$46,$EC,$60,$BD,$68,$0C
    .byte $C9,$80,$B0,$13,$A5,$80,$29,$04,$F0,$07,$BD,$60,$08,$C9,$78,$B0
    .byte $06,$A9,$00,$9D,$68,$0C,$60,$BD,$68,$0C,$C9,$80,$90,$14,$A5,$80
    .byte $29,$08,$F0,$09,$BD,$60,$08,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D
    .byte $68,$0C,$60,$BD,$B0,$0C,$C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07
    .byte $BD,$A8,$08,$C9,$80,$B0,$06,$A9,$00,$9D,$B0,$0C,$60,$BD,$B0,$0C
    .byte $C9,$80,$90,$14,$A5,$80,$29,$02,$F0,$09,$BD,$A8,$08,$C9,$80,$F0
    .byte $07,$90,$05,$A9,$00,$9D,$B0,$0C,$60,$A5,$80,$29,$04,$F0,$13,$BD
    .byte $60,$08,$38,$E5,$7E,$C9,$78,$F0,$09,$90,$07,$A5,$7E,$18,$69
; data region $37F3C6-$37F469 (unused): code: the rest of $F3B0 and the routines at $F411, $F42D, $F447 and $F456, each ending RTS, part of the object-against-map routines at $EF2D-$F46A, which call one another (and the decoded $EDFC, $EEB7, $EEF0, $EFB8, $EC46, $EC64) but have no JSR/JMP or pointer from outside them
    .byte $01,$85,$7E,$A5,$80,$29,$08,$F0,$11,$BD,$60,$08,$38,$E5,$7E,$C9
    .byte $78,$B0,$07,$A5,$7E,$38,$E9,$01,$85,$7E,$A5,$80,$29,$04,$F0,$13
    .byte $BD,$A8,$08,$38,$E5,$7F,$C9,$80,$F0,$09,$90,$07,$A5,$7F,$18,$69
    .byte $01,$85,$7F,$A5,$80,$29,$02,$F0,$11,$BD,$A8,$08,$38,$E5,$7F,$C9
    .byte $80,$B0,$07,$A5,$7F,$38,$E9,$01,$85,$7F,$60,$20,$46,$EC,$A5,$36
    .byte $29,$01,$F0,$12,$A9,$00,$9D,$E0,$09,$A9,$01,$9D,$F8,$09,$A9,$00
    .byte $9D,$10,$0A,$20,$BE,$F2,$60,$BD,$B0,$09,$29,$80,$F0,$29,$BD,$60
    .byte $08,$38,$E9,$18,$C9,$08,$B0,$09,$A9,$00,$9D,$B0,$09,$9D,$C8,$09
    .byte $60,$A5,$36,$29,$80,$D0,$08,$A9,$00,$9D,$B0,$09,$9D,$C8,$09,$60
    .byte $BD,$B0,$09,$29,$80,$D0,$0C,$BD,$B0,$09,$C9,$07,$90,$05,$A9,$00
    .byte $9D,$98,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F46A
    ORA #$20                    ; F46C
    STA NMIFlag                 ; F46E
    LDX #$00                    ; F470
    STX CurObjSlot              ; F472
LF474:
    LDX CurObjSlot              ; F474
    LDA ObjConvert,X            ; F476
    AND #$C0                    ; F479
    BEQ LF4CE                   ; F47B
    LDA ObjFrame,X              ; F47D
    CMP #$FF                    ; F480
    BEQ LF4CE                   ; F482
    LDA ObjMoveMask,X           ; F484
    AND #$80                    ; F487
    BNE LF4AB                   ; F489
    LDA ObjYLo,X                ; F48B
    SEC                         ; F48E
    SBC CameraY                 ; F48F
    STA ObjDispY,X              ; F491
    LDA ObjYHi,X                ; F494
    SBC CameraY+1               ; F497
    BNE LF4CE                   ; F499
    LDA ObjXLo,X                ; F49B
    SEC                         ; F49E
    SBC CameraX                 ; F49F
    STA ObjDispX,X              ; F4A1
    LDA ObjXHi,X                ; F4A4
    SBC CameraX+1               ; F4A7
    BNE LF4CE                   ; F4A9
LF4AB:
    LDA ObjDispY,X              ; F4AB
    STA SpawnY                  ; F4AE
    LDA ObjDispX,X              ; F4B1
    STA SpawnX                  ; F4B4
    LDA ObjFlags,X              ; F4B7
    STA SpawnFlags              ; F4BA
    LDA ObjSpriteAttr,X         ; F4BD
    STA SpawnSpriteAttr         ; F4C0
    LDA ObjFrameBank,X          ; F4C3
    STA Addr8000Bank            ; F4C6
    JSR MapRom8000              ; F4C8
    JSR DrawObjectFrame         ; F4CB
LF4CE:
    LDX CurObjSlot              ; F4CE
    INX                         ; F4D0
    STX CurObjSlot              ; F4D1
    CPX #$18                    ; F4D3
    BNE LF474                   ; F4D5
    LDA NMIFlag                 ; F4D7
    AND #$DF                    ; F4D9
    STA NMIFlag                 ; F4DB
    RTS                         ; F4DD
DrawObjectFrame:
; frame record from the table at $D000 by frame $0908; on a new frame (bit 7 of $0AB8) SetObjectChrBanks, SetObjectPalettes, SetObjectHitbox; DrawObjectSprites
    LDA ObjFrame,X              ; F4DE
    ASL A                       ; F4E1
    TAY                         ; F4E2
    LDA LD000,Y                 ; F4E3
    STA $04                     ; F4E6
    LDA LD000+1,Y               ; F4E8
    STA $05                     ; F4EB
    BCC LF4F9                   ; F4ED
    LDA LD100,Y                 ; F4EF
    STA $04                     ; F4F2
    LDA LD101,Y                 ; F4F4
    STA $05                     ; F4F7
LF4F9:
    LDA ObjHitClass,X           ; F4F9
    AND #$80                    ; F4FC
    BEQ LF511                   ; F4FE
    JSR SetObjectChrBanks       ; F500
    JSR SetObjectPalettes       ; F503
    JSR SetObjectHitbox         ; F506
    LDA ObjHitClass,X           ; F509
    AND #$7F                    ; F50C
    STA ObjHitClass,X           ; F50E
LF511:
    JSR DrawObjectSprites       ; F511
    RTS                         ; F514
SetObjectHitbox:
    LDY #$0A                    ; F515
    LDA ($04),Y                 ; F517
    STA ObjHitTop,X             ; F519
    INY                         ; F51C
    LDA ($04),Y                 ; F51D
    STA ObjHitLeft,X            ; F51F
    INY                         ; F522
    LDA ($04),Y                 ; F523
    STA ObjHitBottom,X          ; F525
    INY                         ; F528
    LDA ($04),Y                 ; F529
    STA ObjHitRight,X           ; F52B
    INY                         ; F52E
    LDA ($04),Y                 ; F52F
    STA ObjHitTop2,X            ; F531
    INY                         ; F534
    LDA ($04),Y                 ; F535
    STA ObjHitLeft2,X           ; F537
    INY                         ; F53A
    LDA ($04),Y                 ; F53B
    STA ObjHitBottom2,X         ; F53D
    INY                         ; F540
    LDA ($04),Y                 ; F541
    STA ObjHitRight2,X          ; F543
    RTS                         ; F546
SetObjectChrBanks:
    LDY #$00                    ; F547
    LDA ($04),Y                 ; F549
    STA $00                     ; F54B
    INY                         ; F54D
    LDA ($04),Y                 ; F54E
    STA $01                     ; F550
SetSpriteChrBanks:
    LSR $01                     ; F552
    ROR $00                     ; F554
    LSR $01                     ; F556
    ROR $00                     ; F558
    LSR $01                     ; F55A
    ROR $00                     ; F55C
    LSR $01                     ; F55E
    ROR $00                     ; F560
    LSR $01                     ; F562
    ROR $00                     ; F564
    LSR $01                     ; F566
    ROR $00                     ; F568
    LDA Reg2010_Shadow          ; F56A
    AND #$08                    ; F56C
    BEQ LF57B                   ; F56E
    LDA LaunchChrBase           ; F570
    ASL A                       ; F572
    CLC                         ; F573
    ADC #$02                    ; F574
    CLC                         ; F576
    ADC $00                     ; F577
    STA $00                     ; F579
LF57B:
    LDA Reg2010_Shadow          ; F57B
    AND #$08                    ; F57D
    BNE LF58F                   ; F57F
    LDA LaunchChrBase           ; F581
    ASL A                       ; F583
    CLC                         ; F584
    ADC #$02                    ; F585
    ASL A                       ; F587
    ASL A                       ; F588
    ASL A                       ; F589
    CLC                         ; F58A
    ADC $00                     ; F58B
    STA $00                     ; F58D
LF58F:
    LDA SpawnSpriteAttr         ; F58F
    AND #$07                    ; F592
    STA $01                     ; F594
    LDA SpawnSpriteAttr         ; F596
    AND #$F0                    ; F599
    LSR A                       ; F59B
    LSR A                       ; F59C
    LSR A                       ; F59D
    LSR A                       ; F59E
    LSR A                       ; F59F
    LSR A                       ; F5A0
    TAY                         ; F5A1
LF5A2:
    LDA $00                     ; F5A2
    STA a:ChrBank1000,Y         ; F5A4
    INY                         ; F5A7
    TYA                         ; F5A8
    AND #$03                    ; F5A9
    TAY                         ; F5AB
    INC $00                     ; F5AC
    DEC $01                     ; F5AE
    BNE LF5A2                   ; F5B0
    RTS                         ; F5B2
SetObjectPalettes:
    LDX #$00                    ; F5B3
    LDY #$02                    ; F5B5
    STY $03                     ; F5B7
SetObjectPalettesNext:
    LDY $03                     ; F5B9
    LDA ($04),Y                 ; F5BB
    STA $00                     ; F5BD
    INY                         ; F5BF
    LDA ($04),Y                 ; F5C0
    STA $01                     ; F5C2
    INY                         ; F5C4
    STY $03                     ; F5C5
    LDA $00                     ; F5C7
    ORA $01                     ; F5C9
    BNE LF5D0                   ; F5CB
    JMP LF65F                   ; F5CD
LF5D0:
    LDA $03                     ; F5D0
    SEC                         ; F5D2
    SBC #$04                    ; F5D3
    ASL A                       ; F5D5
    CLC                         ; F5D6
    ADC #$10                    ; F5D7
    TAX                         ; F5D9
    LDY #$00                    ; F5DA
    INY                         ; F5DC
    INX                         ; F5DD
    LDA ($00),Y                 ; F5DE
    INY                         ; F5E0
    STA PaletteBuffer,X         ; F5E1
    INX                         ; F5E4
    LDA ($00),Y                 ; F5E5
    INY                         ; F5E7
    STA PaletteBuffer,X         ; F5E8
    INX                         ; F5EB
    LDA ($00),Y                 ; F5EC
    INY                         ; F5EE
    STA PaletteBuffer,X         ; F5EF
    INX                         ; F5F2
    TXA                         ; F5F3
    SEC                         ; F5F4
    SBC #$04                    ; F5F5
    CLC                         ; F5F7
    ADC #$20                    ; F5F8
    TAX                         ; F5FA
    LDA ($00),Y                 ; F5FB
    INY                         ; F5FD
    STA PaletteBuffer,X         ; F5FE
    INX                         ; F601
    LDA ($00),Y                 ; F602
    INY                         ; F604
    STA PaletteBuffer,X         ; F605
    INX                         ; F608
    LDA ($00),Y                 ; F609
    INY                         ; F60B
    STA PaletteBuffer,X         ; F60C
    INX                         ; F60F
    LDA ($00),Y                 ; F610
    INY                         ; F612
    STA PaletteBuffer,X         ; F613
    INX                         ; F616
    TXA                         ; F617
    SEC                         ; F618
    SBC #$04                    ; F619
    CLC                         ; F61B
    ADC #$20                    ; F61C
    TAX                         ; F61E
    LDA ($00),Y                 ; F61F
    INY                         ; F621
    STA PaletteBuffer,X         ; F622
    INX                         ; F625
    LDA ($00),Y                 ; F626
    INY                         ; F628
    STA PaletteBuffer,X         ; F629
    INX                         ; F62C
    LDA ($00),Y                 ; F62D
    INY                         ; F62F
    STA PaletteBuffer,X         ; F630
    INX                         ; F633
    LDA ($00),Y                 ; F634
    INY                         ; F636
    STA PaletteBuffer,X         ; F637
    INX                         ; F63A
    TXA                         ; F63B
    SEC                         ; F63C
    SBC #$04                    ; F63D
    CLC                         ; F63F
    ADC #$20                    ; F640
    TAX                         ; F642
    LDA ($00),Y                 ; F643
    INY                         ; F645
    STA PaletteBuffer,X         ; F646
    INX                         ; F649
    LDA ($00),Y                 ; F64A
    INY                         ; F64C
    STA PaletteBuffer,X         ; F64D
    INX                         ; F650
    LDA ($00),Y                 ; F651
    INY                         ; F653
    STA PaletteBuffer,X         ; F654
    INX                         ; F657
    LDA ($00),Y                 ; F658
    INY                         ; F65A
    STA PaletteBuffer,X         ; F65B
    INX                         ; F65E
LF65F:
    LDY $03                     ; F65F
    CPY #$0A                    ; F661
    BEQ LF668                   ; F663
    JMP SetObjectPalettesNext   ; F665
LF668:
    LDX CurObjSlot              ; F668
    RTS                         ; F66A
DrawObjectSprites:
    LDY #$13                    ; F66B
    LDA ($04),Y                 ; F66D
    STA $06                     ; F66F
    INY                         ; F671
LF672:
    LDX OAMRotate               ; F672
    LDA ($04),Y                 ; F674
    CLC                         ; F676
    ADC SpawnY                  ; F677
    STA OAMBuffer,X             ; F67A
    INY                         ; F67D
    LDA ($04),Y                 ; F67E
    CLC                         ; F680
    ADC SpawnX                  ; F681
    STA OAMSprites+3,X          ; F684
    INY                         ; F687
    LDA SpawnSpriteAttr         ; F688
    AND #$F0                    ; F68B
    CLC                         ; F68D
    ADC ($04),Y                 ; F68E
    STA OAMSprites+1,X          ; F690
    INY                         ; F693
    LDA SpawnFlags              ; F694
    AND #$21                    ; F697
    EOR ($04),Y                 ; F699
    STA OAMSprites+2,X          ; F69B
    INY                         ; F69E
    LDA SpawnX                  ; F69F
    SEC                         ; F6A2
    SBC OAMSprites+3,X          ; F6A3
    BCS LF6AA                   ; F6A6
    EOR #$FF                    ; F6A8
LF6AA:
    CMP #$80                    ; F6AA
    BCC LF6B3                   ; F6AC
    LDA #$F4                    ; F6AE
    STA OAMBuffer,X             ; F6B0
LF6B3:
    LDA OAMRotate               ; F6B3
    CLC                         ; F6B5
    ADC #$C4                    ; F6B6
    STA OAMRotate               ; F6B8
    DEC $06                     ; F6BA
    BNE LF672                   ; F6BC
    RTS                         ; F6BE
ClrACTFun:
    LDA #$F8                    ; F6BF
    STA OAMBuffer               ; F6C1
    STA OAMSprites+4            ; F6C4
    STA OAMSprites+8            ; F6C7
    STA OAMSprites+12           ; F6CA
    STA OAMSprites+16           ; F6CD
    STA OAMSprites+20           ; F6D0
    STA OAMSprites+24           ; F6D3
    STA OAMSprites+28           ; F6D6
    STA OAMSprites+32           ; F6D9
    STA OAMSprites+36           ; F6DC
    STA OAMSprites+40           ; F6DF
    STA OAMSprites+44           ; F6E2
    STA OAMSprites+48           ; F6E5
    STA OAMSprites+52           ; F6E8
    STA OAMSprites+56           ; F6EB
    STA OAMSprites+60           ; F6EE
    STA OAMSprites+64           ; F6F1
    STA OAMSprites+68           ; F6F4
    STA OAMSprites+72           ; F6F7
    STA OAMSprites+76           ; F6FA
    STA OAMSprites+80           ; F6FD
    STA OAMSprites+84           ; F700
    STA OAMSprites+88           ; F703
    STA OAMSprites+92           ; F706
    STA OAMSprites+96           ; F709
    STA OAMSprites+100          ; F70C
    STA OAMSprites+104          ; F70F
    STA OAMSprites+108          ; F712
    STA OAMSprites+112          ; F715
    STA OAMSprites+116          ; F718
    STA OAMSprites+120          ; F71B
    STA OAMSprites+124          ; F71E
    STA OAMSprites+128          ; F721
    STA OAMSprites+132          ; F724
    STA OAMSprites+136          ; F727
    STA OAMSprites+140          ; F72A
    STA OAMSprites+144          ; F72D
    STA OAMSprites+148          ; F730
    STA OAMSprites+152          ; F733
    STA OAMSprites+156          ; F736
    STA OAMSprites+160          ; F739
    STA OAMSprites+164          ; F73C
    STA OAMSprites+168          ; F73F
    STA OAMSprites+172          ; F742
    STA OAMSprites+176          ; F745
    STA OAMSprites+180          ; F748
    STA OAMSprites+184          ; F74B
    STA OAMSprites+188          ; F74E
    STA OAMSprites+192          ; F751
    STA OAMSprites+196          ; F754
    STA OAMSprites+200          ; F757
    STA OAMSprites+204          ; F75A
    STA OAMSprites+208          ; F75D
    STA OAMSprites+212          ; F760
    STA OAMSprites+216          ; F763
    STA OAMSprites+220          ; F766
    STA OAMSprites+224          ; F769
    STA OAMSprites+228          ; F76C
    STA OAMSprites+232          ; F76F
    STA OAMSprites+236          ; F772
    STA OAMSprites+240          ; F775
    STA OAMSprites+244          ; F778
    STA OAMSprites+248          ; F77B
    STA OAMSprites+252          ; F77E
    LDA OAMRotate               ; F781
    CLC                         ; F783
    ADC #$4C                    ; F784
    STA OAMRotate               ; F786
    RTS                         ; F788
DrawSpriteByIndex:
    ASL A                       ; F789
    TAY                         ; F78A
    LDA LD000,Y                 ; F78B
    STA $04                     ; F78E
    LDA LD000+1,Y               ; F790
    STA $05                     ; F793
    BCC LF7A1                   ; F795
    LDA LD100,Y                 ; F797
    STA $04                     ; F79A
    LDA LD101,Y                 ; F79C
    STA $05                     ; F79F
LF7A1:
    JSR DrawObjectSprites       ; F7A1
    RTS                         ; F7A4
; data region $37F7A5-$37F7A5 (unused): code: bank 1BF $F7A5, the opcode of JSR $F7B2, first byte of the uncalled palette routine $F7A5-$F7B1 (see $37F7A6); its only CPU-read flag is the discarded read after the RTS at $F7A4; no JSR/JMP operand, jump table word or lo/hi immediate pair for $F7A5 in banks 1B8-1BF
    .byte $20
; data region $37F7A6-$37F7D0 (unused): code: a routine at $F7A5 that calls $F7B2, $F7BA, $F7C2 and $F7CA, which copy four sprite palettes from ($04) (Y = $00/$10/$20/$30) to $0410 + 4 * n through $F7D2; no JSR/JMP or pointer to $F7A5 or the four helpers from outside it
    .byte $B2,$F7,$20,$BA,$F7,$20,$C2,$F7,$20,$CA,$F7,$60,$A0,$00,$A2,$00
    .byte $20,$D2,$F7,$60,$A0,$10,$A2,$04,$20,$D2,$F7,$60,$A0,$20,$A2,$08
    .byte $20,$D2,$F7,$60,$A0,$30,$A2,$0C,$20,$D2,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F7D2
    STA PaletteBytes+16,X       ; F7D4
    INY                         ; F7D7
    LDA ($04),Y                 ; F7D8
    STA PaletteBytes+17,X       ; F7DA
    INY                         ; F7DD
    LDA ($04),Y                 ; F7DE
    STA PaletteBytes+18,X       ; F7E0
    INY                         ; F7E3
    LDA ($04),Y                 ; F7E4
    STA PaletteBytes+19,X       ; F7E6
    INY                         ; F7E9
    LDA ($04),Y                 ; F7EA
    STA PaletteBytes+48,X       ; F7EC
    INY                         ; F7EF
    LDA ($04),Y                 ; F7F0
    STA PaletteBytes+49,X       ; F7F2
    INY                         ; F7F5
    LDA ($04),Y                 ; F7F6
    STA PaletteBytes+50,X       ; F7F8
    INY                         ; F7FB
    LDA ($04),Y                 ; F7FC
    STA PaletteBytes+51,X       ; F7FE
    INY                         ; F801
    LDA ($04),Y                 ; F802
    STA PaletteBytes+80,X       ; F804
    INY                         ; F807
    LDA ($04),Y                 ; F808
    STA PaletteBytes+81,X       ; F80A
    INY                         ; F80D
    LDA ($04),Y                 ; F80E
    STA PaletteBytes+82,X       ; F810
    INY                         ; F813
    LDA ($04),Y                 ; F814
    STA PaletteBytes+83,X       ; F816
    INY                         ; F819
    LDA ($04),Y                 ; F81A
    STA PaletteBytes+112,X      ; F81C
    INY                         ; F81F
    LDA ($04),Y                 ; F820
    STA PaletteBytes+113,X      ; F822
    INY                         ; F825
    LDA ($04),Y                 ; F826
    STA PaletteBytes+114,X      ; F828
    INY                         ; F82B
    LDA ($04),Y                 ; F82C
    STA PaletteBytes+115,X      ; F82E
    LDA PaletteBuffer,X         ; F831
    STA PaletteBytes+16,X       ; F834
    RTS                         ; F837
ProMain:
    CLD                         ; F838
    SEI                         ; F839
    LDX #$FF                    ; F83A
    TXS                         ; F83C
    LDA #$00                    ; F83D
    STA PPUCTRL                 ; F83F
    STA PPUMASK                 ; F842
    STA PPUSCROLL               ; F845
    STA PPUSCROLL               ; F848
    STA VT_TIMER_IRQOFF         ; F84B
    LDX #$02                    ; F84E
LF850:
    BIT PPUSTATUS               ; F850
    BPL LF850                   ; F853
LF855:
    BIT PPUSTATUS               ; F855
    BMI LF855                   ; F858
    DEX                         ; F85A
    BNE LF850                   ; F85B
    LDA #$C0                    ; F85D
    STA JOY2                    ; F85F
    LDX #$00                    ; F862
    LDA #$3F                    ; F864
    STA PPUADDR                 ; F866
    LDA #$00                    ; F869
    STA PPUADDR                 ; F86B
LF86E:
    LDA #$3F                    ; F86E
    STA PPUDATA                 ; F870
    DEX                         ; F873
    BNE LF86E                   ; F874
    LDA #$20                    ; F876
    STA PPUADDR                 ; F878
    LDA #$00                    ; F87B
    STA PPUADDR                 ; F87D
    LDX #$00                    ; F880
    LDY #$00                    ; F882
LF884:
    LDA #$00                    ; F884
    STA PPUDATA                 ; F886
    INY                         ; F889
    BNE LF884                   ; F88A
    INX                         ; F88C
    CPX #$10                    ; F88D
    BNE LF884                   ; F88F
    LDA #$00                    ; F891
    LDX #$00                    ; F893
LF895:
    STA $00,X                   ; F895
    STA OAMBuffer,X             ; F897
    STA VramQueue,X             ; F89A
    STA PaletteBuffer,X         ; F89D
    STA $0500,X                 ; F8A0
    STA Well+29,X               ; F8A3
    STA $0700,X                 ; F8A6
    INX                         ; F8A9
    BNE LF895                   ; F8AA
    LDA MenuArg2018             ; F8AC
    STA Reg2018_Shadow          ; F8AF
    LDA MenuArgChrBase          ; F8B1
    STA LaunchChrBase           ; F8B4
    LDA MenuArgSubGame          ; F8B6
    STA LaunchSubGame           ; F8B9
    LDA #$00                    ; F8BB
    STA SND_CHN                 ; F8BD
    LDA #<NMIAPPFun             ; F8C0
    STA NMIFunPtr               ; F8C2
    LDA #>NMIAPPFun             ; F8C4
    STA NMIFunPtrHi             ; F8C6
    LDA #<LFA75                 ; F8C8
    STA IRQFunPtr               ; F8CA
    LDA #>LFA75                 ; F8CC
    STA IRQFunPtrHi             ; F8CE
    LDA #$00                    ; F8D0
    STA IRQEnable               ; F8D2
    LDA #$FF                    ; F8D4
    STA PortC000Val             ; F8D6
    LDA #$80                    ; F8D8
    STA PPUCTRL                 ; F8DA
    LDA #$1E                    ; F8DD
    STA PPUMASK                 ; F8DF
    CLI                         ; F8E2
PM_L0:
    LDA NMIFlag                 ; F8E3
    ORA #$80                    ; F8E5
    STA NMIFlag                 ; F8E7
    JSR ClrACTFun               ; F8E9
    JSR BiosKeyFun              ; F8EC
    JSR AllEVTCVTFun            ; F8EF
    JSR AllEVTPosiFun           ; F8F2
    JSR SpawnMapListObjects     ; F8F5
    JSR RunStateMachine         ; F8F8
    JSR CheckHitsSlot0vs1to10   ; F8FB
    JSR CheckHitsSlot0vs11to12  ; F8FE
    JSR CheckHitsSlots1to10vs11to12; F901
    JSR PlayerRunFun            ; F904
    JSR AllEVTRunFunFrom1       ; F907
    JSR AllEVTActFunBanked      ; F90A
    JSR ClearHitFlags           ; F90D
    JSR DrawObjects             ; F910
    LDA NMIFlag                 ; F913
    AND #$7F                    ; F915
    STA NMIFlag                 ; F917
    JSR WaitNMI                 ; F919
    JMP PM_L0                   ; F91C
AllEVTCVTFun:
; EVTCVTFun for each of the 24 objects with EVTConvert ($0A28) bit 7, program bank mapped first
    LDX #$00                    ; F91F
LF921:
    LDA ObjConvert,X            ; F921
    AND #$80                    ; F924
    BEQ LF933                   ; F926
    LDA ObjProBank,X            ; F928
    STA AddrA000Bank            ; F92B
    JSR MapRomA000              ; F92D
    JSR EVTCVTFun               ; F930
LF933:
    INX                         ; F933
    CPX #$18                    ; F934
    BNE LF921                   ; F936
    RTS                         ; F938
AllEVTPosiFun:
; EVTPosiFun for each of the 24 objects with EVTConvert bit 6
    LDX #$00                    ; F939
LF93B:
    LDA ObjConvert,X            ; F93B
    AND #$40                    ; F93E
    BEQ LF945                   ; F940
    JSR EVTPosiFun              ; F942
LF945:
    INX                         ; F945
    CPX #$18                    ; F946
    BNE LF93B                   ; F948
    RTS                         ; F94A
PlayerRunFun:
    LDX #$00                    ; F94B
LF94D:
    LDA ObjConvert,X            ; F94D
    AND #$40                    ; F950
    BEQ LF95F                   ; F952
    LDA ObjProBank,X            ; F954
    STA AddrA000Bank            ; F957
    JSR MapRomA000              ; F959
    JSR EVTRunFun               ; F95C
LF95F:
    INX                         ; F95F
    CPX #$01                    ; F960
    BNE LF94D                   ; F962
    RTS                         ; F964
AllEVTRunFunFrom1:
; EVTRunFun for objects 1-23 with EVTConvert bit 6, program bank mapped first
    LDX #$01                    ; F965
LF967:
    LDA ObjConvert,X            ; F967
    AND #$40                    ; F96A
    BEQ LF979                   ; F96C
    LDA ObjProBank,X            ; F96E
    STA AddrA000Bank            ; F971
    JSR MapRomA000              ; F973
    JSR EVTRunFun               ; F976
LF979:
    INX                         ; F979
    CPX #$18                    ; F97A
    BNE LF967                   ; F97C
    RTS                         ; F97E
AllEVTActFunBanked:
    LDA NMIFlag                 ; F97F
    AND #$F7                    ; F981
    STA NMIFlag                 ; F983
    LDX #$00                    ; F985
LF987:
    LDA ObjConvert,X            ; F987
    AND #$40                    ; F98A
    BEQ LF999                   ; F98C
    LDA ObjProBank,X            ; F98E
    STA AddrA000Bank            ; F991
    JSR MapRomA000              ; F993
    JSR EVTActFun               ; F996
LF999:
    INX                         ; F999
    CPX #$18                    ; F99A
    BNE LF987                   ; F99C
    RTS                         ; F99E
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F99F
LF9A1:
    LDA ObjConvert,X            ; F9A1
    AND #$40                    ; F9A4
    BEQ LF9BB                   ; F9A6
    LDA ObjMoveMask,X           ; F9A8
    AND #$80                    ; F9AB
    BNE LF9BB                   ; F9AD
    LDA ObjYLo,X                ; F9AF
    STA ObjDispY,X              ; F9B2
    LDA ObjXLo,X                ; F9B5
    STA ObjDispX,X              ; F9B8
LF9BB:
    INX                         ; F9BB
    CPX #$18                    ; F9BC
    BNE LF9A1                   ; F9BE
    RTS                         ; F9C0
NMI:
    PHP                         ; F9C1
    PHA                         ; F9C2
    TXA                         ; F9C3
    PHA                         ; F9C4
    TYA                         ; F9C5
    PHA                         ; F9C6
    JSR JmpNMIFunPtr            ; F9C7
    LDA Addr8000Bank            ; F9CA
    PHA                         ; F9CC
    LDA #$08                    ; F9CD
    STA Addr8000Bank            ; F9CF
    JSR MapRom8000              ; F9D1
    JSR UpdateSound             ; F9D4
    PLA                         ; F9D7
    STA Addr8000Bank            ; F9D8
    JSR MapRom8000              ; F9DA
    PLA                         ; F9DD
    TAY                         ; F9DE
    PLA                         ; F9DF
    TAX                         ; F9E0
    PLA                         ; F9E1
    PLP                         ; F9E2
    RTI                         ; F9E3
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F9E4
; data region $37F9E7-$37F9E7 (unused): RTS after JMP (NMIFunPtr) at $F9E4, never reached because the indirect jump always leaves (the same JMP/RTS pair as in Sub Hunter $FA03)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F9E8
    LDA #$00                    ; F9EB
    STA NmiClearedBytes         ; F9ED
    STA NmiClearedBytes+1       ; F9EF
    STA NmiClearedBytes+2       ; F9F1
    JSR RestartIrqTimer         ; F9F3
    LDA PPUCTRL_Shadow          ; F9F6
    AND #$7F                    ; F9F8
    STA PPUCTRL                 ; F9FA
    LDA PPUMASK_Shadow          ; F9FD
    AND #$E7                    ; F9FF
    STA PPUMASK                 ; FA01
    LDA NMIFlag                 ; FA04
    AND #$80                    ; FA06
    BNE LFA3B                   ; FA08
    LDA FrameCounter            ; FA0A
    CLC                         ; FA0C
    ADC #$01                    ; FA0D
    STA FrameCounter            ; FA0F
    LDA FrameCounterMid         ; FA11
    ADC #$00                    ; FA13
    STA FrameCounterMid         ; FA15
    LDA FrameCounterHi          ; FA17
    ADC #$00                    ; FA19
    STA FrameCounterHi          ; FA1B
    JSR WriteChrBanks           ; FA1D
    JSR NmiVramBurst            ; FA20
    JSR UploadMapColumn         ; FA23
    JSR FlushVramQueue          ; FA26
    JSR UploadPalette           ; FA29
    LDA #$00                    ; FA2C
    STA VT_DMACTRL              ; FA2E
    LDA #$00                    ; FA31
    STA OAMADDR                 ; FA33
    LDA #$02                    ; FA36
    STA OAMDMA                  ; FA38
LFA3B:
    LDA ScrollX                 ; FA3B
    STA PPUSCROLL               ; FA3D
    LDA ScrollY                 ; FA40
    STA PPUSCROLL               ; FA42
    LDA Reg4106_Shadow          ; FA45
    STA VT_4106                 ; FA47
    LDA Reg2010_Shadow          ; FA4A
    STA VT_GFXCTRL1             ; FA4C
    LDA Reg2018_Shadow          ; FA4F
    STA VT_CHR_VA18             ; FA51
    LDA PPUCTRL_Shadow          ; FA54
    ORA #$80                    ; FA56
    STA PPUCTRL                 ; FA58
    LDA PPUMASK_Shadow          ; FA5B
    STA PPUMASK                 ; FA5D
    RTS                         ; FA60
IRQ:
    PHP                         ; FA61
    PHA                         ; FA62
    TXA                         ; FA63
    PHA                         ; FA64
    TYA                         ; FA65
    PHA                         ; FA66
    JSR JmpIRQFunPtr            ; FA67
    PLA                         ; FA6A
    TAY                         ; FA6B
    PLA                         ; FA6C
    TAX                         ; FA6D
    PLA                         ; FA6E
    PLP                         ; FA6F
    RTI                         ; FA70
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FA71
; data region $37FA74-$37FA74 (unused): RTS after JMP (IRQFunPtr) at $FA71, never reached because the indirect jump always leaves
    .byte $60
LFA75:
    LDY #$0A                    ; FA75
LFA77:
    DEY                         ; FA77
    BNE LFA77                   ; FA78
    LDA #$00                    ; FA7A
    STA VT_TIMER_IRQOFF         ; FA7C
    LDA IrqPPUCTRL              ; FA7F
    STA PPUCTRL                 ; FA81
    LDA SplitScrollX            ; FA84
    CMP #$08                    ; FA87
    BEQ LFA91                   ; FA89
    DEC SplitScrollX            ; FA8B
    DEC SplitScrollX            ; FA8E
LFA91:
    LDA SplitScrollX            ; FA91
    STA PPUSCROLL               ; FA94
    LDA #$00                    ; FA97
    STA PPUSCROLL               ; FA99
    LDA #<LFAB4                 ; FA9C
    STA IRQFunPtr               ; FA9E
    LDA #>LFAB4                 ; FAA0
    STA IRQFunPtrHi             ; FAA2
    LDA #$1D                    ; FAA4
    STA PortC000Val             ; FAA6
    JSR RestartIrqTimer         ; FAA8
    LDA PPUCTRL_Shadow          ; FAAB
    AND #$FC                    ; FAAD
    ORA #$00                    ; FAAF
    STA IrqPPUCTRL              ; FAB1
    RTS                         ; FAB3
LFAB4:
    LDY #$08                    ; FAB4
LFAB6:
    DEY                         ; FAB6
    BNE LFAB6                   ; FAB7
    LDA #$00                    ; FAB9
    STA VT_TIMER_IRQOFF         ; FABB
    LDA IrqPPUCTRL              ; FABE
    STA PPUCTRL                 ; FAC0
    LDA #$00                    ; FAC3
    STA PPUSCROLL               ; FAC5
    LDA #$00                    ; FAC8
    STA PPUSCROLL               ; FACA
    LDA #<LFA75                 ; FACD
    STA IRQFunPtr               ; FACF
    LDA #>LFA75                 ; FAD1
    STA IRQFunPtrHi             ; FAD3
    LDA #$50                    ; FAD5
    STA PortC000Val             ; FAD7
    RTS                         ; FAD9
    .incbin "baserom.bin", $37FADA, $0520   ; 0% read by CPU
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
