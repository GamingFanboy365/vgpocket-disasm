; Fungi -- bank $02F, file $05E000-$05FFFF, CPU $E000-$FFFF
; code 2674 bytes, CPU data 54, graphics 32, untouched 5634
.segment "BANK_02F"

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
    LDA LaunchSubGame           ; E1B5
    AND #$80                    ; E1B7
    BNE LE1D4                   ; E1B9
    JSR ReadPadsTwice           ; E1BB
    LDA LaunchSubGame           ; E1BE
    AND #$40                    ; E1C0
    BNE LE1D4                   ; E1C2
    LDA PadHeld                 ; E1C4
    ORA PadHeld2                ; E1C6
    STA PadHeld                 ; E1C8
    STA PadHeld2                ; E1CA
    LDA PadPressed              ; E1CC
    ORA PadPressed2             ; E1CE
    STA PadPressed              ; E1D0
    STA PadPressed2             ; E1D2
LE1D4:
    LDA LaunchSubGame           ; E1D4
    AND #$80                    ; E1D6
    BEQ LE1EB                   ; E1D8
    .byte $20,$4C,$E2,$A5,$49,$29,$40,$D0,$08,$A5,$36,$85,$37,$A5,$34,$85
    .byte $35
LE1EB:
    RTS                         ; E1EB
ReadPadsTwice:
    LDX #$00                    ; E1EC
    JSR ReadPadsRaw             ; E1EE
    LDX #$02                    ; E1F1
    JSR ReadPadsRaw             ; E1F3
    LDA $00                     ; E1F6
    CMP $02                     ; E1F8
    BNE ClearPads               ; E1FA
    LDA $01                     ; E1FC
    CMP $03                     ; E1FE
    BNE ClearPads               ; E200
    LDX #$00                    ; E202
    JSR UpdatePadEdges          ; E204
    INX                         ; E207
UpdatePadEdges:
    LDA $00,X                   ; E208
    STA $0F                     ; E20A
    EOR PadHeld,X               ; E20C
    AND $00,X                   ; E20E
    STA PadPressed,X            ; E210
    LDA $0F                     ; E212
    STA PadHeld,X               ; E214
    RTS                         ; E216
ClearPads:
    LDA #$00                    ; E217
    STA PadHeld                 ; E219
    STA PadHeld2                ; E21B
    STA PadPressed              ; E21D
    STA PadPressed2             ; E21F
    RTS                         ; E221
ReadPadsRaw:
    LDA #$01                    ; E222
    STA JOY1                    ; E224
    LDA #$00                    ; E227
    STA JOY1                    ; E229
    LDY #$08                    ; E22C
LE22E:
    LDA JOY1                    ; E22E
    AND #$01                    ; E231
    STA $04                     ; E233
    LSR A                       ; E235
    ORA $04                     ; E236
    LSR A                       ; E238
    ROL $00,X                   ; E239
    LDA JOY2                    ; E23B
    AND #$01                    ; E23E
    STA $05                     ; E240
    LSR A                       ; E242
    ORA $05                     ; E243
    LSR A                       ; E245
    ROL $01,X                   ; E246
    DEY                         ; E248
    BNE LE22E                   ; E249
    RTS                         ; E24B
    .byte $A2,$00,$20,$96,$E2,$A2,$02,$20,$96,$E2,$A5,$00,$C5,$02,$D0,$2F
    .byte $A2,$00,$20,$7C,$E2,$A2,$01,$A9,$A0,$8D,$0D,$41,$AD,$0F,$41,$49
    .byte $FF,$85,$0F,$B5,$36,$45,$0F,$25,$0F,$95,$34,$A5,$0F,$95,$36,$60
    .byte $B5,$00,$85,$0F,$55,$36,$35,$00,$95,$34,$A5,$0F,$95,$36,$60,$A9
    .byte $00,$85,$36,$85,$37,$85,$34,$85,$35,$60,$A9,$01,$8D,$16,$40,$A9
    .byte $00,$8D,$16,$40,$A0,$08,$AD,$16,$40,$29,$01,$85,$04,$4A,$05,$04
    .byte $4A,$36,$00,$88,$D0,$F0,$60
LE2B3:
    RTS                         ; E2B3
LE2B4:
    LDA $8B                     ; E2B4
    AND #$10                    ; E2B6
    BEQ LE2B3                   ; E2B8
    .byte $A5,$8B,$29,$EF,$85,$8B,$A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$BA
    .byte $86,$39,$A2,$FF,$9A,$A5,$8D,$8D,$06,$20,$A5,$8C,$8D,$06,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68
    .byte $8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$A6
    .byte $39,$9A,$60
LE35D:
    RTS                         ; E35D
LE35E:
    LDA $8B                     ; E35E
    AND #$20                    ; E360
    BEQ LE35D                   ; E362
    .byte $A5,$8B,$29,$DF,$85,$8B,$A5,$18,$29,$7F,$09,$04,$8D,$00,$20,$BA
    .byte $86,$39,$A2,$1F,$9A,$A5,$8F,$8D,$06,$20,$A5,$8E,$18,$69,$00,$8D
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
    .byte $0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60,$20,$02
    .byte $E4,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03,$C8,$A9
    .byte $01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99,$00,$03
    .byte $C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; E468
    STA $00                     ; E46A
    LDA #$00                    ; E46C
    STA $02                     ; E46E
    LDA #$04                    ; E470
    STA $03                     ; E472
    LDA #$40                    ; E474
    STA $06                     ; E476
    LDA #$00                    ; E478
    STA $07                     ; E47A
    JSR FillMemory              ; E47C
    RTS                         ; E47F
    .byte $A9,$00,$85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02
    .byte $88,$D0,$F3,$85,$03,$60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26
    .byte $00,$26,$01,$26,$02,$26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5
    .byte $05,$F0,$04,$90,$15,$B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5
    .byte $04,$85,$06,$A5,$07,$E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02
    .byte $26,$03,$88,$D0,$D2,$60,$A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01
    .byte $A9,$00,$85,$02,$85,$03,$B9,$FE,$E4,$85,$04,$B9,$03,$E5,$85,$05
    .byte $20,$96,$E4,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$DB,$60,$10,$E8
    .byte $64,$0A,$01,$27,$03,$00,$00,$00,$A5,$9B,$0A,$A8,$B9,$A1,$00,$18
    .byte $65,$0E,$99,$A1,$00,$B9,$A2,$00,$65,$0F,$99,$A2,$00,$60
LE51E:
    LDX IRQEnable               ; E51E
    BEQ LE52A                   ; E520
    .byte $A5,$1F,$8D,$01,$41,$8D,$02,$41
