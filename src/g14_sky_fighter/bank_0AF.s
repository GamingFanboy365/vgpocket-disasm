; Sky Fighter -- bank $0AF, file $15E000-$15FFFF, CPU $E000-$FFFF
; code 3507 bytes, CPU data 432, graphics 64, untouched 4328
.segment "BANK_0AF"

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
    .byte $0A,$A8,$C8,$68,$85,$10,$68,$85,$11,$B1,$10,$85,$12,$C8,$B1,$10
    .byte $85,$13,$6C,$12,$00,$85,$2F,$A9,$00,$85,$2E,$60,$A5,$2F,$29,$F0
    .byte $18,$69,$10,$85,$2F,$A9,$00,$85,$2E,$60,$E6,$2F,$A9,$00,$85,$2E
    .byte $60,$85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E
    .byte $60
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
    .byte $85,$52,$A9,$00,$85,$55,$A5,$30,$48,$20,$62,$E6,$68,$85,$30,$20
    .byte $8A,$E1,$60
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
    JSR LEB3F                   ; E4D8
    PLA                         ; E4DB
    STA Addr8000Bank            ; E4DC
    JSR MapRom8000              ; E4DE
    RTS                         ; E4E1
LE4E2:
    LDA Addr8000Bank            ; E4E2
    PHA                         ; E4E4
    JSR LF07E                   ; E4E5
    PLA                         ; E4E8
    STA Addr8000Bank            ; E4E9
    JSR MapRom8000              ; E4EB
    RTS                         ; E4EE
ScreenOn:
    LDA PPUMASK_Shadow          ; E4EF
    ORA #$1E                    ; E4F1
    STA PPUMASK_Shadow          ; E4F3
    RTS                         ; E4F5
LE4F6:
    JSR ClearPaletteBuffer      ; E4F6
    LDA PPUMASK_Shadow          ; E4F9
    AND #$F7                    ; E4FB
    AND #$EF                    ; E4FD
    STA PPUMASK_Shadow          ; E4FF
    JSR EndFrame                ; E501
    RTS                         ; E504
SetSprites8x16:
    LDA PPUCTRL_Shadow          ; E505
    ORA #$20                    ; E507
    STA PPUCTRL_Shadow          ; E509
    RTS                         ; E50B
    .byte $A5,$18,$29,$DF,$85,$18,$60,$A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05
    .byte $60
LE51D:
    JMP ClrACTFun               ; E51D
LE520:
    JMP BiosKeyFun              ; E520
EndFrame:
    JSR RandomNext              ; E523
    LDA PadPressed              ; E526
    BEQ LE52D                   ; E528
    JSR RandomNext              ; E52A
LE52D:
    LDA NMIFlag                 ; E52D
    AND #$7F                    ; E52F
    STA NMIFlag                 ; E531
    JSR WaitNMI                 ; E533
    LDA NMIFlag                 ; E536
    ORA #$80                    ; E538
    STA NMIFlag                 ; E53A
    RTS                         ; E53C
    .incbin "baserom.bin", $15E53D, $0602   ; 0% read by CPU
LEB3F:
    LDA PPUCTRL_Shadow          ; EB3F
    AND #$7F                    ; EB41
    STA PPUCTRL                 ; EB43
    JSR ScreenOn                ; EB46
    LDA PPUMASK_Shadow          ; EB49
    STA PPUMASK                 ; EB4B
    JSR ClearPaletteBuffer      ; EB4E
    JSR WaitVBlankStart         ; EB51
    JSR UploadPalette           ; EB54
    LDA Reg4106_Shadow          ; EB57
    STA VT_4106                 ; EB59
    LDA $5C                     ; EB5C
    ASL A                       ; EB5E
    TAY                         ; EB5F
    LDA LC08F,Y                 ; EB60
    STA $04                     ; EB63
    LDA LC090,Y                 ; EB65
    STA $05                     ; EB68
    BCC LEB76                   ; EB6A
    .byte $B9,$8F,$C1,$85,$04,$B9,$90,$C1,$85,$05
LEB76:
    LDY #$00                    ; EB76
    LDA ($04),Y                 ; EB78
    STA $81                     ; EB7A
    INY                         ; EB7C
    LDA ($04),Y                 ; EB7D
    STA $82                     ; EB7F
    INY                         ; EB81
    LDA ($04),Y                 ; EB82
    STA $00                     ; EB84
    INY                         ; EB86
    LDA ($04),Y                 ; EB87
    STA $01                     ; EB89
    LDA $81                     ; EB8B
    STA Addr8000Bank            ; EB8D
    JSR MapRom8000              ; EB8F
    LDY #$00                    ; EB92
    LDA ($00),Y                 ; EB94
    STA $6E                     ; EB96
    INY                         ; EB98
    LDA ($00),Y                 ; EB99
    STA $6F                     ; EB9B
    INY                         ; EB9D
    LDA ($00),Y                 ; EB9E
    STA $70                     ; EBA0
    INY                         ; EBA2
    LDA ($00),Y                 ; EBA3
    STA $71                     ; EBA5
    INY                         ; EBA7
    LDA ($00),Y                 ; EBA8
    STA $90                     ; EBAA
    INY                         ; EBAC
    LDA ($00),Y                 ; EBAD
    STA $91                     ; EBAF
    INY                         ; EBB1
    LDA ($00),Y                 ; EBB2
    STA $83                     ; EBB4
    INY                         ; EBB6
    LDA ($00),Y                 ; EBB7
    STA $84                     ; EBB9
    INY                         ; EBBB
    LDA ($00),Y                 ; EBBC
    STA $85                     ; EBBE
    INY                         ; EBC0
    LDA ($00),Y                 ; EBC1
    STA $86                     ; EBC3
    INY                         ; EBC5
    LDA ($00),Y                 ; EBC6
    STA $72                     ; EBC8
    INY                         ; EBCA
    LDA ($00),Y                 ; EBCB
    STA $73                     ; EBCD
    INY                         ; EBCF
    LDA ($00),Y                 ; EBD0
    STA $74                     ; EBD2
    INY                         ; EBD4
    LDA ($00),Y                 ; EBD5
    STA $75                     ; EBD7
    INY                         ; EBD9
    LDA ($00),Y                 ; EBDA
    STA $76                     ; EBDC
    INY                         ; EBDE
    LDA ($00),Y                 ; EBDF
    STA $77                     ; EBE1
    INY                         ; EBE3
    LDA ($00),Y                 ; EBE4
    STA $7A                     ; EBE6
    INY                         ; EBE8
    LDA ($00),Y                 ; EBE9
    STA $7B                     ; EBEB
    INY                         ; EBED
    LDA ($00),Y                 ; EBEE
    STA $78                     ; EBF0
    INY                         ; EBF2
    LDA ($00),Y                 ; EBF3
    STA $79                     ; EBF5
    INY                         ; EBF7
    LDA ($00),Y                 ; EBF8
    STA $7C                     ; EBFA
    INY                         ; EBFC
    LDA ($00),Y                 ; EBFD
    STA $7D                     ; EBFF
    LDA #$00                    ; EC01
    STA ScrollY                 ; EC03
    STA ScrollX                 ; EC05
    STA $66                     ; EC07
    STA $67                     ; EC09
    LDA #$00                    ; EC0B
    STA $92                     ; EC0D
    STA $93                     ; EC0F
    STA $87                     ; EC11
    LDA Reg2010_Shadow          ; EC13
    AND #$6D                    ; EC15
    ORA #$04                    ; EC17
    ORA $82                     ; EC19
    STA Reg2010_Shadow          ; EC1B
    STA VT_GFXCTRL1             ; EC1D
    LDA Reg2010_Shadow          ; EC20
    AND #$10                    ; EC22
    BEQ LEC3C                   ; EC24
    LDA LaunchChrBase           ; EC26
    CLC                         ; EC28
    ADC #$00                    ; EC29
    ASL A                       ; EC2B
    CLC                         ; EC2C
    ADC $83                     ; EC2D
    STA $83                     ; EC2F
    LDA LaunchChrBase           ; EC31
    CLC                         ; EC33
    ADC #$00                    ; EC34
    ASL A                       ; EC36
    CLC                         ; EC37
    ADC $84                     ; EC38
    STA $84                     ; EC3A
