; Sky Fighter -- bank $0AD, file $15A000-$15BFFF, CPU $A000-$BFFF
; code 3069 bytes, CPU data 17, graphics 0, untouched 6098
.segment "BANK_0AD"

    .byte $0D
    CMP #$C0                    ; A001
    BEQ B0AD_A008               ; A003
    JMP B0AD_A070               ; A005
B0AD_A008:
    INC $0B40,X                 ; A008
    LDA $0690,X                 ; A00B
    CMP #$80                    ; A00E
    BEQ B0AD_A03F               ; A010
    INC $0630,X                 ; A012
    INC $0630,X                 ; A015
    INC $0630,X                 ; A018
    INC $0630,X                 ; A01B
    INC $0630,X                 ; A01E
    INC $0630,X                 ; A021
    LDA $0630,X                 ; A024
    CMP #$A0                    ; A027
    BCS B0AD_A02E               ; A029
    JMP B0AD_A06D               ; A02B
B0AD_A02E:
    LDA #$80                    ; A02E
    STA $0690,X                 ; A030
    LDA $0610,X                 ; A033
    SEC                         ; A036
    SBC #$08                    ; A037
    STA $0610,X                 ; A039
    JMP B0AD_A06D               ; A03C
B0AD_A03F:
    DEC $0630,X                 ; A03F
    DEC $0630,X                 ; A042
    LDA $0940,X                 ; A045
    CMP #$09                    ; A048
    BCS B0AD_A058               ; A04A
    INC $0940,X                 ; A04C
    LDY $0940,X                 ; A04F
    LDA LDB37,Y                 ; A052
    STA $0670,X                 ; A055
B0AD_A058:
    LDA $0630,X                 ; A058
    CMP #$08                    ; A05B
    BCS B0AD_A06D               ; A05D
    LDA #$00                    ; A05F
    STA $0B40,X                 ; A061
    STA $0650,X                 ; A064
    STA $0690,X                 ; A067
    STA $0940,X                 ; A06A
B0AD_A06D:
    JMP StepToNextEnemy         ; A06D
B0AD_A070:
    CMP #$D0                    ; A070
    BEQ B0AD_A077               ; A072
    JMP B0AD_A092               ; A074
B0AD_A077:
    INC $0B40,X                 ; A077
    INC $0630,X                 ; A07A
    INC $0630,X                 ; A07D
    LDA $0630,X                 ; A080
    CMP #$F8                    ; A083
    BCC B0AD_A08F               ; A085
    LDA #$00                    ; A087
    STA $0B40,X                 ; A089
    STA $0650,X                 ; A08C
B0AD_A08F:
    JMP StepToNextEnemy         ; A08F
B0AD_A092:
    CMP #$D2                    ; A092
    BEQ B0AD_A099               ; A094
    JMP B0AD_A0FC               ; A096
B0AD_A099:
    INC $0B40,X                 ; A099
    LDA $0940,X                 ; A09C
    CMP #$05                    ; A09F
    BCS B0AD_A0A8               ; A0A1
    LDA #$01                    ; A0A3
    STA $0690,X                 ; A0A5
B0AD_A0A8:
    CMP #$18                    ; A0A8
    BCC B0AD_A0B5               ; A0AA
    CMP #$1E                    ; A0AC
    BCS B0AD_A0B5               ; A0AE
    LDA #$01                    ; A0B0
    STA $0690,X                 ; A0B2
B0AD_A0B5:
    INC $0630,X                 ; A0B5
    INC $0630,X                 ; A0B8
    LDA $0690,X                 ; A0BB
    CMP #$00                    ; A0BE
    BEQ B0AD_A0C8               ; A0C0
    DEC $0690,X                 ; A0C2
    JMP B0AD_A0EA               ; A0C5
B0AD_A0C8:
    LDA $0940,X                 ; A0C8
    CMP #$18                    ; A0CB
    BCS B0AD_A0D5               ; A0CD
    INC $0610,X                 ; A0CF
    JMP B0AD_A0D8               ; A0D2
B0AD_A0D5:
    DEC $0610,X                 ; A0D5
B0AD_A0D8:
    LDA $0630,X                 ; A0D8
    CMP #$F8                    ; A0DB
    BCC B0AD_A0EA               ; A0DD
    LDA #$00                    ; A0DF
    STA $0B40,X                 ; A0E1
    STA $0650,X                 ; A0E4
    STA $0940,X                 ; A0E7
B0AD_A0EA:
    INC $0940,X                 ; A0EA
    LDA $0940,X                 ; A0ED
    CMP #$30                    ; A0F0
    BCC B0AD_A0F9               ; A0F2
    LDA #$00                    ; A0F4
    STA $0940,X                 ; A0F6
B0AD_A0F9:
    JMP StepToNextEnemy         ; A0F9
B0AD_A0FC:
    CMP #$D4                    ; A0FC
    BEQ B0AD_A103               ; A0FE
    JMP B0AD_A166               ; A100
B0AD_A103:
    INC $0B40,X                 ; A103
    LDA $0940,X                 ; A106
    CMP #$05                    ; A109
    BCS B0AD_A112               ; A10B
    LDA #$01                    ; A10D
    STA $0690,X                 ; A10F
B0AD_A112:
    CMP #$18                    ; A112
    BCC B0AD_A11F               ; A114
    CMP #$1E                    ; A116
    BCS B0AD_A11F               ; A118
    LDA #$01                    ; A11A
    STA $0690,X                 ; A11C
B0AD_A11F:
    INC $0630,X                 ; A11F
    INC $0630,X                 ; A122
    LDA $0690,X                 ; A125
    CMP #$00                    ; A128
    BEQ B0AD_A132               ; A12A
    DEC $0690,X                 ; A12C
    JMP B0AD_A154               ; A12F
B0AD_A132:
    LDA $0940,X                 ; A132
    CMP #$18                    ; A135
    BCS B0AD_A13F               ; A137
    DEC $0610,X                 ; A139
    JMP B0AD_A142               ; A13C
B0AD_A13F:
    INC $0610,X                 ; A13F
B0AD_A142:
    LDA $0630,X                 ; A142
    CMP #$F8                    ; A145
    BCC B0AD_A154               ; A147
    LDA #$00                    ; A149
    STA $0B40,X                 ; A14B
    STA $0650,X                 ; A14E
    STA $0940,X                 ; A151
B0AD_A154:
    INC $0940,X                 ; A154
    LDA $0940,X                 ; A157
    CMP #$30                    ; A15A
    BCC B0AD_A163               ; A15C
    LDA #$00                    ; A15E
    STA $0940,X                 ; A160
B0AD_A163:
    JMP StepToNextEnemy         ; A163
B0AD_A166:
    CMP #$D5                    ; A166
    BEQ B0AD_A16D               ; A168
    JMP B0AD_A185               ; A16A
B0AD_A16D:
    INC $0B40,X                 ; A16D
    INC $0630,X                 ; A170
    LDA $0630,X                 ; A173
    CMP #$F8                    ; A176
    BCC B0AD_A182               ; A178
    LDA #$00                    ; A17A
    STA $0B40,X                 ; A17C
    STA $0650,X                 ; A17F
B0AD_A182:
    JMP StepToNextEnemy         ; A182
B0AD_A185:
    CMP #$E0                    ; A185
    BEQ B0AD_A18C               ; A187
    JMP StepToNextEnemy         ; A189
B0AD_A18C:
    INC $0610,X                 ; A18C
    INC $0610,X                 ; A18F
    LDA $0B40,X                 ; A192
    CMP #$05                    ; A195
    BCS B0AD_A1A2               ; A197
    LDA LDB48                   ; A199
    STA $0670,X                 ; A19C
    JMP B0AD_A1A8               ; A19F
B0AD_A1A2:
    LDA LDB49                   ; A1A2
    STA $0670,X                 ; A1A5
