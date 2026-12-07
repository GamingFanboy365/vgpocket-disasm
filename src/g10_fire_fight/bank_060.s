; Fire Fight -- bank $060, file $0C0000-$0C1FFF, CPU $A000-$BFFF
; code 1683 bytes, CPU data 45, graphics 64, untouched 6870
.segment "BANK_060"

    .byte $00
    LDA StateMajor              ; A001
    AND #$0F                    ; A003
    JSR JumpTableA              ; A005
    .word B060_A028             ; A008
    .word B060_A065             ; A00A
    .word B060_A07C             ; A00C
    .word B060_A07C             ; A00E
    .word B060_A07D             ; A010
    .word B060_A0BC             ; A012
    .word B060_A0BD             ; A014
    .word B060_A0E3             ; A016
    .word B060_A0F2             ; A018
    .word B060_A101             ; A01A
    .word B060_A102             ; A01C
    .word B060_A12D             ; A01E
    .word B060_A131             ; A020
    .word B060_A145             ; A022
    .word B060_A156             ; A024
    .word B060_A16B             ; A026
B060_A028:
    LDA #$44                    ; A028
    JSR SetStateMajor           ; A02A
    LDA #$FE                    ; A02D
    STA $0EDF                   ; A02F
    JSR B060_A51A               ; A032
    RTS                         ; A035
    .byte $20,$79,$ED,$A9,$A8,$85,$18,$A5,$19,$09,$1E,$85,$19,$A9,$00,$85
    .byte $8C,$85,$8D,$85,$8E,$85,$8F,$85,$55,$85,$58,$85,$59,$A9,$00,$85
    .byte $52,$20,$E6,$CA,$A9,$00,$8D,$DF,$0E,$A9,$41,$20,$FE,$E1,$60
B060_A065:
    JSR RandomNext              ; A065
    JSR B060_A49C               ; A068
    LDA PadHeld                 ; A06B
    AND #$80                    ; A06D
    BEQ B060_A07B               ; A06F
    LDA #$44                    ; A071
    JSR SetStateMajor           ; A073
    LDA #$FE                    ; A076
    STA $0EDF                   ; A078
B060_A07B:
    RTS                         ; A07B
B060_A07C:
    RTS                         ; A07C
B060_A07D:
    JSR LED79                   ; A07D
    LDA #$A8                    ; A080
    STA PPUCTRL_Shadow          ; A082
    LDA PPUMASK_Shadow          ; A084
    ORA #$1E                    ; A086
    STA PPUMASK_Shadow          ; A088
    LDA #$00                    ; A08A
    STA $8C                     ; A08C
    STA $8D                     ; A08E
    STA $8E                     ; A090
    STA $8F                     ; A092
    STA $55                     ; A094
    STA $58                     ; A096
    STA $59                     ; A098
    LDA $05AF                   ; A09A
    CLC                         ; A09D
    ADC #$01                    ; A09E
    STA $52                     ; A0A0
    JSR LoadStage               ; A0A2
    LDA #$FF                    ; A0A5
    STA $0574                   ; A0A7
    STA $0575                   ; A0AA
    JSR B060_A382               ; A0AD
    JSR B060_A3DB               ; A0B0
    JSR B060_A16C               ; A0B3
    LDA #$45                    ; A0B6
    JSR SetStateMajor           ; A0B8
    RTS                         ; A0BB
B060_A0BC:
    RTS                         ; A0BC
B060_A0BD:
    LDA #$01                    ; A0BD
    STA $0EDF                   ; A0BF
    JSR LED79                   ; A0C2
    JSR B060_A4BA               ; A0C5
    JSR B060_A349               ; A0C8
    JSR B060_A1CF               ; A0CB
    JSR B060_A201               ; A0CE
    JSR B060_A221               ; A0D1
    JSR B060_A253               ; A0D4
    JSR B060_A296               ; A0D7
    JSR B060_A2ED               ; A0DA
    LDA #$47                    ; A0DD
    JSR SetStateMajor           ; A0DF
    RTS                         ; A0E2
B060_A0E3:
    JSR LE9A4                   ; A0E3
    JSR B060_A382               ; A0E6
    JSR B060_A3DB               ; A0E9
    LDA #$00                    ; A0EC
    STA $0584                   ; A0EE
    RTS                         ; A0F1