LEC3C:
    LDA Reg2010_Shadow          ; EC3C
    AND #$10                    ; EC3E
    BNE LEC5E                   ; EC40
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$83,$85,$83,$A5,$48
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$84,$85,$84
LEC5E:
    LDA $83                     ; EC5E
    STA ChrBank0000             ; EC60
    LDA $84                     ; EC62
    STA ChrBank0800             ; EC64
    JSR WriteChrBanks           ; EC66
    LDA Reg2018_Shadow          ; EC69
    AND #$F7                    ; EC6B
    ORA $85                     ; EC6D
    STA Reg2018_Shadow          ; EC6F
    STA VT_CHR_VA18             ; EC71
    JSR LED5F                   ; EC74
    LDA $5E                     ; EC77
    STA $60                     ; EC79
    LDA $5F                     ; EC7B
    STA $61                     ; EC7D
    LDA $62                     ; EC7F
    STA $64                     ; EC81
    LDA $63                     ; EC83
    STA $65                     ; EC85
    LDA $66                     ; EC87
    STA $68                     ; EC89
    LDA $67                     ; EC8B
    STA $69                     ; EC8D
    JSR LF391                   ; EC8F
    STA $80                     ; EC92
    LDA $76                     ; EC94
    STA $04                     ; EC96
    LDA $77                     ; EC98
    STA $05                     ; EC9A
    LDY #$00                    ; EC9C
    LDX #$00                    ; EC9E
LECA0:
    LDA ($04),Y                 ; ECA0
    STA PaletteBuffer,X         ; ECA2
    INY                         ; ECA5
    LDA ($04),Y                 ; ECA6
    STA $0480,X                 ; ECA8
    INY                         ; ECAB
    INX                         ; ECAC
    CPX #$10                    ; ECAD
    BNE LECA0                   ; ECAF
    LDX #$00                    ; ECB1
LECB3:
    LDA ($04),Y                 ; ECB3
    STA $0420,X                 ; ECB5
    INY                         ; ECB8
    LDA ($04),Y                 ; ECB9
    STA $04A0,X                 ; ECBB
    INY                         ; ECBE
    INX                         ; ECBF
    CPX #$10                    ; ECC0
    BNE LECB3                   ; ECC2
    LDX #$00                    ; ECC4
LECC6:
    LDA ($04),Y                 ; ECC6
    STA $0440,X                 ; ECC8
    INY                         ; ECCB
    LDA ($04),Y                 ; ECCC
    STA $04C0,X                 ; ECCE
    INY                         ; ECD1
    INX                         ; ECD2
    CPX #$10                    ; ECD3
    BNE LECC6                   ; ECD5
    LDX #$00                    ; ECD7
LECD9:
    LDA ($04),Y                 ; ECD9
    STA $0460,X                 ; ECDB
    INY                         ; ECDE
    LDA ($04),Y                 ; ECDF
    STA $04E0,X                 ; ECE1
    INY                         ; ECE4
    INX                         ; ECE5
    CPX #$10                    ; ECE6
    BNE LECD9                   ; ECE8
    LDA PaletteBuffer           ; ECEA
    STA $0408                   ; ECED
    STA $0410                   ; ECF0
    STA $0418                   ; ECF3
    JSR WaitVBlankStart         ; ECF6
    JSR UploadPalette           ; ECF9
    LDA ScrollX                 ; ECFC
    STA PPUSCROLL               ; ECFE
    LDA ScrollY                 ; ED01
    STA PPUSCROLL               ; ED03
    LDA Reg2010_Shadow          ; ED06
    STA VT_GFXCTRL1             ; ED08
    LDA PPUCTRL_Shadow          ; ED0B
    STA PPUCTRL                 ; ED0D
    LDA PPUMASK_Shadow          ; ED10
    STA PPUMASK                 ; ED12
    RTS                         ; ED15
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E,$48,$A5
    .byte $5F,$85,$61,$A5,$63,$85,$65,$A5,$67,$85,$69,$20,$A7,$ED,$20,$9B
    .byte $E0,$20,$1A,$E2,$E6,$68,$A5,$68,$C9,$1E,$D0,$02,$A9,$00,$85,$68
    .byte $29,$01,$D0,$0E,$E6,$64,$A5,$64,$C9,$10,$90,$06,$A9,$00,$85,$64
    .byte $E6,$60,$68,$38,$E9,$01,$D0,$C6,$60
LED5F:
    LDA $5F                     ; ED5F
    STA $61                     ; ED61
    LDA $63                     ; ED63
    STA $65                     ; ED65
    LDA $67                     ; ED67
    STA $69                     ; ED69
    LDA #$20                    ; ED6B
LED6D:
    PHA                         ; ED6D
    LDA $5E                     ; ED6E
    STA $60                     ; ED70
    LDA $62                     ; ED72
    STA $64                     ; ED74
    LDA $66                     ; ED76
    STA $68                     ; ED78
    JSR LEE62                   ; ED7A
    JSR WaitVBlankStart         ; ED7D
    JSR LE2C4                   ; ED80
    JSR FlushVramQueue          ; ED83
    INC $69                     ; ED86
    LDA $69                     ; ED88
    AND #$3F                    ; ED8A
    STA $69                     ; ED8C
    AND #$01                    ; ED8E
    BNE LEDA0                   ; ED90
    INC $65                     ; ED92
    LDA $65                     ; ED94
    CMP #$10                    ; ED96
    BCC LEDA0                   ; ED98
    LDA #$00                    ; ED9A
    STA $65                     ; ED9C
    INC $61                     ; ED9E
LEDA0:
    PLA                         ; EDA0
    SEC                         ; EDA1
    SBC #$01                    ; EDA2
    BNE LED6D                   ; EDA4
    RTS                         ; EDA6
LEDA7:
    JSR LEEFD                   ; EDA7
    LDA #$10                    ; EDAA
    STA $10                     ; EDAC
LEDAE:
    JSR LEF0E                   ; EDAE
    JSR LEF3F                   ; EDB1
    JSR LEF4B                   ; EDB4
    LDA $69                     ; EDB7
    AND #$1F                    ; EDB9
    TAX                         ; EDBB
    LDA ($04),Y                 ; EDBC
    STA $0100,X                 ; EDBE
    INY                         ; EDC1
    INX                         ; EDC2
    LDA ($04),Y                 ; EDC3
    STA $0100,X                 ; EDC5
    JSR LF565                   ; EDC8
    INC $69                     ; EDCB
    INC $69                     ; EDCD
    LDA $69                     ; EDCF
    AND #$1F                    ; EDD1
    STA $69                     ; EDD3
    AND #$01                    ; EDD5
    BNE LEDE7                   ; EDD7
    INC $65                     ; EDD9
    LDA $65                     ; EDDB
    CMP #$10                    ; EDDD
    BCC LEDE7                   ; EDDF
    LDA #$00                    ; EDE1
    STA $65                     ; EDE3
    INC $61                     ; EDE5
LEDE7:
    DEC $10                     ; EDE7
    BNE LEDAE                   ; EDE9
    LDA $87                     ; EDEB
    ORA #$10                    ; EDED
    STA $87                     ; EDEF
    LDA $68                     ; EDF1
    STA $88                     ; EDF3
    LDA #$00                    ; EDF5
    STA $89                     ; EDF7
    ASL $88                     ; EDF9
    ROL $89                     ; EDFB
    ASL $88                     ; EDFD
    ROL $89                     ; EDFF
    ASL $88                     ; EE01
    ROL $89                     ; EE03
    ASL $88                     ; EE05
    ROL $89                     ; EE07
    ASL $88                     ; EE09
    ROL $89                     ; EE0B
    LDA $89                     ; EE0D
    CLC                         ; EE0F
    ADC #$20                    ; EE10
    STA $89                     ; EE12
    LDA #$23                    ; EE14
    STA $01                     ; EE16
    LDA $69                     ; EE18
    LSR A                       ; EE1A
    LSR A                       ; EE1B
    CLC                         ; EE1C
    ADC #$C0                    ; EE1D
    STA $00                     ; EE1F
    LDA $68                     ; EE21
    AND #$1C                    ; EE23
    ASL A                       ; EE25
    CLC                         ; EE26
    ADC $00                     ; EE27
    STA $00                     ; EE29
    LDA #$08                    ; EE2B
    STA $0F                     ; EE2D
    LDA $00                     ; EE2F
    AND #$3F                    ; EE31
    TAY                         ; EE33
    LDX VramQueueWrite          ; EE34
