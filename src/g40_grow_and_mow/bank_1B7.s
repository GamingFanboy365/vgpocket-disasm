; Grow and Mow -- bank $1B7, file $36E000-$36FFFF, CPU $E000-$FFFF
; code 5168 bytes, CPU data 38, graphics 0, untouched 5503
.segment "BANK_1B7"

    .byte $0E,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
    .byte $0D,$BD,$00,$06,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60
    .byte $A4,$0D,$B9,$00,$06,$E6,$0D,$60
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
    LDA $04FF                   ; E0F6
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
    LDA $87                     ; E21C
    AND #$10                    ; E21E
    BEQ LE21B                   ; E220
    LDA $87                     ; E222
    AND #$EF                    ; E224
    STA $87                     ; E226
    LDA PPUCTRL_Shadow          ; E228
    AND #$7F                    ; E22A
    AND #$FB                    ; E22C
    STA PPUCTRL                 ; E22E
    TSX                         ; E231
    STX $39                     ; E232
    LDX #$FF                    ; E234
    TXS                         ; E236
    LDA $89                     ; E237
    STA PPUADDR                 ; E239
    LDA $88                     ; E23C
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
    LDX $39                     ; E2C1
    TXS                         ; E2C3
    RTS                         ; E2C4
LE2C5:
    RTS                         ; E2C5
NmiVramBurstColumn:
; NMI: if $87 bit 5, clear it, set VRAM increment 32 and pop 30 bytes from the stack page to the PPU at ($8B/$8A); column twin of NmiVramBurst (bit 4)
    LDA $87                     ; E2C6
    AND #$20                    ; E2C8
    BEQ LE2C5                   ; E2CA
    LDA $87                     ; E2CC
    AND #$DF                    ; E2CE
    STA $87                     ; E2D0
    LDA PPUCTRL_Shadow          ; E2D2
    AND #$7F                    ; E2D4
    ORA #$04                    ; E2D6
    STA PPUCTRL                 ; E2D8
    TSX                         ; E2DB
    STX $39                     ; E2DC
    LDX #$1F                    ; E2DE
    TXS                         ; E2E0
    LDA $8B                     ; E2E1
    STA PPUADDR                 ; E2E3
    LDA $8A                     ; E2E6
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
    .byte $8D,$07,$20
; data region $36E2FE-$36E369 (code): code reachable from executed code but not decoded: STA fall-through at $E2FB, reached by BEQ fall-through at $E2CA
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$A6,$39,$9A,$60
GetScrolledTileAddress:
; $04/$05 = $2000 + ((ScrollY + $17) / 8 & 31) * 64 + ((ScrollX + $16) / 8 & 31) * 2; library code, its only caller queues the two tiles $00/$01 there
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E36A
    CLC                         ; E36C
    ADC $17                     ; E36D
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
    ADC $16                     ; E395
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
    STA a:$0010,Y               ; E473
    INY                         ; E476
    CPY #$05                    ; E477
    BNE LE452                   ; E479
    RTS                         ; E47B
LE47C:
    .byte $10,$E8,$64,$0A,$01
LE481:
    .incbin "baserom.bin", $36E481, $0466   ; 0% read by CPU
HandlePause:
    LDA $3F                     ; E8E7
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
    STA $3F                     ; E8FB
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
    STA $3F                     ; E921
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
    LDA $0820,X                 ; E960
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
    LDA $0820,X                 ; E97E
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
    STA $0A20,X                 ; E9A9
    INY                         ; E9AC
    LDA ($04),Y                 ; E9AD
    STA $0A30,X                 ; E9AF
    INY                         ; E9B2
    LDA ($04),Y                 ; E9B3
    STA $08E0,X                 ; E9B5
    INY                         ; E9B8
    LDA ($04),Y                 ; E9B9
    STA $0900,X                 ; E9BB
    INY                         ; E9BE
    LDA EVTConvert,X            ; E9BF
    AND #$20                    ; E9C2
    BNE LE9DD                   ; E9C4
    LDA #$00                    ; E9C6
    STA $0B40,X                 ; E9C8
    STA $0B50,X                 ; E9CB
    STA $0B60,X                 ; E9CE
    STA $0B70,X                 ; E9D1
    STA $0B80,X                 ; E9D4
    STA $0B90,X                 ; E9D7
    JSR SetObjectSpeed          ; E9DA
LE9DD:
    LDA EVTConvert,X            ; E9DD
    AND #$10                    ; E9E0
    BNE LE9EE                   ; E9E2
    LDA #$00                    ; E9E4
    STA $08D0,X                 ; E9E6
    LDA #$00                    ; E9E9
    STA $08F0,X                 ; E9EB
LE9EE:
    LDA $04                     ; E9EE
    CLC                         ; E9F0
    ADC #$08                    ; E9F1
    STA $0A00,X                 ; E9F3
    LDA $05                     ; E9F6
    ADC #$00                    ; E9F8
    STA $0A10,X                 ; E9FA
    LDA #$40                    ; E9FD
    STA EVTConvert,X            ; E9FF
    LDA #$FF                    ; EA02
    STA $08B0,X                 ; EA04
    RTS                         ; EA07
EVTRunFun:
    LDA $0A20,X                 ; EA08
    STA $04                     ; EA0B
    LDA $0A30,X                 ; EA0D
    STA $05                     ; EA10
    JMP ($0004)                 ; EA12
    .byte $60
ClearObject:
    LDA #$FF                    ; EA16
    STA EVTType,X               ; EA18
    LDA #$FF                    ; EA1B
    STA $0BE0,X                 ; EA1D
    LDA #$FF                    ; EA20
    STA $08B0,X                 ; EA22
    LDA #$00                    ; EA25
    STA $09D0,X                 ; EA27
    LDA #$00                    ; EA2A
    STA $09E0,X                 ; EA2C
    LDA #$00                    ; EA2F
    STA EVTSpeed,X              ; EA31
    LDA #$00                    ; EA34
    STA $0820,X                 ; EA36
    LDA #$00                    ; EA39
    STA $0A60,X                 ; EA3B
    LDA #$00                    ; EA3E
    STA $0A70,X                 ; EA40
    LDA #$00                    ; EA43
    STA $0A80,X                 ; EA45
    LDA #$00                    ; EA48
    STA $0A90,X                 ; EA4A
    LDA #$00                    ; EA4D
    STA EVTConvert,X            ; EA4F
    RTS                         ; EA52
EVTActFun:
    LDA $0A00,X                 ; EA53
    STA $04                     ; EA56
    LDA $0A10,X                 ; EA58
    STA $05                     ; EA5B
    LDA $08F0,X                 ; EA5D
    TAY                         ; EA60
    LDA ($04),Y                 ; EA61
    CMP $08B0,X                 ; EA63
    BEQ LEA8F                   ; EA66
    LDA $0AC0,X                 ; EA68
    AND #$08                    ; EA6B
    BEQ LEA76                   ; EA6D
    LDA $08B0,X                 ; EA6F
    CMP #$FF                    ; EA72
    BNE LEA8A                   ; EA74
