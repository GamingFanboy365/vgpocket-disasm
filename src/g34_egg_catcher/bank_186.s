; Egg Catcher -- bank $186, file $30C000-$30DFFF, CPU $C000-$DFFF
; code 1672 bytes, CPU data 2223, graphics 0, untouched 4369
.segment "BANK_186"

    .incbin "baserom.bin", $30C000, $0800   ; 100% read by CPU
LC800:
    .byte $02
LC801:
    .byte $C8,$01,$12,$1A,$0F,$00,$FF,$08,$00,$00,$00,$0E,$C8,$09,$00,$19
    .byte $00,$29,$00,$39,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$2D
    .byte $00,$00,$00,$10,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$01
    .byte $00,$11,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$31,$00,$17
    .byte $00,$27,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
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
    JSR ClearAllObjects         ; C8F2
    LDA #$10                    ; C8F5
    JSR SetStateMajor           ; C8F7
    LDA #$FE                    ; C8FA
    STA $0CDF                   ; C8FC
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
    LDA #$0A                    ; C913
    STA AddrA000Bank            ; C915
    JSR MapRomA000              ; C917
    JSR $B560                   ; C91A
    RTS                         ; C91D
StateMajor5:
    RTS                         ; C91E
StateMajor6:
    RTS                         ; C91F
LoadStage:
    LDA #$00                    ; C920
    STA $87                     ; C922
    LDA PPUCTRL_Shadow          ; C924
    AND #$7F                    ; C926
    STA PPUCTRL                 ; C928
    LDA PPUMASK_Shadow          ; C92B
    AND #$F7                    ; C92D
    AND #$EF                    ; C92F
    STA PPUMASK                 ; C931
    JSR ClearPaletteBuffer      ; C934
    JSR WaitVBlankStart         ; C937
    JSR UploadPalette           ; C93A
    LDA Reg4106_Shadow          ; C93D
    STA VT_4106                 ; C93F
    LDA $52                     ; C942
    ASL A                       ; C944
    TAY                         ; C945
    LDA LC800,Y                 ; C946
    STA $04                     ; C949
    LDA LC801,Y                 ; C94B
    STA $05                     ; C94E
    BCC LC95C                   ; C950
    .byte $B9,$00,$C9,$85,$04,$B9,$01,$C9,$85,$05
LC95C:
    LDY #$00                    ; C95C
    LDA ($04),Y                 ; C95E
    STA $4A                     ; C960
    INY                         ; C962
    LDA ($04),Y                 ; C963
    STA $4B                     ; C965
    INY                         ; C967
    LDA ($04),Y                 ; C968
    STA $57                     ; C96A
    INY                         ; C96C
    LDA ($04),Y                 ; C96D
    STA $56                     ; C96F
    INY                         ; C971
    LDA ($04),Y                 ; C972
    STA $4C                     ; C974
    INY                         ; C976
    LDA ($04),Y                 ; C977
    STA $4D                     ; C979
    INY                         ; C97B
    LDA ($04),Y                 ; C97C
    STA $53                     ; C97E
    INY                         ; C980
    LDA ($04),Y                 ; C981
    STA $54                     ; C983
    INY                         ; C985
    LDA ($04),Y                 ; C986
    STA $4E                     ; C988
    INY                         ; C98A
    LDA ($04),Y                 ; C98B
    STA $4F                     ; C98D
    INY                         ; C98F
    LDA ($04),Y                 ; C990
    STA $50                     ; C992
    INY                         ; C994
    LDA ($04),Y                 ; C995
    STA $51                     ; C997
    LDA Reg2010_Shadow          ; C999
    AND #$6D                    ; C99B
    ORA #$04                    ; C99D
    ORA $4B                     ; C99F
    STA Reg2010_Shadow          ; C9A1
    STA VT_GFXCTRL1             ; C9A3
    LDA Reg2010_Shadow          ; C9A6
    AND #$10                    ; C9A8
    BEQ LC9C2                   ; C9AA
    LDA LaunchChrBase           ; C9AC
    CLC                         ; C9AE
    ADC #$00                    ; C9AF
    ASL A                       ; C9B1
    CLC                         ; C9B2
    ADC $4C                     ; C9B3
    STA $4C                     ; C9B5
    LDA LaunchChrBase           ; C9B7
    CLC                         ; C9B9
    ADC #$00                    ; C9BA
    ASL A                       ; C9BC
    CLC                         ; C9BD
    ADC $4D                     ; C9BE
    STA $4D                     ; C9C0
LC9C2:
    LDA Reg2010_Shadow          ; C9C2
    AND #$10                    ; C9C4
    BNE LC9E4                   ; C9C6
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4C,$85,$4C,$A5,$48
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4D,$85,$4D
LC9E4:
    LDA $4C                     ; C9E4
    STA ChrBank0000             ; C9E6
    LDA $4D                     ; C9E8
    STA ChrBank0800             ; C9EA
    JSR WriteChrBanks           ; C9EC
    LDA Reg2018_Shadow          ; C9EF
    AND #$F7                    ; C9F1
    ORA $53                     ; C9F3
    STA Reg2018_Shadow          ; C9F5
    STA VT_CHR_VA18             ; C9F7
    JSR DrawStageNametables     ; C9FA
    LDA $50                     ; C9FD
    STA $04                     ; C9FF
    LDA $51                     ; CA01
    STA $05                     ; CA03
    LDY #$00                    ; CA05
    LDX #$00                    ; CA07