LEE36:
    LDA $01                     ; EE36
    STA VramQueue,X             ; EE38
    INX                         ; EE3B
    LDA $00                     ; EE3C
    STA VramQueue,X             ; EE3E
    INX                         ; EE41
    LDA #$00                    ; EE42
    STA VramQueue,X             ; EE44
    INX                         ; EE47
    LDA $0140,Y                 ; EE48
    STA VramQueue,X             ; EE4B
    INX                         ; EE4E
    LDA $00                     ; EE4F
    CLC                         ; EE51
    ADC #$01                    ; EE52
    STA $00                     ; EE54
    TYA                         ; EE56
    CLC                         ; EE57
    ADC #$01                    ; EE58
    TAY                         ; EE5A
    DEC $0F                     ; EE5B
    BNE LEE36                   ; EE5D
    STX VramQueueWrite          ; EE5F
    RTS                         ; EE61
LEE62:
    JSR LEEFD                   ; EE62
    LDA #$0F                    ; EE65
    STA $10                     ; EE67
LEE69:
    JSR LEF0E                   ; EE69
    JSR LEF3F                   ; EE6C
    JSR LEF4B                   ; EE6F
    LDA $68                     ; EE72
    AND #$1F                    ; EE74
    TAX                         ; EE76
    LDA ($04),Y                 ; EE77
    STA $0120,X                 ; EE79
    INY                         ; EE7C
    INY                         ; EE7D
    INX                         ; EE7E
    LDA ($04),Y                 ; EE7F
    STA $0120,X                 ; EE81
    JSR LF594                   ; EE84
    INC $68                     ; EE87
    INC $68                     ; EE89
    LDA $68                     ; EE8B
    CMP #$1E                    ; EE8D
    BNE LEE93                   ; EE8F
    LDA #$00                    ; EE91
LEE93:
    STA $68                     ; EE93
    AND #$01                    ; EE95
    BNE LEEA7                   ; EE97
    INC $64                     ; EE99
    LDA $64                     ; EE9B
    CMP #$10                    ; EE9D
    BCC LEEA7                   ; EE9F
    .byte $A9,$00,$85,$64,$E6,$60
LEEA7:
    DEC $10                     ; EEA7
    BNE LEE69                   ; EEA9
    LDA $87                     ; EEAB
    ORA #$20                    ; EEAD
    STA $87                     ; EEAF
    LDA $69                     ; EEB1
    STA $8A                     ; EEB3
    LDA #$20                    ; EEB5
    STA $8B                     ; EEB7
    LDA #$23                    ; EEB9
    STA $01                     ; EEBB
    LDA $69                     ; EEBD
    LSR A                       ; EEBF
    LSR A                       ; EEC0
    CLC                         ; EEC1
    ADC #$C0                    ; EEC2
    STA $00                     ; EEC4
    LDA #$08                    ; EEC6
    STA $0F                     ; EEC8
    LDA $69                     ; EECA
    LSR A                       ; EECC
    LSR A                       ; EECD
    TAY                         ; EECE
    LDX VramQueueWrite          ; EECF
LEED1:
    LDA $01                     ; EED1
    STA VramQueue,X             ; EED3
    INX                         ; EED6
    LDA $00                     ; EED7
    STA VramQueue,X             ; EED9
    INX                         ; EEDC
    LDA #$00                    ; EEDD
    STA VramQueue,X             ; EEDF
    INX                         ; EEE2
    LDA $0140,Y                 ; EEE3
    STA VramQueue,X             ; EEE6
    INX                         ; EEE9
    LDA $00                     ; EEEA
    CLC                         ; EEEC
    ADC #$08                    ; EEED
    STA $00                     ; EEEF
    TYA                         ; EEF1
    CLC                         ; EEF2
    ADC #$08                    ; EEF3
    TAY                         ; EEF5
    DEC $0F                     ; EEF6
    BNE LEED1                   ; EEF8
    STX VramQueueWrite          ; EEFA
    RTS                         ; EEFC
LEEFD:
    LDA $60                     ; EEFD
    STA $00                     ; EEFF
    LDA $6F                     ; EF01
    ASL A                       ; EF03
    STA $01                     ; EF04
    JSR Multiply8x8             ; EF06
    LDA $60                     ; EF09
    STA $03                     ; EF0B
    RTS                         ; EF0D
LEF0E:
    LDA $02                     ; EF0E
    STA $17                     ; EF10
    LDA $60                     ; EF12
    CMP $03                     ; EF14
    BEQ LEF36                   ; EF16
    .byte $90,$0E,$A5,$17,$18,$65,$6F,$18,$65,$6F,$85,$17,$20,$36,$EF,$60
    .byte $A5,$17,$38,$E5,$6F,$38,$E5,$6F,$85,$17,$20,$36,$EF,$60
LEF36:
    LDA $61                     ; EF36
    ASL A                       ; EF38
    CLC                         ; EF39
    ADC $17                     ; EF3A
    STA $17                     ; EF3C
    RTS                         ; EF3E
LEF3F:
    LDA $64                     ; EF3F
    ASL A                       ; EF41
    ASL A                       ; EF42
    ASL A                       ; EF43
    ASL A                       ; EF44
    CLC                         ; EF45
    ADC $65                     ; EF46
    STA $16                     ; EF48
    RTS                         ; EF4A
LEF4B:
    LDA $17                     ; EF4B
    TAY                         ; EF4D
    LDA ($72),Y                 ; EF4E
    STA $04                     ; EF50
    INY                         ; EF52
    LDA ($72),Y                 ; EF53
    STA $05                     ; EF55
    LDY $16                     ; EF57
    LDA ($04),Y                 ; EF59
    STA $04                     ; EF5B
    STA $00                     ; EF5D
    LDA #$00                    ; EF5F
    STA $05                     ; EF61
    STA $01                     ; EF63
    ASL $04                     ; EF65
    ROL $05                     ; EF67
    ASL $04                     ; EF69
    ROL $05                     ; EF6B
    LDA $04                     ; EF6D
    CLC                         ; EF6F
    ADC $00                     ; EF70
    STA $04                     ; EF72
    LDA $05                     ; EF74
    ADC $01                     ; EF76
    STA $05                     ; EF78
    LDA $04                     ; EF7A
    CLC                         ; EF7C
    ADC $74                     ; EF7D
    STA $04                     ; EF7F
    LDA $05                     ; EF81
    ADC $75                     ; EF83
    STA $05                     ; EF85
    LDA $68                     ; EF87
    AND #$01                    ; EF89
    ASL A                       ; EF8B
    TAY                         ; EF8C
    LDA $69                     ; EF8D
    AND #$01                    ; EF8F
    BEQ LEF94                   ; EF91
    INY                         ; EF93
LEF94:
    RTS                         ; EF94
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
LF07E:
    LDA $87                     ; F07E
    CMP #$00                    ; F080
    BEQ LF0E7                   ; F082
    CMP #$FF                    ; F084
    BEQ LF0E7                   ; F086
    CMP #$80                    ; F088
    BNE LF0E7                   ; F08A
    LDA $94                     ; F08C
    STA Addr8000Bank            ; F08E
    JSR MapRom8000              ; F090
    JSR LF490                   ; F093
    JSR LF30A                   ; F096
    JSR LF3A5                   ; F099
    JSR LF0E8                   ; F09C
    LDA $81                     ; F09F
    STA Addr8000Bank            ; F0A1
    JSR MapRom8000              ; F0A3
    JSR LF243                   ; F0A6
    JSR LF282                   ; F0A9
    JSR LF2A4                   ; F0AC
    JSR LF2E8                   ; F0AF
    JSR LF174                   ; F0B2
    LDA #$00                    ; F0B5
    STA $01                     ; F0B7
    LDA $7E                     ; F0B9
    BPL LF0C1                   ; F0BB
    LDA #$FF                    ; F0BD
    STA $01                     ; F0BF
LF0C1:
    LDA $8C                     ; F0C1
    CLC                         ; F0C3
    ADC $7E                     ; F0C4
    STA $8C                     ; F0C6
    LDA $8D                     ; F0C8
    ADC $01                     ; F0CA
    STA $8D                     ; F0CC
    LDA #$00                    ; F0CE
    STA $01                     ; F0D0
    LDA $7F                     ; F0D2
    BPL LF0DA                   ; F0D4
    .byte $A9,$FF,$85,$01
