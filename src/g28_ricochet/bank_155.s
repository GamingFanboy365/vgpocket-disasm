; Ricochet -- bank $155, file $2AA000-$2ABFFF, CPU $A000-$BFFF
; code 5116 bytes, CPU data 22, graphics 0, untouched 3473
.segment "BANK_155"

    .byte $05
FindHitBrick:
; looks at the cells beside the ball's cell ($063E +/- 1, 16 pixels) in EVTType: brick type into $0601, VRAM address $0606, hit-side flags; then SetBallDirectionFromHit
    LDA $063E                   ; A001
    STA $06A0                   ; A004
    LDA $064D                   ; A007
    STA $06A1                   ; A00A
    STA $0675                   ; A00D
    LDA $064E                   ; A010
    STA $06A2                   ; A013
    STA $0676                   ; A016
    LDA $0606                   ; A019
    STA $069E                   ; A01C
    LDA $0607                   ; A01F
    STA $069F                   ; A022
    LDA $06A1                   ; A025
    STA $063A                   ; A028
    LDA $06A2                   ; A02B
    STA $063B                   ; A02E
    LDA $5003                   ; A031
    LDA $063E                   ; A034
    CMP #$F8                    ; A037
    BEQ B155_A045               ; A039
    LDA $063E                   ; A03B
    CMP #$F8                    ; A03E
    BCC B155_A045               ; A040
    JMP B155_A0CA               ; A042
B155_A045:
    INC $063E                   ; A045
    LDY $063E                   ; A048
    LDA EVTType,Y               ; A04B
    CMP #$00                    ; A04E
    BNE B155_A055               ; A050
    JMP B155_A0CA               ; A052
B155_A055:
    LDA $064D                   ; A055
    CLC                         ; A058
    ADC #$10                    ; A059
    STA $064D                   ; A05B
    STA $0675                   ; A05E
    STA $063A                   ; A061
    LDA $064E                   ; A064
    STA $063B                   ; A067
    JSR SetBoxFrom063A          ; A06A
    LDA $0636                   ; A06D
    SEC                         ; A070
    SBC $061A                   ; A071
    STA $06D9                   ; A074
    LDA $06D9                   ; A077
    CMP $0626                   ; A07A
    BEQ B155_A08A               ; A07D
    LDA $06D9                   ; A07F
    CMP $0626                   ; A082
    BCC B155_A08A               ; A085
    JMP B155_A0CA               ; A087
B155_A08A:
    LDA $063E                   ; A08A
    STA $064F                   ; A08D
    LDY $063E                   ; A090
    LDA EVTType,Y               ; A093
    STA $0601                   ; A096
    LDA #$02                    ; A099
    STA $060A                   ; A09B
    LDA #$00                    ; A09E
    STA $060B                   ; A0A0
    LDA $0606                   ; A0A3
    CLC                         ; A0A6
    ADC $060A                   ; A0A7
    STA $0606                   ; A0AA
    LDA $0607                   ; A0AD
    ADC $060B                   ; A0B0
    STA $0607                   ; A0B3
    LDA $069C                   ; A0B6
    CMP #$01                    ; A0B9
    BEQ B155_A0C7               ; A0BB
    LDA #$01                    ; A0BD
    STA $0641                   ; A0BF
    LDA #$01                    ; A0C2
    STA $0643                   ; A0C4
B155_A0C7:
    JMP FindHitBrickEnd         ; A0C7
B155_A0CA:
    LDA $06A0                   ; A0CA
    STA $063E                   ; A0CD
    LDA $069E                   ; A0D0
    STA $0606                   ; A0D3
    LDA $069F                   ; A0D6
    STA $0607                   ; A0D9
    LDA $06A1                   ; A0DC
    STA $064D                   ; A0DF
    STA $0675                   ; A0E2
    STA $063A                   ; A0E5
    LDA $06A2                   ; A0E8
    STA $064E                   ; A0EB
    STA $0676                   ; A0EE
    STA $063B                   ; A0F1
    LDA $063E                   ; A0F4
    CMP #$08                    ; A0F7
    BCS B155_A0FE               ; A0F9
    JMP B155_A186               ; A0FB
B155_A0FE:
    DEC $063E                   ; A0FE
    LDY $063E                   ; A101
    LDA EVTType,Y               ; A104
    CMP #$00                    ; A107
    BNE B155_A10E               ; A109
    JMP B155_A186               ; A10B
B155_A10E:
    LDA $064D                   ; A10E
    SEC                         ; A111
    SBC #$10                    ; A112
    STA $064D                   ; A114
    STA $0675                   ; A117
    STA $063A                   ; A11A
    LDA $064E                   ; A11D
    STA $063B                   ; A120
    STA $0676                   ; A123
    JSR SetBoxFrom063A          ; A126
    LDA $061A                   ; A129
    SEC                         ; A12C
    SBC $0637                   ; A12D
    STA $06D9                   ; A130
    LDA $06D9                   ; A133
    CMP $0626                   ; A136
    BEQ B155_A146               ; A139
    LDA $06D9                   ; A13B
    CMP $0626                   ; A13E
    BCC B155_A146               ; A141
    JMP B155_A186               ; A143
B155_A146:
    LDA $063E                   ; A146
    STA $064F                   ; A149
    LDY $063E                   ; A14C
    LDA EVTType,Y               ; A14F
    STA $0601                   ; A152
    LDA #$02                    ; A155
    STA $060A                   ; A157
    LDA #$00                    ; A15A
    STA $060B                   ; A15C
    LDA $0606                   ; A15F
    SEC                         ; A162
    SBC $060A                   ; A163
    STA $0606                   ; A166
    LDA $0607                   ; A169
    SBC $060B                   ; A16C
    STA $0607                   ; A16F
    LDA $069C                   ; A172
    CMP #$01                    ; A175
    BEQ B155_A183               ; A177
    LDA #$01                    ; A179
    STA $0642                   ; A17B
    LDA #$01                    ; A17E
    STA $0643                   ; A180
B155_A183:
    JMP FindHitBrickEnd         ; A183
B155_A186:
    LDA $06A0                   ; A186
    STA $063E                   ; A189
    LDA $069E                   ; A18C
    STA $0606                   ; A18F
    LDA $069F                   ; A192
    STA $0607                   ; A195
    LDA $06A1                   ; A198
    STA $064D                   ; A19B
    STA $0675                   ; A19E
    STA $063A                   ; A1A1
    LDA $06A2                   ; A1A4
    STA $064E                   ; A1A7
    STA $0676                   ; A1AA
    STA $063B                   ; A1AD
    LDA $063E                   ; A1B0
    AND #$F0                    ; A1B3
    CMP #$10                    ; A1B5
    BCS B155_A1BC               ; A1B7
    JMP B155_A24A               ; A1B9
B155_A1BC:
    LDA $063E                   ; A1BC
    SEC                         ; A1BF
    SBC #$10                    ; A1C0
    STA $063E                   ; A1C2
    LDY $063E                   ; A1C5
    LDA EVTType,Y               ; A1C8
    CMP #$00                    ; A1CB
    BNE B155_A1D2               ; A1CD
    JMP B155_A24A               ; A1CF
B155_A1D2:
    LDA $064E                   ; A1D2
    SEC                         ; A1D5
    SBC #$08                    ; A1D6
    STA $064E                   ; A1D8
    STA $0676                   ; A1DB
    STA $063B                   ; A1DE
    LDA $064D                   ; A1E1
    STA $063A                   ; A1E4
    STA $0675                   ; A1E7
    JSR SetBoxFrom063A          ; A1EA
    LDA $061B                   ; A1ED
    SEC                         ; A1F0
    SBC $0639                   ; A1F1
    STA $06D9                   ; A1F4
    LDA $06D9                   ; A1F7
    CMP $0626                   ; A1FA
    BEQ B155_A20A               ; A1FD
    LDA $06D9                   ; A1FF
    CMP $0626                   ; A202
    BCC B155_A20A               ; A205
    JMP B155_A24A               ; A207
B155_A20A:
    LDA $063E                   ; A20A
    STA $064F                   ; A20D
    LDY $063E                   ; A210
    LDA EVTType,Y               ; A213
    STA $0601                   ; A216
    LDA #$20                    ; A219
    STA $060A                   ; A21B
    LDA #$00                    ; A21E
    STA $060B                   ; A220
    LDA $0606                   ; A223
    SEC                         ; A226
    SBC $060A                   ; A227
    STA $0606                   ; A22A
    LDA $0607                   ; A22D
    SBC $060B                   ; A230
    STA $0607                   ; A233
    LDA $069C                   ; A236
    CMP #$01                    ; A239
    BEQ B155_A247               ; A23B
    LDA #$01                    ; A23D
    STA $0640                   ; A23F
    LDA #$01                    ; A242
    STA $0643                   ; A244
B155_A247:
    JMP FindHitBrickEnd         ; A247
B155_A24A:
    LDA $06A0                   ; A24A
    STA $063E                   ; A24D
    LDA $069E                   ; A250
    STA $0606                   ; A253
    LDA $069F                   ; A256
    STA $0607                   ; A259
    LDA $06A1                   ; A25C
    STA $064D                   ; A25F
    STA $0675                   ; A262
    STA $063A                   ; A265
    LDA $06A2                   ; A268
    STA $064E                   ; A26B
    STA $0676                   ; A26E
    STA $063B                   ; A271
    LDA $063E                   ; A274
    AND #$F0                    ; A277
    CMP #$A0                    ; A279
    BEQ B155_A289               ; A27B
    LDA $063E                   ; A27D
    AND #$F0                    ; A280
    CMP #$A0                    ; A282
    BCC B155_A289               ; A284
    JMP B155_A314               ; A286
B155_A289:
    LDA $063E                   ; A289
    CLC                         ; A28C
    ADC #$10                    ; A28D
    STA $063E                   ; A28F
    LDY $063E                   ; A292
    LDA EVTType,Y               ; A295
    CMP #$00                    ; A298
    BNE B155_A29F               ; A29A
    JMP B155_A314               ; A29C
B155_A29F:
    LDA $064E                   ; A29F
    CLC                         ; A2A2
    ADC #$08                    ; A2A3
    STA $064E                   ; A2A5
    STA $0676                   ; A2A8
    STA $063B                   ; A2AB
    LDA $064D                   ; A2AE
    STA $063A                   ; A2B1
    JSR SetBoxFrom063A          ; A2B4
    LDA $0638                   ; A2B7
    SEC                         ; A2BA
    SBC $061B                   ; A2BB
    STA $06D9                   ; A2BE
    LDA $06D9                   ; A2C1
    CMP $0626                   ; A2C4
    BEQ B155_A2D4               ; A2C7
    LDA $06D9                   ; A2C9
    CMP $0626                   ; A2CC
    BCC B155_A2D4               ; A2CF
    JMP B155_A314               ; A2D1
