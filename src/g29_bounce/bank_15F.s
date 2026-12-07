; Bounce -- bank $15F, file $2BE000-$2BFFFF, CPU $E000-$FFFF
; code 2675 bytes, CPU data 58, graphics 0, untouched 5672
.segment "BANK_15F"

    .incbin "baserom.bin", $2BE000, $0529   ; never accessed in recorded play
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
    .byte $A5,$31,$8D,$08,$41,$60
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
    .byte $85,$5F,$A5,$8E,$4A,$4A,$4A,$4A,$85,$63,$20,$2A,$EF,$60,$4C,$6A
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
LoadStage:
    LDA #$00                    ; EA1F
    STA $87                     ; EA21
    LDA PPUCTRL_Shadow          ; EA23
    AND #$7F                    ; EA25
    STA PPUCTRL                 ; EA27
    LDA PPUMASK_Shadow          ; EA2A
    AND #$F7                    ; EA2C
    AND #$EF                    ; EA2E
    STA PPUMASK                 ; EA30
    JSR ClearPaletteBuffer      ; EA33
    JSR WaitVBlankStart         ; EA36
    JSR LE5B2                   ; EA39
    LDA Reg4106_Shadow          ; EA3C
    STA VT_4106                 ; EA3E
    LDA $52                     ; EA41
    ASL A                       ; EA43
    TAY                         ; EA44
    LDA LC001,Y                 ; EA45
    STA $04                     ; EA48
    LDA LC002,Y                 ; EA4A
    STA $05                     ; EA4D
    BCC LEA5B                   ; EA4F
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LEA5B:
    LDY #$00                    ; EA5B
    LDA ($04),Y                 ; EA5D
    STA $4A                     ; EA5F
    INY                         ; EA61
    LDA ($04),Y                 ; EA62
    STA $4B                     ; EA64
    INY                         ; EA66
    LDA ($04),Y                 ; EA67
    STA $57                     ; EA69
    INY                         ; EA6B
    LDA ($04),Y                 ; EA6C
    STA $56                     ; EA6E
    INY                         ; EA70
    LDA ($04),Y                 ; EA71
    STA $4C                     ; EA73
    INY                         ; EA75
    LDA ($04),Y                 ; EA76
    STA $4D                     ; EA78
    INY                         ; EA7A
    LDA ($04),Y                 ; EA7B
    STA $53                     ; EA7D
    INY                         ; EA7F
    LDA ($04),Y                 ; EA80
    STA $54                     ; EA82
    INY                         ; EA84
    LDA ($04),Y                 ; EA85
    STA $4E                     ; EA87
    INY                         ; EA89
    LDA ($04),Y                 ; EA8A
    STA $4F                     ; EA8C
    INY                         ; EA8E
    LDA ($04),Y                 ; EA8F
    STA $50                     ; EA91
    INY                         ; EA93
    LDA ($04),Y                 ; EA94
    STA $51                     ; EA96
    LDA Reg2010_Shadow          ; EA98
    AND #$6D                    ; EA9A
    ORA #$04                    ; EA9C
    ORA $4B                     ; EA9E
    STA Reg2010_Shadow          ; EAA0
    STA VT_GFXCTRL1             ; EAA2
    LDA Reg2010_Shadow          ; EAA5
    AND #$10                    ; EAA7
    BEQ LEAC1                   ; EAA9
    LDA LaunchChrBase           ; EAAB
    CLC                         ; EAAD
    ADC #$00                    ; EAAE
    ASL A                       ; EAB0
    CLC                         ; EAB1
    ADC $4C                     ; EAB2
    STA $4C                     ; EAB4
    LDA LaunchChrBase           ; EAB6
    CLC                         ; EAB8
    ADC #$00                    ; EAB9
    ASL A                       ; EABB
    CLC                         ; EABC
    ADC $4D                     ; EABD
    STA $4D                     ; EABF
LEAC1:
    LDA Reg2010_Shadow          ; EAC1
    AND #$10                    ; EAC3
    BNE LEAE3                   ; EAC5
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4C,$85,$4C,$A5,$48
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4D,$85,$4D
LEAE3:
    LDA $4C                     ; EAE3
    STA ChrBank0000             ; EAE5
    LDA $4D                     ; EAE7
    STA ChrBank0800             ; EAE9
    JSR WriteChrBanks           ; EAEB
    LDA Reg2018_Shadow          ; EAEE
    AND #$F7                    ; EAF0
    ORA $53                     ; EAF2
    STA Reg2018_Shadow          ; EAF4
    STA VT_CHR_VA18             ; EAF6
    JSR DrawStageNametables     ; EAF9
    LDA $50                     ; EAFC
    STA $04                     ; EAFE
    LDA $51                     ; EB00
    STA $05                     ; EB02
    LDY #$00                    ; EB04
    LDX #$00                    ; EB06
LEB08:
    LDA ($04),Y                 ; EB08
    STA PaletteBuffer,X         ; EB0A
    INY                         ; EB0D
    LDA ($04),Y                 ; EB0E
    STA $0480,X                 ; EB10
    INY                         ; EB13
    INX                         ; EB14
    CPX #$10                    ; EB15
    BNE LEB08                   ; EB17
    LDX #$00                    ; EB19
LEB1B:
    LDA ($04),Y                 ; EB1B
    STA $0420,X                 ; EB1D
    INY                         ; EB20
    LDA ($04),Y                 ; EB21
    STA $04A0,X                 ; EB23
    INY                         ; EB26
    INX                         ; EB27
    CPX #$10                    ; EB28
    BNE LEB1B                   ; EB2A
    LDX #$00                    ; EB2C
