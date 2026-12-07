; Wake the Baby -- bank $12F, file $25E000-$25FFFF, CPU $E000-$FFFF
; code 2592 bytes, CPU data 28, graphics 0, untouched 5770
.segment "BANK_12F"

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
MapRom8000:
    LDA Addr8000Bank            ; E15E
    STA VT_PRG_8000             ; E160
    RTS                         ; E163
MapRomA000:
    LDA AddrA000Bank            ; E164
    STA VT_PRG_A000             ; E166
    RTS                         ; E169
WriteChrBanks:
    LDA ChrBank0000             ; E16A
    STA VT_CHR_0000             ; E16C
    LDA ChrBank0800             ; E16F
    STA VT_CHR_0800             ; E171
    LDA ChrBank1000             ; E174
    STA VT_CHR_1000             ; E176
    LDA ChrBank1400             ; E179
    STA VT_CHR_1400             ; E17B
    LDA ChrBank1800             ; E17E
    STA VT_CHR_1800             ; E180
    LDA ChrBank1C00             ; E183
    STA VT_CHR_1C00             ; E185
    RTS                         ; E188
BiosKeyFun:
    LDA LaunchSubGame           ; E189
    AND #$80                    ; E18B
    BNE LE1A8                   ; E18D
    JSR ReadPadsTwice           ; E18F
    LDA LaunchSubGame           ; E192
    AND #$40                    ; E194
    BNE LE1A8                   ; E196
    LDA PadHeld                 ; E198
    ORA PadHeld2                ; E19A
    STA PadHeld                 ; E19C
    STA PadHeld2                ; E19E
    LDA PadPressed              ; E1A0
    ORA PadPressed2             ; E1A2
    STA PadPressed              ; E1A4
    STA PadPressed2             ; E1A6
LE1A8:
    LDA LaunchSubGame           ; E1A8
    AND #$80                    ; E1AA
    BEQ LE1BF                   ; E1AC
    .byte $20,$20,$E2,$A5,$49,$29,$40,$D0,$08,$A5,$36,$85,$37,$A5,$34,$85
    .byte $35
LE1BF:
    RTS                         ; E1BF
ReadPadsTwice:
    LDX #$00                    ; E1C0
    JSR ReadPadsRaw             ; E1C2
    LDX #$02                    ; E1C5
    JSR ReadPadsRaw             ; E1C7
    LDA $00                     ; E1CA
    CMP $02                     ; E1CC
    BNE ClearPads               ; E1CE
    LDA $01                     ; E1D0
    CMP $03                     ; E1D2
    BNE ClearPads               ; E1D4
    LDX #$00                    ; E1D6
    JSR UpdatePadEdges          ; E1D8
    INX                         ; E1DB
UpdatePadEdges:
    LDA $00,X                   ; E1DC
    STA $0F                     ; E1DE
    EOR PadHeld,X               ; E1E0
    AND $00,X                   ; E1E2
    STA PadPressed,X            ; E1E4
    LDA $0F                     ; E1E6
    STA PadHeld,X               ; E1E8
    RTS                         ; E1EA
ClearPads:
    LDA #$00                    ; E1EB
    STA PadHeld                 ; E1ED
    STA PadHeld2                ; E1EF
    STA PadPressed              ; E1F1
    STA PadPressed2             ; E1F3
    RTS                         ; E1F5
ReadPadsRaw:
    LDA #$01                    ; E1F6
    STA JOY1                    ; E1F8
    LDA #$00                    ; E1FB
    STA JOY1                    ; E1FD
    LDY #$08                    ; E200
LE202:
    LDA JOY1                    ; E202
    AND #$01                    ; E205
    STA $04                     ; E207
    LSR A                       ; E209
    ORA $04                     ; E20A
    LSR A                       ; E20C
    ROL $00,X                   ; E20D
    LDA JOY2                    ; E20F
    AND #$01                    ; E212
    STA $05                     ; E214
    LSR A                       ; E216
    ORA $05                     ; E217
    LSR A                       ; E219
    ROL $01,X                   ; E21A
    DEY                         ; E21C
    BNE LE202                   ; E21D
    RTS                         ; E21F
    .byte $A2,$00,$20,$6A,$E2,$A2,$02,$20,$6A,$E2,$A5,$00,$C5,$02,$D0,$2F
    .byte $A2,$00,$20,$50,$E2,$A2,$01,$A9,$A0,$8D,$0D,$41,$AD,$0F,$41,$49
    .byte $FF,$85,$0F,$B5,$36,$45,$0F,$25,$0F,$95,$34,$A5,$0F,$95,$36,$60
    .byte $B5,$00,$85,$0F,$55,$36,$35,$00,$95,$34,$A5,$0F,$95,$36,$60,$A9
    .byte $00,$85,$36,$85,$37,$85,$34,$85,$35,$60,$A9,$01,$8D,$16,$40,$A9
    .byte $00,$8D,$16,$40,$A0,$08,$AD,$16,$40,$29,$01,$85,$04,$4A,$05,$04
    .byte $4A,$36,$00,$88,$D0,$F0,$60
LE287:
    RTS                         ; E287
LE288:
    LDA $8B                     ; E288
    AND #$10                    ; E28A
    BEQ LE287                   ; E28C
    .byte $A5,$8B,$29,$EF,$85,$8B,$A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$BA
    .byte $86,$39,$A2,$FF,$9A,$A5,$8D,$8D,$06,$20,$A5,$8C,$8D,$06,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$A2
    .byte $3F,$9A,$A5,$9A,$8D,$06,$20,$A5,$99,$8D,$06,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$A6,$39,$9A,$60
LE35E:
    RTS                         ; E35E
LE35F:
    LDA $8B                     ; E35F
    AND #$20                    ; E361
    BEQ LE35E                   ; E363
    .byte $A5,$8B,$29,$DF,$85,$8B,$A5,$18,$29,$7F,$09,$04,$8D,$00,$20,$BA
    .byte $86,$39,$A2,$1F,$9A,$A5,$8F,$8D,$06,$20,$A5,$8E,$18,$69,$00,$8D
    .byte $06,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D
    .byte $07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$A2,$47,$9A,$68,$8D,$06
    .byte $20,$68,$8D,$06,$20,$68,$8D,$07,$20,$68,$8D,$06,$20,$68,$8D,$06
    .byte $20,$68,$8D,$07,$20,$68,$8D,$06,$20,$68,$8D,$06,$20,$68,$8D,$07
    .byte $20,$68,$8D,$06,$20,$68,$8D,$06,$20,$68,$8D,$07,$20,$68,$8D,$06
    .byte $20,$68,$8D,$06,$20,$68,$8D,$07,$20,$68,$8D,$06,$20,$68,$8D,$06
    .byte $20,$68,$8D,$07,$20,$68,$8D,$06,$20,$68,$8D,$06,$20,$68,$8D,$07
    .byte $20,$68,$8D,$06,$20,$68,$8D,$06,$20,$68,$8D,$07,$20,$A6,$39,$9A
    .byte $60
