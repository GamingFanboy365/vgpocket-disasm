; Egg Catcher -- bank $185, file $30A000-$30BFFF, CPU $A000-$BFFF
; code 2882 bytes, CPU data 336, graphics 0, untouched 5030
.segment "BANK_185"

    .incbin "baserom.bin", $30A000, $1000   ; never accessed in recorded play
B185_B000:
    .addr B185_B012             ; B000
    .addr B185_B1BD             ; B002
    .addr B185_B26E             ; B004
    .addr B185_B32F             ; B006
    .addr B185_B396             ; B008
    .addr B185_B3C2             ; B00A
    .addr B185_B40E             ; B00C
    .addr B185_B44C             ; B00E
    .addr B185_B474             ; B010
B185_B012:
    .addr B185_B014             ; B012
B185_B014:
    .addr B185_B016             ; B014
B185_B016:
    .addr B185_B01E             ; B016
    .addr B185_B053             ; B018
    .addr B185_B0CB             ; B01A
    .addr B185_B13A             ; B01C
B185_B01E:
    .addr B185_B027             ; B01E
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B027:
    LDA PadHeld                 ; B027
    AND #$02                    ; B029
    BEQ B185_B03D               ; B02B
    LDA #$01                    ; B02D
    STA EVTAction,X             ; B02F
    LDA EVTConvert,X            ; B032
    AND #$8F                    ; B035
    ORA #$80                    ; B037
    STA EVTConvert,X            ; B039
    RTS                         ; B03C
B185_B03D:
    LDA PadHeld                 ; B03D
    AND #$01                    ; B03F
    BEQ B185_B052               ; B041
    LDA #$02                    ; B043
    STA EVTAction,X             ; B045
    LDA EVTConvert,X            ; B048
    AND #$8F                    ; B04B
    ORA #$80                    ; B04D
    STA EVTConvert,X            ; B04F
B185_B052:
    RTS                         ; B052
B185_B053:
    .addr B185_B05C             ; B053
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B05C:
    JSR ClampPlayerX            ; B05C
    LDA $056E                   ; B05F
    BEQ B185_B08A               ; B062
    LDA $0587                   ; B064
    BNE B185_B06E               ; B067
    LDA #$10                    ; B069
    STA $0CDF                   ; B06B
B185_B06E:
    LDA $056E                   ; B06E
    CMP #$01                    ; B071
    BNE B185_B081               ; B073
    JSR NegateObjectSpeedX      ; B075
    JSR DecObjectSpeedXHigh     ; B078
    JSR DecObjectSpeedXHigh     ; B07B
    JMP B185_B08A               ; B07E
B185_B081:
    JSR NegateObjectSpeedX      ; B081
    JSR IncObjectSpeedXHigh     ; B084
    JSR IncObjectSpeedXHigh     ; B087
B185_B08A:
    LDA EVTXPosiL,X             ; B08A
    CMP #$13                    ; B08D
    BEQ B185_B09B               ; B08F
    BCC B185_B09B               ; B091
    LDA #$00                    ; B093
    STA $0587                   ; B095
    JMP B185_B0A0               ; B098
B185_B09B:
    LDA #$01                    ; B09B
    STA $0587                   ; B09D
B185_B0A0:
    LDA PadHeld                 ; B0A0
    AND #$02                    ; B0A2
    BEQ B185_B0BB               ; B0A4
    LDA $0950,X                 ; B0A6
    CMP #$FE                    ; B0A9
    BEQ B185_B0BA               ; B0AB
    LDA #$E0                    ; B0AD
    STA $0B70,X                 ; B0AF
    LDA #$FF                    ; B0B2
    STA $0B80,X                 ; B0B4
    STA $0B90,X                 ; B0B7
B185_B0BA:
    RTS                         ; B0BA
B185_B0BB:
    LDA #$03                    ; B0BB
    STA EVTAction,X             ; B0BD
    LDA EVTConvert,X            ; B0C0
    AND #$8F                    ; B0C3
    ORA #$A0                    ; B0C5
    STA EVTConvert,X            ; B0C7
    RTS                         ; B0CA
B185_B0CB:
    .addr B185_B0D4             ; B0CB
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B0D4:
    JSR ClampPlayerX            ; B0D4
    LDA $056E                   ; B0D7
    BEQ B185_B102               ; B0DA
    LDA $0588                   ; B0DC
    BNE B185_B0E6               ; B0DF
    LDA #$10                    ; B0E1
    STA $0CDF                   ; B0E3
B185_B0E6:
    LDA $056E                   ; B0E6
    CMP #$02                    ; B0E9
    BNE B185_B0F9               ; B0EB
    JSR NegateObjectSpeedX      ; B0ED
    JSR IncObjectSpeedXHigh     ; B0F0
    JSR IncObjectSpeedXHigh     ; B0F3
    JMP B185_B102               ; B0F6
B185_B0F9:
    JSR NegateObjectSpeedX      ; B0F9
    JSR DecObjectSpeedXHigh     ; B0FC
B185_B0FF:
    JSR DecObjectSpeedXHigh     ; B0FF
B185_B102:
    LDA EVTXPosiL,X             ; B102
    CMP #$F0                    ; B105
    BCS B185_B111               ; B107
    LDA #$00                    ; B109
    STA $0588                   ; B10B
    JMP B185_B116               ; B10E
B185_B111:
    LDA #$01                    ; B111
    STA $0588                   ; B113
B185_B116:
    LDA PadHeld                 ; B116
    AND #$01                    ; B118
    BEQ B185_B12A               ; B11A
    LDA #$20                    ; B11C
    STA $0B70,X                 ; B11E
    LDA #$00                    ; B121
    STA $0B80,X                 ; B123
    STA $0B90,X                 ; B126
    RTS                         ; B129
B185_B12A:
    LDA #$03                    ; B12A
    STA EVTAction,X             ; B12C
    LDA EVTConvert,X            ; B12F
    AND #$8F                    ; B132
    ORA #$A0                    ; B134
    STA EVTConvert,X            ; B136
    RTS                         ; B139
B185_B13A:
    .addr B185_B143             ; B13A
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B143:
    JSR ClampPlayerX            ; B143
    LDA $056E                   ; B146
    BEQ B185_B16C               ; B149
    LDA #$10                    ; B14B
    STA $0CDF                   ; B14D
    LDA $056E                   ; B150
    CMP #$01                    ; B153
    BNE B185_B163               ; B155
    JSR NegateObjectSpeedX      ; B157
    JSR DecObjectSpeedXHigh     ; B15A
    JSR DecObjectSpeedXHigh     ; B15D
    JMP B185_B16C               ; B160
B185_B163:
    JSR NegateObjectSpeedX      ; B163
    JSR IncObjectSpeedXHigh     ; B166
    JSR IncObjectSpeedXHigh     ; B169
B185_B16C:
    JSR SetPlayerWalkAction     ; B16C
    JSR ClearObjectAccelX       ; B16F
    LDA $0960,X                 ; B172
    BNE B185_B187               ; B175
    LDA #$F0                    ; B177
    STA $0B70,X                 ; B179
    LDA #$FF                    ; B17C
    STA $0B80,X                 ; B17E
    STA $0B90,X                 ; B181
    JMP B185_B194               ; B184
B185_B187:
    LDA #$10                    ; B187
    STA $0B70,X                 ; B189
    LDA #$00                    ; B18C
    STA $0B80,X                 ; B18E
    STA $0B90,X                 ; B191