LEB2E:
    LDA ($04),Y                 ; EB2E
    STA $0440,X                 ; EB30
    INY                         ; EB33
    LDA ($04),Y                 ; EB34
    STA $04C0,X                 ; EB36
    INY                         ; EB39
    INX                         ; EB3A
    CPX #$10                    ; EB3B
    BNE LEB2E                   ; EB3D
    LDX #$00                    ; EB3F
LEB41:
    LDA ($04),Y                 ; EB41
    STA $0460,X                 ; EB43
    INY                         ; EB46
    LDA ($04),Y                 ; EB47
    STA $04E0,X                 ; EB49
    INY                         ; EB4C
    INX                         ; EB4D
    CPX #$10                    ; EB4E
    BNE LEB41                   ; EB50
    LDA PaletteBuffer           ; EB52
    STA $0408                   ; EB55
    STA $0410                   ; EB58
    STA $0418                   ; EB5B
    LDA $55                     ; EB5E
    AND #$03                    ; EB60
    STA $0F                     ; EB62
    LDA PPUCTRL_Shadow          ; EB64
    AND #$FC                    ; EB66
    ORA $0F                     ; EB68
    STA PPUCTRL_Shadow          ; EB6A
    LDA $58                     ; EB6C
    AND #$0F                    ; EB6E
    ASL A                       ; EB70
    ASL A                       ; EB71
    ASL A                       ; EB72
    ASL A                       ; EB73
    STA ScrollY                 ; EB74
    LDA $59                     ; EB76
    AND #$0F                    ; EB78
    ASL A                       ; EB7A
    ASL A                       ; EB7B
    ASL A                       ; EB7C
    ASL A                       ; EB7D
    STA ScrollX                 ; EB7E
    LDA $58                     ; EB80
    AND #$10                    ; EB82
    LSR A                       ; EB84
    LSR A                       ; EB85
    LSR A                       ; EB86
    STA $0F                     ; EB87
    LDA $59                     ; EB89
    AND #$10                    ; EB8B
    LSR A                       ; EB8D
    LSR A                       ; EB8E
    LSR A                       ; EB8F
    LSR A                       ; EB90
    ORA $0F                     ; EB91
    CLC                         ; EB93
    ADC #$00                    ; EB94
    AND #$03                    ; EB96
    STA $0F                     ; EB98
    LDA PPUCTRL_Shadow          ; EB9A
    AND #$FC                    ; EB9C
    ORA $0F                     ; EB9E
    STA PPUCTRL_Shadow          ; EBA0
    JSR WaitVBlankStart         ; EBA2
    JSR LE5B2                   ; EBA5
    LDA ScrollX                 ; EBA8
    STA PPUSCROLL               ; EBAA
    LDA ScrollY                 ; EBAD
    STA PPUSCROLL               ; EBAF
    LDA Reg2010_Shadow          ; EBB2
    STA VT_GFXCTRL1             ; EBB4
    LDA PPUCTRL_Shadow          ; EBB7
    STA PPUCTRL                 ; EBB9
    LDA PPUMASK_Shadow          ; EBBC
    STA PPUMASK                 ; EBBE
    RTS                         ; EBC1
DrawStageNametables:
    LDA $4A                     ; EBC2
    AND #$03                    ; EBC4
    JSR JumpTableA              ; EBC6
    .word DrawNametablesLayout0 ; EBC9
    .word DrawNametablesLayout1 ; EBCB
    .word DrawNametablesLayout2 ; EBCD
    .word DrawNametablesLayout3 ; EBCF
DrawNametablesLayout0:
    LDA #$00                    ; EBD1
    STA $17                     ; EBD3
    LDA #$00                    ; EBD5
    STA $00                     ; EBD7
    LDA #$20                    ; EBD9
    STA $01                     ; EBDB
    JSR DrawNametable           ; EBDD
    RTS                         ; EBE0
DrawNametablesLayout1:
    LDA #$00                    ; EBE1
    STA $17                     ; EBE3
    LDA #$00                    ; EBE5
    STA $00                     ; EBE7
    LDA #$20                    ; EBE9
    STA $01                     ; EBEB
    JSR DrawNametable           ; EBED
    LDA #$01                    ; EBF0
    STA $17                     ; EBF2
    LDA #$00                    ; EBF4
    STA $00                     ; EBF6
    LDA #$2C                    ; EBF8
    STA $01                     ; EBFA
    JSR DrawNametable           ; EBFC
    RTS                         ; EBFF
DrawNametablesLayout2:
    LDA #$00                    ; EC00
    STA $17                     ; EC02
    LDA #$00                    ; EC04
    STA $00                     ; EC06
    LDA #$20                    ; EC08
    STA $01                     ; EC0A
    JSR DrawNametable           ; EC0C
    LDA #$01                    ; EC0F
    STA $17                     ; EC11
    LDA #$00                    ; EC13
    STA $00                     ; EC15
    LDA #$2C                    ; EC17
    STA $01                     ; EC19
    JSR DrawNametable           ; EC1B
    RTS                         ; EC1E
DrawNametablesLayout3:
    LDA #$00                    ; EC1F
    STA $17                     ; EC21
    LDA #$00                    ; EC23
    STA $00                     ; EC25
    LDA #$20                    ; EC27
    STA $01                     ; EC29
    JSR DrawNametable           ; EC2B
    RTS                         ; EC2E
