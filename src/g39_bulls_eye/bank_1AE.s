; Bulls-eye -- bank $1AE, file $35C000-$35DFFF, CPU $C000-$DFFF
; code 4647 bytes, CPU data 2218, graphics 0, untouched 4759
.segment "BANK_1AE"

    .incbin "baserom.bin", $35C000, $0800   ; 100% read by CPU
LC800:
    .addr LC802                 ; C800
LC802:
    .byte $01,$02,$1A,$0F,$00,$02,$00,$00,$00,$00
    .addr LC80E                 ; C80C
LC80E:
    .byte $0E,$00,$20,$00,$27,$00,$12,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $16,$00,$3B,$00,$29,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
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
; data region $35C8E0-$35C8E3 (unused): entries 5 and 6 (StateMajor5, StateMajor6) of the state jump table read by RunStateMachine ($C8D3) with StateMajor >> 4: StateMajor is only ever set to $10, $20 and $40-$4A (SetStateMajor calls) or cleared by ProMain; NextStateMajor/IncStateMajor are never called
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
; data region $35C912-$35C912 (unused): a lone RTS after StateMajor3's RTS ($C911): no branch, call or word reaches $C912
    .byte $60
StateMajor4:
    LDY MapWrap                 ; C913
    LDA LC92C,Y                 ; C916
    STA AddrA000Bank            ; C919
    JSR MapRomA000              ; C91B
    LDA MapWrap                 ; C91E
    AND #$0F                    ; C921
    JSR JumpTableA              ; C923
    .addr DispatchGameState     ; C926
; data region $35C928-$35C92B (unused): entries 1 and 2 of StateMajor4's jump table at $C926, indexed by MapWrap AND #$0F: MapWrap ($0500) is only written by the RAM clear in ProMain ($F6EC, 0), so only entry 0 is used
    .addr DispatchGameState     ; C928
    .addr DispatchGameState     ; C92A
LC92C:
    .byte $02
; data region $35C92D-$35C92E (unused): entries 1 and 2 of the 3-byte bank table $C92C read by StateMajor4 (LDA $C92C,Y at $C916 with Y = MapWrap, always 0)
    .byte $02,$02
StateMajor5:
    RTS                         ; C92F
StateMajor6:
    RTS                         ; C930
LoadStage:
    LDA #$00                    ; C931
    STA MapScrollRequest        ; C933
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
    LDA StageNumber             ; C953
    ASL A                       ; C955
    TAY                         ; C956
    LDA LC800,Y                 ; C957
    STA $04                     ; C95A
    LDA LC800+1,Y               ; C95C
    STA $05                     ; C95F
    BCC LC96D                   ; C961
    LDA StateMajor1,Y           ; C963
    STA $04                     ; C966
    LDA StateMajor1+1,Y         ; C968
    STA $05                     ; C96B
LC96D:
    LDY #$00                    ; C96D
    LDA ($04),Y                 ; C96F
    STA StageLayout             ; C971
    INY                         ; C973
    LDA ($04),Y                 ; C974
    STA StageGfxBits            ; C976
    INY                         ; C978
    LDA ($04),Y                 ; C979
    STA StageRecordByte2        ; C97B
    INY                         ; C97D
    LDA ($04),Y                 ; C97E
    STA StageRecordByte3        ; C980
    INY                         ; C982
    LDA ($04),Y                 ; C983
    STA StageChrBank0           ; C985
    INY                         ; C987
    LDA ($04),Y                 ; C988
    STA StageChrBank1           ; C98A
    INY                         ; C98C
LC98D:
    LDA ($04),Y                 ; C98D
LC98F:
    STA StageChrHiBits          ; C98F
    INY                         ; C991
    LDA ($04),Y                 ; C992
    STA StageRecordByte7        ; C994
    INY                         ; C996
    LDA ($04),Y                 ; C997
    STA StageFirstScreen        ; C999
    INY                         ; C99B
    LDA ($04),Y                 ; C99C
    STA StageFirstScreen+1      ; C99E
    INY                         ; C9A0
    LDA ($04),Y                 ; C9A1
    STA StagePalettePtr         ; C9A3
    INY                         ; C9A5
    LDA ($04),Y                 ; C9A6
    STA StagePalettePtr+1       ; C9A8
    LDA Reg2010_Shadow          ; C9AA
    AND #$6D                    ; C9AC
    ORA #$04                    ; C9AE
    ORA StageGfxBits            ; C9B0
    STA Reg2010_Shadow          ; C9B2
    STA VT_GFXCTRL1             ; C9B4
    LDA Reg2010_Shadow          ; C9B7
    AND #$10                    ; C9B9
    BEQ LC9D3                   ; C9BB
    LDA LaunchChrBase           ; C9BD
    CLC                         ; C9BF
    ADC #$01                    ; C9C0
    ASL A                       ; C9C2
    CLC                         ; C9C3
    ADC StageChrBank0           ; C9C4
    STA StageChrBank0           ; C9C6
    LDA LaunchChrBase           ; C9C8
    CLC                         ; C9CA
    ADC #$01                    ; C9CB
    ASL A                       ; C9CD
    CLC                         ; C9CE
    ADC StageChrBank1           ; C9CF
    STA StageChrBank1           ; C9D1
LC9D3:
    LDA Reg2010_Shadow          ; C9D3
    AND #$10                    ; C9D5
    BNE LC9F5                   ; C9D7
    LDA LaunchChrBase           ; C9D9
    CLC                         ; C9DB
    ADC #$01                    ; C9DC
    ASL A                       ; C9DE
    ASL A                       ; C9DF
    ASL A                       ; C9E0
    ASL A                       ; C9E1
    CLC                         ; C9E2
    ADC StageChrBank0           ; C9E3
    STA StageChrBank0           ; C9E5
    LDA LaunchChrBase           ; C9E7
    CLC                         ; C9E9
    ADC #$01                    ; C9EA
    ASL A                       ; C9EC
    ASL A                       ; C9ED
    ASL A                       ; C9EE
    ASL A                       ; C9EF
    CLC                         ; C9F0
    ADC StageChrBank1           ; C9F1
    STA StageChrBank1           ; C9F3
LC9F5:
    LDA StageChrBank0           ; C9F5
    STA ChrBank0000             ; C9F7
    LDA StageChrBank1           ; C9F9
    STA ChrBank0800             ; C9FB
    JSR WriteChrBanks           ; C9FD
    LDA Reg2018_Shadow          ; CA00
    AND #$F7                    ; CA02
    ORA StageChrHiBits          ; CA04
    STA Reg2018_Shadow          ; CA06
    STA VT_CHR_VA18             ; CA08
    JSR DrawStageNametables     ; CA0B
    LDA StagePalettePtr         ; CA0E
    STA $04                     ; CA10
    LDA StagePalettePtr+1       ; CA12
    STA $05                     ; CA14
    LDY #$00                    ; CA16
    LDX #$00                    ; CA18
LCA1A:
    LDA ($04),Y                 ; CA1A
    STA PaletteBuffer,X         ; CA1C
    INY                         ; CA1F
    LDA ($04),Y                 ; CA20
    STA PaletteBytes+128,X      ; CA22
    INY                         ; CA25
    INX                         ; CA26
    CPX #$10                    ; CA27
    BNE LCA1A                   ; CA29
    LDX #$00                    ; CA2B
LCA2D:
    LDA ($04),Y                 ; CA2D
    STA PaletteBytes+32,X       ; CA2F
    INY                         ; CA32
    LDA ($04),Y                 ; CA33
    STA PaletteBytes+160,X      ; CA35
    INY                         ; CA38
    INX                         ; CA39
    CPX #$10                    ; CA3A
    BNE LCA2D                   ; CA3C
    LDX #$00                    ; CA3E
LCA40:
    LDA ($04),Y                 ; CA40
    STA PaletteBytes+64,X       ; CA42
    INY                         ; CA45
    LDA ($04),Y                 ; CA46
    STA PaletteBytes+192,X      ; CA48
    INY                         ; CA4B
    INX                         ; CA4C
    CPX #$10                    ; CA4D
    BNE LCA40                   ; CA4F
    LDX #$00                    ; CA51
LCA53:
    LDA ($04),Y                 ; CA53
    STA PaletteBytes+96,X       ; CA55
    INY                         ; CA58
    LDA ($04),Y                 ; CA59
    STA PaletteBytes+224,X      ; CA5B
    INY                         ; CA5E
    INX                         ; CA5F
    CPX #$10                    ; CA60
    BNE LCA53                   ; CA62
    LDA PaletteBuffer           ; CA64
    STA PaletteBytes+8          ; CA67
    STA PaletteBytes+16         ; CA6A
    STA PaletteBytes+24         ; CA6D
    LDA StageStartNametable     ; CA70
    AND #$03                    ; CA72
    STA $0F                     ; CA74
    LDA PPUCTRL_Shadow          ; CA76
    AND #$FC                    ; CA78
    ORA $0F                     ; CA7A
    STA PPUCTRL_Shadow          ; CA7C
    LDA StageStartScrollY       ; CA7E
    AND #$0F                    ; CA80
    ASL A                       ; CA82
    ASL A                       ; CA83
    ASL A                       ; CA84
    ASL A                       ; CA85
    STA ScrollY                 ; CA86
    LDA StageStartScrollX       ; CA88
    AND #$0F                    ; CA8A
    ASL A                       ; CA8C
    ASL A                       ; CA8D
    ASL A                       ; CA8E
    ASL A                       ; CA8F
    STA ScrollX                 ; CA90
    LDA StageStartScrollY       ; CA92
    AND #$10                    ; CA94
    LSR A                       ; CA96
    LSR A                       ; CA97
    LSR A                       ; CA98
    STA $0F                     ; CA99
    LDA StageStartScrollX       ; CA9B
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
    LDA StageLayout             ; CAD4
    AND #$03                    ; CAD6
    JSR JumpTableA              ; CAD8
; data region $35CADB-$35CADC (unused): entry 0 of DrawStageNametables' jump table (StageLayout AND #$03): StageLayout is byte 0 of the stage record, and the only stage (StageNumber is only set to 0, at $A55D) has its record at $C802 with $01, so only entry 1 is used
    .word DrawNametablesLayout0 ; CADB
    .word DrawNametablesLayout1 ; CADD
; data region $35CADF-$35CAE2 (unused): entries 2 and 3 of DrawStageNametables' jump table (StageLayout is always $01, see $CADB)
    .word DrawNametablesLayout2 ; CADF
    .word DrawNametablesLayout3 ; CAE1
DrawNametablesLayout0:
    LDA #$00                    ; CAE3
    STA ScreenOffset            ; CAE5
    LDA #$00                    ; CAE7
    STA $00                     ; CAE9
    LDA #$20                    ; CAEB
    STA $01                     ; CAED
    JSR DrawNametable           ; CAEF
    RTS                         ; CAF2