LEA76:
    LDA NMIFlag                 ; EA76
    AND #$08                    ; EA78
    BNE LEA8F                   ; EA7A
    LDA NMIFlag                 ; EA7C
    ORA #$08                    ; EA7E
    STA NMIFlag                 ; EA80
    LDA $09D0,X                 ; EA82
    ORA #$80                    ; EA85
    STA $09D0,X                 ; EA87
LEA8A:
    LDA ($04),Y                 ; EA8A
    STA $08B0,X                 ; EA8C
LEA8F:
    LDA EVTConvert,X            ; EA8F
    AND #$10                    ; EA92
    BNE LEAB6                   ; EA94
    LDA $08D0,X                 ; EA96
    CLC                         ; EA99
    ADC #$01                    ; EA9A
    CMP $08E0,X                 ; EA9C
    BCC LEAB3                   ; EA9F
    LDA $08F0,X                 ; EAA1
    CLC                         ; EAA4
    ADC #$01                    ; EAA5
    CMP $0900,X                 ; EAA7
    BCC LEAAE                   ; EAAA
    LDA #$00                    ; EAAC
LEAAE:
    STA $08F0,X                 ; EAAE
    LDA #$00                    ; EAB1
LEAB3:
    STA $08D0,X                 ; EAB3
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
    LDA $08C0,X                 ; EACE
    AND #$10                    ; EAD1
    BNE LEB3B                   ; EAD3
    LDA $0B40,X                 ; EAD5
    CLC                         ; EAD8
    ADC $0910,X                 ; EAD9
    STA $0910,X                 ; EADC
    LDA $0920,X                 ; EADF
    ADC $0B50,X                 ; EAE2
    STA $0920,X                 ; EAE5
    LDA $0930,X                 ; EAE8
    ADC $0B60,X                 ; EAEB
    STA $0930,X                 ; EAEE
    LDA $0830,X                 ; EAF1
    CLC                         ; EAF4
    ADC $0910,X                 ; EAF5
    STA $0830,X                 ; EAF8
    LDA $0920,X                 ; EAFB
    ADC #$00                    ; EAFE
    STA $0AF0,X                 ; EB00
    LDA $0930,X                 ; EB03
    ADC #$00                    ; EB06
    STA $0B00,X                 ; EB08
    LDA $08C0,X                 ; EB0B
    AND #$04                    ; EB0E
    BEQ LEB27                   ; EB10
    LDA $0AF0,X                 ; EB12
    EOR #$FF                    ; EB15
    CLC                         ; EB17
    ADC #$01                    ; EB18
    STA $0AF0,X                 ; EB1A
    LDA $0B00,X                 ; EB1D
    EOR #$FF                    ; EB20
    ADC #$00                    ; EB22
    STA $0B00,X                 ; EB24
LEB27:
    LDA EVTYPosiL,X             ; EB27
    CLC                         ; EB2A
    ADC $0AF0,X                 ; EB2B
    STA EVTYPosiL,X             ; EB2E
    LDA $0850,X                 ; EB31
    ADC $0B00,X                 ; EB34
    STA $0850,X                 ; EB37
    RTS                         ; EB3A
LEB3B:
    LDA $0830,X                 ; EB3B
    CLC                         ; EB3E
    ADC $0910,X                 ; EB3F
    STA $0830,X                 ; EB42
    LDA $0920,X                 ; EB45
    ADC #$00                    ; EB48
    STA $0AF0,X                 ; EB4A
    STA $0920,X                 ; EB4D
    LDA $0930,X                 ; EB50
    ADC #$00                    ; EB53
    STA $0B00,X                 ; EB55
    STA $0930,X                 ; EB58
    LDA $08C0,X                 ; EB5B
    AND #$04                    ; EB5E
    BEQ LEB77                   ; EB60
    LDA $0AF0,X                 ; EB62
    EOR #$FF                    ; EB65
    CLC                         ; EB67
    ADC #$01                    ; EB68
    STA $0AF0,X                 ; EB6A
    LDA $0B00,X                 ; EB6D
    EOR #$FF                    ; EB70
    ADC #$00                    ; EB72
    STA $0B00,X                 ; EB74
LEB77:
    LDA EVTYPosiL,X             ; EB77
    CLC                         ; EB7A
    ADC $0AF0,X                 ; EB7B
    STA EVTYPosiL,X             ; EB7E
    LDA $0850,X                 ; EB81
    ADC $0B00,X                 ; EB84
    STA $0850,X                 ; EB87
    RTS                         ; EB8A
MoveObjectX:
    LDA $08C0,X                 ; EB8B
    AND #$08                    ; EB8E
    BNE LEBF8                   ; EB90
    LDA $0B70,X                 ; EB92
    CLC                         ; EB95
    ADC $0940,X                 ; EB96
    STA $0940,X                 ; EB99
    LDA $0950,X                 ; EB9C
    ADC $0B80,X                 ; EB9F
    STA $0950,X                 ; EBA2
    LDA $0960,X                 ; EBA5
    ADC $0B90,X                 ; EBA8
    STA $0960,X                 ; EBAB
    LDA $0860,X                 ; EBAE
    CLC                         ; EBB1
    ADC $0940,X                 ; EBB2
    STA $0860,X                 ; EBB5
    LDA $0950,X                 ; EBB8
    ADC #$00                    ; EBBB
    STA $0B20,X                 ; EBBD
    LDA $0960,X                 ; EBC0
    ADC #$00                    ; EBC3
    STA $0B30,X                 ; EBC5
    LDA $08C0,X                 ; EBC8
    AND #$02                    ; EBCB
    BEQ LEBE4                   ; EBCD
    LDA $0B20,X                 ; EBCF
    EOR #$FF                    ; EBD2
    CLC                         ; EBD4
    ADC #$01                    ; EBD5
    STA $0B20,X                 ; EBD7
    LDA $0B30,X                 ; EBDA
    EOR #$FF                    ; EBDD
    ADC #$00                    ; EBDF
    STA $0B30,X                 ; EBE1
LEBE4:
    LDA EVTXPosiL,X             ; EBE4
    CLC                         ; EBE7
    ADC $0B20,X                 ; EBE8
    STA EVTXPosiL,X             ; EBEB
    LDA $0880,X                 ; EBEE
    ADC $0B30,X                 ; EBF1
    STA $0880,X                 ; EBF4
    RTS                         ; EBF7
LEBF8:
    LDA $0860,X                 ; EBF8
    CLC                         ; EBFB
    ADC $0940,X                 ; EBFC
    STA $0860,X                 ; EBFF
    LDA $0950,X                 ; EC02
    ADC #$00                    ; EC05
    STA $0B20,X                 ; EC07
    STA $0950,X                 ; EC0A
    LDA $0960,X                 ; EC0D
    ADC #$00                    ; EC10
    STA $0B30,X                 ; EC12
    STA $0960,X                 ; EC15
    LDA $08C0,X                 ; EC18
    AND #$02                    ; EC1B
    BEQ LEC34                   ; EC1D
    LDA $0B20,X                 ; EC1F
    EOR #$FF                    ; EC22
    CLC                         ; EC24
    ADC #$01                    ; EC25
    STA $0B20,X                 ; EC27
    LDA $0B30,X                 ; EC2A
    EOR #$FF                    ; EC2D
    ADC #$00                    ; EC2F
    STA $0B30,X                 ; EC31
