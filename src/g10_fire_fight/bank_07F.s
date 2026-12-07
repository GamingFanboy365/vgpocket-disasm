; Fire Fight -- bank $07F, file $0FE000-$0FFFFF, CPU $E000-$FFFF
; code 2885 bytes, CPU data 35, graphics 0, untouched 5556
.segment "BANK_07F"

    .byte $3E,$00,$00,$00,$00,$00,$00,$A0,$00,$D8,$78,$A2,$FF,$9A,$A9,$00
    .byte $8D,$00,$20,$8D,$01,$20,$8D,$05,$20,$8D,$05,$20,$8D,$03,$41,$A9
    .byte $00,$8D,$15,$40,$A9,$C0,$8D,$17,$40,$AD,$02,$20,$30,$FB,$AD,$02
    .byte $20,$10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06,$20,$A2,$00,$A9
    .byte $0E,$8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9,$01,$E0,$48,$B9,$02,$E0
    .byte $48,$B9,$03,$E0,$48,$B9,$04,$E0,$48,$B9,$05,$E0,$48,$B9,$06,$E0
    .byte $48,$A2,$00,$BD,$75,$E0,$9D,$00,$01,$E8,$8A,$18,$69,$75,$C9,$A1
    .byte $D0,$F1,$4C,$00,$01,$68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A
    .byte $41,$38,$E9,$02,$8D,$09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01
    .byte $8D,$07,$41,$68,$8D,$1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC
    .byte $FF,$A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6
    .byte $0D,$BD,$00,$06,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60
    .byte $A4,$0D,$B9,$00,$06,$E6,$0D,$60
RandomNext:
    LDA RandomSeed              ; E0C8
    ASL A                       ; E0CA
    ASL A                       ; E0CB
    STA $0F                     ; E0CC
    ASL A                       ; E0CE
    ASL A                       ; E0CF
    CLC                         ; E0D0
    ADC $0F                     ; E0D1
    SEC                         ; E0D3
    ADC RandomSeed              ; E0D4
    STA RandomSeed              ; E0D6
    RTS                         ; E0D8
CopyMemory:
    LDY #$00                    ; E0D9
LE0DB:
    LDA ($04),Y                 ; E0DB
    STA ($02),Y                 ; E0DD
    LDA $04                     ; E0DF
    CLC                         ; E0E1
    ADC #$01                    ; E0E2
    STA $04                     ; E0E4
    LDA $05                     ; E0E6
    ADC #$00                    ; E0E8
    STA $05                     ; E0EA
    LDA $02                     ; E0EC
    CLC                         ; E0EE
    ADC #$01                    ; E0EF
    STA $02                     ; E0F1
    LDA $03                     ; E0F3
    ADC #$00                    ; E0F5
    STA $03                     ; E0F7
    LDA $06                     ; E0F9
    SEC                         ; E0FB
    SBC #$01                    ; E0FC
    STA $06                     ; E0FE
    LDA $07                     ; E100
    SBC #$00                    ; E102
    STA $07                     ; E104
    LDA $06                     ; E106
    ORA $07                     ; E108
    BNE LE0DB                   ; E10A
    RTS                         ; E10C
FillMemory:
    LDY #$00                    ; E10D
LE10F:
    LDA $00                     ; E10F
    STA ($02),Y                 ; E111
    LDA $02                     ; E113
    CLC                         ; E115
    ADC #$01                    ; E116
    STA $02                     ; E118
    LDA $03                     ; E11A
    ADC #$00                    ; E11C
    STA $03                     ; E11E
    LDA $06                     ; E120
    SEC                         ; E122
    SBC #$01                    ; E123
    STA $06                     ; E125
    LDA $07                     ; E127
    SBC #$00                    ; E129
    STA $07                     ; E12B
    LDA $06                     ; E12D
    ORA $07                     ; E12F
    BNE LE10F                   ; E131
    RTS                         ; E133
WaitNMI:
    LDA FrameCounter            ; E134
LE136:
    CMP FrameCounter            ; E136
    BEQ LE136                   ; E138
    RTS                         ; E13A
WaitVBlankStart:
    LDA PPUSTATUS               ; E13B
    BMI WaitVBlankStart         ; E13E
LE140:
    LDA PPUSTATUS               ; E140
    BPL LE140                   ; E143
    RTS                         ; E145
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
UploadPalette:
    LDA PPUCTRL_Shadow          ; E151
    AND #$7F                    ; E153
    AND #$FB                    ; E155
    STA PPUCTRL                 ; E157
    LDA #$3F                    ; E15A
    STA PPUADDR                 ; E15C
    LDA #$00                    ; E15F
    STA PPUADDR                 ; E161
    LDA #$0F                    ; E164
    STA VT_DMACTRL              ; E166
    LDA #$04                    ; E169
    STA OAMDMA                  ; E16B
    RTS                         ; E16E
    .byte $A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$A9,$3F,$8D,$06,$20,$A9,$01
    .byte $8D,$06,$20,$A9,$0F,$8D,$34,$40,$A9,$04,$8D,$14,$40,$A9,$3F,$8D
    .byte $06,$20,$A9,$FF,$8D,$06,$20,$AD,$FF,$04,$8D,$07,$20,$60
FlushVramQueue:
    LDY VramQueueRead           ; E19D
    CPY VramQueueWrite          ; E19F
    BEQ LE1E8                   ; E1A1
LE1A3:
    LDA VramQueue,Y             ; E1A3
    STA PPUADDR                 ; E1A6
    INY                         ; E1A9
    LDA VramQueue,Y             ; E1AA
    STA PPUADDR                 ; E1AD
    INY                         ; E1B0
    LDA VramQueue,Y             ; E1B1
    AND #$80                    ; E1B4
    BEQ LE1C1                   ; E1B6
    .byte $A5,$18,$29,$7F,$09,$04,$8D,$00,$20
LE1C1:
    LDA VramQueue,Y             ; E1C1
    AND #$40                    ; E1C4
    BEQ LE1D1                   ; E1C6
    LDA PPUCTRL_Shadow          ; E1C8
    AND #$7F                    ; E1CA
    AND #$FB                    ; E1CC
    STA PPUCTRL                 ; E1CE
LE1D1:
    LDA VramQueue,Y             ; E1D1
    AND #$3F                    ; E1D4
    TAX                         ; E1D6
    INY                         ; E1D7
LE1D8:
    LDA VramQueue,Y             ; E1D8
    STA PPUDATA                 ; E1DB
    INY                         ; E1DE
    DEX                         ; E1DF
    BPL LE1D8                   ; E1E0
    CPY VramQueueWrite          ; E1E2
    BNE LE1A3                   ; E1E4
    STY VramQueueRead           ; E1E6
LE1E8:
    RTS                         ; E1E8
JumpTableA:
    ASL A                       ; E1E9
    TAY                         ; E1EA
    INY                         ; E1EB
    PLA                         ; E1EC
    STA $04                     ; E1ED
    PLA                         ; E1EF
    STA $05                     ; E1F0
    LDA ($04),Y                 ; E1F2
    STA $02                     ; E1F4
    INY                         ; E1F6
    LDA ($04),Y                 ; E1F7
    STA $03                     ; E1F9
    JMP ($0002)                 ; E1FB
SetStateMajor:
    STA StateMajor              ; E1FE
    LDA #$00                    ; E200
    STA StateMinor              ; E202
    RTS                         ; E204
    .byte $A5,$2F,$29,$F0,$18,$69,$10,$85,$2F,$A9,$00,$85,$2E,$60,$E6,$2F
    .byte $A9,$00,$85,$2E,$60,$85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85
    .byte $2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E22A
    LSR A                       ; E22C
    STA VT_PRG_8000             ; E22D
    RTS                         ; E230
