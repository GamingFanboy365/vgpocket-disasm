; Ricochet -- bank $157, file $2AE000-$2AFFFF, CPU $E000-$FFFF
; code 2690 bytes, CPU data 35, graphics 0, untouched 5653
.segment "BANK_157"

    .incbin "baserom.bin", $2AE000, $0529   ; never accessed in recorded play
RandomNext:
    LDA RandomSeed              ; E529
    ASL A                       ; E52B
    ASL A                       ; E52C
    STA $0F                     ; E52D
    ASL A                       ; E52F
    ASL A                       ; E530
    CLC                         ; E531
    ADC $0F                     ; E532
    SEC                         ; E534
    ADC RandomSeed              ; E535
    STA RandomSeed              ; E537
    RTS                         ; E539
CopyMemory:
    LDY #$00                    ; E53A
LE53C:
    LDA ($04),Y                 ; E53C
    STA ($02),Y                 ; E53E
    LDA $04                     ; E540
    CLC                         ; E542
    ADC #$01                    ; E543
    STA $04                     ; E545
    LDA $05                     ; E547
    ADC #$00                    ; E549
    STA $05                     ; E54B
    LDA $02                     ; E54D
    CLC                         ; E54F
    ADC #$01                    ; E550
    STA $02                     ; E552
    LDA $03                     ; E554
    ADC #$00                    ; E556
    STA $03                     ; E558
    LDA $06                     ; E55A
    SEC                         ; E55C
    SBC #$01                    ; E55D
    STA $06                     ; E55F
    LDA $07                     ; E561
    SBC #$00                    ; E563
    STA $07                     ; E565
    LDA $06                     ; E567
    ORA $07                     ; E569
    BNE LE53C                   ; E56B
    RTS                         ; E56D
FillMemory:
    LDY #$00                    ; E56E
LE570:
    LDA $00                     ; E570
    STA ($02),Y                 ; E572
    LDA $02                     ; E574
    CLC                         ; E576
    ADC #$01                    ; E577
    STA $02                     ; E579
    LDA $03                     ; E57B
    ADC #$00                    ; E57D
    STA $03                     ; E57F
    LDA $06                     ; E581
    SEC                         ; E583
    SBC #$01                    ; E584
    STA $06                     ; E586
    LDA $07                     ; E588
    SBC #$00                    ; E58A
    STA $07                     ; E58C
    LDA $06                     ; E58E
    ORA $07                     ; E590
    BNE LE570                   ; E592
    RTS                         ; E594
WaitNMI:
    LDA FrameCounter            ; E595
LE597:
    CMP FrameCounter            ; E597
    BEQ LE597                   ; E599
    RTS                         ; E59B
WaitVBlankStart:
    LDA PPUSTATUS               ; E59C
    BMI WaitVBlankStart         ; E59F
LE5A1:
    LDA PPUSTATUS               ; E5A1
    BPL LE5A1                   ; E5A4
    RTS                         ; E5A6
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
LE5B2:
    LDA PPUCTRL_Shadow          ; E5B2
    AND #$7F                    ; E5B4
    AND #$FB                    ; E5B6
    STA PPUCTRL                 ; E5B8
    LDA #$3F                    ; E5BB
    STA PPUADDR                 ; E5BD
    LDA #$00                    ; E5C0
    STA PPUADDR                 ; E5C2
    LDA #$01                    ; E5C5
    STA VT_DMACTRL              ; E5C7
    LDA #$04                    ; E5CA
    STA OAMDMA                  ; E5CC
    RTS                         ; E5CF
    .byte $A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$A9,$3F,$8D,$06,$20,$A9,$01
    .byte $8D,$06,$20,$A9,$01,$8D,$34,$40,$A9,$04,$8D,$14,$40,$A9,$3F,$8D
    .byte $06,$20,$A9,$FF,$8D,$06,$20,$AD,$FF,$04,$8D,$07,$20,$60
FlushVramQueue:
    LDY VramQueueRead           ; E5FE
    CPY VramQueueWrite          ; E600
    BEQ LE649                   ; E602
LE604:
    LDA VramQueue,Y             ; E604
    STA PPUADDR                 ; E607
    INY                         ; E60A
    LDA VramQueue,Y             ; E60B
    STA PPUADDR                 ; E60E
    INY                         ; E611
    LDA VramQueue,Y             ; E612
    AND #$80                    ; E615
    BEQ LE622                   ; E617
    .byte $A5,$18,$29,$7F,$09,$04,$8D,$00,$20
LE622:
    LDA VramQueue,Y             ; E622
    AND #$40                    ; E625
    BEQ LE632                   ; E627
    LDA PPUCTRL_Shadow          ; E629
    AND #$7F                    ; E62B
    AND #$FB                    ; E62D
    STA PPUCTRL                 ; E62F
LE632:
    LDA VramQueue,Y             ; E632
    AND #$3F                    ; E635
    TAX                         ; E637
    INY                         ; E638
LE639:
    LDA VramQueue,Y             ; E639
    STA PPUDATA                 ; E63C
    INY                         ; E63F
    DEX                         ; E640
    BPL LE639                   ; E641
    CPY VramQueueWrite          ; E643
    BNE LE604                   ; E645
    STY VramQueueRead           ; E647
LE649:
    RTS                         ; E649
JumpTableA:
    ASL A                       ; E64A
    TAY                         ; E64B
    INY                         ; E64C
    PLA                         ; E64D
    STA $10                     ; E64E
    PLA                         ; E650
    STA $11                     ; E651
    LDA ($10),Y                 ; E653
    STA $12                     ; E655
    INY                         ; E657
    LDA ($10),Y                 ; E658
    STA $13                     ; E65A
    JMP ($0012)                 ; E65C
    .byte $85,$2F,$A9,$00,$85,$2E,$60,$A5,$2F,$29,$F0,$18,$69,$10,$85,$2F
    .byte $A9,$00,$85,$2E,$60,$E6,$2F,$A9,$00,$85,$2E,$60,$85,$2E,$60,$A5
    .byte $2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E68B
    STA VT_PRG_8000             ; E68D
    RTS                         ; E690
MapRomA000:
    LDA AddrA000Bank            ; E691
    STA VT_PRG_A000             ; E693
    RTS                         ; E696
WriteChrBanks:
    LDA ChrBank0000             ; E697
    STA VT_CHR_0000             ; E699
    LDA ChrBank0800             ; E69C
    STA VT_CHR_0800             ; E69E
    LDA ChrBank1000             ; E6A1
    STA VT_CHR_1000             ; E6A3
    LDA ChrBank1400             ; E6A6
    STA VT_CHR_1400             ; E6A8
    LDA ChrBank1800             ; E6AB
    STA VT_CHR_1800             ; E6AD
    LDA ChrBank1C00             ; E6B0
    STA VT_CHR_1C00             ; E6B2
    RTS                         ; E6B5
    .byte $20,$BA,$E6,$60
ReadPadsTwice:
    LDX #$00                    ; E6BA
    JSR ReadPadsRaw             ; E6BC
    LDX #$02                    ; E6BF
    JSR ReadPadsRaw             ; E6C1
    LDA $00                     ; E6C4
    CMP $02                     ; E6C6
    BNE ClearPads               ; E6C8
    LDA $01                     ; E6CA
    CMP $03                     ; E6CC
    BNE ClearPads               ; E6CE
    LDX #$00                    ; E6D0
    JSR UpdatePadEdges          ; E6D2
    INX                         ; E6D5