LEC34:
    LDA EVTXPosiL,X             ; EC34
    CLC                         ; EC37
    ADC $0B20,X                 ; EC38
    STA EVTXPosiL,X             ; EC3B
    LDA $0880,X                 ; EC3E
    ADC $0B30,X                 ; EC41
    STA $0880,X                 ; EC44
    RTS                         ; EC47
    LDA #$00                    ; EC48
    STA $0B40,X                 ; EC4A
    STA $0B50,X                 ; EC4D
    STA $0B60,X                 ; EC50
    RTS                         ; EC53
    LDA #$00                    ; EC54
    STA $0B70,X                 ; EC56
    STA $0B80,X                 ; EC59
    STA $0B90,X                 ; EC5C
    RTS                         ; EC5F
    .byte $20,$48,$EC,$20,$48,$EC,$60
StopObjectY:
    LDA #$00                    ; EC67
    STA $0910,X                 ; EC69
    STA $0920,X                 ; EC6C
    STA $0930,X                 ; EC6F
    RTS                         ; EC72
StopObjectX:
    LDA #$00                    ; EC73
    STA $0940,X                 ; EC75
    STA $0950,X                 ; EC78
    STA $0960,X                 ; EC7B
    RTS                         ; EC7E
    .byte $20,$67,$EC,$20,$67,$EC,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40
    .byte $08,$60
UndoObjectMoveX:
; same code as UndoObjectMoveX in Leap: X position $0870,X -= the X step $0B20,X
    LDA EVTXPosiL,X             ; EC91
    SEC                         ; EC94
    SBC $0B20,X                 ; EC95
    STA EVTXPosiL,X             ; EC98
    RTS                         ; EC9B
    .byte $20,$86,$EC,$20,$91,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; ECA3
    STA $0930,X                 ; ECA5
    LDA ($04),Y                 ; ECA8
    STA $0910,X                 ; ECAA
    INY                         ; ECAD
    LDA ($04),Y                 ; ECAE
    STA $0920,X                 ; ECB0
    BPL LECBA                   ; ECB3
    LDA #$FF                    ; ECB5
    STA $0930,X                 ; ECB7
LECBA:
    INY                         ; ECBA
    LDA #$00                    ; ECBB
    STA $0960,X                 ; ECBD
    LDA ($04),Y                 ; ECC0
    STA $0940,X                 ; ECC2
    INY                         ; ECC5
    LDA ($04),Y                 ; ECC6
    STA $0950,X                 ; ECC8
    BPL LECD2                   ; ECCB
    LDA #$FF                    ; ECCD
    STA $0960,X                 ; ECCF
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
    STA $0201,X                 ; ECE5
    TXA                         ; ECE8
    CLC                         ; ECE9
    ADC #$04                    ; ECEA
    TAX                         ; ECEC
    BNE LECE3                   ; ECED
    RTS                         ; ECEF
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$A3,$EC,$60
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
    STX $16                     ; ED55
    LDX $06                     ; ED57
LED59:
    LDA EVTType,X               ; ED59
    CMP #$FF                    ; ED5C
    BNE LED67                   ; ED5E
    JSR InitObject              ; ED60
    LDX $16                     ; ED63
    SEC                         ; ED65
    RTS                         ; ED66
LED67:
    INX                         ; ED67
    CPX $07                     ; ED68
    BNE LED59                   ; ED6A
    LDX $16                     ; ED6C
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
    STA $0820,X                 ; ED80
    INY                         ; ED83
    LDA ($04),Y                 ; ED84
    STA EVTAngle,X              ; ED86
    INY                         ; ED89
    LDA ($04),Y                 ; ED8A
    STA EVTYPosiL,X             ; ED8C
    INY                         ; ED8F
    LDA ($04),Y                 ; ED90
    STA $0850,X                 ; ED92
    INY                         ; ED95
    LDA ($04),Y                 ; ED96
    STA EVTXPosiL,X             ; ED98
    INY                         ; ED9B
    LDA ($04),Y                 ; ED9C
    STA $0880,X                 ; ED9E
    INY                         ; EDA1
    LDA ($04),Y                 ; EDA2
    STA $09D0,X                 ; EDA4
    INY                         ; EDA7
    LDA ($04),Y                 ; EDA8
    STA $08C0,X                 ; EDAA
    INY                         ; EDAD
    LDA ($04),Y                 ; EDAE
    STA $09B0,X                 ; EDB0
    INY                         ; EDB3
    LDA ($04),Y                 ; EDB4
    STA $09C0,X                 ; EDB6
    INY                         ; EDB9
    LDA ($04),Y                 ; EDBA
    STA EVTPROBank,X            ; EDBC
    INY                         ; EDBF
    LDA ($04),Y                 ; EDC0
    STA $0AB0,X                 ; EDC2
    INY                         ; EDC5
    LDA ($04),Y                 ; EDC6
    AND #$F0                    ; EDC8
    ASL A                       ; EDCA
    STA $0AC0,X                 ; EDCB
    LDA ($04),Y                 ; EDCE
    AND #$08                    ; EDD0
    ORA $0AC0,X                 ; EDD2
    ORA #$01                    ; EDD5
    STA $0AC0,X                 ; EDD7
    INY                         ; EDDA
    LDA ($04),Y                 ; EDDB
    STA $0AD0,X                 ; EDDD
    LDA $16                     ; EDE0
    STA EVTParent,X             ; EDE2
    LDA #$80                    ; EDE5
    STA EVTConvert,X            ; EDE7
    RTS                         ; EDEA
CheckAnimationEnd:
; Z set when the object is on the last tick ($0938 + 1 = $0950) of the last frame ($0968 + 1 = $0980) of its animation
    LDA $08F0,X                 ; EDEB
    CLC                         ; EDEE
    ADC #$01                    ; EDEF
    CMP $0900,X                 ; EDF1
    BNE LEDFF                   ; EDF4
    LDA $08D0,X                 ; EDF6
    CLC                         ; EDF9
    ADC #$01                    ; EDFA
    CMP $08E0,X                 ; EDFC
LEDFF:
    RTS                         ; EDFF
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
EmptyRoutine:
; a lone RTS, called before each spawn
    RTS                         ; EE13
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD
    .byte $80,$08,$85,$15,$60
SetProbeAtVerticalEdge:
; probe point $12/$13 = object Y + top or bottom edge ($0B90/$0BC0 by $0920 bit 7) + A (signed); $14/$15 = object X
    STA $0F                     ; EE29
    AND #$80                    ; EE2B
    BEQ LEE31                   ; EE2D
    LDA #$FF                    ; EE2F
