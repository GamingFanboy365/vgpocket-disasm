; Boot menu -- bank $03F, file $07E000-$07FFFF, CPU $E000-$FFFF
; code 1781 bytes, CPU data 13, graphics 0, untouched 6517
.segment "BANK_03F"

    .byte $EA,$00,$0E,$05,$0E,$0A,$0C,$0E,$05,$0F,$A9,$FF,$85,$0D,$60,$A6
    .byte $0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D,$BD,$00,$06,$E6,$0D,$60
    .byte $A4,$0D,$88,$99,$00,$06,$84,$0D,$60,$A4,$0D,$B9,$00,$06,$E6,$0D
    .byte $60
LE031:
    LDA #$00                    ; E031
    STA $8B                     ; E033
    LDA $3E                     ; E035
    ORA #$10                    ; E037
    STA $3E                     ; E039
    LDA $18                     ; E03B
    AND #$7F                    ; E03D
    STA PPUCTRL                 ; E03F
    LDA $19                     ; E042
    ORA #$1E                    ; E044
    STA $19                     ; E046
    JSR ClearPaletteBuffer      ; E048
    JSR WaitVBlankStart         ; E04B
    JSR UploadPalette           ; E04E
    LDA $19                     ; E051
    STA PPUMASK                 ; E053
    LDA $1E                     ; E056
    STA VT_4106                 ; E058
    LDA $52                     ; E05B
    ASL A                       ; E05D
    TAY                         ; E05E
    LDA LC001,Y                 ; E05F
    STA $04                     ; E062
    LDA LC002,Y                 ; E064
    STA $05                     ; E067
    BCC LE075                   ; E069
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LE075:
    LDY #$00                    ; E075
    LDA ($04),Y                 ; E077
    STA $4A                     ; E079
    INY                         ; E07B
    LDA ($04),Y                 ; E07C
    STA $4B                     ; E07E
    INY                         ; E080
    LDA ($04),Y                 ; E081
    STA $57                     ; E083
    INY                         ; E085
    LDA ($04),Y                 ; E086
    STA $56                     ; E088
    INY                         ; E08A
    LDA ($04),Y                 ; E08B
    STA $4C                     ; E08D
    INY                         ; E08F
    LDA ($04),Y                 ; E090
    STA $4D                     ; E092
    INY                         ; E094
    LDA ($04),Y                 ; E095
    STA $53                     ; E097
    INY                         ; E099
    LDA ($04),Y                 ; E09A
    STA $54                     ; E09C
    INY                         ; E09E
    LDA ($04),Y                 ; E09F
    STA $4E                     ; E0A1
    INY                         ; E0A3
    LDA ($04),Y                 ; E0A4
    STA $4F                     ; E0A6
    INY                         ; E0A8
    LDA ($04),Y                 ; E0A9
    STA $50                     ; E0AB
    INY                         ; E0AD
    LDA ($04),Y                 ; E0AE
    STA $51                     ; E0B0
    LDA $24                     ; E0B2
    AND #$6D                    ; E0B4
    ORA #$04                    ; E0B6
    ORA $4B                     ; E0B8
    STA $24                     ; E0BA
    STA VT_GFXCTRL1             ; E0BC
    LDA $24                     ; E0BF
    AND #$10                    ; E0C1
    BEQ LE0DB                   ; E0C3
    LDA $48                     ; E0C5
    CLC                         ; E0C7
    ADC #$00                    ; E0C8
    ASL A                       ; E0CA
    CLC                         ; E0CB
    ADC $4C                     ; E0CC
    STA $4C                     ; E0CE
    LDA $48                     ; E0D0
    CLC                         ; E0D2
    ADC #$00                    ; E0D3
    ASL A                       ; E0D5
    CLC                         ; E0D6
    ADC $4D                     ; E0D7
    STA $4D                     ; E0D9
LE0DB:
    LDA $24                     ; E0DB
    AND #$10                    ; E0DD
    BNE LE0FD                   ; E0DF
    LDA $48                     ; E0E1
    CLC                         ; E0E3
    ADC #$00                    ; E0E4
    ASL A                       ; E0E6
    ASL A                       ; E0E7
    ASL A                       ; E0E8
    ASL A                       ; E0E9
    CLC                         ; E0EA
    ADC $4C                     ; E0EB
    STA $4C                     ; E0ED
    LDA $48                     ; E0EF
    CLC                         ; E0F1
    ADC #$00                    ; E0F2
    ASL A                       ; E0F4
    ASL A                       ; E0F5
    ASL A                       ; E0F6
    ASL A                       ; E0F7
    CLC                         ; E0F8
    ADC $4D                     ; E0F9
    STA $4D                     ; E0FB
