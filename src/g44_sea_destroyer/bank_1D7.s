; Sea Destroyer -- bank $1D7, file $3AE000-$3AFFFF, CPU $E000-$FFFF
; code 2961 bytes, CPU data 35, graphics 0, untouched 5480
.segment "BANK_1D7"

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
LE0B1:
    LDA PPUCTRL_Shadow          ; E0B1
    AND #$7F                    ; E0B3
    AND #$FB                    ; E0B5
    STA PPUCTRL                 ; E0B7
    LDA #$3F                    ; E0BA
    STA PPUADDR                 ; E0BC
    LDA #$00                    ; E0BF
    STA PPUADDR                 ; E0C1
    LDA #$01                    ; E0C4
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
    .byte $A9,$00,$85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02
    .byte $88,$D0,$F3,$85,$03,$60
Divide32by16:
    LDA #$00                    ; E410
    STA $06                     ; E412
    STA $07                     ; E414
    LDY #$20                    ; E416
    CLC                         ; E418
    ROL $00                     ; E419
    ROL $01                     ; E41B
    ROL $02                     ; E41D
    ROL $03                     ; E41F
LE421:
    ROL $06                     ; E421
    ROL $07                     ; E423
    BCS LE437                   ; E425
    LDA $07                     ; E427
    CMP $05                     ; E429
    BEQ LE431                   ; E42B
    .byte $90,$15,$B0,$06
LE431:
    LDA $06                     ; E431
    CMP $04                     ; E433
    BCC LE444                   ; E435
LE437:
    LDA $06                     ; E437
    SBC $04                     ; E439
    STA $06                     ; E43B
    LDA $07                     ; E43D
    SBC $05                     ; E43F
    STA $07                     ; E441
    SEC                         ; E443
LE444:
    ROL $00                     ; E444
    ROL $01                     ; E446
    ROL $02                     ; E448
    ROL $03                     ; E44A
    DEY                         ; E44C
    BNE LE421                   ; E44D
    RTS                         ; E44F
    .incbin "baserom.bin", $3AE450, $0497   ; 0% read by CPU
HandlePause:
    LDA $3F                     ; E8E7
    BEQ LE8F0                   ; E8E9
    CMP #$FF                    ; E8EB
    BNE LE8FE                   ; E8ED
    RTS                         ; E8EF
LE8F0:
    LDA PadPressed              ; E8F0
    AND #$10                    ; E8F2
    BEQ LE923                   ; E8F4
    JSR $AD40                   ; E8F6
    LDA #$FF                    ; E8F9
    STA $3F                     ; E8FB
    RTS                         ; E8FD
LE8FE:
    LDA NMIFlag                 ; E8FE
    ORA #$80                    ; E900
    STA NMIFlag                 ; E902
    JSR ClrACTFun               ; E904
    JSR BiosKeyFun              ; E907
    JSR DrawObjects             ; E90A
    JSR SilenceSquare1          ; E90D
    LDA NMIFlag                 ; E910
    AND #$7F                    ; E912
    STA NMIFlag                 ; E914
    JSR WaitNMI                 ; E916
    LDA PadPressed              ; E919
    AND #$10                    ; E91B
    BEQ LE8FE                   ; E91D
    LDA #$00                    ; E91F
    STA $3F                     ; E921
LE923:
    RTS                         ; E923
    .byte $A5,$18,$29,$7F,$8D,$00,$20,$20,$D0,$E3,$20,$9B,$E0,$20,$B1,$E0
    .byte $20,$A6,$E0,$A5,$18,$8D,$00,$20,$60
LE93D:
    RTS                         ; E93D
EVTCVTFun:
    LDA $0A28,X                 ; E93E
    AND #$80                    ; E941
    BEQ LE93D                   ; E943
    LDA $0800,X                 ; E945
    ASL A                       ; E948
    TAY                         ; E949
    LDA $A001,Y                 ; E94A
    STA $02                     ; E94D
    LDA $A002,Y                 ; E94F
    STA $03                     ; E952
    BCC LE960                   ; E954
    .byte $B9,$01,$A1,$85,$02,$B9,$02,$A1,$85,$03
LE960:
    LDA $0830,X                 ; E960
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
    LDA $0830,X                 ; E97E
    AND #$0F                    ; E981
    ASL A                       ; E983
    TAY                         ; E984
    LDA ($04),Y                 ; E985
    STA $02                     ; E987
    INY                         ; E989
    LDA ($04),Y                 ; E98A
    STA $03                     ; E98C
    LDA $0818,X                 ; E98E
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
    STA $0B30,X                 ; E9A9
    INY                         ; E9AC
    LDA ($04),Y                 ; E9AD
    STA $0B48,X                 ; E9AF
    INY                         ; E9B2
    LDA ($04),Y                 ; E9B3
    STA $0950,X                 ; E9B5
    INY                         ; E9B8
    LDA ($04),Y                 ; E9B9
    STA EVTParent,X             ; E9BB
    INY                         ; E9BE
    LDA $0A28,X                 ; E9BF
    AND #$20                    ; E9C2
    BNE LE9DD                   ; E9C4
    LDA #$00                    ; E9C6
    STA $0CE0,X                 ; E9C8
    STA $0CF8,X                 ; E9CB
    STA $0D10,X                 ; E9CE
    STA $0D28,X                 ; E9D1
    STA $0D40,X                 ; E9D4
    STA $0D58,X                 ; E9D7
    JSR SetObjectSpeed          ; E9DA
LE9DD:
    LDA $0A28,X                 ; E9DD
    AND #$10                    ; E9E0
    BNE LE9EE                   ; E9E2
    LDA #$00                    ; E9E4
    STA $0938,X                 ; E9E6
    LDA #$00                    ; E9E9
    STA $0968,X                 ; E9EB
LE9EE:
    LDA $04                     ; E9EE
    CLC                         ; E9F0
    ADC #$08                    ; E9F1
    STA $0B00,X                 ; E9F3
    LDA $05                     ; E9F6
    ADC #$00                    ; E9F8
    STA $0B18,X                 ; E9FA
    LDA #$40                    ; E9FD
    STA $0A28,X                 ; E9FF
    LDA #$FF                    ; EA02
    STA $0908,X                 ; EA04
    RTS                         ; EA07
LEA08:
    LDA $0B30,X                 ; EA08
    STA $04                     ; EA0B
    LDA $0B48,X                 ; EA0D
    STA $05                     ; EA10
    JMP ($0004)                 ; EA12
    .byte $60