B185_B194:
    LDA $0950,X                 ; B194
    BPL B185_B19E               ; B197
    EOR #$FF                    ; B199
    CLC                         ; B19B
    ADC #$01                    ; B19C
B185_B19E:
    CMP #$02                    ; B19E
    BCS B185_B1B7               ; B1A0
    JSR ClearObjectAccelX       ; B1A2
    JSR StopObjectX             ; B1A5
    LDA #$00                    ; B1A8
    STA EVTAction,X             ; B1AA
    LDA EVTConvert,X            ; B1AD
    AND #$8F                    ; B1B0
    ORA #$80                    ; B1B2
    STA EVTConvert,X            ; B1B4
B185_B1B7:
    LDA #$00                    ; B1B7
    STA $0880,X                 ; B1B9
    RTS                         ; B1BC
B185_B1BD:
    .addr B185_B1BF             ; B1BD
B185_B1BF:
    .addr B185_B1C1             ; B1BF
B185_B1C1:
    .addr B185_B1C5             ; B1C1
    .addr B185_B216             ; B1C3
B185_B1C5:
    .addr B185_B1CF             ; B1C5
    .byte $0A,$02,$00,$00,$00,$02,$00,$01
B185_B1CF:
    LDA $0880,X                 ; B1CF
    BNE B185_B20A               ; B1D2
    LDY $09C0,X                 ; B1D4
    LDA EVTXPosiL,X             ; B1D7
    LDA $066E,Y                 ; B1DA
    SEC                         ; B1DD
    SBC #$01                    ; B1DE
    STA $066E,Y                 ; B1E0
    LDA $066E,Y                 ; B1E3
    BNE B185_B209               ; B1E6
    LDA EVTXPosiL,X             ; B1E8
    STA $056F                   ; B1EB
    LDA EVTYPosiL,X             ; B1EE
    STA $0570                   ; B1F1
    JSR RandomNext              ; B1F4
    LDA RandomSeed              ; B1F7
    AND #$FF                    ; B1F9
    CMP $0585                   ; B1FB
    BCC B185_B206               ; B1FE
    JSR SpawnEgg                ; B200
    JMP B185_B209               ; B203
B185_B206:
    JSR SpawnBomb               ; B206
B185_B209:
    RTS                         ; B209
B185_B20A:
    LDY $09C0,X                 ; B20A
    LDA #$00                    ; B20D
    STA $066C,Y                 ; B20F
    JSR ClearObject             ; B212
    RTS                         ; B215
B185_B216:
    .addr B185_B220             ; B216
    .byte $0A,$02,$00,$00,$00,$FE,$02,$03
B185_B220:
    LDA #$00                    ; B220
    STA $0880,X                 ; B222
    LDA EVTXPosiL,X             ; B225
    CMP #$02                    ; B228
    BCC B185_B262               ; B22A
    LDY $09C0,X                 ; B22C
    LDA EVTXPosiL,X             ; B22F
    LDA $066E,Y                 ; B232
    SEC                         ; B235
    SBC #$01                    ; B236
    STA $066E,Y                 ; B238
    LDA $066E,Y                 ; B23B
    BNE B185_B261               ; B23E
    LDA EVTXPosiL,X             ; B240
    STA $056F                   ; B243
    LDA EVTYPosiL,X             ; B246
    STA $0570                   ; B249
    JSR RandomNext              ; B24C
    LDA RandomSeed              ; B24F
    AND #$FF                    ; B251
    CMP $0585                   ; B253
    BCC B185_B25E               ; B256
    JSR SpawnEgg                ; B258
    JMP B185_B261               ; B25B
B185_B25E:
    JSR SpawnBomb               ; B25E
B185_B261:
    RTS                         ; B261
B185_B262:
    LDY $09C0,X                 ; B262
    LDA #$00                    ; B265
    STA $066C,Y                 ; B267
    JSR ClearObject             ; B26A
    RTS                         ; B26D
B185_B26E:
    .addr B185_B270             ; B26E
B185_B270:
    .addr B185_B272             ; B270
B185_B272:
    .addr B185_B274             ; B272
B185_B274:
    .addr B185_B28A             ; B274
    .byte $10,$01,$80,$00,$00,$00,$0F
B185_B27D:
    LDA #$00                    ; B27D
    STA EVTYPosiL,X             ; B27F
    STA $0850,X                 ; B282
    JSR ClearObject             ; B285
    RTS                         ; B288
B185_B289:
    RTS                         ; B289
B185_B28A:
    LDA EVTYPosiL,X             ; B28A
    CMP #$B7                    ; B28D
    BCS B185_B27D               ; B28F
    LDA #$04                    ; B291
    STA $0B40,X                 ; B293
    LDA #$00                    ; B296
    STA $0B50,X                 ; B298
    STA $0B60,X                 ; B29B
    LDA $09E0,X                 ; B29E
    AND #$40                    ; B2A1
    BEQ B185_B289               ; B2A3
    LDA $09E0,X                 ; B2A5
    AND #$3F                    ; B2A8
    TAY                         ; B2AA
    LDA $09D0,Y                 ; B2AB
    AND #$0F                    ; B2AE
    CMP #$01                    ; B2B0
    BNE B185_B31E               ; B2B2
    LDA #$11                    ; B2B4
    STA $0CDF                   ; B2B6
    JSR ClearObject             ; B2B9
    INC $067D                   ; B2BC
    LDA $067D                   ; B2BF
    CMP #$0A                    ; B2C2
    BCC B185_B2D2               ; B2C4
    LDA #$00                    ; B2C6
    STA $067D                   ; B2C8
    INC $067E                   ; B2CB
    CMP #$0A                    ; B2CE
    BCC B185_B2D2               ; B2D0
B185_B2D2:
    LDY #$00                    ; B2D2
B185_B2D4:
    LDA $0675,Y                 ; B2D4
    CLC                         ; B2D7
    ADC #$01                    ; B2D8
    STA $0675,Y                 ; B2DA
    LDA $0675,Y                 ; B2DD
    CMP #$0A                    ; B2E0
    BCC B185_B2F1               ; B2E2
    LDA #$00                    ; B2E4
    STA $0675,Y                 ; B2E6
    INY                         ; B2E9
    CPY #$04                    ; B2EA
    BEQ B185_B2F1               ; B2EC
    JMP B185_B2D4               ; B2EE
B185_B2F1:
    LDY #$00                    ; B2F1
B185_B2F3:
    TYA                         ; B2F3
    PHA                         ; B2F4
    LDA $0675,Y                 ; B2F5
    TAY                         ; B2F8
    LDA B185_BB8D,Y             ; B2F9
    STA $04                     ; B2FC
    PLA                         ; B2FE
    TAY                         ; B2FF
    LDA B185_B32B,Y             ; B300
    STA $02                     ; B303
    LDA #$00                    ; B305
    STA $05                     ; B307
    STA $03                     ; B309
    LDA #$01                    ; B30B
    STA $06                     ; B30D
    LDA #$02                    ; B30F
    STA $07                     ; B311
    JSR QueueScreenBlockX2      ; B313
    INY                         ; B316
    CPY #$04                    ; B317
    BEQ B185_B31E               ; B319
    JMP B185_B2F3               ; B31B
B185_B31E:
    RTS                         ; B31E
    .byte $A9,$00,$9D,$40,$08,$9D,$50,$08,$20,$2B,$E8,$60
B185_B32B:
    .byte $1E,$1C,$1A,$18