UpdatePadEdges:
    LDA $00,X                   ; E6D6
    STA $0F                     ; E6D8
    EOR PadHeld,X               ; E6DA
    AND $00,X                   ; E6DC
    STA PadPressed,X            ; E6DE
    LDA $0F                     ; E6E0
    STA PadHeld,X               ; E6E2
    RTS                         ; E6E4
ClearPads:
    LDA #$00                    ; E6E5
    STA PadHeld                 ; E6E7
    STA PadHeld2                ; E6E9
    STA PadPressed              ; E6EB
    STA PadPressed2             ; E6ED
    RTS                         ; E6EF
ReadPadsRaw:
    LDA #$01                    ; E6F0
    STA JOY1                    ; E6F2
    LDA #$00                    ; E6F5
    STA JOY1                    ; E6F7
    LDY #$08                    ; E6FA
LE6FC:
    LDA JOY1                    ; E6FC
    AND #$01                    ; E6FF
    STA $04                     ; E701
    LSR A                       ; E703
    ORA $04                     ; E704
    LSR A                       ; E706
    ROL $00,X                   ; E707
    LDA JOY2                    ; E709
    AND #$01                    ; E70C
    STA $05                     ; E70E
    LSR A                       ; E710
    ORA $05                     ; E711
    LSR A                       ; E713
    ROL $01,X                   ; E714
    DEY                         ; E716
    BNE LE6FC                   ; E717
    RTS                         ; E719
LE71A:
    RTS                         ; E71A
NmiVramBurst:
    LDA $87                     ; E71B
    AND #$10                    ; E71D
    BEQ LE71A                   ; E71F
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
LE7C4:
    RTS                         ; E7C4
LE7C5:
    LDA $87                     ; E7C5
    AND #$20                    ; E7C7
    BEQ LE7C4                   ; E7C9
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
    .byte $0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60,$20,$69
    .byte $E8,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03,$C8,$A9
    .byte $01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99,$00,$03
    .byte $C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; E8CF
    STA $00                     ; E8D1
    LDA #$00                    ; E8D3
    STA $02                     ; E8D5
    LDA #$04                    ; E8D7
    STA $03                     ; E8D9
    LDA #$40                    ; E8DB
    STA $06                     ; E8DD
    LDA #$00                    ; E8DF
    STA $07                     ; E8E1
    JSR FillMemory              ; E8E3
    RTS                         ; E8E6
    .byte $A9,$00,$85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02
    .byte $88,$D0,$F3,$85,$03,$60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26
    .byte $00,$26,$01,$26,$02,$26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5
    .byte $05,$F0,$04,$90,$15,$B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5
    .byte $04,$85,$06,$A5,$07,$E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02
    .byte $26,$03,$88,$D0,$D2,$60,$A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01
    .byte $A9,$00,$85,$02,$85,$03,$B9,$65,$E9,$85,$04,$B9,$6A,$E9,$85,$05
    .byte $20,$FD,$E8,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$DB,$60,$10,$E8
    .byte $64,$0A,$01,$27,$03,$00,$00,$00,$A5,$96,$0A,$A8,$B9,$9C,$00,$18
    .byte $65,$0E,$99,$9C,$00,$B9,$9D,$00,$65,$0F,$99,$9D,$00,$60
LE985:
    LDX IRQEnable               ; E985
    BEQ LE991                   ; E987
    .byte $A5,$1F,$8D,$01,$41,$8D,$02,$41
LE991:
    LDA #$00                    ; E991
    STA VT_TIMER_IRQOFF,X       ; E993
    RTS                         ; E996
DrawSpriteAt:
    PHA                         ; E997
    STX $AA                     ; E998
    STY $A8                     ; E99A
    LDA #$00                    ; E99C
    STA $AD                     ; E99E
    LDA #$0C                    ; E9A0
    STA $B2                     ; E9A2
    PLA                         ; E9A4
    JSR DrawSpriteByIndex       ; E9A5
    RTS                         ; E9A8
LE9A9:
    STA $52                     ; E9A9
    LDA #$00                    ; E9AB
    STA $55                     ; E9AD
    JSR LoadStage               ; E9AF
    RTS                         ; E9B2
    .byte $85,$5C,$A5,$8D,$85,$5E,$A5,$8C,$4A,$4A,$4A,$4A,$85,$62,$A5,$8F
    .byte $85,$5F,$A5,$8E,$4A,$4A,$4A,$4A,$85,$63,$20,$61,$EF,$60,$4C,$A1
    .byte $F4
ScreenOn:
    LDA PPUMASK_Shadow          ; E9D4
    ORA #$1E                    ; E9D6
    STA PPUMASK_Shadow          ; E9D8
    RTS                         ; E9DA
ScreenOff:
    JSR ClearPaletteBuffer      ; E9DB
    LDA PPUMASK_Shadow          ; E9DE
    AND #$F7                    ; E9E0
    AND #$EF                    ; E9E2
    STA PPUMASK_Shadow          ; E9E4
    RTS                         ; E9E6
    .byte $A5,$18,$09,$20,$85,$18,$60,$A5,$18,$29,$DF,$85,$18,$60,$A9,$FE
    .byte $8D,$CD,$05,$60,$8D,$CD,$05,$60
LE9FF:
    JMP ClrACTFun               ; E9FF
LEA02:
    JMP ReadPadsTwice           ; EA02
EndFrame:
    JSR RandomNext              ; EA05
    LDA PadPressed              ; EA08
    BEQ LEA0F                   ; EA0A
    JSR RandomNext              ; EA0C
LEA0F:
    LDA NMIFlag                 ; EA0F
    AND #$7F                    ; EA11
    STA NMIFlag                 ; EA13
    JSR WaitNMI                 ; EA15
    LDA NMIFlag                 ; EA18
    ORA #$80                    ; EA1A
    STA NMIFlag                 ; EA1C
    RTS                         ; EA1E
    .byte $A5,$04,$85,$00,$A5,$05,$85,$01,$A5,$02,$85,$11,$A5,$03,$85,$13
    .byte $A5,$06,$85,$12,$A5,$07,$85,$14,$20,$18,$ED,$A5,$01,$85,$05,$A5
    .byte $00,$85,$04,$A5,$11,$85,$02,$A5,$13,$85,$03,$A5,$12,$85,$07,$A5
    .byte $14,$85,$06,$20,$AB,$ED,$60