LF0DA:
    LDA $8E                     ; F0DA
    CLC                         ; F0DC
    ADC $7F                     ; F0DD
    STA $8E                     ; F0DF
    LDA $8F                     ; F0E1
    ADC $01                     ; F0E3
    STA $8F                     ; F0E5
LF0E7:
    RTS                         ; F0E7
LF0E8:
    LDA $80                     ; F0E8
    AND #$01                    ; F0EA
    BEQ LF108                   ; F0EC
    LDA $7F                     ; F0EE
    CMP #$80                    ; F0F0
    BCS LF108                   ; F0F2
    LDA ScrollX                 ; F0F4
    CLC                         ; F0F6
    ADC $7F                     ; F0F7
    STA ScrollX                 ; F0F9
    LSR A                       ; F0FB
    LSR A                       ; F0FC
    LSR A                       ; F0FD
    CMP $67                     ; F0FE
    BEQ LF108                   ; F100
    .byte $A5,$87,$09,$01,$85,$87
LF108:
    LDA $80                     ; F108
    AND #$02                    ; F10A
    BEQ LF128                   ; F10C
    LDA $7F                     ; F10E
    CMP #$80                    ; F110
    BCC LF128                   ; F112
    .byte $A5,$1A,$18,$65,$7F,$85,$1A,$4A,$4A,$4A,$C5,$67,$F0,$06,$A5,$87
    .byte $09,$02,$85,$87
LF128:
    LDA $80                     ; F128
    AND #$04                    ; F12A
    BEQ LF14E                   ; F12C
    LDA $7E                     ; F12E
    CMP #$80                    ; F130
    BCS LF14E                   ; F132
    .byte $A5,$1B,$18,$65,$7E,$C9,$F0,$90,$02,$A9,$00,$85,$1B,$4A,$4A,$4A
    .byte $C5,$66,$F0,$06,$A5,$87,$09,$04,$85,$87
LF14E:
    LDA $80                     ; F14E
    AND #$08                    ; F150
    BEQ LF173                   ; F152
    LDA $7E                     ; F154
    CMP #$80                    ; F156
    BCC LF173                   ; F158
    LDA ScrollY                 ; F15A
    CLC                         ; F15C
    ADC $7E                     ; F15D
    BCS LF164                   ; F15F
    SEC                         ; F161
    SBC #$10                    ; F162
LF164:
    STA ScrollY                 ; F164
    LSR A                       ; F166
    LSR A                       ; F167
    LSR A                       ; F168
    CMP $66                     ; F169
    BEQ LF173                   ; F16B
    LDA $87                     ; F16D
    ORA #$08                    ; F16F
    STA $87                     ; F171
LF173:
    RTS                         ; F173
LF174:
    LDA $87                     ; F174
    AND #$01                    ; F176
    BEQ LF1A4                   ; F178
    .byte $E6,$67,$A5,$67,$29,$1F,$85,$67,$29,$01,$D0,$1E,$E6,$63,$A5,$63
    .byte $C9,$10,$90,$16,$A9,$00,$85,$63,$E6,$5F,$A5,$95,$29,$40,$F0,$0A
    .byte $A5,$5F,$C5,$6F,$D0,$04,$A9,$00,$85,$5F
LF1A4:
    LDA $87                     ; F1A4
    AND #$02                    ; F1A6
    BEQ LF1D7                   ; F1A8
    .byte $C6,$67,$A5,$67,$29,$1F,$85,$67,$29,$01,$F0,$21,$C6,$63,$A5,$63
    .byte $C9,$FF,$90,$19,$A9,$0F,$85,$63,$C6,$5F,$A5,$95,$29,$40,$F0,$0D
    .byte $A5,$5F,$C9,$FF,$D0,$07,$A5,$6F,$38,$E9,$01,$85,$5F
LF1D7:
    LDA $87                     ; F1D7
    AND #$04                    ; F1D9
    BEQ LF20B                   ; F1DB
    .byte $E6,$66,$A5,$66,$C9,$1E,$D0,$02,$A9,$00,$85,$66,$29,$01,$D0,$1E
    .byte $E6,$62,$A5,$62,$C9,$10,$90,$16,$A9,$00,$85,$62,$E6,$5E,$A5,$95
    .byte $29,$80,$F0,$0A,$A5,$5E,$C5,$6E,$D0,$04,$A9,$00,$85,$5E
LF20B:
    LDA $87                     ; F20B
    AND #$08                    ; F20D
    BEQ LF242                   ; F20F
    DEC $66                     ; F211
    LDA $66                     ; F213
    CMP #$FF                    ; F215
    BNE LF21B                   ; F217
    LDA #$1D                    ; F219
LF21B:
    STA $66                     ; F21B
    AND #$01                    ; F21D
    BEQ LF242                   ; F21F
    DEC $62                     ; F221
    LDA $62                     ; F223
    CMP #$FF                    ; F225
    BCC LF242                   ; F227
    LDA #$0F                    ; F229
    STA $62                     ; F22B
    DEC $5E                     ; F22D
    LDA $95                     ; F22F
    AND #$80                    ; F231
    BEQ LF242                   ; F233
    .byte $A5,$5E,$C9,$FF,$D0,$07,$A5,$6E,$38,$E9,$01,$85,$5E
LF242:
    RTS                         ; F242
LF243:
    LDA $87                     ; F243
    AND #$01                    ; F245
    BEQ LF281                   ; F247
    .byte $A5,$5E,$85,$60,$A5,$5F,$85,$61,$A5,$62,$85,$64,$A5,$63,$18,$69
    .byte $10,$C9,$10,$90,$11,$E6,$61,$48,$A5,$61,$C5,$6F,$D0,$04,$A9,$00
    .byte $85,$61,$68,$38,$E9,$10,$85,$65,$A5,$66,$85,$68,$A5,$67,$18,$69
    .byte $20,$29,$1F,$85,$69,$20,$62,$EE
LF281:
    RTS                         ; F281
LF282:
    LDA $87                     ; F282
    AND #$02                    ; F284
    BEQ LF2A3                   ; F286
    .byte $A5,$5E,$85,$60,$A5,$5F,$85,$61,$A5,$62,$85,$64,$A5,$63,$85,$65
    .byte $A5,$66,$85,$68,$A5,$67,$85,$69,$20,$62,$EE
LF2A3:
    RTS                         ; F2A3
LF2A4:
    LDA $87                     ; F2A4
    AND #$04                    ; F2A6
    BEQ LF2E7                   ; F2A8
    .byte $A5,$5E,$85,$60,$A5,$5F,$85,$61,$A5,$62,$18,$69,$0F,$C9,$10,$90
    .byte $11,$E6,$60,$48,$A5,$60,$C5,$6E,$D0,$04,$A9,$00,$85,$60,$68,$38
    .byte $E9,$10,$85,$64,$A5,$63,$85,$65,$A5,$66,$18,$69,$1E,$C9,$1E,$90
    .byte $03,$38,$E9,$1E,$85,$68,$A5,$67,$85,$69,$20,$A7,$ED
LF2E7:
    RTS                         ; F2E7
LF2E8:
    LDA $87                     ; F2E8
    AND #$08                    ; F2EA
    BEQ LF309                   ; F2EC
    LDA $5E                     ; F2EE
    STA $60                     ; F2F0
    LDA $5F                     ; F2F2
    STA $61                     ; F2F4
    LDA $62                     ; F2F6
    STA $64                     ; F2F8
    LDA $63                     ; F2FA
    STA $65                     ; F2FC
    LDA $66                     ; F2FE
    STA $68                     ; F300
    LDA $67                     ; F302
    STA $69                     ; F304
    JSR LEDA7                   ; F306
LF309:
    RTS                         ; F309
LF30A:
    LDA $95                     ; F30A
    AND #$40                    ; F30C
    BNE LF34D                   ; F30E
    LDA $7F                     ; F310
    CMP #$80                    ; F312
    BCS LF32F                   ; F314
    LDA #$10                    ; F316
    STA $0F                     ; F318
    JSR LF4ED                   ; F31A
    BCC LF32F                   ; F31D
    LDA ScrollX                 ; F31F
    AND #$0F                    ; F321
    BEQ LF32B                   ; F323
    .byte $A5,$80,$29,$01,$D0,$04