MapRomA000:
    LDA AddrA000Bank            ; E231
    LSR A                       ; E233
    STA VT_PRG_A000             ; E234
    RTS                         ; E237
WriteChrBanks:
    LDA ChrBank0000             ; E238
    STA VT_CHR_0000             ; E23A
    LDA ChrBank0800             ; E23D
    STA VT_CHR_0800             ; E23F
    LDA ChrBank1000             ; E242
    STA VT_CHR_1000             ; E244
    LDA ChrBank1400             ; E247
    STA VT_CHR_1400             ; E249
    LDA ChrBank1800             ; E24C
    STA VT_CHR_1800             ; E24E
    LDA ChrBank1C00             ; E251
    STA VT_CHR_1C00             ; E253
    RTS                         ; E256
BiosKeyFun:
    JSR ReadPadsTwice           ; E257
    RTS                         ; E25A
ReadPadsTwice:
    LDX #$00                    ; E25B
    JSR ReadPadsRaw             ; E25D
    LDX #$02                    ; E260
    JSR ReadPadsRaw             ; E262
    LDA $00                     ; E265
    CMP $02                     ; E267
    BNE ClearPads               ; E269
    LDA $01                     ; E26B
    CMP $03                     ; E26D
    BNE ClearPads               ; E26F
    LDX #$00                    ; E271
    JSR UpdatePadEdges          ; E273
    INX                         ; E276
UpdatePadEdges:
    LDA $00,X                   ; E277
    STA $0F                     ; E279
    EOR PadHeld,X               ; E27B
    AND $00,X                   ; E27D
    STA PadPressed,X            ; E27F
    LDA $0F                     ; E281
    STA PadHeld,X               ; E283
    RTS                         ; E285
ClearPads:
    LDA #$00                    ; E286
    STA PadHeld                 ; E288
    STA PadHeld2                ; E28A
    STA PadPressed              ; E28C
    STA PadPressed2             ; E28E
    RTS                         ; E290
ReadPadsRaw:
    LDA #$01                    ; E291
    STA JOY1                    ; E293
    LDA #$00                    ; E296
    STA JOY1                    ; E298
    LDY #$08                    ; E29B
LE29D:
    LDA JOY1                    ; E29D
    AND #$01                    ; E2A0
    STA $04                     ; E2A2
    LSR A                       ; E2A4
    ORA $04                     ; E2A5
    LSR A                       ; E2A7
    ROL $00,X                   ; E2A8
    LDA JOY2                    ; E2AA
    AND #$01                    ; E2AD
    STA $05                     ; E2AF
    LSR A                       ; E2B1
    ORA $05                     ; E2B2
    LSR A                       ; E2B4
    ROL $01,X                   ; E2B5
    DEY                         ; E2B7
    BNE LE29D                   ; E2B8
    RTS                         ; E2BA
LE2BB:
    RTS                         ; E2BB
NmiVramBurst:
    LDA $87                     ; E2BC
    AND #$10                    ; E2BE
    BEQ LE2BB                   ; E2C0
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
LE365:
    RTS                         ; E365
LE366:
    LDA $87                     ; E366
    AND #$20                    ; E368
    BEQ LE365                   ; E36A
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
    .byte $0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60,$20,$0A
    .byte $E4,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03,$C8,$A9
    .byte $01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99,$00,$03
    .byte $C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; E470
    STA $00                     ; E472
    LDA #$00                    ; E474
    STA $02                     ; E476
    LDA #$04                    ; E478
    STA $03                     ; E47A
    LDA #$40                    ; E47C
    STA $06                     ; E47E
    LDA #$00                    ; E480
    STA $07                     ; E482
    JSR FillMemory              ; E484
    RTS                         ; E487
LE488:
    LDX IRQEnable               ; E488
    BEQ LE494                   ; E48A
    .byte $A5,$1F,$8D,$01,$41,$8D,$02,$41
LE494:
    LDA #$00                    ; E494
    STA VT_TIMER_IRQOFF,X       ; E496
    RTS                         ; E499
    .incbin "baserom.bin", $0FE49A, $050A   ; 0% read by CPU
HandlePause:
    LDA $3F                     ; E9A4
    BEQ LE9AD                   ; E9A6
    CMP #$FF                    ; E9A8
    BNE LE9BB                   ; E9AA
    RTS                         ; E9AC
LE9AD:
    LDA PadPressed              ; E9AD
    AND #$10                    ; E9AF
    BEQ LE9DD                   ; E9B1
    JSR $A682                   ; E9B3
    LDA #$FF                    ; E9B6
    STA $3F                     ; E9B8
    RTS                         ; E9BA
LE9BB:
    LDA NMIFlag                 ; E9BB
    ORA #$80                    ; E9BD
    STA NMIFlag                 ; E9BF
    JSR ClrACTFun               ; E9C1
    JSR BiosKeyFun              ; E9C4
    JSR DrawObjects             ; E9C7
    LDA NMIFlag                 ; E9CA
    AND #$7F                    ; E9CC
    STA NMIFlag                 ; E9CE
    JSR WaitNMI                 ; E9D0
    LDA PadPressed              ; E9D3
    AND #$10                    ; E9D5
    BEQ LE9BB                   ; E9D7
    .byte $A9,$00,$85,$3F
LE9DD:
    RTS                         ; E9DD
    .byte $20,$70,$E4,$60
LE9E2:
    RTS                         ; E9E2
EVTCVTFun:
    LDA $0A28,X                 ; E9E3
    AND #$80                    ; E9E6
    BEQ LE9E2                   ; E9E8
    LDA $0800,X                 ; E9EA
    ASL A                       ; E9ED
    TAY                         ; E9EE
    LDA $A001,Y                 ; E9EF
    STA $02                     ; E9F2
    LDA $A002,Y                 ; E9F4
    STA $03                     ; E9F7
    BCC LEA05                   ; E9F9
    .byte $B9,$01,$A1,$85,$02,$B9,$02,$A1,$85,$03
LEA05:
    LDA $0830,X                 ; EA05
    AND #$F0                    ; EA08
    LSR A                       ; EA0A
    LSR A                       ; EA0B
    LSR A                       ; EA0C
    CLC                         ; EA0D
    ADC $02                     ; EA0E
    STA $02                     ; EA10
    LDA $03                     ; EA12
    ADC #$00                    ; EA14
    STA $03                     ; EA16
    LDY #$00                    ; EA18
    LDA ($02),Y                 ; EA1A
    STA $04                     ; EA1C
    INY                         ; EA1E
    LDA ($02),Y                 ; EA1F
    STA $05                     ; EA21
    LDA $0830,X                 ; EA23
    AND #$0F                    ; EA26
    ASL A                       ; EA28
    TAY                         ; EA29
    LDA ($04),Y                 ; EA2A
    STA $02                     ; EA2C
    INY                         ; EA2E
    LDA ($04),Y                 ; EA2F
    STA $03                     ; EA31
    LDA $0818,X                 ; EA33
    ASL A                       ; EA36
    TAY                         ; EA37
    BCC LEA41                   ; EA38
    .byte $A5,$03,$18,$69,$01,$85,$03