LoadStage:
    LDA #$00                    ; EA56
    STA $87                     ; EA58
    LDA PPUCTRL_Shadow          ; EA5A
    AND #$7F                    ; EA5C
    STA PPUCTRL                 ; EA5E
    LDA PPUMASK_Shadow          ; EA61
    AND #$F7                    ; EA63
    AND #$EF                    ; EA65
    STA PPUMASK                 ; EA67
    JSR ClearPaletteBuffer      ; EA6A
    JSR WaitVBlankStart         ; EA6D
    JSR LE5B2                   ; EA70
    LDA Reg4106_Shadow          ; EA73
    STA VT_4106                 ; EA75
    LDA $52                     ; EA78
    ASL A                       ; EA7A
    TAY                         ; EA7B
    LDA LC001,Y                 ; EA7C
    STA $04                     ; EA7F
    LDA LC002,Y                 ; EA81
    STA $05                     ; EA84
    BCC LEA92                   ; EA86
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LEA92:
    LDY #$00                    ; EA92
    LDA ($04),Y                 ; EA94
    STA $4A                     ; EA96
    INY                         ; EA98
    LDA ($04),Y                 ; EA99
    STA $4B                     ; EA9B
    INY                         ; EA9D
    LDA ($04),Y                 ; EA9E
    STA $57                     ; EAA0
    INY                         ; EAA2
    LDA ($04),Y                 ; EAA3
    STA $56                     ; EAA5
    INY                         ; EAA7
    LDA ($04),Y                 ; EAA8
    STA $4C                     ; EAAA
    INY                         ; EAAC
    LDA ($04),Y                 ; EAAD
    STA $4D                     ; EAAF
    INY                         ; EAB1
    LDA ($04),Y                 ; EAB2
    STA $53                     ; EAB4
    INY                         ; EAB6
    LDA ($04),Y                 ; EAB7
    STA $54                     ; EAB9
    INY                         ; EABB
    LDA ($04),Y                 ; EABC
    STA $4E                     ; EABE
    INY                         ; EAC0
    LDA ($04),Y                 ; EAC1
    STA $4F                     ; EAC3
    INY                         ; EAC5
    LDA ($04),Y                 ; EAC6
    STA $50                     ; EAC8
    INY                         ; EACA
    LDA ($04),Y                 ; EACB
    STA $51                     ; EACD
    LDA Reg2010_Shadow          ; EACF
    AND #$6D                    ; EAD1
    ORA #$04                    ; EAD3
    ORA $4B                     ; EAD5
    STA Reg2010_Shadow          ; EAD7
    STA VT_GFXCTRL1             ; EAD9
    LDA Reg2010_Shadow          ; EADC
    AND #$10                    ; EADE
    BEQ LEAF8                   ; EAE0
    .byte $A5,$48,$18,$69,$00,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00
    .byte $0A,$18,$65,$4D,$85,$4D
LEAF8:
    LDA Reg2010_Shadow          ; EAF8
    AND #$10                    ; EAFA
    BNE LEB1A                   ; EAFC
    LDA LaunchChrBase           ; EAFE
    CLC                         ; EB00
    ADC #$00                    ; EB01
    ASL A                       ; EB03
    ASL A                       ; EB04
    ASL A                       ; EB05
    ASL A                       ; EB06
    CLC                         ; EB07
    ADC $4C                     ; EB08
    STA $4C                     ; EB0A
    LDA LaunchChrBase           ; EB0C
    CLC                         ; EB0E
    ADC #$00                    ; EB0F
    ASL A                       ; EB11
    ASL A                       ; EB12
    ASL A                       ; EB13
    ASL A                       ; EB14
    CLC                         ; EB15
    ADC $4D                     ; EB16
    STA $4D                     ; EB18
LEB1A:
    LDA $4C                     ; EB1A
    STA ChrBank0000             ; EB1C
    LDA $4D                     ; EB1E
    STA ChrBank0800             ; EB20
    JSR WriteChrBanks           ; EB22
    LDA Reg2018_Shadow          ; EB25
    AND #$F7                    ; EB27
    ORA $53                     ; EB29
    STA Reg2018_Shadow          ; EB2B
    STA VT_CHR_VA18             ; EB2D
    JSR DrawStageNametables     ; EB30
    LDA $50                     ; EB33
    STA $04                     ; EB35
    LDA $51                     ; EB37
    STA $05                     ; EB39
    LDY #$00                    ; EB3B
    LDX #$00                    ; EB3D
LEB3F:
    LDA ($04),Y                 ; EB3F
    STA PaletteBuffer,X         ; EB41
    INY                         ; EB44
    LDA ($04),Y                 ; EB45
    STA $0480,X                 ; EB47
    INY                         ; EB4A
    INX                         ; EB4B
    CPX #$10                    ; EB4C
    BNE LEB3F                   ; EB4E
    LDX #$00                    ; EB50
LEB52:
    LDA ($04),Y                 ; EB52
    STA $0420,X                 ; EB54
    INY                         ; EB57
    LDA ($04),Y                 ; EB58
    STA $04A0,X                 ; EB5A
    INY                         ; EB5D
    INX                         ; EB5E
    CPX #$10                    ; EB5F
    BNE LEB52                   ; EB61
    LDX #$00                    ; EB63
LEB65:
    LDA ($04),Y                 ; EB65
    STA $0440,X                 ; EB67
    INY                         ; EB6A
    LDA ($04),Y                 ; EB6B
    STA $04C0,X                 ; EB6D
    INY                         ; EB70
    INX                         ; EB71
    CPX #$10                    ; EB72
    BNE LEB65                   ; EB74
    LDX #$00                    ; EB76
LEB78:
    LDA ($04),Y                 ; EB78
    STA $0460,X                 ; EB7A
    INY                         ; EB7D
    LDA ($04),Y                 ; EB7E
    STA $04E0,X                 ; EB80
    INY                         ; EB83
    INX                         ; EB84
    CPX #$10                    ; EB85
    BNE LEB78                   ; EB87
    LDA PaletteBuffer           ; EB89
    STA $0408                   ; EB8C
    STA $0410                   ; EB8F
    STA $0418                   ; EB92
    LDA $55                     ; EB95
    AND #$03                    ; EB97
    STA $0F                     ; EB99
    LDA PPUCTRL_Shadow          ; EB9B
    AND #$FC                    ; EB9D
    ORA $0F                     ; EB9F
    STA PPUCTRL_Shadow          ; EBA1
    LDA $58                     ; EBA3
    AND #$0F                    ; EBA5
    ASL A                       ; EBA7
    ASL A                       ; EBA8
    ASL A                       ; EBA9
    ASL A                       ; EBAA
    STA ScrollY                 ; EBAB
    LDA $59                     ; EBAD
    AND #$0F                    ; EBAF
    ASL A                       ; EBB1
    ASL A                       ; EBB2
    ASL A                       ; EBB3
    ASL A                       ; EBB4
    STA ScrollX                 ; EBB5
    LDA $58                     ; EBB7
    AND #$10                    ; EBB9
    LSR A                       ; EBBB
    LSR A                       ; EBBC
    LSR A                       ; EBBD
    STA $0F                     ; EBBE
    LDA $59                     ; EBC0
    AND #$10                    ; EBC2
    LSR A                       ; EBC4
    LSR A                       ; EBC5
    LSR A                       ; EBC6
    LSR A                       ; EBC7
    ORA $0F                     ; EBC8
    CLC                         ; EBCA
    ADC #$00                    ; EBCB
    AND #$03                    ; EBCD
    STA $0F                     ; EBCF
    LDA PPUCTRL_Shadow          ; EBD1
    AND #$FC                    ; EBD3
    ORA $0F                     ; EBD5
    STA PPUCTRL_Shadow          ; EBD7
    JSR WaitVBlankStart         ; EBD9
    JSR LE5B2                   ; EBDC
    LDA ScrollX                 ; EBDF
    STA PPUSCROLL               ; EBE1
    LDA ScrollY                 ; EBE4
    STA PPUSCROLL               ; EBE6
    LDA Reg2010_Shadow          ; EBE9
    STA VT_GFXCTRL1             ; EBEB
    LDA PPUCTRL_Shadow          ; EBEE
    STA PPUCTRL                 ; EBF0
    LDA PPUMASK_Shadow          ; EBF3
    STA PPUMASK                 ; EBF5
    RTS                         ; EBF8