ClearPaletteBuffer:
    LDA #$0E                    ; E466
    STA $00                     ; E468
    LDA #$00                    ; E46A
    STA $02                     ; E46C
    LDA #$04                    ; E46E
    STA $03                     ; E470
    LDA #$80                    ; E472
    STA $06                     ; E474
    LDA #$00                    ; E476
    STA $07                     ; E478
    JSR FillMemory              ; E47A
    RTS                         ; E47D
    .byte $A9,$00,$85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02
    .byte $88,$D0,$F3,$85,$03,$60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26
    .byte $00,$26,$01,$26,$02,$26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5
    .byte $05,$F0,$04,$90,$15,$B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5
    .byte $04,$85,$06,$A5,$07,$E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02
    .byte $26,$03,$88,$D0,$D2,$60
LE4D4:
    LDX IRQEnable               ; E4D4
    BEQ LE4E0                   ; E4D6
    .byte $A5,$1F,$8D,$01,$41,$8D,$02,$41
LE4E0:
    LDA #$00                    ; E4E0
    STA VT_TIMER_IRQOFF,X       ; E4E2
    RTS                         ; E4E5
DrawSpriteAt:
    PHA                         ; E4E6
    STX $B1                     ; E4E7
    STY $AF                     ; E4E9
    LDA #$00                    ; E4EB
    STA $B4                     ; E4ED
    LDA #$0C                    ; E4EF
    STA $B9                     ; E4F1
    PLA                         ; E4F3
    JSR DrawSpriteByIndex       ; E4F4
    RTS                         ; E4F7
LoadStageNumber:
    STA $52                     ; E4F8
    LDA #$00                    ; E4FA
    STA $55                     ; E4FC
    LDA Addr8000Bank            ; E4FE
    PHA                         ; E500
    JSR LE595                   ; E501
    PLA                         ; E504
    STA Addr8000Bank            ; E505
    JSR MapRom8000              ; E507
    RTS                         ; E50A
    .byte $85,$60,$A5,$91,$85,$62,$A5,$90,$4A,$4A,$4A,$4A,$85,$66,$A5,$93
    .byte $85,$63,$A5,$92,$4A,$4A,$4A,$4A,$85,$67,$A5,$30,$48,$20,$27,$ED
    .byte $68,$85,$30,$20,$5E,$E1,$60,$A5,$30,$48,$20,$76,$F2,$68,$85,$30
    .byte $20,$5E,$E1,$60
LE53F:
    LDA NMIFlag                 ; E53F
    AND #$EF                    ; E541
    STA NMIFlag                 ; E543
    JSR EndFrame                ; E545
    RTS                         ; E548
LE549:
    LDA #$00                    ; E549
    STA IRQEnable               ; E54B
    JSR LE575                   ; E54D
    JSR ClearPaletteBuffer      ; E550
    JSR EndFrame                ; E553
    RTS                         ; E556
    .byte $A5,$18,$09,$20,$85,$18,$60
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E55E
    AND #$DF                    ; E560
    STA PPUCTRL_Shadow          ; E562
    RTS                         ; E564
    .byte $A9,$FE,$8D,$CD,$05,$20,$7B,$E5,$60,$8D,$CD,$05,$20,$7B,$E5,$60
LE575:
    JMP ClrACTFun               ; E575
LE578:
    JMP BiosKeyFun              ; E578
EndFrame:
    JSR RandomNext              ; E57B
    LDA PadPressed              ; E57E
    BEQ LE585                   ; E580
    JSR RandomNext              ; E582
LE585:
    LDA NMIFlag                 ; E585
    AND #$7F                    ; E587
    STA NMIFlag                 ; E589
    JSR WaitNMI                 ; E58B
    LDA NMIFlag                 ; E58E
    ORA #$80                    ; E590
    STA NMIFlag                 ; E592
    RTS                         ; E594
LE595:
    LDA #$00                    ; E595
    STA $8B                     ; E597
    LDA NMIFlag                 ; E599
    ORA #$10                    ; E59B
    STA NMIFlag                 ; E59D
    LDA PPUCTRL_Shadow          ; E59F
    AND #$7F                    ; E5A1
    STA PPUCTRL                 ; E5A3
    LDA PPUMASK_Shadow          ; E5A6
    ORA #$1E                    ; E5A8
    STA PPUMASK_Shadow          ; E5AA
    JSR ClearPaletteBuffer      ; E5AC
    JSR WaitVBlankStart         ; E5AF
    JSR UploadPalette           ; E5B2
    LDA PPUMASK_Shadow          ; E5B5
    STA PPUMASK                 ; E5B7
    LDA Reg4106_Shadow          ; E5BA
    STA VT_4106                 ; E5BC
    LDA $52                     ; E5BF
    ASL A                       ; E5C1
    TAY                         ; E5C2
    LDA LC001,Y                 ; E5C3
    STA $04                     ; E5C6
    LDA LC002,Y                 ; E5C8
    STA $05                     ; E5CB
    BCC LE5D9                   ; E5CD
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LE5D9:
    LDY #$00                    ; E5D9
    LDA ($04),Y                 ; E5DB
    STA $4A                     ; E5DD
    INY                         ; E5DF
    LDA ($04),Y                 ; E5E0
    STA $4B                     ; E5E2
    INY                         ; E5E4
    LDA ($04),Y                 ; E5E5
    STA $57                     ; E5E7
    INY                         ; E5E9
    LDA ($04),Y                 ; E5EA
    STA $56                     ; E5EC
    INY                         ; E5EE
    LDA ($04),Y                 ; E5EF
    STA $4C                     ; E5F1
    INY                         ; E5F3
    LDA ($04),Y                 ; E5F4
    STA $4D                     ; E5F6
    INY                         ; E5F8
    LDA ($04),Y                 ; E5F9
    STA $53                     ; E5FB
    INY                         ; E5FD
    LDA ($04),Y                 ; E5FE
    STA $54                     ; E600
    INY                         ; E602
    LDA ($04),Y                 ; E603
    STA $4E                     ; E605
    INY                         ; E607
    LDA ($04),Y                 ; E608
    STA $4F                     ; E60A
    INY                         ; E60C
    LDA ($04),Y                 ; E60D
    STA $50                     ; E60F
    INY                         ; E611
    LDA ($04),Y                 ; E612
    STA $51                     ; E614
    LDA Reg2010_Shadow          ; E616
    AND #$6D                    ; E618
    ORA #$04                    ; E61A
    ORA $4B                     ; E61C
    STA Reg2010_Shadow          ; E61E
    STA VT_GFXCTRL1             ; E620
    LDA Reg2010_Shadow          ; E623
    AND #$10                    ; E625
    BEQ LE63F                   ; E627
    .byte $A5,$48,$18,$69,$00,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00
    .byte $0A,$18,$65,$4D,$85,$4D
