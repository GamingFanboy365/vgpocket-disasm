; Egg Catcher -- bank $186, file $30C000-$30DFFF, CPU $C000-$DFFF
; code 4639 bytes, CPU data 2225, graphics 0, untouched 4367
.segment "BANK_186"

    .incbin "baserom.bin", $30C000, $0800   ; 100% read by CPU
LC800:
    .addr LC802                 ; C800
LC802:
    .byte $01,$12,$1A,$0F,$00,$FF,$08,$00,$00,$00
    .addr LC80E                 ; C80C
LC80E:
    .byte $09,$00,$19,$00,$29,$00,$39,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$2D,$00,$00,$00,$10,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$01,$00,$11,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $31,$00,$17,$00,$27,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC88E:
    LDA #$00                    ; C88E
    STA MapSpeedY               ; C890
    LDA #$00                    ; C892
    STA MapSpeedX               ; C894
    LDA #$80                    ; C896
    STA MapScrollRequest        ; C898
    LDA PadHeld                 ; C89A
    AND #$01                    ; C89C
    BEQ LC8A4                   ; C89E
    LDA #$02                    ; C8A0
    STA MapSpeedX               ; C8A2
LC8A4:
    LDA PadHeld                 ; C8A4
    AND #$02                    ; C8A6
    BEQ LC8AE                   ; C8A8
    LDA #$FE                    ; C8AA
    STA MapSpeedX               ; C8AC
LC8AE:
    LDA PadHeld                 ; C8AE
    AND #$04                    ; C8B0
    BEQ LC8B8                   ; C8B2
    LDA #$02                    ; C8B4
    STA MapSpeedY               ; C8B6
LC8B8:
    LDA PadHeld                 ; C8B8
    AND #$08                    ; C8BA
    BEQ LC8C2                   ; C8BC
    LDA #$FE                    ; C8BE
    STA MapSpeedY               ; C8C0
LC8C2:
    RTS                         ; C8C2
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
; data region $30C8E0-$30C8E3 (unused): entries 5 and 6 of the StateMajor jump table (words $C91E and $C91F, two RTS stubs): the game only sets the major states $10-$46 (SetStateMajor), and IncStateMajor/NextStateMajor are not called, so entries 5 and 6 are never taken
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
    STA SndRequest              ; C8FC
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
; data region $30C912-$30C912 (unused): RTS after JSR SetStateMajor, RTS at $C90E-$C911: never reached (no branch or pointer to $C912)
    .byte $60
StateMajor4:
    LDA #$0A                    ; C913
    STA AddrA000Bank            ; C915
    JSR MapRomA000              ; C917
    JSR DispatchGameState       ; C91A
    RTS                         ; C91D
StateMajor5:
    RTS                         ; C91E
StateMajor6:
    RTS                         ; C91F
LoadStage:
    LDA #$00                    ; C920
    STA MapScrollRequest        ; C922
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
    LDA StageNumber             ; C942
    ASL A                       ; C944
    TAY                         ; C945
    LDA LC800,Y                 ; C946
    STA $04                     ; C949
    LDA LC800+1,Y               ; C94B
    STA $05                     ; C94E
    BCC LC95C                   ; C950
    LDA StateMajor1,Y           ; C952
    STA $04                     ; C955
    LDA StateMajor1+1,Y         ; C957
    STA $05                     ; C95A
LC95C:
    LDY #$00                    ; C95C
    LDA ($04),Y                 ; C95E
    STA StageLayout             ; C960
    INY                         ; C962
    LDA ($04),Y                 ; C963
    STA StageGfxBits            ; C965
    INY                         ; C967
    LDA ($04),Y                 ; C968
    STA StageRecordByte2        ; C96A
    INY                         ; C96C
    LDA ($04),Y                 ; C96D
    STA StageRecordByte3        ; C96F
    INY                         ; C971
    LDA ($04),Y                 ; C972
    STA StageChrBank0           ; C974
    INY                         ; C976
    LDA ($04),Y                 ; C977
    STA StageChrBank1           ; C979
    INY                         ; C97B
    LDA ($04),Y                 ; C97C
    STA StageChrHiBits          ; C97E
    INY                         ; C980
    LDA ($04),Y                 ; C981
    STA StageRecordByte7        ; C983
    INY                         ; C985
    LDA ($04),Y                 ; C986
    STA StageFirstScreen        ; C988
    INY                         ; C98A
    LDA ($04),Y                 ; C98B
LC98D:
    STA StageFirstScreen+1      ; C98D
LC98F:
    INY                         ; C98F
    LDA ($04),Y                 ; C990
    STA StagePalettePtr         ; C992
    INY                         ; C994
    LDA ($04),Y                 ; C995
    STA StagePalettePtr+1       ; C997
    LDA Reg2010_Shadow          ; C999
    AND #$6D                    ; C99B
    ORA #$04                    ; C99D
    ORA StageGfxBits            ; C99F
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
    ADC StageChrBank0           ; C9B3
    STA StageChrBank0           ; C9B5
    LDA LaunchChrBase           ; C9B7
    CLC                         ; C9B9
    ADC #$00                    ; C9BA
    ASL A                       ; C9BC
    CLC                         ; C9BD
    ADC StageChrBank1           ; C9BE
    STA StageChrBank1           ; C9C0
LC9C2:
    LDA Reg2010_Shadow          ; C9C2
    AND #$10                    ; C9C4
    BNE LC9E4                   ; C9C6
    LDA LaunchChrBase           ; C9C8
    CLC                         ; C9CA
    ADC #$00                    ; C9CB
    ASL A                       ; C9CD
    ASL A                       ; C9CE
    ASL A                       ; C9CF
    ASL A                       ; C9D0
    CLC                         ; C9D1
    ADC StageChrBank0           ; C9D2
    STA StageChrBank0           ; C9D4
    LDA LaunchChrBase           ; C9D6
    CLC                         ; C9D8
    ADC #$00                    ; C9D9
    ASL A                       ; C9DB
    ASL A                       ; C9DC
    ASL A                       ; C9DD
    ASL A                       ; C9DE
    CLC                         ; C9DF
    ADC StageChrBank1           ; C9E0
    STA StageChrBank1           ; C9E2
LC9E4:
    LDA StageChrBank0           ; C9E4
    STA ChrBank0000             ; C9E6
    LDA StageChrBank1           ; C9E8
    STA ChrBank0800             ; C9EA
    JSR WriteChrBanks           ; C9EC
    LDA Reg2018_Shadow          ; C9EF
    AND #$F7                    ; C9F1
    ORA StageChrHiBits          ; C9F3
    STA Reg2018_Shadow          ; C9F5
    STA VT_CHR_VA18             ; C9F7
    JSR DrawStageNametables     ; C9FA
    LDA StagePalettePtr         ; C9FD
    STA $04                     ; C9FF
    LDA StagePalettePtr+1       ; CA01
    STA $05                     ; CA03
    LDY #$00                    ; CA05
    LDX #$00                    ; CA07
LCA09:
    LDA ($04),Y                 ; CA09
    STA PaletteBuffer,X         ; CA0B
    INY                         ; CA0E
    LDA ($04),Y                 ; CA0F
    STA PaletteBytes+128,X      ; CA11
    INY                         ; CA14
    INX                         ; CA15
    CPX #$10                    ; CA16
    BNE LCA09                   ; CA18
    LDX #$00                    ; CA1A
LCA1C:
    LDA ($04),Y                 ; CA1C
    STA PaletteBytes+32,X       ; CA1E
    INY                         ; CA21
    LDA ($04),Y                 ; CA22
    STA PaletteBytes+160,X      ; CA24
    INY                         ; CA27
    INX                         ; CA28
    CPX #$10                    ; CA29
    BNE LCA1C                   ; CA2B
    LDX #$00                    ; CA2D
LCA2F:
    LDA ($04),Y                 ; CA2F
    STA PaletteBytes+64,X       ; CA31
    INY                         ; CA34
    LDA ($04),Y                 ; CA35
    STA PaletteBytes+192,X      ; CA37
    INY                         ; CA3A
    INX                         ; CA3B
    CPX #$10                    ; CA3C
    BNE LCA2F                   ; CA3E
    LDX #$00                    ; CA40
LCA42:
    LDA ($04),Y                 ; CA42
    STA PaletteBytes+96,X       ; CA44
    INY                         ; CA47
    LDA ($04),Y                 ; CA48
    STA PaletteBytes+224,X      ; CA4A
    INY                         ; CA4D
    INX                         ; CA4E
    CPX #$10                    ; CA4F
    BNE LCA42                   ; CA51
    LDA PaletteBuffer           ; CA53
    STA PaletteBytes+8          ; CA56
    STA PaletteBytes+16         ; CA59
    STA PaletteBytes+24         ; CA5C
    LDA StageStartNametable     ; CA5F
    AND #$03                    ; CA61
    STA $0F                     ; CA63
    LDA PPUCTRL_Shadow          ; CA65
    AND #$FC                    ; CA67
    ORA $0F                     ; CA69
    STA PPUCTRL_Shadow          ; CA6B
    LDA StageStartScrollY       ; CA6D
    AND #$0F                    ; CA6F
    ASL A                       ; CA71
    ASL A                       ; CA72
    ASL A                       ; CA73
    ASL A                       ; CA74
    STA ScrollY                 ; CA75
    LDA StageStartScrollX       ; CA77
    AND #$0F                    ; CA79
    ASL A                       ; CA7B
    ASL A                       ; CA7C
    ASL A                       ; CA7D
    ASL A                       ; CA7E
    STA ScrollX                 ; CA7F
    LDA StageStartScrollY       ; CA81
    AND #$10                    ; CA83
    LSR A                       ; CA85
    LSR A                       ; CA86
    LSR A                       ; CA87
    STA $0F                     ; CA88
    LDA StageStartScrollX       ; CA8A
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
    LDA StageLayout             ; CAC3
    AND #$03                    ; CAC5
    JSR JumpTableA              ; CAC7
; data region $30CACA-$30CACB (table): entry 0 of the DrawNametablesLayout jump table at $CACA, indexed by StageLayout & 3
    .word DrawNametablesLayout0 ; CACA
    .word DrawNametablesLayout1 ; CACC
; data region $30CACE-$30CAD1 (table): entries 2 and 3 of the DrawNametablesLayout jump table at $CACA, indexed by StageLayout & 3
    .word DrawNametablesLayout2 ; CACE
    .word DrawNametablesLayout3 ; CAD0
DrawNametablesLayout0:
    LDA #$00                    ; CAD2
    STA ScreenOffset            ; CAD4
    LDA #$00                    ; CAD6
    STA $00                     ; CAD8
    LDA #$20                    ; CADA
    STA $01                     ; CADC
    JSR DrawNametable           ; CADE
    RTS                         ; CAE1