LE52A:
    LDA #$00                    ; E52A
    STA VT_TIMER_IRQOFF,X       ; E52C
    RTS                         ; E52F
DrawSpriteAt:
    PHA                         ; E530
    STX $AF                     ; E531
    STY $AD                     ; E533
    LDA #$00                    ; E535
    STA $B2                     ; E537
    LDA #$0C                    ; E539
    STA $B7                     ; E53B
    PLA                         ; E53D
    JSR DrawSpriteByIndex       ; E53E
    RTS                         ; E541
LoadStageNumber:
    STA $52                     ; E542
    LDA #$00                    ; E544
    STA $55                     ; E546
    LDA Addr8000Bank            ; E548
    PHA                         ; E54A
    JSR LoadStage               ; E54B
    PLA                         ; E54E
    STA Addr8000Bank            ; E54F
    JSR MapRom8000              ; E551
    RTS                         ; E554
    .byte $85,$60,$A5,$91,$85,$62,$A5,$90,$4A,$4A,$4A,$4A,$85,$66,$A5,$93
    .byte $85,$63,$A5,$92,$4A,$4A,$4A,$4A,$85,$67,$A5,$30,$48,$20,$64,$ED
    .byte $68,$85,$30,$20,$8A,$E1,$60,$A5,$30,$48,$20,$AB,$F2,$68,$85,$30
    .byte $20,$8A,$E1,$60
ScreenOn:
    LDA PPUMASK_Shadow          ; E589
    ORA #$1E                    ; E58B
    STA PPUMASK_Shadow          ; E58D
    RTS                         ; E58F
ScreenOff:
    JSR ClearPaletteBuffer      ; E590
    LDA PPUMASK_Shadow          ; E593
    AND #$F7                    ; E595
    AND #$EF                    ; E597
    STA PPUMASK_Shadow          ; E599
    RTS                         ; E59B
    .byte $A5,$18,$09,$20,$85,$18,$60
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E5A3
    AND #$DF                    ; E5A5
    STA PPUCTRL_Shadow          ; E5A7
    RTS                         ; E5A9
    .byte $A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
LE5B4:
    JMP ClrACTFun               ; E5B4
LE5B7:
    JMP BiosKeyFun              ; E5B7
EndFrame:
    JSR RandomNext              ; E5BA
    LDA PadPressed              ; E5BD
    BEQ LE5C4                   ; E5BF
    JSR RandomNext              ; E5C1
LE5C4:
    LDA NMIFlag                 ; E5C4
    AND #$7F                    ; E5C6
    STA NMIFlag                 ; E5C8
    JSR WaitNMI                 ; E5CA
    LDA NMIFlag                 ; E5CD
    ORA #$80                    ; E5CF
    STA NMIFlag                 ; E5D1
    RTS                         ; E5D3
    .byte $A9,$00,$85,$05,$85,$04,$A9,$00,$85,$0F,$A5,$15,$10,$0A,$A9,$FF
    .byte $85,$05,$85,$04,$A9,$01,$85,$0F,$A5,$14,$45,$04,$18,$65,$0F,$85
    .byte $00,$A5,$15,$45,$05,$69,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85
    .byte $06,$A5,$30,$48,$20,$3C,$E6,$68,$85,$30,$20,$8A,$E1,$A5,$02,$18
    .byte $69,$80,$18,$65,$59,$60,$A9,$00,$85,$00,$A9,$00,$85,$01,$A5,$13
    .byte $85,$07,$A5,$12,$85,$06,$A5,$30,$48,$20,$9C,$E6,$68,$85,$30,$20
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
    LDA #$00                    ; E6F9
    STA $8B                     ; E6FB
    LDA PPUCTRL_Shadow          ; E6FD
    AND #$7F                    ; E6FF
    STA PPUCTRL                 ; E701
    LDA PPUMASK_Shadow          ; E704
    AND #$F7                    ; E706
    AND #$EF                    ; E708
    STA PPUMASK                 ; E70A
    JSR ClearPaletteBuffer      ; E70D
    JSR WaitVBlankStart         ; E710
    JSR UploadPalette           ; E713
    LDA Reg4106_Shadow          ; E716
    STA VT_4106                 ; E718
    LDA $52                     ; E71B
    ASL A                       ; E71D
    TAY                         ; E71E
    LDA LC001,Y                 ; E71F
    STA $04                     ; E722
    LDA LC002,Y                 ; E724
    STA $05                     ; E727
    BCC LE735                   ; E729
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LE735:
    LDY #$00                    ; E735
    LDA ($04),Y                 ; E737
    STA $4A                     ; E739
    INY                         ; E73B
    LDA ($04),Y                 ; E73C
    STA $4B                     ; E73E
    INY                         ; E740
    LDA ($04),Y                 ; E741
    STA $57                     ; E743
    INY                         ; E745
    LDA ($04),Y                 ; E746
    STA $56                     ; E748
    INY                         ; E74A
    LDA ($04),Y                 ; E74B
    STA $4C                     ; E74D
    INY                         ; E74F
    LDA ($04),Y                 ; E750
    STA $4D                     ; E752
    INY                         ; E754
    LDA ($04),Y                 ; E755
    STA $53                     ; E757
    INY                         ; E759
    LDA ($04),Y                 ; E75A
    STA $54                     ; E75C
    INY                         ; E75E
    LDA ($04),Y                 ; E75F
    STA $4E                     ; E761
    INY                         ; E763
    LDA ($04),Y                 ; E764
    STA $4F                     ; E766
    INY                         ; E768
    LDA ($04),Y                 ; E769
    STA $50                     ; E76B
    INY                         ; E76D
    LDA ($04),Y                 ; E76E
    STA $51                     ; E770
    LDA Reg2010_Shadow          ; E772
    AND #$6D                    ; E774
    ORA #$04                    ; E776
    ORA $4B                     ; E778
    STA Reg2010_Shadow          ; E77A
    STA VT_GFXCTRL1             ; E77C
    LDA Reg2010_Shadow          ; E77F
    AND #$10                    ; E781
    BEQ LE79B                   ; E783
    LDA LaunchChrBase           ; E785
    CLC                         ; E787
    ADC #$00                    ; E788
    ASL A                       ; E78A
    CLC                         ; E78B
    ADC $4C                     ; E78C
    STA $4C                     ; E78E
    LDA LaunchChrBase           ; E790
    CLC                         ; E792
    ADC #$00                    ; E793
    ASL A                       ; E795
    CLC                         ; E796
    ADC $4D                     ; E797
    STA $4D                     ; E799