LE0FD:
    LDA $4C                     ; E0FD
    STA $41                     ; E0FF
    LDA $4D                     ; E101
    STA $42                     ; E103
    JSR WriteChrBanks           ; E105
    LDA $25                     ; E108
    AND #$F7                    ; E10A
    ORA $53                     ; E10C
    STA $25                     ; E10E
    STA VT_CHR_VA18             ; E110
    JSR DrawStageNametables     ; E113
    LDA $50                     ; E116
    STA $04                     ; E118
    LDA $51                     ; E11A
    STA $05                     ; E11C
    LDY #$00                    ; E11E
    LDX #$00                    ; E120
LE122:
    LDA ($04),Y                 ; E122
    STA $0400,X                 ; E124
    INY                         ; E127
    LDA ($04),Y                 ; E128
    STA $0480,X                 ; E12A
    INY                         ; E12D
    INX                         ; E12E
    CPX #$10                    ; E12F
    BNE LE122                   ; E131
    LDX #$00                    ; E133
LE135:
    LDA ($04),Y                 ; E135
    STA $0420,X                 ; E137
    INY                         ; E13A
    LDA ($04),Y                 ; E13B
    STA $04A0,X                 ; E13D
    INY                         ; E140
    INX                         ; E141
    CPX #$10                    ; E142
    BNE LE135                   ; E144
    LDX #$00                    ; E146
LE148:
    LDA ($04),Y                 ; E148
    STA $0440,X                 ; E14A
    INY                         ; E14D
    LDA ($04),Y                 ; E14E
    STA $04C0,X                 ; E150
    INY                         ; E153
    INX                         ; E154
    CPX #$10                    ; E155
    BNE LE148                   ; E157
    LDX #$00                    ; E159
LE15B:
    LDA ($04),Y                 ; E15B
    STA $0460,X                 ; E15D
    INY                         ; E160
    LDA ($04),Y                 ; E161
    STA $04E0,X                 ; E163
    INY                         ; E166
    INX                         ; E167
    CPX #$10                    ; E168
    BNE LE15B                   ; E16A
    LDA $0400                   ; E16C
    STA $0408                   ; E16F
    STA $0410                   ; E172
    STA $0418                   ; E175
    LDA $55                     ; E178
    AND #$03                    ; E17A
    STA $0F                     ; E17C
    LDA $18                     ; E17E
    AND #$FC                    ; E180
    ORA $0F                     ; E182
    STA $18                     ; E184
    LDA $58                     ; E186
    STA $1B                     ; E188
    LDA $59                     ; E18A
    STA $1A                     ; E18C
    JSR WaitVBlankStart         ; E18E
    LDA $1A                     ; E191
    STA PPUSCROLL               ; E193
    LDA $1B                     ; E196
    STA PPUSCROLL               ; E198
    LDA $24                     ; E19B
    STA VT_GFXCTRL1             ; E19D
    LDA $18                     ; E1A0
    STA PPUCTRL                 ; E1A2
    LDA $19                     ; E1A5
    STA PPUMASK                 ; E1A7
    RTS                         ; E1AA
DrawStageNametables:
    LDA $4A                     ; E1AB
    AND #$03                    ; E1AD
    JSR JumpTableA              ; E1AF
    .word LE1BA                 ; E1B2
    .word LE1CA                 ; E1B4
    .word LE1E9                 ; E1B6
    .word LE208                 ; E1B8
LE1BA:
    LDA #$00                    ; E1BA
    STA $17                     ; E1BC
    LDA #$00                    ; E1BE
    STA $00                     ; E1C0
    LDA #$20                    ; E1C2
    STA $01                     ; E1C4
    JSR DrawNametable           ; E1C6
    RTS                         ; E1C9
LE1CA:
    LDA #$00                    ; E1CA
    STA $17                     ; E1CC
    LDA #$00                    ; E1CE
    STA $00                     ; E1D0
    LDA #$20                    ; E1D2
    STA $01                     ; E1D4
    JSR DrawNametable           ; E1D6
    LDA #$01                    ; E1D9
    STA $17                     ; E1DB
    LDA #$00                    ; E1DD
    STA $00                     ; E1DF
    LDA #$2C                    ; E1E1
    STA $01                     ; E1E3
    JSR DrawNametable           ; E1E5
    RTS                         ; E1E8