ClearObject:
    LDA #$FF                    ; EA16
    STA $0800,X                 ; EA18
    LDA #$FF                    ; EA1B
    STA $0DD0,X                 ; EA1D
    LDA #$FF                    ; EA20
    STA $0908,X                 ; EA22
    LDA #$00                    ; EA25
    STA $0AB8,X                 ; EA27
    LDA #$00                    ; EA2A
    STA $0AD0,X                 ; EA2C
    LDA #$00                    ; EA2F
    STA $0A58,X                 ; EA31
    LDA #$00                    ; EA34
    STA $0830,X                 ; EA36
    LDA #$00                    ; EA39
    STA $0B90,X                 ; EA3B
    LDA #$00                    ; EA3E
    STA $0BA8,X                 ; EA40
    LDA #$00                    ; EA43
    STA $0BC0,X                 ; EA45
    LDA #$00                    ; EA48
    STA $0BD8,X                 ; EA4A
    LDA #$00                    ; EA4D
    STA $0A28,X                 ; EA4F
    RTS                         ; EA52
EVTActFun:
    LDA $0B00,X                 ; EA53
    STA $04                     ; EA56
    LDA $0B18,X                 ; EA58
    STA $05                     ; EA5B
    LDA $0968,X                 ; EA5D
    TAY                         ; EA60
    LDA ($04),Y                 ; EA61
    CMP $0908,X                 ; EA63
    BEQ LEA8F                   ; EA66
    LDA $0C20,X                 ; EA68
    AND #$08                    ; EA6B
    BEQ LEA76                   ; EA6D
    LDA $0908,X                 ; EA6F
    CMP #$FF                    ; EA72
    BNE LEA8A                   ; EA74
LEA76:
    LDA NMIFlag                 ; EA76
    AND #$08                    ; EA78
    BNE LEA8F                   ; EA7A
    LDA NMIFlag                 ; EA7C
    ORA #$08                    ; EA7E
    STA NMIFlag                 ; EA80
    LDA $0AB8,X                 ; EA82
    ORA #$80                    ; EA85
    STA $0AB8,X                 ; EA87
LEA8A:
    LDA ($04),Y                 ; EA8A
    STA $0908,X                 ; EA8C
LEA8F:
    LDA $0A28,X                 ; EA8F
    AND #$10                    ; EA92
    BNE LEAB6                   ; EA94
    LDA $0938,X                 ; EA96
    CLC                         ; EA99
    ADC #$01                    ; EA9A
    CMP $0950,X                 ; EA9C
    BCC LEAB3                   ; EA9F
    LDA $0968,X                 ; EAA1
    CLC                         ; EAA4
    ADC #$01                    ; EAA5
    CMP EVTParent,X             ; EAA7
    BCC LEAAE                   ; EAAA
    LDA #$00                    ; EAAC
LEAAE:
    STA $0968,X                 ; EAAE
    LDA #$00                    ; EAB1
LEAB3:
    STA $0938,X                 ; EAB3
LEAB6:
    RTS                         ; EAB6
EVTPosiFun:
    LDA $0A28,X                 ; EAB7
    AND #$20                    ; EABA
    BNE LEACD                   ; EABC
    LDA $0A58,X                 ; EABE
    AND #$7F                    ; EAC1
    AND FrameCounter            ; EAC3
    BNE LEACD                   ; EAC5
    JSR MoveObjectY             ; EAC7
    JSR MoveObjectX             ; EACA
LEACD:
    RTS                         ; EACD
MoveObjectY:
    LDA $0920,X                 ; EACE
    AND #$10                    ; EAD1
    BNE LEB3B                   ; EAD3
    LDA $0CE0,X                 ; EAD5
    CLC                         ; EAD8
    ADC $0998,X                 ; EAD9
    STA $0998,X                 ; EADC
    LDA $09B0,X                 ; EADF
    ADC $0CF8,X                 ; EAE2
    STA $09B0,X                 ; EAE5
    LDA $09C8,X                 ; EAE8
    ADC $0D10,X                 ; EAEB
    STA $09C8,X                 ; EAEE
    LDA $0848,X                 ; EAF1
    CLC                         ; EAF4
    ADC $0998,X                 ; EAF5
    STA $0848,X                 ; EAF8
    LDA $09B0,X                 ; EAFB
    ADC #$00                    ; EAFE
    STA $0C68,X                 ; EB00
    LDA $09C8,X                 ; EB03
    ADC #$00                    ; EB06
    STA $0C80,X                 ; EB08
    LDA $0920,X                 ; EB0B
    AND #$04                    ; EB0E
    BEQ LEB27                   ; EB10
    .byte $BD,$68,$0C,$49,$FF,$18,$69,$01,$9D,$68,$0C,$BD,$80,$0C,$49,$FF
    .byte $69,$00,$9D,$80,$0C
LEB27:
    LDA $0860,X                 ; EB27
    CLC                         ; EB2A
    ADC $0C68,X                 ; EB2B
    STA $0860,X                 ; EB2E
    LDA $0878,X                 ; EB31
    ADC $0C80,X                 ; EB34
    STA $0878,X                 ; EB37
    RTS                         ; EB3A
LEB3B:
    LDA $0848,X                 ; EB3B
    CLC                         ; EB3E
    ADC $0998,X                 ; EB3F
    STA $0848,X                 ; EB42
    LDA $09B0,X                 ; EB45
    ADC #$00                    ; EB48
    STA $0C68,X                 ; EB4A
    STA $09B0,X                 ; EB4D
    LDA $09C8,X                 ; EB50
    ADC #$00                    ; EB53
    STA $0C80,X                 ; EB55
    STA $09C8,X                 ; EB58
    LDA $0920,X                 ; EB5B
    AND #$04                    ; EB5E
    BEQ LEB77                   ; EB60
    LDA $0C68,X                 ; EB62
    EOR #$FF                    ; EB65
    CLC                         ; EB67
    ADC #$01                    ; EB68
    STA $0C68,X                 ; EB6A
    LDA $0C80,X                 ; EB6D
    EOR #$FF                    ; EB70
    ADC #$00                    ; EB72
    STA $0C80,X                 ; EB74
LEB77:
    LDA $0860,X                 ; EB77
    CLC                         ; EB7A
    ADC $0C68,X                 ; EB7B
    STA $0860,X                 ; EB7E
    LDA $0878,X                 ; EB81
    ADC $0C80,X                 ; EB84
    STA $0878,X                 ; EB87
    RTS                         ; EB8A
