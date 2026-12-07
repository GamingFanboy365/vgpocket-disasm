; Road Race -- bank $0BF, file $17E000-$17FFFF, CPU $E000-$FFFF
; code 4414 bytes, CPU data 63, graphics 68, untouched 3866
.segment "BANK_0BF"

    .byte $0F,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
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
    .byte $A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$A9,$3F,$8D,$06,$20,$A9,$01
    .byte $8D,$06,$20,$A9,$0F,$8D,$34,$40,$A9,$04,$8D,$14,$40,$A9,$3F,$8D
    .byte $06,$20,$A9,$FF,$8D,$06,$20,$AD,$FF,$04,$8D,$07,$20,$60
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
    .byte $A5,$18,$29,$7F,$09,$04,$8D,$00,$20
LE121:
    LDA VramQueue,Y             ; E121
    AND #$40                    ; E124
    BEQ LE131                   ; E126
    .byte $A5,$18,$29,$7F,$29,$FB,$8D,$00,$20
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
    .byte $85,$2F,$A9,$00,$85,$2E,$60,$A5,$2F,$29,$F0,$18,$69,$10,$85,$2F
    .byte $A9,$00,$85,$2E,$60,$E6,$2F,$A9,$00,$85,$2E,$60,$85,$2E,$60,$A5
    .byte $2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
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
LE21A:
    LDA $87                     ; E21A
    AND #$10                    ; E21C
    BEQ LE219                   ; E21E
    LDA $87                     ; E220
    AND #$EF                    ; E222
    STA $87                     ; E224
    LDA PPUCTRL_Shadow          ; E226
    AND #$7F                    ; E228
    AND #$FB                    ; E22A
    STA PPUCTRL                 ; E22C
    TSX                         ; E22F
    STX $39                     ; E230
    LDX #$FF                    ; E232
    TXS                         ; E234
    LDA $89                     ; E235
    STA PPUADDR                 ; E237
    LDA $88                     ; E23A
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
    LDX $39                     ; E2BF
    TXS                         ; E2C1
    RTS                         ; E2C2
LE2C3:
    RTS                         ; E2C3
LE2C4:
    LDA $87                     ; E2C4
    AND #$20                    ; E2C6
    BEQ LE2C3                   ; E2C8
    LDA $87                     ; E2CA
    AND #$DF                    ; E2CC
    STA $87                     ; E2CE
    LDA PPUCTRL_Shadow          ; E2D0
    AND #$7F                    ; E2D2
    ORA #$04                    ; E2D4
    STA PPUCTRL                 ; E2D6
    TSX                         ; E2D9
    STX $39                     ; E2DA
    LDX #$1F                    ; E2DC
    TXS                         ; E2DE
    LDA $8B                     ; E2DF
    STA PPUADDR                 ; E2E1
    LDA $8A                     ; E2E4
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
    LDX $39                     ; E364
    TXS                         ; E366
    RTS                         ; E367
    .byte $A5,$1B,$18,$65,$17,$4A,$4A,$4A,$29,$1F,$85,$04,$A9,$00,$85,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$A5,$1A,$18,$65,$16,$4A,$4A,$4A
    .byte $29,$1F,$0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60
    .byte $20,$68,$E3,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03
    .byte $C8,$A9,$01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99
    .byte $00,$03,$C8,$84,$2D,$60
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
    .byte $A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26,$00,$26,$01,$26,$02,$26
    .byte $03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5,$05,$F0,$04,$90,$15,$B0
    .byte $06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5,$04,$85,$06,$A5,$07,$E5
    .byte $05,$85,$07,$38,$26,$00,$26,$01,$26,$02,$26,$03,$88,$D0,$D2,$60
    .byte $A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03
    .byte $B9,$64,$E4,$85,$04,$B9,$69,$E4,$85,$05,$20,$FC,$E3,$A5,$00,$99
    .byte $10,$00,$C8,$C0,$05,$D0,$DB,$60,$10,$E8,$64,$0A,$01,$27,$03,$00
    .byte $00,$00,$A5,$97,$0A,$A8,$B9,$9D,$00,$18,$65,$0E,$99,$9D,$00,$B9
    .byte $9E,$00,$65,$0F,$99,$9E,$00,$60
LE484:
    LDX IRQEnable               ; E484
    BEQ LE490                   ; E486
    .byte $A5,$1F,$8D,$01,$41,$8D,$02,$41
LE490:
    LDA #$00                    ; E490
    STA VT_TIMER_IRQOFF,X       ; E492
    RTS                         ; E495
DrawSpriteAt:
    PHA                         ; E496
    STX $AB                     ; E497
    STY $A9                     ; E499
    LDA #$00                    ; E49B
    STA $AE                     ; E49D
    LDA #$0C                    ; E49F
    STA $B3                     ; E4A1
    PLA                         ; E4A3
    JSR DrawSpriteByIndex       ; E4A4
    RTS                         ; E4A7
LoadStageNumber:
    STA $52                     ; E4A8
    LDA #$00                    ; E4AA
    STA $55                     ; E4AC
    LDA Addr8000Bank            ; E4AE
    PHA                         ; E4B0
    JSR LoadStage               ; E4B1
    PLA                         ; E4B4
    STA Addr8000Bank            ; E4B5
    JSR MapRom8000              ; E4B7
    RTS                         ; E4BA
LE4BB:
    STA $5C                     ; E4BB
    LDA $8D                     ; E4BD
    STA $5E                     ; E4BF
    LDA $8C                     ; E4C1
    LSR A                       ; E4C3
    LSR A                       ; E4C4
    LSR A                       ; E4C5
    LSR A                       ; E4C6
    STA $62                     ; E4C7
    LDA $8F                     ; E4C9
    STA $5F                     ; E4CB
    LDA $8E                     ; E4CD
    LSR A                       ; E4CF
    LSR A                       ; E4D0
    LSR A                       ; E4D1
    LSR A                       ; E4D2
    STA $63                     ; E4D3
    LDA Addr8000Bank            ; E4D5
    PHA                         ; E4D7
    JSR LEB3C                   ; E4D8
    PLA                         ; E4DB
    STA Addr8000Bank            ; E4DC
    JSR MapRom8000              ; E4DE
    RTS                         ; E4E1
LE4E2:
    LDA Addr8000Bank            ; E4E2
    PHA                         ; E4E4
    JSR LF07A                   ; E4E5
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
    .byte $A5,$18,$29,$DF,$85,$18,$60
LE510:
    LDA #$FE                    ; E510
    STA $05CD                   ; E512
    RTS                         ; E515
    .byte $8D,$CD,$05,$60
LE51A:
    JMP ClrACTFun               ; E51A
LE51D:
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
    .byte $A9,$00,$85,$05,$85,$04,$A9,$00,$85,$0F,$A5,$15,$10,$0A,$A9,$FF
    .byte $85,$05,$85,$04,$A9,$01,$85,$0F,$A5,$14,$45,$04,$18,$65,$0F,$85
    .byte $00,$A5,$15,$45,$05,$69,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85
    .byte $06,$A5,$30,$48,$20,$A2,$E5,$68,$85,$30,$20,$8A,$E1,$A5,$02,$18
    .byte $69,$80,$18,$65,$59,$60,$A9,$00,$85,$00,$A9,$00,$85,$01,$A5,$13
    .byte $85,$07,$A5,$12,$85,$06,$A5,$30,$48,$20,$02,$E6,$68,$85,$30,$20
    .byte $8A,$E1,$A5,$02,$18,$65,$58,$60,$A5,$06,$46,$07,$6A,$46,$07,$6A
    .byte $46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$18
    .byte $69,$20,$85,$30,$20,$8A,$E1,$46,$01,$66,$00,$46,$01,$66,$00,$46
    .byte $07,$66,$06,$46,$07,$66,$06,$46,$07,$66,$06,$A5,$06,$29,$0F,$85
    .byte $01,$06,$00,$26,$01,$A5,$01,$09,$80,$85,$01,$A0,$00,$B1,$00,$85
    .byte $02,$C8,$B1,$00,$85,$03,$A5,$02,$45,$04,$18,$65,$0F,$85,$02,$A5
    .byte $03,$45,$05,$69,$00,$85,$03,$60,$A5,$07,$4A,$18,$69,$20,$85,$30
    .byte $20,$8A,$E1,$46,$01,$66,$00,$46,$01,$66,$00,$A5,$07,$29,$01,$85
    .byte $07,$46,$07,$66,$06,$46,$07,$66,$06,$46,$07,$66,$06,$06,$06,$26
    .byte $07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26
    .byte $07,$06,$06,$26,$07,$A5,$06,$05,$00,$85,$00,$A5,$07,$85,$01,$06
    .byte $00,$26,$01,$A5,$01,$09,$80,$85,$01,$A0,$00,$B1,$00,$85,$02,$C8
    .byte $B1,$00,$85,$03,$60
