; Fun Moves -- bank $0FF, file $1FE000-$1FFFFF, CPU $E000-$FFFF
; code 4900 bytes, CPU data 86, graphics 0, untouched 5433
.segment "BANK_0FF"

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
NmiVramColumnBurst:
; when $87 bit 5 is set: clears it, sets PPU increment 32 and pushes 30 bytes from the stack page to the PPU address in $8A/$8B (the column partner of NmiVramBurst, bit 4)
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
; data region $1FE2FB-$1FE369 (code): code that decoded code at $E2FA (bank 0FF) branches, falls or calls into; not decoded by disasm.py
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
SetTimerIrq:
; IRQEnable 0: $4103 = 0 (timer IRQ off); else PortC000Val to $4101/$4102 and a write to $4103+IRQEnable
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
    .incbin "baserom.bin", $1FE481, $0466   ; never accessed in recorded play
HandlePause:
    LDA $3F                     ; E8E7
    BEQ LE8F0                   ; E8E9
    CMP #$FF                    ; E8EB
    BNE LE8FE                   ; E8ED
    RTS                         ; E8EF
LE8F0:
    LDA PadPressed              ; E8F0
    AND #$10                    ; E8F2
    BEQ LE934                   ; E8F4
    JSR SpawnPauseObject        ; E8F6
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
    AND #$90                    ; E91B
    BEQ LE8FE                   ; E91D
    LDA #$00                    ; E91F
    STA $3F                     ; E921
    LDA PadPressed              ; E923
    AND #$80                    ; E925
    BEQ LE934                   ; E927
    JSR EnterScoreInRecordTable ; E929
    JSR ResetGameState          ; E92C
    LDA #$41                    ; E92F
    JSR SetStateMajor           ; E931
LE934:
    RTS                         ; E934
    LDA PPUCTRL_Shadow          ; E935
    AND #$7F                    ; E937
    STA PPUCTRL                 ; E939
    JSR ClearPaletteBuffer      ; E93C
    JSR WaitVBlankStart         ; E93F
    JSR UploadPalette           ; E942
    JSR WaitVBlankEnd           ; E945
    LDA PPUCTRL_Shadow          ; E948
    STA PPUCTRL                 ; E94A
    RTS                         ; E94D
LE94E:
    RTS                         ; E94E
EVTCVTFun:
    LDA EVTConvert,X            ; E94F
    AND #$80                    ; E952
    BEQ LE94E                   ; E954
    LDA EVTType,X               ; E956
    ASL A                       ; E959
    TAY                         ; E95A
    LDA B0FC_A001,Y             ; E95B
    STA $02                     ; E95E
    LDA B0FC_A001+1,Y           ; E960
    STA $03                     ; E963
    BCC LE971                   ; E965
    LDA B0FC_A101,Y             ; E967
    STA $02                     ; E96A
    LDA B0FC_A102,Y             ; E96C
    STA $03                     ; E96F
LE971:
    LDA $0820,X                 ; E971
    AND #$F0                    ; E974
    LSR A                       ; E976
    LSR A                       ; E977
    LSR A                       ; E978
    CLC                         ; E979
    ADC $02                     ; E97A
    STA $02                     ; E97C
    LDA $03                     ; E97E
    ADC #$00                    ; E980
    STA $03                     ; E982
    LDY #$00                    ; E984
    LDA ($02),Y                 ; E986
    STA $04                     ; E988
    INY                         ; E98A
    LDA ($02),Y                 ; E98B
    STA $05                     ; E98D
    LDA $0820,X                 ; E98F
    AND #$0F                    ; E992
    ASL A                       ; E994
    TAY                         ; E995
    LDA ($04),Y                 ; E996
    STA $02                     ; E998
    INY                         ; E99A
    LDA ($04),Y                 ; E99B
    STA $03                     ; E99D
    LDA EVTAction,X             ; E99F
    ASL A                       ; E9A2
    TAY                         ; E9A3
    BCC LE9AD                   ; E9A4
    LDA $03                     ; E9A6
    CLC                         ; E9A8
    ADC #$01                    ; E9A9
    STA $03                     ; E9AB
LE9AD:
    LDA ($02),Y                 ; E9AD
    STA $04                     ; E9AF
    INY                         ; E9B1
    LDA ($02),Y                 ; E9B2
    STA $05                     ; E9B4
    LDY #$00                    ; E9B6
    LDA ($04),Y                 ; E9B8
    STA $0A20,X                 ; E9BA
    INY                         ; E9BD
    LDA ($04),Y                 ; E9BE
    STA $0A30,X                 ; E9C0
    INY                         ; E9C3
    LDA ($04),Y                 ; E9C4
    STA $08E0,X                 ; E9C6
    INY                         ; E9C9
    LDA ($04),Y                 ; E9CA
    STA $0900,X                 ; E9CC
    INY                         ; E9CF
    LDA EVTConvert,X            ; E9D0
    AND #$20                    ; E9D3
    BNE LE9EE                   ; E9D5
    LDA #$00                    ; E9D7
    STA $0B40,X                 ; E9D9
    STA $0B50,X                 ; E9DC
    STA $0B60,X                 ; E9DF
    STA $0B70,X                 ; E9E2
    STA $0B80,X                 ; E9E5
    STA $0B90,X                 ; E9E8
    JSR SetObjectSpeed          ; E9EB
LE9EE:
    LDA EVTConvert,X            ; E9EE
    AND #$10                    ; E9F1
    BNE LE9FF                   ; E9F3
    LDA #$00                    ; E9F5
    STA $08D0,X                 ; E9F7
    LDA #$00                    ; E9FA
    STA $08F0,X                 ; E9FC
LE9FF:
    LDA $04                     ; E9FF
    CLC                         ; EA01
    ADC #$08                    ; EA02
    STA $0A00,X                 ; EA04
    LDA $05                     ; EA07
    ADC #$00                    ; EA09
    STA $0A10,X                 ; EA0B
    LDA #$40                    ; EA0E
    STA EVTConvert,X            ; EA10
    LDA #$FF                    ; EA13
    STA $08B0,X                 ; EA15
    RTS                         ; EA18
EVTRunFun:
    LDA $0A20,X                 ; EA19
    STA $04                     ; EA1C
    LDA $0A30,X                 ; EA1E
    STA $05                     ; EA21
    JMP ($0004)                 ; EA23
    .byte $60
ClearObject:
    LDA #$FF                    ; EA27
    STA EVTType,X               ; EA29
    LDA #$FF                    ; EA2C
    STA $0BE0,X                 ; EA2E
    LDA #$FF                    ; EA31
    STA $08B0,X                 ; EA33
    LDA #$00                    ; EA36
    STA $09D0,X                 ; EA38
    LDA #$00                    ; EA3B
    STA $09E0,X                 ; EA3D
    LDA #$00                    ; EA40
    STA EVTSpeed,X              ; EA42
    LDA #$00                    ; EA45
    STA $0820,X                 ; EA47
    LDA #$00                    ; EA4A
    STA $0A60,X                 ; EA4C
    LDA #$00                    ; EA4F
    STA $0A70,X                 ; EA51
    LDA #$00                    ; EA54
    STA $0A80,X                 ; EA56
    LDA #$00                    ; EA59
    STA $0A90,X                 ; EA5B
    LDA #$00                    ; EA5E
    STA EVTConvert,X            ; EA60
    RTS                         ; EA63
EVTActFun:
    LDA $0A00,X                 ; EA64
    STA $04                     ; EA67
    LDA $0A10,X                 ; EA69
    STA $05                     ; EA6C
    LDA $08F0,X                 ; EA6E
    TAY                         ; EA71
    LDA ($04),Y                 ; EA72
    CMP $08B0,X                 ; EA74
    BEQ LEAA0                   ; EA77
    LDA $0AC0,X                 ; EA79
    AND #$08                    ; EA7C
    BEQ LEA87                   ; EA7E
    LDA $08B0,X                 ; EA80
    CMP #$FF                    ; EA83
    BNE LEA9B                   ; EA85
LEA87:
    LDA NMIFlag                 ; EA87
    AND #$08                    ; EA89
    BNE LEAA0                   ; EA8B
    LDA NMIFlag                 ; EA8D
    ORA #$08                    ; EA8F
    STA NMIFlag                 ; EA91
    LDA $09D0,X                 ; EA93
    ORA #$80                    ; EA96
    STA $09D0,X                 ; EA98
LEA9B:
    LDA ($04),Y                 ; EA9B
    STA $08B0,X                 ; EA9D
LEAA0:
    LDA EVTConvert,X            ; EAA0
    AND #$10                    ; EAA3
    BNE LEAC7                   ; EAA5
    LDA $08D0,X                 ; EAA7
    CLC                         ; EAAA
    ADC #$01                    ; EAAB
    CMP $08E0,X                 ; EAAD
    BCC LEAC4                   ; EAB0
    LDA $08F0,X                 ; EAB2
    CLC                         ; EAB5
    ADC #$01                    ; EAB6
    CMP $0900,X                 ; EAB8
    BCC LEABF                   ; EABB
    LDA #$00                    ; EABD
LEABF:
    STA $08F0,X                 ; EABF
    LDA #$00                    ; EAC2
LEAC4:
    STA $08D0,X                 ; EAC4
LEAC7:
    RTS                         ; EAC7
EVTPosiFun:
    LDA EVTConvert,X            ; EAC8
    AND #$20                    ; EACB
    BNE LEADE                   ; EACD
    LDA EVTSpeed,X              ; EACF
    AND #$7F                    ; EAD2
    AND FrameCounter            ; EAD4
    BNE LEADE                   ; EAD6
    JSR MoveObjectY             ; EAD8
    JSR MoveObjectX             ; EADB
LEADE:
    RTS                         ; EADE