B060_A0F2:
    JSR LED79                   ; A0F2
    JSR B060_A406               ; A0F5
    JSR B060_A438               ; A0F8
    LDA #$49                    ; A0FB
    JSR SetStateMajor           ; A0FD
    RTS                         ; A100
B060_A101:
    RTS                         ; A101
B060_A102:
    JSR LED79                   ; A102
    LDA #$FE                    ; A105
    STA $0EDF                   ; A107
    JSR B060_A382               ; A10A
    JSR B060_A3DB               ; A10D
    LDA $057B                   ; A110
    BNE B060_A119               ; A113
    JSR B060_A5D1               ; A115
    RTS                         ; A118
B060_A119:
    JSR B060_A64F               ; A119
    JSR B060_A46A               ; A11C
    LDA #$4B                    ; A11F
    JSR SetStateMajor           ; A121
    LDA #$00                    ; A124
    STA $0578                   ; A126
    STA $0579                   ; A129
    RTS                         ; A12C
B060_A12D:
    JSR B060_A382               ; A12D
    RTS                         ; A130
B060_A131:
    JSR LED79                   ; A131
    LDA #$00                    ; A134
    STA $0581                   ; A136
    STA $0582                   ; A139
    JSR B060_A5E7               ; A13C
    LDA #$4D                    ; A13F
    JSR SetStateMajor           ; A141
    RTS                         ; A144
B060_A145:
    JSR B060_A5E7               ; A145
    INC $0582                   ; A148
    LDA $0582                   ; A14B
    BNE B060_A155               ; A14E
    LDA #$40                    ; A150
    JSR SetStateMajor           ; A152
B060_A155:
    RTS                         ; A155
B060_A156:
    JSR LED79                   ; A156
    JSR B060_A543               ; A159
    JSR B060_A573               ; A15C
    LDA #$4F                    ; A15F
    JSR SetStateMajor           ; A161
    JSR B060_A382               ; A164
    JSR B060_A3DB               ; A167
    RTS                         ; A16A
B060_A16B:
    RTS                         ; A16B
B060_A16C:
    LDA #$00                    ; A16C
    STA $0E02                   ; A16E
    LDA #$00                    ; A171
    STA $0E03                   ; A173
    LDA #$08                    ; A176
    STA $0E10                   ; A178
    LDA #$00                    ; A17B
    STA $0E0A                   ; A17D
    LDA #$00                    ; A180
    STA $0E11                   ; A182
    LDA #$00                    ; A185
    STA $0E09                   ; A187
    LDA #$80                    ; A18A
    STA $0E08                   ; A18C
    LDA #$00                    ; A18F
    STA $0E07                   ; A191
    STA $0E06                   ; A194
    JSR B060_A5A5               ; A197
    JSR LEDC2                   ; A19A
    LDA #$01                    ; A19D
    STA $0E02                   ; A19F
    LDA #$00                    ; A1A2
    STA $0E03                   ; A1A4
    LDA #$28                    ; A1A7
    STA $0E10                   ; A1A9
    LDA #$00                    ; A1AC
    STA $0E0A                   ; A1AE
    LDA #$00                    ; A1B1
    STA $0E11                   ; A1B3
    LDA #$00                    ; A1B6
    STA $0E09                   ; A1B8
    STA $0E07                   ; A1BB
    LDA #$80                    ; A1BE
    STA $0E08                   ; A1C0
    LDA #$FF                    ; A1C3
    STA $0E06                   ; A1C5
    JSR B060_A5A5               ; A1C8
    JSR LEDC2                   ; A1CB
    RTS                         ; A1CE
B060_A1CF:
    LDA #$03                    ; A1CF
    STA $0E02                   ; A1D1
    LDA #$00                    ; A1D4
    STA $0E03                   ; A1D6
    LDA #$08                    ; A1D9
    STA $0E10                   ; A1DB
    LDA #$02                    ; A1DE
    STA $0E0A                   ; A1E0
    LDA #$00                    ; A1E3
    STA $0E11                   ; A1E5
    LDA #$00                    ; A1E8
    STA $0E09                   ; A1EA
    STA $0E07                   ; A1ED
    LDA #$80                    ; A1F0
    STA $0E08                   ; A1F2
    LDA #$C8                    ; A1F5
    STA $0E06                   ; A1F7
    JSR B060_A5A5               ; A1FA
    JSR SpawnObjectSlot0        ; A1FD
    RTS                         ; A200