LoadStage:
    LDA #$00                    ; E65F
    STA $87                     ; E661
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
    LDA $52                     ; E681
    ASL A                       ; E683
    TAY                         ; E684
    LDA LC001,Y                 ; E685
    STA $04                     ; E688
    LDA LC002,Y                 ; E68A
    STA $05                     ; E68D
    BCC LE69B                   ; E68F
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LE69B:
    LDY #$00                    ; E69B
    LDA ($04),Y                 ; E69D
    STA $4A                     ; E69F
    INY                         ; E6A1
    LDA ($04),Y                 ; E6A2
    STA $4B                     ; E6A4
    INY                         ; E6A6
    LDA ($04),Y                 ; E6A7
    STA $57                     ; E6A9
    INY                         ; E6AB
    LDA ($04),Y                 ; E6AC
    STA $56                     ; E6AE
    INY                         ; E6B0
    LDA ($04),Y                 ; E6B1
    STA $4C                     ; E6B3
    INY                         ; E6B5
    LDA ($04),Y                 ; E6B6
    STA $4D                     ; E6B8
    INY                         ; E6BA
    LDA ($04),Y                 ; E6BB
    STA $53                     ; E6BD
    INY                         ; E6BF
    LDA ($04),Y                 ; E6C0
    STA $54                     ; E6C2
    INY                         ; E6C4
    LDA ($04),Y                 ; E6C5
    STA $4E                     ; E6C7
    INY                         ; E6C9
    LDA ($04),Y                 ; E6CA
    STA $4F                     ; E6CC
    INY                         ; E6CE
    LDA ($04),Y                 ; E6CF
    STA $50                     ; E6D1
    INY                         ; E6D3
    LDA ($04),Y                 ; E6D4
    STA $51                     ; E6D6
    LDA Reg2010_Shadow          ; E6D8
    AND #$6D                    ; E6DA
    ORA #$04                    ; E6DC
    ORA $4B                     ; E6DE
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
    ADC $4C                     ; E6F2
    STA $4C                     ; E6F4
    LDA LaunchChrBase           ; E6F6
    CLC                         ; E6F8
    ADC #$00                    ; E6F9
    ASL A                       ; E6FB
    CLC                         ; E6FC
    ADC $4D                     ; E6FD
    STA $4D                     ; E6FF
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
    ADC $4C                     ; E711
    STA $4C                     ; E713
    LDA LaunchChrBase           ; E715
    CLC                         ; E717
    ADC #$00                    ; E718
    ASL A                       ; E71A
    ASL A                       ; E71B
    ASL A                       ; E71C
    ASL A                       ; E71D
    CLC                         ; E71E
    ADC $4D                     ; E71F
    STA $4D                     ; E721
LE723:
    LDA $4C                     ; E723
    STA ChrBank0000             ; E725
    LDA $4D                     ; E727
    STA ChrBank0800             ; E729
    JSR WriteChrBanks           ; E72B
    LDA Reg2018_Shadow          ; E72E
    AND #$F7                    ; E730
    ORA $53                     ; E732
    STA Reg2018_Shadow          ; E734
    STA VT_CHR_VA18             ; E736
    JSR DrawStageNametables     ; E739
    LDA $50                     ; E73C
    STA $04                     ; E73E
    LDA $51                     ; E740
    STA $05                     ; E742
    LDY #$00                    ; E744
    LDX #$00                    ; E746
LE748:
    LDA ($04),Y                 ; E748
    STA PaletteBuffer,X         ; E74A
    INY                         ; E74D
    LDA ($04),Y                 ; E74E
    STA $0480,X                 ; E750
    INY                         ; E753
    INX                         ; E754
    CPX #$10                    ; E755
    BNE LE748                   ; E757
    LDX #$00                    ; E759
LE75B:
    LDA ($04),Y                 ; E75B
    STA $0420,X                 ; E75D
    INY                         ; E760
    LDA ($04),Y                 ; E761
    STA $04A0,X                 ; E763
    INY                         ; E766
    INX                         ; E767
    CPX #$10                    ; E768
    BNE LE75B                   ; E76A
    LDX #$00                    ; E76C
LE76E:
    LDA ($04),Y                 ; E76E
    STA $0440,X                 ; E770
    INY                         ; E773
    LDA ($04),Y                 ; E774
    STA $04C0,X                 ; E776
    INY                         ; E779
    INX                         ; E77A
    CPX #$10                    ; E77B
    BNE LE76E                   ; E77D
    LDX #$00                    ; E77F
LE781:
    LDA ($04),Y                 ; E781
    STA $0460,X                 ; E783
    INY                         ; E786
    LDA ($04),Y                 ; E787
    STA $04E0,X                 ; E789
    INY                         ; E78C
    INX                         ; E78D
    CPX #$10                    ; E78E
    BNE LE781                   ; E790
    LDA PaletteBuffer           ; E792
    STA $0408                   ; E795
    STA $0410                   ; E798
    STA $0418                   ; E79B
    LDA $55                     ; E79E
    AND #$03                    ; E7A0
    STA $0F                     ; E7A2
    LDA PPUCTRL_Shadow          ; E7A4
    AND #$FC                    ; E7A6
    ORA $0F                     ; E7A8
    STA PPUCTRL_Shadow          ; E7AA
    LDA $58                     ; E7AC
    STA ScrollY                 ; E7AE
    LDA $59                     ; E7B0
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
    LDA $4A                     ; E7D4
    AND #$03                    ; E7D6
    JSR JumpTableA              ; E7D8
    .word DrawNametablesLayout0 ; E7DB
    .word DrawNametablesLayout1 ; E7DD
    .word DrawNametablesLayout2 ; E7DF
    .word DrawNametablesLayout3 ; E7E1
DrawNametablesLayout0:
    LDA #$00                    ; E7E3
    STA $17                     ; E7E5
    LDA #$00                    ; E7E7
    STA $00                     ; E7E9
    LDA #$20                    ; E7EB
    STA $01                     ; E7ED
    JSR DrawNametable           ; E7EF
    RTS                         ; E7F2
DrawNametablesLayout1:
    LDA #$00                    ; E7F3
    STA $17                     ; E7F5
    LDA #$00                    ; E7F7
    STA $00                     ; E7F9
    LDA #$20                    ; E7FB
    STA $01                     ; E7FD
    JSR DrawNametable           ; E7FF
    LDA #$01                    ; E802
    STA $17                     ; E804
    LDA #$00                    ; E806
    STA $00                     ; E808
    LDA #$2C                    ; E80A
    STA $01                     ; E80C
    JSR DrawNametable           ; E80E
    RTS                         ; E811
DrawNametablesLayout2:
    LDA #$00                    ; E812
    STA $17                     ; E814
    LDA #$00                    ; E816
    STA $00                     ; E818
    LDA #$20                    ; E81A
    STA $01                     ; E81C
    JSR DrawNametable           ; E81E
    LDA #$01                    ; E821
    STA $17                     ; E823
    LDA #$00                    ; E825
    STA $00                     ; E827
    LDA #$2C                    ; E829
    STA $01                     ; E82B
    JSR DrawNametable           ; E82D
    RTS                         ; E830
DrawNametablesLayout3:
    LDA #$00                    ; E831
    STA $17                     ; E833
    LDA #$00                    ; E835
    STA $00                     ; E837
    LDA #$20                    ; E839
    STA $01                     ; E83B
    JSR DrawNametable           ; E83D
    RTS                         ; E840
