; Road Works -- bank $17F, file $2FE000-$2FFFFF, CPU $E000-$FFFF
; code 1402 bytes, CPU data 20, graphics 0, untouched 6882
.segment "BANK_17F"

    .byte $07,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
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
    LDA #$05                    ; E0C9
    STA OAMDMA                  ; E0CB
    RTS                         ; E0CE
    .byte $A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$A9,$3F,$8D,$06,$20,$A9,$01
    .byte $8D,$06,$20,$A9,$0F,$8D,$34,$40,$A9,$05,$8D,$14,$40,$A9,$3F,$8D
    .byte $06,$20,$A9,$FF,$8D,$06,$20,$AD,$FF,$05,$8D,$07,$20,$60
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
    .byte $A5,$2F,$29,$F0,$18,$69,$10,$85,$2F,$A9,$00,$85,$2E,$60,$E6,$2F
    .byte $A9,$00,$85,$2E,$60,$85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85
    .byte $2E,$60,$E6,$2E,$60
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
    LDA $87                     ; E21A
    AND #$10                    ; E21C
    BEQ LE219                   ; E21E
    .byte $A5,$87,$29,$EF,$85,$87,$A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$BA
    .byte $86,$39,$A2,$FF,$9A,$A5,$89,$8D,$06,$20,$A5,$88,$8D,$06,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$A6
    .byte $39,$9A,$60
LE2C3:
    RTS                         ; E2C3
LE2C4:
    LDA $87                     ; E2C4
    AND #$20                    ; E2C6
    BEQ LE2C3                   ; E2C8
    .byte $A5,$87,$29,$DF,$85,$87,$A5,$18,$29,$7F,$09,$04,$8D,$00,$20,$BA
    .byte $86,$39,$A2,$1F,$9A,$A5,$8B,$8D,$06,$20,$A5,$8A,$18,$69,$00,$8D
    .byte $06,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$A6,$39,$9A,$60,$A5,$1B
    .byte $18,$65,$17,$4A,$4A,$4A,$29,$1F,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$1A,$18,$65,$16,$4A,$4A,$4A,$29,$1F
    .byte $0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60,$20,$68
    .byte $E3,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03,$C8,$A9
    .byte $01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99,$00,$03
    .byte $C8,$84,$2D,$60
LE3CE:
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
    .byte $A9,$00,$85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02
    .byte $88,$D0,$F3,$85,$03,$60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26
    .byte $00,$26,$01,$26,$02,$26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5
    .byte $05,$F0,$04,$90,$15,$B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5
    .byte $04,$85,$06,$A5,$07,$E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02
    .byte $26,$03,$88,$D0,$D2,$60,$A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01
    .byte $A9,$00,$85,$02,$85,$03,$B9,$64,$E4,$85,$04,$B9,$69,$E4,$85,$05
    .byte $20,$FC,$E3,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$DB,$60,$10,$E8
    .byte $64,$0A,$01,$27,$03,$00,$00,$00,$A5,$96,$0A,$A8,$B9,$9C,$00,$18
    .byte $65,$0E,$99,$9C,$00,$B9,$9D,$00,$65,$0F,$99,$9D,$00,$60
LE484:
    LDX IRQEnable               ; E484
    BEQ LE490                   ; E486
    .byte $A5,$1F,$8D,$01,$41,$8D,$02,$41