DrawNametablesLayout1:
    LDA #$00                    ; CAF3
    STA ScreenOffset            ; CAF5
    LDA #$00                    ; CAF7
    STA $00                     ; CAF9
    LDA #$20                    ; CAFB
    STA $01                     ; CAFD
    JSR DrawNametable           ; CAFF
    LDA #$01                    ; CB02
    STA ScreenOffset            ; CB04
    LDA #$00                    ; CB06
    STA $00                     ; CB08
    LDA #$2C                    ; CB0A
    STA $01                     ; CB0C
    JSR DrawNametable           ; CB0E
    RTS                         ; CB11
DrawNametablesLayout2:
    LDA #$00                    ; CB12
    STA ScreenOffset            ; CB14
    LDA #$00                    ; CB16
    STA $00                     ; CB18
    LDA #$20                    ; CB1A
    STA $01                     ; CB1C
    JSR DrawNametable           ; CB1E
    LDA #$01                    ; CB21
    STA ScreenOffset            ; CB23
    LDA #$00                    ; CB25
    STA $00                     ; CB27
    LDA #$2C                    ; CB29
    STA $01                     ; CB2B
    JSR DrawNametable           ; CB2D
    RTS                         ; CB30
DrawNametablesLayout3:
    LDA #$00                    ; CB31
    STA ScreenOffset            ; CB33
    LDA #$00                    ; CB35
    STA $00                     ; CB37
    LDA #$20                    ; CB39
    STA $01                     ; CB3B
    JSR DrawNametable           ; CB3D
    RTS                         ; CB40
DrawNametable:
    LDA StageFirstScreen        ; CB41
    CLC                         ; CB43
    ADC ScreenOffset            ; CB44
    STA $06                     ; CB46
    LDA StageFirstScreen+1      ; CB48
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
    LDA StageFirstScreen        ; CB70
    CLC                         ; CB72
    ADC ScreenOffset            ; CB73
    AND #$07                    ; CB75
    STA $07                     ; CB77
    LDA StageFirstScreen+1      ; CB79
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
    STA AttrTableCopy,X         ; CBEA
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
    ADC StageFirstScreen        ; CC05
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
    ADC StageFirstScreen        ; CC1E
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
    ADC StageFirstScreen        ; CC98
    LSR A                       ; CC9A
    LSR A                       ; CC9B
    LSR A                       ; CC9C
    CLC                         ; CC9D
    ADC #$06                    ; CC9E
    ASL A                       ; CCA0
    STA Addr8000Bank            ; CCA1
    JSR MapRom8000              ; CCA3
    LDX #$00                    ; CCA6
CopyScreenAttributeRow:
    LDY #$00                    ; CCA8
CopyScreenAttribute:
    TYA                         ; CCAA
    PHA                         ; CCAB
    STA ScreenOffset            ; CCAC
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
    ADC ScreenOffset            ; CCE0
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
    ADC StageFirstScreen        ; CCF7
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
    ADC ScreenOffset            ; CD0E
    AND #$40                    ; CD10
    LSR A                       ; CD12
    LSR A                       ; CD13
    LSR A                       ; CD14
    LSR A                       ; CD15
    LSR A                       ; CD16
    STA $0F                     ; CD17
    LDA $04                     ; CD19
    CLC                         ; CD1B
    ADC ScreenOffset            ; CD1C
    AND #$02                    ; CD1E
    LSR A                       ; CD20
    CLC                         ; CD21
    ADC $0F                     ; CD22
    TAY                         ; CD24
    LDA $0E                     ; CD25
    AND LCE19,Y                 ; CD27
CopyScreenAttributeShift:
    CPY #$00                    ; CD2A
    BEQ LCD34                   ; CD2C
    LSR A                       ; CD2E
    LSR A                       ; CD2F
    DEY                         ; CD30
    JMP CopyScreenAttributeShift; CD31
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
    ADC ScreenOffset            ; CD6E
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
    ADC ScreenOffset            ; CD9B
    AND #$40                    ; CD9D
    LSR A                       ; CD9F
    LSR A                       ; CDA0
    LSR A                       ; CDA1
    LSR A                       ; CDA2
    LSR A                       ; CDA3
    STA $0E                     ; CDA4
    LDA $02                     ; CDA6
    CLC                         ; CDA8
    ADC ScreenOffset            ; CDA9
    AND #$02                    ; CDAB
    LSR A                       ; CDAD
    CLC                         ; CDAE
    ADC $0E                     ; CDAF
    ASL A                       ; CDB1
    ASL A                       ; CDB2
    CLC                         ; CDB3
    ADC $0F                     ; CDB4
    TAY                         ; CDB6
    LDA AttrTableCopy,X         ; CDB7
    AND LCE2D,Y                 ; CDBA
    ORA LCE1D,Y                 ; CDBD
    STA AttrTableCopy,X         ; CDC0
    LDA AttrTableCopy,X         ; CDC3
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
    JMP CopyScreenAttributeRow  ; CE11
LCE14:
    PLA                         ; CE14
    TAX                         ; CE15
    PLA                         ; CE16
    TAY                         ; CE17
    RTS                         ; CE18
LCE19:
; data region $35CE19-$35CE1C (table): attribute quadrant mask table, 4 entries, read by AND $CE19,Y at $CD27 with Y = quadrant 0-3 (bits $40 and $02 of the position)
    .byte $03,$0C,$30,$C0
LCE1D:
; data region $35CE1D-$35CE2C (table): attribute ORA mask table, 16 entries, read by ORA $CE1D,Y at $CDBD with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCE2D:
; data region $35CE2D-$35CE3C (table): attribute AND mask table, 16 entries, read by AND $CE2D,Y at $CDBA with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; CE3D
    AND #$7F                    ; CE3F
    STA PPUCTRL                 ; CE41
    LDA PPUMASK_Shadow          ; CE44
    AND #$F7                    ; CE46
    AND #$EF                    ; CE48
    STA PPUMASK                 ; CE4A
    JSR ClearPaletteBuffer      ; CE4D
    JSR WaitVBlankStart         ; CE50
    JSR UploadPalette           ; CE53
    LDA Reg4106_Shadow          ; CE56
    STA VT_4106                 ; CE58
    LDA MapNumber               ; CE5B
    ASL A                       ; CE5D
    TAY                         ; CE5E
    LDA LC88E,Y                 ; CE5F
    STA $04                     ; CE62
    LDA LC88E+1,Y               ; CE64
    STA $05                     ; CE67
    BCC LCE75                   ; CE69
    LDA LC98D+1,Y               ; CE6B
    STA $04                     ; CE6E
    LDA LC98F,Y                 ; CE70
    STA $05                     ; CE73
LCE75:
    LDY #$00                    ; CE75
    LDA ($04),Y                 ; CE77
    STA MapBank                 ; CE79
    INY                         ; CE7B
    LDA ($04),Y                 ; CE7C
    STA MapGfxBits              ; CE7E
    INY                         ; CE80
    LDA ($04),Y                 ; CE81
    STA $00                     ; CE83
    INY                         ; CE85
    LDA ($04),Y                 ; CE86
    STA $01                     ; CE88
    LDA MapBank                 ; CE8A
    STA Addr8000Bank            ; CE8C
    JSR MapRom8000              ; CE8E
    LDY #$00                    ; CE91
    LDA ($00),Y                 ; CE93
    STA MapHeight               ; CE95
    INY                         ; CE97
    LDA ($00),Y                 ; CE98
    STA MapWidth                ; CE9A
    INY                         ; CE9C
    LDA ($00),Y                 ; CE9D
    STA MapBottomLimit          ; CE9F
    INY                         ; CEA1
    LDA ($00),Y                 ; CEA2
    STA MapBottomLimit+1        ; CEA4
    INY                         ; CEA6
    LDA ($00),Y                 ; CEA7
    STA MapRightLimit           ; CEA9
    INY                         ; CEAB
    LDA ($00),Y                 ; CEAC
    STA MapRightLimit+1         ; CEAE
    INY                         ; CEB0
    LDA ($00),Y                 ; CEB1
    STA MapChrBank0             ; CEB3
    INY                         ; CEB5
    LDA ($00),Y                 ; CEB6
    STA MapChrBank1             ; CEB8
    INY                         ; CEBA
    LDA ($00),Y                 ; CEBB
    STA MapChrHiBits            ; CEBD
    INY                         ; CEBF
    LDA ($00),Y                 ; CEC0
    STA MapHeaderByte           ; CEC2
    INY                         ; CEC4
    LDA ($00),Y                 ; CEC5
    STA MapScreenTable          ; CEC7
    INY                         ; CEC9
    LDA ($00),Y                 ; CECA
    STA MapScreenTable+1        ; CECC
    INY                         ; CECE
    LDA ($00),Y                 ; CECF
    STA MapMetatileTable        ; CED1
    INY                         ; CED3
    LDA ($00),Y                 ; CED4
    STA MapMetatileTable+1      ; CED6
    INY                         ; CED8
    LDA ($00),Y                 ; CED9
    STA MapPalettePtr           ; CEDB
    INY                         ; CEDD
    LDA ($00),Y                 ; CEDE
    STA MapPalettePtr+1         ; CEE0
    INY                         ; CEE2
    LDA ($00),Y                 ; CEE3
    STA MapScreenInfoTable      ; CEE5
    INY                         ; CEE7
    LDA ($00),Y                 ; CEE8
    STA MapScreenInfoTable+1    ; CEEA
    INY                         ; CEEC
    LDA ($00),Y                 ; CEED
    STA MapHeaderWord78         ; CEEF
    INY                         ; CEF1
    LDA ($00),Y                 ; CEF2
    STA MapHeaderWord78+1       ; CEF4
    INY                         ; CEF6
    LDA ($00),Y                 ; CEF7
    STA MapHeaderWord7C         ; CEF9
    INY                         ; CEFB
    LDA ($00),Y                 ; CEFC
    STA MapHeaderWord7C+1       ; CEFE
    LDA #$00                    ; CF00
    STA ScrollY                 ; CF02
    STA ScrollX                 ; CF04
    STA CamTileRow              ; CF06
    STA CamTileCol              ; CF08
    LDA #$00                    ; CF0A
    STA MapObjectIndex          ; CF0C
    STA MapObjectIndexHi        ; CF0F
    STA MapScrollRequest        ; CF12
    LDA Reg2010_Shadow          ; CF14
    AND #$6D                    ; CF16
    ORA #$04                    ; CF18
    ORA MapGfxBits              ; CF1A
    STA Reg2010_Shadow          ; CF1C
    STA VT_GFXCTRL1             ; CF1E
    LDA Reg2010_Shadow          ; CF21
    AND #$10                    ; CF23
    BEQ LCF3D                   ; CF25
    LDA LaunchChrBase           ; CF27
    CLC                         ; CF29
    ADC #$02                    ; CF2A
    ASL A                       ; CF2C
    CLC                         ; CF2D
    ADC MapChrBank0             ; CF2E
    STA MapChrBank0             ; CF30
    LDA LaunchChrBase           ; CF32
    CLC                         ; CF34
    ADC #$02                    ; CF35
    ASL A                       ; CF37
    CLC                         ; CF38
    ADC MapChrBank1             ; CF39
    STA MapChrBank1             ; CF3B