B060_A201:
    LDA #$04                    ; A201
    STA $0E02                   ; A203
    LDA #$00                    ; A206
    STA $0E03                   ; A208
    LDA #$08                    ; A20B
    STA $0E10                   ; A20D
    LDA #$01                    ; A210
    STA $0E0A                   ; A212
    LDA #$00                    ; A215
    STA $0E11                   ; A217
    JSR B060_A5A5               ; A21A
    JSR LEDC2                   ; A21D
    RTS                         ; A220
B060_A221:
    LDA #$06                    ; A221
    STA $0E02                   ; A223
    LDA #$00                    ; A226
    STA $0E03                   ; A228
    LDA #$08                    ; A22B
    STA $0E10                   ; A22D
    LDA #$00                    ; A230
    STA $0E0A                   ; A232
    LDA #$00                    ; A235
    STA $0E11                   ; A237
    LDA #$00                    ; A23A
    STA $0E09                   ; A23C
    STA $0E07                   ; A23F
    LDA #$CC                    ; A242
    STA $0E08                   ; A244
    LDA #$DD                    ; A247
    STA $0E06                   ; A249
    JSR B060_A5A5               ; A24C
    JSR LEDC2                   ; A24F
    RTS                         ; A252
B060_A253:
    LDA #$00                    ; A253
    STA $0E03                   ; A255
    LDA $05AF                   ; A258
    CMP #$08                    ; A25B
    BNE B060_A264               ; A25D
    .byte $A9,$05,$8D,$03,$0E
B060_A264:
    LDA #$07                    ; A264
    STA $0E02                   ; A266
    LDA #$28                    ; A269
    STA $0E10                   ; A26B
    LDA #$03                    ; A26E
    STA $0E0A                   ; A270
    LDA #$00                    ; A273
    STA $0E11                   ; A275
    LDA #$00                    ; A278
    STA $0E09                   ; A27A
    STA $0E07                   ; A27D
    LDA #$12                    ; A280
    STA $0E08                   ; A282
    LDA #$40                    ; A285
    STA $0E06                   ; A287
    LDA #$02                    ; A28A
    STA $0571                   ; A28C
    JSR B060_A5A5               ; A28F
    JSR LEDCE                   ; A292
    RTS                         ; A295
B060_A296:
    LDY $05AF                   ; A296
    LDA B060_A6F2,Y             ; A299
    STA $02                     ; A29C
B060_A29E:
    JSR B060_A2A8               ; A29E
    DEC $02                     ; A2A1
    LDA $02                     ; A2A3
    BNE B060_A29E               ; A2A5
    RTS                         ; A2A7
B060_A2A8:
    JSR RandomNext              ; A2A8
    LDA RandomSeed              ; A2AB
    AND #$F0                    ; A2AD
    CMP $0572                   ; A2AF
    BCC B060_A2B7               ; A2B2
    JMP B060_A2A8               ; A2B4
B060_A2B7:
    TAY                         ; A2B7
    LDA $067F,Y                 ; A2B8
    BNE B060_A2A8               ; A2BB
    LDA #$03                    ; A2BD
    STA $00                     ; A2BF
    JSR LD9FE                   ; A2C1
    LDA $00                     ; A2C4
    STA $0E03                   ; A2C6
    CLC                         ; A2C9
    ADC #$01                    ; A2CA
    STA $067F,Y                 ; A2CC
    LDA #$00                    ; A2CF
    STA $0682,Y                 ; A2D1
    LDA #$05                    ; A2D4
    STA $0E02                   ; A2D6
    LDA #$48                    ; A2D9
    STA $0E10                   ; A2DB
    LDA #$09                    ; A2DE
    STA $0E0A                   ; A2E0
    STY $0E11                   ; A2E3
    JSR B060_A5A5               ; A2E6
    JSR LEDCE                   ; A2E9
    RTS                         ; A2EC
B060_A2ED:
    LDY #$00                    ; A2ED
B060_A2EF:
    LDA $067F,Y                 ; A2EF
    CMP #$FF                    ; A2F2
    BEQ B060_A30C               ; A2F4
    CMP #$00                    ; A2F6
    BEQ B060_A302               ; A2F8
B060_A2FA:
    TYA                         ; A2FA
    CLC                         ; A2FB
    ADC #$10                    ; A2FC
    TAY                         ; A2FE
    JMP B060_A2EF               ; A2FF
