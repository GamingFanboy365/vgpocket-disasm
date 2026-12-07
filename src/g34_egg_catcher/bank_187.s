; Egg Catcher -- bank $187, file $30E000-$30FFFF, CPU $E000-$FFFF
; code 2973 bytes, CPU data 87, graphics 4, untouched 5412
.segment "BANK_187"

    .byte $0E
LE001:
    .byte $00
LE002:
    .byte $00
LE003:
    .byte $00
LE004:
    .byte $00
LE005:
    .byte $00
LE006:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; E007
    CLD                         ; E009
    SEI                         ; E00A
    LDX #$FF                    ; E00B
    TXS                         ; E00D
    LDA #$00                    ; E00E
    STA PPUCTRL                 ; E010
    STA PPUMASK                 ; E013
    STA PPUSCROLL               ; E016
    STA PPUSCROLL               ; E019
    STA VT_TIMER_IRQOFF         ; E01C
    LDA #$00                    ; E01F
    STA SND_CHN                 ; E021
    LDA #$C0                    ; E024
    STA JOY2                    ; E026
LE029:
    LDA PPUSTATUS               ; E029
    BMI LE029                   ; E02C
LE02E:
    LDA PPUSTATUS               ; E02E
    BPL LE02E                   ; E031
    LDA #$3F                    ; E033
    STA PPUADDR                 ; E035
    LDA #$00                    ; E038
    STA PPUADDR                 ; E03A
    LDX #$00                    ; E03D
LE03F:
    LDA #$0E                    ; E03F
    STA PPUDATA                 ; E041
    INX                         ; E044
    BNE LE03F                   ; E045
    TYA                         ; E047
    PHA                         ; E048
    LDA LE001,Y                 ; E049
    PHA                         ; E04C
    LDA LE002,Y                 ; E04D
    PHA                         ; E050
    LDA LE003,Y                 ; E051
    PHA                         ; E054
    LDA LE004,Y                 ; E055
    PHA                         ; E058
    LDA LE005,Y                 ; E059
    PHA                         ; E05C
    LDA LE006,Y                 ; E05D
    PHA                         ; E060
    LDX #$00                    ; E061
LE063:
    LDA LE075,X                 ; E063
    STA $0100,X                 ; E066
    INX                         ; E069
    TXA                         ; E06A
    CLC                         ; E06B
    ADC #$75                    ; E06C
    CMP #$A1                    ; E06E
    BNE LE063                   ; E070
    JMP $0100                   ; E072
LE075:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$A9,$FF,$85,$0D
    .byte $60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D,$BD,$00,$06,$E6
    .byte $0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60,$A4,$0D,$B9,$00,$06
    .byte $E6,$0D,$60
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
    .byte $A9,$00,$85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02
    .byte $88,$D0,$F3,$85,$03,$60,$A9,$00,$85,$00,$85,$01,$85,$02,$85,$03
    .byte $A0,$00,$A5,$05,$10,$0E,$C8,$A9,$00,$38,$E5,$04,$85,$04,$A9,$00
    .byte $E5,$05,$85,$05,$A5,$07,$10,$0E,$C8,$A9,$00,$38,$E5,$06,$85,$06
    .byte $A9,$00,$E5,$07,$85,$07,$98,$48,$A0,$10,$66,$05,$66,$04,$90,$0D
    .byte $18,$A5,$02,$65,$06,$85,$02,$A5,$03,$65,$07,$85,$03,$66,$03,$66
    .byte $02,$66,$01,$66,$00,$88,$D0,$E2,$68,$4A,$90,$19,$A9,$00,$38,$E5
    .byte $00,$85,$00,$A9,$00,$E5,$01,$85,$01,$A9,$00,$E5,$02,$85,$02,$A9
    .byte $00,$E5,$03,$85,$03,$60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26
    .byte $00,$26,$01,$26,$02,$26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5
    .byte $05,$F0,$04,$90,$15,$B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5
    .byte $04,$85,$06,$A5,$07,$E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02
    .byte $26,$03,$88,$D0,$D2,$60,$A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01
    .byte $A9,$00,$85,$02,$85,$03,$B9,$8C,$E5,$85,$04,$B9,$91,$E5,$85,$05
    .byte $98,$48,$20,$20,$E5,$68,$A8,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0
    .byte $D7,$60,$10,$E8,$64,$0A,$01,$27,$03,$00,$00,$00,$AD,$02,$05,$0A
    .byte $A8,$B9,$14,$05,$18,$65,$0E,$99,$14,$05,$B9,$15,$05,$65,$0F,$99
    .byte $15,$05,$60,$A9,$05,$85,$17,$A5,$17,$0A,$A8,$A5,$01,$D9,$17,$05
    .byte $90,$0D,$D0,$07,$A5,$00,$D9,$16,$05,$90,$04,$C6,$17,$10,$E8,$E6
    .byte $17,$A5,$17,$C9,$06,$F0,$42,$A9,$05,$85,$16,$A5,$16,$C5,$17,$F0
    .byte $2A,$A5,$16,$38,$E9,$01,$0A,$A8,$B9,$16,$05,$48,$A5,$16,$0A,$A8
    .byte $68,$99,$16,$05,$A5,$16,$38,$E9,$01,$0A,$A8,$B9,$17,$05,$48,$A5
    .byte $16,$0A,$A8,$68,$99,$17,$05,$C6,$16,$D0,$D0,$A5,$17,$0A,$A8,$A5
    .byte $00,$99,$16,$05,$A5,$01,$99,$17,$05,$60
HandlePause:
    LDA $3F                     ; E614
    BEQ LE61D                   ; E616
    CMP #$FF                    ; E618
    BNE LE62B                   ; E61A
    RTS                         ; E61C
LE61D:
    LDA PadPressed              ; E61D
    AND #$10                    ; E61F
    BEQ LE64D                   ; E621
    JSR $BAC5                   ; E623
    LDA #$FF                    ; E626
    STA $3F                     ; E628
    RTS                         ; E62A
LE62B:
    LDA NMIFlag                 ; E62B
    ORA #$80                    ; E62D
    STA NMIFlag                 ; E62F
    JSR ClrACTFun               ; E631
    JSR BiosKeyFun              ; E634
    JSR DrawObjects             ; E637
    LDA NMIFlag                 ; E63A
    AND #$7F                    ; E63C
    STA NMIFlag                 ; E63E
    JSR WaitNMI                 ; E640
    LDA PadPressed              ; E643
    AND #$10                    ; E645
    BEQ LE62B                   ; E647
    .byte $A9,$00,$85,$3F
