; Chuck Holes -- bank $147, file $28E000-$28FFFF, CPU $E000-$FFFF
; code 2827 bytes, CPU data 39, graphics 0, untouched 5559
.segment "BANK_147"

    .byte $0E,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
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
    .byte $8D,$06,$20,$A9,$01,$8D,$34,$40,$A9,$04,$8D,$14,$40,$A9,$3F,$8D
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
    .incbin "baserom.bin", $28E3FA, $04ED   ; 0% read by CPU
LE8E7:
    LDA $3F                     ; E8E7
    BEQ LE8F0                   ; E8E9
    .byte $C9,$FF,$D0,$0F,$60
LE8F0:
    LDA PadPressed              ; E8F0
    AND #$10                    ; E8F2
    BEQ LE920                   ; E8F4
    .byte $20,$20,$A5,$A9,$FF,$85,$3F,$60,$A5,$3E,$09,$80,$85,$3E,$20,$F4
    .byte $F7,$20,$B7,$E1,$20,$9F,$F5,$A5,$3E,$29,$7F,$85,$3E,$20,$94,$E0
    .byte $A5,$34,$29,$10,$F0,$E2,$A9,$00,$85,$3F
LE920:
    RTS                         ; E920
    .byte $A5,$18,$29,$7F,$8D,$00,$20,$20,$D0,$E3,$20,$9B,$E0,$20,$B1,$E0
    .byte $20,$A6,$E0,$A5,$18,$8D,$00,$20,$60
LE93A:
    RTS                         ; E93A
EVTCVTFun:
    LDA $0A56,X                 ; E93B
    AND #$80                    ; E93E
    BEQ LE93A                   ; E940
    LDA $0800,X                 ; E942
    ASL A                       ; E945
    TAY                         ; E946
    LDA $A001,Y                 ; E947
    STA $02                     ; E94A
    LDA $A002,Y                 ; E94C
    STA $03                     ; E94F
    BCC LE95D                   ; E951
    .byte $B9,$01,$A1,$85,$02,$B9,$02,$A1,$85,$03
LE95D:
    LDA $0834,X                 ; E95D
    AND #$F0                    ; E960
    LSR A                       ; E962
    LSR A                       ; E963
    LSR A                       ; E964
    CLC                         ; E965
    ADC $02                     ; E966
    STA $02                     ; E968
    LDA $03                     ; E96A
    ADC #$00                    ; E96C
    STA $03                     ; E96E
    LDY #$00                    ; E970
    LDA ($02),Y                 ; E972
    STA $04                     ; E974
    INY                         ; E976
    LDA ($02),Y                 ; E977
    STA $05                     ; E979
    LDA $0834,X                 ; E97B
    AND #$0F                    ; E97E
    ASL A                       ; E980
    TAY                         ; E981
    LDA ($04),Y                 ; E982
    STA $02                     ; E984
    INY                         ; E986
    LDA ($04),Y                 ; E987
    STA $03                     ; E989
    LDA $081A,X                 ; E98B
    ASL A                       ; E98E
    TAY                         ; E98F
    BCC LE999                   ; E990
    .byte $A5,$03,$18,$69,$01,$85,$03
LE999:
    LDA ($02),Y                 ; E999
    STA $04                     ; E99B
    INY                         ; E99D
    LDA ($02),Y                 ; E99E
    STA $05                     ; E9A0
    LDY #$00                    ; E9A2
    LDA ($04),Y                 ; E9A4
    STA $0B74,X                 ; E9A6
    INY                         ; E9A9
    LDA ($04),Y                 ; E9AA
    STA $0B8E,X                 ; E9AC
    INY                         ; E9AF
    LDA ($04),Y                 ; E9B0
    STA $096C,X                 ; E9B2
    INY                         ; E9B5
    LDA ($04),Y                 ; E9B6
    STA EVTAngle,X              ; E9B8
    INY                         ; E9BB
    LDA $0A56,X                 ; E9BC
    AND #$20                    ; E9BF
    BNE LE9DA                   ; E9C1
    LDA #$00                    ; E9C3
    STA $0D48,X                 ; E9C5
    STA $0D62,X                 ; E9C8
    STA $0D7C,X                 ; E9CB
    STA $0D96,X                 ; E9CE
    STA $0DB0,X                 ; E9D1
    STA $0DCA,X                 ; E9D4
    JSR LEC9B                   ; E9D7
LE9DA:
    LDA $0A56,X                 ; E9DA
    AND #$10                    ; E9DD
    BNE LE9EB                   ; E9DF
    LDA #$00                    ; E9E1
    STA $0952,X                 ; E9E3
    LDA #$00                    ; E9E6
    STA $0986,X                 ; E9E8
LE9EB:
    LDA $04                     ; E9EB
    CLC                         ; E9ED
    ADC #$08                    ; E9EE
    STA $0B40,X                 ; E9F0
    LDA $05                     ; E9F3
    ADC #$00                    ; E9F5
    STA $0B5A,X                 ; E9F7
    LDA #$40                    ; E9FA
    STA $0A56,X                 ; E9FC
    RTS                         ; E9FF
LEA00:
    LDA $0B74,X                 ; EA00
    STA $04                     ; EA03
    LDA $0B8E,X                 ; EA05
    STA $05                     ; EA08
    JMP ($0004)                 ; EA0A
    .byte $60
ClearObject:
    LDA #$FF                    ; EA0E
    STA $0800,X                 ; EA10
    LDA #$FF                    ; EA13
    STA $0E4C,X                 ; EA15
    LDA #$FF                    ; EA18
    STA $091E,X                 ; EA1A
    LDA #$00                    ; EA1D
    STA $0AF2,X                 ; EA1F
    LDA #$00                    ; EA22
    STA $0B0C,X                 ; EA24
    LDA #$00                    ; EA27
    STA $0A8A,X                 ; EA29
    LDA #$00                    ; EA2C
    STA $0834,X                 ; EA2E
    LDA #$00                    ; EA31
    STA $0BDC,X                 ; EA33
    LDA #$00                    ; EA36
    STA $0BF6,X                 ; EA38
    LDA #$00                    ; EA3B
    STA $0C10,X                 ; EA3D
    LDA #$00                    ; EA40
    STA $0C2A,X                 ; EA42
    LDA #$00                    ; EA45
    STA $0A56,X                 ; EA47
    RTS                         ; EA4A