MoveObjectY:
    LDA $08C0,X                 ; EADF
    AND #$10                    ; EAE2
    BNE LEB4C                   ; EAE4
    LDA $0B40,X                 ; EAE6
    CLC                         ; EAE9
    ADC $0910,X                 ; EAEA
    STA $0910,X                 ; EAED
    LDA $0920,X                 ; EAF0
    ADC $0B50,X                 ; EAF3
    STA $0920,X                 ; EAF6
    LDA $0930,X                 ; EAF9
    ADC $0B60,X                 ; EAFC
    STA $0930,X                 ; EAFF
    LDA $0830,X                 ; EB02
    CLC                         ; EB05
    ADC $0910,X                 ; EB06
    STA $0830,X                 ; EB09
    LDA $0920,X                 ; EB0C
    ADC #$00                    ; EB0F
    STA $0AF0,X                 ; EB11
    LDA $0930,X                 ; EB14
    ADC #$00                    ; EB17
    STA $0B00,X                 ; EB19
    LDA $08C0,X                 ; EB1C
    AND #$04                    ; EB1F
    BEQ LEB38                   ; EB21
    LDA $0AF0,X                 ; EB23
    EOR #$FF                    ; EB26
    CLC                         ; EB28
    ADC #$01                    ; EB29
    STA $0AF0,X                 ; EB2B
    LDA $0B00,X                 ; EB2E
    EOR #$FF                    ; EB31
    ADC #$00                    ; EB33
    STA $0B00,X                 ; EB35
LEB38:
    LDA EVTYPosiL,X             ; EB38
    CLC                         ; EB3B
    ADC $0AF0,X                 ; EB3C
    STA EVTYPosiL,X             ; EB3F
    LDA $0850,X                 ; EB42
    ADC $0B00,X                 ; EB45
    STA $0850,X                 ; EB48
    RTS                         ; EB4B
LEB4C:
    LDA $0830,X                 ; EB4C
    CLC                         ; EB4F
    ADC $0910,X                 ; EB50
    STA $0830,X                 ; EB53
    LDA $0920,X                 ; EB56
    ADC #$00                    ; EB59
    STA $0AF0,X                 ; EB5B
    STA $0920,X                 ; EB5E
    LDA $0930,X                 ; EB61
    ADC #$00                    ; EB64
    STA $0B00,X                 ; EB66
    STA $0930,X                 ; EB69
    LDA $08C0,X                 ; EB6C
    AND #$04                    ; EB6F
    BEQ LEB88                   ; EB71
    LDA $0AF0,X                 ; EB73
    EOR #$FF                    ; EB76
    CLC                         ; EB78
    ADC #$01                    ; EB79
    STA $0AF0,X                 ; EB7B
    LDA $0B00,X                 ; EB7E
    EOR #$FF                    ; EB81
    ADC #$00                    ; EB83
    STA $0B00,X                 ; EB85
LEB88:
    LDA EVTYPosiL,X             ; EB88
    CLC                         ; EB8B
    ADC $0AF0,X                 ; EB8C
    STA EVTYPosiL,X             ; EB8F
    LDA $0850,X                 ; EB92
    ADC $0B00,X                 ; EB95
    STA $0850,X                 ; EB98
    RTS                         ; EB9B
MoveObjectX:
    LDA $08C0,X                 ; EB9C
    AND #$08                    ; EB9F
    BNE LEC09                   ; EBA1
    LDA $0B70,X                 ; EBA3
    CLC                         ; EBA6
    ADC $0940,X                 ; EBA7
    STA $0940,X                 ; EBAA
    LDA $0950,X                 ; EBAD
    ADC $0B80,X                 ; EBB0
    STA $0950,X                 ; EBB3
    LDA $0960,X                 ; EBB6
    ADC $0B90,X                 ; EBB9
    STA $0960,X                 ; EBBC
    LDA $0860,X                 ; EBBF
    CLC                         ; EBC2
    ADC $0940,X                 ; EBC3
    STA $0860,X                 ; EBC6
    LDA $0950,X                 ; EBC9
    ADC #$00                    ; EBCC
    STA $0B20,X                 ; EBCE
    LDA $0960,X                 ; EBD1
    ADC #$00                    ; EBD4
    STA $0B30,X                 ; EBD6
    LDA $08C0,X                 ; EBD9
    AND #$02                    ; EBDC
    BEQ LEBF5                   ; EBDE
    LDA $0B20,X                 ; EBE0
    EOR #$FF                    ; EBE3
    CLC                         ; EBE5
    ADC #$01                    ; EBE6
    STA $0B20,X                 ; EBE8
    LDA $0B30,X                 ; EBEB
    EOR #$FF                    ; EBEE
    ADC #$00                    ; EBF0
    STA $0B30,X                 ; EBF2
LEBF5:
    LDA EVTXPosiL,X             ; EBF5
    CLC                         ; EBF8
    ADC $0B20,X                 ; EBF9
    STA EVTXPosiL,X             ; EBFC
    LDA $0880,X                 ; EBFF
    ADC $0B30,X                 ; EC02
    STA $0880,X                 ; EC05
    RTS                         ; EC08
LEC09:
    LDA $0860,X                 ; EC09
    CLC                         ; EC0C
    ADC $0940,X                 ; EC0D
    STA $0860,X                 ; EC10
    LDA $0950,X                 ; EC13
    ADC #$00                    ; EC16
    STA $0B20,X                 ; EC18
    STA $0950,X                 ; EC1B
    LDA $0960,X                 ; EC1E
    ADC #$00                    ; EC21
    STA $0B30,X                 ; EC23
    STA $0960,X                 ; EC26
    LDA $08C0,X                 ; EC29
    AND #$02                    ; EC2C
    BEQ LEC45                   ; EC2E
    LDA $0B20,X                 ; EC30
    EOR #$FF                    ; EC33
    CLC                         ; EC35
    ADC #$01                    ; EC36
    STA $0B20,X                 ; EC38
    LDA $0B30,X                 ; EC3B
    EOR #$FF                    ; EC3E
    ADC #$00                    ; EC40
    STA $0B30,X                 ; EC42
LEC45:
    LDA EVTXPosiL,X             ; EC45
    CLC                         ; EC48
    ADC $0B20,X                 ; EC49
    STA EVTXPosiL,X             ; EC4C
    LDA $0880,X                 ; EC4F
    ADC $0B30,X                 ; EC52
    STA $0880,X                 ; EC55
    RTS                         ; EC58
    LDA #$00                    ; EC59
    STA $0B40,X                 ; EC5B
    STA $0B50,X                 ; EC5E
    STA $0B60,X                 ; EC61
    RTS                         ; EC64
    LDA #$00                    ; EC65
    STA $0B70,X                 ; EC67
    STA $0B80,X                 ; EC6A
    STA $0B90,X                 ; EC6D
    RTS                         ; EC70
    .byte $20,$59,$EC,$20,$59,$EC,$60
StopObjectY:
    LDA #$00                    ; EC78
    STA $0910,X                 ; EC7A
    STA $0920,X                 ; EC7D
    STA $0930,X                 ; EC80
    RTS                         ; EC83
StopObjectX:
    LDA #$00                    ; EC84
    STA $0940,X                 ; EC86
    STA $0950,X                 ; EC89
    STA $0960,X                 ; EC8C
    RTS                         ; EC8F
    .byte $20,$78,$EC,$20,$78,$EC,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40
    .byte $08,$60
    LDA EVTXPosiL,X             ; ECA2
    SEC                         ; ECA5
    SBC $0B20,X                 ; ECA6
    STA EVTXPosiL,X             ; ECA9
    RTS                         ; ECAC
    .byte $20,$97,$EC,$20,$A2,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; ECB4
    STA $0930,X                 ; ECB6
    LDA ($04),Y                 ; ECB9
    STA $0910,X                 ; ECBB
    INY                         ; ECBE
    LDA ($04),Y                 ; ECBF
    STA $0920,X                 ; ECC1
    BPL LECCB                   ; ECC4
    LDA #$FF                    ; ECC6
    STA $0930,X                 ; ECC8
LECCB:
    INY                         ; ECCB
    LDA #$00                    ; ECCC
    STA $0960,X                 ; ECCE
    LDA ($04),Y                 ; ECD1
    STA $0940,X                 ; ECD3
    INY                         ; ECD6
    LDA ($04),Y                 ; ECD7
    STA $0950,X                 ; ECD9
    BPL LECE3                   ; ECDC
    LDA #$FF                    ; ECDE
    STA $0960,X                 ; ECE0
LECE3:
    INY                         ; ECE3
    RTS                         ; ECE4
ClearAllObjects:
    LDX #$00                    ; ECE5
LECE7:
    JSR ClearObject             ; ECE7
    INX                         ; ECEA
    CPX #$10                    ; ECEB
    BNE LECE7                   ; ECED
    JSR ClrACTFun               ; ECEF
    LDX #$00                    ; ECF2
LECF4:
    LDA #$FF                    ; ECF4
    STA $0201,X                 ; ECF6
    TXA                         ; ECF9
    CLC                         ; ECFA
    ADC #$04                    ; ECFB
    TAX                         ; ECFD
    BNE LECF4                   ; ECFE
    RTS                         ; ED00
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$B4,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED1E
    STA $06                     ; ED20
    LDA #$01                    ; ED22
    STA $07                     ; ED24
    JSR SpawnObject             ; ED26
    RTS                         ; ED29
SpawnObjectSlots1to13:
    LDA #$01                    ; ED2A
    STA $06                     ; ED2C
    LDA #$0E                    ; ED2E
    STA $07                     ; ED30
    JSR SpawnObject             ; ED32
    RTS                         ; ED35
SpawnObjectSlot14:
    LDA #$0E                    ; ED36
    STA $06                     ; ED38
    LDA #$0F                    ; ED3A
    STA $07                     ; ED3C
    JSR SpawnObject             ; ED3E
    RTS                         ; ED41
    .byte $A9,$0F,$85,$06,$A9,$0F,$85,$07,$20,$66,$ED,$60,$A9,$0F,$85,$06
    .byte $A9,$0F,$85,$07,$20,$66,$ED,$60