LE63F:
    LDA Reg2010_Shadow          ; E63F
    AND #$10                    ; E641
    BNE LE661                   ; E643
    LDA LaunchChrBase           ; E645
    CLC                         ; E647
    ADC #$00                    ; E648
    ASL A                       ; E64A
    ASL A                       ; E64B
    ASL A                       ; E64C
    ASL A                       ; E64D
    CLC                         ; E64E
    ADC $4C                     ; E64F
    STA $4C                     ; E651
    LDA LaunchChrBase           ; E653
    CLC                         ; E655
    ADC #$00                    ; E656
    ASL A                       ; E658
    ASL A                       ; E659
    ASL A                       ; E65A
    ASL A                       ; E65B
    CLC                         ; E65C
    ADC $4D                     ; E65D
    STA $4D                     ; E65F
LE661:
    LDA $4C                     ; E661
    STA ChrBank0000             ; E663
    LDA $4D                     ; E665
    STA ChrBank0800             ; E667
    JSR WriteChrBanks           ; E669
    LDA Reg2018_Shadow          ; E66C
    AND #$F7                    ; E66E
    ORA $53                     ; E670
    STA Reg2018_Shadow          ; E672
    STA VT_CHR_VA18             ; E674
    JSR DrawStageNametables     ; E677
    LDA $50                     ; E67A
    STA $04                     ; E67C
    LDA $51                     ; E67E
    STA $05                     ; E680
    LDY #$00                    ; E682
    LDX #$00                    ; E684
LE686:
    LDA ($04),Y                 ; E686
    STA PaletteBuffer,X         ; E688
    INY                         ; E68B
    LDA ($04),Y                 ; E68C
    STA $0480,X                 ; E68E
    INY                         ; E691
    INX                         ; E692
    CPX #$10                    ; E693
    BNE LE686                   ; E695
    LDX #$00                    ; E697
LE699:
    LDA ($04),Y                 ; E699
    STA $0420,X                 ; E69B
    INY                         ; E69E
    LDA ($04),Y                 ; E69F
    STA $04A0,X                 ; E6A1
    INY                         ; E6A4
    INX                         ; E6A5
    CPX #$10                    ; E6A6
    BNE LE699                   ; E6A8
    LDX #$00                    ; E6AA
LE6AC:
    LDA ($04),Y                 ; E6AC
    STA $0440,X                 ; E6AE
    INY                         ; E6B1
    LDA ($04),Y                 ; E6B2
    STA $04C0,X                 ; E6B4
    INY                         ; E6B7
    INX                         ; E6B8
    CPX #$10                    ; E6B9
    BNE LE6AC                   ; E6BB
    LDX #$00                    ; E6BD
LE6BF:
    LDA ($04),Y                 ; E6BF
    STA $0460,X                 ; E6C1
    INY                         ; E6C4
    LDA ($04),Y                 ; E6C5
    STA $04E0,X                 ; E6C7
    INY                         ; E6CA
    INX                         ; E6CB
    CPX #$10                    ; E6CC
    BNE LE6BF                   ; E6CE
    LDA PaletteBuffer           ; E6D0
    STA $0408                   ; E6D3
    STA $0410                   ; E6D6
    STA $0418                   ; E6D9
    LDA $55                     ; E6DC
    AND #$03                    ; E6DE
    STA $0F                     ; E6E0
    LDA PPUCTRL_Shadow          ; E6E2
    AND #$FC                    ; E6E4
    ORA $0F                     ; E6E6
    STA PPUCTRL_Shadow          ; E6E8
    LDA $58                     ; E6EA
    STA ScrollY                 ; E6EC
    LDA $59                     ; E6EE
    STA ScrollX                 ; E6F0
    JSR WaitVBlankStart         ; E6F2
    LDA ScrollX                 ; E6F5
    STA PPUSCROLL               ; E6F7
    LDA ScrollY                 ; E6FA
    STA PPUSCROLL               ; E6FC
    LDA Reg2010_Shadow          ; E6FF
    STA VT_GFXCTRL1             ; E701
    LDA PPUCTRL_Shadow          ; E704
    STA PPUCTRL                 ; E706
    LDA PPUMASK_Shadow          ; E709
    STA PPUMASK                 ; E70B
    RTS                         ; E70E
DrawStageNametables:
    LDA $4A                     ; E70F
    AND #$03                    ; E711
    JSR JumpTableA              ; E713
    .word DrawNametablesLayout0 ; E716
    .word DrawNametablesLayout1 ; E718
    .word DrawNametablesLayout2 ; E71A
    .word DrawNametablesLayout3 ; E71C
DrawNametablesLayout0:
    LDA #$00                    ; E71E
    STA $17                     ; E720
    LDA #$00                    ; E722
    STA $00                     ; E724
    LDA #$20                    ; E726
    STA $01                     ; E728
    JSR DrawNametable           ; E72A
    RTS                         ; E72D
DrawNametablesLayout1:
    LDA #$00                    ; E72E
    STA $17                     ; E730
    LDA #$00                    ; E732
    STA $00                     ; E734
    LDA #$20                    ; E736
    STA $01                     ; E738
    JSR DrawNametable           ; E73A
    LDA #$01                    ; E73D
    STA $17                     ; E73F
    LDA #$00                    ; E741
    STA $00                     ; E743
    LDA #$2C                    ; E745
    STA $01                     ; E747
    JSR DrawNametable           ; E749
    RTS                         ; E74C