B185_B32F:
    .addr B185_B331             ; B32F
B185_B331:
    .addr B185_B333             ; B331
B185_B333:
    .addr B185_B335             ; B333
B185_B335:
    .addr B185_B33F             ; B335
    .byte $10,$02,$80,$00,$00,$00,$10,$11
B185_B33F:
    LDA EVTYPosiL,X             ; B33F
    CMP #$B7                    ; B342
    BCS B185_B38A               ; B344
    LDA #$04                    ; B346
    STA $0B40,X                 ; B348
    LDA #$00                    ; B34B
    STA $0B50,X                 ; B34D
    STA $0B60,X                 ; B350
    LDA $09E0,X                 ; B353
    AND #$40                    ; B356
    BEQ B185_B389               ; B358
    LDA $09E0,X                 ; B35A
    AND #$3F                    ; B35D
    TAY                         ; B35F
    LDA $09D0,Y                 ; B360
    AND #$0F                    ; B363
    CMP #$01                    ; B365
    BNE B185_B389               ; B367
    LDA #$12                    ; B369
    STA $0CDF                   ; B36B
    LDA EVTXPosiL,Y             ; B36E
    STA $056F                   ; B371
    LDA EVTYPosiL,Y             ; B374
    STA $0570                   ; B377
    TXA                         ; B37A
    PHA                         ; B37B
    TYA                         ; B37C
    TAX                         ; B37D
    JSR ClearObject             ; B37E
    JSR SpawnExplosion          ; B381
    PLA                         ; B384
    TAX                         ; B385
    JSR ClearObject             ; B386
B185_B389:
    RTS                         ; B389
B185_B38A:
    LDA #$00                    ; B38A
    STA EVTYPosiL,X             ; B38C
    STA $0850,X                 ; B38F
    JSR ClearObject             ; B392
    RTS                         ; B395
B185_B396:
    .addr B185_B398             ; B396
B185_B398:
    .addr B185_B39A             ; B398
B185_B39A:
    .addr B185_B39C             ; B39A
B185_B39C:
    .addr B185_B3AC             ; B39C
    .byte $08,$08,$00,$00,$00,$00,$13,$14,$15,$16,$17,$16,$19,$1A
B185_B3AC:
    LDA #$00                    ; B3AC
    STA $057E                   ; B3AE
    JSR CheckAnimLastTick       ; B3B1
    BNE B185_B3C1               ; B3B4
    LDA #$01                    ; B3B6
    STA $057E                   ; B3B8
    JSR ClearObject             ; B3BB
    JSR SpawnPlayer             ; B3BE
B185_B3C1:
    RTS                         ; B3C1
B185_B3C2:
    .addr B185_B3C4             ; B3C2
B185_B3C4:
    .addr B185_B3C6             ; B3C4
B185_B3C6:
    .addr B185_B3CC             ; B3C6
    .addr B185_B3D6             ; B3C8
    .addr B185_B3F2             ; B3CA
B185_B3CC:
    .addr B185_B3D5             ; B3CC
    .byte $00,$01,$00,$00,$00,$00,$1B
B185_B3D5:
    RTS                         ; B3D5
B185_B3D6:
    .addr B185_B3E4             ; B3D6
    .byte $20,$06,$00,$00,$00,$00,$1C,$FF,$1C,$FF,$1C,$FF
B185_B3E4:
    JSR CheckAnimLastTick       ; B3E4
    BNE B185_B3F1               ; B3E7
    LDA #$01                    ; B3E9
    STA $057B                   ; B3EB
    JSR ClearObject             ; B3EE
B185_B3F1:
    RTS                         ; B3F1
B185_B3F2:
    .addr B185_B400             ; B3F2
    .byte $20,$06,$00,$00,$00,$00,$1D,$FF,$1D,$FF,$1D,$FF
B185_B400:
    JSR CheckAnimLastTick       ; B400
    BNE B185_B40D               ; B403
    LDA #$01                    ; B405
    STA $057C                   ; B407
    JSR ClearObject             ; B40A
B185_B40D:
    RTS                         ; B40D
B185_B40E:
    .addr B185_B410             ; B40E
B185_B410:
    .addr B185_B412             ; B410
B185_B412:
    .addr B185_B416             ; B412
    .addr B185_B433             ; B414
B185_B416:
    .addr B185_B425             ; B416
    .byte $20,$07,$00,$00,$00,$00,$1E,$FF,$1E,$FF,$1E,$FF,$1F
B185_B425:
    JSR CheckAnimLastTick       ; B425
    BNE B185_B432               ; B428
    LDA #$01                    ; B42A
    STA $057D                   ; B42C
    JSR ClearObject             ; B42F
B185_B432:
    RTS                         ; B432
B185_B433:
    .addr B185_B441             ; B433
    .byte $30,$06,$00,$00,$00,$00,$20,$FF,$20,$FF,$20,$FF
B185_B441:
    .byte $20,$00,$EC,$D0,$05,$A9,$01,$20,$2B,$E8,$60
B185_B44C:
    .addr B185_B44E             ; B44C
B185_B44E:
    .addr B185_B450             ; B44E
B185_B450:
    .addr B185_B452             ; B450
B185_B452:
    .addr B185_B465             ; B452
    .byte $10,$0B,$00,$00,$00,$00,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D
    .byte $0E
B185_B465:
    LDA EVTConvert,X            ; B465
    ORA #$10                    ; B468
    STA EVTConvert,X            ; B46A
    LDA $0AD0,X                 ; B46D
    STA $08F0,X                 ; B470
    RTS                         ; B473
B185_B474:
    .addr B185_B476             ; B474
B185_B476:
    .addr B185_B478             ; B476
B185_B478:
    .addr B185_B47A             ; B478
B185_B47A:
    .addr B185_B483             ; B47A
    .byte $80,$01,$00,$00,$00,$00,$20
B185_B483:
    LDA $3F                     ; B483
    BNE B185_B48B               ; B485
    JSR ClearObject             ; B487
    RTS                         ; B48A
B185_B48B:
    LDA #$80                    ; B48B
    STA EVTSpeed,X              ; B48D
    LDA #$60                    ; B490
    STA EVTDispY,X              ; B492
    LDA #$70                    ; B495
    STA EVTDispX,X              ; B497
    LDA $08B0,X                 ; B49A
    CMP #$FF                    ; B49D
    BEQ B185_B4A5               ; B49F
    LDA #$80                    ; B4A1
    STA $3F                     ; B4A3
B185_B4A5:
    RTS                         ; B4A5
ClampPlayerX:
; keeps object X between X $14 and $EF; $056E = 1 at the left edge, 2 at the right edge, 0 otherwise
    LDA #$00                    ; B4A6
    STA $056E                   ; B4A8
    LDA EVTXPosiL,X             ; B4AB
    CMP #$14                    ; B4AE
    BCC B185_B4C7               ; B4B0
    CMP #$F0                    ; B4B2
    BCS B185_B4B7               ; B4B4
    RTS                         ; B4B6
B185_B4B7:
    LDA #$02                    ; B4B7
    STA $056E                   ; B4B9
    LDA #$EF                    ; B4BC
    STA EVTXPosiL,X             ; B4BE
    LDA #$00                    ; B4C1
    STA $0880,X                 ; B4C3
    RTS                         ; B4C6
B185_B4C7:
    LDA #$01                    ; B4C7
    STA $056E                   ; B4C9
    LDA #$14                    ; B4CC
    STA EVTXPosiL,X             ; B4CE
    LDA #$00                    ; B4D1
    STA $0880,X                 ; B4D3
    RTS                         ; B4D6
