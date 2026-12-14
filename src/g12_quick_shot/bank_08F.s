; Quick Shot -- bank $08F, file $11E000-$11FFFF, CPU $E000-$FFFF
; code 3958 bytes, CPU data 87, graphics 0, untouched 5237
.segment "BANK_08F"

    .byte $1E,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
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
UploadMapColumn:
; NMI: when $87 bit 5 is set (never seen), clears it and copies 30 bytes from the stack page to PPU address $8A/$8B with the +32 increment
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
; data region $11E2FB-$11E369 (code): code that decoded code at $E2FA (bank 08F) branches, falls or calls into; not decoded by disasm.py
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$A6,$39,$9A,$60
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
    .incbin "baserom.bin", $11E481, $0466   ; 0% read by CPU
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
    JSR SpawnPauseMessage       ; E8F6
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
    LDA $0987,X                 ; E93E
    AND #$80                    ; E941
    BEQ LE93D                   ; E943
    LDA EVTType,X               ; E945
    ASL A                       ; E948
    TAY                         ; E949
    LDA B081_A001,Y             ; E94A
    STA $02                     ; E94D
    LDA B081_A001+1,Y           ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    LDA B081_A0FF+2,Y           ; E956
    STA $02                     ; E959
    LDA B081_A102,Y             ; E95B
    STA $03                     ; E95E
LE960:
    LDA $0822,X                 ; E960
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
    LDA $0822,X                 ; E97E
    AND #$0F                    ; E981
    ASL A                       ; E983
    TAY                         ; E984
    LDA ($04),Y                 ; E985
    STA $02                     ; E987
    INY                         ; E989
    LDA ($04),Y                 ; E98A
    STA $03                     ; E98C
    LDA $0811,X                 ; E98E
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
    STA $0A42,X                 ; E9A9
    INY                         ; E9AC
    LDA ($04),Y                 ; E9AD
    STA $0A53,X                 ; E9AF
    INY                         ; E9B2
    LDA ($04),Y                 ; E9B3
    STA $08EE,X                 ; E9B5
    INY                         ; E9B8
    LDA ($04),Y                 ; E9B9
    STA $0910,X                 ; E9BB
    INY                         ; E9BE
    LDA $0987,X                 ; E9BF
    AND #$20                    ; E9C2
    BNE LE9DD                   ; E9C4
    LDA #$00                    ; E9C6
    STA $0B74,X                 ; E9C8
    STA $0B85,X                 ; E9CB
    STA $0B96,X                 ; E9CE
    STA $0BA7,X                 ; E9D1
    STA $0BB8,X                 ; E9D4
    STA $0BC9,X                 ; E9D7
    JSR SetObjectSpeed          ; E9DA
LE9DD:
    LDA $0987,X                 ; E9DD
    AND #$10                    ; E9E0
    BNE LE9EE                   ; E9E2
    LDA #$00                    ; E9E4
    STA $08DD,X                 ; E9E6
    LDA #$00                    ; E9E9
    STA $08FF,X                 ; E9EB
LE9EE:
    LDA $04                     ; E9EE
    CLC                         ; E9F0
    ADC #$08                    ; E9F1
    STA $0A20,X                 ; E9F3
    LDA $05                     ; E9F6
    ADC #$00                    ; E9F8
    STA $0A31,X                 ; E9FA
    LDA #$40                    ; E9FD
    STA $0987,X                 ; E9FF
    LDA #$FF                    ; EA02
    STA $08BB,X                 ; EA04
    RTS                         ; EA07
EVTRunFun:
; jumps to the handler of object X ($0A42/$0A53)
    LDA $0A42,X                 ; EA08
    STA $04                     ; EA0B
    LDA $0A53,X                 ; EA0D
    STA $05                     ; EA10
    JMP ($0004)                 ; EA12
    .byte $60
ClearObject:
    LDA #$FF                    ; EA16
    STA EVTType,X               ; EA18
    LDA #$FF                    ; EA1B
    STA $0C1E,X                 ; EA1D
    LDA #$FF                    ; EA20
    STA $08BB,X                 ; EA22
    LDA #$00                    ; EA25
    STA $09ED,X                 ; EA27
    LDA #$00                    ; EA2A
    STA $09FE,X                 ; EA2C
    LDA #$00                    ; EA2F
    STA $09A9,X                 ; EA31
    LDA #$00                    ; EA34
    STA $0822,X                 ; EA36
    LDA #$00                    ; EA39
    STA $0A86,X                 ; EA3B
    LDA #$00                    ; EA3E
    STA $0A97,X                 ; EA40
    LDA #$00                    ; EA43
    STA $0AA8,X                 ; EA45
    LDA #$00                    ; EA48
    STA $0AB9,X                 ; EA4A
    LDA #$00                    ; EA4D
    STA $0987,X                 ; EA4F
    RTS                         ; EA52
EVTActFun:
    LDA $0A20,X                 ; EA53
    STA $04                     ; EA56
    LDA $0A31,X                 ; EA58
    STA $05                     ; EA5B
    LDA $08FF,X                 ; EA5D
    TAY                         ; EA60
    LDA ($04),Y                 ; EA61
    CMP $08BB,X                 ; EA63
    BEQ LEA8F                   ; EA66
    LDA $0AEC,X                 ; EA68
    AND #$08                    ; EA6B
    BEQ LEA76                   ; EA6D
    LDA $08BB,X                 ; EA6F
    CMP #$FF                    ; EA72
    BNE LEA8A                   ; EA74
LEA76:
    LDA NMIFlag                 ; EA76
    AND #$08                    ; EA78
    BNE LEA8F                   ; EA7A
    LDA NMIFlag                 ; EA7C
    ORA #$08                    ; EA7E
    STA NMIFlag                 ; EA80
    LDA $09ED,X                 ; EA82
    ORA #$80                    ; EA85
    STA $09ED,X                 ; EA87
LEA8A:
    LDA ($04),Y                 ; EA8A
    STA $08BB,X                 ; EA8C
