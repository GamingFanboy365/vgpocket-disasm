; Free Throws -- bank $13F, file $27E000-$27FFFF, CPU $E000-$FFFF
; code 2898 bytes, CPU data 34, graphics 0, untouched 5544
.segment "BANK_13F"

    .byte $1E,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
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
LE0FD:
    LDY VramQueueRead           ; E0FD
    CPY VramQueueWrite          ; E0FF
    BEQ LE148                   ; E101
    .byte $B9,$00,$03,$8D,$06,$20,$C8,$B9,$00,$03,$8D,$06,$20,$C8,$B9,$00
    .byte $03,$29,$80,$F0,$09,$A5,$18,$29,$7F,$09,$04,$8D,$00,$20,$B9,$00
    .byte $03,$29,$40,$F0,$09,$A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$B9,$00
    .byte $03,$29,$3F,$AA,$C8,$B9,$00,$03,$8D,$07,$20,$C8,$CA,$10,$F6,$C4
    .byte $2D,$D0,$BD,$84,$2C
LE148:
    RTS                         ; E148
JumpTableA:
    ASL A                       ; E149
    TAY                         ; E14A
    INY                         ; E14B
    PLA                         ; E14C
    STA $04                     ; E14D
    PLA                         ; E14F
    STA $05                     ; E150
    LDA ($04),Y                 ; E152
    STA $02                     ; E154
    INY                         ; E156
    LDA ($04),Y                 ; E157
    STA $03                     ; E159
    JMP ($0002)                 ; E15B
SetStateMajor:
    STA StateMajor              ; E15E
    LDA #$00                    ; E160
    STA StateMinor              ; E162
    RTS                         ; E164
    .byte $A5,$2F,$29,$F0,$18,$69,$10,$85,$2F,$A9,$00,$85,$2E,$60,$E6,$2F
    .byte $A9,$00,$85,$2E,$60,$85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85
    .byte $2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E18A
    LSR A                       ; E18C
    STA VT_PRG_8000             ; E18D
    RTS                         ; E190
MapRomA000:
    LDA AddrA000Bank            ; E191
    LSR A                       ; E193
    STA VT_PRG_A000             ; E194
    RTS                         ; E197
WriteChrBanks:
    LDA ChrBank0000             ; E198
    STA VT_CHR_0000             ; E19A
    LDA ChrBank0800             ; E19D
    STA VT_CHR_0800             ; E19F
    LDA ChrBank1000             ; E1A2
    STA VT_CHR_1000             ; E1A4
    LDA ChrBank1400             ; E1A7
    STA VT_CHR_1400             ; E1A9
    LDA ChrBank1800             ; E1AC
    STA VT_CHR_1800             ; E1AE
    LDA ChrBank1C00             ; E1B1
    STA VT_CHR_1C00             ; E1B3
    RTS                         ; E1B6
BiosKeyFun:
    JSR ReadPadsTwice           ; E1B7
    RTS                         ; E1BA
ReadPadsTwice:
    LDX #$00                    ; E1BB
    JSR ReadPadsRaw             ; E1BD
    LDX #$02                    ; E1C0
    JSR ReadPadsRaw             ; E1C2
    LDA $00                     ; E1C5
    CMP $02                     ; E1C7
    BNE ClearPads               ; E1C9
    LDA $01                     ; E1CB
    CMP $03                     ; E1CD
    BNE ClearPads               ; E1CF
    LDX #$00                    ; E1D1
    JSR UpdatePadEdges          ; E1D3
    INX                         ; E1D6
UpdatePadEdges:
    LDA $00,X                   ; E1D7
    STA $0F                     ; E1D9
    EOR PadHeld,X               ; E1DB
    AND $00,X                   ; E1DD
    STA PadPressed,X            ; E1DF
    LDA $0F                     ; E1E1
    STA PadHeld,X               ; E1E3
    RTS                         ; E1E5
ClearPads:
    LDA #$00                    ; E1E6
    STA PadHeld                 ; E1E8
    STA PadHeld2                ; E1EA
    STA PadPressed              ; E1EC
    STA PadPressed2             ; E1EE
    RTS                         ; E1F0
ReadPadsRaw:
    LDA #$01                    ; E1F1
    STA JOY1                    ; E1F3
    LDA #$00                    ; E1F6
    STA JOY1                    ; E1F8
    LDY #$08                    ; E1FB
LE1FD:
    LDA JOY1                    ; E1FD
    AND #$01                    ; E200
    STA $04                     ; E202
    LSR A                       ; E204
    ORA $04                     ; E205
    LSR A                       ; E207
    ROL $00,X                   ; E208
    LDA JOY2                    ; E20A
    AND #$01                    ; E20D
    STA $05                     ; E20F
    LSR A                       ; E211
    ORA $05                     ; E212
    LSR A                       ; E214
    ROL $01,X                   ; E215
    DEY                         ; E217
    BNE LE1FD                   ; E218
    RTS                         ; E21A
LE21B:
    RTS                         ; E21B
NmiVramBurst:
    LDA $87                     ; E21C
    AND #$10                    ; E21E
    BEQ LE21B                   ; E220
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
LE2C5:
    RTS                         ; E2C5
LE2C6:
    LDA $87                     ; E2C6
    AND #$20                    ; E2C8
    BEQ LE2C5                   ; E2CA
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
    .byte $0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60,$20,$6A
    .byte $E3,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03,$C8,$A9
    .byte $01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99,$00,$03
    .byte $C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; E3D0
    STA $00                     ; E3D2
    LDA #$00                    ; E3D4
    STA $02                     ; E3D6
    LDA #$04                    ; E3D8
    STA $03                     ; E3DA
    LDA #$40                    ; E3DC
    STA $06                     ; E3DE
    LDA #$00                    ; E3E0
    STA $07                     ; E3E2
    JSR FillMemory              ; E3E4
    RTS                         ; E3E7
LE3E8:
    LDX IRQEnable               ; E3E8
    BEQ LE3F4                   ; E3EA
    .byte $A5,$1F,$8D,$01,$41,$8D,$02,$41
LE3F4:
    LDA #$00                    ; E3F4
    STA VT_TIMER_IRQOFF,X       ; E3F6
    RTS                         ; E3F9
    .incbin "baserom.bin", $27E3FA, $0543   ; 0% read by CPU
LE93D:
    RTS                         ; E93D
EVTCVTFun:
    LDA EVTConvert,X            ; E93E
    AND #$80                    ; E941
    BEQ LE93D                   ; E943
    LDA EVTType,X               ; E945
    ASL A                       ; E948
    TAY                         ; E949
    LDA $A001,Y                 ; E94A
    STA $02                     ; E94D
    LDA $A002,Y                 ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    .byte $B9,$01,$A1,$85,$02,$B9,$02,$A1,$85,$03