EVTActFun:
    LDA $0B40,X                 ; EA4B
    STA $04                     ; EA4E
    LDA $0B5A,X                 ; EA50
    STA $05                     ; EA53
    LDA $0986,X                 ; EA55
    TAY                         ; EA58
    LDA ($04),Y                 ; EA59
    CMP $091E,X                 ; EA5B
    BEQ LEA87                   ; EA5E
    LDA $0C78,X                 ; EA60
    AND #$08                    ; EA63
    BEQ LEA6E                   ; EA65
    LDA $091E,X                 ; EA67
    CMP #$FF                    ; EA6A
    BNE LEA82                   ; EA6C
LEA6E:
    LDA NMIFlag                 ; EA6E
    AND #$08                    ; EA70
    BNE LEA87                   ; EA72
    LDA NMIFlag                 ; EA74
    ORA #$08                    ; EA76
    STA NMIFlag                 ; EA78
    LDA $0AF2,X                 ; EA7A
    ORA #$80                    ; EA7D
    STA $0AF2,X                 ; EA7F
LEA82:
    LDA ($04),Y                 ; EA82
    STA $091E,X                 ; EA84
LEA87:
    LDA $0A56,X                 ; EA87
    AND #$10                    ; EA8A
    BNE LEAAE                   ; EA8C
    LDA $0952,X                 ; EA8E
    CLC                         ; EA91
    ADC #$01                    ; EA92
    CMP $096C,X                 ; EA94
    BCC LEAAB                   ; EA97
    LDA $0986,X                 ; EA99
    CLC                         ; EA9C
    ADC #$01                    ; EA9D
    CMP EVTAngle,X              ; EA9F
    BCC LEAA6                   ; EAA2
    LDA #$00                    ; EAA4
LEAA6:
    STA $0986,X                 ; EAA6
    LDA #$00                    ; EAA9
LEAAB:
    STA $0952,X                 ; EAAB
LEAAE:
    RTS                         ; EAAE
EVTPosiFun:
    LDA $0A56,X                 ; EAAF
    AND #$20                    ; EAB2
    BNE LEAC5                   ; EAB4
    LDA $0A8A,X                 ; EAB6
    AND #$7F                    ; EAB9
    AND FrameCounter            ; EABB
    BNE LEAC5                   ; EABD
    JSR MoveObjectY             ; EABF
    JSR MoveObjectX             ; EAC2
LEAC5:
    RTS                         ; EAC5
MoveObjectY:
    LDA $0938,X                 ; EAC6
    AND #$10                    ; EAC9
    BNE LEB33                   ; EACB
    LDA $0D48,X                 ; EACD
    CLC                         ; EAD0
    ADC $09BA,X                 ; EAD1
    STA $09BA,X                 ; EAD4
    LDA $09D4,X                 ; EAD7
    ADC $0D62,X                 ; EADA
    STA $09D4,X                 ; EADD
    LDA $09EE,X                 ; EAE0
    ADC $0D7C,X                 ; EAE3
    STA $09EE,X                 ; EAE6
    LDA $084E,X                 ; EAE9
    CLC                         ; EAEC
    ADC $09BA,X                 ; EAED
    STA $084E,X                 ; EAF0
    LDA $09D4,X                 ; EAF3
    ADC #$00                    ; EAF6
    STA $0CC6,X                 ; EAF8
    LDA $09EE,X                 ; EAFB
    ADC #$00                    ; EAFE
    STA $0CE0,X                 ; EB00
    LDA $0938,X                 ; EB03
    AND #$04                    ; EB06
    BEQ LEB1F                   ; EB08
    .byte $BD,$C6,$0C,$49,$FF,$18,$69,$01,$9D,$C6,$0C,$BD,$E0,$0C,$49,$FF
    .byte $69,$00,$9D,$E0,$0C
LEB1F:
    LDA $0868,X                 ; EB1F
    CLC                         ; EB22
    ADC $0CC6,X                 ; EB23
    STA $0868,X                 ; EB26
    LDA $0882,X                 ; EB29
    ADC $0CE0,X                 ; EB2C
    STA $0882,X                 ; EB2F
    RTS                         ; EB32
LEB33:
    LDA $084E,X                 ; EB33
    CLC                         ; EB36
    ADC $09BA,X                 ; EB37
    STA $084E,X                 ; EB3A
    LDA $09D4,X                 ; EB3D
    ADC #$00                    ; EB40
    STA $0CC6,X                 ; EB42
    STA $09D4,X                 ; EB45
    LDA $09EE,X                 ; EB48
    ADC #$00                    ; EB4B
    STA $0CE0,X                 ; EB4D
    STA $09EE,X                 ; EB50
    LDA $0938,X                 ; EB53
    AND #$04                    ; EB56
    BEQ LEB6F                   ; EB58
    LDA $0CC6,X                 ; EB5A
    EOR #$FF                    ; EB5D
    CLC                         ; EB5F
    ADC #$01                    ; EB60
    STA $0CC6,X                 ; EB62
    LDA $0CE0,X                 ; EB65
    EOR #$FF                    ; EB68
    ADC #$00                    ; EB6A
    STA $0CE0,X                 ; EB6C
LEB6F:
    LDA $0868,X                 ; EB6F
    CLC                         ; EB72
    ADC $0CC6,X                 ; EB73
    STA $0868,X                 ; EB76
    LDA $0882,X                 ; EB79
    ADC $0CE0,X                 ; EB7C
    STA $0882,X                 ; EB7F
    RTS                         ; EB82
