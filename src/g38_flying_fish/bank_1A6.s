; Flying Fish -- bank $1A6, file $34C000-$34DFFF, CPU $C000-$DFFF
; code 1680 bytes, CPU data 2234, graphics 0, untouched 4349
.segment "BANK_1A6"

    .incbin "baserom.bin", $34C000, $0800   ; 100% read by CPU
LC800:
    .byte $02
LC801:
    .byte $C8,$01,$12,$20,$0F,$00,$FF,$08,$00,$00,$00,$0E,$C8,$01,$00,$11
    .byte $00,$21,$00,$31,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$3C,$00,$20
    .byte $00,$18,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$32,$00,$16
    .byte $00,$23,$00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$19,$00,$29
    .byte $00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$A9,$00,$85
    .byte $7E,$A9,$00,$85,$7F,$A9,$80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9
    .byte $02,$85,$7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29
    .byte $04,$F0,$04,$A9,$02,$85,$7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85
    .byte $7E,$60
RunStateMachine:
    JSR RandomNext              ; C8C3
    LDA PadHeld                 ; C8C6
    BEQ LC8CD                   ; C8C8
    JSR RandomNext              ; C8CA
LC8CD:
    LDA StateMajor              ; C8CD
    LSR A                       ; C8CF
    LSR A                       ; C8D0
    LSR A                       ; C8D1
    LSR A                       ; C8D2
    JSR JumpTableA              ; C8D3
    .word StateMajor0           ; C8D6
    .word StateMajor1           ; C8D8
    .word StateMajor2           ; C8DA
    .word StateMajor3           ; C8DC
    .word StateMajor4           ; C8DE
    .word StateMajor5           ; C8E0
    .word StateMajor6           ; C8E2
StateMajor0:
    LDA #$A0                    ; C8E4
    STA PPUCTRL_Shadow          ; C8E6
    LDA PPUMASK_Shadow          ; C8E8
    ORA #$1E                    ; C8EA
    STA PPUMASK_Shadow          ; C8EC
    LDA #$40                    ; C8EE
    STA Reg2010_Shadow          ; C8F0
    JSR LEBFF                   ; C8F2
    LDA #$10                    ; C8F5
    JSR SetStateMajor           ; C8F7
    LDA #$FE                    ; C8FA
    STA $0E1F                   ; C8FC
    RTS                         ; C8FF
StateMajor1:
    LDA #$20                    ; C900
    JSR SetStateMajor           ; C902
    RTS                         ; C905
StateMajor2:
    LDA #$40                    ; C906
    JSR SetStateMajor           ; C908
    RTS                         ; C90B
StateMajor3:
    LDA #$40                    ; C90C
    JSR SetStateMajor           ; C90E
    RTS                         ; C911
    .byte $60
StateMajor4:
    LDY $0500                   ; C913
    LDA LC92C,Y                 ; C916
    STA AddrA000Bank            ; C919
    JSR MapRomA000              ; C91B
    LDA $0500                   ; C91E
    AND #$0F                    ; C921
    JSR JumpTableA              ; C923
    .byte $54,$A9,$54,$A9,$54,$A9
LC92C:
    .byte $0A,$0A,$0A
StateMajor5:
    RTS                         ; C92F
StateMajor6:
    RTS                         ; C930
LoadStage:
    LDA #$00                    ; C931
    STA $87                     ; C933
    LDA PPUCTRL_Shadow          ; C935
    AND #$7F                    ; C937
    STA PPUCTRL                 ; C939
    LDA PPUMASK_Shadow          ; C93C
    AND #$F7                    ; C93E
    AND #$EF                    ; C940
    STA PPUMASK                 ; C942
    JSR ClearPaletteBuffer      ; C945
    JSR WaitVBlankStart         ; C948
    JSR UploadPalette           ; C94B
    LDA Reg4106_Shadow          ; C94E
    STA VT_4106                 ; C950
    LDA $52                     ; C953
    ASL A                       ; C955
    TAY                         ; C956
    LDA LC800,Y                 ; C957
    STA $04                     ; C95A
    LDA LC801,Y                 ; C95C
    STA $05                     ; C95F
    BCC LC96D                   ; C961
    .byte $B9,$00,$C9,$85,$04,$B9,$01,$C9,$85,$05
LC96D:
    LDY #$00                    ; C96D
    LDA ($04),Y                 ; C96F
    STA $4A                     ; C971
    INY                         ; C973
    LDA ($04),Y                 ; C974
    STA $4B                     ; C976
    INY                         ; C978
    LDA ($04),Y                 ; C979
    STA $57                     ; C97B
    INY                         ; C97D
    LDA ($04),Y                 ; C97E
    STA $56                     ; C980
    INY                         ; C982
    LDA ($04),Y                 ; C983
    STA $4C                     ; C985
    INY                         ; C987
    LDA ($04),Y                 ; C988
    STA $4D                     ; C98A
    INY                         ; C98C
    LDA ($04),Y                 ; C98D
    STA $53                     ; C98F
    INY                         ; C991
    LDA ($04),Y                 ; C992
    STA $54                     ; C994
    INY                         ; C996
    LDA ($04),Y                 ; C997
    STA $4E                     ; C999
    INY                         ; C99B
    LDA ($04),Y                 ; C99C
    STA $4F                     ; C99E
    INY                         ; C9A0
    LDA ($04),Y                 ; C9A1
    STA $50                     ; C9A3
    INY                         ; C9A5
    LDA ($04),Y                 ; C9A6
    STA $51                     ; C9A8
    LDA Reg2010_Shadow          ; C9AA
    AND #$6D                    ; C9AC
    ORA #$04                    ; C9AE
    ORA $4B                     ; C9B0
    STA Reg2010_Shadow          ; C9B2
    STA VT_GFXCTRL1             ; C9B4
    LDA Reg2010_Shadow          ; C9B7
    AND #$10                    ; C9B9
    BEQ LC9D3                   ; C9BB
    LDA LaunchChrBase           ; C9BD
    CLC                         ; C9BF
    ADC #$00                    ; C9C0
    ASL A                       ; C9C2
    CLC                         ; C9C3
    ADC $4C                     ; C9C4
    STA $4C                     ; C9C6
    LDA LaunchChrBase           ; C9C8
    CLC                         ; C9CA
    ADC #$00                    ; C9CB
    ASL A                       ; C9CD
    CLC                         ; C9CE
    ADC $4D                     ; C9CF
    STA $4D                     ; C9D1