LE960:
    LDA $0820,X                 ; E960
    AND #$F0                    ; E963
    LSR A                       ; E965
    LSR A                       ; E966
    LSR A                       ; E967
    CLC                         ; E968
    ADC $02                     ; E969
    STA $02                     ; E96B
    LDA $03                     ; E96D
    ADC #$00                    ; E96F
    STA $03                     ; E971
    LDY #$00                    ; E973
    LDA ($02),Y                 ; E975
    STA $04                     ; E977
    INY                         ; E979
    LDA ($02),Y                 ; E97A
    STA $05                     ; E97C
    LDA $0820,X                 ; E97E
    AND #$0F                    ; E981
    ASL A                       ; E983
    TAY                         ; E984
    LDA ($04),Y                 ; E985
    STA $02                     ; E987
    INY                         ; E989
    LDA ($04),Y                 ; E98A
    STA $03                     ; E98C
    LDA EVTAction,X             ; E98E
    ASL A                       ; E991
    TAY                         ; E992
    BCC LE99C                   ; E993
    .byte $A5,$03,$18,$69,$01,$85,$03
LE99C:
    LDA ($02),Y                 ; E99C
    STA $04                     ; E99E
    INY                         ; E9A0
    LDA ($02),Y                 ; E9A1
    STA $05                     ; E9A3
    LDY #$00                    ; E9A5
    LDA ($04),Y                 ; E9A7
    STA $0A20,X                 ; E9A9
    INY                         ; E9AC
    LDA ($04),Y                 ; E9AD
    STA $0A30,X                 ; E9AF
    INY                         ; E9B2
    LDA ($04),Y                 ; E9B3
    STA $08E0,X                 ; E9B5
    INY                         ; E9B8
    LDA ($04),Y                 ; E9B9
    STA $0900,X                 ; E9BB
    INY                         ; E9BE
    LDA EVTConvert,X            ; E9BF
    AND #$20                    ; E9C2
    BNE LE9DD                   ; E9C4
    LDA #$00                    ; E9C6
    STA $0B40,X                 ; E9C8
    STA $0B50,X                 ; E9CB
    STA $0B60,X                 ; E9CE
    STA $0B70,X                 ; E9D1
    STA $0B80,X                 ; E9D4
    STA $0B90,X                 ; E9D7
    JSR SetObjectSpeed          ; E9DA
LE9DD:
    LDA EVTConvert,X            ; E9DD
    AND #$10                    ; E9E0
    BNE LE9EE                   ; E9E2
    LDA #$00                    ; E9E4
    STA $08D0,X                 ; E9E6
    LDA #$00                    ; E9E9
    STA $08F0,X                 ; E9EB
LE9EE:
    LDA $04                     ; E9EE
    CLC                         ; E9F0
    ADC #$08                    ; E9F1
    STA $0A00,X                 ; E9F3
    LDA $05                     ; E9F6
    ADC #$00                    ; E9F8
    STA $0A10,X                 ; E9FA
    LDA #$40                    ; E9FD
    STA EVTConvert,X            ; E9FF
    RTS                         ; EA02
EVTRunFun:
    LDA $0A20,X                 ; EA03
    STA $04                     ; EA06
    LDA $0A30,X                 ; EA08
    STA $05                     ; EA0B
    JMP ($0004)                 ; EA0D
    .byte $60
ClearObject:
    LDA #$FF                    ; EA11
    STA EVTType,X               ; EA13
    LDA #$FF                    ; EA16
    STA $0BE0,X                 ; EA18
    LDA #$FF                    ; EA1B
    STA $08B0,X                 ; EA1D
    LDA #$00                    ; EA20
    STA $09D0,X                 ; EA22
    LDA #$00                    ; EA25
    STA $09E0,X                 ; EA27
    LDA #$00                    ; EA2A
    STA EVTSpeed,X              ; EA2C
    LDA #$00                    ; EA2F
    STA $0820,X                 ; EA31
    LDA #$00                    ; EA34
    STA $0A60,X                 ; EA36
    LDA #$00                    ; EA39
    STA $0A70,X                 ; EA3B
    LDA #$00                    ; EA3E
    STA $0A80,X                 ; EA40
    LDA #$00                    ; EA43
    STA $0A90,X                 ; EA45
    LDA #$00                    ; EA48
    STA EVTConvert,X            ; EA4A
    RTS                         ; EA4D
EVTActFun:
    LDA $0A00,X                 ; EA4E
    STA $04                     ; EA51
    LDA $0A10,X                 ; EA53
    STA $05                     ; EA56
    LDA $08F0,X                 ; EA58
    TAY                         ; EA5B
    LDA ($04),Y                 ; EA5C
    CMP $08B0,X                 ; EA5E
    BEQ LEA8A                   ; EA61
    LDA $0AC0,X                 ; EA63
    AND #$08                    ; EA66
    BEQ LEA71                   ; EA68
    LDA $08B0,X                 ; EA6A
    CMP #$FF                    ; EA6D
    BNE LEA85                   ; EA6F
LEA71:
    LDA NMIFlag                 ; EA71
    AND #$08                    ; EA73
    BNE LEA8A                   ; EA75
    LDA NMIFlag                 ; EA77
    ORA #$08                    ; EA79
    STA NMIFlag                 ; EA7B
    LDA $09D0,X                 ; EA7D
    ORA #$80                    ; EA80
    STA $09D0,X                 ; EA82
LEA85:
    LDA ($04),Y                 ; EA85
    STA $08B0,X                 ; EA87
LEA8A:
    LDA EVTConvert,X            ; EA8A
    AND #$10                    ; EA8D
    BNE LEAB1                   ; EA8F
    LDA $08D0,X                 ; EA91
    CLC                         ; EA94
    ADC #$01                    ; EA95
    CMP $08E0,X                 ; EA97
    BCC LEAAE                   ; EA9A
    LDA $08F0,X                 ; EA9C
    CLC                         ; EA9F
    ADC #$01                    ; EAA0
    CMP $0900,X                 ; EAA2
    BCC LEAA9                   ; EAA5
    LDA #$00                    ; EAA7
LEAA9:
    STA $08F0,X                 ; EAA9
    LDA #$00                    ; EAAC
LEAAE:
    STA $08D0,X                 ; EAAE
LEAB1:
    RTS                         ; EAB1
EVTPosiFun:
    LDA EVTConvert,X            ; EAB2
    AND #$20                    ; EAB5
    BNE LEAC8                   ; EAB7
    LDA EVTSpeed,X              ; EAB9
    AND #$7F                    ; EABC
    AND FrameCounter            ; EABE
    BNE LEAC8                   ; EAC0
    JSR MoveObjectY             ; EAC2
    JSR MoveObjectX             ; EAC5
LEAC8:
    RTS                         ; EAC8