LF32B:
    LDA #$00                    ; F32B
    STA $7F                     ; F32D
LF32F:
    LDA $7F                     ; F32F
    CMP #$80                    ; F331
    BCC LF34D                   ; F333
    .byte $A5,$5F,$D0,$14,$A5,$63,$D0,$10,$A5,$1A,$29,$0F,$F0,$06,$A5,$80
    .byte $29,$02,$D0,$04,$A9,$00,$85,$7F
LF34D:
    LDA $95                     ; F34D
    AND #$80                    ; F34F
    BNE LF390                   ; F351
    LDA $7E                     ; F353
    CMP #$80                    ; F355
    BCS LF372                   ; F357
    .byte $A9,$0F,$85,$0F,$20,$29,$F5,$90,$10,$A5,$1B,$29,$0F,$F0,$06,$A5
    .byte $80,$29,$04,$D0,$04,$A9,$00,$85,$7E
LF372:
    LDA $7E                     ; F372
    CMP #$80                    ; F374
    BCC LF390                   ; F376
    LDA $5E                     ; F378
    BNE LF390                   ; F37A
    .byte $A5,$62,$D0,$10,$A5,$1B,$29,$0F,$F0,$06,$A5,$80,$29,$08,$D0,$04
    .byte $A9,$00,$85,$7E
LF390:
    RTS                         ; F390
LF391:
    LDA $60                     ; F391
    STA $00                     ; F393
    LDA $6F                     ; F395
    STA $01                     ; F397
    JSR Multiply8x8             ; F399
    LDA $02                     ; F39C
    CLC                         ; F39E
    ADC $61                     ; F39F
    TAY                         ; F3A1
    LDA ($7A),Y                 ; F3A2
    RTS                         ; F3A4
LF3A5:
    LDA $95                     ; F3A5
    AND #$40                    ; F3A7
    BNE LF41A                   ; F3A9
    LDA $7F                     ; F3AB
    CMP #$80                    ; F3AD
    BCS LF3E4                   ; F3AF
    LDA $69                     ; F3B1
    AND #$01                    ; F3B3
    BEQ LF3E4                   ; F3B5
    .byte $A5,$1A,$18,$65,$7F,$4A,$4A,$4A,$C5,$69,$F0,$21,$A9,$11,$85,$0F
    .byte $20,$ED,$F4,$B0,$0F,$A5,$65,$C9,$0F,$90,$12,$E6,$61,$20,$91,$F3
    .byte $29,$01,$D0,$09,$A9,$08,$38,$E5,$1A,$29,$07,$85,$7F
LF3E4:
    LDA $7F                     ; F3E4
    CMP #$80                    ; F3E6
    BCC LF41A                   ; F3E8
    .byte $A5,$69,$29,$01,$D0,$2A,$A5,$1A,$18,$65,$7F,$4A,$4A,$4A,$C5,$69
    .byte $F0,$1E,$A5,$61,$05,$65,$F0,$0D,$A5,$65,$D0,$14,$C6,$61,$20,$91
    .byte $F3,$29,$02,$D0,$0B,$A5,$1A,$29,$07,$49,$FF,$18,$69,$01,$85,$7F
LF41A:
    LDA $95                     ; F41A
    AND #$80                    ; F41C
    BNE LF48F                   ; F41E
    LDA $7E                     ; F420
    CMP #$80                    ; F422
    BCS LF459                   ; F424
    .byte $A5,$68,$29,$01,$F0,$2D,$A5,$1B,$18,$65,$7E,$4A,$4A,$4A,$C5,$68
    .byte $F0,$21,$A9,$10,$85,$0F,$20,$29,$F5,$B0,$0F,$A5,$64,$C9,$0E,$90
    .byte $12,$E6,$60,$20,$91,$F3,$29,$04,$D0,$09,$A9,$08,$38,$E5,$1B,$29
    .byte $07,$85,$7E
LF459:
    LDA $7E                     ; F459
    CMP #$80                    ; F45B
    BCC LF48F                   ; F45D
    LDA $68                     ; F45F
    AND #$01                    ; F461
    BNE LF48F                   ; F463
    LDA ScrollY                 ; F465
    CLC                         ; F467
    ADC $7E                     ; F468
    LSR A                       ; F46A
    LSR A                       ; F46B
    LSR A                       ; F46C
    CMP $68                     ; F46D
    BEQ LF48F                   ; F46F
    LDA $60                     ; F471
    ORA $64                     ; F473
    BEQ LF484                   ; F475
    LDA $64                     ; F477
    BNE LF48F                   ; F479
    DEC $60                     ; F47B
    JSR LF391                   ; F47D
    AND #$08                    ; F480
    BNE LF48F                   ; F482
LF484:
    .byte $A5,$1B,$29,$07,$49,$FF,$18,$69,$01,$85,$7E
LF48F:
    RTS                         ; F48F
LF490:
    LDA $5E                     ; F490
    STA $60                     ; F492
    LDA $5F                     ; F494
    STA $61                     ; F496
    LDA $62                     ; F498
    STA $64                     ; F49A
    LDA $63                     ; F49C
    STA $65                     ; F49E
    LDA $66                     ; F4A0
    STA $68                     ; F4A2
    LDA $67                     ; F4A4
    STA $69                     ; F4A6
    LDA $80                     ; F4A8
    AND #$50                    ; F4AA
    BNE LF4EC                   ; F4AC
    LDA $64                     ; F4AE
    BNE LF4CD                   ; F4B0
    LDA $68                     ; F4B2
    AND #$01                    ; F4B4
    BNE LF4CD                   ; F4B6
    LDA ScrollY                 ; F4B8
    AND #$07                    ; F4BA
    BNE LF4CD                   ; F4BC
    LDA $80                     ; F4BE
    AND #$03                    ; F4C0
    STA $80                     ; F4C2
    JSR LF391                   ; F4C4
    AND #$0C                    ; F4C7
    ORA $80                     ; F4C9
    STA $80                     ; F4CB
LF4CD:
    LDA $65                     ; F4CD
    BNE LF4EC                   ; F4CF
    LDA $69                     ; F4D1
    AND #$01                    ; F4D3
    BNE LF4EC                   ; F4D5
    LDA ScrollX                 ; F4D7
    AND #$07                    ; F4D9
    BNE LF4EC                   ; F4DB
    LDA $80                     ; F4DD
    AND #$0C                    ; F4DF
    STA $80                     ; F4E1
    JSR LF391                   ; F4E3
    AND #$03                    ; F4E6
    ORA $80                     ; F4E8
    STA $80                     ; F4EA
LF4EC:
    RTS                         ; F4EC
LF4ED:
    LDA $5F                     ; F4ED
    STA $00                     ; F4EF
    LDA #$00                    ; F4F1
    STA $01                     ; F4F3
    ASL $00                     ; F4F5
    ROL $01                     ; F4F7
    ASL $00                     ; F4F9
    ROL $01                     ; F4FB
    ASL $00                     ; F4FD
    ROL $01                     ; F4FF
    ASL $00                     ; F501
    ROL $01                     ; F503
    LDA $00                     ; F505
    CLC                         ; F507
    ADC $63                     ; F508
    STA $00                     ; F50A
    LDA $01                     ; F50C
    ADC #$00                    ; F50E
    STA $01                     ; F510
    LDA $00                     ; F512
    CLC                         ; F514
    ADC $0F                     ; F515
    STA $00                     ; F517
    LDA $01                     ; F519
    ADC #$00                    ; F51B
    STA $01                     ; F51D
    LDA $00                     ; F51F
    SEC                         ; F521
    SBC $90                     ; F522
    LDA $01                     ; F524
    SBC $91                     ; F526
    RTS                         ; F528
    .byte $A5,$5E,$85,$00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01
    .byte $06,$00,$26,$01,$06,$00,$26,$01,$A5,$00,$18,$65,$62,$85,$00,$A5
    .byte $01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00,$A5,$01,$69,$00
    .byte $85,$01,$A5,$00,$38,$E5,$70,$A5,$01,$E5,$71,$60