MoveObjectX:
    LDA $0920,X                 ; EB8B
    AND #$08                    ; EB8E
    BNE LEBF8                   ; EB90
    LDA $0D28,X                 ; EB92
    CLC                         ; EB95
    ADC $09E0,X                 ; EB96
    STA $09E0,X                 ; EB99
    LDA $09F8,X                 ; EB9C
    ADC $0D40,X                 ; EB9F
    STA $09F8,X                 ; EBA2
    LDA $0A10,X                 ; EBA5
    ADC $0D58,X                 ; EBA8
    STA $0A10,X                 ; EBAB
    LDA EVTDispY,X              ; EBAE
    CLC                         ; EBB1
    ADC $09E0,X                 ; EBB2
    STA EVTDispY,X              ; EBB5
    LDA $09F8,X                 ; EBB8
    ADC #$00                    ; EBBB
    STA $0CB0,X                 ; EBBD
    LDA $0A10,X                 ; EBC0
    ADC #$00                    ; EBC3
    STA $0CC8,X                 ; EBC5
    LDA $0920,X                 ; EBC8
    AND #$02                    ; EBCB
    BEQ LEBE4                   ; EBCD
    .byte $BD,$B0,$0C,$49,$FF,$18,$69,$01,$9D,$B0,$0C,$BD,$C8,$0C,$49,$FF
    .byte $69,$00,$9D,$C8,$0C
LEBE4:
    LDA $08A8,X                 ; EBE4
    CLC                         ; EBE7
    ADC $0CB0,X                 ; EBE8
    STA $08A8,X                 ; EBEB
    LDA $08C0,X                 ; EBEE
    ADC $0CC8,X                 ; EBF1
    STA $08C0,X                 ; EBF4
    RTS                         ; EBF7
LEBF8:
    LDA EVTDispY,X              ; EBF8
    CLC                         ; EBFB
    ADC $09E0,X                 ; EBFC
    STA EVTDispY,X              ; EBFF
    LDA $09F8,X                 ; EC02
    ADC #$00                    ; EC05
    STA $0CB0,X                 ; EC07
    STA $09F8,X                 ; EC0A
    LDA $0A10,X                 ; EC0D
    ADC #$00                    ; EC10
    STA $0CC8,X                 ; EC12
    STA $0A10,X                 ; EC15
    LDA $0920,X                 ; EC18
    AND #$02                    ; EC1B
    BEQ LEC34                   ; EC1D
    LDA $0CB0,X                 ; EC1F
    EOR #$FF                    ; EC22
    CLC                         ; EC24
    ADC #$01                    ; EC25
    STA $0CB0,X                 ; EC27
    LDA $0CC8,X                 ; EC2A
    EOR #$FF                    ; EC2D
    ADC #$00                    ; EC2F
    STA $0CC8,X                 ; EC31
LEC34:
    LDA $08A8,X                 ; EC34
    CLC                         ; EC37
    ADC $0CB0,X                 ; EC38
    STA $08A8,X                 ; EC3B
    LDA $08C0,X                 ; EC3E
    ADC $0CC8,X                 ; EC41
    STA $08C0,X                 ; EC44
    RTS                         ; EC47
    .byte $A9,$00,$9D,$E0,$0C,$9D,$F8,$0C,$9D,$10,$0D,$60,$A9,$00,$9D,$28
    .byte $0D,$9D,$40,$0D,$9D,$58,$0D,$60,$20,$48,$EC,$20,$48,$EC,$60,$A9
    .byte $00,$9D,$98,$09,$9D,$B0,$09,$9D,$C8,$09,$60,$A9,$00,$9D,$E0,$09
    .byte $9D,$F8,$09,$9D,$10,$0A,$60,$20,$67,$EC,$20,$67,$EC,$60,$BD,$60
    .byte $08,$38,$FD,$68,$0C,$9D,$60,$08,$60,$BD,$A8,$08,$38,$FD,$B0,$0C
    .byte $9D,$A8,$08,$60,$20,$86,$EC,$20,$91,$EC,$60
SetObjectSpeed:
    LDA #$00                    ; ECA3
    STA $09C8,X                 ; ECA5
    LDA ($04),Y                 ; ECA8
    STA $0998,X                 ; ECAA
    INY                         ; ECAD
    LDA ($04),Y                 ; ECAE
    STA $09B0,X                 ; ECB0
    BPL LECBA                   ; ECB3
    LDA #$FF                    ; ECB5
    STA $09C8,X                 ; ECB7
LECBA:
    INY                         ; ECBA
    LDA #$00                    ; ECBB
    STA $0A10,X                 ; ECBD
    LDA ($04),Y                 ; ECC0
    STA $09E0,X                 ; ECC2
    INY                         ; ECC5
    LDA ($04),Y                 ; ECC6
    STA $09F8,X                 ; ECC8
    BPL LECD2                   ; ECCB
    LDA #$FF                    ; ECCD
    STA $0A10,X                 ; ECCF
LECD2:
    INY                         ; ECD2
    RTS                         ; ECD3
LECD4:
    LDX #$00                    ; ECD4
LECD6:
    JSR ClearObject             ; ECD6
    INX                         ; ECD9
    CPX #$18                    ; ECDA
    BNE LECD6                   ; ECDC
    JSR ClrACTFun               ; ECDE
    LDX #$00                    ; ECE1
LECE3:
    LDA #$FF                    ; ECE3
    STA $0201,X                 ; ECE5
    TXA                         ; ECE8
    CLC                         ; ECE9
    ADC #$04                    ; ECEA
    TAX                         ; ECEC
    BNE LECE3                   ; ECED
    RTS                         ; ECEF
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$69,$01,$85,$04,$A5,$05,$69,$C0,$85,$05,$A0,$00,$20,$A3,$EC
    .byte $60
SpawnObjectSlot0:
    LDA #$00                    ; ED11
    STA $06                     ; ED13
    LDA #$01                    ; ED15
    STA $07                     ; ED17
    JSR SpawnObject             ; ED19
    RTS                         ; ED1C
LED1D:
    LDA #$01                    ; ED1D
    STA $06                     ; ED1F
    LDA #$07                    ; ED21
    STA $07                     ; ED23
    JSR SpawnObject             ; ED25
    RTS                         ; ED28
