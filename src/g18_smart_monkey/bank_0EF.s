; Smart Monkey -- bank $0EF, file $1DE000-$1DFFFF, CPU $E000-$FFFF
; code 2303 bytes, CPU data 29, graphics 0, untouched 6042
.segment "BANK_0EF"

    .incbin "baserom.bin", $1DE000, $0529   ; never accessed in recorded play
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
UploadPalette:
    LDA PPUCTRL_Shadow          ; E5B2
    AND #$7F                    ; E5B4
    AND #$FB                    ; E5B6
    STA PPUCTRL                 ; E5B8
    LDA #$3F                    ; E5BB
    STA PPUADDR                 ; E5BD
    LDA #$00                    ; E5C0
    STA PPUADDR                 ; E5C2
    LDA #$0F                    ; E5C5
    STA VT_DMACTRL              ; E5C7
    LDA #$04                    ; E5CA
    STA OAMDMA                  ; E5CC
    RTS                         ; E5CF
    .byte $A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$A9,$3F,$8D,$06,$20,$A9,$01
    .byte $8D,$06,$20,$A9,$0F,$8D,$34,$40,$A9,$04,$8D,$14,$40,$A9,$3F,$8D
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
SetSprites8x16:
    LDA PPUCTRL_Shadow          ; E9E7
    ORA #$20                    ; E9E9
    STA PPUCTRL_Shadow          ; E9EB
    RTS                         ; E9ED
    .byte $A5,$18,$29,$DF,$85,$18,$60,$A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05
    .byte $60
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
    JSR UploadPalette           ; EA39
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
    ADC #$02                    ; EAAE
    ASL A                       ; EAB0
    CLC                         ; EAB1
    ADC $4C                     ; EAB2
    STA $4C                     ; EAB4
    LDA LaunchChrBase           ; EAB6
    CLC                         ; EAB8
    ADC #$02                    ; EAB9
    ASL A                       ; EABB
    CLC                         ; EABC
    ADC $4D                     ; EABD
    STA $4D                     ; EABF
LEAC1:
    LDA Reg2010_Shadow          ; EAC1
    AND #$10                    ; EAC3
    BNE LEAE3                   ; EAC5
    LDA LaunchChrBase           ; EAC7
    CLC                         ; EAC9
    ADC #$02                    ; EACA
    ASL A                       ; EACC
    ASL A                       ; EACD
    ASL A                       ; EACE
    ASL A                       ; EACF
    CLC                         ; EAD0
    ADC $4C                     ; EAD1
    STA $4C                     ; EAD3
    LDA LaunchChrBase           ; EAD5
    CLC                         ; EAD7
    ADC #$02                    ; EAD8
    ASL A                       ; EADA
    ASL A                       ; EADB
    ASL A                       ; EADC
    ASL A                       ; EADD
    CLC                         ; EADE
    ADC $4D                     ; EADF
    STA $4D                     ; EAE1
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
    JSR UploadPalette           ; EBA5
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
    LDA #$0D                    ; EC48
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
    ADC #$0D                    ; ECF3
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
    .incbin "baserom.bin", $1DED74, $0D38   ; 0% read by CPU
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
    LDA LaunchChrBase           ; FACA
    ASL A                       ; FACC
    CLC                         ; FACD
    ADC #$01                    ; FACE
    CLC                         ; FAD0
    ADC $00                     ; FAD1
    STA $00                     ; FAD3
LFAD5:
    LDA Reg2010_Shadow          ; FAD5
    AND #$08                    ; FAD7
    BNE LFAE9                   ; FAD9
    .byte $A5,$48,$0A,$18,$69,$01,$0A,$0A,$0A,$18,$65,$00,$85,$00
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
    ADC #$C4                    ; FC09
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
    LDA $38                     ; FCD4
    CLC                         ; FCD6
    ADC #$4C                    ; FCD7
    STA $38                     ; FCD9
    RTS                         ; FCDB
