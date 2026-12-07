; Drop and Stock -- bank $18F, file $31E000-$31FFFF, CPU $E000-$FFFF
; code 2648 bytes, CPU data 53, graphics 0, untouched 5678
.segment "BANK_18F"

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
    .byte $A9,$00,$85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02
    .byte $88,$D0,$F3,$85,$03,$60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26
    .byte $00,$26,$01,$26,$02,$26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5
    .byte $05,$F0,$04,$90,$15,$B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5
    .byte $04,$85,$06,$A5,$07,$E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02
    .byte $26,$03,$88,$D0,$D2,$60,$A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01
    .byte $A9,$00,$85,$02,$85,$03,$B9,$64,$E4,$85,$04,$B9,$69,$E4,$85,$05
    .byte $20,$FC,$E3,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$DB,$60,$10,$E8
    .byte $64,$0A,$01,$27,$03,$00,$00,$00,$A5,$97,$0A,$A8,$B9,$9D,$00,$18
    .byte $65,$0E,$99,$9D,$00,$B9,$9E,$00,$65,$0F,$99,$9E,$00,$60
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
    .byte $85,$5C,$A5,$8D,$85,$5E,$A5,$8C,$4A,$4A,$4A,$4A,$85,$62,$A5,$8F
    .byte $85,$5F,$A5,$8E,$4A,$4A,$4A,$4A,$85,$63,$A5,$30,$48,$20,$3C,$EB
    .byte $68,$85,$30,$20,$8A,$E1,$60,$A5,$30,$48,$20,$7C,$F0,$68,$85,$30
    .byte $20,$8A,$E1,$60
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
    .byte $A5,$18,$29,$DF,$85,$18,$60,$A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05
    .byte $60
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
    .byte $A5,$48,$18,$69,$00,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00
    .byte $0A,$18,$65,$4D,$85,$4D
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
    LDA #$05                    ; E85A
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
    ADC $4E                     ; E8FF
    LSR A                       ; E901
    LSR A                       ; E902
    LSR A                       ; E903
    CLC                         ; E904
    ADC #$05                    ; E905
    STA Addr8000Bank            ; E907
    JSR MapRom8000              ; E909
    LDA $05                     ; E90C
    AND #$03                    ; E90E
    STA $01                     ; E910
    LDA $05                     ; E912
    LSR A                       ; E914
    LSR A                       ; E915
    CLC                         ; E916
    ADC $4E                     ; E917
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
    ADC $4E                     ; E992
    LSR A                       ; E994
    LSR A                       ; E995
    LSR A                       ; E996
    CLC                         ; E997
    ADC #$05                    ; E998
    STA Addr8000Bank            ; E99A
    JSR MapRom8000              ; E99C
    LDX #$00                    ; E99F
    LDY #$00                    ; E9A1
CopyScreenAttribute:
    TYA                         ; E9A3
    PHA                         ; E9A4
    STA $17                     ; E9A5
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
    ADC $17                     ; E9D9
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
    ADC $4E                     ; E9F0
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
    ADC $17                     ; EA07
    AND #$40                    ; EA09
    LSR A                       ; EA0B
    LSR A                       ; EA0C
    LSR A                       ; EA0D
    LSR A                       ; EA0E
    LSR A                       ; EA0F
    STA $0F                     ; EA10
    LDA $04                     ; EA12
    CLC                         ; EA14
    ADC $17                     ; EA15
    AND #$02                    ; EA17
    LSR A                       ; EA19
    CLC                         ; EA1A
    ADC $0F                     ; EA1B
    TAY                         ; EA1D
    LDA $0E                     ; EA1E
    AND LEB18,Y                 ; EA20