DrawNametable:
    LDA $4E                     ; E841
    CLC                         ; E843
    ADC $17                     ; E844
    STA $06                     ; E846
    LDA $4F                     ; E848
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
    LDA $4E                     ; E86F
    CLC                         ; E871
    ADC $17                     ; E872
    AND #$07                    ; E874
    STA $07                     ; E876
    LDA $4F                     ; E878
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
    STA $0140,X                 ; E8E9
    INX                         ; E8EC
    INY                         ; E8ED
    CPY #$40                    ; E8EE
    BNE LE8E7                   ; E8F0
    RTS                         ; E8F2
    .byte $98,$48,$8A,$48,$A5,$30,$48,$A5,$05,$4A,$4A,$18,$65,$4E,$4A,$4A
    .byte $4A,$18,$69,$0A,$85,$30,$20,$8A,$E1,$A5,$05,$29,$03,$85,$01,$A5
    .byte $05,$4A,$4A,$18,$65,$4E,$29,$07,$0A,$0A,$18,$65,$01,$18,$69,$80
    .byte $85,$05,$A5,$03,$18,$29,$0F,$69,$20,$85,$03,$A2,$00,$A0,$00,$8A
    .byte $48,$A6,$2D,$A5,$03,$9D,$00,$03,$E8,$A5,$02,$9D,$00,$03,$E8,$A5
    .byte $06,$38,$E9,$01,$09,$40,$9D,$00,$03,$E8,$B1,$04,$9D,$00,$03,$E8
    .byte $C8,$C4,$06,$D0,$F5,$86,$2D,$68,$AA,$A5,$04,$18,$69,$20,$85,$04
    .byte $A5,$05,$69,$00,$85,$05,$A5,$02,$18,$69,$20,$85,$02,$A5,$03,$69
    .byte $00,$85,$03,$E8,$E4,$07,$D0,$B5,$68,$85,$30,$20,$8A,$E1,$68,$AA
    .byte $68,$A8,$60,$98,$48,$8A,$48,$A5,$30,$48,$A5,$05,$4A,$4A,$18,$65
    .byte $4E,$4A,$4A,$4A,$18,$69,$0A,$85,$30,$20,$8A,$E1,$A2,$00,$A0,$00
    .byte $98,$48,$85,$17,$18,$65,$04,$85,$00,$A5,$05,$69,$00,$29,$03,$85
    .byte $01,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66
    .byte $00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$06,$00,$06
    .byte $00,$06,$00,$A5,$04,$18,$65,$17,$29,$1F,$4A,$4A,$18,$65,$00,$18
    .byte $69,$C0,$85,$00,$A9,$03,$85,$01,$A5,$05,$4A,$4A,$18,$65,$4E,$29
    .byte $07,$0A,$0A,$18,$65,$01,$18,$69,$80,$85,$01,$A0,$00,$B1,$00,$85
    .byte $0E,$A5,$04,$18,$65,$17,$29,$40,$4A,$4A,$4A,$4A,$4A,$85,$0F,$A5
    .byte $04,$18,$65,$17,$29,$02,$4A,$18,$65,$0F,$A8,$A5,$0E,$39,$18,$EB
    .byte $C0,$00,$F0,$06,$4A,$4A,$88,$4C,$23,$EA,$85,$0F,$68,$A8,$18,$65
    .byte $02,$85,$00,$A5,$03,$69,$00,$29,$03,$85,$01,$8A,$48,$98,$48,$46
    .byte $01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46
    .byte $01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$06,$00,$06,$00,$06
    .byte $00,$A5,$02,$18,$65,$17,$29,$1F,$4A,$4A,$18,$65,$00,$85,$00,$A5
    .byte $03,$29,$04,$0A,$0A,$0A,$0A,$18,$65,$00,$AA,$A5,$03,$29,$FC,$18
    .byte $69,$03,$18,$69,$20,$85,$01,$A5,$00,$18,$69,$C0,$85,$00,$A5,$02
    .byte $18,$65,$17,$29,$40,$4A,$4A,$4A,$4A,$4A,$85,$0E,$A5,$02,$18,$65
    .byte $17,$29,$02,$4A,$18,$65,$0E,$0A,$0A,$18,$65,$0F,$A8,$BD,$40,$01
    .byte $39,$2C,$EB,$19,$1C,$EB,$9D,$40,$01,$BD,$40,$01,$85,$0E,$A6,$2D
    .byte $A5,$01,$9D,$00,$03,$E8,$A5,$00,$9D,$00,$03,$E8,$A9,$40,$9D,$00
    .byte $03,$E8,$A5,$0E,$9D,$00,$03,$E8,$86,$2D,$68,$A8,$68,$AA,$C8,$C8
    .byte $C4,$06,$F0,$03,$4C,$A3,$E9,$A5,$04,$18,$69,$40,$85,$04,$A5,$05
    .byte $69,$00,$85,$05,$A5,$02,$18,$69,$40,$85,$02,$A5,$03,$69,$00,$85
    .byte $03,$E8,$E8,$E4,$07,$F0,$03,$4C,$A1,$E9,$68,$85,$30,$20,$8A,$E1
    .byte $68,$AA,$68,$A8,$60,$03,$0C,$30,$C0,$00,$01,$02,$03,$00,$04,$08
    .byte $0C,$00,$10,$20,$30,$00,$40,$80,$C0,$FC,$FC,$FC,$FC,$F3,$F3,$F3
    .byte $F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LEB3C:
    LDA PPUCTRL_Shadow          ; EB3C
    AND #$7F                    ; EB3E
    STA PPUCTRL                 ; EB40
    JSR ClearPaletteBuffer      ; EB43
    JSR WaitVBlankStart         ; EB46
    JSR UploadPalette           ; EB49
    LDA Reg4106_Shadow          ; EB4C
    STA VT_4106                 ; EB4E
    LDA $5C                     ; EB51
    ASL A                       ; EB53
    TAY                         ; EB54
    LDA LC11D,Y                 ; EB55
    STA $04                     ; EB58
    LDA LC11E,Y                 ; EB5A
    STA $05                     ; EB5D
    BCC LEB6B                   ; EB5F
    .byte $B9,$1D,$C2,$85,$04,$B9,$1E,$C2,$85,$05
LEB6B:
    LDY #$00                    ; EB6B
    LDA ($04),Y                 ; EB6D
    STA $81                     ; EB6F
    INY                         ; EB71
    LDA ($04),Y                 ; EB72
    STA $82                     ; EB74
    INY                         ; EB76
    LDA ($04),Y                 ; EB77
    STA $00                     ; EB79
    INY                         ; EB7B
    LDA ($04),Y                 ; EB7C
    STA $01                     ; EB7E
    LDA $81                     ; EB80
    STA Addr8000Bank            ; EB82
    JSR MapRom8000              ; EB84
    LDY #$00                    ; EB87
    LDA ($00),Y                 ; EB89
    STA $6E                     ; EB8B
    INY                         ; EB8D
    LDA ($00),Y                 ; EB8E
    STA $6F                     ; EB90
    INY                         ; EB92
    LDA ($00),Y                 ; EB93
    STA $70                     ; EB95
    INY                         ; EB97
    LDA ($00),Y                 ; EB98
    STA $71                     ; EB9A
    INY                         ; EB9C
    LDA ($00),Y                 ; EB9D
    STA $90                     ; EB9F
    INY                         ; EBA1
    LDA ($00),Y                 ; EBA2
    STA $91                     ; EBA4
    INY                         ; EBA6
    LDA ($00),Y                 ; EBA7
    STA $83                     ; EBA9
    INY                         ; EBAB
    LDA ($00),Y                 ; EBAC
    STA $84                     ; EBAE
    INY                         ; EBB0
    LDA ($00),Y                 ; EBB1
    STA $85                     ; EBB3
    INY                         ; EBB5
    LDA ($00),Y                 ; EBB6
    STA $86                     ; EBB8
    INY                         ; EBBA
    LDA ($00),Y                 ; EBBB
    STA $72                     ; EBBD
    INY                         ; EBBF
    LDA ($00),Y                 ; EBC0
    STA $73                     ; EBC2
    INY                         ; EBC4
    LDA ($00),Y                 ; EBC5
    STA $74                     ; EBC7
    INY                         ; EBC9
    LDA ($00),Y                 ; EBCA
    STA $75                     ; EBCC
    INY                         ; EBCE
    LDA ($00),Y                 ; EBCF
    STA $76                     ; EBD1
    INY                         ; EBD3
    LDA ($00),Y                 ; EBD4
    STA $77                     ; EBD6
    INY                         ; EBD8
    LDA ($00),Y                 ; EBD9
    STA $7A                     ; EBDB
    INY                         ; EBDD
    LDA ($00),Y                 ; EBDE
    STA $7B                     ; EBE0
    INY                         ; EBE2
    LDA ($00),Y                 ; EBE3
    STA $78                     ; EBE5
    INY                         ; EBE7
    LDA ($00),Y                 ; EBE8
    STA $79                     ; EBEA
    INY                         ; EBEC
    LDA ($00),Y                 ; EBED
    STA $7C                     ; EBEF
    INY                         ; EBF1
    LDA ($00),Y                 ; EBF2
    STA $7D                     ; EBF4
    LDA #$00                    ; EBF6
    STA ScrollY                 ; EBF8
    STA ScrollX                 ; EBFA
    STA $66                     ; EBFC
    STA $67                     ; EBFE
    LDA #$00                    ; EC00
    STA $92                     ; EC02
    STA $93                     ; EC04
    STA $87                     ; EC06
    LDA Reg2010_Shadow          ; EC08
    AND #$6D                    ; EC0A
    ORA #$04                    ; EC0C
    ORA $82                     ; EC0E
    STA Reg2010_Shadow          ; EC10
    STA VT_GFXCTRL1             ; EC12
    LDA Reg2010_Shadow          ; EC15
    AND #$10                    ; EC17
    BEQ LEC31                   ; EC19
    .byte $A5,$48,$18,$69,$01,$0A,$18,$65,$83,$85,$83,$A5,$48,$18,$69,$01
    .byte $0A,$18,$65,$84,$85,$84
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
    ADC $83                     ; EC41
    STA $83                     ; EC43
    LDA LaunchChrBase           ; EC45
    CLC                         ; EC47
    ADC #$01                    ; EC48
    ASL A                       ; EC4A
    ASL A                       ; EC4B
    ASL A                       ; EC4C
    ASL A                       ; EC4D
    CLC                         ; EC4E
    ADC $84                     ; EC4F
    STA $84                     ; EC51