LCF3D:
    LDA Reg2010_Shadow          ; CF3D
    AND #$10                    ; CF3F
    BNE LCF5F                   ; CF41
    LDA LaunchChrBase           ; CF43
    CLC                         ; CF45
    ADC #$02                    ; CF46
    ASL A                       ; CF48
    ASL A                       ; CF49
    ASL A                       ; CF4A
    ASL A                       ; CF4B
    CLC                         ; CF4C
    ADC MapChrBank0             ; CF4D
    STA MapChrBank0             ; CF4F
    LDA LaunchChrBase           ; CF51
    CLC                         ; CF53
    ADC #$02                    ; CF54
    ASL A                       ; CF56
    ASL A                       ; CF57
    ASL A                       ; CF58
    ASL A                       ; CF59
    CLC                         ; CF5A
    ADC MapChrBank1             ; CF5B
    STA MapChrBank1             ; CF5D
LCF5F:
    LDA MapChrBank0             ; CF5F
    STA ChrBank0000             ; CF61
    LDA MapChrBank1             ; CF63
    STA ChrBank0800             ; CF65
    JSR WriteChrBanks           ; CF67
    LDA Reg2018_Shadow          ; CF6A
    AND #$F7                    ; CF6C
    ORA MapChrHiBits            ; CF6E
    STA Reg2018_Shadow          ; CF70
    STA VT_CHR_VA18             ; CF72
    JSR DrawMapScreen           ; CF75
    LDA CamScreenRow            ; CF78
    STA MapScreenRow            ; CF7A
    LDA CamScreenCol            ; CF7C
    STA MapScreenCol            ; CF7E
    LDA CamMetaRow              ; CF80
    STA MapMetaRow              ; CF82
    LDA CamMetaCol              ; CF84
    STA MapMetaCol              ; CF86
    LDA CamTileRow              ; CF88
    STA MapTileRow              ; CF8A
    LDA CamTileCol              ; CF8C
    STA MapTileCol              ; CF8E
    JSR GetMapScreenInfo        ; CF90
    STA MapScrollFlags          ; CF93
    LDA MapPalettePtr           ; CF95
    STA $04                     ; CF97
    LDA MapPalettePtr+1         ; CF99
    STA $05                     ; CF9B
    LDY #$00                    ; CF9D
    LDX #$00                    ; CF9F
LCFA1:
    LDA ($04),Y                 ; CFA1
    STA PaletteBuffer,X         ; CFA3
    INY                         ; CFA6
    LDA ($04),Y                 ; CFA7
    STA PaletteBytes+128,X      ; CFA9
    INY                         ; CFAC
    INX                         ; CFAD
    CPX #$10                    ; CFAE
    BNE LCFA1                   ; CFB0
    LDX #$00                    ; CFB2
LCFB4:
    LDA ($04),Y                 ; CFB4
    STA PaletteBytes+32,X       ; CFB6
    INY                         ; CFB9
    LDA ($04),Y                 ; CFBA
    STA PaletteBytes+160,X      ; CFBC
    INY                         ; CFBF
    INX                         ; CFC0
    CPX #$10                    ; CFC1
    BNE LCFB4                   ; CFC3
    LDX #$00                    ; CFC5
LCFC7:
    LDA ($04),Y                 ; CFC7
    STA PaletteBytes+64,X       ; CFC9
    INY                         ; CFCC
    LDA ($04),Y                 ; CFCD
    STA PaletteBytes+192,X      ; CFCF
    INY                         ; CFD2
    INX                         ; CFD3
    CPX #$10                    ; CFD4
    BNE LCFC7                   ; CFD6
    LDX #$00                    ; CFD8
LCFDA:
    LDA ($04),Y                 ; CFDA
    STA PaletteBytes+96,X       ; CFDC
    INY                         ; CFDF
    LDA ($04),Y                 ; CFE0
    STA PaletteBytes+224,X      ; CFE2
    INY                         ; CFE5
    INX                         ; CFE6
    CPX #$10                    ; CFE7
    BNE LCFDA                   ; CFE9
    LDA PaletteBuffer           ; CFEB
    STA PaletteBytes+8          ; CFEE
    STA PaletteBytes+16         ; CFF1
    STA PaletteBytes+24         ; CFF4
    JSR WaitVBlankStart         ; CFF7
    JSR UploadPalette           ; CFFA
    LDA ScrollX                 ; CFFD
    STA PPUSCROLL               ; CFFF
    LDA ScrollY                 ; D002
    STA PPUSCROLL               ; D004
    LDA Reg2010_Shadow          ; D007
    STA VT_GFXCTRL1             ; D009
    LDA PPUCTRL_Shadow          ; D00C
    STA PPUCTRL                 ; D00E
    LDA PPUMASK_Shadow          ; D011
    STA PPUMASK                 ; D013
    RTS                         ; D016
; data region $35D017-$35D024 (unused): bank 1AE $D017-$D024: the first 14 bytes of a library map routine that nothing calls (LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, then from $D025, decoded as library code: PHA and $1E times the map row build, the vblank wait, the VRAM upload and a step to the next row), the same routine as Fungi's $EF43; they decode as code from the byte after the RTS at $D016, and no operand, word or immediate pair in banks 1A8-1AF gives $D017
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LD025:
    PHA                         ; D025
    LDA CamScreenCol            ; D026
    STA MapScreenCol            ; D028
    LDA CamMetaCol              ; D02A
    STA MapMetaCol              ; D02C
    LDA CamTileCol              ; D02E
    STA MapTileCol              ; D030
    JSR BuildMapRow             ; D032
    JSR WaitVBlankStart         ; D035
    JSR NmiVramBurst            ; D038
    INC MapTileRow              ; D03B
    LDA MapTileRow              ; D03D
    CMP #$1E                    ; D03F
    BNE LD045                   ; D041
    LDA #$00                    ; D043
LD045:
    STA MapTileRow              ; D045
    AND #$01                    ; D047
    BNE LD059                   ; D049
    INC MapMetaRow              ; D04B
    LDA MapMetaRow              ; D04D
    CMP #$10                    ; D04F
    BCC LD059                   ; D051
    LDA #$00                    ; D053
    STA MapMetaRow              ; D055
    INC MapScreenRow            ; D057
LD059:
    PLA                         ; D059
    SEC                         ; D05A
    SBC #$01                    ; D05B
    BNE LD025                   ; D05D
    RTS                         ; D05F
DrawMapScreen:
    LDA CamScreenCol            ; D060
    STA MapScreenCol            ; D062
    LDA CamMetaCol              ; D064
    STA MapMetaCol              ; D066
    LDA CamTileCol              ; D068
    STA MapTileCol              ; D06A
    LDA #$20                    ; D06C
LD06E:
    PHA                         ; D06E
    LDA CamScreenRow            ; D06F
    STA MapScreenRow            ; D071
    LDA CamMetaRow              ; D073
    STA MapMetaRow              ; D075
    LDA CamTileRow              ; D077
    STA MapTileRow              ; D079
    JSR BuildMapColumn          ; D07B
    JSR WaitVBlankStart         ; D07E
    JSR UploadMapColumn         ; D081
    JSR FlushVramQueue          ; D084
    INC MapTileCol              ; D087
    LDA MapTileCol              ; D089
    AND #$3F                    ; D08B
    STA MapTileCol              ; D08D
    AND #$01                    ; D08F
    BNE LD0A1                   ; D091
    INC MapMetaCol              ; D093
    LDA MapMetaCol              ; D095
    CMP #$10                    ; D097
    BCC LD0A1                   ; D099
    LDA #$00                    ; D09B
    STA MapMetaCol              ; D09D
    INC MapScreenCol            ; D09F
LD0A1:
    PLA                         ; D0A1
    SEC                         ; D0A2
    SBC #$01                    ; D0A3
    BNE LD06E                   ; D0A5
    RTS                         ; D0A7
BuildMapRow:
    JSR MapRowOffset            ; D0A8
    LDA #$10                    ; D0AB
    STA HitHalfWidth            ; D0AD
LD0AF:
    JSR MapScreenIndex          ; D0AF
    JSR MapMetatileOffset       ; D0B2
    JSR GetMapMetatile          ; D0B5
    LDA MapTileCol              ; D0B8
    AND #$1F                    ; D0BA
    TAX                         ; D0BC
    LDA ($04),Y                 ; D0BD
    STA MapRowStrip,X           ; D0BF
    INY                         ; D0C2
    INX                         ; D0C3
    LDA ($04),Y                 ; D0C4
    STA MapRowStrip,X           ; D0C6
    JSR SetMetatileAttribute    ; D0C9
    INC MapTileCol              ; D0CC
    INC MapTileCol              ; D0CE
    LDA MapTileCol              ; D0D0
    AND #$1F                    ; D0D2
    STA MapTileCol              ; D0D4
    AND #$01                    ; D0D6
    BNE LD0E8                   ; D0D8
    INC MapMetaCol              ; D0DA
    LDA MapMetaCol              ; D0DC
    CMP #$10                    ; D0DE
    BCC LD0E8                   ; D0E0
    LDA #$00                    ; D0E2
    STA MapMetaCol              ; D0E4
    INC MapScreenCol            ; D0E6
LD0E8:
    DEC HitHalfWidth            ; D0E8
    BNE LD0AF                   ; D0EA
    LDA MapScrollRequest        ; D0EC
    ORA #$10                    ; D0EE
    STA MapScrollRequest        ; D0F0
    LDA MapTileRow              ; D0F2
    STA MapRowPpuAddr           ; D0F4
    LDA #$00                    ; D0F6
    STA MapRowPpuAddr+1         ; D0F8
    ASL MapRowPpuAddr           ; D0FA
    ROL MapRowPpuAddr+1         ; D0FC
    ASL MapRowPpuAddr           ; D0FE
    ROL MapRowPpuAddr+1         ; D100
    ASL MapRowPpuAddr           ; D102
    ROL MapRowPpuAddr+1         ; D104
    ASL MapRowPpuAddr           ; D106
    ROL MapRowPpuAddr+1         ; D108
    ASL MapRowPpuAddr           ; D10A
    ROL MapRowPpuAddr+1         ; D10C
    LDA MapRowPpuAddr+1         ; D10E
    CLC                         ; D110
    ADC #$20                    ; D111
    STA MapRowPpuAddr+1         ; D113
    LDA #$23                    ; D115
    STA $01                     ; D117
    LDA MapTileCol              ; D119
    LSR A                       ; D11B
    LSR A                       ; D11C
    CLC                         ; D11D
    ADC #$C0                    ; D11E
    STA $00                     ; D120
    LDA MapTileRow              ; D122
    AND #$1C                    ; D124
    ASL A                       ; D126
    CLC                         ; D127
    ADC $00                     ; D128
    STA $00                     ; D12A
    LDA #$08                    ; D12C
    STA $0F                     ; D12E
    LDA $00                     ; D130
    AND #$3F                    ; D132
    TAY                         ; D134
    LDX VramQueueWrite          ; D135