LE1E9:
    LDA #$00                    ; E1E9
    STA $17                     ; E1EB
    LDA #$00                    ; E1ED
    STA $00                     ; E1EF
    LDA #$20                    ; E1F1
    STA $01                     ; E1F3
    JSR DrawNametable           ; E1F5
    LDA #$01                    ; E1F8
    STA $17                     ; E1FA
    LDA #$00                    ; E1FC
    STA $00                     ; E1FE
    LDA #$2C                    ; E200
    STA $01                     ; E202
    JSR DrawNametable           ; E204
    RTS                         ; E207
LE208:
    LDA #$00                    ; E208
    STA $17                     ; E20A
    LDA #$00                    ; E20C
    STA $00                     ; E20E
    LDA #$20                    ; E210
    STA $01                     ; E212
    JSR DrawNametable           ; E214
    RTS                         ; E217
DrawNametable:
    LDA $4E                     ; E218
    CLC                         ; E21A
    ADC $17                     ; E21B
    STA $06                     ; E21D
    LDA $4F                     ; E21F
    ADC #$00                    ; E221
    STA $07                     ; E223
    LSR $06                     ; E225
    ROR $07                     ; E227
    LSR $06                     ; E229
    ROR $07                     ; E22B
    LSR $06                     ; E22D
    ROR $07                     ; E22F
    LDA #$3B                    ; E231
    CLC                         ; E233
    ADC $06                     ; E234
    STA $02                     ; E236
    LDA #$00                    ; E238
    CLC                         ; E23A
    ADC $07                     ; E23B
    STA $03                     ; E23D
    LDA $02                     ; E23F
    STA $30                     ; E241
    JSR MapRom8000              ; E243
    LDA $4E                     ; E246
    CLC                         ; E248
    ADC $17                     ; E249
    AND #$07                    ; E24B
    STA $07                     ; E24D
    LDA $4F                     ; E24F
    ADC #$00                    ; E251
    STA $06                     ; E253
    ASL $07                     ; E255
    ASL $07                     ; E257
    LDA $07                     ; E259
    CLC                         ; E25B
    ADC #$80                    ; E25C
    STA $05                     ; E25E
    LDA $06                     ; E260
    STA $04                     ; E262
    LDA #$00                    ; E264
    STA $06                     ; E266
    LDA #$04                    ; E268
    STA $07                     ; E26A
    LDA $00                     ; E26C
    STA $8C                     ; E26E
    LDA $01                     ; E270
    STA $8D                     ; E272
LE274:
    LDY #$00                    ; E274
LE276:
    LDX #$00                    ; E276
LE278:
    LDA ($04),Y                 ; E278
    STA $0100,X                 ; E27A
    INY                         ; E27D
    INX                         ; E27E
    CPX #$40                    ; E27F
    BNE LE278                   ; E281
    JSR WaitVBlankStart         ; E283
    JSR LE2CF                   ; E286
    LDA $8C                     ; E289
    CLC                         ; E28B
    ADC #$40                    ; E28C
    STA $8C                     ; E28E
    LDA $8D                     ; E290
    ADC #$00                    ; E292
    STA $8D                     ; E294
    CPY #$00                    ; E296
    BNE LE276                   ; E298
    INC $05                     ; E29A
    DEC $07                     ; E29C
    LDA $07                     ; E29E
    BNE LE274                   ; E2A0
    LDA $04                     ; E2A2
    SEC                         ; E2A4
    SBC #$40                    ; E2A5
    STA $04                     ; E2A7
    LDA $05                     ; E2A9
    SBC #$00                    ; E2AB
    STA $05                     ; E2AD
    LDA $01                     ; E2AF
    AND #$04                    ; E2B1
    STA $00                     ; E2B3
    LDA $01                     ; E2B5
    AND #$08                    ; E2B7
    LSR A                       ; E2B9
    ORA $00                     ; E2BA
    ASL A                       ; E2BC
    ASL A                       ; E2BD
    ASL A                       ; E2BE
    ASL A                       ; E2BF
    TAX                         ; E2C0
    LDY #$00                    ; E2C1