LE490:
    LDA #$00                    ; E490
    STA VT_TIMER_IRQOFF,X       ; E492
    RTS                         ; E495
    .incbin "baserom.bin", $2FE496, $0C66   ; 0% read by CPU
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
    .byte $A5,$48,$0A,$18,$69,$01,$18,$65,$00,$85,$00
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
    LDA $B2                     ; F139
    AND #$07                    ; F13B
    STA $01                     ; F13D
    LDA $B2                     ; F13F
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
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$07,$F2,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $05,$E8,$B1,$00,$C8,$9D,$00,$05,$E8,$B1,$00,$C8,$9D,$00,$05,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$05,$E8,$B1
    .byte $00,$C8,$9D,$00,$05,$E8,$B1,$00,$C8,$9D,$00,$05,$E8,$B1,$00,$C8
    .byte $9D,$00,$05,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$05,$E8,$B1,$00,$C8,$9D,$00,$05,$E8,$B1,$00,$C8,$9D,$00,$05
    .byte $E8,$B1,$00,$C8,$9D,$00,$05,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$05,$E8,$B1,$00,$C8,$9D,$00,$05,$E8,$B1,$00
    .byte $C8,$9D,$00,$05,$E8,$B1,$00,$C8,$9D,$00,$05,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$61,$F1,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; F213
    LDA ($04),Y                 ; F215
    STA $06                     ; F217
    INY                         ; F219
LF21A:
    LDX $38                     ; F21A
    LDA ($04),Y                 ; F21C
    CLC                         ; F21E
    ADC $A8                     ; F21F
    STA OAMBuffer,X             ; F221
    INY                         ; F224
    LDA ($04),Y                 ; F225
    CLC                         ; F227
    ADC $AA                     ; F228
    STA $0203,X                 ; F22A
    INY                         ; F22D
    LDA $B2                     ; F22E
    AND #$F0                    ; F230
    CLC                         ; F232
    ADC ($04),Y                 ; F233
    STA $0201,X                 ; F235
    INY                         ; F238
    LDA $AD                     ; F239
    AND #$21                    ; F23B
    EOR ($04),Y                 ; F23D
    STA $0202,X                 ; F23F
    INY                         ; F242
    LDA $AA                     ; F243
    SEC                         ; F245
    SBC $0203,X                 ; F246
    BCS LF24D                   ; F249
    EOR #$FF                    ; F24B
LF24D:
    CMP #$80                    ; F24D
    BCC LF256                   ; F24F
    LDA #$F4                    ; F251
    STA OAMBuffer,X             ; F253
LF256:
    LDA $38                     ; F256
    CLC                         ; F258
    ADC #$C4                    ; F259
    STA $38                     ; F25B
    DEC $06                     ; F25D
    BNE LF21A                   ; F25F
    RTS                         ; F261
ClrACTFun:
    LDA #$F8                    ; F262
    STA OAMBuffer               ; F264
    STA $0204                   ; F267
    STA $0208                   ; F26A
    STA $020C                   ; F26D
    STA $0210                   ; F270
    STA $0214                   ; F273
    STA $0218                   ; F276
    STA $021C                   ; F279
    STA $0220                   ; F27C
    STA $0224                   ; F27F
    STA $0228                   ; F282
    STA $022C                   ; F285
    STA $0230                   ; F288
    STA $0234                   ; F28B
    STA $0238                   ; F28E
    STA $023C                   ; F291
    STA $0240                   ; F294
    STA $0244                   ; F297
    STA $0248                   ; F29A
    STA $024C                   ; F29D
    STA $0250                   ; F2A0
    STA $0254                   ; F2A3
    STA $0258                   ; F2A6
    STA $025C                   ; F2A9
    STA $0260                   ; F2AC
    STA $0264                   ; F2AF
    STA $0268                   ; F2B2
    STA $026C                   ; F2B5
    STA $0270                   ; F2B8
    STA $0274                   ; F2BB
    STA $0278                   ; F2BE
    STA $027C                   ; F2C1
    STA $0280                   ; F2C4
    STA $0284                   ; F2C7
    STA $0288                   ; F2CA
    STA $028C                   ; F2CD
    STA $0290                   ; F2D0
    STA $0294                   ; F2D3
    STA $0298                   ; F2D6
    STA $029C                   ; F2D9
    STA $02A0                   ; F2DC
    STA $02A4                   ; F2DF
    STA $02A8                   ; F2E2
    STA $02AC                   ; F2E5
    STA $02B0                   ; F2E8
    STA $02B4                   ; F2EB
    STA $02B8                   ; F2EE
    STA $02BC                   ; F2F1
    STA $02C0                   ; F2F4
    STA $02C4                   ; F2F7
    STA $02C8                   ; F2FA
    STA $02CC                   ; F2FD
    STA $02D0                   ; F300
    STA $02D4                   ; F303
    STA $02D8                   ; F306
    STA $02DC                   ; F309
    STA $02E0                   ; F30C
    STA $02E4                   ; F30F
    STA $02E8                   ; F312
    STA $02EC                   ; F315
    STA $02F0                   ; F318
    STA $02F4                   ; F31B
    STA $02F8                   ; F31E
    STA $02FC                   ; F321
    LDA $38                     ; F324
    CLC                         ; F326
    ADC #$4C                    ; F327
    STA $38                     ; F329
    RTS                         ; F32B