LD137:
    LDA $01                     ; D137
    STA VramQueue,X             ; D139
    INX                         ; D13C
    LDA $00                     ; D13D
    STA VramQueue,X             ; D13F
    INX                         ; D142
    LDA #$00                    ; D143
    STA VramQueue,X             ; D145
    INX                         ; D148
    LDA AttrTableCopy,Y         ; D149
    STA VramQueue,X             ; D14C
    INX                         ; D14F
    LDA $00                     ; D150
    CLC                         ; D152
    ADC #$01                    ; D153
    STA $00                     ; D155
    TYA                         ; D157
    CLC                         ; D158
    ADC #$01                    ; D159
    TAY                         ; D15B
    DEC $0F                     ; D15C
    BNE LD137                   ; D15E
    STX VramQueueWrite          ; D160
    RTS                         ; D162
BuildMapColumn:
    JSR MapRowOffset            ; D163
    LDA #$0F                    ; D166
    STA HitHalfWidth            ; D168
LD16A:
    JSR MapScreenIndex          ; D16A
    JSR MapMetatileOffset       ; D16D
    JSR GetMapMetatile          ; D170
    LDA MapTileRow              ; D173
    AND #$1F                    ; D175
    TAX                         ; D177
    LDA ($04),Y                 ; D178
    STA MapColumnStrip,X        ; D17A
    INY                         ; D17D
    INY                         ; D17E
    INX                         ; D17F
    LDA ($04),Y                 ; D180
    STA MapColumnStrip,X        ; D182
    JSR SetMetatileAttribute_2  ; D185
    INC MapTileRow              ; D188
    INC MapTileRow              ; D18A
    LDA MapTileRow              ; D18C
    CMP #$1E                    ; D18E
    BNE LD194                   ; D190
    LDA #$00                    ; D192
LD194:
    STA MapTileRow              ; D194
    AND #$01                    ; D196
    BNE LD1A8                   ; D198
    INC MapMetaRow              ; D19A
    LDA MapMetaRow              ; D19C
    CMP #$10                    ; D19E
    BCC LD1A8                   ; D1A0
    LDA #$00                    ; D1A2
    STA MapMetaRow              ; D1A4
    INC MapScreenRow            ; D1A6
LD1A8:
    DEC HitHalfWidth            ; D1A8
    BNE LD16A                   ; D1AA
    LDA MapScrollRequest        ; D1AC
    ORA #$20                    ; D1AE
    STA MapScrollRequest        ; D1B0
    LDA MapTileCol              ; D1B2
    STA MapColPpuAddr           ; D1B4
    LDA #$20                    ; D1B6
    STA MapColPpuAddr+1         ; D1B8
    LDA #$23                    ; D1BA
    STA $01                     ; D1BC
    LDA MapTileCol              ; D1BE
    LSR A                       ; D1C0
    LSR A                       ; D1C1
    CLC                         ; D1C2
    ADC #$C0                    ; D1C3
    STA $00                     ; D1C5
    LDA #$08                    ; D1C7
    STA $0F                     ; D1C9
    LDA MapTileCol              ; D1CB
    LSR A                       ; D1CD
    LSR A                       ; D1CE
    TAY                         ; D1CF
    LDX VramQueueWrite          ; D1D0
LD1D2:
    LDA $01                     ; D1D2
    STA VramQueue,X             ; D1D4
    INX                         ; D1D7
    LDA $00                     ; D1D8
    STA VramQueue,X             ; D1DA
    INX                         ; D1DD
    LDA #$00                    ; D1DE
    STA VramQueue,X             ; D1E0
    INX                         ; D1E3
    LDA AttrTableCopy,Y         ; D1E4
    STA VramQueue,X             ; D1E7
    INX                         ; D1EA
    LDA $00                     ; D1EB
    CLC                         ; D1ED
    ADC #$08                    ; D1EE
    STA $00                     ; D1F0
    TYA                         ; D1F2
    CLC                         ; D1F3
    ADC #$08                    ; D1F4
    TAY                         ; D1F6
    DEC $0F                     ; D1F7
    BNE LD1D2                   ; D1F9
    STX VramQueueWrite          ; D1FB
    RTS                         ; D1FD
MapRowOffset:
    LDA MapScreenRow            ; D1FE
    STA $00                     ; D200
    LDA MapWidth                ; D202
    ASL A                       ; D204
    STA $01                     ; D205
    JSR Multiply8x8             ; D207
    LDA MapScreenRow            ; D20A
    STA $03                     ; D20C
    RTS                         ; D20E
MapScreenIndex:
    LDA $02                     ; D20F
    STA ScreenOffset            ; D211
    LDA MapScreenRow            ; D213
    CMP $03                     ; D215
    BEQ MapScreenIndexAddX      ; D217
    BCC LD229                   ; D219
    LDA ScreenOffset            ; D21B
    CLC                         ; D21D
    ADC MapWidth                ; D21E
    CLC                         ; D220
    ADC MapWidth                ; D221
    STA ScreenOffset            ; D223
    JSR MapScreenIndexAddX      ; D225
    RTS                         ; D228
LD229:
    LDA ScreenOffset            ; D229
    SEC                         ; D22B
    SBC MapWidth                ; D22C
    SEC                         ; D22E
    SBC MapWidth                ; D22F
    STA ScreenOffset            ; D231
    JSR MapScreenIndexAddX      ; D233
    RTS                         ; D236
MapScreenIndexAddX:
    LDA MapScreenCol            ; D237
    ASL A                       ; D239
    CLC                         ; D23A
    ADC ScreenOffset            ; D23B
    STA ScreenOffset            ; D23D
    RTS                         ; D23F
MapMetatileOffset:
    LDA MapMetaRow              ; D240
    ASL A                       ; D242
    ASL A                       ; D243
    ASL A                       ; D244
    ASL A                       ; D245
    CLC                         ; D246
    ADC MapMetaCol              ; D247
    STA CurObjSlot              ; D249
    RTS                         ; D24B
GetMapMetatile:
    LDA ScreenOffset            ; D24C
    TAY                         ; D24E
    LDA (MapScreenTable),Y      ; D24F
    STA $04                     ; D251
    INY                         ; D253
    LDA (MapScreenTable),Y      ; D254
    STA $05                     ; D256
    LDY CurObjSlot              ; D258
    LDA ($04),Y                 ; D25A
    STA $04                     ; D25C
    STA $00                     ; D25E
    LDA #$00                    ; D260
    STA $05                     ; D262
    STA $01                     ; D264
    ASL $04                     ; D266
    ROL $05                     ; D268
    ASL $04                     ; D26A
    ROL $05                     ; D26C
    LDA $04                     ; D26E
    CLC                         ; D270
    ADC $00                     ; D271
    STA $04                     ; D273
    LDA $05                     ; D275
    ADC $01                     ; D277
    STA $05                     ; D279
    LDA $04                     ; D27B
    CLC                         ; D27D
    ADC MapMetatileTable        ; D27E
    STA $04                     ; D280
    LDA $05                     ; D282
    ADC MapMetatileTable+1      ; D284
    STA $05                     ; D286
    LDA MapTileRow              ; D288
    AND #$01                    ; D28A
    ASL A                       ; D28C
    TAY                         ; D28D
    LDA MapTileCol              ; D28E
    AND #$01                    ; D290
    BEQ LD295                   ; D292
    INY                         ; D294
LD295:
    RTS                         ; D295
; data region $35D296-$35D2A3 (unused): start of the map routine at $D296 (LDA $17 / TAY / LDA ($78),Y ...: reads a metatile through the map pointer table at ($78) and stores two tile bytes into the $7C00 buffer at a position from $68/$69), which nothing calls; byte-identical to Bounce's $F381-$F469 block and Globs' $EF9A; its middle $D2A4-$D2C1 is identified as a copy; no JSR/JMP operand, word or immediate pair for $D296 in banks 1A9-1AF
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $35D2C2-$35D317 (unused): rest of the map routine $D296 (ends RTS at $D309) and the start of a second one at $D30A (the same, storing the two bytes 32 apart), which nothing calls; decode cleanly; no JSR/JMP operand, word or immediate pair for $D30A in banks 1A9-1AF
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $35D336-$35D37E (unused): rest of the map routine at $D30A (ends RTS at $D37E), which nothing calls; decodes cleanly
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 is $80: maps the map bank $81, runs the map scroller steps (ApplyMapScroll ...) and adds the speeds $7E/$7F to the camera $8C-$8F
    LDA MapScrollRequest        ; D37F
    CMP #$00                    ; D381
    BEQ LD3E1                   ; D383
    CMP #$FF                    ; D385
    BEQ LD3E1                   ; D387
    CMP #$80                    ; D389
    BNE LD3E1                   ; D38B
    LDA MapBank                 ; D38D
    STA Addr8000Bank            ; D38F
    JSR MapRom8000              ; D391
    JSR UpdateScreenScrollFlags ; D394
    JSR LimitMapScrollX         ; D397
    JSR LimitMapScrollX_2       ; D39A
    JSR ApplyMapScroll          ; D39D
    JSR DrawMapEdgeRight        ; D3A0
    JSR DrawMapEdgeLeft         ; D3A3
    JSR DrawMapEdgeBottom       ; D3A6
    JSR DrawMapEdgeTop          ; D3A9
    JSR MoveMapCamera           ; D3AC
    LDA #$00                    ; D3AF
    STA $01                     ; D3B1
    LDA MapSpeedY               ; D3B3
    BPL LD3BB                   ; D3B5
    LDA #$FF                    ; D3B7
    STA $01                     ; D3B9
LD3BB:
    LDA CameraY                 ; D3BB
    CLC                         ; D3BD
    ADC MapSpeedY               ; D3BE
    STA CameraY                 ; D3C0
    LDA CameraY+1               ; D3C2
    ADC $01                     ; D3C4
    STA CameraY+1               ; D3C6
    LDA #$00                    ; D3C8
    STA $01                     ; D3CA
    LDA MapSpeedX               ; D3CC
    BPL LD3D4                   ; D3CE
    LDA #$FF                    ; D3D0
    STA $01                     ; D3D2
LD3D4:
    LDA CameraX                 ; D3D4
    CLC                         ; D3D6
    ADC MapSpeedX               ; D3D7
    STA CameraX                 ; D3D9
    LDA CameraX+1               ; D3DB
    ADC $01                     ; D3DD
    STA CameraX+1               ; D3DF
LD3E1:
    RTS                         ; D3E1
ApplyMapScroll:
    LDA MapScrollFlags          ; D3E2
    AND #$01                    ; D3E4
    BEQ LD402                   ; D3E6
    LDA MapSpeedX               ; D3E8
    CMP #$80                    ; D3EA
    BCS LD402                   ; D3EC
    LDA ScrollX                 ; D3EE
    CLC                         ; D3F0
    ADC MapSpeedX               ; D3F1
    STA ScrollX                 ; D3F3
    LSR A                       ; D3F5
    LSR A                       ; D3F6
    LSR A                       ; D3F7
    CMP CamTileCol              ; D3F8
    BEQ LD402                   ; D3FA
    LDA MapScrollRequest        ; D3FC
    ORA #$01                    ; D3FE
    STA MapScrollRequest        ; D400