MoveObjectY:
    LDA $08C0,X                 ; EAC9
    AND #$10                    ; EACC
    BNE LEB36                   ; EACE
    LDA $0B40,X                 ; EAD0
    CLC                         ; EAD3
    ADC $0910,X                 ; EAD4
    STA $0910,X                 ; EAD7
    LDA $0920,X                 ; EADA
    ADC $0B50,X                 ; EADD
    STA $0920,X                 ; EAE0
    LDA $0930,X                 ; EAE3
    ADC $0B60,X                 ; EAE6
    STA $0930,X                 ; EAE9
    LDA $0830,X                 ; EAEC
    CLC                         ; EAEF
    ADC $0910,X                 ; EAF0
    STA $0830,X                 ; EAF3
    LDA $0920,X                 ; EAF6
    ADC #$00                    ; EAF9
    STA $0AF0,X                 ; EAFB
    LDA $0930,X                 ; EAFE
    ADC #$00                    ; EB01
    STA $0B00,X                 ; EB03
    LDA $08C0,X                 ; EB06
    AND #$04                    ; EB09
    BEQ LEB22                   ; EB0B
    .byte $BD,$F0,$0A,$49,$FF,$18,$69,$01,$9D,$F0,$0A,$BD,$00,$0B,$49,$FF
    .byte $69,$00,$9D,$00,$0B
LEB22:
    LDA EVTYPosiL,X             ; EB22
    CLC                         ; EB25
    ADC $0AF0,X                 ; EB26
    STA EVTYPosiL,X             ; EB29
    LDA $0850,X                 ; EB2C
    ADC $0B00,X                 ; EB2F
    STA $0850,X                 ; EB32
    RTS                         ; EB35
LEB36:
    LDA $0830,X                 ; EB36
    CLC                         ; EB39
    ADC $0910,X                 ; EB3A
    STA $0830,X                 ; EB3D
    LDA $0920,X                 ; EB40
    ADC #$00                    ; EB43
    STA $0AF0,X                 ; EB45
    STA $0920,X                 ; EB48
    LDA $0930,X                 ; EB4B
    ADC #$00                    ; EB4E
    STA $0B00,X                 ; EB50
    STA $0930,X                 ; EB53
    LDA $08C0,X                 ; EB56
    AND #$04                    ; EB59
    BEQ LEB72                   ; EB5B
    LDA $0AF0,X                 ; EB5D
    EOR #$FF                    ; EB60
    CLC                         ; EB62
    ADC #$01                    ; EB63
    STA $0AF0,X                 ; EB65
    LDA $0B00,X                 ; EB68
    EOR #$FF                    ; EB6B
    ADC #$00                    ; EB6D
    STA $0B00,X                 ; EB6F
LEB72:
    LDA EVTYPosiL,X             ; EB72
    CLC                         ; EB75
    ADC $0AF0,X                 ; EB76
    STA EVTYPosiL,X             ; EB79
    LDA $0850,X                 ; EB7C
    ADC $0B00,X                 ; EB7F
    STA $0850,X                 ; EB82
    RTS                         ; EB85
MoveObjectX:
    LDA $08C0,X                 ; EB86
    AND #$08                    ; EB89
    BNE LEBF3                   ; EB8B
    LDA $0B70,X                 ; EB8D
    CLC                         ; EB90
    ADC $0940,X                 ; EB91
    STA $0940,X                 ; EB94
    LDA $0950,X                 ; EB97
    ADC $0B80,X                 ; EB9A
    STA $0950,X                 ; EB9D
    LDA $0960,X                 ; EBA0
    ADC $0B90,X                 ; EBA3
    STA $0960,X                 ; EBA6
    LDA $0860,X                 ; EBA9
    CLC                         ; EBAC
    ADC $0940,X                 ; EBAD
    STA $0860,X                 ; EBB0
    LDA $0950,X                 ; EBB3
    ADC #$00                    ; EBB6
    STA $0B20,X                 ; EBB8
    LDA $0960,X                 ; EBBB
    ADC #$00                    ; EBBE
    STA $0B30,X                 ; EBC0
    LDA $08C0,X                 ; EBC3
    AND #$02                    ; EBC6
    BEQ LEBDF                   ; EBC8
    .byte $BD,$20,$0B,$49,$FF,$18,$69,$01,$9D,$20,$0B,$BD,$30,$0B,$49,$FF
    .byte $69,$00,$9D,$30,$0B
LEBDF:
    LDA EVTXPosiL,X             ; EBDF
    CLC                         ; EBE2
    ADC $0B20,X                 ; EBE3
    STA EVTXPosiL,X             ; EBE6
    LDA $0880,X                 ; EBE9
    ADC $0B30,X                 ; EBEC
    STA $0880,X                 ; EBEF
    RTS                         ; EBF2
LEBF3:
    LDA $0860,X                 ; EBF3
    CLC                         ; EBF6
    ADC $0940,X                 ; EBF7
    STA $0860,X                 ; EBFA
    LDA $0950,X                 ; EBFD
    ADC #$00                    ; EC00
    STA $0B20,X                 ; EC02
    STA $0950,X                 ; EC05
    LDA $0960,X                 ; EC08
    ADC #$00                    ; EC0B
    STA $0B30,X                 ; EC0D
    STA $0960,X                 ; EC10
    LDA $08C0,X                 ; EC13
    AND #$02                    ; EC16
    BEQ LEC2F                   ; EC18
    LDA $0B20,X                 ; EC1A
    EOR #$FF                    ; EC1D
    CLC                         ; EC1F
    ADC #$01                    ; EC20
    STA $0B20,X                 ; EC22
    LDA $0B30,X                 ; EC25
    EOR #$FF                    ; EC28
    ADC #$00                    ; EC2A
    STA $0B30,X                 ; EC2C
LEC2F:
    LDA EVTXPosiL,X             ; EC2F
    CLC                         ; EC32
    ADC $0B20,X                 ; EC33
    STA EVTXPosiL,X             ; EC36
    LDA $0880,X                 ; EC39
    ADC $0B30,X                 ; EC3C
    STA $0880,X                 ; EC3F
    RTS                         ; EC42
    .byte $A9,$00,$9D,$40,$0B,$9D,$50,$0B,$9D,$60,$0B,$60,$A9,$00,$9D,$70
    .byte $0B,$9D,$80,$0B,$9D,$90,$0B,$60,$20,$43,$EC,$20,$43,$EC,$60,$A9
    .byte $00,$9D,$10,$09,$9D,$20,$09,$9D,$30,$09,$60,$A9,$00,$9D,$40,$09
    .byte $9D,$50,$09,$9D,$60,$09,$60,$20,$62,$EC,$20,$62,$EC,$60,$BD,$40
    .byte $08,$38,$FD,$F0,$0A,$9D,$40,$08,$60,$BD,$70,$08,$38,$FD,$20,$0B
    .byte $9D,$70,$08,$60,$20,$81,$EC,$20,$8C,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; EC9E
    STA $0930,X                 ; ECA0
    LDA ($04),Y                 ; ECA3
    STA $0910,X                 ; ECA5
    INY                         ; ECA8
    LDA ($04),Y                 ; ECA9
    STA $0920,X                 ; ECAB
    BPL LECB5                   ; ECAE
    LDA #$FF                    ; ECB0
    STA $0930,X                 ; ECB2
LECB5:
    INY                         ; ECB5
    LDA #$00                    ; ECB6
    STA $0960,X                 ; ECB8
    LDA ($04),Y                 ; ECBB
    STA $0940,X                 ; ECBD
    INY                         ; ECC0
    LDA ($04),Y                 ; ECC1
    STA $0950,X                 ; ECC3
    BPL LECCD                   ; ECC6
    .byte $A9,$FF,$9D,$60,$09