LC9D3:
    LDA Reg2010_Shadow          ; C9D3
    AND #$10                    ; C9D5
    BNE LC9F5                   ; C9D7
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4C,$85,$4C,$A5,$48
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4D,$85,$4D
LC9F5:
    LDA $4C                     ; C9F5
    STA ChrBank0000             ; C9F7
    LDA $4D                     ; C9F9
    STA ChrBank0800             ; C9FB
    JSR WriteChrBanks           ; C9FD
    LDA Reg2018_Shadow          ; CA00
    AND #$F7                    ; CA02
    ORA $53                     ; CA04
    STA Reg2018_Shadow          ; CA06
    STA VT_CHR_VA18             ; CA08
    JSR DrawStageNametables     ; CA0B
    LDA $50                     ; CA0E
    STA $04                     ; CA10
    LDA $51                     ; CA12
    STA $05                     ; CA14
    LDY #$00                    ; CA16
    LDX #$00                    ; CA18
LCA1A:
    LDA ($04),Y                 ; CA1A
    STA PaletteBuffer,X         ; CA1C
    INY                         ; CA1F
    LDA ($04),Y                 ; CA20
    STA $0480,X                 ; CA22
    INY                         ; CA25
    INX                         ; CA26
    CPX #$10                    ; CA27
    BNE LCA1A                   ; CA29
    LDX #$00                    ; CA2B
LCA2D:
    LDA ($04),Y                 ; CA2D
    STA $0420,X                 ; CA2F
    INY                         ; CA32
    LDA ($04),Y                 ; CA33
    STA $04A0,X                 ; CA35
    INY                         ; CA38
    INX                         ; CA39
    CPX #$10                    ; CA3A
    BNE LCA2D                   ; CA3C
    LDX #$00                    ; CA3E
LCA40:
    LDA ($04),Y                 ; CA40
    STA $0440,X                 ; CA42
    INY                         ; CA45
    LDA ($04),Y                 ; CA46
    STA $04C0,X                 ; CA48
    INY                         ; CA4B
    INX                         ; CA4C
    CPX #$10                    ; CA4D
    BNE LCA40                   ; CA4F
    LDX #$00                    ; CA51
LCA53:
    LDA ($04),Y                 ; CA53
    STA $0460,X                 ; CA55
    INY                         ; CA58
    LDA ($04),Y                 ; CA59
    STA $04E0,X                 ; CA5B
    INY                         ; CA5E
    INX                         ; CA5F
    CPX #$10                    ; CA60
    BNE LCA53                   ; CA62
    LDA PaletteBuffer           ; CA64
    STA $0408                   ; CA67
    STA $0410                   ; CA6A
    STA $0418                   ; CA6D
    LDA $55                     ; CA70
    AND #$03                    ; CA72
    STA $0F                     ; CA74
    LDA PPUCTRL_Shadow          ; CA76
    AND #$FC                    ; CA78
    ORA $0F                     ; CA7A
    STA PPUCTRL_Shadow          ; CA7C
    LDA $58                     ; CA7E
    AND #$0F                    ; CA80
    ASL A                       ; CA82
    ASL A                       ; CA83
    ASL A                       ; CA84
    ASL A                       ; CA85
    STA ScrollY                 ; CA86
    LDA $59                     ; CA88
    AND #$0F                    ; CA8A
    ASL A                       ; CA8C
    ASL A                       ; CA8D
    ASL A                       ; CA8E
    ASL A                       ; CA8F
    STA ScrollX                 ; CA90
    LDA $58                     ; CA92
    AND #$10                    ; CA94
    LSR A                       ; CA96
    LSR A                       ; CA97
    LSR A                       ; CA98
    STA $0F                     ; CA99
    LDA $59                     ; CA9B
    AND #$10                    ; CA9D
    LSR A                       ; CA9F
    LSR A                       ; CAA0
    LSR A                       ; CAA1
    LSR A                       ; CAA2
    ORA $0F                     ; CAA3
    CLC                         ; CAA5
    ADC #$00                    ; CAA6
    AND #$03                    ; CAA8
    STA $0F                     ; CAAA
    LDA PPUCTRL_Shadow          ; CAAC
    AND #$FC                    ; CAAE
    ORA $0F                     ; CAB0
    STA PPUCTRL_Shadow          ; CAB2
    JSR WaitVBlankStart         ; CAB4
    JSR UploadPalette           ; CAB7
    LDA ScrollX                 ; CABA
    STA PPUSCROLL               ; CABC
    LDA ScrollY                 ; CABF
    STA PPUSCROLL               ; CAC1
    LDA Reg2010_Shadow          ; CAC4
    STA VT_GFXCTRL1             ; CAC6
    LDA PPUCTRL_Shadow          ; CAC9
    STA PPUCTRL                 ; CACB
    LDA PPUMASK_Shadow          ; CACE
    STA PPUMASK                 ; CAD0
    RTS                         ; CAD3