LEA41:
    LDA ($02),Y                 ; EA41
    STA $04                     ; EA43
    INY                         ; EA45
    LDA ($02),Y                 ; EA46
    STA $05                     ; EA48
    LDY #$00                    ; EA4A
    LDA ($04),Y                 ; EA4C
    STA $0B30,X                 ; EA4E
    INY                         ; EA51
    LDA ($04),Y                 ; EA52
    STA $0B48,X                 ; EA54
    INY                         ; EA57
    LDA ($04),Y                 ; EA58
    STA $0950,X                 ; EA5A
    INY                         ; EA5D
    LDA ($04),Y                 ; EA5E
    STA EVTParent,X             ; EA60
    INY                         ; EA63
    LDA $0A28,X                 ; EA64
    AND #$20                    ; EA67
    BNE LEA82                   ; EA69
    LDA #$00                    ; EA6B
    STA $0CE0,X                 ; EA6D
    STA $0CF8,X                 ; EA70
    STA $0D10,X                 ; EA73
    STA $0D28,X                 ; EA76
    STA $0D40,X                 ; EA79
    STA $0D58,X                 ; EA7C
    JSR SetObjectSpeed          ; EA7F
LEA82:
    LDA $0A28,X                 ; EA82
    AND #$10                    ; EA85
    BNE LEA93                   ; EA87
    LDA #$00                    ; EA89
    STA $0938,X                 ; EA8B
    LDA #$00                    ; EA8E
    STA $0968,X                 ; EA90
LEA93:
    LDA $04                     ; EA93
    CLC                         ; EA95
    ADC #$08                    ; EA96
    STA $0B00,X                 ; EA98
    LDA $05                     ; EA9B
    ADC #$00                    ; EA9D
    STA $0B18,X                 ; EA9F
    LDA #$40                    ; EAA2
    STA $0A28,X                 ; EAA4
    LDA #$FF                    ; EAA7
    STA $0908,X                 ; EAA9
    RTS                         ; EAAC
LEAAD:
    LDA $0B30,X                 ; EAAD
    STA $04                     ; EAB0
    LDA $0B48,X                 ; EAB2
    STA $05                     ; EAB5
    JMP ($0004)                 ; EAB7
    .byte $60
ClearObject:
    LDA #$FF                    ; EABB
    STA $0800,X                 ; EABD
    LDA #$FF                    ; EAC0
    STA $0DD0,X                 ; EAC2
    LDA #$FF                    ; EAC5
    STA $0908,X                 ; EAC7
    LDA #$00                    ; EACA
    STA $0AB8,X                 ; EACC
    LDA #$00                    ; EACF
    STA $0AD0,X                 ; EAD1
    LDA #$00                    ; EAD4
    STA $0A58,X                 ; EAD6
    LDA #$00                    ; EAD9
    STA $0830,X                 ; EADB
    LDA #$00                    ; EADE
    STA $0B90,X                 ; EAE0
    LDA #$00                    ; EAE3
    STA $0BA8,X                 ; EAE5
    LDA #$00                    ; EAE8
    STA $0BC0,X                 ; EAEA
    LDA #$00                    ; EAED
    STA $0BD8,X                 ; EAEF
    LDA #$00                    ; EAF2
    STA $0A28,X                 ; EAF4
    RTS                         ; EAF7
EVTActFun:
    LDA $0B00,X                 ; EAF8
    STA $04                     ; EAFB
    LDA $0B18,X                 ; EAFD
    STA $05                     ; EB00
    LDA $0968,X                 ; EB02
    TAY                         ; EB05
    LDA ($04),Y                 ; EB06
    CMP $0908,X                 ; EB08
    BEQ LEB34                   ; EB0B
    LDA $0C20,X                 ; EB0D
    AND #$08                    ; EB10
    BEQ LEB1B                   ; EB12
    LDA $0908,X                 ; EB14
    CMP #$FF                    ; EB17
    BNE LEB2F                   ; EB19
LEB1B:
    LDA NMIFlag                 ; EB1B
    AND #$08                    ; EB1D
    BNE LEB34                   ; EB1F
    LDA NMIFlag                 ; EB21
    ORA #$08                    ; EB23
    STA NMIFlag                 ; EB25
    LDA $0AB8,X                 ; EB27
    ORA #$80                    ; EB2A
    STA $0AB8,X                 ; EB2C
LEB2F:
    LDA ($04),Y                 ; EB2F
    STA $0908,X                 ; EB31
LEB34:
    LDA $0A28,X                 ; EB34
    AND #$10                    ; EB37
    BNE LEB5B                   ; EB39
    LDA $0938,X                 ; EB3B
    CLC                         ; EB3E
    ADC #$01                    ; EB3F
    CMP $0950,X                 ; EB41
    BCC LEB58                   ; EB44
    LDA $0968,X                 ; EB46
    CLC                         ; EB49
    ADC #$01                    ; EB4A
    CMP EVTParent,X             ; EB4C
    BCC LEB53                   ; EB4F
    LDA #$00                    ; EB51
LEB53:
    STA $0968,X                 ; EB53
    LDA #$00                    ; EB56
LEB58:
    STA $0938,X                 ; EB58
LEB5B:
    RTS                         ; EB5B
EVTPosiFun:
    LDA $0A28,X                 ; EB5C
    AND #$20                    ; EB5F
    BNE LEB72                   ; EB61
    LDA $0A58,X                 ; EB63
    AND #$7F                    ; EB66
    AND FrameCounter            ; EB68
    BNE LEB72                   ; EB6A
    JSR MoveObjectY             ; EB6C
    JSR MoveObjectX             ; EB6F
LEB72:
    RTS                         ; EB72
MoveObjectY:
    LDA $0920,X                 ; EB73
    AND #$10                    ; EB76
    BNE LEBE0                   ; EB78
    LDA $0CE0,X                 ; EB7A
    CLC                         ; EB7D
    ADC $0998,X                 ; EB7E
    STA $0998,X                 ; EB81
    LDA $09B0,X                 ; EB84
    ADC $0CF8,X                 ; EB87
    STA $09B0,X                 ; EB8A
    LDA $09C8,X                 ; EB8D
    ADC $0D10,X                 ; EB90
    STA $09C8,X                 ; EB93
    LDA $0848,X                 ; EB96
    CLC                         ; EB99
    ADC $0998,X                 ; EB9A
    STA $0848,X                 ; EB9D
    LDA $09B0,X                 ; EBA0
    ADC #$00                    ; EBA3
    STA $0C68,X                 ; EBA5
    LDA $09C8,X                 ; EBA8
    ADC #$00                    ; EBAB
    STA $0C80,X                 ; EBAD
    LDA $0920,X                 ; EBB0
    AND #$04                    ; EBB3
    BEQ LEBCC                   ; EBB5
    .byte $BD,$68,$0C,$49,$FF,$18,$69,$01,$9D,$68,$0C,$BD,$80,$0C,$49,$FF
    .byte $69,$00,$9D,$80,$0C
LEBCC:
    LDA $0860,X                 ; EBCC
    CLC                         ; EBCF
    ADC $0C68,X                 ; EBD0
    STA $0860,X                 ; EBD3
    LDA $0878,X                 ; EBD6
    ADC $0C80,X                 ; EBD9
    STA $0878,X                 ; EBDC
    RTS                         ; EBDF
LEBE0:
    LDA $0848,X                 ; EBE0
    CLC                         ; EBE3
    ADC $0998,X                 ; EBE4
    STA $0848,X                 ; EBE7
    LDA $09B0,X                 ; EBEA
    ADC #$00                    ; EBED
    STA $0C68,X                 ; EBEF
    STA $09B0,X                 ; EBF2
    LDA $09C8,X                 ; EBF5
    ADC #$00                    ; EBF8
    STA $0C80,X                 ; EBFA
    STA $09C8,X                 ; EBFD
    LDA $0920,X                 ; EC00
    AND #$04                    ; EC03
    BEQ LEC1C                   ; EC05
    LDA $0C68,X                 ; EC07
    EOR #$FF                    ; EC0A
    CLC                         ; EC0C
    ADC #$01                    ; EC0D
    STA $0C68,X                 ; EC0F
    LDA $0C80,X                 ; EC12
    EOR #$FF                    ; EC15
    ADC #$00                    ; EC17
    STA $0C80,X                 ; EC19