NegateObjectSpeedX:
; two's complement of the 24-bit X speed $0940/$0950/$0960 of object X
    LDA $0940,X                 ; B4D7
    EOR #$FF                    ; B4DA
    CLC                         ; B4DC
    ADC #$01                    ; B4DD
    STA $0940,X                 ; B4DF
    LDA $0950,X                 ; B4E2
    EOR #$FF                    ; B4E5
    ADC #$00                    ; B4E7
    STA $0950,X                 ; B4E9
    LDA $0960,X                 ; B4EC
    EOR #$FF                    ; B4EF
    ADC #$00                    ; B4F1
    STA $0960,X                 ; B4F3
    RTS                         ; B4F6
IncObjectSpeedXHigh:
; adds 1 to the X speed byte $0950 unless it is $FF
    LDA $0950,X                 ; B4F7
    CMP #$FF                    ; B4FA
    BEQ B185_B501               ; B4FC
    INC $0950,X                 ; B4FE
B185_B501:
    RTS                         ; B501
DecObjectSpeedXHigh:
; subtracts 1 from the X speed byte $0950 unless it is 0
    LDA $0950,X                 ; B502
    BEQ B185_B50A               ; B505
    DEC $0950,X                 ; B507
B185_B50A:
    RTS                         ; B50A
SetPlayerWalkAction:
; Left held: action 1, Right held: action 2 (EVTConvert re-convert bits)
    LDA PadHeld                 ; B50B
    AND #$02                    ; B50D
    BEQ B185_B521               ; B50F
    LDA #$01                    ; B511
    STA EVTAction,X             ; B513
    LDA EVTConvert,X            ; B516
    AND #$8F                    ; B519
    ORA #$A0                    ; B51B
    STA EVTConvert,X            ; B51D
    RTS                         ; B520
B185_B521:
    LDA PadHeld                 ; B521
    AND #$01                    ; B523
    BEQ B185_B536               ; B525
    LDA #$02                    ; B527
    STA EVTAction,X             ; B529
    LDA EVTConvert,X            ; B52C
    AND #$8F                    ; B52F
    ORA #$A0                    ; B531
    STA EVTConvert,X            ; B533
B185_B536:
    RTS                         ; B536
B185_B537:
    .byte $02,$06,$0A,$0E
B185_B53B:
    .byte $12
RemoveLifeIcon:
; decrements the lives $0579 and queues the screen block that replaces that life's icon (PPU address from a table)
    DEC $0579                   ; B53C
    LDY $0579                   ; B53F
    CPY #$FF                    ; B542
    BEQ B185_B55F               ; B544
    LDA B185_B537,Y             ; B546
    STA $02                     ; B549
    LDA B185_B53B               ; B54B
    STA $04                     ; B54E
    LDA #$00                    ; B550
    STA $05                     ; B552
    STA $03                     ; B554
    LDA #$02                    ; B556
    STA $06                     ; B558
    STA $07                     ; B55A
    JSR QueueScreenBlockX2      ; B55C
B185_B55F:
    RTS                         ; B55F
DispatchGameState:
; jump-table target of StateMajor4: JumpTableA on the low nibble of StateMajor to State40-State46
    LDA StateMajor              ; B560
    AND #$0F                    ; B562
    JSR JumpTableA              ; B564
    .word State40               ; B567
    .word State41               ; B569
    .word State42               ; B56B
    .word State43               ; B56D
    .word State44               ; B56F
    .word State45               ; B571
    .word State46               ; B573
State40:
    JSR ClearAllObjects         ; B575
    LDA #$88                    ; B578
    STA PPUCTRL_Shadow          ; B57A
    LDA PPUMASK_Shadow          ; B57C
    ORA #$1E                    ; B57E
    STA PPUMASK_Shadow          ; B580
    LDA PPUMASK_Shadow          ; B582
    AND #$F7                    ; B584
    AND #$EF                    ; B586
    STA PPUMASK_Shadow          ; B588
    STA PPUMASK                 ; B58A
    LDA #$40                    ; B58D
    STA Reg2010_Shadow          ; B58F
    LDA #$00                    ; B591
    STA $8C                     ; B593
    STA $8D                     ; B595
    STA $8E                     ; B597
    STA $8F                     ; B599
    LDA #$00                    ; B59B
    STA $55                     ; B59D
    LDA #$02                    ; B59F
    STA $58                     ; B5A1
    LDA #$00                    ; B5A3
    STA $59                     ; B5A5
    LDA #$00                    ; B5A7
    STA $52                     ; B5A9
    JSR LoadStage               ; B5AB
    LDA #$00                    ; B5AE
    STA $057A                   ; B5B0
    STA $057B                   ; B5B3
    STA $057C                   ; B5B6
    STA $057D                   ; B5B9
    STA $0583                   ; B5BC
    JSR InitBirdLanes           ; B5BF
    LDA #$00                    ; B5C2
    STA $0CDF                   ; B5C4
    LDA #$04                    ; B5C7
    STA $0579                   ; B5C9
    LDA #$01                    ; B5CC
    STA $0679                   ; B5CE
    LDA #$06                    ; B5D1
    STA $067A                   ; B5D3
    JSR ResetStatusDigits       ; B5D6
    LDA PPUMASK_Shadow          ; B5D9
    ORA #$1E                    ; B5DB
    STA PPUMASK_Shadow          ; B5DD
    LDA #$41                    ; B5DF
    JSR SetStateMajor           ; B5E1
    RTS                         ; B5E4
State41:
    LDA $0583                   ; B5E5
    CMP #$07                    ; B5E8
    BNE B185_B5FE               ; B5EA
    JSR DrawRound7Block         ; B5EC
    LDA PadHeld                 ; B5EF
    AND #$80                    ; B5F1
    BEQ B185_B5FD               ; B5F3
    LDA #$40                    ; B5F5
    JSR SetStateMajor           ; B5F7
    JMP ReturnToMenu            ; B5FA
B185_B5FD:
    RTS                         ; B5FD
B185_B5FE:
    ASL A                       ; B5FE
    CLC                         ; B5FF
    ADC $0583                   ; B600
    TAY                         ; B603
    LDA B185_BCA2,Y             ; B604
    STA $067B                   ; B607
    LDA B185_BCA3,Y             ; B60A
    STA $067C                   ; B60D
    LDA B185_BCA4,Y             ; B610
    STA $0585                   ; B613
    JSR DrawLevelTableDigits    ; B616
    LDA #$4C                    ; B619
    STA $0578                   ; B61B
    JSR UpdateTimer             ; B61E
    LDA $0583                   ; B621
    STA $0584                   ; B624
    JSR DrawRoundBlock          ; B627
    LDA #$00                    ; B62A
    STA $0580                   ; B62C
    JSR SpawnStartMessage       ; B62F
    LDA #$42                    ; B632
    JSR SetStateMajor           ; B634
    RTS                         ; B637
State42:
    LDA $057D                   ; B638
    BEQ B185_B657               ; B63B
    LDA #$00                    ; B63D
    STA $057D                   ; B63F
    LDA #$07                    ; B642
    STA $0584                   ; B644
    JSR DrawRoundBlock          ; B647
    JSR SpawnPlayer             ; B64A
    LDA #$00                    ; B64D
    STA $0571                   ; B64F
    LDA #$43                    ; B652
    JSR SetStateMajor           ; B654