MoveObjectX:
    LDA $0938,X                 ; EB83
    AND #$08                    ; EB86
    BNE LEBF0                   ; EB88
    LDA $0D96,X                 ; EB8A
    CLC                         ; EB8D
    ADC $0A08,X                 ; EB8E
    STA $0A08,X                 ; EB91
    LDA $0A22,X                 ; EB94
    ADC $0DB0,X                 ; EB97
    STA $0A22,X                 ; EB9A
    LDA $0A3C,X                 ; EB9D
    ADC $0DCA,X                 ; EBA0
    STA $0A3C,X                 ; EBA3
    LDA $089C,X                 ; EBA6
    CLC                         ; EBA9
    ADC $0A08,X                 ; EBAA
    STA $089C,X                 ; EBAD
    LDA $0A22,X                 ; EBB0
    ADC #$00                    ; EBB3
    STA $0D14,X                 ; EBB5
    LDA $0A3C,X                 ; EBB8
    ADC #$00                    ; EBBB
    STA $0D2E,X                 ; EBBD
    LDA $0938,X                 ; EBC0
    AND #$02                    ; EBC3
    BEQ LEBDC                   ; EBC5
    .byte $BD,$14,$0D,$49,$FF,$18,$69,$01,$9D,$14,$0D,$BD,$2E,$0D,$49,$FF
    .byte $69,$00,$9D,$2E,$0D
LEBDC:
    LDA $08B6,X                 ; EBDC
    CLC                         ; EBDF
    ADC $0D14,X                 ; EBE0
    STA $08B6,X                 ; EBE3
    LDA $08D0,X                 ; EBE6
    ADC $0D2E,X                 ; EBE9
    STA $08D0,X                 ; EBEC
    RTS                         ; EBEF
LEBF0:
    LDA $089C,X                 ; EBF0
    CLC                         ; EBF3
    ADC $0A08,X                 ; EBF4
    STA $089C,X                 ; EBF7
    LDA $0A22,X                 ; EBFA
    ADC #$00                    ; EBFD
    STA $0D14,X                 ; EBFF
    STA $0A22,X                 ; EC02
    LDA $0A3C,X                 ; EC05
    ADC #$00                    ; EC08
    STA $0D2E,X                 ; EC0A
    STA $0A3C,X                 ; EC0D
    LDA $0938,X                 ; EC10
    AND #$02                    ; EC13
    BEQ LEC2C                   ; EC15
    LDA $0D14,X                 ; EC17
    EOR #$FF                    ; EC1A
    CLC                         ; EC1C
    ADC #$01                    ; EC1D
    STA $0D14,X                 ; EC1F
    LDA $0D2E,X                 ; EC22
    EOR #$FF                    ; EC25
    ADC #$00                    ; EC27
    STA $0D2E,X                 ; EC29
LEC2C:
    LDA $08B6,X                 ; EC2C
    CLC                         ; EC2F
    ADC $0D14,X                 ; EC30
    STA $08B6,X                 ; EC33
    LDA $08D0,X                 ; EC36
    ADC $0D2E,X                 ; EC39
    STA $08D0,X                 ; EC3C
    RTS                         ; EC3F
    .byte $A9,$00,$9D,$48,$0D,$9D,$62,$0D,$9D,$7C,$0D,$60,$A9,$00,$9D,$96
    .byte $0D,$9D,$B0,$0D,$9D,$CA,$0D,$60,$20,$40,$EC,$20,$40,$EC,$60
LEC5F:
    LDA #$00                    ; EC5F
    STA $09BA,X                 ; EC61
    STA $09D4,X                 ; EC64
    STA $09EE,X                 ; EC67
    RTS                         ; EC6A
LEC6B:
    LDA #$00                    ; EC6B
    STA $0A08,X                 ; EC6D
    STA $0A22,X                 ; EC70
    STA $0A3C,X                 ; EC73
    RTS                         ; EC76
    .byte $20,$5F,$EC,$20,$5F,$EC,$60,$BD,$68,$08,$38,$FD,$C6,$0C,$9D,$68
    .byte $08,$60,$BD,$B6,$08,$38,$FD,$14,$0D,$9D,$B6,$08,$60,$20,$7E,$EC
    .byte $20,$89,$EC,$60
LEC9B:
    LDA #$00                    ; EC9B
    STA $09EE,X                 ; EC9D
    LDA ($04),Y                 ; ECA0
    STA $09BA,X                 ; ECA2
    INY                         ; ECA5
    LDA ($04),Y                 ; ECA6
    STA $09D4,X                 ; ECA8
    BPL LECB2                   ; ECAB
    .byte $A9,$FF,$9D,$EE,$09
LECB2:
    INY                         ; ECB2
    LDA #$00                    ; ECB3
    STA $0A3C,X                 ; ECB5
    LDA ($04),Y                 ; ECB8
    STA $0A08,X                 ; ECBA
    INY                         ; ECBD
    LDA ($04),Y                 ; ECBE
    STA $0A22,X                 ; ECC0
    BPL LECCA                   ; ECC3
    .byte $A9,$FF,$9D,$3C,$0A
LECCA:
    INY                         ; ECCA
    RTS                         ; ECCB
LECCC:
    LDX #$00                    ; ECCC
LECCE:
    JSR ClearObject             ; ECCE
    INX                         ; ECD1
    CPX #$1A                    ; ECD2
    BNE LECCE                   ; ECD4
    JSR ClrACTFun               ; ECD6
    LDX #$00                    ; ECD9
LECDB:
    LDA #$FF                    ; ECDB
    STA $0201,X                 ; ECDD
    TXA                         ; ECE0
    CLC                         ; ECE1
    ADC #$04                    ; ECE2
    TAX                         ; ECE4
    BNE LECDB                   ; ECE5
    RTS                         ; ECE7
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$9B,$EC,$60
SpawnObjectSlot0:
    LDA #$00                    ; ED05
    STA $06                     ; ED07
    LDA #$01                    ; ED09
    STA $07                     ; ED0B
    JSR SpawnObject             ; ED0D
    RTS                         ; ED10
SpawnObjectSlots1to13:
    LDA #$01                    ; ED11
    STA $06                     ; ED13
    LDA #$0E                    ; ED15
    STA $07                     ; ED17
    JSR SpawnObject             ; ED19
    RTS                         ; ED1C
LED1D:
    LDA #$0E                    ; ED1D
    STA $06                     ; ED1F
    LDA #$14                    ; ED21
    STA $07                     ; ED23
    JSR SpawnObject             ; ED25
    RTS                         ; ED28