B060_A302:
    TYA                         ; A302
    PHA                         ; A303
    JSR B060_A30D               ; A304
    PLA                         ; A307
    TAY                         ; A308
    JMP B060_A2FA               ; A309
B060_A30C:
    RTS                         ; A30C
B060_A30D:
    LDA #$05                    ; A30D
    STA $0682,Y                 ; A30F
    LDA #$03                    ; A312
    STA $00                     ; A314
    JSR LD9FE                   ; A316
    LDA $00                     ; A319
    LDX $05AF                   ; A31B
    LDA B060_A6E8,X             ; A31E
    CLC                         ; A321
    ADC $00                     ; A322
    STA $0E03                   ; A324
    CLC                         ; A327
    ADC #$04                    ; A328
    STA $067F,Y                 ; A32A
    JSR B060_A61B               ; A32D
    LDA #$08                    ; A330
    STA $0E02                   ; A332
    LDA #$68                    ; A335
    STA $0E10                   ; A337
    LDA #$0A                    ; A33A
    STA $0E0A                   ; A33C
    STY $0E11                   ; A33F
    JSR B060_A5A5               ; A342
    JSR LEDCE                   ; A345
    RTS                         ; A348
B060_A349:
    LDA $05AF                   ; A349
    ASL A                       ; A34C
    TAX                         ; A34D
    LDA B060_A6FC,X             ; A34E
    STA $00                     ; A351
    LDA B060_A6FD,X             ; A353
    STA $01                     ; A356
    LDX #$00                    ; A358
    LDY #$00                    ; A35A
B060_A35C:
    LDA ($00),Y                 ; A35C
    INY                         ; A35E
    CMP #$FF                    ; A35F
    BEQ B060_A379               ; A361
    STA $0680,X                 ; A363
    LDA ($00),Y                 ; A366
    INY                         ; A368
    STA $0681,X                 ; A369
    LDA #$00                    ; A36C
    STA $067F,X                 ; A36E
    TXA                         ; A371
    CLC                         ; A372
    ADC #$10                    ; A373
    TAX                         ; A375
    JMP B060_A35C               ; A376
B060_A379:
    LDA #$FF                    ; A379
    STA $067F,X                 ; A37B
    STX $0572                   ; A37E
    RTS                         ; A381
B060_A382:
    LDA $0574                   ; A382
    BEQ B060_A3C4               ; A385
    LDA #$00                    ; A387
    STA $0574                   ; A389
    LDA #$06                    ; A38C
    STA $03                     ; A38E
    LDA #$E2                    ; A390
    STA $02                     ; A392
    LDA $05C2                   ; A394
    JSR B060_A3C5               ; A397
    LDA #$06                    ; A39A
    STA $03                     ; A39C
    LDA #$E4                    ; A39E
    STA $02                     ; A3A0
    LDA $05C1                   ; A3A2
    JSR B060_A3C5               ; A3A5
    LDA #$06                    ; A3A8
    STA $03                     ; A3AA
    LDA #$E6                    ; A3AC
    STA $02                     ; A3AE
    LDA $05C0                   ; A3B0
    JSR B060_A3C5               ; A3B3
    LDA #$06                    ; A3B6
    STA $03                     ; A3B8
    LDA #$E8                    ; A3BA
    STA $02                     ; A3BC
    LDA $05BF                   ; A3BE
    JSR B060_A3C5               ; A3C1
B060_A3C4:
    RTS                         ; A3C4
B060_A3C5:
    ASL A                       ; A3C5
    CLC                         ; A3C6
    ADC #$00                    ; A3C7
    STA $04                     ; A3C9
    LDA #$08                    ; A3CB
    ADC #$00                    ; A3CD
    STA $05                     ; A3CF
    LDA #$01                    ; A3D1
    STA $06                     ; A3D3
    STA $07                     ; A3D5
    JSR LCDD6                   ; A3D7
    RTS                         ; A3DA