LEA8F:
    LDA $0987,X                 ; EA8F
    AND #$10                    ; EA92
    BNE LEAB6                   ; EA94
    LDA $08DD,X                 ; EA96
    CLC                         ; EA99
    ADC #$01                    ; EA9A
    CMP $08EE,X                 ; EA9C
    BCC LEAB3                   ; EA9F
    LDA $08FF,X                 ; EAA1
    CLC                         ; EAA4
    ADC #$01                    ; EAA5
    CMP $0910,X                 ; EAA7
    BCC LEAAE                   ; EAAA
    LDA #$00                    ; EAAC
LEAAE:
    STA $08FF,X                 ; EAAE
    LDA #$00                    ; EAB1
LEAB3:
    STA $08DD,X                 ; EAB3
LEAB6:
    RTS                         ; EAB6
EVTPosiFun:
    LDA $0987,X                 ; EAB7
    AND #$20                    ; EABA
    BNE LEACD                   ; EABC
    LDA $09A9,X                 ; EABE
    AND #$7F                    ; EAC1
    AND FrameCounter            ; EAC3
    BNE LEACD                   ; EAC5
    JSR MoveObjectY             ; EAC7
    JSR MoveObjectX             ; EACA
LEACD:
    RTS                         ; EACD
MoveObjectY:
    LDA $08CC,X                 ; EACE
    AND #$10                    ; EAD1
    BNE LEB3B                   ; EAD3
    LDA $0B74,X                 ; EAD5
    CLC                         ; EAD8
    ADC $0921,X                 ; EAD9
    STA $0921,X                 ; EADC
    LDA $0932,X                 ; EADF
    ADC $0B85,X                 ; EAE2
    STA $0932,X                 ; EAE5
    LDA $0943,X                 ; EAE8
    ADC $0B96,X                 ; EAEB
    STA $0943,X                 ; EAEE
    LDA $0833,X                 ; EAF1
    CLC                         ; EAF4
    ADC $0921,X                 ; EAF5
    STA $0833,X                 ; EAF8
    LDA $0932,X                 ; EAFB
    ADC #$00                    ; EAFE
    STA $0B1F,X                 ; EB00
    LDA $0943,X                 ; EB03
    ADC #$00                    ; EB06
    STA $0B30,X                 ; EB08
    LDA $08CC,X                 ; EB0B
    AND #$04                    ; EB0E
    BEQ LEB27                   ; EB10
    LDA $0B1F,X                 ; EB12
    EOR #$FF                    ; EB15
    CLC                         ; EB17
    ADC #$01                    ; EB18
    STA $0B1F,X                 ; EB1A
    LDA $0B30,X                 ; EB1D
    EOR #$FF                    ; EB20
    ADC #$00                    ; EB22
    STA $0B30,X                 ; EB24
LEB27:
    LDA $0844,X                 ; EB27
    CLC                         ; EB2A
    ADC $0B1F,X                 ; EB2B
    STA $0844,X                 ; EB2E
    LDA $0855,X                 ; EB31
    ADC $0B30,X                 ; EB34
    STA $0855,X                 ; EB37
    RTS                         ; EB3A
LEB3B:
    LDA $0833,X                 ; EB3B
    CLC                         ; EB3E
    ADC $0921,X                 ; EB3F
    STA $0833,X                 ; EB42
    LDA $0932,X                 ; EB45
    ADC #$00                    ; EB48
    STA $0B1F,X                 ; EB4A
    STA $0932,X                 ; EB4D
    LDA $0943,X                 ; EB50
    ADC #$00                    ; EB53
    STA $0B30,X                 ; EB55
    STA $0943,X                 ; EB58
    LDA $08CC,X                 ; EB5B
    AND #$04                    ; EB5E
    BEQ LEB77                   ; EB60
    LDA $0B1F,X                 ; EB62
    EOR #$FF                    ; EB65
    CLC                         ; EB67
    ADC #$01                    ; EB68
    STA $0B1F,X                 ; EB6A
    LDA $0B30,X                 ; EB6D
    EOR #$FF                    ; EB70
    ADC #$00                    ; EB72
    STA $0B30,X                 ; EB74
LEB77:
    LDA $0844,X                 ; EB77
    CLC                         ; EB7A
    ADC $0B1F,X                 ; EB7B
    STA $0844,X                 ; EB7E
    LDA $0855,X                 ; EB81
    ADC $0B30,X                 ; EB84
    STA $0855,X                 ; EB87
    RTS                         ; EB8A
MoveObjectX:
    LDA $08CC,X                 ; EB8B
    AND #$08                    ; EB8E
    BNE LEBF8                   ; EB90
    LDA $0BA7,X                 ; EB92
    CLC                         ; EB95
    ADC $0954,X                 ; EB96
    STA $0954,X                 ; EB99
    LDA $0965,X                 ; EB9C
    ADC $0BB8,X                 ; EB9F
    STA $0965,X                 ; EBA2
    LDA $0976,X                 ; EBA5
    ADC $0BC9,X                 ; EBA8
    STA $0976,X                 ; EBAB
    LDA $0866,X                 ; EBAE
    CLC                         ; EBB1
    ADC $0954,X                 ; EBB2
    STA $0866,X                 ; EBB5
    LDA $0965,X                 ; EBB8
    ADC #$00                    ; EBBB
    STA $0B52,X                 ; EBBD
    LDA $0976,X                 ; EBC0
    ADC #$00                    ; EBC3
    STA $0B63,X                 ; EBC5
    LDA $08CC,X                 ; EBC8
    AND #$02                    ; EBCB
    BEQ LEBE4                   ; EBCD
    LDA $0B52,X                 ; EBCF
    EOR #$FF                    ; EBD2
    CLC                         ; EBD4
    ADC #$01                    ; EBD5
    STA $0B52,X                 ; EBD7
    LDA $0B63,X                 ; EBDA
    EOR #$FF                    ; EBDD
    ADC #$00                    ; EBDF
    STA $0B63,X                 ; EBE1
LEBE4:
    LDA $0877,X                 ; EBE4
    CLC                         ; EBE7
    ADC $0B52,X                 ; EBE8
    STA $0877,X                 ; EBEB
    LDA $0888,X                 ; EBEE
    ADC $0B63,X                 ; EBF1
    STA $0888,X                 ; EBF4
    RTS                         ; EBF7