LF565:
    LDA $68                     ; F565
    AND #$1C                    ; F567
    ASL A                       ; F569
    ASL A                       ; F56A
    ASL A                       ; F56B
    ORA $69                     ; F56C
    LSR A                       ; F56E
    LSR A                       ; F56F
    TAX                         ; F570
    LDA $69                     ; F571
    AND #$02                    ; F573
    LSR A                       ; F575
    LSR A                       ; F576
    PHP                         ; F577
    LDA $68                     ; F578
    AND #$02                    ; F57A
    LSR A                       ; F57C
    PLP                         ; F57D
    ROL A                       ; F57E
    ASL A                       ; F57F
    ASL A                       ; F580
    LDY #$04                    ; F581
    CLC                         ; F583
    ADC ($04),Y                 ; F584
    TAY                         ; F586
    LDA $0140,X                 ; F587
    AND LF5D3,Y                 ; F58A
    ORA LF5C3,Y                 ; F58D
    STA $0140,X                 ; F590
    RTS                         ; F593
LF594:
    LDA $68                     ; F594
    AND #$1C                    ; F596
    ASL A                       ; F598
    ASL A                       ; F599
    ASL A                       ; F59A
    ORA $69                     ; F59B
    LSR A                       ; F59D
    LSR A                       ; F59E
    TAX                         ; F59F
    LDA $69                     ; F5A0
    AND #$02                    ; F5A2
    LSR A                       ; F5A4
    LSR A                       ; F5A5
    PHP                         ; F5A6
    LDA $68                     ; F5A7
    AND #$02                    ; F5A9
    LSR A                       ; F5AB
    PLP                         ; F5AC
    ROL A                       ; F5AD
    ASL A                       ; F5AE
    ASL A                       ; F5AF
    LDY #$04                    ; F5B0
    CLC                         ; F5B2
    ADC ($04),Y                 ; F5B3
    TAY                         ; F5B5
    LDA $0140,X                 ; F5B6
    AND LF5D3,Y                 ; F5B9
    ORA LF5C3,Y                 ; F5BC
    STA $0140,X                 ; F5BF
    RTS                         ; F5C2
LF5C3:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF5D3:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
    .byte $A5,$30,$48,$A5,$94,$85,$30,$20,$8A,$E1,$A5,$13,$85,$00,$A5,$6F
    .byte $85,$01,$20,$E6,$E3,$A5,$02,$18,$65,$15,$0A,$A8,$B1,$78,$85,$04
    .byte $C8,$B1,$78,$85,$05,$A5,$12,$29,$F0,$85,$0F,$A5,$14,$4A,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D
    .byte $85,$05,$A5,$12,$29,$08,$4A,$4A,$85,$0F,$A5,$14,$29,$08,$4A,$4A
    .byte $4A,$18,$65,$0F,$A8,$B1,$04,$A8,$68,$85,$30,$20,$8A,$E1,$98,$60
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
    .byte $E5,$F7,$A6,$16,$E8,$86,$16,$E0,$08,$D0,$A1,$A5,$3E,$29,$DF,$85
    .byte $3E,$60,$BD,$58,$60,$0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85
    .byte $05,$90,$0A,$B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05,$BD,$E8,$60
    .byte $29,$80,$F0,$11,$20,$4E,$F8,$20,$B8,$F8,$20,$1C,$F8,$BD,$E8,$60
    .byte $29,$7F,$9D,$E8,$60,$20,$70,$F9,$60,$A0,$0A,$B1,$04,$9D,$30,$61
    .byte $C8,$B1,$04,$9D,$38,$61,$C8,$B1,$04,$9D,$40,$61,$C8,$B1,$04,$9D
    .byte $48,$61,$C8,$B1,$04,$9D,$D0,$61,$C8,$B1,$04,$9D,$D8,$61,$C8,$B1
    .byte $04,$9D,$E0,$61,$C8,$B1,$04,$9D,$E8,$61,$60,$A0,$00,$B1,$04,$85
    .byte $00,$C8,$B1,$04,$85,$01
SetSpriteChrBanks:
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
    LSR $01                     ; F86D
    ROR $00                     ; F86F
    LDA Reg2010_Shadow          ; F871
    AND #$08                    ; F873
    BEQ LF882                   ; F875
    LDA LaunchChrBase           ; F877
    ASL A                       ; F879
    CLC                         ; F87A
    ADC #$04                    ; F87B
    CLC                         ; F87D
    ADC $00                     ; F87E
    STA $00                     ; F880
LF882:
    LDA Reg2010_Shadow          ; F882
    AND #$08                    ; F884
    BNE LF896                   ; F886
    .byte $A5,$48,$0A,$18,$69,$04,$0A,$0A,$0A,$18,$65,$00,$85,$00
LF896:
    LDA $B3                     ; F896
    AND #$07                    ; F898
    STA $01                     ; F89A
    LDA $B3                     ; F89C
    AND #$F0                    ; F89E
    LSR A                       ; F8A0
    LSR A                       ; F8A1
    LSR A                       ; F8A2
    LSR A                       ; F8A3
    LSR A                       ; F8A4
    LSR A                       ; F8A5
    TAY                         ; F8A6
LF8A7:
    LDA $00                     ; F8A7
    STA a:ChrBank1000,Y         ; F8A9
    INY                         ; F8AC
    TYA                         ; F8AD
    AND #$03                    ; F8AE
    TAY                         ; F8B0
    INC $00                     ; F8B1
    DEC $01                     ; F8B3
    BNE LF8A7                   ; F8B5
    RTS                         ; F8B7
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$64,$F9,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$04,$E8,$B1
    .byte $00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8
    .byte $9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04
    .byte $E8,$B1,$00,$C8,$9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00
    .byte $C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$BE,$F8,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; F970
    LDA ($04),Y                 ; F972
    STA $06                     ; F974
    INY                         ; F976
LF977:
    LDX $38                     ; F977
    LDA ($04),Y                 ; F979
    CLC                         ; F97B
    ADC $A9                     ; F97C
    STA OAMBuffer,X             ; F97E
    INY                         ; F981
    LDA ($04),Y                 ; F982
    CLC                         ; F984
    ADC $AB                     ; F985
    STA $0203,X                 ; F987
    INY                         ; F98A
    LDA $B3                     ; F98B
    AND #$F0                    ; F98D
    CLC                         ; F98F
    ADC ($04),Y                 ; F990
    STA $0201,X                 ; F992
    INY                         ; F995
    LDA $AE                     ; F996
    AND #$21                    ; F998
    EOR ($04),Y                 ; F99A
    STA $0202,X                 ; F99C
    INY                         ; F99F
    LDA $AB                     ; F9A0
    SEC                         ; F9A2
    SBC $0203,X                 ; F9A3
    BCS LF9AA                   ; F9A6
    EOR #$FF                    ; F9A8
LF9AA:
    CMP #$80                    ; F9AA
    BCC LF9B3                   ; F9AC
    LDA #$F4                    ; F9AE
    STA OAMBuffer,X             ; F9B0
LF9B3:
    LDA $38                     ; F9B3
    CLC                         ; F9B5
    ADC #$C4                    ; F9B6
    STA $38                     ; F9B8
    DEC $06                     ; F9BA
    BNE LF977                   ; F9BC
    RTS                         ; F9BE
ClrACTFun:
    LDA #$F8                    ; F9BF
    STA OAMBuffer               ; F9C1
    STA $0204                   ; F9C4
    STA $0208                   ; F9C7
    STA $020C                   ; F9CA
    STA $0210                   ; F9CD
    STA $0214                   ; F9D0
    STA $0218                   ; F9D3
    STA $021C                   ; F9D6
    STA $0220                   ; F9D9
    STA $0224                   ; F9DC
    STA $0228                   ; F9DF
    STA $022C                   ; F9E2
    STA $0230                   ; F9E5
    STA $0234                   ; F9E8
    STA $0238                   ; F9EB
    STA $023C                   ; F9EE
    STA $0240                   ; F9F1
    STA $0244                   ; F9F4
    STA $0248                   ; F9F7
    STA $024C                   ; F9FA
    STA $0250                   ; F9FD
    STA $0254                   ; FA00
    STA $0258                   ; FA03
    STA $025C                   ; FA06
    STA $0260                   ; FA09
    STA $0264                   ; FA0C
    STA $0268                   ; FA0F
    STA $026C                   ; FA12
    STA $0270                   ; FA15
    STA $0274                   ; FA18
    STA $0278                   ; FA1B
    STA $027C                   ; FA1E
    STA $0280                   ; FA21
    STA $0284                   ; FA24
    STA $0288                   ; FA27
    STA $028C                   ; FA2A
    STA $0290                   ; FA2D
    STA $0294                   ; FA30
    STA $0298                   ; FA33
    STA $029C                   ; FA36
    STA $02A0                   ; FA39
    STA $02A4                   ; FA3C
    STA $02A8                   ; FA3F
    STA $02AC                   ; FA42
    STA $02B0                   ; FA45
    STA $02B4                   ; FA48
    STA $02B8                   ; FA4B
    STA $02BC                   ; FA4E
    STA $02C0                   ; FA51
    STA $02C4                   ; FA54
    STA $02C8                   ; FA57
    STA $02CC                   ; FA5A
    STA $02D0                   ; FA5D
    STA $02D4                   ; FA60
    STA $02D8                   ; FA63
    STA $02DC                   ; FA66
    STA $02E0                   ; FA69
    STA $02E4                   ; FA6C
    STA $02E8                   ; FA6F
    STA $02EC                   ; FA72
    STA $02F0                   ; FA75
    STA $02F4                   ; FA78
    STA $02F8                   ; FA7B
    STA $02FC                   ; FA7E
    LDA $38                     ; FA81
    CLC                         ; FA83
    ADC #$4C                    ; FA84
    STA $38                     ; FA86
    RTS                         ; FA88