LED29:
    LDA #$14                    ; ED29
    STA $06                     ; ED2B
    LDA #$18                    ; ED2D
    STA $07                     ; ED2F
    JSR SpawnObject             ; ED31
    RTS                         ; ED34
    .byte $A9,$18,$85,$06,$A9,$19,$85,$07,$20,$4D,$ED,$60,$A9,$19,$85,$06
    .byte $A9,$1A,$85,$07,$20,$4D,$ED,$60
SpawnObject:
    STX $16                     ; ED4D
    LDX $06                     ; ED4F
LED51:
    LDA $0800,X                 ; ED51
    CMP #$FF                    ; ED54
    BNE LED5F                   ; ED56
    JSR InitObject              ; ED58
    LDX $16                     ; ED5B
    SEC                         ; ED5D
    RTS                         ; ED5E
LED5F:
    INX                         ; ED5F
    CPX $07                     ; ED60
    BNE LED51                   ; ED62
    .byte $A6,$16,$18,$60
InitObject:
    LDY #$00                    ; ED68
    LDA ($04),Y                 ; ED6A
    STA $0800,X                 ; ED6C
    INY                         ; ED6F
    LDA ($04),Y                 ; ED70
    STA $081A,X                 ; ED72
    INY                         ; ED75
    LDA ($04),Y                 ; ED76
    STA $0834,X                 ; ED78
    INY                         ; ED7B
    LDA ($04),Y                 ; ED7C
    STA $0AA4,X                 ; ED7E
    INY                         ; ED81
    LDA ($04),Y                 ; ED82
    STA $0868,X                 ; ED84
    INY                         ; ED87
    LDA ($04),Y                 ; ED88
    STA $0882,X                 ; ED8A
    INY                         ; ED8D
    LDA ($04),Y                 ; ED8E
    STA $08B6,X                 ; ED90
    INY                         ; ED93
    LDA ($04),Y                 ; ED94
    STA $08D0,X                 ; ED96
    INY                         ; ED99
    LDA ($04),Y                 ; ED9A
    STA $0AF2,X                 ; ED9C
    INY                         ; ED9F
    LDA ($04),Y                 ; EDA0
    STA $0938,X                 ; EDA2
    INY                         ; EDA5
    LDA ($04),Y                 ; EDA6
    STA $0ABE,X                 ; EDA8
    INY                         ; EDAB
    LDA ($04),Y                 ; EDAC
    STA $0AD8,X                 ; EDAE
    INY                         ; EDB1
    LDA ($04),Y                 ; EDB2
    STA $0C44,X                 ; EDB4
    INY                         ; EDB7
    LDA ($04),Y                 ; EDB8
    STA $0C5E,X                 ; EDBA
    INY                         ; EDBD
    LDA ($04),Y                 ; EDBE
    AND #$F0                    ; EDC0
    ASL A                       ; EDC2
    STA $0C78,X                 ; EDC3
    LDA ($04),Y                 ; EDC6
    AND #$08                    ; EDC8
    ORA $0C78,X                 ; EDCA
    ORA #$01                    ; EDCD
    STA $0C78,X                 ; EDCF
    INY                         ; EDD2
    LDA ($04),Y                 ; EDD3
    STA $0C92,X                 ; EDD5
    LDA $16                     ; EDD8
    STA $0A70,X                 ; EDDA
    LDA #$80                    ; EDDD
    STA $0A56,X                 ; EDDF
    RTS                         ; EDE2
LEDE3:
    LDA $0986,X                 ; EDE3
    CLC                         ; EDE6
    ADC #$01                    ; EDE7
    CMP EVTAngle,X              ; EDE9
    BNE LEDF7                   ; EDEC
    LDA $0952,X                 ; EDEE
    CLC                         ; EDF1
    ADC #$01                    ; EDF2
    CMP $096C,X                 ; EDF4
LEDF7:
    RTS                         ; EDF7
    .byte $BD,$BA,$09,$1D,$D4,$09,$1D,$EE,$09,$1D,$08,$0A,$1D,$22,$0A,$1D
    .byte $3C,$0A,$60
LEE0B:
    RTS                         ; EE0B
    .incbin "baserom.bin", $28EE0C, $0793   ; 0% read by CPU
DrawObjects:
    LDA NMIFlag                 ; F59F
    ORA #$20                    ; F5A1
    STA NMIFlag                 ; F5A3
    LDX #$00                    ; F5A5
    STX $16                     ; F5A7
LF5A9:
    LDX $16                     ; F5A9
    LDA $0A56,X                 ; F5AB
    AND #$C0                    ; F5AE
    BEQ LF603                   ; F5B0
    LDA $091E,X                 ; F5B2
    CMP #$FF                    ; F5B5
    BEQ LF603                   ; F5B7
    LDA $0A8A,X                 ; F5B9
    AND #$80                    ; F5BC
    BNE LF5E0                   ; F5BE
    LDA $0868,X                 ; F5C0
    SEC                         ; F5C3
    SBC $8C                     ; F5C4
    STA $08EA,X                 ; F5C6
    LDA $0882,X                 ; F5C9
    SBC $8D                     ; F5CC
    BNE LF603                   ; F5CE
    LDA $08B6,X                 ; F5D0
    SEC                         ; F5D3
    SBC $8E                     ; F5D4
    STA $0904,X                 ; F5D6
    LDA $08D0,X                 ; F5D9
    SBC $8F                     ; F5DC
    BNE LF603                   ; F5DE
LF5E0:
    LDA $08EA,X                 ; F5E0
    STA $0E86                   ; F5E3
    LDA $0904,X                 ; F5E6
    STA $0E88                   ; F5E9
    LDA $0938,X                 ; F5EC
    STA $0E8B                   ; F5EF
    LDA $0C78,X                 ; F5F2
    STA $0E90                   ; F5F5
    LDA $0C5E,X                 ; F5F8
    STA Addr8000Bank            ; F5FB
    JSR MapRom8000              ; F5FD
    JSR LF613                   ; F600