LEBF8:
    LDA $0866,X                 ; EBF8
    CLC                         ; EBFB
    ADC $0954,X                 ; EBFC
    STA $0866,X                 ; EBFF
    LDA $0965,X                 ; EC02
    ADC #$00                    ; EC05
    STA $0B52,X                 ; EC07
    STA $0965,X                 ; EC0A
    LDA $0976,X                 ; EC0D
    ADC #$00                    ; EC10
    STA $0B63,X                 ; EC12
    STA $0976,X                 ; EC15
    LDA $08CC,X                 ; EC18
    AND #$02                    ; EC1B
    BEQ LEC34                   ; EC1D
    LDA $0B52,X                 ; EC1F
    EOR #$FF                    ; EC22
    CLC                         ; EC24
    ADC #$01                    ; EC25
    STA $0B52,X                 ; EC27
    LDA $0B63,X                 ; EC2A
    EOR #$FF                    ; EC2D
    ADC #$00                    ; EC2F
    STA $0B63,X                 ; EC31
LEC34:
    LDA $0877,X                 ; EC34
    CLC                         ; EC37
    ADC $0B52,X                 ; EC38
    STA $0877,X                 ; EC3B
    LDA $0888,X                 ; EC3E
    ADC $0B63,X                 ; EC41
    STA $0888,X                 ; EC44
    RTS                         ; EC47
    .byte $A9,$00,$9D,$74,$0B,$9D,$85,$0B,$9D,$96,$0B,$60,$A9,$00,$9D,$A7
    .byte $0B,$9D,$B8,$0B,$9D,$C9,$0B,$60,$20,$48,$EC,$20,$48,$EC,$60,$A9
    .byte $00,$9D,$21,$09,$9D,$32,$09,$9D,$43,$09,$60,$A9,$00,$9D,$54,$09
    .byte $9D,$65,$09,$9D,$76,$09,$60,$20,$67,$EC,$20,$67,$EC,$60,$BD,$44
    .byte $08,$38,$FD,$1F,$0B,$9D,$44,$08,$60,$BD,$77,$08,$38,$FD,$52,$0B
    .byte $9D,$77,$08,$60,$20,$86,$EC,$20,$91,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; ECA3
    STA $0943,X                 ; ECA5
    LDA ($04),Y                 ; ECA8
    STA $0921,X                 ; ECAA
    INY                         ; ECAD
    LDA ($04),Y                 ; ECAE
    STA $0932,X                 ; ECB0
    BPL LECBA                   ; ECB3
    LDA #$FF                    ; ECB5
    STA $0943,X                 ; ECB7
LECBA:
    INY                         ; ECBA
    LDA #$00                    ; ECBB
    STA $0976,X                 ; ECBD
    LDA ($04),Y                 ; ECC0
    STA $0954,X                 ; ECC2
    INY                         ; ECC5
    LDA ($04),Y                 ; ECC6
    STA $0965,X                 ; ECC8
    BPL LECD2                   ; ECCB
    LDA #$FF                    ; ECCD
    STA $0976,X                 ; ECCF
LECD2:
    INY                         ; ECD2
    RTS                         ; ECD3
ClearAllObjects:
; ClearObject for the 17 slots, ClrACTFun, all sprites' tile = $FF
    LDX #$00                    ; ECD4
LECD6:
    JSR ClearObject             ; ECD6
    INX                         ; ECD9
    CPX #$11                    ; ECDA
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
SpawnObjectSlots1to2:
    LDA #$01                    ; ED19
    STA $06                     ; ED1B
    LDA #$03                    ; ED1D
    STA $07                     ; ED1F
    JSR SpawnObject             ; ED21
    RTS                         ; ED24
SpawnObjectSlots3to4:
    LDA #$03                    ; ED25
    STA $06                     ; ED27
    LDA #$05                    ; ED29
    STA $07                     ; ED2B
    JSR SpawnObject             ; ED2D
    RTS                         ; ED30
SpawnObjectSlots5to7:
    LDA #$05                    ; ED31
    STA $06                     ; ED33
    LDA #$08                    ; ED35
    STA $07                     ; ED37
    JSR SpawnObject             ; ED39
    RTS                         ; ED3C
SpawnObjectSlots8to15:
    LDA #$08                    ; ED3D
    STA $06                     ; ED3F
    LDA #$10                    ; ED41
    STA $07                     ; ED43
    JSR SpawnObject             ; ED45
    RTS                         ; ED48
SpawnObjectSlot16:
    LDA #$10                    ; ED49
    STA $06                     ; ED4B
    LDA #$11                    ; ED4D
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
    STA $0811,X                 ; ED7A
    INY                         ; ED7D
    LDA ($04),Y                 ; ED7E
    STA $0822,X                 ; ED80
    INY                         ; ED83
    LDA ($04),Y                 ; ED84
    STA $09BA,X                 ; ED86
    INY                         ; ED89
    LDA ($04),Y                 ; ED8A
    STA $0844,X                 ; ED8C
    INY                         ; ED8F
    LDA ($04),Y                 ; ED90
    STA $0855,X                 ; ED92
    INY                         ; ED95
    LDA ($04),Y                 ; ED96
    STA $0877,X                 ; ED98
    INY                         ; ED9B
    LDA ($04),Y                 ; ED9C
    STA $0888,X                 ; ED9E
    INY                         ; EDA1
    LDA ($04),Y                 ; EDA2
    STA $09ED,X                 ; EDA4
    INY                         ; EDA7
    LDA ($04),Y                 ; EDA8
    STA $08CC,X                 ; EDAA
    INY                         ; EDAD
    LDA ($04),Y                 ; EDAE
    STA $09CB,X                 ; EDB0
    INY                         ; EDB3
    LDA ($04),Y                 ; EDB4
    STA $09DC,X                 ; EDB6
    INY                         ; EDB9
    LDA ($04),Y                 ; EDBA
    STA $0ACA,X                 ; EDBC
    INY                         ; EDBF
    LDA ($04),Y                 ; EDC0
    STA $0ADB,X                 ; EDC2
    INY                         ; EDC5
    LDA ($04),Y                 ; EDC6
    AND #$F0                    ; EDC8
    ASL A                       ; EDCA
    STA $0AEC,X                 ; EDCB
    LDA ($04),Y                 ; EDCE
    AND #$08                    ; EDD0
    ORA $0AEC,X                 ; EDD2
    ORA #$01                    ; EDD5
    STA $0AEC,X                 ; EDD7
    INY                         ; EDDA
    LDA ($04),Y                 ; EDDB
    STA $0AFD,X                 ; EDDD
    LDA $16                     ; EDE0
    STA $0998,X                 ; EDE2
    LDA #$80                    ; EDE5
    STA $0987,X                 ; EDE7
    RTS                         ; EDEA