B155_A2D4:
    LDA $063E                   ; A2D4
    STA $064F                   ; A2D7
    LDY $063E                   ; A2DA
    LDA EVTType,Y               ; A2DD
    STA $0601                   ; A2E0
    LDA #$20                    ; A2E3
    STA $060A                   ; A2E5
    LDA #$00                    ; A2E8
    STA $060B                   ; A2EA
    LDA $0606                   ; A2ED
    CLC                         ; A2F0
    ADC $060A                   ; A2F1
    STA $0606                   ; A2F4
    LDA $0607                   ; A2F7
    ADC $060B                   ; A2FA
    STA $0607                   ; A2FD
    LDA $069C                   ; A300
    CMP #$01                    ; A303
    BEQ B155_A311               ; A305
    LDA #$01                    ; A307
    STA $063F                   ; A309
    LDA #$01                    ; A30C
    STA $0643                   ; A30E
B155_A311:
    JMP FindHitBrickEnd         ; A311
B155_A314:
    LDA $06A0                   ; A314
    STA $063E                   ; A317
    LDA $069E                   ; A31A
    STA $0606                   ; A31D
    LDA $069F                   ; A320
    STA $0607                   ; A323
    LDA $06A1                   ; A326
    STA $064D                   ; A329
    STA $0675                   ; A32C
    STA $063A                   ; A32F
    LDA $06A2                   ; A332
    STA $064E                   ; A335
    STA $0676                   ; A338
    STA $063B                   ; A33B
    LDA $063E                   ; A33E
    AND #$F0                    ; A341
    CMP #$00                    ; A343
    BCS B155_A34A               ; A345
    JMP B155_A41B               ; A347
B155_A34A:
    LDA $063E                   ; A34A
    CMP #$08                    ; A34D
    BCS B155_A354               ; A34F
    JMP B155_A41B               ; A351
B155_A354:
    LDA $063E                   ; A354
    SEC                         ; A357
    SBC #$11                    ; A358
    STA $063E                   ; A35A
    LDY $063E                   ; A35D
    LDA EVTType,Y               ; A360
    CMP #$00                    ; A363
    BNE B155_A36A               ; A365
    JMP B155_A41B               ; A367
B155_A36A:
    LDA $064E                   ; A36A
    SEC                         ; A36D
    SBC #$08                    ; A36E
    STA $064E                   ; A370
    STA $0676                   ; A373
    STA $063B                   ; A376
    LDA $064D                   ; A379
    SEC                         ; A37C
    SBC #$10                    ; A37D
    STA $064D                   ; A37F
    STA $0675                   ; A382
    STA $063A                   ; A385
    JSR SetBoxFrom063A          ; A388
    LDA $061B                   ; A38B
    SEC                         ; A38E
    SBC $0639                   ; A38F
    STA $06D9                   ; A392
    LDA $061A                   ; A395
    SEC                         ; A398
    SBC $0637                   ; A399
    CLC                         ; A39C
    ADC $06D9                   ; A39D
    STA $06D9                   ; A3A0
    LDA $06D9                   ; A3A3
    CMP $0626                   ; A3A6
    BEQ B155_A3B6               ; A3A9
    LDA $06D9                   ; A3AB
    CMP $0626                   ; A3AE
    BCC B155_A3B6               ; A3B1
    JMP B155_A41B               ; A3B3
B155_A3B6:
    LDA $063E                   ; A3B6
    STA $064F                   ; A3B9
    LDY $063E                   ; A3BC
    LDA EVTType,Y               ; A3BF
    STA $0601                   ; A3C2
    LDA #$22                    ; A3C5
    STA $060A                   ; A3C7
    LDA #$00                    ; A3CA
    STA $060B                   ; A3CC
    LDA $0606                   ; A3CF
    SEC                         ; A3D2
    SBC $060A                   ; A3D3
    STA $0606                   ; A3D6
    LDA $0607                   ; A3D9
    SBC $060B                   ; A3DC
    STA $0607                   ; A3DF
    LDA $069C                   ; A3E2
    CMP #$01                    ; A3E5
    BEQ B155_A418               ; A3E7
    LDA $061E                   ; A3E9
    CMP #$02                    ; A3EC
    BNE B155_A3F8               ; A3EE
    LDA #$01                    ; A3F0
    STA $0642                   ; A3F2
    JMP B155_A413               ; A3F5
B155_A3F8:
    LDA $061E                   ; A3F8
    CMP #$01                    ; A3FB
    BNE B155_A407               ; A3FD
    LDA #$01                    ; A3FF
    STA $0642                   ; A401
    JMP B155_A413               ; A404
B155_A407:
    LDA $061E                   ; A407
    CMP #$00                    ; A40A
    BNE B155_A418               ; A40C
    LDA #$01                    ; A40E
    STA $0640                   ; A410
B155_A413:
    LDA #$01                    ; A413
    STA $0643                   ; A415
B155_A418:
    JMP FindHitBrickEnd         ; A418
B155_A41B:
    LDA $06A0                   ; A41B
    STA $063E                   ; A41E
    LDA $069E                   ; A421
    STA $0606                   ; A424
    LDA $069F                   ; A427
    STA $0607                   ; A42A
    LDA $06A1                   ; A42D
    STA $064D                   ; A430
    STA $0675                   ; A433
    STA $063A                   ; A436
    LDA $06A2                   ; A439
    STA $064E                   ; A43C
    STA $0676                   ; A43F
    STA $063B                   ; A442
    LDA $063E                   ; A445
    AND #$F0                    ; A448
    CMP #$00                    ; A44A
    BCS B155_A451               ; A44C
    JMP B155_A52C               ; A44E
B155_A451:
    LDA $063E                   ; A451
    CMP #$F8                    ; A454
    BEQ B155_A462               ; A456
    LDA $063E                   ; A458
    CMP #$F8                    ; A45B
    BCC B155_A462               ; A45D
    JMP B155_A52C               ; A45F
B155_A462:
    LDA $0500                   ; A462
    LDA $063E                   ; A465
    SEC                         ; A468
    SBC #$0F                    ; A469
    STA $063E                   ; A46B
    LDY $063E                   ; A46E
    LDA EVTType,Y               ; A471
    CMP #$00                    ; A474
    BNE B155_A47B               ; A476
    JMP B155_A52C               ; A478
B155_A47B:
    LDA $064E                   ; A47B
    SEC                         ; A47E
    SBC #$08                    ; A47F
    STA $064E                   ; A481
    STA $0676                   ; A484
    STA $063B                   ; A487
    LDA $064D                   ; A48A
    CLC                         ; A48D
    ADC #$10                    ; A48E
    STA $064D                   ; A490
    STA $0675                   ; A493
    STA $063A                   ; A496
    JSR SetBoxFrom063A          ; A499
    LDA $061B                   ; A49C
    SEC                         ; A49F
    SBC $0639                   ; A4A0
    STA $06D9                   ; A4A3
    LDA $0636                   ; A4A6
    SEC                         ; A4A9
    SBC $061A                   ; A4AA
    CLC                         ; A4AD
    ADC $06D9                   ; A4AE
    STA $06D9                   ; A4B1
    LDA $06D9                   ; A4B4
    CMP $0626                   ; A4B7
    BEQ B155_A4C7               ; A4BA
    LDA $06D9                   ; A4BC
    CMP $0626                   ; A4BF
    BCC B155_A4C7               ; A4C2
    JMP B155_A52C               ; A4C4
B155_A4C7:
    LDA $063E                   ; A4C7
    STA $064F                   ; A4CA
    LDY $063E                   ; A4CD
    LDA EVTType,Y               ; A4D0
    STA $0601                   ; A4D3
    LDA #$1E                    ; A4D6
    STA $060A                   ; A4D8
    LDA #$00                    ; A4DB
    STA $060B                   ; A4DD
    LDA $0606                   ; A4E0
    SEC                         ; A4E3
    SBC $060A                   ; A4E4
    STA $0606                   ; A4E7
    LDA $0607                   ; A4EA
    SBC $060B                   ; A4ED
    STA $0607                   ; A4F0
    LDA $069C                   ; A4F3
    CMP #$01                    ; A4F6
    BEQ B155_A529               ; A4F8
    LDA $061E                   ; A4FA
    CMP #$01                    ; A4FD
    BNE B155_A509               ; A4FF
    LDA #$01                    ; A501
    STA $0640                   ; A503
    JMP B155_A524               ; A506
B155_A509:
    LDA $061E                   ; A509
    CMP #$03                    ; A50C
    BNE B155_A518               ; A50E
    LDA #$01                    ; A510
    STA $0641                   ; A512
    JMP B155_A524               ; A515
B155_A518:
    LDA $061E                   ; A518
    CMP #$00                    ; A51B
    BNE B155_A529               ; A51D
    LDA #$01                    ; A51F
    STA $0641                   ; A521
B155_A524:
    LDA #$01                    ; A524
    STA $0643                   ; A526
B155_A529:
    JMP FindHitBrickEnd         ; A529
B155_A52C:
    LDA $06A0                   ; A52C
    STA $063E                   ; A52F
    LDA $069E                   ; A532
    STA $0606                   ; A535
    LDA $069F                   ; A538
    STA $0607                   ; A53B
    LDA $06A1                   ; A53E
    STA $064D                   ; A541
    STA $0675                   ; A544
    STA $063A                   ; A547
    LDA $06A2                   ; A54A
    STA $064E                   ; A54D
    STA $0676                   ; A550
    STA $063B                   ; A553
    LDA $063E                   ; A556
    CMP #$00                    ; A559
    BCS B155_A560               ; A55B
    JMP B155_A63C               ; A55D
B155_A560:
    LDA $063E                   ; A560
    AND #$F0                    ; A563
    CMP #$A0                    ; A565
    BEQ B155_A575               ; A567
    LDA $063E                   ; A569
    AND #$F0                    ; A56C
    CMP #$A0                    ; A56E
    BCC B155_A575               ; A570
    JMP B155_A63C               ; A572
B155_A575:
    LDA $063E                   ; A575
    CLC                         ; A578
    ADC #$0F                    ; A579
    STA $063E                   ; A57B
    LDY $063E                   ; A57E
    LDA EVTType,Y               ; A581
    CMP #$00                    ; A584
    BNE B155_A58B               ; A586
    JMP B155_A63C               ; A588