LE2C3:
    LDA ($04),Y                 ; E2C3
    STA $0160,X                 ; E2C5
    INX                         ; E2C8
    INY                         ; E2C9
    CPY #$40                    ; E2CA
    BNE LE2C3                   ; E2CC
    RTS                         ; E2CE
LE2CF:
    LDA $18                     ; E2CF
    AND #$7F                    ; E2D1
    AND #$FB                    ; E2D3
    STA PPUCTRL                 ; E2D5
    TSX                         ; E2D8
    STX $39                     ; E2D9
    LDX #$FF                    ; E2DB
    TXS                         ; E2DD
    LDA $8D                     ; E2DE
    STA PPUADDR                 ; E2E0
    LDA $8C                     ; E2E3
    STA PPUADDR                 ; E2E5
    PLA                         ; E2E8
    STA PPUDATA                 ; E2E9
    PLA                         ; E2EC
    STA PPUDATA                 ; E2ED
    PLA                         ; E2F0
    STA PPUDATA                 ; E2F1
    PLA                         ; E2F4
    STA PPUDATA                 ; E2F5
    PLA                         ; E2F8
    STA PPUDATA                 ; E2F9
    PLA                         ; E2FC
    STA PPUDATA                 ; E2FD
    PLA                         ; E300
    STA PPUDATA                 ; E301
    PLA                         ; E304
    STA PPUDATA                 ; E305
    PLA                         ; E308
    STA PPUDATA                 ; E309
    PLA                         ; E30C
    STA PPUDATA                 ; E30D
    PLA                         ; E310
    STA PPUDATA                 ; E311
    PLA                         ; E314
    STA PPUDATA                 ; E315
    PLA                         ; E318
    STA PPUDATA                 ; E319
    PLA                         ; E31C
    STA PPUDATA                 ; E31D
    PLA                         ; E320
    STA PPUDATA                 ; E321
    PLA                         ; E324
    STA PPUDATA                 ; E325
    PLA                         ; E328
    STA PPUDATA                 ; E329
    PLA                         ; E32C
    STA PPUDATA                 ; E32D
    PLA                         ; E330
    STA PPUDATA                 ; E331
    PLA                         ; E334
    STA PPUDATA                 ; E335
    PLA                         ; E338
    STA PPUDATA                 ; E339
    PLA                         ; E33C
    STA PPUDATA                 ; E33D
    PLA                         ; E340
    STA PPUDATA                 ; E341
    PLA                         ; E344
    STA PPUDATA                 ; E345
    PLA                         ; E348
    STA PPUDATA                 ; E349
    PLA                         ; E34C
    STA PPUDATA                 ; E34D
    PLA                         ; E350
    STA PPUDATA                 ; E351
    PLA                         ; E354
    STA PPUDATA                 ; E355
    PLA                         ; E358
    STA PPUDATA                 ; E359
    PLA                         ; E35C
    STA PPUDATA                 ; E35D
    PLA                         ; E360
    STA PPUDATA                 ; E361
    PLA                         ; E364
    STA PPUDATA                 ; E365
    PLA                         ; E368
    STA PPUDATA                 ; E369
    PLA                         ; E36C
    STA PPUDATA                 ; E36D
    PLA                         ; E370
    STA PPUDATA                 ; E371
    PLA                         ; E374
    STA PPUDATA                 ; E375
    PLA                         ; E378
    STA PPUDATA                 ; E379
    PLA                         ; E37C
    STA PPUDATA                 ; E37D
    PLA                         ; E380
    STA PPUDATA                 ; E381
    PLA                         ; E384
    STA PPUDATA                 ; E385
    PLA                         ; E388
    STA PPUDATA                 ; E389
    PLA                         ; E38C
    STA PPUDATA                 ; E38D
    PLA                         ; E390
    STA PPUDATA                 ; E391
    PLA                         ; E394
    STA PPUDATA                 ; E395
    PLA                         ; E398
    STA PPUDATA                 ; E399
    PLA                         ; E39C
    STA PPUDATA                 ; E39D
    PLA                         ; E3A0
    STA PPUDATA                 ; E3A1
    PLA                         ; E3A4
    STA PPUDATA                 ; E3A5
    PLA                         ; E3A8
    STA PPUDATA                 ; E3A9
    PLA                         ; E3AC
    STA PPUDATA                 ; E3AD
    PLA                         ; E3B0
    STA PPUDATA                 ; E3B1
    PLA                         ; E3B4
    STA PPUDATA                 ; E3B5
    PLA                         ; E3B8
    STA PPUDATA                 ; E3B9
    PLA                         ; E3BC
    STA PPUDATA                 ; E3BD
    PLA                         ; E3C0
    STA PPUDATA                 ; E3C1
    PLA                         ; E3C4
    STA PPUDATA                 ; E3C5
    PLA                         ; E3C8
    STA PPUDATA                 ; E3C9
    PLA                         ; E3CC
    STA PPUDATA                 ; E3CD
    PLA                         ; E3D0
    STA PPUDATA                 ; E3D1
    PLA                         ; E3D4
    STA PPUDATA                 ; E3D5
    PLA                         ; E3D8
    STA PPUDATA                 ; E3D9
    PLA                         ; E3DC
    STA PPUDATA                 ; E3DD
    PLA                         ; E3E0
    STA PPUDATA                 ; E3E1
    PLA                         ; E3E4
    STA PPUDATA                 ; E3E5
    LDX $39                     ; E3E8
    TXS                         ; E3EA
    RTS                         ; E3EB