LEC1C:
    LDA $0860,X                 ; EC1C
    CLC                         ; EC1F
    ADC $0C68,X                 ; EC20
    STA $0860,X                 ; EC23
    LDA $0878,X                 ; EC26
    ADC $0C80,X                 ; EC29
    STA $0878,X                 ; EC2C
    RTS                         ; EC2F
MoveObjectX:
    LDA $0920,X                 ; EC30
    AND #$08                    ; EC33
    BNE LEC9D                   ; EC35
    LDA $0D28,X                 ; EC37
    CLC                         ; EC3A
    ADC $09E0,X                 ; EC3B
    STA $09E0,X                 ; EC3E
    LDA $09F8,X                 ; EC41
    ADC $0D40,X                 ; EC44
    STA $09F8,X                 ; EC47
    LDA $0A10,X                 ; EC4A
    ADC $0D58,X                 ; EC4D
    STA $0A10,X                 ; EC50
    LDA EVTDispY,X              ; EC53
    CLC                         ; EC56
    ADC $09E0,X                 ; EC57
    STA EVTDispY,X              ; EC5A
    LDA $09F8,X                 ; EC5D
    ADC #$00                    ; EC60
    STA $0CB0,X                 ; EC62
    LDA $0A10,X                 ; EC65
    ADC #$00                    ; EC68
    STA $0CC8,X                 ; EC6A
    LDA $0920,X                 ; EC6D
    AND #$02                    ; EC70
    BEQ LEC89                   ; EC72
    .byte $BD,$B0,$0C,$49,$FF,$18,$69,$01,$9D,$B0,$0C,$BD,$C8,$0C,$49,$FF
    .byte $69,$00,$9D,$C8,$0C
LEC89:
    LDA $08A8,X                 ; EC89
    CLC                         ; EC8C
    ADC $0CB0,X                 ; EC8D
    STA $08A8,X                 ; EC90
    LDA $08C0,X                 ; EC93
    ADC $0CC8,X                 ; EC96
    STA $08C0,X                 ; EC99
    RTS                         ; EC9C
LEC9D:
    LDA EVTDispY,X              ; EC9D
    CLC                         ; ECA0
    ADC $09E0,X                 ; ECA1
    STA EVTDispY,X              ; ECA4
    LDA $09F8,X                 ; ECA7
    ADC #$00                    ; ECAA
    STA $0CB0,X                 ; ECAC
    STA $09F8,X                 ; ECAF
    LDA $0A10,X                 ; ECB2
    ADC #$00                    ; ECB5
    STA $0CC8,X                 ; ECB7
    STA $0A10,X                 ; ECBA
    LDA $0920,X                 ; ECBD
    AND #$02                    ; ECC0
    BEQ LECD9                   ; ECC2
    LDA $0CB0,X                 ; ECC4
    EOR #$FF                    ; ECC7
    CLC                         ; ECC9
    ADC #$01                    ; ECCA
    STA $0CB0,X                 ; ECCC
    LDA $0CC8,X                 ; ECCF
    EOR #$FF                    ; ECD2
    ADC #$00                    ; ECD4
    STA $0CC8,X                 ; ECD6
LECD9:
    LDA $08A8,X                 ; ECD9
    CLC                         ; ECDC
    ADC $0CB0,X                 ; ECDD
    STA $08A8,X                 ; ECE0
    LDA $08C0,X                 ; ECE3
    ADC $0CC8,X                 ; ECE6
    STA $08C0,X                 ; ECE9
    RTS                         ; ECEC
LECED:
    LDA #$00                    ; ECED
    STA $0CE0,X                 ; ECEF
    STA $0CF8,X                 ; ECF2
    STA $0D10,X                 ; ECF5
    RTS                         ; ECF8
    .byte $A9,$00,$9D,$28,$0D,$9D,$40,$0D,$9D,$58,$0D,$60,$20,$ED,$EC,$20
    .byte $ED,$EC,$60,$A9,$00,$9D,$98,$09,$9D,$B0,$09,$9D,$C8,$09,$60
LED18:
    LDA #$00                    ; ED18
    STA $09E0,X                 ; ED1A
    STA $09F8,X                 ; ED1D
    STA $0A10,X                 ; ED20
    RTS                         ; ED23
    .byte $20,$0C,$ED,$20,$0C,$ED,$60,$BD,$60,$08,$38,$FD,$68,$0C,$9D,$60
    .byte $08,$60,$BD,$A8,$08,$38,$FD,$B0,$0C,$9D,$A8,$08,$60,$20,$2B,$ED
    .byte $20,$36,$ED,$60
SetObjectSpeed:
    LDA #$00                    ; ED48
    STA $09C8,X                 ; ED4A
    LDA ($04),Y                 ; ED4D
    STA $0998,X                 ; ED4F
    INY                         ; ED52
    LDA ($04),Y                 ; ED53
    STA $09B0,X                 ; ED55
    BPL LED5F                   ; ED58
    LDA #$FF                    ; ED5A
    STA $09C8,X                 ; ED5C
LED5F:
    INY                         ; ED5F
    LDA #$00                    ; ED60
    STA $0A10,X                 ; ED62
    LDA ($04),Y                 ; ED65
    STA $09E0,X                 ; ED67
    INY                         ; ED6A
    LDA ($04),Y                 ; ED6B
    STA $09F8,X                 ; ED6D
    BPL LED77                   ; ED70
    LDA #$FF                    ; ED72
    STA $0A10,X                 ; ED74
LED77:
    INY                         ; ED77
    RTS                         ; ED78
LED79:
    LDX #$00                    ; ED79
LED7B:
    JSR ClearObject             ; ED7B
    INX                         ; ED7E
    CPX #$18                    ; ED7F
    BNE LED7B                   ; ED81
    JSR ClrACTFun               ; ED83
    LDX #$00                    ; ED86
LED88:
    LDA #$FF                    ; ED88
    STA $0201,X                 ; ED8A
    TXA                         ; ED8D
    CLC                         ; ED8E
    ADC #$04                    ; ED8F
    TAX                         ; ED91
    BNE LED88                   ; ED92
    RTS                         ; ED94
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$69,$01,$85,$04,$A5,$05,$69,$C0,$85,$05,$A0,$00,$20,$48,$ED
    .byte $60
SpawnObjectSlot0:
    LDA #$00                    ; EDB6
    STA $06                     ; EDB8
    LDA #$01                    ; EDBA
    STA $07                     ; EDBC
    JSR SpawnObject             ; EDBE
    RTS                         ; EDC1
LEDC2:
    LDA #$01                    ; EDC2
    STA $06                     ; EDC4
    LDA #$08                    ; EDC6
    STA $07                     ; EDC8
    JSR SpawnObject             ; EDCA
    RTS                         ; EDCD
LEDCE:
    LDA #$08                    ; EDCE
    STA $06                     ; EDD0
    LDA #$18                    ; EDD2
    STA $07                     ; EDD4
    JSR SpawnObject             ; EDD6
    RTS                         ; EDD9
    .byte $A9,$18,$85,$06,$A9,$18,$85,$07,$20,$FE,$ED,$60,$A9,$18,$85,$06
    .byte $A9,$18,$85,$07,$20,$FE,$ED,$60,$A9,$18,$85,$06,$A9,$18,$85,$07
    .byte $20,$FE,$ED,$60
SpawnObject:
    STX $16                     ; EDFE
    LDX $06                     ; EE00
LEE02:
    LDA $0800,X                 ; EE02
    CMP #$FF                    ; EE05
    BNE LEE10                   ; EE07
    JSR InitObject              ; EE09
    LDX $16                     ; EE0C
    SEC                         ; EE0E
    RTS                         ; EE0F