LE64D:
    RTS                         ; E64D
    .byte $A5,$18,$29,$7F,$8D,$00,$20,$20,$70,$E4,$20,$3B,$E1,$20,$51,$E1
    .byte $20,$46,$E1,$A5,$18,$8D,$00,$20,$60,$98,$48,$A5,$0F,$85,$14,$A9
    .byte $00,$85,$15,$06,$14,$26,$15,$06,$14,$26,$15,$A5,$14,$18,$85,$14
    .byte $A5,$15,$85,$15,$A0,$00,$B1,$14,$85,$04,$C8,$B1,$14,$85,$05,$A5
    .byte $10,$85,$06,$A5,$11,$85,$07,$20,$B0,$E4,$A5,$01,$8D,$6D,$05,$A5
    .byte $02,$8D,$6D,$05,$C9,$80,$A9,$00,$90,$02,$A9,$FF,$8D,$6D,$05,$A0
    .byte $02,$B1,$14,$85,$04,$C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11
    .byte $85,$07,$20,$B0,$E4,$A5,$01,$85,$10,$A5,$02,$85,$11,$A5,$11,$10
    .byte $11,$A5,$10,$49,$FF,$18,$69,$01,$85,$10,$A5,$11,$49,$FF,$69,$00
    .byte $85,$11,$A5,$0E,$85,$14,$A9,$00,$85,$15,$06,$14,$26,$15,$06,$14
    .byte $26,$15,$A5,$14,$18,$85,$14,$A5,$15,$85,$15,$A0,$00,$B1,$14,$85
    .byte $04,$C8,$B1,$14,$85,$05,$A5,$10,$85,$06,$A5,$11,$85,$07,$20,$B0
    .byte $E4,$A5,$01,$9D,$10,$09,$A5,$02,$9D,$20,$09,$C9,$80,$A9,$00,$90
    .byte $02,$A9,$FF,$9D,$30,$09,$A0,$02,$B1,$14,$85,$04,$C8,$B1,$14,$85
    .byte $05,$A5,$10,$85,$06,$A5,$11,$85,$07,$20,$B0,$E4,$A5,$01,$9D,$40
    .byte $09,$A5,$02,$9D,$50,$09,$C9,$80,$A9,$00,$90,$02,$A9,$FF,$9D,$60
    .byte $09,$68,$A8,$60
LE752:
    RTS                         ; E752
EVTCVTFun:
    LDA EVTConvert,X            ; E753
    AND #$80                    ; E756
    BEQ LE752                   ; E758
    LDA $0800,X                 ; E75A
    ASL A                       ; E75D
    TAY                         ; E75E
    LDA $B000,Y                 ; E75F
    STA $02                     ; E762
    LDA $B001,Y                 ; E764
    STA $03                     ; E767
    BCC LE775                   ; E769
    .byte $B9,$00,$B1,$85,$02,$B9,$01,$B1,$85,$03
LE775:
    LDA $0820,X                 ; E775
    AND #$F0                    ; E778
    LSR A                       ; E77A
    LSR A                       ; E77B
    LSR A                       ; E77C
    CLC                         ; E77D
    ADC $02                     ; E77E
    STA $02                     ; E780
    LDA $03                     ; E782
    ADC #$00                    ; E784
    STA $03                     ; E786
    LDY #$00                    ; E788
    LDA ($02),Y                 ; E78A
    STA $04                     ; E78C
    INY                         ; E78E
    LDA ($02),Y                 ; E78F
    STA $05                     ; E791
    LDA $0820,X                 ; E793
    AND #$0F                    ; E796
    ASL A                       ; E798
    TAY                         ; E799
    LDA ($04),Y                 ; E79A
    STA $02                     ; E79C
    INY                         ; E79E
    LDA ($04),Y                 ; E79F
    STA $03                     ; E7A1
    LDA $0810,X                 ; E7A3
    ASL A                       ; E7A6
    TAY                         ; E7A7
    BCC LE7B1                   ; E7A8
    .byte $A5,$03,$18,$69,$01,$85,$03
LE7B1:
    LDA ($02),Y                 ; E7B1
    STA $04                     ; E7B3
    INY                         ; E7B5
    LDA ($02),Y                 ; E7B6
    STA $05                     ; E7B8
    LDY #$00                    ; E7BA
    LDA ($04),Y                 ; E7BC
    STA $0A20,X                 ; E7BE
    INY                         ; E7C1
    LDA ($04),Y                 ; E7C2
    STA $0A30,X                 ; E7C4
    INY                         ; E7C7
    LDA ($04),Y                 ; E7C8
    STA $08E0,X                 ; E7CA
    INY                         ; E7CD
    LDA ($04),Y                 ; E7CE
    STA $0900,X                 ; E7D0
    INY                         ; E7D3
    LDA EVTConvert,X            ; E7D4
    AND #$20                    ; E7D7
    BNE LE7F2                   ; E7D9
    LDA #$00                    ; E7DB
    STA $0B40,X                 ; E7DD
    STA $0B50,X                 ; E7E0
    STA $0B60,X                 ; E7E3
    STA $0B70,X                 ; E7E6
    STA $0B80,X                 ; E7E9
    STA $0B90,X                 ; E7EC
    JSR SetObjectSpeed          ; E7EF
LE7F2:
    LDA EVTConvert,X            ; E7F2
    AND #$10                    ; E7F5
    BNE LE803                   ; E7F7
    LDA #$00                    ; E7F9
    STA $08D0,X                 ; E7FB
    LDA #$00                    ; E7FE
    STA $08F0,X                 ; E800
LE803:
    LDA $04                     ; E803
    CLC                         ; E805
    ADC #$08                    ; E806
    STA $0A00,X                 ; E808
    LDA $05                     ; E80B
    ADC #$00                    ; E80D
    STA $0A10,X                 ; E80F
    LDA #$40                    ; E812
    STA EVTConvert,X            ; E814
    LDA #$FF                    ; E817
    STA $08B0,X                 ; E819
    RTS                         ; E81C
EVTRunFun:
    LDA $0A20,X                 ; E81D
    STA $04                     ; E820
    LDA $0A30,X                 ; E822
    STA $05                     ; E825
    JMP ($0004)                 ; E827
    .byte $60
ClearObject:
    LDA #$FF                    ; E82B
    STA $0800,X                 ; E82D
    LDA #$FF                    ; E830
    STA $0BE0,X                 ; E832
    LDA #$FF                    ; E835
    STA $08B0,X                 ; E837
    LDA #$00                    ; E83A
    STA $09D0,X                 ; E83C
    LDA #$00                    ; E83F
    STA $09E0,X                 ; E841
    LDA #$00                    ; E844
    STA EVTSpeed,X              ; E846
    LDA #$00                    ; E849
    STA $0820,X                 ; E84B
    LDA #$00                    ; E84E
    STA $0A60,X                 ; E850
    LDA #$00                    ; E853
    STA $0A70,X                 ; E855
    LDA #$00                    ; E858
    STA $0A80,X                 ; E85A
    LDA #$00                    ; E85D
    STA $0A90,X                 ; E85F
    LDA #$00                    ; E862
    STA EVTConvert,X            ; E864
    RTS                         ; E867
EVTActFun:
    LDA $0A00,X                 ; E868
    STA $04                     ; E86B
    LDA $0A10,X                 ; E86D
    STA $05                     ; E870
    LDA $08F0,X                 ; E872
    TAY                         ; E875
    LDA ($04),Y                 ; E876
    CMP $08B0,X                 ; E878
    BEQ LE8A4                   ; E87B
    LDA $0AC0,X                 ; E87D
    AND #$08                    ; E880
    BEQ LE88B                   ; E882
    LDA $08B0,X                 ; E884
    CMP #$FF                    ; E887
    BNE LE89F                   ; E889