B0AD_A1A8:
    INC $0B40,X                 ; A1A8
    LDA $0B40,X                 ; A1AB
    CMP #$0A                    ; A1AE
    BCC B0AD_A1B7               ; A1B0
    LDA #$00                    ; A1B2
    STA $0B40,X                 ; A1B4
B0AD_A1B7:
    LDA $0610,X                 ; A1B7
    CMP #$FA                    ; A1BA
    BCC B0AD_A1C6               ; A1BC
    LDA #$00                    ; A1BE
    STA $0650,X                 ; A1C0
    STA $0B40,X                 ; A1C3
B0AD_A1C6:
    JMP StepToNextEnemy         ; A1C6
StepToNextEnemy:
; INX, $0602 = X; back to MoveEnemies' loop ($CE15) while X < $20, else RTS
    INX                         ; A1C9
    STX $0602                   ; A1CA
    LDA $0602                   ; A1CD
    CMP #$20                    ; A1D0
    BCS B0AD_A1D7               ; A1D2
    JMP LCE15                   ; A1D4
B0AD_A1D7:
    RTS                         ; A1D7
    LDA #$00                    ; A1D8
    STA $0602                   ; A1DA
B0AD_A1DD:
    LDY $0602                   ; A1DD
    JSR JmpClrACTFun            ; A1E0
    LDA LDF78                   ; A1E3
    LDX #$7A                    ; A1E6
    LDY #$60                    ; A1E8
    JSR DrawSpriteAt            ; A1EA
    JSR EndFrame                ; A1ED
    INC $0602                   ; A1F0
    LDA $0602                   ; A1F3
    CMP #$0A                    ; A1F6
    BCC B0AD_A1FF               ; A1F8
    LDA #$00                    ; A1FA
    STA $0602                   ; A1FC
B0AD_A1FF:
    JSR JmpBiosKeyFun           ; A1FF
    LDA PadPressed              ; A202
    CMP #$10                    ; A204
    BNE B0AD_A1DD               ; A206
    JMP LCE0E                   ; A208
    LDA $0600                   ; A20B
    CLC                         ; A20E
    ADC #$08                    ; A20F
    STA $0839                   ; A211
    LDA $0600                   ; A214
    SEC                         ; A217
    SBC #$08                    ; A218
    STA $0838                   ; A21A
    LDA $0601                   ; A21D
    CLC                         ; A220
    ADC #$08                    ; A221
    STA $083B                   ; A223
    LDA $0601                   ; A226
    SEC                         ; A229
    SBC #$08                    ; A22A
    STA $083A                   ; A22C
    LDA #$00                    ; A22F
    STA $0602                   ; A231
B0AD_A234:
    LDX $0602                   ; A234
    LDA $0BA0,X                 ; A237
    CMP #$00                    ; A23A
    BEQ B0AD_A244               ; A23C
    DEC $0BA0,X                 ; A23E
    JMP B0AD_A26E               ; A241
B0AD_A244:
    LDA $0650,X                 ; A244
    CMP #$00                    ; A247
    BNE B0AD_A24E               ; A249
    JMP B0AD_A26E               ; A24B
B0AD_A24E:
    LDA $0610,X                 ; A24E
    CMP $0838                   ; A251
    BCC B0AD_A26E               ; A254
    CMP $0839                   ; A256
    BCS B0AD_A26E               ; A259
    LDA $0630,X                 ; A25B
    CMP $083A                   ; A25E
    BCC B0AD_A26E               ; A261
    CMP $083B                   ; A263
    BCS B0AD_A26E               ; A266
    STX $0845                   ; A268
    JSR B0AD_A279               ; A26B
B0AD_A26E:
    INC $0602                   ; A26E
    LDA $0602                   ; A271
    CMP #$20                    ; A274
    BCC B0AD_A234               ; A276
    RTS                         ; A278
B0AD_A279:
    LDX $0845                   ; A279
    LDA #$07                    ; A27C
    STA $0866                   ; A27E
    LDA #$20                    ; A281
    STA $060E                   ; A283
    LDA #$08                    ; A286
    STA $0BA0,X                 ; A288
    LDA $0868                   ; A28B
    CMP #$02                    ; A28E
    BCC B0AD_A2A0               ; A290
    DEC $0868                   ; A292
    DEC $0868                   ; A295
    LDA #$10                    ; A298
    STA $05CD                   ; A29A
    JMP B0AD_A2B7               ; A29D
B0AD_A2A0:
    LDA #$00                    ; A2A0
    STA $0867                   ; A2A2
    STA $0868                   ; A2A5
    LDA #$20                    ; A2A8
    STA EVTXPosiL               ; A2AA
    LDA #$20                    ; A2AD
    STA $060E                   ; A2AF
    LDA #$15                    ; A2B2
    STA $05CD                   ; A2B4
B0AD_A2B7:
    RTS                         ; A2B7
    LDA PadHeld                 ; A2B8
    AND #$80                    ; A2BA
    BEQ B0AD_A31C               ; A2BC
    LDA EVTXPosiL               ; A2BE
    CMP #$00                    ; A2C1
    BNE B0AD_A31C               ; A2C3
    INC EVTDispX                ; A2C5
    LDA EVTDispX                ; A2C8
    CMP #$02                    ; A2CB
    BCC B0AD_A2D9               ; A2CD
    LDA #$14                    ; A2CF
    STA $05CD                   ; A2D1
    LDA #$00                    ; A2D4
    STA EVTDispX                ; A2D6
B0AD_A2D9:
    LDY #$00                    ; A2D9
B0AD_A2DB:
    LDA $0900,Y                 ; A2DB
    CMP #$00                    ; A2DE
    BNE B0AD_A311               ; A2E0
    STY $083D                   ; A2E2
    LDY $083D                   ; A2E5
    LDA #$10                    ; A2E8
    STA $0900,Y                 ; A2EA
    LDA $0600                   ; A2ED
    STA $0910,Y                 ; A2F0
    LDA $0601                   ; A2F3
    STA $0920,Y                 ; A2F6
    LDA $0852                   ; A2F9
    STA $0950,Y                 ; A2FC
    INC $0852                   ; A2FF
    LDA $0852                   ; A302
    CMP #$02                    ; A305
    BCC B0AD_A30E               ; A307
    LDA #$00                    ; A309
    STA $0852                   ; A30B
B0AD_A30E:
    JMP B0AD_A31C               ; A30E
B0AD_A311:
    INY                         ; A311
    STY $0602                   ; A312
    LDA $0602                   ; A315
    CMP #$0F                    ; A318
    BCC B0AD_A2DB               ; A31A
B0AD_A31C:
    JMP B0AD_A320               ; A31C
    .byte $60
B0AD_A320:
    LDA #$00                    ; A320
    STA $0602                   ; A322
B0AD_A325:
    LDY $0602                   ; A325
    LDA $0900,Y                 ; A328
    CMP #$00                    ; A32B
    BEQ B0AD_A35E               ; A32D
    LDA $0930,Y                 ; A32F
    CLC                         ; A332
    ADC #$01                    ; A333
    STA $0930,Y                 ; A335
    LDA $0920,Y                 ; A338
    SEC                         ; A33B
    SBC #$0F                    ; A33C
    STA $0920,Y                 ; A33E
    LDA $0930,Y                 ; A341
    CMP #$0F                    ; A344
    BCS B0AD_A356               ; A346
    LDA $0920,Y                 ; A348
    CMP #$10                    ; A34B
    BCC B0AD_A356               ; A34D
    CMP #$F8                    ; A34F
    BCS B0AD_A356               ; A351
    JMP B0AD_A35E               ; A353
B0AD_A356:
    LDA #$00                    ; A356
    STA $0900,Y                 ; A358
    STA $0930,Y                 ; A35B
B0AD_A35E:
    INC $0602                   ; A35E
    LDA $0602                   ; A361
    CMP #$0F                    ; A364
    BCC B0AD_A325               ; A366
    RTS                         ; A368
    LDA #$00                    ; A369
    STA $083F                   ; A36B
    STA $0844                   ; A36E