LEE10:
    INX                         ; EE10
    CPX $07                     ; EE11
    BNE LEE02                   ; EE13
    .byte $A6,$16,$18,$60
InitObject:
    LDY #$00                    ; EE19
    LDA ($04),Y                 ; EE1B
    STA $0800,X                 ; EE1D
    INY                         ; EE20
    LDA ($04),Y                 ; EE21
    STA $0818,X                 ; EE23
    INY                         ; EE26
    LDA ($04),Y                 ; EE27
    STA $0830,X                 ; EE29
    INY                         ; EE2C
    LDA ($04),Y                 ; EE2D
    STA $0A70,X                 ; EE2F
    INY                         ; EE32
    LDA ($04),Y                 ; EE33
    STA $0860,X                 ; EE35
    INY                         ; EE38
    LDA ($04),Y                 ; EE39
    STA $0878,X                 ; EE3B
    INY                         ; EE3E
    LDA ($04),Y                 ; EE3F
    STA $08A8,X                 ; EE41
    INY                         ; EE44
    LDA ($04),Y                 ; EE45
    STA $08C0,X                 ; EE47
    INY                         ; EE4A
    LDA ($04),Y                 ; EE4B
    STA $0AB8,X                 ; EE4D
    INY                         ; EE50
    LDA ($04),Y                 ; EE51
    STA $0920,X                 ; EE53
    INY                         ; EE56
    LDA ($04),Y                 ; EE57
    STA $0A88,X                 ; EE59
    INY                         ; EE5C
    LDA ($04),Y                 ; EE5D
    STA EVTPROBank,X            ; EE5F
    INY                         ; EE62
    LDA ($04),Y                 ; EE63
    STA $0BF0,X                 ; EE65
    INY                         ; EE68
    LDA ($04),Y                 ; EE69
    STA $0C08,X                 ; EE6B
    INY                         ; EE6E
    LDA ($04),Y                 ; EE6F
    AND #$F0                    ; EE71
    ASL A                       ; EE73
    STA $0C20,X                 ; EE74
    LDA ($04),Y                 ; EE77
    AND #$08                    ; EE79
    ORA $0C20,X                 ; EE7B
    ORA #$01                    ; EE7E
    STA $0C20,X                 ; EE80
    INY                         ; EE83
    LDA ($04),Y                 ; EE84
    STA $0C38,X                 ; EE86
    LDA $16                     ; EE89
    STA $0A40,X                 ; EE8B
    LDA #$80                    ; EE8E
    STA $0A28,X                 ; EE90
    RTS                         ; EE93
LEE94:
    LDA $0968,X                 ; EE94
    CLC                         ; EE97
    ADC #$01                    ; EE98
    CMP EVTParent,X             ; EE9A
    BNE LEEA8                   ; EE9D
    LDA $0938,X                 ; EE9F
    CLC                         ; EEA2
    ADC #$01                    ; EEA3
    CMP $0950,X                 ; EEA5
LEEA8:
    RTS                         ; EEA8
    .byte $BD,$98,$09,$1D,$B0,$09,$1D,$C8,$09,$1D,$E0,$09,$1D,$F8,$09,$1D
    .byte $10,$0A,$60
LEEBC:
    RTS                         ; EEBC
    .incbin "baserom.bin", $0FEEBD, $0683   ; 0% read by CPU
DrawObjects:
    LDA NMIFlag                 ; F540
    ORA #$20                    ; F542
    STA NMIFlag                 ; F544
    LDX #$00                    ; F546
    STX $16                     ; F548
LF54A:
    LDX $16                     ; F54A
    LDA $0A28,X                 ; F54C
    AND #$C0                    ; F54F
    BEQ LF5A4                   ; F551
    LDA $0908,X                 ; F553
    CMP #$FF                    ; F556
    BEQ LF5A4                   ; F558
    LDA $0A58,X                 ; F55A
    AND #$80                    ; F55D
    BNE LF581                   ; F55F
    LDA $0860,X                 ; F561
    SEC                         ; F564
    SBC $8C                     ; F565
    STA $08D8,X                 ; F567
    LDA $0878,X                 ; F56A
    SBC $8D                     ; F56D
    BNE LF5A4                   ; F56F
    LDA $08A8,X                 ; F571
    SEC                         ; F574
    SBC $8E                     ; F575
    STA $08F0,X                 ; F577
    LDA $08C0,X                 ; F57A
    SBC $8F                     ; F57D
    BNE LF5A4                   ; F57F
LF581:
    LDA $08D8,X                 ; F581
    STA $0E06                   ; F584
    LDA $08F0,X                 ; F587
    STA $0E08                   ; F58A
    LDA $0920,X                 ; F58D
    STA $0E0B                   ; F590
    LDA $0C20,X                 ; F593
    STA $0E10                   ; F596
    LDA $0C08,X                 ; F599
    STA Addr8000Bank            ; F59C
    JSR MapRom8000              ; F59E
    JSR LF5B4                   ; F5A1
LF5A4:
    LDX $16                     ; F5A4
    INX                         ; F5A6
    STX $16                     ; F5A7
    CPX #$18                    ; F5A9
    BNE LF54A                   ; F5AB
    LDA NMIFlag                 ; F5AD
    AND #$DF                    ; F5AF
    STA NMIFlag                 ; F5B1
    RTS                         ; F5B3
LF5B4:
    LDA $0908,X                 ; F5B4
    ASL A                       ; F5B7
    TAY                         ; F5B8
    LDA $8001,Y                 ; F5B9
    STA $04                     ; F5BC
    LDA $8002,Y                 ; F5BE
    STA $05                     ; F5C1
    BCC LF5CF                   ; F5C3
    LDA $8101,Y                 ; F5C5
    STA $04                     ; F5C8
    LDA $8102,Y                 ; F5CA
    STA $05                     ; F5CD
LF5CF:
    LDA $0AB8,X                 ; F5CF
    AND #$80                    ; F5D2
    BEQ LF5E7                   ; F5D4
    JSR SetObjectChrBanks       ; F5D6
    JSR SetObjectPalettes       ; F5D9
    JSR SetObjectHitbox         ; F5DC
    LDA $0AB8,X                 ; F5DF
    AND #$7F                    ; F5E2
    STA $0AB8,X                 ; F5E4
LF5E7:
    JSR DrawObjectSprites       ; F5E7
    RTS                         ; F5EA
SetObjectHitbox:
    LDY #$0A                    ; F5EB
    LDA ($04),Y                 ; F5ED
    STA $0B90,X                 ; F5EF
    INY                         ; F5F2
    LDA ($04),Y                 ; F5F3
    STA $0BA8,X                 ; F5F5
    INY                         ; F5F8
    LDA ($04),Y                 ; F5F9
    STA $0BC0,X                 ; F5FB
    INY                         ; F5FE
    LDA ($04),Y                 ; F5FF
    STA $0BD8,X                 ; F601
    INY                         ; F604
    LDA ($04),Y                 ; F605
    STA $0D70,X                 ; F607
    INY                         ; F60A
    LDA ($04),Y                 ; F60B
    STA $0D88,X                 ; F60D
    INY                         ; F610
    LDA ($04),Y                 ; F611
    STA $0DA0,X                 ; F613
    INY                         ; F616
    LDA ($04),Y                 ; F617
    STA $0DB8,X                 ; F619
    RTS                         ; F61C