DrawNametable:
    LDA $4E                     ; EC2F
    CLC                         ; EC31
    ADC $17                     ; EC32
    STA $06                     ; EC34
    LDA $4F                     ; EC36
    ADC #$00                    ; EC38
    STA $07                     ; EC3A
    LSR $06                     ; EC3C
    ROR $07                     ; EC3E
    LSR $06                     ; EC40
    ROR $07                     ; EC42
    LSR $06                     ; EC44
    ROR $07                     ; EC46
    LDA #$03                    ; EC48
    CLC                         ; EC4A
    ADC $06                     ; EC4B
    STA $02                     ; EC4D
    LDA #$00                    ; EC4F
    CLC                         ; EC51
    ADC $07                     ; EC52
    STA $03                     ; EC54
    LDA $02                     ; EC56
    STA Addr8000Bank            ; EC58
    JSR MapRom8000              ; EC5A
    LDA $4E                     ; EC5D
    CLC                         ; EC5F
    ADC $17                     ; EC60
    AND #$07                    ; EC62
    STA $07                     ; EC64
    LDA $4F                     ; EC66
    ADC #$00                    ; EC68
    STA $06                     ; EC6A
    ASL $07                     ; EC6C
    ASL $07                     ; EC6E
    LDA $07                     ; EC70
    CLC                         ; EC72
    ADC #$80                    ; EC73
    STA $05                     ; EC75
    LDA $06                     ; EC77
    STA $04                     ; EC79
    LDA $01                     ; EC7B
    STA PPUADDR                 ; EC7D
    LDA $00                     ; EC80
    STA PPUADDR                 ; EC82
    LDA #$00                    ; EC85
    STA $06                     ; EC87
    LDA #$04                    ; EC89
    STA $07                     ; EC8B
    LDY #$00                    ; EC8D
LEC8F:
    LDA ($04),Y                 ; EC8F
    STA PPUDATA                 ; EC91
    LDA $04                     ; EC94
    CLC                         ; EC96
    ADC #$01                    ; EC97
    STA $04                     ; EC99
    LDA $05                     ; EC9B
    ADC #$00                    ; EC9D
    STA $05                     ; EC9F
    LDA $06                     ; ECA1
    SEC                         ; ECA3
    SBC #$01                    ; ECA4
    STA $06                     ; ECA6
    LDA $07                     ; ECA8
    SBC #$00                    ; ECAA
    STA $07                     ; ECAC
    LDA $06                     ; ECAE
    ORA $07                     ; ECB0
    BNE LEC8F                   ; ECB2
    LDA $04                     ; ECB4
    SEC                         ; ECB6
    SBC #$40                    ; ECB7
    STA $04                     ; ECB9
    LDA $05                     ; ECBB
    SBC #$00                    ; ECBD
    STA $05                     ; ECBF
    LDA $01                     ; ECC1
    AND #$04                    ; ECC3
    STA $00                     ; ECC5
    LDA $01                     ; ECC7
    AND #$08                    ; ECC9
    LSR A                       ; ECCB
    ORA $00                     ; ECCC
    ASL A                       ; ECCE
    ASL A                       ; ECCF
    ASL A                       ; ECD0
    ASL A                       ; ECD1
    TAX                         ; ECD2
    LDY #$00                    ; ECD3
LECD5:
    LDA ($04),Y                 ; ECD5
    STA $0140,X                 ; ECD7
    INX                         ; ECDA
    INY                         ; ECDB
    CPY #$40                    ; ECDC
    BNE LECD5                   ; ECDE
    RTS                         ; ECE0
QueueScreenBlock:
    TYA                         ; ECE1
    PHA                         ; ECE2
    TXA                         ; ECE3
    PHA                         ; ECE4
    LDA Addr8000Bank            ; ECE5
    PHA                         ; ECE7
    LDA $05                     ; ECE8
    LSR A                       ; ECEA
    LSR A                       ; ECEB
    CLC                         ; ECEC
    ADC $4E                     ; ECED
    LSR A                       ; ECEF
    LSR A                       ; ECF0
    LSR A                       ; ECF1
    CLC                         ; ECF2
    ADC #$03                    ; ECF3
    STA Addr8000Bank            ; ECF5
    JSR MapRom8000              ; ECF7
    LDA $05                     ; ECFA
    AND #$03                    ; ECFC
    STA $01                     ; ECFE
    LDA $05                     ; ED00
    LSR A                       ; ED02
    LSR A                       ; ED03
    CLC                         ; ED04
    ADC $4E                     ; ED05
    AND #$07                    ; ED07
    ASL A                       ; ED09
    ASL A                       ; ED0A
    CLC                         ; ED0B
    ADC $01                     ; ED0C
    CLC                         ; ED0E
    ADC #$80                    ; ED0F
    STA $05                     ; ED11
    LDA $03                     ; ED13
    CLC                         ; ED15
    AND #$0F                    ; ED16
    ADC #$20                    ; ED18
    STA $03                     ; ED1A
    LDX #$00                    ; ED1C
LED1E:
    LDY #$00                    ; ED1E
    TXA                         ; ED20
    PHA                         ; ED21
    LDX VramQueueWrite          ; ED22
    LDA $03                     ; ED24
    STA VramQueue,X             ; ED26
    INX                         ; ED29
    LDA $02                     ; ED2A
    STA VramQueue,X             ; ED2C
    INX                         ; ED2F
    LDA $06                     ; ED30
    SEC                         ; ED32
    SBC #$01                    ; ED33
    ORA #$40                    ; ED35
    STA VramQueue,X             ; ED37
    INX                         ; ED3A
LED3B:
    LDA ($04),Y                 ; ED3B
    STA VramQueue,X             ; ED3D
    INX                         ; ED40
    INY                         ; ED41
    CPY $06                     ; ED42
    BNE LED3B                   ; ED44
    STX VramQueueWrite          ; ED46
    PLA                         ; ED48
    TAX                         ; ED49
    LDA $04                     ; ED4A
    CLC                         ; ED4C
    ADC #$20                    ; ED4D
    STA $04                     ; ED4F
    LDA $05                     ; ED51
    ADC #$00                    ; ED53
    STA $05                     ; ED55
    LDA $02                     ; ED57
    CLC                         ; ED59
    ADC #$20                    ; ED5A
    STA $02                     ; ED5C
    LDA $03                     ; ED5E
    ADC #$00                    ; ED60
    STA $03                     ; ED62
    INX                         ; ED64
    CPX $07                     ; ED65
    BNE LED1E                   ; ED67
    PLA                         ; ED69
    STA Addr8000Bank            ; ED6A
    JSR MapRom8000              ; ED6C
    PLA                         ; ED6F
    TAX                         ; ED70
    PLA                         ; ED71
    TAY                         ; ED72
    RTS                         ; ED73