DrawSpriteByIndex:
    ASL A                       ; FCDC
    TAY                         ; FCDD
    LDA $8001,Y                 ; FCDE
    STA $04                     ; FCE1
    LDA $8002,Y                 ; FCE3
    STA $05                     ; FCE6
    BCC LFCF4                   ; FCE8
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LFCF4:
    JSR DrawSpriteRecord        ; FCF4
    RTS                         ; FCF7
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FCF8
    JSR LoadPaletteBlock1       ; FCFB
    JSR LoadPaletteBlock2       ; FCFE
    JSR LoadPaletteBlock3       ; FD01
    RTS                         ; FD04
LoadPaletteBlock0:
    LDY #$00                    ; FD05
    LDX #$00                    ; FD07
    JSR CopyPaletteBlock        ; FD09
    RTS                         ; FD0C
LoadPaletteBlock1:
    LDY #$10                    ; FD0D
    LDX #$04                    ; FD0F
    JSR CopyPaletteBlock        ; FD11
    RTS                         ; FD14
LoadPaletteBlock2:
    LDY #$20                    ; FD15
    LDX #$08                    ; FD17
    JSR CopyPaletteBlock        ; FD19
    RTS                         ; FD1C
LoadPaletteBlock3:
    LDY #$30                    ; FD1D
    LDX #$0C                    ; FD1F
    JSR CopyPaletteBlock        ; FD21
    RTS                         ; FD24
CopyPaletteBlock:
    LDA ($04),Y                 ; FD25
    STA $0410,X                 ; FD27
    INY                         ; FD2A
    LDA ($04),Y                 ; FD2B
    STA $0411,X                 ; FD2D
    INY                         ; FD30
    LDA ($04),Y                 ; FD31
    STA $0412,X                 ; FD33
    INY                         ; FD36
    LDA ($04),Y                 ; FD37
    STA $0413,X                 ; FD39
    INY                         ; FD3C
    LDA ($04),Y                 ; FD3D
    STA $0430,X                 ; FD3F
    INY                         ; FD42
    LDA ($04),Y                 ; FD43
    STA $0431,X                 ; FD45
    INY                         ; FD48
    LDA ($04),Y                 ; FD49
    STA $0432,X                 ; FD4B
    INY                         ; FD4E
    LDA ($04),Y                 ; FD4F
    STA $0433,X                 ; FD51
    INY                         ; FD54
    LDA ($04),Y                 ; FD55
    STA $0450,X                 ; FD57
    INY                         ; FD5A
    LDA ($04),Y                 ; FD5B
    STA $0451,X                 ; FD5D
    INY                         ; FD60
    LDA ($04),Y                 ; FD61
    STA $0452,X                 ; FD63
    INY                         ; FD66
    LDA ($04),Y                 ; FD67
    STA $0453,X                 ; FD69
    INY                         ; FD6C
    LDA ($04),Y                 ; FD6D
    STA $0470,X                 ; FD6F
    INY                         ; FD72
    LDA ($04),Y                 ; FD73
    STA $0471,X                 ; FD75
    INY                         ; FD78
    LDA ($04),Y                 ; FD79
    STA $0472,X                 ; FD7B
    INY                         ; FD7E
    LDA ($04),Y                 ; FD7F
    STA $0473,X                 ; FD81
    LDA PaletteBuffer,X         ; FD84
    STA $0410,X                 ; FD87
    RTS                         ; FD8A
ProMain:
    CLD                         ; FD8B
    SEI                         ; FD8C
    LDX #$FF                    ; FD8D
    TXS                         ; FD8F
    LDA #$00                    ; FD90
    STA PPUCTRL                 ; FD92
    STA PPUMASK                 ; FD95
    STA PPUSCROLL               ; FD98
    STA PPUSCROLL               ; FD9B
    STA VT_TIMER_IRQOFF         ; FD9E
    LDX #$02                    ; FDA1
LFDA3:
    BIT PPUSTATUS               ; FDA3
    BPL LFDA3                   ; FDA6