SetObjectChrBanks:
    LDY #$00                    ; F61D
    LDA ($04),Y                 ; F61F
    STA $00                     ; F621
    INY                         ; F623
    LDA ($04),Y                 ; F624
    STA $01                     ; F626
    LSR $01                     ; F628
    ROR $00                     ; F62A
    LSR $01                     ; F62C
    ROR $00                     ; F62E
    LSR $01                     ; F630
    ROR $00                     ; F632
    LSR $01                     ; F634
    ROR $00                     ; F636
    LSR $01                     ; F638
    ROR $00                     ; F63A
    LSR $01                     ; F63C
    ROR $00                     ; F63E
    LDA Reg2010_Shadow          ; F640
    AND #$08                    ; F642
    BEQ LF651                   ; F644
    .byte $A5,$48,$0A,$18,$69,$08,$18,$65,$00,$85,$00
LF651:
    LDA Reg2010_Shadow          ; F651
    AND #$08                    ; F653
    BNE LF665                   ; F655
    LDA LaunchChrBase           ; F657
    ASL A                       ; F659
    CLC                         ; F65A
    ADC #$08                    ; F65B
    ASL A                       ; F65D
    ASL A                       ; F65E
    ASL A                       ; F65F
    CLC                         ; F660
    ADC $00                     ; F661
    STA $00                     ; F663
LF665:
    LDA $0E10                   ; F665
    AND #$07                    ; F668
    STA $01                     ; F66A
    LDA $0E10                   ; F66C
    AND #$F0                    ; F66F
    LSR A                       ; F671
    LSR A                       ; F672
    LSR A                       ; F673
    LSR A                       ; F674
    LSR A                       ; F675
    LSR A                       ; F676
    TAY                         ; F677
LF678:
    LDA $00                     ; F678
    STA a:ChrBank1000,Y         ; F67A
    INY                         ; F67D
    TYA                         ; F67E
    AND #$03                    ; F67F
    TAY                         ; F681
    INC $00                     ; F682
    DEC $01                     ; F684
    BNE LF678                   ; F686
    RTS                         ; F688
SetObjectPalettes:
    LDX #$00                    ; F689
    LDY #$02                    ; F68B
    STY $03                     ; F68D
SetObjectPalettesNext:
    LDY $03                     ; F68F
    LDA ($04),Y                 ; F691
    STA $00                     ; F693
    INY                         ; F695
    LDA ($04),Y                 ; F696
    STA $01                     ; F698
    INY                         ; F69A
    STY $03                     ; F69B
    LDA $00                     ; F69D
    ORA $01                     ; F69F
    BNE LF6A6                   ; F6A1
    JMP LF735                   ; F6A3
LF6A6:
    LDA $03                     ; F6A6
    SEC                         ; F6A8
    SBC #$04                    ; F6A9
    ASL A                       ; F6AB
    CLC                         ; F6AC
    ADC #$10                    ; F6AD
    TAX                         ; F6AF
    LDY #$00                    ; F6B0
    INY                         ; F6B2
    INX                         ; F6B3
    LDA ($00),Y                 ; F6B4
    INY                         ; F6B6
    STA PaletteBuffer,X         ; F6B7
    INX                         ; F6BA
    LDA ($00),Y                 ; F6BB
    INY                         ; F6BD
    STA PaletteBuffer,X         ; F6BE
    INX                         ; F6C1
    LDA ($00),Y                 ; F6C2
    INY                         ; F6C4
    STA PaletteBuffer,X         ; F6C5
    INX                         ; F6C8
    TXA                         ; F6C9
    SEC                         ; F6CA
    SBC #$04                    ; F6CB
    CLC                         ; F6CD
    ADC #$20                    ; F6CE
    TAX                         ; F6D0
    LDA ($00),Y                 ; F6D1
    INY                         ; F6D3
    STA PaletteBuffer,X         ; F6D4
    INX                         ; F6D7
    LDA ($00),Y                 ; F6D8
    INY                         ; F6DA
    STA PaletteBuffer,X         ; F6DB
    INX                         ; F6DE
    LDA ($00),Y                 ; F6DF
    INY                         ; F6E1
    STA PaletteBuffer,X         ; F6E2
    INX                         ; F6E5
    LDA ($00),Y                 ; F6E6
    INY                         ; F6E8
    STA PaletteBuffer,X         ; F6E9
    INX                         ; F6EC
    TXA                         ; F6ED
    SEC                         ; F6EE
    SBC #$04                    ; F6EF
    CLC                         ; F6F1
    ADC #$20                    ; F6F2
    TAX                         ; F6F4
    LDA ($00),Y                 ; F6F5
    INY                         ; F6F7
    STA PaletteBuffer,X         ; F6F8
    INX                         ; F6FB
    LDA ($00),Y                 ; F6FC
    INY                         ; F6FE
    STA PaletteBuffer,X         ; F6FF
    INX                         ; F702
    LDA ($00),Y                 ; F703
    INY                         ; F705
    STA PaletteBuffer,X         ; F706
    INX                         ; F709
    LDA ($00),Y                 ; F70A
    INY                         ; F70C
    STA PaletteBuffer,X         ; F70D
    INX                         ; F710
    TXA                         ; F711
    SEC                         ; F712
    SBC #$04                    ; F713
    CLC                         ; F715
    ADC #$20                    ; F716
    TAX                         ; F718
    LDA ($00),Y                 ; F719
    INY                         ; F71B
    STA PaletteBuffer,X         ; F71C
    INX                         ; F71F
    LDA ($00),Y                 ; F720
    INY                         ; F722
    STA PaletteBuffer,X         ; F723
    INX                         ; F726
    LDA ($00),Y                 ; F727
    INY                         ; F729
    STA PaletteBuffer,X         ; F72A
    INX                         ; F72D
    LDA ($00),Y                 ; F72E
    INY                         ; F730
    STA PaletteBuffer,X         ; F731
    INX                         ; F734
LF735:
    LDY $03                     ; F735
    CPY #$0A                    ; F737
    BEQ LF73E                   ; F739
    JMP SetObjectPalettesNext   ; F73B
LF73E:
    LDX $16                     ; F73E
    RTS                         ; F740
DrawObjectSprites:
    LDY #$13                    ; F741
    LDA ($04),Y                 ; F743
    STA $06                     ; F745
    INY                         ; F747
LF748:
    LDX $38                     ; F748
    LDA ($04),Y                 ; F74A
    CLC                         ; F74C
    ADC $0E06                   ; F74D
    STA OAMBuffer,X             ; F750
    INY                         ; F753
    LDA ($04),Y                 ; F754
    CLC                         ; F756
    ADC $0E08                   ; F757
    STA $0203,X                 ; F75A
    INY                         ; F75D
    LDA $0E10                   ; F75E
    AND #$F0                    ; F761
    CLC                         ; F763
    ADC ($04),Y                 ; F764
    STA $0201,X                 ; F766
    INY                         ; F769
    LDA $0E0B                   ; F76A
    AND #$21                    ; F76D
    EOR ($04),Y                 ; F76F
    STA $0202,X                 ; F771
    INY                         ; F774
    LDA $0E08                   ; F775
    SEC                         ; F778
    SBC $0203,X                 ; F779
    BCS LF780                   ; F77C
    EOR #$FF                    ; F77E
LF780:
    CMP #$80                    ; F780
    BCC LF789                   ; F782
    LDA #$F4                    ; F784
    STA OAMBuffer,X             ; F786
LF789:
    LDA $38                     ; F789
    CLC                         ; F78B
    ADC #$C4                    ; F78C
    STA $38                     ; F78E
    DEC $06                     ; F790
    BNE LF748                   ; F792
    RTS                         ; F794