LD402:
    LDA MapScrollFlags          ; D402
    AND #$02                    ; D404
    BEQ LD422                   ; D406
    LDA MapSpeedX               ; D408
    CMP #$80                    ; D40A
    BCC LD422                   ; D40C
    LDA ScrollX                 ; D40E
    CLC                         ; D410
    ADC MapSpeedX               ; D411
    STA ScrollX                 ; D413
    LSR A                       ; D415
    LSR A                       ; D416
    LSR A                       ; D417
    CMP CamTileCol              ; D418
    BEQ LD422                   ; D41A
    LDA MapScrollRequest        ; D41C
    ORA #$02                    ; D41E
    STA MapScrollRequest        ; D420
LD422:
    LDA MapScrollFlags          ; D422
    AND #$04                    ; D424
    BEQ LD448                   ; D426
    LDA MapSpeedY               ; D428
    CMP #$80                    ; D42A
    BCS LD448                   ; D42C
    LDA ScrollY                 ; D42E
    CLC                         ; D430
    ADC MapSpeedY               ; D431
    CMP #$F0                    ; D433
    BCC LD439                   ; D435
    LDA #$00                    ; D437
LD439:
    STA ScrollY                 ; D439
    LSR A                       ; D43B
    LSR A                       ; D43C
    LSR A                       ; D43D
    CMP CamTileRow              ; D43E
    BEQ LD448                   ; D440
    LDA MapScrollRequest        ; D442
    ORA #$04                    ; D444
    STA MapScrollRequest        ; D446
LD448:
    LDA MapScrollFlags          ; D448
    AND #$08                    ; D44A
    BEQ LD46D                   ; D44C
    LDA MapSpeedY               ; D44E
    CMP #$80                    ; D450
    BCC LD46D                   ; D452
    LDA ScrollY                 ; D454
    CLC                         ; D456
    ADC MapSpeedY               ; D457
    BCS LD45E                   ; D459
    SEC                         ; D45B
    SBC #$10                    ; D45C
LD45E:
    STA ScrollY                 ; D45E
    LSR A                       ; D460
    LSR A                       ; D461
    LSR A                       ; D462
    CMP CamTileRow              ; D463
    BEQ LD46D                   ; D465
    LDA MapScrollRequest        ; D467
    ORA #$08                    ; D469
    STA MapScrollRequest        ; D46B
LD46D:
    RTS                         ; D46D
MoveMapCamera:
    LDA MapScrollRequest        ; D46E
    AND #$01                    ; D470
    BEQ LD49F                   ; D472
    INC CamTileCol              ; D474
    LDA CamTileCol              ; D476
    AND #$1F                    ; D478
    STA CamTileCol              ; D47A
    AND #$01                    ; D47C
    BNE LD49F                   ; D47E
    INC CamMetaCol              ; D480
    LDA CamMetaCol              ; D482
    CMP #$10                    ; D484
    BCC LD49F                   ; D486
    LDA #$00                    ; D488
    STA CamMetaCol              ; D48A
    INC CamScreenCol            ; D48C
    LDA MapWrap                 ; D48E
    AND #$40                    ; D491
    BEQ LD49F                   ; D493
    LDA CamScreenCol            ; D495
    CMP MapWidth                ; D497
    BNE LD49F                   ; D499
    LDA #$00                    ; D49B
    STA CamScreenCol            ; D49D
LD49F:
    LDA MapScrollRequest        ; D49F
    AND #$02                    ; D4A1
    BEQ LD4D3                   ; D4A3
    DEC CamTileCol              ; D4A5
    LDA CamTileCol              ; D4A7
    AND #$1F                    ; D4A9
    STA CamTileCol              ; D4AB
    AND #$01                    ; D4AD
    BEQ LD4D3                   ; D4AF
    DEC CamMetaCol              ; D4B1
    LDA CamMetaCol              ; D4B3
    CMP #$FF                    ; D4B5
    BCC LD4D3                   ; D4B7
    LDA #$0F                    ; D4B9
    STA CamMetaCol              ; D4BB
    DEC CamScreenCol            ; D4BD
    LDA MapWrap                 ; D4BF
    AND #$40                    ; D4C2
    BEQ LD4D3                   ; D4C4
    LDA CamScreenCol            ; D4C6
    CMP #$FF                    ; D4C8
    BNE LD4D3                   ; D4CA
    LDA MapWidth                ; D4CC
    SEC                         ; D4CE
    SBC #$01                    ; D4CF
    STA CamScreenCol            ; D4D1
LD4D3:
    LDA MapScrollRequest        ; D4D3
    AND #$04                    ; D4D5
    BEQ LD508                   ; D4D7
    INC CamTileRow              ; D4D9
    LDA CamTileRow              ; D4DB
    CMP #$1E                    ; D4DD
    BNE LD4E3                   ; D4DF
    LDA #$00                    ; D4E1
LD4E3:
    STA CamTileRow              ; D4E3
    AND #$01                    ; D4E5
    BNE LD508                   ; D4E7
    INC CamMetaRow              ; D4E9
    LDA CamMetaRow              ; D4EB
    CMP #$10                    ; D4ED
    BCC LD508                   ; D4EF
    LDA #$00                    ; D4F1
    STA CamMetaRow              ; D4F3
    INC CamScreenRow            ; D4F5
    LDA MapWrap                 ; D4F7
    AND #$80                    ; D4FA
    BEQ LD508                   ; D4FC
    LDA CamScreenRow            ; D4FE
    CMP MapHeight               ; D500
    BNE LD508                   ; D502
    LDA #$00                    ; D504
    STA CamScreenRow            ; D506
LD508:
    LDA MapScrollRequest        ; D508
    AND #$08                    ; D50A
    BEQ LD540                   ; D50C
    DEC CamTileRow              ; D50E
    LDA CamTileRow              ; D510
    CMP #$FF                    ; D512
    BNE LD518                   ; D514
    LDA #$1D                    ; D516
LD518:
    STA CamTileRow              ; D518
    AND #$01                    ; D51A
    BEQ LD540                   ; D51C
    DEC CamMetaRow              ; D51E
    LDA CamMetaRow              ; D520
    CMP #$FF                    ; D522
    BCC LD540                   ; D524
    LDA #$0F                    ; D526
    STA CamMetaRow              ; D528
    DEC CamScreenRow            ; D52A
    LDA MapWrap                 ; D52C
    AND #$80                    ; D52F
    BEQ LD540                   ; D531
    LDA CamScreenRow            ; D533
    CMP #$FF                    ; D535
    BNE LD540                   ; D537
    LDA MapHeight               ; D539
    SEC                         ; D53B
    SBC #$01                    ; D53C
    STA CamScreenRow            ; D53E
LD540:
    RTS                         ; D540
DrawMapEdgeRight:
    LDA MapScrollRequest        ; D541
    AND #$01                    ; D543
    BEQ LD57F                   ; D545
    LDA CamScreenRow            ; D547
    STA MapScreenRow            ; D549
    LDA CamScreenCol            ; D54B
    STA MapScreenCol            ; D54D
    LDA CamMetaRow              ; D54F
    STA MapMetaRow              ; D551
    LDA CamMetaCol              ; D553
    CLC                         ; D555
    ADC #$10                    ; D556
    CMP #$10                    ; D558
    BCC LD56D                   ; D55A
    INC MapScreenCol            ; D55C
    PHA                         ; D55E
    LDA MapScreenCol            ; D55F
    CMP MapWidth                ; D561
    BNE LD569                   ; D563
    LDA #$00                    ; D565
    STA MapScreenCol            ; D567
LD569:
    PLA                         ; D569
    SEC                         ; D56A
    SBC #$10                    ; D56B
LD56D:
    STA MapMetaCol              ; D56D
    LDA CamTileRow              ; D56F
    STA MapTileRow              ; D571
    LDA CamTileCol              ; D573
    CLC                         ; D575
    ADC #$20                    ; D576
    AND #$1F                    ; D578
    STA MapTileCol              ; D57A
    JSR BuildMapColumn          ; D57C
LD57F:
    RTS                         ; D57F
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; D580
    AND #$02                    ; D582
    BEQ LD5A1                   ; D584
    LDA CamScreenRow            ; D586
    STA MapScreenRow            ; D588
    LDA CamScreenCol            ; D58A
    STA MapScreenCol            ; D58C
    LDA CamMetaRow              ; D58E
    STA MapMetaRow              ; D590
    LDA CamMetaCol              ; D592
    STA MapMetaCol              ; D594
    LDA CamTileRow              ; D596
    STA MapTileRow              ; D598
    LDA CamTileCol              ; D59A
    STA MapTileCol              ; D59C
    JSR BuildMapColumn          ; D59E
LD5A1:
    RTS                         ; D5A1
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; D5A2
    AND #$04                    ; D5A4
    BEQ LD5E5                   ; D5A6
    LDA CamScreenRow            ; D5A8
    STA MapScreenRow            ; D5AA
    LDA CamScreenCol            ; D5AC
    STA MapScreenCol            ; D5AE
    LDA CamMetaRow              ; D5B0
    CLC                         ; D5B2
    ADC #$0F                    ; D5B3
    CMP #$10                    ; D5B5
    BCC LD5CA                   ; D5B7
    INC MapScreenRow            ; D5B9
    PHA                         ; D5BB
    LDA MapScreenRow            ; D5BC
    CMP MapHeight               ; D5BE
    BNE LD5C6                   ; D5C0
    LDA #$00                    ; D5C2
    STA MapScreenRow            ; D5C4
LD5C6:
    PLA                         ; D5C6
    SEC                         ; D5C7
    SBC #$10                    ; D5C8
LD5CA:
    STA MapMetaRow              ; D5CA
    LDA CamMetaCol              ; D5CC
    STA MapMetaCol              ; D5CE
    LDA CamTileRow              ; D5D0
    CLC                         ; D5D2
    ADC #$1E                    ; D5D3
    CMP #$1E                    ; D5D5
    BCC LD5DC                   ; D5D7
    SEC                         ; D5D9
    SBC #$1E                    ; D5DA
LD5DC:
    STA MapTileRow              ; D5DC
    LDA CamTileCol              ; D5DE
    STA MapTileCol              ; D5E0
    JSR BuildMapRow             ; D5E2
LD5E5:
    RTS                         ; D5E5
DrawMapEdgeTop:
    LDA MapScrollRequest        ; D5E6
    AND #$08                    ; D5E8
    BEQ LD607                   ; D5EA
    LDA CamScreenRow            ; D5EC
    STA MapScreenRow            ; D5EE
    LDA CamScreenCol            ; D5F0
    STA MapScreenCol            ; D5F2
    LDA CamMetaRow              ; D5F4
    STA MapMetaRow              ; D5F6
    LDA CamMetaCol              ; D5F8
    STA MapMetaCol              ; D5FA
    LDA CamTileRow              ; D5FC
    STA MapTileRow              ; D5FE
    LDA CamTileCol              ; D600
    STA MapTileCol              ; D602
    JSR BuildMapRow             ; D604
LD607:
    RTS                         ; D607