LE79B:
    LDA Reg2010_Shadow          ; E79B
    AND #$10                    ; E79D
    BNE LE7BD                   ; E79F
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4C,$85,$4C,$A5,$48
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4D,$85,$4D
LE7BD:
    LDA $4C                     ; E7BD
    STA ChrBank0000             ; E7BF
    LDA $4D                     ; E7C1
    STA ChrBank0800             ; E7C3
    JSR WriteChrBanks           ; E7C5
    LDA Reg2018_Shadow          ; E7C8
    AND #$F7                    ; E7CA
    ORA $53                     ; E7CC
    STA Reg2018_Shadow          ; E7CE
    STA VT_CHR_VA18             ; E7D0
    JSR DrawStageNametables     ; E7D3
    LDA $50                     ; E7D6
    STA $04                     ; E7D8
    LDA $51                     ; E7DA
    STA $05                     ; E7DC
    LDY #$00                    ; E7DE
    LDX #$00                    ; E7E0
LE7E2:
    LDA ($04),Y                 ; E7E2
    STA PaletteBuffer,X         ; E7E4
    INY                         ; E7E7
    LDA ($04),Y                 ; E7E8
    STA $0480,X                 ; E7EA
    INY                         ; E7ED
    INX                         ; E7EE
    CPX #$10                    ; E7EF
    BNE LE7E2                   ; E7F1
    LDX #$00                    ; E7F3
LE7F5:
    LDA ($04),Y                 ; E7F5
    STA $0420,X                 ; E7F7
    INY                         ; E7FA
    LDA ($04),Y                 ; E7FB
    STA $04A0,X                 ; E7FD
    INY                         ; E800
    INX                         ; E801
    CPX #$10                    ; E802
    BNE LE7F5                   ; E804
    LDX #$00                    ; E806
LE808:
    LDA ($04),Y                 ; E808
    STA $0440,X                 ; E80A
    INY                         ; E80D
    LDA ($04),Y                 ; E80E
    STA $04C0,X                 ; E810
    INY                         ; E813
    INX                         ; E814
    CPX #$10                    ; E815
    BNE LE808                   ; E817
    LDX #$00                    ; E819
LE81B:
    LDA ($04),Y                 ; E81B
    STA $0460,X                 ; E81D
    INY                         ; E820
    LDA ($04),Y                 ; E821
    STA $04E0,X                 ; E823
    INY                         ; E826
    INX                         ; E827
    CPX #$10                    ; E828
    BNE LE81B                   ; E82A
    LDA PaletteBuffer           ; E82C
    STA $0408                   ; E82F
    STA $0410                   ; E832
    STA $0418                   ; E835
    LDA $55                     ; E838
    AND #$03                    ; E83A
    STA $0F                     ; E83C
    LDA PPUCTRL_Shadow          ; E83E
    AND #$FC                    ; E840
    ORA $0F                     ; E842
    STA PPUCTRL_Shadow          ; E844
    LDA $58                     ; E846
    STA ScrollY                 ; E848
    LDA $59                     ; E84A
    STA ScrollX                 ; E84C
    JSR WaitVBlankStart         ; E84E
    JSR UploadPalette           ; E851
    LDA ScrollX                 ; E854
    STA PPUSCROLL               ; E856
    LDA ScrollY                 ; E859
    STA PPUSCROLL               ; E85B
    LDA Reg2010_Shadow          ; E85E
    STA VT_GFXCTRL1             ; E860
    LDA PPUCTRL_Shadow          ; E863
    STA PPUCTRL                 ; E865
    LDA PPUMASK_Shadow          ; E868
    STA PPUMASK                 ; E86A
    RTS                         ; E86D
DrawStageNametables:
    LDA $4A                     ; E86E
    AND #$03                    ; E870
    JSR JumpTableA              ; E872
    .word DrawNametablesLayout0 ; E875
    .word DrawNametablesLayout1 ; E877
    .word DrawNametablesLayout2 ; E879
    .word DrawNametablesLayout3 ; E87B
DrawNametablesLayout0:
    LDA #$00                    ; E87D
    STA $17                     ; E87F
    LDA #$00                    ; E881
    STA $00                     ; E883
    LDA #$20                    ; E885
    STA $01                     ; E887
    JSR DrawNametable           ; E889
    RTS                         ; E88C
DrawNametablesLayout1:
    LDA #$00                    ; E88D
    STA $17                     ; E88F
    LDA #$00                    ; E891
    STA $00                     ; E893
    LDA #$20                    ; E895
    STA $01                     ; E897
    JSR DrawNametable           ; E899
    LDA #$01                    ; E89C
    STA $17                     ; E89E
    LDA #$00                    ; E8A0
    STA $00                     ; E8A2
    LDA #$2C                    ; E8A4
    STA $01                     ; E8A6
    JSR DrawNametable           ; E8A8
    RTS                         ; E8AB
DrawNametablesLayout2:
    LDA #$00                    ; E8AC
    STA $17                     ; E8AE
    LDA #$00                    ; E8B0
    STA $00                     ; E8B2
    LDA #$20                    ; E8B4
    STA $01                     ; E8B6
    JSR DrawNametable           ; E8B8
    LDA #$01                    ; E8BB
    STA $17                     ; E8BD
    LDA #$00                    ; E8BF
    STA $00                     ; E8C1
    LDA #$2C                    ; E8C3
    STA $01                     ; E8C5
    JSR DrawNametable           ; E8C7
    RTS                         ; E8CA
DrawNametablesLayout3:
    LDA #$00                    ; E8CB
    STA $17                     ; E8CD
    LDA #$00                    ; E8CF
    STA $00                     ; E8D1
    LDA #$20                    ; E8D3
    STA $01                     ; E8D5
    JSR DrawNametable           ; E8D7
    RTS                         ; E8DA
DrawNametable:
    LDA $4E                     ; E8DB
    CLC                         ; E8DD
    ADC $17                     ; E8DE
    STA $06                     ; E8E0
    LDA $4F                     ; E8E2
    ADC #$00                    ; E8E4
    STA $07                     ; E8E6
    LSR $06                     ; E8E8
    ROR $07                     ; E8EA
    LSR $06                     ; E8EC
    ROR $07                     ; E8EE
    LSR $06                     ; E8F0
    ROR $07                     ; E8F2
    LDA #$05                    ; E8F4
    CLC                         ; E8F6
    ADC $06                     ; E8F7
    STA $02                     ; E8F9
    LDA #$00                    ; E8FB
    CLC                         ; E8FD
    ADC $07                     ; E8FE
    STA $03                     ; E900
    LDA $02                     ; E902
    STA Addr8000Bank            ; E904
    JSR MapRom8000              ; E906
    LDA $4E                     ; E909
    CLC                         ; E90B
    ADC $17                     ; E90C
    AND #$07                    ; E90E
    STA $07                     ; E910
    LDA $4F                     ; E912
    ADC #$00                    ; E914
    STA $06                     ; E916
    ASL $07                     ; E918
    ASL $07                     ; E91A
    LDA $07                     ; E91C
    CLC                         ; E91E
    ADC #$80                    ; E91F
    STA $05                     ; E921
    LDA $06                     ; E923
    STA $04                     ; E925
    LDA $01                     ; E927
    STA PPUADDR                 ; E929
    LDA $00                     ; E92C
    STA PPUADDR                 ; E92E
    LDA #$00                    ; E931
    STA $06                     ; E933
    LDA #$04                    ; E935
    STA $07                     ; E937
    LDY #$00                    ; E939