SpawnObjectSlot15:
    LDA #$0F                    ; ED5A
    STA $06                     ; ED5C
    LDA #$10                    ; ED5E
    STA $07                     ; ED60
    JSR SpawnObject             ; ED62
    RTS                         ; ED65
SpawnObject:
    STX $16                     ; ED66
    LDX $06                     ; ED68
LED6A:
    LDA EVTType,X               ; ED6A
    CMP #$FF                    ; ED6D
    BNE LED78                   ; ED6F
    JSR InitObject              ; ED71
    LDX $16                     ; ED74
    SEC                         ; ED76
    RTS                         ; ED77
LED78:
    INX                         ; ED78
    CPX $07                     ; ED79
    BNE LED6A                   ; ED7B
    LDX $16                     ; ED7D
    CLC                         ; ED7F
    RTS                         ; ED80
InitObject:
    LDY #$00                    ; ED81
    LDA ($04),Y                 ; ED83
    STA EVTType,X               ; ED85
    INY                         ; ED88
    LDA ($04),Y                 ; ED89
    STA EVTAction,X             ; ED8B
    INY                         ; ED8E
    LDA ($04),Y                 ; ED8F
    STA $0820,X                 ; ED91
    INY                         ; ED94
    LDA ($04),Y                 ; ED95
    STA EVTAngle,X              ; ED97
    INY                         ; ED9A
    LDA ($04),Y                 ; ED9B
    STA EVTYPosiL,X             ; ED9D
    INY                         ; EDA0
    LDA ($04),Y                 ; EDA1
    STA $0850,X                 ; EDA3
    INY                         ; EDA6
    LDA ($04),Y                 ; EDA7
    STA EVTXPosiL,X             ; EDA9
    INY                         ; EDAC
    LDA ($04),Y                 ; EDAD
    STA $0880,X                 ; EDAF
    INY                         ; EDB2
    LDA ($04),Y                 ; EDB3
    STA $09D0,X                 ; EDB5
    INY                         ; EDB8
    LDA ($04),Y                 ; EDB9
    STA $08C0,X                 ; EDBB
    INY                         ; EDBE
    LDA ($04),Y                 ; EDBF
    STA $09B0,X                 ; EDC1
    INY                         ; EDC4
    LDA ($04),Y                 ; EDC5
    STA $09C0,X                 ; EDC7
    INY                         ; EDCA
    LDA ($04),Y                 ; EDCB
    STA EVTPROBank,X            ; EDCD
    INY                         ; EDD0
    LDA ($04),Y                 ; EDD1
    STA $0AB0,X                 ; EDD3
    INY                         ; EDD6
    LDA ($04),Y                 ; EDD7
    AND #$F0                    ; EDD9
    ASL A                       ; EDDB
    STA $0AC0,X                 ; EDDC
    LDA ($04),Y                 ; EDDF
    AND #$08                    ; EDE1
    ORA $0AC0,X                 ; EDE3
    ORA #$01                    ; EDE6
    STA $0AC0,X                 ; EDE8
    INY                         ; EDEB
    LDA ($04),Y                 ; EDEC
    STA $0AD0,X                 ; EDEE
    LDA $16                     ; EDF1
    STA EVTParent,X             ; EDF3
    LDA #$80                    ; EDF6
    STA EVTConvert,X            ; EDF8
    RTS                         ; EDFB
    LDA $08F0,X                 ; EDFC
    CLC                         ; EDFF
    ADC #$01                    ; EE00
    CMP $0900,X                 ; EE02
    BNE LEE10                   ; EE05
    LDA $08D0,X                 ; EE07
    CLC                         ; EE0A
    ADC #$01                    ; EE0B
    CMP $08E0,X                 ; EE0D
LEE10:
    RTS                         ; EE10
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
EmptyRoutine:
; a lone RTS, called by the SpawnMapObject* routines just before the SpawnObject* call
    RTS                         ; EE24
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$70,$08,$85,$14,$BD
    .byte $80,$08,$85,$15,$60
    STA $0F                     ; EE3A
    AND #$80                    ; EE3C
    BEQ LEE42                   ; EE3E
    LDA #$FF                    ; EE40
LEE42:
    STA $0E                     ; EE42
    LDA $08C0,X                 ; EE44
    AND #$80                    ; EE47
    CMP #$80                    ; EE49
    LDA $0A80,X                 ; EE4B
    BCC LEE53                   ; EE4E
    LDA $0A60,X                 ; EE50
LEE53:
    CLC                         ; EE53
    ADC EVTYPosiL,X             ; EE54
    STA $12                     ; EE57
    LDA $0850,X                 ; EE59
    ADC #$00                    ; EE5C
    STA $13                     ; EE5E
    LDA $12                     ; EE60
    CLC                         ; EE62
    ADC $0F                     ; EE63
    STA $12                     ; EE65
    LDA $13                     ; EE67
    ADC $0E                     ; EE69
    STA $13                     ; EE6B
    LDA EVTXPosiL,X             ; EE6D
    STA $14                     ; EE70
    LDA $0880,X                 ; EE72
    STA $15                     ; EE75
    RTS                         ; EE77
    LDA $08C0,X                 ; EE78
    AND #$80                    ; EE7B
    CMP #$80                    ; EE7D
    LDA $0A60,X                 ; EE7F
    BCC LEE87                   ; EE82
    LDA $0A80,X                 ; EE84
LEE87:
    STA $0F                     ; EE87
    LDA EVTYPosiL,X             ; EE89
    SEC                         ; EE8C
    SBC $0F                     ; EE8D
    STA $12                     ; EE8F
    LDA $0850,X                 ; EE91
    SBC #$00                    ; EE94
    STA $13                     ; EE96
    LDA EVTXPosiL,X             ; EE98
    STA $14                     ; EE9B
    LDA $0880,X                 ; EE9D
    STA $15                     ; EEA0
    RTS                         ; EEA2
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$90,$0A,$90,$03,$BD,$70,$0A,$18,$7D,$70,$08,$85,$14,$BD
    .byte $80,$08,$69,$00,$85,$15
    RTS                         ; EEC9
    .byte $BD,$40,$08,$85,$12,$BD,$50,$08,$85,$13,$BD,$C0,$08,$29,$40,$C9
    .byte $40,$BD,$70,$0A,$90,$03,$BD,$90,$0A,$85,$0F,$BD,$70,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$80,$08,$E9,$00,$85,$15,$60
    LDA $08C0,X                 ; EEF5
    AND #$80                    ; EEF8
    CMP #$80                    ; EEFA
    LDA $0A80,X                 ; EEFC
    BCC LEF04                   ; EEFF
    LDA $0A60,X                 ; EF01
LEF04:
    CLC                         ; EF04
    ADC EVTYPosiL,X             ; EF05
    STA $12                     ; EF08
    LDA $0850,X                 ; EF0A
    ADC #$00                    ; EF0D
    STA $13                     ; EF0F
    LDA $08C0,X                 ; EF11
    AND #$40                    ; EF14
    CMP #$40                    ; EF16
    LDA $0A90,X                 ; EF18
    BCC LEF20                   ; EF1B
    LDA $0A70,X                 ; EF1D
LEF20:
    CLC                         ; EF20
    ADC EVTXPosiL,X             ; EF21
    STA $14                     ; EF24
    LDA $0880,X                 ; EF26
    ADC #$00                    ; EF29
    STA $15                     ; EF2B
    RTS                         ; EF2D
    LDA $08C0,X                 ; EF2E
    AND #$80                    ; EF31
    CMP #$80                    ; EF33
    LDA $0A80,X                 ; EF35
    BCC LEF3D                   ; EF38
    LDA $0A60,X                 ; EF3A
LEF3D:
    CLC                         ; EF3D
    ADC EVTYPosiL,X             ; EF3E
    STA $12                     ; EF41
    LDA $0850,X                 ; EF43
    ADC #$00                    ; EF46
    STA $13                     ; EF48
    LDA $08C0,X                 ; EF4A
    AND #$40                    ; EF4D
    CMP #$40                    ; EF4F
    LDA $0A70,X                 ; EF51
    BCC LEF59                   ; EF54
    LDA $0A90,X                 ; EF56
LEF59:
    STA $0F                     ; EF59
    LDA EVTXPosiL,X             ; EF5B
    SEC                         ; EF5E
    SBC $0F                     ; EF5F
    STA $14                     ; EF61
    LDA $0880,X                 ; EF63
    SBC #$00                    ; EF66
    STA $15                     ; EF68
    RTS                         ; EF6A
    LDA $08C0,X                 ; EF6B
    AND #$80                    ; EF6E
    CMP #$80                    ; EF70
    LDA $0A60,X                 ; EF72
    BCC LEF7A                   ; EF75
    LDA $0A80,X                 ; EF77
LEF7A:
    STA $0F                     ; EF7A
    LDA EVTYPosiL,X             ; EF7C
    SEC                         ; EF7F
    SBC $0F                     ; EF80
    STA $12                     ; EF82
    LDA $0850,X                 ; EF84
    SBC #$00                    ; EF87
    STA $13                     ; EF89
    LDA $08C0,X                 ; EF8B
    AND #$40                    ; EF8E
    CMP #$40                    ; EF90
    LDA $0A90,X                 ; EF92
    BCC LEF9A                   ; EF95
    LDA $0A70,X                 ; EF97
LEF9A:
    CLC                         ; EF9A
    ADC EVTXPosiL,X             ; EF9B
    STA $14                     ; EF9E
    LDA $0880,X                 ; EFA0
    ADC #$00                    ; EFA3
    STA $15                     ; EFA5
    RTS                         ; EFA7
    LDA $08C0,X                 ; EFA8
    AND #$80                    ; EFAB
    CMP #$80                    ; EFAD
    LDA $0A60,X                 ; EFAF
    BCC LEFB7                   ; EFB2
    LDA $0A80,X                 ; EFB4