LimitMapScrollX:
; with CheckMapRightEdge, stops the X scroll speed $7F at the map's edge (same code as LimitMapScrollX in other games)
    LDA MapWrap                 ; D608
    AND #$40                    ; D60B
    BNE LD64C                   ; D60D
    LDA MapSpeedX               ; D60F
    CMP #$80                    ; D611
    BCS LD62E                   ; D613
    LDA #$10                    ; D615
    STA $0F                     ; D617
    JSR CheckMapRightEdge       ; D619
    BCC LD62E                   ; D61C
    LDA ScrollX                 ; D61E
    AND #$0F                    ; D620
    BEQ LD62A                   ; D622
    LDA MapScrollFlags          ; D624
    AND #$01                    ; D626
    BNE LD62E                   ; D628
LD62A:
    LDA #$00                    ; D62A
    STA MapSpeedX               ; D62C
LD62E:
    LDA MapSpeedX               ; D62E
    CMP #$80                    ; D630
    BCC LD64C                   ; D632
    LDA CamScreenCol            ; D634
    BNE LD64C                   ; D636
    LDA CamMetaCol              ; D638
    BNE LD64C                   ; D63A
    LDA ScrollX                 ; D63C
    AND #$0F                    ; D63E
    BEQ LD648                   ; D640
    LDA MapScrollFlags          ; D642
    AND #$02                    ; D644
    BNE LD64C                   ; D646
LD648:
    LDA #$00                    ; D648
    STA MapSpeedX               ; D64A
LD64C:
    LDA MapWrap                 ; D64C
    AND #$80                    ; D64F
    BNE LD690                   ; D651
    LDA MapSpeedY               ; D653
    CMP #$80                    ; D655
    BCS LD672                   ; D657
    LDA #$0F                    ; D659
    STA $0F                     ; D65B
    JSR CheckMapBottomEdge      ; D65D
    BCC LD672                   ; D660
    LDA ScrollY                 ; D662
    AND #$0F                    ; D664
    BEQ LD66E                   ; D666
    LDA MapScrollFlags          ; D668
    AND #$04                    ; D66A
    BNE LD672                   ; D66C
LD66E:
    LDA #$00                    ; D66E
    STA MapSpeedY               ; D670
LD672:
    LDA MapSpeedY               ; D672
    CMP #$80                    ; D674
    BCC LD690                   ; D676
    LDA CamScreenRow            ; D678
    BNE LD690                   ; D67A
    LDA CamMetaRow              ; D67C
    BNE LD690                   ; D67E
    LDA ScrollY                 ; D680
    AND #$0F                    ; D682
    BEQ LD68C                   ; D684
    LDA MapScrollFlags          ; D686
    AND #$08                    ; D688
    BNE LD690                   ; D68A
LD68C:
    LDA #$00                    ; D68C
    STA MapSpeedY               ; D68E
LD690:
    RTS                         ; D690
GetMapScreenInfo:
    LDA MapScreenRow            ; D691
    STA $00                     ; D693
    LDA MapWidth                ; D695
    STA $01                     ; D697
    JSR Multiply8x8             ; D699
    LDA $02                     ; D69C
    CLC                         ; D69E
    ADC MapScreenCol            ; D69F
    TAY                         ; D6A1
    LDA (MapScreenInfoTable),Y  ; D6A2
    RTS                         ; D6A4
LimitMapScrollX_2:
; the second copy of the X scroll limit code (same code as LimitMapScrollX_2 in other games)
    LDA MapWrap                 ; D6A5
    AND #$40                    ; D6A8
    BNE LD71B                   ; D6AA
    LDA MapSpeedX               ; D6AC
    CMP #$80                    ; D6AE
    BCS LD6E5                   ; D6B0
    LDA MapTileCol              ; D6B2
    AND #$01                    ; D6B4
    BEQ LD6E5                   ; D6B6
    LDA ScrollX                 ; D6B8
    CLC                         ; D6BA
    ADC MapSpeedX               ; D6BB
    LSR A                       ; D6BD
    LSR A                       ; D6BE
    LSR A                       ; D6BF
    CMP MapTileCol              ; D6C0
    BEQ LD6E5                   ; D6C2
    LDA #$11                    ; D6C4
    STA $0F                     ; D6C6
    JSR CheckMapRightEdge       ; D6C8
    BCS LD6DC                   ; D6CB
    LDA MapMetaCol              ; D6CD
    CMP #$0F                    ; D6CF
    BCC LD6E5                   ; D6D1
    INC MapScreenCol            ; D6D3
    JSR GetMapScreenInfo        ; D6D5
    AND #$01                    ; D6D8
    BNE LD6E5                   ; D6DA
LD6DC:
    LDA #$08                    ; D6DC
    SEC                         ; D6DE
    SBC ScrollX                 ; D6DF
    AND #$07                    ; D6E1
    STA MapSpeedX               ; D6E3
LD6E5:
    LDA MapSpeedX               ; D6E5
    CMP #$80                    ; D6E7
    BCC LD71B                   ; D6E9
    LDA MapTileCol              ; D6EB
    AND #$01                    ; D6ED
    BNE LD71B                   ; D6EF
    LDA ScrollX                 ; D6F1
    CLC                         ; D6F3
    ADC MapSpeedX               ; D6F4
    LSR A                       ; D6F6
    LSR A                       ; D6F7
    LSR A                       ; D6F8
    CMP MapTileCol              ; D6F9
    BEQ LD71B                   ; D6FB
    LDA MapScreenCol            ; D6FD
    ORA MapMetaCol              ; D6FF
    BEQ LD710                   ; D701
    LDA MapMetaCol              ; D703
    BNE LD71B                   ; D705
    DEC MapScreenCol            ; D707
    JSR GetMapScreenInfo        ; D709
    AND #$02                    ; D70C
    BNE LD71B                   ; D70E
LD710:
    LDA ScrollX                 ; D710
    AND #$07                    ; D712
    EOR #$FF                    ; D714
    CLC                         ; D716
    ADC #$01                    ; D717
    STA MapSpeedX               ; D719
LD71B:
    LDA MapWrap                 ; D71B
    AND #$80                    ; D71E
    BNE LD791                   ; D720
    LDA MapSpeedY               ; D722
    CMP #$80                    ; D724
    BCS LD75B                   ; D726
    LDA MapTileRow              ; D728
    AND #$01                    ; D72A
    BEQ LD75B                   ; D72C
    LDA ScrollY                 ; D72E
    CLC                         ; D730
    ADC MapSpeedY               ; D731
    LSR A                       ; D733
    LSR A                       ; D734
    LSR A                       ; D735
    CMP MapTileRow              ; D736
    BEQ LD75B                   ; D738
    LDA #$10                    ; D73A
    STA $0F                     ; D73C
    JSR CheckMapBottomEdge      ; D73E
    BCS LD752                   ; D741
    LDA MapMetaRow              ; D743
    CMP #$0E                    ; D745
    BCC LD75B                   ; D747
    INC MapScreenRow            ; D749
    JSR GetMapScreenInfo        ; D74B
    AND #$04                    ; D74E
    BNE LD75B                   ; D750
LD752:
    LDA #$08                    ; D752
    SEC                         ; D754
    SBC ScrollY                 ; D755
    AND #$07                    ; D757
    STA MapSpeedY               ; D759
LD75B:
    LDA MapSpeedY               ; D75B
    CMP #$80                    ; D75D
    BCC LD791                   ; D75F
    LDA MapTileRow              ; D761
    AND #$01                    ; D763
    BNE LD791                   ; D765
    LDA ScrollY                 ; D767
    CLC                         ; D769
    ADC MapSpeedY               ; D76A
    LSR A                       ; D76C
    LSR A                       ; D76D
    LSR A                       ; D76E
    CMP MapTileRow              ; D76F
    BEQ LD791                   ; D771
    LDA MapScreenRow            ; D773
    ORA MapMetaRow              ; D775
    BEQ LD786                   ; D777
    LDA MapMetaRow              ; D779
    BNE LD791                   ; D77B
    DEC MapScreenRow            ; D77D
    JSR GetMapScreenInfo        ; D77F
    AND #$08                    ; D782
    BNE LD791                   ; D784
LD786:
    LDA ScrollY                 ; D786
    AND #$07                    ; D788
    EOR #$FF                    ; D78A
    CLC                         ; D78C
    ADC #$01                    ; D78D
    STA MapSpeedY               ; D78F
LD791:
    RTS                         ; D791
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D792
    STA MapScreenRow            ; D794
    LDA CamScreenCol            ; D796
    STA MapScreenCol            ; D798
    LDA CamMetaRow              ; D79A
    STA MapMetaRow              ; D79C
    LDA CamMetaCol              ; D79E
    STA MapMetaCol              ; D7A0
    LDA CamTileRow              ; D7A2
    STA MapTileRow              ; D7A4
    LDA CamTileCol              ; D7A6
    STA MapTileCol              ; D7A8
    LDA MapScrollFlags          ; D7AA
    AND #$50                    ; D7AC
    BNE LD7EE                   ; D7AE
    LDA MapMetaRow              ; D7B0
    BNE LD7CF                   ; D7B2
    LDA MapTileRow              ; D7B4
    AND #$01                    ; D7B6
    BNE LD7CF                   ; D7B8
    LDA ScrollY                 ; D7BA
    AND #$07                    ; D7BC
    BNE LD7CF                   ; D7BE
    LDA MapScrollFlags          ; D7C0
    AND #$03                    ; D7C2
    STA MapScrollFlags          ; D7C4
    JSR GetMapScreenInfo        ; D7C6
    AND #$0C                    ; D7C9
    ORA MapScrollFlags          ; D7CB
    STA MapScrollFlags          ; D7CD
LD7CF:
    LDA MapMetaCol              ; D7CF
    BNE LD7EE                   ; D7D1
    LDA MapTileCol              ; D7D3
    AND #$01                    ; D7D5
    BNE LD7EE                   ; D7D7
    LDA ScrollX                 ; D7D9
    AND #$07                    ; D7DB
    BNE LD7EE                   ; D7DD
    LDA MapScrollFlags          ; D7DF
    AND #$0C                    ; D7E1
    STA MapScrollFlags          ; D7E3
    JSR GetMapScreenInfo        ; D7E5
    AND #$03                    ; D7E8
    ORA MapScrollFlags          ; D7EA
    STA MapScrollFlags          ; D7EC
LD7EE:
    RTS                         ; D7EE
CheckMapRightEdge:
    LDA CamScreenCol            ; D7EF
    STA $00                     ; D7F1
    LDA #$00                    ; D7F3
    STA $01                     ; D7F5
    ASL $00                     ; D7F7
    ROL $01                     ; D7F9
    ASL $00                     ; D7FB
    ROL $01                     ; D7FD
    ASL $00                     ; D7FF
    ROL $01                     ; D801
    ASL $00                     ; D803
    ROL $01                     ; D805
    LDA $00                     ; D807
    CLC                         ; D809
    ADC CamMetaCol              ; D80A
    STA $00                     ; D80C
    LDA $01                     ; D80E
    ADC #$00                    ; D810
    STA $01                     ; D812
    LDA $00                     ; D814
    CLC                         ; D816
    ADC $0F                     ; D817
    STA $00                     ; D819
    LDA $01                     ; D81B
    ADC #$00                    ; D81D
    STA $01                     ; D81F
    LDA $00                     ; D821
    SEC                         ; D823
    SBC MapRightLimit           ; D824
    LDA $01                     ; D826
    SBC MapRightLimit+1         ; D828
    RTS                         ; D82A