QueueScreenBlock:
    TYA                         ; E3EC
    PHA                         ; E3ED
    TXA                         ; E3EE
    PHA                         ; E3EF
    LDA $30                     ; E3F0
    PHA                         ; E3F2
    LDA $05                     ; E3F3
    LSR A                       ; E3F5
    LSR A                       ; E3F6
    CLC                         ; E3F7
    ADC $4E                     ; E3F8
    LSR A                       ; E3FA
    LSR A                       ; E3FB
    LSR A                       ; E3FC
    CLC                         ; E3FD
    ADC #$3B                    ; E3FE
    STA $30                     ; E400
    JSR MapRom8000              ; E402
    LDA $05                     ; E405
    AND #$03                    ; E407
    STA $01                     ; E409
    LDA $05                     ; E40B
    LSR A                       ; E40D
    LSR A                       ; E40E
    CLC                         ; E40F
    ADC $4E                     ; E410
    AND #$07                    ; E412
    ASL A                       ; E414
    ASL A                       ; E415
    CLC                         ; E416
    ADC $01                     ; E417
    CLC                         ; E419
    ADC #$80                    ; E41A
    STA $05                     ; E41C
    LDA $03                     ; E41E
    CLC                         ; E420
    AND #$0F                    ; E421
    ADC #$20                    ; E423
    STA $03                     ; E425
    LDX #$00                    ; E427
LE429:
    LDY #$00                    ; E429
    TXA                         ; E42B
    PHA                         ; E42C
    LDX $2D                     ; E42D
    LDA $03                     ; E42F
    STA $0300,X                 ; E431
    INX                         ; E434
    LDA $02                     ; E435
    STA $0300,X                 ; E437
    INX                         ; E43A
    LDA $06                     ; E43B
    SEC                         ; E43D
    SBC #$01                    ; E43E
    ORA #$40                    ; E440
    STA $0300,X                 ; E442
    INX                         ; E445
LE446:
    LDA ($04),Y                 ; E446
    STA $0300,X                 ; E448
    INX                         ; E44B
    INY                         ; E44C
    CPY $06                     ; E44D
    BNE LE446                   ; E44F
    STX $2D                     ; E451
    PLA                         ; E453
    TAX                         ; E454
    LDA $04                     ; E455
    CLC                         ; E457
    ADC #$20                    ; E458
    STA $04                     ; E45A
    LDA $05                     ; E45C
    ADC #$00                    ; E45E
    STA $05                     ; E460
    LDA $02                     ; E462
    CLC                         ; E464
    ADC #$20                    ; E465
    STA $02                     ; E467
    LDA $03                     ; E469
    ADC #$00                    ; E46B
    STA $03                     ; E46D
    INX                         ; E46F
    CPX $07                     ; E470
    BNE LE429                   ; E472
    PLA                         ; E474
    STA $30                     ; E475
    JSR MapRom8000              ; E477
    PLA                         ; E47A
    TAX                         ; E47B
    PLA                         ; E47C
    TAY                         ; E47D
    RTS                         ; E47E
    .incbin "baserom.bin", $07E47F, $11AE   ; 0% read by CPU