CheckAnimationEnding:
; Z set when object X is on the last step of its animation ($08FF + 1 = $0910) and on the last tick ($08DD + 1 = $08EE)
    LDA $08FF,X                 ; EDEB
    CLC                         ; EDEE
    ADC #$01                    ; EDEF
    CMP $0910,X                 ; EDF1
    BNE LEDFF                   ; EDF4
    LDA $08DD,X                 ; EDF6
    CLC                         ; EDF9
    ADC #$01                    ; EDFA
    CMP $08EE,X                 ; EDFC
LEDFF:
    RTS                         ; EDFF
    .byte $BD,$21,$09,$1D,$32,$09,$1D,$43,$09,$1D,$54,$09,$1D,$65,$09,$1D
    .byte $76,$09,$60
EmptyRoutineEE13:
; RTS only; called with ($04) = an object record before each spawn (as EmptyRoutineEE17 in Leap)
    RTS                         ; EE13
    .byte $BD,$44,$08,$85,$12,$BD,$55,$08,$85,$13,$BD,$77,$08,$85,$14,$BD
    .byte $88,$08,$85,$15,$60,$85,$0F,$29,$80,$F0,$02,$A9,$FF,$85,$0E,$BD
    .byte $CC,$08,$29,$80,$C9,$80,$BD,$A8,$0A,$90,$03,$BD,$86,$0A,$18,$7D
    .byte $44,$08,$85,$12,$BD,$55,$08,$69,$00,$85,$13,$A5,$12,$18,$65,$0F
    .byte $85,$12,$A5,$13,$65,$0E,$85,$13,$BD,$77,$08,$85,$14,$BD,$88,$08
    .byte $85,$15,$60,$BD,$CC,$08,$29,$80,$C9,$80,$BD,$86,$0A,$90,$03,$BD
    .byte $A8,$0A,$85,$0F,$BD,$44,$08,$38,$E5,$0F,$85,$12,$BD,$55,$08,$E9
    .byte $00,$85,$13,$BD,$77,$08,$85,$14,$BD,$88,$08,$85,$15
    RTS                         ; EE91
    .byte $BD,$44,$08,$85,$12,$BD,$55,$08,$85,$13,$BD,$CC,$08,$29,$40,$C9
    .byte $40,$BD,$B9,$0A,$90,$03,$BD,$97,$0A,$18,$7D,$77,$08,$85,$14,$BD
    .byte $88,$08,$69,$00,$85,$15
    RTS                         ; EEB8
    .byte $BD,$44,$08,$85,$12,$BD,$55,$08,$85,$13,$BD,$CC,$08,$29,$40,$C9
    .byte $40,$BD,$97,$0A,$90,$03,$BD,$B9,$0A,$85,$0F,$BD,$77,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$88,$08,$E9,$00,$85,$15,$60,$BD,$CC,$08,$29,$80
    .byte $C9,$80,$BD,$A8,$0A,$90,$03,$BD,$86,$0A,$18,$7D,$44,$08,$85,$12
    .byte $BD,$55,$08,$69,$00,$85,$13,$BD,$CC,$08,$29,$40,$C9,$40,$BD,$B9
    .byte $0A,$90,$03,$BD,$97,$0A,$18,$7D,$77,$08,$85,$14,$BD,$88,$08,$69
    .byte $00,$85,$15,$60,$BD,$CC,$08,$29,$80,$C9,$80,$BD,$A8,$0A,$90,$03
    .byte $BD,$86,$0A,$18,$7D,$44,$08,$85,$12,$BD,$55,$08,$69,$00,$85,$13
    .byte $BD,$CC,$08,$29,$40,$C9,$40,$BD,$97,$0A,$90,$03,$BD,$B9,$0A,$85
    .byte $0F,$BD,$77,$08,$38,$E5,$0F,$85,$14,$BD,$88,$08,$E9,$00,$85,$15
    .byte $60,$BD,$CC,$08,$29,$80,$C9,$80,$BD,$86,$0A,$90,$03,$BD,$A8,$0A
    .byte $85,$0F,$BD,$44,$08,$38,$E5,$0F,$85,$12,$BD,$55,$08,$E9,$00,$85
    .byte $13,$BD,$CC,$08,$29,$40,$C9,$40,$BD,$B9,$0A,$90,$03,$BD,$97,$0A
    .byte $18,$7D,$77,$08,$85,$14,$BD,$88,$08,$69,$00,$85,$15,$60,$BD,$CC
    .byte $08,$29,$80,$C9,$80,$BD,$86,$0A,$90,$03,$BD,$A8,$0A,$85,$0F,$BD
    .byte $44,$08,$38,$E5,$0F,$85,$12,$BD,$55,$08,$E9,$00,$85,$13,$BD,$CC
    .byte $08,$29,$40,$C9,$40,$BD,$97,$0A,$90,$03,$BD,$B9,$0A,$85,$0F,$BD
    .byte $77,$08,$38,$E5,$0F,$85,$14,$BD,$88,$08,$E9,$00,$85,$15,$60,$A9
    .byte $00,$85,$0E,$20,$E5,$EF,$B0,$03,$20,$E3,$F0,$60,$BD,$1E,$0C,$C9
    .byte $FF,$D0,$02,$18,$60,$A8,$B9,$ED,$09,$29,$30,$D0,$02,$18,$60,$B9
    .byte $CC,$08,$29,$80,$C9,$80,$B9,$FC,$0B,$90,$03,$B9,$DA,$0B,$18,$79
    .byte $44,$08,$18,$E5,$13,$B0,$02,$18,$60,$B9,$CC,$08,$29,$80,$C9,$80
    .byte $B9,$DA,$0B,$90,$03,$B9,$FC,$0B,$49,$FF,$18,$69,$01,$18,$79,$44
    .byte $08,$38,$E5,$13,$90,$02,$18,$60,$49,$FF,$18,$69,$01,$4A,$4A,$4A
    .byte $85,$07,$B9,$CC,$08,$29,$40,$C9,$40,$B9,$0D,$0C,$90,$03,$B9,$EB
    .byte $0B,$18,$79,$77,$08,$18,$E5,$12,$B0,$02,$18,$60,$B9,$CC,$08,$29
    .byte $40,$C9,$40,$B9,$EB,$0B,$90,$03,$B9,$FC,$0B,$49,$FF,$18,$69,$01
    .byte $18,$79,$77,$08,$38,$E5,$12,$90,$02,$18,$60,$49,$FF,$18,$69,$01
    .byte $4A,$4A,$4A,$85,$06,$B9,$DA,$0B,$18,$79,$FC,$0B,$4A,$4A,$4A,$85
    .byte $0F,$B9,$CC,$08,$29,$80,$F0,$07,$A5,$0F,$18,$E5,$07,$85,$07,$B9
    .byte $EB,$0B,$18,$79,$0D,$0C,$4A,$4A,$4A,$85,$0E,$B9,$CC,$08,$29,$40
    .byte $F0,$07,$A5,$0E,$18,$E5,$06,$85,$06,$A5,$07,$F0,$0B,$A5,$06,$18
    .byte $65,$0E,$85,$06,$C6,$07,$D0,$F1,$B9,$CA,$0A,$85,$30,$20,$8A,$E1
    .byte $B9,$64,$0A,$85,$04,$B9,$75,$0A,$85,$05,$A4,$06,$B1,$04,$85,$0E
    .byte $BD,$CA,$0A,$85,$30,$20,$8A,$E1,$38,$60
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
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$44,$08,$18,$69,$F8,$9D
    .byte $44,$08,$BD,$55,$08,$69,$FF,$9D,$55,$08,$20,$4E,$F2,$60,$A9,$F8
    .byte $20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$44
    .byte $08,$18,$69,$F8,$9D,$44,$08,$BD,$55,$08,$69,$FF,$9D,$55,$08,$20
    .byte $69,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$44,$08,$18,$69,$08,$9D,$44,$08,$BD,$55,$08,$69
    .byte $00,$9D,$55,$08,$20,$42,$F2,$60,$A9,$08,$20,$29,$EE,$20,$D8,$EF
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$44,$08,$18,$69,$08,$9D,$44
    .byte $08,$BD,$55,$08,$69,$00,$9D,$55,$08,$20,$4E,$F2,$60,$A9,$08,$20
    .byte $29,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$44,$08
    .byte $18,$69,$08,$9D,$44,$08,$BD,$55,$08,$69,$00,$9D,$55,$08,$20,$69
    .byte $F2,$60,$20,$E4,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04
    .byte $20,$42,$F2,$60,$20,$1D,$EF,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$04,$20,$42,$F2,$60,$18,$60,$BD,$44,$08,$29,$F8,$9D,$44,$08
    .byte $38,$60,$18,$60,$BD,$77,$08,$29,$07,$85,$10,$BD,$44,$08,$29,$F8
    .byte $85,$11,$A5,$11,$18,$69,$07,$38,$E5,$10,$9D,$44,$08,$38,$60,$BD
    .byte $77,$08,$29,$07,$85,$10,$BD,$44,$08,$29,$F8,$85,$11,$A5,$11,$18
    .byte $69,$00,$18,$65,$10,$9D,$44,$08,$38,$60,$BD,$52,$0B,$C9,$80,$B0
    .byte $16,$20,$E4,$EE,$20,$D8,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20
    .byte $91,$EC,$20,$73,$EC,$38,$60,$20,$1D,$EF,$20,$D8,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$08,$20,$91,$EC,$20,$73,$EC,$38,$60,$18,$60,$A5
    .byte $36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$87,$09
    .byte $29,$FD,$09,$01,$9D,$87,$09,$60,$A5,$36,$29,$02,$F0,$12,$A5,$36
    .byte $29,$FD,$09,$01,$85,$36,$BD,$87,$09,$29,$FE,$09,$02,$9D,$87,$09
    .byte $60,$BD,$87,$09,$29,$01,$F0,$13,$BD,$87,$09,$29,$FE,$9D,$87,$09
    .byte $BD,$CC,$08,$29,$BF,$29,$FD,$9D,$CC,$08,$60,$BD,$87,$09,$29,$02
    .byte $F0,$12,$BD,$87,$09,$29,$FD,$9D,$87,$09,$BD,$CC,$08,$09,$40,$09
    .byte $02,$9D,$CC,$08,$60,$A5,$87,$C9,$80,$D0,$1D,$20,$43,$F3,$BD,$87
    .byte $09,$29,$40,$F0,$13,$20,$71,$F3,$20,$A7,$F3,$BD,$1F,$0B,$85,$7E
    .byte $BD,$52,$0B,$85,$7F,$20,$DD,$F3,$60,$BD,$52,$0B,$C9,$80,$B0,$10
    .byte $20,$E4,$EE,$A5,$12,$C9,$F8,$90,$06,$20,$91,$EC,$20,$73,$EC,$60
    .byte $BD,$52,$0B,$C9,$80,$90,$F9,$20,$1D,$EF,$A5,$12,$C9,$08,$B0,$06
    .byte $20,$91,$EC,$20,$73,$EC,$60,$BD,$1F,$0B,$C9,$80,$B0,$13,$A5,$80
    .byte $29,$04,$F0,$07,$BD,$44,$08,$C9,$78,$B0,$06,$A9,$00,$9D,$1F,$0B
    .byte $60,$BD,$1F,$0B,$C9,$80,$90,$14,$A5,$80,$29,$08,$F0,$09,$BD,$44
    .byte $08,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D,$1F,$0B,$60,$BD,$52,$0B
    .byte $C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$77,$08,$C9,$80,$B0
    .byte $06,$A9,$00,$9D,$52,$0B,$60,$BD,$52,$0B,$C9,$80,$90,$14,$A5,$80
    .byte $29,$02,$F0,$09,$BD,$77,$08,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D
    .byte $52,$0B,$60,$A5,$80,$29,$04,$F0,$13,$BD,$44,$08,$38,$E5,$7E,$C9
    .byte $78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08
    .byte $F0,$11,$BD,$44,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9
    .byte $01,$85,$7E,$A5,$80,$29,$04,$F0,$13,$BD,$77,$08,$38,$E5,$7F,$C9
    .byte $80,$F0,$09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02
    .byte $F0,$11,$BD,$77,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9
    .byte $01,$85,$7F,$60,$20,$73,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D
    .byte $54,$09,$A9,$01,$9D,$65,$09,$A9,$00,$9D,$76,$09,$20,$EB,$F2,$60
    .byte $BD,$32,$09,$29,$80,$F0,$29,$BD,$44,$08,$38,$E9,$18,$C9,$08,$B0
    .byte $09,$A9,$00,$9D,$32,$09,$9D,$43,$09,$60,$A5,$36,$29,$80,$D0,$08
    .byte $A9,$00,$9D,$32,$09,$9D,$43,$09,$60,$BD,$32,$09,$29,$80,$D0,$0C
    .byte $BD,$32,$09,$C9,$07,$90,$05,$A9,$00,$9D,$21,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F497
    ORA #$20                    ; F499
    STA NMIFlag                 ; F49B
    LDX #$00                    ; F49D
    STX $16                     ; F49F