LECCD:
    INY                         ; ECCD
    RTS                         ; ECCE
ClearAllObjects:
    LDX #$00                    ; ECCF
LECD1:
    JSR ClearObject             ; ECD1
    INX                         ; ECD4
    CPX #$10                    ; ECD5
    BNE LECD1                   ; ECD7
    JSR ClrACTFun               ; ECD9
    LDX #$00                    ; ECDC
LECDE:
    LDA #$FF                    ; ECDE
    STA $0201,X                 ; ECE0
    TXA                         ; ECE3
    CLC                         ; ECE4
    ADC #$04                    ; ECE5
    TAX                         ; ECE7
    BNE LECDE                   ; ECE8
    RTS                         ; ECEA
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$69,$01,$85,$04,$A5,$05,$69,$C0,$85,$05,$A0,$00,$20,$9E,$EC
    .byte $60
SpawnObjectSlot0:
    LDA #$00                    ; ED0C
    STA $06                     ; ED0E
    LDA #$01                    ; ED10
    STA $07                     ; ED12
    JSR SpawnObject             ; ED14
    RTS                         ; ED17
LED18:
    LDA #$01                    ; ED18
    STA $06                     ; ED1A
    LDA #$04                    ; ED1C
    STA $07                     ; ED1E
    JSR SpawnObject             ; ED20
    RTS                         ; ED23
LED24:
    LDA #$04                    ; ED24
    STA $06                     ; ED26
    LDA #$05                    ; ED28
    STA $07                     ; ED2A
    JSR SpawnObject             ; ED2C
    RTS                         ; ED2F
    .byte $A9,$05,$85,$06,$A9,$0E,$85,$07,$20,$54,$ED,$60,$A9,$0E,$85,$06
    .byte $A9,$0F,$85,$07,$20,$54,$ED,$60,$A9,$0F,$85,$06,$A9,$10,$85,$07
    .byte $20,$54,$ED,$60
SpawnObject:
    STX $16                     ; ED54
    LDX $06                     ; ED56
LED58:
    LDA EVTType,X               ; ED58
    CMP #$FF                    ; ED5B
    BNE LED66                   ; ED5D
    JSR InitObject              ; ED5F
    LDX $16                     ; ED62
    SEC                         ; ED64
    RTS                         ; ED65
LED66:
    INX                         ; ED66
    CPX $07                     ; ED67
    BNE LED58                   ; ED69
    .byte $A6,$16,$18,$60
InitObject:
    LDY #$00                    ; ED6F
    LDA ($04),Y                 ; ED71
    STA EVTType,X               ; ED73
    INY                         ; ED76
    LDA ($04),Y                 ; ED77
    STA EVTAction,X             ; ED79
    INY                         ; ED7C
    LDA ($04),Y                 ; ED7D
    STA $0820,X                 ; ED7F
    INY                         ; ED82
    LDA ($04),Y                 ; ED83
    STA EVTAngle,X              ; ED85
    INY                         ; ED88
    LDA ($04),Y                 ; ED89
    STA EVTYPosiL,X             ; ED8B
    INY                         ; ED8E
    LDA ($04),Y                 ; ED8F
    STA $0850,X                 ; ED91
    INY                         ; ED94
    LDA ($04),Y                 ; ED95
    STA EVTXPosiL,X             ; ED97
    INY                         ; ED9A
    LDA ($04),Y                 ; ED9B
    STA $0880,X                 ; ED9D
    INY                         ; EDA0
    LDA ($04),Y                 ; EDA1
    STA $09D0,X                 ; EDA3
    INY                         ; EDA6
    LDA ($04),Y                 ; EDA7
    STA $08C0,X                 ; EDA9
    INY                         ; EDAC
    LDA ($04),Y                 ; EDAD
    STA $09B0,X                 ; EDAF
    INY                         ; EDB2
    LDA ($04),Y                 ; EDB3
    STA $09C0,X                 ; EDB5
    INY                         ; EDB8
    LDA ($04),Y                 ; EDB9
    STA EVTPROBank,X            ; EDBB
    INY                         ; EDBE
    LDA ($04),Y                 ; EDBF
    STA $0AB0,X                 ; EDC1
    INY                         ; EDC4
    LDA ($04),Y                 ; EDC5
    AND #$F0                    ; EDC7
    ASL A                       ; EDC9
    STA $0AC0,X                 ; EDCA
    LDA ($04),Y                 ; EDCD
    AND #$08                    ; EDCF
    ORA $0AC0,X                 ; EDD1
    ORA #$01                    ; EDD4
    STA $0AC0,X                 ; EDD6
    INY                         ; EDD9
    LDA ($04),Y                 ; EDDA
    STA $0AD0,X                 ; EDDC
    LDA $16                     ; EDDF
    STA EVTParent,X             ; EDE1
    LDA #$80                    ; EDE4
    STA EVTConvert,X            ; EDE6
    RTS                         ; EDE9
LEDEA:
    LDA $08F0,X                 ; EDEA
    CLC                         ; EDED
    ADC #$01                    ; EDEE
    CMP $0900,X                 ; EDF0
    BNE LEDFE                   ; EDF3
    LDA $08D0,X                 ; EDF5
    CLC                         ; EDF8
    ADC #$01                    ; EDF9
    CMP $08E0,X                 ; EDFB
LEDFE:
    RTS                         ; EDFE
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
LEE12:
    RTS                         ; EE12
    .incbin "baserom.bin", $27EE13, $0793   ; 0% read by CPU
DrawObjects:
    LDA NMIFlag                 ; F5A6
    ORA #$20                    ; F5A8
    STA NMIFlag                 ; F5AA
    LDX #$00                    ; F5AC
    STX $16                     ; F5AE
LF5B0:
    LDX $16                     ; F5B0
    LDA EVTConvert,X            ; F5B2
    AND #$C0                    ; F5B5
    BEQ LF60A                   ; F5B7
    LDA $08B0,X                 ; F5B9
    CMP #$FF                    ; F5BC
    BEQ LF60A                   ; F5BE
    LDA EVTSpeed,X              ; F5C0
    AND #$80                    ; F5C3
    BNE LF5E7                   ; F5C5
    LDA EVTYPosiL,X             ; F5C7
    SEC                         ; F5CA
    SBC $8C                     ; F5CB
    STA EVTDispY,X              ; F5CD
    LDA $0850,X                 ; F5D0
    SBC $8D                     ; F5D3
    BNE LF60A                   ; F5D5
    LDA EVTXPosiL,X             ; F5D7
    SEC                         ; F5DA
    SBC $8E                     ; F5DB
    STA EVTDispX,X              ; F5DD
    LDA $0880,X                 ; F5E0
    SBC $8F                     ; F5E3
    BNE LF60A                   ; F5E5