DrawSpriteByIndex:
    ASL A                       ; F32C
    TAY                         ; F32D
    LDA $8001,Y                 ; F32E
    STA $04                     ; F331
    LDA $8002,Y                 ; F333
    STA $05                     ; F336
    BCC LF344                   ; F338
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LF344:
    JSR DrawSpriteRecord        ; F344
    RTS                         ; F347
LoadPaletteBlocks:
    JSR LF355                   ; F348
    JSR LF35D                   ; F34B
    JSR LF365                   ; F34E
    JSR LF36D                   ; F351
    RTS                         ; F354
LF355:
    LDY #$00                    ; F355
    LDX #$00                    ; F357
    JSR CopyPaletteBlock        ; F359
    RTS                         ; F35C
LF35D:
    LDY #$10                    ; F35D
    LDX #$04                    ; F35F
    JSR CopyPaletteBlock        ; F361
    RTS                         ; F364
LF365:
    LDY #$20                    ; F365
    LDX #$08                    ; F367
    JSR CopyPaletteBlock        ; F369
    RTS                         ; F36C
LF36D:
    LDY #$30                    ; F36D
    LDX #$0C                    ; F36F
    JSR CopyPaletteBlock        ; F371
    RTS                         ; F374
CopyPaletteBlock:
    LDA ($04),Y                 ; F375
    STA $0510,X                 ; F377
    INY                         ; F37A
    LDA ($04),Y                 ; F37B
    STA $0511,X                 ; F37D
    INY                         ; F380
    LDA ($04),Y                 ; F381
    STA $0512,X                 ; F383
    INY                         ; F386
    LDA ($04),Y                 ; F387
    STA $0513,X                 ; F389
    INY                         ; F38C
    LDA ($04),Y                 ; F38D
    STA $0530,X                 ; F38F
    INY                         ; F392
    LDA ($04),Y                 ; F393
    STA $0531,X                 ; F395
    INY                         ; F398
    LDA ($04),Y                 ; F399
    STA $0532,X                 ; F39B
    INY                         ; F39E
    LDA ($04),Y                 ; F39F
    STA $0533,X                 ; F3A1
    INY                         ; F3A4
    LDA ($04),Y                 ; F3A5
    STA $0550,X                 ; F3A7
    INY                         ; F3AA
    LDA ($04),Y                 ; F3AB
    STA $0551,X                 ; F3AD
    INY                         ; F3B0
    LDA ($04),Y                 ; F3B1
    STA $0552,X                 ; F3B3
    INY                         ; F3B6
    LDA ($04),Y                 ; F3B7
    STA $0553,X                 ; F3B9
    INY                         ; F3BC
    LDA ($04),Y                 ; F3BD
    STA $0570,X                 ; F3BF
    INY                         ; F3C2
    LDA ($04),Y                 ; F3C3
    STA $0571,X                 ; F3C5
    INY                         ; F3C8
    LDA ($04),Y                 ; F3C9
    STA $0572,X                 ; F3CB
    INY                         ; F3CE
    LDA ($04),Y                 ; F3CF
    STA $0573,X                 ; F3D1
    LDA $0500,X                 ; F3D4
    STA $0510,X                 ; F3D7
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
    STA $0500,X                 ; F443
    STA $0600,X                 ; F446
    STA $0700,X                 ; F449
    INX                         ; F44C
    BNE LF438                   ; F44D
    LDA $01FD                   ; F44F
    STA Reg2018_Shadow          ; F452
    LDA $01FE                   ; F454
    STA LaunchChrBase           ; F457
    LDA $01FF                   ; F459
    STA LaunchSubGame           ; F45C
    LDA #$00                    ; F45E
    STA SND_CHN                 ; F460
    LDA #$77                    ; F463
    STA NMIFunPtr               ; F465
    LDA #$F5                    ; F467
    STA $3D                     ; F469
    LDA #$FC                    ; F46B
    STA IRQFunPtr               ; F46D
    LDA #$F5                    ; F46F
    STA $3B                     ; F471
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
    JSR LD8ED                   ; F490
    JSR LCF87                   ; F493
    LDA NMIFlag                 ; F496
    AND #$7F                    ; F498
    STA NMIFlag                 ; F49A
    JSR WaitNMI                 ; F49C
    JMP LF486                   ; F49F
    .byte $A2,$00,$BD,$B8,$60,$29,$80,$F0,$0B,$BD,$50,$61,$85,$31,$20,$90
    .byte $E1,$20,$B0,$E4,$E8,$E0,$08,$D0,$E9,$60,$A2,$00,$BD,$B8,$60,$29
    .byte $40,$F0,$03,$20,$29,$E6,$E8,$E0,$08,$D0,$F1,$60,$A2,$00,$BD,$B8
    .byte $60,$29,$40,$F0,$0B,$BD,$50,$61,$85,$31,$20,$90,$E1,$20,$7F,$E5
    .byte $E8,$E0,$01,$D0,$E9,$60,$A2,$01,$BD,$B8,$60,$29,$40,$F0,$0B,$BD
    .byte $50,$61,$85,$31,$20,$90,$E1,$20,$7F,$E5,$E8,$E0,$08,$D0,$E9,$60
    .byte $A5,$3E,$29,$F7,$85,$3E,$A2,$00,$BD,$B8,$60,$29,$40,$F0,$03,$20
    .byte $C5,$E5,$E8,$E0,$08,$D0,$F1,$60,$A2,$00,$BD,$B8,$60,$29,$40,$F0
    .byte $13,$BD,$C8,$60,$29,$80,$D0,$0C,$BD,$20,$60,$9D,$48,$60,$BD,$38
    .byte $60,$9D,$50,$60,$E8,$E0,$08,$D0,$E1,$60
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
    JSR $8FB6                   ; F54F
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
    .byte $60
    LDA PPUSTATUS               ; F577
    LDA #$00                    ; F57A
    STA $29                     ; F57C
    STA $2A                     ; F57E
    STA $2B                     ; F580
    LDA FrameCounter            ; F582
    CLC                         ; F584
    ADC #$01                    ; F585
    STA FrameCounter            ; F587
    LDA $27                     ; F589
    ADC #$00                    ; F58B
    STA $27                     ; F58D
    LDA $28                     ; F58F
    ADC #$00                    ; F591
    STA $28                     ; F593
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
    JSR LE2C4                   ; F5B5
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
    STA $A000                   ; F5D9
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
    JSR LE484                   ; F5F8
    RTS                         ; F5FB
    LDY #$0A                    ; F5FC
LF5FE:
    DEY                         ; F5FE
    BNE LF5FE                   ; F5FF
    LDA #$00                    ; F601
    STA VT_TIMER_IRQOFF         ; F603
    LDA $1C                     ; F606
    STA PPUADDR                 ; F608
    LDA $1D                     ; F60B
    STA PPUADDR                 ; F60D
    LDA $22                     ; F610
    STA PPUSCROLL               ; F612
    LDA $23                     ; F615
    STA PPUSCROLL               ; F617
    LDA $20                     ; F61A
    STA PPUCTRL                 ; F61C
    LDA $21                     ; F61F
    STA PPUMASK                 ; F621
    RTS                         ; F624
    .incbin "baserom.bin", $2FF625, $09DB   ; 0% read by CPU