LCA09:
    LDA ($04),Y                 ; CA09
    STA PaletteBuffer,X         ; CA0B
    INY                         ; CA0E
    LDA ($04),Y                 ; CA0F
    STA $0480,X                 ; CA11
    INY                         ; CA14
    INX                         ; CA15
    CPX #$10                    ; CA16
    BNE LCA09                   ; CA18
    LDX #$00                    ; CA1A
LCA1C:
    LDA ($04),Y                 ; CA1C
    STA $0420,X                 ; CA1E
    INY                         ; CA21
    LDA ($04),Y                 ; CA22
    STA $04A0,X                 ; CA24
    INY                         ; CA27
    INX                         ; CA28
    CPX #$10                    ; CA29
    BNE LCA1C                   ; CA2B
    LDX #$00                    ; CA2D
LCA2F:
    LDA ($04),Y                 ; CA2F
    STA $0440,X                 ; CA31
    INY                         ; CA34
    LDA ($04),Y                 ; CA35
    STA $04C0,X                 ; CA37
    INY                         ; CA3A
    INX                         ; CA3B
    CPX #$10                    ; CA3C
    BNE LCA2F                   ; CA3E
    LDX #$00                    ; CA40
LCA42:
    LDA ($04),Y                 ; CA42
    STA $0460,X                 ; CA44
    INY                         ; CA47
    LDA ($04),Y                 ; CA48
    STA $04E0,X                 ; CA4A
    INY                         ; CA4D
    INX                         ; CA4E
    CPX #$10                    ; CA4F
    BNE LCA42                   ; CA51
    LDA PaletteBuffer           ; CA53
    STA $0408                   ; CA56
    STA $0410                   ; CA59
    STA $0418                   ; CA5C
    LDA $55                     ; CA5F
    AND #$03                    ; CA61
    STA $0F                     ; CA63
    LDA PPUCTRL_Shadow          ; CA65
    AND #$FC                    ; CA67
    ORA $0F                     ; CA69
    STA PPUCTRL_Shadow          ; CA6B
    LDA $58                     ; CA6D
    AND #$0F                    ; CA6F
    ASL A                       ; CA71
    ASL A                       ; CA72
    ASL A                       ; CA73
    ASL A                       ; CA74
    STA ScrollY                 ; CA75
    LDA $59                     ; CA77
    AND #$0F                    ; CA79
    ASL A                       ; CA7B
    ASL A                       ; CA7C
    ASL A                       ; CA7D
    ASL A                       ; CA7E
    STA ScrollX                 ; CA7F
    LDA $58                     ; CA81
    AND #$10                    ; CA83
    LSR A                       ; CA85
    LSR A                       ; CA86
    LSR A                       ; CA87
    STA $0F                     ; CA88
    LDA $59                     ; CA8A
    AND #$10                    ; CA8C
    LSR A                       ; CA8E
    LSR A                       ; CA8F
    LSR A                       ; CA90
    LSR A                       ; CA91
    ORA $0F                     ; CA92
    CLC                         ; CA94
    ADC #$00                    ; CA95
    AND #$03                    ; CA97
    STA $0F                     ; CA99
    LDA PPUCTRL_Shadow          ; CA9B
    AND #$FC                    ; CA9D
    ORA $0F                     ; CA9F
    STA PPUCTRL_Shadow          ; CAA1
    JSR WaitVBlankStart         ; CAA3
    JSR UploadPalette           ; CAA6
    LDA ScrollX                 ; CAA9
    STA PPUSCROLL               ; CAAB
    LDA ScrollY                 ; CAAE
    STA PPUSCROLL               ; CAB0
    LDA Reg2010_Shadow          ; CAB3
    STA VT_GFXCTRL1             ; CAB5
    LDA PPUCTRL_Shadow          ; CAB8
    STA PPUCTRL                 ; CABA
    LDA PPUMASK_Shadow          ; CABD
    STA PPUMASK                 ; CABF
    RTS                         ; CAC2
DrawStageNametables:
    LDA $4A                     ; CAC3
    AND #$03                    ; CAC5
    JSR JumpTableA              ; CAC7
    .word DrawNametablesLayout0 ; CACA
    .word DrawNametablesLayout1 ; CACC
    .word DrawNametablesLayout2 ; CACE
    .word DrawNametablesLayout3 ; CAD0
DrawNametablesLayout0:
    LDA #$00                    ; CAD2
    STA $17                     ; CAD4
    LDA #$00                    ; CAD6
    STA $00                     ; CAD8
    LDA #$20                    ; CADA
    STA $01                     ; CADC
    JSR DrawNametable           ; CADE
    RTS                         ; CAE1