LE88B:
    LDA NMIFlag                 ; E88B
    AND #$08                    ; E88D
    BNE LE8A4                   ; E88F
    LDA NMIFlag                 ; E891
    ORA #$08                    ; E893
    STA NMIFlag                 ; E895
    LDA $09D0,X                 ; E897
    ORA #$80                    ; E89A
    STA $09D0,X                 ; E89C
LE89F:
    LDA ($04),Y                 ; E89F
    STA $08B0,X                 ; E8A1
LE8A4:
    LDA EVTConvert,X            ; E8A4
    AND #$10                    ; E8A7
    BNE LE8CB                   ; E8A9
    LDA $08D0,X                 ; E8AB
    CLC                         ; E8AE
    ADC #$01                    ; E8AF
    CMP $08E0,X                 ; E8B1
    BCC LE8C8                   ; E8B4
    LDA $08F0,X                 ; E8B6
    CLC                         ; E8B9
    ADC #$01                    ; E8BA
    CMP $0900,X                 ; E8BC
    BCC LE8C3                   ; E8BF
    LDA #$00                    ; E8C1
LE8C3:
    STA $08F0,X                 ; E8C3
    LDA #$00                    ; E8C6
LE8C8:
    STA $08D0,X                 ; E8C8
LE8CB:
    RTS                         ; E8CB
EVTPosiFun:
    LDA EVTConvert,X            ; E8CC
    AND #$20                    ; E8CF
    BNE LE8E2                   ; E8D1
    LDA EVTSpeed,X              ; E8D3
    AND #$7F                    ; E8D6
    AND FrameCounter            ; E8D8
    BNE LE8E2                   ; E8DA
    JSR MoveObjectY             ; E8DC
    JSR MoveObjectX             ; E8DF
LE8E2:
    RTS                         ; E8E2
MoveObjectY:
    LDA $08C0,X                 ; E8E3
    AND #$10                    ; E8E6
    BNE LE950                   ; E8E8
    LDA $0B40,X                 ; E8EA
    CLC                         ; E8ED
    ADC $0910,X                 ; E8EE
    STA $0910,X                 ; E8F1
    LDA $0920,X                 ; E8F4
    ADC $0B50,X                 ; E8F7
    STA $0920,X                 ; E8FA
    LDA $0930,X                 ; E8FD
    ADC $0B60,X                 ; E900
    STA $0930,X                 ; E903
    LDA $0830,X                 ; E906
    CLC                         ; E909
    ADC $0910,X                 ; E90A
    STA $0830,X                 ; E90D
    LDA $0920,X                 ; E910
    ADC #$00                    ; E913
    STA $0AF0,X                 ; E915
    LDA $0930,X                 ; E918
    ADC #$00                    ; E91B
    STA $0B00,X                 ; E91D
    LDA $08C0,X                 ; E920
    AND #$04                    ; E923
    BEQ LE93C                   ; E925
    .byte $BD,$F0,$0A,$49,$FF,$18,$69,$01,$9D,$F0,$0A,$BD,$00,$0B,$49,$FF
    .byte $69,$00,$9D,$00,$0B
LE93C:
    LDA EVTYPosiL,X             ; E93C
    CLC                         ; E93F
    ADC $0AF0,X                 ; E940
    STA EVTYPosiL,X             ; E943
    LDA $0850,X                 ; E946
    ADC $0B00,X                 ; E949
    STA $0850,X                 ; E94C
    RTS                         ; E94F
LE950:
    LDA $0830,X                 ; E950
    CLC                         ; E953
    ADC $0910,X                 ; E954
    STA $0830,X                 ; E957
    LDA $0920,X                 ; E95A
    ADC #$00                    ; E95D
    STA $0AF0,X                 ; E95F
    STA $0920,X                 ; E962
    LDA $0930,X                 ; E965
    ADC #$00                    ; E968
    STA $0B00,X                 ; E96A
    STA $0930,X                 ; E96D
    LDA $08C0,X                 ; E970
    AND #$04                    ; E973
    BEQ LE98C                   ; E975
    LDA $0AF0,X                 ; E977
    EOR #$FF                    ; E97A
    CLC                         ; E97C
    ADC #$01                    ; E97D
    STA $0AF0,X                 ; E97F
    LDA $0B00,X                 ; E982
    EOR #$FF                    ; E985
    ADC #$00                    ; E987
    STA $0B00,X                 ; E989
LE98C:
    LDA EVTYPosiL,X             ; E98C
    CLC                         ; E98F
    ADC $0AF0,X                 ; E990
    STA EVTYPosiL,X             ; E993
    LDA $0850,X                 ; E996
    ADC $0B00,X                 ; E999
    STA $0850,X                 ; E99C
    RTS                         ; E99F
MoveObjectX:
    LDA $08C0,X                 ; E9A0
    AND #$08                    ; E9A3
    BNE LEA0D                   ; E9A5
    LDA $0B70,X                 ; E9A7
    CLC                         ; E9AA
    ADC $0940,X                 ; E9AB
    STA $0940,X                 ; E9AE
    LDA $0950,X                 ; E9B1
    ADC $0B80,X                 ; E9B4
    STA $0950,X                 ; E9B7
    LDA $0960,X                 ; E9BA
    ADC $0B90,X                 ; E9BD
    STA $0960,X                 ; E9C0
    LDA $0860,X                 ; E9C3
    CLC                         ; E9C6
    ADC $0940,X                 ; E9C7
    STA $0860,X                 ; E9CA
    LDA $0950,X                 ; E9CD
    ADC #$00                    ; E9D0
    STA $0B20,X                 ; E9D2
    LDA $0960,X                 ; E9D5
    ADC #$00                    ; E9D8
    STA $0B30,X                 ; E9DA
    LDA $08C0,X                 ; E9DD
    AND #$02                    ; E9E0
    BEQ LE9F9                   ; E9E2
    .byte $BD,$20,$0B,$49,$FF,$18,$69,$01,$9D,$20,$0B,$BD,$30,$0B,$49,$FF
    .byte $69,$00,$9D,$30,$0B
LE9F9:
    LDA EVTXPosiL,X             ; E9F9
    CLC                         ; E9FC
    ADC $0B20,X                 ; E9FD
    STA EVTXPosiL,X             ; EA00
    LDA $0880,X                 ; EA03
    ADC $0B30,X                 ; EA06
    STA $0880,X                 ; EA09
    RTS                         ; EA0C
LEA0D:
    LDA $0860,X                 ; EA0D
    CLC                         ; EA10
    ADC $0940,X                 ; EA11
    STA $0860,X                 ; EA14
    LDA $0950,X                 ; EA17
    ADC #$00                    ; EA1A
    STA $0B20,X                 ; EA1C
    STA $0950,X                 ; EA1F
    LDA $0960,X                 ; EA22
    ADC #$00                    ; EA25
    STA $0B30,X                 ; EA27
    STA $0960,X                 ; EA2A
    LDA $08C0,X                 ; EA2D
    AND #$02                    ; EA30
    BEQ LEA49                   ; EA32
    LDA $0B20,X                 ; EA34
    EOR #$FF                    ; EA37
    CLC                         ; EA39
    ADC #$01                    ; EA3A
    STA $0B20,X                 ; EA3C
    LDA $0B30,X                 ; EA3F
    EOR #$FF                    ; EA42
    ADC #$00                    ; EA44
    STA $0B30,X                 ; EA46