DrawNametablesLayout1:
    LDA #$00                    ; CAE2
    STA ScreenOffset            ; CAE4
    LDA #$00                    ; CAE6
    STA $00                     ; CAE8
    LDA #$20                    ; CAEA
    STA $01                     ; CAEC
    JSR DrawNametable           ; CAEE
    LDA #$01                    ; CAF1
    STA ScreenOffset            ; CAF3
    LDA #$00                    ; CAF5
    STA $00                     ; CAF7
    LDA #$2C                    ; CAF9
    STA $01                     ; CAFB
    JSR DrawNametable           ; CAFD
    RTS                         ; CB00
DrawNametablesLayout2:
    LDA #$00                    ; CB01
    STA ScreenOffset            ; CB03
    LDA #$00                    ; CB05
    STA $00                     ; CB07
    LDA #$20                    ; CB09
    STA $01                     ; CB0B
    JSR DrawNametable           ; CB0D
    LDA #$01                    ; CB10
    STA ScreenOffset            ; CB12
    LDA #$00                    ; CB14
    STA $00                     ; CB16
    LDA #$2C                    ; CB18
    STA $01                     ; CB1A
    JSR DrawNametable           ; CB1C
    RTS                         ; CB1F
DrawNametablesLayout3:
    LDA #$00                    ; CB20
    STA ScreenOffset            ; CB22
    LDA #$00                    ; CB24
    STA $00                     ; CB26
    LDA #$20                    ; CB28
    STA $01                     ; CB2A
    JSR DrawNametable           ; CB2C
    RTS                         ; CB2F
DrawNametable:
    LDA StageFirstScreen        ; CB30
    CLC                         ; CB32
    ADC ScreenOffset            ; CB33
    STA $06                     ; CB35
    LDA StageFirstScreen+1      ; CB37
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
    LDA StageFirstScreen        ; CB5F
    CLC                         ; CB61
    ADC ScreenOffset            ; CB62
    AND #$07                    ; CB64
    STA $07                     ; CB66
    LDA StageFirstScreen+1      ; CB68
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
    STA AttrTableCopy,X         ; CBD9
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
    ADC StageFirstScreen        ; CBF4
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
    ADC StageFirstScreen        ; CC0D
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
    ADC StageFirstScreen        ; CC87
    LSR A                       ; CC89
    LSR A                       ; CC8A
    LSR A                       ; CC8B
    CLC                         ; CC8C
    ADC #$06                    ; CC8D
    ASL A                       ; CC8F
    STA Addr8000Bank            ; CC90
    JSR MapRom8000              ; CC92
    LDX #$00                    ; CC95
CopyScreenAttributeRow:
    LDY #$00                    ; CC97
CopyScreenAttribute:
    TYA                         ; CC99
    PHA                         ; CC9A
    STA ScreenOffset            ; CC9B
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
    ADC ScreenOffset            ; CCCF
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
    ADC StageFirstScreen        ; CCE6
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
    ADC ScreenOffset            ; CCFD
    AND #$40                    ; CCFF
    LSR A                       ; CD01
    LSR A                       ; CD02
    LSR A                       ; CD03
    LSR A                       ; CD04
    LSR A                       ; CD05
    STA $0F                     ; CD06
    LDA $04                     ; CD08
    CLC                         ; CD0A
    ADC ScreenOffset            ; CD0B
    AND #$02                    ; CD0D
    LSR A                       ; CD0F
    CLC                         ; CD10
    ADC $0F                     ; CD11
    TAY                         ; CD13
    LDA $0E                     ; CD14
    AND LCE08,Y                 ; CD16
CopyScreenAttributeShift:
    CPY #$00                    ; CD19
    BEQ LCD23                   ; CD1B
    LSR A                       ; CD1D
    LSR A                       ; CD1E
    DEY                         ; CD1F
    JMP CopyScreenAttributeShift; CD20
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
    ADC ScreenOffset            ; CD5D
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
    ADC ScreenOffset            ; CD8A
    AND #$40                    ; CD8C
    LSR A                       ; CD8E
    LSR A                       ; CD8F
    LSR A                       ; CD90
    LSR A                       ; CD91
    LSR A                       ; CD92
    STA $0E                     ; CD93
    LDA $02                     ; CD95
    CLC                         ; CD97
    ADC ScreenOffset            ; CD98
    AND #$02                    ; CD9A
    LSR A                       ; CD9C
    CLC                         ; CD9D
    ADC $0E                     ; CD9E
    ASL A                       ; CDA0
    ASL A                       ; CDA1
    CLC                         ; CDA2
    ADC $0F                     ; CDA3
    TAY                         ; CDA5
    LDA AttrTableCopy,X         ; CDA6
    AND LCE1C,Y                 ; CDA9
    ORA LCE0C,Y                 ; CDAC
    STA AttrTableCopy,X         ; CDAF
    LDA AttrTableCopy,X         ; CDB2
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
    JMP CopyScreenAttributeRow  ; CE00
LCE03:
    PLA                         ; CE03
    TAX                         ; CE04
    PLA                         ; CE05
    TAY                         ; CE06
    RTS                         ; CE07
LCE08:
; data region $30CE08-$30CE08 (table): bank 186 $CE08: entry 0 ($03) of the 4-entry attribute mask table ($03 $0C $30 $C0), read by AND $CE08,Y at $CD16 with Y = ((($04 + $17) AND $40) >> 5) + ((($04 + $17) AND $02) >> 1), 0-3 (computed at $CCFA-$CD13); entries 1-3 were read in recordings. Entry 0's own read flag is also the dummy read after the RTS at $CE07
    .byte $03,$0C,$30,$C0
LCE0C:
; data region $30CE0C-$30CE1B (table): attribute ORA mask table, 16 entries, read by ORA $CE0C,Y at $CDAC with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCE1C:
; data region $30CE1C-$30CE2B (table): attribute AND mask table, 16 entries, read by AND $CE1C,Y at $CDA9 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; CE2C
    AND #$7F                    ; CE2E
    STA PPUCTRL                 ; CE30
    LDA PPUMASK_Shadow          ; CE33
    AND #$F7                    ; CE35
    AND #$EF                    ; CE37
    STA PPUMASK                 ; CE39
    JSR ClearPaletteBuffer      ; CE3C
    JSR WaitVBlankStart         ; CE3F
    JSR UploadPalette           ; CE42
    LDA Reg4106_Shadow          ; CE45
    STA VT_4106                 ; CE47
    LDA MapNumber               ; CE4A
    ASL A                       ; CE4C
    TAY                         ; CE4D
    LDA LC88E,Y                 ; CE4E
    STA $04                     ; CE51
    LDA LC88E+1,Y               ; CE53
    STA $05                     ; CE56
    BCC LCE64                   ; CE58
    LDA LC98D+1,Y               ; CE5A
    STA $04                     ; CE5D
    LDA LC98F,Y                 ; CE5F
    STA $05                     ; CE62
LCE64:
    LDY #$00                    ; CE64
    LDA ($04),Y                 ; CE66
    STA MapBank                 ; CE68
    INY                         ; CE6A
    LDA ($04),Y                 ; CE6B
    STA MapGfxBits              ; CE6D
    INY                         ; CE6F
    LDA ($04),Y                 ; CE70
    STA $00                     ; CE72
    INY                         ; CE74
    LDA ($04),Y                 ; CE75
    STA $01                     ; CE77
    LDA MapBank                 ; CE79
    STA Addr8000Bank            ; CE7B
    JSR MapRom8000              ; CE7D
    LDY #$00                    ; CE80
    LDA ($00),Y                 ; CE82
    STA MapHeight               ; CE84
    INY                         ; CE86
    LDA ($00),Y                 ; CE87
    STA MapWidth                ; CE89
    INY                         ; CE8B
    LDA ($00),Y                 ; CE8C
    STA MapBottomLimit          ; CE8E
    INY                         ; CE90
    LDA ($00),Y                 ; CE91
    STA MapBottomLimit+1        ; CE93
    INY                         ; CE95
    LDA ($00),Y                 ; CE96
    STA MapRightLimit           ; CE98
    INY                         ; CE9A
    LDA ($00),Y                 ; CE9B
    STA MapRightLimit+1         ; CE9D
    INY                         ; CE9F
    LDA ($00),Y                 ; CEA0
    STA MapChrBank0             ; CEA2
    INY                         ; CEA4
    LDA ($00),Y                 ; CEA5
    STA MapChrBank1             ; CEA7
    INY                         ; CEA9
    LDA ($00),Y                 ; CEAA
    STA MapChrHiBits            ; CEAC
    INY                         ; CEAE
    LDA ($00),Y                 ; CEAF
    STA MapHeaderByte           ; CEB1
    INY                         ; CEB3
    LDA ($00),Y                 ; CEB4
    STA MapScreenTable          ; CEB6
    INY                         ; CEB8
    LDA ($00),Y                 ; CEB9
    STA MapScreenTable+1        ; CEBB
    INY                         ; CEBD
    LDA ($00),Y                 ; CEBE
    STA MapMetatileTable        ; CEC0
    INY                         ; CEC2
    LDA ($00),Y                 ; CEC3
    STA MapMetatileTable+1      ; CEC5
    INY                         ; CEC7
    LDA ($00),Y                 ; CEC8
    STA MapPalettePtr           ; CECA
    INY                         ; CECC
    LDA ($00),Y                 ; CECD
    STA MapPalettePtr+1         ; CECF
    INY                         ; CED1
    LDA ($00),Y                 ; CED2
    STA MapScreenInfoTable      ; CED4
    INY                         ; CED6
    LDA ($00),Y                 ; CED7
    STA MapScreenInfoTable+1    ; CED9
    INY                         ; CEDB
    LDA ($00),Y                 ; CEDC
    STA MapHeaderWord78         ; CEDE
    INY                         ; CEE0
    LDA ($00),Y                 ; CEE1
    STA MapHeaderWord78+1       ; CEE3
    INY                         ; CEE5
    LDA ($00),Y                 ; CEE6
    STA MapHeaderWord7C         ; CEE8
    INY                         ; CEEA
    LDA ($00),Y                 ; CEEB
    STA MapHeaderWord7C+1       ; CEED
    LDA #$00                    ; CEEF
    STA ScrollY                 ; CEF1
    STA ScrollX                 ; CEF3
    STA CamTileRow              ; CEF5
    STA CamTileCol              ; CEF7
    LDA #$00                    ; CEF9
    STA MapObjectIndex          ; CEFB
    STA Unused0C01              ; CEFE
    STA MapScrollRequest        ; CF01
    LDA Reg2010_Shadow          ; CF03
    AND #$6D                    ; CF05
    ORA #$04                    ; CF07
    ORA MapGfxBits              ; CF09
    STA Reg2010_Shadow          ; CF0B
    STA VT_GFXCTRL1             ; CF0D
    LDA Reg2010_Shadow          ; CF10
    AND #$10                    ; CF12
    BEQ LCF2C                   ; CF14
    LDA LaunchChrBase           ; CF16
    CLC                         ; CF18
    ADC #$02                    ; CF19
    ASL A                       ; CF1B
    CLC                         ; CF1C
    ADC MapChrBank0             ; CF1D
    STA MapChrBank0             ; CF1F
    LDA LaunchChrBase           ; CF21
    CLC                         ; CF23
    ADC #$02                    ; CF24
    ASL A                       ; CF26
    CLC                         ; CF27
    ADC MapChrBank1             ; CF28
    STA MapChrBank1             ; CF2A