DrawNametablesLayout1:
    LDA #$00                    ; CAE2
    STA $17                     ; CAE4
    LDA #$00                    ; CAE6
    STA $00                     ; CAE8
    LDA #$20                    ; CAEA
    STA $01                     ; CAEC
    JSR DrawNametable           ; CAEE
    LDA #$01                    ; CAF1
    STA $17                     ; CAF3
    LDA #$00                    ; CAF5
    STA $00                     ; CAF7
    LDA #$2C                    ; CAF9
    STA $01                     ; CAFB
    JSR DrawNametable           ; CAFD
    RTS                         ; CB00
DrawNametablesLayout2:
    LDA #$00                    ; CB01
    STA $17                     ; CB03
    LDA #$00                    ; CB05
    STA $00                     ; CB07
    LDA #$20                    ; CB09
    STA $01                     ; CB0B
    JSR DrawNametable           ; CB0D
    LDA #$01                    ; CB10
    STA $17                     ; CB12
    LDA #$00                    ; CB14
    STA $00                     ; CB16
    LDA #$2C                    ; CB18
    STA $01                     ; CB1A
    JSR DrawNametable           ; CB1C
    RTS                         ; CB1F
DrawNametablesLayout3:
    LDA #$00                    ; CB20
    STA $17                     ; CB22
    LDA #$00                    ; CB24
    STA $00                     ; CB26
    LDA #$20                    ; CB28
    STA $01                     ; CB2A
    JSR DrawNametable           ; CB2C
    RTS                         ; CB2F
DrawNametable:
    LDA $4E                     ; CB30
    CLC                         ; CB32
    ADC $17                     ; CB33
    STA $06                     ; CB35
    LDA $4F                     ; CB37
    ADC #$00                    ; CB39
    STA $07                     ; CB3B
    LSR $06                     ; CB3D
    ROR $07                     ; CB3F
    LSR $06                     ; CB41
    ROR $07                     ; CB43
    LSR $06                     ; CB45
    ROR $07                     ; CB47
    LDA #$06                    ; CB49
    CLC                         ; CB4B
    ADC $06                     ; CB4C
    STA $02                     ; CB4E
    LDA #$00                    ; CB50
    CLC                         ; CB52
    ADC $07                     ; CB53
    STA $03                     ; CB55
    LDA $02                     ; CB57
    ASL A                       ; CB59
    STA Addr8000Bank            ; CB5A
    JSR MapRom8000              ; CB5C
    LDA $4E                     ; CB5F
    CLC                         ; CB61
    ADC $17                     ; CB62
    AND #$07                    ; CB64
    STA $07                     ; CB66
    LDA $4F                     ; CB68
    ADC #$00                    ; CB6A
    STA $06                     ; CB6C
    ASL $07                     ; CB6E
    ASL $07                     ; CB70
    LDA $07                     ; CB72
    CLC                         ; CB74
    ADC #$80                    ; CB75
    STA $05                     ; CB77
    LDA $06                     ; CB79
    STA $04                     ; CB7B
    LDA $01                     ; CB7D
    STA PPUADDR                 ; CB7F
    LDA $00                     ; CB82
    STA PPUADDR                 ; CB84
    LDA #$00                    ; CB87
    STA $06                     ; CB89
    LDA #$04                    ; CB8B
    STA $07                     ; CB8D
    LDY #$00                    ; CB8F
LCB91:
    LDA ($04),Y                 ; CB91
    STA PPUDATA                 ; CB93
    LDA $04                     ; CB96
    CLC                         ; CB98
    ADC #$01                    ; CB99
    STA $04                     ; CB9B
    LDA $05                     ; CB9D
    ADC #$00                    ; CB9F
    STA $05                     ; CBA1
    LDA $06                     ; CBA3
    SEC                         ; CBA5
    SBC #$01                    ; CBA6
    STA $06                     ; CBA8
    LDA $07                     ; CBAA
    SBC #$00                    ; CBAC
    STA $07                     ; CBAE
    LDA $06                     ; CBB0
    ORA $07                     ; CBB2
    BNE LCB91                   ; CBB4
    LDA $04                     ; CBB6
    SEC                         ; CBB8
    SBC #$40                    ; CBB9
    STA $04                     ; CBBB
    LDA $05                     ; CBBD
    SBC #$00                    ; CBBF
    STA $05                     ; CBC1
    LDA $01                     ; CBC3
    AND #$04                    ; CBC5
    STA $00                     ; CBC7
    LDA $01                     ; CBC9
    AND #$08                    ; CBCB
    LSR A                       ; CBCD
    ORA $00                     ; CBCE
    ASL A                       ; CBD0
    ASL A                       ; CBD1
    ASL A                       ; CBD2
    ASL A                       ; CBD3
    TAX                         ; CBD4
    LDY #$00                    ; CBD5
LCBD7:
    LDA ($04),Y                 ; CBD7
    STA $0140,X                 ; CBD9
    INX                         ; CBDC
    INY                         ; CBDD
    CPY #$40                    ; CBDE
    BNE LCBD7                   ; CBE0
    RTS                         ; CBE2