DrawNametablesLayout2:
    LDA #$00                    ; E74D
    STA $17                     ; E74F
    LDA #$00                    ; E751
    STA $00                     ; E753
    LDA #$20                    ; E755
    STA $01                     ; E757
    JSR DrawNametable           ; E759
    LDA #$01                    ; E75C
    STA $17                     ; E75E
    LDA #$00                    ; E760
    STA $00                     ; E762
    LDA #$2C                    ; E764
    STA $01                     ; E766
    JSR DrawNametable           ; E768
    RTS                         ; E76B
DrawNametablesLayout3:
    LDA #$00                    ; E76C
    STA $17                     ; E76E
    LDA #$00                    ; E770
    STA $00                     ; E772
    LDA #$20                    ; E774
    STA $01                     ; E776
    JSR DrawNametable           ; E778
    RTS                         ; E77B
DrawNametable:
    LDA $4E                     ; E77C
    CLC                         ; E77E
    ADC $17                     ; E77F
    STA $06                     ; E781
    LDA $4F                     ; E783
    ADC #$00                    ; E785
    STA $07                     ; E787
    LSR $06                     ; E789
    ROR $07                     ; E78B
    LSR $06                     ; E78D
    ROR $07                     ; E78F
    LSR $06                     ; E791
    ROR $07                     ; E793
    LDA #$03                    ; E795
    CLC                         ; E797
    ADC $06                     ; E798
    STA $02                     ; E79A
    LDA #$00                    ; E79C
    CLC                         ; E79E
    ADC $07                     ; E79F
    STA $03                     ; E7A1
    LDA $02                     ; E7A3
    STA Addr8000Bank            ; E7A5
    JSR MapRom8000              ; E7A7
    LDA $4E                     ; E7AA
    CLC                         ; E7AC
    ADC $17                     ; E7AD
    AND #$07                    ; E7AF
    STA $07                     ; E7B1
    LDA $4F                     ; E7B3
    ADC #$00                    ; E7B5
    STA $06                     ; E7B7
    ASL $07                     ; E7B9
    ASL $07                     ; E7BB
    LDA $07                     ; E7BD
    CLC                         ; E7BF
    ADC #$80                    ; E7C0
    STA $05                     ; E7C2
    LDA $06                     ; E7C4
    STA $04                     ; E7C6
    LDA #$00                    ; E7C8
    STA $06                     ; E7CA
    LDA #$04                    ; E7CC
    STA $07                     ; E7CE
    LDA $00                     ; E7D0
    STA $8C                     ; E7D2
    LDA $01                     ; E7D4
    STA $8D                     ; E7D6
LE7D8:
    LDY #$00                    ; E7D8
LE7DA:
    LDX #$00                    ; E7DA
LE7DC:
    LDA ($04),Y                 ; E7DC
    STA $0100,X                 ; E7DE
    INY                         ; E7E1
    INX                         ; E7E2
    CPX #$40                    ; E7E3
    BNE LE7DC                   ; E7E5
    JSR WaitVBlankStart         ; E7E7
    JSR LE833                   ; E7EA
    LDA $8C                     ; E7ED
    CLC                         ; E7EF
    ADC #$40                    ; E7F0
    STA $8C                     ; E7F2
    LDA $8D                     ; E7F4
    ADC #$00                    ; E7F6
    STA $8D                     ; E7F8
    CPY #$00                    ; E7FA
    BNE LE7DA                   ; E7FC
    INC $05                     ; E7FE
    DEC $07                     ; E800
    LDA $07                     ; E802
    BNE LE7D8                   ; E804
    LDA $04                     ; E806
    SEC                         ; E808
    SBC #$40                    ; E809
    STA $04                     ; E80B
    LDA $05                     ; E80D
    SBC #$00                    ; E80F
    STA $05                     ; E811
    LDA $01                     ; E813
    AND #$04                    ; E815
    STA $00                     ; E817
    LDA $01                     ; E819
    AND #$08                    ; E81B
    LSR A                       ; E81D
    ORA $00                     ; E81E
    ASL A                       ; E820
    ASL A                       ; E821
    ASL A                       ; E822
    ASL A                       ; E823
    TAX                         ; E824
    LDY #$00                    ; E825
LE827:
    LDA ($04),Y                 ; E827
    STA $0160,X                 ; E829
    INX                         ; E82C
    INY                         ; E82D
    CPY #$40                    ; E82E
    BNE LE827                   ; E830
    RTS                         ; E832