LEC53:
    LDA $83                     ; EC53
    STA ChrBank0000             ; EC55
    LDA $84                     ; EC57
    STA ChrBank0800             ; EC59
    JSR WriteChrBanks           ; EC5B
    LDA Reg2018_Shadow          ; EC5E
    AND #$F7                    ; EC60
    ORA $85                     ; EC62
    STA Reg2018_Shadow          ; EC64
    STA VT_CHR_VA18             ; EC66
    JSR LED5B                   ; EC69
    LDA $76                     ; EC6C
    STA $04                     ; EC6E
    LDA $77                     ; EC70
    STA $05                     ; EC72
    LDY #$00                    ; EC74
    LDX #$00                    ; EC76
LEC78:
    LDA ($04),Y                 ; EC78
    STA PaletteBuffer,X         ; EC7A
    INY                         ; EC7D
    LDA ($04),Y                 ; EC7E
    STA $0480,X                 ; EC80
    INY                         ; EC83
    INX                         ; EC84
    CPX #$10                    ; EC85
    BNE LEC78                   ; EC87
    LDX #$00                    ; EC89
LEC8B:
    LDA ($04),Y                 ; EC8B
    STA $0420,X                 ; EC8D
    INY                         ; EC90
    LDA ($04),Y                 ; EC91
    STA $04A0,X                 ; EC93
    INY                         ; EC96
    INX                         ; EC97
    CPX #$10                    ; EC98
    BNE LEC8B                   ; EC9A
    LDX #$00                    ; EC9C
LEC9E:
    LDA ($04),Y                 ; EC9E
    STA $0440,X                 ; ECA0
    INY                         ; ECA3
    LDA ($04),Y                 ; ECA4
    STA $04C0,X                 ; ECA6
    INY                         ; ECA9
    INX                         ; ECAA
    CPX #$10                    ; ECAB
    BNE LEC9E                   ; ECAD
    LDX #$00                    ; ECAF
LECB1:
    LDA ($04),Y                 ; ECB1
    STA $0460,X                 ; ECB3
    INY                         ; ECB6
    LDA ($04),Y                 ; ECB7
    STA $04E0,X                 ; ECB9
    INY                         ; ECBC
    INX                         ; ECBD
    CPX #$10                    ; ECBE
    BNE LECB1                   ; ECC0
    LDA PaletteBuffer           ; ECC2
    STA $0408                   ; ECC5
    STA $0410                   ; ECC8
    STA $0418                   ; ECCB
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
    LDA $94                     ; ECED
    STA Addr8000Bank            ; ECEF
    JSR MapRom8000              ; ECF1
    LDA $5E                     ; ECF4
    STA $60                     ; ECF6
    LDA $5F                     ; ECF8
    STA $61                     ; ECFA
    LDA $62                     ; ECFC
    STA $64                     ; ECFE
    LDA $63                     ; ED00
    STA $65                     ; ED02
    LDA $66                     ; ED04
    STA $68                     ; ED06
    LDA $67                     ; ED08
    STA $69                     ; ED0A
    JSR LF38D                   ; ED0C
    STA $80                     ; ED0F
    RTS                         ; ED11
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E,$48,$A5
    .byte $5F,$85,$61,$A5,$63,$85,$65,$A5,$67,$85,$69,$20,$A3,$ED,$20,$9B
    .byte $E0,$20,$1A,$E2,$E6,$68,$A5,$68,$C9,$1E,$D0,$02,$A9,$00,$85,$68
    .byte $29,$01,$D0,$0E,$E6,$64,$A5,$64,$C9,$10,$90,$06,$A9,$00,$85,$64
    .byte $E6,$60,$68,$38,$E9,$01,$D0,$C6,$60
LED5B:
    LDA $5F                     ; ED5B
    STA $61                     ; ED5D
    LDA $63                     ; ED5F
    STA $65                     ; ED61
    LDA $67                     ; ED63
    STA $69                     ; ED65
    LDA #$20                    ; ED67
LED69:
    PHA                         ; ED69
    LDA $5E                     ; ED6A
    STA $60                     ; ED6C
    LDA $62                     ; ED6E
    STA $64                     ; ED70
    LDA $66                     ; ED72
    STA $68                     ; ED74
    JSR LEE5E                   ; ED76
    JSR WaitVBlankStart         ; ED79
    JSR LE2C4                   ; ED7C
    JSR FlushVramQueue          ; ED7F
    INC $69                     ; ED82
    LDA $69                     ; ED84
    AND #$3F                    ; ED86
    STA $69                     ; ED88
    AND #$01                    ; ED8A
    BNE LED9C                   ; ED8C
    INC $65                     ; ED8E
    LDA $65                     ; ED90
    CMP #$10                    ; ED92
    BCC LED9C                   ; ED94
    LDA #$00                    ; ED96
    STA $65                     ; ED98
    INC $61                     ; ED9A
LED9C:
    PLA                         ; ED9C
    SEC                         ; ED9D
    SBC #$01                    ; ED9E
    BNE LED69                   ; EDA0
    RTS                         ; EDA2
LEDA3:
    JSR LEEF9                   ; EDA3
    LDA #$10                    ; EDA6
    STA $10                     ; EDA8
LEDAA:
    JSR LEF0A                   ; EDAA
    JSR LEF3B                   ; EDAD
    JSR LEF47                   ; EDB0
    LDA $69                     ; EDB3
    AND #$1F                    ; EDB5
    TAX                         ; EDB7
    LDA ($04),Y                 ; EDB8
    STA $0100,X                 ; EDBA
    INY                         ; EDBD
    INX                         ; EDBE
    LDA ($04),Y                 ; EDBF
    STA $0100,X                 ; EDC1
    JSR LF561                   ; EDC4
    INC $69                     ; EDC7
    INC $69                     ; EDC9
    LDA $69                     ; EDCB
    AND #$1F                    ; EDCD
    STA $69                     ; EDCF
    AND #$01                    ; EDD1
    BNE LEDE3                   ; EDD3
    INC $65                     ; EDD5
    LDA $65                     ; EDD7
    CMP #$10                    ; EDD9
    BCC LEDE3                   ; EDDB
    LDA #$00                    ; EDDD
    STA $65                     ; EDDF
    INC $61                     ; EDE1
LEDE3:
    DEC $10                     ; EDE3
    BNE LEDAA                   ; EDE5
    LDA $87                     ; EDE7
    ORA #$10                    ; EDE9
    STA $87                     ; EDEB
    LDA $68                     ; EDED
    STA $88                     ; EDEF
    LDA #$00                    ; EDF1
    STA $89                     ; EDF3
    ASL $88                     ; EDF5
    ROL $89                     ; EDF7
    ASL $88                     ; EDF9
    ROL $89                     ; EDFB
    ASL $88                     ; EDFD
    ROL $89                     ; EDFF
    ASL $88                     ; EE01
    ROL $89                     ; EE03
    ASL $88                     ; EE05
    ROL $89                     ; EE07
    LDA $89                     ; EE09
    CLC                         ; EE0B
    ADC #$20                    ; EE0C
    STA $89                     ; EE0E
    LDA #$23                    ; EE10
    STA $01                     ; EE12
    LDA $69                     ; EE14
    LSR A                       ; EE16
    LSR A                       ; EE17
    CLC                         ; EE18
    ADC #$C0                    ; EE19
    STA $00                     ; EE1B
    LDA $68                     ; EE1D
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
    LDA $0140,Y                 ; EE44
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
LEE5E:
    JSR LEEF9                   ; EE5E
    LDA #$0F                    ; EE61
    STA $10                     ; EE63
LEE65:
    JSR LEF0A                   ; EE65
    JSR LEF3B                   ; EE68
    JSR LEF47                   ; EE6B
    LDA $68                     ; EE6E
    AND #$1F                    ; EE70
    TAX                         ; EE72
    LDA ($04),Y                 ; EE73
    STA $0120,X                 ; EE75
    INY                         ; EE78
    INY                         ; EE79
    INX                         ; EE7A
    LDA ($04),Y                 ; EE7B
    STA $0120,X                 ; EE7D
    JSR LF590                   ; EE80
    INC $68                     ; EE83
    INC $68                     ; EE85
    LDA $68                     ; EE87
    CMP #$1E                    ; EE89
    BNE LEE8F                   ; EE8B
    LDA #$00                    ; EE8D
LEE8F:
    STA $68                     ; EE8F
    AND #$01                    ; EE91
    BNE LEEA3                   ; EE93
    INC $64                     ; EE95
    LDA $64                     ; EE97
    CMP #$10                    ; EE99
    BCC LEEA3                   ; EE9B
    .byte $A9,$00,$85,$64,$E6,$60
LEEA3:
    DEC $10                     ; EEA3
    BNE LEE65                   ; EEA5
    LDA $87                     ; EEA7
    ORA #$20                    ; EEA9
    STA $87                     ; EEAB
    LDA $69                     ; EEAD
    STA $8A                     ; EEAF
    LDA #$20                    ; EEB1
    STA $8B                     ; EEB3
    LDA #$23                    ; EEB5
    STA $01                     ; EEB7
    LDA $69                     ; EEB9
    LSR A                       ; EEBB
    LSR A                       ; EEBC
    CLC                         ; EEBD
    ADC #$C0                    ; EEBE
    STA $00                     ; EEC0
    LDA #$08                    ; EEC2
    STA $0F                     ; EEC4
    LDA $69                     ; EEC6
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
    LDA $0140,Y                 ; EEDF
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
LEEF9:
    LDA $60                     ; EEF9
    STA $00                     ; EEFB
    LDA $6F                     ; EEFD
    ASL A                       ; EEFF
    STA $01                     ; EF00
    JSR Multiply8x8             ; EF02
    LDA $60                     ; EF05
    STA $03                     ; EF07
    RTS                         ; EF09
