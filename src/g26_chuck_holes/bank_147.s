; Chuck Holes -- bank $147, file $28E000-$28FFFF, CPU $E000-$FFFF
; code 4145 bytes, CPU data 38, graphics 4, untouched 5508
.segment "BANK_147"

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
UploadMapColumn:
; as UploadMapColumn in Fungi with the request bit 5 in $87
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
; data region $28E2FB-$28E369 (code): code that decoded code at $E2FA (bank 147) branches, falls or calls into; not decoded by disasm.py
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
; if IRQEnable: PortC000Val to VT_TIMER_PRELOAD and VT_TIMER_RELOAD, else write VT_TIMER_IRQOFF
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
    .incbin "baserom.bin", $28E481, $0466   ; 0% read by CPU
HandlePause:
; Start toggles $3F; while paused, read the pads and draw the objects without running them
    LDA $3F                     ; E8E7
    BEQ LE8F0                   ; E8E9
    CMP #$FF                    ; E8EB
    BNE LE8FE                   ; E8ED
    RTS                         ; E8EF
LE8F0:
    LDA PadPressed              ; E8F0
    AND #$10                    ; E8F2
    BEQ LE920                   ; E8F4
    JSR $A520                   ; E8F6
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
    LDA NMIFlag                 ; E90D
    AND #$7F                    ; E90F
    STA NMIFlag                 ; E911
    JSR WaitNMI                 ; E913
    LDA PadPressed              ; E916
    AND #$10                    ; E918
    BEQ LE8FE                   ; E91A
    LDA #$00                    ; E91C
    STA $3F                     ; E91E
LE920:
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
    LDA $0A56,X                 ; E93B
    AND #$80                    ; E93E
    BEQ LE93A                   ; E940
    LDA EVTType,X               ; E942
    ASL A                       ; E945
    TAY                         ; E946
    LDA $A001,Y                 ; E947
    STA $02                     ; E94A
    LDA $A002,Y                 ; E94C
    STA $03                     ; E94F
    BCC LE95D                   ; E951
    LDA $A101,Y                 ; E953
    STA $02                     ; E956
    LDA $A102,Y                 ; E958
    STA $03                     ; E95B
LE95D:
    LDA $0834,X                 ; E95D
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
    LDA $0834,X                 ; E97B
    AND #$0F                    ; E97E
    ASL A                       ; E980
    TAY                         ; E981
    LDA ($04),Y                 ; E982
    STA $02                     ; E984
    INY                         ; E986
    LDA ($04),Y                 ; E987
    STA $03                     ; E989
    LDA $081A,X                 ; E98B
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
    STA $0B74,X                 ; E9A6
    INY                         ; E9A9
    LDA ($04),Y                 ; E9AA
    STA $0B8E,X                 ; E9AC
    INY                         ; E9AF
    LDA ($04),Y                 ; E9B0
    STA $096C,X                 ; E9B2
    INY                         ; E9B5
    LDA ($04),Y                 ; E9B6
    STA $09A0,X                 ; E9B8
    INY                         ; E9BB
    LDA $0A56,X                 ; E9BC
    AND #$20                    ; E9BF
    BNE LE9DA                   ; E9C1
    LDA #$00                    ; E9C3
    STA $0D48,X                 ; E9C5
    STA $0D62,X                 ; E9C8
    STA $0D7C,X                 ; E9CB
    STA $0D96,X                 ; E9CE
    STA $0DB0,X                 ; E9D1
    STA $0DCA,X                 ; E9D4
    JSR SetObjectSpeed          ; E9D7
LE9DA:
    LDA $0A56,X                 ; E9DA
    AND #$10                    ; E9DD
    BNE LE9EB                   ; E9DF
    LDA #$00                    ; E9E1
    STA $0952,X                 ; E9E3
    LDA #$00                    ; E9E6
    STA $0986,X                 ; E9E8
LE9EB:
    LDA $04                     ; E9EB
    CLC                         ; E9ED
    ADC #$08                    ; E9EE
    STA $0B40,X                 ; E9F0
    LDA $05                     ; E9F3
    ADC #$00                    ; E9F5
    STA $0B5A,X                 ; E9F7
    LDA #$40                    ; E9FA
    STA $0A56,X                 ; E9FC
    RTS                         ; E9FF
EVTRunFun:
; jumps to the object's handler ($0B74/$0B8E)
    LDA $0B74,X                 ; EA00
    STA $04                     ; EA03
    LDA $0B8E,X                 ; EA05
    STA $05                     ; EA08
    JMP ($0004)                 ; EA0A
    .byte $60
ClearObject:
    LDA #$FF                    ; EA0E
    STA EVTType,X               ; EA10
    LDA #$FF                    ; EA13
    STA $0E4C,X                 ; EA15
    LDA #$FF                    ; EA18
    STA $091E,X                 ; EA1A
    LDA #$00                    ; EA1D
    STA $0AF2,X                 ; EA1F
    LDA #$00                    ; EA22
    STA $0B0C,X                 ; EA24
    LDA #$00                    ; EA27
    STA $0A8A,X                 ; EA29
    LDA #$00                    ; EA2C
    STA $0834,X                 ; EA2E
    LDA #$00                    ; EA31
    STA $0BDC,X                 ; EA33
    LDA #$00                    ; EA36
    STA $0BF6,X                 ; EA38
    LDA #$00                    ; EA3B
    STA $0C10,X                 ; EA3D
    LDA #$00                    ; EA40
    STA $0C2A,X                 ; EA42
    LDA #$00                    ; EA45
    STA $0A56,X                 ; EA47
    RTS                         ; EA4A
EVTActFun:
    LDA $0B40,X                 ; EA4B
    STA $04                     ; EA4E
    LDA $0B5A,X                 ; EA50
    STA $05                     ; EA53
    LDA $0986,X                 ; EA55
    TAY                         ; EA58
    LDA ($04),Y                 ; EA59
    CMP $091E,X                 ; EA5B
    BEQ LEA87                   ; EA5E
    LDA $0C78,X                 ; EA60
    AND #$08                    ; EA63
    BEQ LEA6E                   ; EA65
    LDA $091E,X                 ; EA67
    CMP #$FF                    ; EA6A
    BNE LEA82                   ; EA6C
LEA6E:
    LDA NMIFlag                 ; EA6E
    AND #$08                    ; EA70
    BNE LEA87                   ; EA72
    LDA NMIFlag                 ; EA74
    ORA #$08                    ; EA76
    STA NMIFlag                 ; EA78
    LDA $0AF2,X                 ; EA7A
    ORA #$80                    ; EA7D
    STA $0AF2,X                 ; EA7F
LEA82:
    LDA ($04),Y                 ; EA82
    STA $091E,X                 ; EA84
LEA87:
    LDA $0A56,X                 ; EA87
    AND #$10                    ; EA8A
    BNE LEAAE                   ; EA8C
    LDA $0952,X                 ; EA8E
    CLC                         ; EA91
    ADC #$01                    ; EA92
    CMP $096C,X                 ; EA94
    BCC LEAAB                   ; EA97
    LDA $0986,X                 ; EA99
    CLC                         ; EA9C
    ADC #$01                    ; EA9D
    CMP $09A0,X                 ; EA9F
    BCC LEAA6                   ; EAA2
    LDA #$00                    ; EAA4
LEAA6:
    STA $0986,X                 ; EAA6
    LDA #$00                    ; EAA9
LEAAB:
    STA $0952,X                 ; EAAB
LEAAE:
    RTS                         ; EAAE
EVTPosiFun:
    LDA $0A56,X                 ; EAAF
    AND #$20                    ; EAB2
    BNE LEAC5                   ; EAB4
    LDA $0A8A,X                 ; EAB6
    AND #$7F                    ; EAB9
    AND FrameCounter            ; EABB
    BNE LEAC5                   ; EABD
    JSR MoveObjectY             ; EABF
    JSR MoveObjectX             ; EAC2
LEAC5:
    RTS                         ; EAC5
MoveObjectY:
    LDA $0938,X                 ; EAC6
    AND #$10                    ; EAC9
    BNE LEB33                   ; EACB
    LDA $0D48,X                 ; EACD
    CLC                         ; EAD0
    ADC $09BA,X                 ; EAD1
    STA $09BA,X                 ; EAD4
    LDA $09D4,X                 ; EAD7
    ADC $0D62,X                 ; EADA
    STA $09D4,X                 ; EADD
    LDA $09EE,X                 ; EAE0
    ADC $0D7C,X                 ; EAE3
    STA $09EE,X                 ; EAE6
    LDA $084E,X                 ; EAE9
    CLC                         ; EAEC
    ADC $09BA,X                 ; EAED
    STA $084E,X                 ; EAF0
    LDA $09D4,X                 ; EAF3
    ADC #$00                    ; EAF6
    STA $0CC6,X                 ; EAF8
    LDA $09EE,X                 ; EAFB
    ADC #$00                    ; EAFE
    STA $0CE0,X                 ; EB00
    LDA $0938,X                 ; EB03
    AND #$04                    ; EB06
    BEQ LEB1F                   ; EB08
    LDA $0CC6,X                 ; EB0A
    EOR #$FF                    ; EB0D
    CLC                         ; EB0F
    ADC #$01                    ; EB10
    STA $0CC6,X                 ; EB12
    LDA $0CE0,X                 ; EB15
    EOR #$FF                    ; EB18
    ADC #$00                    ; EB1A
    STA $0CE0,X                 ; EB1C