LE833:
    LDA PPUCTRL_Shadow          ; E833
    AND #$7F                    ; E835
    AND #$FB                    ; E837
    STA PPUCTRL                 ; E839
    TSX                         ; E83C
    STX $39                     ; E83D
    LDX #$FF                    ; E83F
    TXS                         ; E841
    LDA $8D                     ; E842
    STA PPUADDR                 ; E844
    LDA $8C                     ; E847
    STA PPUADDR                 ; E849
    PLA                         ; E84C
    STA PPUDATA                 ; E84D
    PLA                         ; E850
    STA PPUDATA                 ; E851
    PLA                         ; E854
    STA PPUDATA                 ; E855
    PLA                         ; E858
    STA PPUDATA                 ; E859
    PLA                         ; E85C
    STA PPUDATA                 ; E85D
    PLA                         ; E860
    STA PPUDATA                 ; E861
    PLA                         ; E864
    STA PPUDATA                 ; E865
    PLA                         ; E868
    STA PPUDATA                 ; E869
    PLA                         ; E86C
    STA PPUDATA                 ; E86D
    PLA                         ; E870
    STA PPUDATA                 ; E871
    PLA                         ; E874
    STA PPUDATA                 ; E875
    PLA                         ; E878
    STA PPUDATA                 ; E879
    PLA                         ; E87C
    STA PPUDATA                 ; E87D
    PLA                         ; E880
    STA PPUDATA                 ; E881
    PLA                         ; E884
    STA PPUDATA                 ; E885
    PLA                         ; E888
    STA PPUDATA                 ; E889
    PLA                         ; E88C
    STA PPUDATA                 ; E88D
    PLA                         ; E890
    STA PPUDATA                 ; E891
    PLA                         ; E894
    STA PPUDATA                 ; E895
    PLA                         ; E898
    STA PPUDATA                 ; E899
    PLA                         ; E89C
    STA PPUDATA                 ; E89D
    PLA                         ; E8A0
    STA PPUDATA                 ; E8A1
    PLA                         ; E8A4
    STA PPUDATA                 ; E8A5
    PLA                         ; E8A8
    STA PPUDATA                 ; E8A9
    PLA                         ; E8AC
    STA PPUDATA                 ; E8AD
    PLA                         ; E8B0
    STA PPUDATA                 ; E8B1
    PLA                         ; E8B4
    STA PPUDATA                 ; E8B5
    PLA                         ; E8B8
    STA PPUDATA                 ; E8B9
    PLA                         ; E8BC
    STA PPUDATA                 ; E8BD
    PLA                         ; E8C0
    STA PPUDATA                 ; E8C1
    PLA                         ; E8C4
    STA PPUDATA                 ; E8C5
    PLA                         ; E8C8
    STA PPUDATA                 ; E8C9
    PLA                         ; E8CC
    STA PPUDATA                 ; E8CD
    PLA                         ; E8D0
    STA PPUDATA                 ; E8D1
    PLA                         ; E8D4
    STA PPUDATA                 ; E8D5
    PLA                         ; E8D8
    STA PPUDATA                 ; E8D9
    PLA                         ; E8DC
    STA PPUDATA                 ; E8DD
    PLA                         ; E8E0
    STA PPUDATA                 ; E8E1
    PLA                         ; E8E4
    STA PPUDATA                 ; E8E5
    PLA                         ; E8E8
    STA PPUDATA                 ; E8E9
    PLA                         ; E8EC
    STA PPUDATA                 ; E8ED
    PLA                         ; E8F0
    STA PPUDATA                 ; E8F1
    PLA                         ; E8F4
    STA PPUDATA                 ; E8F5
    PLA                         ; E8F8
    STA PPUDATA                 ; E8F9
    PLA                         ; E8FC
    STA PPUDATA                 ; E8FD
    PLA                         ; E900
    STA PPUDATA                 ; E901
    PLA                         ; E904
    STA PPUDATA                 ; E905
    PLA                         ; E908
    STA PPUDATA                 ; E909
    PLA                         ; E90C
    STA PPUDATA                 ; E90D
    PLA                         ; E910
    STA PPUDATA                 ; E911
    PLA                         ; E914
    STA PPUDATA                 ; E915
    PLA                         ; E918
    STA PPUDATA                 ; E919
    PLA                         ; E91C
    STA PPUDATA                 ; E91D
    PLA                         ; E920
    STA PPUDATA                 ; E921
    PLA                         ; E924
    STA PPUDATA                 ; E925
    PLA                         ; E928
    STA PPUDATA                 ; E929
    PLA                         ; E92C
    STA PPUDATA                 ; E92D
    PLA                         ; E930
    STA PPUDATA                 ; E931
    PLA                         ; E934
    STA PPUDATA                 ; E935
    PLA                         ; E938
    STA PPUDATA                 ; E939
    PLA                         ; E93C
    STA PPUDATA                 ; E93D
    PLA                         ; E940
    STA PPUDATA                 ; E941
    PLA                         ; E944
    STA PPUDATA                 ; E945
    PLA                         ; E948
    STA PPUDATA                 ; E949
    LDX $39                     ; E94C
    TXS                         ; E94E
    RTS                         ; E94F
QueueScreenBlock:
    TYA                         ; E950
    PHA                         ; E951
    TXA                         ; E952
    PHA                         ; E953
    LDA Addr8000Bank            ; E954
    PHA                         ; E956
    LDA $05                     ; E957
    LSR A                       ; E959
    LSR A                       ; E95A
    CLC                         ; E95B
    ADC $4E                     ; E95C
    LSR A                       ; E95E
    LSR A                       ; E95F
    LSR A                       ; E960
    CLC                         ; E961
    ADC #$03                    ; E962
    STA Addr8000Bank            ; E964
    JSR MapRom8000              ; E966
    LDA $05                     ; E969
    AND #$03                    ; E96B
    STA $01                     ; E96D
    LDA $05                     ; E96F
    LSR A                       ; E971
    LSR A                       ; E972
    CLC                         ; E973
    ADC $4E                     ; E974
    AND #$07                    ; E976
    ASL A                       ; E978
    ASL A                       ; E979
    CLC                         ; E97A
    ADC $01                     ; E97B
    CLC                         ; E97D
    ADC #$80                    ; E97E
    STA $05                     ; E980
    LDA $03                     ; E982
    CLC                         ; E984
    AND #$0F                    ; E985
    ADC #$20                    ; E987
    STA $03                     ; E989
    LDX #$00                    ; E98B
LE98D:
    LDY #$00                    ; E98D
    TXA                         ; E98F
    PHA                         ; E990
    LDX VramQueueWrite          ; E991
    LDA $03                     ; E993
    STA VramQueue,X             ; E995
    INX                         ; E998
    LDA $02                     ; E999
    STA VramQueue,X             ; E99B
    INX                         ; E99E
    LDA $06                     ; E99F
    SEC                         ; E9A1
    SBC #$01                    ; E9A2
    ORA #$40                    ; E9A4
    STA VramQueue,X             ; E9A6
    INX                         ; E9A9
LE9AA:
    LDA ($04),Y                 ; E9AA
    STA VramQueue,X             ; E9AC
    INX                         ; E9AF
    INY                         ; E9B0
    CPY $06                     ; E9B1
    BNE LE9AA                   ; E9B3
    STX VramQueueWrite          ; E9B5
    PLA                         ; E9B7
    TAX                         ; E9B8
    LDA $04                     ; E9B9
    CLC                         ; E9BB
    ADC #$20                    ; E9BC
    STA $04                     ; E9BE
    LDA $05                     ; E9C0
    ADC #$00                    ; E9C2
    STA $05                     ; E9C4
    LDA $02                     ; E9C6
    CLC                         ; E9C8
    ADC #$20                    ; E9C9
    STA $02                     ; E9CB
    LDA $03                     ; E9CD
    ADC #$00                    ; E9CF
    STA $03                     ; E9D1
    INX                         ; E9D3
    CPX $07                     ; E9D4
    BNE LE98D                   ; E9D6
    PLA                         ; E9D8
    STA Addr8000Bank            ; E9D9
    JSR MapRom8000              ; E9DB
    PLA                         ; E9DE
    TAX                         ; E9DF
    PLA                         ; E9E0
    TAY                         ; E9E1
    RTS                         ; E9E2
    .incbin "baserom.bin", $25E9E3, $106E   ; 0% read by CPU