LEE31:
    STA $0E                     ; EE31
    LDA $08C0,X                 ; EE33
    AND #$80                    ; EE36
    CMP #$80                    ; EE38
    LDA $0A80,X                 ; EE3A
    BCC LEE42                   ; EE3D
    LDA $0A60,X                 ; EE3F
LEE42:
    CLC                         ; EE42
    ADC EVTYPosiL,X             ; EE43
    STA $12                     ; EE46
    LDA $0850,X                 ; EE48
    ADC #$00                    ; EE4B
    STA $13                     ; EE4D
    LDA $12                     ; EE4F
    CLC                         ; EE51
    ADC $0F                     ; EE52
    STA $12                     ; EE54
    LDA $13                     ; EE56
    ADC $0E                     ; EE58
    STA $13                     ; EE5A
    LDA EVTXPosiL,X             ; EE5C
    STA $14                     ; EE5F
    LDA $0880,X                 ; EE61
    STA $15                     ; EE64
    RTS                         ; EE66
    LDA $08C0,X                 ; EE67
    AND #$80                    ; EE6A
    CMP #$80                    ; EE6C
    LDA $0A60,X                 ; EE6E
    BCC LEE76                   ; EE71
    LDA $0A80,X                 ; EE73
LEE76:
    STA $0F                     ; EE76
    LDA EVTYPosiL,X             ; EE78
    SEC                         ; EE7B
    SBC $0F                     ; EE7C
    STA $12                     ; EE7E
    LDA $0850,X                 ; EE80
    SBC #$00                    ; EE83
    STA $13                     ; EE85
    LDA EVTXPosiL,X             ; EE87
    STA $14                     ; EE8A
    LDA $0880,X                 ; EE8C
    STA $15                     ; EE8F
    RTS                         ; EE91
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; EEB8
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
SetProbeAtCornerAhead:
; probe Y at the top or bottom edge, probe X = object X + left or right edge offset (by $0920 bit 6)
    LDA $08C0,X                 ; EEE4
    AND #$80                    ; EEE7
    CMP #$80                    ; EEE9
    LDA $0A80,X                 ; EEEB
    BCC LEEF3                   ; EEEE
    LDA $0A60,X                 ; EEF0
LEEF3:
    CLC                         ; EEF3
    ADC EVTYPosiL,X             ; EEF4
    STA $12                     ; EEF7
    LDA $0850,X                 ; EEF9
    ADC #$00                    ; EEFC
    STA $13                     ; EEFE
    LDA $08C0,X                 ; EF00
    AND #$40                    ; EF03
    CMP #$40                    ; EF05
    LDA $0A90,X                 ; EF07
    BCC LEF0F                   ; EF0A
    LDA $0A70,X                 ; EF0C
LEF0F:
    CLC                         ; EF0F
    ADC EVTXPosiL,X             ; EF10
    STA $14                     ; EF13
    LDA $0880,X                 ; EF15
    ADC #$00                    ; EF18
    STA $15                     ; EF1A
    RTS                         ; EF1C
SetProbeAtCornerBehind:
; probe Y at the top or bottom edge, probe X = object X - the other edge offset
    LDA $08C0,X                 ; EF1D
    AND #$80                    ; EF20
    CMP #$80                    ; EF22
    LDA $0A80,X                 ; EF24
    BCC LEF2C                   ; EF27
    LDA $0A60,X                 ; EF29
LEF2C:
    CLC                         ; EF2C
    ADC EVTYPosiL,X             ; EF2D
    STA $12                     ; EF30
    LDA $0850,X                 ; EF32
    ADC #$00                    ; EF35
    STA $13                     ; EF37
    LDA $08C0,X                 ; EF39
    AND #$40                    ; EF3C
    CMP #$40                    ; EF3E
    LDA $0A70,X                 ; EF40
    BCC LEF48                   ; EF43
    LDA $0A90,X                 ; EF45
LEF48:
    STA $0F                     ; EF48
    LDA EVTXPosiL,X             ; EF4A
    SEC                         ; EF4D
    SBC $0F                     ; EF4E
    STA $14                     ; EF50
    LDA $0880,X                 ; EF52
    SBC #$00                    ; EF55
    STA $15                     ; EF57
    RTS                         ; EF59
    LDA $08C0,X                 ; EF5A
    AND #$80                    ; EF5D
    CMP #$80                    ; EF5F
    LDA $0A60,X                 ; EF61
    BCC LEF69                   ; EF64
    LDA $0A80,X                 ; EF66
LEF69:
    STA $0F                     ; EF69
    LDA EVTYPosiL,X             ; EF6B
    SEC                         ; EF6E
    SBC $0F                     ; EF6F
    STA $12                     ; EF71
    LDA $0850,X                 ; EF73
    SBC #$00                    ; EF76
    STA $13                     ; EF78
    LDA $08C0,X                 ; EF7A
    AND #$40                    ; EF7D
    CMP #$40                    ; EF7F
    LDA $0A90,X                 ; EF81
    BCC LEF89                   ; EF84
    LDA $0A70,X                 ; EF86
LEF89:
    CLC                         ; EF89
    ADC EVTXPosiL,X             ; EF8A
    STA $14                     ; EF8D
    LDA $0880,X                 ; EF8F
    ADC #$00                    ; EF92
    STA $15                     ; EF94
    RTS                         ; EF96
    LDA $08C0,X                 ; EF97
    AND #$80                    ; EF9A
    CMP #$80                    ; EF9C
    LDA $0A60,X                 ; EF9E
    BCC LEFA6                   ; EFA1
    LDA $0A80,X                 ; EFA3
LEFA6:
    STA $0F                     ; EFA6
    LDA EVTYPosiL,X             ; EFA8
    SEC                         ; EFAB
    SBC $0F                     ; EFAC
    STA $12                     ; EFAE
    LDA $0850,X                 ; EFB0
    SBC #$00                    ; EFB3
    STA $13                     ; EFB5
    LDA $08C0,X                 ; EFB7
    AND #$40                    ; EFBA
    CMP #$40                    ; EFBC
    LDA $0A70,X                 ; EFBE
    BCC LEFC6                   ; EFC1
    LDA $0A90,X                 ; EFC3
LEFC6:
    STA $0F                     ; EFC6
    LDA EVTXPosiL,X             ; EFC8
    SEC                         ; EFCB
    SBC $0F                     ; EFCC
    STA $14                     ; EFCE
    LDA $0880,X                 ; EFD0
    SBC #$00                    ; EFD3
    STA $15                     ; EFD5
    RTS                         ; EFD7
GetCollisionAtPoint:
; same code as GetCollisionAtPoint in Leap: $0E = 0, the attribute at $12-$15 from the object in $0BE0,X (carry set) or else from the map
    .byte $A9,$00,$85,$0E,$20,$E5,$EF,$B0,$03,$20,$E3,$F0,$60
GetLinkedObjectTileAtProbe:
; object linked in $0DD0,X ($FF none, needs $0AB8 & $30): if the probe is inside its box, $0E = its cell from the table at ($0B60/$0B78), carry set
    LDA $0BE0,X                 ; EFE5
    CMP #$FF                    ; EFE8
    BNE LEFEE                   ; EFEA
    CLC                         ; EFEC
    RTS                         ; EFED