LEA23:
    CPY #$00                    ; EA23
    BEQ LEA2D                   ; EA25
    LSR A                       ; EA27
    LSR A                       ; EA28
    DEY                         ; EA29
    JMP LEA23                   ; EA2A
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
    ADC $17                     ; EA67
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
    ADC $17                     ; EA94
    AND #$40                    ; EA96
    LSR A                       ; EA98
    LSR A                       ; EA99
    LSR A                       ; EA9A
    LSR A                       ; EA9B
    LSR A                       ; EA9C
    STA $0E                     ; EA9D
    LDA $02                     ; EA9F
    CLC                         ; EAA1
    ADC $17                     ; EAA2
    AND #$02                    ; EAA4
    LSR A                       ; EAA6
    CLC                         ; EAA7
    ADC $0E                     ; EAA8
    ASL A                       ; EAAA
    ASL A                       ; EAAB
    CLC                         ; EAAC
    ADC $0F                     ; EAAD
    TAY                         ; EAAF
    LDA $0140,X                 ; EAB0
    AND LEB2C,Y                 ; EAB3
    ORA LEB1C,Y                 ; EAB6
    STA $0140,X                 ; EAB9
    LDA $0140,X                 ; EABC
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
    .byte $4C,$A1,$E9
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
    .byte $03,$0C,$30,$C0
LEB1C:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEB2C:
    .incbin "baserom.bin", $31EB2C, $0D2B   ; 0% read by CPU
SetSpriteChrBanks:
    LSR $01                     ; F857
    ROR $00                     ; F859
    LSR $01                     ; F85B
    ROR $00                     ; F85D
    LSR $01                     ; F85F
    ROR $00                     ; F861
    LSR $01                     ; F863
    ROR $00                     ; F865
    LSR $01                     ; F867
    ROR $00                     ; F869
    LSR $01                     ; F86B
    ROR $00                     ; F86D
    LDA Reg2010_Shadow          ; F86F
    AND #$08                    ; F871
    BEQ LF880                   ; F873
    LDA LaunchChrBase           ; F875
    ASL A                       ; F877
    CLC                         ; F878
    ADC #$01                    ; F879
    CLC                         ; F87B
    ADC $00                     ; F87C
    STA $00                     ; F87E
LF880:
    LDA Reg2010_Shadow          ; F880
    AND #$08                    ; F882
    BNE LF894                   ; F884
    .byte $A5,$48,$0A,$18,$69,$01,$0A,$0A,$0A,$18,$65,$00,$85,$00
LF894:
    LDA $B3                     ; F894
    AND #$07                    ; F896
    STA $01                     ; F898
    LDA $B3                     ; F89A
    AND #$F0                    ; F89C
    LSR A                       ; F89E
    LSR A                       ; F89F
    LSR A                       ; F8A0
    LSR A                       ; F8A1
    LSR A                       ; F8A2
    LSR A                       ; F8A3
    TAY                         ; F8A4
LF8A5:
    LDA $00                     ; F8A5
    STA a:ChrBank1000,Y         ; F8A7
    INY                         ; F8AA
    TYA                         ; F8AB
    AND #$03                    ; F8AC
    TAY                         ; F8AE
    INC $00                     ; F8AF
    DEC $01                     ; F8B1
    BNE LF8A5                   ; F8B3
    RTS                         ; F8B5
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$62,$F9,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$04,$E8,$B1
    .byte $00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8
    .byte $9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04
    .byte $E8,$B1,$00,$C8,$9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00
    .byte $C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$BC,$F8,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; F96E
    LDA ($04),Y                 ; F970
    STA $06                     ; F972
    INY                         ; F974
LF975:
    LDX $38                     ; F975
    LDA ($04),Y                 ; F977
    CLC                         ; F979
    ADC $A9                     ; F97A
    STA OAMBuffer,X             ; F97C
    INY                         ; F97F
    LDA ($04),Y                 ; F980
    CLC                         ; F982
    ADC $AB                     ; F983
    STA $0203,X                 ; F985
    INY                         ; F988
    LDA $B3                     ; F989
    AND #$F0                    ; F98B
    CLC                         ; F98D
    ADC ($04),Y                 ; F98E
    STA $0201,X                 ; F990
    INY                         ; F993
    LDA $AE                     ; F994
    AND #$21                    ; F996
    EOR ($04),Y                 ; F998
    STA $0202,X                 ; F99A
    INY                         ; F99D
    LDA $AB                     ; F99E
    SEC                         ; F9A0
    SBC $0203,X                 ; F9A1
    BCS LF9A8                   ; F9A4
    EOR #$FF                    ; F9A6