B155_A58B:
    LDA $064E                   ; A58B
    CLC                         ; A58E
    ADC #$08                    ; A58F
    STA $064E                   ; A591
    STA $0676                   ; A594
    STA $063B                   ; A597
    LDA $064D                   ; A59A
    SEC                         ; A59D
    SBC #$10                    ; A59E
    STA $064D                   ; A5A0
    STA $0675                   ; A5A3
    STA $063A                   ; A5A6
    JSR SetBoxFrom063A          ; A5A9
    LDA $0638                   ; A5AC
    SEC                         ; A5AF
    SBC $061B                   ; A5B0
    STA $06D9                   ; A5B3
    LDA $061A                   ; A5B6
    SEC                         ; A5B9
    SBC $0637                   ; A5BA
    CLC                         ; A5BD
    ADC $06D9                   ; A5BE
    STA $06D9                   ; A5C1
    LDA $06D9                   ; A5C4
    CMP $0626                   ; A5C7
    BEQ B155_A5D7               ; A5CA
    LDA $06D9                   ; A5CC
    CMP $0626                   ; A5CF
    BCC B155_A5D7               ; A5D2
    JMP B155_A63C               ; A5D4
B155_A5D7:
    LDA $063E                   ; A5D7
    STA $064F                   ; A5DA
    LDY $063E                   ; A5DD
    LDA EVTType,Y               ; A5E0
    STA $0601                   ; A5E3
    LDA #$1E                    ; A5E6
    STA $060A                   ; A5E8
    LDA #$00                    ; A5EB
    STA $060B                   ; A5ED
    LDA $0606                   ; A5F0
    CLC                         ; A5F3
    ADC $060A                   ; A5F4
    STA $0606                   ; A5F7
    LDA $0607                   ; A5FA
    ADC $060B                   ; A5FD
    STA $0607                   ; A600
    LDA $069C                   ; A603
    CMP #$01                    ; A606
    BEQ B155_A639               ; A608
    LDA $061E                   ; A60A
    CMP #$03                    ; A60D
    BNE B155_A619               ; A60F
    LDA #$01                    ; A611
    STA $063F                   ; A613
    JMP B155_A634               ; A616
B155_A619:
    LDA $061E                   ; A619
    CMP #$02                    ; A61C
    BNE B155_A628               ; A61E
    LDA #$01                    ; A620
    STA $063F                   ; A622
    JMP B155_A634               ; A625
B155_A628:
    LDA $061E                   ; A628
    CMP #$01                    ; A62B
    BNE B155_A639               ; A62D
    LDA #$01                    ; A62F
    STA $0642                   ; A631
B155_A634:
    LDA #$01                    ; A634
    STA $0643                   ; A636
B155_A639:
    JMP FindHitBrickEnd         ; A639
B155_A63C:
    LDA $06A0                   ; A63C
    STA $063E                   ; A63F
    LDA $069E                   ; A642
    STA $0606                   ; A645
    LDA $069F                   ; A648
    STA $0607                   ; A64B
    LDA $06A1                   ; A64E
    STA $064D                   ; A651
    STA $0675                   ; A654
    STA $063A                   ; A657
    LDA $06A2                   ; A65A
    STA $064E                   ; A65D
    STA $0676                   ; A660
    STA $063B                   ; A663
    LDA $063E                   ; A666
    CMP #$F8                    ; A669
    BEQ B155_A677               ; A66B
    LDA $063E                   ; A66D
    CMP #$F8                    ; A670
    BCC B155_A677               ; A672
    JMP FindHitBrickEnd         ; A674
B155_A677:
    LDA $063E                   ; A677
    AND #$F0                    ; A67A
    CMP #$A0                    ; A67C
    BEQ B155_A68C               ; A67E
    LDA $063E                   ; A680
    AND #$F0                    ; A683
    CMP #$A0                    ; A685
    BCC B155_A68C               ; A687
    JMP FindHitBrickEnd         ; A689
B155_A68C:
    LDA $063E                   ; A68C
    CLC                         ; A68F
    ADC #$11                    ; A690
    STA $063E                   ; A692
    LDY $063E                   ; A695
    LDA EVTType,Y               ; A698
    CMP #$00                    ; A69B
    BNE B155_A6A2               ; A69D
    JMP FindHitBrickEnd         ; A69F
B155_A6A2:
    LDA $064E                   ; A6A2
    CLC                         ; A6A5
    ADC #$08                    ; A6A6
    STA $064E                   ; A6A8
    STA $0676                   ; A6AB
    STA $063B                   ; A6AE
    LDA $064D                   ; A6B1
    CLC                         ; A6B4
    ADC #$10                    ; A6B5
    STA $064D                   ; A6B7
    STA $0675                   ; A6BA
    STA $063A                   ; A6BD
    JSR SetBoxFrom063A          ; A6C0
    LDA $0638                   ; A6C3
    SEC                         ; A6C6
    SBC $061B                   ; A6C7
    STA $06D9                   ; A6CA
    LDA $0636                   ; A6CD
    SEC                         ; A6D0
    SBC $061A                   ; A6D1
    CLC                         ; A6D4
    ADC $06D9                   ; A6D5
    STA $06D9                   ; A6D8
    LDA $06D9                   ; A6DB
    CMP $0626                   ; A6DE
    BEQ B155_A6EE               ; A6E1
    LDA $06D9                   ; A6E3
    CMP $0626                   ; A6E6
    BCC B155_A6EE               ; A6E9
    JMP FindHitBrickEnd         ; A6EB
B155_A6EE:
    LDA $063E                   ; A6EE
    STA $064F                   ; A6F1
    LDY $063E                   ; A6F4
    LDA EVTType,Y               ; A6F7
    STA $0601                   ; A6FA
    LDA #$22                    ; A6FD
    STA $060A                   ; A6FF
    LDA #$00                    ; A702
    STA $060B                   ; A704
    LDA $0606                   ; A707
    CLC                         ; A70A
    ADC $060A                   ; A70B
    STA $0606                   ; A70E
    LDA $0607                   ; A711
    ADC $060B                   ; A714
    STA $0607                   ; A717
    LDA $069C                   ; A71A
    CMP #$01                    ; A71D
    BEQ FindHitBrickEnd         ; A71F
    LDA $061E                   ; A721
    CMP #$02                    ; A724
    BNE B155_A730               ; A726
    LDA #$01                    ; A728
    STA $063F                   ; A72A
    JMP B155_A74B               ; A72D
B155_A730:
    LDA $061E                   ; A730
    CMP #$03                    ; A733
    BNE B155_A73F               ; A735
    LDA #$01                    ; A737
    STA $0641                   ; A739
    JMP B155_A74B               ; A73C
B155_A73F:
    LDA $061E                   ; A73F
    CMP #$00                    ; A742
    BNE FindHitBrickEnd         ; A744
    LDA #$01                    ; A746
    STA $0641                   ; A748
B155_A74B:
    LDA #$01                    ; A74B
    STA $0643                   ; A74D
    JMP FindHitBrickEnd         ; A750
FindHitBrickEnd:
; the tail of FindHitBrick that every side test jumps to (JMPs from $A0C7, $A183, $A247, $A311, $A418): SetBallDirectionFromHit, RTS
    JSR SetBallDirectionFromHit ; A753
    RTS                         ; A756
MoveBall:
; by direction $061E moves ball X/Y $061A/$061B one pixel at a time with fractions $06DA/$06DC (speeds $06DE/$06E0), $061C steps per frame, CheckBallSideWalls and CheckBallHitsBrick each step
    LDA $061E                   ; A757
    CMP #$00                    ; A75A
    BEQ B155_A761               ; A75C
    JMP B155_A7D6               ; A75E
B155_A761:
    LDA $06DA                   ; A761
    CLC                         ; A764
    ADC $06DE                   ; A765
    STA $06DA                   ; A768
    LDA $061A                   ; A76B
    ADC #$01                    ; A76E
    STA $061A                   ; A770
    LDA #$00                    ; A773
    STA $061F                   ; A775
    INC $063C                   ; A778
    LDA $06DC                   ; A77B
    SEC                         ; A77E
    SBC $06E0                   ; A77F
    STA $06DC                   ; A782
    LDA $061B                   ; A785
    SBC #$01                    ; A788
    STA $061B                   ; A78A
    LDA #$01                    ; A78D
    STA $0620                   ; A78F
    INC $063D                   ; A792
    LDA #$00                    ; A795
    STA $0641                   ; A797
    STA $0642                   ; A79A
    STA $063F                   ; A79D
    STA $0640                   ; A7A0
    LDA #$C1                    ; A7A3
    STA $0606                   ; A7A5
    LDA #$00                    ; A7A8
    STA $0607                   ; A7AA
    LDA #$00                    ; A7AD
    STA $0645                   ; A7AF
    STA $0646                   ; A7B2
    STA $0647                   ; A7B5
    STA $0648                   ; A7B8
    JSR CheckBallSideWalls      ; A7BB
    JSR CheckBallHitsBrick      ; A7BE
    LDA $0643                   ; A7C1
    CMP #$01                    ; A7C4
    BEQ B155_A7D3               ; A7C6
    LDA $063C                   ; A7C8
    CMP $061C                   ; A7CB
    BEQ B155_A7D3               ; A7CE
    JMP B155_A761               ; A7D0
B155_A7D3:
    JMP B155_A92F               ; A7D3
B155_A7D6:
    LDA $061E                   ; A7D6
    CMP #$01                    ; A7D9
    BEQ B155_A7E0               ; A7DB
    JMP B155_A848               ; A7DD
B155_A7E0:
    LDA $06DA                   ; A7E0
    SEC                         ; A7E3
    SBC $06DE                   ; A7E4
    STA $06DA                   ; A7E7
    LDA $061A                   ; A7EA
    SBC #$01                    ; A7ED
    STA $061A                   ; A7EF
    LDA #$01                    ; A7F2
    STA $061F                   ; A7F4
    INC $063C                   ; A7F7
    LDA $06DC                   ; A7FA
    SEC                         ; A7FD
    SBC $06E0                   ; A7FE
    STA $06DC                   ; A801
    LDA $061B                   ; A804
    SBC #$01                    ; A807
    STA $061B                   ; A809
    LDA #$01                    ; A80C
    STA $0620                   ; A80E
    LDA #$00                    ; A811
    STA $0641                   ; A813
    STA $0642                   ; A816
    STA $063F                   ; A819
    STA $0640                   ; A81C
    LDA #$00                    ; A81F
    STA $0645                   ; A821
    STA $0646                   ; A824
    STA $0647                   ; A827
    STA $0648                   ; A82A
    JSR CheckBallSideWalls      ; A82D
    JSR CheckBallHitsBrick      ; A830
    LDA $0643                   ; A833
    CMP #$01                    ; A836
    BEQ B155_A845               ; A838
    LDA $063C                   ; A83A
    CMP $061C                   ; A83D
    BEQ B155_A845               ; A840
    JMP B155_A7E0               ; A842
B155_A845:
    JMP B155_A92F               ; A845
B155_A848:
    LDA $061E                   ; A848
    CMP #$02                    ; A84B
    BEQ B155_A852               ; A84D
    JMP B155_A8C0               ; A84F