LE93B:
    LDA ($04),Y                 ; E93B
    STA PPUDATA                 ; E93D
    LDA $04                     ; E940
    CLC                         ; E942
    ADC #$01                    ; E943
    STA $04                     ; E945
    LDA $05                     ; E947
    ADC #$00                    ; E949
    STA $05                     ; E94B
    LDA $06                     ; E94D
    SEC                         ; E94F
    SBC #$01                    ; E950
    STA $06                     ; E952
    LDA $07                     ; E954
    SBC #$00                    ; E956
    STA $07                     ; E958
    LDA $06                     ; E95A
    ORA $07                     ; E95C
    BNE LE93B                   ; E95E
    LDA $04                     ; E960
    SEC                         ; E962
    SBC #$40                    ; E963
    STA $04                     ; E965
    LDA $05                     ; E967
    SBC #$00                    ; E969
    STA $05                     ; E96B
    LDA $01                     ; E96D
    AND #$04                    ; E96F
    STA $00                     ; E971
    LDA $01                     ; E973
    AND #$08                    ; E975
    LSR A                       ; E977
    ORA $00                     ; E978
    ASL A                       ; E97A
    ASL A                       ; E97B
    ASL A                       ; E97C
    ASL A                       ; E97D
    TAX                         ; E97E
    LDY #$00                    ; E97F
LE981:
    LDA ($04),Y                 ; E981
    STA $0140,X                 ; E983
    INX                         ; E986
    INY                         ; E987
    CPY #$40                    ; E988
    BNE LE981                   ; E98A
    RTS                         ; E98C
QueueScreenBlock:
    TYA                         ; E98D
    PHA                         ; E98E
    TXA                         ; E98F
    PHA                         ; E990
    LDA Addr8000Bank            ; E991
    PHA                         ; E993
    LDA $05                     ; E994
    LSR A                       ; E996
    LSR A                       ; E997
    CLC                         ; E998
    ADC $4E                     ; E999
    LSR A                       ; E99B
    LSR A                       ; E99C
    LSR A                       ; E99D
    CLC                         ; E99E
    ADC #$05                    ; E99F
    STA Addr8000Bank            ; E9A1
    JSR MapRom8000              ; E9A3
    LDA $05                     ; E9A6
    AND #$03                    ; E9A8
    STA $01                     ; E9AA
    LDA $05                     ; E9AC
    LSR A                       ; E9AE
    LSR A                       ; E9AF
    CLC                         ; E9B0
    ADC $4E                     ; E9B1
    AND #$07                    ; E9B3
    ASL A                       ; E9B5
    ASL A                       ; E9B6
    CLC                         ; E9B7
    ADC $01                     ; E9B8
    CLC                         ; E9BA
    ADC #$80                    ; E9BB
    STA $05                     ; E9BD
    LDA $03                     ; E9BF
    CLC                         ; E9C1
    AND #$0F                    ; E9C2
    ADC #$20                    ; E9C4
    STA $03                     ; E9C6
    LDX #$00                    ; E9C8
LE9CA:
    LDY #$00                    ; E9CA
    TXA                         ; E9CC
    PHA                         ; E9CD
    LDX VramQueueWrite          ; E9CE
    LDA $03                     ; E9D0
    STA VramQueue,X             ; E9D2
    INX                         ; E9D5
    LDA $02                     ; E9D6
    STA VramQueue,X             ; E9D8
    INX                         ; E9DB
    LDA $06                     ; E9DC
    SEC                         ; E9DE
    SBC #$01                    ; E9DF
    ORA #$40                    ; E9E1
    STA VramQueue,X             ; E9E3
    INX                         ; E9E6
LE9E7:
    LDA ($04),Y                 ; E9E7
    STA VramQueue,X             ; E9E9
    INX                         ; E9EC
    INY                         ; E9ED
    CPY $06                     ; E9EE
    BNE LE9E7                   ; E9F0
    STX VramQueueWrite          ; E9F2
    PLA                         ; E9F4
    TAX                         ; E9F5
    LDA $04                     ; E9F6
    CLC                         ; E9F8
    ADC #$20                    ; E9F9
    STA $04                     ; E9FB
    LDA $05                     ; E9FD
    ADC #$00                    ; E9FF
    STA $05                     ; EA01
    LDA $02                     ; EA03
    CLC                         ; EA05
    ADC #$20                    ; EA06
    STA $02                     ; EA08
    LDA $03                     ; EA0A
    ADC #$00                    ; EA0C
    STA $03                     ; EA0E
    INX                         ; EA10
    CPX $07                     ; EA11
    BNE LE9CA                   ; EA13
    PLA                         ; EA15
    STA Addr8000Bank            ; EA16
    JSR MapRom8000              ; EA18
    PLA                         ; EA1B
    TAX                         ; EA1C
    PLA                         ; EA1D
    TAY                         ; EA1E
    RTS                         ; EA1F
QueueScreenBlock_2:
    TYA                         ; EA20
    PHA                         ; EA21
    TXA                         ; EA22
    PHA                         ; EA23
    LDA Addr8000Bank            ; EA24
    PHA                         ; EA26
    LDA $05                     ; EA27
    LSR A                       ; EA29
    LSR A                       ; EA2A
    CLC                         ; EA2B
    ADC $4E                     ; EA2C
    LSR A                       ; EA2E
    LSR A                       ; EA2F
    LSR A                       ; EA30
    CLC                         ; EA31
    ADC #$05                    ; EA32
    STA Addr8000Bank            ; EA34
    JSR MapRom8000              ; EA36
    LDX #$00                    ; EA39
    LDY #$00                    ; EA3B