LED29:
    LDA #$07                    ; ED29
    STA $06                     ; ED2B
    LDA #$0A                    ; ED2D
    STA $07                     ; ED2F
    JSR SpawnObject             ; ED31
    RTS                         ; ED34
LED35:
    LDA #$0A                    ; ED35
    STA $06                     ; ED37
    LDA #$0D                    ; ED39
    STA $07                     ; ED3B
    JSR SpawnObject             ; ED3D
    RTS                         ; ED40
LED41:
    LDA #$0D                    ; ED41
    STA $06                     ; ED43
    LDA #$16                    ; ED45
    STA $07                     ; ED47
    JSR SpawnObject             ; ED49
    RTS                         ; ED4C
LED4D:
    LDA #$16                    ; ED4D
    STA $06                     ; ED4F
    LDA #$18                    ; ED51
    STA $07                     ; ED53
    JSR SpawnObject             ; ED55
    RTS                         ; ED58
SpawnObject:
    STX $16                     ; ED59
    LDX $06                     ; ED5B
LED5D:
    LDA $0800,X                 ; ED5D
    CMP #$FF                    ; ED60
    BNE LED6B                   ; ED62
    JSR InitObject              ; ED64
    LDX $16                     ; ED67
    SEC                         ; ED69
    RTS                         ; ED6A
LED6B:
    INX                         ; ED6B
    CPX $07                     ; ED6C
    BNE LED5D                   ; ED6E
    LDX $16                     ; ED70
    CLC                         ; ED72
    RTS                         ; ED73
InitObject:
    LDY #$00                    ; ED74
    LDA ($04),Y                 ; ED76
    STA $0800,X                 ; ED78
    INY                         ; ED7B
    LDA ($04),Y                 ; ED7C
    STA $0818,X                 ; ED7E
    INY                         ; ED81
    LDA ($04),Y                 ; ED82
    STA $0830,X                 ; ED84
    INY                         ; ED87
    LDA ($04),Y                 ; ED88
    STA $0A70,X                 ; ED8A
    INY                         ; ED8D
    LDA ($04),Y                 ; ED8E
    STA $0860,X                 ; ED90
    INY                         ; ED93
    LDA ($04),Y                 ; ED94
    STA $0878,X                 ; ED96
    INY                         ; ED99
    LDA ($04),Y                 ; ED9A
    STA $08A8,X                 ; ED9C
    INY                         ; ED9F
    LDA ($04),Y                 ; EDA0
    STA $08C0,X                 ; EDA2
    INY                         ; EDA5
    LDA ($04),Y                 ; EDA6
    STA $0AB8,X                 ; EDA8
    INY                         ; EDAB
    LDA ($04),Y                 ; EDAC
    STA $0920,X                 ; EDAE
    INY                         ; EDB1
    LDA ($04),Y                 ; EDB2
    STA $0A88,X                 ; EDB4
    INY                         ; EDB7
    LDA ($04),Y                 ; EDB8
    STA EVTPROBank,X            ; EDBA
    INY                         ; EDBD
    LDA ($04),Y                 ; EDBE
    STA $0BF0,X                 ; EDC0
    INY                         ; EDC3
    LDA ($04),Y                 ; EDC4
    STA $0C08,X                 ; EDC6
    INY                         ; EDC9
    LDA ($04),Y                 ; EDCA
    AND #$F0                    ; EDCC
    ASL A                       ; EDCE
    STA $0C20,X                 ; EDCF
    LDA ($04),Y                 ; EDD2
    AND #$08                    ; EDD4
    ORA $0C20,X                 ; EDD6
    ORA #$01                    ; EDD9
    STA $0C20,X                 ; EDDB
    INY                         ; EDDE
    LDA ($04),Y                 ; EDDF
    STA $0C38,X                 ; EDE1
    LDA $16                     ; EDE4
    STA $0A40,X                 ; EDE6
    LDA #$80                    ; EDE9
    STA $0A28,X                 ; EDEB
    RTS                         ; EDEE
LEDEF:
    LDA $0968,X                 ; EDEF
    CLC                         ; EDF2
    ADC #$01                    ; EDF3
    CMP EVTParent,X             ; EDF5
    BNE LEE03                   ; EDF8
    LDA $0938,X                 ; EDFA
    CLC                         ; EDFD
    ADC #$01                    ; EDFE
    CMP $0950,X                 ; EE00
LEE03:
    RTS                         ; EE03
    .byte $BD,$98,$09,$1D,$B0,$09,$1D,$C8,$09,$1D,$E0,$09,$1D,$F8,$09,$1D
    .byte $10,$0A,$60
LEE17:
    RTS                         ; EE17
    .incbin "baserom.bin", $3AEE18, $0683   ; 0% read by CPU
DrawObjects:
    LDA NMIFlag                 ; F49B
    ORA #$20                    ; F49D
    STA NMIFlag                 ; F49F
    LDX #$00                    ; F4A1
    STX $16                     ; F4A3
LF4A5:
    LDX $16                     ; F4A5
    LDA $0A28,X                 ; F4A7
    AND #$C0                    ; F4AA
    BEQ LF4FF                   ; F4AC
    LDA $0908,X                 ; F4AE
    CMP #$FF                    ; F4B1
    BEQ LF4FF                   ; F4B3
    LDA $0A58,X                 ; F4B5
    AND #$80                    ; F4B8
    BNE LF4DC                   ; F4BA
    LDA $0860,X                 ; F4BC
    SEC                         ; F4BF
    SBC $8C                     ; F4C0
    STA $08D8,X                 ; F4C2
    LDA $0878,X                 ; F4C5
    SBC $8D                     ; F4C8
    BNE LF4FF                   ; F4CA
    LDA $08A8,X                 ; F4CC
    SEC                         ; F4CF
    SBC $8E                     ; F4D0
    STA $08F0,X                 ; F4D2
    LDA $08C0,X                 ; F4D5
    SBC $8F                     ; F4D8
    BNE LF4FF                   ; F4DA
LF4DC:
    LDA $08D8,X                 ; F4DC
    STA $0E06                   ; F4DF
    LDA $08F0,X                 ; F4E2
    STA $0E08                   ; F4E5
    LDA $0920,X                 ; F4E8
    STA $0E0B                   ; F4EB
    LDA $0C20,X                 ; F4EE
    STA $0E10                   ; F4F1
    LDA $0C08,X                 ; F4F4
    STA Addr8000Bank            ; F4F7
    JSR MapRom8000              ; F4F9
    JSR LF50F                   ; F4FC