DrawStageNametables:
    LDA $4A                     ; EBF9
    AND #$03                    ; EBFB
    JSR JumpTableA              ; EBFD
    .word DrawNametablesLayout0 ; EC00
    .word DrawNametablesLayout1 ; EC02
    .word DrawNametablesLayout2 ; EC04
    .word DrawNametablesLayout3 ; EC06
DrawNametablesLayout0:
    LDA #$00                    ; EC08
    STA $17                     ; EC0A
    LDA #$00                    ; EC0C
    STA $00                     ; EC0E
    LDA #$20                    ; EC10
    STA $01                     ; EC12
    JSR DrawNametable           ; EC14
    RTS                         ; EC17
DrawNametablesLayout1:
    LDA #$00                    ; EC18
    STA $17                     ; EC1A
    LDA #$00                    ; EC1C
    STA $00                     ; EC1E
    LDA #$20                    ; EC20
    STA $01                     ; EC22
    JSR DrawNametable           ; EC24
    LDA #$01                    ; EC27
    STA $17                     ; EC29
    LDA #$00                    ; EC2B
    STA $00                     ; EC2D
    LDA #$2C                    ; EC2F
    STA $01                     ; EC31
    JSR DrawNametable           ; EC33
    RTS                         ; EC36
DrawNametablesLayout2:
    LDA #$00                    ; EC37
    STA $17                     ; EC39
    LDA #$00                    ; EC3B
    STA $00                     ; EC3D
    LDA #$20                    ; EC3F
    STA $01                     ; EC41
    JSR DrawNametable           ; EC43
    LDA #$01                    ; EC46
    STA $17                     ; EC48
    LDA #$00                    ; EC4A
    STA $00                     ; EC4C
    LDA #$2C                    ; EC4E
    STA $01                     ; EC50
    JSR DrawNametable           ; EC52
    RTS                         ; EC55
DrawNametablesLayout3:
    LDA #$00                    ; EC56
    STA $17                     ; EC58
    LDA #$00                    ; EC5A
    STA $00                     ; EC5C
    LDA #$20                    ; EC5E
    STA $01                     ; EC60
    JSR DrawNametable           ; EC62
    RTS                         ; EC65
DrawNametable:
    LDA $4E                     ; EC66
    CLC                         ; EC68
    ADC $17                     ; EC69
    STA $06                     ; EC6B
    LDA $4F                     ; EC6D
    ADC #$00                    ; EC6F
    STA $07                     ; EC71
    LSR $06                     ; EC73
    ROR $07                     ; EC75
    LSR $06                     ; EC77
    ROR $07                     ; EC79
    LSR $06                     ; EC7B
    ROR $07                     ; EC7D
    LDA #$03                    ; EC7F
    CLC                         ; EC81
    ADC $06                     ; EC82
    STA $02                     ; EC84
    LDA #$00                    ; EC86
    CLC                         ; EC88
    ADC $07                     ; EC89
    STA $03                     ; EC8B
    LDA $02                     ; EC8D
    STA Addr8000Bank            ; EC8F
    JSR MapRom8000              ; EC91
    LDA $4E                     ; EC94
    CLC                         ; EC96
    ADC $17                     ; EC97
    AND #$07                    ; EC99
    STA $07                     ; EC9B
    LDA $4F                     ; EC9D
    ADC #$00                    ; EC9F
    STA $06                     ; ECA1
    ASL $07                     ; ECA3
    ASL $07                     ; ECA5
    LDA $07                     ; ECA7
    CLC                         ; ECA9
    ADC #$80                    ; ECAA
    STA $05                     ; ECAC
    LDA $06                     ; ECAE
    STA $04                     ; ECB0
    LDA $01                     ; ECB2
    STA PPUADDR                 ; ECB4
    LDA $00                     ; ECB7
    STA PPUADDR                 ; ECB9
    LDA #$00                    ; ECBC
    STA $06                     ; ECBE
    LDA #$04                    ; ECC0
    STA $07                     ; ECC2
    LDY #$00                    ; ECC4
LECC6:
    LDA ($04),Y                 ; ECC6
    STA PPUDATA                 ; ECC8
    LDA $04                     ; ECCB
    CLC                         ; ECCD
    ADC #$01                    ; ECCE
    STA $04                     ; ECD0
    LDA $05                     ; ECD2
    ADC #$00                    ; ECD4
    STA $05                     ; ECD6
    LDA $06                     ; ECD8
    SEC                         ; ECDA
    SBC #$01                    ; ECDB
    STA $06                     ; ECDD
    LDA $07                     ; ECDF
    SBC #$00                    ; ECE1
    STA $07                     ; ECE3
    LDA $06                     ; ECE5
    ORA $07                     ; ECE7
    BNE LECC6                   ; ECE9
    LDA $04                     ; ECEB
    SEC                         ; ECED
    SBC #$40                    ; ECEE
    STA $04                     ; ECF0
    LDA $05                     ; ECF2
    SBC #$00                    ; ECF4
    STA $05                     ; ECF6
    LDA $01                     ; ECF8
    AND #$04                    ; ECFA
    STA $00                     ; ECFC
    LDA $01                     ; ECFE
    AND #$08                    ; ED00
    LSR A                       ; ED02
    ORA $00                     ; ED03
    ASL A                       ; ED05
    ASL A                       ; ED06
    ASL A                       ; ED07
    ASL A                       ; ED08
    TAX                         ; ED09
    LDY #$00                    ; ED0A
LED0C:
    LDA ($04),Y                 ; ED0C
    STA $0140,X                 ; ED0E
    INX                         ; ED11
    INY                         ; ED12
    CPY #$40                    ; ED13
    BNE LED0C                   ; ED15
    RTS                         ; ED17
QueueScreenBlock:
    TYA                         ; ED18
    PHA                         ; ED19
    TXA                         ; ED1A
    PHA                         ; ED1B
    LDA Addr8000Bank            ; ED1C
    PHA                         ; ED1E
    LDA $05                     ; ED1F
    LSR A                       ; ED21
    LSR A                       ; ED22
    CLC                         ; ED23
    ADC $4E                     ; ED24
    LSR A                       ; ED26
    LSR A                       ; ED27
    LSR A                       ; ED28
    CLC                         ; ED29
    ADC #$03                    ; ED2A
    STA Addr8000Bank            ; ED2C
    JSR MapRom8000              ; ED2E
    LDA $05                     ; ED31
    AND #$03                    ; ED33
    STA $01                     ; ED35
    LDA $05                     ; ED37
    LSR A                       ; ED39
    LSR A                       ; ED3A
    CLC                         ; ED3B
    ADC $4E                     ; ED3C
    AND #$07                    ; ED3E
    ASL A                       ; ED40
    ASL A                       ; ED41
    CLC                         ; ED42
    ADC $01                     ; ED43
    CLC                         ; ED45
    ADC #$80                    ; ED46
    STA $05                     ; ED48
    LDA $03                     ; ED4A
    CLC                         ; ED4C
    AND #$0F                    ; ED4D
    ADC #$20                    ; ED4F
    STA $03                     ; ED51
    LDX #$00                    ; ED53