QueueScreenBlock_2:
    TYA                         ; ED74
    PHA                         ; ED75
    TXA                         ; ED76
    PHA                         ; ED77
    LDA Addr8000Bank            ; ED78
    PHA                         ; ED7A
    LDA $05                     ; ED7B
    LSR A                       ; ED7D
    LSR A                       ; ED7E
    CLC                         ; ED7F
    ADC $4E                     ; ED80
    LSR A                       ; ED82
    LSR A                       ; ED83
    LSR A                       ; ED84
    CLC                         ; ED85
    ADC #$03                    ; ED86
    STA Addr8000Bank            ; ED88
    JSR MapRom8000              ; ED8A
    LDX #$00                    ; ED8D
    LDY #$00                    ; ED8F
CopyScreenAttribute:
    TYA                         ; ED91
    PHA                         ; ED92
    STA $17                     ; ED93
    CLC                         ; ED95
    ADC $04                     ; ED96
    STA $00                     ; ED98
    LDA $05                     ; ED9A
    ADC #$00                    ; ED9C
    AND #$03                    ; ED9E
    STA $01                     ; EDA0
    LSR $01                     ; EDA2
    ROR $00                     ; EDA4
    LSR $01                     ; EDA6
    ROR $00                     ; EDA8
    LSR $01                     ; EDAA
    ROR $00                     ; EDAC
    LSR $01                     ; EDAE
    ROR $00                     ; EDB0
    LSR $01                     ; EDB2
    ROR $00                     ; EDB4
    LSR $01                     ; EDB6
    ROR $00                     ; EDB8
    LSR $01                     ; EDBA
    ROR $00                     ; EDBC
    ASL $00                     ; EDBE
    ASL $00                     ; EDC0
    ASL $00                     ; EDC2
    LDA $04                     ; EDC4
    CLC                         ; EDC6
    ADC $17                     ; EDC7
    AND #$1F                    ; EDC9
    LSR A                       ; EDCB
    LSR A                       ; EDCC
    CLC                         ; EDCD
    ADC $00                     ; EDCE
    CLC                         ; EDD0
    ADC #$C0                    ; EDD1
    STA $00                     ; EDD3
    LDA #$03                    ; EDD5
    STA $01                     ; EDD7
    LDA $05                     ; EDD9
    LSR A                       ; EDDB
    LSR A                       ; EDDC
    CLC                         ; EDDD
    ADC $4E                     ; EDDE
    AND #$07                    ; EDE0
    ASL A                       ; EDE2
    ASL A                       ; EDE3
    CLC                         ; EDE4
    ADC $01                     ; EDE5
    CLC                         ; EDE7
    ADC #$80                    ; EDE8
    STA $01                     ; EDEA
    LDY #$00                    ; EDEC
    LDA ($00),Y                 ; EDEE
    STA $0E                     ; EDF0
    LDA $04                     ; EDF2
    CLC                         ; EDF4
    ADC $17                     ; EDF5
    AND #$40                    ; EDF7
    LSR A                       ; EDF9
    LSR A                       ; EDFA
    LSR A                       ; EDFB
    LSR A                       ; EDFC
    LSR A                       ; EDFD
    STA $0F                     ; EDFE
    LDA $04                     ; EE00
    CLC                         ; EE02
    ADC $17                     ; EE03
    AND #$02                    ; EE05
    LSR A                       ; EE07
    CLC                         ; EE08
    ADC $0F                     ; EE09
    TAY                         ; EE0B
    LDA $0E                     ; EE0C
    AND LEF06,Y                 ; EE0E
LEE11:
    CPY #$00                    ; EE11
    BEQ LEE1B                   ; EE13
    LSR A                       ; EE15
    LSR A                       ; EE16
    DEY                         ; EE17
    JMP LEE11                   ; EE18