CheckMapBottomEdge:
    LDA CamScreenRow            ; D82B
    STA $00                     ; D82D
    LDA #$00                    ; D82F
    STA $01                     ; D831
    ASL $00                     ; D833
    ROL $01                     ; D835
    ASL $00                     ; D837
    ROL $01                     ; D839
    ASL $00                     ; D83B
    ROL $01                     ; D83D
    ASL $00                     ; D83F
    ROL $01                     ; D841
    LDA $00                     ; D843
    CLC                         ; D845
    ADC CamMetaRow              ; D846
    STA $00                     ; D848
    LDA $01                     ; D84A
    ADC #$00                    ; D84C
    STA $01                     ; D84E
    LDA $00                     ; D850
    CLC                         ; D852
    ADC $0F                     ; D853
    STA $00                     ; D855
    LDA $01                     ; D857
    ADC #$00                    ; D859
    STA $01                     ; D85B
    LDA $00                     ; D85D
    SEC                         ; D85F
    SBC MapBottomLimit          ; D860
    LDA $01                     ; D862
    SBC MapBottomLimit+1        ; D864
    RTS                         ; D866
SetMetatileAttribute:
    LDA MapTileRow              ; D867
    AND #$1C                    ; D869
    ASL A                       ; D86B
    ASL A                       ; D86C
    ASL A                       ; D86D
    ORA MapTileCol              ; D86E
    LSR A                       ; D870
    LSR A                       ; D871
    TAX                         ; D872
    LDA MapTileCol              ; D873
    AND #$02                    ; D875
    LSR A                       ; D877
    LSR A                       ; D878
    PHP                         ; D879
    LDA MapTileRow              ; D87A
    AND #$02                    ; D87C
    LSR A                       ; D87E
    PLP                         ; D87F
    ROL A                       ; D880
    ASL A                       ; D881
    ASL A                       ; D882
    LDY #$04                    ; D883
    CLC                         ; D885
    ADC ($04),Y                 ; D886
    TAY                         ; D888
    LDA AttrTableCopy,X         ; D889
    AND LD8D5,Y                 ; D88C
    ORA LD8C5,Y                 ; D88F
    STA AttrTableCopy,X         ; D892
    RTS                         ; D895
SetMetatileAttribute_2:
    LDA MapTileRow              ; D896
    AND #$1C                    ; D898
    ASL A                       ; D89A
    ASL A                       ; D89B
    ASL A                       ; D89C
    ORA MapTileCol              ; D89D
    LSR A                       ; D89F
    LSR A                       ; D8A0
    TAX                         ; D8A1
    LDA MapTileCol              ; D8A2
    AND #$02                    ; D8A4
    LSR A                       ; D8A6
    LSR A                       ; D8A7
    PHP                         ; D8A8
    LDA MapTileRow              ; D8A9
    AND #$02                    ; D8AB
    LSR A                       ; D8AD
    PLP                         ; D8AE
    ROL A                       ; D8AF
    ASL A                       ; D8B0
    ASL A                       ; D8B1
    LDY #$04                    ; D8B2
    CLC                         ; D8B4
    ADC ($04),Y                 ; D8B5
    TAY                         ; D8B7
    LDA AttrTableCopy,X         ; D8B8
    AND LD8D5,Y                 ; D8BB
    ORA LD8C5,Y                 ; D8BE
    STA AttrTableCopy,X         ; D8C1
    RTS                         ; D8C4
LD8C5:
; data region $35D8C5-$35D8D4 (table): attribute ORA mask table, 16 entries, read by ORA $D8C5,Y at $D88F with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD8D5:
; data region $35D8D5-$35D8E4 (table): attribute AND mask table, 16 entries, read by AND $D8D5,Y at $D88C with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD8E5:
    RTS                         ; D8E5
SpawnMapObjects:
; when $87 is $80: walks the 16-byte object records of map $5C (index $0C00), copies each to $0C02-$0C11 and spawns it once the camera $8C/$8E reaches its position
    LDA MapScrollRequest        ; D8E6
    CMP #$80                    ; D8E8
    BNE LD8E5                   ; D8EA
    LDA MapBank                 ; D8EC
    STA Addr8000Bank            ; D8EE
    JSR MapRom8000              ; D8F0
LD8F3:
    LDA MapNumber               ; D8F3
    ASL A                       ; D8F5
    TAY                         ; D8F6
    LDA LC88E,Y                 ; D8F7
    STA $02                     ; D8FA
    LDA LC88E+1,Y               ; D8FC
    STA $03                     ; D8FF
    BCC LD90D                   ; D901
    LDA LC98D+1,Y               ; D903
    STA $02                     ; D906
    LDA LC98F,Y                 ; D908
    STA $03                     ; D90B
LD90D:
    LDY #$04                    ; D90D
    LDA ($02),Y                 ; D90F
    STA $04                     ; D911
    INY                         ; D913
    LDA ($02),Y                 ; D914
    STA $05                     ; D916
    LDA MapObjectIndex          ; D918
    STA $00                     ; D91B
    LDA #$00                    ; D91D
    STA $01                     ; D91F
    ASL $00                     ; D921
    ROL $01                     ; D923
    ASL $00                     ; D925
    ROL $01                     ; D927
    ASL $00                     ; D929
    ROL $01                     ; D92B
    ASL $00                     ; D92D
    ROL $01                     ; D92F
    LDA $04                     ; D931
    CLC                         ; D933
    ADC $00                     ; D934
    STA $02                     ; D936
    LDA $05                     ; D938
    ADC $01                     ; D93A
    STA $03                     ; D93C
    LDY #$00                    ; D93E
    LDA ($02),Y                 ; D940
    CMP #$FF                    ; D942
    BNE LD947                   ; D944
    RTS                         ; D946
LD947:
    STA SpawnType               ; D947
    INY                         ; D94A
    LDA ($02),Y                 ; D94B
    STA SpawnAction             ; D94D
    INY                         ; D950
    LDA ($02),Y                 ; D951
    STA SpawnAnimSet            ; D953
    INY                         ; D956
    LDA ($02),Y                 ; D957
    STA SpawnAngle              ; D959
    INY                         ; D95C
    LDA ($02),Y                 ; D95D
    STA SpawnY                  ; D95F
    INY                         ; D962
    LDA ($02),Y                 ; D963
    STA SpawnYHi                ; D965
    INY                         ; D968
    LDA ($02),Y                 ; D969
    STA SpawnX                  ; D96B
    INY                         ; D96E
    LDA ($02),Y                 ; D96F
    STA SpawnXHi                ; D971
    INY                         ; D974
    LDA ($02),Y                 ; D975
    STA SpawnHitClass           ; D977
    INY                         ; D97A
    LDA ($02),Y                 ; D97B
    STA SpawnFlags              ; D97D
    INY                         ; D980
    LDA ($02),Y                 ; D981
    STA SpawnHealth             ; D983
    INY                         ; D986
    LDA ($02),Y                 ; D987
    STA SpawnDamage             ; D989
    INY                         ; D98C
    LDA ($02),Y                 ; D98D
    STA SpawnProBank            ; D98F
    INY                         ; D992
    LDA ($02),Y                 ; D993
    STA SpawnFrameBank          ; D995
    INY                         ; D998
    LDA ($02),Y                 ; D999
    STA SpawnSpriteAttr         ; D99B
    INY                         ; D99E
    LDA ($02),Y                 ; D99F
    STA SpawnByte15             ; D9A1
    LDA SpawnY                  ; D9A4
    SEC                         ; D9A7
    SBC CameraY                 ; D9A8
    LDA SpawnYHi                ; D9AA
    SBC CameraY+1               ; D9AD
    BNE LD9CF                   ; D9AF
    LDA SpawnX                  ; D9B1
    SEC                         ; D9B4
    SBC CameraX                 ; D9B5
    LDA SpawnXHi                ; D9B7
    SBC CameraX+1               ; D9BA
    BNE LD9CF                   ; D9BC
    LDA SpawnHitClass           ; D9BE
    AND #$3F                    ; D9C1
    STA SpawnHitClass           ; D9C3
    JSR SpawnMapRecord          ; D9C6
    INC MapObjectIndex          ; D9C9
    JMP LD8F3                   ; D9CC
LD9CF:
    RTS                         ; D9CF
SpawnMapRecord:
; JumpTableA on bits 4-5 of the record's $0C0A to one of the three slot-range spawners below (called by SpawnMapObjects)
    LDA SpawnHitClass           ; D9D0
    AND #$30                    ; D9D3
    LSR A                       ; D9D5
    LSR A                       ; D9D6
    LSR A                       ; D9D7
    LSR A                       ; D9D8
    JSR JumpTableA              ; D9D9