LEA49:
    LDA EVTXPosiL,X             ; EA49
    CLC                         ; EA4C
    ADC $0B20,X                 ; EA4D
    STA EVTXPosiL,X             ; EA50
    LDA $0880,X                 ; EA53
    ADC $0B30,X                 ; EA56
    STA $0880,X                 ; EA59
    RTS                         ; EA5C
    .byte $A9,$00,$9D,$40,$0B,$9D,$50,$0B,$9D,$60,$0B,$60
LEA69:
    LDA #$00                    ; EA69
    STA $0B70,X                 ; EA6B
    STA $0B80,X                 ; EA6E
    STA $0B90,X                 ; EA71
    RTS                         ; EA74
    .byte $20,$5D,$EA,$20,$5D,$EA,$60,$A9,$00,$9D,$10,$09,$9D,$20,$09,$9D
    .byte $30,$09,$60
StopObjectX:
    LDA #$00                    ; EA88
    STA $0940,X                 ; EA8A
    STA $0950,X                 ; EA8D
    STA $0960,X                 ; EA90
    RTS                         ; EA93
    .byte $20,$7C,$EA,$20,$7C,$EA,$60,$BD,$40,$08,$38,$FD,$F0,$0A,$9D,$40
    .byte $08,$60,$BD,$70,$08,$38,$FD,$20,$0B,$9D,$70,$08,$60,$20,$9B,$EA
    .byte $20,$A6,$EA,$60
SetObjectSpeed:
    LDA #$00                    ; EAB8
    STA $0930,X                 ; EABA
    LDA ($04),Y                 ; EABD
    STA $0910,X                 ; EABF
    INY                         ; EAC2
    LDA ($04),Y                 ; EAC3
    STA $0920,X                 ; EAC5
    BPL LEACF                   ; EAC8
    .byte $A9,$FF,$9D,$30,$09
LEACF:
    INY                         ; EACF
    LDA #$00                    ; EAD0
    STA $0960,X                 ; EAD2
    LDA ($04),Y                 ; EAD5
    STA $0940,X                 ; EAD7
    INY                         ; EADA
    LDA ($04),Y                 ; EADB
    STA $0950,X                 ; EADD
    BPL LEAE7                   ; EAE0
    LDA #$FF                    ; EAE2
    STA $0960,X                 ; EAE4
LEAE7:
    INY                         ; EAE7
    RTS                         ; EAE8
ClearAllObjects:
    LDX #$00                    ; EAE9
LEAEB:
    JSR ClearObject             ; EAEB
    INX                         ; EAEE
    CPX #$10                    ; EAEF
    BNE LEAEB                   ; EAF1
    JSR ClrACTFun               ; EAF3
    LDX #$00                    ; EAF6
LEAF8:
    LDA #$FF                    ; EAF8
    STA $0201,X                 ; EAFA
    TXA                         ; EAFD
    CLC                         ; EAFE
    ADC #$04                    ; EAFF
    TAX                         ; EB01
    BNE LEAF8                   ; EB02
    RTS                         ; EB04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$B8,$EA,$60
SpawnObjectSlot0:
    LDA #$00                    ; EB22
    STA $06                     ; EB24
    LDA #$01                    ; EB26
    STA $07                     ; EB28
    JSR SpawnObject             ; EB2A
    RTS                         ; EB2D
LEB2E:
    LDA #$01                    ; EB2E
    STA $06                     ; EB30
    LDA #$0C                    ; EB32
    STA $07                     ; EB34
    JSR SpawnObject             ; EB36
    RTS                         ; EB39
    .byte $A9,$0C,$85,$06,$A9,$0D,$85,$07,$20,$6A,$EB,$60,$A9,$0D,$85,$06
    .byte $A9,$0E,$85,$07,$20,$6A,$EB,$60,$A9,$0E,$85,$06,$A9,$0F,$85,$07
    .byte $20,$6A,$EB,$60,$A9,$0F,$85,$06,$A9,$10,$85,$07,$20,$6A,$EB,$60
SpawnObject:
    STX $16                     ; EB6A
    LDX $06                     ; EB6C
LEB6E:
    LDA $0800,X                 ; EB6E
    CMP #$FF                    ; EB71
    BNE LEB7C                   ; EB73
    JSR InitObject              ; EB75
    LDX $16                     ; EB78
    SEC                         ; EB7A
    RTS                         ; EB7B
LEB7C:
    INX                         ; EB7C
    CPX $07                     ; EB7D
    BNE LEB6E                   ; EB7F
    .byte $A6,$16,$18,$60
InitObject:
    LDY #$00                    ; EB85
    LDA ($04),Y                 ; EB87
    STA $0800,X                 ; EB89
    INY                         ; EB8C
    LDA ($04),Y                 ; EB8D
    STA $0810,X                 ; EB8F
    INY                         ; EB92
    LDA ($04),Y                 ; EB93
    STA $0820,X                 ; EB95
    INY                         ; EB98
    LDA ($04),Y                 ; EB99
    STA EVTAngle,X              ; EB9B
    INY                         ; EB9E
    LDA ($04),Y                 ; EB9F
    STA EVTYPosiL,X             ; EBA1
    INY                         ; EBA4
    LDA ($04),Y                 ; EBA5
    STA $0850,X                 ; EBA7
    INY                         ; EBAA
    LDA ($04),Y                 ; EBAB
    STA EVTXPosiL,X             ; EBAD
    INY                         ; EBB0
    LDA ($04),Y                 ; EBB1
    STA $0880,X                 ; EBB3
    INY                         ; EBB6
    LDA ($04),Y                 ; EBB7
    STA $09D0,X                 ; EBB9
    INY                         ; EBBC
    LDA ($04),Y                 ; EBBD
    STA $08C0,X                 ; EBBF
    INY                         ; EBC2
    LDA ($04),Y                 ; EBC3
    STA $09B0,X                 ; EBC5
    INY                         ; EBC8
    LDA ($04),Y                 ; EBC9
    STA $09C0,X                 ; EBCB
    INY                         ; EBCE
    LDA ($04),Y                 ; EBCF
    STA EVTPROBank,X            ; EBD1
    INY                         ; EBD4
    LDA ($04),Y                 ; EBD5
    STA $0AB0,X                 ; EBD7
    INY                         ; EBDA
    LDA ($04),Y                 ; EBDB
    AND #$F0                    ; EBDD
    ASL A                       ; EBDF
    STA $0AC0,X                 ; EBE0
    LDA ($04),Y                 ; EBE3
    AND #$08                    ; EBE5
    ORA $0AC0,X                 ; EBE7
    ORA #$01                    ; EBEA
    STA $0AC0,X                 ; EBEC
    INY                         ; EBEF
    LDA ($04),Y                 ; EBF0
    STA $0AD0,X                 ; EBF2
    LDA $16                     ; EBF5
    STA EVTParent,X             ; EBF7
    LDA #$80                    ; EBFA
    STA EVTConvert,X            ; EBFC
    RTS                         ; EBFF