LEFB7:
    STA $0F                     ; EFB7
    LDA EVTYPosiL,X             ; EFB9
    SEC                         ; EFBC
    SBC $0F                     ; EFBD
    STA $12                     ; EFBF
    LDA $0850,X                 ; EFC1
    SBC #$00                    ; EFC4
    STA $13                     ; EFC6
    LDA $08C0,X                 ; EFC8
    AND #$40                    ; EFCB
    CMP #$40                    ; EFCD
    LDA $0A70,X                 ; EFCF
    BCC LEFD7                   ; EFD2
    LDA $0A90,X                 ; EFD4
LEFD7:
    STA $0F                     ; EFD7
    LDA EVTXPosiL,X             ; EFD9
    SEC                         ; EFDC
    SBC $0F                     ; EFDD
    STA $14                     ; EFDF
    LDA $0880,X                 ; EFE1
    SBC #$00                    ; EFE4
    STA $15                     ; EFE6
    RTS                         ; EFE8
    .byte $A9,$00,$85,$0E,$20,$F6,$EF,$B0,$03,$20,$F4,$F0,$60
    LDA $0BE0,X                 ; EFF6
    CMP #$FF                    ; EFF9
    BNE LEFFF                   ; EFFB
    CLC                         ; EFFD
    RTS                         ; EFFE
LEFFF:
    TAY                         ; EFFF
    LDA $09D0,Y                 ; F000
    AND #$30                    ; F003
    BNE LF009                   ; F005
    CLC                         ; F007
    RTS                         ; F008
LF009:
    LDA $08C0,Y                 ; F009
    AND #$80                    ; F00C
    CMP #$80                    ; F00E
    LDA $0BC0,Y                 ; F010
    BCC LF018                   ; F013
    LDA $0BA0,Y                 ; F015
LF018:
    CLC                         ; F018
    ADC EVTYPosiL,Y             ; F019
    CLC                         ; F01C
    SBC $13                     ; F01D
    BCS LF023                   ; F01F
    CLC                         ; F021
    RTS                         ; F022
LF023:
    LDA $08C0,Y                 ; F023
    AND #$80                    ; F026
    CMP #$80                    ; F028
    LDA $0BA0,Y                 ; F02A
    BCC LF032                   ; F02D
    LDA $0BC0,Y                 ; F02F
LF032:
    EOR #$FF                    ; F032
    CLC                         ; F034
    ADC #$01                    ; F035
    CLC                         ; F037
    ADC EVTYPosiL,Y             ; F038
    SEC                         ; F03B
    SBC $13                     ; F03C
    BCC LF042                   ; F03E
    CLC                         ; F040
    RTS                         ; F041
LF042:
    EOR #$FF                    ; F042
    CLC                         ; F044
    ADC #$01                    ; F045
    LSR A                       ; F047
    LSR A                       ; F048
    LSR A                       ; F049
    STA $07                     ; F04A
    LDA $08C0,Y                 ; F04C
    AND #$40                    ; F04F
    CMP #$40                    ; F051
    LDA $0BD0,Y                 ; F053
    BCC LF05B                   ; F056
    LDA $0BB0,Y                 ; F058
LF05B:
    CLC                         ; F05B
    ADC EVTXPosiL,Y             ; F05C
    CLC                         ; F05F
    SBC $12                     ; F060
    BCS LF066                   ; F062
    CLC                         ; F064
    RTS                         ; F065
LF066:
    LDA $08C0,Y                 ; F066
    AND #$40                    ; F069
    CMP #$40                    ; F06B
    LDA $0BB0,Y                 ; F06D
    BCC LF075                   ; F070
    LDA $0BC0,Y                 ; F072
LF075:
    EOR #$FF                    ; F075
    CLC                         ; F077
    ADC #$01                    ; F078
    CLC                         ; F07A
    ADC EVTXPosiL,Y             ; F07B
    SEC                         ; F07E
    SBC $12                     ; F07F
    BCC LF085                   ; F081
    CLC                         ; F083
    RTS                         ; F084
LF085:
    EOR #$FF                    ; F085
    CLC                         ; F087
    ADC #$01                    ; F088
    LSR A                       ; F08A
    LSR A                       ; F08B
    LSR A                       ; F08C
    STA $06                     ; F08D
    LDA $0BA0,Y                 ; F08F
    CLC                         ; F092
    ADC $0BC0,Y                 ; F093
    LSR A                       ; F096
    LSR A                       ; F097
    LSR A                       ; F098
    STA $0F                     ; F099
    LDA $08C0,Y                 ; F09B
    AND #$80                    ; F09E
    BEQ LF0A9                   ; F0A0
    LDA $0F                     ; F0A2
    CLC                         ; F0A4
    SBC $07                     ; F0A5
    STA $07                     ; F0A7
LF0A9:
    LDA $0BB0,Y                 ; F0A9
    CLC                         ; F0AC
    ADC $0BD0,Y                 ; F0AD
    LSR A                       ; F0B0
    LSR A                       ; F0B1
    LSR A                       ; F0B2
    STA $0E                     ; F0B3
    LDA $08C0,Y                 ; F0B5
    AND #$40                    ; F0B8
    BEQ LF0C3                   ; F0BA
    LDA $0E                     ; F0BC
    CLC                         ; F0BE
    SBC $06                     ; F0BF
    STA $06                     ; F0C1
LF0C3:
    LDA $07                     ; F0C3
    BEQ LF0D2                   ; F0C5
    LDA $06                     ; F0C7
    CLC                         ; F0C9
    ADC $0E                     ; F0CA
    STA $06                     ; F0CC
    DEC $07                     ; F0CE
    BNE LF0C3                   ; F0D0
LF0D2:
    LDA EVTPROBank,Y            ; F0D2
    STA Addr8000Bank            ; F0D5
    JSR MapRom8000              ; F0D7
    LDA $0A40,Y                 ; F0DA
    STA $04                     ; F0DD
    LDA $0A50,Y                 ; F0DF
    STA $05                     ; F0E2
    LDY $06                     ; F0E4
    LDA ($04),Y                 ; F0E6
    STA $0E                     ; F0E8
    LDA EVTPROBank,X            ; F0EA
    STA Addr8000Bank            ; F0ED
    JSR MapRom8000              ; F0EF
    SEC                         ; F0F2
    RTS                         ; F0F3
    LDA $81                     ; F0F4
    STA Addr8000Bank            ; F0F6
    JSR MapRom8000              ; F0F8
    LDA $13                     ; F0FB
    STA $00                     ; F0FD
    LDA $6F                     ; F0FF
    STA $01                     ; F101
    JSR Multiply8x8             ; F103
    LDA $02                     ; F106
    CLC                         ; F108
    ADC $15                     ; F109
    ASL A                       ; F10B
    TAY                         ; F10C
    LDA ($78),Y                 ; F10D
    STA $04                     ; F10F
    INY                         ; F111
    LDA ($78),Y                 ; F112
    STA $05                     ; F114
    LDA $12                     ; F116
    AND #$F0                    ; F118
    STA $0F                     ; F11A
    LDA $14                     ; F11C
    LSR A                       ; F11E
    LSR A                       ; F11F
    LSR A                       ; F120
    LSR A                       ; F121
    CLC                         ; F122
    ADC $0F                     ; F123
    TAY                         ; F125
    LDA ($04),Y                 ; F126
    STA $04                     ; F128
    LDA #$00                    ; F12A
    STA $05                     ; F12C
    ASL $04                     ; F12E
    ROL $05                     ; F130
    ASL $04                     ; F132
    ROL $05                     ; F134
    LDA $04                     ; F136
    CLC                         ; F138
    ADC $7C                     ; F139
    STA $04                     ; F13B
    LDA $05                     ; F13D
    ADC $7D                     ; F13F
    STA $05                     ; F141
    LDA $12                     ; F143
    AND #$08                    ; F145
    LSR A                       ; F147
    LSR A                       ; F148
    STA $0F                     ; F149
    LDA $14                     ; F14B
    AND #$08                    ; F14D
    LSR A                       ; F14F
    LSR A                       ; F150
    LSR A                       ; F151
    CLC                         ; F152
    ADC $0F                     ; F153
    TAY                         ; F155
    LDA ($04),Y                 ; F156
    STA $0E                     ; F158
    RTS                         ; F15A
    .byte $A9,$00,$20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$74
    .byte $F1,$53,$F2,$5D,$F2,$5F,$F2,$7A,$F2,$A9,$F8,$20,$3A,$EE,$20,$E9
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$F8,$9D
    .byte $40,$08,$BD,$50,$08,$69,$FF,$9D,$50,$08,$20,$5F,$F2,$60,$A9,$F8
    .byte $20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$40
    .byte $08,$18,$69,$F8,$9D,$40,$08,$BD,$50,$08,$69,$FF,$9D,$50,$08,$20
    .byte $7A,$F2,$60,$A9,$08,$20,$3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69
    .byte $00,$9D,$50,$08,$20,$53,$F2,$60,$A9,$08,$20,$3A,$EE,$20,$E9,$EF
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$40,$08,$18,$69,$08,$9D,$40
    .byte $08,$BD,$50,$08,$69,$00,$9D,$50,$08,$20,$5F,$F2,$60,$A9,$08,$20
    .byte $3A,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$40,$08
    .byte $18,$69,$08,$9D,$40,$08,$BD,$50,$08,$69,$00,$9D,$50,$08,$20,$7A
    .byte $F2,$60,$20,$F5,$EE,$20,$E9,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04
    .byte $20,$53,$F2,$60,$20,$2E,$EF,$20,$E9,$EF,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$04,$20,$53,$F2,$60,$18,$60
    LDA EVTYPosiL,X             ; F253
    AND #$F8                    ; F256
    STA EVTYPosiL,X             ; F258
    SEC                         ; F25B
    RTS                         ; F25C
    .byte $18,$60
    LDA EVTXPosiL,X             ; F25F
    AND #$07                    ; F262
    STA $10                     ; F264
    LDA EVTYPosiL,X             ; F266
    AND #$F8                    ; F269
    STA $11                     ; F26B
    LDA $11                     ; F26D
    CLC                         ; F26F
    ADC #$07                    ; F270
    SEC                         ; F272
    SBC $10                     ; F273
    STA EVTYPosiL,X             ; F275
    SEC                         ; F278
    RTS                         ; F279
    LDA EVTXPosiL,X             ; F27A
    AND #$07                    ; F27D
    STA $10                     ; F27F
    LDA EVTYPosiL,X             ; F281
    AND #$F8                    ; F284
    STA $11                     ; F286
    LDA $11                     ; F288
    CLC                         ; F28A
    ADC #$00                    ; F28B
    CLC                         ; F28D
    ADC $10                     ; F28E
    STA EVTYPosiL,X             ; F290
    SEC                         ; F293
    RTS                         ; F294
    .byte $BD,$20,$0B,$C9,$80,$B0,$16,$20,$F5,$EE,$20,$E9,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$1E,$20,$A2,$EC,$20,$84,$EC,$38,$60,$20,$2E,$EF
    .byte $20,$E9,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$08,$20,$A2,$EC,$20,$84
    .byte $EC,$38,$60,$18,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA PadHeld                 ; F2CA
    AND #$01                    ; F2CC
    BEQ LF2E3                   ; F2CE
    LDA PadHeld                 ; F2D0
    AND #$FD                    ; F2D2
    ORA #$01                    ; F2D4
    STA PadHeld                 ; F2D6
    LDA EVTConvert,X            ; F2D8
    AND #$FD                    ; F2DB
    ORA #$01                    ; F2DD
    STA EVTConvert,X            ; F2DF
    RTS                         ; F2E2