LEE1B:
    STA $0F                     ; EE1B
    PLA                         ; EE1D
    TAY                         ; EE1E
    CLC                         ; EE1F
    ADC $02                     ; EE20
    STA $00                     ; EE22
    LDA $03                     ; EE24
    ADC #$00                    ; EE26
    AND #$03                    ; EE28
    STA $01                     ; EE2A
    TXA                         ; EE2C
    PHA                         ; EE2D
    TYA                         ; EE2E
    PHA                         ; EE2F
    LSR $01                     ; EE30
    ROR $00                     ; EE32
    LSR $01                     ; EE34
    ROR $00                     ; EE36
    LSR $01                     ; EE38
    ROR $00                     ; EE3A
    LSR $01                     ; EE3C
    ROR $00                     ; EE3E
    LSR $01                     ; EE40
    ROR $00                     ; EE42
    LSR $01                     ; EE44
    ROR $00                     ; EE46
    LSR $01                     ; EE48
    ROR $00                     ; EE4A
    ASL $00                     ; EE4C
    ASL $00                     ; EE4E
    ASL $00                     ; EE50
    LDA $02                     ; EE52
    CLC                         ; EE54
    ADC $17                     ; EE55
    AND #$1F                    ; EE57
    LSR A                       ; EE59
    LSR A                       ; EE5A
    CLC                         ; EE5B
    ADC $00                     ; EE5C
    STA $00                     ; EE5E
    LDA $03                     ; EE60
    AND #$04                    ; EE62
    ASL A                       ; EE64
    ASL A                       ; EE65
    ASL A                       ; EE66
    ASL A                       ; EE67
    CLC                         ; EE68
    ADC $00                     ; EE69
    TAX                         ; EE6B
    LDA $03                     ; EE6C
    AND #$FC                    ; EE6E
    CLC                         ; EE70
    ADC #$03                    ; EE71
    CLC                         ; EE73
    ADC #$20                    ; EE74
    STA $01                     ; EE76
    LDA $00                     ; EE78
    CLC                         ; EE7A
    ADC #$C0                    ; EE7B
    STA $00                     ; EE7D
    LDA $02                     ; EE7F
    CLC                         ; EE81
    ADC $17                     ; EE82
    AND #$40                    ; EE84
    LSR A                       ; EE86
    LSR A                       ; EE87
    LSR A                       ; EE88
    LSR A                       ; EE89
    LSR A                       ; EE8A
    STA $0E                     ; EE8B
    LDA $02                     ; EE8D
    CLC                         ; EE8F
    ADC $17                     ; EE90
    AND #$02                    ; EE92
    LSR A                       ; EE94
    CLC                         ; EE95
    ADC $0E                     ; EE96
    ASL A                       ; EE98
    ASL A                       ; EE99
    CLC                         ; EE9A
    ADC $0F                     ; EE9B
    TAY                         ; EE9D
    LDA $0140,X                 ; EE9E
    AND LEF1A,Y                 ; EEA1
    ORA LEF0A,Y                 ; EEA4
    STA $0140,X                 ; EEA7
    LDA $0140,X                 ; EEAA
    STA $0E                     ; EEAD
    LDX VramQueueWrite          ; EEAF
    LDA $01                     ; EEB1
    STA VramQueue,X             ; EEB3
    INX                         ; EEB6
    LDA $00                     ; EEB7
    STA VramQueue,X             ; EEB9
    INX                         ; EEBC
    LDA #$40                    ; EEBD
    STA VramQueue,X             ; EEBF
    INX                         ; EEC2
    LDA $0E                     ; EEC3
    STA VramQueue,X             ; EEC5
    INX                         ; EEC8
    STX VramQueueWrite          ; EEC9
    PLA                         ; EECB
    TAY                         ; EECC
    PLA                         ; EECD
    TAX                         ; EECE
    INY                         ; EECF
    INY                         ; EED0
    CPY $06                     ; EED1
    BEQ LEED8                   ; EED3
    JMP CopyScreenAttribute     ; EED5
LEED8:
    LDA $04                     ; EED8
    CLC                         ; EEDA
    ADC #$40                    ; EEDB
    STA $04                     ; EEDD
    LDA $05                     ; EEDF
    ADC #$00                    ; EEE1
    STA $05                     ; EEE3
    LDA $02                     ; EEE5
    CLC                         ; EEE7
    ADC #$40                    ; EEE8
    STA $02                     ; EEEA
    LDA $03                     ; EEEC
    ADC #$00                    ; EEEE
    STA $03                     ; EEF0
    INX                         ; EEF2
    INX                         ; EEF3
    CPX $07                     ; EEF4
    BEQ LEEFB                   ; EEF6
    .byte $4C,$8F,$ED
LEEFB:
    PLA                         ; EEFB
    STA Addr8000Bank            ; EEFC
    JSR MapRom8000              ; EEFE
    PLA                         ; EF01
    TAX                         ; EF02
    PLA                         ; EF03
    TAY                         ; EF04
    RTS                         ; EF05
LEF06:
    .byte $03,$0C,$30,$C0
LEF0A:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEF1A:
    .incbin "baserom.bin", $2BEF1A, $0B92   ; 0% read by CPU
SetSpriteChrBanks:
    LSR $01                     ; FAAC
    ROR $00                     ; FAAE
    LSR $01                     ; FAB0
    ROR $00                     ; FAB2
    LSR $01                     ; FAB4
    ROR $00                     ; FAB6
    LSR $01                     ; FAB8
    ROR $00                     ; FABA
    LSR $01                     ; FABC
    ROR $00                     ; FABE
    LSR $01                     ; FAC0
    ROR $00                     ; FAC2
    LDA Reg2010_Shadow          ; FAC4
    AND #$08                    ; FAC6
    BEQ LFAD5                   ; FAC8
    .byte $A5,$48,$0A,$18,$69,$02,$18,$65,$00,$85,$00
LFAD5:
    LDA Reg2010_Shadow          ; FAD5
    AND #$08                    ; FAD7
    BNE LFAE9                   ; FAD9
    LDA LaunchChrBase           ; FADB
    ASL A                       ; FADD
    CLC                         ; FADE
    ADC #$02                    ; FADF
    ASL A                       ; FAE1
    ASL A                       ; FAE2
    ASL A                       ; FAE3
    CLC                         ; FAE4
    ADC $00                     ; FAE5
    STA $00                     ; FAE7
LFAE9:
    LDA $B2                     ; FAE9
    AND #$07                    ; FAEB
    STA $01                     ; FAED
    LDA $B2                     ; FAEF
    AND #$F0                    ; FAF1
    LSR A                       ; FAF3
    LSR A                       ; FAF4
    LSR A                       ; FAF5
    LSR A                       ; FAF6
    LSR A                       ; FAF7
    LSR A                       ; FAF8
    TAY                         ; FAF9