LEC00:
    LDA $08F0,X                 ; EC00
    CLC                         ; EC03
    ADC #$01                    ; EC04
    CMP $0900,X                 ; EC06
    BNE LEC14                   ; EC09
    LDA $08D0,X                 ; EC0B
    CLC                         ; EC0E
    ADC #$01                    ; EC0F
    CMP $08E0,X                 ; EC11
LEC14:
    RTS                         ; EC14
    .byte $BD,$10,$09,$1D,$20,$09,$1D,$30,$09,$1D,$40,$09,$1D,$50,$09,$1D
    .byte $60,$09,$60
LEC28:
    RTS                         ; EC28
    .incbin "baserom.bin", $30EC29, $0683   ; 0% read by CPU
DrawObjects:
    LDA NMIFlag                 ; F2AC
    ORA #$20                    ; F2AE
    STA NMIFlag                 ; F2B0
    LDX #$00                    ; F2B2
    STX $16                     ; F2B4
LF2B6:
    LDX $16                     ; F2B6
    LDA EVTConvert,X            ; F2B8
    AND #$C0                    ; F2BB
    BEQ LF310                   ; F2BD
    LDA $08B0,X                 ; F2BF
    CMP #$FF                    ; F2C2
    BEQ LF310                   ; F2C4
    LDA EVTSpeed,X              ; F2C6
    AND #$80                    ; F2C9
    BNE LF2ED                   ; F2CB
    LDA EVTYPosiL,X             ; F2CD
    SEC                         ; F2D0
    SBC $8C                     ; F2D1
    STA EVTDispY,X              ; F2D3
    LDA $0850,X                 ; F2D6
    SBC $8D                     ; F2D9
    BNE LF310                   ; F2DB
    LDA EVTXPosiL,X             ; F2DD
    SEC                         ; F2E0
    SBC $8E                     ; F2E1
    STA EVTDispX,X              ; F2E3
    LDA $0880,X                 ; F2E6
    SBC $8F                     ; F2E9
    BNE LF310                   ; F2EB
LF2ED:
    LDA EVTDispY,X              ; F2ED
    STA $0C06                   ; F2F0
    LDA EVTDispX,X              ; F2F3
    STA $0C08                   ; F2F6
    LDA $08C0,X                 ; F2F9
    STA $0C0B                   ; F2FC
    LDA $0AC0,X                 ; F2FF
    STA $0C10                   ; F302
    LDA $0AB0,X                 ; F305
    STA Addr8000Bank            ; F308
    JSR MapRom8000              ; F30A
    JSR DrawObject              ; F30D
LF310:
    LDX $16                     ; F310
    INX                         ; F312
    STX $16                     ; F313
    CPX #$10                    ; F315
    BNE LF2B6                   ; F317
    LDA NMIFlag                 ; F319
    AND #$DF                    ; F31B
    STA NMIFlag                 ; F31D
    RTS                         ; F31F
DrawObject:
    LDA $08B0,X                 ; F320
    ASL A                       ; F323
    TAY                         ; F324
    LDA $8001,Y                 ; F325
    STA $04                     ; F328
    LDA $8002,Y                 ; F32A
    STA $05                     ; F32D
    BCC LF33B                   ; F32F
    .byte $B9,$01,$81,$85,$04,$B9,$02,$81,$85,$05
LF33B:
    LDA $09D0,X                 ; F33B
    AND #$80                    ; F33E
    BEQ LF353                   ; F340
    JSR SetObjectChrBanks       ; F342
    JSR SetObjectPalettes       ; F345
    JSR SetObjectHitbox         ; F348
    LDA $09D0,X                 ; F34B
    AND #$7F                    ; F34E
    STA $09D0,X                 ; F350
LF353:
    JSR DrawObjectSprites       ; F353
    RTS                         ; F356
SetObjectHitbox:
    LDY #$0A                    ; F357
    LDA ($04),Y                 ; F359
    STA $0A60,X                 ; F35B
    INY                         ; F35E
    LDA ($04),Y                 ; F35F
    STA $0A70,X                 ; F361
    INY                         ; F364
    LDA ($04),Y                 ; F365
    STA $0A80,X                 ; F367
    INY                         ; F36A
    LDA ($04),Y                 ; F36B
    STA $0A90,X                 ; F36D
    INY                         ; F370
    LDA ($04),Y                 ; F371
    STA $0BA0,X                 ; F373
    INY                         ; F376
    LDA ($04),Y                 ; F377
    STA $0BB0,X                 ; F379
    INY                         ; F37C
    LDA ($04),Y                 ; F37D
    STA $0BC0,X                 ; F37F
    INY                         ; F382
    LDA ($04),Y                 ; F383
    STA $0BD0,X                 ; F385
    RTS                         ; F388
SetObjectChrBanks:
    LDY #$00                    ; F389
    LDA ($04),Y                 ; F38B
    STA $00                     ; F38D
    INY                         ; F38F
    LDA ($04),Y                 ; F390
    STA $01                     ; F392
    LSR $01                     ; F394
    ROR $00                     ; F396
    LSR $01                     ; F398
    ROR $00                     ; F39A
    LSR $01                     ; F39C
    ROR $00                     ; F39E
    LSR $01                     ; F3A0
    ROR $00                     ; F3A2
    LSR $01                     ; F3A4
    ROR $00                     ; F3A6
    LSR $01                     ; F3A8
    ROR $00                     ; F3AA
    LDA Reg2010_Shadow          ; F3AC
    AND #$08                    ; F3AE
    BEQ LF3BD                   ; F3B0
    .byte $A5,$48,$0A,$18,$69,$00,$18,$65,$00,$85,$00
LF3BD:
    LDA Reg2010_Shadow          ; F3BD
    AND #$08                    ; F3BF
    BNE LF3D1                   ; F3C1
    LDA LaunchChrBase           ; F3C3
    ASL A                       ; F3C5
    CLC                         ; F3C6
    ADC #$00                    ; F3C7
    ASL A                       ; F3C9
    ASL A                       ; F3CA
    ASL A                       ; F3CB
    CLC                         ; F3CC
    ADC $00                     ; F3CD
    STA $00                     ; F3CF
LF3D1:
    LDA $0C10                   ; F3D1
    AND #$07                    ; F3D4
    STA $01                     ; F3D6
    LDA $0C10                   ; F3D8
    AND #$F0                    ; F3DB
    LSR A                       ; F3DD
    LSR A                       ; F3DE
    LSR A                       ; F3DF
    LSR A                       ; F3E0
    LSR A                       ; F3E1
    LSR A                       ; F3E2
    TAY                         ; F3E3
LF3E4:
    LDA $00                     ; F3E4
    STA a:ChrBank1000,Y         ; F3E6
    INY                         ; F3E9
    TYA                         ; F3EA
    AND #$03                    ; F3EB
    TAY                         ; F3ED
    INC $00                     ; F3EE
    DEC $01                     ; F3F0
    BNE LF3E4                   ; F3F2
    RTS                         ; F3F4