LED55:
    LDY #$00                    ; ED55
    TXA                         ; ED57
    PHA                         ; ED58
    LDX VramQueueWrite          ; ED59
    LDA $03                     ; ED5B
    STA VramQueue,X             ; ED5D
    INX                         ; ED60
    LDA $02                     ; ED61
    STA VramQueue,X             ; ED63
    INX                         ; ED66
    LDA $06                     ; ED67
    SEC                         ; ED69
    SBC #$01                    ; ED6A
    ORA #$40                    ; ED6C
    STA VramQueue,X             ; ED6E
    INX                         ; ED71
LED72:
    LDA ($04),Y                 ; ED72
    STA VramQueue,X             ; ED74
    INX                         ; ED77
    INY                         ; ED78
    CPY $06                     ; ED79
    BNE LED72                   ; ED7B
    STX VramQueueWrite          ; ED7D
    PLA                         ; ED7F
    TAX                         ; ED80
    LDA $04                     ; ED81
    CLC                         ; ED83
    ADC #$20                    ; ED84
    STA $04                     ; ED86
    LDA $05                     ; ED88
    ADC #$00                    ; ED8A
    STA $05                     ; ED8C
    LDA $02                     ; ED8E
    CLC                         ; ED90
    ADC #$20                    ; ED91
    STA $02                     ; ED93
    LDA $03                     ; ED95
    ADC #$00                    ; ED97
    STA $03                     ; ED99
    INX                         ; ED9B
    CPX $07                     ; ED9C
    BNE LED55                   ; ED9E
    PLA                         ; EDA0
    STA Addr8000Bank            ; EDA1
    JSR MapRom8000              ; EDA3
    PLA                         ; EDA6
    TAX                         ; EDA7
    PLA                         ; EDA8
    TAY                         ; EDA9
    RTS                         ; EDAA
QueueScreenBlock_2:
    TYA                         ; EDAB
    PHA                         ; EDAC
    TXA                         ; EDAD
    PHA                         ; EDAE
    LDA Addr8000Bank            ; EDAF
    PHA                         ; EDB1
    LDA $05                     ; EDB2
    LSR A                       ; EDB4
    LSR A                       ; EDB5
    CLC                         ; EDB6
    ADC $4E                     ; EDB7
    LSR A                       ; EDB9
    LSR A                       ; EDBA
    LSR A                       ; EDBB
    CLC                         ; EDBC
    ADC #$03                    ; EDBD
    STA Addr8000Bank            ; EDBF
    JSR MapRom8000              ; EDC1
    LDX #$00                    ; EDC4
    LDY #$00                    ; EDC6
CopyScreenAttribute:
    TYA                         ; EDC8
    PHA                         ; EDC9
    STA $17                     ; EDCA
    CLC                         ; EDCC
    ADC $04                     ; EDCD
    STA $00                     ; EDCF
    LDA $05                     ; EDD1
    ADC #$00                    ; EDD3
    AND #$03                    ; EDD5
    STA $01                     ; EDD7
    LSR $01                     ; EDD9
    ROR $00                     ; EDDB
    LSR $01                     ; EDDD
    ROR $00                     ; EDDF
    LSR $01                     ; EDE1
    ROR $00                     ; EDE3
    LSR $01                     ; EDE5
    ROR $00                     ; EDE7
    LSR $01                     ; EDE9
    ROR $00                     ; EDEB
    LSR $01                     ; EDED
    ROR $00                     ; EDEF
    LSR $01                     ; EDF1
    ROR $00                     ; EDF3
    ASL $00                     ; EDF5
    ASL $00                     ; EDF7
    ASL $00                     ; EDF9
    LDA $04                     ; EDFB
    CLC                         ; EDFD
    ADC $17                     ; EDFE
    AND #$1F                    ; EE00
    LSR A                       ; EE02
    LSR A                       ; EE03
    CLC                         ; EE04
    ADC $00                     ; EE05
    CLC                         ; EE07
    ADC #$C0                    ; EE08
    STA $00                     ; EE0A
    LDA #$03                    ; EE0C
    STA $01                     ; EE0E
    LDA $05                     ; EE10
    LSR A                       ; EE12
    LSR A                       ; EE13
    CLC                         ; EE14
    ADC $4E                     ; EE15
    AND #$07                    ; EE17
    ASL A                       ; EE19
    ASL A                       ; EE1A
    CLC                         ; EE1B
    ADC $01                     ; EE1C
    CLC                         ; EE1E
    ADC #$80                    ; EE1F
    STA $01                     ; EE21
    LDY #$00                    ; EE23
    LDA ($00),Y                 ; EE25
    STA $0E                     ; EE27
    LDA $04                     ; EE29
    CLC                         ; EE2B
    ADC $17                     ; EE2C
    AND #$40                    ; EE2E
    LSR A                       ; EE30
    LSR A                       ; EE31
    LSR A                       ; EE32
    LSR A                       ; EE33
    LSR A                       ; EE34
    STA $0F                     ; EE35
    LDA $04                     ; EE37
    CLC                         ; EE39
    ADC $17                     ; EE3A
    AND #$02                    ; EE3C
    LSR A                       ; EE3E
    CLC                         ; EE3F
    ADC $0F                     ; EE40
    TAY                         ; EE42
    LDA $0E                     ; EE43
    AND LEF3D,Y                 ; EE45
LEE48:
    CPY #$00                    ; EE48
    BEQ LEE52                   ; EE4A
    LSR A                       ; EE4C
    LSR A                       ; EE4D
    DEY                         ; EE4E
    JMP LEE48                   ; EE4F