LF4FF:
    LDX $16                     ; F4FF
    INX                         ; F501
    STX $16                     ; F502
    CPX #$18                    ; F504
    BNE LF4A5                   ; F506
    LDA NMIFlag                 ; F508
    AND #$DF                    ; F50A
    STA NMIFlag                 ; F50C
    RTS                         ; F50E
LF50F:
    LDA $0908,X                 ; F50F
    ASL A                       ; F512
    TAY                         ; F513
    LDA $8001,Y                 ; F514
    STA $04                     ; F517
    LDA $8002,Y                 ; F519
    STA $05                     ; F51C
    BCC LF52A                   ; F51E
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LF52A:
    LDA $0AB8,X                 ; F52A
    AND #$80                    ; F52D
    BEQ LF542                   ; F52F
    JSR SetObjectChrBanks       ; F531
    JSR SetObjectPalettes       ; F534
    JSR SetObjectHitbox         ; F537
    LDA $0AB8,X                 ; F53A
    AND #$7F                    ; F53D
    STA $0AB8,X                 ; F53F
LF542:
    JSR DrawObjectSprites       ; F542
    RTS                         ; F545
SetObjectHitbox:
    LDY #$0A                    ; F546
    LDA ($04),Y                 ; F548
    STA $0B90,X                 ; F54A
    INY                         ; F54D
    LDA ($04),Y                 ; F54E
    STA $0BA8,X                 ; F550
    INY                         ; F553
    LDA ($04),Y                 ; F554
    STA $0BC0,X                 ; F556
    INY                         ; F559
    LDA ($04),Y                 ; F55A
    STA $0BD8,X                 ; F55C
    INY                         ; F55F
    LDA ($04),Y                 ; F560
    STA $0D70,X                 ; F562
    INY                         ; F565
    LDA ($04),Y                 ; F566
    STA $0D88,X                 ; F568
    INY                         ; F56B
    LDA ($04),Y                 ; F56C
    STA $0DA0,X                 ; F56E
    INY                         ; F571
    LDA ($04),Y                 ; F572
    STA $0DB8,X                 ; F574
    RTS                         ; F577
SetObjectChrBanks:
    LDY #$00                    ; F578
    LDA ($04),Y                 ; F57A
    STA $00                     ; F57C
    INY                         ; F57E
    LDA ($04),Y                 ; F57F
    STA $01                     ; F581
    LSR $01                     ; F583
    ROR $00                     ; F585
    LSR $01                     ; F587
    ROR $00                     ; F589
    LSR $01                     ; F58B
    ROR $00                     ; F58D
    LSR $01                     ; F58F
    ROR $00                     ; F591
    LSR $01                     ; F593
    ROR $00                     ; F595
    LSR $01                     ; F597
    ROR $00                     ; F599
    LDA Reg2010_Shadow          ; F59B
    AND #$08                    ; F59D
    BEQ LF5AC                   ; F59F
    .byte $A5,$48,$0A,$18,$69,$00,$18,$65,$00,$85,$00
LF5AC:
    LDA Reg2010_Shadow          ; F5AC
    AND #$08                    ; F5AE
    BNE LF5C0                   ; F5B0
    LDA LaunchChrBase           ; F5B2
    ASL A                       ; F5B4
    CLC                         ; F5B5
    ADC #$00                    ; F5B6
    ASL A                       ; F5B8
    ASL A                       ; F5B9
    ASL A                       ; F5BA
    CLC                         ; F5BB
    ADC $00                     ; F5BC
    STA $00                     ; F5BE
LF5C0:
    LDA $0E10                   ; F5C0
    AND #$07                    ; F5C3
    STA $01                     ; F5C5
    LDA $0E10                   ; F5C7
    AND #$F0                    ; F5CA
    LSR A                       ; F5CC
    LSR A                       ; F5CD
    LSR A                       ; F5CE
    LSR A                       ; F5CF
    LSR A                       ; F5D0
    LSR A                       ; F5D1
    TAY                         ; F5D2
LF5D3:
    LDA $00                     ; F5D3
    STA a:ChrBank1000,Y         ; F5D5
    INY                         ; F5D8
    TYA                         ; F5D9
    AND #$03                    ; F5DA
    TAY                         ; F5DC
    INC $00                     ; F5DD
    DEC $01                     ; F5DF
    BNE LF5D3                   ; F5E1
    RTS                         ; F5E3
SetObjectPalettes:
    LDX #$00                    ; F5E4
    LDY #$02                    ; F5E6
    STY $03                     ; F5E8
SetObjectPalettesNext:
    LDY $03                     ; F5EA
    LDA ($04),Y                 ; F5EC
    STA $00                     ; F5EE
    INY                         ; F5F0
    LDA ($04),Y                 ; F5F1
    STA $01                     ; F5F3
    INY                         ; F5F5
    STY $03                     ; F5F6
    LDA $00                     ; F5F8
    ORA $01                     ; F5FA
    BNE LF601                   ; F5FC
    JMP LF690                   ; F5FE