LEFEE:
    TAY                         ; EFEE
    LDA $09D0,Y                 ; EFEF
    AND #$30                    ; EFF2
    BNE LEFF8                   ; EFF4
    CLC                         ; EFF6
    RTS                         ; EFF7
LEFF8:
    LDA $08C0,Y                 ; EFF8
    AND #$80                    ; EFFB
    CMP #$80                    ; EFFD
    LDA $0BC0,Y                 ; EFFF
    BCC LF007                   ; F002
    LDA $0BA0,Y                 ; F004
LF007:
    CLC                         ; F007
    ADC EVTYPosiL,Y             ; F008
    CLC                         ; F00B
    SBC $13                     ; F00C
    BCS LF012                   ; F00E
    CLC                         ; F010
    RTS                         ; F011
LF012:
    LDA $08C0,Y                 ; F012
    AND #$80                    ; F015
    CMP #$80                    ; F017
    LDA $0BA0,Y                 ; F019
    BCC LF021                   ; F01C
    LDA $0BC0,Y                 ; F01E
LF021:
    EOR #$FF                    ; F021
    CLC                         ; F023
    ADC #$01                    ; F024
    CLC                         ; F026
    ADC EVTYPosiL,Y             ; F027
    SEC                         ; F02A
    SBC $13                     ; F02B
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
    LDA $08C0,Y                 ; F03B
    AND #$40                    ; F03E
    CMP #$40                    ; F040
    LDA $0BD0,Y                 ; F042
    BCC LF04A                   ; F045
    LDA $0BB0,Y                 ; F047
LF04A:
    CLC                         ; F04A
    ADC EVTXPosiL,Y             ; F04B
    CLC                         ; F04E
    SBC $12                     ; F04F
    BCS LF055                   ; F051
    CLC                         ; F053
    RTS                         ; F054
LF055:
    LDA $08C0,Y                 ; F055
    AND #$40                    ; F058
    CMP #$40                    ; F05A
    LDA $0BB0,Y                 ; F05C
    BCC LF064                   ; F05F
    LDA $0BC0,Y                 ; F061
LF064:
    EOR #$FF                    ; F064
    CLC                         ; F066
    ADC #$01                    ; F067
    CLC                         ; F069
    ADC EVTXPosiL,Y             ; F06A
    SEC                         ; F06D
    SBC $12                     ; F06E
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
    LDA $0BA0,Y                 ; F07E
    CLC                         ; F081
    ADC $0BC0,Y                 ; F082
    LSR A                       ; F085
    LSR A                       ; F086
    LSR A                       ; F087
    STA $0F                     ; F088
    LDA $08C0,Y                 ; F08A
    AND #$80                    ; F08D
    BEQ LF098                   ; F08F
    LDA $0F                     ; F091
    CLC                         ; F093
    SBC $07                     ; F094
    STA $07                     ; F096
LF098:
    LDA $0BB0,Y                 ; F098
    CLC                         ; F09B
    ADC $0BD0,Y                 ; F09C
    LSR A                       ; F09F
    LSR A                       ; F0A0
    LSR A                       ; F0A1
    STA $0E                     ; F0A2
    LDA $08C0,Y                 ; F0A4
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
    LDA $0A40,Y                 ; F0C9
    STA $04                     ; F0CC
    LDA $0A50,Y                 ; F0CE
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
    LDA $81                     ; F0E3
    STA Addr8000Bank            ; F0E5
    JSR MapRom8000              ; F0E7
    LDA $13                     ; F0EA
    STA $00                     ; F0EC
    LDA $6F                     ; F0EE
    STA $01                     ; F0F0
    JSR Multiply8x8             ; F0F2
    LDA $02                     ; F0F5
    CLC                         ; F0F7
    ADC $15                     ; F0F8
    ASL A                       ; F0FA
    TAY                         ; F0FB
    LDA ($78),Y                 ; F0FC
    STA $04                     ; F0FE
    INY                         ; F100
    LDA ($78),Y                 ; F101
    STA $05                     ; F103
    LDA $12                     ; F105
    AND #$F0                    ; F107
    STA $0F                     ; F109
    LDA $14                     ; F10B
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
    ADC $7C                     ; F128
    STA $04                     ; F12A
    LDA $05                     ; F12C
    ADC $7D                     ; F12E
    STA $05                     ; F130
    LDA $12                     ; F132
    AND #$08                    ; F134
    LSR A                       ; F136
    LSR A                       ; F137
    STA $0F                     ; F138
    LDA $14                     ; F13A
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
    .byte $A9,$00,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$63
    .byte $F1,$42,$F2,$4C,$F2,$4E,$F2,$69,$F2,$A9,$F8,$20,$29,$EE,$20,$D8
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D
    .byte $40,$08,$BD,$50,$08,$69,$FF,$9D,$50,$08,$20,$4E,$F2,$60,$A9,$F8
    .byte $20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$40
    .byte $08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69,$FF,$9D,$50,$08,$20
    .byte $69,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20,$42,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40
    .byte $08,$BD,$50,$08,$69,$00,$9D,$50,$08,$20,$4E,$F2,$60,$A9,$08,$20
    .byte $29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$40,$08
    .byte $18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69,$00,$9D,$50,$08,$20,$69
    .byte $F2,$60,$20,$E4,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04
    .byte $20,$42,$F2,$60,$20,$1D,$EF,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$04,$20,$42,$F2,$60,$18,$60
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
    STA $10                     ; F253
    LDA EVTYPosiL,X             ; F255
    AND #$F8                    ; F258
    STA $11                     ; F25A
    LDA $11                     ; F25C
    CLC                         ; F25E
    ADC #$07                    ; F25F
    SEC                         ; F261
    SBC $10                     ; F262
    STA EVTYPosiL,X             ; F264
    SEC                         ; F267
    RTS                         ; F268
    LDA EVTXPosiL,X             ; F269
    AND #$07                    ; F26C
    STA $10                     ; F26E
    LDA EVTYPosiL,X             ; F270
    AND #$F8                    ; F273
    STA $11                     ; F275
    LDA $11                     ; F277
    CLC                         ; F279
    ADC #$00                    ; F27A
    CLC                         ; F27C
    ADC $10                     ; F27D
    STA EVTYPosiL,X             ; F27F
    SEC                         ; F282
    RTS                         ; F283
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0B20,X                 ; F284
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
    LDA $08C0,X                 ; F2FA
    AND #$BF                    ; F2FD
    AND #$FD                    ; F2FF
    STA $08C0,X                 ; F301
    RTS                         ; F304
LF305:
    LDA EVTConvert,X            ; F305
    AND #$02                    ; F308
    BEQ LF31E                   ; F30A
    LDA EVTConvert,X            ; F30C
    AND #$FD                    ; F30F
    STA EVTConvert,X            ; F311
    LDA $08C0,X                 ; F314
    ORA #$40                    ; F317
    ORA #$02                    ; F319
    STA $08C0,X                 ; F31B