; data region $35D9DC-$35D9E3 (table): jump table of 4 words after JSR JumpTableA at $D9D9 in SpawnMapRecord (index = bits 4-5 of the map record's $0C0A: 0-3), targets $D9E4, $D9FB, $D9FB, $DA12 decoded as code; SpawnMapRecord is called from SpawnMapObjects ($D9C6) and did not run in recorded play
    .word SpawnMapRecordSlots1to11; D9DC
    .word SpawnMapRecordSlot15  ; D9DE
    .word SpawnMapRecordSlot15  ; D9E0
    .word SpawnMapRecordSlot12  ; D9E2
SpawnMapRecordSlots1to11:
; keeps the low nibble of $0C0A, record at $0C02, EmptyRoutine, SpawnObjectSlots1to11
    LDA SpawnHitClass           ; D9E4
    AND #$0F                    ; D9E7
    STA SpawnHitClass           ; D9E9
    LDA #$02                    ; D9EC
    STA $04                     ; D9EE
    LDA #$0C                    ; D9F0
    STA $05                     ; D9F2
    JSR EmptyRoutine            ; D9F4
    JSR SpawnObjectSlots1to11   ; D9F7
    RTS                         ; D9FA
SpawnMapRecordSlot15:
; keeps the low 6 bits of $0C0A, record at $0C02, EmptyRoutine, then the spawn at $EB68 ($06 = $0F, $07 = $10, SpawnObject); dead code: the game loads no object map
    LDA SpawnHitClass           ; D9FB
    AND #$3F                    ; D9FE
    STA SpawnHitClass           ; DA00
    LDA #$02                    ; DA03
; data region $35DA05-$35DA05 (code): bank 1AE $DA05: the opcode of STA $04 at $DA05, the instruction after the decoded LDA #$02 at $DA03; the next line holds its operand and the code after it. Its only read flag is the wrong-page dummy read of the taken BPL $DB05 at $DAF2
    STA $04                     ; DA05
    LDA #$0C                    ; DA07
    STA $05                     ; DA09
    JSR EmptyRoutine            ; DA0B
    JSR SpawnObjectSlot15       ; DA0E
    RTS                         ; DA11
SpawnMapRecordSlot12:
; keeps the low nibble of $0C0A, record at $0C02, EmptyRoutine, SpawnObjectSlot12
    LDA SpawnHitClass           ; DA12
    AND #$0F                    ; DA15
    STA SpawnHitClass           ; DA17
    LDA #$02                    ; DA1A
    STA $04                     ; DA1C
    LDA #$0C                    ; DA1E
    STA $05                     ; DA20
    JSR EmptyRoutine            ; DA22
    JSR SpawnObjectSlot12       ; DA25
    RTS                         ; DA28
HitCenterOfX:
    JSR HitCenterYOfX           ; DA29
    JSR HitCenterXOfX           ; DA2C
    RTS                         ; DA2F
HitCenterYOfX:
    LDA ObjHitBottom,X          ; DA30
    CLC                         ; DA33
    ADC ObjHitTop,X             ; DA34
    LSR A                       ; DA37
    STA $0E                     ; DA38
    LDA EVTYPosiL,X             ; DA3A
    SEC                         ; DA3D
    SBC ObjHitTop,X             ; DA3E
    STA HitCenterY              ; DA41
    LDA ObjYHi,X                ; DA43
    SBC #$00                    ; DA46
    STA HitCenterY+1            ; DA48
    LDA HitCenterY              ; DA4A
    CLC                         ; DA4C
    ADC $0E                     ; DA4D
    STA HitCenterY              ; DA4F
    LDA HitCenterY+1            ; DA51
    ADC #$00                    ; DA53
    STA HitCenterY+1            ; DA55
    RTS                         ; DA57
HitCenterXOfX:
    LDA ObjHitRight,X           ; DA58
    CLC                         ; DA5B
    ADC ObjHitLeft,X            ; DA5C
    LSR A                       ; DA5F
    STA HitHalfWidth            ; DA60
    LDA EVTXPosiL,X             ; DA62
    SEC                         ; DA65
    SBC ObjHitLeft,X            ; DA66
    STA HitCenterX              ; DA69
    LDA ObjXHi,X                ; DA6B
    SBC #$00                    ; DA6E
    STA HitCenterX+1            ; DA70
    LDA HitCenterX              ; DA72
    CLC                         ; DA74
    ADC HitHalfWidth            ; DA75
    STA HitCenterX              ; DA77
    LDA HitCenterX+1            ; DA79
    ADC #$00                    ; DA7B
    STA HitCenterX+1            ; DA7D
    RTS                         ; DA7F
HitCenterOfY:
    JSR HitCenterYOfY           ; DA80
    JSR HitCenterXOfY           ; DA83
    RTS                         ; DA86
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; DA87
    CLC                         ; DA8A
    ADC ObjHitTop,Y             ; DA8B
    LSR A                       ; DA8E
    STA $00                     ; DA8F
    LDA EVTYPosiL,Y             ; DA91
    SEC                         ; DA94
    SBC ObjHitTop,Y             ; DA95
    STA $06                     ; DA98
    LDA ObjYHi,Y                ; DA9A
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
HitCenterXOfY:
    LDA ObjHitRight,Y           ; DAAF
    CLC                         ; DAB2
    ADC ObjHitLeft,Y            ; DAB3
    LSR A                       ; DAB6
    STA $04                     ; DAB7
    LDA EVTXPosiL,Y             ; DAB9
    SEC                         ; DABC
    SBC ObjHitLeft,Y            ; DABD
    STA $02                     ; DAC0
    LDA ObjXHi,Y                ; DAC2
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
    LDA HitHalfWidth            ; DADE
    CLC                         ; DAE0
    ADC $04                     ; DAE1
    STA $04                     ; DAE3
    LDA HitCenterY              ; DAE5
    SEC                         ; DAE7
    SBC $06                     ; DAE8
    STA $06                     ; DAEA
    LDA HitCenterY+1            ; DAEC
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
    LDA HitCenterX              ; DB05
    SEC                         ; DB07
    SBC $02                     ; DB08
    STA $02                     ; DB0A
    LDA HitCenterX+1            ; DB0C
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
RecordHit:
    TXA                         ; DB3A
    ORA #$40                    ; DB3B
    STA ObjHitBy,Y              ; DB3D
    TYA                         ; DB40
    ORA #$40                    ; DB41
    STA ObjHitBy,X              ; DB43
    LDA ObjHealth,X             ; DB46
    CMP #$FF                    ; DB49
    BEQ LDB58                   ; DB4B
    SEC                         ; DB4D
    SBC ObjDamage,Y             ; DB4E
    BCS LDB55                   ; DB51
    LDA #$00                    ; DB53
LDB55:
    STA ObjHealth,X             ; DB55
LDB58:
    LDA ObjHealth,Y             ; DB58
    CMP #$FF                    ; DB5B
    BEQ LDB6A                   ; DB5D
    SEC                         ; DB5F
    SBC ObjDamage,X             ; DB60
    BCS LDB67                   ; DB63
    LDA #$00                    ; DB65
LDB67:
    STA ObjHealth,Y             ; DB67
LDB6A:
    RTS                         ; DB6A
    LDX #$00                    ; DB6B
LDB6D:
    LDA ObjHitClass,X           ; DB6D
    AND #$0F                    ; DB70
    BEQ LDB97                   ; DB72
    JSR HitCenterOfX            ; DB74
    LDY #$0E                    ; DB77
LDB79:
    TYA                         ; DB79
    EOR FrameCounter            ; DB7A
    AND #$01                    ; DB7C
    BNE LDB92                   ; DB7E
    LDA ObjHitClass,Y           ; DB80
    AND #$0F                    ; DB83
    BEQ LDB92                   ; DB85
    JSR HitCenterOfY            ; DB87
    JSR TestHitOverlap          ; DB8A
    BCC LDB92                   ; DB8D
    JSR RecordHit               ; DB8F
LDB92:
    INY                         ; DB92
    CPY #$0F                    ; DB93
    BNE LDB79                   ; DB95
LDB97:
    INX                         ; DB97
    CPX #$01                    ; DB98
    BNE LDB6D                   ; DB9A
    RTS                         ; DB9C
CheckPlayerHits:
; object 0 against objects 1-11 (hit flags $09D0, alternate objects on odd/even frames): HitCenterOfX/OfY, TestHitOverlap, RecordHit
    LDX #$00                    ; DB9D
LDB9F:
    LDA ObjHitClass,X           ; DB9F
    AND #$0F                    ; DBA2
    BEQ LDBC9                   ; DBA4
    JSR HitCenterOfX            ; DBA6
    LDY #$01                    ; DBA9
LDBAB:
    TYA                         ; DBAB
    EOR FrameCounter            ; DBAC
    AND #$01                    ; DBAE
    BNE LDBC4                   ; DBB0
    LDA ObjHitClass,Y           ; DBB2
    AND #$0F                    ; DBB5
    BEQ LDBC4                   ; DBB7
    JSR HitCenterOfY            ; DBB9
    JSR TestHitOverlap          ; DBBC
    BCC LDBC4                   ; DBBF
    JSR RecordHit               ; DBC1
LDBC4:
    INY                         ; DBC4
    CPY #$0C                    ; DBC5
    BNE LDBAB                   ; DBC7
LDBC9:
    INX                         ; DBC9
    CPX #$01                    ; DBCA
    BNE LDB9F                   ; DBCC
    RTS                         ; DBCE
    LDX #$00                    ; DBCF
LDBD1:
    LDA ObjHitClass,X           ; DBD1
    AND #$0F                    ; DBD4
    BEQ LDBFB                   ; DBD6
    JSR HitCenterOfX            ; DBD8
    LDY #$0C                    ; DBDB
LDBDD:
    TYA                         ; DBDD
    EOR FrameCounter            ; DBDE
    AND #$01                    ; DBE0
    BNE LDBF6                   ; DBE2
    LDA ObjHitClass,Y           ; DBE4
    AND #$0F                    ; DBE7
    BEQ LDBF6                   ; DBE9
    JSR HitCenterOfY            ; DBEB
    JSR TestHitOverlap          ; DBEE
    BCC LDBF6                   ; DBF1
    JSR RecordHit               ; DBF3
LDBF6:
    INY                         ; DBF6
    CPY #$0D                    ; DBF7
    BNE LDBDD                   ; DBF9
LDBFB:
    INX                         ; DBFB
    CPX #$01                    ; DBFC
    BNE LDBD1                   ; DBFE
    RTS                         ; DC00
; data region $35DC01-$35DC0E (unused): start of the routine at $DC01 that nothing calls: hit checks of slots 1-11 against slot 13 on alternate frames (HitCenterYOfX $DA29, HitCenterYOfY $DA80, TestHitOverlap $DAD7, RecordHit $DB3A), like the live CheckPlayerHits $DB9D; its middle is identified as a copy; no JSR/JMP operand, word or immediate pair for $DC01 in program banks 1A9-1AF (the words at $3590C4-$3590C8 are in graphics bank 1AC)
    .byte $A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$29,$DA,$A0,$0D,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$80,$DA,$20
    .byte $D7,$DA,$90,$03,$20,$3A,$DB,$C8,$C0
; data region $35DC2A-$35DC34 (unused): end of $DC01 (RTS at $DC32) and start of the routine at $DC33 that nothing calls (the same checks of slots 1-11 against slot 12); no JSR/JMP operand, word or immediate pair for $DC33
    .byte $0E,$D0,$E2,$E8,$E0,$0C,$D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F
    .byte $F0,$23,$20,$29,$DA,$A0,$0C,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0
    .byte $09,$29,$0F,$F0,$0B,$20,$80,$DA,$20,$D7,$DA,$90,$03,$20,$3A,$DB
    .byte $C8,$C0,$0D,$D0,$E2,$E8,$E0
; data region $35DC61-$35DC9E (unused): end of $DC33 (RTS at $DC64) and the routine at $DC65 that nothing calls (slot 0 against slot 15, marking a hit pair in $0BE0,X/$0BE0,Y; RTS at $DCA1); decode cleanly; no JSR/JMP operand, word or immediate pair for $DC65
    .byte $0C,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D
    .byte $E0,$0B,$20,$29,$DA,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF
    .byte $99,$E0,$0B,$20,$80,$DA,$20,$D7,$DA,$90,$0B,$20,$3A,$DB,$98,$9D
    .byte $E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
; data region $35DC9F-$35DCA1 (unused): bank 1AE $DC9F-$DCA1: BNE $DC67 / RTS, the last 3 bytes of the uncalled hit-check routine at $DC65 that the line before identifies (it names the RTS at $DCA1); they follow CPX #$01 at $DC9D on its instruction boundary, and no operand, word or immediate pair in banks 1A8-1AF gives $DC9F or $DCA1
    .byte $D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; DCA2
LDCA4:
    LDA ObjHitBy,X              ; DCA4
    AND #$40                    ; DCA7
    BEQ LDCB3                   ; DCA9
    LDA ObjHitBy,X              ; DCAB
    AND #$BF                    ; DCAE
    STA ObjHitBy,X              ; DCB0
LDCB3:
    INX                         ; DCB3
    CPX #$10                    ; DCB4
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