LF5E7:
    LDA EVTDispY,X              ; F5E7
    STA $0C06                   ; F5EA
    LDA EVTDispX,X              ; F5ED
    STA $0C08                   ; F5F0
    LDA $08C0,X                 ; F5F3
    STA $0C0B                   ; F5F6
    LDA $0AC0,X                 ; F5F9
    STA $0C10                   ; F5FC
    LDA $0AB0,X                 ; F5FF
    STA Addr8000Bank            ; F602
    JSR MapRom8000              ; F604
    JSR DrawObject              ; F607
LF60A:
    LDX $16                     ; F60A
    INX                         ; F60C
    STX $16                     ; F60D
    CPX #$10                    ; F60F
    BNE LF5B0                   ; F611
    LDA NMIFlag                 ; F613
    AND #$DF                    ; F615
    STA NMIFlag                 ; F617
    RTS                         ; F619
DrawObject:
    LDA $08B0,X                 ; F61A
    ASL A                       ; F61D
    TAY                         ; F61E
    LDA $9800,Y                 ; F61F
    STA $04                     ; F622
    LDA $9801,Y                 ; F624
    STA $05                     ; F627
    BCC LF635                   ; F629
    .byte $B9,$00,$99,$85,$04,$B9,$01,$99,$85,$05
LF635:
    LDA $09D0,X                 ; F635
    AND #$80                    ; F638
    BEQ LF64D                   ; F63A
    JSR SetObjectChrBanks       ; F63C
    JSR SetObjectPalettes       ; F63F
    JSR SetObjectHitbox         ; F642
    LDA $09D0,X                 ; F645
    AND #$7F                    ; F648
    STA $09D0,X                 ; F64A
LF64D:
    JSR DrawObjectSprites       ; F64D
    RTS                         ; F650
SetObjectHitbox:
    LDY #$0A                    ; F651
    LDA ($04),Y                 ; F653
    STA $0A60,X                 ; F655
    INY                         ; F658
    LDA ($04),Y                 ; F659
    STA $0A70,X                 ; F65B
    INY                         ; F65E
    LDA ($04),Y                 ; F65F
    STA $0A80,X                 ; F661
    INY                         ; F664
    LDA ($04),Y                 ; F665
    STA $0A90,X                 ; F667
    INY                         ; F66A
    LDA ($04),Y                 ; F66B
    STA $0BA0,X                 ; F66D
    INY                         ; F670
    LDA ($04),Y                 ; F671
    STA $0BB0,X                 ; F673
    INY                         ; F676
    LDA ($04),Y                 ; F677
    STA $0BC0,X                 ; F679
    INY                         ; F67C
    LDA ($04),Y                 ; F67D
    STA $0BD0,X                 ; F67F
    RTS                         ; F682
SetObjectChrBanks:
    LDY #$00                    ; F683
    LDA ($04),Y                 ; F685
    STA $00                     ; F687
    INY                         ; F689
    LDA ($04),Y                 ; F68A
    STA $01                     ; F68C
SetSpriteChrBanks:
    LSR $01                     ; F68E
    ROR $00                     ; F690
    LSR $01                     ; F692
    ROR $00                     ; F694
    LSR $01                     ; F696
    ROR $00                     ; F698
    LSR $01                     ; F69A
    ROR $00                     ; F69C
    LSR $01                     ; F69E
    ROR $00                     ; F6A0
    LSR $01                     ; F6A2
    ROR $00                     ; F6A4
    LDA Reg2010_Shadow          ; F6A6
    AND #$08                    ; F6A8
    BEQ LF6B7                   ; F6AA
    .byte $A5,$48,$0A,$18,$69,$02,$18,$65,$00,$85,$00
LF6B7:
    LDA Reg2010_Shadow          ; F6B7
    AND #$08                    ; F6B9
    BNE LF6CB                   ; F6BB
    LDA LaunchChrBase           ; F6BD
    ASL A                       ; F6BF
    CLC                         ; F6C0
    ADC #$02                    ; F6C1
    ASL A                       ; F6C3
    ASL A                       ; F6C4
    ASL A                       ; F6C5
    CLC                         ; F6C6
    ADC $00                     ; F6C7
    STA $00                     ; F6C9
LF6CB:
    LDA $0C10                   ; F6CB
    AND #$07                    ; F6CE
    STA $01                     ; F6D0
    LDA $0C10                   ; F6D2
    AND #$F0                    ; F6D5
    LSR A                       ; F6D7
    LSR A                       ; F6D8
    LSR A                       ; F6D9
    LSR A                       ; F6DA
    LSR A                       ; F6DB
    LSR A                       ; F6DC
    TAY                         ; F6DD
LF6DE:
    LDA $00                     ; F6DE
    STA a:ChrBank1000,Y         ; F6E0
    INY                         ; F6E3
    TYA                         ; F6E4
    AND #$03                    ; F6E5
    TAY                         ; F6E7
    INC $00                     ; F6E8
    DEC $01                     ; F6EA
    BNE LF6DE                   ; F6EC
    RTS                         ; F6EE
SetObjectPalettes:
    LDX #$00                    ; F6EF
    LDY #$02                    ; F6F1
    STY $03                     ; F6F3
SetObjectPalettesNext:
    LDY $03                     ; F6F5
    LDA ($04),Y                 ; F6F7
    STA $00                     ; F6F9
    INY                         ; F6FB
    LDA ($04),Y                 ; F6FC
    STA $01                     ; F6FE
    INY                         ; F700
    STY $03                     ; F701
    LDA $00                     ; F703
    ORA $01                     ; F705
    BNE LF70C                   ; F707
    JMP LF79B                   ; F709
LF70C:
    LDA $03                     ; F70C
    SEC                         ; F70E
    SBC #$04                    ; F70F
    ASL A                       ; F711
    CLC                         ; F712
    ADC #$10                    ; F713
    TAX                         ; F715
    LDY #$00                    ; F716
    INY                         ; F718
    INX                         ; F719
    LDA ($00),Y                 ; F71A
    INY                         ; F71C
    STA PaletteBuffer,X         ; F71D
    INX                         ; F720
    LDA ($00),Y                 ; F721
    INY                         ; F723
    STA PaletteBuffer,X         ; F724
    INX                         ; F727
    LDA ($00),Y                 ; F728
    INY                         ; F72A
    STA PaletteBuffer,X         ; F72B
    INX                         ; F72E
    TXA                         ; F72F
    SEC                         ; F730
    SBC #$04                    ; F731
    CLC                         ; F733
    ADC #$20                    ; F734
    TAX                         ; F736
    LDA ($00),Y                 ; F737
    INY                         ; F739
    STA PaletteBuffer,X         ; F73A
    INX                         ; F73D
    LDA ($00),Y                 ; F73E
    INY                         ; F740
    STA PaletteBuffer,X         ; F741
    INX                         ; F744
    LDA ($00),Y                 ; F745
    INY                         ; F747
    STA PaletteBuffer,X         ; F748
    INX                         ; F74B
    LDA ($00),Y                 ; F74C
    INY                         ; F74E
    STA PaletteBuffer,X         ; F74F
    INX                         ; F752
    TXA                         ; F753
    SEC                         ; F754
    SBC #$04                    ; F755
    CLC                         ; F757
    ADC #$20                    ; F758
    TAX                         ; F75A
    LDA ($00),Y                 ; F75B
    INY                         ; F75D
    STA PaletteBuffer,X         ; F75E
    INX                         ; F761
    LDA ($00),Y                 ; F762
    INY                         ; F764
    STA PaletteBuffer,X         ; F765
    INX                         ; F768
    LDA ($00),Y                 ; F769
    INY                         ; F76B
    STA PaletteBuffer,X         ; F76C
    INX                         ; F76F
    LDA ($00),Y                 ; F770
    INY                         ; F772
    STA PaletteBuffer,X         ; F773
    INX                         ; F776
    TXA                         ; F777
    SEC                         ; F778
    SBC #$04                    ; F779
    CLC                         ; F77B
    ADC #$20                    ; F77C
    TAX                         ; F77E
    LDA ($00),Y                 ; F77F
    INY                         ; F781
    STA PaletteBuffer,X         ; F782
    INX                         ; F785
    LDA ($00),Y                 ; F786
    INY                         ; F788
    STA PaletteBuffer,X         ; F789
    INX                         ; F78C
    LDA ($00),Y                 ; F78D
    INY                         ; F78F
    STA PaletteBuffer,X         ; F790
    INX                         ; F793
    LDA ($00),Y                 ; F794
    INY                         ; F796
    STA PaletteBuffer,X         ; F797
    INX                         ; F79A