B0AD_A371:
    LDX $083F                   ; A371
    LDA $0650,X                 ; A374
    CMP #$00                    ; A377
    BEQ B0AD_A3E8               ; A379
    LDA $0610,X                 ; A37B
    SEC                         ; A37E
    SBC #$06                    ; A37F
    STA EVTYPosiL               ; A381
    LDA $0610,X                 ; A384
    CLC                         ; A387
    ADC #$06                    ; A388
    STA $0841                   ; A38A
    LDA $0630,X                 ; A38D
    SEC                         ; A390
    SBC #$06                    ; A391
    STA $0842                   ; A393
    LDA $0630,X                 ; A396
    CLC                         ; A399
    ADC #$06                    ; A39A
    STA $0843                   ; A39C
B0AD_A39F:
    LDA $0650,X                 ; A39F
    CMP #$00                    ; A3A2
    BEQ B0AD_A3E8               ; A3A4
    LDY $0844                   ; A3A6
    LDA $0900,Y                 ; A3A9
    CMP #$00                    ; A3AC
    BEQ B0AD_A3D9               ; A3AE
    LDA $0910,Y                 ; A3B0
    CMP EVTYPosiL               ; A3B3
    BCC B0AD_A3D9               ; A3B6
    CMP $0841                   ; A3B8
    BCS B0AD_A3D9               ; A3BB
    LDA $0920,Y                 ; A3BD
    CMP $0842                   ; A3C0
    BCC B0AD_A3D9               ; A3C3
    CMP $0843                   ; A3C5
    BCS B0AD_A3D9               ; A3C8
    LDA $083F                   ; A3CA
    STA $0845                   ; A3CD
    LDA $0844                   ; A3D0
    STA $0846                   ; A3D3
    JSR B0AD_A3F6               ; A3D6
B0AD_A3D9:
    INC $0844                   ; A3D9
    LDA $0844                   ; A3DC
    CMP #$10                    ; A3DF
    BCC B0AD_A39F               ; A3E1
    LDA #$00                    ; A3E3
    STA $0844                   ; A3E5
B0AD_A3E8:
    INC $083F                   ; A3E8
    LDA $083F                   ; A3EB
    CMP #$20                    ; A3EE
    BCS B0AD_A3F5               ; A3F0
    JMP B0AD_A371               ; A3F2
B0AD_A3F5:
    RTS                         ; A3F5
B0AD_A3F6:
    LDX $0845                   ; A3F6
    INC $0D03                   ; A3F9
    LDA $0D03                   ; A3FC
    CMP #$0A                    ; A3FF
    BNE B0AD_A45C               ; A401
    LDA #$00                    ; A403
    STA $0D03                   ; A405
    INC $0D04                   ; A408
    LDA $0D04                   ; A40B
    CMP #$0A                    ; A40E
    BNE B0AD_A45C               ; A410
    LDA #$00                    ; A412
    STA $0D04                   ; A414
    INC $0D05                   ; A417
    INC $0D08                   ; A41A
    LDA $0D08                   ; A41D
    CMP #$02                    ; A420
    BCC B0AD_A441               ; A422
    LDA $0D07                   ; A424
    CMP #$03                    ; A427
    BCS B0AD_A441               ; A429
    LDA #$FF                    ; A42B
    STA $0896                   ; A42D
    LDA #$00                    ; A430
    STA $0D08                   ; A432
    LDA $0610,X                 ; A435
    STA $0897                   ; A438
    LDA $0630,X                 ; A43B
    STA $0898                   ; A43E
B0AD_A441:
    LDA $0D05                   ; A441
    CMP #$0A                    ; A444
    BNE B0AD_A45C               ; A446
    LDA #$00                    ; A448
    STA $0D05                   ; A44A
    INC $0D06                   ; A44D
    LDA $0D06                   ; A450
    CMP #$0A                    ; A453
    BNE B0AD_A45C               ; A455
    LDA #$00                    ; A457
    STA $0D06                   ; A459
B0AD_A45C:
    LDY $0846                   ; A45C
    LDA #$00                    ; A45F
    STA $0900,Y                 ; A461
    STA $0930,Y                 ; A464
    STA $0910,Y                 ; A467
    STA $0920,Y                 ; A46A
    DEC $09B0,X                 ; A46D
    LDA #$13                    ; A470
    STA $05CD                   ; A472
    LDA $09B0,X                 ; A475
    CMP #$00                    ; A478
    BEQ B0AD_A497               ; A47A
    LDY #$00                    ; A47C
B0AD_A47E:
    LDA $09D0,Y                 ; A47E
    CMP #$00                    ; A481
    BNE B0AD_A493               ; A483
    LDA $0845                   ; A485
    STA $0A00,Y                 ; A488
    LDA #$02                    ; A48B
    STA $09D0,Y                 ; A48D
    JMP B0AD_A4EC               ; A490
B0AD_A493:
    INY                         ; A493
    JMP B0AD_A47E               ; A494
B0AD_A497:
    LDY #$00                    ; A497
B0AD_A499:
    LDA EVTAngle,Y              ; A499
    CMP #$00                    ; A49C
    BNE B0AD_A4BC               ; A49E
    LDA $0610,X                 ; A4A0
    STA EVTParent,Y             ; A4A3
    LDA $0630,X                 ; A4A6
    SEC                         ; A4A9
    SBC #$06                    ; A4AA
    STA EVTSpeed,Y              ; A4AC
    LDA #$07                    ; A4AF
    STA EVTAngle,Y              ; A4B1
    LDA #$10                    ; A4B4
    STA $05CD                   ; A4B6
    JMP B0AD_A4C0               ; A4B9
B0AD_A4BC:
    INY                         ; A4BC
    JMP B0AD_A499               ; A4BD
B0AD_A4C0:
    LDA $0650,X                 ; A4C0
    CMP #$D5                    ; A4C3
    BNE B0AD_A4D8               ; A4C5
    LDA #$FF                    ; A4C7
    STA $0885                   ; A4C9
    LDA $0610,X                 ; A4CC
    STA $0886                   ; A4CF
    LDA $0630,X                 ; A4D2
    STA $0887                   ; A4D5
B0AD_A4D8:
    LDA #$00                    ; A4D8
    STA $0650,X                 ; A4DA
    STA $0630,X                 ; A4DD
    STA $0690,X                 ; A4E0
    STA EVTAction,X             ; A4E3
    STA $0940,X                 ; A4E6
    STA $0B40,X                 ; A4E9
B0AD_A4EC:
    LDY $0846                   ; A4EC
    LDA #$00                    ; A4EF
    STA $0900,Y                 ; A4F1
    STA $0930,Y                 ; A4F4
    RTS                         ; A4F7
    LDX $0845                   ; A4F8
    LDY EVTAction,X             ; A4FB
    LDA LDB7B,Y                 ; A4FE
    STA $0610,X                 ; A501
    LDA LDBBA,Y                 ; A504
    STA $0630,X                 ; A507
    LDA $0D01                   ; A50A
    CMP #$01                    ; A50D
    BEQ B0AD_A51E               ; A50F
    CMP #$03                    ; A511
    BEQ B0AD_A51E               ; A513
    LDA LDA67,Y                 ; A515
    STA $0670,X                 ; A518
    JMP B0AD_A524               ; A51B
B0AD_A51E:
    LDA LDA27,Y                 ; A51E
    STA $0670,X                 ; A521
B0AD_A524:
    INC EVTAction,X             ; A524
    RTS                         ; A527
    LDX $0845                   ; A528
    LDY EVTAction,X             ; A52B
    LDA LDBF9,Y                 ; A52E
    STA $0610,X                 ; A531
    LDA LDC38,Y                 ; A534
    STA $0630,X                 ; A537
    LDA $0D01                   ; A53A
    CMP #$01                    ; A53D
    BEQ B0AD_A54E               ; A53F
    CMP #$03                    ; A541
    BEQ B0AD_A54E               ; A543
    LDA LDAE7,Y                 ; A545
    STA $0670,X                 ; A548
    JMP B0AD_A554               ; A54B