LF31E:
    RTS                         ; F31E
; library code that never runs (static decode, see tools/libcode.py)
    LDA $87                     ; F31F
    CMP #$80                    ; F321
    BNE LF342                   ; F323
    JSR StopObjectAtScreenEdge  ; F325
    LDA EVTConvert,X            ; F328
    AND #$40                    ; F32B
    BEQ LF342                   ; F32D
    JSR ClearStepYUnlessScrolling; F32F
    JSR ClearStepXUnlessScrolling; F332
    LDA $0AF0,X                 ; F335
    STA $7E                     ; F338
    LDA $0B20,X                 ; F33A
    STA $7F                     ; F33D
    JSR NudgeScrollSpeedsToObject; F33F
LF342:
    RTS                         ; F342
StopObjectAtScreenEdge:
; by the sign of the X step $0B20: bottom-right point (GetHitboxBottomRight) at $F8 or more, or bottom-left point below 8 -> UndoObjectMoveX and StopObjectX; it compares $12, the point's Y, not its X $14
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0B20,X                 ; F343
    CMP #$80                    ; F346
    BCS LF35A                   ; F348
    JSR SetProbeAtCornerAhead   ; F34A
    LDA $12                     ; F34D
    CMP #$F8                    ; F34F
    BCC LF359                   ; F351
    JSR UndoObjectMoveX         ; F353
    JSR StopObjectX             ; F356
LF359:
    RTS                         ; F359
LF35A:
    LDA $0B20,X                 ; F35A
    CMP #$80                    ; F35D
    BCC LF35A                   ; F35F
    JSR SetProbeAtCornerBehind  ; F361
    LDA $12                     ; F364
    CMP #$08                    ; F366
    BCS LF370                   ; F368
    JSR UndoObjectMoveX         ; F36A
    JSR StopObjectX             ; F36D
LF370:
    RTS                         ; F370
ClearStepYUnlessScrolling:
; Y step $0AF0,X kept only when the screen can scroll that way ($80 bit 2 down / bit 3 up) and the object is past Y $78; else cleared (its caller then uses it as the scroll speed $7E)
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0AF0,X                 ; F371
    CMP #$80                    ; F374
    BCS LF38B                   ; F376
    LDA $80                     ; F378
    AND #$04                    ; F37A
    BEQ LF385                   ; F37C
    LDA EVTYPosiL,X             ; F37E
    CMP #$78                    ; F381
    BCS LF38B                   ; F383
LF385:
    LDA #$00                    ; F385
    STA $0AF0,X                 ; F387
    RTS                         ; F38A
LF38B:
    LDA $0AF0,X                 ; F38B
    CMP #$80                    ; F38E
    BCC LF3A6                   ; F390
    LDA $80                     ; F392
    AND #$08                    ; F394
    BEQ LF3A1                   ; F396
    LDA EVTYPosiL,X             ; F398
    CMP #$78                    ; F39B
    BEQ LF3A6                   ; F39D
    BCC LF3A6                   ; F39F
LF3A1:
    LDA #$00                    ; F3A1
    STA $0AF0,X                 ; F3A3
LF3A6:
    RTS                         ; F3A6
ClearStepXUnlessScrolling:
; X step $0B20,X kept only when the screen can scroll that way ($80 bit 0 right / bit 1 left) and the object is past X $80; else cleared (its caller then uses it as the scroll speed $7F)
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0B20,X                 ; F3A7
    CMP #$80                    ; F3AA
    BCS LF3C1                   ; F3AC
    LDA $80                     ; F3AE
    AND #$01                    ; F3B0
    BEQ LF3BB                   ; F3B2
    LDA EVTXPosiL,X             ; F3B4
    CMP #$80                    ; F3B7
    BCS LF3C1                   ; F3B9
LF3BB:
    LDA #$00                    ; F3BB
    STA $0B20,X                 ; F3BD
    RTS                         ; F3C0
LF3C1:
    LDA $0B20,X                 ; F3C1
    CMP #$80                    ; F3C4
    BCC LF3DC                   ; F3C6
    LDA $80                     ; F3C8
    AND #$02                    ; F3CA
    BEQ LF3D7                   ; F3CC
    LDA EVTXPosiL,X             ; F3CE
    CMP #$80                    ; F3D1
    BEQ LF3DC                   ; F3D3
    BCC LF3DC                   ; F3D5
LF3D7:
    LDA #$00                    ; F3D7
    STA $0B20,X                 ; F3D9
LF3DC:
    RTS                         ; F3DC
NudgeScrollSpeedsToObject:
; scroll speeds $7E/$7F +1 or -1 while the object minus the speed is past Y $78 / X $80 and $80 allows that direction; the X increase tests $80 bit 2 (down) where bit 0 would be expected
; library code that never runs (static decode, see tools/libcode.py)
    LDA $80                     ; F3DD
    AND #$04                    ; F3DF
    BEQ LF3F6                   ; F3E1
    LDA EVTYPosiL,X             ; F3E3
    SEC                         ; F3E6
    SBC $7E                     ; F3E7
    CMP #$78                    ; F3E9
    BEQ LF3F6                   ; F3EB
    BCC LF3F6                   ; F3ED
    LDA $7E                     ; F3EF
    CLC                         ; F3F1
    ADC #$01                    ; F3F2
    STA $7E                     ; F3F4
LF3F6:
    LDA $80                     ; F3F6
    AND #$08                    ; F3F8
    BEQ LF40D                   ; F3FA
    LDA EVTYPosiL,X             ; F3FC
    SEC                         ; F3FF
    SBC $7E                     ; F400
    CMP #$78                    ; F402
    BCS LF40D                   ; F404
    LDA $7E                     ; F406
    SEC                         ; F408
    SBC #$01                    ; F409
    STA $7E                     ; F40B
LF40D:
    LDA $80                     ; F40D
    AND #$04                    ; F40F
    BEQ LF426                   ; F411
    LDA EVTXPosiL,X             ; F413
    SEC                         ; F416
    SBC $7F                     ; F417
    CMP #$80                    ; F419
    BEQ LF426                   ; F41B
    BCC LF426                   ; F41D
    LDA $7F                     ; F41F
    CLC                         ; F421
    ADC #$01                    ; F422
    STA $7F                     ; F424
LF426:
    LDA $80                     ; F426
    AND #$02                    ; F428
    BEQ LF43D                   ; F42A
    LDA EVTXPosiL,X             ; F42C
    SEC                         ; F42F
    SBC $7F                     ; F430
    CMP #$80                    ; F432
    BCS LF43D                   ; F434
    LDA $7F                     ; F436
    SEC                         ; F438
    SBC #$01                    ; F439
    STA $7F                     ; F43B
LF43D:
    RTS                         ; F43D
; library code that never runs (static decode, see tools/libcode.py)
    JSR StopObjectX             ; F43E
    LDA PadHeld                 ; F441
    AND #$01                    ; F443
    BEQ LF459                   ; F445
    LDA #$00                    ; F447
    STA $0940,X                 ; F449
    LDA #$01                    ; F44C
    STA $0950,X                 ; F44E
    LDA #$00                    ; F451
    STA $0960,X                 ; F453
    JSR ApplyObjectFacing       ; F456