LFAFA:
    LDA $00                     ; FAFA
    STA a:ChrBank1000,Y         ; FAFC
    INY                         ; FAFF
    TYA                         ; FB00
    AND #$03                    ; FB01
    TAY                         ; FB03
    INC $00                     ; FB04
    DEC $01                     ; FB06
    BNE LFAFA                   ; FB08
    RTS                         ; FB0A
    .byte $A2,$00,$A0,$02,$84,$03,$A4,$03,$B1,$04,$85,$00,$C8,$B1,$04,$85
    .byte $01,$C8,$84,$03,$A5,$00,$05,$01,$D0,$03,$4C,$B7,$FB,$A5,$03,$38
    .byte $E9,$04,$0A,$18,$69,$10,$AA,$A0,$00,$C8,$E8,$B1,$00,$C8,$9D,$00
    .byte $04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8
    .byte $8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D,$00,$04,$E8,$B1
    .byte $00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8
    .byte $9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA,$B1,$00,$C8,$9D
    .byte $00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04
    .byte $E8,$B1,$00,$C8,$9D,$00,$04,$E8,$8A,$38,$E9,$04,$18,$69,$20,$AA
    .byte $B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$B1,$00
    .byte $C8,$9D,$00,$04,$E8,$B1,$00,$C8,$9D,$00,$04,$E8,$A4,$03,$C0,$0A
    .byte $F0,$03,$4C,$11,$FB,$A6,$16,$60
DrawSpriteRecord:
    LDY #$13                    ; FBC3
    LDA ($04),Y                 ; FBC5
    STA $06                     ; FBC7
    INY                         ; FBC9
LFBCA:
    LDX $38                     ; FBCA
    LDA ($04),Y                 ; FBCC
    CLC                         ; FBCE
    ADC $A8                     ; FBCF
    STA OAMBuffer,X             ; FBD1
    INY                         ; FBD4
    LDA ($04),Y                 ; FBD5
    CLC                         ; FBD7
    ADC $AA                     ; FBD8
    STA $0203,X                 ; FBDA
    INY                         ; FBDD
    LDA $B2                     ; FBDE
    AND #$F0                    ; FBE0
    CLC                         ; FBE2
    ADC ($04),Y                 ; FBE3
    STA $0201,X                 ; FBE5
    INY                         ; FBE8
    LDA $AD                     ; FBE9
    AND #$21                    ; FBEB
    EOR ($04),Y                 ; FBED
    STA $0202,X                 ; FBEF
    INY                         ; FBF2
    LDA $AA                     ; FBF3
    SEC                         ; FBF5
    SBC $0203,X                 ; FBF6
    BCS LFBFD                   ; FBF9
    EOR #$FF                    ; FBFB
LFBFD:
    CMP #$80                    ; FBFD
    BCC LFC06                   ; FBFF
    .byte $A9,$F4,$9D,$00,$02
LFC06:
    LDA $38                     ; FC06
    CLC                         ; FC08
    ADC #$04                    ; FC09
    STA $38                     ; FC0B
    DEC $06                     ; FC0D
    BNE LFBCA                   ; FC0F
    RTS                         ; FC11
ClrACTFun:
    LDA #$F8                    ; FC12
    STA OAMBuffer               ; FC14
    STA $0204                   ; FC17
    STA $0208                   ; FC1A
    STA $020C                   ; FC1D
    STA $0210                   ; FC20
    STA $0214                   ; FC23
    STA $0218                   ; FC26
    STA $021C                   ; FC29
    STA $0220                   ; FC2C
    STA $0224                   ; FC2F
    STA $0228                   ; FC32
    STA $022C                   ; FC35
    STA $0230                   ; FC38
    STA $0234                   ; FC3B
    STA $0238                   ; FC3E
    STA $023C                   ; FC41
    STA $0240                   ; FC44
    STA $0244                   ; FC47
    STA $0248                   ; FC4A
    STA $024C                   ; FC4D
    STA $0250                   ; FC50
    STA $0254                   ; FC53
    STA $0258                   ; FC56
    STA $025C                   ; FC59
    STA $0260                   ; FC5C
    STA $0264                   ; FC5F
    STA $0268                   ; FC62
    STA $026C                   ; FC65
    STA $0270                   ; FC68
    STA $0274                   ; FC6B
    STA $0278                   ; FC6E
    STA $027C                   ; FC71
    STA $0280                   ; FC74
    STA $0284                   ; FC77
    STA $0288                   ; FC7A
    STA $028C                   ; FC7D
    STA $0290                   ; FC80
    STA $0294                   ; FC83
    STA $0298                   ; FC86
    STA $029C                   ; FC89
    STA $02A0                   ; FC8C
    STA $02A4                   ; FC8F
    STA $02A8                   ; FC92
    STA $02AC                   ; FC95
    STA $02B0                   ; FC98
    STA $02B4                   ; FC9B
    STA $02B8                   ; FC9E
    STA $02BC                   ; FCA1
    STA $02C0                   ; FCA4
    STA $02C4                   ; FCA7
    STA $02C8                   ; FCAA
    STA $02CC                   ; FCAD
    STA $02D0                   ; FCB0
    STA $02D4                   ; FCB3
    STA $02D8                   ; FCB6
    STA $02DC                   ; FCB9
    STA $02E0                   ; FCBC
    STA $02E4                   ; FCBF
    STA $02E8                   ; FCC2
    STA $02EC                   ; FCC5
    STA $02F0                   ; FCC8
    STA $02F4                   ; FCCB
    STA $02F8                   ; FCCE
    STA $02FC                   ; FCD1
    LDA #$00                    ; FCD4
    STA $38                     ; FCD6
    RTS                         ; FCD8
DrawSpriteByIndex:
    ASL A                       ; FCD9
    TAY                         ; FCDA
    LDA $8001,Y                 ; FCDB
    STA $04                     ; FCDE
    LDA $8002,Y                 ; FCE0
    STA $05                     ; FCE3
    BCC LFCF1                   ; FCE5
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LFCF1:
    JSR DrawSpriteRecord        ; FCF1
    RTS                         ; FCF4
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FCF5
    JSR LoadPaletteBlock1       ; FCF8
    JSR LoadPaletteBlock2       ; FCFB
    JSR LoadPaletteBlock3       ; FCFE
    RTS                         ; FD01