B0AD_A54E:
    LDA LDAA7,Y                 ; A54E
    STA $0670,X                 ; A551
B0AD_A554:
    INC EVTAction,X             ; A554
    RTS                         ; A557
    .byte $AE,$45,$08,$AD,$00,$06,$DD,$10,$06,$B0,$03,$4C,$82,$A5,$A9,$90
    .byte $9D,$50,$06,$AD,$00,$06,$38,$FD,$10,$06,$9D,$10,$08,$AD,$01,$06
    .byte $38,$FD,$30,$06,$9D,$40,$09,$4C,$B1,$A5,$A9,$A0,$9D,$50,$06,$BD
    .byte $10,$06,$38,$ED,$00,$06,$9D,$10,$08,$BD,$10,$08,$18,$69,$20,$9D
    .byte $10,$08,$BD,$30,$06,$38,$ED,$01,$06,$9D,$40,$09,$BD,$40,$09,$C9
    .byte $28,$90,$06,$38,$E9,$20,$9D,$40,$09,$60,$AD,$86,$08,$38,$E9,$10
    .byte $8D,$88,$08,$AD,$86,$08,$18,$69,$10,$8D,$89,$08,$AD,$87,$08,$38
    .byte $E9,$10,$8D,$8A,$08,$AD,$87,$08,$18,$69,$10,$8D,$8B,$08,$AD,$00
    .byte $06,$CD,$88,$08,$90,$31,$CD,$89,$08,$B0,$2C,$AD,$01,$06,$CD,$8A
    .byte $08,$90,$24,$CD,$8B,$08,$B0,$1F,$A9,$00,$8D,$85,$08,$A9,$11,$8D
    .byte $CD,$05,$AD,$68,$08,$18,$69,$02,$8D,$68,$08,$AD,$68,$08,$C9,$0A
    .byte $90,$05,$A9,$09,$8D,$68,$08,$60,$AD,$97,$08,$38,$E9,$10,$8D,$88
    .byte $08,$AD,$97,$08,$18,$69,$10,$8D,$89,$08,$AD,$98,$08,$38,$E9,$10
    .byte $8D,$8A,$08,$AD,$98,$08,$18,$69,$10,$8D,$8B,$08,$AD,$00,$06,$CD
    .byte $88,$08,$90,$1F,$CD,$89,$08,$B0,$1A,$AD,$01,$06,$CD,$8A,$08,$90
    .byte $12,$CD,$8B,$08,$B0,$0D,$A9,$00,$8D,$96,$08,$EE,$07,$0D,$A9,$11
    .byte $8D,$CD,$05,$60
    LDA $087F                   ; A65C
    CMP #$FF                    ; A65F
    BNE B0AD_A664               ; A661
    RTS                         ; A663
B0AD_A664:
    LDA #$00                    ; A664
    STA $0845                   ; A666
B0AD_A669:
    LDX $0845                   ; A669
    LDA $0650,X                 ; A66C
    CMP #$00                    ; A66F
    BNE B0AD_A676               ; A671
    JMP B0AD_A884               ; A673
B0AD_A676:
    LDA $0B40,X                 ; A676
    CMP #$08                    ; A679
    BEQ B0AD_A680               ; A67B
    JMP B0AD_A884               ; A67D
B0AD_A680:
    LDY #$00                    ; A680
B0AD_A682:
    LDA $0A20,Y                 ; A682
    CMP #$00                    ; A685
    BEQ B0AD_A68C               ; A687
    JMP B0AD_A86F               ; A689
B0AD_A68C:
    LDA $0650,X                 ; A68C
    CMP #$E0                    ; A68F
    BNE B0AD_A696               ; A691
    JMP B0AD_B4E5               ; A693
B0AD_A696:
    CMP #$D1                    ; A696
    BNE B0AD_A69D               ; A698
    JMP B0AD_A892               ; A69A
B0AD_A69D:
    CMP #$D0                    ; A69D
    BNE B0AD_A6A4               ; A69F
    JMP B0AD_A8AE               ; A6A1
B0AD_A6A4:
    CMP #$B0                    ; A6A4
    BNE B0AD_A6AB               ; A6A6
    JMP B0AD_A8AE               ; A6A8
B0AD_A6AB:
    CMP #$D5                    ; A6AB
    BNE B0AD_A6B2               ; A6AD
    JMP B0AD_A8AE               ; A6AF
B0AD_A6B2:
    CMP #$C0                    ; A6B2
    BNE B0AD_A6B9               ; A6B4
    JMP B0AD_A8AE               ; A6B6
B0AD_A6B9:
    LDA $0670,X                 ; A6B9
    CMP $0872                   ; A6BC
    BNE B0AD_A70A               ; A6BF
    LDA $0610,X                 ; A6C1
    CMP $0879                   ; A6C4
    BNE B0AD_A70A               ; A6C7
    LDA $0873                   ; A6C9
    STA $0A80,Y                 ; A6CC
    LDA $0874                   ; A6CF
    STA EVTPROBank,Y            ; A6D2
    LDA $0875                   ; A6D5
    STA $0AC0,Y                 ; A6D8
    LDA $0876                   ; A6DB
    STA $0AE0,Y                 ; A6DE
    LDX $0845                   ; A6E1
    LDA $0610,X                 ; A6E4
    STA $0A40,Y                 ; A6E7
    LDA $0630,X                 ; A6EA
    STA $0A60,Y                 ; A6ED
    LDA #$FF                    ; A6F0
    STA $0A20,Y                 ; A6F2
    LDA $0877                   ; A6F5
    STA $0B00,Y                 ; A6F8
    LDA $0878                   ; A6FB
    STA $0B20,Y                 ; A6FE
    LDA $0670,X                 ; A701
    STA $0872                   ; A704
    JMP B0AD_A884               ; A707
B0AD_A70A:
    LDX $0845                   ; A70A
    LDA $0610,X                 ; A70D
    CMP $0600                   ; A710
    BCS B0AD_A727               ; A713
    LDA $0600                   ; A715
    SEC                         ; A718
    SBC $0610,X                 ; A719
    STA $0A40,Y                 ; A71C
    LDA #$00                    ; A71F
    STA $0B00,Y                 ; A721
    JMP B0AD_A736               ; A724
B0AD_A727:
    LDA $0610,X                 ; A727
    SEC                         ; A72A
    SBC $0600                   ; A72B
    STA $0A40,Y                 ; A72E
    LDA #$FF                    ; A731
    STA $0B00,Y                 ; A733
B0AD_A736:
    LDA $0630,X                 ; A736
    CMP $0601                   ; A739
    BCS B0AD_A750               ; A73C
    LDA $0601                   ; A73E
    SEC                         ; A741
    SBC $0630,X                 ; A742
    STA $0A60,Y                 ; A745
    LDA #$00                    ; A748
    STA $0B20,Y                 ; A74A
    JMP B0AD_A75F               ; A74D
B0AD_A750:
    LDA $0630,X                 ; A750
    SEC                         ; A753
    SBC $0601                   ; A754
    STA $0A60,Y                 ; A757
    LDA #$FF                    ; A75A
    STA $0B20,Y                 ; A75C
B0AD_A75F:
    LDA $0A40,Y                 ; A75F
    CMP $0A60,Y                 ; A762
    BCC B0AD_A78A               ; A765
    LDA $0A40,Y                 ; A767
    STA $085C                   ; A76A
    LDA #$00                    ; A76D
    STA $085B                   ; A76F
B0AD_A772:
    LDA $085C                   ; A772
    CMP #$04                    ; A775
    BCC B0AD_A7AD               ; A777
    LSR $085C                   ; A779
    ROR $085B                   ; A77C
    INC $0861                   ; A77F
    LDA $0861                   ; A782
    STA $B0                     ; A785
    JMP B0AD_A772               ; A787