LEB1F:
    LDA $0868,X                 ; EB1F
    CLC                         ; EB22
    ADC $0CC6,X                 ; EB23
    STA $0868,X                 ; EB26
    LDA $0882,X                 ; EB29
    ADC $0CE0,X                 ; EB2C
    STA $0882,X                 ; EB2F
    RTS                         ; EB32
LEB33:
    LDA $084E,X                 ; EB33
    CLC                         ; EB36
    ADC $09BA,X                 ; EB37
    STA $084E,X                 ; EB3A
    LDA $09D4,X                 ; EB3D
    ADC #$00                    ; EB40
    STA $0CC6,X                 ; EB42
    STA $09D4,X                 ; EB45
    LDA $09EE,X                 ; EB48
    ADC #$00                    ; EB4B
    STA $0CE0,X                 ; EB4D
    STA $09EE,X                 ; EB50
    LDA $0938,X                 ; EB53
    AND #$04                    ; EB56
    BEQ LEB6F                   ; EB58
    LDA $0CC6,X                 ; EB5A
    EOR #$FF                    ; EB5D
    CLC                         ; EB5F
    ADC #$01                    ; EB60
    STA $0CC6,X                 ; EB62
    LDA $0CE0,X                 ; EB65
    EOR #$FF                    ; EB68
    ADC #$00                    ; EB6A
    STA $0CE0,X                 ; EB6C
LEB6F:
    LDA $0868,X                 ; EB6F
    CLC                         ; EB72
    ADC $0CC6,X                 ; EB73
    STA $0868,X                 ; EB76
    LDA $0882,X                 ; EB79
    ADC $0CE0,X                 ; EB7C
    STA $0882,X                 ; EB7F
    RTS                         ; EB82
MoveObjectX:
    LDA $0938,X                 ; EB83
    AND #$08                    ; EB86
    BNE LEBF0                   ; EB88
    LDA $0D96,X                 ; EB8A
    CLC                         ; EB8D
    ADC $0A08,X                 ; EB8E
    STA $0A08,X                 ; EB91
    LDA $0A22,X                 ; EB94
    ADC $0DB0,X                 ; EB97
    STA $0A22,X                 ; EB9A
    LDA $0A3C,X                 ; EB9D
    ADC $0DCA,X                 ; EBA0
    STA $0A3C,X                 ; EBA3
    LDA $089C,X                 ; EBA6
    CLC                         ; EBA9
    ADC $0A08,X                 ; EBAA
    STA $089C,X                 ; EBAD
    LDA $0A22,X                 ; EBB0
    ADC #$00                    ; EBB3
    STA $0D14,X                 ; EBB5
    LDA $0A3C,X                 ; EBB8
    ADC #$00                    ; EBBB
    STA $0D2E,X                 ; EBBD
    LDA $0938,X                 ; EBC0
    AND #$02                    ; EBC3
    BEQ LEBDC                   ; EBC5
    LDA $0D14,X                 ; EBC7
    EOR #$FF                    ; EBCA
    CLC                         ; EBCC
    ADC #$01                    ; EBCD
    STA $0D14,X                 ; EBCF
    LDA $0D2E,X                 ; EBD2
    EOR #$FF                    ; EBD5
    ADC #$00                    ; EBD7
    STA $0D2E,X                 ; EBD9
LEBDC:
    LDA $08B6,X                 ; EBDC
    CLC                         ; EBDF
    ADC $0D14,X                 ; EBE0
    STA $08B6,X                 ; EBE3
    LDA $08D0,X                 ; EBE6
    ADC $0D2E,X                 ; EBE9
    STA $08D0,X                 ; EBEC
    RTS                         ; EBEF
LEBF0:
    LDA $089C,X                 ; EBF0
    CLC                         ; EBF3
    ADC $0A08,X                 ; EBF4
    STA $089C,X                 ; EBF7
    LDA $0A22,X                 ; EBFA
    ADC #$00                    ; EBFD
    STA $0D14,X                 ; EBFF
    STA $0A22,X                 ; EC02
    LDA $0A3C,X                 ; EC05
    ADC #$00                    ; EC08
    STA $0D2E,X                 ; EC0A
    STA $0A3C,X                 ; EC0D
    LDA $0938,X                 ; EC10
    AND #$02                    ; EC13
    BEQ LEC2C                   ; EC15
    LDA $0D14,X                 ; EC17
    EOR #$FF                    ; EC1A
    CLC                         ; EC1C
    ADC #$01                    ; EC1D
    STA $0D14,X                 ; EC1F
    LDA $0D2E,X                 ; EC22
    EOR #$FF                    ; EC25
    ADC #$00                    ; EC27
    STA $0D2E,X                 ; EC29
LEC2C:
    LDA $08B6,X                 ; EC2C
    CLC                         ; EC2F
    ADC $0D14,X                 ; EC30
    STA $08B6,X                 ; EC33
    LDA $08D0,X                 ; EC36
    ADC $0D2E,X                 ; EC39
    STA $08D0,X                 ; EC3C
    RTS                         ; EC3F
    .byte $A9,$00,$9D,$48,$0D,$9D,$62,$0D,$9D,$7C,$0D,$60,$A9,$00,$9D,$96
    .byte $0D,$9D,$B0,$0D,$9D,$CA,$0D,$60,$20,$40,$EC,$20,$40,$EC,$60
StopObjectY:
; clears the Y speed $09BA/$09D4/$09EE (written by SetObjectSpeed)
    LDA #$00                    ; EC5F
    STA $09BA,X                 ; EC61
    STA $09D4,X                 ; EC64
    STA $09EE,X                 ; EC67
    RTS                         ; EC6A
StopObjectX:
; clears the X speed $0A08/$0A22/$0A3C
    LDA #$00                    ; EC6B
    STA $0A08,X                 ; EC6D
    STA $0A22,X                 ; EC70
    STA $0A3C,X                 ; EC73
    RTS                         ; EC76
    .byte $20,$5F,$EC,$20,$5F,$EC,$60,$BD,$68,$08,$38,$FD,$C6,$0C,$9D,$68
    .byte $08,$60,$BD,$B6,$08,$38,$FD,$14,$0D,$9D,$B6,$08,$60,$20,$7E,$EC
    .byte $20,$89,$EC,$60
SetObjectSpeed:
; 26-slot SetObjectSpeed: Y and X speed from ($04),Y
    LDA #$00                    ; EC9B
    STA $09EE,X                 ; EC9D
    LDA ($04),Y                 ; ECA0
    STA $09BA,X                 ; ECA2
    INY                         ; ECA5
    LDA ($04),Y                 ; ECA6
    STA $09D4,X                 ; ECA8
    BPL LECB2                   ; ECAB
    LDA #$FF                    ; ECAD
    STA $09EE,X                 ; ECAF
LECB2:
    INY                         ; ECB2
    LDA #$00                    ; ECB3
    STA $0A3C,X                 ; ECB5
    LDA ($04),Y                 ; ECB8
    STA $0A08,X                 ; ECBA
    INY                         ; ECBD
    LDA ($04),Y                 ; ECBE
    STA $0A22,X                 ; ECC0
    BPL LECCA                   ; ECC3
    LDA #$FF                    ; ECC5
    STA $0A3C,X                 ; ECC7
LECCA:
    INY                         ; ECCA
    RTS                         ; ECCB
ClearAllObjects:
; ClearObject for all 26 slots, ClrACTFun, sprite tiles $FF
    LDX #$00                    ; ECCC
LECCE:
    JSR ClearObject             ; ECCE
    INX                         ; ECD1
    CPX #$1A                    ; ECD2
    BNE LECCE                   ; ECD4
    JSR ClrACTFun               ; ECD6
    LDX #$00                    ; ECD9
LECDB:
    LDA #$FF                    ; ECDB
    STA $0201,X                 ; ECDD
    TXA                         ; ECE0
    CLC                         ; ECE1
    ADC #$04                    ; ECE2
    TAX                         ; ECE4
    BNE LECDB                   ; ECE5
    RTS                         ; ECE7
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$9B,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED05
    STA $06                     ; ED07
    LDA #$01                    ; ED09
    STA $07                     ; ED0B
    JSR SpawnObject             ; ED0D
    RTS                         ; ED10
SpawnObjectSlots1to13:
    LDA #$01                    ; ED11
    STA $06                     ; ED13
    LDA #$0E                    ; ED15
    STA $07                     ; ED17
    JSR SpawnObject             ; ED19
    RTS                         ; ED1C
SpawnObjectSlots14to19:
    LDA #$0E                    ; ED1D
    STA $06                     ; ED1F
    LDA #$14                    ; ED21
    STA $07                     ; ED23
    JSR SpawnObject             ; ED25
    RTS                         ; ED28
SpawnObjectSlots20to23:
    LDA #$14                    ; ED29
    STA $06                     ; ED2B
    LDA #$18                    ; ED2D
    STA $07                     ; ED2F
    JSR SpawnObject             ; ED31
    RTS                         ; ED34
    .byte $A9,$18,$85,$06,$A9,$19,$85,$07,$20,$4D,$ED,$60,$A9,$19,$85,$06
    .byte $A9,$1A,$85,$07,$20,$4D,$ED,$60
SpawnObject:
    STX $16                     ; ED4D
    LDX $06                     ; ED4F