LF9A8:
    CMP #$80                    ; F9A8
    BCC LF9B1                   ; F9AA
    LDA #$F4                    ; F9AC
    STA OAMBuffer,X             ; F9AE
LF9B1:
    LDA $38                     ; F9B1
    CLC                         ; F9B3
    ADC #$C4                    ; F9B4
    STA $38                     ; F9B6
    DEC $06                     ; F9B8
    BNE LF975                   ; F9BA
    RTS                         ; F9BC
ClrACTFun:
    LDA #$F8                    ; F9BD
    STA OAMBuffer               ; F9BF
    STA $0204                   ; F9C2
    STA $0208                   ; F9C5
    STA $020C                   ; F9C8
    STA $0210                   ; F9CB
    STA $0214                   ; F9CE
    STA $0218                   ; F9D1
    STA $021C                   ; F9D4
    STA $0220                   ; F9D7
    STA $0224                   ; F9DA
    STA $0228                   ; F9DD
    STA $022C                   ; F9E0
    STA $0230                   ; F9E3
    STA $0234                   ; F9E6
    STA $0238                   ; F9E9
    STA $023C                   ; F9EC
    STA $0240                   ; F9EF
    STA $0244                   ; F9F2
    STA $0248                   ; F9F5
    STA $024C                   ; F9F8
    STA $0250                   ; F9FB
    STA $0254                   ; F9FE
    STA $0258                   ; FA01
    STA $025C                   ; FA04
    STA $0260                   ; FA07
    STA $0264                   ; FA0A
    STA $0268                   ; FA0D
    STA $026C                   ; FA10
    STA $0270                   ; FA13
    STA $0274                   ; FA16
    STA $0278                   ; FA19
    STA $027C                   ; FA1C
    STA $0280                   ; FA1F
    STA $0284                   ; FA22
    STA $0288                   ; FA25
    STA $028C                   ; FA28
    STA $0290                   ; FA2B
    STA $0294                   ; FA2E
    STA $0298                   ; FA31
    STA $029C                   ; FA34
    STA $02A0                   ; FA37
    STA $02A4                   ; FA3A
    STA $02A8                   ; FA3D
    STA $02AC                   ; FA40
    STA $02B0                   ; FA43
    STA $02B4                   ; FA46
    STA $02B8                   ; FA49
    STA $02BC                   ; FA4C
    STA $02C0                   ; FA4F
    STA $02C4                   ; FA52
    STA $02C8                   ; FA55
    STA $02CC                   ; FA58
    STA $02D0                   ; FA5B
    STA $02D4                   ; FA5E
    STA $02D8                   ; FA61
    STA $02DC                   ; FA64
    STA $02E0                   ; FA67
    STA $02E4                   ; FA6A
    STA $02E8                   ; FA6D
    STA $02EC                   ; FA70
    STA $02F0                   ; FA73
    STA $02F4                   ; FA76
    STA $02F8                   ; FA79
    STA $02FC                   ; FA7C
    LDA $38                     ; FA7F
    CLC                         ; FA81
    ADC #$4C                    ; FA82
    STA $38                     ; FA84
    RTS                         ; FA86
DrawSpriteByIndex:
    ASL A                       ; FA87
    TAY                         ; FA88
    LDA $9000,Y                 ; FA89
    STA $04                     ; FA8C
    LDA $9001,Y                 ; FA8E
    STA $05                     ; FA91
    BCC LFA9F                   ; FA93
    .byte $B9,$00,$91,$85,$04,$B9,$01,$91,$85,$05
LFA9F:
    JSR DrawSpriteRecord        ; FA9F
    RTS                         ; FAA2
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FAA3
    JSR LoadPaletteBlock1       ; FAA6
    JSR LoadPaletteBlock2       ; FAA9
    JSR LoadPaletteBlock3       ; FAAC
    RTS                         ; FAAF