QueueScreenBlockX2:
    TYA                         ; CBE3
    PHA                         ; CBE4
    TXA                         ; CBE5
    PHA                         ; CBE6
    LSR $05                     ; CBE7
    ROR $04                     ; CBE9
    LSR $03                     ; CBEB
    ROR $02                     ; CBED
    LDA $05                     ; CBEF
    LSR A                       ; CBF1
    LSR A                       ; CBF2
    CLC                         ; CBF3
    ADC $4E                     ; CBF4
    LSR A                       ; CBF6
    LSR A                       ; CBF7
    LSR A                       ; CBF8
    CLC                         ; CBF9
    ADC #$06                    ; CBFA
    ASL A                       ; CBFC
    STA Addr8000Bank            ; CBFD
    JSR MapRom8000              ; CBFF
    LDA $05                     ; CC02
    AND #$03                    ; CC04
    STA $01                     ; CC06
    LDA $05                     ; CC08
    LSR A                       ; CC0A
    LSR A                       ; CC0B
    CLC                         ; CC0C
    ADC $4E                     ; CC0D
    AND #$07                    ; CC0F
    ASL A                       ; CC11
    ASL A                       ; CC12
    CLC                         ; CC13
    ADC $01                     ; CC14
    CLC                         ; CC16
    ADC #$80                    ; CC17
    STA $05                     ; CC19
    LDA $03                     ; CC1B
    CLC                         ; CC1D
    AND #$0F                    ; CC1E
    ADC #$20                    ; CC20
    STA $03                     ; CC22
    LDX #$00                    ; CC24
LCC26:
    LDY #$00                    ; CC26
    TXA                         ; CC28
    PHA                         ; CC29
    LDX VramQueueWrite          ; CC2A
    LDA $03                     ; CC2C
    STA VramQueue,X             ; CC2E
    INX                         ; CC31
    LDA $02                     ; CC32
    STA VramQueue,X             ; CC34
    INX                         ; CC37
    LDA $06                     ; CC38
    SEC                         ; CC3A
    SBC #$01                    ; CC3B
    ORA #$40                    ; CC3D
    STA VramQueue,X             ; CC3F
    INX                         ; CC42
LCC43:
    LDA ($04),Y                 ; CC43
    STA VramQueue,X             ; CC45
    INX                         ; CC48
    INY                         ; CC49
    CPY $06                     ; CC4A
    BNE LCC43                   ; CC4C
    STX VramQueueWrite          ; CC4E
    PLA                         ; CC50
    TAX                         ; CC51
    LDA $04                     ; CC52
    CLC                         ; CC54
    ADC #$20                    ; CC55
    STA $04                     ; CC57
    LDA $05                     ; CC59
    ADC #$00                    ; CC5B
    STA $05                     ; CC5D
    LDA $02                     ; CC5F
    CLC                         ; CC61
    ADC #$20                    ; CC62
    STA $02                     ; CC64
    LDA $03                     ; CC66
    ADC #$00                    ; CC68
    STA $03                     ; CC6A
    INX                         ; CC6C
    CPX $07                     ; CC6D
    BNE LCC26                   ; CC6F
    PLA                         ; CC71
    TAX                         ; CC72
    PLA                         ; CC73
    TAY                         ; CC74
    RTS                         ; CC75
QueueScreenBlockX2_2:
    TYA                         ; CC76
    PHA                         ; CC77
    TXA                         ; CC78
    PHA                         ; CC79
    LSR $05                     ; CC7A
    ROR $04                     ; CC7C
    LSR $03                     ; CC7E
    ROR $02                     ; CC80
    LDA $05                     ; CC82
    LSR A                       ; CC84
    LSR A                       ; CC85
    CLC                         ; CC86
    ADC $4E                     ; CC87
    LSR A                       ; CC89
    LSR A                       ; CC8A
    LSR A                       ; CC8B
    CLC                         ; CC8C
    ADC #$06                    ; CC8D
    ASL A                       ; CC8F
    STA Addr8000Bank            ; CC90
    JSR MapRom8000              ; CC92
    LDX #$00                    ; CC95
    LDY #$00                    ; CC97