LF603:
    LDX $16                     ; F603
    INX                         ; F605
    STX $16                     ; F606
    CPX #$1A                    ; F608
    BNE LF5A9                   ; F60A
    LDA NMIFlag                 ; F60C
    AND #$DF                    ; F60E
    STA NMIFlag                 ; F610
    RTS                         ; F612
LF613:
    LDA $091E,X                 ; F613
    ASL A                       ; F616
    TAY                         ; F617
    LDA $8001,Y                 ; F618
    STA $04                     ; F61B
    LDA $8002,Y                 ; F61D
    STA $05                     ; F620
    BCC LF62E                   ; F622
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LF62E:
    LDA $0AF2,X                 ; F62E
    AND #$80                    ; F631
    BEQ LF646                   ; F633
    JSR SetObjectChrBanks       ; F635
    JSR SetObjectPalettes       ; F638
    JSR SetObjectHitbox         ; F63B
    LDA $0AF2,X                 ; F63E
    AND #$7F                    ; F641
    STA $0AF2,X                 ; F643
LF646:
    JSR DrawObjectSprites       ; F646
    RTS                         ; F649
SetObjectHitbox:
    LDY #$0A                    ; F64A
    LDA ($04),Y                 ; F64C
    STA $0BDC,X                 ; F64E
    INY                         ; F651
    LDA ($04),Y                 ; F652
    STA $0BF6,X                 ; F654
    INY                         ; F657
    LDA ($04),Y                 ; F658
    STA $0C10,X                 ; F65A
    INY                         ; F65D
    LDA ($04),Y                 ; F65E
    STA $0C2A,X                 ; F660
    INY                         ; F663
    LDA ($04),Y                 ; F664
    STA $0DE4,X                 ; F666
    INY                         ; F669
    LDA ($04),Y                 ; F66A
    STA $0DFE,X                 ; F66C
    INY                         ; F66F
    LDA ($04),Y                 ; F670
    STA $0E18,X                 ; F672
    INY                         ; F675
    LDA ($04),Y                 ; F676
    STA $0E32,X                 ; F678
    RTS                         ; F67B
SetObjectChrBanks:
    LDY #$00                    ; F67C
    LDA ($04),Y                 ; F67E
    STA $00                     ; F680
    INY                         ; F682
    LDA ($04),Y                 ; F683
    STA $01                     ; F685
    LSR $01                     ; F687
    ROR $00                     ; F689
    LSR $01                     ; F68B
    ROR $00                     ; F68D
    LSR $01                     ; F68F
    ROR $00                     ; F691
    LSR $01                     ; F693
    ROR $00                     ; F695
    LSR $01                     ; F697
    ROR $00                     ; F699
    LSR $01                     ; F69B
    ROR $00                     ; F69D
    LDA Reg2010_Shadow          ; F69F
    AND #$08                    ; F6A1
    BEQ LF6B0                   ; F6A3
    .byte $A5,$48,$0A,$18,$69,$01,$18,$65,$00,$85,$00
LF6B0:
    LDA Reg2010_Shadow          ; F6B0
    AND #$08                    ; F6B2
    BNE LF6C4                   ; F6B4
    LDA LaunchChrBase           ; F6B6
    ASL A                       ; F6B8
    CLC                         ; F6B9
    ADC #$01                    ; F6BA
    ASL A                       ; F6BC
    ASL A                       ; F6BD
    ASL A                       ; F6BE
    CLC                         ; F6BF
    ADC $00                     ; F6C0
    STA $00                     ; F6C2
LF6C4:
    LDA $0E90                   ; F6C4
    AND #$07                    ; F6C7
    STA $01                     ; F6C9
    LDA $0E90                   ; F6CB
    AND #$F0                    ; F6CE
    LSR A                       ; F6D0
    LSR A                       ; F6D1
    LSR A                       ; F6D2
    LSR A                       ; F6D3
    LSR A                       ; F6D4
    LSR A                       ; F6D5
    TAY                         ; F6D6
LF6D7:
    LDA $00                     ; F6D7
    STA a:ChrBank1000,Y         ; F6D9
    INY                         ; F6DC
    TYA                         ; F6DD
    AND #$03                    ; F6DE
    TAY                         ; F6E0
    INC $00                     ; F6E1
    DEC $01                     ; F6E3
    BNE LF6D7                   ; F6E5
    RTS                         ; F6E7
SetObjectPalettes:
    LDX #$00                    ; F6E8
    LDY #$02                    ; F6EA
    STY $03                     ; F6EC
SetObjectPalettesNext:
    LDY $03                     ; F6EE
    LDA ($04),Y                 ; F6F0
    STA $00                     ; F6F2
    INY                         ; F6F4
    LDA ($04),Y                 ; F6F5
    STA $01                     ; F6F7
    INY                         ; F6F9
    STY $03                     ; F6FA
    LDA $00                     ; F6FC
    ORA $01                     ; F6FE
    BNE LF705                   ; F700
    JMP LF794                   ; F702
LF705:
    LDA $03                     ; F705
    SEC                         ; F707
    SBC #$04                    ; F708
    ASL A                       ; F70A
    CLC                         ; F70B
    ADC #$10                    ; F70C
    TAX                         ; F70E
    LDY #$00                    ; F70F
    INY                         ; F711
    INX                         ; F712
    LDA ($00),Y                 ; F713
    INY                         ; F715
    STA PaletteBuffer,X         ; F716
    INX                         ; F719
    LDA ($00),Y                 ; F71A
    INY                         ; F71C
    STA PaletteBuffer,X         ; F71D
    INX                         ; F720
    LDA ($00),Y                 ; F721
    INY                         ; F723
    STA PaletteBuffer,X         ; F724
    INX                         ; F727
    TXA                         ; F728
    SEC                         ; F729
    SBC #$04                    ; F72A
    CLC                         ; F72C
    ADC #$20                    ; F72D
    TAX                         ; F72F
    LDA ($00),Y                 ; F730
    INY                         ; F732
    STA PaletteBuffer,X         ; F733
    INX                         ; F736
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
    TXA                         ; F74C
    SEC                         ; F74D
    SBC #$04                    ; F74E
    CLC                         ; F750
    ADC #$20                    ; F751
    TAX                         ; F753
    LDA ($00),Y                 ; F754
    INY                         ; F756
    STA PaletteBuffer,X         ; F757
    INX                         ; F75A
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
    TXA                         ; F770
    SEC                         ; F771
    SBC #$04                    ; F772
    CLC                         ; F774
    ADC #$20                    ; F775
    TAX                         ; F777
    LDA ($00),Y                 ; F778
    INY                         ; F77A
    STA PaletteBuffer,X         ; F77B
    INX                         ; F77E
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
LF794:
    LDY $03                     ; F794
    CPY #$0A                    ; F796
    BEQ LF79D                   ; F798
    JMP SetObjectPalettesNext   ; F79A