LF459:
    RTS                         ; F459
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0920,X                 ; F45A
    AND #$80                    ; F45D
    BEQ LF48A                   ; F45F
    LDA EVTYPosiL,X             ; F461
    SEC                         ; F464
    SBC #$18                    ; F465
    CMP #$08                    ; F467
    BCS LF474                   ; F469
    LDA #$00                    ; F46B
    STA $0920,X                 ; F46D
    STA $0930,X                 ; F470
    RTS                         ; F473
LF474:
    LDA PadHeld                 ; F474
    AND #$80                    ; F476
    BNE LF482                   ; F478
    LDA #$00                    ; F47A
    STA $0920,X                 ; F47C
    STA $0930,X                 ; F47F
LF482:
    RTS                         ; F482
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF48A:
    LDA $0920,X                 ; F48A
    CMP #$07                    ; F48D
    BCC LF496                   ; F48F
    LDA #$00                    ; F491
    STA $0910,X                 ; F493
LF496:
    RTS                         ; F496
DrawObjects:
    LDA NMIFlag                 ; F497
    ORA #$20                    ; F499
    STA NMIFlag                 ; F49B
    LDX #$00                    ; F49D
    STX $16                     ; F49F
LF4A1:
    LDX $16                     ; F4A1
    LDA EVTConvert,X            ; F4A3
    AND #$C0                    ; F4A6
    BEQ LF4FB                   ; F4A8
    LDA $08B0,X                 ; F4AA
    CMP #$FF                    ; F4AD
    BEQ LF4FB                   ; F4AF
    LDA EVTSpeed,X              ; F4B1
    AND #$80                    ; F4B4
    BNE LF4D8                   ; F4B6
    LDA EVTYPosiL,X             ; F4B8
    SEC                         ; F4BB
    SBC $8C                     ; F4BC
    STA EVTDispY,X              ; F4BE
    LDA $0850,X                 ; F4C1
    SBC $8D                     ; F4C4
    BNE LF4FB                   ; F4C6
    LDA EVTXPosiL,X             ; F4C8
    SEC                         ; F4CB
    SBC $8E                     ; F4CC
    STA EVTDispX,X              ; F4CE
    LDA $0880,X                 ; F4D1
    SBC $8F                     ; F4D4
    BNE LF4FB                   ; F4D6
LF4D8:
    LDA EVTDispY,X              ; F4D8
    STA $0C06                   ; F4DB
    LDA EVTDispX,X              ; F4DE
    STA $0C08                   ; F4E1
    LDA $08C0,X                 ; F4E4
    STA $0C0B                   ; F4E7
    LDA $0AC0,X                 ; F4EA
    STA $0C10                   ; F4ED
    LDA $0AB0,X                 ; F4F0
    STA Addr8000Bank            ; F4F3
    JSR MapRom8000              ; F4F5
    JSR DrawObject              ; F4F8
LF4FB:
    LDX $16                     ; F4FB
    INX                         ; F4FD
    STX $16                     ; F4FE
    CPX #$10                    ; F500
    BNE LF4A1                   ; F502
    LDA NMIFlag                 ; F504
    AND #$DF                    ; F506
    STA NMIFlag                 ; F508
    RTS                         ; F50A
DrawObject:
    LDA $08B0,X                 ; F50B
    ASL A                       ; F50E
    TAY                         ; F50F
    LDA $8001,Y                 ; F510
    STA $04                     ; F513
    LDA $8002,Y                 ; F515
    STA $05                     ; F518
    BCC LF526                   ; F51A
    LDA $8101,Y                 ; F51C
    STA $04                     ; F51F
    LDA $8102,Y                 ; F521
    STA $05                     ; F524
LF526:
    LDA $09D0,X                 ; F526
    AND #$80                    ; F529
    BEQ LF53E                   ; F52B
    JSR SetObjectChrBanks       ; F52D
    JSR SetObjectPalettes       ; F530
    JSR SetObjectHitbox         ; F533
    LDA $09D0,X                 ; F536
    AND #$7F                    ; F539
    STA $09D0,X                 ; F53B
LF53E:
    JSR DrawObjectSprites       ; F53E
    RTS                         ; F541
SetObjectHitbox:
    LDY #$0A                    ; F542
    LDA ($04),Y                 ; F544
    STA $0A60,X                 ; F546
    INY                         ; F549
    LDA ($04),Y                 ; F54A
    STA $0A70,X                 ; F54C
    INY                         ; F54F
    LDA ($04),Y                 ; F550
    STA $0A80,X                 ; F552
    INY                         ; F555
    LDA ($04),Y                 ; F556
    STA $0A90,X                 ; F558
    INY                         ; F55B
    LDA ($04),Y                 ; F55C
    STA $0BA0,X                 ; F55E
    INY                         ; F561
    LDA ($04),Y                 ; F562
    STA $0BB0,X                 ; F564
    INY                         ; F567
    LDA ($04),Y                 ; F568
    STA $0BC0,X                 ; F56A
    INY                         ; F56D
    LDA ($04),Y                 ; F56E
    STA $0BD0,X                 ; F570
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
    .byte $69
; data region $36F5A2-$36F5A7 (code): code reachable from executed code but not decoded: CLC fall-through at $F5A0, reached by BEQ fall-through at $F59B
    .byte $02,$18,$65,$00,$85,$00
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
    LDA $0C10                   ; F5BC
    AND #$07                    ; F5BF
    STA $01                     ; F5C1
    LDA $0C10                   ; F5C3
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
    LDX $16                     ; F695
    RTS                         ; F697
DrawObjectSprites:
    LDY #$13                    ; F698
    LDA ($04),Y                 ; F69A
    STA $06                     ; F69C
    INY                         ; F69E
LF69F:
    LDX $38                     ; F69F
    LDA ($04),Y                 ; F6A1
    CLC                         ; F6A3
    ADC $0C06                   ; F6A4
    STA OAMBuffer,X             ; F6A7
    INY                         ; F6AA
    LDA ($04),Y                 ; F6AB
    CLC                         ; F6AD
    ADC $0C08                   ; F6AE
    STA $0203,X                 ; F6B1
    INY                         ; F6B4
    LDA $0C10                   ; F6B5
    AND #$F0                    ; F6B8
    CLC                         ; F6BA
    ADC ($04),Y                 ; F6BB
    STA $0201,X                 ; F6BD
    INY                         ; F6C0
    LDA $0C0B                   ; F6C1
    AND #$21                    ; F6C4
    EOR ($04),Y                 ; F6C6
    STA $0202,X                 ; F6C8
    INY                         ; F6CB
    LDA $0C08                   ; F6CC
    SEC                         ; F6CF
    SBC $0203,X                 ; F6D0
    BCS LF6D7                   ; F6D3
    EOR #$FF                    ; F6D5