LCF2C:
    LDA Reg2010_Shadow          ; CF2C
    AND #$10                    ; CF2E
    BNE LCF4E                   ; CF30
    LDA LaunchChrBase           ; CF32
    CLC                         ; CF34
    ADC #$02                    ; CF35
    ASL A                       ; CF37
    ASL A                       ; CF38
    ASL A                       ; CF39
    ASL A                       ; CF3A
    CLC                         ; CF3B
    ADC MapChrBank0             ; CF3C
    STA MapChrBank0             ; CF3E
    LDA LaunchChrBase           ; CF40
    CLC                         ; CF42
    ADC #$02                    ; CF43
    ASL A                       ; CF45
    ASL A                       ; CF46
    ASL A                       ; CF47
    ASL A                       ; CF48
    CLC                         ; CF49
    ADC MapChrBank1             ; CF4A
    STA MapChrBank1             ; CF4C
LCF4E:
    LDA MapChrBank0             ; CF4E
    STA ChrBank0000             ; CF50
    LDA MapChrBank1             ; CF52
    STA ChrBank0800             ; CF54
    JSR WriteChrBanks           ; CF56
    LDA Reg2018_Shadow          ; CF59
    AND #$F7                    ; CF5B
    ORA MapChrHiBits            ; CF5D
    STA Reg2018_Shadow          ; CF5F
    STA VT_CHR_VA18             ; CF61
    JSR DrawMapScreen           ; CF64
    LDA CamScreenRow            ; CF67
    STA MapScreenRow            ; CF69
    LDA CamScreenCol            ; CF6B
    STA MapScreenCol            ; CF6D
    LDA CamMetaRow              ; CF6F
    STA MapMetaRow              ; CF71
    LDA CamMetaCol              ; CF73
    STA MapMetaCol              ; CF75
    LDA CamTileRow              ; CF77
    STA MapTileRow              ; CF79
    LDA CamTileCol              ; CF7B
    STA MapTileCol              ; CF7D
    JSR GetMapScreenInfo        ; CF7F
    STA MapScrollFlags          ; CF82
    LDA MapPalettePtr           ; CF84
    STA $04                     ; CF86
    LDA MapPalettePtr+1         ; CF88
    STA $05                     ; CF8A
    LDY #$00                    ; CF8C
    LDX #$00                    ; CF8E
LCF90:
    LDA ($04),Y                 ; CF90
    STA PaletteBuffer,X         ; CF92
    INY                         ; CF95
    LDA ($04),Y                 ; CF96
    STA PaletteBytes+128,X      ; CF98
    INY                         ; CF9B
    INX                         ; CF9C
    CPX #$10                    ; CF9D
    BNE LCF90                   ; CF9F
    LDX #$00                    ; CFA1
LCFA3:
    LDA ($04),Y                 ; CFA3
    STA PaletteBytes+32,X       ; CFA5
    INY                         ; CFA8
    LDA ($04),Y                 ; CFA9
    STA PaletteBytes+160,X      ; CFAB
    INY                         ; CFAE
    INX                         ; CFAF
    CPX #$10                    ; CFB0
    BNE LCFA3                   ; CFB2
    LDX #$00                    ; CFB4
LCFB6:
    LDA ($04),Y                 ; CFB6
    STA PaletteBytes+64,X       ; CFB8
    INY                         ; CFBB
    LDA ($04),Y                 ; CFBC
    STA PaletteBytes+192,X      ; CFBE
    INY                         ; CFC1
    INX                         ; CFC2
    CPX #$10                    ; CFC3
    BNE LCFB6                   ; CFC5
    LDX #$00                    ; CFC7
LCFC9:
    LDA ($04),Y                 ; CFC9
    STA PaletteBytes+96,X       ; CFCB
    INY                         ; CFCE
    LDA ($04),Y                 ; CFCF
    STA PaletteBytes+224,X      ; CFD1
    INY                         ; CFD4
    INX                         ; CFD5
    CPX #$10                    ; CFD6
    BNE LCFC9                   ; CFD8
    LDA PaletteBuffer           ; CFDA
    STA PaletteBytes+8          ; CFDD
    STA PaletteBytes+16         ; CFE0
    STA PaletteBytes+24         ; CFE3
    JSR WaitVBlankStart         ; CFE6
    JSR UploadPalette           ; CFE9
    LDA ScrollX                 ; CFEC
    STA PPUSCROLL               ; CFEE
    LDA ScrollY                 ; CFF1
    STA PPUSCROLL               ; CFF3
    LDA Reg2010_Shadow          ; CFF6
    STA VT_GFXCTRL1             ; CFF8
    LDA PPUCTRL_Shadow          ; CFFB
    STA PPUCTRL                 ; CFFD
    LDA PPUMASK_Shadow          ; D000
    STA PPUMASK                 ; D002
    RTS                         ; D005
; data region $30D006-$30D013 (unused): bank 186 $D006-$D013: the first 14 bytes of a library map routine that nothing calls (LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, then from $D014, decoded as library code: PHA and $1E times the map row build, the vblank wait, the VRAM upload and a step to the next row), the same routine as Fungi's $EF43; they decode as code from the byte after the RTS at $D005, and no operand or pointer in banks 180-187 gives $D006 (the byte pairs $06 $D0 at $B1E5, $B23D, $CC4B and $F4FD lie across decoded instructions)
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LD014:
    PHA                         ; D014
    LDA CamScreenCol            ; D015
    STA MapScreenCol            ; D017
    LDA CamMetaCol              ; D019
    STA MapMetaCol              ; D01B
    LDA CamTileCol              ; D01D
    STA MapTileCol              ; D01F
    JSR BuildMapRow             ; D021
    JSR WaitVBlankStart         ; D024
    JSR NmiVramBurst            ; D027
    INC MapTileRow              ; D02A
    LDA MapTileRow              ; D02C
    CMP #$1E                    ; D02E
    BNE LD034                   ; D030
    LDA #$00                    ; D032
LD034:
    STA MapTileRow              ; D034
    AND #$01                    ; D036
    BNE LD048                   ; D038
    INC MapMetaRow              ; D03A
    LDA MapMetaRow              ; D03C
    CMP #$10                    ; D03E
    BCC LD048                   ; D040
    LDA #$00                    ; D042
    STA MapMetaRow              ; D044
    INC MapScreenRow            ; D046
LD048:
    PLA                         ; D048
    SEC                         ; D049
    SBC #$01                    ; D04A
    BNE LD014                   ; D04C
    RTS                         ; D04E
DrawMapScreen:
    LDA CamScreenCol            ; D04F
    STA MapScreenCol            ; D051
    LDA CamMetaCol              ; D053
    STA MapMetaCol              ; D055
    LDA CamTileCol              ; D057
    STA MapTileCol              ; D059
    LDA #$20                    ; D05B
LD05D:
    PHA                         ; D05D
    LDA CamScreenRow            ; D05E
    STA MapScreenRow            ; D060
    LDA CamMetaRow              ; D062
    STA MapMetaRow              ; D064
    LDA CamTileRow              ; D066
    STA MapTileRow              ; D068
    JSR BuildMapColumn          ; D06A
    JSR WaitVBlankStart         ; D06D
    JSR UploadMapColumn         ; D070
    JSR FlushVramQueue          ; D073
    INC MapTileCol              ; D076
    LDA MapTileCol              ; D078
    AND #$3F                    ; D07A
    STA MapTileCol              ; D07C
    AND #$01                    ; D07E
    BNE LD090                   ; D080
    INC MapMetaCol              ; D082
    LDA MapMetaCol              ; D084
    CMP #$10                    ; D086
    BCC LD090                   ; D088
    LDA #$00                    ; D08A
    STA MapMetaCol              ; D08C
    INC MapScreenCol            ; D08E
LD090:
    PLA                         ; D090
    SEC                         ; D091
    SBC #$01                    ; D092
    BNE LD05D                   ; D094
    RTS                         ; D096
BuildMapRow:
    JSR MapRowOffset            ; D097
    LDA #$10                    ; D09A
    STA HitHalfWidth            ; D09C
LD09E:
    JSR MapScreenIndex          ; D09E
    JSR MapMetatileOffset       ; D0A1
    JSR GetMapMetatile          ; D0A4
    LDA MapTileCol              ; D0A7
    AND #$1F                    ; D0A9
    TAX                         ; D0AB
    LDA ($04),Y                 ; D0AC
    STA MapRowStrip,X           ; D0AE
    INY                         ; D0B1
    INX                         ; D0B2
    LDA ($04),Y                 ; D0B3
    STA MapRowStrip,X           ; D0B5
    JSR SetMetatileAttribute    ; D0B8
    INC MapTileCol              ; D0BB
    INC MapTileCol              ; D0BD
    LDA MapTileCol              ; D0BF
    AND #$1F                    ; D0C1
    STA MapTileCol              ; D0C3
    AND #$01                    ; D0C5
    BNE LD0D7                   ; D0C7
    INC MapMetaCol              ; D0C9
    LDA MapMetaCol              ; D0CB
    CMP #$10                    ; D0CD
    BCC LD0D7                   ; D0CF
    LDA #$00                    ; D0D1
    STA MapMetaCol              ; D0D3
    INC MapScreenCol            ; D0D5
LD0D7:
    DEC HitHalfWidth            ; D0D7
    BNE LD09E                   ; D0D9
    LDA MapScrollRequest        ; D0DB
    ORA #$10                    ; D0DD
    STA MapScrollRequest        ; D0DF
    LDA MapTileRow              ; D0E1
    STA MapRowPpuAddr           ; D0E3
    LDA #$00                    ; D0E5
    STA MapRowPpuAddr+1         ; D0E7
    ASL MapRowPpuAddr           ; D0E9
    ROL MapRowPpuAddr+1         ; D0EB
    ASL MapRowPpuAddr           ; D0ED
    ROL MapRowPpuAddr+1         ; D0EF
    ASL MapRowPpuAddr           ; D0F1
    ROL MapRowPpuAddr+1         ; D0F3
    ASL MapRowPpuAddr           ; D0F5
    ROL MapRowPpuAddr+1         ; D0F7
    ASL MapRowPpuAddr           ; D0F9
    ROL MapRowPpuAddr+1         ; D0FB
    LDA MapRowPpuAddr+1         ; D0FD
    CLC                         ; D0FF
    ADC #$20                    ; D100
    STA MapRowPpuAddr+1         ; D102
    LDA #$23                    ; D104
    STA $01                     ; D106
    LDA MapTileCol              ; D108
    LSR A                       ; D10A
    LSR A                       ; D10B
    CLC                         ; D10C
    ADC #$C0                    ; D10D
    STA $00                     ; D10F
    LDA MapTileRow              ; D111
    AND #$1C                    ; D113
    ASL A                       ; D115
    CLC                         ; D116
    ADC $00                     ; D117
    STA $00                     ; D119
    LDA #$08                    ; D11B
    STA $0F                     ; D11D
    LDA $00                     ; D11F
    AND #$3F                    ; D121
    TAY                         ; D123
    LDX VramQueueWrite          ; D124