LF601:
    LDA $03                     ; F601
    SEC                         ; F603
    SBC #$04                    ; F604
    ASL A                       ; F606
    CLC                         ; F607
    ADC #$10                    ; F608
    TAX                         ; F60A
    LDY #$00                    ; F60B
    INY                         ; F60D
    INX                         ; F60E
    LDA ($00),Y                 ; F60F
    INY                         ; F611
    STA PaletteBuffer,X         ; F612
    INX                         ; F615
    LDA ($00),Y                 ; F616
    INY                         ; F618
    STA PaletteBuffer,X         ; F619
    INX                         ; F61C
    LDA ($00),Y                 ; F61D
    INY                         ; F61F
    STA PaletteBuffer,X         ; F620
    INX                         ; F623
    TXA                         ; F624
    SEC                         ; F625
    SBC #$04                    ; F626
    CLC                         ; F628
    ADC #$20                    ; F629
    TAX                         ; F62B
    LDA ($00),Y                 ; F62C
    INY                         ; F62E
    STA PaletteBuffer,X         ; F62F
    INX                         ; F632
    LDA ($00),Y                 ; F633
    INY                         ; F635
    STA PaletteBuffer,X         ; F636
    INX                         ; F639
    LDA ($00),Y                 ; F63A
    INY                         ; F63C
    STA PaletteBuffer,X         ; F63D
    INX                         ; F640
    LDA ($00),Y                 ; F641
    INY                         ; F643
    STA PaletteBuffer,X         ; F644
    INX                         ; F647
    TXA                         ; F648
    SEC                         ; F649
    SBC #$04                    ; F64A
    CLC                         ; F64C
    ADC #$20                    ; F64D
    TAX                         ; F64F
    LDA ($00),Y                 ; F650
    INY                         ; F652
    STA PaletteBuffer,X         ; F653
    INX                         ; F656
    LDA ($00),Y                 ; F657
    INY                         ; F659
    STA PaletteBuffer,X         ; F65A
    INX                         ; F65D
    LDA ($00),Y                 ; F65E
    INY                         ; F660
    STA PaletteBuffer,X         ; F661
    INX                         ; F664
    LDA ($00),Y                 ; F665
    INY                         ; F667
    STA PaletteBuffer,X         ; F668
    INX                         ; F66B
    TXA                         ; F66C
    SEC                         ; F66D
    SBC #$04                    ; F66E
    CLC                         ; F670
    ADC #$20                    ; F671
    TAX                         ; F673
    LDA ($00),Y                 ; F674
    INY                         ; F676
    STA PaletteBuffer,X         ; F677
    INX                         ; F67A
    LDA ($00),Y                 ; F67B
    INY                         ; F67D
    STA PaletteBuffer,X         ; F67E
    INX                         ; F681
    LDA ($00),Y                 ; F682
    INY                         ; F684
    STA PaletteBuffer,X         ; F685
    INX                         ; F688
    LDA ($00),Y                 ; F689
    INY                         ; F68B
    STA PaletteBuffer,X         ; F68C
    INX                         ; F68F
LF690:
    LDY $03                     ; F690
    CPY #$0A                    ; F692
    BEQ LF699                   ; F694
    JMP SetObjectPalettesNext   ; F696
LF699:
    LDX $16                     ; F699
    RTS                         ; F69B
DrawObjectSprites:
    LDY #$13                    ; F69C
    LDA ($04),Y                 ; F69E
    STA $06                     ; F6A0
    INY                         ; F6A2
LF6A3:
    LDX $38                     ; F6A3
    LDA ($04),Y                 ; F6A5
    CLC                         ; F6A7
    ADC $0E06                   ; F6A8
    STA OAMBuffer,X             ; F6AB
    INY                         ; F6AE
    LDA ($04),Y                 ; F6AF
    CLC                         ; F6B1
    ADC $0E08                   ; F6B2
    STA $0203,X                 ; F6B5
    INY                         ; F6B8
    LDA $0E10                   ; F6B9
    AND #$F0                    ; F6BC
    CLC                         ; F6BE
    ADC ($04),Y                 ; F6BF
    STA $0201,X                 ; F6C1
    INY                         ; F6C4
    LDA $0E0B                   ; F6C5
    AND #$21                    ; F6C8
    EOR ($04),Y                 ; F6CA
    STA $0202,X                 ; F6CC
    INY                         ; F6CF
    LDA $0E08                   ; F6D0
    SEC                         ; F6D3
    SBC $0203,X                 ; F6D4
    BCS LF6DB                   ; F6D7
    EOR #$FF                    ; F6D9
LF6DB:
    CMP #$80                    ; F6DB
    BCC LF6E4                   ; F6DD
    LDA #$F4                    ; F6DF
    STA OAMBuffer,X             ; F6E1
LF6E4:
    LDA $38                     ; F6E4
    CLC                         ; F6E6
    ADC #$C4                    ; F6E7
    STA $38                     ; F6E9
    DEC $06                     ; F6EB
    BNE LF6A3                   ; F6ED
    RTS                         ; F6EF
ClrACTFun:
    LDA #$F8                    ; F6F0
    STA OAMBuffer               ; F6F2
    STA $0204                   ; F6F5
    STA $0208                   ; F6F8
    STA $020C                   ; F6FB
    STA $0210                   ; F6FE
    STA $0214                   ; F701
    STA $0218                   ; F704
    STA $021C                   ; F707
    STA $0220                   ; F70A
    STA $0224                   ; F70D
    STA $0228                   ; F710
    STA $022C                   ; F713
    STA $0230                   ; F716
    STA $0234                   ; F719
    STA $0238                   ; F71C
    STA $023C                   ; F71F
    STA $0240                   ; F722
    STA $0244                   ; F725
    STA $0248                   ; F728
    STA $024C                   ; F72B
    STA $0250                   ; F72E
    STA $0254                   ; F731
    STA $0258                   ; F734
    STA $025C                   ; F737
    STA $0260                   ; F73A
    STA $0264                   ; F73D
    STA $0268                   ; F740
    STA $026C                   ; F743
    STA $0270                   ; F746
    STA $0274                   ; F749
    STA $0278                   ; F74C
    STA $027C                   ; F74F
    STA $0280                   ; F752
    STA $0284                   ; F755
    STA $0288                   ; F758
    STA $028C                   ; F75B
    STA $0290                   ; F75E
    STA $0294                   ; F761
    STA $0298                   ; F764
    STA $029C                   ; F767
    STA $02A0                   ; F76A
    STA $02A4                   ; F76D
    STA $02A8                   ; F770
    STA $02AC                   ; F773
    STA $02B0                   ; F776
    STA $02B4                   ; F779
    STA $02B8                   ; F77C
    STA $02BC                   ; F77F
    STA $02C0                   ; F782
    STA $02C4                   ; F785
    STA $02C8                   ; F788
    STA $02CC                   ; F78B
    STA $02D0                   ; F78E
    STA $02D4                   ; F791
    STA $02D8                   ; F794
    STA $02DC                   ; F797
    STA $02E0                   ; F79A
    STA $02E4                   ; F79D
    STA $02E8                   ; F7A0
    STA $02EC                   ; F7A3
    STA $02F0                   ; F7A6
    STA $02F4                   ; F7A9
    STA $02F8                   ; F7AC
    STA $02FC                   ; F7AF
    LDA $38                     ; F7B2
    CLC                         ; F7B4
    ADC #$4C                    ; F7B5
    STA $38                     ; F7B7
    RTS                         ; F7B9
    .byte $0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85,$05,$90,$0A,$B9,$01
    .byte $81,$85,$04,$B9,$02,$81,$85,$05,$20,$9C,$F6,$60,$20,$E3,$F7,$20
    .byte $EB,$F7,$20,$F3,$F7,$20,$FB,$F7,$60,$A0,$00,$A2,$00,$20,$03,$F8
    .byte $60,$A0,$10,$A2,$04,$20,$03,$F8,$60,$A0,$20,$A2,$08,$20,$03,$F8
    .byte $60,$A0,$30,$A2,$0C,$20,$03,$F8,$60,$B1,$04,$9D,$10,$04,$C8,$B1
    .byte $04,$9D,$11,$04,$C8,$B1,$04,$9D,$12,$04,$C8,$B1,$04,$9D,$13,$04
    .byte $C8,$B1,$04,$9D,$30,$04,$C8,$B1,$04,$9D,$31,$04,$C8,$B1,$04,$9D
    .byte $32,$04,$C8,$B1,$04,$9D,$33,$04,$C8,$B1,$04,$9D,$50,$04,$C8,$B1
    .byte $04,$9D,$51,$04,$C8,$B1,$04,$9D,$52,$04,$C8,$B1,$04,$9D,$53,$04
    .byte $C8,$B1,$04,$9D,$70,$04,$C8,$B1,$04,$9D,$71,$04,$C8,$B1,$04,$9D
    .byte $72,$04,$C8,$B1,$04,$9D,$73,$04,$BD,$00,$04,$9D,$10,$04,$60