LFDA8:
    BIT PPUSTATUS               ; FDA8
    BMI LFDA8                   ; FDAB
    DEX                         ; FDAD
    BNE LFDA3                   ; FDAE
    LDA #$C0                    ; FDB0
    STA JOY2                    ; FDB2
    LDX #$00                    ; FDB5
    LDA #$3F                    ; FDB7
    STA PPUADDR                 ; FDB9
    LDA #$00                    ; FDBC
    STA PPUADDR                 ; FDBE
LFDC1:
    LDA #$3F                    ; FDC1
    STA PPUDATA                 ; FDC3
    DEX                         ; FDC6
    BNE LFDC1                   ; FDC7
    LDA #$20                    ; FDC9
    STA PPUADDR                 ; FDCB
    LDA #$00                    ; FDCE
    STA PPUADDR                 ; FDD0
    LDX #$00                    ; FDD3
    LDY #$00                    ; FDD5
LFDD7:
    LDA #$00                    ; FDD7
    STA PPUDATA                 ; FDD9
    INY                         ; FDDC
    BNE LFDD7                   ; FDDD
    INX                         ; FDDF
    CPX #$10                    ; FDE0
    BNE LFDD7                   ; FDE2
    LDA #$00                    ; FDE4
    LDX #$00                    ; FDE6
LFDE8:
    STA $00,X                   ; FDE8
    STA OAMBuffer,X             ; FDEA
    STA VramQueue,X             ; FDED
    STA PaletteBuffer,X         ; FDF0
    STA $0500,X                 ; FDF3
    STA $0600,X                 ; FDF6
    STA $0700,X                 ; FDF9
    INX                         ; FDFC
    BNE LFDE8                   ; FDFD
    LDA $01FD                   ; FDFF
    STA Reg2018_Shadow          ; FE02
    LDA $01FE                   ; FE04
    STA LaunchChrBase           ; FE07
    LDA $01FF                   ; FE09
    STA LaunchSubGame           ; FE0C
    LDA #$00                    ; FE0E
    STA SND_CHN                 ; FE10
    LDA #$84                    ; FE13
    STA NMIFunPtr               ; FE15
    LDA #$FE                    ; FE17
    STA $3D                     ; FE19
    LDA #$11                    ; FE1B
    STA IRQFunPtr               ; FE1D
    LDA #$FF                    ; FE1F
    STA $3B                     ; FE21
    LDA #$00                    ; FE23
    STA IRQEnable               ; FE25
    LDA #$FF                    ; FE27
    STA PortC000Val             ; FE29
    LDA #$80                    ; FE2B
    STA PPUCTRL                 ; FE2D
    LDA #$1E                    ; FE30
    STA PPUMASK                 ; FE32
    CLI                         ; FE35
LFE36:
    LDA #$80                    ; FE36
    STA NMIFlag                 ; FE38
    LDA #$88                    ; FE3A
    STA PPUCTRL_Shadow          ; FE3C
    LDA #$00                    ; FE3E
    STA PPUMASK_Shadow          ; FE40
    LDA #$48                    ; FE42
    STA Reg2010_Shadow          ; FE44
    LDA #$FE                    ; FE46
    STA $05CD                   ; FE48
    JSR ClrACTFun               ; FE4B
    JSR LC139                   ; FE4E
    LDA NMIFlag                 ; FE51
    AND #$7F                    ; FE53
    STA NMIFlag                 ; FE55
    JSR WaitNMI                 ; FE57
    JMP LFE36                   ; FE5A