LF4A1:
    LDX $16                     ; F4A1
    LDA $0987,X                 ; F4A3
    AND #$C0                    ; F4A6
    BEQ LF4FB                   ; F4A8
    LDA $08BB,X                 ; F4AA
    CMP #$FF                    ; F4AD
    BEQ LF4FB                   ; F4AF
    LDA $09A9,X                 ; F4B1
    AND #$80                    ; F4B4
    BNE LF4D8                   ; F4B6
    LDA $0844,X                 ; F4B8
    SEC                         ; F4BB
    SBC $8C                     ; F4BC
    STA $0899,X                 ; F4BE
    LDA $0855,X                 ; F4C1
    SBC $8D                     ; F4C4
    BNE LF4FB                   ; F4C6
    LDA $0877,X                 ; F4C8
    SEC                         ; F4CB
    SBC $8E                     ; F4CC
    STA $08AA,X                 ; F4CE
    LDA $0888,X                 ; F4D1
    SBC $8F                     ; F4D4
    BNE LF4FB                   ; F4D6
LF4D8:
    LDA $0899,X                 ; F4D8
    STA $0C46                   ; F4DB
    LDA $08AA,X                 ; F4DE
    STA $0C48                   ; F4E1
    LDA $08CC,X                 ; F4E4
    STA $0C4B                   ; F4E7
    LDA $0AEC,X                 ; F4EA
    STA $0C50                   ; F4ED
    LDA $0ADB,X                 ; F4F0
    STA Addr8000Bank            ; F4F3
    JSR MapRom8000              ; F4F5
    JSR DrawObject              ; F4F8