LoadPaletteBlock0:
    LDY #$00                    ; FAB0
    LDX #$00                    ; FAB2
    JSR CopyPaletteBlock        ; FAB4
    RTS                         ; FAB7
LoadPaletteBlock1:
    LDY #$10                    ; FAB8
    LDX #$04                    ; FABA
    JSR CopyPaletteBlock        ; FABC
    RTS                         ; FABF
LoadPaletteBlock2:
    LDY #$20                    ; FAC0
    LDX #$08                    ; FAC2
    JSR CopyPaletteBlock        ; FAC4
    RTS                         ; FAC7
LoadPaletteBlock3:
    LDY #$30                    ; FAC8
    LDX #$0C                    ; FACA
    JSR CopyPaletteBlock        ; FACC
    RTS                         ; FACF
CopyPaletteBlock:
    LDA ($04),Y                 ; FAD0
    STA $0410,X                 ; FAD2
    INY                         ; FAD5
    LDA ($04),Y                 ; FAD6
    STA $0411,X                 ; FAD8
    INY                         ; FADB
    LDA ($04),Y                 ; FADC
    STA $0412,X                 ; FADE
    INY                         ; FAE1
    LDA ($04),Y                 ; FAE2
    STA $0413,X                 ; FAE4
    INY                         ; FAE7
    LDA ($04),Y                 ; FAE8
    STA $0430,X                 ; FAEA
    INY                         ; FAED
    LDA ($04),Y                 ; FAEE
    STA $0431,X                 ; FAF0
    INY                         ; FAF3
    LDA ($04),Y                 ; FAF4
    STA $0432,X                 ; FAF6
    INY                         ; FAF9
    LDA ($04),Y                 ; FAFA
    STA $0433,X                 ; FAFC
    INY                         ; FAFF
    LDA ($04),Y                 ; FB00
    STA $0450,X                 ; FB02
    INY                         ; FB05
    LDA ($04),Y                 ; FB06
    STA $0451,X                 ; FB08
    INY                         ; FB0B
    LDA ($04),Y                 ; FB0C
    STA $0452,X                 ; FB0E
    INY                         ; FB11
    LDA ($04),Y                 ; FB12
    STA $0453,X                 ; FB14
    INY                         ; FB17
    LDA ($04),Y                 ; FB18
    STA $0470,X                 ; FB1A
    INY                         ; FB1D
    LDA ($04),Y                 ; FB1E
    STA $0471,X                 ; FB20
    INY                         ; FB23
    LDA ($04),Y                 ; FB24
    STA $0472,X                 ; FB26
    INY                         ; FB29
    LDA ($04),Y                 ; FB2A
    STA $0473,X                 ; FB2C
    LDA PaletteBuffer,X         ; FB2F
    STA $0410,X                 ; FB32
    RTS                         ; FB35
ProMain:
    CLD                         ; FB36
    SEI                         ; FB37
    LDX #$FF                    ; FB38
    TXS                         ; FB3A
    LDA #$00                    ; FB3B
    STA PPUCTRL                 ; FB3D
    STA PPUMASK                 ; FB40
    STA PPUSCROLL               ; FB43
    STA PPUSCROLL               ; FB46
    STA VT_TIMER_IRQOFF         ; FB49
    LDX #$02                    ; FB4C
LFB4E:
    BIT PPUSTATUS               ; FB4E
    BPL LFB4E                   ; FB51
LFB53:
    BIT PPUSTATUS               ; FB53
    BMI LFB53                   ; FB56
    DEX                         ; FB58
    BNE LFB4E                   ; FB59
    LDA #$C0                    ; FB5B
    STA JOY2                    ; FB5D
    LDX #$00                    ; FB60
    LDA #$3F                    ; FB62
    STA PPUADDR                 ; FB64
    LDA #$00                    ; FB67
    STA PPUADDR                 ; FB69