LF79B:
    LDY $03                     ; F79B
    CPY #$0A                    ; F79D
    BEQ LF7A4                   ; F79F
    JMP SetObjectPalettesNext   ; F7A1
LF7A4:
    LDX $16                     ; F7A4
    RTS                         ; F7A6
DrawObjectSprites:
    LDY #$13                    ; F7A7
    LDA ($04),Y                 ; F7A9
    STA $06                     ; F7AB
    INY                         ; F7AD
LF7AE:
    LDX $38                     ; F7AE
    LDA ($04),Y                 ; F7B0
    CLC                         ; F7B2
    ADC $0C06                   ; F7B3
    STA OAMBuffer,X             ; F7B6
    INY                         ; F7B9
    LDA ($04),Y                 ; F7BA
    CLC                         ; F7BC
    ADC $0C08                   ; F7BD
    STA $0203,X                 ; F7C0
    INY                         ; F7C3
    LDA $0C10                   ; F7C4
    AND #$F0                    ; F7C7
    CLC                         ; F7C9
    ADC ($04),Y                 ; F7CA
    STA $0201,X                 ; F7CC
    INY                         ; F7CF
    LDA $0C0B                   ; F7D0
    AND #$21                    ; F7D3
    EOR ($04),Y                 ; F7D5
    STA $0202,X                 ; F7D7
    INY                         ; F7DA
    LDA $0C08                   ; F7DB
    SEC                         ; F7DE
    SBC $0203,X                 ; F7DF
    BCS LF7E6                   ; F7E2
    EOR #$FF                    ; F7E4
LF7E6:
    CMP #$80                    ; F7E6
    BCC LF7EF                   ; F7E8
    LDA #$F4                    ; F7EA
    STA OAMBuffer,X             ; F7EC
LF7EF:
    LDA $38                     ; F7EF
    CLC                         ; F7F1
    ADC #$C4                    ; F7F2
    STA $38                     ; F7F4
    DEC $06                     ; F7F6
    BNE LF7AE                   ; F7F8
    RTS                         ; F7FA
ClrACTFun:
    LDA #$F8                    ; F7FB
    STA OAMBuffer               ; F7FD
    STA $0204                   ; F800
    STA $0208                   ; F803
    STA $020C                   ; F806
    STA $0210                   ; F809
    STA $0214                   ; F80C
    STA $0218                   ; F80F
    STA $021C                   ; F812
    STA $0220                   ; F815
    STA $0224                   ; F818
    STA $0228                   ; F81B
    STA $022C                   ; F81E
    STA $0230                   ; F821
    STA $0234                   ; F824
    STA $0238                   ; F827
    STA $023C                   ; F82A
    STA $0240                   ; F82D
    STA $0244                   ; F830
    STA $0248                   ; F833
    STA $024C                   ; F836
    STA $0250                   ; F839
    STA $0254                   ; F83C
    STA $0258                   ; F83F
    STA $025C                   ; F842
    STA $0260                   ; F845
    STA $0264                   ; F848
    STA $0268                   ; F84B
    STA $026C                   ; F84E
    STA $0270                   ; F851
    STA $0274                   ; F854
    STA $0278                   ; F857
    STA $027C                   ; F85A
    STA $0280                   ; F85D
    STA $0284                   ; F860
    STA $0288                   ; F863
    STA $028C                   ; F866
    STA $0290                   ; F869
    STA $0294                   ; F86C
    STA $0298                   ; F86F
    STA $029C                   ; F872
    STA $02A0                   ; F875
    STA $02A4                   ; F878
    STA $02A8                   ; F87B
    STA $02AC                   ; F87E
    STA $02B0                   ; F881
    STA $02B4                   ; F884
    STA $02B8                   ; F887
    STA $02BC                   ; F88A
    STA $02C0                   ; F88D
    STA $02C4                   ; F890
    STA $02C8                   ; F893
    STA $02CC                   ; F896
    STA $02D0                   ; F899
    STA $02D4                   ; F89C
    STA $02D8                   ; F89F
    STA $02DC                   ; F8A2
    STA $02E0                   ; F8A5
    STA $02E4                   ; F8A8
    STA $02E8                   ; F8AB
    STA $02EC                   ; F8AE
    STA $02F0                   ; F8B1
    STA $02F4                   ; F8B4
    STA $02F8                   ; F8B7
    STA $02FC                   ; F8BA
    LDA $38                     ; F8BD
    CLC                         ; F8BF
    ADC #$4C                    ; F8C0
    STA $38                     ; F8C2
    RTS                         ; F8C4
DrawSpriteByIndex:
    ASL A                       ; F8C5
    TAY                         ; F8C6
    LDA $9800,Y                 ; F8C7
    STA $04                     ; F8CA
    LDA $9801,Y                 ; F8CC
    STA $05                     ; F8CF
    BCC LF8DD                   ; F8D1
    .byte $B9,$00,$99,$85,$04,$B9,$01,$99,$85,$05
LF8DD:
    JSR DrawObjectSprites       ; F8DD
    RTS                         ; F8E0
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; F8E1
    JSR LoadPaletteBlock1       ; F8E4
    JSR LoadPaletteBlock2       ; F8E7
    JSR LoadPaletteBlock3       ; F8EA
    RTS                         ; F8ED
LoadPaletteBlock0:
    LDY #$00                    ; F8EE
    LDX #$00                    ; F8F0
    JSR CopyPaletteBlock        ; F8F2
    RTS                         ; F8F5
LoadPaletteBlock1:
    LDY #$10                    ; F8F6
    LDX #$04                    ; F8F8
    JSR CopyPaletteBlock        ; F8FA
    RTS                         ; F8FD