LF4FB:
    LDX $16                     ; F4FB
    INX                         ; F4FD
    STX $16                     ; F4FE
    CPX #$11                    ; F500
    BNE LF4A1                   ; F502
    LDA NMIFlag                 ; F504
    AND #$DF                    ; F506
    STA NMIFlag                 ; F508
    RTS                         ; F50A
DrawObject:
; frame record of object X from the table at $8001 by frame $08BB; on a new frame ($09ED bit 7) SetObjectChrBanks, SetObjectPalettes, SetObjectHitbox; then DrawObjectSprites
    LDA $08BB,X                 ; F50B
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
    LDA $09ED,X                 ; F526
    AND #$80                    ; F529
    BEQ LF53E                   ; F52B
    JSR SetObjectChrBanks       ; F52D
    JSR SetObjectPalettes       ; F530
    JSR SetObjectHitbox         ; F533
    LDA $09ED,X                 ; F536
    AND #$7F                    ; F539
    STA $09ED,X                 ; F53B
LF53E:
    JSR DrawObjectSprites       ; F53E
    RTS                         ; F541
SetObjectHitbox:
    LDY #$0A                    ; F542
    LDA ($04),Y                 ; F544
    STA $0A86,X                 ; F546
    INY                         ; F549
    LDA ($04),Y                 ; F54A
    STA $0A97,X                 ; F54C
    INY                         ; F54F
    LDA ($04),Y                 ; F550
    STA $0AA8,X                 ; F552
    INY                         ; F555
    LDA ($04),Y                 ; F556
    STA $0AB9,X                 ; F558
    INY                         ; F55B
    LDA ($04),Y                 ; F55C
    STA $0BDA,X                 ; F55E
    INY                         ; F561
    LDA ($04),Y                 ; F562
    STA $0BEB,X                 ; F564
    INY                         ; F567
    LDA ($04),Y                 ; F568
    STA $0BFC,X                 ; F56A
    INY                         ; F56D
    LDA ($04),Y                 ; F56E
    STA $0C0D,X                 ; F570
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
; data region $11F5A2-$11F5A7 (code): code that decoded code at $F5A0 (bank 08F) branches, falls or calls into; not decoded by disasm.py
    .byte $01,$18,$65,$00,$85,$00
LF5A8:
    LDA Reg2010_Shadow          ; F5A8
    AND #$08                    ; F5AA
    BNE LF5BC                   ; F5AC
    LDA LaunchChrBase           ; F5AE
    ASL A                       ; F5B0
    CLC                         ; F5B1
    ADC #$01                    ; F5B2
    ASL A                       ; F5B4
    ASL A                       ; F5B5
    ASL A                       ; F5B6
    CLC                         ; F5B7
    ADC $00                     ; F5B8
    STA $00                     ; F5BA