DrawStageNametables:
    LDA $4A                     ; CAD4
    AND #$03                    ; CAD6
    JSR JumpTableA              ; CAD8
    .word DrawNametablesLayout0 ; CADB
    .word DrawNametablesLayout1 ; CADD
    .word DrawNametablesLayout2 ; CADF
    .word DrawNametablesLayout3 ; CAE1
DrawNametablesLayout0:
    LDA #$00                    ; CAE3
    STA $17                     ; CAE5
    LDA #$00                    ; CAE7
    STA $00                     ; CAE9
    LDA #$20                    ; CAEB
    STA $01                     ; CAED
    JSR DrawNametable           ; CAEF
    RTS                         ; CAF2
DrawNametablesLayout1:
    LDA #$00                    ; CAF3
    STA $17                     ; CAF5
    LDA #$00                    ; CAF7
    STA $00                     ; CAF9
    LDA #$20                    ; CAFB
    STA $01                     ; CAFD
    JSR DrawNametable           ; CAFF
    LDA #$01                    ; CB02
    STA $17                     ; CB04
    LDA #$00                    ; CB06
    STA $00                     ; CB08
    LDA #$2C                    ; CB0A
    STA $01                     ; CB0C
    JSR DrawNametable           ; CB0E
    RTS                         ; CB11
DrawNametablesLayout2:
    LDA #$00                    ; CB12
    STA $17                     ; CB14
    LDA #$00                    ; CB16
    STA $00                     ; CB18
    LDA #$20                    ; CB1A
    STA $01                     ; CB1C
    JSR DrawNametable           ; CB1E
    LDA #$01                    ; CB21
    STA $17                     ; CB23
    LDA #$00                    ; CB25
    STA $00                     ; CB27
    LDA #$2C                    ; CB29
    STA $01                     ; CB2B
    JSR DrawNametable           ; CB2D
    RTS                         ; CB30
DrawNametablesLayout3:
    LDA #$00                    ; CB31
    STA $17                     ; CB33
    LDA #$00                    ; CB35
    STA $00                     ; CB37
    LDA #$20                    ; CB39
    STA $01                     ; CB3B
    JSR DrawNametable           ; CB3D
    RTS                         ; CB40
DrawNametable:
    LDA $4E                     ; CB41
    CLC                         ; CB43
    ADC $17                     ; CB44
    STA $06                     ; CB46
    LDA $4F                     ; CB48
    ADC #$00                    ; CB4A
    STA $07                     ; CB4C
    LSR $06                     ; CB4E
    ROR $07                     ; CB50
    LSR $06                     ; CB52
    ROR $07                     ; CB54
    LSR $06                     ; CB56
    ROR $07                     ; CB58
    LDA #$06                    ; CB5A
    CLC                         ; CB5C
    ADC $06                     ; CB5D
    STA $02                     ; CB5F
    LDA #$00                    ; CB61
    CLC                         ; CB63
    ADC $07                     ; CB64
    STA $03                     ; CB66
    LDA $02                     ; CB68
    ASL A                       ; CB6A
    STA Addr8000Bank            ; CB6B
    JSR MapRom8000              ; CB6D
    LDA $4E                     ; CB70
    CLC                         ; CB72
    ADC $17                     ; CB73
    AND #$07                    ; CB75
    STA $07                     ; CB77
    LDA $4F                     ; CB79
    ADC #$00                    ; CB7B
    STA $06                     ; CB7D
    ASL $07                     ; CB7F
    ASL $07                     ; CB81
    LDA $07                     ; CB83
    CLC                         ; CB85
    ADC #$80                    ; CB86
    STA $05                     ; CB88
    LDA $06                     ; CB8A
    STA $04                     ; CB8C
    LDA $01                     ; CB8E
    STA PPUADDR                 ; CB90
    LDA $00                     ; CB93
    STA PPUADDR                 ; CB95
    LDA #$00                    ; CB98
    STA $06                     ; CB9A
    LDA #$04                    ; CB9C
    STA $07                     ; CB9E
    LDY #$00                    ; CBA0
LCBA2:
    LDA ($04),Y                 ; CBA2
    STA PPUDATA                 ; CBA4
    LDA $04                     ; CBA7
    CLC                         ; CBA9
    ADC #$01                    ; CBAA
    STA $04                     ; CBAC
    LDA $05                     ; CBAE
    ADC #$00                    ; CBB0
    STA $05                     ; CBB2
    LDA $06                     ; CBB4
    SEC                         ; CBB6
    SBC #$01                    ; CBB7
    STA $06                     ; CBB9
    LDA $07                     ; CBBB
    SBC #$00                    ; CBBD
    STA $07                     ; CBBF
    LDA $06                     ; CBC1
    ORA $07                     ; CBC3
    BNE LCBA2                   ; CBC5
    LDA $04                     ; CBC7
    SEC                         ; CBC9
    SBC #$40                    ; CBCA
    STA $04                     ; CBCC
    LDA $05                     ; CBCE
    SBC #$00                    ; CBD0
    STA $05                     ; CBD2
    LDA $01                     ; CBD4
    AND #$04                    ; CBD6
    STA $00                     ; CBD8
    LDA $01                     ; CBDA
    AND #$08                    ; CBDC
    LSR A                       ; CBDE
    ORA $00                     ; CBDF
    ASL A                       ; CBE1
    ASL A                       ; CBE2
    ASL A                       ; CBE3
    ASL A                       ; CBE4
    TAX                         ; CBE5
    LDY #$00                    ; CBE6