ProMain:
    CLD                         ; F869
    SEI                         ; F86A
    LDX #$FF                    ; F86B
    TXS                         ; F86D
    LDA #$00                    ; F86E
    STA PPUCTRL                 ; F870
    STA PPUMASK                 ; F873
    STA PPUSCROLL               ; F876
    STA PPUSCROLL               ; F879
    STA VT_TIMER_IRQOFF         ; F87C
    LDX #$02                    ; F87F
LF881:
    BIT PPUSTATUS               ; F881
    BPL LF881                   ; F884
LF886:
    BIT PPUSTATUS               ; F886
    BMI LF886                   ; F889
    DEX                         ; F88B
    BNE LF881                   ; F88C
    LDA #$C0                    ; F88E
    STA JOY2                    ; F890
    LDX #$00                    ; F893
    LDA #$3F                    ; F895
    STA PPUADDR                 ; F897
    LDA #$00                    ; F89A
    STA PPUADDR                 ; F89C
LF89F:
    LDA #$3F                    ; F89F
    STA PPUDATA                 ; F8A1
    DEX                         ; F8A4
    BNE LF89F                   ; F8A5
    LDA #$20                    ; F8A7
    STA PPUADDR                 ; F8A9
    LDA #$00                    ; F8AC
    STA PPUADDR                 ; F8AE
    LDX #$00                    ; F8B1
    LDY #$00                    ; F8B3
LF8B5:
    LDA #$00                    ; F8B5
    STA PPUDATA                 ; F8B7
    INY                         ; F8BA
    BNE LF8B5                   ; F8BB
    INX                         ; F8BD
    CPX #$10                    ; F8BE
    BNE LF8B5                   ; F8C0
    LDA #$00                    ; F8C2
    LDX #$00                    ; F8C4
LF8C6:
    STA $00,X                   ; F8C6
    STA OAMBuffer,X             ; F8C8
    STA VramQueue,X             ; F8CB
    STA PaletteBuffer,X         ; F8CE
    STA $0500,X                 ; F8D1
    STA $0600,X                 ; F8D4
    STA $0700,X                 ; F8D7
    INX                         ; F8DA
    BNE LF8C6                   ; F8DB
    LDA $01FD                   ; F8DD
    STA Reg2018_Shadow          ; F8E0
    LDA $01FE                   ; F8E2
    STA LaunchChrBase           ; F8E5
    LDA $01FF                   ; F8E7
    STA LaunchSubGame           ; F8EA
    LDA #$00                    ; F8EC
    STA SND_CHN                 ; F8EE
    LDA #$19                    ; F8F1
    STA NMIFunPtr               ; F8F3
    LDA #$FA                    ; F8F5
    STA $3D                     ; F8F7
    LDA #$A6                    ; F8F9
    STA IRQFunPtr               ; F8FB
    LDA #$FA                    ; F8FD
    STA $3B                     ; F8FF
    LDA #$00                    ; F901
    STA IRQEnable               ; F903
    LDA #$FF                    ; F905
    STA PortC000Val             ; F907
    LDA #$80                    ; F909
    STA PPUCTRL                 ; F90B
    LDA #$1E                    ; F90E
    STA PPUMASK                 ; F910
    CLI                         ; F913
PM_L0:
    LDA NMIFlag                 ; F914
    ORA #$80                    ; F916
    STA NMIFlag                 ; F918
    JSR ClrACTFun               ; F91A
    JSR BiosKeyFun              ; F91D
    JSR LF950                   ; F920
    JSR LF96A                   ; F923
    JSR LD576                   ; F926
    JSR RunStateMachine         ; F929
    JSR LD7FB                   ; F92C
    JSR LD891                   ; F92F
    JSR PlayerRunFun            ; F932
    JSR LD00F                   ; F935
    JSR LF996                   ; F938
    JSR AllEVTActFunBanked      ; F93B
    JSR LD932                   ; F93E
    JSR DrawObjects             ; F941
    LDA NMIFlag                 ; F944
    AND #$7F                    ; F946
    STA NMIFlag                 ; F948
    JSR WaitNMI                 ; F94A
    JMP PM_L0                   ; F94D
LF950:
    LDX #$00                    ; F950
LF952:
    LDA $0A28,X                 ; F952
    AND #$80                    ; F955
    BEQ LF964                   ; F957
    LDA $0BF0,X                 ; F959
    STA AddrA000Bank            ; F95C
    JSR MapRomA000              ; F95E
    JSR EVTCVTFun               ; F961
LF964:
    INX                         ; F964
    CPX #$18                    ; F965
    BNE LF952                   ; F967
    RTS                         ; F969
LF96A:
    LDX #$00                    ; F96A
LF96C:
    LDA $0A28,X                 ; F96C
    AND #$40                    ; F96F
    BEQ LF976                   ; F971
    JSR EVTPosiFun              ; F973
LF976:
    INX                         ; F976
    CPX #$18                    ; F977
    BNE LF96C                   ; F979
    RTS                         ; F97B
PlayerRunFun:
    LDX #$00                    ; F97C