NMI:
    PHP                         ; FE5D
    PHA                         ; FE5E
    TXA                         ; FE5F
    PHA                         ; FE60
    TYA                         ; FE61
    PHA                         ; FE62
    JSR JmpNMIFunPtr            ; FE63
    LDA Addr8000Bank            ; FE66
    PHA                         ; FE68
    LDA #$0C                    ; FE69
    STA Addr8000Bank            ; FE6B
    JSR MapRom8000              ; FE6D
    JSR $8CB6                   ; FE70
    PLA                         ; FE73
    STA Addr8000Bank            ; FE74
    JSR MapRom8000              ; FE76
    PLA                         ; FE79
    TAY                         ; FE7A
    PLA                         ; FE7B
    TAX                         ; FE7C
    PLA                         ; FE7D
    PLP                         ; FE7E
    RTI                         ; FE7F
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE80
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FE84
    LDA #$00                    ; FE87
    STA $29                     ; FE89
    STA $2A                     ; FE8B
    STA $2B                     ; FE8D
    JSR LE985                   ; FE8F
    LDA PPUCTRL_Shadow          ; FE92
    AND #$7F                    ; FE94
    STA PPUCTRL                 ; FE96
    LDA PPUMASK_Shadow          ; FE99
    AND #$E7                    ; FE9B
    STA PPUMASK                 ; FE9D
    LDA NMIFlag                 ; FEA0
    AND #$80                    ; FEA2
    BNE LFED7                   ; FEA4
    LDA FrameCounter            ; FEA6
    CLC                         ; FEA8
    ADC #$01                    ; FEA9
    STA FrameCounter            ; FEAB
    LDA $27                     ; FEAD
    ADC #$00                    ; FEAF
    STA $27                     ; FEB1
    LDA $28                     ; FEB3
    ADC #$00                    ; FEB5
    STA $28                     ; FEB7
    JSR WriteChrBanks           ; FEB9
    JSR NmiVramBurst            ; FEBC
    JSR LE7C5                   ; FEBF
    JSR FlushVramQueue          ; FEC2
    JSR UploadPalette           ; FEC5
    LDA #$00                    ; FEC8
    STA VT_DMACTRL              ; FECA
    LDA #$00                    ; FECD
    STA OAMADDR                 ; FECF
    LDA #$02                    ; FED2
    STA OAMDMA                  ; FED4
LFED7:
    LDA ScrollX                 ; FED7
    STA PPUSCROLL               ; FED9
    LDA ScrollY                 ; FEDC
    STA PPUSCROLL               ; FEDE
    LDA Reg4106_Shadow          ; FEE1
    STA VT_4106                 ; FEE3
    LDA Reg2010_Shadow          ; FEE6
    STA VT_GFXCTRL1             ; FEE8
    LDA Reg2018_Shadow          ; FEEB
    STA VT_CHR_VA18             ; FEED
    LDA PPUCTRL_Shadow          ; FEF0
    ORA #$80                    ; FEF2
    STA PPUCTRL                 ; FEF4
    LDA PPUMASK_Shadow          ; FEF7
    STA PPUMASK                 ; FEF9
    RTS                         ; FEFC
IRQ:
    PHP                         ; FEFD
    PHA                         ; FEFE
    TXA                         ; FEFF
    PHA                         ; FF00
    TYA                         ; FF01
    PHA                         ; FF02
    JSR JmpIRQFunPtr            ; FF03
    PLA                         ; FF06
    TAY                         ; FF07
    PLA                         ; FF08
    TAX                         ; FF09
    PLA                         ; FF0A
    PLP                         ; FF0B
    RTI                         ; FF0C
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FF0D
    .byte $60
    LDY #$0A                    ; FF11
LFF13:
    DEY                         ; FF13
    BNE LFF13                   ; FF14
    LDA #$00                    ; FF16
    STA VT_TIMER_IRQOFF         ; FF18
    LDA $1C                     ; FF1B
    STA PPUADDR                 ; FF1D
    LDA $1D                     ; FF20
    STA PPUADDR                 ; FF22
    LDA $22                     ; FF25
    STA PPUSCROLL               ; FF27
    LDA $23                     ; FF2A
    STA PPUSCROLL               ; FF2C
    LDA $20                     ; FF2F
    STA PPUCTRL                 ; FF31
    LDA $21                     ; FF34
    STA PPUMASK                 ; FF36
    RTS                         ; FF39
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
    .byte $5D,$FE,$8B,$FD,$FD,$FE