LCBE8:
    LDA ($04),Y                 ; CBE8
    STA $0140,X                 ; CBEA
    INX                         ; CBED
    INY                         ; CBEE
    CPY #$40                    ; CBEF
    BNE LCBE8                   ; CBF1
    RTS                         ; CBF3
QueueScreenBlockX2:
    TYA                         ; CBF4
    PHA                         ; CBF5
    TXA                         ; CBF6
    PHA                         ; CBF7
    LSR $05                     ; CBF8
    ROR $04                     ; CBFA
    LSR $03                     ; CBFC
    ROR $02                     ; CBFE
    LDA $05                     ; CC00
    LSR A                       ; CC02
    LSR A                       ; CC03
    CLC                         ; CC04
    ADC $4E                     ; CC05
    LSR A                       ; CC07
    LSR A                       ; CC08
    LSR A                       ; CC09
    CLC                         ; CC0A
    ADC #$06                    ; CC0B
    ASL A                       ; CC0D
    STA Addr8000Bank            ; CC0E
    JSR MapRom8000              ; CC10
    LDA $05                     ; CC13
    AND #$03                    ; CC15
    STA $01                     ; CC17
    LDA $05                     ; CC19
    LSR A                       ; CC1B
    LSR A                       ; CC1C
    CLC                         ; CC1D
    ADC $4E                     ; CC1E
    AND #$07                    ; CC20
    ASL A                       ; CC22
    ASL A                       ; CC23
    CLC                         ; CC24
    ADC $01                     ; CC25
    CLC                         ; CC27
    ADC #$80                    ; CC28
    STA $05                     ; CC2A
    LDA $03                     ; CC2C
    CLC                         ; CC2E
    AND #$0F                    ; CC2F
    ADC #$20                    ; CC31
    STA $03                     ; CC33
    LDX #$00                    ; CC35
LCC37:
    LDY #$00                    ; CC37
    TXA                         ; CC39
    PHA                         ; CC3A
    LDX VramQueueWrite          ; CC3B
    LDA $03                     ; CC3D
    STA VramQueue,X             ; CC3F
    INX                         ; CC42
    LDA $02                     ; CC43
    STA VramQueue,X             ; CC45
    INX                         ; CC48
    LDA $06                     ; CC49
    SEC                         ; CC4B
    SBC #$01                    ; CC4C
    ORA #$40                    ; CC4E
    STA VramQueue,X             ; CC50
    INX                         ; CC53
LCC54:
    LDA ($04),Y                 ; CC54
    STA VramQueue,X             ; CC56
    INX                         ; CC59
    INY                         ; CC5A
    CPY $06                     ; CC5B
    BNE LCC54                   ; CC5D
    STX VramQueueWrite          ; CC5F
    PLA                         ; CC61
    TAX                         ; CC62
    LDA $04                     ; CC63
    CLC                         ; CC65
    ADC #$20                    ; CC66
    STA $04                     ; CC68
    LDA $05                     ; CC6A
    ADC #$00                    ; CC6C
    STA $05                     ; CC6E
    LDA $02                     ; CC70
    CLC                         ; CC72
    ADC #$20                    ; CC73
    STA $02                     ; CC75
    LDA $03                     ; CC77
    ADC #$00                    ; CC79
    STA $03                     ; CC7B
    INX                         ; CC7D
    CPX $07                     ; CC7E
    BNE LCC37                   ; CC80
    PLA                         ; CC82
    TAX                         ; CC83
    PLA                         ; CC84
    TAY                         ; CC85
    RTS                         ; CC86
QueueScreenBlockX2_2:
    TYA                         ; CC87
    PHA                         ; CC88
    TXA                         ; CC89
    PHA                         ; CC8A
    LSR $05                     ; CC8B
    ROR $04                     ; CC8D
    LSR $03                     ; CC8F
    ROR $02                     ; CC91
    LDA $05                     ; CC93
    LSR A                       ; CC95
    LSR A                       ; CC96
    CLC                         ; CC97
    ADC $4E                     ; CC98
    LSR A                       ; CC9A
    LSR A                       ; CC9B
    LSR A                       ; CC9C
    CLC                         ; CC9D
    ADC #$06                    ; CC9E
    ASL A                       ; CCA0
    STA Addr8000Bank            ; CCA1
    JSR MapRom8000              ; CCA3
    LDX #$00                    ; CCA6
    LDY #$00                    ; CCA8