B060_A3DB:
    LDA $0575                   ; A3DB
    BEQ B060_A405               ; A3DE
    LDA #$00                    ; A3E0
    STA $0575                   ; A3E2
    LDA $05C5                   ; A3E5
    ASL A                       ; A3E8
    CLC                         ; A3E9
    ADC #$00                    ; A3EA
    STA $04                     ; A3EC
    LDA #$08                    ; A3EE
    ADC #$00                    ; A3F0
    STA $05                     ; A3F2
    LDA #$06                    ; A3F4
    STA $03                     ; A3F6
    LDA #$F8                    ; A3F8
    STA $02                     ; A3FA
    LDA #$01                    ; A3FC
    STA $06                     ; A3FE
    STA $07                     ; A400
    JSR LCDD6                   ; A402
B060_A405:
    RTS                         ; A405
B060_A406:
    LDA #$01                    ; A406
    STA $0E03                   ; A408
    LDA #$11                    ; A40B
    STA $0E02                   ; A40D
    LDA #$00                    ; A410
    STA $0E0A                   ; A412
    LDA #$48                    ; A415
    STA $0E10                   ; A417
    LDA #$00                    ; A41A
    STA $0E11                   ; A41C
    LDA #$10                    ; A41F
    STA $0E06                   ; A421
    LDA #$80                    ; A424
    STA $0E08                   ; A426
    LDA #$00                    ; A429
    STA $0E07                   ; A42B
    STA $0E09                   ; A42E
    JSR B060_A5A5               ; A431
    JSR LEDC2                   ; A434
    RTS                         ; A437
B060_A438:
    LDA #$12                    ; A438
    STA $0E02                   ; A43A
    LDA #$00                    ; A43D
    STA $0E0A                   ; A43F
    LDA #$00                    ; A442
    STA $0E11                   ; A444
    LDA #$00                    ; A447
    STA $0E03                   ; A449
    LDA #$08                    ; A44C
    STA $0E10                   ; A44E
    LDA #$10                    ; A451
    STA $0E06                   ; A453
    LDA #$80                    ; A456
    STA $0E08                   ; A458
    LDA #$00                    ; A45B
    STA $0E07                   ; A45D
    STA $0E09                   ; A460
    JSR B060_A5A5               ; A463
    JSR LEDC2                   ; A466
    RTS                         ; A469
B060_A46A:
    LDA #$13                    ; A46A
    STA $0E02                   ; A46C
    LDA #$00                    ; A46F
    STA $0E03                   ; A471
    LDA #$08                    ; A474
    STA $0E10                   ; A476
    LDA #$00                    ; A479
    STA $0E0A                   ; A47B
    LDA #$00                    ; A47E
    STA $0E11                   ; A480
    LDA #$C4                    ; A483
    STA $0E06                   ; A485
    LDA #$FF                    ; A488
    STA $0E08                   ; A48A
    LDA #$00                    ; A48D
    STA $0E07                   ; A48F
    STA $0E09                   ; A492
    JSR B060_A5A5               ; A495
    JSR LEDC2                   ; A498
    RTS                         ; A49B
B060_A49C:
    INC $057D                   ; A49C
    LDA $057D                   ; A49F
    CMP #$20                    ; A4A2
    BCC B060_A4B9               ; A4A4
    LDA #$00                    ; A4A6
    STA $057D                   ; A4A8
    LDY #$20                    ; A4AB
    LDA $0460                   ; A4AD
    CMP #$22                    ; A4B0
    BEQ B060_A4B6               ; A4B2
    LDY #$22                    ; A4B4
B060_A4B6:
    STY $0460                   ; A4B6
B060_A4B9:
    RTS                         ; A4B9
B060_A4BA:
    JSR B060_A501               ; A4BA
    LDA #$00                    ; A4BD
    STA $0570                   ; A4BF
    STA $0571                   ; A4C2
    STA $0572                   ; A4C5
    STA $0573                   ; A4C8
    STA $0576                   ; A4CB
    STA $0577                   ; A4CE
    STA $0578                   ; A4D1
    STA $0579                   ; A4D4
    STA $057A                   ; A4D7
    STA $057B                   ; A4DA
    STA $057C                   ; A4DD
    STA $057D                   ; A4E0
    STA $057E                   ; A4E3
    STA $057F                   ; A4E6
    STA $0580                   ; A4E9
    STA $0581                   ; A4EC
    STA $0582                   ; A4EF
    STA $0583                   ; A4F2
    STA $0584                   ; A4F5
    LDA #$FF                    ; A4F8
    STA $0574                   ; A4FA
    STA $0575                   ; A4FD
    RTS                         ; A500
B060_A501:
    LDX #$00                    ; A501