LFB6C:
    LDA #$3F                    ; FB6C
    STA PPUDATA                 ; FB6E
    DEX                         ; FB71
    BNE LFB6C                   ; FB72
    LDA #$20                    ; FB74
    STA PPUADDR                 ; FB76
    LDA #$00                    ; FB79
    STA PPUADDR                 ; FB7B
    LDX #$00                    ; FB7E
    LDY #$00                    ; FB80
LFB82:
    LDA #$00                    ; FB82
    STA PPUDATA                 ; FB84
    INY                         ; FB87
    BNE LFB82                   ; FB88
    INX                         ; FB8A
    CPX #$10                    ; FB8B
    BNE LFB82                   ; FB8D
    LDA #$00                    ; FB8F
    LDX #$00                    ; FB91
LFB93:
    STA $00,X                   ; FB93
    STA OAMBuffer,X             ; FB95
    STA VramQueue,X             ; FB98
    STA PaletteBuffer,X         ; FB9B
    STA $0500,X                 ; FB9E
    STA $0600,X                 ; FBA1
    STA $0700,X                 ; FBA4
    INX                         ; FBA7
    BNE LFB93                   ; FBA8
    LDA $01FD                   ; FBAA
    STA Reg2018_Shadow          ; FBAD
    LDA $01FE                   ; FBAF
    STA LaunchChrBase           ; FBB2
    LDA $01FF                   ; FBB4
    STA LaunchSubGame           ; FBB7
    LDA #$00                    ; FBB9
    STA SND_CHN                 ; FBBB
    LDA #$2B                    ; FBBE
    STA NMIFunPtr               ; FBC0
    LDA #$FC                    ; FBC2
    STA $3D                     ; FBC4
    LDA #$B8                    ; FBC6
    STA IRQFunPtr               ; FBC8
    LDA #$FC                    ; FBCA
    STA $3B                     ; FBCC
    LDA #$00                    ; FBCE
    STA IRQEnable               ; FBD0
    LDA #$FF                    ; FBD2
    STA PortC000Val             ; FBD4
    LDA #$80                    ; FBD6
    STA PPUCTRL                 ; FBD8
    LDA #$1E                    ; FBDB
    STA PPUMASK                 ; FBDD
    CLI                         ; FBE0
LFBE1:
    LDA #$80                    ; FBE1
    STA NMIFlag                 ; FBE3
    LDA #$88                    ; FBE5
    STA PPUCTRL_Shadow          ; FBE7
    LDA #$00                    ; FBE9
    STA PPUMASK_Shadow          ; FBEB
    LDA #$FE                    ; FBED
    STA $05CD                   ; FBEF
    JSR ClrACTFun               ; FBF2
    JSR LC127                   ; FBF5
    LDA NMIFlag                 ; FBF8
    AND #$7F                    ; FBFA
    STA NMIFlag                 ; FBFC
    JSR WaitNMI                 ; FBFE
    JMP LFBE1                   ; FC01