LF79D:
    LDX $16                     ; F79D
    RTS                         ; F79F
DrawObjectSprites:
    LDY #$13                    ; F7A0
    LDA ($04),Y                 ; F7A2
    STA $06                     ; F7A4
    INY                         ; F7A6
LF7A7:
    LDX $38                     ; F7A7
    LDA ($04),Y                 ; F7A9
    CLC                         ; F7AB
    ADC $0E86                   ; F7AC
    STA OAMBuffer,X             ; F7AF
    INY                         ; F7B2
    LDA ($04),Y                 ; F7B3
    CLC                         ; F7B5
    ADC $0E88                   ; F7B6
    STA $0203,X                 ; F7B9
    INY                         ; F7BC
    LDA $0E90                   ; F7BD
    AND #$F0                    ; F7C0
    CLC                         ; F7C2
    ADC ($04),Y                 ; F7C3
    STA $0201,X                 ; F7C5
    INY                         ; F7C8
    LDA $0E8B                   ; F7C9
    AND #$21                    ; F7CC
    EOR ($04),Y                 ; F7CE
    STA $0202,X                 ; F7D0
    INY                         ; F7D3
    LDA $0E88                   ; F7D4
    SEC                         ; F7D7
    SBC $0203,X                 ; F7D8
    BCS LF7DF                   ; F7DB
    EOR #$FF                    ; F7DD
LF7DF:
    CMP #$80                    ; F7DF
    BCC LF7E8                   ; F7E1
    .byte $A9,$F4,$9D,$00,$02
LF7E8:
    LDA $38                     ; F7E8
    CLC                         ; F7EA
    ADC #$C4                    ; F7EB
    STA $38                     ; F7ED
    DEC $06                     ; F7EF
    BNE LF7A7                   ; F7F1
    RTS                         ; F7F3
ClrACTFun:
    LDA #$F8                    ; F7F4
    STA OAMBuffer               ; F7F6
    STA $0204                   ; F7F9
    STA $0208                   ; F7FC
    STA $020C                   ; F7FF
    STA $0210                   ; F802
    STA $0214                   ; F805
    STA $0218                   ; F808
    STA $021C                   ; F80B
    STA $0220                   ; F80E
    STA $0224                   ; F811
    STA $0228                   ; F814
    STA $022C                   ; F817
    STA $0230                   ; F81A
    STA $0234                   ; F81D
    STA $0238                   ; F820
    STA $023C                   ; F823
    STA $0240                   ; F826
    STA $0244                   ; F829
    STA $0248                   ; F82C
    STA $024C                   ; F82F
    STA $0250                   ; F832
    STA $0254                   ; F835
    STA $0258                   ; F838
    STA $025C                   ; F83B
    STA $0260                   ; F83E
    STA $0264                   ; F841
    STA $0268                   ; F844
    STA $026C                   ; F847
    STA $0270                   ; F84A
    STA $0274                   ; F84D
    STA $0278                   ; F850
    STA $027C                   ; F853
    STA $0280                   ; F856
    STA $0284                   ; F859
    STA $0288                   ; F85C
    STA $028C                   ; F85F
    STA $0290                   ; F862
    STA $0294                   ; F865
    STA $0298                   ; F868
    STA $029C                   ; F86B
    STA $02A0                   ; F86E
    STA $02A4                   ; F871
    STA $02A8                   ; F874
    STA $02AC                   ; F877
    STA $02B0                   ; F87A
    STA $02B4                   ; F87D
    STA $02B8                   ; F880
    STA $02BC                   ; F883
    STA $02C0                   ; F886
    STA $02C4                   ; F889
    STA $02C8                   ; F88C
    STA $02CC                   ; F88F
    STA $02D0                   ; F892
    STA $02D4                   ; F895
    STA $02D8                   ; F898
    STA $02DC                   ; F89B
    STA $02E0                   ; F89E
    STA $02E4                   ; F8A1
    STA $02E8                   ; F8A4
    STA $02EC                   ; F8A7
    STA $02F0                   ; F8AA
    STA $02F4                   ; F8AD
    STA $02F8                   ; F8B0
    STA $02FC                   ; F8B3
    LDA $38                     ; F8B6
    CLC                         ; F8B8
    ADC #$4C                    ; F8B9
    STA $38                     ; F8BB
    RTS                         ; F8BD
    .byte $0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85,$05,$90,$0A,$B9,$01
    .byte $81,$85,$04,$B9,$02,$81,$85,$05,$20,$A0,$F7,$60,$20,$E7,$F8,$20
    .byte $EF,$F8,$20,$F7,$F8,$20,$FF,$F8,$60,$A0,$00,$A2,$00,$20,$07,$F9
    .byte $60,$A0,$10,$A2,$04,$20,$07,$F9,$60,$A0,$20,$A2,$08,$20,$07,$F9
    .byte $60,$A0,$30,$A2,$0C,$20,$07,$F9,$60,$B1,$04,$9D,$10,$04,$C8,$B1
    .byte $04,$9D,$11,$04,$C8,$B1,$04,$9D,$12,$04,$C8,$B1,$04,$9D,$13,$04
    .byte $C8,$B1,$04,$9D,$30,$04,$C8,$B1,$04,$9D,$31,$04,$C8,$B1,$04,$9D
    .byte $32,$04,$C8,$B1,$04,$9D,$33,$04,$C8,$B1,$04,$9D,$50,$04,$C8,$B1
    .byte $04,$9D,$51,$04,$C8,$B1,$04,$9D,$52,$04,$C8,$B1,$04,$9D,$53,$04
    .byte $C8,$B1,$04,$9D,$70,$04,$C8,$B1,$04,$9D,$71,$04,$C8,$B1,$04,$9D
    .byte $72,$04,$C8,$B1,$04,$9D,$73,$04,$BD,$00,$04,$9D,$10,$04,$60