B0AD_A78A:
    LDA $0A60,Y                 ; A78A
    STA $085C                   ; A78D
    LDA #$00                    ; A790
    STA $085B                   ; A792
B0AD_A795:
    LDA $085C                   ; A795
    CMP #$04                    ; A798
    BCC B0AD_A7AD               ; A79A
    LSR $085C                   ; A79C
    ROR $085B                   ; A79F
    INC $0861                   ; A7A2
    LDA $0861                   ; A7A5
    STA $B2                     ; A7A8
    JMP B0AD_A795               ; A7AA
B0AD_A7AD:
    LDA $0A40,Y                 ; A7AD
    STA $085C                   ; A7B0
    LDA #$00                    ; A7B3
    STA $085B                   ; A7B5
    LDA $0A60,Y                 ; A7B8
    STA $0862                   ; A7BB
    LDA #$00                    ; A7BE
    STA $0863                   ; A7C0
B0AD_A7C3:
    LSR $085C                   ; A7C3
    ROR $085B                   ; A7C6
    LSR $0862                   ; A7C9
    ROR $0863                   ; A7CC
    DEC $0861                   ; A7CF
    LDA $0861                   ; A7D2
    CMP #$00                    ; A7D5
    BNE B0AD_A7C3               ; A7D7
    LDA $085C                   ; A7D9
    STA $0831                   ; A7DC
    LDA $085B                   ; A7DF
    STA $0830                   ; A7E2
    LDA $0862                   ; A7E5
    STA $0837                   ; A7E8
    LDA $0863                   ; A7EB
    STA $0836                   ; A7EE
    LDA $0830                   ; A7F1
    CMP #$81                    ; A7F4
    BCC B0AD_A7FB               ; A7F6
    INC $0831                   ; A7F8
B0AD_A7FB:
    LDA $0834                   ; A7FB
    CMP #$81                    ; A7FE
    BCC B0AD_A805               ; A800
    INC $0835                   ; A802
B0AD_A805:
    LDA $0831                   ; A805
    CMP #$03                    ; A808
    BCC B0AD_A81F               ; A80A
    LDA $0835                   ; A80C
    CMP #$03                    ; A80F
    BCC B0AD_A81F               ; A811
    LSR $085C                   ; A813
    ROR $085B                   ; A816
    LSR $0862                   ; A819
    ROR $0863                   ; A81C
B0AD_A81F:
    LDA $085C                   ; A81F
    STA $0A80,Y                 ; A822
    STA $0873                   ; A825
    LDA $085B                   ; A828
    STA EVTPROBank,Y            ; A82B
    STA $0874                   ; A82E
    LDA $0862                   ; A831
    STA $0AC0,Y                 ; A834
    STA $0875                   ; A837
    LDA $0863                   ; A83A
    STA $0AE0,Y                 ; A83D
    STA $0876                   ; A840
    LDX $0845                   ; A843
    LDA $0610,X                 ; A846
    STA $0A40,Y                 ; A849
    STA $0879                   ; A84C
    LDA $0630,X                 ; A84F
    STA $0A60,Y                 ; A852
    LDA #$FF                    ; A855
    STA $0A20,Y                 ; A857
    LDA $0670,X                 ; A85A
    STA $0872                   ; A85D
    LDA $0B00,Y                 ; A860
    STA $0877                   ; A863
    LDA $0B20,Y                 ; A866
    STA $0878                   ; A869
    JMP B0AD_A884               ; A86C
B0AD_A86F:
    INY                         ; A86F
    STY $0602                   ; A870
    LDA $0602                   ; A873
    CMP #$20                    ; A876
    BCC B0AD_A881               ; A878
    LDY #$00                    ; A87A
    LDA #$00                    ; A87C
    STA $0A20,Y                 ; A87E
B0AD_A881:
    JMP B0AD_A682               ; A881
B0AD_A884:
    INC $0845                   ; A884
    LDA $0845                   ; A887
    CMP #$20                    ; A88A
    BCS B0AD_A891               ; A88C
    JMP B0AD_A669               ; A88E
B0AD_A891:
    RTS                         ; A891
B0AD_A892:
    LDX $0845                   ; A892
    LDA $0610,X                 ; A895
    STA $0A40,Y                 ; A898
    LDA $0630,X                 ; A89B
    STA $0A60,Y                 ; A89E
    LDA #$FF                    ; A8A1
    STA $0A20,Y                 ; A8A3
    LDA #$10                    ; A8A6
    STA $0BC0,Y                 ; A8A8
    JMP B0AD_A884               ; A8AB
B0AD_A8AE:
    LDX $0845                   ; A8AE
    LDA $0610,X                 ; A8B1
    STA $0A40,Y                 ; A8B4
    LDA $0630,X                 ; A8B7
    STA $0A60,Y                 ; A8BA
    LDA #$FF                    ; A8BD
    STA $0A20,Y                 ; A8BF
    LDA #$00                    ; A8C2
    STA $0BC0,Y                 ; A8C4
    LDA #$00                    ; A8C7
    STA $0B00,Y                 ; A8C9
    STA $0B20,Y                 ; A8CC
    LDA #$00                    ; A8CF
    STA $0A80,Y                 ; A8D1
    STA EVTPROBank,Y            ; A8D4
    STA $0AE0,Y                 ; A8D7
    LDA #$03                    ; A8DA
    STA $0AC0,Y                 ; A8DC
    INY                         ; A8DF
    LDA $0610,X                 ; A8E0
    STA $0A40,Y                 ; A8E3
    LDA $0630,X                 ; A8E6
    STA $0A60,Y                 ; A8E9
    LDA #$FF                    ; A8EC
    STA $0A20,Y                 ; A8EE
    LDA #$00                    ; A8F1
    STA $0BC0,Y                 ; A8F3
    LDA #$FF                    ; A8F6
    STA $0B00,Y                 ; A8F8
    LDA #$00                    ; A8FB
    STA $0B20,Y                 ; A8FD
    LDA #$00                    ; A900
    STA EVTPROBank,Y            ; A902
    STA $0AE0,Y                 ; A905
    LDA #$01                    ; A908
    STA $0A80,Y                 ; A90A
    LDA #$03                    ; A90D
    STA $0AC0,Y                 ; A90F
    INY                         ; A912
    LDA $0610,X                 ; A913
    STA $0A40,Y                 ; A916
    LDA $0630,X                 ; A919
    STA $0A60,Y                 ; A91C
    LDA #$FF                    ; A91F
    STA $0A20,Y                 ; A921
    LDA #$00                    ; A924
    STA $0BC0,Y                 ; A926
    LDA #$00                    ; A929
    STA $0B00,Y                 ; A92B
    STA $0B20,Y                 ; A92E
    LDA #$00                    ; A931
    STA EVTPROBank,Y            ; A933
    STA $0AE0,Y                 ; A936
    LDA #$01                    ; A939
    STA $0A80,Y                 ; A93B
    LDA #$03                    ; A93E
    STA $0AC0,Y                 ; A940
    JMP B0AD_A884               ; A943
    LDA $087F                   ; A946
    CMP #$FF                    ; A949
    BNE B0AD_A94E               ; A94B
    RTS                         ; A94D
B0AD_A94E:
    LDA #$00                    ; A94E
    STA $0846                   ; A950
B0AD_A953:
    LDY $0846                   ; A953
    LDA $0A20,Y                 ; A956
    CMP #$10                    ; A959
    BCS B0AD_A960               ; A95B
    JMP B0AD_AA37               ; A95D
B0AD_A960:
    LDA $0BC0,Y                 ; A960
    CMP #$00                    ; A963
    BEQ B0AD_A971               ; A965
    CMP #$20                    ; A967
    BEQ B0AD_A96E               ; A969
    JMP B0AD_AA45               ; A96B
B0AD_A96E:
    JMP B0AD_B5B3               ; A96E