LF2E3:
    LDA PadHeld                 ; F2E3
    AND #$02                    ; F2E5
    BEQ LF2FB                   ; F2E7
    LDA PadHeld                 ; F2E9
    AND #$FD                    ; F2EB
    ORA #$01                    ; F2ED
    STA PadHeld                 ; F2EF
    LDA EVTConvert,X            ; F2F1
    AND #$FE                    ; F2F4
    ORA #$02                    ; F2F6
    STA EVTConvert,X            ; F2F8
LF2FB:
    RTS                         ; F2FB
; library code that never runs (static decode, see tools/libcode.py)
    LDA EVTConvert,X            ; F2FC
    AND #$01                    ; F2FF
    BEQ LF316                   ; F301
    LDA EVTConvert,X            ; F303
    AND #$FE                    ; F306
    STA EVTConvert,X            ; F308
    LDA $08C0,X                 ; F30B
    AND #$BF                    ; F30E
    AND #$FD                    ; F310
    STA $08C0,X                 ; F312
    RTS                         ; F315
LF316:
    LDA EVTConvert,X            ; F316
    AND #$02                    ; F319
    BEQ LF32F                   ; F31B
    LDA EVTConvert,X            ; F31D
    AND #$FD                    ; F320
    STA EVTConvert,X            ; F322
    LDA $08C0,X                 ; F325
    ORA #$40                    ; F328
    ORA #$02                    ; F32A
    STA $08C0,X                 ; F32C
LF32F:
    RTS                         ; F32F
    .byte $A5,$87,$C9,$80,$D0,$1D,$20,$54,$F3,$BD,$70,$09,$29,$40,$F0,$13
    .byte $20,$82,$F3,$20,$B8,$F3,$BD,$F0,$0A,$85,$7E,$BD,$20,$0B,$85,$7F
    .byte $20,$EE,$F3,$60,$BD,$20,$0B,$C9,$80,$B0,$10,$20,$F5,$EE,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$A2,$EC,$20,$84,$EC,$60,$BD,$20,$0B,$C9,$80
    .byte $90,$F9,$20,$2E,$EF,$A5,$12,$C9,$08,$B0,$06,$20,$A2,$EC,$20,$84
    .byte $EC,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0AF0,X                 ; F382
    CMP #$80                    ; F385
    BCS LF39C                   ; F387
    LDA $80                     ; F389
    AND #$04                    ; F38B
    BEQ LF396                   ; F38D
    LDA EVTYPosiL,X             ; F38F
    CMP #$78                    ; F392
    BCS LF39C                   ; F394
LF396:
    LDA #$00                    ; F396
    STA $0AF0,X                 ; F398
    RTS                         ; F39B
LF39C:
    LDA $0AF0,X                 ; F39C
    CMP #$80                    ; F39F
    BCC LF3B7                   ; F3A1
    LDA $80                     ; F3A3
    AND #$08                    ; F3A5
    BEQ LF3B2                   ; F3A7
    LDA EVTYPosiL,X             ; F3A9
    CMP #$78                    ; F3AC
    BEQ LF3B7                   ; F3AE
    BCC LF3B7                   ; F3B0
LF3B2:
    LDA #$00                    ; F3B2
    STA $0AF0,X                 ; F3B4
LF3B7:
    RTS                         ; F3B7
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0B20,X                 ; F3B8
    CMP #$80                    ; F3BB
    BCS LF3D2                   ; F3BD
    LDA $80                     ; F3BF
    AND #$01                    ; F3C1
    BEQ LF3CC                   ; F3C3
    LDA EVTXPosiL,X             ; F3C5
    CMP #$80                    ; F3C8
    BCS LF3D2                   ; F3CA
LF3CC:
    LDA #$00                    ; F3CC
    STA $0B20,X                 ; F3CE
    RTS                         ; F3D1
LF3D2:
    LDA $0B20,X                 ; F3D2
    CMP #$80                    ; F3D5
    BCC LF3ED                   ; F3D7
    LDA $80                     ; F3D9
    AND #$02                    ; F3DB
    BEQ LF3E8                   ; F3DD
    LDA EVTXPosiL,X             ; F3DF
    CMP #$80                    ; F3E2
    BEQ LF3ED                   ; F3E4
    BCC LF3ED                   ; F3E6
LF3E8:
    LDA #$00                    ; F3E8
    STA $0B20,X                 ; F3EA
LF3ED:
    RTS                         ; F3ED
    .byte $A5,$80,$29,$04,$F0,$13,$BD,$40,$08,$38,$E5,$7E,$C9,$78,$F0,$09
    .byte $90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08,$F0,$11,$BD
    .byte $40,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9,$01,$85,$7E
    .byte $A5,$80,$29,$04,$F0,$13,$BD,$70,$08,$38,$E5,$7F,$C9,$80,$F0,$09
    .byte $90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02,$F0,$11,$BD
    .byte $70,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9,$01,$85,$7F
    .byte $60,$20,$84,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D,$40,$09,$A9
    .byte $01,$9D,$50,$09,$A9,$00,$9D,$60,$09,$20,$FC,$F2,$60
; library code that never runs (static decode, see tools/libcode.py)
    LDA $0920,X                 ; F46B
    AND #$80                    ; F46E
    BEQ LF49B                   ; F470
    LDA EVTYPosiL,X             ; F472
    SEC                         ; F475
    SBC #$18                    ; F476
    CMP #$08                    ; F478
    BCS LF485                   ; F47A
    LDA #$00                    ; F47C
    STA $0920,X                 ; F47E
    STA $0930,X                 ; F481
    RTS                         ; F484
LF485:
    LDA PadHeld                 ; F485
    AND #$80                    ; F487
    BNE LF493                   ; F489
    LDA #$00                    ; F48B
    STA $0920,X                 ; F48D
    STA $0930,X                 ; F490
LF493:
    RTS                         ; F493
    .byte $BD,$20,$09,$29,$80,$D0,$0C
LF49B:
    LDA $0920,X                 ; F49B
    CMP #$07                    ; F49E
    BCC LF4A7                   ; F4A0
    LDA #$00                    ; F4A2
    STA $0910,X                 ; F4A4
LF4A7:
    RTS                         ; F4A7
DrawObjects:
    LDA NMIFlag                 ; F4A8
    ORA #$20                    ; F4AA
    STA NMIFlag                 ; F4AC
    LDX #$00                    ; F4AE
    STX $16                     ; F4B0
LF4B2:
    LDX $16                     ; F4B2
    LDA EVTConvert,X            ; F4B4
    AND #$C0                    ; F4B7
    BEQ LF50C                   ; F4B9
    LDA $08B0,X                 ; F4BB
    CMP #$FF                    ; F4BE
    BEQ LF50C                   ; F4C0
    LDA EVTSpeed,X              ; F4C2
    AND #$80                    ; F4C5
    BNE LF4E9                   ; F4C7
    LDA EVTYPosiL,X             ; F4C9
    SEC                         ; F4CC
    SBC $8C                     ; F4CD
    STA EVTDispY,X              ; F4CF
    LDA $0850,X                 ; F4D2
    SBC $8D                     ; F4D5
    BNE LF50C                   ; F4D7
    LDA EVTXPosiL,X             ; F4D9
    SEC                         ; F4DC
    SBC $8E                     ; F4DD
    STA EVTDispX,X              ; F4DF
    LDA $0880,X                 ; F4E2
    SBC $8F                     ; F4E5
    BNE LF50C                   ; F4E7
LF4E9:
    LDA EVTDispY,X              ; F4E9
    STA $0C06                   ; F4EC
    LDA EVTDispX,X              ; F4EF
    STA $0C08                   ; F4F2
    LDA $08C0,X                 ; F4F5
    STA $0C0B                   ; F4F8
    LDA $0AC0,X                 ; F4FB
    STA $0C10                   ; F4FE
    LDA $0AB0,X                 ; F501
    STA Addr8000Bank            ; F504
    JSR MapRom8000              ; F506
    JSR DrawObject              ; F509