SetObjectPalettes:
    LDX #$00                    ; F3F5
    LDY #$02                    ; F3F7
    STY $03                     ; F3F9
SetObjectPalettesNext:
    LDY $03                     ; F3FB
    LDA ($04),Y                 ; F3FD
    STA $00                     ; F3FF
    INY                         ; F401
    LDA ($04),Y                 ; F402
    STA $01                     ; F404
    INY                         ; F406
    STY $03                     ; F407
    LDA $00                     ; F409
    ORA $01                     ; F40B
    BNE LF412                   ; F40D
    JMP LF4A1                   ; F40F
LF412:
    LDA $03                     ; F412
    SEC                         ; F414
    SBC #$04                    ; F415
    ASL A                       ; F417
    CLC                         ; F418
    ADC #$10                    ; F419
    TAX                         ; F41B
    LDY #$00                    ; F41C
    INY                         ; F41E
    INX                         ; F41F
    LDA ($00),Y                 ; F420
    INY                         ; F422
    STA PaletteBuffer,X         ; F423
    INX                         ; F426
    LDA ($00),Y                 ; F427
    INY                         ; F429
    STA PaletteBuffer,X         ; F42A
    INX                         ; F42D
    LDA ($00),Y                 ; F42E
    INY                         ; F430
    STA PaletteBuffer,X         ; F431
    INX                         ; F434
    TXA                         ; F435
    SEC                         ; F436
    SBC #$04                    ; F437
    CLC                         ; F439
    ADC #$20                    ; F43A
    TAX                         ; F43C
    LDA ($00),Y                 ; F43D
    INY                         ; F43F
    STA PaletteBuffer,X         ; F440
    INX                         ; F443
    LDA ($00),Y                 ; F444
    INY                         ; F446
    STA PaletteBuffer,X         ; F447
    INX                         ; F44A
    LDA ($00),Y                 ; F44B
    INY                         ; F44D
    STA PaletteBuffer,X         ; F44E
    INX                         ; F451
    LDA ($00),Y                 ; F452
    INY                         ; F454
    STA PaletteBuffer,X         ; F455
    INX                         ; F458
    TXA                         ; F459
    SEC                         ; F45A
    SBC #$04                    ; F45B
    CLC                         ; F45D
    ADC #$20                    ; F45E
    TAX                         ; F460
    LDA ($00),Y                 ; F461
    INY                         ; F463
    STA PaletteBuffer,X         ; F464
    INX                         ; F467
    LDA ($00),Y                 ; F468
    INY                         ; F46A
    STA PaletteBuffer,X         ; F46B
    INX                         ; F46E
    LDA ($00),Y                 ; F46F
    INY                         ; F471
    STA PaletteBuffer,X         ; F472
    INX                         ; F475
    LDA ($00),Y                 ; F476
    INY                         ; F478
    STA PaletteBuffer,X         ; F479
    INX                         ; F47C
    TXA                         ; F47D
    SEC                         ; F47E
    SBC #$04                    ; F47F
    CLC                         ; F481
    ADC #$20                    ; F482
    TAX                         ; F484
    LDA ($00),Y                 ; F485
    INY                         ; F487
    STA PaletteBuffer,X         ; F488
    INX                         ; F48B
    LDA ($00),Y                 ; F48C
    INY                         ; F48E
    STA PaletteBuffer,X         ; F48F
    INX                         ; F492
    LDA ($00),Y                 ; F493
    INY                         ; F495
    STA PaletteBuffer,X         ; F496
    INX                         ; F499
    LDA ($00),Y                 ; F49A
    INY                         ; F49C
    STA PaletteBuffer,X         ; F49D
    INX                         ; F4A0
LF4A1:
    LDY $03                     ; F4A1
    CPY #$0A                    ; F4A3
    BEQ LF4AA                   ; F4A5
    JMP SetObjectPalettesNext   ; F4A7
LF4AA:
    LDX $16                     ; F4AA
    RTS                         ; F4AC
DrawObjectSprites:
    LDY #$13                    ; F4AD
    LDA ($04),Y                 ; F4AF
    STA $06                     ; F4B1
    INY                         ; F4B3
LF4B4:
    LDX $38                     ; F4B4
    LDA ($04),Y                 ; F4B6
    CLC                         ; F4B8
    ADC $0C06                   ; F4B9
    STA OAMBuffer,X             ; F4BC
    INY                         ; F4BF
    LDA ($04),Y                 ; F4C0
    CLC                         ; F4C2
    ADC $0C08                   ; F4C3
    STA $0203,X                 ; F4C6
    INY                         ; F4C9
    LDA $0C10                   ; F4CA
    AND #$F0                    ; F4CD
    CLC                         ; F4CF
    ADC ($04),Y                 ; F4D0
    STA $0201,X                 ; F4D2
    INY                         ; F4D5
    LDA $0C0B                   ; F4D6
    AND #$21                    ; F4D9
    EOR ($04),Y                 ; F4DB
    STA $0202,X                 ; F4DD
    INY                         ; F4E0
    LDA $0C08                   ; F4E1
    SEC                         ; F4E4
    SBC $0203,X                 ; F4E5
    BCS LF4EC                   ; F4E8
    EOR #$FF                    ; F4EA
LF4EC:
    CMP #$80                    ; F4EC
    BCC LF4F5                   ; F4EE
    LDA #$F4                    ; F4F0
    STA OAMBuffer,X             ; F4F2
LF4F5:
    LDA $38                     ; F4F5
    CLC                         ; F4F7
    ADC #$C4                    ; F4F8
    STA $38                     ; F4FA
    DEC $06                     ; F4FC
    BNE LF4B4                   ; F4FE
    RTS                         ; F500