ClrACTFun:
    LDA #$F8                    ; F62D
    STA $0200                   ; F62F
    STA $0204                   ; F632
    STA $0208                   ; F635
    STA $020C                   ; F638
    STA $0210                   ; F63B
    STA $0214                   ; F63E
    STA $0218                   ; F641
    STA $021C                   ; F644
    STA $0220                   ; F647
    STA $0224                   ; F64A
    STA $0228                   ; F64D
    STA $022C                   ; F650
    STA $0230                   ; F653
    STA $0234                   ; F656
    STA $0238                   ; F659
    STA $023C                   ; F65C
    STA $0240                   ; F65F
    STA $0244                   ; F662
    STA $0248                   ; F665
    STA $024C                   ; F668
    STA $0250                   ; F66B
    STA $0254                   ; F66E
    STA $0258                   ; F671
    STA $025C                   ; F674
    STA $0260                   ; F677
    STA $0264                   ; F67A
    STA $0268                   ; F67D
    STA $026C                   ; F680
    STA $0270                   ; F683
    STA $0274                   ; F686
    STA $0278                   ; F689
    STA $027C                   ; F68C
    STA $0280                   ; F68F
    STA $0284                   ; F692
    STA $0288                   ; F695
    STA $028C                   ; F698
    STA $0290                   ; F69B
    STA $0294                   ; F69E
    STA $0298                   ; F6A1
    STA $029C                   ; F6A4
    STA $02A0                   ; F6A7
    STA $02A4                   ; F6AA
    STA $02A8                   ; F6AD
    STA $02AC                   ; F6B0
    STA $02B0                   ; F6B3
    STA $02B4                   ; F6B6
    STA $02B8                   ; F6B9
    STA $02BC                   ; F6BC
    STA $02C0                   ; F6BF
    STA $02C4                   ; F6C2
    STA $02C8                   ; F6C5
    STA $02CC                   ; F6C8
    STA $02D0                   ; F6CB
    STA $02D4                   ; F6CE
    STA $02D8                   ; F6D1
    STA $02DC                   ; F6D4
    STA $02E0                   ; F6D7
    STA $02E4                   ; F6DA
    STA $02E8                   ; F6DD
    STA $02EC                   ; F6E0
    STA $02F0                   ; F6E3
    STA $02F4                   ; F6E6
    STA $02F8                   ; F6E9
    STA $02FC                   ; F6EC
    LDA $38                     ; F6EF
    CLC                         ; F6F1
    ADC #$4C                    ; F6F2
    STA $38                     ; F6F4
    RTS                         ; F6F6
    .byte $0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85,$05,$90,$0A,$B9,$01
    .byte $81,$85,$04,$B9,$02,$81,$85,$05,$20,$DE,$F5,$60,$20,$20,$F7,$20
    .byte $28,$F7,$20,$30,$F7,$20,$38,$F7,$60,$A0,$00,$A2,$00,$20,$40,$F7
    .byte $60,$A0,$10,$A2,$04,$20,$40,$F7,$60,$A0,$20,$A2,$08,$20,$40,$F7
    .byte $60,$A0,$30,$A2,$0C,$20,$40,$F7,$60,$B1,$04,$9D,$10,$04,$C8,$B1
    .byte $04,$9D,$11,$04,$C8,$B1,$04,$9D,$12,$04,$C8,$B1,$04,$9D,$13,$04
    .byte $C8,$B1,$04,$9D,$30,$04,$C8,$B1,$04,$9D,$31,$04,$C8,$B1,$04,$9D
    .byte $32,$04,$C8,$B1,$04,$9D,$33,$04,$C8,$B1,$04,$9D,$50,$04,$C8,$B1
    .byte $04,$9D,$51,$04,$C8,$B1,$04,$9D,$52,$04,$C8,$B1,$04,$9D,$53,$04
    .byte $C8,$B1,$04,$9D,$70,$04,$C8,$B1,$04,$9D,$71,$04,$C8,$B1,$04,$9D
    .byte $72,$04,$C8,$B1,$04,$9D,$73,$04,$BD,$00,$04,$9D,$10,$04,$60
ProMain:
    CLD                         ; F7A6
    SEI                         ; F7A7
    LDX #$FF                    ; F7A8
    TXS                         ; F7AA
    LDA #$00                    ; F7AB
    STA PPUCTRL                 ; F7AD
    STA PPUMASK                 ; F7B0
    STA PPUSCROLL               ; F7B3
    STA PPUSCROLL               ; F7B6
    STA VT_TIMER_IRQOFF         ; F7B9
    LDA #$08                    ; F7BC
    STA VT_PRG_SIZE             ; F7BE
    LDX #$02                    ; F7C1