CopyScreenAttribute:
    TYA                         ; CC99
    PHA                         ; CC9A
    STA $17                     ; CC9B
    CLC                         ; CC9D
    ADC $04                     ; CC9E
    STA $00                     ; CCA0
    LDA $05                     ; CCA2
    ADC #$00                    ; CCA4
    AND #$03                    ; CCA6
    STA $01                     ; CCA8
    LSR $01                     ; CCAA
    ROR $00                     ; CCAC
    LSR $01                     ; CCAE
    ROR $00                     ; CCB0
    LSR $01                     ; CCB2
    ROR $00                     ; CCB4
    LSR $01                     ; CCB6
    ROR $00                     ; CCB8
    LSR $01                     ; CCBA
    ROR $00                     ; CCBC
    LSR $01                     ; CCBE
    ROR $00                     ; CCC0
    LSR $01                     ; CCC2
    ROR $00                     ; CCC4
    ASL $00                     ; CCC6
    ASL $00                     ; CCC8
    ASL $00                     ; CCCA
    LDA $04                     ; CCCC
    CLC                         ; CCCE
    ADC $17                     ; CCCF
    AND #$1F                    ; CCD1
    LSR A                       ; CCD3
    LSR A                       ; CCD4
    CLC                         ; CCD5
    ADC $00                     ; CCD6
    CLC                         ; CCD8
    ADC #$C0                    ; CCD9
    STA $00                     ; CCDB
    LDA #$03                    ; CCDD
    STA $01                     ; CCDF
    LDA $05                     ; CCE1
    LSR A                       ; CCE3
    LSR A                       ; CCE4
    CLC                         ; CCE5
    ADC $4E                     ; CCE6
    AND #$07                    ; CCE8
    ASL A                       ; CCEA
    ASL A                       ; CCEB
    CLC                         ; CCEC
    ADC $01                     ; CCED
    CLC                         ; CCEF
    ADC #$80                    ; CCF0
    STA $01                     ; CCF2
    LDY #$00                    ; CCF4
    LDA ($00),Y                 ; CCF6
    STA $0E                     ; CCF8
    LDA $04                     ; CCFA
    CLC                         ; CCFC
    ADC $17                     ; CCFD
    AND #$40                    ; CCFF
    LSR A                       ; CD01
    LSR A                       ; CD02
    LSR A                       ; CD03
    LSR A                       ; CD04
    LSR A                       ; CD05
    STA $0F                     ; CD06
    LDA $04                     ; CD08
    CLC                         ; CD0A
    ADC $17                     ; CD0B
    AND #$02                    ; CD0D
    LSR A                       ; CD0F
    CLC                         ; CD10
    ADC $0F                     ; CD11
    TAY                         ; CD13
    LDA $0E                     ; CD14
    AND LCE08,Y                 ; CD16
LCD19:
    CPY #$00                    ; CD19
    BEQ LCD23                   ; CD1B
    LSR A                       ; CD1D
    LSR A                       ; CD1E
    DEY                         ; CD1F
    JMP LCD19                   ; CD20
LCD23:
    STA $0F                     ; CD23
    PLA                         ; CD25
    TAY                         ; CD26
    CLC                         ; CD27
    ADC $02                     ; CD28
    STA $00                     ; CD2A
    LDA $03                     ; CD2C
    ADC #$00                    ; CD2E
    AND #$03                    ; CD30
    STA $01                     ; CD32
    TXA                         ; CD34
    PHA                         ; CD35
    TYA                         ; CD36
    PHA                         ; CD37
    LSR $01                     ; CD38
    ROR $00                     ; CD3A
    LSR $01                     ; CD3C
    ROR $00                     ; CD3E
    LSR $01                     ; CD40
    ROR $00                     ; CD42
    LSR $01                     ; CD44
    ROR $00                     ; CD46
    LSR $01                     ; CD48
    ROR $00                     ; CD4A
    LSR $01                     ; CD4C
    ROR $00                     ; CD4E
    LSR $01                     ; CD50
    ROR $00                     ; CD52
    ASL $00                     ; CD54
    ASL $00                     ; CD56
    ASL $00                     ; CD58
    LDA $02                     ; CD5A
    CLC                         ; CD5C
    ADC $17                     ; CD5D
    AND #$1F                    ; CD5F
    LSR A                       ; CD61
    LSR A                       ; CD62
    CLC                         ; CD63
    ADC $00                     ; CD64
    STA $00                     ; CD66
    LDA $03                     ; CD68
    AND #$04                    ; CD6A
    ASL A                       ; CD6C
    ASL A                       ; CD6D
    ASL A                       ; CD6E
    ASL A                       ; CD6F
    CLC                         ; CD70
    ADC $00                     ; CD71
    TAX                         ; CD73
    LDA $03                     ; CD74
    AND #$FC                    ; CD76
    CLC                         ; CD78
    ADC #$03                    ; CD79
    CLC                         ; CD7B
    ADC #$20                    ; CD7C
    STA $01                     ; CD7E
    LDA $00                     ; CD80
    CLC                         ; CD82
    ADC #$C0                    ; CD83
    STA $00                     ; CD85
    LDA $02                     ; CD87
    CLC                         ; CD89
    ADC $17                     ; CD8A
    AND #$40                    ; CD8C
    LSR A                       ; CD8E
    LSR A                       ; CD8F
    LSR A                       ; CD90
    LSR A                       ; CD91
    LSR A                       ; CD92
    STA $0E                     ; CD93
    LDA $02                     ; CD95
    CLC                         ; CD97
    ADC $17                     ; CD98
    AND #$02                    ; CD9A
    LSR A                       ; CD9C
    CLC                         ; CD9D
    ADC $0E                     ; CD9E
    ASL A                       ; CDA0
    ASL A                       ; CDA1
    CLC                         ; CDA2
    ADC $0F                     ; CDA3
    TAY                         ; CDA5
    LDA $0140,X                 ; CDA6
    AND LCE1C,Y                 ; CDA9
    ORA LCE0C,Y                 ; CDAC
    STA $0140,X                 ; CDAF
    LDA $0140,X                 ; CDB2
    STA $0E                     ; CDB5
    LDX VramQueueWrite          ; CDB7
    LDA $01                     ; CDB9
    STA VramQueue,X             ; CDBB
    INX                         ; CDBE
    LDA $00                     ; CDBF
    STA VramQueue,X             ; CDC1
    INX                         ; CDC4
    LDA #$40                    ; CDC5
    STA VramQueue,X             ; CDC7
    INX                         ; CDCA
    LDA $0E                     ; CDCB
    STA VramQueue,X             ; CDCD
    INX                         ; CDD0
    STX VramQueueWrite          ; CDD1
    PLA                         ; CDD3
    TAY                         ; CDD4
    PLA                         ; CDD5
    TAX                         ; CDD6
    INY                         ; CDD7
    INY                         ; CDD8
    CPY $06                     ; CDD9
    BEQ LCDE0                   ; CDDB
    JMP CopyScreenAttribute     ; CDDD