LF6D7:
    CMP #$80                    ; F6D7
    BCC LF6E0                   ; F6D9
    LDA #$F4                    ; F6DB
    STA OAMBuffer,X             ; F6DD
LF6E0:
    LDA $38                     ; F6E0
    CLC                         ; F6E2
    ADC #$C4                    ; F6E3
    STA $38                     ; F6E5
    DEC $06                     ; F6E7
    BNE LF69F                   ; F6E9
    RTS                         ; F6EB
ClrACTFun:
    LDA #$F8                    ; F6EC
    STA OAMBuffer               ; F6EE
    STA $0204                   ; F6F1
    STA $0208                   ; F6F4
    STA $020C                   ; F6F7
    STA $0210                   ; F6FA
    STA $0214                   ; F6FD
    STA $0218                   ; F700
    STA $021C                   ; F703
    STA $0220                   ; F706
    STA $0224                   ; F709
    STA $0228                   ; F70C
    STA $022C                   ; F70F
    STA $0230                   ; F712
    STA $0234                   ; F715
    STA $0238                   ; F718
    STA $023C                   ; F71B
    STA $0240                   ; F71E
    STA $0244                   ; F721
    STA $0248                   ; F724
    STA $024C                   ; F727
    STA $0250                   ; F72A
    STA $0254                   ; F72D
    STA $0258                   ; F730
    STA $025C                   ; F733
    STA $0260                   ; F736
    STA $0264                   ; F739
    STA $0268                   ; F73C
    STA $026C                   ; F73F
    STA $0270                   ; F742
    STA $0274                   ; F745
    STA $0278                   ; F748
    STA $027C                   ; F74B
    STA $0280                   ; F74E
    STA $0284                   ; F751
    STA $0288                   ; F754
    STA $028C                   ; F757
    STA $0290                   ; F75A
    STA $0294                   ; F75D
    STA $0298                   ; F760
    STA $029C                   ; F763
    STA $02A0                   ; F766
    STA $02A4                   ; F769
    STA $02A8                   ; F76C
    STA $02AC                   ; F76F
    STA $02B0                   ; F772
    STA $02B4                   ; F775
    STA $02B8                   ; F778
    STA $02BC                   ; F77B
    STA $02C0                   ; F77E
    STA $02C4                   ; F781
    STA $02C8                   ; F784
    STA $02CC                   ; F787
    STA $02D0                   ; F78A
    STA $02D4                   ; F78D
    STA $02D8                   ; F790
    STA $02DC                   ; F793
    STA $02E0                   ; F796
    STA $02E4                   ; F799
    STA $02E8                   ; F79C
    STA $02EC                   ; F79F
    STA $02F0                   ; F7A2
    STA $02F4                   ; F7A5
    STA $02F8                   ; F7A8
    STA $02FC                   ; F7AB
    LDA $38                     ; F7AE
    CLC                         ; F7B0
    ADC #$4C                    ; F7B1
    STA $38                     ; F7B3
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
    .byte $A0,$30,$A2,$0C,$20,$FF,$F7,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F7FF
    STA $0410,X                 ; F801
    INY                         ; F804
    LDA ($04),Y                 ; F805
    STA $0411,X                 ; F807
    INY                         ; F80A
    LDA ($04),Y                 ; F80B
    STA $0412,X                 ; F80D
    INY                         ; F810
    LDA ($04),Y                 ; F811
    STA $0413,X                 ; F813
    INY                         ; F816
    LDA ($04),Y                 ; F817
    STA $0430,X                 ; F819
    INY                         ; F81C
    LDA ($04),Y                 ; F81D
    STA $0431,X                 ; F81F
    INY                         ; F822
    LDA ($04),Y                 ; F823
    STA $0432,X                 ; F825
    INY                         ; F828
    LDA ($04),Y                 ; F829
    STA $0433,X                 ; F82B
    INY                         ; F82E
    LDA ($04),Y                 ; F82F
    STA $0450,X                 ; F831
    INY                         ; F834
    LDA ($04),Y                 ; F835
    STA $0451,X                 ; F837
    INY                         ; F83A
    LDA ($04),Y                 ; F83B
    STA $0452,X                 ; F83D
    INY                         ; F840
    LDA ($04),Y                 ; F841
    STA $0453,X                 ; F843
    INY                         ; F846
    LDA ($04),Y                 ; F847
    STA $0470,X                 ; F849
    INY                         ; F84C
    LDA ($04),Y                 ; F84D
    STA $0471,X                 ; F84F
    INY                         ; F852
    LDA ($04),Y                 ; F853
    STA $0472,X                 ; F855
    INY                         ; F858
    LDA ($04),Y                 ; F859
    STA $0473,X                 ; F85B
    LDA PaletteBuffer,X         ; F85E
    STA $0410,X                 ; F861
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
    STA $0500,X                 ; F8CD
    STA $0600,X                 ; F8D0
    STA $0700,X                 ; F8D3
    INX                         ; F8D6
    BNE LF8C2                   ; F8D7
    LDA $01FD                   ; F8D9
    STA Reg2018_Shadow          ; F8DC
    LDA $01FE                   ; F8DE
    STA LaunchChrBase           ; F8E1
    LDA $01FF                   ; F8E3
    STA LaunchSubGame           ; F8E6
    LDA #$00                    ; F8E8
    STA SND_CHN                 ; F8EA
    LDA #<NMIAPPFun             ; F8ED
    STA NMIFunPtr               ; F8EF
    LDA #>NMIAPPFun             ; F8F1
    STA $3D                     ; F8F3
    LDA #<LFA99                 ; F8F5
    STA IRQFunPtr               ; F8F7
    LDA #>LFA99                 ; F8F9
    STA $3B                     ; F8FB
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
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA0C
    LDA #$00                    ; FA0F
    STA $29                     ; FA11
    STA $2A                     ; FA13
    STA $2B                     ; FA15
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
    LDA $27                     ; FA35
    ADC #$00                    ; FA37
    STA $27                     ; FA39
    LDA $28                     ; FA3B
    ADC #$00                    ; FA3D
    STA $28                     ; FA3F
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
    LDA $1C                     ; FAA3
    STA PPUADDR                 ; FAA5
    LDA $1D                     ; FAA8
    STA PPUADDR                 ; FAAA
    LDA $22                     ; FAAD
    STA PPUSCROLL               ; FAAF
    LDA $23                     ; FAB2
    STA PPUSCROLL               ; FAB4
    LDA $20                     ; FAB7
    STA PPUCTRL                 ; FAB9
    LDA $21                     ; FABC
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
    STA $0100,X                 ; FB27
    INX                         ; FB2A
    TXA                         ; FB2B
    CLC                         ; FB2C
    ADC #$36                    ; FB2D
    CMP #$62                    ; FB2F
    BNE LFB24                   ; FB31
    JMP $0100                   ; FB33
LFB36:
; data region $36FB36-$36FB61 (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $FB22 (X = 0 to $2B, LDA $FB36,X) and run there by JMP $0100
    .incbin "baserom.bin", $36FB36, $04C4   ; never accessed in recorded play
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