B185_B657:
    RTS                         ; B657
State43:
    JSR HandlePause             ; B658
    INC $0578                   ; B65B
    JSR UpdateTimer             ; B65E
    LDA $057A                   ; B661
    BEQ B185_B66C               ; B664
    LDA #$45                    ; B666
    JSR SetStateMajor           ; B668
    RTS                         ; B66B
B185_B66C:
    LDA $057F                   ; B66C
    BEQ B185_B691               ; B66F
B185_B671:
    LDA #$00                    ; B671
    STA $057F                   ; B673
    LDA #$01                    ; B676
    STA $0679                   ; B678
    LDA #$06                    ; B67B
    STA $067A                   ; B67D
    LDA #$00                    ; B680
    STA $0582                   ; B682
    LDA #$44                    ; B685
    JSR SetStateMajor           ; B687
    JSR ClearAllObjects         ; B68A
    JSR SpawnEggCountDigits     ; B68D
    RTS                         ; B690
B185_B691:
    LDA $057E                   ; B691
    BNE B185_B671               ; B694
    JSR UpdateBirdSpawner       ; B696
    RTS                         ; B699
State44:
    INC $0582                   ; B69A
    LDA $0582                   ; B69D
    CMP #$48                    ; B6A0
    BEQ B185_B6A5               ; B6A2
    RTS                         ; B6A4
B185_B6A5:
    LDA $057E                   ; B6A5
    BNE B185_B6EE               ; B6A8
    LDA $067E                   ; B6AA
    CMP $067C                   ; B6AD
    BCC B185_B6EE               ; B6B0
    BNE B185_B6BC               ; B6B2
    LDA $067D                   ; B6B4
    CMP $067B                   ; B6B7
    BCC B185_B6EE               ; B6BA
B185_B6BC:
    LDA #$00                    ; B6BC
    STA $066C                   ; B6BE
    STA $066F                   ; B6C1
    STA $0672                   ; B6C4
    LDA $057B                   ; B6C7
    BNE B185_B6D5               ; B6CA
    LDA #$01                    ; B6CC
    STA $0580                   ; B6CE
    JSR SpawnResultMessage      ; B6D1
    RTS                         ; B6D4
B185_B6D5:
    JSR ClearAllObjects         ; B6D5
    LDA #$00                    ; B6D8
    STA $057B                   ; B6DA
    INC $0583                   ; B6DD
    LDA #$00                    ; B6E0
    STA $067D                   ; B6E2
    STA $067E                   ; B6E5
    LDA #$41                    ; B6E8
    JSR SetStateMajor           ; B6EA
    RTS                         ; B6ED
B185_B6EE:
    LDA #$00                    ; B6EE
    STA $066C                   ; B6F0
    STA $066F                   ; B6F3
    STA $0672                   ; B6F6
    LDA $057C                   ; B6F9
    BNE B185_B707               ; B6FC
    LDA #$02                    ; B6FE
    STA $0580                   ; B700
    JSR SpawnResultMessage      ; B703
    RTS                         ; B706
B185_B707:
    JSR ClearAllObjects         ; B707
    LDA #$00                    ; B70A
    STA $057E                   ; B70C
    JSR RemoveLifeIcon          ; B70F
    LDA $0579                   ; B712
    CMP #$00                    ; B715
    BNE B185_B71F               ; B717
    LDA #$45                    ; B719
    JSR SetStateMajor           ; B71B
    RTS                         ; B71E
B185_B71F:
    LDA #$00                    ; B71F
    STA $057C                   ; B721
    LDA #$00                    ; B724
    STA $067D                   ; B726
    STA $067E                   ; B729
    LDA #$41                    ; B72C
    JSR SetStateMajor           ; B72E
    RTS                         ; B731
State45:
    JSR ClearAllObjects         ; B732
    LDA #$00                    ; B735
    STA $0580                   ; B737
    JSR SpawnResultMessage      ; B73A
    LDA #$00                    ; B73D
    STA $0578                   ; B73F
    LDA #$46                    ; B742
    JSR SetStateMajor           ; B744
    RTS                         ; B747
State46:
    INC $0578                   ; B748
    LDA $0578                   ; B74B
    CMP #$FF                    ; B74E
    BNE B185_B755               ; B750
    JMP ReturnToMenu            ; B752
B185_B755:
    RTS                         ; B755
SpawnPlayer:
; object type 0 at X $80, Y $B7 into slot 0 (handlers move it with Left/Right and catch eggs)
    LDA #$00                    ; B756
    STA $0C02                   ; B758
    LDA #$2A                    ; B75B
    STA $0C10                   ; B75D
    LDA #$01                    ; B760
    STA $0C0A                   ; B762
    LDA #$00                    ; B765
    STA $0C03                   ; B767
    LDA #$B7                    ; B76A
    STA $0C06                   ; B76C
    LDA #$80                    ; B76F
    STA $0C08                   ; B771
    LDA #$00                    ; B774
    STA $0C09                   ; B776
    STA $0C07                   ; B779
    LDA #$00                    ; B77C
    STA $0C04                   ; B77E
    LDA #$00                    ; B781
    STA $0C05                   ; B783
    LDA #$00                    ; B786
    STA $0C0B                   ; B788
    LDA #$FF                    ; B78B
    STA $0C0C                   ; B78D
    LDA #$00                    ; B790
    STA $0C0D                   ; B792
    LDA #$0A                    ; B795
    STA $0C0E                   ; B797
    LDA #$08                    ; B79A
    STA $0C0F                   ; B79C
    LDA #$00                    ; B79F
    STA $0C11                   ; B7A1
    LDA #$02                    ; B7A4
    STA $04                     ; B7A6
    LDA #$0C                    ; B7A8
    STA $05                     ; B7AA
    JSR SpawnObjectSlot0        ; B7AC
    RTS                         ; B7AF
B185_B7B0:
    RTS                         ; B7B0
UpdateBirdSpawner:
; raises the number of bird entries $0586 (3, 6, 9) over time ($0571); takes a free 3-byte entry at $066C, gives it a random drop delay $066E and spawns a bird in its lane
    LDX #$00                    ; B7B1
    LDA $0571                   ; B7B3
    CMP #$FF                    ; B7B6
    BEQ B185_B7E6               ; B7B8
    INC $0571                   ; B7BA
    LDA $0571                   ; B7BD
    CMP #$10                    ; B7C0
    BEQ B185_B7CC               ; B7C2
    CMP #$30                    ; B7C4
    BEQ B185_B7D4               ; B7C6
    CMP #$50                    ; B7C8
    BEQ B185_B7DC               ; B7CA
B185_B7CC:
    LDA #$03                    ; B7CC
    STA $0586                   ; B7CE
    JMP B185_B7E6               ; B7D1
B185_B7D4:
    LDA #$06                    ; B7D4
    STA $0586                   ; B7D6
    JMP B185_B7E6               ; B7D9
B185_B7DC:
    LDA #$09                    ; B7DC
    STA $0586                   ; B7DE
    LDA #$FF                    ; B7E1
    STA $0571                   ; B7E3
B185_B7E6:
    LDA $066C,X                 ; B7E6
    BEQ B185_B7F8               ; B7E9
    TXA                         ; B7EB
    CLC                         ; B7EC
    ADC #$03                    ; B7ED
    CMP $0586                   ; B7EF
    BCS B185_B7B0               ; B7F2
    TAX                         ; B7F4
    JMP B185_B7E6               ; B7F5