LED51:
    LDA EVTType,X               ; ED51
    CMP #$FF                    ; ED54
    BNE LED5F                   ; ED56
    JSR InitObject              ; ED58
    LDX $16                     ; ED5B
    SEC                         ; ED5D
    RTS                         ; ED5E
LED5F:
    INX                         ; ED5F
    CPX $07                     ; ED60
    BNE LED51                   ; ED62
    LDX $16                     ; ED64
    CLC                         ; ED66
    RTS                         ; ED67
InitObject:
    LDY #$00                    ; ED68
    LDA ($04),Y                 ; ED6A
    STA EVTType,X               ; ED6C
    INY                         ; ED6F
    LDA ($04),Y                 ; ED70
    STA $081A,X                 ; ED72
    INY                         ; ED75
    LDA ($04),Y                 ; ED76
    STA $0834,X                 ; ED78
    INY                         ; ED7B
    LDA ($04),Y                 ; ED7C
    STA $0AA4,X                 ; ED7E
    INY                         ; ED81
    LDA ($04),Y                 ; ED82
    STA $0868,X                 ; ED84
    INY                         ; ED87
    LDA ($04),Y                 ; ED88
    STA $0882,X                 ; ED8A
    INY                         ; ED8D
    LDA ($04),Y                 ; ED8E
    STA $08B6,X                 ; ED90
    INY                         ; ED93
    LDA ($04),Y                 ; ED94
    STA $08D0,X                 ; ED96
    INY                         ; ED99
    LDA ($04),Y                 ; ED9A
    STA $0AF2,X                 ; ED9C
    INY                         ; ED9F
    LDA ($04),Y                 ; EDA0
    STA $0938,X                 ; EDA2
    INY                         ; EDA5
    LDA ($04),Y                 ; EDA6
    STA $0ABE,X                 ; EDA8
    INY                         ; EDAB
    LDA ($04),Y                 ; EDAC
    STA $0AD8,X                 ; EDAE
    INY                         ; EDB1
    LDA ($04),Y                 ; EDB2
    STA $0C44,X                 ; EDB4
    INY                         ; EDB7
    LDA ($04),Y                 ; EDB8
    STA $0C5E,X                 ; EDBA
    INY                         ; EDBD
    LDA ($04),Y                 ; EDBE
    AND #$F0                    ; EDC0
    ASL A                       ; EDC2
    STA $0C78,X                 ; EDC3
    LDA ($04),Y                 ; EDC6
    AND #$08                    ; EDC8
    ORA $0C78,X                 ; EDCA
    ORA #$01                    ; EDCD
    STA $0C78,X                 ; EDCF
    INY                         ; EDD2
    LDA ($04),Y                 ; EDD3
    STA $0C92,X                 ; EDD5
    LDA $16                     ; EDD8
    STA $0A70,X                 ; EDDA
    LDA #$80                    ; EDDD
    STA $0A56,X                 ; EDDF
    RTS                         ; EDE2
CheckAnimLastTick:
; Z set when the object is on its last frame ($0986+1 = $09A0) and its last delay tick ($0952+1 = $096C)
    LDA $0986,X                 ; EDE3
    CLC                         ; EDE6
    ADC #$01                    ; EDE7
    CMP $09A0,X                 ; EDE9
    BNE LEDF7                   ; EDEC
    LDA $0952,X                 ; EDEE
    CLC                         ; EDF1
    ADC #$01                    ; EDF2
    CMP $096C,X                 ; EDF4
LEDF7:
    RTS                         ; EDF7
    .byte $BD,$BA,$09,$1D,$D4,$09,$1D,$EE,$09,$1D,$08,$0A,$1D,$22,$0A,$1D
    .byte $3C,$0A,$60