LF50C:
    LDX $16                     ; F50C
    INX                         ; F50E
    STX $16                     ; F50F
    CPX #$10                    ; F511
    BNE LF4B2                   ; F513
    LDA NMIFlag                 ; F515
    AND #$DF                    ; F517
    STA NMIFlag                 ; F519
    RTS                         ; F51B
DrawObject:
    LDA $08B0,X                 ; F51C
    ASL A                       ; F51F
    TAY                         ; F520
    LDA $9000,Y                 ; F521
    STA $04                     ; F524
    LDA $9001,Y                 ; F526
    STA $05                     ; F529
    BCC LF537                   ; F52B
    LDA $9100,Y                 ; F52D
    STA $04                     ; F530
    LDA $9101,Y                 ; F532
    STA $05                     ; F535
LF537:
    LDA $09D0,X                 ; F537
    AND #$80                    ; F53A
    BEQ LF54F                   ; F53C
    JSR SetObjectChrBanks       ; F53E
    JSR SetObjectPalettes       ; F541
    JSR SetObjectHitbox         ; F544
    LDA $09D0,X                 ; F547
    AND #$7F                    ; F54A
    STA $09D0,X                 ; F54C
LF54F:
    JSR DrawObjectSprites       ; F54F
    RTS                         ; F552
SetObjectHitbox:
    LDY #$0A                    ; F553
    LDA ($04),Y                 ; F555
    STA $0A60,X                 ; F557
    INY                         ; F55A
    LDA ($04),Y                 ; F55B
    STA $0A70,X                 ; F55D
    INY                         ; F560
    LDA ($04),Y                 ; F561
    STA $0A80,X                 ; F563
    INY                         ; F566
    LDA ($04),Y                 ; F567
    STA $0A90,X                 ; F569
    INY                         ; F56C
    LDA ($04),Y                 ; F56D
    STA $0BA0,X                 ; F56F
    INY                         ; F572
    LDA ($04),Y                 ; F573
    STA $0BB0,X                 ; F575
    INY                         ; F578
    LDA ($04),Y                 ; F579
    STA $0BC0,X                 ; F57B
    INY                         ; F57E
    LDA ($04),Y                 ; F57F
    STA $0BD0,X                 ; F581
    RTS                         ; F584
SetObjectChrBanks:
    LDY #$00                    ; F585
    LDA ($04),Y                 ; F587
    STA $00                     ; F589
    INY                         ; F58B
    LDA ($04),Y                 ; F58C
    STA $01                     ; F58E
    LSR $01                     ; F590
    ROR $00                     ; F592
    LSR $01                     ; F594
    ROR $00                     ; F596
    LSR $01                     ; F598
    ROR $00                     ; F59A
    LSR $01                     ; F59C
    ROR $00                     ; F59E
    LSR $01                     ; F5A0
    ROR $00                     ; F5A2
    LSR $01                     ; F5A4
    ROR $00                     ; F5A6
    LDA Reg2010_Shadow          ; F5A8
    AND #$08                    ; F5AA
    BEQ LF5B9                   ; F5AC
    LDA LaunchChrBase           ; F5AE
    ASL A                       ; F5B0
    CLC                         ; F5B1
    .byte $69
; data region $1FF5B3-$1FF5B8 (code): code that decoded code at $F5B1 (bank 0FF) branches, falls or calls into; not decoded by disasm.py
    .byte $04,$18,$65,$00,$85,$00
LF5B9:
    LDA Reg2010_Shadow          ; F5B9
    AND #$08                    ; F5BB
    BNE LF5CD                   ; F5BD
    LDA LaunchChrBase           ; F5BF
    ASL A                       ; F5C1
    CLC                         ; F5C2
    ADC #$04                    ; F5C3
    ASL A                       ; F5C5
    ASL A                       ; F5C6
    ASL A                       ; F5C7
    CLC                         ; F5C8
    ADC $00                     ; F5C9
    STA $00                     ; F5CB
LF5CD:
    LDA $0C10                   ; F5CD
    AND #$07                    ; F5D0
    STA $01                     ; F5D2
    LDA $0C10                   ; F5D4
    AND #$F0                    ; F5D7
    LSR A                       ; F5D9
    LSR A                       ; F5DA
    LSR A                       ; F5DB
    LSR A                       ; F5DC
    LSR A                       ; F5DD
    LSR A                       ; F5DE
    TAY                         ; F5DF
LF5E0:
    LDA $00                     ; F5E0
    STA a:ChrBank1000,Y         ; F5E2
    INY                         ; F5E5
    TYA                         ; F5E6
    AND #$03                    ; F5E7
    TAY                         ; F5E9
    INC $00                     ; F5EA
    DEC $01                     ; F5EC
    BNE LF5E0                   ; F5EE
    RTS                         ; F5F0
SetObjectPalettes:
    LDX #$00                    ; F5F1
    LDY #$02                    ; F5F3
    STY $03                     ; F5F5
SetObjectPalettesNext:
    LDY $03                     ; F5F7
    LDA ($04),Y                 ; F5F9
    STA $00                     ; F5FB
    INY                         ; F5FD
    LDA ($04),Y                 ; F5FE
    STA $01                     ; F600
    INY                         ; F602
    STY $03                     ; F603
    LDA $00                     ; F605
    ORA $01                     ; F607
    BNE LF60E                   ; F609
    JMP LF69D                   ; F60B
LF60E:
    LDA $03                     ; F60E
    SEC                         ; F610
    SBC #$04                    ; F611
    ASL A                       ; F613
    CLC                         ; F614
    ADC #$10                    ; F615
    TAX                         ; F617
    LDY #$00                    ; F618
    INY                         ; F61A
    INX                         ; F61B
    LDA ($00),Y                 ; F61C
    INY                         ; F61E
    STA PaletteBuffer,X         ; F61F
    INX                         ; F622
    LDA ($00),Y                 ; F623
    INY                         ; F625
    STA PaletteBuffer,X         ; F626
    INX                         ; F629
    LDA ($00),Y                 ; F62A
    INY                         ; F62C
    STA PaletteBuffer,X         ; F62D
    INX                         ; F630
    TXA                         ; F631
    SEC                         ; F632
    SBC #$04                    ; F633
    CLC                         ; F635
    ADC #$20                    ; F636
    TAX                         ; F638
    LDA ($00),Y                 ; F639
    INY                         ; F63B
    STA PaletteBuffer,X         ; F63C
    INX                         ; F63F
    LDA ($00),Y                 ; F640
    INY                         ; F642
    STA PaletteBuffer,X         ; F643
    INX                         ; F646
    LDA ($00),Y                 ; F647
    INY                         ; F649
    STA PaletteBuffer,X         ; F64A
    INX                         ; F64D
    LDA ($00),Y                 ; F64E
    INY                         ; F650
    STA PaletteBuffer,X         ; F651
    INX                         ; F654
    TXA                         ; F655
    SEC                         ; F656
    SBC #$04                    ; F657
    CLC                         ; F659
    ADC #$20                    ; F65A
    TAX                         ; F65C
    LDA ($00),Y                 ; F65D
    INY                         ; F65F
    STA PaletteBuffer,X         ; F660
    INX                         ; F663
    LDA ($00),Y                 ; F664
    INY                         ; F666
    STA PaletteBuffer,X         ; F667
    INX                         ; F66A
    LDA ($00),Y                 ; F66B
    INY                         ; F66D
    STA PaletteBuffer,X         ; F66E
    INX                         ; F671
    LDA ($00),Y                 ; F672
    INY                         ; F674
    STA PaletteBuffer,X         ; F675
    INX                         ; F678
    TXA                         ; F679
    SEC                         ; F67A
    SBC #$04                    ; F67B
    CLC                         ; F67D
    ADC #$20                    ; F67E
    TAX                         ; F680
    LDA ($00),Y                 ; F681
    INY                         ; F683
    STA PaletteBuffer,X         ; F684
    INX                         ; F687
    LDA ($00),Y                 ; F688
    INY                         ; F68A
    STA PaletteBuffer,X         ; F68B
    INX                         ; F68E
    LDA ($00),Y                 ; F68F
    INY                         ; F691
    STA PaletteBuffer,X         ; F692
    INX                         ; F695
    LDA ($00),Y                 ; F696
    INY                         ; F698
    STA PaletteBuffer,X         ; F699
    INX                         ; F69C
LF69D:
    LDY $03                     ; F69D
    CPY #$0A                    ; F69F
    BEQ LF6A6                   ; F6A1
    JMP SetObjectPalettesNext   ; F6A3
LF6A6:
    LDX $16                     ; F6A6
    RTS                         ; F6A8
DrawObjectSprites:
    LDY #$13                    ; F6A9
    LDA ($04),Y                 ; F6AB
    STA $06                     ; F6AD
    INY                         ; F6AF
LF6B0:
    LDX $38                     ; F6B0
    LDA ($04),Y                 ; F6B2
    CLC                         ; F6B4
    ADC $0C06                   ; F6B5
    STA OAMBuffer,X             ; F6B8
    INY                         ; F6BB
    LDA ($04),Y                 ; F6BC
    CLC                         ; F6BE
    ADC $0C08                   ; F6BF
    STA $0203,X                 ; F6C2
    INY                         ; F6C5
    LDA $0C10                   ; F6C6
    AND #$F0                    ; F6C9
    CLC                         ; F6CB
    ADC ($04),Y                 ; F6CC
    STA $0201,X                 ; F6CE
    INY                         ; F6D1
    LDA $0C0B                   ; F6D2
    AND #$21                    ; F6D5
    EOR ($04),Y                 ; F6D7
    STA $0202,X                 ; F6D9
    INY                         ; F6DC
    LDA $0C08                   ; F6DD
    SEC                         ; F6E0
    SBC $0203,X                 ; F6E1
    BCS LF6E8                   ; F6E4
    EOR #$FF                    ; F6E6