CopyScreenAttribute:
    TYA                         ; EA3D
    PHA                         ; EA3E
    STA $17                     ; EA3F
    CLC                         ; EA41
    ADC $04                     ; EA42
    STA $00                     ; EA44
    LDA $05                     ; EA46
    ADC #$00                    ; EA48
    AND #$03                    ; EA4A
    STA $01                     ; EA4C
    LSR $01                     ; EA4E
    ROR $00                     ; EA50
    LSR $01                     ; EA52
    ROR $00                     ; EA54
    LSR $01                     ; EA56
    ROR $00                     ; EA58
    LSR $01                     ; EA5A
    ROR $00                     ; EA5C
    LSR $01                     ; EA5E
    ROR $00                     ; EA60
    LSR $01                     ; EA62
    ROR $00                     ; EA64
    LSR $01                     ; EA66
    ROR $00                     ; EA68
    ASL $00                     ; EA6A
    ASL $00                     ; EA6C
    ASL $00                     ; EA6E
    LDA $04                     ; EA70
    CLC                         ; EA72
    ADC $17                     ; EA73
    AND #$1F                    ; EA75
    LSR A                       ; EA77
    LSR A                       ; EA78
    CLC                         ; EA79
    ADC $00                     ; EA7A
    CLC                         ; EA7C
    ADC #$C0                    ; EA7D
    STA $00                     ; EA7F
    LDA #$03                    ; EA81
    STA $01                     ; EA83
    LDA $05                     ; EA85
    LSR A                       ; EA87
    LSR A                       ; EA88
    CLC                         ; EA89
    ADC $4E                     ; EA8A
    AND #$07                    ; EA8C
    ASL A                       ; EA8E
    ASL A                       ; EA8F
    CLC                         ; EA90
    ADC $01                     ; EA91
    CLC                         ; EA93
    ADC #$80                    ; EA94
    STA $01                     ; EA96
    LDY #$00                    ; EA98
    LDA ($00),Y                 ; EA9A
    STA $0E                     ; EA9C
    LDA $04                     ; EA9E
    CLC                         ; EAA0
    ADC $17                     ; EAA1
    AND #$40                    ; EAA3
    LSR A                       ; EAA5
    LSR A                       ; EAA6
    LSR A                       ; EAA7
    LSR A                       ; EAA8
    LSR A                       ; EAA9
    STA $0F                     ; EAAA
    LDA $04                     ; EAAC
    CLC                         ; EAAE
    ADC $17                     ; EAAF
    AND #$02                    ; EAB1
    LSR A                       ; EAB3
    CLC                         ; EAB4
    ADC $0F                     ; EAB5
    TAY                         ; EAB7
    LDA $0E                     ; EAB8
    AND LEBB2,Y                 ; EABA
LEABD:
    CPY #$00                    ; EABD
    BEQ LEAC7                   ; EABF
    LSR A                       ; EAC1
    LSR A                       ; EAC2
    DEY                         ; EAC3
    JMP LEABD                   ; EAC4
LEAC7:
    STA $0F                     ; EAC7
    PLA                         ; EAC9
    TAY                         ; EACA
    CLC                         ; EACB
    ADC $02                     ; EACC
    STA $00                     ; EACE
    LDA $03                     ; EAD0
    ADC #$00                    ; EAD2
    AND #$03                    ; EAD4
    STA $01                     ; EAD6
    TXA                         ; EAD8
    PHA                         ; EAD9
    TYA                         ; EADA
    PHA                         ; EADB
    LSR $01                     ; EADC
    ROR $00                     ; EADE
    LSR $01                     ; EAE0
    ROR $00                     ; EAE2
    LSR $01                     ; EAE4
    ROR $00                     ; EAE6
    LSR $01                     ; EAE8
    ROR $00                     ; EAEA
    LSR $01                     ; EAEC
    ROR $00                     ; EAEE
    LSR $01                     ; EAF0
    ROR $00                     ; EAF2
    LSR $01                     ; EAF4
    ROR $00                     ; EAF6
    ASL $00                     ; EAF8
    ASL $00                     ; EAFA
    ASL $00                     ; EAFC
    LDA $02                     ; EAFE
    CLC                         ; EB00
    ADC $17                     ; EB01
    AND #$1F                    ; EB03
    LSR A                       ; EB05
    LSR A                       ; EB06
    CLC                         ; EB07
    ADC $00                     ; EB08
    STA $00                     ; EB0A
    LDA $03                     ; EB0C
    AND #$04                    ; EB0E
    ASL A                       ; EB10
    ASL A                       ; EB11
    ASL A                       ; EB12
    ASL A                       ; EB13
    CLC                         ; EB14
    ADC $00                     ; EB15
    TAX                         ; EB17
    LDA $03                     ; EB18
    AND #$FC                    ; EB1A
    CLC                         ; EB1C
    ADC #$03                    ; EB1D
    CLC                         ; EB1F
    ADC #$20                    ; EB20
    STA $01                     ; EB22
    LDA $00                     ; EB24
    CLC                         ; EB26
    ADC #$C0                    ; EB27
    STA $00                     ; EB29
    LDA $02                     ; EB2B
    CLC                         ; EB2D
    ADC $17                     ; EB2E
    AND #$40                    ; EB30
    LSR A                       ; EB32
    LSR A                       ; EB33
    LSR A                       ; EB34
    LSR A                       ; EB35
    LSR A                       ; EB36
    STA $0E                     ; EB37
    LDA $02                     ; EB39
    CLC                         ; EB3B
    ADC $17                     ; EB3C
    AND #$02                    ; EB3E
    LSR A                       ; EB40
    CLC                         ; EB41
    ADC $0E                     ; EB42
    ASL A                       ; EB44
    ASL A                       ; EB45
    CLC                         ; EB46
    ADC $0F                     ; EB47
    TAY                         ; EB49
    LDA $0140,X                 ; EB4A
    AND LEBC6,Y                 ; EB4D
    ORA LEBB6,Y                 ; EB50
    STA $0140,X                 ; EB53
    LDA $0140,X                 ; EB56
    STA $0E                     ; EB59
    LDX VramQueueWrite          ; EB5B
    LDA $01                     ; EB5D
    STA VramQueue,X             ; EB5F
    INX                         ; EB62
    LDA $00                     ; EB63
    STA VramQueue,X             ; EB65
    INX                         ; EB68
    LDA #$40                    ; EB69
    STA VramQueue,X             ; EB6B
    INX                         ; EB6E
    LDA $0E                     ; EB6F
    STA VramQueue,X             ; EB71
    INX                         ; EB74
    STX VramQueueWrite          ; EB75
    PLA                         ; EB77
    TAY                         ; EB78
    PLA                         ; EB79
    TAX                         ; EB7A
    INY                         ; EB7B
    INY                         ; EB7C
    CPY $06                     ; EB7D
    BEQ LEB84                   ; EB7F
    JMP CopyScreenAttribute     ; EB81