B0AD_A971:
    LDA $0A40,Y                 ; A971
    STA $0831                   ; A974
    LDA $0B60,Y                 ; A977
    STA $0830                   ; A97A
    LDA $0A60,Y                 ; A97D
    STA $0833                   ; A980
    LDA $0B80,Y                 ; A983
    STA $0832                   ; A986
    LDA $0A80,Y                 ; A989
    STA $0835                   ; A98C
    LDA EVTPROBank,Y            ; A98F
    STA $0834                   ; A992
    LDA $0AC0,Y                 ; A995
    STA $0837                   ; A998
    LDA $0AE0,Y                 ; A99B
    STA $0836                   ; A99E
    LDA $0B00,Y                 ; A9A1
    CMP #$FF                    ; A9A4
    BEQ B0AD_A9BE               ; A9A6
    LDA $0830                   ; A9A8
    CLC                         ; A9AB
    ADC $0834                   ; A9AC
    STA $085D                   ; A9AF
    LDA $0831                   ; A9B2
    ADC $0835                   ; A9B5
    STA $085E                   ; A9B8
    JMP B0AD_A9D1               ; A9BB
B0AD_A9BE:
    LDA $0830                   ; A9BE
    SEC                         ; A9C1
    SBC $0834                   ; A9C2
    STA $085D                   ; A9C5
    LDA $0831                   ; A9C8
    SBC $0835                   ; A9CB
    STA $085E                   ; A9CE
B0AD_A9D1:
    LDA $085D                   ; A9D1
    STA $0B60,Y                 ; A9D4
    LDA $085E                   ; A9D7
    STA $0A40,Y                 ; A9DA
    LDA $0B20,Y                 ; A9DD
    CMP #$FF                    ; A9E0
    BEQ B0AD_A9FA               ; A9E2
    LDA $0832                   ; A9E4
    CLC                         ; A9E7
    ADC $0836                   ; A9E8
    STA $085F                   ; A9EB
    LDA $0833                   ; A9EE
    ADC $0837                   ; A9F1
    STA $0860                   ; A9F4
    JMP B0AD_AA0D               ; A9F7
B0AD_A9FA:
    LDA $0832                   ; A9FA
    SEC                         ; A9FD
    SBC $0836                   ; A9FE
    STA $085F                   ; AA01
    LDA $0833                   ; AA04
    SBC $0837                   ; AA07
    STA $0860                   ; AA0A
B0AD_AA0D:
    LDA $085F                   ; AA0D
    STA $0B80,Y                 ; AA10
    LDA $0860                   ; AA13
    STA $0A60,Y                 ; AA16
    LDA $0A60,Y                 ; AA19
    CMP #$F8                    ; AA1C
    BCS B0AD_AA32               ; AA1E
    CMP #$08                    ; AA20
    BCC B0AD_AA32               ; AA22
    LDA $0A40,Y                 ; AA24
    CMP #$F8                    ; AA27
    BCS B0AD_AA32               ; AA29
    CMP #$08                    ; AA2B
    BCC B0AD_AA32               ; AA2D
    JMP B0AD_AA37               ; AA2F
B0AD_AA32:
    LDA #$00                    ; AA32
    STA $0A20,Y                 ; AA34
B0AD_AA37:
    INC $0846                   ; AA37
    LDA $0846                   ; AA3A
    CMP #$20                    ; AA3D
    BCS B0AD_AA44               ; AA3F
    JMP B0AD_A953               ; AA41
B0AD_AA44:
    RTS                         ; AA44
B0AD_AA45:
    LDA $0A60,Y                 ; AA45
    CLC                         ; AA48
    ADC #$04                    ; AA49
    STA $0A60,Y                 ; AA4B
    LDA $0A60,Y                 ; AA4E
    CMP #$F8                    ; AA51
    BCC B0AD_AA5D               ; AA53
    LDA #$00                    ; AA55
    STA $0A20,Y                 ; AA57
    STA $0BC0,Y                 ; AA5A
B0AD_AA5D:
    JMP B0AD_AA37               ; AA5D
    LDA #$00                    ; AA60
    STA $0846                   ; AA62
B0AD_AA65:
    LDY $0846                   ; AA65
    LDA $0A20,Y                 ; AA68
    CMP #$10                    ; AA6B
    BCS B0AD_AA72               ; AA6D
    JMP B0AD_AB03               ; AA6F
B0AD_AA72:
    LDA $0A40,Y                 ; AA72
    CMP $0600                   ; AA75
    BCC B0AD_AA87               ; AA78
    LDA $0A40,Y                 ; AA7A
    SEC                         ; AA7D
    SBC $0600                   ; AA7E
    STA $0602                   ; AA81
    JMP B0AD_AA91               ; AA84
B0AD_AA87:
    LDA $0600                   ; AA87
    SEC                         ; AA8A
    SBC $0A40,Y                 ; AA8B
    STA $0602                   ; AA8E
B0AD_AA91:
    LDA $0602                   ; AA91
    CMP #$09                    ; AA94
    BCC B0AD_AA9B               ; AA96
    JMP B0AD_AB03               ; AA98
B0AD_AA9B:
    LDA $0A60,Y                 ; AA9B
    CMP $0601                   ; AA9E
    BCC B0AD_AAB0               ; AAA1
    LDA $0A60,Y                 ; AAA3
    SEC                         ; AAA6
    SBC $0601                   ; AAA7
    STA $0602                   ; AAAA
    JMP B0AD_AABA               ; AAAD
B0AD_AAB0:
    LDA $0601                   ; AAB0
    SEC                         ; AAB3
    SBC $0A60,Y                 ; AAB4
    STA $0602                   ; AAB7
B0AD_AABA:
    LDA $0602                   ; AABA
    CMP #$09                    ; AABD
    BCC B0AD_AAC4               ; AABF
    JMP B0AD_AB03               ; AAC1
B0AD_AAC4:
    LDA #$06                    ; AAC4
    STA $0866                   ; AAC6
    LDA #$00                    ; AAC9
    STA $060E                   ; AACB
    STA $0A20,Y                 ; AACE
    LDA #$10                    ; AAD1
    STA $05CD                   ; AAD3
    LDA $0868                   ; AAD6
    CMP #$01                    ; AAD9
    BCC B0AD_AAE3               ; AADB
    DEC $0868                   ; AADD
    JMP B0AD_AB01               ; AAE0
B0AD_AAE3:
    LDA $0867                   ; AAE3
    CMP #$01                    ; AAE6
    BCC B0AD_AB02               ; AAE8
    LDA #$00                    ; AAEA
    STA $0867                   ; AAEC
    STA $0868                   ; AAEF
    LDA #$20                    ; AAF2
    STA EVTXPosiL               ; AAF4
    LDA #$15                    ; AAF7
    STA $05CD                   ; AAF9
    LDA #$00                    ; AAFC
    STA $060E                   ; AAFE
B0AD_AB01:
    RTS                         ; AB01
B0AD_AB02:
    RTS                         ; AB02
B0AD_AB03:
    INC $0846                   ; AB03
    LDA $0846                   ; AB06
    CMP #$20                    ; AB09
    BCS B0AD_AB10               ; AB0B
    JMP B0AD_AA65               ; AB0D