ProMain:
    CLD                         ; F96D
    SEI                         ; F96E
    LDX #$FF                    ; F96F
    TXS                         ; F971
    LDA #$00                    ; F972
    STA PPUCTRL                 ; F974
    STA PPUMASK                 ; F977
    STA PPUSCROLL               ; F97A
    STA PPUSCROLL               ; F97D
    STA VT_TIMER_IRQOFF         ; F980
    LDX #$02                    ; F983
LF985:
    BIT PPUSTATUS               ; F985
    BPL LF985                   ; F988
LF98A:
    BIT PPUSTATUS               ; F98A
    BMI LF98A                   ; F98D
    DEX                         ; F98F
    BNE LF985                   ; F990
    LDA #$C0                    ; F992
    STA JOY2                    ; F994
    LDX #$00                    ; F997
    LDA #$3F                    ; F999
    STA PPUADDR                 ; F99B
    LDA #$00                    ; F99E
    STA PPUADDR                 ; F9A0
LF9A3:
    LDA #$3F                    ; F9A3
    STA PPUDATA                 ; F9A5
    DEX                         ; F9A8
    BNE LF9A3                   ; F9A9
    LDA #$20                    ; F9AB
    STA PPUADDR                 ; F9AD
    LDA #$00                    ; F9B0
    STA PPUADDR                 ; F9B2
    LDX #$00                    ; F9B5
    LDY #$00                    ; F9B7
LF9B9:
    LDA #$00                    ; F9B9
    STA PPUDATA                 ; F9BB
    INY                         ; F9BE
    BNE LF9B9                   ; F9BF
    INX                         ; F9C1
    CPX #$10                    ; F9C2
    BNE LF9B9                   ; F9C4
    LDA #$00                    ; F9C6
    LDX #$00                    ; F9C8
LF9CA:
    STA $00,X                   ; F9CA
    STA OAMBuffer,X             ; F9CC
    STA VramQueue,X             ; F9CF
    STA PaletteBuffer,X         ; F9D2
    STA $0500,X                 ; F9D5
    STA $0600,X                 ; F9D8
    STA $0700,X                 ; F9DB
    INX                         ; F9DE
    BNE LF9CA                   ; F9DF
    LDA $01FD                   ; F9E1
    STA Reg2018_Shadow          ; F9E4
    LDA $01FE                   ; F9E6
    STA LaunchChrBase           ; F9E9
    LDA $01FF                   ; F9EB
    STA LaunchSubGame           ; F9EE
    LDA #$00                    ; F9F0
    STA SND_CHN                 ; F9F2
    LDA #$1D                    ; F9F5
    STA NMIFunPtr               ; F9F7
    LDA #$FB                    ; F9F9
    STA $3D                     ; F9FB
    LDA #$AA                    ; F9FD
    STA IRQFunPtr               ; F9FF
    LDA #$FB                    ; FA01
    STA $3B                     ; FA03
    LDA #$00                    ; FA05
    STA IRQEnable               ; FA07
    LDA #$FF                    ; FA09
    STA PortC000Val             ; FA0B
    LDA #$80                    ; FA0D
    STA PPUCTRL                 ; FA0F
    LDA #$1E                    ; FA12
    STA PPUMASK                 ; FA14
    CLI                         ; FA17
PM_L0:
    LDA NMIFlag                 ; FA18
    ORA #$80                    ; FA1A
    STA NMIFlag                 ; FA1C
    JSR ClrACTFun               ; FA1E
    JSR BiosKeyFun              ; FA21
    JSR LFA54                   ; FA24
    JSR LFA6E                   ; FA27
    JSR RunStateMachine         ; FA2A
    JSR LD8CD                   ; FA2D
    JSR LD8F8                   ; FA30
    JSR LD95C                   ; FA33
    JSR PlayerRunFun            ; FA36
    LDA $9000                   ; FA39
    JSR LFA9A                   ; FA3C
    JSR AllEVTActFunBanked      ; FA3F
    JSR LD9CB                   ; FA42
    JSR DrawObjects             ; FA45
    LDA NMIFlag                 ; FA48
    AND #$7F                    ; FA4A
    STA NMIFlag                 ; FA4C
    JSR WaitNMI                 ; FA4E
    JMP PM_L0                   ; FA51
LFA54:
    LDX #$00                    ; FA54
LFA56:
    LDA $0A56,X                 ; FA56
    AND #$80                    ; FA59
    BEQ LFA68                   ; FA5B
    LDA $0C44,X                 ; FA5D
    STA AddrA000Bank            ; FA60
    JSR MapRomA000              ; FA62
    JSR EVTCVTFun               ; FA65
LFA68:
    INX                         ; FA68
    CPX #$1A                    ; FA69
    BNE LFA56                   ; FA6B
    RTS                         ; FA6D
LFA6E:
    LDX #$00                    ; FA6E
LFA70:
    LDA $0A56,X                 ; FA70
    AND #$40                    ; FA73
    BEQ LFA7A                   ; FA75
    JSR EVTPosiFun              ; FA77
LFA7A:
    INX                         ; FA7A
    CPX #$1A                    ; FA7B
    BNE LFA70                   ; FA7D
    RTS                         ; FA7F
PlayerRunFun:
    LDX #$00                    ; FA80
LFA82:
    LDA $0A56,X                 ; FA82
    AND #$40                    ; FA85
    BEQ LFA94                   ; FA87
    LDA $0C44,X                 ; FA89
    STA AddrA000Bank            ; FA8C
    JSR MapRomA000              ; FA8E
    JSR LEA00                   ; FA91
LFA94:
    INX                         ; FA94
    CPX #$01                    ; FA95
    BNE LFA82                   ; FA97
    RTS                         ; FA99