B155_A852:
    LDA $5004                   ; A852
    LDA $06DA                   ; A855
    SEC                         ; A858
    SBC $06DE                   ; A859
    STA $06DA                   ; A85C
    LDA $061A                   ; A85F
    SBC #$01                    ; A862
    STA $061A                   ; A864
    LDA #$01                    ; A867
    STA $061F                   ; A869
    INC $063C                   ; A86C
    LDA $5005                   ; A86F
    LDA $06DC                   ; A872
    CLC                         ; A875
    ADC $06E0                   ; A876
    STA $06DC                   ; A879
    LDA $061B                   ; A87C
    ADC #$01                    ; A87F
    STA $061B                   ; A881
    LDA #$00                    ; A884
    STA $0620                   ; A886
    LDA #$00                    ; A889
    STA $0641                   ; A88B
    STA $0642                   ; A88E
    STA $063F                   ; A891
    STA $0640                   ; A894
    LDA #$00                    ; A897
    STA $0645                   ; A899
    STA $0646                   ; A89C
    STA $0647                   ; A89F
    STA $0648                   ; A8A2
    JSR CheckBallSideWalls      ; A8A5
    JSR CheckBallHitsBrick      ; A8A8
    LDA $0643                   ; A8AB
    CMP #$01                    ; A8AE
    BEQ B155_A8BD               ; A8B0
    LDA $063C                   ; A8B2
    CMP $061C                   ; A8B5
    BEQ B155_A8BD               ; A8B8
    JMP B155_A852               ; A8BA
B155_A8BD:
    JMP B155_A92F               ; A8BD
B155_A8C0:
    LDA $061E                   ; A8C0
    CMP #$03                    ; A8C3
    BEQ B155_A8CA               ; A8C5
    JMP B155_A92F               ; A8C7
B155_A8CA:
    LDA $06DA                   ; A8CA
    CLC                         ; A8CD
    ADC $06DE                   ; A8CE
    STA $06DA                   ; A8D1
    LDA $061A                   ; A8D4
    ADC #$01                    ; A8D7
    STA $061A                   ; A8D9
    LDA #$00                    ; A8DC
    STA $061F                   ; A8DE
    INC $063C                   ; A8E1
    LDA $06DC                   ; A8E4
    CLC                         ; A8E7
    ADC $06E0                   ; A8E8
    STA $06DC                   ; A8EB
    LDA $061B                   ; A8EE
    ADC #$01                    ; A8F1
    STA $061B                   ; A8F3
    LDA #$00                    ; A8F6
    STA $0620                   ; A8F8
    LDA #$00                    ; A8FB
    STA $0641                   ; A8FD
    STA $0642                   ; A900
    STA $063F                   ; A903
    STA $0640                   ; A906
    LDA #$00                    ; A909
    STA $0645                   ; A90B
    STA $0646                   ; A90E
    STA $0647                   ; A911
    STA $0648                   ; A914
    JSR CheckBallSideWalls      ; A917
    JSR CheckBallHitsBrick      ; A91A
    LDA $0643                   ; A91D
    CMP #$01                    ; A920
    BEQ B155_A92F               ; A922
    LDA $063C                   ; A924
    CMP $061C                   ; A927
    BEQ B155_A92F               ; A92A
    JMP B155_A8CA               ; A92C
B155_A92F:
    LDA #$00                    ; A92F
    STA $063C                   ; A931
    STA $063D                   ; A934
    STA $0643                   ; A937
    RTS                         ; A93A
RevealBlockRows:
; copies the queued block ($0602 source, $0606 target, step $0604) one row per frame until $06B3, counting rows in $06B9
    LDA #$00                    ; A93B
    STA $06B9                   ; A93D
    LDA $06BB                   ; A940
    STA $06BA                   ; A943
B155_A946:
    JSR QueueBlockVarsBoth      ; A946
    JSR EndFrame                ; A949
    LDA $0602                   ; A94C
    CMP $06B3                   ; A94F
    BCS B155_A977               ; A952
    LDA $0602                   ; A954
    CLC                         ; A957
    ADC $0604                   ; A958
    STA $0602                   ; A95B
    LDA $0606                   ; A95E
    CLC                         ; A961
    ADC $0604                   ; A962
    STA $0606                   ; A965
    LDA $06B9                   ; A968
    CLC                         ; A96B
    ADC #$01                    ; A96C
    STA $06B9                   ; A96E
    JSR EndFrame                ; A971
    JMP B155_A946               ; A974
B155_A977:
    LDA $06BA                   ; A977
    SEC                         ; A97A
    SBC #$01                    ; A97B
    STA $06BA                   ; A97D
    LDA $06BA                   ; A980
    CMP #$00                    ; A983
    BEQ B155_A9D8               ; A985
    LDA $06B3                   ; A987
    CLC                         ; A98A
    ADC $06B7                   ; A98B
    STA $06B3                   ; A98E
B155_A991:
    DEC $06B9                   ; A991
    LDA $0602                   ; A994
    SEC                         ; A997
    SBC $0604                   ; A998
    STA $0602                   ; A99B
    LDA $0606                   ; A99E
    SEC                         ; A9A1
    SBC $0604                   ; A9A2
    STA $0606                   ; A9A5
    LDA $06B9                   ; A9A8
    CMP #$00                    ; A9AB
    BNE B155_A991               ; A9AD
    LDA $0602                   ; A9AF
    CLC                         ; A9B2
    ADC $06B7                   ; A9B3
    STA $0602                   ; A9B6
    LDA $0603                   ; A9B9
    ADC $06B8                   ; A9BC
    STA $0603                   ; A9BF
    LDA $0606                   ; A9C2
    CLC                         ; A9C5
    ADC $06B7                   ; A9C6
    STA $0606                   ; A9C9
    LDA $0607                   ; A9CC
    ADC $06B8                   ; A9CF
    STA $0607                   ; A9D2
    JMP B155_A946               ; A9D5
B155_A9D8:
    LDA #$C1                    ; A9D8
    STA $0606                   ; A9DA
    LDA #$00                    ; A9DD
    STA $0607                   ; A9DF
    LDA #$02                    ; A9E2
    STA $0604                   ; A9E4
    LDA #$01                    ; A9E7
    STA $0605                   ; A9E9
    RTS                         ; A9EC
QueueBlockVarsBoth:
; QueueScreenBlock and QueueScreenBlock_2 with $0602 source, $0606 target, $0604/$0605 size
    LDA $0602                   ; A9ED
    STA $04                     ; A9F0
    LDA $0603                   ; A9F2
    STA $05                     ; A9F5
    LDA $0606                   ; A9F7
    STA $02                     ; A9FA
    LDA $0607                   ; A9FC
    STA $03                     ; A9FF
    LDA $0604                   ; AA01
    STA $06                     ; AA04
    LDA $0605                   ; AA06
    STA $07                     ; AA09
    JSR QueueScreenBlock        ; AA0B
    LDA $0602                   ; AA0E
    STA $04                     ; AA11
    LDA $0603                   ; AA13
    STA $05                     ; AA16
    LDA $0606                   ; AA18
    STA $02                     ; AA1B
    LDA $0607                   ; AA1D
    STA $03                     ; AA20
    LDA $0604                   ; AA22
    STA $06                     ; AA25
    LDA $0605                   ; AA27
    STA $07                     ; AA2A
    JSR QueueScreenBlock_2      ; AA2C
    RTS                         ; AA2F
DrawGameOverWord:
; RevealBlockRows: 6 x 2 tile steps from screen offset $0480 to $0188 (18 tiles)
    LDA #$80                    ; AA30
    STA $0602                   ; AA32
    LDA #$04                    ; AA35
    STA $0603                   ; AA37
    LDA #$88                    ; AA3A
    STA $0606                   ; AA3C
    LDA #$01                    ; AA3F
    STA $0607                   ; AA41
    LDA #$06                    ; AA44
    STA $0604                   ; AA46
    LDA #$02                    ; AA49
    STA $0605                   ; AA4B
    LDA #$8C                    ; AA4E
    STA $06B3                   ; AA50
    LDA #$40                    ; AA53
    STA $06B7                   ; AA55
    LDA #$00                    ; AA58
    STA $06B8                   ; AA5A
    LDA #$01                    ; AA5D
    STA $06BA                   ; AA5F
    STA $06BB                   ; AA62
    JSR RevealBlockRows         ; AA65
    RTS                         ; AA68
EraseGameOverWord:
; RevealBlockRows of screen offset $0188 onto itself, 6 x 2 tile steps
    LDA #$88                    ; AA69
    STA $0602                   ; AA6B
    LDA #$01                    ; AA6E
    STA $0603                   ; AA70
    LDA #$88                    ; AA73
    STA $0606                   ; AA75
    LDA #$01                    ; AA78
    STA $0607                   ; AA7A
    LDA #$06                    ; AA7D
    STA $0604                   ; AA7F
    LDA #$02                    ; AA82
    STA $0605                   ; AA84
    LDA #$94                    ; AA87
    STA $06B3                   ; AA89
    LDA #$40                    ; AA8C
    STA $06B7                   ; AA8E
    LDA #$00                    ; AA91
    STA $06B8                   ; AA93
    LDA #$01                    ; AA96
    STA $06BA                   ; AA98
    STA $06BB                   ; AA9B
    JSR RevealBlockRows         ; AA9E
    RTS                         ; AAA1
DrawLostWord:
; RevealBlockRows: 4 x 2 tile steps from screen offset $0400 to $018C (8 tiles)
    LDA #$00                    ; AAA2
    STA $0602                   ; AAA4
    LDA #$04                    ; AAA7
    STA $0603                   ; AAA9
    LDA #$8C                    ; AAAC
    STA $0606                   ; AAAE
    LDA #$01                    ; AAB1
    STA $0607                   ; AAB3
    LDA #$04                    ; AAB6
    STA $0604                   ; AAB8
    LDA #$02                    ; AABB
    STA $0605                   ; AABD
    LDA $0602                   ; AAC0
    CLC                         ; AAC3
    ADC $0604                   ; AAC4
    STA $06B3                   ; AAC7
    LDA #$40                    ; AACA
    STA $06B7                   ; AACC
    LDA #$00                    ; AACF
    STA $06B8                   ; AAD1
    LDA #$01                    ; AAD4
    STA $06BA                   ; AAD6
    STA $06BB                   ; AAD9
    JSR RevealBlockRows         ; AADC
    RTS                         ; AADF