SetSpriteChrBanks:
    LSR $01                     ; FA51
    ROR $00                     ; FA53
    LSR $01                     ; FA55
    ROR $00                     ; FA57
    LSR $01                     ; FA59
    ROR $00                     ; FA5B
    LSR $01                     ; FA5D
    ROR $00                     ; FA5F
    LSR $01                     ; FA61
    ROR $00                     ; FA63
    LSR $01                     ; FA65
    ROR $00                     ; FA67
    LDA Reg2010_Shadow          ; FA69
    AND #$08                    ; FA6B
    BEQ LFA7A                   ; FA6D
    LDA LaunchChrBase           ; FA6F
    ASL A                       ; FA71
    CLC                         ; FA72
    ADC #$01                    ; FA73
    CLC                         ; FA75
    ADC $00                     ; FA76
    STA $00                     ; FA78
LFA7A:
    LDA Reg2010_Shadow          ; FA7A
    AND #$08                    ; FA7C
    BNE LFA8E                   ; FA7E
    .byte $A5,$48,$0A,$18,$69,$01,$0A,$0A,$0A,$18,$65,$00,$85,$00
LFA8E:
    LDA $B9                     ; FA8E
    AND #$07                    ; FA90
    STA $01                     ; FA92
    LDA $B9                     ; FA94
    AND #$F0                    ; FA96
    LSR A                       ; FA98
    LSR A                       ; FA99
    LSR A                       ; FA9A
    LSR A                       ; FA9B
    LSR A                       ; FA9C
    LSR A                       ; FA9D
    TAY                         ; FA9E
LFA9F:
    LDA $00                     ; FA9F
    STA a:ChrBank1000,Y         ; FAA1
    INY                         ; FAA4
    TYA                         ; FAA5
    AND #$03                    ; FAA6
    TAY                         ; FAA8
    INC $00                     ; FAA9
    DEC $01                     ; FAAB
    BNE LFA9F                   ; FAAD
    RTS                         ; FAAF
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$5C,$FB,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$04,$E8,$B1
    .byte $00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8
    .byte $9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04
    .byte $E8,$B1,$00,$C8,$9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00
    .byte $C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$B6,$FA,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; FB68
    LDA ($04),Y                 ; FB6A
    STA $06                     ; FB6C
    INY                         ; FB6E
LFB6F:
    LDX $38                     ; FB6F
    LDA ($04),Y                 ; FB71
    CLC                         ; FB73
    ADC $AF                     ; FB74
    STA OAMBuffer,X             ; FB76
    INY                         ; FB79
    LDA ($04),Y                 ; FB7A
    CLC                         ; FB7C
    ADC $B1                     ; FB7D
    STA $0203,X                 ; FB7F
    INY                         ; FB82
    LDA $B9                     ; FB83
    AND #$F0                    ; FB85
    CLC                         ; FB87
    ADC ($04),Y                 ; FB88
    STA $0201,X                 ; FB8A
    INY                         ; FB8D
    LDA $B4                     ; FB8E
    AND #$21                    ; FB90
    EOR ($04),Y                 ; FB92
    STA $0202,X                 ; FB94
    INY                         ; FB97
    LDA $B1                     ; FB98
    SEC                         ; FB9A
    SBC $0203,X                 ; FB9B
    BCS LFBA2                   ; FB9E
    EOR #$FF                    ; FBA0
LFBA2:
    CMP #$80                    ; FBA2
    BCC LFBAB                   ; FBA4
    LDA #$F4                    ; FBA6
    STA OAMBuffer,X             ; FBA8
LFBAB:
    LDA $38                     ; FBAB
    CLC                         ; FBAD
    ADC #$C4                    ; FBAE
    STA $38                     ; FBB0
    DEC $06                     ; FBB2
    BNE LFB6F                   ; FBB4
    RTS                         ; FBB6
ClrACTFun:
    LDA #$F8                    ; FBB7
    STA OAMBuffer               ; FBB9
    STA $0204                   ; FBBC
    STA $0208                   ; FBBF
    STA $020C                   ; FBC2
    STA $0210                   ; FBC5
    STA $0214                   ; FBC8
    STA $0218                   ; FBCB
    STA $021C                   ; FBCE
    STA $0220                   ; FBD1
    STA $0224                   ; FBD4
    STA $0228                   ; FBD7
    STA $022C                   ; FBDA
    STA $0230                   ; FBDD
    STA $0234                   ; FBE0
    STA $0238                   ; FBE3
    STA $023C                   ; FBE6
    STA $0240                   ; FBE9
    STA $0244                   ; FBEC
    STA $0248                   ; FBEF
    STA $024C                   ; FBF2
    STA $0250                   ; FBF5
    STA $0254                   ; FBF8
    STA $0258                   ; FBFB
    STA $025C                   ; FBFE
    STA $0260                   ; FC01
    STA $0264                   ; FC04
    STA $0268                   ; FC07
    STA $026C                   ; FC0A
    STA $0270                   ; FC0D
    STA $0274                   ; FC10
    STA $0278                   ; FC13
    STA $027C                   ; FC16
    STA $0280                   ; FC19
    STA $0284                   ; FC1C
    STA $0288                   ; FC1F
    STA $028C                   ; FC22
    STA $0290                   ; FC25
    STA $0294                   ; FC28
    STA $0298                   ; FC2B
    STA $029C                   ; FC2E
    STA $02A0                   ; FC31
    STA $02A4                   ; FC34
    STA $02A8                   ; FC37
    STA $02AC                   ; FC3A
    STA $02B0                   ; FC3D
    STA $02B4                   ; FC40
    STA $02B8                   ; FC43
    STA $02BC                   ; FC46
    STA $02C0                   ; FC49
    STA $02C4                   ; FC4C
    STA $02C8                   ; FC4F
    STA $02CC                   ; FC52
    STA $02D0                   ; FC55
    STA $02D4                   ; FC58
    STA $02D8                   ; FC5B
    STA $02DC                   ; FC5E
    STA $02E0                   ; FC61
    STA $02E4                   ; FC64
    STA $02E8                   ; FC67
    STA $02EC                   ; FC6A
    STA $02F0                   ; FC6D
    STA $02F4                   ; FC70
    STA $02F8                   ; FC73
    STA $02FC                   ; FC76
    LDA $38                     ; FC79
    CLC                         ; FC7B
    ADC #$4C                    ; FC7C
    STA $38                     ; FC7E
    RTS                         ; FC80