LEB84:
    LDA $04                     ; EB84
    CLC                         ; EB86
    ADC #$40                    ; EB87
    STA $04                     ; EB89
    LDA $05                     ; EB8B
    ADC #$00                    ; EB8D
    STA $05                     ; EB8F
    LDA $02                     ; EB91
    CLC                         ; EB93
    ADC #$40                    ; EB94
    STA $02                     ; EB96
    LDA $03                     ; EB98
    ADC #$00                    ; EB9A
    STA $03                     ; EB9C
    INX                         ; EB9E
    INX                         ; EB9F
    CPX $07                     ; EBA0
    BEQ LEBA7                   ; EBA2
    .byte $4C,$3B,$EA
LEBA7:
    PLA                         ; EBA7
    STA Addr8000Bank            ; EBA8
    JSR MapRom8000              ; EBAA
    PLA                         ; EBAD
    TAX                         ; EBAE
    PLA                         ; EBAF
    TAY                         ; EBB0
    RTS                         ; EBB1
LEBB2:
    .byte $03,$0C,$30,$C0
LEBB6:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEBC6:
    .incbin "baserom.bin", $05EBC6, $0EC0   ; 0% read by CPU
SetSpriteChrBanks:
    LSR $01                     ; FA86
    ROR $00                     ; FA88
    LSR $01                     ; FA8A
    ROR $00                     ; FA8C
    LSR $01                     ; FA8E
    ROR $00                     ; FA90
    LSR $01                     ; FA92
    ROR $00                     ; FA94
    LSR $01                     ; FA96
    ROR $00                     ; FA98
    LSR $01                     ; FA9A
    ROR $00                     ; FA9C
    LDA Reg2010_Shadow          ; FA9E
    AND #$08                    ; FAA0
    BEQ LFAAF                   ; FAA2
    LDA LaunchChrBase           ; FAA4
    ASL A                       ; FAA6
    CLC                         ; FAA7
    ADC #$02                    ; FAA8
    CLC                         ; FAAA
    ADC $00                     ; FAAB
    STA $00                     ; FAAD
LFAAF:
    LDA Reg2010_Shadow          ; FAAF
    AND #$08                    ; FAB1
    BNE LFAC3                   ; FAB3
    .byte $A5,$48,$0A,$18,$69,$02,$0A,$0A,$0A,$18,$65,$00,$85,$00
LFAC3:
    LDA $B7                     ; FAC3
    AND #$07                    ; FAC5
    STA $01                     ; FAC7
    LDA $B7                     ; FAC9
    AND #$F0                    ; FACB
    LSR A                       ; FACD
    LSR A                       ; FACE
    LSR A                       ; FACF
    LSR A                       ; FAD0
    LSR A                       ; FAD1
    LSR A                       ; FAD2
    TAY                         ; FAD3
LFAD4:
    LDA $00                     ; FAD4
    STA a:ChrBank1000,Y         ; FAD6
    INY                         ; FAD9
    TYA                         ; FADA
    AND #$03                    ; FADB
    TAY                         ; FADD
    INC $00                     ; FADE
    DEC $01                     ; FAE0
    BNE LFAD4                   ; FAE2
    RTS                         ; FAE4
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$91,$FB,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$04,$E8,$B1
    .byte $00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8
    .byte $9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04
    .byte $E8,$B1,$00,$C8,$9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00
    .byte $C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$EB,$FA,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; FB9D
    LDA ($04),Y                 ; FB9F
    STA $06                     ; FBA1
    INY                         ; FBA3
LFBA4:
    LDX $38                     ; FBA4
    LDA ($04),Y                 ; FBA6
    CLC                         ; FBA8
    ADC $AD                     ; FBA9
    STA OAMBuffer,X             ; FBAB
    INY                         ; FBAE
    LDA ($04),Y                 ; FBAF
    CLC                         ; FBB1
    ADC $AF                     ; FBB2
    STA $0203,X                 ; FBB4
    INY                         ; FBB7
    LDA $B7                     ; FBB8
    AND #$F0                    ; FBBA
    CLC                         ; FBBC
    ADC ($04),Y                 ; FBBD
    STA $0201,X                 ; FBBF
    INY                         ; FBC2
    LDA $B2                     ; FBC3
    AND #$21                    ; FBC5
    EOR ($04),Y                 ; FBC7
    STA $0202,X                 ; FBC9
    INY                         ; FBCC
    LDA $AF                     ; FBCD
    SEC                         ; FBCF
    SBC $0203,X                 ; FBD0
    BCS LFBD7                   ; FBD3
    EOR #$FF                    ; FBD5
LFBD7:
    CMP #$80                    ; FBD7
    BCC LFBE0                   ; FBD9
    .byte $A9,$F4,$9D,$00,$02
LFBE0:
    LDA $38                     ; FBE0
    CLC                         ; FBE2
    ADC #$C4                    ; FBE3
    STA $38                     ; FBE5
    DEC $06                     ; FBE7
    BNE LFBA4                   ; FBE9
    RTS                         ; FBEB
ClrACTFun:
    LDA #$F8                    ; FBEC
    STA OAMBuffer               ; FBEE
    STA $0204                   ; FBF1
    STA $0208                   ; FBF4
    STA $020C                   ; FBF7
    STA $0210                   ; FBFA
    STA $0214                   ; FBFD
    STA $0218                   ; FC00
    STA $021C                   ; FC03
    STA $0220                   ; FC06
    STA $0224                   ; FC09
    STA $0228                   ; FC0C
    STA $022C                   ; FC0F
    STA $0230                   ; FC12
    STA $0234                   ; FC15
    STA $0238                   ; FC18
    STA $023C                   ; FC1B
    STA $0240                   ; FC1E
    STA $0244                   ; FC21
    STA $0248                   ; FC24
    STA $024C                   ; FC27
    STA $0250                   ; FC2A
    STA $0254                   ; FC2D
    STA $0258                   ; FC30
    STA $025C                   ; FC33
    STA $0260                   ; FC36
    STA $0264                   ; FC39
    STA $0268                   ; FC3C
    STA $026C                   ; FC3F
    STA $0270                   ; FC42
    STA $0274                   ; FC45
    STA $0278                   ; FC48
    STA $027C                   ; FC4B
    STA $0280                   ; FC4E
    STA $0284                   ; FC51
    STA $0288                   ; FC54
    STA $028C                   ; FC57
    STA $0290                   ; FC5A
    STA $0294                   ; FC5D
    STA $0298                   ; FC60
    STA $029C                   ; FC63
    STA $02A0                   ; FC66
    STA $02A4                   ; FC69
    STA $02A8                   ; FC6C
    STA $02AC                   ; FC6F
    STA $02B0                   ; FC72
    STA $02B4                   ; FC75
    STA $02B8                   ; FC78
    STA $02BC                   ; FC7B
    STA $02C0                   ; FC7E
    STA $02C4                   ; FC81
    STA $02C8                   ; FC84
    STA $02CC                   ; FC87
    STA $02D0                   ; FC8A
    STA $02D4                   ; FC8D
    STA $02D8                   ; FC90
    STA $02DC                   ; FC93
    STA $02E0                   ; FC96
    STA $02E4                   ; FC99
    STA $02E8                   ; FC9C
    STA $02EC                   ; FC9F
    STA $02F0                   ; FCA2
    STA $02F4                   ; FCA5
    STA $02F8                   ; FCA8
    STA $02FC                   ; FCAB
    LDA $38                     ; FCAE
    CLC                         ; FCB0
    ADC #$4C                    ; FCB1
    STA $38                     ; FCB3
    RTS                         ; FCB5