B0AD_AB10:
    RTS                         ; AB10
    .byte $A9,$80,$8D,$6B,$08,$A9,$00,$8D,$6C,$08,$A9,$C0,$8D,$6D,$08,$AD
    .byte $01,$0D,$C9,$00,$F0,$0C,$C9,$01,$F0,$11,$C9,$02,$F0,$16,$C9,$03
    .byte $F0,$1B,$AD,$46,$DF,$8D,$9E,$08,$4C,$54,$AB,$AD,$47,$DF,$8D,$9E
    .byte $08,$4C,$54,$AB,$AD,$48,$DF,$8D,$9E,$08,$4C,$54,$AB,$AD,$49,$DF
    .byte $8D,$9E,$08,$A9,$00,$8D,$6E,$08,$A9,$FF,$8D,$7F,$08,$8D,$95,$08
    .byte $60,$AD,$6C,$08,$C9,$40,$B0,$06,$EE,$6C,$08,$4C,$B8,$AB,$AD,$82
    .byte $08,$C9,$FF,$D0,$0A,$AD,$6B,$08,$C9,$80,$D0,$03,$4C,$B8,$AB,$EE
    .byte $A1,$08,$AD,$A1,$08,$C9,$30,$90,$03,$20,$67,$B6,$AD,$6E,$08,$C9
    .byte $00,$F0,$03,$4C,$A9,$AB,$CE,$6B,$08,$AD,$6B,$08,$C9,$50,$B0,$05
    .byte $A9,$10,$8D,$6E,$08,$4C,$B8,$AB,$EE,$6B,$08,$AD,$6B,$08,$C9,$B1
    .byte $90,$05,$A9,$00,$8D,$6E,$08,$20,$BC,$AB,$60,$AD,$6B,$08,$18,$69
    .byte $18,$8D,$0B,$06,$AD,$6B,$08,$38,$E9,$18,$8D,$0A,$06,$AD,$6C,$08
    .byte $18,$69,$20,$8D,$0D,$06,$AD,$6C,$08,$38,$E9,$20,$8D,$0C,$06,$AD
    .byte $00,$06,$CD,$0B,$06,$B0,$17,$CD,$0A,$06,$90,$12,$AD,$01,$06,$CD
    .byte $0D,$06,$B0,$0A,$CD,$0C,$06,$90,$05,$A9,$20,$8D,$70,$08,$A9,$00
    .byte $8D,$02,$06,$AC,$02,$06,$B9,$00,$09,$C9,$00,$F0,$6C,$B9,$10,$09
    .byte $CD,$0B,$06,$B0,$64,$CD,$0A,$06,$90,$5F,$B9,$20,$09,$CD,$0D,$06
    .byte $B0,$57,$CD,$0C,$06,$90,$52,$B9,$10,$09,$8D,$80,$09,$A9,$4D,$8D
    .byte $90,$09,$A9,$07,$8D,$A0,$09,$A9,$00,$99,$00,$09,$A9,$13,$8D,$CD
    .byte $05,$CE,$6D,$08,$AD,$6D,$08,$C9,$01,$B0,$2E,$A9,$00,$8D,$6D,$08
    .byte $A9,$10,$8D,$CD,$05,$A9,$12,$8D,$CD,$05,$A9,$A0,$8D,$92,$08,$A9
    .byte $00,$8D,$02,$06,$AC,$02,$06,$A9,$00,$99,$20,$0A,$99,$20,$0D,$EE
    .byte $02,$06,$AD,$02,$06,$C9,$20,$90,$EE,$EE,$02,$06,$AD,$02,$06,$C9
    .byte $0F,$90,$80,$60,$AD,$81,$08,$C9,$10,$D0,$12,$A9,$FF,$8D,$82,$08
    .byte $AD,$6B,$08,$C9,$80,$D0,$06,$20,$A1,$AE,$4C,$FE,$AC,$AD,$6B,$08
    .byte $C9,$60,$D0,$03,$4C,$B9,$AC,$C9,$A0,$D0,$52,$A9,$FF,$8D,$7A,$08
    .byte $A9,$00,$8D,$02,$06,$4C,$C1,$AC,$A9,$00,$8D,$7A,$08,$8D,$02,$06
    .byte $EE,$80,$08,$EE,$81,$08,$AD,$80,$08,$C9,$06,$B0,$03,$4C,$FE,$AC
    .byte $AE,$02,$06,$AD,$6B,$08,$9D,$40,$0A,$A9,$4A,$9D,$60,$0A,$A9,$00
    .byte $9D,$80,$0A,$9D,$C0,$0A,$A9,$FF,$9D,$20,$0A,$EE,$02,$06,$AD,$02
    .byte $06,$C9,$0F,$90,$DB,$A9,$00,$8D,$80,$08,$8D,$A1,$08,$60,$A9,$00
    .byte $8D,$02,$06,$AE,$02,$06,$BD,$20,$0A,$C9,$FF,$F0,$03,$4C,$23,$AE
    .byte $AD,$7A,$08,$C9,$00,$D0,$0F,$BD,$1F,$DE,$8D,$7B,$08,$BD,$2F,$DE
    .byte $8D,$7D,$08,$4C,$33,$AD,$BD,$DF,$DD,$8D,$7B,$08,$BD,$EF,$DD,$8D
    .byte $7D,$08,$A9,$00,$8D,$7C,$08,$8D,$7E,$08,$18,$2E,$7B,$08,$2E,$7C
    .byte $08,$18,$2E,$7B,$08,$2E,$7C,$08,$18,$2E,$7B,$08,$2E,$7C,$08,$18
    .byte $2E,$7D,$08,$2E,$7E,$08,$18,$2E,$7D,$08,$2E,$7E,$08,$18,$2E,$7D
    .byte $08,$2E,$7E,$08,$AD,$7A,$08,$C9,$00,$D0,$0A,$BD,$3F,$DE,$C9,$FF
    .byte $F0,$26,$4C,$7D,$AD,$BD,$FF,$DD,$C9,$FF,$F0,$1C,$BD,$80,$0A,$18
    .byte $6D,$7B,$08,$9D,$80,$0A,$90,$03,$FE,$40,$0A,$BD,$40,$0A,$18,$6D
    .byte $7C,$08,$9D,$40,$0A,$4C,$B9,$AD,$BD,$80,$0A,$38,$ED,$7B,$08,$9D
    .byte $80,$0A,$B0,$03,$DE,$40,$0A,$BD,$40,$0A,$38,$ED,$7C,$08,$9D,$40
    .byte $0A,$AD,$7A,$08,$C9,$00,$D0,$0A,$BD,$4F,$DE,$C9,$FF,$F0,$26,$4C
    .byte $CA,$AD,$BD,$0F,$DE,$C9,$FF,$F0,$1C,$BD,$C0,$0A,$18,$6D,$7D,$08
    .byte $9D,$C0,$0A,$90,$03,$FE,$60,$0A,$BD,$60,$0A,$18,$6D,$7E,$08,$9D
    .byte $60,$0A,$4C,$FF,$AD,$BD,$C0,$0A,$38,$ED,$7D,$08,$9D,$C0,$0A,$B0
    .byte $03,$DE,$60,$0A,$BD,$60,$0A,$38,$ED,$7E,$08,$9D,$60,$0A,$BD,$40
    .byte $0A,$C9,$08,$90,$18,$BD,$40,$0A,$C9,$F8,$B0,$11,$BD,$60,$0A,$C9
    .byte $08,$90,$0A,$BD,$60,$0A,$C9,$F8,$B0,$03,$4C,$23,$AE,$A9,$00,$9D
    .byte $20,$0A,$EE,$02,$06,$AD,$02,$06,$C9,$0F,$B0,$03,$4C,$04,$AD,$60
    JSR JmpClrACTFun            ; AE31
    JSR EndFrame                ; AE34
    LDA #$0C                    ; AE37
    STA Addr8000Bank            ; AE39
    JSR MapRom8000              ; AE3B
    LDA #$00                    ; AE3E
    STA $00                     ; AE40
    LDA #$00                    ; AE42
    STA $01                     ; AE44
    LDA #$0C                    ; AE46
    STA $B3                     ; AE48
    JSR SetSpriteChrBanks       ; AE4A
    LDA #$49                    ; AE4D
    STA $04                     ; AE4F
    LDA #$8E                    ; AE51
    STA $05                     ; AE53
    JSR LoadPaletteBlocks       ; AE55
    LDA LDF4B                   ; AE58
    LDX #$80                    ; AE5B
    LDY #$68                    ; AE5D
    JSR DrawSpriteAt            ; AE5F
    LDA LDF4C                   ; AE62
    LDX #$80                    ; AE65
    LDY #$78                    ; AE67
    JSR DrawSpriteAt            ; AE69
    JSR EndFrame                ; AE6C