LEF0A:
    LDA $02                     ; EF0A
    STA $17                     ; EF0C
    LDA $60                     ; EF0E
    CMP $03                     ; EF10
    BEQ LEF32                   ; EF12
    .byte $90,$0E,$A5,$17,$18,$65,$6F,$18,$65,$6F,$85,$17,$20,$32,$EF,$60
    .byte $A5,$17,$38,$E5,$6F,$38,$E5,$6F,$85,$17,$20,$32,$EF,$60
LEF32:
    LDA $61                     ; EF32
    ASL A                       ; EF34
    CLC                         ; EF35
    ADC $17                     ; EF36
    STA $17                     ; EF38
    RTS                         ; EF3A
LEF3B:
    LDA $64                     ; EF3B
    ASL A                       ; EF3D
    ASL A                       ; EF3E
    ASL A                       ; EF3F
    ASL A                       ; EF40
    CLC                         ; EF41
    ADC $65                     ; EF42
    STA $16                     ; EF44
    RTS                         ; EF46
LEF47:
    LDA $17                     ; EF47
    TAY                         ; EF49
    LDA ($72),Y                 ; EF4A
    STA $04                     ; EF4C
    INY                         ; EF4E
    LDA ($72),Y                 ; EF4F
    STA $05                     ; EF51
    LDY $16                     ; EF53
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
    ADC $74                     ; EF79
    STA $04                     ; EF7B
    LDA $05                     ; EF7D
    ADC $75                     ; EF7F
    STA $05                     ; EF81
    LDA $68                     ; EF83
    AND #$01                    ; EF85
    ASL A                       ; EF87
    TAY                         ; EF88
    LDA $69                     ; EF89
    AND #$01                    ; EF8B
    BEQ LEF90                   ; EF8D
    INY                         ; EF8F
LEF90:
    RTS                         ; EF90
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5,$68,$29,$01,$0A
    .byte $A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8,$B1,$04,$48,$A5
    .byte $68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$69
    .byte $85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00,$91,$04,$68,$A0
    .byte $01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05
    .byte $A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
LF07A:
    LDA $87                     ; F07A
    CMP #$00                    ; F07C
    BEQ LF0E3                   ; F07E
    CMP #$FF                    ; F080
    BEQ LF0E3                   ; F082
    CMP #$80                    ; F084
    BNE LF0E3                   ; F086
    LDA $94                     ; F088
    STA Addr8000Bank            ; F08A
    JSR MapRom8000              ; F08C
    JSR LF48C                   ; F08F
    JSR LF306                   ; F092
    JSR LF3A1                   ; F095
    JSR LF0E4                   ; F098
    JSR LF170                   ; F09B
    LDA $81                     ; F09E
    STA Addr8000Bank            ; F0A0
    JSR MapRom8000              ; F0A2
    JSR LF23F                   ; F0A5
    JSR LF27E                   ; F0A8
    JSR LF2A0                   ; F0AB
    JSR LF2E4                   ; F0AE
    LDA #$00                    ; F0B1
    STA $01                     ; F0B3
    LDA $7E                     ; F0B5
    BPL LF0BD                   ; F0B7
    LDA #$FF                    ; F0B9
    STA $01                     ; F0BB
LF0BD:
    LDA $8C                     ; F0BD
    CLC                         ; F0BF
    ADC $7E                     ; F0C0
    STA $8C                     ; F0C2
    LDA $8D                     ; F0C4
    ADC $01                     ; F0C6
    STA $8D                     ; F0C8
    LDA #$00                    ; F0CA
    STA $01                     ; F0CC
    LDA $7F                     ; F0CE
    BPL LF0D6                   ; F0D0
    .byte $A9,$FF,$85,$01
LF0D6:
    LDA $8E                     ; F0D6
    CLC                         ; F0D8
    ADC $7F                     ; F0D9
    STA $8E                     ; F0DB
    LDA $8F                     ; F0DD
    ADC $01                     ; F0DF
    STA $8F                     ; F0E1
LF0E3:
    RTS                         ; F0E3
LF0E4:
    LDA $80                     ; F0E4
    AND #$01                    ; F0E6
    BEQ LF104                   ; F0E8
    LDA $7F                     ; F0EA
    CMP #$80                    ; F0EC
    BCS LF104                   ; F0EE
    LDA ScrollX                 ; F0F0
    CLC                         ; F0F2
    ADC $7F                     ; F0F3
    STA ScrollX                 ; F0F5
    LSR A                       ; F0F7
    LSR A                       ; F0F8
    LSR A                       ; F0F9
    CMP $67                     ; F0FA
    BEQ LF104                   ; F0FC
    .byte $A5,$87,$09,$01,$85,$87
LF104:
    LDA $80                     ; F104
    AND #$02                    ; F106
    BEQ LF124                   ; F108
    LDA $7F                     ; F10A
    CMP #$80                    ; F10C
    BCC LF124                   ; F10E
    .byte $A5,$1A,$18,$65,$7F,$85,$1A,$4A,$4A,$4A,$C5,$67,$F0,$06,$A5,$87
    .byte $09,$02,$85,$87
LF124:
    LDA $80                     ; F124
    AND #$04                    ; F126
    BEQ LF14A                   ; F128
    LDA $7E                     ; F12A
    CMP #$80                    ; F12C
    BCS LF14A                   ; F12E
    LDA ScrollY                 ; F130
    CLC                         ; F132
    ADC $7E                     ; F133
    CMP #$F0                    ; F135
    BCC LF13B                   ; F137
    .byte $A9,$00
LF13B:
    STA ScrollY                 ; F13B
    LSR A                       ; F13D
    LSR A                       ; F13E
    LSR A                       ; F13F
    CMP $66                     ; F140
    BEQ LF14A                   ; F142
    .byte $A5,$87,$09,$04,$85,$87
LF14A:
    LDA $80                     ; F14A
    AND #$08                    ; F14C
    BEQ LF16F                   ; F14E
    LDA $7E                     ; F150
    CMP #$80                    ; F152
    BCC LF16F                   ; F154
    LDA ScrollY                 ; F156
    CLC                         ; F158
    ADC $7E                     ; F159
    BCS LF160                   ; F15B
    SEC                         ; F15D
    SBC #$10                    ; F15E
LF160:
    STA ScrollY                 ; F160
    LSR A                       ; F162
    LSR A                       ; F163
    LSR A                       ; F164
    CMP $66                     ; F165
    BEQ LF16F                   ; F167
    LDA $87                     ; F169
    ORA #$08                    ; F16B
    STA $87                     ; F16D
LF16F:
    RTS                         ; F16F
LF170:
    LDA $87                     ; F170
    AND #$01                    ; F172
    BEQ LF1A0                   ; F174
    .byte $E6,$67,$A5,$67,$29,$1F,$85,$67,$29,$01,$D0,$1E,$E6,$63,$A5,$63
    .byte $C9,$10,$90,$16,$A9,$00,$85,$63,$E6,$5F,$A5,$95,$29,$40,$F0,$0A
    .byte $A5,$5F,$C5,$6F,$D0,$04,$A9,$00,$85,$5F
LF1A0:
    LDA $87                     ; F1A0
    AND #$02                    ; F1A2
    BEQ LF1D3                   ; F1A4
    .byte $C6,$67,$A5,$67,$29,$1F,$85,$67,$29,$01,$F0,$21,$C6,$63,$A5,$63
    .byte $C9,$FF,$90,$19,$A9,$0F,$85,$63,$C6,$5F,$A5,$95,$29,$40,$F0,$0D
    .byte $A5,$5F,$C9,$FF,$D0,$07,$A5,$6F,$38,$E9,$01,$85,$5F
LF1D3:
    LDA $87                     ; F1D3
    AND #$04                    ; F1D5
    BEQ LF207                   ; F1D7
    .byte $E6,$66,$A5,$66,$C9,$1E,$D0,$02,$A9,$00,$85,$66,$29,$01,$D0,$1E
    .byte $E6,$62,$A5,$62,$C9,$10,$90,$16,$A9,$00,$85,$62,$E6,$5E,$A5,$95
    .byte $29,$80,$F0,$0A,$A5,$5E,$C5,$6E,$D0,$04,$A9,$00,$85,$5E
LF207:
    LDA $87                     ; F207
    AND #$08                    ; F209
    BEQ LF23E                   ; F20B
    DEC $66                     ; F20D
    LDA $66                     ; F20F
    CMP #$FF                    ; F211
    BNE LF217                   ; F213
    LDA #$1D                    ; F215