EmptyHook:
; RTS only
    RTS                         ; EE0B
    .byte $BD,$68,$08,$85,$12,$BD,$82,$08,$85,$13,$BD,$B6,$08,$85,$14,$BD
    .byte $D0,$08,$85,$15,$60,$85,$0F,$29,$80,$F0,$02,$A9,$FF,$85,$0E,$BD
    .byte $38,$09,$29,$80,$C9,$80,$BD,$10,$0C,$90,$03,$BD,$DC,$0B,$18,$7D
    .byte $68,$08,$85,$12,$BD,$82,$08,$69,$00,$85,$13,$A5,$12,$18,$65,$0F
    .byte $85,$12,$A5,$13,$65,$0E,$85,$13,$BD,$B6,$08,$85,$14,$BD,$D0,$08
    .byte $85,$15,$60,$BD,$38,$09,$29,$80,$C9,$80,$BD,$DC,$0B,$90,$03,$BD
    .byte $10,$0C,$85,$0F,$BD,$68,$08,$38,$E5,$0F,$85,$12,$BD,$82,$08,$E9
    .byte $00,$85,$13,$BD,$B6,$08,$85,$14,$BD,$D0,$08,$85,$15
    RTS                         ; EE89
    .byte $BD,$68,$08,$85,$12,$BD,$82,$08,$85,$13,$BD,$38,$09,$29,$40,$C9
    .byte $40,$BD,$2A,$0C,$90,$03,$BD,$F6,$0B,$18,$7D,$B6,$08,$85,$14,$BD
    .byte $D0,$08,$69,$00,$85,$15
    RTS                         ; EEB0
    .byte $BD,$68,$08,$85,$12,$BD,$82,$08,$85,$13,$BD,$38,$09,$29,$40,$C9
    .byte $40,$BD,$F6,$0B,$90,$03,$BD,$2A,$0C,$85,$0F,$BD,$B6,$08,$38,$E5
    .byte $0F,$85,$14,$BD,$D0,$08,$E9,$00,$85,$15,$60,$BD,$38,$09,$29,$80
    .byte $C9,$80,$BD,$10,$0C,$90,$03,$BD,$DC,$0B,$18,$7D,$68,$08,$85,$12
    .byte $BD,$82,$08,$69,$00,$85,$13,$BD,$38,$09,$29,$40,$C9,$40,$BD,$2A
    .byte $0C,$90,$03,$BD,$F6,$0B,$18,$7D,$B6,$08,$85,$14,$BD,$D0,$08,$69
    .byte $00,$85,$15,$60,$BD,$38,$09,$29,$80,$C9,$80,$BD,$10,$0C,$90,$03
    .byte $BD,$DC,$0B,$18,$7D,$68,$08,$85,$12,$BD,$82,$08,$69,$00,$85,$13
    .byte $BD,$38,$09,$29,$40,$C9,$40,$BD,$F6,$0B,$90,$03,$BD,$2A,$0C,$85
    .byte $0F,$BD,$B6,$08,$38,$E5,$0F,$85,$14,$BD,$D0,$08,$E9,$00,$85,$15
    .byte $60,$BD,$38,$09,$29,$80,$C9,$80,$BD,$DC,$0B,$90,$03,$BD,$10,$0C
    .byte $85,$0F,$BD,$68,$08,$38,$E5,$0F,$85,$12,$BD,$82,$08,$E9,$00,$85
    .byte $13,$BD,$38,$09,$29,$40,$C9,$40,$BD,$2A,$0C,$90,$03,$BD,$F6,$0B
    .byte $18,$7D,$B6,$08,$85,$14,$BD,$D0,$08,$69,$00,$85,$15,$60,$BD,$38
    .byte $09,$29,$80,$C9,$80,$BD,$DC,$0B,$90,$03,$BD,$10,$0C,$85,$0F,$BD
    .byte $68,$08,$38,$E5,$0F,$85,$12,$BD,$82,$08,$E9,$00,$85,$13,$BD,$38
    .byte $09,$29,$40,$C9,$40,$BD,$F6,$0B,$90,$03,$BD,$2A,$0C,$85,$0F,$BD
    .byte $B6,$08,$38,$E5,$0F,$85,$14,$BD,$D0,$08,$E9,$00,$85,$15,$60,$A9
    .byte $00,$85,$0E,$20,$DD,$EF,$B0,$03,$20,$DB,$F0,$60,$BD,$4C,$0E,$C9
    .byte $FF,$D0,$02,$18,$60,$A8,$B9,$F2,$0A,$29,$30,$D0,$02,$18,$60,$B9
    .byte $38,$09,$29,$80,$C9,$80,$B9,$18,$0E,$90,$03,$B9,$E4,$0D,$18,$79
    .byte $68,$08,$18,$E5,$13,$B0,$02,$18,$60,$B9,$38,$09,$29,$80,$C9,$80
    .byte $B9,$E4,$0D,$90,$03,$B9,$18,$0E,$49,$FF,$18,$69,$01,$18,$79,$68
    .byte $08,$38,$E5,$13,$90,$02,$18,$60,$49,$FF,$18,$69,$01,$4A,$4A,$4A
    .byte $85,$07,$B9,$38,$09,$29,$40,$C9,$40,$B9,$32,$0E,$90,$03,$B9,$FE
    .byte $0D,$18,$79,$B6,$08,$18,$E5,$12,$B0,$02,$18,$60,$B9,$38,$09,$29
    .byte $40,$C9,$40,$B9,$FE,$0D,$90,$03,$B9,$18,$0E,$49,$FF,$18,$69,$01
    .byte $18,$79,$B6,$08,$38,$E5,$12,$90,$02,$18,$60,$49,$FF,$18,$69,$01
    .byte $4A,$4A,$4A,$85,$06,$B9,$E4,$0D,$18,$79,$18,$0E,$4A,$4A,$4A,$85
    .byte $0F,$B9,$38,$09,$29,$80,$F0,$07,$A5,$0F,$18,$E5,$07,$85,$07,$B9
    .byte $FE,$0D,$18,$79,$32,$0E,$4A,$4A,$4A,$85,$0E,$B9,$38,$09,$29,$40
    .byte $F0,$07,$A5,$0E,$18,$E5,$06,$85,$06,$A5,$07,$F0,$0B,$A5,$06,$18
    .byte $65,$0E,$85,$06,$C6,$07,$D0,$F1,$B9,$44,$0C,$85,$30,$20,$8A,$E1
    .byte $B9,$A8,$0B,$85,$04,$B9,$C2,$0B,$85,$05,$A4,$06,$B1,$04,$85,$0E
    .byte $BD,$44,$0C,$85,$30,$20,$8A,$E1,$38,$60
    LDA $81                     ; F0DB
    STA Addr8000Bank            ; F0DD
    JSR MapRom8000              ; F0DF
    LDA $13                     ; F0E2
    STA $00                     ; F0E4
    LDA $6F                     ; F0E6
    STA $01                     ; F0E8
    JSR Multiply8x8             ; F0EA
    LDA $02                     ; F0ED
    CLC                         ; F0EF
    ADC $15                     ; F0F0
    ASL A                       ; F0F2
    TAY                         ; F0F3
    LDA ($78),Y                 ; F0F4
    STA $04                     ; F0F6
    INY                         ; F0F8
    LDA ($78),Y                 ; F0F9
    STA $05                     ; F0FB
    LDA $12                     ; F0FD
    AND #$F0                    ; F0FF
    STA $0F                     ; F101
    LDA $14                     ; F103
    LSR A                       ; F105
    LSR A                       ; F106
    LSR A                       ; F107
    LSR A                       ; F108
    CLC                         ; F109
    ADC $0F                     ; F10A
    TAY                         ; F10C
    LDA ($04),Y                 ; F10D
    STA $04                     ; F10F
    LDA #$00                    ; F111
    STA $05                     ; F113
    ASL $04                     ; F115
    ROL $05                     ; F117
    ASL $04                     ; F119
    ROL $05                     ; F11B
    LDA $04                     ; F11D
    CLC                         ; F11F
    ADC $7C                     ; F120
    STA $04                     ; F122
    LDA $05                     ; F124
    ADC $7D                     ; F126
    STA $05                     ; F128
    LDA $12                     ; F12A
    AND #$08                    ; F12C
    LSR A                       ; F12E
    LSR A                       ; F12F
    STA $0F                     ; F130
    LDA $14                     ; F132
    AND #$08                    ; F134
    LSR A                       ; F136
    LSR A                       ; F137
    LSR A                       ; F138
    CLC                         ; F139
    ADC $0F                     ; F13A
    TAY                         ; F13C
    LDA ($04),Y                 ; F13D
    STA $0E                     ; F13F
    RTS                         ; F141
    LDA $81                     ; F142
    STA Addr8000Bank            ; F144
    JSR MapRom8000              ; F146
    LDA $13                     ; F149
    STA $00                     ; F14B
    LDA $6F                     ; F14D
    STA $01                     ; F14F
    JSR Multiply8x8             ; F151
    LDA $02                     ; F154
    CLC                         ; F156
    ADC $15                     ; F157
    ASL A                       ; F159
    TAY                         ; F15A
    LDA ($72),Y                 ; F15B
    STA $04                     ; F15D
    INY                         ; F15F
    LDA ($72),Y                 ; F160
    STA $05                     ; F162
    LDA $12                     ; F164
    AND #$F0                    ; F166
    STA $0F                     ; F168
    LDA $14                     ; F16A
    LSR A                       ; F16C
    LSR A                       ; F16D
    LSR A                       ; F16E
    LSR A                       ; F16F
    CLC                         ; F170
    ADC $0F                     ; F171
    TAY                         ; F173
    LDA ($04),Y                 ; F174
    STA $0E                     ; F176
    RTS                         ; F178
    LDA $81                     ; F179
    STA Addr8000Bank            ; F17B
    JSR MapRom8000              ; F17D
    LDA $13                     ; F180
    STA $00                     ; F182
    LDA $6F                     ; F184
    STA $01                     ; F186
    JSR Multiply8x8             ; F188
    LDA $02                     ; F18B
    CLC                         ; F18D
    ADC $15                     ; F18E
    ASL A                       ; F190
    TAY                         ; F191
    LDA ($72),Y                 ; F192
    STA $04                     ; F194
    INY                         ; F196
    LDA ($72),Y                 ; F197
    STA $05                     ; F199
    LDA $12                     ; F19B
    AND #$F0                    ; F19D
    STA $0F                     ; F19F
    LDA $14                     ; F1A1
    LSR A                       ; F1A3
    LSR A                       ; F1A4
    LSR A                       ; F1A5
    LSR A                       ; F1A6
    CLC                         ; F1A7
    ADC $0F                     ; F1A8
    TAY                         ; F1AA
    LDA ($04),Y                 ; F1AB
    STA $04                     ; F1AD
    STA $0F                     ; F1AF
    LDA #$00                    ; F1B1
    STA $05                     ; F1B3
    ASL $04                     ; F1B5
    ROL $05                     ; F1B7
    ASL $04                     ; F1B9
    ROL $05                     ; F1BB
    LDA $04                     ; F1BD
    CLC                         ; F1BF
    ADC $0F                     ; F1C0
    STA $04                     ; F1C2
    LDA $05                     ; F1C4
    ADC #$00                    ; F1C6
    STA $05                     ; F1C8
    LDA $04                     ; F1CA
    CLC                         ; F1CC
    ADC $74                     ; F1CD
    STA $04                     ; F1CF
    LDA $05                     ; F1D1
    ADC $75                     ; F1D3
    STA $05                     ; F1D5
    LDA $12                     ; F1D7
    AND #$08                    ; F1D9
    LSR A                       ; F1DB
    LSR A                       ; F1DC
    STA $0F                     ; F1DD
    LDA $14                     ; F1DF
    AND #$08                    ; F1E1
    LSR A                       ; F1E3
    LSR A                       ; F1E4
    LSR A                       ; F1E5
    CLC                         ; F1E6
    ADC $0F                     ; F1E7
    TAY                         ; F1E9
    LDA ($04),Y                 ; F1EA
    STA $0E                     ; F1EC
    RTS                         ; F1EE