DrawSpriteByIndex:
    ASL A                       ; FCB6
    TAY                         ; FCB7
    LDA $8001,Y                 ; FCB8
    STA $04                     ; FCBB
    LDA $8002,Y                 ; FCBD
    STA $05                     ; FCC0
    BCC LFCCE                   ; FCC2
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LFCCE:
    JSR DrawSpriteRecord        ; FCCE
    RTS                         ; FCD1
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FCD2
    JSR LoadPaletteBlock1       ; FCD5
    JSR LoadPaletteBlock2       ; FCD8
    JSR LoadPaletteBlock3       ; FCDB
    RTS                         ; FCDE
LoadPaletteBlock0:
    LDY #$00                    ; FCDF
    LDX #$00                    ; FCE1
    JSR CopyPaletteBlock        ; FCE3
    RTS                         ; FCE6
LoadPaletteBlock1:
    LDY #$10                    ; FCE7
    LDX #$04                    ; FCE9
    JSR CopyPaletteBlock        ; FCEB
    RTS                         ; FCEE
LoadPaletteBlock2:
    LDY #$20                    ; FCEF
    LDX #$08                    ; FCF1
    JSR CopyPaletteBlock        ; FCF3
    RTS                         ; FCF6
LoadPaletteBlock3:
    LDY #$30                    ; FCF7
    LDX #$0C                    ; FCF9
    JSR CopyPaletteBlock        ; FCFB
    RTS                         ; FCFE
CopyPaletteBlock:
    LDA ($04),Y                 ; FCFF
    STA $0410,X                 ; FD01
    INY                         ; FD04
    LDA ($04),Y                 ; FD05
    STA $0411,X                 ; FD07
    INY                         ; FD0A
    LDA ($04),Y                 ; FD0B
    STA $0412,X                 ; FD0D
    INY                         ; FD10
    LDA ($04),Y                 ; FD11
    STA $0413,X                 ; FD13
    INY                         ; FD16
    LDA ($04),Y                 ; FD17
    STA $0430,X                 ; FD19
    INY                         ; FD1C
    LDA ($04),Y                 ; FD1D
    STA $0431,X                 ; FD1F
    INY                         ; FD22
    LDA ($04),Y                 ; FD23
    STA $0432,X                 ; FD25
    INY                         ; FD28
    LDA ($04),Y                 ; FD29
    STA $0433,X                 ; FD2B
    INY                         ; FD2E
    LDA ($04),Y                 ; FD2F
    STA $0450,X                 ; FD31
    INY                         ; FD34
    LDA ($04),Y                 ; FD35
    STA $0451,X                 ; FD37
    INY                         ; FD3A
    LDA ($04),Y                 ; FD3B
    STA $0452,X                 ; FD3D
    INY                         ; FD40
    LDA ($04),Y                 ; FD41
    STA $0453,X                 ; FD43
    INY                         ; FD46
    LDA ($04),Y                 ; FD47
    STA $0470,X                 ; FD49
    INY                         ; FD4C
    LDA ($04),Y                 ; FD4D
    STA $0471,X                 ; FD4F
    INY                         ; FD52
    LDA ($04),Y                 ; FD53
    STA $0472,X                 ; FD55
    INY                         ; FD58
    LDA ($04),Y                 ; FD59
    STA $0473,X                 ; FD5B
    LDA PaletteBuffer,X         ; FD5E
    STA $0410,X                 ; FD61
    RTS                         ; FD64
ProMain:
    CLD                         ; FD65
    SEI                         ; FD66
    LDX #$FF                    ; FD67
    TXS                         ; FD69
    LDA #$00                    ; FD6A
    STA PPUCTRL                 ; FD6C
    STA PPUMASK                 ; FD6F
    STA PPUSCROLL               ; FD72
    STA PPUSCROLL               ; FD75
    STA VT_TIMER_IRQOFF         ; FD78
    LDX #$02                    ; FD7B
LFD7D:
    BIT PPUSTATUS               ; FD7D
    BPL LFD7D                   ; FD80
LFD82:
    BIT PPUSTATUS               ; FD82
    BMI LFD82                   ; FD85
    DEX                         ; FD87
    BNE LFD7D                   ; FD88
    LDA #$C0                    ; FD8A
    STA JOY2                    ; FD8C
    LDX #$00                    ; FD8F
    LDA #$3F                    ; FD91
    STA PPUADDR                 ; FD93
    LDA #$00                    ; FD96
    STA PPUADDR                 ; FD98
LFD9B:
    LDA #$3F                    ; FD9B
    STA PPUDATA                 ; FD9D
    DEX                         ; FDA0
    BNE LFD9B                   ; FDA1
    LDA #$20                    ; FDA3
    STA PPUADDR                 ; FDA5
    LDA #$00                    ; FDA8
    STA PPUADDR                 ; FDAA
    LDX #$00                    ; FDAD
    LDY #$00                    ; FDAF
LFDB1:
    LDA #$00                    ; FDB1
    STA PPUDATA                 ; FDB3
    INY                         ; FDB6
    BNE LFDB1                   ; FDB7
    INX                         ; FDB9
    CPX #$10                    ; FDBA
    BNE LFDB1                   ; FDBC
    LDA #$00                    ; FDBE
    LDX #$00                    ; FDC0