LF217:
    STA $66                     ; F217
    AND #$01                    ; F219
    BEQ LF23E                   ; F21B
    DEC $62                     ; F21D
    LDA $62                     ; F21F
    CMP #$FF                    ; F221
    BCC LF23E                   ; F223
    LDA #$0F                    ; F225
    STA $62                     ; F227
    DEC $5E                     ; F229
    LDA $95                     ; F22B
    AND #$80                    ; F22D
    BEQ LF23E                   ; F22F
    .byte $A5,$5E,$C9,$FF,$D0,$07,$A5,$6E,$38,$E9,$01,$85,$5E
LF23E:
    RTS                         ; F23E
LF23F:
    LDA $87                     ; F23F
    AND #$01                    ; F241
    BEQ LF27D                   ; F243
    .byte $A5,$5E,$85,$60,$A5,$5F,$85,$61,$A5,$62,$85,$64,$A5,$63,$18,$69
    .byte $10,$C9,$10,$90,$11,$E6,$61,$48,$A5,$61,$C5,$6F,$D0,$04,$A9,$00
    .byte $85,$61,$68,$38,$E9,$10,$85,$65,$A5,$66,$85,$68,$A5,$67,$18,$69
    .byte $20,$29,$1F,$85,$69,$20,$5E,$EE
LF27D:
    RTS                         ; F27D
LF27E:
    LDA $87                     ; F27E
    AND #$02                    ; F280
    BEQ LF29F                   ; F282
    .byte $A5,$5E,$85,$60,$A5,$5F,$85,$61,$A5,$62,$85,$64,$A5,$63,$85,$65
    .byte $A5,$66,$85,$68,$A5,$67,$85,$69,$20,$5E,$EE
LF29F:
    RTS                         ; F29F
LF2A0:
    LDA $87                     ; F2A0
    AND #$04                    ; F2A2
    BEQ LF2E3                   ; F2A4
    .byte $A5,$5E,$85,$60,$A5,$5F,$85,$61,$A5,$62,$18,$69,$0F,$C9,$10,$90
    .byte $11,$E6,$60,$48,$A5,$60,$C5,$6E,$D0,$04,$A9,$00,$85,$60,$68,$38
    .byte $E9,$10,$85,$64,$A5,$63,$85,$65,$A5,$66,$18,$69,$1E,$C9,$1E,$90
    .byte $03,$38,$E9,$1E,$85,$68,$A5,$67,$85,$69,$20,$A3,$ED
LF2E3:
    RTS                         ; F2E3
LF2E4:
    LDA $87                     ; F2E4
    AND #$08                    ; F2E6
    BEQ LF305                   ; F2E8
    LDA $5E                     ; F2EA
    STA $60                     ; F2EC
    LDA $5F                     ; F2EE
    STA $61                     ; F2F0
    LDA $62                     ; F2F2
    STA $64                     ; F2F4
    LDA $63                     ; F2F6
    STA $65                     ; F2F8
    LDA $66                     ; F2FA
    STA $68                     ; F2FC
    LDA $67                     ; F2FE
    STA $69                     ; F300
    JSR LEDA3                   ; F302
LF305:
    RTS                         ; F305
LF306:
    LDA $95                     ; F306
    AND #$40                    ; F308
    BNE LF349                   ; F30A
    LDA $7F                     ; F30C
    CMP #$80                    ; F30E
    BCS LF32B                   ; F310
    LDA #$10                    ; F312
    STA $0F                     ; F314
    JSR LF4E9                   ; F316
    BCC LF32B                   ; F319
    LDA ScrollX                 ; F31B
    AND #$0F                    ; F31D
    BEQ LF327                   ; F31F
    .byte $A5,$80,$29,$01,$D0,$04
LF327:
    LDA #$00                    ; F327
    STA $7F                     ; F329
LF32B:
    LDA $7F                     ; F32B
    CMP #$80                    ; F32D
    BCC LF349                   ; F32F
    .byte $A5,$5F,$D0,$14,$A5,$63,$D0,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$80
    .byte $29,$02,$D0,$04,$A9,$00,$85,$7F
LF349:
    LDA $95                     ; F349
    AND #$80                    ; F34B
    BNE LF38C                   ; F34D
    LDA $7E                     ; F34F
    CMP #$80                    ; F351
    BCS LF36E                   ; F353
    LDA #$0F                    ; F355
    STA $0F                     ; F357
    JSR LF525                   ; F359
    BCC LF36E                   ; F35C
    .byte $A5,$1B,$29,$0F,$F0,$06,$A5,$80,$29,$04,$D0,$04,$A9,$00,$85,$7E
LF36E:
    LDA $7E                     ; F36E
    CMP #$80                    ; F370
    BCC LF38C                   ; F372
    LDA $5E                     ; F374
    BNE LF38C                   ; F376
    .byte $A5,$62,$D0,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$80,$29,$08,$D0,$04
    .byte $A9,$00,$85,$7E
LF38C:
    RTS                         ; F38C
LF38D:
    LDA $60                     ; F38D
    STA $00                     ; F38F
    LDA $6F                     ; F391
    STA $01                     ; F393
    JSR Multiply8x8             ; F395
    LDA $02                     ; F398
    CLC                         ; F39A
    ADC $61                     ; F39B
    TAY                         ; F39D
    LDA ($7A),Y                 ; F39E
    RTS                         ; F3A0
LF3A1:
    LDA $95                     ; F3A1
    AND #$40                    ; F3A3
    BNE LF416                   ; F3A5
    LDA $7F                     ; F3A7
    CMP #$80                    ; F3A9
    BCS LF3E0                   ; F3AB
    LDA $69                     ; F3AD
    AND #$01                    ; F3AF
    BEQ LF3E0                   ; F3B1
    .byte $A5,$1A,$18,$65,$7F,$4A,$4A,$4A,$C5,$69,$F0,$21,$A9,$11,$85,$0F
    .byte $20,$E9,$F4,$B0,$0F,$A5,$65,$C9,$0F,$90,$12,$E6,$61,$20,$8D,$F3
    .byte $29,$01,$D0,$09,$A9,$08,$38,$E5,$1A,$29,$07,$85,$7F
LF3E0:
    LDA $7F                     ; F3E0
    CMP #$80                    ; F3E2
    BCC LF416                   ; F3E4
    .byte $A5,$69,$29,$01,$D0,$2A,$A5,$1A,$18,$65,$7F,$4A,$4A,$4A,$C5,$69
    .byte $F0,$1E,$A5,$61,$05,$65,$F0,$0D,$A5,$65,$D0,$14,$C6,$61,$20,$8D
    .byte $F3,$29,$02,$D0,$0B,$A5,$1A,$29,$07,$49,$FF,$18,$69,$01,$85,$7F
LF416:
    LDA $95                     ; F416
    AND #$80                    ; F418
    BNE LF48B                   ; F41A
    LDA $7E                     ; F41C
    CMP #$80                    ; F41E
    BCS LF455                   ; F420
    LDA $68                     ; F422
    AND #$01                    ; F424
    BEQ LF455                   ; F426
    LDA ScrollY                 ; F428
    CLC                         ; F42A
    ADC $7E                     ; F42B
    LSR A                       ; F42D
    LSR A                       ; F42E
    LSR A                       ; F42F
    CMP $68                     ; F430
    BEQ LF455                   ; F432
    .byte $A9,$10,$85,$0F,$20,$25,$F5,$B0,$0F,$A5,$64,$C9,$0E,$90,$12,$E6
    .byte $60,$20,$8D,$F3,$29,$04,$D0,$09,$A9,$08,$38,$E5,$1B,$29,$07,$85
    .byte $7E
LF455:
    LDA $7E                     ; F455
    CMP #$80                    ; F457
    BCC LF48B                   ; F459
    LDA $68                     ; F45B
    AND #$01                    ; F45D
    BNE LF48B                   ; F45F
    LDA ScrollY                 ; F461
    CLC                         ; F463
    ADC $7E                     ; F464
    LSR A                       ; F466
    LSR A                       ; F467
    LSR A                       ; F468
    CMP $68                     ; F469
    BEQ LF48B                   ; F46B
    LDA $60                     ; F46D
    ORA $64                     ; F46F
    BEQ LF480                   ; F471
    LDA $64                     ; F473
    BNE LF48B                   ; F475
    DEC $60                     ; F477
    JSR LF38D                   ; F479
    AND #$08                    ; F47C
    BNE LF48B                   ; F47E
LF480:
    .byte $A5,$1B,$29,$07,$49,$FF,$18,$69,$01,$85,$7E
LF48B:
    RTS                         ; F48B