B0AD_AE6F:
    JSR JmpBiosKeyFun           ; AE6F
    LDA PadPressed              ; AE72
    AND #$80                    ; AE74
    BNE B0AD_AE7E               ; AE76
    JSR EndFrame                ; AE78
    JMP B0AD_AE6F               ; AE7B
B0AD_AE7E:
    LDA #$00                    ; AE7E
    STA $0D00                   ; AE80
    STA $0D01                   ; AE83
    STA $0D02                   ; AE86
    STA $0D03                   ; AE89
    STA $0D04                   ; AE8C
    STA $0D05                   ; AE8F
    STA $0D06                   ; AE92
    STA $0D07                   ; AE95
    STA $0D08                   ; AE98
    JSR BlackOutAndEndFrame     ; AE9B
    JMP RunGame                 ; AE9E
    .incbin "baserom.bin", $15AEA1, $0644   ; never accessed in recorded play
B0AD_B4E5:
    LDA $0610,X                 ; B4E5
    CMP #$87                    ; B4E8
    BCC B0AD_B4F3               ; B4EA
    CMP #$89                    ; B4EC
    BCS B0AD_B4F3               ; B4EE
    JMP B0AD_B4F6               ; B4F0
B0AD_B4F3:
    JMP B0AD_B5AD               ; B4F3
B0AD_B4F6:
    STX $0845                   ; B4F6
    LDA #$00                    ; B4F9
    STA $0602                   ; B4FB
B0AD_B4FE:
    LDX $0602                   ; B4FE
    LDA #$00                    ; B501
    STA $0A80,X                 ; B503
    STA EVTPROBank,X            ; B506
    STA $0AC0,X                 ; B509
    STA $0AE0,X                 ; B50C
    INC $0602                   ; B50F
    LDA $0602                   ; B512
    CMP #$20                    ; B515
    BCC B0AD_B4FE               ; B517
    LDX $0845                   ; B519
    LDA #$00                    ; B51C
    STA $088E                   ; B51E
B0AD_B521:
    LDA #$00                    ; B521
    STA $0602                   ; B523
B0AD_B526:
    LDY $0602                   ; B526
    LDA $0A20,Y                 ; B529
    CMP #$00                    ; B52C
    BNE B0AD_B5A7               ; B52E
    LDA $0610,X                 ; B530
    STA $0A40,Y                 ; B533
    LDA $0630,X                 ; B536
    STA $0A60,Y                 ; B539
    LDA #$FF                    ; B53C
    STA $0A20,Y                 ; B53E
    STX $0845                   ; B541
    LDX $088E                   ; B544
    LDA LDF22,X                 ; B547
    STA $0CE0,Y                 ; B54A
    LDA LDF34,X                 ; B54D
    STA $08E0,Y                 ; B550
    LDA LDEFE,X                 ; B553
    STA $0A80,Y                 ; B556
    LDA LDF10,X                 ; B559
    STA $0AC0,Y                 ; B55C
    STY $0846                   ; B55F
    LDX $0846                   ; B562
    CLC                         ; B565
    ROL $0A80,X                 ; B566
    ROL EVTPROBank,X            ; B569
    CLC                         ; B56C
    ROL $0A80,X                 ; B56D
    ROL EVTPROBank,X            ; B570
    CLC                         ; B573
    ROL $0A80,X                 ; B574
    ROL EVTPROBank,X            ; B577
    CLC                         ; B57A
    ROL $0AC0,X                 ; B57B
    ROL $0AE0,X                 ; B57E
    CLC                         ; B581
    ROL $0AC0,X                 ; B582
    ROL $0AE0,X                 ; B585
    CLC                         ; B588
    ROL $0AC0,X                 ; B589
    ROL $0AE0,X                 ; B58C
    LDX $0845                   ; B58F
    LDA #$20                    ; B592
    STA $0BC0,Y                 ; B594
    INC $088E                   ; B597
    INC $0602                   ; B59A
    LDA $088E                   ; B59D
    CMP #$12                    ; B5A0
    BCS B0AD_B5AD               ; B5A2
    JMP B0AD_B521               ; B5A4
B0AD_B5A7:
    INC $0602                   ; B5A7
    JMP B0AD_B526               ; B5AA
B0AD_B5AD:
    LDX $0845                   ; B5AD
    JMP B0AD_A884               ; B5B0
B0AD_B5B3:
    LDA $0CE0,Y                 ; B5B3
    CMP #$FF                    ; B5B6
    BEQ B0AD_B5DC               ; B5B8
    LDA $0A80,Y                 ; B5BA
    CLC                         ; B5BD
    ADC $0CA0,Y                 ; B5BE
    STA $0CA0,Y                 ; B5C1
    BCC B0AD_B5CF               ; B5C4
    LDA $0A40,Y                 ; B5C6
    CLC                         ; B5C9
    ADC #$01                    ; B5CA
    STA $0A40,Y                 ; B5CC
B0AD_B5CF:
    LDA $0A40,Y                 ; B5CF
    CLC                         ; B5D2
    ADC EVTPROBank,Y            ; B5D3
    STA $0A40,Y                 ; B5D6
    JMP B0AD_B5FB               ; B5D9
B0AD_B5DC:
    LDA $0CA0,Y                 ; B5DC
    SEC                         ; B5DF
    SBC $0A80,Y                 ; B5E0
    STA $0CA0,Y                 ; B5E3
    BCS B0AD_B5F1               ; B5E6
    LDA $0A40,Y                 ; B5E8
    SEC                         ; B5EB
    SBC #$01                    ; B5EC
    STA $0A40,Y                 ; B5EE
B0AD_B5F1:
    LDA $0A40,Y                 ; B5F1
    SEC                         ; B5F4
    SBC EVTPROBank,Y            ; B5F5
    STA $0A40,Y                 ; B5F8
B0AD_B5FB:
    LDA $08E0,Y                 ; B5FB
    CMP #$FF                    ; B5FE
    BEQ B0AD_B624               ; B600
    LDA $0AC0,Y                 ; B602
    CLC                         ; B605
    ADC $0CC0,Y                 ; B606
    STA $0CC0,Y                 ; B609
    BCC B0AD_B617               ; B60C
    LDA $0A60,Y                 ; B60E
    CLC                         ; B611
    ADC #$01                    ; B612
    STA $0A60,Y                 ; B614
B0AD_B617:
    LDA $0A60,Y                 ; B617
    CLC                         ; B61A
    ADC $0AE0,Y                 ; B61B
    STA $0A60,Y                 ; B61E
    JMP B0AD_B643               ; B621
B0AD_B624:
    LDA $0CC0,Y                 ; B624
    SEC                         ; B627
    SBC $0AC0,Y                 ; B628
    STA $0CC0,Y                 ; B62B
    BCS B0AD_B639               ; B62E
    LDA $0A60,Y                 ; B630
    SEC                         ; B633
    SBC #$01                    ; B634
    STA $0A60,Y                 ; B636
B0AD_B639:
    LDA $0A60,Y                 ; B639
    SEC                         ; B63C
    SBC $0AE0,Y                 ; B63D
    STA $0A60,Y                 ; B640
B0AD_B643:
    LDA $0A60,Y                 ; B643
    CMP #$F8                    ; B646
    BCS B0AD_B65C               ; B648
    CMP #$08                    ; B64A
    BCC B0AD_B65C               ; B64C
    LDA $0A40,Y                 ; B64E
    CMP #$F8                    ; B651
    BCS B0AD_B65C               ; B653
    CMP #$08                    ; B655
    BCC B0AD_B65C               ; B657
    JMP B0AD_B664               ; B659
B0AD_B65C:
    LDA #$00                    ; B65C
    STA $0A20,Y                 ; B65E
    STA $0BC0,Y                 ; B661
B0AD_B664:
    JMP B0AD_AA37               ; B664
    .incbin "baserom.bin", $15B667, $0999   ; never accessed in recorded play