CopyScreenAttribute:
    TYA                         ; CCAA
    PHA                         ; CCAB
    STA $17                     ; CCAC
    CLC                         ; CCAE
    ADC $04                     ; CCAF
    STA $00                     ; CCB1
    LDA $05                     ; CCB3
    ADC #$00                    ; CCB5
    AND #$03                    ; CCB7
    STA $01                     ; CCB9
    LSR $01                     ; CCBB
    ROR $00                     ; CCBD
    LSR $01                     ; CCBF
    ROR $00                     ; CCC1
    LSR $01                     ; CCC3
    ROR $00                     ; CCC5
    LSR $01                     ; CCC7
    ROR $00                     ; CCC9
    LSR $01                     ; CCCB
    ROR $00                     ; CCCD
    LSR $01                     ; CCCF
    ROR $00                     ; CCD1
    LSR $01                     ; CCD3
    ROR $00                     ; CCD5
    ASL $00                     ; CCD7
    ASL $00                     ; CCD9
    ASL $00                     ; CCDB
    LDA $04                     ; CCDD
    CLC                         ; CCDF
    ADC $17                     ; CCE0
    AND #$1F                    ; CCE2
    LSR A                       ; CCE4
    LSR A                       ; CCE5
    CLC                         ; CCE6
    ADC $00                     ; CCE7
    CLC                         ; CCE9
    ADC #$C0                    ; CCEA
    STA $00                     ; CCEC
    LDA #$03                    ; CCEE
    STA $01                     ; CCF0
    LDA $05                     ; CCF2
    LSR A                       ; CCF4
    LSR A                       ; CCF5
    CLC                         ; CCF6
    ADC $4E                     ; CCF7
    AND #$07                    ; CCF9
    ASL A                       ; CCFB
    ASL A                       ; CCFC
    CLC                         ; CCFD
    ADC $01                     ; CCFE
    CLC                         ; CD00
    ADC #$80                    ; CD01
    STA $01                     ; CD03
    LDY #$00                    ; CD05
    LDA ($00),Y                 ; CD07
    STA $0E                     ; CD09
    LDA $04                     ; CD0B
    CLC                         ; CD0D
    ADC $17                     ; CD0E
    AND #$40                    ; CD10
    LSR A                       ; CD12
    LSR A                       ; CD13
    LSR A                       ; CD14
    LSR A                       ; CD15
    LSR A                       ; CD16
    STA $0F                     ; CD17
    LDA $04                     ; CD19
    CLC                         ; CD1B
    ADC $17                     ; CD1C
    AND #$02                    ; CD1E
    LSR A                       ; CD20
    CLC                         ; CD21
    ADC $0F                     ; CD22
    TAY                         ; CD24
    LDA $0E                     ; CD25
    AND LCE19,Y                 ; CD27
LCD2A:
    CPY #$00                    ; CD2A
    BEQ LCD34                   ; CD2C
    LSR A                       ; CD2E
    LSR A                       ; CD2F
    DEY                         ; CD30
    JMP LCD2A                   ; CD31
LCD34:
    STA $0F                     ; CD34
    PLA                         ; CD36
    TAY                         ; CD37
    CLC                         ; CD38
    ADC $02                     ; CD39
    STA $00                     ; CD3B
    LDA $03                     ; CD3D
    ADC #$00                    ; CD3F
    AND #$03                    ; CD41
    STA $01                     ; CD43
    TXA                         ; CD45
    PHA                         ; CD46
    TYA                         ; CD47
    PHA                         ; CD48
    LSR $01                     ; CD49
    ROR $00                     ; CD4B
    LSR $01                     ; CD4D
    ROR $00                     ; CD4F
    LSR $01                     ; CD51
    ROR $00                     ; CD53
    LSR $01                     ; CD55
    ROR $00                     ; CD57
    LSR $01                     ; CD59
    ROR $00                     ; CD5B
    LSR $01                     ; CD5D
    ROR $00                     ; CD5F
    LSR $01                     ; CD61
    ROR $00                     ; CD63
    ASL $00                     ; CD65
    ASL $00                     ; CD67
    ASL $00                     ; CD69
    LDA $02                     ; CD6B
    CLC                         ; CD6D
    ADC $17                     ; CD6E
    AND #$1F                    ; CD70
    LSR A                       ; CD72
    LSR A                       ; CD73
    CLC                         ; CD74
    ADC $00                     ; CD75
    STA $00                     ; CD77
    LDA $03                     ; CD79
    AND #$04                    ; CD7B
    ASL A                       ; CD7D
    ASL A                       ; CD7E
    ASL A                       ; CD7F
    ASL A                       ; CD80
    CLC                         ; CD81
    ADC $00                     ; CD82
    TAX                         ; CD84
    LDA $03                     ; CD85
    AND #$FC                    ; CD87
    CLC                         ; CD89
    ADC #$03                    ; CD8A
    CLC                         ; CD8C
    ADC #$20                    ; CD8D
    STA $01                     ; CD8F
    LDA $00                     ; CD91
    CLC                         ; CD93
    ADC #$C0                    ; CD94
    STA $00                     ; CD96
    LDA $02                     ; CD98
    CLC                         ; CD9A
    ADC $17                     ; CD9B
    AND #$40                    ; CD9D
    LSR A                       ; CD9F
    LSR A                       ; CDA0
    LSR A                       ; CDA1
    LSR A                       ; CDA2
    LSR A                       ; CDA3
    STA $0E                     ; CDA4
    LDA $02                     ; CDA6
    CLC                         ; CDA8
    ADC $17                     ; CDA9
    AND #$02                    ; CDAB
    LSR A                       ; CDAD
    CLC                         ; CDAE
    ADC $0E                     ; CDAF
    ASL A                       ; CDB1
    ASL A                       ; CDB2
    CLC                         ; CDB3
    ADC $0F                     ; CDB4
    TAY                         ; CDB6
    LDA $0140,X                 ; CDB7
    AND LCE2D,Y                 ; CDBA
    ORA LCE1D,Y                 ; CDBD
    STA $0140,X                 ; CDC0
    LDA $0140,X                 ; CDC3
    STA $0E                     ; CDC6
    LDX VramQueueWrite          ; CDC8
    LDA $01                     ; CDCA
    STA VramQueue,X             ; CDCC
    INX                         ; CDCF
    LDA $00                     ; CDD0
    STA VramQueue,X             ; CDD2
    INX                         ; CDD5
    LDA #$40                    ; CDD6
    STA VramQueue,X             ; CDD8
    INX                         ; CDDB
    LDA $0E                     ; CDDC
    STA VramQueue,X             ; CDDE
    INX                         ; CDE1
    STX VramQueueWrite          ; CDE2
    PLA                         ; CDE4
    TAY                         ; CDE5
    PLA                         ; CDE6
    TAX                         ; CDE7
    INY                         ; CDE8
    INY                         ; CDE9
    CPY $06                     ; CDEA
    BEQ LCDF1                   ; CDEC
    JMP CopyScreenAttribute     ; CDEE