DrawSpriteByIndex:
    ASL A                       ; FA89
    TAY                         ; FA8A
    LDA $8001,Y                 ; FA8B
    STA $04                     ; FA8E
    LDA $8002,Y                 ; FA90
    STA $05                     ; FA93
    BCC LFAA1                   ; FA95
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LFAA1:
    JSR DrawSpriteRecord        ; FAA1
    RTS                         ; FAA4
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FAA5
    JSR LoadPaletteBlock1       ; FAA8
    JSR LoadPaletteBlock2       ; FAAB
    JSR LoadPaletteBlock3       ; FAAE
    RTS                         ; FAB1
LoadPaletteBlock0:
    LDY #$00                    ; FAB2
    LDX #$00                    ; FAB4
    JSR CopyPaletteBlock        ; FAB6
    RTS                         ; FAB9
LoadPaletteBlock1:
    LDY #$10                    ; FABA
    LDX #$04                    ; FABC
    JSR CopyPaletteBlock        ; FABE
    RTS                         ; FAC1
LoadPaletteBlock2:
    LDY #$20                    ; FAC2
    LDX #$08                    ; FAC4
    JSR CopyPaletteBlock        ; FAC6
    RTS                         ; FAC9
LoadPaletteBlock3:
    LDY #$30                    ; FACA
    LDX #$0C                    ; FACC
    JSR CopyPaletteBlock        ; FACE
    RTS                         ; FAD1
CopyPaletteBlock:
    LDA ($04),Y                 ; FAD2
    STA $0410,X                 ; FAD4
    INY                         ; FAD7
    LDA ($04),Y                 ; FAD8
    STA $0411,X                 ; FADA
    INY                         ; FADD
    LDA ($04),Y                 ; FADE
    STA $0412,X                 ; FAE0
    INY                         ; FAE3
    LDA ($04),Y                 ; FAE4
    STA $0413,X                 ; FAE6
    INY                         ; FAE9
    LDA ($04),Y                 ; FAEA
    STA $0430,X                 ; FAEC
    INY                         ; FAEF
    LDA ($04),Y                 ; FAF0
    STA $0431,X                 ; FAF2
    INY                         ; FAF5
    LDA ($04),Y                 ; FAF6
    STA $0432,X                 ; FAF8
    INY                         ; FAFB
    LDA ($04),Y                 ; FAFC
    STA $0433,X                 ; FAFE
    INY                         ; FB01
    LDA ($04),Y                 ; FB02
    STA $0450,X                 ; FB04
    INY                         ; FB07
    LDA ($04),Y                 ; FB08
    STA $0451,X                 ; FB0A
    INY                         ; FB0D
    LDA ($04),Y                 ; FB0E
    STA $0452,X                 ; FB10
    INY                         ; FB13
    LDA ($04),Y                 ; FB14
    STA $0453,X                 ; FB16
    INY                         ; FB19
    LDA ($04),Y                 ; FB1A
    STA $0470,X                 ; FB1C
    INY                         ; FB1F
    LDA ($04),Y                 ; FB20
    STA $0471,X                 ; FB22
    INY                         ; FB25
    LDA ($04),Y                 ; FB26
    STA $0472,X                 ; FB28
    INY                         ; FB2B
    LDA ($04),Y                 ; FB2C
    STA $0473,X                 ; FB2E
    LDA PaletteBuffer,X         ; FB31
    STA $0410,X                 ; FB34
    RTS                         ; FB37
ProMain:
    CLD                         ; FB38
    SEI                         ; FB39
    LDX #$FF                    ; FB3A
    TXS                         ; FB3C
    LDA #$00                    ; FB3D
    STA PPUCTRL                 ; FB3F
    STA PPUMASK                 ; FB42
    STA PPUSCROLL               ; FB45
    STA PPUSCROLL               ; FB48
    STA VT_TIMER_IRQOFF         ; FB4B
    LDX #$02                    ; FB4E
LFB50:
    BIT PPUSTATUS               ; FB50
    BPL LFB50                   ; FB53
LFB55:
    BIT PPUSTATUS               ; FB55
    BMI LFB55                   ; FB58
    DEX                         ; FB5A
    BNE LFB50                   ; FB5B
    LDA #$C0                    ; FB5D
    STA JOY2                    ; FB5F
    LDX #$00                    ; FB62
    LDA #$3F                    ; FB64
    STA PPUADDR                 ; FB66
    LDA #$00                    ; FB69
    STA PPUADDR                 ; FB6B
LFB6E:
    LDA #$3F                    ; FB6E
    STA PPUDATA                 ; FB70
    DEX                         ; FB73
    BNE LFB6E                   ; FB74
    LDA #$20                    ; FB76
    STA PPUADDR                 ; FB78
    LDA #$00                    ; FB7B
    STA PPUADDR                 ; FB7D
    LDX #$00                    ; FB80
    LDY #$00                    ; FB82
LFB84:
    LDA #$00                    ; FB84
    STA PPUDATA                 ; FB86
    INY                         ; FB89
    BNE LFB84                   ; FB8A
    INX                         ; FB8C
    CPX #$10                    ; FB8D
    BNE LFB84                   ; FB8F
    LDA #$00                    ; FB91
    LDX #$00                    ; FB93
LFB95:
    STA $00,X                   ; FB95
    STA OAMBuffer,X             ; FB97
    STA VramQueue,X             ; FB9A
    STA PaletteBuffer,X         ; FB9D
    STA $0500,X                 ; FBA0
    STA $0600,X                 ; FBA3
    STA $0700,X                 ; FBA6
    INX                         ; FBA9
    BNE LFB95                   ; FBAA
    LDA $01FD                   ; FBAC
    STA Reg2018_Shadow          ; FBAF
    LDA $01FE                   ; FBB1
    STA LaunchChrBase           ; FBB4
    LDA $01FF                   ; FBB6
    STA LaunchSubGame           ; FBB9
    LDA #$00                    ; FBBB
    STA SND_CHN                 ; FBBD
    LDA #$2D                    ; FBC0
    STA NMIFunPtr               ; FBC2
    LDA #$FC                    ; FBC4
    STA $3D                     ; FBC6
    LDA #$BA                    ; FBC8
    STA IRQFunPtr               ; FBCA
    LDA #$FC                    ; FBCC
    STA $3B                     ; FBCE
    LDA #$00                    ; FBD0
    STA IRQEnable               ; FBD2
    LDA #$FF                    ; FBD4
    STA PortC000Val             ; FBD6
    LDA #$80                    ; FBD8
    STA PPUCTRL                 ; FBDA
    LDA #$1E                    ; FBDD
    STA PPUMASK                 ; FBDF
    CLI                         ; FBE2
LFBE3:
    LDA #$80                    ; FBE3
    STA NMIFlag                 ; FBE5
    LDA #$88                    ; FBE7
    STA PPUCTRL_Shadow          ; FBE9
    LDA #$00                    ; FBEB
    STA PPUMASK_Shadow          ; FBED
    LDA #$FE                    ; FBEF
    STA $05CD                   ; FBF1
    JSR ClrACTFun               ; FBF4
    JSR LC0AD                   ; FBF7
    LDA NMIFlag                 ; FBFA
    AND #$7F                    ; FBFC
    STA NMIFlag                 ; FBFE
    JSR WaitNMI                 ; FC00
    JMP LFBE3                   ; FC03