NMI:
    PHP                         ; FC04
    PHA                         ; FC05
    TXA                         ; FC06
    PHA                         ; FC07
    TYA                         ; FC08
    PHA                         ; FC09
    JSR JmpNMIFunPtr            ; FC0A
    LDA Addr8000Bank            ; FC0D
    PHA                         ; FC0F
    LDA #$04                    ; FC10
    STA Addr8000Bank            ; FC12
    JSR MapRom8000              ; FC14
    JSR $8CB6                   ; FC17
    PLA                         ; FC1A
    STA Addr8000Bank            ; FC1B
    JSR MapRom8000              ; FC1D
    PLA                         ; FC20
    TAY                         ; FC21
    PLA                         ; FC22
    TAX                         ; FC23
    PLA                         ; FC24
    PLP                         ; FC25
    RTI                         ; FC26
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FC27
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FC2B
    LDA #$00                    ; FC2E
    STA $29                     ; FC30
    STA $2A                     ; FC32
    STA $2B                     ; FC34
    JSR LE484                   ; FC36
    LDA PPUCTRL_Shadow          ; FC39
    AND #$7F                    ; FC3B
    STA PPUCTRL                 ; FC3D
    LDA PPUMASK_Shadow          ; FC40
    AND #$E7                    ; FC42
    STA PPUMASK                 ; FC44
    LDA NMIFlag                 ; FC47
    AND #$80                    ; FC49
    BNE LFC7E                   ; FC4B
    LDA FrameCounter            ; FC4D
    CLC                         ; FC4F
    ADC #$01                    ; FC50
    STA FrameCounter            ; FC52
    LDA $27                     ; FC54
    ADC #$00                    ; FC56
    STA $27                     ; FC58
    LDA $28                     ; FC5A
    ADC #$00                    ; FC5C
    STA $28                     ; FC5E
    JSR WriteChrBanks           ; FC60
    JSR NmiVramBurst            ; FC63
    JSR LE2C4                   ; FC66
    JSR FlushVramQueue          ; FC69
    JSR UploadPalette           ; FC6C
    LDA #$00                    ; FC6F
    STA VT_DMACTRL              ; FC71
    LDA #$00                    ; FC74
    STA OAMADDR                 ; FC76
    LDA #$02                    ; FC79
    STA OAMDMA                  ; FC7B
LFC7E:
    LDA ScrollX                 ; FC7E
    STA PPUSCROLL               ; FC80
    LDA ScrollY                 ; FC83
    STA PPUSCROLL               ; FC85
    LDA Reg4106_Shadow          ; FC88
    STA VT_4106                 ; FC8A
    LDA Reg2010_Shadow          ; FC8D
    STA VT_GFXCTRL1             ; FC8F
    LDA Reg2018_Shadow          ; FC92
    STA VT_CHR_VA18             ; FC94
    LDA PPUCTRL_Shadow          ; FC97
    ORA #$80                    ; FC99
    STA PPUCTRL                 ; FC9B
    LDA PPUMASK_Shadow          ; FC9E
    STA PPUMASK                 ; FCA0
    RTS                         ; FCA3
IRQ:
    PHP                         ; FCA4
    PHA                         ; FCA5
    TXA                         ; FCA6
    PHA                         ; FCA7
    TYA                         ; FCA8
    PHA                         ; FCA9
    JSR JmpIRQFunPtr            ; FCAA
    PLA                         ; FCAD
    TAY                         ; FCAE
    PLA                         ; FCAF
    TAX                         ; FCB0
    PLA                         ; FCB1
    PLP                         ; FCB2
    RTI                         ; FCB3
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FCB4
    .byte $60
    LDY #$0A                    ; FCB8
LFCBA:
    DEY                         ; FCBA
    BNE LFCBA                   ; FCBB
    LDA #$00                    ; FCBD
    STA VT_TIMER_IRQOFF         ; FCBF
    LDA $1C                     ; FCC2
    STA PPUADDR                 ; FCC4
    LDA $1D                     ; FCC7
    STA PPUADDR                 ; FCC9
    LDA $22                     ; FCCC
    STA PPUSCROLL               ; FCCE
    LDA $23                     ; FCD1
    STA PPUSCROLL               ; FCD3
    LDA $20                     ; FCD6
    STA PPUCTRL                 ; FCD8
    LDA $21                     ; FCDB
    STA PPUMASK                 ; FCDD
    RTS                         ; FCE0
    .byte $00,$00,$00,$00,$00,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00,$8D
    .byte $00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9,$00
    .byte $8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02,$20
    .byte $10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$00,$A9,$0E
    .byte $8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9,$E1,$FC,$48,$B9,$E2,$FC,$48
    .byte $B9,$E3,$FC,$48,$B9,$E4,$FC,$48,$B9,$E5,$FC,$48,$B9,$E6,$FC,$48
    .byte $A2,$00,$BD,$55,$FD,$9D,$00,$01,$E8,$8A,$18,$69,$55,$C9,$81,$D0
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$FC,$36,$FB,$A4,$FC