LFDC2:
    STA $00,X                   ; FDC2
    STA OAMBuffer,X             ; FDC4
    STA VramQueue,X             ; FDC7
    STA PaletteBuffer,X         ; FDCA
    STA $0500,X                 ; FDCD
    STA $0600,X                 ; FDD0
    STA $0700,X                 ; FDD3
    INX                         ; FDD6
    BNE LFDC2                   ; FDD7
    LDA $01FD                   ; FDD9
    STA Reg2018_Shadow          ; FDDC
    LDA $01FE                   ; FDDE
    STA LaunchChrBase           ; FDE1
    LDA $01FF                   ; FDE3
    STA LaunchSubGame           ; FDE6
    LDA #$00                    ; FDE8
    STA SND_CHN                 ; FDEA
    LDA #$5D                    ; FDED
    STA NMIFunPtr               ; FDEF
    LDA #$FE                    ; FDF1
    STA $3D                     ; FDF3
    LDA #$EA                    ; FDF5
    STA IRQFunPtr               ; FDF7
    LDA #$FE                    ; FDF9
    STA $3B                     ; FDFB
    LDA #$00                    ; FDFD
    STA IRQEnable               ; FDFF
    LDA #$FF                    ; FE01
    STA PortC000Val             ; FE03
    LDA #$80                    ; FE05
    STA PPUCTRL                 ; FE07
    LDA #$1E                    ; FE0A
    STA PPUMASK                 ; FE0C
    CLI                         ; FE0F
LFE10:
    LDA #$80                    ; FE10
    STA NMIFlag                 ; FE12
    LDA #$88                    ; FE14
    STA PPUCTRL_Shadow          ; FE16
    LDA #$00                    ; FE18
    STA PPUMASK_Shadow          ; FE1A
    LDA #$FE                    ; FE1C
    STA $05CD                   ; FE1E
    JSR ClrACTFun               ; FE21
    JSR LE5B7                   ; FE24
    JSR LCB14                   ; FE27
    LDA NMIFlag                 ; FE2A
    AND #$7F                    ; FE2C
    STA NMIFlag                 ; FE2E
    JSR WaitNMI                 ; FE30
    JMP LFE10                   ; FE33
NMI:
    PHP                         ; FE36
    PHA                         ; FE37
    TXA                         ; FE38
    PHA                         ; FE39
    TYA                         ; FE3A
    PHA                         ; FE3B
    JSR JmpNMIFunPtr            ; FE3C
    LDA Addr8000Bank            ; FE3F
    PHA                         ; FE41
    LDA #$0C                    ; FE42
    STA Addr8000Bank            ; FE44
    JSR MapRom8000              ; FE46
    JSR $8CB6                   ; FE49
    PLA                         ; FE4C
    STA Addr8000Bank            ; FE4D
    JSR MapRom8000              ; FE4F
    PLA                         ; FE52
    TAY                         ; FE53
    PLA                         ; FE54
    TAX                         ; FE55
    PLA                         ; FE56
    PLP                         ; FE57
    RTI                         ; FE58
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE59
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FE5D
    LDA #$00                    ; FE60
    STA $29                     ; FE62
    STA $2A                     ; FE64
    STA $2B                     ; FE66
    JSR LE51E                   ; FE68
    LDA PPUCTRL_Shadow          ; FE6B
    AND #$7F                    ; FE6D
    STA PPUCTRL                 ; FE6F
    LDA PPUMASK_Shadow          ; FE72
    AND #$E7                    ; FE74
    STA PPUMASK                 ; FE76
    LDA NMIFlag                 ; FE79
    AND #$80                    ; FE7B
    BNE LFEB0                   ; FE7D
    LDA FrameCounter            ; FE7F
    CLC                         ; FE81
    ADC #$01                    ; FE82
    STA FrameCounter            ; FE84
    LDA $27                     ; FE86
    ADC #$00                    ; FE88
    STA $27                     ; FE8A
    LDA $28                     ; FE8C
    ADC #$00                    ; FE8E
    STA $28                     ; FE90
    JSR WriteChrBanks           ; FE92
    JSR LE2B4                   ; FE95
    JSR LE35E                   ; FE98
    JSR FlushVramQueue          ; FE9B
    JSR UploadPalette           ; FE9E
    LDA #$00                    ; FEA1
    STA VT_DMACTRL              ; FEA3
    LDA #$00                    ; FEA6
    STA OAMADDR                 ; FEA8
    LDA #$02                    ; FEAB
    STA OAMDMA                  ; FEAD
LFEB0:
    LDA ScrollX                 ; FEB0
    STA PPUSCROLL               ; FEB2
    LDA ScrollY                 ; FEB5
    STA PPUSCROLL               ; FEB7
    LDA Reg4106_Shadow          ; FEBA
    STA VT_4106                 ; FEBC
    LDA Reg2010_Shadow          ; FEBF
    STA VT_GFXCTRL1             ; FEC1
    LDA Reg2018_Shadow          ; FEC4
    STA VT_CHR_VA18             ; FEC6
    LDA PPUCTRL_Shadow          ; FEC9
    ORA #$80                    ; FECB
    STA PPUCTRL                 ; FECD
    LDA PPUMASK_Shadow          ; FED0
    STA PPUMASK                 ; FED2
    RTS                         ; FED5
IRQ:
    PHP                         ; FED6
    PHA                         ; FED7
    TXA                         ; FED8
    PHA                         ; FED9
    TYA                         ; FEDA
    PHA                         ; FEDB
    JSR JmpIRQFunPtr            ; FEDC
    PLA                         ; FEDF
    TAY                         ; FEE0
    PLA                         ; FEE1
    TAX                         ; FEE2
    PLA                         ; FEE3
    PLP                         ; FEE4
    RTI                         ; FEE5
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FEE6
    .byte $60
    LDY #$0A                    ; FEEA
LFEEC:
    DEY                         ; FEEC
    BNE LFEEC                   ; FEED
    LDA #$00                    ; FEEF
    STA VT_TIMER_IRQOFF         ; FEF1
    LDA $1C                     ; FEF4
    STA PPUADDR                 ; FEF6
    LDA $1D                     ; FEF9
    STA PPUADDR                 ; FEFB
    LDA $22                     ; FEFE
    STA PPUSCROLL               ; FF00
    LDA $23                     ; FF03
    STA PPUSCROLL               ; FF05
    LDA $20                     ; FF08
    STA PPUCTRL                 ; FF0A
    LDA $21                     ; FF0D
    STA PPUMASK                 ; FF0F
    RTS                         ; FF12
    .byte $00,$00,$00,$00,$08,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00,$8D
    .byte $00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9,$00
    .byte $8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02,$20
    .byte $10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$FF,$A9,$3F
    .byte $8D,$07,$20,$CA,$10,$F8,$98,$48,$B9,$13,$FF,$48,$B9,$14,$FF,$48
    .byte $B9,$15,$FF,$48,$B9,$16,$FF,$48,$B9,$17,$FF,$48,$B9,$18,$FF,$48
    .byte $A2,$00,$BD,$87,$FF,$9D,$00,$01,$E8,$8A,$18,$69,$87,$C9,$B3,$D0
    .byte $F1,$4C,$00,$01,$68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41
    .byte $38,$E9,$02,$8D,$09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D
    .byte $07,$41,$68,$8D,$1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$36,$FE,$65,$FD,$D6,$FE