; library code that never runs (static decode, see tools/libcode.py)
    LDA #$00                    ; F1EF
    STA $0F                     ; F1F1
    LDA $12                     ; F1F3
    CLC                         ; F1F5
    ADC ScrollY                 ; F1F6
    SEC                         ; F1F8
    SBC $8C                     ; F1F9
    LSR A                       ; F1FB
    LSR A                       ; F1FC
    LSR A                       ; F1FD
    STA $12                     ; F1FE
    LDA $14                     ; F200
    CLC                         ; F202
    ADC ScrollX                 ; F203
    SEC                         ; F205
    SBC $8E                     ; F206
    LSR A                       ; F208
    LSR A                       ; F209
    LSR A                       ; F20A
    STA $14                     ; F20B
    LDA #$00                    ; F20D
    STA $13                     ; F20F
    ASL $12                     ; F211
    ROL $13                     ; F213
    ASL $12                     ; F215
    ROL $13                     ; F217
    ASL $12                     ; F219
    ROL $13                     ; F21B
    ASL $12                     ; F21D
    ROL $13                     ; F21F
    ASL $12                     ; F221
    ROL $13                     ; F223
    LDA $12                     ; F225
    CLC                         ; F227
    ADC $14                     ; F228
    STA $12                     ; F22A
    LDA $13                     ; F22C
    CLC                         ; F22E
    ADC #$20                    ; F22F
    STA $13                     ; F231
    LDX VramQueueWrite          ; F233
    LDA $13                     ; F235
    STA VramQueue,X             ; F237
    INX                         ; F23A
    LDA $12                     ; F23B
    STA VramQueue,X             ; F23D
    INX                         ; F240
    LDA #$00                    ; F241
    ORA #$40                    ; F243
    STA VramQueue,X             ; F245
    INX                         ; F248
    LDA $0F                     ; F249
    STA VramQueue,X             ; F24B
    INX                         ; F24E
    STX VramQueueWrite          ; F24F
    RTS                         ; F251
    .byte $A9,$00,$20,$21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$20,$49,$E1,$6B
    .byte $F2,$4A,$F3,$54,$F3,$56,$F3,$71,$F3,$A9,$F8,$20,$21,$EE,$20,$D0
    .byte $EF,$A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$68,$08,$18,$69,$F8,$9D
    .byte $68,$08,$BD,$82,$08,$69,$FF,$9D,$82,$08,$20,$56,$F3,$60,$A9,$F8
    .byte $20,$21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$68
    .byte $08,$18,$69,$F8,$9D,$68,$08,$BD,$82,$08,$69,$FF,$9D,$82,$08,$20
    .byte $71,$F3,$60,$A9,$08,$20,$21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$15,$BD,$68,$08,$18,$69,$08,$9D,$68,$08,$BD,$82,$08,$69
    .byte $00,$9D,$82,$08,$20,$4A,$F3,$60,$A9,$08,$20,$21,$EE,$20,$D0,$EF
    .byte $A5,$0E,$29,$07,$C9,$03,$D0,$15,$BD,$68,$08,$18,$69,$08,$9D,$68
    .byte $08,$BD,$82,$08,$69,$00,$9D,$82,$08,$20,$56,$F3,$60,$A9,$08,$20
    .byte $21,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$04,$D0,$15,$BD,$68,$08
    .byte $18,$69,$08,$9D,$68,$08,$BD,$82,$08,$69,$00,$9D,$82,$08,$20,$71
    .byte $F3,$60,$20,$DC,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$01,$D0,$04
    .byte $20,$4A,$F3,$60,$20,$15,$EF,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$01
    .byte $D0,$04,$20,$4A,$F3,$60,$18,$60,$BD,$68,$08,$29,$F8,$9D,$68,$08
    .byte $38,$60,$18,$60,$BD,$B6,$08,$29,$07,$85,$10,$BD,$68,$08,$29,$F8
    .byte $85,$11,$A5,$11,$18,$69,$07,$38,$E5,$10,$9D,$68,$08,$38,$60,$BD
    .byte $B6,$08,$29,$07,$85,$10,$BD,$68,$08,$29,$F8,$85,$11,$A5,$11,$18
    .byte $69,$00,$18,$65,$10,$9D,$68,$08,$38,$60,$BD,$14,$0D,$C9,$80,$B0
    .byte $16,$20,$DC,$EE,$20,$D0,$EF,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20
    .byte $89,$EC,$20,$6B,$EC,$38,$60,$20,$15,$EF,$20,$D0,$EF,$A5,$0E,$29
    .byte $07,$C9,$02,$D0,$08,$20,$89,$EC,$20,$6B,$EC,$38,$60,$18,$60,$A5
    .byte $36,$29,$01,$F0,$13,$A5,$36,$29,$FD,$09,$01,$85,$36,$BD,$56,$0A
    .byte $29,$FD,$09,$01,$9D,$56,$0A,$60,$A5,$36,$29,$02,$F0,$12,$A5,$36
    .byte $29,$FD,$09,$01,$85,$36,$BD,$56,$0A,$29,$FE,$09,$02,$9D,$56,$0A
    .byte $60,$BD,$56,$0A,$29,$01,$F0,$13,$BD,$56,$0A,$29,$FE,$9D,$56,$0A
    .byte $BD,$38,$09,$29,$BF,$29,$FD,$9D,$38,$09,$60,$BD,$56,$0A,$29,$02
    .byte $F0,$12,$BD,$56,$0A,$29,$FD,$9D,$56,$0A,$BD,$38,$09,$09,$40,$09
    .byte $02,$9D,$38,$09,$60,$A5,$87,$C9,$80,$D0,$1D,$20,$4B,$F4,$BD,$56
    .byte $0A,$29,$40,$F0,$13,$20,$79,$F4,$20,$AF,$F4,$BD,$C6,$0C,$85,$7E
    .byte $BD,$14,$0D,$85,$7F,$20,$E5,$F4,$60,$BD,$14,$0D,$C9,$80,$B0,$10
    .byte $20,$DC,$EE,$A5,$12,$C9,$F8,$90,$06,$20,$89,$EC,$20,$6B,$EC,$60
    .byte $BD,$14,$0D,$C9,$80,$90,$F9,$20,$15,$EF,$A5,$12,$C9,$08,$B0,$06
    .byte $20,$89,$EC,$20,$6B,$EC,$60,$BD,$C6,$0C,$C9,$80,$B0,$13,$A5,$80
    .byte $29,$04,$F0,$07,$BD,$68,$08,$C9,$78,$B0,$06,$A9,$00,$9D,$C6,$0C
    .byte $60,$BD,$C6,$0C,$C9,$80,$90,$14,$A5,$80,$29,$08,$F0,$09,$BD,$68
    .byte $08,$C9,$78,$F0,$07,$90,$05,$A9,$00,$9D,$C6,$0C,$60,$BD,$14,$0D
    .byte $C9,$80,$B0,$13,$A5,$80,$29,$01,$F0,$07,$BD,$B6,$08,$C9,$80,$B0
    .byte $06,$A9,$00,$9D,$14,$0D,$60,$BD,$14,$0D,$C9,$80,$90,$14,$A5,$80
    .byte $29,$02,$F0,$09,$BD,$B6,$08,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D
    .byte $14,$0D,$60,$A5,$80,$29,$04,$F0,$13,$BD,$68,$08,$38,$E5,$7E,$C9
    .byte $78,$F0,$09,$90,$07,$A5,$7E,$18,$69,$01,$85,$7E,$A5,$80,$29,$08
    .byte $F0,$11,$BD,$68,$08,$38,$E5,$7E,$C9,$78,$B0,$07,$A5,$7E,$38,$E9
    .byte $01,$85,$7E,$A5,$80,$29,$04,$F0,$13,$BD,$B6,$08,$38,$E5,$7F,$C9
    .byte $80,$F0,$09,$90,$07,$A5,$7F,$18,$69,$01,$85,$7F,$A5,$80,$29,$02
    .byte $F0,$11,$BD,$B6,$08,$38,$E5,$7F,$C9,$80,$B0,$07,$A5,$7F,$38,$E9
    .byte $01,$85,$7F,$60,$20,$6B,$EC,$A5,$36,$29,$01,$F0,$12,$A9,$00,$9D
    .byte $08,$0A,$A9,$01,$9D,$22,$0A,$A9,$00,$9D,$3C,$0A,$20,$F3,$F3,$60
    .byte $BD,$D4,$09,$29,$80,$F0,$29,$BD,$68,$08,$38,$E9,$18,$C9,$08,$B0
    .byte $09,$A9,$00,$9D,$D4,$09,$9D,$EE,$09,$60,$A5,$36,$29,$80,$D0,$08
    .byte $A9,$00,$9D,$D4,$09,$9D,$EE,$09,$60,$BD,$D4,$09,$29,$80,$D0,$0C
    .byte $BD,$D4,$09,$C9,$07,$90,$05,$A9,$00,$9D,$BA,$09,$60
DrawObjects:
    LDA NMIFlag                 ; F59F
    ORA #$20                    ; F5A1
    STA NMIFlag                 ; F5A3
    LDX #$00                    ; F5A5
    STX $16                     ; F5A7
LF5A9:
    LDX $16                     ; F5A9
    LDA $0A56,X                 ; F5AB
    AND #$C0                    ; F5AE
    BEQ LF603                   ; F5B0
    LDA $091E,X                 ; F5B2
    CMP #$FF                    ; F5B5
    BEQ LF603                   ; F5B7
    LDA $0A8A,X                 ; F5B9
    AND #$80                    ; F5BC
    BNE LF5E0                   ; F5BE
    LDA $0868,X                 ; F5C0
    SEC                         ; F5C3
    SBC $8C                     ; F5C4
    STA $08EA,X                 ; F5C6
    LDA $0882,X                 ; F5C9
    SBC $8D                     ; F5CC
    BNE LF603                   ; F5CE
    LDA $08B6,X                 ; F5D0
    SEC                         ; F5D3
    SBC $8E                     ; F5D4
    STA $0904,X                 ; F5D6
    LDA $08D0,X                 ; F5D9
    SBC $8F                     ; F5DC
    BNE LF603                   ; F5DE
LF5E0:
    LDA $08EA,X                 ; F5E0
    STA $0E86                   ; F5E3
    LDA $0904,X                 ; F5E6
    STA $0E88                   ; F5E9
    LDA $0938,X                 ; F5EC
    STA $0E8B                   ; F5EF
    LDA $0C78,X                 ; F5F2
    STA $0E90                   ; F5F5
    LDA $0C5E,X                 ; F5F8
    STA Addr8000Bank            ; F5FB
    JSR MapRom8000              ; F5FD
    JSR DrawObjectFrame         ; F600
LF603:
    LDX $16                     ; F603
    INX                         ; F605
    STX $16                     ; F606
    CPX #$1A                    ; F608
    BNE LF5A9                   ; F60A
    LDA NMIFlag                 ; F60C
    AND #$DF                    ; F60E
    STA NMIFlag                 ; F610
    RTS                         ; F612
DrawObjectFrame:
; frame record from the table at $8001 by frame $091E; then the sprite set-up and DrawObjectSprites
    LDA $091E,X                 ; F613
    ASL A                       ; F616
    TAY                         ; F617
    LDA $8001,Y                 ; F618
    STA $04                     ; F61B
    LDA $8002,Y                 ; F61D
    STA $05                     ; F620
    BCC LF62E                   ; F622
    LDA $8101,Y                 ; F624
    STA $04                     ; F627
    LDA $8102,Y                 ; F629
    STA $05                     ; F62C
LF62E:
    LDA $0AF2,X                 ; F62E
    AND #$80                    ; F631
    BEQ LF646                   ; F633
    JSR SetObjectChrBanks       ; F635
    JSR SetObjectPalettes       ; F638
    JSR SetObjectHitbox         ; F63B
    LDA $0AF2,X                 ; F63E
    AND #$7F                    ; F641
    STA $0AF2,X                 ; F643
LF646:
    JSR DrawObjectSprites       ; F646
    RTS                         ; F649
SetObjectHitbox:
    LDY #$0A                    ; F64A
    LDA ($04),Y                 ; F64C
    STA $0BDC,X                 ; F64E
    INY                         ; F651
    LDA ($04),Y                 ; F652
    STA $0BF6,X                 ; F654
    INY                         ; F657
    LDA ($04),Y                 ; F658
    STA $0C10,X                 ; F65A
    INY                         ; F65D
    LDA ($04),Y                 ; F65E
    STA $0C2A,X                 ; F660
    INY                         ; F663
    LDA ($04),Y                 ; F664
    STA $0DE4,X                 ; F666
    INY                         ; F669
    LDA ($04),Y                 ; F66A
    STA $0DFE,X                 ; F66C
    INY                         ; F66F
    LDA ($04),Y                 ; F670
    STA $0E18,X                 ; F672
    INY                         ; F675
    LDA ($04),Y                 ; F676
    STA $0E32,X                 ; F678
    RTS                         ; F67B