B060_A503:
    LDA #$00                    ; A503
    STA $067F,X                 ; A505
    INX                         ; A508
    CPX #$00                    ; A509
    BNE B060_A503               ; A50B
    LDX #$00                    ; A50D
B060_A50F:
    LDA #$00                    ; A50F
    STA $066F,X                 ; A511
    INX                         ; A514
    CPX #$10                    ; A515
    BNE B060_A50F               ; A517
    RTS                         ; A519
B060_A51A:
    LDA #$00                    ; A51A
    STA $05AF                   ; A51C
    STA $05B0                   ; A51F
    STA $05B1                   ; A522
    STA $05B2                   ; A525
    STA $05B3                   ; A528
    STA $05BF                   ; A52B
    STA $05C0                   ; A52E
    STA $05C1                   ; A531
    STA $05C2                   ; A534
    STA $05C3                   ; A537
    STA $05C4                   ; A53A
    LDA #$05                    ; A53D
    STA $05C5                   ; A53F
    RTS                         ; A542
B060_A543:
    LDA #$16                    ; A543
    STA $0E02                   ; A545
    LDA #$00                    ; A548
    STA $0E03                   ; A54A
    LDA #$08                    ; A54D
    STA $0E10                   ; A54F
    LDA #$00                    ; A552
    STA $0E0A                   ; A554
    LDA #$00                    ; A557
    STA $0E11                   ; A559
    LDA #$00                    ; A55C
    STA $0E09                   ; A55E
    STA $0E08                   ; A561
    STA $0E07                   ; A564
    LDA #$68                    ; A567
    STA $0E06                   ; A569
    JSR B060_A5A5               ; A56C
    JSR LEDC2                   ; A56F
    RTS                         ; A572
B060_A573:
    LDA #$16                    ; A573
    STA $0E02                   ; A575
    LDA #$03                    ; A578
    STA $0E03                   ; A57A
    LDA #$08                    ; A57D
    STA $0E10                   ; A57F
    LDA #$00                    ; A582
    STA $0E0A                   ; A584
    LDA #$00                    ; A587
    STA $0E11                   ; A589
    LDA #$00                    ; A58C
    STA $0E09                   ; A58E
    STA $0E07                   ; A591
    LDA #$FF                    ; A594
    STA $0E08                   ; A596
    LDA #$88                    ; A599
    STA $0E06                   ; A59B
    JSR B060_A5A5               ; A59E
    JSR LEDC2                   ; A5A1
    RTS                         ; A5A4
B060_A5A5:
    LDA #$00                    ; A5A5
    STA $0E04                   ; A5A7
    LDA #$00                    ; A5AA
    STA $0E05                   ; A5AC
    LDA #$00                    ; A5AF
    STA $0E0B                   ; A5B1
    LDA #$FF                    ; A5B4
    STA $0E0C                   ; A5B6
    LDA #$00                    ; A5B9
    STA $0E0D                   ; A5BB
    LDA #$06                    ; A5BE
    STA $0E0E                   ; A5C0
    LDA #$02                    ; A5C3
    STA $0E0F                   ; A5C5
    LDA #$02                    ; A5C8
    STA $04                     ; A5CA
    LDA #$0E                    ; A5CC
    STA $05                     ; A5CE
    RTS                         ; A5D0
B060_A5D1:
    INC $05AF                   ; A5D1
    LDA $05AF                   ; A5D4
    CMP #$0A                    ; A5D7
    BCC B060_A5E1               ; A5D9
    LDA #$4C                    ; A5DB
    JSR SetStateMajor           ; A5DD
    RTS                         ; A5E0
B060_A5E1:
    LDA #$44                    ; A5E1
    JSR SetStateMajor           ; A5E3
    RTS                         ; A5E6
B060_A5E7:
    LDA $0581                   ; A5E7
    CMP #$03                    ; A5EA
    BCS B060_A61A               ; A5EC
    LDA $0581                   ; A5EE
    ASL A                       ; A5F1
    ASL A                       ; A5F2
    ASL A                       ; A5F3
    PHA                         ; A5F4
    CLC                         ; A5F5
    ADC #$D4                    ; A5F6
    STA $02                     ; A5F8
    LDA #$00                    ; A5FA
    ADC #$02                    ; A5FC
    STA $03                     ; A5FE
    PLA                         ; A600
    CLC                         ; A601
    ADC #$C0                    ; A602
    STA $04                     ; A604
    LDA #$08                    ; A606
    ADC #$00                    ; A608
    STA $05                     ; A60A
    LDA #$04                    ; A60C
    STA $06                     ; A60E
    LDA #$03                    ; A610
    STA $07                     ; A612
    JSR LCDD6                   ; A614
    INC $0581                   ; A617