LD126:
    LDA $01                     ; D126
    STA VramQueue,X             ; D128
    INX                         ; D12B
    LDA $00                     ; D12C
    STA VramQueue,X             ; D12E
    INX                         ; D131
    LDA #$00                    ; D132
    STA VramQueue,X             ; D134
    INX                         ; D137
    LDA AttrTableCopy,Y         ; D138
    STA VramQueue,X             ; D13B
    INX                         ; D13E
    LDA $00                     ; D13F
    CLC                         ; D141
    ADC #$01                    ; D142
    STA $00                     ; D144
    TYA                         ; D146
    CLC                         ; D147
    ADC #$01                    ; D148
    TAY                         ; D14A
    DEC $0F                     ; D14B
    BNE LD126                   ; D14D
    STX VramQueueWrite          ; D14F
    RTS                         ; D151
BuildMapColumn:
    JSR MapRowOffset            ; D152
    LDA #$0F                    ; D155
    STA HitHalfWidth            ; D157
LD159:
    JSR MapScreenIndex          ; D159
    JSR MapMetatileOffset       ; D15C
    JSR GetMapMetatile          ; D15F
    LDA MapTileRow              ; D162
    AND #$1F                    ; D164
    TAX                         ; D166
    LDA ($04),Y                 ; D167
    STA MapColumnStrip,X        ; D169
    INY                         ; D16C
    INY                         ; D16D
    INX                         ; D16E
    LDA ($04),Y                 ; D16F
    STA MapColumnStrip,X        ; D171
    JSR SetMetatileAttribute_2  ; D174
    INC MapTileRow              ; D177
    INC MapTileRow              ; D179
    LDA MapTileRow              ; D17B
    CMP #$1E                    ; D17D
    BNE LD183                   ; D17F
    LDA #$00                    ; D181
LD183:
    STA MapTileRow              ; D183
    AND #$01                    ; D185
    BNE LD197                   ; D187
    INC MapMetaRow              ; D189
    LDA MapMetaRow              ; D18B
    CMP #$10                    ; D18D
    BCC LD197                   ; D18F
    LDA #$00                    ; D191
    STA MapMetaRow              ; D193
    INC MapScreenRow            ; D195
LD197:
    DEC HitHalfWidth            ; D197
    BNE LD159                   ; D199
    LDA MapScrollRequest        ; D19B
    ORA #$20                    ; D19D
    STA MapScrollRequest        ; D19F
    LDA MapTileCol              ; D1A1
    STA MapColPpuAddr           ; D1A3
    LDA #$20                    ; D1A5
    STA MapColPpuAddr+1         ; D1A7
    LDA #$23                    ; D1A9
    STA $01                     ; D1AB
    LDA MapTileCol              ; D1AD
    LSR A                       ; D1AF
    LSR A                       ; D1B0
    CLC                         ; D1B1
    ADC #$C0                    ; D1B2
    STA $00                     ; D1B4
    LDA #$08                    ; D1B6
    STA $0F                     ; D1B8
    LDA MapTileCol              ; D1BA
    LSR A                       ; D1BC
    LSR A                       ; D1BD
    TAY                         ; D1BE
    LDX VramQueueWrite          ; D1BF
LD1C1:
    LDA $01                     ; D1C1
    STA VramQueue,X             ; D1C3
    INX                         ; D1C6
    LDA $00                     ; D1C7
    STA VramQueue,X             ; D1C9
    INX                         ; D1CC
    LDA #$00                    ; D1CD
    STA VramQueue,X             ; D1CF
    INX                         ; D1D2
    LDA AttrTableCopy,Y         ; D1D3
    STA VramQueue,X             ; D1D6
    INX                         ; D1D9
    LDA $00                     ; D1DA
    CLC                         ; D1DC
    ADC #$08                    ; D1DD
    STA $00                     ; D1DF
    TYA                         ; D1E1
    CLC                         ; D1E2
    ADC #$08                    ; D1E3
    TAY                         ; D1E5
    DEC $0F                     ; D1E6
    BNE LD1C1                   ; D1E8
    STX VramQueueWrite          ; D1EA
    RTS                         ; D1EC
MapRowOffset:
    LDA MapScreenRow            ; D1ED
    STA $00                     ; D1EF
    LDA MapWidth                ; D1F1
    ASL A                       ; D1F3
    STA $01                     ; D1F4
    JSR Multiply8x8             ; D1F6
    LDA MapScreenRow            ; D1F9
    STA $03                     ; D1FB
    RTS                         ; D1FD
MapScreenIndex:
    LDA $02                     ; D1FE
    STA ScreenOffset            ; D200
    LDA MapScreenRow            ; D202
    CMP $03                     ; D204
    BEQ MapScreenIndexAddX      ; D206
    BCC LD218                   ; D208
    LDA ScreenOffset            ; D20A
    CLC                         ; D20C
    ADC MapWidth                ; D20D
    CLC                         ; D20F
    ADC MapWidth                ; D210
    STA ScreenOffset            ; D212
    JSR MapScreenIndexAddX      ; D214
    RTS                         ; D217
LD218:
    LDA ScreenOffset            ; D218
    SEC                         ; D21A
    SBC MapWidth                ; D21B
    SEC                         ; D21D
    SBC MapWidth                ; D21E
    STA ScreenOffset            ; D220
    JSR MapScreenIndexAddX      ; D222
    RTS                         ; D225
MapScreenIndexAddX:
    LDA MapScreenCol            ; D226
    ASL A                       ; D228
    CLC                         ; D229
    ADC ScreenOffset            ; D22A
    STA ScreenOffset            ; D22C
    RTS                         ; D22E
MapMetatileOffset:
    LDA MapMetaRow              ; D22F
    ASL A                       ; D231
    ASL A                       ; D232
    ASL A                       ; D233
    ASL A                       ; D234
    CLC                         ; D235
    ADC MapMetaCol              ; D236
    STA CurObjSlot              ; D238
    RTS                         ; D23A
GetMapMetatile:
    LDA ScreenOffset            ; D23B
    TAY                         ; D23D
    LDA (MapScreenTable),Y      ; D23E
    STA $04                     ; D240
    INY                         ; D242
    LDA (MapScreenTable),Y      ; D243
    STA $05                     ; D245
    LDY CurObjSlot              ; D247
    LDA ($04),Y                 ; D249
    STA $04                     ; D24B
    STA $00                     ; D24D
    LDA #$00                    ; D24F
    STA $05                     ; D251
    STA $01                     ; D253
    ASL $04                     ; D255
    ROL $05                     ; D257
    ASL $04                     ; D259
    ROL $05                     ; D25B
    LDA $04                     ; D25D
    CLC                         ; D25F
    ADC $00                     ; D260
    STA $04                     ; D262
    LDA $05                     ; D264
    ADC $01                     ; D266
    STA $05                     ; D268
    LDA $04                     ; D26A
    CLC                         ; D26C
    ADC MapMetatileTable        ; D26D
    STA $04                     ; D26F
    LDA $05                     ; D271
    ADC MapMetatileTable+1      ; D273
    STA $05                     ; D275
    LDA MapTileRow              ; D277
    AND #$01                    ; D279
    ASL A                       ; D27B
    TAY                         ; D27C
    LDA MapTileCol              ; D27D
    AND #$01                    ; D27F
    BEQ LD284                   ; D281
    INY                         ; D283
LD284:
    RTS                         ; D284
; data region $30D285-$30D292 (unused): start of two map-buffer routines that nothing calls, $D285 and $D2F9: each stores a metatile's two bytes into the map buffer $7C00 (one horizontally, one vertically); no operand, data word or immediate lo/hi pair for it in banks 180-187; the bytes around this run are copies of identified code
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $30D2B1-$30D306 (unused): end of $D285 and start of $D2F9: two map-buffer routines that nothing calls, $D285 and $D2F9: each stores a metatile's two bytes into the map buffer $7C00 (one horizontally, one vertically); no operand, data word or immediate lo/hi pair for it in banks 180-187; the bytes around this run are copies of identified code
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $30D325-$30D36D (unused): end of $D2F9: two map-buffer routines that nothing calls, $D285 and $D2F9: each stores a metatile's two bytes into the map buffer $7C00 (one horizontally, one vertically); no operand, data word or immediate lo/hi pair for it in banks 180-187; the bytes around this run are copies of identified code
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 is $80: maps the map bank $81, runs the map scroller steps (ApplyMapScroll ...) and adds the speeds $7E/$7F to the camera $8C-$8F
    LDA MapScrollRequest        ; D36E
    CMP #$00                    ; D370
    BEQ LD3D0                   ; D372
    CMP #$FF                    ; D374
    BEQ LD3D0                   ; D376
    CMP #$80                    ; D378
    BNE LD3D0                   ; D37A
    LDA MapBank                 ; D37C
    STA Addr8000Bank            ; D37E
    JSR MapRom8000              ; D380
    JSR UpdateScreenScrollFlags ; D383
    JSR LimitMapScrollX         ; D386
    JSR LimitMapScrollX_2       ; D389
    JSR ApplyMapScroll          ; D38C
    JSR DrawMapEdgeRight        ; D38F
    JSR DrawMapEdgeLeft         ; D392
    JSR DrawMapEdgeBottom       ; D395
    JSR DrawMapEdgeTop          ; D398
    JSR MoveMapCamera           ; D39B
    LDA #$00                    ; D39E
    STA $01                     ; D3A0
    LDA MapSpeedY               ; D3A2
    BPL LD3AA                   ; D3A4
    LDA #$FF                    ; D3A6
    STA $01                     ; D3A8
LD3AA:
    LDA CameraY                 ; D3AA
    CLC                         ; D3AC
    ADC MapSpeedY               ; D3AD
    STA CameraY                 ; D3AF
    LDA CameraY+1               ; D3B1
    ADC $01                     ; D3B3
    STA CameraY+1               ; D3B5
    LDA #$00                    ; D3B7
    STA $01                     ; D3B9
    LDA MapSpeedX               ; D3BB
    BPL LD3C3                   ; D3BD
    LDA #$FF                    ; D3BF
    STA $01                     ; D3C1
LD3C3:
    LDA CameraX                 ; D3C3
    CLC                         ; D3C5
    ADC MapSpeedX               ; D3C6
    STA CameraX                 ; D3C8
    LDA CameraX+1               ; D3CA
    ADC $01                     ; D3CC
    STA CameraX+1               ; D3CE