B185_B7F8:
    STX $0C0D                   ; B7F8
    LDA #$01                    ; B7FB
    STA $066C,X                 ; B7FD
B185_B800:
    JSR RandomNext              ; B800
    LDA RandomSeed              ; B803
    AND #$3F                    ; B805
    CLC                         ; B807
    ADC #$09                    ; B808
    CMP #$7A                    ; B80A
    BCS B185_B800               ; B80C
    STA $066E,X                 ; B80E
    LDA $066D,X                 ; B811
    STA $0C06                   ; B814
    JSR SpawnBird               ; B817
    RTS                         ; B81A
SpawnBird:
; object type 1 at the lane's Y (A) in slots 1-11, random direction (action 0 or 1); its handler counts down the drop delay and drops an egg or a bomb
    LDA #$01                    ; B81B
    STA $0C02                   ; B81D
    LDA #$0A                    ; B820
    STA $0C10                   ; B822
    LDA #$00                    ; B825
    STA $0C0A                   ; B827
    JSR RandomNext              ; B82A
    LDA RandomSeed              ; B82D
    AND #$01                    ; B82F
    STA $0C03                   ; B831
    BEQ B185_B83B               ; B834
    LDA #$0A                    ; B836
    STA $0C10                   ; B838
B185_B83B:
    LDA #$00                    ; B83B
    STA $0C08                   ; B83D
    LDA #$00                    ; B840
    STA $0C09                   ; B842
    STA $0C07                   ; B845
    LDA #$00                    ; B848
    STA $0C04                   ; B84A
    LDA #$00                    ; B84D
    STA $0C05                   ; B84F
    LDA #$00                    ; B852
    STA $0C0B                   ; B854
    LDA #$FF                    ; B857
    STA $0C0C                   ; B859
    LDA #$0A                    ; B85C
    STA $0C0E                   ; B85E
    LDA #$08                    ; B861
    STA $0C0F                   ; B863
    LDA #$00                    ; B866
    STA $0C11                   ; B868
    LDA #$02                    ; B86B
    STA $04                     ; B86D
    LDA #$0C                    ; B86F
    STA $05                     ; B871
    JSR SpawnObjectSlots1to11   ; B873
    RTS                         ; B876
SpawnEgg:
; object type 2 at the bird's position $056F/$0570; its handler falls and, touching the player, adds 10 to the score and 1 to the egg count $067D
    LDA #$02                    ; B877
    STA $0C02                   ; B879
    LDA #$2A                    ; B87C
    STA $0C10                   ; B87E
    LDA #$02                    ; B881
    STA $0C0A                   ; B883
    LDA #$00                    ; B886
    STA $0C03                   ; B888
    LDA $0570                   ; B88B
    STA $0C06                   ; B88E
    LDA $056F                   ; B891
    STA $0C08                   ; B894
    LDA #$00                    ; B897
    STA $0C09                   ; B899
    STA $0C07                   ; B89C
    LDA #$00                    ; B89F
    STA $0C04                   ; B8A1
    LDA #$00                    ; B8A4
    STA $0C05                   ; B8A6
    LDA #$00                    ; B8A9
    STA $0C0B                   ; B8AB
    LDA #$FF                    ; B8AE
    STA $0C0C                   ; B8B0
    LDA #$00                    ; B8B3
    STA $0C0D                   ; B8B5
    LDA #$0A                    ; B8B8
    STA $0C0E                   ; B8BA
    LDA #$08                    ; B8BD
    STA $0C0F                   ; B8BF
    LDA #$00                    ; B8C2
    STA $0C11                   ; B8C4
    LDA #$02                    ; B8C7
    STA $04                     ; B8C9
    LDA #$0C                    ; B8CB
    STA $05                     ; B8CD
    JSR SpawnObjectSlots1to11   ; B8CF
    RTS                         ; B8D2
SpawnBomb:
; object type 3 at $056F/$0570; its handler falls and, touching the player, removes it and spawns the explosion
    LDA #$03                    ; B8D3
    STA $0C02                   ; B8D5
    LDA #$2A                    ; B8D8
    STA $0C10                   ; B8DA
    LDA #$03                    ; B8DD
    STA $0C0A                   ; B8DF
    LDA #$00                    ; B8E2
    STA $0C03                   ; B8E4
    LDA $0570                   ; B8E7
    STA $0C06                   ; B8EA
    LDA $056F                   ; B8ED
    STA $0C08                   ; B8F0
    LDA #$00                    ; B8F3
    STA $0C09                   ; B8F5
    STA $0C07                   ; B8F8
    LDA #$00                    ; B8FB
    STA $0C04                   ; B8FD
    LDA #$00                    ; B900
    STA $0C05                   ; B902
    LDA #$00                    ; B905
    STA $0C0B                   ; B907
    LDA #$FF                    ; B90A
    STA $0C0C                   ; B90C
    LDA #$00                    ; B90F
    STA $0C0D                   ; B911
    LDA #$0A                    ; B914
    STA $0C0E                   ; B916
    LDA #$08                    ; B919
    STA $0C0F                   ; B91B
    LDA #$00                    ; B91E
    STA $0C11                   ; B920
    LDA #$02                    ; B923
    STA $04                     ; B925
    LDA #$0C                    ; B927
    STA $05                     ; B929
    JSR SpawnObjectSlots1to11   ; B92B
    RTS                         ; B92E
SpawnExplosion:
; object type 4 at $056F/$0570; when its animation ends it sets $057E and respawns the player
    LDA #$04                    ; B92F
    STA $0C02                   ; B931
    LDA #$4A                    ; B934
    STA $0C10                   ; B936
    LDA #$00                    ; B939
    STA $0C0A                   ; B93B
    LDA #$00                    ; B93E
    STA $0C03                   ; B940
    LDA $0570                   ; B943
    STA $0C06                   ; B946
    LDA $056F                   ; B949
    STA $0C08                   ; B94C
    LDA #$00                    ; B94F
    STA $0C09                   ; B951
    STA $0C07                   ; B954
    LDA #$00                    ; B957
    STA $0C04                   ; B959
    LDA #$00                    ; B95C
    STA $0C05                   ; B95E
    LDA #$00                    ; B961
    STA $0C0B                   ; B963
    LDA #$FF                    ; B966
    STA $0C0C                   ; B968
    LDA #$00                    ; B96B
    STA $0C0D                   ; B96D
    LDA #$0A                    ; B970
    STA $0C0E                   ; B972
    LDA #$08                    ; B975
    STA $0C0F                   ; B977
    LDA #$00                    ; B97A
    STA $0C11                   ; B97C
    LDA #$02                    ; B97F
    STA $04                     ; B981
    LDA #$0C                    ; B983
    STA $05                     ; B985
    JSR SpawnObjectSlots1to11   ; B987
    RTS                         ; B98A