DrawSpriteByIndex:
    ASL A                       ; FC81
    TAY                         ; FC82
    LDA $8001,Y                 ; FC83
    STA $04                     ; FC86
    LDA $8002,Y                 ; FC88
    STA $05                     ; FC8B
    BCC LFC99                   ; FC8D
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LFC99:
    JSR DrawSpriteRecord        ; FC99
    RTS                         ; FC9C
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FC9D
    JSR LoadPaletteBlock1       ; FCA0
    JSR LoadPaletteBlock2       ; FCA3
    JSR LoadPaletteBlock3       ; FCA6
    RTS                         ; FCA9
LoadPaletteBlock0:
    LDY #$00                    ; FCAA
    LDX #$00                    ; FCAC
    JSR CopyPaletteBlock        ; FCAE
    RTS                         ; FCB1
LoadPaletteBlock1:
    LDY #$10                    ; FCB2
    LDX #$04                    ; FCB4
    JSR CopyPaletteBlock        ; FCB6
    RTS                         ; FCB9
LoadPaletteBlock2:
    LDY #$20                    ; FCBA
    LDX #$08                    ; FCBC
    JSR CopyPaletteBlock        ; FCBE
    RTS                         ; FCC1
LoadPaletteBlock3:
    LDY #$30                    ; FCC2
    LDX #$0C                    ; FCC4
    JSR CopyPaletteBlock        ; FCC6
    RTS                         ; FCC9
CopyPaletteBlock:
    LDA ($04),Y                 ; FCCA
    STA $0410,X                 ; FCCC
    INY                         ; FCCF
    LDA ($04),Y                 ; FCD0
    STA $0411,X                 ; FCD2
    INY                         ; FCD5
    LDA ($04),Y                 ; FCD6
    STA $0412,X                 ; FCD8
    INY                         ; FCDB
    LDA ($04),Y                 ; FCDC
    STA $0413,X                 ; FCDE
    INY                         ; FCE1
    LDA ($04),Y                 ; FCE2
    STA $0430,X                 ; FCE4
    INY                         ; FCE7
    LDA ($04),Y                 ; FCE8
    STA $0431,X                 ; FCEA
    INY                         ; FCED
    LDA ($04),Y                 ; FCEE
    STA $0432,X                 ; FCF0
    INY                         ; FCF3
    LDA ($04),Y                 ; FCF4
    STA $0433,X                 ; FCF6
    INY                         ; FCF9
    LDA ($04),Y                 ; FCFA
    STA $0450,X                 ; FCFC
    INY                         ; FCFF
    LDA ($04),Y                 ; FD00
    STA $0451,X                 ; FD02
    INY                         ; FD05
    LDA ($04),Y                 ; FD06
    STA $0452,X                 ; FD08
    INY                         ; FD0B
    LDA ($04),Y                 ; FD0C
    STA $0453,X                 ; FD0E
    INY                         ; FD11
    LDA ($04),Y                 ; FD12
    STA $0470,X                 ; FD14
    INY                         ; FD17
    LDA ($04),Y                 ; FD18
    STA $0471,X                 ; FD1A
    INY                         ; FD1D
    LDA ($04),Y                 ; FD1E
    STA $0472,X                 ; FD20
    INY                         ; FD23
    LDA ($04),Y                 ; FD24
    STA $0473,X                 ; FD26
    LDA PaletteBuffer,X         ; FD29
    STA $0410,X                 ; FD2C
    RTS                         ; FD2F
ProMain:
    CLD                         ; FD30
    SEI                         ; FD31
    LDX #$FF                    ; FD32
    TXS                         ; FD34
    LDA #$00                    ; FD35
    STA PPUCTRL                 ; FD37
    STA PPUMASK                 ; FD3A
    STA PPUSCROLL               ; FD3D
    STA PPUSCROLL               ; FD40
    STA VT_TIMER_IRQOFF         ; FD43
    LDX #$02                    ; FD46
LFD48:
    BIT PPUSTATUS               ; FD48
    BPL LFD48                   ; FD4B
LFD4D:
    BIT PPUSTATUS               ; FD4D
    BMI LFD4D                   ; FD50
    DEX                         ; FD52
    BNE LFD48                   ; FD53
    LDA #$C0                    ; FD55
    STA JOY2                    ; FD57
    LDX #$00                    ; FD5A
    LDA #$3F                    ; FD5C
    STA PPUADDR                 ; FD5E
    LDA #$00                    ; FD61
    STA PPUADDR                 ; FD63
LFD66:
    LDA #$3F                    ; FD66
    STA PPUDATA                 ; FD68
    DEX                         ; FD6B
    BNE LFD66                   ; FD6C
    LDA #$20                    ; FD6E
    STA PPUADDR                 ; FD70
    LDA #$00                    ; FD73
    STA PPUADDR                 ; FD75
    LDX #$00                    ; FD78
    LDY #$00                    ; FD7A
LFD7C:
    LDA #$00                    ; FD7C
    STA PPUDATA                 ; FD7E
    INY                         ; FD81
    BNE LFD7C                   ; FD82
    INX                         ; FD84
    CPX #$10                    ; FD85
    BNE LFD7C                   ; FD87
    LDA #$00                    ; FD89
    LDX #$00                    ; FD8B
LFD8D:
    STA $00,X                   ; FD8D
    STA OAMBuffer,X             ; FD8F
    STA VramQueue,X             ; FD92
    STA PaletteBuffer,X         ; FD95
    STA $0500,X                 ; FD98
    STA $0600,X                 ; FD9B
    STA $0700,X                 ; FD9E
    INX                         ; FDA1
    BNE LFD8D                   ; FDA2
    LDA $01FD                   ; FDA4
    STA Reg2018_Shadow          ; FDA7
    LDA $01FE                   ; FDA9
    STA LaunchChrBase           ; FDAC
    LDA $01FF                   ; FDAE
    STA LaunchSubGame           ; FDB1
    LDA #$00                    ; FDB3
    STA SND_CHN                 ; FDB5
    LDA #$28                    ; FDB8
    STA NMIFunPtr               ; FDBA
    LDA #$FE                    ; FDBC
    STA $3D                     ; FDBE
    LDA #$BB                    ; FDC0
    STA IRQFunPtr               ; FDC2
    LDA #$FE                    ; FDC4
    STA $3B                     ; FDC6
    LDA #$00                    ; FDC8
    STA IRQEnable               ; FDCA
    LDA #$FF                    ; FDCC
    STA PortC000Val             ; FDCE
    LDA #$80                    ; FDD0
    STA PPUCTRL                 ; FDD2
    LDA #$1E                    ; FDD5
    STA PPUMASK                 ; FDD7
    CLI                         ; FDDA