ClrACTFun:
    LDA #$F8                    ; F501
    STA OAMBuffer               ; F503
    STA $0204                   ; F506
    STA $0208                   ; F509
    STA $020C                   ; F50C
    STA $0210                   ; F50F
    STA $0214                   ; F512
    STA $0218                   ; F515
    STA $021C                   ; F518
    STA $0220                   ; F51B
    STA $0224                   ; F51E
    STA $0228                   ; F521
    STA $022C                   ; F524
    STA $0230                   ; F527
    STA $0234                   ; F52A
    STA $0238                   ; F52D
    STA $023C                   ; F530
    STA $0240                   ; F533
    STA $0244                   ; F536
    STA $0248                   ; F539
    STA $024C                   ; F53C
    STA $0250                   ; F53F
    STA $0254                   ; F542
    STA $0258                   ; F545
    STA $025C                   ; F548
    STA $0260                   ; F54B
    STA $0264                   ; F54E
    STA $0268                   ; F551
    STA $026C                   ; F554
    STA $0270                   ; F557
    STA $0274                   ; F55A
    STA $0278                   ; F55D
    STA $027C                   ; F560
    STA $0280                   ; F563
    STA $0284                   ; F566
    STA $0288                   ; F569
    STA $028C                   ; F56C
    STA $0290                   ; F56F
    STA $0294                   ; F572
    STA $0298                   ; F575
    STA $029C                   ; F578
    STA $02A0                   ; F57B
    STA $02A4                   ; F57E
    STA $02A8                   ; F581
    STA $02AC                   ; F584
    STA $02B0                   ; F587
    STA $02B4                   ; F58A
    STA $02B8                   ; F58D
    STA $02BC                   ; F590
    STA $02C0                   ; F593
    STA $02C4                   ; F596
    STA $02C8                   ; F599
    STA $02CC                   ; F59C
    STA $02D0                   ; F59F
    STA $02D4                   ; F5A2
    STA $02D8                   ; F5A5
    STA $02DC                   ; F5A8
    STA $02E0                   ; F5AB
    STA $02E4                   ; F5AE
    STA $02E8                   ; F5B1
    STA $02EC                   ; F5B4
    STA $02F0                   ; F5B7
    STA $02F4                   ; F5BA
    STA $02F8                   ; F5BD
    STA $02FC                   ; F5C0
    LDA $38                     ; F5C3
    CLC                         ; F5C5
    ADC #$4C                    ; F5C6
    STA $38                     ; F5C8
    RTS                         ; F5CA
    .byte $0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85,$05,$90,$0A,$B9,$01
    .byte $81,$85,$04,$B9,$02,$81,$85,$05,$20,$AD,$F4,$60,$20,$F4,$F5,$20
    .byte $FC,$F5,$20,$04,$F6,$20,$0C,$F6,$60,$A0,$00,$A2,$00,$20,$14,$F6
    .byte $60,$A0,$10,$A2,$04,$20,$14,$F6,$60,$A0,$20,$A2,$08,$20,$14,$F6
    .byte $60,$A0,$30,$A2,$0C,$20,$14,$F6,$60,$B1,$04,$9D,$10,$04,$C8,$B1
    .byte $04,$9D,$11,$04,$C8,$B1,$04,$9D,$12,$04,$C8,$B1,$04,$9D,$13,$04
    .byte $C8,$B1,$04,$9D,$30,$04,$C8,$B1,$04,$9D,$31,$04,$C8,$B1,$04,$9D
    .byte $32,$04,$C8,$B1,$04,$9D,$33,$04,$C8,$B1,$04,$9D,$50,$04,$C8,$B1
    .byte $04,$9D,$51,$04,$C8,$B1,$04,$9D,$52,$04,$C8,$B1,$04,$9D,$53,$04
    .byte $C8,$B1,$04,$9D,$70,$04,$C8,$B1,$04,$9D,$71,$04,$C8,$B1,$04,$9D
    .byte $72,$04,$C8,$B1,$04,$9D,$73,$04,$BD,$00,$04,$9D,$10,$04,$60
ProMain:
    CLD                         ; F67A
    SEI                         ; F67B
    LDX #$FF                    ; F67C
    TXS                         ; F67E
    LDA #$00                    ; F67F
    STA PPUCTRL                 ; F681
    STA PPUMASK                 ; F684
    STA PPUSCROLL               ; F687
    STA PPUSCROLL               ; F68A
    STA VT_TIMER_IRQOFF         ; F68D
    LDX #$02                    ; F690
LF692:
    BIT PPUSTATUS               ; F692
    BPL LF692                   ; F695
LF697:
    BIT PPUSTATUS               ; F697
    BMI LF697                   ; F69A
    DEX                         ; F69C
    BNE LF692                   ; F69D
    LDA #$C0                    ; F69F
    STA JOY2                    ; F6A1
    LDX #$00                    ; F6A4
    LDA #$3F                    ; F6A6
    STA PPUADDR                 ; F6A8
    LDA #$00                    ; F6AB
    STA PPUADDR                 ; F6AD
LF6B0:
    LDA #$3F                    ; F6B0
    STA PPUDATA                 ; F6B2
    DEX                         ; F6B5
    BNE LF6B0                   ; F6B6
    LDA #$20                    ; F6B8
    STA PPUADDR                 ; F6BA
    LDA #$00                    ; F6BD
    STA PPUADDR                 ; F6BF
    LDX #$00                    ; F6C2
    LDY #$00                    ; F6C4
LF6C6:
    LDA #$00                    ; F6C6
    STA PPUDATA                 ; F6C8
    INY                         ; F6CB
    BNE LF6C6                   ; F6CC
    INX                         ; F6CE
    CPX #$10                    ; F6CF
    BNE LF6C6                   ; F6D1
    LDA #$00                    ; F6D3
    LDX #$00                    ; F6D5
LF6D7:
    STA $00,X                   ; F6D7
    STA OAMBuffer,X             ; F6D9
    STA VramQueue,X             ; F6DC
    STA PaletteBuffer,X         ; F6DF
    STA $0500,X                 ; F6E2
    STA $0600,X                 ; F6E5
    STA $0700,X                 ; F6E8
    INX                         ; F6EB
    BNE LF6D7                   ; F6EC
    LDA $01FD                   ; F6EE
    STA Reg2018_Shadow          ; F6F1
    LDA $01FE                   ; F6F3
    STA LaunchChrBase           ; F6F6
    LDA $01FF                   ; F6F8
    STA LaunchSubGame           ; F6FB
    LDA #$00                    ; F6FD
    STA SND_CHN                 ; F6FF
    LDA #$2C                    ; F702
    STA NMIFunPtr               ; F704
    LDA #$F8                    ; F706
    STA $3D                     ; F708
    LDA #$B9                    ; F70A
    STA IRQFunPtr               ; F70C
    LDA #$F8                    ; F70E
    STA $3B                     ; F710
    LDA #$00                    ; F712
    STA IRQEnable               ; F714
    LDA #$FF                    ; F716
    STA PortC000Val             ; F718
    LDA #$80                    ; F71A
    STA PPUCTRL                 ; F71C
    LDA #$1E                    ; F71F
    STA PPUMASK                 ; F721
    LDA #$FE                    ; F724
    STA $0CDF                   ; F726
    CLI                         ; F729
PM_L0:
    LDA NMIFlag                 ; F72A
    ORA #$80                    ; F72C
    STA NMIFlag                 ; F72E
    JSR ClrACTFun               ; F730
    JSR BiosKeyFun              ; F733
    JSR AllEVTCVTFun            ; F736
    JSR AllEVTPosiFun           ; F739
    JSR LD8D5                   ; F73C
    JSR RunStateMachine         ; F73F
    JSR LDB8C                   ; F742
    JSR PlayerRunFun            ; F745
    JSR LD36E                   ; F748
    JSR AllEVTRunFunFrom1       ; F74B
    JSR AllEVTActFunBanked      ; F74E
    JSR ClearHitFlags           ; F751
    JSR DrawObjects             ; F754
    LDA NMIFlag                 ; F757
    AND #$7F                    ; F759
    STA NMIFlag                 ; F75B
    JSR WaitNMI                 ; F75D
    JMP PM_L0                   ; F760
AllEVTCVTFun:
    LDX #$00                    ; F763
LF765:
    LDA EVTConvert,X            ; F765
    AND #$80                    ; F768
    BEQ LF777                   ; F76A
    LDA EVTPROBank,X            ; F76C
    STA AddrA000Bank            ; F76F
    JSR MapRomA000              ; F771
    JSR EVTCVTFun               ; F774