SpawnResultMessage:
; object type 5 at X $80, Y $60 with action $0580 (2 after a lost life, 0 at game over); its handler sets $057C at the end
    LDA #$05                    ; B98B
    STA $0C02                   ; B98D
    LDA #$6A                    ; B990
    STA $0C10                   ; B992
    LDA #$00                    ; B995
    STA $0C0A                   ; B997
    LDA $0580                   ; B99A
    STA $0C03                   ; B99D
    LDA #$60                    ; B9A0
    STA $0C06                   ; B9A2
    LDA #$80                    ; B9A5
    STA $0C08                   ; B9A7
    LDA #$00                    ; B9AA
    STA $0C09                   ; B9AC
    STA $0C07                   ; B9AF
    LDA #$00                    ; B9B2
    STA $0C04                   ; B9B4
    LDA #$00                    ; B9B7
    STA $0C05                   ; B9B9
    LDA #$00                    ; B9BC
    STA $0C0B                   ; B9BE
    LDA #$FF                    ; B9C1
    STA $0C0C                   ; B9C3
    LDA #$00                    ; B9C6
    STA $0C0D                   ; B9C8
    LDA #$0A                    ; B9CB
    STA $0C0E                   ; B9CD
    LDA #$08                    ; B9D0
    STA $0C0F                   ; B9D2
    LDA #$00                    ; B9D5
    STA $0C11                   ; B9D7
    LDA #$02                    ; B9DA
    STA $04                     ; B9DC
    LDA #$0C                    ; B9DE
    STA $05                     ; B9E0
    JSR SpawnObjectSlots1to11   ; B9E2
    RTS                         ; B9E5
SpawnStartMessage:
; object type 6 at X $80, Y $60 with action $0580; its handler sets $057D when the animation ends (round start)
    LDA #$06                    ; B9E6
    STA $0C02                   ; B9E8
    LDA #$6A                    ; B9EB
    STA $0C10                   ; B9ED
    LDA #$00                    ; B9F0
    STA $0C0A                   ; B9F2
    LDA $0580                   ; B9F5
    STA $0C03                   ; B9F8
    LDA #$60                    ; B9FB
    STA $0C06                   ; B9FD
    LDA #$80                    ; BA00
    STA $0C08                   ; BA02
    LDA #$00                    ; BA05
    STA $0C09                   ; BA07
    STA $0C07                   ; BA0A
    LDA #$00                    ; BA0D
    STA $0C04                   ; BA0F
    LDA #$00                    ; BA12
    STA $0C05                   ; BA14
    LDA #$00                    ; BA17
    STA $0C0B                   ; BA19
    LDA #$FF                    ; BA1C
    STA $0C0C                   ; BA1E
    LDA #$00                    ; BA21
    STA $0C0D                   ; BA23
    LDA #$0A                    ; BA26
    STA $0C0E                   ; BA28
    LDA #$08                    ; BA2B
    STA $0C0F                   ; BA2D
    LDA #$00                    ; BA30
    STA $0C11                   ; BA32
    LDA #$02                    ; BA35
    STA $04                     ; BA37
    LDA #$0C                    ; BA39
    STA $05                     ; BA3B
    JSR SpawnObjectSlots1to11   ; BA3D
    RTS                         ; BA40
SpawnEggCountDigits:
; three type 7 objects at Y $70 (X $78, $88, $90): tile $0A and the egg count digits $067E/$067D
    LDA #$0A                    ; BA41
    STA $0C11                   ; BA43
    LDA #$70                    ; BA46
    STA $0C06                   ; BA48
    LDA #$78                    ; BA4B
    STA $0C08                   ; BA4D
    JSR SpawnDigitObject        ; BA50
    LDA $067E                   ; BA53
    STA $0C11                   ; BA56
    LDA #$70                    ; BA59
    STA $0C06                   ; BA5B
    LDA #$88                    ; BA5E
    STA $0C08                   ; BA60
    JSR SpawnDigitObject        ; BA63
    LDA $067D                   ; BA66
    STA $0C11                   ; BA69
    LDA #$70                    ; BA6C
    STA $0C06                   ; BA6E
    LDA #$90                    ; BA71
    STA $0C08                   ; BA73
    JSR SpawnDigitObject        ; BA76
    RTS                         ; BA79
SpawnDigitObject:
; object type 7 at X A (frame from $0C11) in slots 1-11
    LDA #$00                    ; BA7A
    STA $0C03                   ; BA7C
    LDA #$07                    ; BA7F
    STA $0C02                   ; BA81
    LDA #$2A                    ; BA84
    STA $0C10                   ; BA86
    LDA #$00                    ; BA89
    STA $0C0A                   ; BA8B
    LDA #$00                    ; BA8E
    STA $0C09                   ; BA90
    STA $0C07                   ; BA93
    LDA #$00                    ; BA96
    STA $0C04                   ; BA98
    LDA #$00                    ; BA9B
    STA $0C05                   ; BA9D
    LDA #$00                    ; BAA0
    STA $0C0B                   ; BAA2
    LDA #$FF                    ; BAA5
    STA $0C0C                   ; BAA7
    LDA #$00                    ; BAAA
    STA $0C0D                   ; BAAC
    LDA #$0A                    ; BAAF
    STA $0C0E                   ; BAB1
    LDA #$08                    ; BAB4
    STA $0C0F                   ; BAB6
    LDA #$02                    ; BAB9
    STA $04                     ; BABB
    LDA #$0C                    ; BABD
    STA $05                     ; BABF
    JSR SpawnObjectSlots1to11   ; BAC1
    RTS                         ; BAC4
SpawnPauseObject:
; called only by HandlePause (JSR $BAC5 at $E623) when $3F is 0 and PadPressed bit 4 is set; object type 8 at X $F0, Y $60, HP $FF
    LDY #$00                    ; BAC5
    LDA #$08                    ; BAC7
    STA $0C02                   ; BAC9
    LDA #$00                    ; BACC
    STA $0C03                   ; BACE
    LDA #$00                    ; BAD1
    STA $0C04                   ; BAD3
    LDA #$00                    ; BAD6
    STA $0C05                   ; BAD8
    LDA #$60                    ; BADB
    STA $0C06                   ; BADD
    LDA #$00                    ; BAE0
    STA $0C07                   ; BAE2
    LDA #$F0                    ; BAE5
    STA $0C08                   ; BAE7
    LDA #$00                    ; BAEA
    STA $0C09                   ; BAEC
    LDA #$00                    ; BAEF
    STA $0C0A                   ; BAF1
    LDA #$00                    ; BAF4
    STA $0C0B                   ; BAF6
    LDA #$FF                    ; BAF9
    STA $0C0C                   ; BAFB
    LDA #$00                    ; BAFE
    STA $0C0D                   ; BB00
    LDA #$0A                    ; BB03
    STA $0C0E                   ; BB05
    LDA #$08                    ; BB08
    STA $0C0F                   ; BB0A
    LDA #$6A                    ; BB0D
    STA $0C10                   ; BB0F
    LDA #$00                    ; BB12
    STA $0C11                   ; BB14
    LDA #$02                    ; BB17
    STA $04                     ; BB19
    LDA #$0C                    ; BB1B
    STA $05                     ; BB1D
    JSR EmptyRoutine            ; BB1F
    JSR SpawnObjectSlots1to11   ; BB22
    RTS                         ; BB25
B185_BB26:
    .byte $38,$36
UpdateTimer:
; every $4C frames ($0578) counts the two time digits $0679/$067A down and queues them; at 00 sets $057F
    LDA $0578                   ; BB28
    CMP #$4C                    ; BB2B
    BNE B185_BB7C               ; BB2D
    LDA #$00                    ; BB2F
    STA $0578                   ; BB31
    DEC $0679                   ; BB34
    LDA $0679                   ; BB37
    CMP #$FF                    ; BB3A
    BNE B185_BB4D               ; BB3C
    LDA #$09                    ; BB3E
    STA $0679                   ; BB40
    DEC $067A                   ; BB43
    LDA $067A                   ; BB46
    CMP #$FF                    ; BB49
    BEQ B185_BB7D               ; BB4B