SetObjectChrBanks:
    LDY #$00                    ; F67C
    LDA ($04),Y                 ; F67E
    STA $00                     ; F680
    INY                         ; F682
    LDA ($04),Y                 ; F683
    STA $01                     ; F685
    LSR $01                     ; F687
    ROR $00                     ; F689
    LSR $01                     ; F68B
    ROR $00                     ; F68D
    LSR $01                     ; F68F
    ROR $00                     ; F691
    LSR $01                     ; F693
    ROR $00                     ; F695
    LSR $01                     ; F697
    ROR $00                     ; F699
    LSR $01                     ; F69B
    ROR $00                     ; F69D
    LDA Reg2010_Shadow          ; F69F
    AND #$08                    ; F6A1
    BEQ LF6B0                   ; F6A3
    LDA LaunchChrBase           ; F6A5
    ASL A                       ; F6A7
    CLC                         ; F6A8
    .byte $69
; data region $28F6AA-$28F6AF (code): code that decoded code at $F6A8 (bank 147) branches, falls or calls into; not decoded by disasm.py
    .byte $01,$18,$65,$00,$85,$00
LF6B0:
    LDA Reg2010_Shadow          ; F6B0
    AND #$08                    ; F6B2
    BNE LF6C4                   ; F6B4
    LDA LaunchChrBase           ; F6B6
    ASL A                       ; F6B8
    CLC                         ; F6B9
    ADC #$01                    ; F6BA
    ASL A                       ; F6BC
    ASL A                       ; F6BD
    ASL A                       ; F6BE
    CLC                         ; F6BF
    ADC $00                     ; F6C0
    STA $00                     ; F6C2
LF6C4:
    LDA $0E90                   ; F6C4
    AND #$07                    ; F6C7
    STA $01                     ; F6C9
    LDA $0E90                   ; F6CB
    AND #$F0                    ; F6CE
    LSR A                       ; F6D0
    LSR A                       ; F6D1
    LSR A                       ; F6D2
    LSR A                       ; F6D3
    LSR A                       ; F6D4
    LSR A                       ; F6D5
    TAY                         ; F6D6
LF6D7:
    LDA $00                     ; F6D7
    STA a:ChrBank1000,Y         ; F6D9
    INY                         ; F6DC
    TYA                         ; F6DD
    AND #$03                    ; F6DE
    TAY                         ; F6E0
    INC $00                     ; F6E1
    DEC $01                     ; F6E3
    BNE LF6D7                   ; F6E5
    RTS                         ; F6E7
SetObjectPalettes:
    LDX #$00                    ; F6E8
    LDY #$02                    ; F6EA
    STY $03                     ; F6EC
SetObjectPalettesNext:
    LDY $03                     ; F6EE
    LDA ($04),Y                 ; F6F0
    STA $00                     ; F6F2
    INY                         ; F6F4
    LDA ($04),Y                 ; F6F5
    STA $01                     ; F6F7
    INY                         ; F6F9
    STY $03                     ; F6FA
    LDA $00                     ; F6FC
    ORA $01                     ; F6FE
    BNE LF705                   ; F700
    JMP LF794                   ; F702
LF705:
    LDA $03                     ; F705
    SEC                         ; F707
    SBC #$04                    ; F708
    ASL A                       ; F70A
    CLC                         ; F70B
    ADC #$10                    ; F70C
    TAX                         ; F70E
    LDY #$00                    ; F70F
    INY                         ; F711
    INX                         ; F712
    LDA ($00),Y                 ; F713
    INY                         ; F715
    STA PaletteBuffer,X         ; F716
    INX                         ; F719
    LDA ($00),Y                 ; F71A
    INY                         ; F71C
    STA PaletteBuffer,X         ; F71D
    INX                         ; F720
    LDA ($00),Y                 ; F721
    INY                         ; F723
    STA PaletteBuffer,X         ; F724
    INX                         ; F727
    TXA                         ; F728
    SEC                         ; F729
    SBC #$04                    ; F72A
    CLC                         ; F72C
    ADC #$20                    ; F72D
    TAX                         ; F72F
    LDA ($00),Y                 ; F730
    INY                         ; F732
    STA PaletteBuffer,X         ; F733
    INX                         ; F736
    LDA ($00),Y                 ; F737
    INY                         ; F739
    STA PaletteBuffer,X         ; F73A
    INX                         ; F73D
    LDA ($00),Y                 ; F73E
    INY                         ; F740
    STA PaletteBuffer,X         ; F741
    INX                         ; F744
    LDA ($00),Y                 ; F745
    INY                         ; F747
    STA PaletteBuffer,X         ; F748
    INX                         ; F74B
    TXA                         ; F74C
    SEC                         ; F74D
    SBC #$04                    ; F74E
    CLC                         ; F750
    ADC #$20                    ; F751
    TAX                         ; F753
    LDA ($00),Y                 ; F754
    INY                         ; F756
    STA PaletteBuffer,X         ; F757
    INX                         ; F75A
    LDA ($00),Y                 ; F75B
    INY                         ; F75D
    STA PaletteBuffer,X         ; F75E
    INX                         ; F761
    LDA ($00),Y                 ; F762
    INY                         ; F764
    STA PaletteBuffer,X         ; F765
    INX                         ; F768
    LDA ($00),Y                 ; F769
    INY                         ; F76B
    STA PaletteBuffer,X         ; F76C
    INX                         ; F76F
    TXA                         ; F770
    SEC                         ; F771
    SBC #$04                    ; F772
    CLC                         ; F774
    ADC #$20                    ; F775
    TAX                         ; F777
    LDA ($00),Y                 ; F778
    INY                         ; F77A
    STA PaletteBuffer,X         ; F77B
    INX                         ; F77E
    LDA ($00),Y                 ; F77F
    INY                         ; F781
    STA PaletteBuffer,X         ; F782
    INX                         ; F785
    LDA ($00),Y                 ; F786
    INY                         ; F788
    STA PaletteBuffer,X         ; F789
    INX                         ; F78C
    LDA ($00),Y                 ; F78D
    INY                         ; F78F
    STA PaletteBuffer,X         ; F790
    INX                         ; F793
LF794:
    LDY $03                     ; F794
    CPY #$0A                    ; F796
    BEQ LF79D                   ; F798
    JMP SetObjectPalettesNext   ; F79A
LF79D:
    LDX $16                     ; F79D
    RTS                         ; F79F
DrawObjectSprites:
    LDY #$13                    ; F7A0
    LDA ($04),Y                 ; F7A2
    STA $06                     ; F7A4
    INY                         ; F7A6
LF7A7:
    LDX $38                     ; F7A7
    LDA ($04),Y                 ; F7A9
    CLC                         ; F7AB
    ADC $0E86                   ; F7AC
    STA OAMBuffer,X             ; F7AF
    INY                         ; F7B2
    LDA ($04),Y                 ; F7B3
    CLC                         ; F7B5
    ADC $0E88                   ; F7B6
    STA $0203,X                 ; F7B9
    INY                         ; F7BC
    LDA $0E90                   ; F7BD
    AND #$F0                    ; F7C0
    CLC                         ; F7C2
    ADC ($04),Y                 ; F7C3
    STA $0201,X                 ; F7C5
    INY                         ; F7C8
    LDA $0E8B                   ; F7C9
    AND #$21                    ; F7CC
    EOR ($04),Y                 ; F7CE
    STA $0202,X                 ; F7D0
    INY                         ; F7D3
    LDA $0E88                   ; F7D4
    SEC                         ; F7D7
    SBC $0203,X                 ; F7D8
    BCS LF7DF                   ; F7DB
    EOR #$FF                    ; F7DD
LF7DF:
    CMP #$80                    ; F7DF
    BCC LF7E8                   ; F7E1
    LDA #$F4                    ; F7E3
    STA OAMBuffer,X             ; F7E5
LF7E8:
    LDA $38                     ; F7E8
    CLC                         ; F7EA
    ADC #$C4                    ; F7EB
    STA $38                     ; F7ED
    DEC $06                     ; F7EF
    BNE LF7A7                   ; F7F1
    RTS                         ; F7F3