LF5BC:
    LDA $0C50                   ; F5BC
    AND #$07                    ; F5BF
    STA $01                     ; F5C1
    LDA $0C50                   ; F5C3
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
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A (same code as in Paddle Ball)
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
    ADC $0C46                   ; F6A4
    STA OAMBuffer,X             ; F6A7
    INY                         ; F6AA
    LDA ($04),Y                 ; F6AB
    CLC                         ; F6AD
    ADC $0C48                   ; F6AE
    STA $0203,X                 ; F6B1
    INY                         ; F6B4
    LDA $0C50                   ; F6B5
    AND #$F0                    ; F6B8
    CLC                         ; F6BA
    ADC ($04),Y                 ; F6BB
    STA $0201,X                 ; F6BD
    INY                         ; F6C0
    LDA $0C4B                   ; F6C1
    AND #$21                    ; F6C4
    EOR ($04),Y                 ; F6C6
    STA $0202,X                 ; F6C8
    INY                         ; F6CB
    LDA $0C48                   ; F6CC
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
    LDA #<LFAA2                 ; F8F5
    STA IRQFunPtr               ; F8F7
    LDA #>LFAA2                 ; F8F9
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
    JSR CheckObject0Hits8to15   ; F928
    JSR CheckObjects1to2Hits5to7; F92B
    JSR PlayerRunFun            ; F92E
    JSR UpdateMapScroll         ; F931
    JSR AllEVTRunFun            ; F934
    JSR AllEVTActFunBanked      ; F937
    JSR ClearHitFlags           ; F93A
    JSR DrawObjects             ; F93D
    LDA NMIFlag                 ; F940
    AND #$7F                    ; F942
    STA NMIFlag                 ; F944
    JSR WaitNMI                 ; F946
    JMP PM_L0                   ; F949
AllEVTCVTFun:
; for the 17 objects with $0987 bit 7: map the object's bank $0ACA at $A000, EVTCVTFun
    LDX #$00                    ; F94C
LF94E:
    LDA $0987,X                 ; F94E
    AND #$80                    ; F951
    BEQ LF960                   ; F953
    LDA $0ACA,X                 ; F955
    STA AddrA000Bank            ; F958
    JSR MapRomA000              ; F95A
    JSR EVTCVTFun               ; F95D
LF960:
    INX                         ; F960
    CPX #$11                    ; F961
    BNE LF94E                   ; F963
    RTS                         ; F965
AllEVTPosiFun:
; EVTPosiFun for the 17 objects with $0987 bit 6
    LDX #$00                    ; F966
LF968:
    LDA $0987,X                 ; F968
    AND #$40                    ; F96B
    BEQ LF972                   ; F96D
    JSR EVTPosiFun              ; F96F
LF972:
    INX                         ; F972
    CPX #$11                    ; F973
    BNE LF968                   ; F975
    RTS                         ; F977
PlayerRunFun:
    LDX #$00                    ; F978
LF97A:
    LDA $0987,X                 ; F97A
    AND #$40                    ; F97D
    BEQ LF98C                   ; F97F
    LDA $0ACA,X                 ; F981
    STA AddrA000Bank            ; F984
    JSR MapRomA000              ; F986
    JSR EVTRunFun               ; F989
LF98C:
    INX                         ; F98C
    CPX #$01                    ; F98D
    BNE LF97A                   ; F98F
    RTS                         ; F991
AllEVTRunFun:
; objects 1-16 with $0987 bit 6: map the object's bank $0ACA at $A000, EVTRunFun
    LDX #$01                    ; F992
LF994:
    LDA $0987,X                 ; F994
    AND #$40                    ; F997
    BEQ LF9A6                   ; F999
    LDA $0ACA,X                 ; F99B
    STA AddrA000Bank            ; F99E
    JSR MapRomA000              ; F9A0
    JSR EVTRunFun               ; F9A3
LF9A6:
    INX                         ; F9A6
    CPX #$11                    ; F9A7
    BNE LF994                   ; F9A9
    RTS                         ; F9AB
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9AC
    AND #$F7                    ; F9AE
    STA NMIFlag                 ; F9B0
    LDX #$00                    ; F9B2
LF9B4:
    LDA $0987,X                 ; F9B4
    AND #$40                    ; F9B7
    BEQ LF9C6                   ; F9B9
    LDA $0ACA,X                 ; F9BB
    STA AddrA000Bank            ; F9BE
    JSR MapRomA000              ; F9C0
    JSR EVTActFun               ; F9C3
LF9C6:
    INX                         ; F9C6
    CPX #$11                    ; F9C7
    BNE LF9B4                   ; F9C9
    RTS                         ; F9CB
    .byte $A2,$00,$BD,$87,$09,$29,$40,$F0,$13,$BD,$A9,$09,$29,$80,$D0,$0C
    .byte $BD,$44,$08,$9D,$99,$08,$BD,$77,$08,$9D,$AA,$08,$E8,$E0,$11,$D0
    .byte $E1,$60
NMI:
    PHP                         ; F9EE
    PHA                         ; F9EF
    TXA                         ; F9F0
    PHA                         ; F9F1
    TYA                         ; F9F2
    PHA                         ; F9F3
    JSR JmpNMIFunPtr            ; F9F4
    LDA Addr8000Bank            ; F9F7
    PHA                         ; F9F9
    LDA #$06                    ; F9FA
    STA Addr8000Bank            ; F9FC
    JSR MapRom8000              ; F9FE
    JSR RunSoundDriver          ; FA01
    PLA                         ; FA04
    STA Addr8000Bank            ; FA05
    JSR MapRom8000              ; FA07
    PLA                         ; FA0A
    TAY                         ; FA0B
    PLA                         ; FA0C
    TAX                         ; FA0D
    PLA                         ; FA0E
    PLP                         ; FA0F
    RTI                         ; FA10
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA11
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA15
    LDA #$00                    ; FA18
    STA $29                     ; FA1A
    STA $2A                     ; FA1C
    STA $2B                     ; FA1E
    JSR RestartIrqTimer         ; FA20
    LDA PPUCTRL_Shadow          ; FA23
    AND #$7F                    ; FA25
    STA PPUCTRL                 ; FA27
    LDA PPUMASK_Shadow          ; FA2A
    AND #$E7                    ; FA2C
    STA PPUMASK                 ; FA2E
    LDA NMIFlag                 ; FA31
    AND #$80                    ; FA33
    BNE LFA68                   ; FA35
    LDA FrameCounter            ; FA37
    CLC                         ; FA39
    ADC #$01                    ; FA3A
    STA FrameCounter            ; FA3C
    LDA $27                     ; FA3E
    ADC #$00                    ; FA40
    STA $27                     ; FA42
    LDA $28                     ; FA44
    ADC #$00                    ; FA46
    STA $28                     ; FA48
    JSR WriteChrBanks           ; FA4A
    JSR NmiVramBurst            ; FA4D
    JSR UploadMapColumn         ; FA50
    JSR FlushVramQueue          ; FA53
    JSR UploadPalette           ; FA56
    LDA #$00                    ; FA59
    STA VT_DMACTRL              ; FA5B
    LDA #$00                    ; FA5E
    STA OAMADDR                 ; FA60
    LDA #$02                    ; FA63
    STA OAMDMA                  ; FA65