LD3D0:
    RTS                         ; D3D0
ApplyMapScroll:
    LDA MapScrollFlags          ; D3D1
    AND #$01                    ; D3D3
    BEQ LD3F1                   ; D3D5
    LDA MapSpeedX               ; D3D7
    CMP #$80                    ; D3D9
    BCS LD3F1                   ; D3DB
    LDA ScrollX                 ; D3DD
    CLC                         ; D3DF
    ADC MapSpeedX               ; D3E0
    STA ScrollX                 ; D3E2
    LSR A                       ; D3E4
    LSR A                       ; D3E5
    LSR A                       ; D3E6
    CMP CamTileCol              ; D3E7
    BEQ LD3F1                   ; D3E9
    LDA MapScrollRequest        ; D3EB
    ORA #$01                    ; D3ED
    STA MapScrollRequest        ; D3EF
LD3F1:
    LDA MapScrollFlags          ; D3F1
    AND #$02                    ; D3F3
    BEQ LD411                   ; D3F5
    LDA MapSpeedX               ; D3F7
    CMP #$80                    ; D3F9
    BCC LD411                   ; D3FB
    LDA ScrollX                 ; D3FD
    CLC                         ; D3FF
    ADC MapSpeedX               ; D400
    STA ScrollX                 ; D402
    LSR A                       ; D404
    LSR A                       ; D405
    LSR A                       ; D406
    CMP CamTileCol              ; D407
    BEQ LD411                   ; D409
    LDA MapScrollRequest        ; D40B
    ORA #$02                    ; D40D
    STA MapScrollRequest        ; D40F
LD411:
    LDA MapScrollFlags          ; D411
    AND #$04                    ; D413
    BEQ LD437                   ; D415
    LDA MapSpeedY               ; D417
    CMP #$80                    ; D419
    BCS LD437                   ; D41B
    LDA ScrollY                 ; D41D
    CLC                         ; D41F
    ADC MapSpeedY               ; D420
    CMP #$F0                    ; D422
    BCC LD428                   ; D424
    LDA #$00                    ; D426
LD428:
    STA ScrollY                 ; D428
    LSR A                       ; D42A
    LSR A                       ; D42B
    LSR A                       ; D42C
    CMP CamTileRow              ; D42D
    BEQ LD437                   ; D42F
    LDA MapScrollRequest        ; D431
    ORA #$04                    ; D433
    STA MapScrollRequest        ; D435
LD437:
    LDA MapScrollFlags          ; D437
    AND #$08                    ; D439
    BEQ LD45C                   ; D43B
    LDA MapSpeedY               ; D43D
    CMP #$80                    ; D43F
    BCC LD45C                   ; D441
    LDA ScrollY                 ; D443
    CLC                         ; D445
    ADC MapSpeedY               ; D446
    BCS LD44D                   ; D448
    SEC                         ; D44A
    SBC #$10                    ; D44B
LD44D:
    STA ScrollY                 ; D44D
    LSR A                       ; D44F
    LSR A                       ; D450
    LSR A                       ; D451
    CMP CamTileRow              ; D452
    BEQ LD45C                   ; D454
    LDA MapScrollRequest        ; D456
    ORA #$08                    ; D458
    STA MapScrollRequest        ; D45A
LD45C:
    RTS                         ; D45C
MoveMapCamera:
    LDA MapScrollRequest        ; D45D
    AND #$01                    ; D45F
    BEQ LD48E                   ; D461
    INC CamTileCol              ; D463
    LDA CamTileCol              ; D465
    AND #$1F                    ; D467
    STA CamTileCol              ; D469
    AND #$01                    ; D46B
    BNE LD48E                   ; D46D
    INC CamMetaCol              ; D46F
    LDA CamMetaCol              ; D471
    CMP #$10                    ; D473
    BCC LD48E                   ; D475
    LDA #$00                    ; D477
    STA CamMetaCol              ; D479
    INC CamScreenCol            ; D47B
    LDA MapEdgeCheck            ; D47D
    AND #$40                    ; D480
    BEQ LD48E                   ; D482
    LDA CamScreenCol            ; D484
    CMP MapWidth                ; D486
    BNE LD48E                   ; D488
    LDA #$00                    ; D48A
    STA CamScreenCol            ; D48C
LD48E:
    LDA MapScrollRequest        ; D48E
    AND #$02                    ; D490
    BEQ LD4C2                   ; D492
    DEC CamTileCol              ; D494
    LDA CamTileCol              ; D496
    AND #$1F                    ; D498
    STA CamTileCol              ; D49A
    AND #$01                    ; D49C
    BEQ LD4C2                   ; D49E
    DEC CamMetaCol              ; D4A0
    LDA CamMetaCol              ; D4A2
    CMP #$FF                    ; D4A4
    BCC LD4C2                   ; D4A6
    LDA #$0F                    ; D4A8
    STA CamMetaCol              ; D4AA
    DEC CamScreenCol            ; D4AC
    LDA MapEdgeCheck            ; D4AE
    AND #$40                    ; D4B1
    BEQ LD4C2                   ; D4B3
    LDA CamScreenCol            ; D4B5
    CMP #$FF                    ; D4B7
    BNE LD4C2                   ; D4B9
    LDA MapWidth                ; D4BB
    SEC                         ; D4BD
    SBC #$01                    ; D4BE
    STA CamScreenCol            ; D4C0
LD4C2:
    LDA MapScrollRequest        ; D4C2
    AND #$04                    ; D4C4
    BEQ LD4F7                   ; D4C6
    INC CamTileRow              ; D4C8
    LDA CamTileRow              ; D4CA
    CMP #$1E                    ; D4CC
    BNE LD4D2                   ; D4CE
    LDA #$00                    ; D4D0
LD4D2:
    STA CamTileRow              ; D4D2
    AND #$01                    ; D4D4
    BNE LD4F7                   ; D4D6
    INC CamMetaRow              ; D4D8
    LDA CamMetaRow              ; D4DA
    CMP #$10                    ; D4DC
    BCC LD4F7                   ; D4DE
    LDA #$00                    ; D4E0
    STA CamMetaRow              ; D4E2
    INC CamScreenRow            ; D4E4
    LDA MapEdgeCheck            ; D4E6
    AND #$80                    ; D4E9
    BEQ LD4F7                   ; D4EB
    LDA CamScreenRow            ; D4ED
    CMP MapHeight               ; D4EF
    BNE LD4F7                   ; D4F1
    LDA #$00                    ; D4F3
    STA CamScreenRow            ; D4F5
LD4F7:
    LDA MapScrollRequest        ; D4F7
    AND #$08                    ; D4F9
    BEQ LD52F                   ; D4FB
    DEC CamTileRow              ; D4FD
    LDA CamTileRow              ; D4FF
    CMP #$FF                    ; D501
    BNE LD507                   ; D503
    LDA #$1D                    ; D505
LD507:
    STA CamTileRow              ; D507
    AND #$01                    ; D509
    BEQ LD52F                   ; D50B
    DEC CamMetaRow              ; D50D
    LDA CamMetaRow              ; D50F
    CMP #$FF                    ; D511
    BCC LD52F                   ; D513
    LDA #$0F                    ; D515
    STA CamMetaRow              ; D517
    DEC CamScreenRow            ; D519
    LDA MapEdgeCheck            ; D51B
    AND #$80                    ; D51E
    BEQ LD52F                   ; D520
    LDA CamScreenRow            ; D522
    CMP #$FF                    ; D524
    BNE LD52F                   ; D526
    LDA MapHeight               ; D528
    SEC                         ; D52A
    SBC #$01                    ; D52B
    STA CamScreenRow            ; D52D
LD52F:
    RTS                         ; D52F
DrawMapEdgeRight:
    LDA MapScrollRequest        ; D530
    AND #$01                    ; D532
    BEQ LD56E                   ; D534
    LDA CamScreenRow            ; D536
    STA MapScreenRow            ; D538
    LDA CamScreenCol            ; D53A
    STA MapScreenCol            ; D53C
    LDA CamMetaRow              ; D53E
    STA MapMetaRow              ; D540
    LDA CamMetaCol              ; D542
    CLC                         ; D544
    ADC #$10                    ; D545
    CMP #$10                    ; D547
    BCC LD55C                   ; D549
    INC MapScreenCol            ; D54B
    PHA                         ; D54D
    LDA MapScreenCol            ; D54E
    CMP MapWidth                ; D550
    BNE LD558                   ; D552
    LDA #$00                    ; D554
    STA MapScreenCol            ; D556
LD558:
    PLA                         ; D558
    SEC                         ; D559
    SBC #$10                    ; D55A
LD55C:
    STA MapMetaCol              ; D55C
    LDA CamTileRow              ; D55E
    STA MapTileRow              ; D560
    LDA CamTileCol              ; D562
    CLC                         ; D564
    ADC #$20                    ; D565
    AND #$1F                    ; D567
    STA MapTileCol              ; D569
    JSR BuildMapColumn          ; D56B
LD56E:
    RTS                         ; D56E
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; D56F
    AND #$02                    ; D571
    BEQ LD590                   ; D573
    LDA CamScreenRow            ; D575
    STA MapScreenRow            ; D577
    LDA CamScreenCol            ; D579
    STA MapScreenCol            ; D57B
    LDA CamMetaRow              ; D57D
    STA MapMetaRow              ; D57F
    LDA CamMetaCol              ; D581
    STA MapMetaCol              ; D583
    LDA CamTileRow              ; D585
    STA MapTileRow              ; D587
    LDA CamTileCol              ; D589
    STA MapTileCol              ; D58B
    JSR BuildMapColumn          ; D58D
LD590:
    RTS                         ; D590
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; D591
    AND #$04                    ; D593
    BEQ LD5D4                   ; D595
    LDA CamScreenRow            ; D597
    STA MapScreenRow            ; D599
    LDA CamScreenCol            ; D59B
    STA MapScreenCol            ; D59D
    LDA CamMetaRow              ; D59F
    CLC                         ; D5A1
    ADC #$0F                    ; D5A2
    CMP #$10                    ; D5A4
    BCC LD5B9                   ; D5A6
    INC MapScreenRow            ; D5A8
    PHA                         ; D5AA
    LDA MapScreenRow            ; D5AB
    CMP MapHeight               ; D5AD
    BNE LD5B5                   ; D5AF
    LDA #$00                    ; D5B1
    STA MapScreenRow            ; D5B3
LD5B5:
    PLA                         ; D5B5
    SEC                         ; D5B6
    SBC #$10                    ; D5B7
LD5B9:
    STA MapMetaRow              ; D5B9
    LDA CamMetaCol              ; D5BB
    STA MapMetaCol              ; D5BD
    LDA CamTileRow              ; D5BF
    CLC                         ; D5C1
    ADC #$1E                    ; D5C2
    CMP #$1E                    ; D5C4
    BCC LD5CB                   ; D5C6
    SEC                         ; D5C8
    SBC #$1E                    ; D5C9