LEE52:
    STA $0F                     ; EE52
    PLA                         ; EE54
    TAY                         ; EE55
    CLC                         ; EE56
    ADC $02                     ; EE57
    STA $00                     ; EE59
    LDA $03                     ; EE5B
    ADC #$00                    ; EE5D
    AND #$03                    ; EE5F
    STA $01                     ; EE61
    TXA                         ; EE63
    PHA                         ; EE64
    TYA                         ; EE65
    PHA                         ; EE66
    LSR $01                     ; EE67
    ROR $00                     ; EE69
    LSR $01                     ; EE6B
    ROR $00                     ; EE6D
    LSR $01                     ; EE6F
    ROR $00                     ; EE71
    LSR $01                     ; EE73
    ROR $00                     ; EE75
    LSR $01                     ; EE77
    ROR $00                     ; EE79
    LSR $01                     ; EE7B
    ROR $00                     ; EE7D
    LSR $01                     ; EE7F
    ROR $00                     ; EE81
    ASL $00                     ; EE83
    ASL $00                     ; EE85
    ASL $00                     ; EE87
    LDA $02                     ; EE89
    CLC                         ; EE8B
    ADC $17                     ; EE8C
    AND #$1F                    ; EE8E
    LSR A                       ; EE90
    LSR A                       ; EE91
    CLC                         ; EE92
    ADC $00                     ; EE93
    STA $00                     ; EE95
    LDA $03                     ; EE97
    AND #$04                    ; EE99
    ASL A                       ; EE9B
    ASL A                       ; EE9C
    ASL A                       ; EE9D
    ASL A                       ; EE9E
    CLC                         ; EE9F
    ADC $00                     ; EEA0
    TAX                         ; EEA2
    LDA $03                     ; EEA3
    AND #$FC                    ; EEA5
    CLC                         ; EEA7
    ADC #$03                    ; EEA8
    CLC                         ; EEAA
    ADC #$20                    ; EEAB
    STA $01                     ; EEAD
    LDA $00                     ; EEAF
    CLC                         ; EEB1
    ADC #$C0                    ; EEB2
    STA $00                     ; EEB4
    LDA $02                     ; EEB6
    CLC                         ; EEB8
    ADC $17                     ; EEB9
    AND #$40                    ; EEBB
    LSR A                       ; EEBD
    LSR A                       ; EEBE
    LSR A                       ; EEBF
    LSR A                       ; EEC0
    LSR A                       ; EEC1
    STA $0E                     ; EEC2
    LDA $02                     ; EEC4
    CLC                         ; EEC6
    ADC $17                     ; EEC7
    AND #$02                    ; EEC9
    LSR A                       ; EECB
    CLC                         ; EECC
    ADC $0E                     ; EECD
    ASL A                       ; EECF
    ASL A                       ; EED0
    CLC                         ; EED1
    ADC $0F                     ; EED2
    TAY                         ; EED4
    LDA $0140,X                 ; EED5
    AND LEF51,Y                 ; EED8
    ORA LEF41,Y                 ; EEDB
    STA $0140,X                 ; EEDE
    LDA $0140,X                 ; EEE1
    STA $0E                     ; EEE4
    LDX VramQueueWrite          ; EEE6
    LDA $01                     ; EEE8
    STA VramQueue,X             ; EEEA
    INX                         ; EEED
    LDA $00                     ; EEEE
    STA VramQueue,X             ; EEF0
    INX                         ; EEF3
    LDA #$40                    ; EEF4
    STA VramQueue,X             ; EEF6
    INX                         ; EEF9
    LDA $0E                     ; EEFA
    STA VramQueue,X             ; EEFC
    INX                         ; EEFF
    STX VramQueueWrite          ; EF00
    PLA                         ; EF02
    TAY                         ; EF03
    PLA                         ; EF04
    TAX                         ; EF05
    INY                         ; EF06
    INY                         ; EF07
    CPY $06                     ; EF08
    BEQ LEF0F                   ; EF0A
    JMP CopyScreenAttribute     ; EF0C
LEF0F:
    LDA $04                     ; EF0F
    CLC                         ; EF11
    ADC #$40                    ; EF12
    STA $04                     ; EF14
    LDA $05                     ; EF16
    ADC #$00                    ; EF18
    STA $05                     ; EF1A
    LDA $02                     ; EF1C
    CLC                         ; EF1E
    ADC #$40                    ; EF1F
    STA $02                     ; EF21
    LDA $03                     ; EF23
    ADC #$00                    ; EF25
    STA $03                     ; EF27
    INX                         ; EF29
    INX                         ; EF2A
    CPX $07                     ; EF2B
    BEQ LEF32                   ; EF2D
    .byte $4C,$C6,$ED
LEF32:
    PLA                         ; EF32
    STA Addr8000Bank            ; EF33
    JSR MapRom8000              ; EF35
    PLA                         ; EF38
    TAX                         ; EF39
    PLA                         ; EF3A
    TAY                         ; EF3B
    RTS                         ; EF3C
LEF3D:
    .byte $03,$0C,$30,$C0
LEF41:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEF51:
    .incbin "baserom.bin", $2AEF51, $0B92   ; 0% read by CPU
SetSpriteChrBanks:
    LSR $01                     ; FAE3
    ROR $00                     ; FAE5
    LSR $01                     ; FAE7
    ROR $00                     ; FAE9
    LSR $01                     ; FAEB
    ROR $00                     ; FAED
    LSR $01                     ; FAEF
    ROR $00                     ; FAF1
    LSR $01                     ; FAF3
    ROR $00                     ; FAF5
    LSR $01                     ; FAF7
    ROR $00                     ; FAF9
    LDA Reg2010_Shadow          ; FAFB
    AND #$08                    ; FAFD
    BEQ LFB0C                   ; FAFF
    .byte $A5,$48,$0A,$18,$69,$01,$18,$65,$00,$85,$00
LFB0C:
    LDA Reg2010_Shadow          ; FB0C
    AND #$08                    ; FB0E
    BNE LFB20                   ; FB10
    LDA LaunchChrBase           ; FB12
    ASL A                       ; FB14
    CLC                         ; FB15
    ADC #$01                    ; FB16
    ASL A                       ; FB18
    ASL A                       ; FB19
    ASL A                       ; FB1A
    CLC                         ; FB1B
    ADC $00                     ; FB1C
    STA $00                     ; FB1E
LFB20:
    LDA $B2                     ; FB20
    AND #$07                    ; FB22
    STA $01                     ; FB24
    LDA $B2                     ; FB26
    AND #$F0                    ; FB28
    LSR A                       ; FB2A
    LSR A                       ; FB2B
    LSR A                       ; FB2C
    LSR A                       ; FB2D
    LSR A                       ; FB2E
    LSR A                       ; FB2F
    TAY                         ; FB30
LFB31:
    LDA $00                     ; FB31
    STA a:ChrBank1000,Y         ; FB33
    INY                         ; FB36
    TYA                         ; FB37
    AND #$03                    ; FB38
    TAY                         ; FB3A
    INC $00                     ; FB3B
    DEC $01                     ; FB3D
    BNE LFB31                   ; FB3F
    RTS                         ; FB41
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$EE,$FB,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$04,$E8,$B1
    .byte $00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8
    .byte $9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04
    .byte $E8,$B1,$00,$C8,$9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00
    .byte $C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$48,$FB,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; FBFA
    LDA ($04),Y                 ; FBFC
    STA $06                     ; FBFE
    INY                         ; FC00
LFC01:
    LDX $38                     ; FC01
    LDA ($04),Y                 ; FC03
    CLC                         ; FC05
    ADC $A8                     ; FC06
    STA OAMBuffer,X             ; FC08
    INY                         ; FC0B
    LDA ($04),Y                 ; FC0C
    CLC                         ; FC0E
    ADC $AA                     ; FC0F
    STA $0203,X                 ; FC11
    INY                         ; FC14
    LDA $B2                     ; FC15
    AND #$F0                    ; FC17
    CLC                         ; FC19
    ADC ($04),Y                 ; FC1A
    STA $0201,X                 ; FC1C
    INY                         ; FC1F
    LDA $AD                     ; FC20
    AND #$21                    ; FC22
    EOR ($04),Y                 ; FC24
    STA $0202,X                 ; FC26
    INY                         ; FC29
    LDA $AA                     ; FC2A
    SEC                         ; FC2C
    SBC $0203,X                 ; FC2D
    BCS LFC34                   ; FC30
    EOR #$FF                    ; FC32
LFC34:
    CMP #$80                    ; FC34
    BCC LFC3D                   ; FC36
    .byte $A9,$F4,$9D,$00,$02
LFC3D:
    LDA $38                     ; FC3D
    CLC                         ; FC3F
    ADC #$C4                    ; FC40
    STA $38                     ; FC42
    DEC $06                     ; FC44
    BNE LFC01                   ; FC46
    RTS                         ; FC48