EraseLostWord:
; RevealBlockRows of screen offset $018C onto itself, 4 x 2 tile steps
    LDA #$8C                    ; AAE0
    STA $0602                   ; AAE2
    LDA #$01                    ; AAE5
    STA $0603                   ; AAE7
    LDA #$8C                    ; AAEA
    STA $0606                   ; AAEC
    LDA #$01                    ; AAEF
    STA $0607                   ; AAF1
    LDA #$04                    ; AAF4
    STA $0604                   ; AAF6
    LDA #$02                    ; AAF9
    STA $0605                   ; AAFB
    LDA $0602                   ; AAFE
    CLC                         ; AB01
    ADC $0604                   ; AB02
    STA $06B3                   ; AB05
    LDA #$40                    ; AB08
    STA $06B7                   ; AB0A
    LDA #$00                    ; AB0D
    STA $06B8                   ; AB0F
    LDA #$01                    ; AB12
    STA $06BA                   ; AB14
    STA $06BB                   ; AB17
    JSR RevealBlockRows         ; AB1A
    RTS                         ; AB1D
DrawPassWord:
; RevealBlockRows: 4 x 2 tile steps from screen offset $0440 to $018C; the level-cleared text routine at $ABC4 runs it 24 times
    LDA #$40                    ; AB1E
    STA $0602                   ; AB20
    LDA #$04                    ; AB23
    STA $0603                   ; AB25
    LDA #$8C                    ; AB28
    STA $0606                   ; AB2A
    LDA #$01                    ; AB2D
    STA $0607                   ; AB2F
    LDA #$04                    ; AB32
    STA $0604                   ; AB34
    LDA #$02                    ; AB37
    STA $0605                   ; AB39
    LDA $0602                   ; AB3C
    CLC                         ; AB3F
    ADC $0604                   ; AB40
    STA $06B3                   ; AB43
    LDA #$40                    ; AB46
    STA $06B7                   ; AB48
    LDA #$00                    ; AB4B
    STA $06B8                   ; AB4D
    LDA #$01                    ; AB50
    STA $06BA                   ; AB52
    STA $06BB                   ; AB55
    JSR RevealBlockRows         ; AB58
    RTS                         ; AB5B
ErasePassWord:
; RevealBlockRows of screen offset $018C onto itself, 4 x 2 tile steps (same code as EraseLostWord); run 12 times by $ABC4
    LDA #$8C                    ; AB5C
    STA $0602                   ; AB5E
    LDA #$01                    ; AB61
    STA $0603                   ; AB63
    LDA #$8C                    ; AB66
    STA $0606                   ; AB68
    LDA #$01                    ; AB6B
    STA $0607                   ; AB6D
    LDA #$04                    ; AB70
    STA $0604                   ; AB72
    LDA #$02                    ; AB75
    STA $0605                   ; AB77
    LDA $0602                   ; AB7A
    CLC                         ; AB7D
    ADC $0604                   ; AB7E
    STA $06B3                   ; AB81
    LDA #$40                    ; AB84
    STA $06B7                   ; AB86
    LDA #$00                    ; AB89
    STA $06B8                   ; AB8B
    LDA #$01                    ; AB8E
    STA $06BA                   ; AB90
    STA $06BB                   ; AB93
    JSR RevealBlockRows         ; AB96
    RTS                         ; AB99
ShowGameOverText:
; DrawGameOverWord $06BC (24) times, then EraseGameOverWord $06BD (12) times
    JSR DrawGameOverWord        ; AB9A
    DEC $06BC                   ; AB9D
    LDA $06BC                   ; ABA0
    CMP #$00                    ; ABA3
    BNE ShowGameOverText        ; ABA5
    LDA #$18                    ; ABA7
    STA $06BC                   ; ABA9
B155_ABAC:
    JSR EraseGameOverWord       ; ABAC
    DEC $06BD                   ; ABAF
    LDA $06BD                   ; ABB2
    CMP #$00                    ; ABB5
    BNE B155_ABAC               ; ABB7
    LDA #$0C                    ; ABB9
    STA $06BD                   ; ABBB
    LDA #$00                    ; ABBE
    STA $06C9                   ; ABC0
    RTS                         ; ABC3
ShowPassText:
; level cleared (RunLevelClearText): DrawPassWord $06BC (24) times, then ErasePassWord $06BD (12) times; resets both counts and $06C9
    JSR DrawPassWord            ; ABC4
    DEC $06BC                   ; ABC7
    LDA $06BC                   ; ABCA
    CMP #$00                    ; ABCD
    BNE ShowPassText            ; ABCF
    LDA #$18                    ; ABD1
    STA $06BC                   ; ABD3
B155_ABD6:
    JSR ErasePassWord           ; ABD6
    DEC $06BD                   ; ABD9
    LDA $06BD                   ; ABDC
    CMP #$00                    ; ABDF
    BNE B155_ABD6               ; ABE1
    LDA #$0C                    ; ABE3
    STA $06BD                   ; ABE5
    LDA #$00                    ; ABE8
    STA $06C9                   ; ABEA
    RTS                         ; ABED
ShowLostText:
; DrawLostWord 24 times, then EraseLostWord 12 times
    JSR DrawLostWord            ; ABEE
    DEC $06BC                   ; ABF1
    LDA $06BC                   ; ABF4
    CMP #$00                    ; ABF7
    BNE ShowLostText            ; ABF9
    LDA #$18                    ; ABFB
    STA $06BC                   ; ABFD
B155_AC00:
    JSR EraseLostWord           ; AC00
    DEC $06BD                   ; AC03
    LDA $06BD                   ; AC06
    CMP #$00                    ; AC09
    BNE B155_AC00               ; AC0B
    LDA #$0C                    ; AC0D
    STA $06BD                   ; AC0F
    LDA #$00                    ; AC12
    STA $06C9                   ; AC14
    RTS                         ; AC17
ShowVictoryText:
; game complete (RunGameCompleteText, level 10): DrawVictoryWord 24 times, then EraseVictoryWord 12 times
    JSR DrawVictoryWord         ; AC18
    DEC $06BC                   ; AC1B
    LDA $06BC                   ; AC1E
    CMP #$00                    ; AC21
    BNE ShowVictoryText         ; AC23
    LDA #$18                    ; AC25
    STA $06BC                   ; AC27
B155_AC2A:
    JSR EraseVictoryWord        ; AC2A
    DEC $06BD                   ; AC2D
    LDA $06BD                   ; AC30
    CMP #$00                    ; AC33
    BNE B155_AC2A               ; AC35
    LDA #$0C                    ; AC37
    STA $06BD                   ; AC39
    LDA #$00                    ; AC3C
    STA $06C9                   ; AC3E
    RTS                         ; AC41
DrawLevelWord:
; RevealBlockRows: 4 x 2 tile steps from screen offset $0500 to $018A
    LDA #$00                    ; AC42
    STA $0602                   ; AC44
    LDA #$05                    ; AC47
    STA $0603                   ; AC49
    LDA #$8A                    ; AC4C
    STA $0606                   ; AC4E
    LDA #$01                    ; AC51
    STA $0607                   ; AC53
    LDA #$04                    ; AC56
    STA $0604                   ; AC58
    LDA #$02                    ; AC5B
    STA $0605                   ; AC5D
    LDA #$04                    ; AC60
    STA $06B3                   ; AC62
    LDA #$40                    ; AC65
    STA $06B7                   ; AC67
    LDA #$00                    ; AC6A
    STA $06B8                   ; AC6C
    LDA #$01                    ; AC6F
    STA $06BA                   ; AC71
    STA $06BB                   ; AC74
    JSR RevealBlockRows         ; AC77
    RTS                         ; AC7A
EraseLevelWord:
; RevealBlockRows of screen offset $018A onto itself
    LDA #$8A                    ; AC7B
    STA $0602                   ; AC7D
    LDA #$01                    ; AC80
    STA $0603                   ; AC82
    LDA #$8A                    ; AC85
    STA $0606                   ; AC87
    LDA #$01                    ; AC8A
    STA $0607                   ; AC8C
    LDA #$04                    ; AC8F
    STA $0604                   ; AC91
    LDA #$02                    ; AC94
    STA $0605                   ; AC96
    LDA $0602                   ; AC99
    CLC                         ; AC9C
    ADC $0604                   ; AC9D
    STA $06B3                   ; ACA0
    LDA #$40                    ; ACA3
    STA $06B7                   ; ACA5
    LDA #$00                    ; ACA8
    STA $06B8                   ; ACAA
    LDA #$01                    ; ACAD
    STA $06BA                   ; ACAF
    STA $06BB                   ; ACB2
    JSR RevealBlockRows         ; ACB5
    RTS                         ; ACB8
ShowLevelText:
; DrawLevelWord and DrawLevelDigits 24 times, then EraseLevelWord and EraseLevelDigits 12 times
    JSR DrawLevelWord           ; ACB9
    JSR DrawLevelDigits         ; ACBC
    DEC $06BC                   ; ACBF
    LDA $06BC                   ; ACC2
    CMP #$00                    ; ACC5
    BNE ShowLevelText           ; ACC7
    LDA #$18                    ; ACC9
    STA $06BC                   ; ACCB
B155_ACCE:
    JSR EraseLevelWord          ; ACCE
    JSR EraseLevelDigits        ; ACD1
    DEC $06BD                   ; ACD4
    LDA $06BD                   ; ACD7
    CMP #$00                    ; ACDA
    BNE B155_ACCE               ; ACDC
    LDA #$0C                    ; ACDE
    STA $06BD                   ; ACE0
    LDA #$00                    ; ACE3
    STA $06C9                   ; ACE5
    RTS                         ; ACE8
DrawLevelDigits:
; level $06C5 split into tens $06C0 and ones $06BF; each a 2 x 2 tile block from screen offset $0508 + 2n to $0194 (ones) / $0192 (tens)
    LDA #$00                    ; ACE9
    STA $06C1                   ; ACEB
    LDA $06C5                   ; ACEE
    STA $06BF                   ; ACF1
    LDA #$00                    ; ACF4
    STA $06C0                   ; ACF6
    LDA #$08                    ; ACF9
    STA $0602                   ; ACFB
B155_ACFE:
    LDA $06BF                   ; ACFE
    CMP #$0A                    ; AD01
    BCC B155_AD1D               ; AD03
    LDA $06BF                   ; AD05
    SEC                         ; AD08
    SBC #$0A                    ; AD09
    STA $06BF                   ; AD0B
    LDA $06C0                   ; AD0E
    CLC                         ; AD11
    ADC #$01                    ; AD12
    STA $06C0                   ; AD14
    DEC $06C1                   ; AD17
    JMP B155_ACFE               ; AD1A
B155_AD1D:
    LDA $06BF                   ; AD1D
    STA $06C2                   ; AD20
    LDA $06C2                   ; AD23
    CMP #$00                    ; AD26
    BEQ B155_AD3D               ; AD28
B155_AD2A:
    LDA $0602                   ; AD2A
    CLC                         ; AD2D
    ADC #$02                    ; AD2E
    STA $0602                   ; AD30
    DEC $06C2                   ; AD33
    LDA $06C2                   ; AD36
    CMP #$00                    ; AD39
    BNE B155_AD2A               ; AD3B