ClrACTFun:
    LDA #$F8                    ; F795
    STA OAMBuffer               ; F797
    STA $0204                   ; F79A
    STA $0208                   ; F79D
    STA $020C                   ; F7A0
    STA $0210                   ; F7A3
    STA $0214                   ; F7A6
    STA $0218                   ; F7A9
    STA $021C                   ; F7AC
    STA $0220                   ; F7AF
    STA $0224                   ; F7B2
    STA $0228                   ; F7B5
    STA $022C                   ; F7B8
    STA $0230                   ; F7BB
    STA $0234                   ; F7BE
    STA $0238                   ; F7C1
    STA $023C                   ; F7C4
    STA $0240                   ; F7C7
    STA $0244                   ; F7CA
    STA $0248                   ; F7CD
    STA $024C                   ; F7D0
    STA $0250                   ; F7D3
    STA $0254                   ; F7D6
    STA $0258                   ; F7D9
    STA $025C                   ; F7DC
    STA $0260                   ; F7DF
    STA $0264                   ; F7E2
    STA $0268                   ; F7E5
    STA $026C                   ; F7E8
    STA $0270                   ; F7EB
    STA $0274                   ; F7EE
    STA $0278                   ; F7F1
    STA $027C                   ; F7F4
    STA $0280                   ; F7F7
    STA $0284                   ; F7FA
    STA $0288                   ; F7FD
    STA $028C                   ; F800
    STA $0290                   ; F803
    STA $0294                   ; F806
    STA $0298                   ; F809
    STA $029C                   ; F80C
    STA $02A0                   ; F80F
    STA $02A4                   ; F812
    STA $02A8                   ; F815
    STA $02AC                   ; F818
    STA $02B0                   ; F81B
    STA $02B4                   ; F81E
    STA $02B8                   ; F821
    STA $02BC                   ; F824
    STA $02C0                   ; F827
    STA $02C4                   ; F82A
    STA $02C8                   ; F82D
    STA $02CC                   ; F830
    STA $02D0                   ; F833
    STA $02D4                   ; F836
    STA $02D8                   ; F839
    STA $02DC                   ; F83C
    STA $02E0                   ; F83F
    STA $02E4                   ; F842
    STA $02E8                   ; F845
    STA $02EC                   ; F848
    STA $02F0                   ; F84B
    STA $02F4                   ; F84E
    STA $02F8                   ; F851
    STA $02FC                   ; F854
    LDA $38                     ; F857
    CLC                         ; F859
    ADC #$4C                    ; F85A
    STA $38                     ; F85C
    RTS                         ; F85E
    .byte $0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85,$05,$90,$0A,$B9,$01
    .byte $81,$85,$04,$B9,$02,$81,$85,$05,$20,$41,$F7,$60,$20,$88,$F8,$20
    .byte $90,$F8,$20,$98,$F8,$20,$A0,$F8,$60,$A0,$00,$A2,$00,$20,$A8,$F8
    .byte $60,$A0,$10,$A2,$04,$20,$A8,$F8,$60,$A0,$20,$A2,$08,$20,$A8,$F8
    .byte $60,$A0,$30,$A2,$0C,$20,$A8,$F8,$60,$B1,$04,$9D,$10,$04,$C8,$B1
    .byte $04,$9D,$11,$04,$C8,$B1,$04,$9D,$12,$04,$C8,$B1,$04,$9D,$13,$04
    .byte $C8,$B1,$04,$9D,$30,$04,$C8,$B1,$04,$9D,$31,$04,$C8,$B1,$04,$9D
    .byte $32,$04,$C8,$B1,$04,$9D,$33,$04,$C8,$B1,$04,$9D,$50,$04,$C8,$B1
    .byte $04,$9D,$51,$04,$C8,$B1,$04,$9D,$52,$04,$C8,$B1,$04,$9D,$53,$04
    .byte $C8,$B1,$04,$9D,$70,$04,$C8,$B1,$04,$9D,$71,$04,$C8,$B1,$04,$9D
    .byte $72,$04,$C8,$B1,$04,$9D,$73,$04,$BD,$00,$04,$9D,$10,$04,$60
ProMain:
    CLD                         ; F90E
    SEI                         ; F90F
    LDX #$FF                    ; F910
    TXS                         ; F912
    LDA #$00                    ; F913
    STA PPUCTRL                 ; F915
    STA PPUMASK                 ; F918
    STA PPUSCROLL               ; F91B
    STA PPUSCROLL               ; F91E
    STA VT_TIMER_IRQOFF         ; F921
    LDX #$02                    ; F924
LF926:
    BIT PPUSTATUS               ; F926
    BPL LF926                   ; F929
LF92B:
    BIT PPUSTATUS               ; F92B
    BMI LF92B                   ; F92E
    DEX                         ; F930
    BNE LF926                   ; F931
    LDA #$C0                    ; F933
    STA JOY2                    ; F935
    LDX #$00                    ; F938
    LDA #$3F                    ; F93A
    STA PPUADDR                 ; F93C
    LDA #$00                    ; F93F
    STA PPUADDR                 ; F941
LF944:
    LDA #$3F                    ; F944
    STA PPUDATA                 ; F946
    DEX                         ; F949
    BNE LF944                   ; F94A
    LDA #$20                    ; F94C
    STA PPUADDR                 ; F94E
    LDA #$00                    ; F951
    STA PPUADDR                 ; F953
    LDX #$00                    ; F956
    LDY #$00                    ; F958
LF95A:
    LDA #$00                    ; F95A
    STA PPUDATA                 ; F95C
    INY                         ; F95F
    BNE LF95A                   ; F960
    INX                         ; F962
    CPX #$10                    ; F963
    BNE LF95A                   ; F965
    LDA #$00                    ; F967
    LDX #$00                    ; F969
LF96B:
    STA $00,X                   ; F96B
    STA OAMBuffer,X             ; F96D
    STA VramQueue,X             ; F970
    STA PaletteBuffer,X         ; F973
    STA $0500,X                 ; F976
    STA $0600,X                 ; F979
    STA $0700,X                 ; F97C
    INX                         ; F97F
    BNE LF96B                   ; F980
    LDA $01FD                   ; F982
    STA Reg2018_Shadow          ; F985
    LDA $01FE                   ; F987
    STA LaunchChrBase           ; F98A
    LDA $01FF                   ; F98C
    STA LaunchSubGame           ; F98F
    LDA #$00                    ; F991
    STA SND_CHN                 ; F993
    LDA #$BB                    ; F996
    STA NMIFunPtr               ; F998
    LDA #$FA                    ; F99A
    STA $3D                     ; F99C
    LDA #$48                    ; F99E
    STA IRQFunPtr               ; F9A0
    LDA #$FB                    ; F9A2
    STA $3B                     ; F9A4
    LDA #$00                    ; F9A6
    STA IRQEnable               ; F9A8
    LDA #$FF                    ; F9AA
    STA PortC000Val             ; F9AC
    LDA #$80                    ; F9AE
    STA PPUCTRL                 ; F9B0
    LDA #$1E                    ; F9B3
    STA PPUMASK                 ; F9B5
    CLI                         ; F9B8
PM_L0:
    LDA NMIFlag                 ; F9B9
    ORA #$80                    ; F9BB
    STA NMIFlag                 ; F9BD
    JSR ClrACTFun               ; F9BF
    JSR BiosKeyFun              ; F9C2
    JSR LF9F2                   ; F9C5
    JSR LFA0C                   ; F9C8
    JSR LD020                   ; F9CB
    JSR RunStateMachine         ; F9CE
    JSR LD2CB                   ; F9D1
    JSR LD380                   ; F9D4
    JSR PlayerRunFun            ; F9D7
    JSR LFA38                   ; F9DA
    JSR AllEVTActFunBanked      ; F9DD
    JSR LD3EF                   ; F9E0
    JSR DrawObjects             ; F9E3
    LDA NMIFlag                 ; F9E6
    AND #$7F                    ; F9E8
    STA NMIFlag                 ; F9EA
    JSR WaitNMI                 ; F9EC
    JMP PM_L0                   ; F9EF