LCDF1:
    LDA $04                     ; CDF1
    CLC                         ; CDF3
    ADC #$40                    ; CDF4
    STA $04                     ; CDF6
    LDA $05                     ; CDF8
    ADC #$00                    ; CDFA
    STA $05                     ; CDFC
    LDA $02                     ; CDFE
    CLC                         ; CE00
    ADC #$40                    ; CE01
    STA $02                     ; CE03
    LDA $03                     ; CE05
    ADC #$00                    ; CE07
    STA $03                     ; CE09
    INX                         ; CE0B
    INX                         ; CE0C
    CPX $07                     ; CE0D
    BEQ LCE14                   ; CE0F
    .byte $4C,$A8,$CC
LCE14:
    PLA                         ; CE14
    TAX                         ; CE15
    PLA                         ; CE16
    TAY                         ; CE17
    RTS                         ; CE18
LCE19:
    .byte $03,$0C,$30,$C0
LCE1D:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCE2D:
    .incbin "baserom.bin", $34CE2D, $0552   ; 0% read by CPU
LD37F:
    LDA $87                     ; D37F
    CMP #$00                    ; D381
    BEQ LD3E1                   ; D383
    .byte $C9,$FF,$F0,$58,$C9,$80,$D0,$54,$A5,$81,$85,$30,$20,$2A,$E2,$20
    .byte $92,$D7,$20,$08,$D6,$20,$A5,$D6,$20,$E2,$D3,$20,$41,$D5,$20,$80
    .byte $D5,$20,$A2,$D5,$20,$E6,$D5,$20,$6E,$D4,$A9,$00,$85,$01,$A5,$7E
    .byte $10,$04,$A9,$FF,$85,$01,$A5,$8C,$18,$65,$7E,$85,$8C,$A5,$8D,$65
    .byte $01,$85,$8D,$A9,$00,$85,$01,$A5,$7F,$10,$04,$A9,$FF,$85,$01,$A5
    .byte $8E,$18,$65,$7F,$85,$8E,$A5,$8F,$65,$01,$85,$8F
LD3E1:
    RTS                         ; D3E1
    .incbin "baserom.bin", $34D3E2, $0503   ; 0% read by CPU
LD8E5:
    RTS                         ; D8E5
LD8E6:
    LDA $87                     ; D8E6
    CMP #$80                    ; D8E8
    BNE LD8E5                   ; D8EA
    .byte $A5,$81,$85,$30,$20,$2A,$E2,$A5,$5C,$0A,$A8,$B9,$8E,$C8,$85,$02
    .byte $B9,$8F,$C8,$85,$03,$90,$0A,$B9,$8E,$C9,$85,$02,$B9,$8F,$C9,$85
    .byte $03,$A0,$04,$B1,$02,$85,$04,$C8,$B1,$02,$85,$05,$AD,$40,$0D,$85
    .byte $00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26
    .byte $01,$06,$00,$26,$01,$A5,$04,$18,$65,$00,$85,$02,$A5,$05,$65,$01
    .byte $85,$03,$A0,$00,$B1,$02,$C9,$FF,$D0,$01,$60,$8D,$42,$0D,$C8,$B1
    .byte $02,$8D,$43,$0D,$C8,$B1,$02,$8D,$44,$0D,$C8,$B1,$02,$8D,$45,$0D
    .byte $C8,$B1,$02,$8D,$46,$0D,$C8,$B1,$02,$8D,$47,$0D,$C8,$B1,$02,$8D
    .byte $48,$0D,$C8,$B1,$02,$8D,$49,$0D,$C8,$B1,$02,$8D,$4A,$0D,$C8,$B1
    .byte $02,$8D,$4B,$0D,$C8,$B1,$02,$8D,$4C,$0D,$C8,$B1,$02,$8D,$4D,$0D
    .byte $C8,$B1,$02,$8D,$4E,$0D,$C8,$B1,$02,$8D,$4F,$0D,$C8,$B1,$02,$8D
    .byte $50,$0D,$C8,$B1,$02,$8D,$51,$0D,$AD,$46,$0D,$38,$E5,$8C,$AD,$47
    .byte $0D,$E5,$8D,$D0,$1E,$AD,$48,$0D,$38,$E5,$8E,$AD,$49,$0D,$E5,$8F
    .byte $D0,$11,$AD,$4A,$0D,$29,$3F,$8D,$4A,$0D,$20,$D0,$D9,$EE,$40,$0D
    .byte $4C,$F3,$D8,$60,$AD,$4A,$0D,$29,$30,$4A,$4A,$4A,$4A,$20,$E9,$E1
    .byte $E4,$D9,$FB,$D9,$FB,$D9,$12,$DA,$AD,$4A,$0D,$29,$0F,$8D,$4A,$0D
    .byte $A9,$42,$85,$04,$A9,$0D,$85,$05,$20,$3E,$ED,$20,$44,$EC,$60,$AD
    .byte $4A,$0D,$29,$3F,$8D,$4A,$0D,$A9,$42,$85,$04,$A9,$0D,$85,$05,$20
    .byte $3E,$ED,$20,$74,$EC,$60,$AD,$4A,$0D,$29,$0F,$8D,$4A,$0D,$A9,$42
    .byte $85,$04,$A9,$0D,$85,$05,$20,$3E,$ED,$20,$50,$EC,$60