LD5CB:
    STA MapTileRow              ; D5CB
    LDA CamTileCol              ; D5CD
    STA MapTileCol              ; D5CF
    JSR BuildMapRow             ; D5D1
LD5D4:
    RTS                         ; D5D4
DrawMapEdgeTop:
    LDA MapScrollRequest        ; D5D5
    AND #$08                    ; D5D7
    BEQ LD5F6                   ; D5D9
    LDA CamScreenRow            ; D5DB
    STA MapScreenRow            ; D5DD
    LDA CamScreenCol            ; D5DF
    STA MapScreenCol            ; D5E1
    LDA CamMetaRow              ; D5E3
    STA MapMetaRow              ; D5E5
    LDA CamMetaCol              ; D5E7
    STA MapMetaCol              ; D5E9
    LDA CamTileRow              ; D5EB
    STA MapTileRow              ; D5ED
    LDA CamTileCol              ; D5EF
    STA MapTileCol              ; D5F1
    JSR BuildMapRow             ; D5F3
LD5F6:
    RTS                         ; D5F6
LimitMapScrollX:
; with CheckMapRightEdge, stops the X scroll speed $7F at the map's edge (same code as LimitMapScrollX in other games)
    LDA MapEdgeCheck            ; D5F7
    AND #$40                    ; D5FA
    BNE LD63B                   ; D5FC
    LDA MapSpeedX               ; D5FE
    CMP #$80                    ; D600
    BCS LD61D                   ; D602
    LDA #$10                    ; D604
    STA $0F                     ; D606
    JSR CheckMapRightEdge       ; D608
    BCC LD61D                   ; D60B
    LDA ScrollX                 ; D60D
    AND #$0F                    ; D60F
    BEQ LD619                   ; D611
    LDA MapScrollFlags          ; D613
    AND #$01                    ; D615
    BNE LD61D                   ; D617
LD619:
    LDA #$00                    ; D619
    STA MapSpeedX               ; D61B
LD61D:
    LDA MapSpeedX               ; D61D
    CMP #$80                    ; D61F
    BCC LD63B                   ; D621
    LDA CamScreenCol            ; D623
    BNE LD63B                   ; D625
    LDA CamMetaCol              ; D627
    BNE LD63B                   ; D629
    LDA ScrollX                 ; D62B
    AND #$0F                    ; D62D
    BEQ LD637                   ; D62F
    LDA MapScrollFlags          ; D631
    AND #$02                    ; D633
    BNE LD63B                   ; D635
LD637:
    LDA #$00                    ; D637
    STA MapSpeedX               ; D639
LD63B:
    LDA MapEdgeCheck            ; D63B
    AND #$80                    ; D63E
    BNE LD67F                   ; D640
    LDA MapSpeedY               ; D642
    CMP #$80                    ; D644
    BCS LD661                   ; D646
    LDA #$0F                    ; D648
    STA $0F                     ; D64A
    JSR CheckMapBottomEdge      ; D64C
    BCC LD661                   ; D64F
    LDA ScrollY                 ; D651
    AND #$0F                    ; D653
    BEQ LD65D                   ; D655
    LDA MapScrollFlags          ; D657
    AND #$04                    ; D659
    BNE LD661                   ; D65B
LD65D:
    LDA #$00                    ; D65D
    STA MapSpeedY               ; D65F
LD661:
    LDA MapSpeedY               ; D661
    CMP #$80                    ; D663
    BCC LD67F                   ; D665
    LDA CamScreenRow            ; D667
    BNE LD67F                   ; D669
    LDA CamMetaRow              ; D66B
    BNE LD67F                   ; D66D
    LDA ScrollY                 ; D66F
    AND #$0F                    ; D671
    BEQ LD67B                   ; D673
    LDA MapScrollFlags          ; D675
    AND #$08                    ; D677
    BNE LD67F                   ; D679
LD67B:
    LDA #$00                    ; D67B
    STA MapSpeedY               ; D67D
LD67F:
    RTS                         ; D67F
GetMapScreenInfo:
    LDA MapScreenRow            ; D680
    STA $00                     ; D682
    LDA MapWidth                ; D684
    STA $01                     ; D686
    JSR Multiply8x8             ; D688
    LDA $02                     ; D68B
    CLC                         ; D68D
    ADC MapScreenCol            ; D68E
    TAY                         ; D690
    LDA (MapScreenInfoTable),Y  ; D691
    RTS                         ; D693
LimitMapScrollX_2:
; the second copy of the X scroll limit code (same code as LimitMapScrollX_2 in other games)
    LDA MapEdgeCheck            ; D694
    AND #$40                    ; D697
    BNE LD70A                   ; D699
    LDA MapSpeedX               ; D69B
    CMP #$80                    ; D69D
    BCS LD6D4                   ; D69F
    LDA MapTileCol              ; D6A1
    AND #$01                    ; D6A3
    BEQ LD6D4                   ; D6A5
    LDA ScrollX                 ; D6A7
    CLC                         ; D6A9
    ADC MapSpeedX               ; D6AA
    LSR A                       ; D6AC
    LSR A                       ; D6AD
    LSR A                       ; D6AE
    CMP MapTileCol              ; D6AF
    BEQ LD6D4                   ; D6B1
    LDA #$11                    ; D6B3
    STA $0F                     ; D6B5
    JSR CheckMapRightEdge       ; D6B7
    BCS LD6CB                   ; D6BA
    LDA MapMetaCol              ; D6BC
    CMP #$0F                    ; D6BE
    BCC LD6D4                   ; D6C0
    INC MapScreenCol            ; D6C2
    JSR GetMapScreenInfo        ; D6C4
    AND #$01                    ; D6C7
    BNE LD6D4                   ; D6C9
LD6CB:
    LDA #$08                    ; D6CB
    SEC                         ; D6CD
    SBC ScrollX                 ; D6CE
    AND #$07                    ; D6D0
    STA MapSpeedX               ; D6D2
LD6D4:
    LDA MapSpeedX               ; D6D4
    CMP #$80                    ; D6D6
    BCC LD70A                   ; D6D8
    LDA MapTileCol              ; D6DA
    AND #$01                    ; D6DC
    BNE LD70A                   ; D6DE
    LDA ScrollX                 ; D6E0
    CLC                         ; D6E2
    ADC MapSpeedX               ; D6E3
    LSR A                       ; D6E5
    LSR A                       ; D6E6
    LSR A                       ; D6E7
    CMP MapTileCol              ; D6E8
    BEQ LD70A                   ; D6EA
    LDA MapScreenCol            ; D6EC
    ORA MapMetaCol              ; D6EE
    BEQ LD6FF                   ; D6F0
    LDA MapMetaCol              ; D6F2
    BNE LD70A                   ; D6F4
    DEC MapScreenCol            ; D6F6
    JSR GetMapScreenInfo        ; D6F8
    AND #$02                    ; D6FB
    BNE LD70A                   ; D6FD
LD6FF:
    LDA ScrollX                 ; D6FF
    AND #$07                    ; D701
    EOR #$FF                    ; D703
    CLC                         ; D705
    ADC #$01                    ; D706
    STA MapSpeedX               ; D708
LD70A:
    LDA MapEdgeCheck            ; D70A
    AND #$80                    ; D70D
    BNE LD780                   ; D70F
    LDA MapSpeedY               ; D711
    CMP #$80                    ; D713
    BCS LD74A                   ; D715
    LDA MapTileRow              ; D717
    AND #$01                    ; D719
    BEQ LD74A                   ; D71B
    LDA ScrollY                 ; D71D
    CLC                         ; D71F
    ADC MapSpeedY               ; D720
    LSR A                       ; D722
    LSR A                       ; D723
    LSR A                       ; D724
    CMP MapTileRow              ; D725
    BEQ LD74A                   ; D727
    LDA #$10                    ; D729
    STA $0F                     ; D72B
    JSR CheckMapBottomEdge      ; D72D
    BCS LD741                   ; D730
    LDA MapMetaRow              ; D732
    CMP #$0E                    ; D734
    BCC LD74A                   ; D736
    INC MapScreenRow            ; D738
    JSR GetMapScreenInfo        ; D73A
    AND #$04                    ; D73D
    BNE LD74A                   ; D73F
LD741:
    LDA #$08                    ; D741
    SEC                         ; D743
    SBC ScrollY                 ; D744
    AND #$07                    ; D746
    STA MapSpeedY               ; D748
LD74A:
    LDA MapSpeedY               ; D74A
    CMP #$80                    ; D74C
    BCC LD780                   ; D74E
    LDA MapTileRow              ; D750
    AND #$01                    ; D752
    BNE LD780                   ; D754
    LDA ScrollY                 ; D756
    CLC                         ; D758
    ADC MapSpeedY               ; D759
    LSR A                       ; D75B
    LSR A                       ; D75C
    LSR A                       ; D75D
    CMP MapTileRow              ; D75E
    BEQ LD780                   ; D760
    LDA MapScreenRow            ; D762
    ORA MapMetaRow              ; D764
    BEQ LD775                   ; D766
    LDA MapMetaRow              ; D768
    BNE LD780                   ; D76A
    DEC MapScreenRow            ; D76C
    JSR GetMapScreenInfo        ; D76E
    AND #$08                    ; D771
    BNE LD780                   ; D773
LD775:
    LDA ScrollY                 ; D775
    AND #$07                    ; D777
    EOR #$FF                    ; D779
    CLC                         ; D77B
    ADC #$01                    ; D77C
    STA MapSpeedY               ; D77E
LD780:
    RTS                         ; D780
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D781
    STA MapScreenRow            ; D783
    LDA CamScreenCol            ; D785
    STA MapScreenCol            ; D787
    LDA CamMetaRow              ; D789
    STA MapMetaRow              ; D78B
    LDA CamMetaCol              ; D78D
    STA MapMetaCol              ; D78F
    LDA CamTileRow              ; D791
    STA MapTileRow              ; D793
    LDA CamTileCol              ; D795
    STA MapTileCol              ; D797
    LDA MapScrollFlags          ; D799
    AND #$50                    ; D79B
    BNE LD7DD                   ; D79D
    LDA MapMetaRow              ; D79F
    BNE LD7BE                   ; D7A1
    LDA MapTileRow              ; D7A3
    AND #$01                    ; D7A5
    BNE LD7BE                   ; D7A7
    LDA ScrollY                 ; D7A9
    AND #$07                    ; D7AB
    BNE LD7BE                   ; D7AD
    LDA MapScrollFlags          ; D7AF
    AND #$03                    ; D7B1
    STA MapScrollFlags          ; D7B3
    JSR GetMapScreenInfo        ; D7B5
    AND #$0C                    ; D7B8
    ORA MapScrollFlags          ; D7BA
    STA MapScrollFlags          ; D7BC