ClrACTFun:
    LDA #$F8                    ; FC49
    STA OAMBuffer               ; FC4B
    STA $0204                   ; FC4E
    STA $0208                   ; FC51
    STA $020C                   ; FC54
    STA $0210                   ; FC57
    STA $0214                   ; FC5A
    STA $0218                   ; FC5D
    STA $021C                   ; FC60
    STA $0220                   ; FC63
    STA $0224                   ; FC66
    STA $0228                   ; FC69
    STA $022C                   ; FC6C
    STA $0230                   ; FC6F
    STA $0234                   ; FC72
    STA $0238                   ; FC75
    STA $023C                   ; FC78
    STA $0240                   ; FC7B
    STA $0244                   ; FC7E
    STA $0248                   ; FC81
    STA $024C                   ; FC84
    STA $0250                   ; FC87
    STA $0254                   ; FC8A
    STA $0258                   ; FC8D
    STA $025C                   ; FC90
    STA $0260                   ; FC93
    STA $0264                   ; FC96
    STA $0268                   ; FC99
    STA $026C                   ; FC9C
    STA $0270                   ; FC9F
    STA $0274                   ; FCA2
    STA $0278                   ; FCA5
    STA $027C                   ; FCA8
    STA $0280                   ; FCAB
    STA $0284                   ; FCAE
    STA $0288                   ; FCB1
    STA $028C                   ; FCB4
    STA $0290                   ; FCB7
    STA $0294                   ; FCBA
    STA $0298                   ; FCBD
    STA $029C                   ; FCC0
    STA $02A0                   ; FCC3
    STA $02A4                   ; FCC6
    STA $02A8                   ; FCC9
    STA $02AC                   ; FCCC
    STA $02B0                   ; FCCF
    STA $02B4                   ; FCD2
    STA $02B8                   ; FCD5
    STA $02BC                   ; FCD8
    STA $02C0                   ; FCDB
    STA $02C4                   ; FCDE
    STA $02C8                   ; FCE1
    STA $02CC                   ; FCE4
    STA $02D0                   ; FCE7
    STA $02D4                   ; FCEA
    STA $02D8                   ; FCED
    STA $02DC                   ; FCF0
    STA $02E0                   ; FCF3
    STA $02E4                   ; FCF6
    STA $02E8                   ; FCF9
    STA $02EC                   ; FCFC
    STA $02F0                   ; FCFF
    STA $02F4                   ; FD02
    STA $02F8                   ; FD05
    STA $02FC                   ; FD08
    LDA $38                     ; FD0B
    CLC                         ; FD0D
    ADC #$4C                    ; FD0E
    STA $38                     ; FD10
    RTS                         ; FD12
DrawSpriteByIndex:
    ASL A                       ; FD13
    TAY                         ; FD14
    LDA $8001,Y                 ; FD15
    STA $04                     ; FD18
    LDA $8002,Y                 ; FD1A
    STA $05                     ; FD1D
    BCC LFD2B                   ; FD1F
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LFD2B:
    JSR DrawSpriteRecord        ; FD2B
    RTS                         ; FD2E
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FD2F
    JSR LoadPaletteBlock1       ; FD32
    JSR LoadPaletteBlock2       ; FD35
    JSR LoadPaletteBlock3       ; FD38
    RTS                         ; FD3B
LoadPaletteBlock0:
    LDY #$00                    ; FD3C
    LDX #$00                    ; FD3E
    JSR CopyPaletteBlock        ; FD40
    RTS                         ; FD43
LoadPaletteBlock1:
    LDY #$10                    ; FD44
    LDX #$04                    ; FD46
    JSR CopyPaletteBlock        ; FD48
    RTS                         ; FD4B
LoadPaletteBlock2:
    LDY #$20                    ; FD4C
    LDX #$08                    ; FD4E
    JSR CopyPaletteBlock        ; FD50
    RTS                         ; FD53
LoadPaletteBlock3:
    LDY #$30                    ; FD54
    LDX #$0C                    ; FD56
    JSR CopyPaletteBlock        ; FD58
    RTS                         ; FD5B
CopyPaletteBlock:
    LDA ($04),Y                 ; FD5C
    STA $0410,X                 ; FD5E
    INY                         ; FD61
    LDA ($04),Y                 ; FD62
    STA $0411,X                 ; FD64
    INY                         ; FD67
    LDA ($04),Y                 ; FD68
    STA $0412,X                 ; FD6A
    INY                         ; FD6D
    LDA ($04),Y                 ; FD6E
    STA $0413,X                 ; FD70
    INY                         ; FD73
    LDA ($04),Y                 ; FD74
    STA $0430,X                 ; FD76
    INY                         ; FD79
    LDA ($04),Y                 ; FD7A
    STA $0431,X                 ; FD7C
    INY                         ; FD7F
    LDA ($04),Y                 ; FD80
    STA $0432,X                 ; FD82
    INY                         ; FD85
    LDA ($04),Y                 ; FD86
    STA $0433,X                 ; FD88
    INY                         ; FD8B
    LDA ($04),Y                 ; FD8C
    STA $0450,X                 ; FD8E
    INY                         ; FD91
    LDA ($04),Y                 ; FD92
    STA $0451,X                 ; FD94
    INY                         ; FD97
    LDA ($04),Y                 ; FD98
    STA $0452,X                 ; FD9A
    INY                         ; FD9D
    LDA ($04),Y                 ; FD9E
    STA $0453,X                 ; FDA0
    INY                         ; FDA3
    LDA ($04),Y                 ; FDA4
    STA $0470,X                 ; FDA6
    INY                         ; FDA9
    LDA ($04),Y                 ; FDAA
    STA $0471,X                 ; FDAC
    INY                         ; FDAF
    LDA ($04),Y                 ; FDB0
    STA $0472,X                 ; FDB2
    INY                         ; FDB5
    LDA ($04),Y                 ; FDB6
    STA $0473,X                 ; FDB8
    LDA PaletteBuffer,X         ; FDBB
    STA $0410,X                 ; FDBE
    RTS                         ; FDC1
ProMain:
    CLD                         ; FDC2
    SEI                         ; FDC3
    LDX #$FF                    ; FDC4
    TXS                         ; FDC6
    LDA #$00                    ; FDC7
    STA PPUCTRL                 ; FDC9
    STA PPUMASK                 ; FDCC
    STA PPUSCROLL               ; FDCF
    STA PPUSCROLL               ; FDD2
    STA VT_TIMER_IRQOFF         ; FDD5
    LDX #$02                    ; FDD8
LFDDA:
    BIT PPUSTATUS               ; FDDA
    BPL LFDDA                   ; FDDD
LFDDF:
    BIT PPUSTATUS               ; FDDF
    BMI LFDDF                   ; FDE2
    DEX                         ; FDE4
    BNE LFDDA                   ; FDE5
    LDA #$C0                    ; FDE7
    STA JOY2                    ; FDE9
    LDX #$00                    ; FDEC
    LDA #$3F                    ; FDEE
    STA PPUADDR                 ; FDF0
    LDA #$00                    ; FDF3
    STA PPUADDR                 ; FDF5
LFDF8:
    LDA #$3F                    ; FDF8
    STA PPUDATA                 ; FDFA
    DEX                         ; FDFD
    BNE LFDF8                   ; FDFE
    LDA #$20                    ; FE00
    STA PPUADDR                 ; FE02
    LDA #$00                    ; FE05
    STA PPUADDR                 ; FE07
    LDX #$00                    ; FE0A
    LDY #$00                    ; FE0C