LCDE0:
    LDA $04                     ; CDE0
    CLC                         ; CDE2
    ADC #$40                    ; CDE3
    STA $04                     ; CDE5
    LDA $05                     ; CDE7
    ADC #$00                    ; CDE9
    STA $05                     ; CDEB
    LDA $02                     ; CDED
    CLC                         ; CDEF
    ADC #$40                    ; CDF0
    STA $02                     ; CDF2
    LDA $03                     ; CDF4
    ADC #$00                    ; CDF6
    STA $03                     ; CDF8
    INX                         ; CDFA
    INX                         ; CDFB
    CPX $07                     ; CDFC
    BEQ LCE03                   ; CDFE
    .byte $4C,$97,$CC
LCE03:
    PLA                         ; CE03
    TAX                         ; CE04
    PLA                         ; CE05
    TAY                         ; CE06
    RTS                         ; CE07
LCE08:
    .byte $03,$0C,$30,$C0
LCE0C:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCE1C:
    .incbin "baserom.bin", $30CE1C, $0552   ; 0% read by CPU
LD36E:
    LDA $87                     ; D36E
    CMP #$00                    ; D370
    BEQ LD3D0                   ; D372
    .byte $C9,$FF,$F0,$58,$C9,$80,$D0,$54,$A5,$81,$85,$30,$20,$2A,$E2,$20
    .byte $81,$D7,$20,$F7,$D5,$20,$94,$D6,$20,$D1,$D3,$20,$30,$D5,$20,$6F
    .byte $D5,$20,$91,$D5,$20,$D5,$D5,$20,$5D,$D4,$A9,$00,$85,$01,$A5,$7E
    .byte $10,$04,$A9,$FF,$85,$01,$A5,$8C,$18,$65,$7E,$85,$8C,$A5,$8D,$65
    .byte $01,$85,$8D,$A9,$00,$85,$01,$A5,$7F,$10,$04,$A9,$FF,$85,$01,$A5
    .byte $8E,$18,$65,$7F,$85,$8E,$A5,$8F,$65,$01,$85,$8F
LD3D0:
    RTS                         ; D3D0
    .incbin "baserom.bin", $30D3D1, $0503   ; 0% read by CPU
LD8D4:
    RTS                         ; D8D4
LD8D5:
    LDA $87                     ; D8D5
    CMP #$80                    ; D8D7
    BNE LD8D4                   ; D8D9
    .byte $A5,$81,$85,$30,$20,$2A,$E2,$A5,$5C,$0A,$A8,$B9,$8E,$C8,$85,$02
    .byte $B9,$8F,$C8,$85,$03,$90,$0A,$B9,$8E,$C9,$85,$02,$B9,$8F,$C9,$85
    .byte $03,$A0,$04,$B1,$02,$85,$04,$C8,$B1,$02,$85,$05,$AD,$00,$0C,$85
    .byte $00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26
    .byte $01,$06,$00,$26,$01,$A5,$04,$18,$65,$00,$85,$02,$A5,$05,$65,$01
    .byte $85,$03,$A0,$00,$B1,$02,$C9,$FF,$D0,$01,$60,$8D,$02,$0C,$C8,$B1
    .byte $02,$8D,$03,$0C,$C8,$B1,$02,$8D,$04,$0C,$C8,$B1,$02,$8D,$05,$0C
    .byte $C8,$B1,$02,$8D,$06,$0C,$C8,$B1,$02,$8D,$07,$0C,$C8,$B1,$02,$8D
    .byte $08,$0C,$C8,$B1,$02,$8D,$09,$0C,$C8,$B1,$02,$8D,$0A,$0C,$C8,$B1
    .byte $02,$8D,$0B,$0C,$C8,$B1,$02,$8D,$0C,$0C,$C8,$B1,$02,$8D,$0D,$0C
    .byte $C8,$B1,$02,$8D,$0E,$0C,$C8,$B1,$02,$8D,$0F,$0C,$C8,$B1,$02,$8D
    .byte $10,$0C,$C8,$B1,$02,$8D,$11,$0C,$AD,$06,$0C,$38,$E5,$8C,$AD,$07
    .byte $0C,$E5,$8D,$D0,$1E,$AD,$08,$0C,$38,$E5,$8E,$AD,$09,$0C,$E5,$8F
    .byte $D0,$11,$AD,$0A,$0C,$29,$3F,$8D,$0A,$0C,$20,$BF,$D9,$EE,$00,$0C
    .byte $4C,$E2,$D8,$60,$AD,$0A,$0C,$29,$30,$4A,$4A,$4A,$4A,$20,$E9,$E1
    .byte $D3,$D9,$EA,$D9,$EA,$D9,$01,$DA,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C
    .byte $A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$28,$EC,$20,$2E,$EB,$60,$AD
    .byte $0A,$0C,$29,$3F,$8D,$0A,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20
    .byte $28,$EC,$20,$5E,$EB,$60,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C,$A9,$02
    .byte $85,$04,$A9,$0C,$85,$05,$20,$28,$EC,$20,$3A,$EB,$60