LF97E:
    LDA $0A28,X                 ; F97E
    AND #$40                    ; F981
    BEQ LF990                   ; F983
    LDA $0BF0,X                 ; F985
    STA AddrA000Bank            ; F988
    JSR MapRomA000              ; F98A
    JSR LEA08                   ; F98D
LF990:
    INX                         ; F990
    CPX #$01                    ; F991
    BNE LF97E                   ; F993
    RTS                         ; F995
LF996:
    LDX #$01                    ; F996
LF998:
    LDA $0A28,X                 ; F998
    AND #$40                    ; F99B
    BEQ LF9AA                   ; F99D
    LDA $0BF0,X                 ; F99F
    STA AddrA000Bank            ; F9A2
    JSR MapRomA000              ; F9A4
    JSR LEA08                   ; F9A7
LF9AA:
    INX                         ; F9AA
    CPX #$18                    ; F9AB
    BNE LF998                   ; F9AD
    RTS                         ; F9AF
AllEVTActFunBanked:
    LDA NMIFlag                 ; F9B0
    AND #$F7                    ; F9B2
    STA NMIFlag                 ; F9B4
    LDX #$00                    ; F9B6
LF9B8:
    LDA $0A28,X                 ; F9B8
    AND #$40                    ; F9BB
    BEQ LF9CA                   ; F9BD
    LDA $0BF0,X                 ; F9BF
    STA AddrA000Bank            ; F9C2
    JSR MapRomA000              ; F9C4
    JSR EVTActFun               ; F9C7
LF9CA:
    INX                         ; F9CA
    CPX #$18                    ; F9CB
    BNE LF9B8                   ; F9CD
    RTS                         ; F9CF
    .byte $A2,$00,$BD,$28,$0A,$29,$40,$F0,$13,$BD,$58,$0A,$29,$80,$D0,$0C
    .byte $BD,$60,$08,$9D,$D8,$08,$BD,$A8,$08,$9D,$F0,$08,$E8,$E0,$18,$D0
    .byte $E1,$60
NMI:
    PHP                         ; F9F2
    PHA                         ; F9F3
    TXA                         ; F9F4
    PHA                         ; F9F5
    TYA                         ; F9F6
    PHA                         ; F9F7
    JSR JmpNMIFunPtr            ; F9F8
    LDA Addr8000Bank            ; F9FB
    PHA                         ; F9FD
    LDA #$0A                    ; F9FE
    STA Addr8000Bank            ; FA00
    JSR MapRom8000              ; FA02
    JSR $92E2                   ; FA05
    PLA                         ; FA08
    STA Addr8000Bank            ; FA09
    JSR MapRom8000              ; FA0B
    PLA                         ; FA0E
    TAY                         ; FA0F
    PLA                         ; FA10
    TAX                         ; FA11
    PLA                         ; FA12
    PLP                         ; FA13
    RTI                         ; FA14
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FA15
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FA19
    LDA #$00                    ; FA1C
    STA $29                     ; FA1E
    STA $2A                     ; FA20
    STA $2B                     ; FA22
    JSR LE3E8                   ; FA24
    LDA PPUCTRL_Shadow          ; FA27
    AND #$7F                    ; FA29
    STA PPUCTRL                 ; FA2B
    LDA PPUMASK_Shadow          ; FA2E
    AND #$E7                    ; FA30
    STA PPUMASK                 ; FA32
    LDA NMIFlag                 ; FA35
    AND #$80                    ; FA37
    BNE LFA6C                   ; FA39
    LDA FrameCounter            ; FA3B
    CLC                         ; FA3D
    ADC #$01                    ; FA3E
    STA FrameCounter            ; FA40
    LDA $27                     ; FA42
    ADC #$00                    ; FA44
    STA $27                     ; FA46
    LDA $28                     ; FA48
    ADC #$00                    ; FA4A
    STA $28                     ; FA4C
    JSR WriteChrBanks           ; FA4E
    JSR NmiVramBurst            ; FA51
    JSR LE2C6                   ; FA54
    JSR FlushVramQueue          ; FA57
    JSR LE0B1                   ; FA5A
    LDA #$00                    ; FA5D
    STA VT_DMACTRL              ; FA5F
    LDA #$00                    ; FA62
    STA OAMADDR                 ; FA64
    LDA #$02                    ; FA67
    STA OAMDMA                  ; FA69
LFA6C:
    LDA ScrollX                 ; FA6C
    STA PPUSCROLL               ; FA6E
    LDA ScrollY                 ; FA71
    STA PPUSCROLL               ; FA73
    LDA Reg4106_Shadow          ; FA76
    STA VT_4106                 ; FA78
    LDA Reg2010_Shadow          ; FA7B
    STA VT_GFXCTRL1             ; FA7D
    LDA Reg2018_Shadow          ; FA80
    STA VT_CHR_VA18             ; FA82
    LDA PPUCTRL_Shadow          ; FA85
    ORA #$80                    ; FA87
    STA PPUCTRL                 ; FA89
    LDA PPUMASK_Shadow          ; FA8C
    STA PPUMASK                 ; FA8E
    RTS                         ; FA91
IRQ:
    PHP                         ; FA92
    PHA                         ; FA93
    TXA                         ; FA94
    PHA                         ; FA95
    TYA                         ; FA96
    PHA                         ; FA97
    JSR JmpIRQFunPtr            ; FA98
    PLA                         ; FA9B
    TAY                         ; FA9C
    PLA                         ; FA9D
    TAX                         ; FA9E
    PLA                         ; FA9F
    PLP                         ; FAA0
    RTI                         ; FAA1
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FAA2
    .byte $60
    LDY #$0A                    ; FAA6
LFAA8:
    DEY                         ; FAA8
    BNE LFAA8                   ; FAA9
    LDA #$00                    ; FAAB
    STA VT_TIMER_IRQOFF         ; FAAD
    LDA $1C                     ; FAB0
    STA PPUADDR                 ; FAB2
    LDA $1D                     ; FAB5
    STA PPUADDR                 ; FAB7
    LDA $22                     ; FABA
    STA PPUSCROLL               ; FABC
    LDA $23                     ; FABF
    STA PPUSCROLL               ; FAC1
    LDA $20                     ; FAC4
    STA PPUCTRL                 ; FAC6
    LDA $21                     ; FAC9
    STA PPUMASK                 ; FACB
    RTS                         ; FACE
    .incbin "baserom.bin", $3AFACF, $0531   ; 0% read by CPU