B155_AD3D:
    LDA #$05                    ; AD3D
    STA $0603                   ; AD3F
    LDA #$94                    ; AD42
    STA $0606                   ; AD44
    LDA #$01                    ; AD47
    STA $0607                   ; AD49
    LDA #$02                    ; AD4C
    STA $0604                   ; AD4E
    LDA #$02                    ; AD51
    STA $0605                   ; AD53
    LDA $0602                   ; AD56
    STA $06B3                   ; AD59
    LDA #$40                    ; AD5C
    STA $06B7                   ; AD5E
    LDA #$00                    ; AD61
    STA $06B8                   ; AD63
    LDA #$01                    ; AD66
    STA $06BA                   ; AD68
    STA $06BB                   ; AD6B
    JSR RevealBlockRows         ; AD6E
    LDA #$08                    ; AD71
    STA $0602                   ; AD73
    LDA $06C0                   ; AD76
    STA $06C2                   ; AD79
    LDA $06C2                   ; AD7C
    CMP #$00                    ; AD7F
    BEQ B155_ADCA               ; AD81
B155_AD83:
    LDA $0602                   ; AD83
    CLC                         ; AD86
    ADC #$02                    ; AD87
    STA $0602                   ; AD89
    DEC $06C2                   ; AD8C
    LDA $06C2                   ; AD8F
    CMP #$00                    ; AD92
    BNE B155_AD83               ; AD94
    LDA #$05                    ; AD96
    STA $0603                   ; AD98
    LDA #$92                    ; AD9B
    STA $0606                   ; AD9D
    LDA #$01                    ; ADA0
    STA $0607                   ; ADA2
    LDA #$02                    ; ADA5
    STA $0604                   ; ADA7
    LDA #$02                    ; ADAA
    STA $0605                   ; ADAC
    LDA $0602                   ; ADAF
    STA $06B3                   ; ADB2
    LDA #$40                    ; ADB5
    STA $06B7                   ; ADB7
    LDA #$00                    ; ADBA
    STA $06B8                   ; ADBC
    LDA #$01                    ; ADBF
    STA $06BA                   ; ADC1
    STA $06BB                   ; ADC4
    JSR RevealBlockRows         ; ADC7
B155_ADCA:
    RTS                         ; ADCA
EraseLevelDigits:
; RevealBlockRows of screen offsets $0192 and $0194 onto themselves
    LDA #$92                    ; ADCB
    STA $0602                   ; ADCD
    LDA #$01                    ; ADD0
    STA $0603                   ; ADD2
    LDA #$92                    ; ADD5
    STA $0606                   ; ADD7
    LDA #$01                    ; ADDA
    STA $0607                   ; ADDC
    LDA #$02                    ; ADDF
    STA $0604                   ; ADE1
    LDA #$02                    ; ADE4
    STA $0605                   ; ADE6
    LDA $0602                   ; ADE9
    STA $06B3                   ; ADEC
    LDA #$40                    ; ADEF
    STA $06B7                   ; ADF1
    LDA #$00                    ; ADF4
    STA $06B8                   ; ADF6
    LDA #$01                    ; ADF9
    STA $06BA                   ; ADFB
    STA $06BB                   ; ADFE
    JSR RevealBlockRows         ; AE01
    LDA #$94                    ; AE04
    STA $0602                   ; AE06
    LDA #$01                    ; AE09
    STA $0603                   ; AE0B
    LDA #$94                    ; AE0E
    STA $0606                   ; AE10
    LDA #$01                    ; AE13
    STA $0607                   ; AE15
    LDA #$02                    ; AE18
    STA $0604                   ; AE1A
    LDA #$02                    ; AE1D
    STA $0605                   ; AE1F
    LDA $0602                   ; AE22
    STA $06B3                   ; AE25
    LDA #$40                    ; AE28
    STA $06B7                   ; AE2A
    LDA #$00                    ; AE2D
    STA $06B8                   ; AE2F
    LDA #$01                    ; AE32
    STA $06BA                   ; AE34
    STA $06BB                   ; AE37
    JSR RevealBlockRows         ; AE3A
    RTS                         ; AE3D
DrawVictoryWord:
; RevealBlockRows: 6 x 2 tile steps from screen offset $04C0 to $018A; the game-complete text routine at $AC18 runs it 24 times
    LDA #$C0                    ; AE3E
    STA $0602                   ; AE40
    LDA #$04                    ; AE43
    STA $0603                   ; AE45
    LDA #$8A                    ; AE48
    STA $0606                   ; AE4A
    LDA #$01                    ; AE4D
    STA $0607                   ; AE4F
    LDA #$06                    ; AE52
    STA $0604                   ; AE54
    LDA #$02                    ; AE57
    STA $0605                   ; AE59
    LDA #$C6                    ; AE5C
    STA $06B3                   ; AE5E
    LDA #$40                    ; AE61
    STA $06B7                   ; AE63
    LDA #$00                    ; AE66
    STA $06B8                   ; AE68
    LDA #$01                    ; AE6B
    STA $06BA                   ; AE6D
    STA $06BB                   ; AE70
    JSR RevealBlockRows         ; AE73
    RTS                         ; AE76
EraseVictoryWord:
; RevealBlockRows of screen offset $018A onto itself, 6 x 2 tile steps; run 12 times by $AC18
    LDA #$8A                    ; AE77
    STA $0602                   ; AE79
    LDA #$01                    ; AE7C
    STA $0603                   ; AE7E
    LDA #$8A                    ; AE81
    STA $0606                   ; AE83
    LDA #$01                    ; AE86
    STA $0607                   ; AE88
    LDA #$06                    ; AE8B
    STA $0604                   ; AE8D
    LDA #$02                    ; AE90
    STA $0605                   ; AE92
    LDA #$90                    ; AE95
    STA $06B3                   ; AE97
    LDA #$40                    ; AE9A
    STA $06B7                   ; AE9C
    LDA #$00                    ; AE9F
    STA $06B8                   ; AEA1
    LDA #$01                    ; AEA4
    STA $06BA                   ; AEA6
    STA $06BB                   ; AEA9
    JSR RevealBlockRows         ; AEAC
    RTS                         ; AEAF
ApplyItem:
; caught item: 16-entry jump table by item kind $069A; every handler ends by clearing the item flag $0694
    LDA $069A                   ; AEB0
    JSR JumpTableA              ; AEB3
    .word ItemNextLevel         ; AEB6
    .word ItemStrongBall        ; AEB8
    .word ItemLoseBall          ; AEBA
    .word ItemExtraBall         ; AEBC
    .word ItemWidenPaddle       ; AEBE
    .word ItemLoseBall2         ; AEC0
    .word ItemShrinkPaddle      ; AEC2
    .word ItemFastBall          ; AEC4
    .word ItemLoseLife          ; AEC6
    .word ItemSlowBall          ; AEC8
    .word ItemExtraBall2        ; AECA
    .word ItemStrongBall2       ; AECC
    .word ItemLoseBall3         ; AECE
    .word ItemExtraBall3        ; AED0
    .word ItemWidenPaddle2      ; AED2
    .word ItemLoseBall4         ; AED4
ItemNextLevel:
; item 0: below level 9, level $0600 + 1, $06C5 + 1, $06B2 = 1 and $06D8 = 1 (level ends as cleared)
    LDA $0600                   ; AED6
    CMP #$09                    ; AED9
    BCS B155_AEFA               ; AEDB
    INC $06C5                   ; AEDD
    INC $0600                   ; AEE0
    LDA #$01                    ; AEE3
    STA $06B2                   ; AEE5
    LDA #$01                    ; AEE8
    STA $06D8                   ; AEEA
    JMP B155_AEFA               ; AEED
    .byte $A9,$01,$8D,$EE,$06,$A9,$01,$8D,$D8,$06
B155_AEFA:
    JMP B155_B032               ; AEFA
ItemStrongBall:
; item 1: ball kind $0699 = 2 (brick handlers then break any brick), $069C = 1
    LDA #$02                    ; AEFD
    STA $0699                   ; AEFF
    LDA #$01                    ; AF02
    STA $069C                   ; AF04
    STA $06AF                   ; AF07
    JMP B155_B032               ; AF0A
ItemLoseBall:
; item 2: balls left $069B - 1 if not 0, redraw flag $06A5
    LDA $069B                   ; AF0D
    CMP #$00                    ; AF10
    BEQ B155_AF1C               ; AF12
    DEC $069B                   ; AF14
    LDA #$01                    ; AF17
    STA $06A5                   ; AF19
B155_AF1C:
    JMP B155_B032               ; AF1C
ItemExtraBall:
; item 3: balls left $069B + 1, redraw flag $06A5
    INC $069B                   ; AF1F
    LDA #$01                    ; AF22
    STA $06A5                   ; AF24
    JMP B155_B032               ; AF27
ItemWidenPaddle:
; item 4: paddle size $0610 + 1 (up to 4), half-width $0615 + 4, zone width $06CC + 1
    LDA $0610                   ; AF2A
    CMP #$04                    ; AF2D
    BEQ B155_AF40               ; AF2F
    INC $0610                   ; AF31
    INC $06CC                   ; AF34
    LDA $0615                   ; AF37
    CLC                         ; AF3A
    ADC #$04                    ; AF3B
    STA $0615                   ; AF3D
B155_AF40:
    JMP B155_B032               ; AF40
ItemLoseBall2:
; item 5: same as item 2
    LDA $069B                   ; AF43
    CMP #$00                    ; AF46
    BEQ B155_AF52               ; AF48
    DEC $069B                   ; AF4A
    LDA #$01                    ; AF4D
    STA $06A5                   ; AF4F
B155_AF52:
    JMP B155_B032               ; AF52
ItemShrinkPaddle:
; item 6: paddle size $0610 - 1 (down to 0), half-width $0615 - 4, zone width $06CC - 1
    LDA $0610                   ; AF55
    CMP #$00                    ; AF58
    BEQ B155_AF6B               ; AF5A
    DEC $0610                   ; AF5C
    DEC $06CC                   ; AF5F
    LDA $0615                   ; AF62
    SEC                         ; AF65
    SBC #$04                    ; AF66
    STA $0615                   ; AF68
B155_AF6B:
    JMP B155_B032               ; AF6B
ItemFastBall:
; item 7: ball steps per frame $061C = 2, speed fractions $06DE/$06E0/$06E2/$06E3 = $80, $06E4/$06E5 = $60
    LDA #$02                    ; AF6E
    STA $061C                   ; AF70
    LDA #$80                    ; AF73
    STA $06DE                   ; AF75
    STA $06E2                   ; AF78
    LDA #$80                    ; AF7B
    STA $06E0                   ; AF7D
    STA $06E3                   ; AF80
    LDA #$60                    ; AF83
    STA $06E4                   ; AF85
    STA $06E5                   ; AF88
    JMP B155_B032               ; AF8B