HitCenterOfX:
    JSR HitCenterYOfX           ; DA18
    JSR HitCenterXOfX           ; DA1B
    RTS                         ; DA1E
HitCenterYOfX:
    LDA $0A80,X                 ; DA1F
    CLC                         ; DA22
    ADC $0A60,X                 ; DA23
    LSR A                       ; DA26
    STA $0E                     ; DA27
    LDA EVTYPosiL,X             ; DA29
    SEC                         ; DA2C
    SBC $0A60,X                 ; DA2D
    STA $12                     ; DA30
    LDA $0850,X                 ; DA32
    SBC #$00                    ; DA35
    STA $13                     ; DA37
    LDA $12                     ; DA39
    CLC                         ; DA3B
    ADC $0E                     ; DA3C
    STA $12                     ; DA3E
    LDA $13                     ; DA40
    ADC #$00                    ; DA42
    STA $13                     ; DA44
    RTS                         ; DA46
HitCenterXOfX:
    LDA $0A90,X                 ; DA47
    CLC                         ; DA4A
    ADC $0A70,X                 ; DA4B
    LSR A                       ; DA4E
    STA $10                     ; DA4F
    LDA EVTXPosiL,X             ; DA51
    SEC                         ; DA54
    SBC $0A70,X                 ; DA55
    STA $14                     ; DA58
    LDA $0880,X                 ; DA5A
    SBC #$00                    ; DA5D
    STA $15                     ; DA5F
    LDA $14                     ; DA61
    CLC                         ; DA63
    ADC $10                     ; DA64
    STA $14                     ; DA66
    LDA $15                     ; DA68
    ADC #$00                    ; DA6A
    STA $15                     ; DA6C
    RTS                         ; DA6E
HitCenterOfY:
    JSR HitCenterYOfY           ; DA6F
    JSR HitCenterXOfY           ; DA72
    RTS                         ; DA75
HitCenterYOfY:
    LDA $0A80,Y                 ; DA76
    CLC                         ; DA79
    ADC $0A60,Y                 ; DA7A
    LSR A                       ; DA7D
    STA $00                     ; DA7E
    LDA EVTYPosiL,Y             ; DA80
    SEC                         ; DA83
    SBC $0A60,Y                 ; DA84
    STA $06                     ; DA87
    LDA $0850,Y                 ; DA89
    SBC #$00                    ; DA8C
    STA $07                     ; DA8E
    LDA $06                     ; DA90
    CLC                         ; DA92
    ADC $00                     ; DA93
    STA $06                     ; DA95
    LDA $07                     ; DA97
    ADC #$00                    ; DA99
    STA $07                     ; DA9B
    RTS                         ; DA9D
HitCenterXOfY:
    LDA $0A90,Y                 ; DA9E
    CLC                         ; DAA1
    ADC $0A70,Y                 ; DAA2
    LSR A                       ; DAA5
    STA $04                     ; DAA6
    LDA EVTXPosiL,Y             ; DAA8
    SEC                         ; DAAB
    SBC $0A70,Y                 ; DAAC
    STA $02                     ; DAAF
    LDA $0880,Y                 ; DAB1
    SBC #$00                    ; DAB4
    STA $03                     ; DAB6
    LDA $02                     ; DAB8
    CLC                         ; DABA
    ADC $04                     ; DABB
    STA $02                     ; DABD
    LDA $03                     ; DABF
    ADC #$00                    ; DAC1
    STA $03                     ; DAC3
    RTS                         ; DAC5