LFA68:
    LDA ScrollX                 ; FA68
    STA PPUSCROLL               ; FA6A
    LDA ScrollY                 ; FA6D
    STA PPUSCROLL               ; FA6F
    LDA Reg4106_Shadow          ; FA72
    STA VT_4106                 ; FA74
    LDA Reg2010_Shadow          ; FA77
    STA VT_GFXCTRL1             ; FA79
    LDA Reg2018_Shadow          ; FA7C
    STA VT_CHR_VA18             ; FA7E
    LDA PPUCTRL_Shadow          ; FA81
    ORA #$80                    ; FA83
    STA PPUCTRL                 ; FA85
    LDA PPUMASK_Shadow          ; FA88
    STA PPUMASK                 ; FA8A
    RTS                         ; FA8D
IRQ:
    PHP                         ; FA8E
    PHA                         ; FA8F
    TXA                         ; FA90
    PHA                         ; FA91
    TYA                         ; FA92
    PHA                         ; FA93
    JSR JmpIRQFunPtr            ; FA94
    PLA                         ; FA97
    TAY                         ; FA98
    PLA                         ; FA99
    TAX                         ; FA9A
    PLA                         ; FA9B
    PLP                         ; FA9C
    RTI                         ; FA9D
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FA9E
    .byte $60
LFAA2:
    LDY #$0A                    ; FAA2
LFAA4:
    DEY                         ; FAA4
    BNE LFAA4                   ; FAA5
    LDA #$00                    ; FAA7
    STA VT_TIMER_IRQOFF         ; FAA9
    LDA $057A                   ; FAAC
    STA PPUCTRL                 ; FAAF
    LDA $056F                   ; FAB2
    STA PPUSCROLL               ; FAB5
    LDA #$00                    ; FAB8
    STA PPUSCROLL               ; FABA
    LDA #<LFACD                 ; FABD
    STA IRQFunPtr               ; FABF
    LDA #>LFACD                 ; FAC1
    STA $3B                     ; FAC3
    LDA #$8F                    ; FAC5
    STA PortC000Val             ; FAC7
    JSR RestartIrqTimer         ; FAC9
    RTS                         ; FACC
LFACD:
    LDY #$08                    ; FACD
LFACF:
    DEY                         ; FACF
    BNE LFACF                   ; FAD0
    LDA #$00                    ; FAD2
    STA VT_TIMER_IRQOFF         ; FAD4
    LDA $20                     ; FAD7
    STA PPUCTRL                 ; FAD9
    LDA #$00                    ; FADC
    STA PPUSCROLL               ; FADE
    LDA #$00                    ; FAE1
    STA PPUSCROLL               ; FAE3
    LDA #<LFAA2                 ; FAE6
    STA IRQFunPtr               ; FAE8
    LDA #>LFAA2                 ; FAEA
    STA $3B                     ; FAEC
    LDA #$26                    ; FAEE
    STA PortC000Val             ; FAF0
    RTS                         ; FAF2
LFAF3:
    .byte $00
LFAF4:
    .byte $00
LFAF5:
    .byte $00
LFAF6:
    .byte $00
LFAF7:
    .byte $00
LFAF8:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAF9
    CLD                         ; FAFB
    SEI                         ; FAFC
    LDX #$FF                    ; FAFD
    TXS                         ; FAFF
    LDA #$00                    ; FB00
    STA PPUCTRL                 ; FB02
    STA PPUMASK                 ; FB05
    STA PPUSCROLL               ; FB08
    STA PPUSCROLL               ; FB0B
    STA VT_TIMER_IRQOFF         ; FB0E
    LDA #$00                    ; FB11
    STA SND_CHN                 ; FB13
    LDA #$C0                    ; FB16
    STA JOY2                    ; FB18
LFB1B:
    LDA PPUSTATUS               ; FB1B
    BMI LFB1B                   ; FB1E
LFB20:
    LDA PPUSTATUS               ; FB20
    BPL LFB20                   ; FB23
    LDA #$3F                    ; FB25
    STA PPUADDR                 ; FB27
    LDA #$00                    ; FB2A
    STA PPUADDR                 ; FB2C
    LDX #$00                    ; FB2F
LFB31:
    LDA #$0E                    ; FB31
    STA PPUDATA                 ; FB33
    INX                         ; FB36
    BNE LFB31                   ; FB37
    TYA                         ; FB39
    PHA                         ; FB3A
    LDA LFAF3,Y                 ; FB3B
    PHA                         ; FB3E
    LDA LFAF4,Y                 ; FB3F
    PHA                         ; FB42
    LDA LFAF5,Y                 ; FB43
    PHA                         ; FB46
    LDA LFAF6,Y                 ; FB47
    PHA                         ; FB4A
    LDA LFAF7,Y                 ; FB4B
    PHA                         ; FB4E
    LDA LFAF8,Y                 ; FB4F
    PHA                         ; FB52
    LDX #$00                    ; FB53
LFB55:
    LDA LFB67,X                 ; FB55
    STA $0100,X                 ; FB58
    INX                         ; FB5B
    TXA                         ; FB5C
    CLC                         ; FB5D
    ADC #$67                    ; FB5E
    CMP #$93                    ; FB60
    BNE LFB55                   ; FB62
    JMP $0100                   ; FB64
LFB67:
    .incbin "baserom.bin", $11FB67, $0493   ; 3% read by CPU
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