LF7C3:
    BIT PPUSTATUS               ; F7C3
    BPL LF7C3                   ; F7C6
LF7C8:
    BIT PPUSTATUS               ; F7C8
    BMI LF7C8                   ; F7CB
    DEX                         ; F7CD
    BNE LF7C3                   ; F7CE
    LDA #$C0                    ; F7D0
    STA JOY2                    ; F7D2
    LDX #$00                    ; F7D5
    LDA #$3F                    ; F7D7
    STA PPUADDR                 ; F7D9
    LDA #$00                    ; F7DC
    STA PPUADDR                 ; F7DE
LF7E1:
    LDA #$3F                    ; F7E1
    STA PPUDATA                 ; F7E3
    DEX                         ; F7E6
    BNE LF7E1                   ; F7E7
    LDA #$20                    ; F7E9
    STA PPUADDR                 ; F7EB
    LDA #$00                    ; F7EE
    STA PPUADDR                 ; F7F0
    LDX #$00                    ; F7F3
    LDY #$00                    ; F7F5
LF7F7:
    LDA #$00                    ; F7F7
    STA PPUDATA                 ; F7F9
    INY                         ; F7FC
    BNE LF7F7                   ; F7FD
    INX                         ; F7FF
    CPX #$10                    ; F800
    BNE LF7F7                   ; F802
    LDA #$00                    ; F804
    LDX #$00                    ; F806
LF808:
    STA $00,X                   ; F808
    STA $0100,X                 ; F80A
    STA $0200,X                 ; F80D
    STA $0300,X                 ; F810
    STA $0400,X                 ; F813
    STA $0500,X                 ; F816
    STA $0600,X                 ; F819
    STA $0700,X                 ; F81C
    STA $0800,X                 ; F81F
    STA $0900,X                 ; F822
    STA $0A00,X                 ; F825
    STA $0B00,X                 ; F828
    STA $0C00,X                 ; F82B
    STA $0D00,X                 ; F82E
    STA $0E00,X                 ; F831
    INX                         ; F834
    BNE LF808                   ; F835
    LDA #$00                    ; F837
    LDX #$00                    ; F839
LF83B:
    STA $0F00,X                 ; F83B
    INX                         ; F83E
    CPX #$F0                    ; F83F
    BNE LF83B                   ; F841
    LDA #$00                    ; F843
    STA $0FF0                   ; F845
    STA $0FF1                   ; F848
    STA $0FF2                   ; F84B
    STA $0FF3                   ; F84E
    LDA #$00                    ; F851
    STA $0FF4                   ; F853
    LDA #$00                    ; F856
    STA $0FF5                   ; F858
    LDA #$30                    ; F85B
    STA $0FF6                   ; F85D
    LDA #$2A                    ; F860
    STA $0FF7                   ; F862
    LDA #$0C                    ; F865
    STA $48                     ; F867
    LDA #$00                    ; F869
    STA SND_CHN                 ; F86B
    LDA #$DB                    ; F86E
    STA $3C                     ; F870
    LDA #$F8                    ; F872
    STA $3D                     ; F874
    LDA #$6E                    ; F876
    STA $3A                     ; F878
    LDA #$F9                    ; F87A
    STA $3B                     ; F87C
    LDA #$00                    ; F87E
    STA $47                     ; F880
    LDA #$FF                    ; F882
    STA $1F                     ; F884
    LDA #$80                    ; F886
    STA PPUCTRL                 ; F888
    LDA #$1E                    ; F88B
    STA PPUMASK                 ; F88D
    CLI                         ; F890
LF891:
    LDA #$80                    ; F891
    STA $3E                     ; F893
    LDA #$88                    ; F895
    STA $18                     ; F897
    LDA #$00                    ; F899
    STA $19                     ; F89B
    LDA #$FE                    ; F89D
    STA $05CD                   ; F89F
    JSR ClrACTFun               ; F8A2
    JSR LC243                   ; F8A5
    LDA $3E                     ; F8A8
    AND #$7F                    ; F8AA
    STA $3E                     ; F8AC
    JSR WaitNMI                 ; F8AE
    JMP LF891                   ; F8B1