ItemLoseLife:
; item 8: if balls are left, $069B - 1 and the level ends as a lost ball ($06EF = 1, $06D8 = 1)
    LDA #$01                    ; AF8E
    STA $0627                   ; AF90
    LDA $069B                   ; AF93
    CMP #$00                    ; AF96
    BEQ B155_AFAC               ; AF98
    DEC $069B                   ; AF9A
    LDA #$01                    ; AF9D
    STA $06EF                   ; AF9F
    LDA #$01                    ; AFA2
    STA $06D8                   ; AFA4
    LDA #$00                    ; AFA7
    STA $06AF                   ; AFA9
B155_AFAC:
    JMP B155_B032               ; AFAC
ItemSlowBall:
; item 9: $061C = 1 step per frame, speed fractions $14/$1E, $06E4/$06E5 = $10
    LDA #$01                    ; AFAF
    STA $061C                   ; AFB1
    LDA #$14                    ; AFB4
    STA $06DE                   ; AFB6
    STA $06E2                   ; AFB9
    LDA #$1E                    ; AFBC
    STA $06E0                   ; AFBE
    STA $06E3                   ; AFC1
    LDA #$10                    ; AFC4
    STA $06E4                   ; AFC6
    STA $06E5                   ; AFC9
    JMP B155_B032               ; AFCC
ItemExtraBall2:
; item 10: same as item 3
    INC $069B                   ; AFCF
    LDA #$01                    ; AFD2
    STA $06A5                   ; AFD4
    JMP B155_B032               ; AFD7
ItemStrongBall2:
; item 11: same as item 1
    LDA #$02                    ; AFDA
    STA $0699                   ; AFDC
    LDA #$01                    ; AFDF
    STA $069C                   ; AFE1
    STA $06AF                   ; AFE4
    JMP B155_B032               ; AFE7
ItemLoseBall3:
; item 12: same as item 2
    LDA $069B                   ; AFEA
    CMP #$00                    ; AFED
    BEQ B155_AFF9               ; AFEF
    DEC $069B                   ; AFF1
    LDA #$01                    ; AFF4
    STA $06A5                   ; AFF6
B155_AFF9:
    JMP B155_B032               ; AFF9
ItemExtraBall3:
; item 13: same as item 3
    INC $069B                   ; AFFC
    LDA #$01                    ; AFFF
    STA $06A5                   ; B001
    JMP B155_B032               ; B004
ItemWidenPaddle2:
; item 14: as item 4, but the final store of $0615 was never executed in the recorded runs
    LDA $0610                   ; B007
    CMP #$04                    ; B00A
    BEQ B155_B01D               ; B00C
    INC $0610                   ; B00E
    INC $06CC                   ; B011
    LDA $0615                   ; B014
    CLC                         ; B017
    ADC #$04                    ; B018
; data region $2AB01A-$2AB01C (code): bank 155 $B01A-$B01D: reached from the fall-through of ADC $B018
    .byte $8D,$15,$06
B155_B01D:
    JMP B155_B032               ; B01D
ItemLoseBall4:
; item 15: same as item 2
    LDA $069B                   ; B020
    CMP #$00                    ; B023
    BEQ B155_B02F               ; B025
    DEC $069B                   ; B027
    LDA #$01                    ; B02A
    STA $06A5                   ; B02C
B155_B02F:
    JMP B155_B032               ; B02F
B155_B032:
    LDA #$00                    ; B032
    STA $0694                   ; B034
    RTS                         ; B037
BounceBallOffPaddle:
; unless latched ($06C4): splits the paddle into zones $0700-$0709 ($06CC wide), sets the ball speeds $06DE/$06E0 by the zone the ball X is in, direction $061E = 1, latch, sound $11
    LDA $06C4                   ; B038
    BEQ B155_B040               ; B03B
    JMP BounceBallOffPaddleDone ; B03D
B155_B040:
    JSR SetPaddleBox            ; B040
    LDA $06E4                   ; B043
    STA $06E5                   ; B046
    LDY #$00                    ; B049
    LDA $0613                   ; B04B
    SEC                         ; B04E
    SBC $0615                   ; B04F
    STA $0700,Y                 ; B052
    STA $06CD                   ; B055
B155_B058:
    LDA $06CD                   ; B058
    CLC                         ; B05B
    ADC $06CC                   ; B05C
    STA $06CD                   ; B05F
    STA $0700,Y                 ; B062
    INY                         ; B065
    TYA                         ; B066
    CMP #$0A                    ; B067
    BCC B155_B058               ; B069
    LDA $061A                   ; B06B
    CMP $0700                   ; B06E
    BCC B155_B0A1               ; B071
    LDA $061A                   ; B073
    CMP $0701                   ; B076
    BCS B155_B0A1               ; B079
    LDA $06E2                   ; B07B
    CLC                         ; B07E
    ADC $06E5                   ; B07F
    STA $06DE                   ; B082
    LDA $06E3                   ; B085
    SEC                         ; B088
    SBC $06E5                   ; B089
    STA $06E0                   ; B08C
    LDA #$01                    ; B08F
    STA $061E                   ; B091
    LDA #$01                    ; B094
    STA $06C4                   ; B096
    LDA #$11                    ; B099
    STA $05CD                   ; B09B
    JMP BounceBallOffPaddleDone ; B09E
B155_B0A1:
    LDA $06E5                   ; B0A1
    LSR A                       ; B0A4
    STA $06E5                   ; B0A5
    LDA $061A                   ; B0A8
    CMP $0701                   ; B0AB
    BCC B155_B0DE               ; B0AE
    LDA $061A                   ; B0B0
    CMP $0702                   ; B0B3
    BCS B155_B0DE               ; B0B6
    LDA $06E2                   ; B0B8
    CLC                         ; B0BB
    ADC $06E5                   ; B0BC
    STA $06DE                   ; B0BF
    LDA $06E3                   ; B0C2
    SEC                         ; B0C5
    SBC $06E5                   ; B0C6
    STA $06E0                   ; B0C9
    LDA #$01                    ; B0CC
    STA $061E                   ; B0CE
    LDA #$01                    ; B0D1
    STA $06C4                   ; B0D3
    LDA #$11                    ; B0D6
    STA $05CD                   ; B0D8
    JMP BounceBallOffPaddleDone ; B0DB
B155_B0DE:
    LDA $06E5                   ; B0DE
    LSR A                       ; B0E1
    STA $06E5                   ; B0E2
    LDA $061A                   ; B0E5
    CMP $0702                   ; B0E8
    BCC B155_B11B               ; B0EB
    LDA $061A                   ; B0ED
    CMP $0703                   ; B0F0
    BCS B155_B11B               ; B0F3
    LDA $06E2                   ; B0F5
    CLC                         ; B0F8
    ADC $06E5                   ; B0F9
    STA $06DE                   ; B0FC
    LDA $06E3                   ; B0FF
    SEC                         ; B102
    SBC $06E5                   ; B103
    STA $06E0                   ; B106
    LDA #$01                    ; B109
    STA $061E                   ; B10B
    LDA #$01                    ; B10E
    STA $06C4                   ; B110
    LDA #$11                    ; B113
    STA $05CD                   ; B115
    JMP BounceBallOffPaddleDone ; B118
B155_B11B:
    LDA $06E5                   ; B11B
    LSR A                       ; B11E
    STA $06E5                   ; B11F
    LDA $061A                   ; B122
    CMP $0703                   ; B125
    BCC B155_B158               ; B128
    LDA $061A                   ; B12A
    CMP $0704                   ; B12D
    BCS B155_B158               ; B130
    LDA $06E2                   ; B132
    SEC                         ; B135
    SBC $06E5                   ; B136
    STA $06DE                   ; B139
    LDA $06E3                   ; B13C
    CLC                         ; B13F
    ADC $06E5                   ; B140
    STA $06E0                   ; B143
    LDA #$01                    ; B146
    STA $061E                   ; B148
    LDA #$01                    ; B14B
    STA $06C4                   ; B14D
    LDA #$11                    ; B150
    STA $05CD                   ; B152
    JMP BounceBallOffPaddleDone ; B155
B155_B158:
    LDA $061A                   ; B158
    CMP $0704                   ; B15B
    BCC B155_B18E               ; B15E
    LDA $061A                   ; B160
    CMP $0705                   ; B163
    BCS B155_B18E               ; B166
    LDA $06E2                   ; B168
    SEC                         ; B16B
    SBC $06E5                   ; B16C
    STA $06DE                   ; B16F
    LDA $06E3                   ; B172
    CLC                         ; B175
    ADC $06E5                   ; B176
    STA $06E0                   ; B179
    LDA #$01                    ; B17C
    STA $061E                   ; B17E
    LDA #$01                    ; B181
    STA $06C4                   ; B183
    LDA #$11                    ; B186
    STA $05CD                   ; B188
    JMP BounceBallOffPaddleDone ; B18B
B155_B18E:
    LDA $06E5                   ; B18E
    ASL A                       ; B191
    STA $06E5                   ; B192
    LDA $061A                   ; B195
    CMP $0705                   ; B198
    BCC B155_B1CB               ; B19B
    LDA $061A                   ; B19D
    CMP $0706                   ; B1A0
    BCS B155_B1CB               ; B1A3
    LDA $06E2                   ; B1A5
    CLC                         ; B1A8
    ADC $06E5                   ; B1A9
    STA $06DE                   ; B1AC
    LDA $06E3                   ; B1AF
    SEC                         ; B1B2
    SBC $06E5                   ; B1B3
    STA $06E0                   ; B1B6
    LDA #$00                    ; B1B9
    STA $061E                   ; B1BB
    LDA #$01                    ; B1BE
    STA $06C4                   ; B1C0
    LDA #$11                    ; B1C3
    STA $05CD                   ; B1C5
    JMP BounceBallOffPaddleDone ; B1C8
B155_B1CB:
    LDA $06E5                   ; B1CB
    ASL A                       ; B1CE
    STA $06E5                   ; B1CF
    LDA $061A                   ; B1D2
    CMP $0707                   ; B1D5
    BCC B155_B208               ; B1D8
    LDA $061A                   ; B1DA
    CMP $0708                   ; B1DD
    BCS B155_B208               ; B1E0
    LDA $06E2                   ; B1E2
    CLC                         ; B1E5
    ADC $06E5                   ; B1E6
    STA $06DE                   ; B1E9
    LDA $06E3                   ; B1EC
    SEC                         ; B1EF
    SBC $06E5                   ; B1F0
    STA $06E0                   ; B1F3
    LDA #$00                    ; B1F6
    STA $061E                   ; B1F8
    LDA #$01                    ; B1FB
    STA $06C4                   ; B1FD
    LDA #$11                    ; B200
    STA $05CD                   ; B202
    JMP BounceBallOffPaddleDone ; B205