LDA29:
    JSR LDA30                   ; DA29
    JSR LDA58                   ; DA2C
    RTS                         ; DA2F
LDA30:
    LDA $0B48,X                 ; DA30
    CLC                         ; DA33
    ADC $0B1E,X                 ; DA34
    LSR A                       ; DA37
    STA $0E                     ; DA38
    LDA $0854,X                 ; DA3A
    SEC                         ; DA3D
    SBC $0B1E,X                 ; DA3E
    STA $12                     ; DA41
    LDA $0869,X                 ; DA43
    SBC #$00                    ; DA46
    STA $13                     ; DA48
    LDA $12                     ; DA4A
    CLC                         ; DA4C
    ADC $0E                     ; DA4D
    STA $12                     ; DA4F
    LDA $13                     ; DA51
    ADC #$00                    ; DA53
    STA $13                     ; DA55
    RTS                         ; DA57
LDA58:
    LDA $0B5D,X                 ; DA58
    CLC                         ; DA5B
    ADC $0B33,X                 ; DA5C
    LSR A                       ; DA5F
    STA $10                     ; DA60
    LDA $0893,X                 ; DA62
    SEC                         ; DA65
    SBC $0B33,X                 ; DA66
    STA $14                     ; DA69
    LDA $08A8,X                 ; DA6B
    SBC #$00                    ; DA6E
    STA $15                     ; DA70
    LDA $14                     ; DA72
    CLC                         ; DA74
    ADC $10                     ; DA75
    STA $14                     ; DA77
    LDA $15                     ; DA79
    ADC #$00                    ; DA7B
    STA $15                     ; DA7D
    RTS                         ; DA7F
LDA80:
    JSR LDA87                   ; DA80
    JSR LDAAF                   ; DA83
    RTS                         ; DA86
LDA87:
    LDA $0B48,Y                 ; DA87
    CLC                         ; DA8A
    ADC $0B1E,Y                 ; DA8B
    LSR A                       ; DA8E
    STA $00                     ; DA8F
    LDA $0854,Y                 ; DA91
    SEC                         ; DA94
    SBC $0B1E,Y                 ; DA95
    STA $06                     ; DA98
    LDA $0869,Y                 ; DA9A
    SBC #$00                    ; DA9D
    STA $07                     ; DA9F
    LDA $06                     ; DAA1
    CLC                         ; DAA3
    ADC $00                     ; DAA4
    STA $06                     ; DAA6
    LDA $07                     ; DAA8
    ADC #$00                    ; DAAA
    STA $07                     ; DAAC
    RTS                         ; DAAE
LDAAF:
    LDA $0B5D,Y                 ; DAAF
    CLC                         ; DAB2
    ADC $0B33,Y                 ; DAB3
    LSR A                       ; DAB6
    STA $04                     ; DAB7
    LDA $0893,Y                 ; DAB9
    SEC                         ; DABC
    SBC $0B33,Y                 ; DABD
    STA $02                     ; DAC0
    LDA $08A8,Y                 ; DAC2
    SBC #$00                    ; DAC5
    STA $03                     ; DAC7
    LDA $02                     ; DAC9
    CLC                         ; DACB
    ADC $04                     ; DACC
    STA $02                     ; DACE
    LDA $03                     ; DAD0
    ADC #$00                    ; DAD2
    STA $03                     ; DAD4
    RTS                         ; DAD6
TestHitOverlap:
    LDA $0E                     ; DAD7
    CLC                         ; DAD9
    ADC $00                     ; DADA
    STA $00                     ; DADC
    LDA $10                     ; DADE
    CLC                         ; DAE0
    ADC $04                     ; DAE1
    STA $04                     ; DAE3
    LDA $12                     ; DAE5
    SEC                         ; DAE7
    SBC $06                     ; DAE8
    STA $06                     ; DAEA
    LDA $13                     ; DAEC
    SBC $07                     ; DAEE
    STA $07                     ; DAF0
    BPL LDB05                   ; DAF2
    LDA $06                     ; DAF4
    EOR #$FF                    ; DAF6
    CLC                         ; DAF8
    ADC #$01                    ; DAF9
    STA $06                     ; DAFB
    LDA $07                     ; DAFD
    EOR #$FF                    ; DAFF
    ADC #$00                    ; DB01
    STA $07                     ; DB03