NMI:
    PHP                         ; F8B4
    PHA                         ; F8B5
    TXA                         ; F8B6
    PHA                         ; F8B7
    TYA                         ; F8B8
    PHA                         ; F8B9
    JSR LF8D7                   ; F8BA
    LDA $30                     ; F8BD
    PHA                         ; F8BF
    LDA #$3C                    ; F8C0
    STA $30                     ; F8C2
    JSR MapRom8000              ; F8C4
    JSR $8CB6                   ; F8C7
    PLA                         ; F8CA
    STA $30                     ; F8CB
    JSR MapRom8000              ; F8CD
    PLA                         ; F8D0
    TAY                         ; F8D1
    PLA                         ; F8D2
    TAX                         ; F8D3
    PLA                         ; F8D4
    PLP                         ; F8D5
    RTI                         ; F8D6
LF8D7:
    JMP ($003C)                 ; F8D7
    .byte $60
    LDA PPUSTATUS               ; F8DB
    LDA #$00                    ; F8DE
    STA $29                     ; F8E0
    STA $2A                     ; F8E2
    STA $2B                     ; F8E4
    JSR LD39E                   ; F8E6
    LDA $1E                     ; F8E9
    STA VT_4106                 ; F8EB
    LDA $18                     ; F8EE
    AND #$7F                    ; F8F0
    STA PPUCTRL                 ; F8F2
    LDA $19                     ; F8F5
    AND #$E7                    ; F8F7
    STA PPUMASK                 ; F8F9
    LDA $3E                     ; F8FC
    AND #$80                    ; F8FE
    BNE LF939                   ; F900
    LDA $26                     ; F902
    CLC                         ; F904
    ADC #$01                    ; F905
    STA $26                     ; F907
    LDA $27                     ; F909
    ADC #$00                    ; F90B
    STA $27                     ; F90D
    LDA $28                     ; F90F
    ADC #$00                    ; F911
    STA $28                     ; F913
    JSR WriteChrBanks           ; F915
    JSR LD152                   ; F918
    JSR LD229                   ; F91B
    JSR FlushVramQueue          ; F91E
    LDA $3E                     ; F921
    AND #$10                    ; F923
    BNE LF92A                   ; F925
    JSR UploadPalette           ; F927
LF92A:
    LDA #$00                    ; F92A
    STA VT_DMACTRL              ; F92C
    LDA #$00                    ; F92F
    STA OAMADDR                 ; F931
    LDA #$02                    ; F934
    STA OAMDMA                  ; F936
LF939:
    LDA $1A                     ; F939
    STA PPUSCROLL               ; F93B
    LDA $1B                     ; F93E
    STA PPUSCROLL               ; F940
    LDA $24                     ; F943
    STA VT_GFXCTRL1             ; F945
    LDA $25                     ; F948
    STA VT_CHR_VA18             ; F94A
    LDA $18                     ; F94D
    ORA #$80                    ; F94F
    STA PPUCTRL                 ; F951
    LDA $19                     ; F954
    STA PPUMASK                 ; F956
    RTS                         ; F959
IRQ:
    PHP                         ; F95A
    PHA                         ; F95B
    TXA                         ; F95C
    PHA                         ; F95D
    TYA                         ; F95E
    PHA                         ; F95F
    JSR LF96A                   ; F960
    PLA                         ; F963
    TAY                         ; F964
    PLA                         ; F965
    TAX                         ; F966
    PLA                         ; F967
    PLP                         ; F968
    RTI                         ; F969
LF96A:
    JMP ($003A)                 ; F96A
    .byte $60
    LDY #$0A                    ; F96E
LF970:
    DEY                         ; F970
    BNE LF970                   ; F971
    LDA #$00                    ; F973
    STA VT_TIMER_IRQOFF         ; F975
    LDA $1C                     ; F978
    STA PPUADDR                 ; F97A
    LDA $1D                     ; F97D
    STA PPUADDR                 ; F97F
    LDA $22                     ; F982
    STA PPUSCROLL               ; F984
    LDA $23                     ; F987
    STA PPUSCROLL               ; F989
    LDA $20                     ; F98C
    STA PPUCTRL                 ; F98E
    LDA $21                     ; F991
    STA PPUMASK                 ; F993
    RTS                         ; F996
    .incbin "baserom.bin", $07F997, $0669   ; 0% read by CPU