LF48C:
    LDA $5E                     ; F48C
    STA $60                     ; F48E
    LDA $5F                     ; F490
    STA $61                     ; F492
    LDA $62                     ; F494
    STA $64                     ; F496
    LDA $63                     ; F498
    STA $65                     ; F49A
    LDA $66                     ; F49C
    STA $68                     ; F49E
    LDA $67                     ; F4A0
    STA $69                     ; F4A2
    LDA $80                     ; F4A4
    AND #$80                    ; F4A6
    BNE LF4E8                   ; F4A8
    LDA $64                     ; F4AA
    BNE LF4C9                   ; F4AC
    LDA $68                     ; F4AE
    AND #$01                    ; F4B0
    BNE LF4C9                   ; F4B2
    LDA ScrollY                 ; F4B4
    AND #$07                    ; F4B6
    BNE LF4C9                   ; F4B8
    LDA $80                     ; F4BA
    AND #$03                    ; F4BC
    STA $80                     ; F4BE
    JSR LF38D                   ; F4C0
    AND #$0C                    ; F4C3
    ORA $80                     ; F4C5
    STA $80                     ; F4C7
LF4C9:
    LDA $65                     ; F4C9
    BNE LF4E8                   ; F4CB
    LDA $69                     ; F4CD
    AND #$01                    ; F4CF
    BNE LF4E8                   ; F4D1
    LDA ScrollX                 ; F4D3
    AND #$07                    ; F4D5
    BNE LF4E8                   ; F4D7
    LDA $80                     ; F4D9
    AND #$0C                    ; F4DB
    STA $80                     ; F4DD
    JSR LF38D                   ; F4DF
    AND #$03                    ; F4E2
    ORA $80                     ; F4E4
    STA $80                     ; F4E6
LF4E8:
    RTS                         ; F4E8
LF4E9:
    LDA $5F                     ; F4E9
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
    ADC $63                     ; F504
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
    SBC $90                     ; F51E
    LDA $01                     ; F520
    SBC $91                     ; F522
    RTS                         ; F524
LF525:
    LDA $5E                     ; F525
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
    ADC $62                     ; F540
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
    SBC $70                     ; F55A
    LDA $01                     ; F55C
    SBC $71                     ; F55E
    RTS                         ; F560
LF561:
    LDA $68                     ; F561
    AND #$1C                    ; F563
    ASL A                       ; F565
    ASL A                       ; F566
    ASL A                       ; F567
    ORA $69                     ; F568
    LSR A                       ; F56A
    LSR A                       ; F56B
    TAX                         ; F56C
    LDA $69                     ; F56D
    AND #$02                    ; F56F
    LSR A                       ; F571
    LSR A                       ; F572
    PHP                         ; F573
    LDA $68                     ; F574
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
    LDA $0140,X                 ; F583
    AND LF5CF,Y                 ; F586
    ORA LF5BF,Y                 ; F589
    STA $0140,X                 ; F58C
    RTS                         ; F58F
LF590:
    LDA $68                     ; F590
    AND #$1C                    ; F592
    ASL A                       ; F594
    ASL A                       ; F595
    ASL A                       ; F596
    ORA $69                     ; F597
    LSR A                       ; F599
    LSR A                       ; F59A
    TAX                         ; F59B
    LDA $69                     ; F59C
    AND #$02                    ; F59E
    LSR A                       ; F5A0
    LSR A                       ; F5A1
    PHP                         ; F5A2
    LDA $68                     ; F5A3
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
    LDA $0140,X                 ; F5B2
    AND LF5CF,Y                 ; F5B5
    ORA LF5BF,Y                 ; F5B8
    STA $0140,X                 ; F5BB
    RTS                         ; F5BE
LF5BF:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF5CF:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LF5DF:
    LDA Addr8000Bank            ; F5DF
    PHA                         ; F5E1
    LDA $94                     ; F5E2
    STA Addr8000Bank            ; F5E4
    JSR MapRom8000              ; F5E6
    LDA $13                     ; F5E9
    STA $00                     ; F5EB
    LDA $6F                     ; F5ED
    STA $01                     ; F5EF
    JSR Multiply8x8             ; F5F1
    LDA $02                     ; F5F4
    CLC                         ; F5F6
    ADC $15                     ; F5F7
    ASL A                       ; F5F9
    TAY                         ; F5FA
    LDA ($78),Y                 ; F5FB
    STA $04                     ; F5FD
    INY                         ; F5FF
    LDA ($78),Y                 ; F600
    STA $05                     ; F602
    LDA $12                     ; F604
    AND #$F0                    ; F606
    STA $0F                     ; F608
    LDA $14                     ; F60A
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
    ADC $7C                     ; F627
    STA $04                     ; F629
    LDA $05                     ; F62B
    ADC $7D                     ; F62D
    STA $05                     ; F62F
    LDA $12                     ; F631
    AND #$08                    ; F633
    LSR A                       ; F635
    LSR A                       ; F636
    STA $0F                     ; F637
    LDA $14                     ; F639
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
    .byte $A5,$30,$48,$A5,$81,$85,$30,$20,$8A,$E1,$A5,$13,$85,$00,$A5,$6F
    .byte $85,$01,$20,$E6,$E3,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$72,$85,$04
    .byte $C8,$B1,$72,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$8A,$E1,$98,$60
    .byte $A5,$30,$48,$A5,$81,$85,$30,$20,$8A,$E1,$A5,$13,$85,$00,$A5,$6F
    .byte $85,$01,$20,$E6,$E3,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$72,$85,$04
    .byte $C8,$B1,$72,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$85,$0F,$A9,$00,$85,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$0F,$85,$04,$A5,$05
    .byte $69,$00,$85,$05,$A5,$04,$18,$65,$74,$85,$04,$A5,$05,$65,$75,$85
    .byte $05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A,$4A
    .byte $18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$8A,$E1,$98,$60,$A9
    .byte $00,$85,$0F,$A5,$12,$18,$65,$1B,$38,$E5,$8C,$4A,$4A,$4A,$85,$12
    .byte $A5,$14,$18,$65,$1A,$38,$E5,$8E,$4A,$4A,$4A,$85,$14,$A9,$00,$85
    .byte $13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26,$13,$06,$12,$26
    .byte $13,$06,$12,$26,$13,$A5,$12,$18,$65,$14,$85,$12,$A5,$13,$18,$69
    .byte $20,$85,$13,$A6,$2D,$A5,$13,$9D,$00,$03,$E8,$A5,$12,$9D,$00,$03
    .byte $E8,$A9,$00,$09,$40,$9D,$00,$03,$E8,$A5,$0F,$9D,$00,$03,$E8,$86
    .byte $2D,$60,$A5,$3E,$09,$20,$85,$3E,$A2,$00,$86,$16,$A6,$16,$BD,$B8
    .byte $60,$29,$C0,$F0,$4D,$BD,$58,$60,$C9,$FF,$F0,$46,$BD,$C8,$60,$29
    .byte $80,$D0,$20,$BD,$20,$60,$38,$E5,$8C,$9D,$48,$60,$BD,$28,$60,$E5
    .byte $8D,$D0,$2F,$BD,$38,$60,$38,$E5,$8E,$9D,$50,$60,$BD,$40,$60,$E5
    .byte $8F,$D0,$1F,$BD,$48,$60,$85,$A9,$BD,$50,$60,$85,$AB,$BD,$60,$60
    .byte $85,$AE,$BD,$60,$61,$85,$B3,$BD,$58,$61,$85,$30,$20,$8A,$E1,$20
    .byte $E1,$F7,$A6,$16,$E8,$86,$16,$E0,$08,$D0,$A1,$A5,$3E,$29,$DF,$85
    .byte $3E,$60,$BD,$58,$60,$0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85
    .byte $05,$90,$0A,$B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05,$BD,$E8,$60
    .byte $29,$80,$F0,$11,$20,$4A,$F8,$20,$B4,$F8,$20,$18,$F8,$BD,$E8,$60
    .byte $29,$7F,$9D,$E8,$60,$20,$6C,$F9,$60,$A0,$0A,$B1,$04,$9D,$30,$61
    .byte $C8,$B1,$04,$9D,$38,$61,$C8,$B1,$04,$9D,$40,$61,$C8,$B1,$04,$9D
    .byte $48,$61,$C8,$B1,$04,$9D,$D0,$61,$C8,$B1,$04,$9D,$D8,$61,$C8,$B1
    .byte $04,$9D,$E0,$61,$C8,$B1,$04,$9D,$E8,$61,$60,$A0,$00,$B1,$04,$85
    .byte $00,$C8,$B1,$04,$85,$01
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
    .byte $A5,$48,$0A,$18,$69,$04,$0A,$0A,$0A,$18,$65,$00,$85,$00
LF892:
    LDA $B3                     ; F892
    AND #$07                    ; F894
    STA $01                     ; F896
    LDA $B3                     ; F898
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
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$60,$F9,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$04,$E8,$B1
    .byte $00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8
    .byte $9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04
    .byte $E8,$B1,$00,$C8,$9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00
    .byte $C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$BA,$F8,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; F96C
    LDA ($04),Y                 ; F96E
    STA $06                     ; F970
    INY                         ; F972