LoadPaletteBlock2:
    LDY #$20                    ; F8FE
    LDX #$08                    ; F900
    JSR CopyPaletteBlock        ; F902
    RTS                         ; F905
LoadPaletteBlock3:
    LDY #$30                    ; F906
    LDX #$0C                    ; F908
    JSR CopyPaletteBlock        ; F90A
    RTS                         ; F90D
CopyPaletteBlock:
    LDA ($04),Y                 ; F90E
    STA $0410,X                 ; F910
    INY                         ; F913
    LDA ($04),Y                 ; F914
    STA $0411,X                 ; F916
    INY                         ; F919
    LDA ($04),Y                 ; F91A
    STA $0412,X                 ; F91C
    INY                         ; F91F
    LDA ($04),Y                 ; F920
    STA $0413,X                 ; F922
    INY                         ; F925
    LDA ($04),Y                 ; F926
    STA $0430,X                 ; F928
    INY                         ; F92B
    LDA ($04),Y                 ; F92C
    STA $0431,X                 ; F92E
    INY                         ; F931
    LDA ($04),Y                 ; F932
    STA $0432,X                 ; F934
    INY                         ; F937
    LDA ($04),Y                 ; F938
    STA $0433,X                 ; F93A
    INY                         ; F93D
    LDA ($04),Y                 ; F93E
    STA $0450,X                 ; F940
    INY                         ; F943
    LDA ($04),Y                 ; F944
    STA $0451,X                 ; F946
    INY                         ; F949
    LDA ($04),Y                 ; F94A
    STA $0452,X                 ; F94C
    INY                         ; F94F
    LDA ($04),Y                 ; F950
    STA $0453,X                 ; F952
    INY                         ; F955
    LDA ($04),Y                 ; F956
    STA $0470,X                 ; F958
    INY                         ; F95B
    LDA ($04),Y                 ; F95C
    STA $0471,X                 ; F95E
    INY                         ; F961
    LDA ($04),Y                 ; F962
    STA $0472,X                 ; F964
    INY                         ; F967
    LDA ($04),Y                 ; F968
    STA $0473,X                 ; F96A
    LDA PaletteBuffer,X         ; F96D
    STA $0410,X                 ; F970
    RTS                         ; F973
ProMain:
    CLD                         ; F974
    SEI                         ; F975
    LDX #$FF                    ; F976
    TXS                         ; F978
    LDA #$00                    ; F979
    STA PPUCTRL                 ; F97B
    STA PPUMASK                 ; F97E
    STA PPUSCROLL               ; F981
    STA PPUSCROLL               ; F984
    STA VT_TIMER_IRQOFF         ; F987
    LDX #$02                    ; F98A
LF98C:
    BIT PPUSTATUS               ; F98C
    BPL LF98C                   ; F98F
LF991:
    BIT PPUSTATUS               ; F991
    BMI LF991                   ; F994
    DEX                         ; F996
    BNE LF98C                   ; F997
    LDA #$C0                    ; F999
    STA JOY2                    ; F99B
    LDX #$00                    ; F99E
    LDA #$3F                    ; F9A0
    STA PPUADDR                 ; F9A2
    LDA #$00                    ; F9A5
    STA PPUADDR                 ; F9A7
LF9AA:
    LDA #$3F                    ; F9AA
    STA PPUDATA                 ; F9AC
    DEX                         ; F9AF
    BNE LF9AA                   ; F9B0
    LDA #$20                    ; F9B2
    STA PPUADDR                 ; F9B4
    LDA #$00                    ; F9B7
    STA PPUADDR                 ; F9B9
    LDX #$00                    ; F9BC
    LDY #$00                    ; F9BE
LF9C0:
    LDA #$00                    ; F9C0
    STA PPUDATA                 ; F9C2
    INY                         ; F9C5
    BNE LF9C0                   ; F9C6
    INX                         ; F9C8
    CPX #$10                    ; F9C9
    BNE LF9C0                   ; F9CB
    LDA #$00                    ; F9CD
    LDX #$00                    ; F9CF
LF9D1:
    STA $00,X                   ; F9D1
    STA OAMBuffer,X             ; F9D3
    STA VramQueue,X             ; F9D6
    STA PaletteBuffer,X         ; F9D9
    STA $0500,X                 ; F9DC
    STA $0600,X                 ; F9DF
    STA $0700,X                 ; F9E2
    INX                         ; F9E5
    BNE LF9D1                   ; F9E6
    LDA $01FD                   ; F9E8
    STA Reg2018_Shadow          ; F9EB
    LDA $01FE                   ; F9ED
    STA LaunchChrBase           ; F9F0
    LDA $01FF                   ; F9F2
    STA LaunchSubGame           ; F9F5
    LDA #$00                    ; F9F7
    STA SND_CHN                 ; F9F9
    LDA #$27                    ; F9FC
    STA NMIFunPtr               ; F9FE
    LDA #$FB                    ; FA00
    STA $3D                     ; FA02
    LDA #$B4                    ; FA04
    STA IRQFunPtr               ; FA06
    LDA #$FB                    ; FA08
    STA $3B                     ; FA0A
    LDA #$00                    ; FA0C
    STA IRQEnable               ; FA0E
    LDA #$FF                    ; FA10
    STA PortC000Val             ; FA12
    LDA #$80                    ; FA14
    STA PPUCTRL                 ; FA16
    LDA #$1E                    ; FA19
    STA PPUMASK                 ; FA1B
    CLI                         ; FA1E
PM_L0:
    LDA NMIFlag                 ; FA1F
    ORA #$80                    ; FA21
    STA NMIFlag                 ; FA23
    JSR ClrACTFun               ; FA25
    JSR BiosKeyFun              ; FA28
    JSR AllEVTCVTFun            ; FA2B
    JSR AllEVTPosiFun           ; FA2E
    JSR LD51D                   ; FA31
    JSR RunStateMachine         ; FA34
    JSR LD7D4                   ; FA37
    JSR LD806                   ; FA3A
    JSR LD86A                   ; FA3D
    JSR PlayerRunFun            ; FA40
    JSR LCFB6                   ; FA43
    JSR AllEVTRunFunFrom1       ; FA46
    JSR AllEVTActFunBanked      ; FA49
    JSR ClearHitFlags           ; FA4C
    JSR DrawObjects             ; FA4F
    LDA NMIFlag                 ; FA52
    AND #$7F                    ; FA54
    STA NMIFlag                 ; FA56
    JSR WaitNMI                 ; FA58
    JMP PM_L0                   ; FA5B
AllEVTCVTFun:
    LDX #$00                    ; FA5E
LFA60:
    LDA EVTConvert,X            ; FA60
    AND #$80                    ; FA63
    BEQ LFA72                   ; FA65
    LDA EVTPROBank,X            ; FA67
    STA AddrA000Bank            ; FA6A
    JSR MapRomA000              ; FA6C
    JSR EVTCVTFun               ; FA6F
LFA72:
    INX                         ; FA72
    CPX #$10                    ; FA73
    BNE LFA60                   ; FA75
    RTS                         ; FA77