LF6E8:
    CMP #$80                    ; F6E8
    BCC LF6F1                   ; F6EA
    LDA #$F4                    ; F6EC
    STA OAMBuffer,X             ; F6EE
LF6F1:
    LDA $38                     ; F6F1
    CLC                         ; F6F3
    ADC #$C4                    ; F6F4
    STA $38                     ; F6F6
    DEC $06                     ; F6F8
    BNE LF6B0                   ; F6FA
    RTS                         ; F6FC
ClrACTFun:
    LDA #$F8                    ; F6FD
    STA OAMBuffer               ; F6FF
    STA $0204                   ; F702
    STA $0208                   ; F705
    STA $020C                   ; F708
    STA $0210                   ; F70B
    STA $0214                   ; F70E
    STA $0218                   ; F711
    STA $021C                   ; F714
    STA $0220                   ; F717
    STA $0224                   ; F71A
    STA $0228                   ; F71D
    STA $022C                   ; F720
    STA $0230                   ; F723
    STA $0234                   ; F726
    STA $0238                   ; F729
    STA $023C                   ; F72C
    STA $0240                   ; F72F
    STA $0244                   ; F732
    STA $0248                   ; F735
    STA $024C                   ; F738
    STA $0250                   ; F73B
    STA $0254                   ; F73E
    STA $0258                   ; F741
    STA $025C                   ; F744
    STA $0260                   ; F747
    STA $0264                   ; F74A
    STA $0268                   ; F74D
    STA $026C                   ; F750
    STA $0270                   ; F753
    STA $0274                   ; F756
    STA $0278                   ; F759
    STA $027C                   ; F75C
    STA $0280                   ; F75F
    STA $0284                   ; F762
    STA $0288                   ; F765
    STA $028C                   ; F768
    STA $0290                   ; F76B
    STA $0294                   ; F76E
    STA $0298                   ; F771
    STA $029C                   ; F774
    STA $02A0                   ; F777
    STA $02A4                   ; F77A
    STA $02A8                   ; F77D
    STA $02AC                   ; F780
    STA $02B0                   ; F783
    STA $02B4                   ; F786
    STA $02B8                   ; F789
    STA $02BC                   ; F78C
    STA $02C0                   ; F78F
    STA $02C4                   ; F792
    STA $02C8                   ; F795
    STA $02CC                   ; F798
    STA $02D0                   ; F79B
    STA $02D4                   ; F79E
    STA $02D8                   ; F7A1
    STA $02DC                   ; F7A4
    STA $02E0                   ; F7A7
    STA $02E4                   ; F7AA
    STA $02E8                   ; F7AD
    STA $02EC                   ; F7B0
    STA $02F0                   ; F7B3
    STA $02F4                   ; F7B6
    STA $02F8                   ; F7B9
    STA $02FC                   ; F7BC
    LDA $38                     ; F7BF
    CLC                         ; F7C1
    ADC #$4C                    ; F7C2
    STA $38                     ; F7C4
    RTS                         ; F7C6
DrawSpriteByIndex:
    ASL A                       ; F7C7
    TAY                         ; F7C8
    LDA $9000,Y                 ; F7C9
    STA $04                     ; F7CC
    LDA $9001,Y                 ; F7CE
    STA $05                     ; F7D1
    BCC LF7DF                   ; F7D3
    LDA $9100,Y                 ; F7D5
    STA $04                     ; F7D8
    LDA $9101,Y                 ; F7DA
    STA $05                     ; F7DD
LF7DF:
    JSR DrawObjectSprites       ; F7DF
    RTS                         ; F7E2
    .byte $20,$F0,$F7,$20,$F8,$F7,$20,$00,$F8,$20,$08,$F8,$60,$A0,$00,$A2
    .byte $00,$20,$10,$F8,$60,$A0,$10,$A2,$04,$20,$10,$F8,$60,$A0,$20,$A2
    .byte $08,$20,$10,$F8,$60,$A0,$30,$A2,$0C,$20,$10,$F8,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F810
    STA $0410,X                 ; F812
    INY                         ; F815
    LDA ($04),Y                 ; F816
    STA $0411,X                 ; F818
    INY                         ; F81B
    LDA ($04),Y                 ; F81C
    STA $0412,X                 ; F81E
    INY                         ; F821
    LDA ($04),Y                 ; F822
    STA $0413,X                 ; F824
    INY                         ; F827
    LDA ($04),Y                 ; F828
    STA $0430,X                 ; F82A
    INY                         ; F82D
    LDA ($04),Y                 ; F82E
    STA $0431,X                 ; F830
    INY                         ; F833
    LDA ($04),Y                 ; F834
    STA $0432,X                 ; F836
    INY                         ; F839
    LDA ($04),Y                 ; F83A
    STA $0433,X                 ; F83C
    INY                         ; F83F
    LDA ($04),Y                 ; F840
    STA $0450,X                 ; F842
    INY                         ; F845
    LDA ($04),Y                 ; F846
    STA $0451,X                 ; F848
    INY                         ; F84B
    LDA ($04),Y                 ; F84C
    STA $0452,X                 ; F84E
    INY                         ; F851
    LDA ($04),Y                 ; F852
    STA $0453,X                 ; F854
    INY                         ; F857
    LDA ($04),Y                 ; F858
    STA $0470,X                 ; F85A
    INY                         ; F85D
    LDA ($04),Y                 ; F85E
    STA $0471,X                 ; F860
    INY                         ; F863
    LDA ($04),Y                 ; F864
    STA $0472,X                 ; F866
    INY                         ; F869
    LDA ($04),Y                 ; F86A
    STA $0473,X                 ; F86C
    LDA PaletteBuffer,X         ; F86F
    STA $0410,X                 ; F872
    RTS                         ; F875
ProMain:
    CLD                         ; F876
    SEI                         ; F877
    LDX #$FF                    ; F878
    TXS                         ; F87A
    LDA #$00                    ; F87B
    STA PPUCTRL                 ; F87D
    STA PPUMASK                 ; F880
    STA PPUSCROLL               ; F883
    STA PPUSCROLL               ; F886
    STA VT_TIMER_IRQOFF         ; F889
    LDX #$02                    ; F88C
LF88E:
    BIT PPUSTATUS               ; F88E
    BPL LF88E                   ; F891
LF893:
    BIT PPUSTATUS               ; F893
    BMI LF893                   ; F896
    DEX                         ; F898
    BNE LF88E                   ; F899
    LDA #$C0                    ; F89B
    STA JOY2                    ; F89D
    LDX #$00                    ; F8A0
    LDA #$3F                    ; F8A2
    STA PPUADDR                 ; F8A4
    LDA #$00                    ; F8A7
    STA PPUADDR                 ; F8A9
LF8AC:
    LDA #$3F                    ; F8AC
    STA PPUDATA                 ; F8AE
    DEX                         ; F8B1
    BNE LF8AC                   ; F8B2
    LDA #$20                    ; F8B4
    STA PPUADDR                 ; F8B6
    LDA #$00                    ; F8B9
    STA PPUADDR                 ; F8BB
    LDX #$00                    ; F8BE
    LDY #$00                    ; F8C0
LF8C2:
    LDA #$00                    ; F8C2
    STA PPUDATA                 ; F8C4
    INY                         ; F8C7
    BNE LF8C2                   ; F8C8
    INX                         ; F8CA
    CPX #$10                    ; F8CB
    BNE LF8C2                   ; F8CD
    LDA #$00                    ; F8CF
    LDX #$00                    ; F8D1
LF8D3:
    STA $00,X                   ; F8D3
    STA OAMBuffer,X             ; F8D5
    STA VramQueue,X             ; F8D8
    STA PaletteBuffer,X         ; F8DB
    STA $0500,X                 ; F8DE
    STA $0600,X                 ; F8E1
    STA $0700,X                 ; F8E4
    INX                         ; F8E7
    BNE LF8D3                   ; F8E8
    LDA $01FD                   ; F8EA
    STA Reg2018_Shadow          ; F8ED
    LDA $01FE                   ; F8EF
    STA LaunchChrBase           ; F8F2
    LDA $01FF                   ; F8F4
    STA LaunchSubGame           ; F8F7
    LDA #$00                    ; F8F9
    STA SND_CHN                 ; F8FB
    LDA #<NMIAPPFun             ; F8FE
    STA NMIFunPtr               ; F900
    LDA #>NMIAPPFun             ; F902
    STA $3D                     ; F904
    LDA #<LFAB6                 ; F906
    STA IRQFunPtr               ; F908
    LDA #>LFAB6                 ; F90A
    STA $3B                     ; F90C
    LDA #$00                    ; F90E
    STA IRQEnable               ; F910
    LDA #$FF                    ; F912
    STA PortC000Val             ; F914
    LDA #$80                    ; F916
    STA PPUCTRL                 ; F918
    LDA #$1E                    ; F91B
    STA PPUMASK                 ; F91D
    CLI                         ; F920
PM_L0:
    LDA NMIFlag                 ; F921
    ORA #$80                    ; F923
    STA NMIFlag                 ; F925
    JSR ClrACTFun               ; F927
    JSR BiosKeyFun              ; F92A
    JSR AllEVTCVTFun            ; F92D
    JSR AllEVTPosiFun           ; F930
    JSR SpawnMapObjects         ; F933
    JSR RunStateMachine         ; F936
    JSR CheckPlayerHitsSlots1to13; F939
    JSR PlayerRunFun            ; F93C
    JSR UpdateMapScroll         ; F93F
    LDA $9000                   ; F942
    JSR AllEVTRunFunFrom1       ; F945
    JSR AllEVTActFunBanked      ; F948
    JSR ClearHitFlags           ; F94B
    LDA B0FC_A000               ; F94E
    JSR DrawObjects             ; F951
    LDA NMIFlag                 ; F954
    AND #$7F                    ; F956
    STA NMIFlag                 ; F958
    JSR WaitNMI                 ; F95A
    JMP PM_L0                   ; F95D