LF973:
    LDX $38                     ; F973
    LDA ($04),Y                 ; F975
    CLC                         ; F977
    ADC $A9                     ; F978
    STA OAMBuffer,X             ; F97A
    INY                         ; F97D
    LDA ($04),Y                 ; F97E
    CLC                         ; F980
    ADC $AB                     ; F981
    STA $0203,X                 ; F983
    INY                         ; F986
    LDA $B3                     ; F987
    AND #$F0                    ; F989
    CLC                         ; F98B
    ADC ($04),Y                 ; F98C
    STA $0201,X                 ; F98E
    INY                         ; F991
    LDA $AE                     ; F992
    AND #$21                    ; F994
    EOR ($04),Y                 ; F996
    STA $0202,X                 ; F998
    INY                         ; F99B
    LDA $AB                     ; F99C
    SEC                         ; F99E
    SBC $0203,X                 ; F99F
    BCS LF9A6                   ; F9A2
    EOR #$FF                    ; F9A4
LF9A6:
    CMP #$80                    ; F9A6
    BCC LF9AF                   ; F9A8
    LDA #$F4                    ; F9AA
    STA OAMBuffer,X             ; F9AC
LF9AF:
    LDA $38                     ; F9AF
    CLC                         ; F9B1
    ADC #$04                    ; F9B2
    STA $38                     ; F9B4
    DEC $06                     ; F9B6
    BNE LF973                   ; F9B8
    RTS                         ; F9BA
ClrACTFun:
    LDA #$F8                    ; F9BB
    STA OAMBuffer               ; F9BD
    STA $0204                   ; F9C0
    STA $0208                   ; F9C3
    STA $020C                   ; F9C6
    STA $0210                   ; F9C9
    STA $0214                   ; F9CC
    STA $0218                   ; F9CF
    STA $021C                   ; F9D2
    STA $0220                   ; F9D5
    STA $0224                   ; F9D8
    STA $0228                   ; F9DB
    STA $022C                   ; F9DE
    STA $0230                   ; F9E1
    STA $0234                   ; F9E4
    STA $0238                   ; F9E7
    STA $023C                   ; F9EA
    STA $0240                   ; F9ED
    STA $0244                   ; F9F0
    STA $0248                   ; F9F3
    STA $024C                   ; F9F6
    STA $0250                   ; F9F9
    STA $0254                   ; F9FC
    STA $0258                   ; F9FF
    STA $025C                   ; FA02
    STA $0260                   ; FA05
    STA $0264                   ; FA08
    STA $0268                   ; FA0B
    STA $026C                   ; FA0E
    STA $0270                   ; FA11
    STA $0274                   ; FA14
    STA $0278                   ; FA17
    STA $027C                   ; FA1A
    STA $0280                   ; FA1D
    STA $0284                   ; FA20
    STA $0288                   ; FA23
    STA $028C                   ; FA26
    STA $0290                   ; FA29
    STA $0294                   ; FA2C
    STA $0298                   ; FA2F
    STA $029C                   ; FA32
    STA $02A0                   ; FA35
    STA $02A4                   ; FA38
    STA $02A8                   ; FA3B
    STA $02AC                   ; FA3E
    STA $02B0                   ; FA41
    STA $02B4                   ; FA44
    STA $02B8                   ; FA47
    STA $02BC                   ; FA4A
    STA $02C0                   ; FA4D
    STA $02C4                   ; FA50
    STA $02C8                   ; FA53
    STA $02CC                   ; FA56
    STA $02D0                   ; FA59
    STA $02D4                   ; FA5C
    STA $02D8                   ; FA5F
    STA $02DC                   ; FA62
    STA $02E0                   ; FA65
    STA $02E4                   ; FA68
    STA $02E8                   ; FA6B
    STA $02EC                   ; FA6E
    STA $02F0                   ; FA71
    STA $02F4                   ; FA74
    STA $02F8                   ; FA77
    STA $02FC                   ; FA7A
    LDA #$00                    ; FA7D
    STA $38                     ; FA7F
    RTS                         ; FA81
DrawSpriteByIndex:
    ASL A                       ; FA82
    TAY                         ; FA83
    LDA $8001,Y                 ; FA84
    STA $04                     ; FA87
    LDA $8002,Y                 ; FA89
    STA $05                     ; FA8C
    BCC LFA9A                   ; FA8E
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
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
    STA $0410,X                 ; FACD
    INY                         ; FAD0
    LDA ($04),Y                 ; FAD1
    STA $0411,X                 ; FAD3
    INY                         ; FAD6
    LDA ($04),Y                 ; FAD7
    STA $0412,X                 ; FAD9
    INY                         ; FADC
    LDA ($04),Y                 ; FADD
    STA $0413,X                 ; FADF
    INY                         ; FAE2
    LDA ($04),Y                 ; FAE3
    STA $0430,X                 ; FAE5
    INY                         ; FAE8
    LDA ($04),Y                 ; FAE9
    STA $0431,X                 ; FAEB
    INY                         ; FAEE
    LDA ($04),Y                 ; FAEF
    STA $0432,X                 ; FAF1
    INY                         ; FAF4
    LDA ($04),Y                 ; FAF5
    STA $0433,X                 ; FAF7
    INY                         ; FAFA
    LDA ($04),Y                 ; FAFB
    STA $0450,X                 ; FAFD
    INY                         ; FB00
    LDA ($04),Y                 ; FB01
    STA $0451,X                 ; FB03
    INY                         ; FB06
    LDA ($04),Y                 ; FB07
    STA $0452,X                 ; FB09
    INY                         ; FB0C
    LDA ($04),Y                 ; FB0D
    STA $0453,X                 ; FB0F
    INY                         ; FB12
    LDA ($04),Y                 ; FB13
    STA $0470,X                 ; FB15
    INY                         ; FB18
    LDA ($04),Y                 ; FB19
    STA $0471,X                 ; FB1B
    INY                         ; FB1E
    LDA ($04),Y                 ; FB1F
    STA $0472,X                 ; FB21
    INY                         ; FB24
    LDA ($04),Y                 ; FB25
    STA $0473,X                 ; FB27
    LDA PaletteBuffer,X         ; FB2A
    STA $0410,X                 ; FB2D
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
    STA $0500,X                 ; FB99
    STA $0600,X                 ; FB9C
    STA $0700,X                 ; FB9F
    INX                         ; FBA2
    BNE LFB8E                   ; FBA3
    LDA $01FD                   ; FBA5
    STA Reg2018_Shadow          ; FBA8
    LDA $01FE                   ; FBAA
    STA LaunchChrBase           ; FBAD
    LDA $01FF                   ; FBAF
    STA LaunchSubGame           ; FBB2
    LDA #$00                    ; FBB4
    STA SND_CHN                 ; FBB6
    LDA #$29                    ; FBB9
    STA NMIFunPtr               ; FBBB
    LDA #$FC                    ; FBBD
    STA $3D                     ; FBBF
    LDA #$B6                    ; FBC1
    STA IRQFunPtr               ; FBC3
    LDA #$FC                    ; FBC5
    STA $3B                     ; FBC7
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
    STA $05CD                   ; FBED
    JSR ClrACTFun               ; FBF0
    JSR LC145                   ; FBF3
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
    JSR $9486                   ; FC15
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
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FC29
    LDA #$00                    ; FC2C
    STA $29                     ; FC2E
    STA $2A                     ; FC30
    STA $2B                     ; FC32
    JSR LE484                   ; FC34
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
    LDA $27                     ; FC52
    ADC #$00                    ; FC54
    STA $27                     ; FC56
    LDA $28                     ; FC58
    ADC #$00                    ; FC5A
    STA $28                     ; FC5C
    JSR WriteChrBanks           ; FC5E
    JSR LE21A                   ; FC61
    JSR LE2C4                   ; FC64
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
    LDY #$0A                    ; FCB6
LFCB8:
    DEY                         ; FCB8
    BNE LFCB8                   ; FCB9
    LDA #$00                    ; FCBB
    STA VT_TIMER_IRQOFF         ; FCBD
    LDA $1C                     ; FCC0
    STA PPUADDR                 ; FCC2
    LDA $1D                     ; FCC5
    STA PPUADDR                 ; FCC7
    LDA $22                     ; FCCA
    STA PPUSCROLL               ; FCCC
    LDA $23                     ; FCCF
    STA PPUSCROLL               ; FCD1
    LDA $20                     ; FCD4
    STA PPUCTRL                 ; FCD6
    LDA $21                     ; FCD9
    STA PPUMASK                 ; FCDB
    RTS                         ; FCDE
    .byte $00,$00,$00,$00,$00,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00,$8D
    .byte $00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9,$00
    .byte $8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02,$20
    .byte $10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$00,$A9,$0E
    .byte $8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9,$DF,$FC,$48,$B9,$E0,$FC,$48
    .byte $B9,$E1,$FC,$48,$B9,$E2,$FC,$48,$B9,$E3,$FC,$48,$B9,$E4,$FC,$48
    .byte $A2,$00,$BD,$53,$FD,$9D,$00,$01,$E8,$8A,$18,$69,$53,$C9,$7F,$D0
    .byte $F1,$4C,$00,$01,$68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41
    .byte $38,$E9,$02,$8D,$09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D
    .byte $07,$41,$68,$8D,$1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$FC,$31,$FB,$A2
    .byte $FC