ClrACTFun:
    LDA #$F8                    ; F7F4
    STA OAMBuffer               ; F7F6
    STA $0204                   ; F7F9
    STA $0208                   ; F7FC
    STA $020C                   ; F7FF
    STA $0210                   ; F802
    STA $0214                   ; F805
    STA $0218                   ; F808
    STA $021C                   ; F80B
    STA $0220                   ; F80E
    STA $0224                   ; F811
    STA $0228                   ; F814
    STA $022C                   ; F817
    STA $0230                   ; F81A
    STA $0234                   ; F81D
    STA $0238                   ; F820
    STA $023C                   ; F823
    STA $0240                   ; F826
    STA $0244                   ; F829
    STA $0248                   ; F82C
    STA $024C                   ; F82F
    STA $0250                   ; F832
    STA $0254                   ; F835
    STA $0258                   ; F838
    STA $025C                   ; F83B
    STA $0260                   ; F83E
    STA $0264                   ; F841
    STA $0268                   ; F844
    STA $026C                   ; F847
    STA $0270                   ; F84A
    STA $0274                   ; F84D
    STA $0278                   ; F850
    STA $027C                   ; F853
    STA $0280                   ; F856
    STA $0284                   ; F859
    STA $0288                   ; F85C
    STA $028C                   ; F85F
    STA $0290                   ; F862
    STA $0294                   ; F865
    STA $0298                   ; F868
    STA $029C                   ; F86B
    STA $02A0                   ; F86E
    STA $02A4                   ; F871
    STA $02A8                   ; F874
    STA $02AC                   ; F877
    STA $02B0                   ; F87A
    STA $02B4                   ; F87D
    STA $02B8                   ; F880
    STA $02BC                   ; F883
    STA $02C0                   ; F886
    STA $02C4                   ; F889
    STA $02C8                   ; F88C
    STA $02CC                   ; F88F
    STA $02D0                   ; F892
    STA $02D4                   ; F895
    STA $02D8                   ; F898
    STA $02DC                   ; F89B
    STA $02E0                   ; F89E
    STA $02E4                   ; F8A1
    STA $02E8                   ; F8A4
    STA $02EC                   ; F8A7
    STA $02F0                   ; F8AA
    STA $02F4                   ; F8AD
    STA $02F8                   ; F8B0
    STA $02FC                   ; F8B3
    LDA $38                     ; F8B6
    CLC                         ; F8B8
    ADC #$4C                    ; F8B9
    STA $38                     ; F8BB
    RTS                         ; F8BD
DrawSpriteByIndex:
    ASL A                       ; F8BE
    TAY                         ; F8BF
    LDA $8001,Y                 ; F8C0
    STA $04                     ; F8C3
    LDA $8002,Y                 ; F8C5
    STA $05                     ; F8C8
    BCC LF8D6                   ; F8CA
    LDA $8101,Y                 ; F8CC
    STA $04                     ; F8CF
    LDA $8102,Y                 ; F8D1
    STA $05                     ; F8D4
LF8D6:
    JSR DrawObjectSprites       ; F8D6
    RTS                         ; F8D9
    .byte $20,$E7,$F8,$20,$EF,$F8,$20,$F7,$F8,$20,$FF,$F8,$60,$A0,$00,$A2
    .byte $00,$20,$07,$F9,$60,$A0,$10,$A2,$04,$20,$07,$F9,$60,$A0,$20,$A2
    .byte $08,$20,$07,$F9,$60,$A0,$30,$A2,$0C,$20,$07,$F9,$60
CopyPaletteBlock:
    LDA ($04),Y                 ; F907
    STA $0410,X                 ; F909
    INY                         ; F90C
    LDA ($04),Y                 ; F90D
    STA $0411,X                 ; F90F
    INY                         ; F912
    LDA ($04),Y                 ; F913
    STA $0412,X                 ; F915
    INY                         ; F918
    LDA ($04),Y                 ; F919
    STA $0413,X                 ; F91B
    INY                         ; F91E
    LDA ($04),Y                 ; F91F
    STA $0430,X                 ; F921
    INY                         ; F924
    LDA ($04),Y                 ; F925
    STA $0431,X                 ; F927
    INY                         ; F92A
    LDA ($04),Y                 ; F92B
    STA $0432,X                 ; F92D
    INY                         ; F930
    LDA ($04),Y                 ; F931
    STA $0433,X                 ; F933
    INY                         ; F936
    LDA ($04),Y                 ; F937
    STA $0450,X                 ; F939
    INY                         ; F93C
    LDA ($04),Y                 ; F93D
    STA $0451,X                 ; F93F
    INY                         ; F942
    LDA ($04),Y                 ; F943
    STA $0452,X                 ; F945
    INY                         ; F948
    LDA ($04),Y                 ; F949
    STA $0453,X                 ; F94B
    INY                         ; F94E
    LDA ($04),Y                 ; F94F
    STA $0470,X                 ; F951
    INY                         ; F954
    LDA ($04),Y                 ; F955
    STA $0471,X                 ; F957
    INY                         ; F95A
    LDA ($04),Y                 ; F95B
    STA $0472,X                 ; F95D
    INY                         ; F960
    LDA ($04),Y                 ; F961
    STA $0473,X                 ; F963
    LDA PaletteBuffer,X         ; F966
    STA $0410,X                 ; F969
    RTS                         ; F96C
ProMain:
    CLD                         ; F96D
    SEI                         ; F96E
    LDX #$FF                    ; F96F
    TXS                         ; F971
    LDA #$00                    ; F972
    STA PPUCTRL                 ; F974
    STA PPUMASK                 ; F977
    STA PPUSCROLL               ; F97A
    STA PPUSCROLL               ; F97D
    STA VT_TIMER_IRQOFF         ; F980
    LDX #$02                    ; F983
LF985:
    BIT PPUSTATUS               ; F985
    BPL LF985                   ; F988
LF98A:
    BIT PPUSTATUS               ; F98A
    BMI LF98A                   ; F98D
    DEX                         ; F98F
    BNE LF985                   ; F990
    LDA #$C0                    ; F992
    STA JOY2                    ; F994
    LDX #$00                    ; F997
    LDA #$3F                    ; F999
    STA PPUADDR                 ; F99B
    LDA #$00                    ; F99E
    STA PPUADDR                 ; F9A0
LF9A3:
    LDA #$3F                    ; F9A3
    STA PPUDATA                 ; F9A5
    DEX                         ; F9A8
    BNE LF9A3                   ; F9A9
    LDA #$20                    ; F9AB
    STA PPUADDR                 ; F9AD
    LDA #$00                    ; F9B0
    STA PPUADDR                 ; F9B2
    LDX #$00                    ; F9B5
    LDY #$00                    ; F9B7
LF9B9:
    LDA #$00                    ; F9B9
    STA PPUDATA                 ; F9BB
    INY                         ; F9BE
    BNE LF9B9                   ; F9BF
    INX                         ; F9C1
    CPX #$10                    ; F9C2
    BNE LF9B9                   ; F9C4
    LDA #$00                    ; F9C6
    LDX #$00                    ; F9C8
LF9CA:
    STA $00,X                   ; F9CA
    STA OAMBuffer,X             ; F9CC
    STA VramQueue,X             ; F9CF
    STA PaletteBuffer,X         ; F9D2
    STA $0500,X                 ; F9D5
    STA $0600,X                 ; F9D8
    STA $0700,X                 ; F9DB
    INX                         ; F9DE
    BNE LF9CA                   ; F9DF
    LDA $01FD                   ; F9E1
    STA Reg2018_Shadow          ; F9E4
    LDA $01FE                   ; F9E6
    STA LaunchChrBase           ; F9E9
    LDA $01FF                   ; F9EB
    STA LaunchSubGame           ; F9EE
    LDA #$00                    ; F9F0
    STA SND_CHN                 ; F9F2
    LDA #<NMIAPPFun             ; F9F5
    STA NMIFunPtr               ; F9F7
    LDA #>NMIAPPFun             ; F9F9
    STA $3D                     ; F9FB
    LDA #<LFBAA                 ; F9FD
    STA IRQFunPtr               ; F9FF
    LDA #>LFBAA                 ; FA01
    STA $3B                     ; FA03
    LDA #$00                    ; FA05
    STA IRQEnable               ; FA07
    LDA #$FF                    ; FA09
    STA PortC000Val             ; FA0B
    LDA #$80                    ; FA0D
    STA PPUCTRL                 ; FA0F
    LDA #$1E                    ; FA12
    STA PPUMASK                 ; FA14
    CLI                         ; FA17
PM_L0:
    LDA NMIFlag                 ; FA18
    ORA #$80                    ; FA1A
    STA NMIFlag                 ; FA1C
    JSR ClrACTFun               ; FA1E
    JSR BiosKeyFun              ; FA21
    JSR AllEVTCVTFun            ; FA24
    JSR AllEVTPosiFun           ; FA27
    JSR RunStateMachine         ; FA2A
    JSR CheckHitsSlot0vs1to13   ; FA2D
    JSR CheckHitsSlot0vs14to19  ; FA30
    JSR CheckHitsSlots1to13vs14to19; FA33
    JSR PlayerRunFun            ; FA36
    LDA $9000                   ; FA39
    JSR AllEVTRunFunFrom1       ; FA3C
    JSR AllEVTActFunBanked      ; FA3F
    JSR ClearHitFlags           ; FA42
    JSR DrawObjects             ; FA45
    LDA NMIFlag                 ; FA48
    AND #$7F                    ; FA4A
    STA NMIFlag                 ; FA4C
    JSR WaitNMI                 ; FA4E
    JMP PM_L0                   ; FA51
AllEVTCVTFun:
; EVTCVTFun for each of the 26 objects with EVTConvert ($0A56) bit 7, program bank ($0C44) mapped first
    LDX #$00                    ; FA54
LFA56:
    LDA $0A56,X                 ; FA56
    AND #$80                    ; FA59
    BEQ LFA68                   ; FA5B
    LDA $0C44,X                 ; FA5D
    STA AddrA000Bank            ; FA60
    JSR MapRomA000              ; FA62
    JSR EVTCVTFun               ; FA65
LFA68:
    INX                         ; FA68
    CPX #$1A                    ; FA69
    BNE LFA56                   ; FA6B
    RTS                         ; FA6D