LF9F2:
    LDX #$00                    ; F9F2
LF9F4:
    LDA $0A28,X                 ; F9F4
    AND #$80                    ; F9F7
    BEQ LFA06                   ; F9F9
    LDA $0BF0,X                 ; F9FB
    STA AddrA000Bank            ; F9FE
    JSR MapRomA000              ; FA00
    JSR EVTCVTFun               ; FA03
LFA06:
    INX                         ; FA06
    CPX #$18                    ; FA07
    BNE LF9F4                   ; FA09
    RTS                         ; FA0B
LFA0C:
    LDX #$00                    ; FA0C
LFA0E:
    LDA $0A28,X                 ; FA0E
    AND #$40                    ; FA11
    BEQ LFA18                   ; FA13
    JSR EVTPosiFun              ; FA15
LFA18:
    INX                         ; FA18
    CPX #$18                    ; FA19
    BNE LFA0E                   ; FA1B
    RTS                         ; FA1D
PlayerRunFun:
    LDX #$00                    ; FA1E
LFA20:
    LDA $0A28,X                 ; FA20
    AND #$40                    ; FA23
    BEQ LFA32                   ; FA25
    LDA $0BF0,X                 ; FA27
    STA AddrA000Bank            ; FA2A
    JSR MapRomA000              ; FA2C
    JSR LEAAD                   ; FA2F
LFA32:
    INX                         ; FA32
    CPX #$01                    ; FA33
    BNE LFA20                   ; FA35
    RTS                         ; FA37
LFA38:
    LDX #$01                    ; FA38
LFA3A:
    LDA $0A28,X                 ; FA3A
    AND #$40                    ; FA3D
    BEQ LFA4C                   ; FA3F
    LDA $0BF0,X                 ; FA41
    STA AddrA000Bank            ; FA44
    JSR MapRomA000              ; FA46
    JSR LEAAD                   ; FA49
LFA4C:
    INX                         ; FA4C
    CPX #$18                    ; FA4D
    BNE LFA3A                   ; FA4F
    RTS                         ; FA51
AllEVTActFunBanked:
    LDA NMIFlag                 ; FA52
    AND #$F7                    ; FA54
    STA NMIFlag                 ; FA56
    LDX #$00                    ; FA58
LFA5A:
    LDA $0A28,X                 ; FA5A
    AND #$40                    ; FA5D
    BEQ LFA6C                   ; FA5F
    LDA $0BF0,X                 ; FA61
    STA AddrA000Bank            ; FA64
    JSR MapRomA000              ; FA66
    JSR EVTActFun               ; FA69
LFA6C:
    INX                         ; FA6C
    CPX #$18                    ; FA6D
    BNE LFA5A                   ; FA6F
    RTS                         ; FA71
    .byte $A2,$00,$BD,$28,$0A,$29,$40,$F0,$13,$BD,$58,$0A,$29,$80,$D0,$0C
    .byte $BD,$60,$08,$9D,$D8,$08,$BD,$A8,$08,$9D,$F0,$08,$E8,$E0,$18,$D0
    .byte $E1,$60
NMI:
    PHP                         ; FA94
    PHA                         ; FA95
    TXA                         ; FA96
    PHA                         ; FA97
    TYA                         ; FA98
    PHA                         ; FA99
    JSR JmpNMIFunPtr            ; FA9A
    LDA Addr8000Bank            ; FA9D
    PHA                         ; FA9F
    LDA #$04                    ; FAA0
    STA Addr8000Bank            ; FAA2
    JSR MapRom8000              ; FAA4
    JSR $8CB6                   ; FAA7
    PLA                         ; FAAA
    STA Addr8000Bank            ; FAAB
    JSR MapRom8000              ; FAAD
    PLA                         ; FAB0
    TAY                         ; FAB1
    PLA                         ; FAB2
    TAX                         ; FAB3
    PLA                         ; FAB4
    PLP                         ; FAB5
    RTI                         ; FAB6
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FAB7
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FABB
    LDA #$00                    ; FABE
    STA $29                     ; FAC0
    STA $2A                     ; FAC2
    STA $2B                     ; FAC4
    JSR LE488                   ; FAC6
    LDA PPUCTRL_Shadow          ; FAC9
    AND #$7F                    ; FACB
    STA PPUCTRL                 ; FACD
    LDA PPUMASK_Shadow          ; FAD0
    AND #$E7                    ; FAD2
    STA PPUMASK                 ; FAD4
    LDA NMIFlag                 ; FAD7
    AND #$80                    ; FAD9
    BNE LFB0E                   ; FADB
    LDA FrameCounter            ; FADD
    CLC                         ; FADF
    ADC #$01                    ; FAE0
    STA FrameCounter            ; FAE2
    LDA $27                     ; FAE4
    ADC #$00                    ; FAE6
    STA $27                     ; FAE8
    LDA $28                     ; FAEA
    ADC #$00                    ; FAEC
    STA $28                     ; FAEE
    JSR WriteChrBanks           ; FAF0
    JSR NmiVramBurst            ; FAF3
    JSR LE366                   ; FAF6
    JSR FlushVramQueue          ; FAF9
    JSR UploadPalette           ; FAFC
    LDA #$00                    ; FAFF
    STA VT_DMACTRL              ; FB01
    LDA #$00                    ; FB04
    STA OAMADDR                 ; FB06
    LDA #$02                    ; FB09
    STA OAMDMA                  ; FB0B
LFB0E:
    LDA ScrollX                 ; FB0E
    STA PPUSCROLL               ; FB10
    LDA ScrollY                 ; FB13
    STA PPUSCROLL               ; FB15
    LDA Reg4106_Shadow          ; FB18
    STA VT_4106                 ; FB1A
    LDA Reg2010_Shadow          ; FB1D
    STA VT_GFXCTRL1             ; FB1F
    LDA Reg2018_Shadow          ; FB22
    STA VT_CHR_VA18             ; FB24
    LDA PPUCTRL_Shadow          ; FB27
    ORA #$80                    ; FB29
    STA PPUCTRL                 ; FB2B
    LDA PPUMASK_Shadow          ; FB2E
    STA PPUMASK                 ; FB30
    RTS                         ; FB33
IRQ:
    PHP                         ; FB34
    PHA                         ; FB35
    TXA                         ; FB36
    PHA                         ; FB37
    TYA                         ; FB38
    PHA                         ; FB39
    JSR JmpIRQFunPtr            ; FB3A
    PLA                         ; FB3D
    TAY                         ; FB3E
    PLA                         ; FB3F
    TAX                         ; FB40
    PLA                         ; FB41
    PLP                         ; FB42
    RTI                         ; FB43
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FB44
    .byte $60
    LDY #$0A                    ; FB48
LFB4A:
    DEY                         ; FB4A
    BNE LFB4A                   ; FB4B
    LDA #$00                    ; FB4D
    STA VT_TIMER_IRQOFF         ; FB4F
    LDA $1C                     ; FB52
    STA PPUADDR                 ; FB54
    LDA $1D                     ; FB57
    STA PPUADDR                 ; FB59
    LDA $22                     ; FB5C
    STA PPUSCROLL               ; FB5E
    LDA $23                     ; FB61
    STA PPUSCROLL               ; FB63
    LDA $20                     ; FB66
    STA PPUCTRL                 ; FB68
    LDA $21                     ; FB6B
    STA PPUMASK                 ; FB6D
    RTS                         ; FB70
    .incbin "baserom.bin", $0FFB71, $048F   ; 0% read by CPU