B060_A61A:
    RTS                         ; A61A
B060_A61B:
    LDA $0681,Y                 ; A61B
    SEC                         ; A61E
    SBC #$08                    ; A61F
    STA $00                     ; A621
    LDA #$00                    ; A623
    STA $01                     ; A625
    ASL $00                     ; A627
    ROL $01                     ; A629
    ASL $00                     ; A62B
    ROL $01                     ; A62D
    ASL $00                     ; A62F
    ROL $01                     ; A631
    LDA $0680,Y                 ; A633
    SEC                         ; A636
    SBC #$08                    ; A637
    STA $04                     ; A639
    LSR $04                     ; A63B
    LSR $04                     ; A63D
    LDA $00                     ; A63F
    CLC                         ; A641
    ADC $04                     ; A642
    STA $0684,Y                 ; A644
    LDA $01                     ; A647
    ADC #$00                    ; A649
    STA $0685,Y                 ; A64B
    RTS                         ; A64E
B060_A64F:
    LDY #$00                    ; A64F
B060_A651:
    LDA $067F,Y                 ; A651
    BEQ B060_A661               ; A654
    CMP #$FF                    ; A656
    BEQ B060_A669               ; A658
    CMP #$04                    ; A65A
    BCC B060_A661               ; A65C
    JSR B060_A66A               ; A65E
B060_A661:
    TYA                         ; A661
    CLC                         ; A662
    ADC #$10                    ; A663
    TAY                         ; A665
    JMP B060_A651               ; A666
B060_A669:
    RTS                         ; A669
B060_A66A:
    LDA $0684,Y                 ; A66A
    STA $04                     ; A66D
    STA $02                     ; A66F
    LDA $0685,Y                 ; A671
    STA $05                     ; A674
    STA $03                     ; A676
    LDA #$02                    ; A678
    STA $06                     ; A67A
    STA $07                     ; A67C
    JSR LCDD6                   ; A67E
    RTS                         ; A681
    LDA #$17                    ; A682
    STA $0EDF                   ; A684
    LDY #$00                    ; A687
    LDA #$17                    ; A689
    STA $0E02                   ; A68B
    LDA #$00                    ; A68E
    STA $0E03                   ; A690
    LDA #$00                    ; A693
    STA $0E04                   ; A695
    LDA #$00                    ; A698
    STA $0E05                   ; A69A
    LDA #$88                    ; A69D
    STA $0E06                   ; A69F
    LDA #$00                    ; A6A2
    STA $0E07                   ; A6A4
    LDA #$92                    ; A6A7
    STA $0E08                   ; A6A9
    LDA #$00                    ; A6AC
    STA $0E09                   ; A6AE
    LDA #$00                    ; A6B1
    STA $0E0A                   ; A6B3
    LDA #$00                    ; A6B6
    STA $0E0B                   ; A6B8
    LDA #$FF                    ; A6BB
    STA $0E0C                   ; A6BD
    LDA #$00                    ; A6C0
    STA $0E0D                   ; A6C2
    LDA #$06                    ; A6C5
    STA $0E0E                   ; A6C7
    LDA #$02                    ; A6CA
    STA $0E0F                   ; A6CC
    LDA #$08                    ; A6CF
    STA $0E10                   ; A6D1
    LDA #$00                    ; A6D4
    STA $0E11                   ; A6D6
    LDA #$02                    ; A6D9
    STA $04                     ; A6DB
    LDA #$0E                    ; A6DD
    STA $05                     ; A6DF
    JSR LEEBC                   ; A6E1
    JSR LEDC2                   ; A6E4
    RTS                         ; A6E7
B060_A6E8:
    .byte $09,$06,$06,$03,$00,$03,$00,$09,$09,$06
B060_A6F2:
    .byte $05,$04,$03,$04,$05,$06,$06,$04,$07,$07
B060_A6FC:
    .byte $10
B060_A6FD:
    .incbin "baserom.bin", $0C06FD, $1903   ; 0% drawn as graphics, 0% read by CPU