LoadPaletteBlock0:
    LDY #$00                    ; FD02
    LDX #$00                    ; FD04
    JSR CopyPaletteBlock        ; FD06
    RTS                         ; FD09
LoadPaletteBlock1:
    LDY #$10                    ; FD0A
    LDX #$04                    ; FD0C
    JSR CopyPaletteBlock        ; FD0E
    RTS                         ; FD11
LoadPaletteBlock2:
    LDY #$20                    ; FD12
    LDX #$08                    ; FD14
    JSR CopyPaletteBlock        ; FD16
    RTS                         ; FD19
LoadPaletteBlock3:
    LDY #$30                    ; FD1A
    LDX #$0C                    ; FD1C
    JSR CopyPaletteBlock        ; FD1E
    RTS                         ; FD21
CopyPaletteBlock:
    LDA ($04),Y                 ; FD22
    STA $0410,X                 ; FD24
    INY                         ; FD27
    LDA ($04),Y                 ; FD28
    STA $0411,X                 ; FD2A
    INY                         ; FD2D
    LDA ($04),Y                 ; FD2E
    STA $0412,X                 ; FD30
    INY                         ; FD33
    LDA ($04),Y                 ; FD34
    STA $0413,X                 ; FD36
    INY                         ; FD39
    LDA ($04),Y                 ; FD3A
    STA $0430,X                 ; FD3C
    INY                         ; FD3F
    LDA ($04),Y                 ; FD40
    STA $0431,X                 ; FD42
    INY                         ; FD45
    LDA ($04),Y                 ; FD46
    STA $0432,X                 ; FD48
    INY                         ; FD4B
    LDA ($04),Y                 ; FD4C
    STA $0433,X                 ; FD4E
    INY                         ; FD51
    LDA ($04),Y                 ; FD52
    STA $0450,X                 ; FD54
    INY                         ; FD57
    LDA ($04),Y                 ; FD58
    STA $0451,X                 ; FD5A
    INY                         ; FD5D
    LDA ($04),Y                 ; FD5E
    STA $0452,X                 ; FD60
    INY                         ; FD63
    LDA ($04),Y                 ; FD64
    STA $0453,X                 ; FD66
    INY                         ; FD69
    LDA ($04),Y                 ; FD6A
    STA $0470,X                 ; FD6C
    INY                         ; FD6F
    LDA ($04),Y                 ; FD70
    STA $0471,X                 ; FD72
    INY                         ; FD75
    LDA ($04),Y                 ; FD76
    STA $0472,X                 ; FD78
    INY                         ; FD7B
    LDA ($04),Y                 ; FD7C
    STA $0473,X                 ; FD7E
    LDA PaletteBuffer,X         ; FD81
    STA $0410,X                 ; FD84
    RTS                         ; FD87
ProMain:
    CLD                         ; FD88
    SEI                         ; FD89
    LDX #$FF                    ; FD8A
    TXS                         ; FD8C
    LDA #$00                    ; FD8D
    STA PPUCTRL                 ; FD8F
    STA PPUMASK                 ; FD92
    STA PPUSCROLL               ; FD95
    STA PPUSCROLL               ; FD98
    STA VT_TIMER_IRQOFF         ; FD9B
    LDX #$02                    ; FD9E
LFDA0:
    BIT PPUSTATUS               ; FDA0
    BPL LFDA0                   ; FDA3
LFDA5:
    BIT PPUSTATUS               ; FDA5
    BMI LFDA5                   ; FDA8
    DEX                         ; FDAA
    BNE LFDA0                   ; FDAB
    LDA #$C0                    ; FDAD
    STA JOY2                    ; FDAF
    LDX #$00                    ; FDB2
    LDA #$3F                    ; FDB4
    STA PPUADDR                 ; FDB6
    LDA #$00                    ; FDB9
    STA PPUADDR                 ; FDBB
LFDBE:
    LDA #$3F                    ; FDBE
    STA PPUDATA                 ; FDC0
    DEX                         ; FDC3
    BNE LFDBE                   ; FDC4
    LDA #$20                    ; FDC6
    STA PPUADDR                 ; FDC8
    LDA #$00                    ; FDCB
    STA PPUADDR                 ; FDCD
    LDX #$00                    ; FDD0
    LDY #$00                    ; FDD2
LFDD4:
    LDA #$00                    ; FDD4
    STA PPUDATA                 ; FDD6
    INY                         ; FDD9
    BNE LFDD4                   ; FDDA
    INX                         ; FDDC
    CPX #$10                    ; FDDD
    BNE LFDD4                   ; FDDF
    LDA #$00                    ; FDE1
    LDX #$00                    ; FDE3
LFDE5:
    STA $00,X                   ; FDE5
    STA OAMBuffer,X             ; FDE7
    STA VramQueue,X             ; FDEA
    STA PaletteBuffer,X         ; FDED
    STA $0500,X                 ; FDF0
    STA $0600,X                 ; FDF3
    STA $0700,X                 ; FDF6
    INX                         ; FDF9
    BNE LFDE5                   ; FDFA
    LDX #$00                    ; FDFC
LFDFE:
    LDA #$FF                    ; FDFE
    STA $0201,X                 ; FE00
    TXA                         ; FE03
    CLC                         ; FE04
    ADC #$04                    ; FE05
    TAX                         ; FE07
    BNE LFDFE                   ; FE08
    LDA $01FD                   ; FE0A
    STA Reg2018_Shadow          ; FE0D
    LDA $01FE                   ; FE0F
    STA LaunchChrBase           ; FE12
    LDA $01FF                   ; FE14
    STA LaunchSubGame           ; FE17
    LDA #$00                    ; FE19
    STA SND_CHN                 ; FE1B
    LDA #$8F                    ; FE1E
    STA NMIFunPtr               ; FE20
    LDA #$FE                    ; FE22
    STA $3D                     ; FE24
    LDA #$1C                    ; FE26
    STA IRQFunPtr               ; FE28
    LDA #$FF                    ; FE2A
    STA $3B                     ; FE2C
    LDA #$00                    ; FE2E
    STA IRQEnable               ; FE30
    LDA #$FF                    ; FE32
    STA PortC000Val             ; FE34
    LDA #$80                    ; FE36
    STA PPUCTRL                 ; FE38
    LDA #$1E                    ; FE3B
    STA PPUMASK                 ; FE3D
    CLI                         ; FE40