LFA9A:
    LDX #$01                    ; FA9A
LFA9C:
    LDA $0A56,X                 ; FA9C
    AND #$40                    ; FA9F
    BEQ LFAAE                   ; FAA1
    LDA $0C44,X                 ; FAA3
    STA AddrA000Bank            ; FAA6
    JSR MapRomA000              ; FAA8
    JSR LEA00                   ; FAAB
LFAAE:
    INX                         ; FAAE
    CPX #$1A                    ; FAAF
    BNE LFA9C                   ; FAB1
    RTS                         ; FAB3
AllEVTActFunBanked:
    LDA NMIFlag                 ; FAB4
    AND #$F7                    ; FAB6
    STA NMIFlag                 ; FAB8
    LDX #$00                    ; FABA
LFABC:
    LDA $0A56,X                 ; FABC
    AND #$40                    ; FABF
    BEQ LFACE                   ; FAC1
    LDA $0C44,X                 ; FAC3
    STA AddrA000Bank            ; FAC6
    JSR MapRomA000              ; FAC8
    JSR EVTActFun               ; FACB
LFACE:
    INX                         ; FACE
    CPX #$1A                    ; FACF
    BNE LFABC                   ; FAD1
    RTS                         ; FAD3
    .byte $A2,$00,$BD,$56,$0A,$29,$40,$F0,$13,$BD,$8A,$0A,$29,$80,$D0,$0C
    .byte $BD,$68,$08,$9D,$EA,$08,$BD,$B6,$08,$9D,$04,$09,$E8,$E0,$1A,$D0
    .byte $E1,$60
NMI:
    PHP                         ; FAF6
    PHA                         ; FAF7
    TXA                         ; FAF8
    PHA                         ; FAF9
    TYA                         ; FAFA
    PHA                         ; FAFB
    JSR JmpNMIFunPtr            ; FAFC
    LDA Addr8000Bank            ; FAFF
    PHA                         ; FB01
    LDA #$00                    ; FB02
    STA Addr8000Bank            ; FB04
    JSR MapRom8000              ; FB06
    JSR $920A                   ; FB09
    PLA                         ; FB0C
    STA Addr8000Bank            ; FB0D
    JSR MapRom8000              ; FB0F
    PLA                         ; FB12
    TAY                         ; FB13
    PLA                         ; FB14
    TAX                         ; FB15
    PLA                         ; FB16
    PLP                         ; FB17
    RTI                         ; FB18
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FB19
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FB1D
    LDA #$00                    ; FB20
    STA $29                     ; FB22
    STA $2A                     ; FB24
    STA $2B                     ; FB26
    JSR LE3E8                   ; FB28
    LDA PPUCTRL_Shadow          ; FB2B
    AND #$7F                    ; FB2D
    STA PPUCTRL                 ; FB2F
    LDA PPUMASK_Shadow          ; FB32
    AND #$E7                    ; FB34
    STA PPUMASK                 ; FB36
    LDA NMIFlag                 ; FB39
    AND #$80                    ; FB3B
    BNE LFB70                   ; FB3D
    LDA FrameCounter            ; FB3F
    CLC                         ; FB41
    ADC #$01                    ; FB42
    STA FrameCounter            ; FB44
    LDA $27                     ; FB46
    ADC #$00                    ; FB48
    STA $27                     ; FB4A
    LDA $28                     ; FB4C
    ADC #$00                    ; FB4E
    STA $28                     ; FB50
    JSR WriteChrBanks           ; FB52
    JSR NmiVramBurst            ; FB55
    JSR LE2C6                   ; FB58
    JSR FlushVramQueue          ; FB5B
    JSR UploadPalette           ; FB5E
    LDA #$00                    ; FB61
    STA VT_DMACTRL              ; FB63
    LDA #$00                    ; FB66
    STA OAMADDR                 ; FB68
    LDA #$02                    ; FB6B
    STA OAMDMA                  ; FB6D
LFB70:
    LDA ScrollX                 ; FB70
    STA PPUSCROLL               ; FB72
    LDA ScrollY                 ; FB75
    STA PPUSCROLL               ; FB77
    LDA Reg4106_Shadow          ; FB7A
    STA VT_4106                 ; FB7C
    LDA Reg2010_Shadow          ; FB7F
    STA VT_GFXCTRL1             ; FB81
    LDA Reg2018_Shadow          ; FB84
    STA VT_CHR_VA18             ; FB86
    LDA PPUCTRL_Shadow          ; FB89
    ORA #$80                    ; FB8B
    STA PPUCTRL                 ; FB8D
    LDA PPUMASK_Shadow          ; FB90
    STA PPUMASK                 ; FB92
    RTS                         ; FB95
IRQ:
    PHP                         ; FB96
    PHA                         ; FB97
    TXA                         ; FB98
    PHA                         ; FB99
    TYA                         ; FB9A
    PHA                         ; FB9B
    JSR JmpIRQFunPtr            ; FB9C
    PLA                         ; FB9F
    TAY                         ; FBA0
    PLA                         ; FBA1
    TAX                         ; FBA2
    PLA                         ; FBA3
    PLP                         ; FBA4
    RTI                         ; FBA5
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FBA6
    .byte $60
    LDY #$0A                    ; FBAA
LFBAC:
    DEY                         ; FBAC
    BNE LFBAC                   ; FBAD
    LDA #$00                    ; FBAF
    STA VT_TIMER_IRQOFF         ; FBB1
    LDA $1C                     ; FBB4
    STA PPUADDR                 ; FBB6
    LDA $1D                     ; FBB9
    STA PPUADDR                 ; FBBB
    LDA $22                     ; FBBE
    STA PPUSCROLL               ; FBC0
    LDA $23                     ; FBC3
    STA PPUSCROLL               ; FBC5
    LDA $20                     ; FBC8
    STA PPUCTRL                 ; FBCA
    LDA $21                     ; FBCD
    STA PPUMASK                 ; FBCF
    RTS                         ; FBD2
    .incbin "baserom.bin", $28FBD3, $042D   ; 0% read by CPU