LD7BE:
    LDA MapMetaCol              ; D7BE
    BNE LD7DD                   ; D7C0
    LDA MapTileCol              ; D7C2
    AND #$01                    ; D7C4
    BNE LD7DD                   ; D7C6
    LDA ScrollX                 ; D7C8
    AND #$07                    ; D7CA
    BNE LD7DD                   ; D7CC
    LDA MapScrollFlags          ; D7CE
    AND #$0C                    ; D7D0
    STA MapScrollFlags          ; D7D2
    JSR GetMapScreenInfo        ; D7D4
    AND #$03                    ; D7D7
    ORA MapScrollFlags          ; D7D9
    STA MapScrollFlags          ; D7DB
LD7DD:
    RTS                         ; D7DD
CheckMapRightEdge:
    LDA CamScreenCol            ; D7DE
    STA $00                     ; D7E0
    LDA #$00                    ; D7E2
    STA $01                     ; D7E4
    ASL $00                     ; D7E6
    ROL $01                     ; D7E8
    ASL $00                     ; D7EA
    ROL $01                     ; D7EC
    ASL $00                     ; D7EE
    ROL $01                     ; D7F0
    ASL $00                     ; D7F2
    ROL $01                     ; D7F4
    LDA $00                     ; D7F6
    CLC                         ; D7F8
    ADC CamMetaCol              ; D7F9
    STA $00                     ; D7FB
    LDA $01                     ; D7FD
    ADC #$00                    ; D7FF
    STA $01                     ; D801
    LDA $00                     ; D803
    CLC                         ; D805
    ADC $0F                     ; D806
    STA $00                     ; D808
    LDA $01                     ; D80A
    ADC #$00                    ; D80C
    STA $01                     ; D80E
    LDA $00                     ; D810
    SEC                         ; D812
    SBC MapRightLimit           ; D813
    LDA $01                     ; D815
    SBC MapRightLimit+1         ; D817
    RTS                         ; D819
CheckMapBottomEdge:
    LDA CamScreenRow            ; D81A
    STA $00                     ; D81C
    LDA #$00                    ; D81E
    STA $01                     ; D820
    ASL $00                     ; D822
    ROL $01                     ; D824
    ASL $00                     ; D826
    ROL $01                     ; D828
    ASL $00                     ; D82A
    ROL $01                     ; D82C
    ASL $00                     ; D82E
    ROL $01                     ; D830
    LDA $00                     ; D832
    CLC                         ; D834
    ADC CamMetaRow              ; D835
    STA $00                     ; D837
    LDA $01                     ; D839
    ADC #$00                    ; D83B
    STA $01                     ; D83D
    LDA $00                     ; D83F
    CLC                         ; D841
    ADC $0F                     ; D842
    STA $00                     ; D844
    LDA $01                     ; D846
    ADC #$00                    ; D848
    STA $01                     ; D84A
    LDA $00                     ; D84C
    SEC                         ; D84E
    SBC MapBottomLimit          ; D84F
    LDA $01                     ; D851
    SBC MapBottomLimit+1        ; D853
    RTS                         ; D855
SetMetatileAttribute:
    LDA MapTileRow              ; D856
    AND #$1C                    ; D858
    ASL A                       ; D85A
    ASL A                       ; D85B
    ASL A                       ; D85C
    ORA MapTileCol              ; D85D
    LSR A                       ; D85F
    LSR A                       ; D860
    TAX                         ; D861
    LDA MapTileCol              ; D862
    AND #$02                    ; D864
    LSR A                       ; D866
    LSR A                       ; D867
    PHP                         ; D868
    LDA MapTileRow              ; D869
    AND #$02                    ; D86B
    LSR A                       ; D86D
    PLP                         ; D86E
    ROL A                       ; D86F
    ASL A                       ; D870
    ASL A                       ; D871
    LDY #$04                    ; D872
    CLC                         ; D874
    ADC ($04),Y                 ; D875
    TAY                         ; D877
    LDA AttrTableCopy,X         ; D878
    AND LD8C4,Y                 ; D87B
    ORA LD8B4,Y                 ; D87E
    STA AttrTableCopy,X         ; D881
    RTS                         ; D884
SetMetatileAttribute_2:
    LDA MapTileRow              ; D885
    AND #$1C                    ; D887
    ASL A                       ; D889
    ASL A                       ; D88A
    ASL A                       ; D88B
    ORA MapTileCol              ; D88C
    LSR A                       ; D88E
    LSR A                       ; D88F
    TAX                         ; D890
    LDA MapTileCol              ; D891
    AND #$02                    ; D893
    LSR A                       ; D895
    LSR A                       ; D896
    PHP                         ; D897
    LDA MapTileRow              ; D898
    AND #$02                    ; D89A
    LSR A                       ; D89C
    PLP                         ; D89D
    ROL A                       ; D89E
    ASL A                       ; D89F
    ASL A                       ; D8A0
    LDY #$04                    ; D8A1
    CLC                         ; D8A3
    ADC ($04),Y                 ; D8A4
    TAY                         ; D8A6
    LDA AttrTableCopy,X         ; D8A7
    AND LD8C4,Y                 ; D8AA
    ORA LD8B4,Y                 ; D8AD
    STA AttrTableCopy,X         ; D8B0
    RTS                         ; D8B3
LD8B4:
; data region $30D8B4-$30D8C3 (table): attribute ORA mask table, 16 entries, read by ORA $D8B4,Y at $D87E with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD8C4:
; data region $30D8C4-$30D8D3 (table): attribute AND mask table, 16 entries, read by AND $D8C4,Y at $D87B with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD8D4:
    RTS                         ; D8D4
SpawnMapObjects:
; when $87 is $80: walks the 16-byte object records of map $5C (index $0C00), copies each to $0C02-$0C11 and spawns it once the camera $8C/$8E reaches its position
    LDA MapScrollRequest        ; D8D5
    CMP #$80                    ; D8D7
    BNE LD8D4                   ; D8D9
    LDA MapBank                 ; D8DB
    STA Addr8000Bank            ; D8DD
    JSR MapRom8000              ; D8DF
LD8E2:
    LDA MapNumber               ; D8E2
    ASL A                       ; D8E4
    TAY                         ; D8E5
    LDA LC88E,Y                 ; D8E6
    STA $02                     ; D8E9
    LDA LC88E+1,Y               ; D8EB
    STA $03                     ; D8EE
    BCC LD8FC                   ; D8F0
    LDA LC98D+1,Y               ; D8F2
    STA $02                     ; D8F5
    LDA LC98F,Y                 ; D8F7
    STA $03                     ; D8FA
LD8FC:
    LDY #$04                    ; D8FC
    LDA ($02),Y                 ; D8FE
    STA $04                     ; D900
    INY                         ; D902
    LDA ($02),Y                 ; D903
    STA $05                     ; D905
    LDA MapObjectIndex          ; D907
    STA $00                     ; D90A
    LDA #$00                    ; D90C
    STA $01                     ; D90E
    ASL $00                     ; D910
    ROL $01                     ; D912
    ASL $00                     ; D914
    ROL $01                     ; D916
    ASL $00                     ; D918
    ROL $01                     ; D91A
    ASL $00                     ; D91C
    ROL $01                     ; D91E
    LDA $04                     ; D920
    CLC                         ; D922
    ADC $00                     ; D923
    STA $02                     ; D925
    LDA $05                     ; D927
    ADC $01                     ; D929
    STA $03                     ; D92B
    LDY #$00                    ; D92D
    LDA ($02),Y                 ; D92F
    CMP #$FF                    ; D931
    BNE LD936                   ; D933
    RTS                         ; D935
LD936:
    STA SpawnType               ; D936
    INY                         ; D939
    LDA ($02),Y                 ; D93A
    STA SpawnAction             ; D93C
    INY                         ; D93F
    LDA ($02),Y                 ; D940
    STA SpawnAnimSet            ; D942
    INY                         ; D945
    LDA ($02),Y                 ; D946
    STA SpawnAngle              ; D948
    INY                         ; D94B
    LDA ($02),Y                 ; D94C
    STA SpawnY                  ; D94E
    INY                         ; D951
    LDA ($02),Y                 ; D952
    STA SpawnYHi                ; D954
    INY                         ; D957
    LDA ($02),Y                 ; D958
    STA SpawnX                  ; D95A
    INY                         ; D95D
    LDA ($02),Y                 ; D95E
    STA SpawnXHi                ; D960
    INY                         ; D963
    LDA ($02),Y                 ; D964
    STA SpawnHitClass           ; D966
    INY                         ; D969
    LDA ($02),Y                 ; D96A
    STA SpawnFlags              ; D96C
    INY                         ; D96F
    LDA ($02),Y                 ; D970
    STA SpawnHealth             ; D972
    INY                         ; D975
    LDA ($02),Y                 ; D976
    STA SpawnDamage             ; D978
    INY                         ; D97B
    LDA ($02),Y                 ; D97C
    STA SpawnProBank            ; D97E
    INY                         ; D981
    LDA ($02),Y                 ; D982
    STA SpawnFrameBank          ; D984
    INY                         ; D987
    LDA ($02),Y                 ; D988
    STA SpawnSpriteAttr         ; D98A
    INY                         ; D98D
    LDA ($02),Y                 ; D98E
    STA SpawnByte15             ; D990
    LDA SpawnY                  ; D993
    SEC                         ; D996
    SBC CameraY                 ; D997
    LDA SpawnYHi                ; D999
    SBC CameraY+1               ; D99C
    BNE LD9BE                   ; D99E
    LDA SpawnX                  ; D9A0
    SEC                         ; D9A3
    SBC CameraX                 ; D9A4
    LDA SpawnXHi                ; D9A6
    SBC CameraX+1               ; D9A9
    BNE LD9BE                   ; D9AB
    LDA SpawnHitClass           ; D9AD
    AND #$3F                    ; D9B0
    STA SpawnHitClass           ; D9B2
    JSR SpawnMapRecord          ; D9B5
    INC MapObjectIndex          ; D9B8
    JMP LD8E2                   ; D9BB
LD9BE:
    RTS                         ; D9BE
SpawnMapRecord:
; JumpTableA on bits 4-5 of the record's $0C0A to one of the three slot-range spawners below (called by SpawnMapObjects)
    LDA SpawnHitClass           ; D9BF
    AND #$30                    ; D9C2
    LSR A                       ; D9C4
    LSR A                       ; D9C5
    LSR A                       ; D9C6
    LSR A                       ; D9C7
    JSR JumpTableA              ; D9C8
; data region $30D9CB-$30D9D2 (table): JumpTableA entries 0-3 after the JSR at $D9C8 in SpawnMapRecord, indexed by (SpawnHitClass & $30) >> 4
    .word SpawnMapRecordSlots1to11; D9CB
    .word SpawnMapRecordSlot15  ; D9CD
    .word SpawnMapRecordSlot15  ; D9CF
    .word SpawnMapRecordSlot12  ; D9D1