B185_BB4D:
    LDY #$00                    ; BB4D
B185_BB4F:
    TYA                         ; BB4F
    PHA                         ; BB50
    LDA $0679,Y                 ; BB51
    TAY                         ; BB54
    LDA B185_BB8D,Y             ; BB55
    STA $04                     ; BB58
    LDA #$00                    ; BB5A
    STA $05                     ; BB5C
    PLA                         ; BB5E
    TAY                         ; BB5F
    LDA B185_BB26,Y             ; BB60
    STA $02                     ; BB63
    LDA #$00                    ; BB65
    STA $03                     ; BB67
    LDA #$01                    ; BB69
    STA $06                     ; BB6B
    LDA #$02                    ; BB6D
    STA $07                     ; BB6F
    JSR QueueScreenBlockX2      ; BB71
    INY                         ; BB74
    CPY #$02                    ; BB75
    BEQ B185_BB7C               ; BB77
    JMP B185_BB4F               ; BB79
B185_BB7C:
    RTS                         ; BB7C
B185_BB7D:
    LDA #$06                    ; BB7D
    STA $067A                   ; BB7F
    LDA #$01                    ; BB82
    STA $0679                   ; BB84
    LDA #$01                    ; BB87
    STA $057F                   ; BB89
    RTS                         ; BB8C
B185_BB8D:
    .byte $18,$1A,$1C,$1E,$20,$2A,$2C,$36,$38,$3A
B185_BB97:
    .byte $3C
B185_BB98:
    .byte $2C,$2A
DrawLevelTableDigits:
; the two digits $067B/$067C (from the round table) queued as screen blocks
    LDY #$00                    ; BB9A
B185_BB9C:
    TYA                         ; BB9C
    PHA                         ; BB9D
    LDA $067B,Y                 ; BB9E
    TAY                         ; BBA1
    LDA B185_BB8D,Y             ; BBA2
    STA $04                     ; BBA5
    PLA                         ; BBA7
    TAY                         ; BBA8
    LDA #$00                    ; BBA9
    STA $05                     ; BBAB
    LDA B185_BB98,Y             ; BBAD
    STA $02                     ; BBB0
    LDA #$00                    ; BBB2
    STA $03                     ; BBB4
    LDA #$01                    ; BBB6
    STA $06                     ; BBB8
    LDA #$02                    ; BBBA
    STA $07                     ; BBBC
    JSR QueueScreenBlockX2      ; BBBE
    INY                         ; BBC1
    CPY #$02                    ; BBC2
    BEQ B185_BBC9               ; BBC4
    JMP B185_BB9C               ; BBC6
B185_BBC9:
    RTS                         ; BBC9
DrawRoundBlock:
; QueueScreenBlockX2 (and QueueScreenBlockX2_2) of a 6x2 block picked by $0584 to PPU $02DA; entry 7 clears it
    LDA $0584                   ; BBCA
    ASL A                       ; BBCD
    TAY                         ; BBCE
    LDA B185_BC8E,Y             ; BBCF
    STA $04                     ; BBD2
    LDA B185_BC8F,Y             ; BBD4
    STA $05                     ; BBD7
    LDA #$DA                    ; BBD9
    STA $02                     ; BBDB
    LDA #$02                    ; BBDD
    STA $03                     ; BBDF
    LDA #$06                    ; BBE1
    STA $06                     ; BBE3
    LDA #$02                    ; BBE5
    STA $07                     ; BBE7
    JSR QueueScreenBlockX2      ; BBE9
    LDA $0584                   ; BBEC
    ASL A                       ; BBEF
    TAY                         ; BBF0
    LDA B185_BC8E,Y             ; BBF1
    STA $04                     ; BBF4
    LDA B185_BC8F,Y             ; BBF6
    STA $05                     ; BBF9
    LDA #$DA                    ; BBFB
    STA $02                     ; BBFD
    LDA #$02                    ; BBFF
    STA $03                     ; BC01
    LDA #$06                    ; BC03
    STA $06                     ; BC05
    LDA #$02                    ; BC07
    STA $07                     ; BC09
    JSR QueueScreenBlockX2_2    ; BC0B
    RTS                         ; BC0E
DrawRound7Block:
; in State41 when the round $0583 is 7: QueueScreenBlockX2 and QueueScreenBlockX2_2 of a 12x2 block from screen offset $0D00 (table $BC9E) to the PPU address at $BCA0
    LDA B185_BC9E               ; BC0F
    STA $04                     ; BC12
    LDA B185_BC9F               ; BC14
    STA $05                     ; BC17
    LDA B185_BCA0               ; BC19
    STA $02                     ; BC1C
    LDA B185_BCA1               ; BC1E
    STA $03                     ; BC21
    LDA #$0C                    ; BC23
    STA $06                     ; BC25
    LDA #$02                    ; BC27
    STA $07                     ; BC29
    JSR QueueScreenBlockX2      ; BC2B
    LDA B185_BC9E               ; BC2E
    STA $04                     ; BC31
    LDA B185_BC9F               ; BC33
    STA $05                     ; BC36
    LDA B185_BCA0               ; BC38
    STA $02                     ; BC3B
    LDA B185_BCA1               ; BC3D
    STA $03                     ; BC40
    LDA #$0C                    ; BC42
    STA $06                     ; BC44
    LDA #$02                    ; BC46
    STA $07                     ; BC48
    JSR QueueScreenBlockX2_2    ; BC4A
    RTS                         ; BC4D
InitBirdLanes:
; lane Y positions $066D/$0670/$0673 = $10, $30, $50
    LDA #$10                    ; BC4E
    STA $066D                   ; BC50
    LDA #$30                    ; BC53
    STA $0670                   ; BC55
    LDA #$50                    ; BC58
    STA $0673                   ; BC5A
    RTS                         ; BC5D
ResetStatusDigits:
; queues the zero digit tile at the ten status digit positions
    LDY #$00                    ; BC5E
B185_BC60:
    CPY #$09                    ; BC60
    BNE B185_BC6A               ; BC62
    LDA B185_BB97               ; BC64
    JMP B185_BC6D               ; BC67
B185_BC6A:
    LDA B185_BB8D               ; BC6A
B185_BC6D:
    STA $04                     ; BC6D
    LDA #$00                    ; BC6F
    STA $05                     ; BC71
    STA $03                     ; BC73
    LDA B185_BB8D,Y             ; BC75
    STA $02                     ; BC78
    LDA #$01                    ; BC7A
    STA $06                     ; BC7C
    LDA #$02                    ; BC7E
    STA $07                     ; BC80
    JSR QueueScreenBlockX2      ; BC82
    INY                         ; BC85
    CPY #$0A                    ; BC86
    BEQ B185_BC8D               ; BC88
    JMP B185_BC60               ; BC8A
B185_BC8D:
    RTS                         ; BC8D
B185_BC8E:
    .byte $00
B185_BC8F:
    .byte $09,$80,$09,$00,$0A,$80,$0A,$00,$0B,$80,$0B,$00,$0C,$80,$0C
B185_BC9E:
    .byte $00
B185_BC9F:
    .byte $0D
B185_BCA0:
    .byte $94
B185_BCA1:
    .byte $03
B185_BCA2:
    .byte $00
B185_BCA3:
    .byte $03
B185_BCA4:
    .byte $40,$00,$03,$45,$05,$03,$50,$05,$03,$55,$00,$04,$60,$00,$04,$65
    .byte $00,$04,$75,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