AllEVTCVTFun:
    LDX #$00                    ; F960
LF962:
    LDA EVTConvert,X            ; F962
    AND #$80                    ; F965
    BEQ LF974                   ; F967
    LDA EVTPROBank,X            ; F969
    STA AddrA000Bank            ; F96C
    JSR MapRomA000              ; F96E
    JSR EVTCVTFun               ; F971
LF974:
    INX                         ; F974
    CPX #$10                    ; F975
    BNE LF962                   ; F977
    RTS                         ; F979
AllEVTPosiFun:
    LDX #$00                    ; F97A
LF97C:
    LDA EVTConvert,X            ; F97C
    AND #$40                    ; F97F
    BEQ LF986                   ; F981
    JSR EVTPosiFun              ; F983
LF986:
    INX                         ; F986
    CPX #$10                    ; F987
    BNE LF97C                   ; F989
    RTS                         ; F98B
PlayerRunFun:
    LDX #$00                    ; F98C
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
    CPX #$01                    ; F9A1
    BNE LF98E                   ; F9A3
    RTS                         ; F9A5
AllEVTRunFunFrom1:
    LDX #$01                    ; F9A6
LF9A8:
    LDA EVTConvert,X            ; F9A8
    AND #$40                    ; F9AB
    BEQ LF9BA                   ; F9AD
    LDA EVTPROBank,X            ; F9AF
    STA AddrA000Bank            ; F9B2
    JSR MapRomA000              ; F9B4
    JSR EVTRunFun               ; F9B7
LF9BA:
    INX                         ; F9BA
    CPX #$10                    ; F9BB
    BNE LF9A8                   ; F9BD
    RTS                         ; F9BF
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9C0
    AND #$F7                    ; F9C2
    STA NMIFlag                 ; F9C4
    LDX #$00                    ; F9C6
LF9C8:
    LDA EVTConvert,X            ; F9C8
    AND #$40                    ; F9CB
    BEQ LF9DA                   ; F9CD
    LDA EVTPROBank,X            ; F9CF
    STA AddrA000Bank            ; F9D2
    JSR MapRomA000              ; F9D4
    JSR EVTActFun               ; F9D7
LF9DA:
    INX                         ; F9DA
    CPX #$10                    ; F9DB
    BNE LF9C8                   ; F9DD
    RTS                         ; F9DF
AllEVTDispFun:
; library code that never runs (static decode, see tools/libcode.py)
    LDX #$00                    ; F9E0
LF9E2:
    LDA EVTConvert,X            ; F9E2
    AND #$40                    ; F9E5
    BEQ LF9FC                   ; F9E7
    LDA EVTSpeed,X              ; F9E9
    AND #$80                    ; F9EC
    BNE LF9FC                   ; F9EE
    LDA EVTYPosiL,X             ; F9F0
    STA EVTDispY,X              ; F9F3
    LDA EVTXPosiL,X             ; F9F6
    STA EVTDispX,X              ; F9F9
LF9FC:
    INX                         ; F9FC
    CPX #$10                    ; F9FD
    BNE LF9E2                   ; F9FF
    RTS                         ; FA01
NMI:
    PHP                         ; FA02
    PHA                         ; FA03
    TXA                         ; FA04
    PHA                         ; FA05
    TYA                         ; FA06
    PHA                         ; FA07
    JSR JmpNMIFunPtr            ; FA08
    LDA Addr8000Bank            ; FA0B
    PHA                         ; FA0D
    LDA #$1A                    ; FA0E
    STA Addr8000Bank            ; FA10
    JSR MapRom8000              ; FA12
    JSR RunSoundDriver          ; FA15
    PLA                         ; FA18
    STA Addr8000Bank            ; FA19
    JSR MapRom8000              ; FA1B
    PLA                         ; FA1E
    TAY                         ; FA1F
    PLA                         ; FA20
    TAX                         ; FA21
    PLA                         ; FA22
    PLP                         ; FA23
    RTI                         ; FA24
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA25
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA29
    LDA #$00                    ; FA2C
    STA $29                     ; FA2E
    STA $2A                     ; FA30
    STA $2B                     ; FA32
    JSR SetTimerIrq             ; FA34
    LDA PPUCTRL_Shadow          ; FA37
    AND #$7F                    ; FA39
    STA PPUCTRL                 ; FA3B
    LDA PPUMASK_Shadow          ; FA3E
    AND #$E7                    ; FA40
    STA PPUMASK                 ; FA42
    LDA NMIFlag                 ; FA45
    AND #$80                    ; FA47
    BNE LFA7C                   ; FA49
    LDA FrameCounter            ; FA4B
    CLC                         ; FA4D
    ADC #$01                    ; FA4E
    STA FrameCounter            ; FA50
    LDA $27                     ; FA52
    ADC #$00                    ; FA54
    STA $27                     ; FA56
    LDA $28                     ; FA58
    ADC #$00                    ; FA5A
    STA $28                     ; FA5C
    JSR WriteChrBanks           ; FA5E
    JSR NmiVramBurst            ; FA61
    JSR NmiVramColumnBurst      ; FA64
    JSR FlushVramQueue          ; FA67
    JSR UploadPalette           ; FA6A
    LDA #$00                    ; FA6D
    STA VT_DMACTRL              ; FA6F
    LDA #$00                    ; FA72
    STA OAMADDR                 ; FA74
    LDA #$02                    ; FA77
    STA OAMDMA                  ; FA79
LFA7C:
    LDA ScrollX                 ; FA7C
    STA PPUSCROLL               ; FA7E
    LDA ScrollY                 ; FA81
    STA PPUSCROLL               ; FA83
    LDA Reg4106_Shadow          ; FA86
    STA VT_4106                 ; FA88
    LDA Reg2010_Shadow          ; FA8B
    STA VT_GFXCTRL1             ; FA8D
    LDA Reg2018_Shadow          ; FA90
    STA VT_CHR_VA18             ; FA92
    LDA PPUCTRL_Shadow          ; FA95
    ORA #$80                    ; FA97
    STA PPUCTRL                 ; FA99
    LDA PPUMASK_Shadow          ; FA9C
    STA PPUMASK                 ; FA9E
    RTS                         ; FAA1
IRQ:
    PHP                         ; FAA2
    PHA                         ; FAA3
    TXA                         ; FAA4
    PHA                         ; FAA5
    TYA                         ; FAA6
    PHA                         ; FAA7
    JSR JmpIRQFunPtr            ; FAA8
    PLA                         ; FAAB
    TAY                         ; FAAC
    PLA                         ; FAAD
    TAX                         ; FAAE
    PLA                         ; FAAF
    PLP                         ; FAB0
    RTI                         ; FAB1
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FAB2
    .byte $60
LFAB6:
    LDY #$0A                    ; FAB6
LFAB8:
    DEY                         ; FAB8
    BNE LFAB8                   ; FAB9
    LDA #$00                    ; FABB
    STA VT_TIMER_IRQOFF         ; FABD
    LDA $1C                     ; FAC0
    STA PPUADDR                 ; FAC2
    LDA $1D                     ; FAC5
    STA PPUADDR                 ; FAC7
    LDA $22                     ; FACA
    STA PPUSCROLL               ; FACC
    LDA $23                     ; FACF
    STA PPUSCROLL               ; FAD1
    LDA $20                     ; FAD4
    STA PPUCTRL                 ; FAD6
    LDA $21                     ; FAD9
    STA PPUMASK                 ; FADB
    RTS                         ; FADE
LFADF:
    .byte $00
LFAE0:
    .byte $00
LFAE1:
    .byte $00
LFAE2:
    .byte $00
LFAE3:
    .byte $00
LFAE4:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FAE5
    CLD                         ; FAE7
    SEI                         ; FAE8
    LDX #$FF                    ; FAE9
    TXS                         ; FAEB
    LDA #$00                    ; FAEC
    STA PPUCTRL                 ; FAEE
    STA PPUMASK                 ; FAF1
    STA PPUSCROLL               ; FAF4
    STA PPUSCROLL               ; FAF7
    STA VT_TIMER_IRQOFF         ; FAFA
    LDA #$00                    ; FAFD
    STA SND_CHN                 ; FAFF
    LDA #$C0                    ; FB02
    STA JOY2                    ; FB04
LFB07:
    LDA PPUSTATUS               ; FB07
    BMI LFB07                   ; FB0A
LFB0C:
    LDA PPUSTATUS               ; FB0C
    BPL LFB0C                   ; FB0F
    LDA #$3F                    ; FB11
    STA PPUADDR                 ; FB13
    LDA #$00                    ; FB16
    STA PPUADDR                 ; FB18
    LDX #$00                    ; FB1B
LFB1D:
    LDA #$0E                    ; FB1D
    STA PPUDATA                 ; FB1F
    INX                         ; FB22
    BNE LFB1D                   ; FB23
    TYA                         ; FB25
    PHA                         ; FB26
    LDA LFADF,Y                 ; FB27
    PHA                         ; FB2A
    LDA LFAE0,Y                 ; FB2B
    PHA                         ; FB2E
    LDA LFAE1,Y                 ; FB2F
    PHA                         ; FB32
    LDA LFAE2,Y                 ; FB33
    PHA                         ; FB36
    LDA LFAE3,Y                 ; FB37
    PHA                         ; FB3A
    LDA LFAE4,Y                 ; FB3B
    PHA                         ; FB3E
    LDX #$00                    ; FB3F
LFB41:
    LDA LFB53,X                 ; FB41
    STA $0100,X                 ; FB44
    INX                         ; FB47
    TXA                         ; FB48
    CLC                         ; FB49
    ADC #$53                    ; FB4A
    CMP #$7F                    ; FB4C
    BNE LFB41                   ; FB4E
    JMP $0100                   ; FB50
LFB53:
    .incbin "baserom.bin", $1FFB53, $04A7   ; 3% read by CPU
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