AllEVTPosiFun:
    LDX #$00                    ; FA78
LFA7A:
    LDA EVTConvert,X            ; FA7A
    AND #$40                    ; FA7D
    BEQ LFA84                   ; FA7F
    JSR EVTPosiFun              ; FA81
LFA84:
    INX                         ; FA84
    CPX #$10                    ; FA85
    BNE LFA7A                   ; FA87
    RTS                         ; FA89
PlayerRunFun:
    LDX #$00                    ; FA8A
LFA8C:
    LDA EVTConvert,X            ; FA8C
    AND #$40                    ; FA8F
    BEQ LFA9E                   ; FA91
    LDA EVTPROBank,X            ; FA93
    STA AddrA000Bank            ; FA96
    JSR MapRomA000              ; FA98
    JSR EVTRunFun               ; FA9B
LFA9E:
    INX                         ; FA9E
    CPX #$01                    ; FA9F
    BNE LFA8C                   ; FAA1
    RTS                         ; FAA3
AllEVTRunFunFrom1:
    LDX #$01                    ; FAA4
LFAA6:
    LDA EVTConvert,X            ; FAA6
    AND #$40                    ; FAA9
    BEQ LFAB8                   ; FAAB
    LDA EVTPROBank,X            ; FAAD
    STA AddrA000Bank            ; FAB0
    JSR MapRomA000              ; FAB2
    JSR EVTRunFun               ; FAB5
LFAB8:
    INX                         ; FAB8
    CPX #$10                    ; FAB9
    BNE LFAA6                   ; FABB
    RTS                         ; FABD
AllEVTActFunBanked:
    LDA NMIFlag                 ; FABE
    AND #$F7                    ; FAC0
    STA NMIFlag                 ; FAC2
    LDX #$00                    ; FAC4
LFAC6:
    LDA EVTConvert,X            ; FAC6
    AND #$40                    ; FAC9
    BEQ LFAD8                   ; FACB
    LDA EVTPROBank,X            ; FACD
    STA AddrA000Bank            ; FAD0
    JSR MapRomA000              ; FAD2
    JSR EVTActFun               ; FAD5
LFAD8:
    INX                         ; FAD8
    CPX #$10                    ; FAD9
    BNE LFAC6                   ; FADB
    RTS                         ; FADD
    .byte $A2,$00,$BD,$70,$09,$29,$40,$F0,$13,$BD,$90,$09,$29,$80,$D0,$0C
    .byte $BD,$40,$08,$9D,$90,$08,$BD,$70,$08,$9D,$A0,$08,$E8,$E0,$10,$D0
    .byte $E1,$60
NMI:
    PHP                         ; FB00
    PHA                         ; FB01
    TXA                         ; FB02
    PHA                         ; FB03
    TYA                         ; FB04
    PHA                         ; FB05
    JSR JmpNMIFunPtr            ; FB06
    LDA Addr8000Bank            ; FB09
    PHA                         ; FB0B
    LDA #$0A                    ; FB0C
    STA Addr8000Bank            ; FB0E
    JSR MapRom8000              ; FB10
    JSR $8CB6                   ; FB13
    PLA                         ; FB16
    STA Addr8000Bank            ; FB17
    JSR MapRom8000              ; FB19
    PLA                         ; FB1C
    TAY                         ; FB1D
    PLA                         ; FB1E
    TAX                         ; FB1F
    PLA                         ; FB20
    PLP                         ; FB21
    RTI                         ; FB22
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FB23
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FB27
    LDA #$00                    ; FB2A
    STA $29                     ; FB2C
    STA $2A                     ; FB2E
    STA $2B                     ; FB30
    JSR LE3E8                   ; FB32
    LDA PPUCTRL_Shadow          ; FB35
    AND #$7F                    ; FB37
    STA PPUCTRL                 ; FB39
    LDA PPUMASK_Shadow          ; FB3C
    AND #$E7                    ; FB3E
    STA PPUMASK                 ; FB40
    LDA NMIFlag                 ; FB43
    AND #$80                    ; FB45
    BNE LFB7A                   ; FB47
    LDA FrameCounter            ; FB49
    CLC                         ; FB4B
    ADC #$01                    ; FB4C
    STA FrameCounter            ; FB4E
    LDA $27                     ; FB50
    ADC #$00                    ; FB52
    STA $27                     ; FB54
    LDA $28                     ; FB56
    ADC #$00                    ; FB58
    STA $28                     ; FB5A
    JSR WriteChrBanks           ; FB5C
    JSR NmiVramBurst            ; FB5F
    JSR LE2C6                   ; FB62
    JSR LE0FD                   ; FB65
    JSR UploadPalette           ; FB68
    LDA #$00                    ; FB6B
    STA VT_DMACTRL              ; FB6D
    LDA #$00                    ; FB70
    STA OAMADDR                 ; FB72
    LDA #$02                    ; FB75
    STA OAMDMA                  ; FB77
LFB7A:
    LDA ScrollX                 ; FB7A
    STA PPUSCROLL               ; FB7C
    LDA ScrollY                 ; FB7F
    STA PPUSCROLL               ; FB81
    LDA Reg4106_Shadow          ; FB84
    STA VT_4106                 ; FB86
    LDA Reg2010_Shadow          ; FB89
    STA VT_GFXCTRL1             ; FB8B
    LDA Reg2018_Shadow          ; FB8E
    STA VT_CHR_VA18             ; FB90
    LDA PPUCTRL_Shadow          ; FB93
    ORA #$80                    ; FB95
    STA PPUCTRL                 ; FB97
    LDA PPUMASK_Shadow          ; FB9A
    STA PPUMASK                 ; FB9C
    RTS                         ; FB9F
IRQ:
    PHP                         ; FBA0
    PHA                         ; FBA1
    TXA                         ; FBA2
    PHA                         ; FBA3
    TYA                         ; FBA4
    PHA                         ; FBA5
    JSR JmpIRQFunPtr            ; FBA6
    PLA                         ; FBA9
    TAY                         ; FBAA
    PLA                         ; FBAB
    TAX                         ; FBAC
    PLA                         ; FBAD
    PLP                         ; FBAE
    RTI                         ; FBAF
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FBB0
    .byte $60
    LDY #$0A                    ; FBB4
LFBB6:
    DEY                         ; FBB6
    BNE LFBB6                   ; FBB7
    LDA #$00                    ; FBB9
    STA VT_TIMER_IRQOFF         ; FBBB
    LDA $1C                     ; FBBE
    STA PPUADDR                 ; FBC0
    LDA $1D                     ; FBC3
    STA PPUADDR                 ; FBC5
    LDA $22                     ; FBC8
    STA PPUSCROLL               ; FBCA
    LDA $23                     ; FBCD
    STA PPUSCROLL               ; FBCF
    LDA $20                     ; FBD2
    STA PPUCTRL                 ; FBD4
    LDA $21                     ; FBD7
    STA PPUMASK                 ; FBD9
    RTS                         ; FBDC
    .incbin "baserom.bin", $27FBDD, $0423   ; 0% read by CPU