LFE0E:
    LDA #$00                    ; FE0E
    STA PPUDATA                 ; FE10
    INY                         ; FE13
    BNE LFE0E                   ; FE14
    INX                         ; FE16
    CPX #$10                    ; FE17
    BNE LFE0E                   ; FE19
    LDA #$00                    ; FE1B
    LDX #$00                    ; FE1D
LFE1F:
    STA $00,X                   ; FE1F
    STA OAMBuffer,X             ; FE21
    STA VramQueue,X             ; FE24
    STA PaletteBuffer,X         ; FE27
    STA $0500,X                 ; FE2A
    STA $0600,X                 ; FE2D
    STA $0700,X                 ; FE30
    INX                         ; FE33
    BNE LFE1F                   ; FE34
    LDX #$00                    ; FE36
LFE38:
    LDA #$FF                    ; FE38
    STA $0201,X                 ; FE3A
    TXA                         ; FE3D
    CLC                         ; FE3E
    ADC #$04                    ; FE3F
    TAX                         ; FE41
    BNE LFE38                   ; FE42
    LDA $01FD                   ; FE44
    STA Reg2018_Shadow          ; FE47
    LDA $01FE                   ; FE49
    STA LaunchChrBase           ; FE4C
    LDA $01FF                   ; FE4E
    STA LaunchSubGame           ; FE51
    LDA #$00                    ; FE53
    STA SND_CHN                 ; FE55
    LDA #$C9                    ; FE58
    STA NMIFunPtr               ; FE5A
    LDA #$FE                    ; FE5C
    STA $3D                     ; FE5E
    LDA #$56                    ; FE60
    STA IRQFunPtr               ; FE62
    LDA #$FF                    ; FE64
    STA $3B                     ; FE66
    LDA #$00                    ; FE68
    STA IRQEnable               ; FE6A
    LDA #$FF                    ; FE6C
    STA PortC000Val             ; FE6E
    LDA #$80                    ; FE70
    STA PPUCTRL                 ; FE72
    LDA #$1E                    ; FE75
    STA PPUMASK                 ; FE77
    CLI                         ; FE7A
LFE7B:
    LDA #$80                    ; FE7B
    STA NMIFlag                 ; FE7D
    LDA #$88                    ; FE7F
    STA PPUCTRL_Shadow          ; FE81
    LDA #$00                    ; FE83
    STA PPUMASK_Shadow          ; FE85
    LDA #$00                    ; FE87
    STA Reg4106_Shadow          ; FE89
    LDA #$FE                    ; FE8B
    STA $05CD                   ; FE8D
    JSR ClrACTFun               ; FE90
    JSR LCAE7                   ; FE93
    LDA NMIFlag                 ; FE96
    AND #$7F                    ; FE98
    STA NMIFlag                 ; FE9A
    JSR WaitNMI                 ; FE9C
    JMP LFE7B                   ; FE9F
NMI:
    PHP                         ; FEA2
    PHA                         ; FEA3
    TXA                         ; FEA4
    PHA                         ; FEA5
    TYA                         ; FEA6
    PHA                         ; FEA7
    JSR JmpNMIFunPtr            ; FEA8
    LDA Addr8000Bank            ; FEAB
    PHA                         ; FEAD
    LDA #$04                    ; FEAE
    STA Addr8000Bank            ; FEB0
    JSR MapRom8000              ; FEB2
    JSR $935E                   ; FEB5
    PLA                         ; FEB8
    STA Addr8000Bank            ; FEB9
    JSR MapRom8000              ; FEBB
    PLA                         ; FEBE
    TAY                         ; FEBF
    PLA                         ; FEC0
    TAX                         ; FEC1
    PLA                         ; FEC2
    PLP                         ; FEC3
    RTI                         ; FEC4
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FEC5
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FEC9
    LDA #$00                    ; FECC
    STA $29                     ; FECE
    STA $2A                     ; FED0
    STA $2B                     ; FED2
    JSR LE985                   ; FED4
    LDA PPUCTRL_Shadow          ; FED7
    AND #$7F                    ; FED9
    STA PPUCTRL                 ; FEDB
    LDA PPUMASK_Shadow          ; FEDE
    AND #$E7                    ; FEE0
    STA PPUMASK                 ; FEE2
    LDA NMIFlag                 ; FEE5
    AND #$80                    ; FEE7
    BNE LFF1C                   ; FEE9
    LDA FrameCounter            ; FEEB
    CLC                         ; FEED
    ADC #$01                    ; FEEE
    STA FrameCounter            ; FEF0
    LDA $27                     ; FEF2
    ADC #$00                    ; FEF4
    STA $27                     ; FEF6
    LDA $28                     ; FEF8
    ADC #$00                    ; FEFA
    STA $28                     ; FEFC
    JSR WriteChrBanks           ; FEFE
    JSR NmiVramBurst            ; FF01
    JSR LE7C5                   ; FF04
    JSR FlushVramQueue          ; FF07
    JSR LE5B2                   ; FF0A
    LDA #$00                    ; FF0D
    STA VT_DMACTRL              ; FF0F
    LDA #$00                    ; FF12
    STA OAMADDR                 ; FF14
    LDA #$02                    ; FF17
    STA OAMDMA                  ; FF19
LFF1C:
    LDA ScrollX                 ; FF1C
    STA PPUSCROLL               ; FF1E
    LDA ScrollY                 ; FF21
    STA PPUSCROLL               ; FF23
    LDA Reg4106_Shadow          ; FF26
    STA VT_4106                 ; FF28
    LDA Reg2010_Shadow          ; FF2B
    STA VT_GFXCTRL1             ; FF2D
    LDA Reg2018_Shadow          ; FF30
    STA VT_CHR_VA18             ; FF32
    LDA PPUCTRL_Shadow          ; FF35
    ORA #$80                    ; FF37
    STA PPUCTRL                 ; FF39
    LDA PPUMASK_Shadow          ; FF3C
    STA PPUMASK                 ; FF3E
    RTS                         ; FF41
IRQ:
    PHP                         ; FF42
    PHA                         ; FF43
    TXA                         ; FF44
    PHA                         ; FF45
    TYA                         ; FF46
    PHA                         ; FF47
    JSR JmpIRQFunPtr            ; FF48
    PLA                         ; FF4B
    TAY                         ; FF4C
    PLA                         ; FF4D
    TAX                         ; FF4E
    PLA                         ; FF4F
    PLP                         ; FF50
    RTI                         ; FF51
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FF52
    .byte $60
    LDY #$0A                    ; FF56
LFF58:
    DEY                         ; FF58
    BNE LFF58                   ; FF59
    LDA #$00                    ; FF5B
    STA VT_TIMER_IRQOFF         ; FF5D
    LDA $1C                     ; FF60
    STA PPUADDR                 ; FF62
    LDA $1D                     ; FF65
    STA PPUADDR                 ; FF67
    LDA $22                     ; FF6A
    STA PPUSCROLL               ; FF6C
    LDA $23                     ; FF6F
    STA PPUSCROLL               ; FF71
    LDA $20                     ; FF74
    STA PPUCTRL                 ; FF76
    LDA $21                     ; FF79
    STA PPUMASK                 ; FF7B
    RTS                         ; FF7E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2,$FE,$C2,$FD,$42
    .byte $FF