SpawnMapRecordSlots1to11:
; keeps the low nibble of $0C0A, record at $0C02, EmptyRoutine, SpawnObjectSlots1to11
    LDA SpawnHitClass           ; D9D3
    AND #$0F                    ; D9D6
    STA SpawnHitClass           ; D9D8
    LDA #$02                    ; D9DB
    STA $04                     ; D9DD
    LDA #$0C                    ; D9DF
    STA $05                     ; D9E1
    JSR EmptyRoutine            ; D9E3
    JSR SpawnObjectSlots1to11   ; D9E6
    RTS                         ; D9E9
SpawnMapRecordSlot15:
; keeps the low 6 bits of $0C0A, record at $0C02, EmptyRoutine, SpawnObjectSlot15
    LDA SpawnHitClass           ; D9EA
    AND #$3F                    ; D9ED
    STA SpawnHitClass           ; D9EF
    LDA #$02                    ; D9F2
    STA $04                     ; D9F4
    LDA #$0C                    ; D9F6
    STA $05                     ; D9F8
    JSR EmptyRoutine            ; D9FA
    JSR SpawnObjectSlot15       ; D9FD
    RTS                         ; DA00
SpawnMapRecordSlot12:
; keeps the low nibble of $0C0A, record at $0C02, EmptyRoutine, SpawnObjectSlot12
    LDA SpawnHitClass           ; DA01
    AND #$0F                    ; DA04
    STA SpawnHitClass           ; DA06
    LDA #$02                    ; DA09
    STA $04                     ; DA0B
    LDA #$0C                    ; DA0D
    STA $05                     ; DA0F
    JSR EmptyRoutine            ; DA11
    JSR SpawnObjectSlot12       ; DA14
    RTS                         ; DA17
HitCenterOfX:
    JSR HitCenterYOfX           ; DA18
    JSR HitCenterXOfX           ; DA1B
    RTS                         ; DA1E
HitCenterYOfX:
    LDA ObjHitBottom,X          ; DA1F
    CLC                         ; DA22
    ADC ObjHitTop,X             ; DA23
    LSR A                       ; DA26
    STA $0E                     ; DA27
    LDA EVTYPosiL,X             ; DA29
    SEC                         ; DA2C
    SBC ObjHitTop,X             ; DA2D
    STA HitCenterY              ; DA30
    LDA ObjYHi,X                ; DA32
    SBC #$00                    ; DA35
    STA HitCenterY+1            ; DA37
    LDA HitCenterY              ; DA39
    CLC                         ; DA3B
    ADC $0E                     ; DA3C
    STA HitCenterY              ; DA3E
    LDA HitCenterY+1            ; DA40
    ADC #$00                    ; DA42
    STA HitCenterY+1            ; DA44
    RTS                         ; DA46
HitCenterXOfX:
    LDA ObjHitRight,X           ; DA47
    CLC                         ; DA4A
    ADC ObjHitLeft,X            ; DA4B
    LSR A                       ; DA4E
    STA HitHalfWidth            ; DA4F
    LDA EVTXPosiL,X             ; DA51
    SEC                         ; DA54
    SBC ObjHitLeft,X            ; DA55
    STA HitCenterX              ; DA58
    LDA ObjXHi,X                ; DA5A
    SBC #$00                    ; DA5D
    STA HitCenterX+1            ; DA5F
    LDA HitCenterX              ; DA61
    CLC                         ; DA63
    ADC HitHalfWidth            ; DA64
    STA HitCenterX              ; DA66
    LDA HitCenterX+1            ; DA68
    ADC #$00                    ; DA6A
    STA HitCenterX+1            ; DA6C
    RTS                         ; DA6E
HitCenterOfY:
    JSR HitCenterYOfY           ; DA6F
    JSR HitCenterXOfY           ; DA72
    RTS                         ; DA75
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; DA76
    CLC                         ; DA79
    ADC ObjHitTop,Y             ; DA7A
    LSR A                       ; DA7D
    STA $00                     ; DA7E
    LDA EVTYPosiL,Y             ; DA80
    SEC                         ; DA83
    SBC ObjHitTop,Y             ; DA84
    STA $06                     ; DA87
    LDA ObjYHi,Y                ; DA89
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
    LDA ObjHitRight,Y           ; DA9E
    CLC                         ; DAA1
    ADC ObjHitLeft,Y            ; DAA2
    LSR A                       ; DAA5
    STA $04                     ; DAA6
    LDA EVTXPosiL,Y             ; DAA8
    SEC                         ; DAAB
    SBC ObjHitLeft,Y            ; DAAC
    STA $02                     ; DAAF
    LDA ObjXHi,Y                ; DAB1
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
    LDA HitHalfWidth            ; DACD
    CLC                         ; DACF
    ADC $04                     ; DAD0
    STA $04                     ; DAD2
    LDA HitCenterY              ; DAD4
    SEC                         ; DAD6
    SBC $06                     ; DAD7
    STA $06                     ; DAD9
    LDA HitCenterY+1            ; DADB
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
    LDA HitCenterX              ; DAF4
    SEC                         ; DAF6
    SBC $02                     ; DAF7
    STA $02                     ; DAF9
    LDA HitCenterX+1            ; DAFB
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
    STA ObjHitBy,Y              ; DB2C
    TYA                         ; DB2F
    ORA #$40                    ; DB30
    STA ObjHitBy,X              ; DB32
    LDA ObjHealth,X             ; DB35
    CMP #$FF                    ; DB38
    BEQ LDB47                   ; DB3A
    SEC                         ; DB3C
    SBC ObjDamage,Y             ; DB3D
    BCS LDB44                   ; DB40
    LDA #$00                    ; DB42
LDB44:
    STA ObjHealth,X             ; DB44
LDB47:
    LDA ObjHealth,Y             ; DB47
    CMP #$FF                    ; DB4A
    BEQ LDB59                   ; DB4C
    SEC                         ; DB4E
    SBC ObjDamage,X             ; DB4F
    BCS LDB56                   ; DB52
    LDA #$00                    ; DB54
LDB56:
    STA ObjHealth,Y             ; DB56
LDB59:
    RTS                         ; DB59
    LDX #$00                    ; DB5A
LDB5C:
    LDA ObjHitClass,X           ; DB5C
    AND #$0F                    ; DB5F
    BEQ LDB86                   ; DB61
    JSR HitCenterOfX            ; DB63
    LDY #$0E                    ; DB66
LDB68:
    TYA                         ; DB68
    EOR FrameCounter            ; DB69
    AND #$01                    ; DB6B
    BNE LDB81                   ; DB6D
    LDA ObjHitClass,Y           ; DB6F
    AND #$0F                    ; DB72
    BEQ LDB81                   ; DB74
    JSR HitCenterOfY            ; DB76
    JSR TestHitOverlap          ; DB79
    BCC LDB81                   ; DB7C
    JSR RecordHit               ; DB7E
LDB81:
    INY                         ; DB81
    CPY #$0F                    ; DB82
    BNE LDB68                   ; DB84
LDB86:
    INX                         ; DB86
    CPX #$01                    ; DB87
    BNE LDB5C                   ; DB89
    RTS                         ; DB8B
CheckPlayerHits:
; object 0 against objects 1-11 (hit flags $09D0, alternate objects on odd/even frames): HitCenterOfX/OfY, TestHitOverlap, RecordHit
    LDX #$00                    ; DB8C
LDB8E:
    LDA ObjHitClass,X           ; DB8E
    AND #$0F                    ; DB91
    BEQ LDBB8                   ; DB93
    JSR HitCenterOfX            ; DB95
    LDY #$01                    ; DB98
LDB9A:
    TYA                         ; DB9A
    EOR FrameCounter            ; DB9B
    AND #$01                    ; DB9D
    BNE LDBB3                   ; DB9F
    LDA ObjHitClass,Y           ; DBA1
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
    LDX #$00                    ; DBBE
LDBC0:
    LDA ObjHitClass,X           ; DBC0
    AND #$0F                    ; DBC3
    BEQ LDBEA                   ; DBC5
    JSR HitCenterOfX            ; DBC7
    LDY #$0C                    ; DBCA
LDBCC:
    TYA                         ; DBCC
    EOR FrameCounter            ; DBCD
    AND #$01                    ; DBCF
    BNE LDBE5                   ; DBD1
    LDA ObjHitClass,Y           ; DBD3
    AND #$0F                    ; DBD6
    BEQ LDBE5                   ; DBD8
    JSR HitCenterOfY            ; DBDA
    JSR TestHitOverlap          ; DBDD
    BCC LDBE5                   ; DBE0
    JSR RecordHit               ; DBE2
LDBE5:
    INY                         ; DBE5
    CPY #$0D                    ; DBE6
    BNE LDBCC                   ; DBE8
LDBEA:
    INX                         ; DBEA
    CPX #$01                    ; DBEB
    BNE LDBC0                   ; DBED
    RTS                         ; DBEF
; data region $30DBF0-$30DBFD (unused): start of a hit-check routine at $DBF0 that nothing calls (objects 1-11 against object 13); its middle is a copy of the identified checks; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$18,$DA,$A0,$0D,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$6F,$DA,$20
    .byte $C6,$DA,$90,$03,$20,$29,$DB,$C8,$C0
; data region $30DC19-$30DC23 (unused): end of the unused hit check $DBF0 and start of a second one at $DC22 (against object 12) that nothing calls; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $0E,$D0,$E2,$E8,$E0,$0C,$D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F
    .byte $F0,$23,$20,$18,$DA,$A0,$0C,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0
    .byte $09,$29,$0F,$F0,$0B,$20,$6F,$DA,$20,$C6,$DA,$90,$03,$20,$29,$DB
    .byte $C8,$C0,$0D,$D0,$E2,$E8,$E0
; data region $30DC50-$30DC8D (unused): end of the unused hit check $DC22 and a third one at $DC54 (object 0 against object 15) that nothing calls; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $0C,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D
    .byte $E0,$0B,$20,$18,$DA,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF
    .byte $99,$E0,$0B,$20,$6F,$DA,$20,$C6,$DA,$90,$0B,$20,$29,$DB,$98,$9D
    .byte $E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
; data region $30DC8E-$30DC90 (unused): bank 186 $DC8E-$DC90: BNE $DC56 / RTS, the last 3 bytes of the third unused hit check at $DC54 that the line before identifies; they follow CPX #$01 at $DC8C on its instruction boundary, and no operand, word or immediate pair in banks 180-187 gives $DC8E or $DC90
    .byte $D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; DC91
LDC93:
    LDA ObjHitBy,X              ; DC93
    AND #$40                    ; DC96
    BEQ LDCA2                   ; DC98
    LDA ObjHitBy,X              ; DC9A
    AND #$BF                    ; DC9D
    STA ObjHitBy,X              ; DC9F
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