TestHitOverlap:
    LDA $0E                     ; DAC6
    CLC                         ; DAC8
    ADC $00                     ; DAC9
    STA $00                     ; DACB
    LDA $10                     ; DACD
    CLC                         ; DACF
    ADC $04                     ; DAD0
    STA $04                     ; DAD2
    LDA $12                     ; DAD4
    SEC                         ; DAD6
    SBC $06                     ; DAD7
    STA $06                     ; DAD9
    LDA $13                     ; DADB
    SBC $07                     ; DADD
    STA $07                     ; DADF
    BPL LDAF4                   ; DAE1
    LDA $06                     ; DAE3
    EOR #$FF                    ; DAE5
    CLC                         ; DAE7
    ADC #$01                    ; DAE8
    STA $06                     ; DAEA
    LDA $07                     ; DAEC
    EOR #$FF                    ; DAEE
    ADC #$00                    ; DAF0
    STA $07                     ; DAF2
LDAF4:
    LDA $14                     ; DAF4
    SEC                         ; DAF6
    SBC $02                     ; DAF7
    STA $02                     ; DAF9
    LDA $15                     ; DAFB
    SBC $03                     ; DAFD
    STA $03                     ; DAFF
    BPL LDB14                   ; DB01
    LDA $02                     ; DB03
    EOR #$FF                    ; DB05
    CLC                         ; DB07
    ADC #$01                    ; DB08
    STA $02                     ; DB0A
    LDA $03                     ; DB0C
    EOR #$FF                    ; DB0E
    ADC #$00                    ; DB10
    STA $03                     ; DB12
LDB14:
    LDA $07                     ; DB14
    BNE LDB27                   ; DB16
    LDA $03                     ; DB18
    BNE LDB27                   ; DB1A
    LDA $00                     ; DB1C
    CMP $06                     ; DB1E
    BCC LDB28                   ; DB20
    LDA $04                     ; DB22
    CMP $02                     ; DB24
    RTS                         ; DB26
LDB27:
    CLC                         ; DB27
LDB28:
    RTS                         ; DB28
RecordHit:
    TXA                         ; DB29
    ORA #$40                    ; DB2A
    STA $09E0,Y                 ; DB2C
    TYA                         ; DB2F
    ORA #$40                    ; DB30
    STA $09E0,X                 ; DB32
    LDA $09B0,X                 ; DB35
    CMP #$FF                    ; DB38
    BEQ LDB47                   ; DB3A
    .byte $38,$F9,$C0,$09,$B0,$02,$A9,$00,$9D,$B0,$09
LDB47:
    LDA $09B0,Y                 ; DB47
    CMP #$FF                    ; DB4A
    BEQ LDB59                   ; DB4C
    .byte $38,$FD,$C0,$09,$B0,$02,$A9,$00,$99,$B0,$09
LDB59:
    RTS                         ; DB59
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$18,$DA,$A0,$0E,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$6F,$DA,$20
    .byte $C6,$DA,$90,$03,$20,$29,$DB,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60
LDB8C:
    LDX #$00                    ; DB8C
LDB8E:
    LDA $09D0,X                 ; DB8E
    AND #$0F                    ; DB91
    BEQ LDBB8                   ; DB93
    JSR HitCenterOfX            ; DB95
    LDY #$01                    ; DB98
LDB9A:
    TYA                         ; DB9A
    EOR FrameCounter            ; DB9B
    AND #$01                    ; DB9D
    BNE LDBB3                   ; DB9F
    LDA $09D0,Y                 ; DBA1
    AND #$0F                    ; DBA4
    BEQ LDBB3                   ; DBA6
    JSR HitCenterOfY            ; DBA8
    JSR TestHitOverlap          ; DBAB
    BCC LDBB3                   ; DBAE
    JSR RecordHit               ; DBB0
LDBB3:
    INY                         ; DBB3
    CPY #$0C                    ; DBB4
    BNE LDB9A                   ; DBB6
LDBB8:
    INX                         ; DBB8
    CPX #$01                    ; DBB9
    BNE LDB8E                   ; DBBB
    RTS                         ; DBBD
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$18,$DA,$A0,$0C,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$6F,$DA,$20
    .byte $C6,$DA,$90,$03,$20,$29,$DB,$C8,$C0,$0D,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$18,$DA,$A0,$0D
    .byte $98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$6F
    .byte $DA,$20,$C6,$DA,$90,$03,$20,$29,$DB,$C8,$C0,$0E,$D0,$E2,$E8,$E0
    .byte $0C,$D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$18,$DA
    .byte $A0,$0C,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B
    .byte $20,$6F,$DA,$20,$C6,$DA,$90,$03,$20,$29,$DB,$C8,$C0,$0D,$D0,$E2
    .byte $E8,$E0,$0C,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9
    .byte $FF,$9D,$E0,$0B,$20,$18,$DA,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18
    .byte $A9,$FF,$99,$E0,$0B,$20,$6F,$DA,$20,$C6,$DA,$90,$0B,$20,$29,$DB
    .byte $98,$9D,$E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
    .byte $D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; DC91
LDC93:
    LDA $09E0,X                 ; DC93
    AND #$40                    ; DC96
    BEQ LDCA2                   ; DC98
    LDA $09E0,X                 ; DC9A
    AND #$BF                    ; DC9D
    STA $09E0,X                 ; DC9F
LDCA2:
    INX                         ; DCA2
    CPX #$10                    ; DCA3
    BNE LDC93                   ; DCA5
    RTS                         ; DCA7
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