B155_B208:
    LDA $06E5                   ; B208
    ASL A                       ; B20B
    STA $06E5                   ; B20C
    LDA $061A                   ; B20F
    CMP $0708                   ; B212
    BCC BounceBallOffPaddleDone ; B215
    LDA $061A                   ; B217
    CMP $0709                   ; B21A
    BEQ B155_B227               ; B21D
    LDA $061A                   ; B21F
    CMP $0709                   ; B222
    BCS BounceBallOffPaddleDone ; B225
B155_B227:
    LDA $06E2                   ; B227
    CLC                         ; B22A
    ADC $06E5                   ; B22B
    STA $06DE                   ; B22E
    LDA $06E3                   ; B231
    SEC                         ; B234
    SBC $06E5                   ; B235
    STA $06E0                   ; B238
    LDA #$00                    ; B23B
    STA $061E                   ; B23D
    LDA #$01                    ; B240
    STA $06C4                   ; B242
    LDA #$11                    ; B245
    STA $05CD                   ; B247
    JMP BounceBallOffPaddleDone ; B24A
BounceBallOffPaddleDone:
; the RTS that ends BounceBallOffPaddle; each zone branch jumps here after setting the speeds, latch $06C4 and sound $11
    RTS                         ; B24D
RearmPaddleBounce:
; clears the latch $06C4 once ball Y + 6 is above the paddle Y $0614
    LDA $061B                   ; B24E
    CLC                         ; B251
    ADC #$06                    ; B252
    CLC                         ; B254
    STA $06ED                   ; B255
    LDA $06ED                   ; B258
    CMP $0614                   ; B25B
    BCS B155_B265               ; B25E
    LDA #$00                    ; B260
    STA $06C4                   ; B262
B155_B265:
    RTS                         ; B265
PauseGame:
; Start: sound $15, then until Start again draws sprite $25 at $80/$70, blinking ($06D6/$06D7)
    LDA PadPressed              ; B266
    AND #$10                    ; B268
    BNE B155_B26F               ; B26A
    JMP B155_B2CE               ; B26C
B155_B26F:
    LDA #$15                    ; B26F
    STA $05CD                   ; B271
    LDA #$01                    ; B274
    STA $06E6                   ; B276
    JSR JmpClrACTFun            ; B279
    JSR EndFrame                ; B27C
B155_B27F:
    JSR JmpReadPadsTwice        ; B27F
    JSR JmpClrACTFun            ; B282
    LDA PadPressed              ; B285
    AND #$10                    ; B287
    BNE B155_B2C9               ; B289
    LDA $06E6                   ; B28B
    CMP #$01                    ; B28E
    BNE B155_B2A6               ; B290
    INC $06D6                   ; B292
    LDA $06D6                   ; B295
    CMP #$40                    ; B298
    BNE B155_B2BA               ; B29A
    LDA #$00                    ; B29C
    STA $06D6                   ; B29E
    LDA #$00                    ; B2A1
    STA $06E6                   ; B2A3
B155_B2A6:
    INC $06D7                   ; B2A6
    LDA $06D7                   ; B2A9
    CMP #$20                    ; B2AC
    BNE B155_B2C3               ; B2AE
    LDA #$00                    ; B2B0
    STA $06D7                   ; B2B2
    LDA #$01                    ; B2B5
    STA $06E6                   ; B2B7
B155_B2BA:
    LDA #$25                    ; B2BA
    LDX #$80                    ; B2BC
    LDY #$70                    ; B2BE
    JSR DrawSpriteAt            ; B2C0
B155_B2C3:
    JSR EndFrame                ; B2C3
    JMP B155_B27F               ; B2C6
B155_B2C9:
    LDA #$15                    ; B2C9
    STA $05CD                   ; B2CB
B155_B2CE:
    RTS                         ; B2CE
    .byte $AD,$D2,$06,$C9,$01,$F0,$3D,$EE,$D3,$06,$AD,$D3,$06,$C9,$08,$D0
    .byte $14,$A9,$00,$8D,$D3,$06,$EE,$D4,$06,$AD,$D4,$06,$C9,$03,$D0,$05
    .byte $A9,$00,$8D,$D4,$06,$AC,$D4,$06,$B9,$1B,$B4,$AE,$D0,$06,$A0,$C0
    .byte $20,$97,$E9,$AC,$D4,$06,$B9,$1E,$B4,$AE,$D1,$06,$A0,$C0,$20,$97
    .byte $E9,$4C,$1F,$B3,$AC,$D7,$06,$A9,$24,$A2,$80,$A0,$70,$20,$97,$E9
    .byte $AD,$D1,$06,$38,$E9,$01,$8D,$D1,$06,$AD,$D0,$06,$38,$E9,$01,$8D
    .byte $D0,$06,$AD,$D0,$06,$C9,$01,$B0,$05,$A9,$01,$8D,$D2,$06,$60
FillTopRowsWithBlock:
; QueueScreenBlockVars of the 2 x 2 block at screen offset $0344 to offsets $00-$1C, two per frame
    LDA #$00                    ; B33E
    STA $0606                   ; B340
    LDA #$00                    ; B343
    STA $0607                   ; B345
    LDA #$44                    ; B348
    STA $0602                   ; B34A
    LDA #$03                    ; B34D
    STA $0603                   ; B34F
    LDA #$02                    ; B352
    STA $0604                   ; B354
    LDA #$02                    ; B357
    STA $0605                   ; B359
B155_B35C:
    JSR QueueScreenBlockVars    ; B35C
    INC $06A3                   ; B35F
    LDA $06A3                   ; B362
    CMP #$02                    ; B365
    BNE B155_B371               ; B367
    LDA #$00                    ; B369
    STA $06A3                   ; B36B
    JSR EndFrame                ; B36E
B155_B371:
    LDA $0606                   ; B371
    CMP #$1C                    ; B374
    BCS B155_B398               ; B376
    LDA #$02                    ; B378
    STA $060A                   ; B37A
    LDA #$00                    ; B37D
    STA $060B                   ; B37F
    LDA $0606                   ; B382
    CLC                         ; B385
    ADC $060A                   ; B386
    STA $0606                   ; B389
    LDA $0607                   ; B38C
    ADC $060B                   ; B38F
    STA $0607                   ; B392
    JMP B155_B35C               ; B395
B155_B398:
    LDA #$C1                    ; B398
    STA $0606                   ; B39A
    LDA #$00                    ; B39D
    STA $0607                   ; B39F
    LDA #$02                    ; B3A2
    STA $0604                   ; B3A4
    LDA #$01                    ; B3A7
    STA $0605                   ; B3A9
    LDA #$02                    ; B3AC
    STA $060A                   ; B3AE
    LDA #$00                    ; B3B1
    STA $060B                   ; B3B3
    RTS                         ; B3B6
DrawLevelNumber:
; when $06C6 is set: level $06C5 as two DrawDigit digits at $034E/$034F
    LDA $06C6                   ; B3B7
    CMP #$01                    ; B3BA
    BNE B155_B415               ; B3BC
    LDA $06C5                   ; B3BE
    STA $06C7                   ; B3C1
    LDA #$00                    ; B3C4
    STA $06C8                   ; B3C6
B155_B3C9:
    LDA $06C7                   ; B3C9
    CMP #$0A                    ; B3CC
    BCC B155_B3E5               ; B3CE
    LDA $06C7                   ; B3D0
    SEC                         ; B3D3
    SBC #$0A                    ; B3D4
    STA $06C7                   ; B3D6
    LDA $06C8                   ; B3D9
    CLC                         ; B3DC
    ADC #$01                    ; B3DD
    STA $06C8                   ; B3DF
    JMP B155_B3C9               ; B3E2
B155_B3E5:
    LDA $06C7                   ; B3E5
    STA $0602                   ; B3E8
    LDA #$00                    ; B3EB
    STA $0603                   ; B3ED
    LDA #$4F                    ; B3F0
    STA $0606                   ; B3F2
    LDA #$03                    ; B3F5
    STA $0607                   ; B3F7
    JSR DrawDigit               ; B3FA
    LDA $06C8                   ; B3FD
    STA $0602                   ; B400
    LDA #$00                    ; B403
    STA $0603                   ; B405
    LDA #$4E                    ; B408
    STA $0606                   ; B40A
    LDA #$03                    ; B40D
    STA $0607                   ; B40F
    JSR DrawDigit               ; B412
B155_B415:
    LDA #$00                    ; B415
    STA $06C6                   ; B417
    RTS                         ; B41A
    .byte $1E,$1F,$20,$21,$22,$23
DrawScore:
; when $06AC is set: carries the score digits $06A6-$06AB, then six DrawDigit digits at $0358-$035D
    LDA $06AC                   ; B421
    CMP #$01                    ; B424
    BNE B155_B499               ; B426
    JSR EndFrame                ; B428
    LDA #$00                    ; B42B
    STA $06AE                   ; B42D
    LDA #$05                    ; B430
    STA $06AD                   ; B432
B155_B435:
    LDY $06AE                   ; B435
    LDA $06A6,Y                 ; B438
    CMP #$0A                    ; B43B
    BCC B155_B460               ; B43D
    LDY $06AE                   ; B43F
    LDA $06A6,Y                 ; B442
    SEC                         ; B445
    SBC #$0A                    ; B446
    STA $06A6,Y                 ; B448
    INC $06AE                   ; B44B
    LDY $06AE                   ; B44E
    LDA $06A6,Y                 ; B451
    CLC                         ; B454
    ADC #$01                    ; B455
    STA $06A6,Y                 ; B457
    DEC $06AE                   ; B45A
    JMP B155_B435               ; B45D
B155_B460:
    LDY $06AE                   ; B460
    LDA $06A6,Y                 ; B463
    STA $0602                   ; B466
    LDA #$00                    ; B469
    STA $0603                   ; B46B
    LDA $06AD                   ; B46E
    CLC                         ; B471
    ADC #$58                    ; B472
    STA $0606                   ; B474
    LDA #$03                    ; B477
    STA $0607                   ; B479
    LDA #$01                    ; B47C
    STA $0604                   ; B47E
    LDA #$02                    ; B481
    STA $0605                   ; B483
    JSR DrawDigit               ; B486
    DEC $06AD                   ; B489
    LDA $06AE                   ; B48C
    CMP #$04                    ; B48F
    BCS B155_B499               ; B491
    INC $06AE                   ; B493
    JMP B155_B435               ; B496
B155_B499:
    LDA #$00                    ; B499
    STA $06AC                   ; B49B
    RTS                         ; B49E
    .incbin "baserom.bin", $2AB49F, $0B61   ; 0% read by CPU