LFDDB:
    LDA #$80                    ; FDDB
    STA NMIFlag                 ; FDDD
    LDA #$88                    ; FDDF
    STA PPUCTRL_Shadow          ; FDE1
    LDA #$00                    ; FDE3
    STA PPUMASK_Shadow          ; FDE5
    LDA #$FE                    ; FDE7
    STA $05CD                   ; FDE9
    JSR ClrACTFun               ; FDEC
    JSR LE578                   ; FDEF
    JSR LC127                   ; FDF2
    LDA NMIFlag                 ; FDF5
    AND #$7F                    ; FDF7
    STA NMIFlag                 ; FDF9
    JSR WaitNMI                 ; FDFB
    JMP LFDDB                   ; FDFE
NMI:
    PHP                         ; FE01
    PHA                         ; FE02
    TXA                         ; FE03
    PHA                         ; FE04
    TYA                         ; FE05
    PHA                         ; FE06
    JSR JmpNMIFunPtr            ; FE07
    LDA Addr8000Bank            ; FE0A
    PHA                         ; FE0C
    LDA #$04                    ; FE0D
    STA Addr8000Bank            ; FE0F
    JSR MapRom8000              ; FE11
    JSR $9662                   ; FE14
    PLA                         ; FE17
    STA Addr8000Bank            ; FE18
    JSR MapRom8000              ; FE1A
    PLA                         ; FE1D
    TAY                         ; FE1E
    PLA                         ; FE1F
    TAX                         ; FE20
    PLA                         ; FE21
    PLP                         ; FE22
    RTI                         ; FE23
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE24
    .byte $60
    LDA PPUSTATUS               ; FE28
    LDA #$00                    ; FE2B
    STA $29                     ; FE2D
    STA $2A                     ; FE2F
    STA $2B                     ; FE31
    JSR LE4D4                   ; FE33
    LDA Reg4106_Shadow          ; FE36
    STA VT_4106                 ; FE38
    LDA PPUCTRL_Shadow          ; FE3B
    AND #$7F                    ; FE3D
    STA PPUCTRL                 ; FE3F
    LDA PPUMASK_Shadow          ; FE42
    AND #$E7                    ; FE44
    STA PPUMASK                 ; FE46
    LDA NMIFlag                 ; FE49
    AND #$80                    ; FE4B
    BNE LFE86                   ; FE4D
    LDA FrameCounter            ; FE4F
    CLC                         ; FE51
    ADC #$01                    ; FE52
    STA FrameCounter            ; FE54
    LDA $27                     ; FE56
    ADC #$00                    ; FE58
    STA $27                     ; FE5A
    LDA $28                     ; FE5C
    ADC #$00                    ; FE5E
    STA $28                     ; FE60
    JSR WriteChrBanks           ; FE62
    JSR LE288                   ; FE65
    JSR LE35F                   ; FE68
    JSR FlushVramQueue          ; FE6B
    LDA NMIFlag                 ; FE6E
    AND #$10                    ; FE70
    BNE LFE77                   ; FE72
    JSR UploadPalette           ; FE74
LFE77:
    LDA #$00                    ; FE77
    STA VT_DMACTRL              ; FE79
    LDA #$00                    ; FE7C
    STA OAMADDR                 ; FE7E
    LDA #$02                    ; FE81
    STA OAMDMA                  ; FE83
LFE86:
    LDA ScrollX                 ; FE86
    STA PPUSCROLL               ; FE88
    LDA ScrollY                 ; FE8B
    STA PPUSCROLL               ; FE8D
    LDA Reg2010_Shadow          ; FE90
    STA VT_GFXCTRL1             ; FE92
    LDA Reg2018_Shadow          ; FE95
    STA VT_CHR_VA18             ; FE97
    LDA PPUCTRL_Shadow          ; FE9A
    ORA #$80                    ; FE9C
    STA PPUCTRL                 ; FE9E
    LDA PPUMASK_Shadow          ; FEA1
    STA PPUMASK                 ; FEA3
    RTS                         ; FEA6
IRQ:
    PHP                         ; FEA7
    PHA                         ; FEA8
    TXA                         ; FEA9
    PHA                         ; FEAA
    TYA                         ; FEAB
    PHA                         ; FEAC
    JSR JmpIRQFunPtr            ; FEAD
    PLA                         ; FEB0
    TAY                         ; FEB1
    PLA                         ; FEB2
    TAX                         ; FEB3
    PLA                         ; FEB4
    PLP                         ; FEB5
    RTI                         ; FEB6
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FEB7
    .byte $60
    LDY #$0A                    ; FEBB
LFEBD:
    DEY                         ; FEBD
    BNE LFEBD                   ; FEBE
    LDA #$00                    ; FEC0
    STA VT_TIMER_IRQOFF         ; FEC2
    LDA $1C                     ; FEC5
    STA PPUADDR                 ; FEC7
    LDA $1D                     ; FECA
    STA PPUADDR                 ; FECC
    LDA $22                     ; FECF
    STA PPUSCROLL               ; FED1
    LDA $23                     ; FED4
    STA PPUSCROLL               ; FED6
    LDA $20                     ; FED9
    STA PPUCTRL                 ; FEDB
    LDA $21                     ; FEDE
    STA PPUMASK                 ; FEE0
    RTS                         ; FEE3
    .byte $00,$00,$00,$00,$00,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00,$8D
    .byte $00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9,$00
    .byte $8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02,$20
    .byte $10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$00,$A9,$0E
    .byte $8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9,$E4,$FE,$48,$B9,$E5,$FE,$48
    .byte $B9,$E6,$FE,$48,$B9,$E7,$FE,$48,$B9,$E8,$FE,$48,$B9,$E9,$FE,$48
    .byte $A2,$00,$BD,$58,$FF,$9D,$00,$01,$E8,$8A,$18,$69,$58,$C9,$84,$D0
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
    .byte $00,$00,$00,$00,$00,$00,$01,$FE,$30,$FD,$A7,$FE