AllEVTPosiFun:
; EVTPosiFun for each of the 26 objects with EVTConvert bit 6
    LDX #$00                    ; FA6E
LFA70:
    LDA $0A56,X                 ; FA70
    AND #$40                    ; FA73
    BEQ LFA7A                   ; FA75
    JSR EVTPosiFun              ; FA77
LFA7A:
    INX                         ; FA7A
    CPX #$1A                    ; FA7B
    BNE LFA70                   ; FA7D
    RTS                         ; FA7F
PlayerRunFun:
    LDX #$00                    ; FA80
LFA82:
    LDA $0A56,X                 ; FA82
    AND #$40                    ; FA85
    BEQ LFA94                   ; FA87
    LDA $0C44,X                 ; FA89
    STA AddrA000Bank            ; FA8C
    JSR MapRomA000              ; FA8E
    JSR EVTRunFun               ; FA91
LFA94:
    INX                         ; FA94
    CPX #$01                    ; FA95
    BNE LFA82                   ; FA97
    RTS                         ; FA99
AllEVTRunFunFrom1:
; EVTRunFun for objects 1-25 with EVTConvert bit 6, program bank mapped first
    LDX #$01                    ; FA9A
LFA9C:
    LDA $0A56,X                 ; FA9C
    AND #$40                    ; FA9F
    BEQ LFAAE                   ; FAA1
    LDA $0C44,X                 ; FAA3
    STA AddrA000Bank            ; FAA6
    JSR MapRomA000              ; FAA8
    JSR EVTRunFun               ; FAAB
LFAAE:
    INX                         ; FAAE
    CPX #$1A                    ; FAAF
    BNE LFA9C                   ; FAB1
    RTS                         ; FAB3
AllEVTActFunBanked:
    LDA NMIFlag                 ; FAB4
    AND #$F7                    ; FAB6
    STA NMIFlag                 ; FAB8
    LDX #$00                    ; FABA
LFABC:
    LDA $0A56,X                 ; FABC
    AND #$40                    ; FABF
    BEQ LFACE                   ; FAC1
    LDA $0C44,X                 ; FAC3
    STA AddrA000Bank            ; FAC6
    JSR MapRomA000              ; FAC8
    JSR EVTActFun               ; FACB
LFACE:
    INX                         ; FACE
    CPX #$1A                    ; FACF
    BNE LFABC                   ; FAD1
    RTS                         ; FAD3
    .byte $A2,$00,$BD,$56,$0A,$29,$40,$F0,$13,$BD,$8A,$0A,$29,$80,$D0,$0C
    .byte $BD,$68,$08,$9D,$EA,$08,$BD,$B6,$08,$9D,$04,$09,$E8,$E0,$1A,$D0
    .byte $E1,$60
NMI:
    PHP                         ; FAF6
    PHA                         ; FAF7
    TXA                         ; FAF8
    PHA                         ; FAF9
    TYA                         ; FAFA
    PHA                         ; FAFB
    JSR JmpNMIFunPtr            ; FAFC
    LDA Addr8000Bank            ; FAFF
    PHA                         ; FB01
    LDA #$00                    ; FB02
    STA Addr8000Bank            ; FB04
    JSR MapRom8000              ; FB06
    JSR UpdateSound             ; FB09
    PLA                         ; FB0C
    STA Addr8000Bank            ; FB0D
    JSR MapRom8000              ; FB0F
    PLA                         ; FB12
    TAY                         ; FB13
    PLA                         ; FB14
    TAX                         ; FB15
    PLA                         ; FB16
    PLP                         ; FB17
    RTI                         ; FB18
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FB19
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FB1D
    LDA #$00                    ; FB20
    STA $29                     ; FB22
    STA $2A                     ; FB24
    STA $2B                     ; FB26
    JSR RestartIrqTimer         ; FB28
    LDA PPUCTRL_Shadow          ; FB2B
    AND #$7F                    ; FB2D
    STA PPUCTRL                 ; FB2F
    LDA PPUMASK_Shadow          ; FB32
    AND #$E7                    ; FB34
    STA PPUMASK                 ; FB36
    LDA NMIFlag                 ; FB39
    AND #$80                    ; FB3B
    BNE LFB70                   ; FB3D
    LDA FrameCounter            ; FB3F
    CLC                         ; FB41
    ADC #$01                    ; FB42
    STA FrameCounter            ; FB44
    LDA $27                     ; FB46
    ADC #$00                    ; FB48
    STA $27                     ; FB4A
    LDA $28                     ; FB4C
    ADC #$00                    ; FB4E
    STA $28                     ; FB50
    JSR WriteChrBanks           ; FB52
    JSR NmiVramBurst            ; FB55
    JSR UploadMapColumn         ; FB58
    JSR FlushVramQueue          ; FB5B
    JSR UploadPalette           ; FB5E
    LDA #$00                    ; FB61
    STA VT_DMACTRL              ; FB63
    LDA #$00                    ; FB66
    STA OAMADDR                 ; FB68
    LDA #$02                    ; FB6B
    STA OAMDMA                  ; FB6D
LFB70:
    LDA ScrollX                 ; FB70
    STA PPUSCROLL               ; FB72
    LDA ScrollY                 ; FB75
    STA PPUSCROLL               ; FB77
    LDA Reg4106_Shadow          ; FB7A
    STA VT_4106                 ; FB7C
    LDA Reg2010_Shadow          ; FB7F
    STA VT_GFXCTRL1             ; FB81
    LDA Reg2018_Shadow          ; FB84
    STA VT_CHR_VA18             ; FB86
    LDA PPUCTRL_Shadow          ; FB89
    ORA #$80                    ; FB8B
    STA PPUCTRL                 ; FB8D
    LDA PPUMASK_Shadow          ; FB90
    STA PPUMASK                 ; FB92
    RTS                         ; FB95
IRQ:
    PHP                         ; FB96
    PHA                         ; FB97
    TXA                         ; FB98
    PHA                         ; FB99
    TYA                         ; FB9A
    PHA                         ; FB9B
    JSR JmpIRQFunPtr            ; FB9C
    PLA                         ; FB9F
    TAY                         ; FBA0
    PLA                         ; FBA1
    TAX                         ; FBA2
    PLA                         ; FBA3
    PLP                         ; FBA4
    RTI                         ; FBA5
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FBA6
    .byte $60
LFBAA:
    LDY #$0A                    ; FBAA
LFBAC:
    DEY                         ; FBAC
    BNE LFBAC                   ; FBAD
    LDA #$00                    ; FBAF
    STA VT_TIMER_IRQOFF         ; FBB1
    LDA $1C                     ; FBB4
    STA PPUADDR                 ; FBB6
    LDA $1D                     ; FBB9
    STA PPUADDR                 ; FBBB
    LDA $22                     ; FBBE
    STA PPUSCROLL               ; FBC0
    LDA $23                     ; FBC3
    STA PPUSCROLL               ; FBC5
    LDA $20                     ; FBC8
    STA PPUCTRL                 ; FBCA
    LDA $21                     ; FBCD
    STA PPUMASK                 ; FBCF
    RTS                         ; FBD2
LFBD3:
    .byte $00
LFBD4:
    .byte $00
LFBD5:
    .byte $00
LFBD6:
    .byte $00
LFBD7:
    .byte $00
LFBD8:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; FBD9
    CLD                         ; FBDB
    SEI                         ; FBDC
    LDX #$FF                    ; FBDD
    TXS                         ; FBDF
    LDA #$00                    ; FBE0
    STA PPUCTRL                 ; FBE2
    STA PPUMASK                 ; FBE5
    STA PPUSCROLL               ; FBE8
    STA PPUSCROLL               ; FBEB
    STA VT_TIMER_IRQOFF         ; FBEE
    LDA #$00                    ; FBF1
    STA SND_CHN                 ; FBF3
    LDA #$C0                    ; FBF6
    STA JOY2                    ; FBF8
LFBFB:
    LDA PPUSTATUS               ; FBFB
    BMI LFBFB                   ; FBFE
LFC00:
    LDA PPUSTATUS               ; FC00
    BPL LFC00                   ; FC03
    LDA #$3F                    ; FC05
    STA PPUADDR                 ; FC07
    LDA #$00                    ; FC0A
    STA PPUADDR                 ; FC0C
    LDX #$00                    ; FC0F
LFC11:
    LDA #$0E                    ; FC11
    STA PPUDATA                 ; FC13
    INX                         ; FC16
    BNE LFC11                   ; FC17
    TYA                         ; FC19
    PHA                         ; FC1A
    LDA LFBD3,Y                 ; FC1B
    PHA                         ; FC1E
    LDA LFBD4,Y                 ; FC1F
    PHA                         ; FC22
    LDA LFBD5,Y                 ; FC23
    PHA                         ; FC26
    LDA LFBD6,Y                 ; FC27
    PHA                         ; FC2A
    LDA LFBD7,Y                 ; FC2B
    PHA                         ; FC2E
    LDA LFBD8,Y                 ; FC2F
    PHA                         ; FC32
    LDX #$00                    ; FC33
LFC35:
    LDA LFC47,X                 ; FC35
    STA $0100,X                 ; FC38
    INX                         ; FC3B
    TXA                         ; FC3C
    CLC                         ; FC3D
    ADC #$47                    ; FC3E
    CMP #$73                    ; FC40
    BNE LFC35                   ; FC42
    JMP $0100                   ; FC44
LFC47:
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
    .byte $00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