LDB05:
    LDA $14                     ; DB05
    SEC                         ; DB07
    SBC $02                     ; DB08
    STA $02                     ; DB0A
    LDA $15                     ; DB0C
    SBC $03                     ; DB0E
    STA $03                     ; DB10
    BPL LDB25                   ; DB12
    LDA $02                     ; DB14
    EOR #$FF                    ; DB16
    CLC                         ; DB18
    ADC #$01                    ; DB19
    STA $02                     ; DB1B
    LDA $03                     ; DB1D
    EOR #$FF                    ; DB1F
    ADC #$00                    ; DB21
    STA $03                     ; DB23
LDB25:
    LDA $07                     ; DB25
    BNE LDB38                   ; DB27
    LDA $03                     ; DB29
    BNE LDB38                   ; DB2B
    LDA $00                     ; DB2D
    CMP $06                     ; DB2F
    BCC LDB39                   ; DB31
    LDA $04                     ; DB33
    CMP $02                     ; DB35
    RTS                         ; DB37
LDB38:
    CLC                         ; DB38
LDB39:
    RTS                         ; DB39
LDB3A:
    TXA                         ; DB3A
    ORA #$40                    ; DB3B
    STA $0A76,Y                 ; DB3D
    TYA                         ; DB40
    ORA #$40                    ; DB41
    STA $0A76,X                 ; DB43
    LDA $0A37,X                 ; DB46
    CMP #$FF                    ; DB49
    BEQ LDB58                   ; DB4B
    .byte $38,$F9,$4C,$0A,$B0,$02,$A9,$00,$9D,$37,$0A
LDB58:
    LDA $0A37,Y                 ; DB58
    CMP #$FF                    ; DB5B
    BEQ LDB6A                   ; DB5D
    .byte $38,$FD,$4C,$0A,$B0,$02,$A9,$00,$99,$37,$0A
LDB6A:
    RTS                         ; DB6A
    .byte $A2,$00,$BD,$61,$0A,$29,$0F,$F0,$23,$20,$29,$DA,$A0,$13,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$61,$0A,$29,$0F,$F0,$0B,$20,$80,$DA,$20
    .byte $D7,$DA,$90,$03,$20,$3A,$DB,$C8,$C0,$14,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60
LDB9D:
    LDX #$00                    ; DB9D
LDB9F:
    LDA $0A61,X                 ; DB9F
    AND #$0F                    ; DBA2
    BEQ LDBC9                   ; DBA4
    JSR LDA29                   ; DBA6
    LDY #$01                    ; DBA9
LDBAB:
    TYA                         ; DBAB
    EOR FrameCounter            ; DBAC
    AND #$01                    ; DBAE
    BNE LDBC4                   ; DBB0
    LDA $0A61,Y                 ; DBB2
    AND #$0F                    ; DBB5
    BEQ LDBC4                   ; DBB7
    JSR LDA80                   ; DBB9
    JSR TestHitOverlap          ; DBBC
    BCC LDBC4                   ; DBBF
    JSR LDB3A                   ; DBC1
LDBC4:
    INY                         ; DBC4
    CPY #$11                    ; DBC5
    BNE LDBAB                   ; DBC7
LDBC9:
    INX                         ; DBC9
    CPX #$01                    ; DBCA
    BNE LDB9F                   ; DBCC
    RTS                         ; DBCE
    .byte $A2,$00,$BD,$61,$0A,$29,$0F,$F0,$23,$20,$29,$DA,$A0,$11,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$61,$0A,$29,$0F,$F0,$0B,$20,$80,$DA,$20
    .byte $D7,$DA,$90,$03,$20,$3A,$DB,$C8,$C0,$12,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60,$A2,$01,$BD,$61,$0A,$29,$0F,$F0,$23,$20,$29,$DA,$A0,$12
    .byte $98,$45,$26,$29,$01,$D0,$12,$B9,$61,$0A,$29,$0F,$F0,$0B,$20,$80
    .byte $DA,$20,$D7,$DA,$90,$03,$20,$3A,$DB,$C8,$C0,$13,$D0,$E2,$E8,$E0
    .byte $11,$D0,$D1,$60,$A2,$01,$BD,$61,$0A,$29,$0F,$F0,$23,$20,$29,$DA
    .byte $A0,$11,$98,$45,$26,$29,$01,$D0,$12,$B9,$61,$0A,$29,$0F,$F0,$0B
    .byte $20,$80,$DA,$20,$D7,$DA,$90,$03,$20,$3A,$DB,$C8,$C0,$12,$D0,$E2
    .byte $E8,$E0,$11,$D0,$D1,$60,$A2,$00,$BD,$61,$0A,$29,$0F,$F0,$2E,$A9
    .byte $FF,$9D,$16,$0D,$20,$29,$DA,$A0,$14,$B9,$61,$0A,$29,$0F,$F0,$18
    .byte $A9,$FF,$99,$16,$0D,$20,$80,$DA,$20,$D7,$DA,$90,$0B,$20,$3A,$DB
    .byte $98,$9D,$16,$0D,$8A,$99,$16,$0D,$C8,$C0,$15,$D0,$DC,$E8,$E0,$01
    .byte $D0,$C6,$60
LDCA2:
    LDX #$00                    ; DCA2
LDCA4:
    LDA $0A76,X                 ; DCA4
    AND #$40                    ; DCA7
    BEQ LDCB3                   ; DCA9
    LDA $0A76,X                 ; DCAB
    AND #$BF                    ; DCAE
    STA $0A76,X                 ; DCB0
LDCB3:
    INX                         ; DCB3
    CPX #$15                    ; DCB4
    BNE LDCA4                   ; DCB6
    RTS                         ; DCB8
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
    .byte $00,$00,$00,$00,$00,$00,$00