LFE41:
    LDA #$80                    ; FE41
    STA NMIFlag                 ; FE43
    LDA #$88                    ; FE45
    STA PPUCTRL_Shadow          ; FE47
    LDA #$00                    ; FE49
    STA PPUMASK_Shadow          ; FE4B
    LDA #$00                    ; FE4D
    STA Reg4106_Shadow          ; FE4F
    LDA #$FE                    ; FE51
    STA $05CD                   ; FE53
    JSR ClrACTFun               ; FE56
    JSR LC08F                   ; FE59
    LDA NMIFlag                 ; FE5C
    AND #$7F                    ; FE5E
    STA NMIFlag                 ; FE60
    JSR WaitNMI                 ; FE62
    JMP LFE41                   ; FE65
NMI:
    PHP                         ; FE68
    PHA                         ; FE69
    TXA                         ; FE6A
    PHA                         ; FE6B
    TYA                         ; FE6C
    PHA                         ; FE6D
    JSR JmpNMIFunPtr            ; FE6E
    LDA Addr8000Bank            ; FE71
    PHA                         ; FE73
    LDA #$05                    ; FE74
    STA Addr8000Bank            ; FE76
    JSR MapRom8000              ; FE78
    JSR $9428                   ; FE7B
    PLA                         ; FE7E
    STA Addr8000Bank            ; FE7F
    JSR MapRom8000              ; FE81
    PLA                         ; FE84
    TAY                         ; FE85
    PLA                         ; FE86
    TAX                         ; FE87
    PLA                         ; FE88
    PLP                         ; FE89
    RTI                         ; FE8A
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE8B
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FE8F
    LDA #$00                    ; FE92
    STA $29                     ; FE94
    STA $2A                     ; FE96
    STA $2B                     ; FE98
    JSR LE985                   ; FE9A
    LDA PPUCTRL_Shadow          ; FE9D
    AND #$7F                    ; FE9F
    STA PPUCTRL                 ; FEA1
    LDA PPUMASK_Shadow          ; FEA4
    AND #$E7                    ; FEA6
    STA PPUMASK                 ; FEA8
    LDA NMIFlag                 ; FEAB
    AND #$80                    ; FEAD
    BNE LFEE2                   ; FEAF
    LDA FrameCounter            ; FEB1
    CLC                         ; FEB3
    ADC #$01                    ; FEB4
    STA FrameCounter            ; FEB6
    LDA $27                     ; FEB8
    ADC #$00                    ; FEBA
    STA $27                     ; FEBC
    LDA $28                     ; FEBE
    ADC #$00                    ; FEC0
    STA $28                     ; FEC2
    JSR WriteChrBanks           ; FEC4
    JSR NmiVramBurst            ; FEC7
    JSR LE7C5                   ; FECA
    JSR FlushVramQueue          ; FECD
    JSR LE5B2                   ; FED0
    LDA #$00                    ; FED3
    STA VT_DMACTRL              ; FED5
    LDA #$00                    ; FED8
    STA OAMADDR                 ; FEDA
    LDA #$02                    ; FEDD
    STA OAMDMA                  ; FEDF
LFEE2:
    LDA ScrollX                 ; FEE2
    STA PPUSCROLL               ; FEE4
    LDA ScrollY                 ; FEE7
    STA PPUSCROLL               ; FEE9
    LDA Reg4106_Shadow          ; FEEC
    STA VT_4106                 ; FEEE
    LDA Reg2010_Shadow          ; FEF1
    STA VT_GFXCTRL1             ; FEF3
    LDA Reg2018_Shadow          ; FEF6
    STA VT_CHR_VA18             ; FEF8
    LDA PPUCTRL_Shadow          ; FEFB
    ORA #$80                    ; FEFD
    STA PPUCTRL                 ; FEFF
    LDA PPUMASK_Shadow          ; FF02
    STA PPUMASK                 ; FF04
    RTS                         ; FF07
IRQ:
    PHP                         ; FF08
    PHA                         ; FF09
    TXA                         ; FF0A
    PHA                         ; FF0B
    TYA                         ; FF0C
    PHA                         ; FF0D
    JSR JmpIRQFunPtr            ; FF0E
    PLA                         ; FF11
    TAY                         ; FF12
    PLA                         ; FF13
    TAX                         ; FF14
    PLA                         ; FF15
    PLP                         ; FF16
    RTI                         ; FF17
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FF18
    .byte $60
    LDY #$0A                    ; FF1C
LFF1E:
    DEY                         ; FF1E
    BNE LFF1E                   ; FF1F
    LDA #$00                    ; FF21
    STA VT_TIMER_IRQOFF         ; FF23
    LDA $1C                     ; FF26
    STA PPUADDR                 ; FF28
    LDA $1D                     ; FF2B
    STA PPUADDR                 ; FF2D
    LDA $22                     ; FF30
    STA PPUSCROLL               ; FF32
    LDA $23                     ; FF35
    STA PPUSCROLL               ; FF37
    LDA $20                     ; FF3A
    STA PPUCTRL                 ; FF3C
    LDA $21                     ; FF3F
    STA PPUMASK                 ; FF41
    RTS                         ; FF44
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
    .byte $00,$00,$00,$00,$00,$68,$FE,$88,$FD,$08,$FF