LF777:
    INX                         ; F777
    CPX #$10                    ; F778
    BNE LF765                   ; F77A
    RTS                         ; F77C
AllEVTPosiFun:
    LDX #$00                    ; F77D
LF77F:
    LDA EVTConvert,X            ; F77F
    AND #$40                    ; F782
    BEQ LF789                   ; F784
    JSR EVTPosiFun              ; F786
LF789:
    INX                         ; F789
    CPX #$10                    ; F78A
    BNE LF77F                   ; F78C
    RTS                         ; F78E
PlayerRunFun:
    LDX #$00                    ; F78F
LF791:
    LDA EVTConvert,X            ; F791
    AND #$40                    ; F794
    BEQ LF7A3                   ; F796
    LDA EVTPROBank,X            ; F798
    STA AddrA000Bank            ; F79B
    JSR MapRomA000              ; F79D
    JSR EVTRunFun               ; F7A0
LF7A3:
    INX                         ; F7A3
    CPX #$01                    ; F7A4
    BNE LF791                   ; F7A6
    RTS                         ; F7A8
AllEVTRunFunFrom1:
    LDX #$01                    ; F7A9
LF7AB:
    LDA EVTConvert,X            ; F7AB
    AND #$40                    ; F7AE
    BEQ LF7BD                   ; F7B0
    LDA EVTPROBank,X            ; F7B2
    STA AddrA000Bank            ; F7B5
    JSR MapRomA000              ; F7B7
    JSR EVTRunFun               ; F7BA
LF7BD:
    INX                         ; F7BD
    CPX #$10                    ; F7BE
    BNE LF7AB                   ; F7C0
    RTS                         ; F7C2
AllEVTActFunBanked:
    LDA NMIFlag                 ; F7C3
    AND #$F7                    ; F7C5
    STA NMIFlag                 ; F7C7
    LDX #$00                    ; F7C9
LF7CB:
    LDA EVTConvert,X            ; F7CB
    AND #$40                    ; F7CE
    BEQ LF7DD                   ; F7D0
    LDA EVTPROBank,X            ; F7D2
    STA AddrA000Bank            ; F7D5
    JSR MapRomA000              ; F7D7
    JSR EVTActFun               ; F7DA
LF7DD:
    INX                         ; F7DD
    CPX #$10                    ; F7DE
    BNE LF7CB                   ; F7E0
    RTS                         ; F7E2
    .byte $A2,$00,$BD,$70,$09,$29,$40,$F0,$13,$BD,$90,$09,$29,$80,$D0,$0C
    .byte $BD,$40,$08,$9D,$90,$08,$BD,$70,$08,$9D,$A0,$08,$E8,$E0,$10,$D0
    .byte $E1,$60
NMI:
    PHP                         ; F805
    PHA                         ; F806
    TXA                         ; F807
    PHA                         ; F808
    TYA                         ; F809
    PHA                         ; F80A
    JSR JmpNMIFunPtr            ; F80B
    LDA Addr8000Bank            ; F80E
    PHA                         ; F810
    LDA #$08                    ; F811
    STA Addr8000Bank            ; F813
    JSR MapRom8000              ; F815
    JSR $975B                   ; F818
    PLA                         ; F81B
    STA Addr8000Bank            ; F81C
    JSR MapRom8000              ; F81E
    PLA                         ; F821
    TAY                         ; F822
    PLA                         ; F823
    TAX                         ; F824
    PLA                         ; F825
    PLP                         ; F826
    RTI                         ; F827
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; F828
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; F82C
    LDA #$00                    ; F82F
    STA $29                     ; F831
    STA $2A                     ; F833
    STA $2B                     ; F835
    JSR LE488                   ; F837
    LDA PPUCTRL_Shadow          ; F83A
    AND #$7F                    ; F83C
    STA PPUCTRL                 ; F83E
    LDA PPUMASK_Shadow          ; F841
    AND #$E7                    ; F843
    STA PPUMASK                 ; F845
    LDA NMIFlag                 ; F848
    AND #$80                    ; F84A
    BNE LF87F                   ; F84C
    LDA FrameCounter            ; F84E
    CLC                         ; F850
    ADC #$01                    ; F851
    STA FrameCounter            ; F853
    LDA $27                     ; F855
    ADC #$00                    ; F857
    STA $27                     ; F859
    LDA $28                     ; F85B
    ADC #$00                    ; F85D
    STA $28                     ; F85F
    JSR WriteChrBanks           ; F861
    JSR NmiVramBurst            ; F864
    JSR LE366                   ; F867
    JSR FlushVramQueue          ; F86A
    JSR UploadPalette           ; F86D
    LDA #$00                    ; F870
    STA VT_DMACTRL              ; F872
    LDA #$00                    ; F875
    STA OAMADDR                 ; F877
    LDA #$02                    ; F87A
    STA OAMDMA                  ; F87C
LF87F:
    LDA ScrollX                 ; F87F
    STA PPUSCROLL               ; F881
    LDA ScrollY                 ; F884
    STA PPUSCROLL               ; F886
    LDA Reg4106_Shadow          ; F889
    STA VT_4106                 ; F88B
    LDA Reg2010_Shadow          ; F88E
    STA VT_GFXCTRL1             ; F890
    LDA Reg2018_Shadow          ; F893
    STA VT_CHR_VA18             ; F895
    LDA PPUCTRL_Shadow          ; F898
    ORA #$80                    ; F89A
    STA PPUCTRL                 ; F89C
    LDA PPUMASK_Shadow          ; F89F
    STA PPUMASK                 ; F8A1
    RTS                         ; F8A4
IRQ:
    PHP                         ; F8A5
    PHA                         ; F8A6
    TXA                         ; F8A7
    PHA                         ; F8A8
    TYA                         ; F8A9
    PHA                         ; F8AA
    JSR JmpIRQFunPtr            ; F8AB
    PLA                         ; F8AE
    TAY                         ; F8AF
    PLA                         ; F8B0
    TAX                         ; F8B1
    PLA                         ; F8B2
    PLP                         ; F8B3
    RTI                         ; F8B4
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; F8B5
    .byte $60
    LDY #$0A                    ; F8B9
LF8BB:
    DEY                         ; F8BB
    BNE LF8BB                   ; F8BC
    LDA #$00                    ; F8BE
    STA VT_TIMER_IRQOFF         ; F8C0
    LDA $1C                     ; F8C3
    STA PPUADDR                 ; F8C5
    LDA $1D                     ; F8C8
    STA PPUADDR                 ; F8CA
    LDA $22                     ; F8CD
    STA PPUSCROLL               ; F8CF
    LDA $23                     ; F8D2
    STA PPUSCROLL               ; F8D4
    LDA $20                     ; F8D7
    STA PPUCTRL                 ; F8D9
    LDA $21                     ; F8DC
    STA PPUMASK                 ; F8DE
    RTS                         ; F8E1
    .incbin "baserom.bin", $30F8E2, $071E   ; 0% drawn as graphics, 0% read by CPU