NMI:
    PHP                         ; FC06
    PHA                         ; FC07
    TXA                         ; FC08
    PHA                         ; FC09
    TYA                         ; FC0A
    PHA                         ; FC0B
    JSR JmpNMIFunPtr            ; FC0C
    LDA Addr8000Bank            ; FC0F
    PHA                         ; FC11
    LDA #$0C                    ; FC12
    STA Addr8000Bank            ; FC14
    JSR MapRom8000              ; FC16
    JSR $9B3E                   ; FC19
    PLA                         ; FC1C
    STA Addr8000Bank            ; FC1D
    JSR MapRom8000              ; FC1F
    PLA                         ; FC22
    TAY                         ; FC23
    PLA                         ; FC24
    TAX                         ; FC25
    PLA                         ; FC26
    PLP                         ; FC27
    RTI                         ; FC28
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FC29
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FC2D
    LDA #$00                    ; FC30
    STA $29                     ; FC32
    STA $2A                     ; FC34
    STA $2B                     ; FC36
    JSR LE484                   ; FC38
    LDA PPUCTRL_Shadow          ; FC3B
    AND #$7F                    ; FC3D
    STA PPUCTRL                 ; FC3F
    LDA PPUMASK_Shadow          ; FC42
    AND #$E7                    ; FC44
    STA PPUMASK                 ; FC46
    LDA NMIFlag                 ; FC49
    AND #$80                    ; FC4B
    BNE LFC80                   ; FC4D
    LDA FrameCounter            ; FC4F
    CLC                         ; FC51
    ADC #$01                    ; FC52
    STA FrameCounter            ; FC54
    LDA $27                     ; FC56
    ADC #$00                    ; FC58
    STA $27                     ; FC5A
    LDA $28                     ; FC5C
    ADC #$00                    ; FC5E
    STA $28                     ; FC60
    JSR WriteChrBanks           ; FC62
    JSR LE21A                   ; FC65
    JSR LE2C4                   ; FC68
    JSR FlushVramQueue          ; FC6B
    JSR UploadPalette           ; FC6E
    LDA #$00                    ; FC71
    STA VT_DMACTRL              ; FC73
    LDA #$00                    ; FC76
    STA OAMADDR                 ; FC78
    LDA #$02                    ; FC7B
    STA OAMDMA                  ; FC7D
LFC80:
    LDA ScrollX                 ; FC80
    STA PPUSCROLL               ; FC82
    LDA ScrollY                 ; FC85
    STA PPUSCROLL               ; FC87
    LDA Reg4106_Shadow          ; FC8A
    STA VT_4106                 ; FC8C
    LDA Reg2010_Shadow          ; FC8F
    STA VT_GFXCTRL1             ; FC91
    LDA Reg2018_Shadow          ; FC94
    STA VT_CHR_VA18             ; FC96
    LDA PPUCTRL_Shadow          ; FC99
    ORA #$80                    ; FC9B
    STA PPUCTRL                 ; FC9D
    LDA PPUMASK_Shadow          ; FCA0
    STA PPUMASK                 ; FCA2
    RTS                         ; FCA5
IRQ:
    PHP                         ; FCA6
    PHA                         ; FCA7
    TXA                         ; FCA8
    PHA                         ; FCA9
    TYA                         ; FCAA
    PHA                         ; FCAB
    JSR JmpIRQFunPtr            ; FCAC
    PLA                         ; FCAF
    TAY                         ; FCB0
    PLA                         ; FCB1
    TAX                         ; FCB2
    PLA                         ; FCB3
    PLP                         ; FCB4
    RTI                         ; FCB5
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FCB6
    .byte $60
    LDY #$0A                    ; FCBA
LFCBC:
    DEY                         ; FCBC
    BNE LFCBC                   ; FCBD
    LDA #$00                    ; FCBF
    STA VT_TIMER_IRQOFF         ; FCC1
    LDA $1C                     ; FCC4
    STA PPUADDR                 ; FCC6
    LDA $1D                     ; FCC9
    STA PPUADDR                 ; FCCB
    LDA $22                     ; FCCE
    STA PPUSCROLL               ; FCD0
    LDA $23                     ; FCD3
    STA PPUSCROLL               ; FCD5
    LDA $20                     ; FCD8
    STA PPUCTRL                 ; FCDA
    LDA $21                     ; FCDD
    STA PPUMASK                 ; FCDF
    RTS                         ; FCE2
    .byte $00,$00,$00,$00,$00,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00,$8D
    .byte $00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9,$00
    .byte $8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02,$20
    .byte $10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$00,$A9,$0E
    .byte $8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9,$E3,$FC,$48,$B9,$E4,$FC,$48
    .byte $B9,$E5,$FC,$48,$B9,$E6,$FC,$48,$B9,$E7,$FC,$48,$B9,$E8,$FC,$48
    .byte $A2,$00,$BD,$57,$FD,$9D,$00,$01,$E8,$8A,$18,$69,$57,$C9,$83,$D0
    .byte $F1,$4C,$00,$01,$68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41
    .byte $38,$E9,$02,$8D,$09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D
    .byte $07,$41,$68,$8D,$1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
    .byte $00,$05,$87,$FD,$01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD
    .byte $BC,$EF,$EF,$EE,$EF,$FF,$00,$05,$9D,$FD,$02,$8E,$7E,$FF,$00,$04
    .byte $A5,$FD,$08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30
    .byte $5F,$20,$5F,$10,$5F,$FF,$01,$04,$C0,$FD,$05,$F0,$FD,$01,$70,$A2
    .byte $FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3,$8A,$33,$37
    .byte $23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27,$13,$27,$FE
    .byte $03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF,$02,$FB,$6E
    .byte $5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF,$02,$FB,$EA
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9,$EF,$FE,$04
    .byte $0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC,$EB,$DB,$CB
    .byte $BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF,$00,$05,$33,$FE
    .byte $03,$EA,$EF,$0A,$ED,$01,$EF,$05,$ED,$ED,$EE,$ED,$EE,$ED,$EE,$ED
    .byte $9E,$8D,$7E,$6D,$5E,$4D,$3E,$2D,$1E,$1D,$FF,$02,$00,$58,$FE,$01
    .byte $CE,$FE,$02,$25,$FF,$E9,$30,$EA,$02,$D7,$B1,$17,$72,$E3,$90,$00
    .byte $E4,$B0,$E3,$00,$E4,$90,$E3,$00,$E4,$B0,$E3,$00,$41,$41,$41,$41
    .byte $90,$50,$40,$50,$E4,$90,$E3,$50,$40,$50,$21,$21,$21,$21,$70,$40
    .byte $30,$40,$E4,$B0,$E3,$40,$30,$40,$B0,$70,$40,$50,$E4,$B0,$E3,$70
    .byte $40,$50,$E4,$91,$E3,$01,$41,$91,$71,$51,$41,$21,$40,$40,$E2,$01
    .byte $E3,$41,$B1,$00,$00,$91,$B1,$71,$E4,$90,$90,$E3,$51,$70,$50,$40
    .byte $20,$41,$01,$E4,$91,$B1,$90,$91,$E3,$50,$70,$50,$40,$20,$41,$41
    .byte $41,$41,$93,$C3,$C3,$C3,$FE,$FF,$58,$FE,$FD,$EA,$02,$D7,$B1,$17
    .byte $72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$21,$91,$51
    .byte $91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3,$71,$41
    .byte $71,$E4,$91,$E3,$01,$41,$01,$41,$91,$41,$21,$41,$71,$41,$71,$41
    .byte $01,$41,$71,$21,$51,$21,$41,$41,$C1,$41,$C1,$21,$51,$41,$71,$01
    .byte $41,$01,$41,$E4,$91,$E3,$41,$01,$41,$91,$41,$01,$41,$FE,$FF,$CE
    .byte $FE,$FD,$EA,$02,$D7,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$01
    .byte $C1,$01,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21
    .byte $C1,$21,$C1,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$01,$C1,$C1,$01,$01
    .byte $C1,$41,$C1,$01,$C1,$C1,$41,$FE,$FF,$25,$FF,$FD,$00,$04,$73,$FF
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$06,$FC,$38,$FB,$A6,$FC
