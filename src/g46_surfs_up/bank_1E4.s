; Surfs Up -- bank $1E4, file $3C8000-$3C9FFF, CPU $A000-$BFFF
; code 2463 bytes, CPU data 396, graphics 0, untouched 5346
.segment "BANK_1E4"

    .byte $08,$19,$A0,$47,$A4,$91,$A1,$28,$A2,$AE,$A2,$39,$A3,$B7,$A3,$05
    .byte $A6,$EF,$A4,$97,$A5,$99,$A6,$CB,$A6,$1B,$A0,$1D,$A0,$25,$A0,$EC
    .byte $A0,$38,$A1,$5E,$A1,$35,$A0,$10,$02,$00,$00,$00,$00,$04,$05,$00
    .byte $01,$02,$03,$06,$06
    LDA $3F                     ; A035
    BEQ B1E4_A04F               ; A037
    LDA $0810,X                 ; A039
    STA $0591                   ; A03C
    LDA #$03                    ; A03F
    STA $0810,X                 ; A041
    LDA EVTConvert,X            ; A044
    AND #$8F                    ; A047
    ORA #$90                    ; A049
    STA EVTConvert,X            ; A04B
    RTS                         ; A04E
B1E4_A04F:
    JSR B1E4_A799               ; A04F
    LDA $0579                   ; A052
    BNE B1E4_A081               ; A055
    LDA PadPressed              ; A057
    AND #$80                    ; A059
    BEQ B1E4_A094               ; A05B
    LDA #$2D                    ; A05D
    STA $0A00,X                 ; A05F
    LDA #$A0                    ; A062
    STA $0A10,X                 ; A064
    LDA #$FE                    ; A067
    STA $0920,X                 ; A069
    LDA #$FF                    ; A06C
    STA $0930,X                 ; A06E
    LDA #$01                    ; A071
    STA $0810,X                 ; A073
    LDA EVTConvert,X            ; A076
    AND #$8F                    ; A079
    ORA #$A0                    ; A07B
    STA EVTConvert,X            ; A07D
    RTS                         ; A080
B1E4_A081:
    JSR B1E4_A751               ; A081
    LDA #$02                    ; A084
    STA $0810,X                 ; A086
    LDA EVTConvert,X            ; A089
    AND #$8F                    ; A08C
    ORA #$A0                    ; A08E
    STA EVTConvert,X            ; A090
    RTS                         ; A093
B1E4_A094:
    LDA PadHeld                 ; A094
    AND #$02                    ; A096
    BEQ B1E4_A0B9               ; A098
    LDA #$2F                    ; A09A
    STA $0A00,X                 ; A09C
    LDA #$A0                    ; A09F
    STA $0A10,X                 ; A0A1
    LDA EVTXPosiL,X             ; A0A4
    CMP #$10                    ; A0A7
    BCC B1E4_A0DE               ; A0A9
    JSR StopObjectY             ; A0AB
    LDA #$FE                    ; A0AE
    STA $0950,X                 ; A0B0
    LDA #$FF                    ; A0B3
    STA $0960,X                 ; A0B5
    RTS                         ; A0B8
B1E4_A0B9:
    LDA PadHeld                 ; A0B9
    AND #$01                    ; A0BB
    BEQ B1E4_A0DE               ; A0BD
    LDA #$31                    ; A0BF
    STA $0A00,X                 ; A0C1
    LDA #$A0                    ; A0C4
    STA $0A10,X                 ; A0C6
    LDA EVTXPosiL,X             ; A0C9
    CMP #$F0                    ; A0CC
    BCS B1E4_A0DE               ; A0CE
    JSR StopObjectY             ; A0D0
    LDA #$02                    ; A0D3
    STA $0950,X                 ; A0D5
    LDA #$00                    ; A0D8
    STA $0960,X                 ; A0DA
    RTS                         ; A0DD
B1E4_A0DE:
    LDA #$2D                    ; A0DE
    STA $0A00,X                 ; A0E0
    LDA #$A0                    ; A0E3
    STA $0A10,X                 ; A0E5
    JSR B1E4_A751               ; A0E8
    RTS                         ; A0EB
    .byte $F6,$A0,$10,$02,$00,$00,$00,$00,$06,$06
    LDA $3F                     ; A0F6
    BEQ B1E4_A110               ; A0F8
    LDA $0810,X                 ; A0FA
    STA $0591                   ; A0FD
    LDA #$03                    ; A100
    STA $0810,X                 ; A102
    LDA EVTConvert,X            ; A105
    AND #$8F                    ; A108
    ORA #$B0                    ; A10A
    STA EVTConvert,X            ; A10C
    RTS                         ; A10F
B1E4_A110:
    LDA $0920,X                 ; A110
    CMP #$02                    ; A113
    BEQ B1E4_A128               ; A115
    JSR StopObjectX             ; A117
    LDA #$08                    ; A11A
    STA $0B40,X                 ; A11C
    LDA #$00                    ; A11F
    STA $0B50,X                 ; A121
    STA $0B60,X                 ; A124
    RTS                         ; A127
B1E4_A128:
    LDA #$00                    ; A128
    STA $0810,X                 ; A12A
    LDA EVTConvert,X            ; A12D
    AND #$8F                    ; A130
    ORA #$80                    ; A132
    STA EVTConvert,X            ; A134
    RTS                         ; A137
    .byte $4D,$A1,$10,$0C,$00,$00,$00,$00,$07,$08,$09,$0A,$0B,$0C,$0D,$0E
    .byte $0F,$0E,$0F,$0E,$0F
    LDA #$01                    ; A14D
    STA $0593                   ; A14F
    JSR LEDEB                   ; A152
    BEQ B1E4_A158               ; A155
    RTS                         ; A157
B1E4_A158:
    LDA #$01                    ; A158
    STA $058E                   ; A15A
    RTS                         ; A15D
    .byte $74,$A1,$10,$0C,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF,$FF,$FF
    LDA EVTConvert,X            ; A174
    ORA #$10                    ; A177
    STA EVTConvert,X            ; A179
    LDA $3F                     ; A17C
    BNE B1E4_A190               ; A17E
    LDA $0591                   ; A180
    STA $0810,X                 ; A183
    LDA EVTConvert,X            ; A186
    AND #$8F                    ; A189
    ORA #$B0                    ; A18B
    STA EVTConvert,X            ; A18D
B1E4_A190:
    RTS                         ; A190
    .byte $93,$A1,$95,$A1,$99,$A1,$E3,$A1,$A2,$A1,$10,$01,$00,$00,$00,$00
    .byte $FF
    LDA $058D                   ; A1A2
    BEQ B1E4_A1E2               ; A1A5
    .byte $A5,$26,$29,$0F,$D0,$35,$EE,$70,$05,$AD,$70,$05,$CD,$85,$05,$90
    .byte $2A,$A9,$00,$8D,$70,$05,$20,$58,$A7,$A5,$40,$C9,$70,$90,$F7,$9D
    .byte $70,$08,$A9,$F0,$9D,$40,$08,$A9,$02,$9D,$D0,$09,$A9,$01,$9D,$10
    .byte $08,$BD,$70,$09,$29,$8F,$09,$A0,$9D,$70,$09
B1E4_A1E2:
    RTS                         ; A1E2
    .byte $ED,$A1,$10,$02,$00,$00,$00,$00,$29,$2A,$BD,$40,$08,$C9,$50,$90
    .byte $1C,$BD,$70,$08,$C9,$10,$90,$15,$A9,$FE,$9D,$20,$09,$A9,$FF,$9D
    .byte $30,$09,$A9,$FE,$9D,$50,$09,$A9,$FF,$9D,$60,$09,$60,$20,$51,$A7
    .byte $A9,$00,$9D,$D0,$09,$A9,$00,$9D,$10,$08,$BD,$70,$09,$29,$8F,$09
    .byte $80,$9D,$70,$09,$60,$2A,$A2,$2C,$A2,$30,$A2,$78,$A2,$39,$A2,$10
    .byte $01,$00,$00,$00,$00,$FF
    INC $0571                   ; A239
    LDA $0571                   ; A23C
    CMP $0577                   ; A23F
    BCC B1E4_A277               ; A242
    LDA #$00                    ; A244
    STA $0571                   ; A246
    LDA #$F0                    ; A249
    STA EVTYPosiL,X             ; A24B
    JSR B1E4_A766               ; A24E
    LDA RandomSeed              ; A251
    AND #$0F                    ; A253
    ASL A                       ; A255
    TAY                         ; A256
    LDA B1E4_A780,Y             ; A257
    STA EVTXPosiL,X             ; A25A
    LDA B1E4_A781,Y             ; A25D
    STA $0577                   ; A260
    LDA #$03                    ; A263
    STA $09D0,X                 ; A265
    LDA #$01                    ; A268
    STA $0810,X                 ; A26A
    LDA EVTConvert,X            ; A26D
    AND #$8F                    ; A270
    ORA #$A0                    ; A272
    STA EVTConvert,X            ; A274
B1E4_A277:
    RTS                         ; A277
    .byte $84,$A2,$10,$04,$00,$00,$00,$00,$2B,$2C,$2D,$2E
    LDA EVTYPosiL,X             ; A284
    CMP #$40                    ; A287
    BCC B1E4_A296               ; A289
    LDA #$FF                    ; A28B
    STA $0920,X                 ; A28D
    LDA #$FF                    ; A290
    STA $0930,X                 ; A292
    RTS                         ; A295
B1E4_A296:
    JSR B1E4_A751               ; A296
    LDA #$00                    ; A299
    STA $09D0,X                 ; A29B
    LDA #$00                    ; A29E
    STA $0810,X                 ; A2A0
    LDA EVTConvert,X            ; A2A3
    AND #$8F                    ; A2A6
    ORA #$80                    ; A2A8
    STA EVTConvert,X            ; A2AA
    RTS                         ; A2AD
    .byte $B0,$A2,$B2,$A2,$B6,$A2,$FE,$A2,$BF,$A2,$10,$01,$00,$00,$00,$00
    .byte $FF
    INC $0572                   ; A2BF
    LDA $0572                   ; A2C2
    CMP $0578                   ; A2C5
    BCC B1E4_A2FD               ; A2C8
    LDA #$00                    ; A2CA
    STA $0572                   ; A2CC
    LDA #$F0                    ; A2CF
    STA EVTYPosiL,X             ; A2D1
    JSR B1E4_A766               ; A2D4
    LDA RandomSeed              ; A2D7
    AND #$0F                    ; A2D9
    ASL A                       ; A2DB
    TAY                         ; A2DC
    LDA B1E4_A78C,Y             ; A2DD
    STA EVTXPosiL,X             ; A2E0
    LDA B1E4_A78D,Y             ; A2E3
    STA $0578                   ; A2E6
    LDA #$04                    ; A2E9
    STA $09D0,X                 ; A2EB
    LDA #$01                    ; A2EE
    STA $0810,X                 ; A2F0
    LDA EVTConvert,X            ; A2F3
    AND #$8F                    ; A2F6
    ORA #$A0                    ; A2F8
    STA EVTConvert,X            ; A2FA
B1E4_A2FD:
    RTS                         ; A2FD
    .byte $0A,$A3,$10,$04,$00,$00,$00,$00,$19,$1A,$1B,$1C
    LDA EVTYPosiL,X             ; A30A
    CMP #$50                    ; A30D
    BCC B1E4_A321               ; A30F
    LDA #$80                    ; A311
    STA $0910,X                 ; A313
    LDA #$FF                    ; A316
    STA $0920,X                 ; A318
    LDA #$FF                    ; A31B
    STA $0930,X                 ; A31D
    RTS                         ; A320
B1E4_A321:
    JSR B1E4_A751               ; A321
    LDA #$00                    ; A324
    STA $09D0,X                 ; A326
    LDA #$00                    ; A329
    STA $0810,X                 ; A32B
    LDA EVTConvert,X            ; A32E
    AND #$8F                    ; A331
    ORA #$80                    ; A333
    STA EVTConvert,X            ; A335
    RTS                         ; A338
    .byte $3B,$A3,$3D,$A3,$41,$A3,$7C,$A3,$4A,$A3,$10,$01,$00,$00,$00,$00
    .byte $FF
    INC $0573                   ; A34A
    LDA $0573                   ; A34D
    CMP $0588                   ; A350
    BCC B1E4_A37B               ; A353
    LDA #$00                    ; A355
    STA $0573                   ; A357
    LDA #$F0                    ; A35A
    STA EVTXPosiL,X             ; A35C
    JSR B1E4_A772               ; A35F
    LDA RandomSeed              ; A362
    STA EVTYPosiL,X             ; A364
    LDA #$05                    ; A367
    STA $09D0,X                 ; A369
    LDA #$01                    ; A36C
    STA $0810,X                 ; A36E
    LDA EVTConvert,X            ; A371
    AND #$8F                    ; A374
    ORA #$A0                    ; A376
    STA EVTConvert,X            ; A378
B1E4_A37B:
    RTS                         ; A37B
    .byte $88,$A3,$10,$04,$00,$00,$00,$00,$1D,$1E,$1F,$20
    LDA EVTXPosiL,X             ; A388
    CMP #$10                    ; A38B
    BCC B1E4_A39F               ; A38D
    LDA #$40                    ; A38F
    STA $0940,X                 ; A391
    LDA #$FF                    ; A394
    STA $0950,X                 ; A396
    LDA #$FF                    ; A399
    STA $0960,X                 ; A39B
    RTS                         ; A39E
B1E4_A39F:
    JSR B1E4_A751               ; A39F
    LDA #$00                    ; A3A2
    STA $09D0,X                 ; A3A4
    LDA #$00                    ; A3A7
    STA $0810,X                 ; A3A9
    LDA EVTConvert,X            ; A3AC
    AND #$8F                    ; A3AF
    ORA #$80                    ; A3B1
    STA EVTConvert,X            ; A3B3
    RTS                         ; A3B6
    .byte $B9,$A3,$BB,$A3,$BF,$A3,$FA,$A3,$C8,$A3,$10,$01,$00,$00,$00,$00
    .byte $FF
    INC $0575                   ; A3C8
    LDA $0575                   ; A3CB
    CMP $0589                   ; A3CE
    BCC B1E4_A3F9               ; A3D1
    LDA #$00                    ; A3D3
    STA $0575                   ; A3D5
    JSR B1E4_A758               ; A3D8
    LDA RandomSeed              ; A3DB
    STA EVTXPosiL,X             ; A3DD
    LDA #$30                    ; A3E0
    STA EVTYPosiL,X             ; A3E2
    LDA #$07                    ; A3E5
    STA $09D0,X                 ; A3E7
    LDA #$01                    ; A3EA
    STA $0810,X                 ; A3EC
    LDA EVTConvert,X            ; A3EF
    AND #$8F                    ; A3F2
    ORA #$A0                    ; A3F4
    STA EVTConvert,X            ; A3F6
B1E4_A3F9:
    RTS                         ; A3F9
    .byte $06,$A4,$10,$04,$00,$00,$00,$00,$11,$12,$13,$14
    LDA EVTYPosiL,X             ; A406
    CMP #$F0                    ; A409
    BCS B1E4_A42F               ; A40B
    LDA EVTXPosiL,X             ; A40D
    CMP #$F0                    ; A410
    BCS B1E4_A42F               ; A412
    LDA #$D0                    ; A414
    STA $0910,X                 ; A416
    LDA #$00                    ; A419
    STA $0920,X                 ; A41B
    STA $0930,X                 ; A41E
    LDA #$40                    ; A421
    STA $0940,X                 ; A423
    LDA #$00                    ; A426
    STA $0950,X                 ; A428
    STA $0960,X                 ; A42B
    RTS                         ; A42E
B1E4_A42F:
    JSR B1E4_A751               ; A42F
    LDA #$00                    ; A432
    STA $09D0,X                 ; A434
    LDA #$00                    ; A437
    STA $0810,X                 ; A439
    LDA EVTConvert,X            ; A43C
    AND #$8F                    ; A43F
    ORA #$80                    ; A441
    STA EVTConvert,X            ; A443
    RTS                         ; A446
    .byte $49,$A4,$4B,$A4,$4F,$A4,$8E,$A4,$58,$A4,$10,$01,$00,$00,$00,$00
    .byte $FF
    INC $0574                   ; A458
    LDA $0574                   ; A45B
    CMP $058B                   ; A45E
    BCC B1E4_A48D               ; A461
    LDA #$00                    ; A463
    STA $0574                   ; A465
B1E4_A468:
    JSR B1E4_A758               ; A468
    LDA RandomSeed              ; A46B
    CMP #$60                    ; A46D
    BCC B1E4_A468               ; A46F
    STA EVTXPosiL,X             ; A471
    LDA #$F0                    ; A474
    STA EVTYPosiL,X             ; A476
    LDA #$06                    ; A479
    STA $09D0,X                 ; A47B
    LDA #$01                    ; A47E
    STA $0810,X                 ; A480
    LDA EVTConvert,X            ; A483
    AND #$8F                    ; A486
    ORA #$A0                    ; A488
    STA EVTConvert,X            ; A48A
B1E4_A48D:
    RTS                         ; A48D
    .byte $97,$A4,$10,$01,$00,$00,$00,$00,$21
    LDA EVTYPosiL,X             ; A497
    CMP #$50                    ; A49A
    BCC B1E4_A4D4               ; A49C
    LDA EVTXPosiL,X             ; A49E
    CMP #$10                    ; A4A1
    BCC B1E4_A4D4               ; A4A3
    LDA $0581                   ; A4A5
    BNE B1E4_A4C9               ; A4A8
    LDA #$D0                    ; A4AA
    STA $0910,X                 ; A4AC
    LDA #$FF                    ; A4AF
    STA $0920,X                 ; A4B1
    LDA #$FF                    ; A4B4
    STA $0930,X                 ; A4B6
    LDA #$D0                    ; A4B9
    STA $0940,X                 ; A4BB
    LDA #$FF                    ; A4BE
    STA $0950,X                 ; A4C0
    LDA #$FF                    ; A4C3
    STA $0960,X                 ; A4C5
    RTS                         ; A4C8
B1E4_A4C9:
    LDA #$02                    ; A4C9
    STA $0580                   ; A4CB
    JSR B1E4_AB71               ; A4CE
    JSR B1E4_AB06               ; A4D1
B1E4_A4D4:
    JSR B1E4_A751               ; A4D4
    LDA #$00                    ; A4D7
    STA $09D0,X                 ; A4D9
    STA $0581                   ; A4DC
    LDA #$00                    ; A4DF
    STA $0810,X                 ; A4E1
    LDA EVTConvert,X            ; A4E4
    AND #$8F                    ; A4E7
    ORA #$80                    ; A4E9
    STA EVTConvert,X            ; A4EB
    RTS                         ; A4EE
    .byte $F1,$A4,$F3,$A4,$F7,$A4,$36,$A5,$00,$A5,$10,$01,$00,$00,$00,$00
    .byte $FF
    INC $0582                   ; A500
    LDA $0582                   ; A503
    CMP $058C                   ; A506
    BCC B1E4_A535               ; A509
    LDA #$00                    ; A50B
    STA $0582                   ; A50D
B1E4_A510:
    JSR B1E4_A758               ; A510
    LDA RandomSeed              ; A513
    CMP #$C0                    ; A515
    BCS B1E4_A510               ; A517
    STA EVTXPosiL,X             ; A519
    LDA #$F0                    ; A51C
    STA EVTYPosiL,X             ; A51E
    LDA #$09                    ; A521
    STA $09D0,X                 ; A523
    LDA #$01                    ; A526
    STA $0810,X                 ; A528
    LDA EVTConvert,X            ; A52B
    AND #$8F                    ; A52E
    ORA #$A0                    ; A530
    STA EVTConvert,X            ; A532
B1E4_A535:
    RTS                         ; A535
    .byte $3F,$A5,$10,$01,$00,$00,$00,$00,$22
    LDA EVTYPosiL,X             ; A53F
    CMP #$58                    ; A542
    BCC B1E4_A57C               ; A544
    LDA EVTXPosiL,X             ; A546
    CMP #$F0                    ; A549
    BCS B1E4_A57C               ; A54B
    LDA $0583                   ; A54D
    BNE B1E4_A571               ; A550
    LDA #$D0                    ; A552
    STA $0910,X                 ; A554
    LDA #$FF                    ; A557
    STA $0920,X                 ; A559
    LDA #$FF                    ; A55C
    STA $0930,X                 ; A55E
    LDA #$20                    ; A561
    STA $0940,X                 ; A563
    LDA #$00                    ; A566
    STA $0950,X                 ; A568
    LDA #$00                    ; A56B
    STA $0960,X                 ; A56D
    RTS                         ; A570
B1E4_A571:
    LDA #$05                    ; A571
    STA $0580                   ; A573
    JSR B1E4_AB71               ; A576
    JSR B1E4_AB06               ; A579
B1E4_A57C:
    JSR B1E4_A751               ; A57C
    LDA #$00                    ; A57F
    STA $09D0,X                 ; A581
    STA $0583                   ; A584
    LDA #$00                    ; A587
    STA $0810,X                 ; A589
    LDA EVTConvert,X            ; A58C
    AND #$8F                    ; A58F
    ORA #$80                    ; A591
    STA EVTConvert,X            ; A593
    RTS                         ; A596
    .byte $99,$A5,$9B,$A5,$9F,$A5,$D1,$A5,$A8,$A5,$10,$01,$00,$00,$00,$00
    .byte $FF
    INC $0584                   ; A5A8
    LDA $0584                   ; A5AB
    CMP #$FF                    ; A5AE
    BCC B1E4_A5D0               ; A5B0
    LDA #$00                    ; A5B2
    STA $0584                   ; A5B4
    LDA #$F0                    ; A5B7
    STA EVTXPosiL,X             ; A5B9
    LDA #$30                    ; A5BC
    STA EVTYPosiL,X             ; A5BE
    LDA #$01                    ; A5C1
    STA $0810,X                 ; A5C3
    LDA EVTConvert,X            ; A5C6
    AND #$8F                    ; A5C9
    ORA #$A0                    ; A5CB
    STA EVTConvert,X            ; A5CD
B1E4_A5D0:
    RTS                         ; A5D0
    .byte $DB,$A5,$10,$02,$00,$00,$00,$00,$23,$24
    LDA EVTXPosiL,X             ; A5DB
    CMP #$10                    ; A5DE
    BCC B1E4_A5F2               ; A5E0
    LDA #$50                    ; A5E2
    STA $0940,X                 ; A5E4
    LDA #$FF                    ; A5E7
    STA $0950,X                 ; A5E9
    LDA #$FF                    ; A5EC
    STA $0960,X                 ; A5EE
    RTS                         ; A5F1
B1E4_A5F2:
    JSR B1E4_A751               ; A5F2
    LDA #$00                    ; A5F5
    STA $0810,X                 ; A5F7
    LDA EVTConvert,X            ; A5FA
    AND #$8F                    ; A5FD
    ORA #$80                    ; A5FF
    STA EVTConvert,X            ; A601
    RTS                         ; A604
    .byte $07,$A6,$09,$A6,$0D,$A6,$48,$A6,$16,$A6,$10,$01,$00,$00,$00,$00
    .byte $FF
    INC $0576                   ; A616
    LDA $0576                   ; A619
    CMP $058A                   ; A61C
    BCC B1E4_A647               ; A61F
    LDA #$00                    ; A621
    STA $0576                   ; A623
    JSR B1E4_A758               ; A626
    LDA RandomSeed              ; A629
    STA EVTXPosiL,X             ; A62B
    LDA #$F0                    ; A62E
    STA EVTYPosiL,X             ; A630
    LDA #$08                    ; A633
    STA $09D0,X                 ; A635
    LDA #$01                    ; A638
    STA $0810,X                 ; A63A
    LDA EVTConvert,X            ; A63D
    AND #$8F                    ; A640
    ORA #$A0                    ; A642
    STA EVTConvert,X            ; A644
B1E4_A647:
    RTS                         ; A647
    .byte $54,$A6,$10,$04,$00,$00,$00,$00,$15,$16,$17,$18
    LDA EVTYPosiL,X             ; A654
    CMP #$50                    ; A657
    BCC B1E4_A681               ; A659
    LDA EVTXPosiL,X             ; A65B
    CMP #$05                    ; A65E
    BCC B1E4_A681               ; A660
    LDA #$80                    ; A662
    STA $0910,X                 ; A664
    LDA #$FF                    ; A667
    STA $0920,X                 ; A669
    LDA #$FF                    ; A66C
    STA $0930,X                 ; A66E
    LDA #$80                    ; A671
    STA $0940,X                 ; A673
    LDA #$FF                    ; A676
    STA $0950,X                 ; A678
    LDA #$FF                    ; A67B
    STA $0960,X                 ; A67D
    RTS                         ; A680
B1E4_A681:
    JSR B1E4_A751               ; A681
    LDA #$00                    ; A684
    STA $09D0,X                 ; A686
    LDA #$00                    ; A689
    STA $0810,X                 ; A68B
    LDA EVTConvert,X            ; A68E
    AND #$8F                    ; A691
    ORA #$80                    ; A693
    STA EVTConvert,X            ; A695
    RTS                         ; A698
    .byte $9B,$A6,$9D,$A6,$9F,$A6,$A8,$A6,$10,$01,$00,$00,$00,$00,$10
    LDA $3F                     ; A6A8
    BNE B1E4_A6B0               ; A6AA
    JSR ClearObject             ; A6AC
    RTS                         ; A6AF
B1E4_A6B0:
    LDA #$80                    ; A6B0
    STA EVTSpeed,X              ; A6B2
    LDA #$88                    ; A6B5
    STA EVTDispY,X              ; A6B7
    LDA #$80                    ; A6BA
    STA EVTDispX,X              ; A6BC
    LDA $08B0,X                 ; A6BF
    CMP #$FF                    ; A6C2
    BEQ B1E4_A6CA               ; A6C4
    LDA #$80                    ; A6C6
    STA $3F                     ; A6C8
B1E4_A6CA:
    RTS                         ; A6CA
    .byte $CD,$A6,$CF,$A6,$D3,$A6,$16,$A7,$DC,$A6,$10,$01,$00,$00,$00,$00
    .byte $FF
    LDA $058D                   ; A6DC
    BEQ B1E4_A715               ; A6DF
    .byte $A5,$26,$29,$0F,$D0,$2E,$EE,$8F,$05,$AD,$8F,$05,$CD,$90,$05,$90
    .byte $23,$A9,$00,$8D,$8F,$05,$A9,$08,$9D,$70,$08,$A9,$88,$9D,$40,$08
    .byte $A9,$05,$9D,$D0,$09,$A9,$01,$9D,$10,$08,$BD,$70,$09,$29,$8F,$09
    .byte $A0,$9D,$70,$09
B1E4_A715:
    RTS                         ; A715
    .byte $22,$A7,$10,$04,$00,$00,$00,$00,$25,$26,$27,$28,$BD,$70,$08,$C9
    .byte $F0,$B0,$10,$A9,$60,$9D,$40,$09,$A9,$00,$9D,$50,$09,$A9,$00,$9D
    .byte $60,$09,$60,$20,$51,$A7,$A9,$00,$9D,$D0,$09,$A9,$00,$9D,$10,$08
    .byte $BD,$70,$09,$29,$8F,$09,$80,$9D,$70,$09,$60
B1E4_A751:
    JSR StopObjectX             ; A751
    JSR StopObjectY             ; A754
    RTS                         ; A757
B1E4_A758:
    JSR RandomNext              ; A758
    LDA RandomSeed              ; A75B
    CMP #$20                    ; A75D
    BCC B1E4_A758               ; A75F
    CMP #$F0                    ; A761
    BCS B1E4_A758               ; A763
    RTS                         ; A765
B1E4_A766:
    JSR RandomNext              ; A766
    LDA RandomSeed              ; A769
    AND #$0F                    ; A76B
    CMP #$06                    ; A76D
    BCS B1E4_A766               ; A76F
    RTS                         ; A771
B1E4_A772:
    JSR RandomNext              ; A772
    LDA RandomSeed              ; A775
    CMP #$50                    ; A777
    BCC B1E4_A772               ; A779
    CMP #$F0                    ; A77B
    BCS B1E4_A772               ; A77D
    RTS                         ; A77F
B1E4_A780:
    .byte $10
B1E4_A781:
    .byte $10,$40,$20,$70,$30,$A0,$40,$D0,$50,$D0,$50
B1E4_A78C:
    .byte $28
B1E4_A78D:
    .byte $55,$58,$60,$88,$75,$B8,$45,$E8,$F5,$28,$55
B1E4_A798:
    RTS                         ; A798
B1E4_A799:
    LDA $0579                   ; A799
    BNE B1E4_A798               ; A79C
    LDA $09E0,X                 ; A79E
    AND #$40                    ; A7A1
    BEQ B1E4_A798               ; A7A3
    LDA $09E0,X                 ; A7A5
    AND #$3F                    ; A7A8
    TAY                         ; A7AA
    LDA $09D0,Y                 ; A7AB
    AND #$0F                    ; A7AE
    CMP #$06                    ; A7B0
    BNE B1E4_A7C4               ; A7B2
    .byte $A9,$12,$8D,$DF,$0C,$A9,$00,$8D,$79,$05,$A9,$01,$8D,$81,$05,$60
B1E4_A7C4:
    CMP #$09                    ; A7C4
    BNE B1E4_A7D8               ; A7C6
    LDA #$12                    ; A7C8
    STA $0CDF                   ; A7CA
    LDA #$00                    ; A7CD
    STA $0579                   ; A7CF
    LDA #$01                    ; A7D2
    STA $0583                   ; A7D4
    RTS                         ; A7D7
B1E4_A7D8:
    LDA #$14                    ; A7D8
    STA $0CDF                   ; A7DA
    DEC $057B                   ; A7DD
    JSR B1E4_AAC5               ; A7E0
    LDA #$01                    ; A7E3
    STA $0579                   ; A7E5
    RTS                         ; A7E8
    LDA StateMajor              ; A7E9
    AND #$0F                    ; A7EB
    JSR JumpTableA              ; A7ED
    .word State40               ; A7F0
    .word State41               ; A7F2
    .word State42               ; A7F4
    .word State43               ; A7F6
    .word State44               ; A7F8
State40:
    LDA #$A8                    ; A7FA
    STA PPUCTRL_Shadow          ; A7FC
    LDA PPUMASK_Shadow          ; A7FE
    ORA #$1E                    ; A800
    STA PPUMASK_Shadow          ; A802
    LDA #$40                    ; A804
    STA Reg2010_Shadow          ; A806
    LDA #$00                    ; A808
    STA $0CDF                   ; A80A
    LDA #$03                    ; A80D
    STA $057B                   ; A80F
    LDA #$00                    ; A812
    JSR B1E4_AAF9               ; A814
    LDA #$41                    ; A817
    JSR SetStateMajor           ; A819
    RTS                         ; A81C
State41:
    LDA #$00                    ; A81D
    STA $52                     ; A81F
    JSR LoadStage               ; A821
    LDA #$00                    ; A824
    STA $55                     ; A826
    STA $58                     ; A828
    STA $59                     ; A82A
    JSR B1E4_A86C               ; A82C
    JSR B1E4_AA51               ; A82F
    JSR B1E4_AAC5               ; A832
    JSR B1E4_AB06               ; A835
    JSR B1E4_ABD4               ; A838
    LDA #$42                    ; A83B
    JSR SetStateMajor           ; A83D
    RTS                         ; A840
State42:
    LDA $058E                   ; A841
    BEQ B1E4_A85B               ; A844
    JSR ClearAllObjects         ; A846
    LDA $057B                   ; A849
    BEQ B1E4_A854               ; A84C
    LDA #$41                    ; A84E
    JSR SetStateMajor           ; A850
    RTS                         ; A853
B1E4_A854:
    JSR B1E4_ACE1               ; A854
    JSR B1E4_AD06               ; A857
    RTS                         ; A85A
B1E4_A85B:
    LDA $0593                   ; A85B
    BNE B1E4_A863               ; A85E
    JSR HandlePause             ; A860
B1E4_A863:
    JSR B1E4_ABD4               ; A863
    JSR B1E4_AA7F               ; A866
    RTS                         ; A869
State43:
    RTS                         ; A86A
State44:
    RTS                         ; A86B
B1E4_A86C:
    JSR B1E4_A88E               ; A86C
    JSR B1E4_A948               ; A86F
    JSR B1E4_A8B8               ; A872
    JSR B1E4_A8DC               ; A875
    JSR B1E4_A900               ; A878
    JSR B1E4_A924               ; A87B
    JSR B1E4_A9AF               ; A87E
    JSR B1E4_A9D3               ; A881
    JSR B1E4_A96C               ; A884
    JSR B1E4_A990               ; A887
    JSR B1E4_A9F7               ; A88A
    RTS                         ; A88D
B1E4_A88E:
    LDA #$00                    ; A88E
    STA $0C02                   ; A890
    LDA #$80                    ; A893
    STA $0C06                   ; A895
    LDA #$00                    ; A898
    STA $0C07                   ; A89A
    LDA #$88                    ; A89D
    STA $0C08                   ; A89F
    LDA #$00                    ; A8A2
    STA $0C09                   ; A8A4
    LDA #$02                    ; A8A7
    STA $0C10                   ; A8A9
    LDA #$01                    ; A8AC
    STA $0C0A                   ; A8AE
    JSR B1E4_AA1B               ; A8B1
    JSR SpawnObjectSlot0        ; A8B4
    RTS                         ; A8B7
B1E4_A8B8:
    LDA #$02                    ; A8B8
    STA $0C02                   ; A8BA
    LDA #$00                    ; A8BD
    STA $0C06                   ; A8BF
    STA $0C07                   ; A8C2
    STA $0C08                   ; A8C5
    STA $0C09                   ; A8C8
    LDA #$6A                    ; A8CB
    STA $0C10                   ; A8CD
    LDA #$02                    ; A8D0
    STA $0C0A                   ; A8D2
    JSR B1E4_AA1B               ; A8D5
    JSR SpawnObjectSlots1to13   ; A8D8
    RTS                         ; A8DB
B1E4_A8DC:
    LDA #$03                    ; A8DC
    STA $0C02                   ; A8DE
    LDA #$00                    ; A8E1
    STA $0C06                   ; A8E3
    STA $0C07                   ; A8E6
    STA $0C08                   ; A8E9
    STA $0C09                   ; A8EC
    LDA #$6A                    ; A8EF
    STA $0C10                   ; A8F1
    LDA #$03                    ; A8F4
    STA $0C0A                   ; A8F6
    JSR B1E4_AA1B               ; A8F9
    JSR SpawnObjectSlots1to13   ; A8FC
    RTS                         ; A8FF
B1E4_A900:
    LDA #$04                    ; A900
    STA $0C02                   ; A902
    LDA #$00                    ; A905
    STA $0C06                   ; A907
    STA $0C07                   ; A90A
    STA $0C08                   ; A90D
    STA $0C09                   ; A910
    LDA #$4A                    ; A913
    STA $0C10                   ; A915
    LDA #$04                    ; A918
    STA $0C0A                   ; A91A
    JSR B1E4_AA1B               ; A91D
    JSR SpawnObjectSlots1to13   ; A920
    RTS                         ; A923
B1E4_A924:
    LDA #$05                    ; A924
    STA $0C02                   ; A926
    LDA #$00                    ; A929
    STA $0C06                   ; A92B
    STA $0C07                   ; A92E
    STA $0C08                   ; A931
    STA $0C09                   ; A934
    LDA #$4A                    ; A937
    STA $0C10                   ; A939
    LDA #$05                    ; A93C
    STA $0C0A                   ; A93E
    JSR B1E4_AA1B               ; A941
    JSR SpawnObjectSlots1to13   ; A944
    RTS                         ; A947
B1E4_A948:
    LDA #$01                    ; A948
    STA $0C02                   ; A94A
    LDA #$00                    ; A94D
    STA $0C06                   ; A94F
    STA $0C07                   ; A952
    STA $0C08                   ; A955
    STA $0C09                   ; A958
    LDA #$4A                    ; A95B
    STA $0C10                   ; A95D
    LDA #$06                    ; A960
    STA $0C0A                   ; A962
    JSR B1E4_AA1B               ; A965
    JSR SpawnObjectSlots1to13   ; A968
    RTS                         ; A96B
B1E4_A96C:
    LDA #$08                    ; A96C
    STA $0C02                   ; A96E
    LDA #$00                    ; A971
    STA $0C06                   ; A973
    STA $0C07                   ; A976
    STA $0C08                   ; A979
    STA $0C09                   ; A97C
    LDA #$4A                    ; A97F
    STA $0C10                   ; A981
    LDA #$09                    ; A984
    STA $0C0A                   ; A986
    JSR B1E4_AA1B               ; A989
    JSR SpawnObjectSlots1to13   ; A98C
    RTS                         ; A98F
B1E4_A990:
    LDA #$09                    ; A990
    STA $0C02                   ; A992
    LDA #$00                    ; A995
    STA $0C06                   ; A997
    STA $0C07                   ; A99A
    STA $0C08                   ; A99D
    STA $0C09                   ; A9A0
    LDA #$4A                    ; A9A3
    STA $0C10                   ; A9A5
    JSR B1E4_AA1B               ; A9A8
    JSR SpawnObjectSlots1to13   ; A9AB
    RTS                         ; A9AE
B1E4_A9AF:
    LDA #$06                    ; A9AF
    STA $0C02                   ; A9B1
    LDA #$00                    ; A9B4
    STA $0C06                   ; A9B6
    STA $0C07                   ; A9B9
    STA $0C08                   ; A9BC
    STA $0C09                   ; A9BF
    LDA #$2A                    ; A9C2
    STA $0C10                   ; A9C4
    LDA #$07                    ; A9C7
    STA $0C0A                   ; A9C9
    JSR B1E4_AA1B               ; A9CC
    JSR SpawnObjectSlots1to13   ; A9CF
    RTS                         ; A9D2
B1E4_A9D3:
    LDA #$07                    ; A9D3
    STA $0C02                   ; A9D5
    LDA #$00                    ; A9D8
    STA $0C06                   ; A9DA
    STA $0C07                   ; A9DD
    STA $0C08                   ; A9E0
    STA $0C09                   ; A9E3
    LDA #$2A                    ; A9E6
    STA $0C10                   ; A9E8
    LDA #$08                    ; A9EB
    STA $0C0A                   ; A9ED
    JSR B1E4_AA1B               ; A9F0
    JSR SpawnObjectSlots1to13   ; A9F3
    RTS                         ; A9F6
B1E4_A9F7:
    LDA #$0B                    ; A9F7
    STA $0C02                   ; A9F9
    LDA #$00                    ; A9FC
    STA $0C06                   ; A9FE
    STA $0C07                   ; AA01
    STA $0C08                   ; AA04
    STA $0C09                   ; AA07
    LDA #$4A                    ; AA0A
    STA $0C10                   ; AA0C
    LDA #$05                    ; AA0F
    STA $0C0A                   ; AA11
    JSR B1E4_AA1B               ; AA14
    JSR SpawnObjectSlots1to13   ; AA17
    RTS                         ; AA1A
B1E4_AA1B:
    LDA #$00                    ; AA1B
    STA $0C03                   ; AA1D
    LDA #$00                    ; AA20
    STA $0C04                   ; AA22
    LDA #$00                    ; AA25
    STA $0C05                   ; AA27
    LDA #$00                    ; AA2A
    STA $0C0B                   ; AA2C
    LDA #$FF                    ; AA2F
    STA $0C0C                   ; AA31
    LDA #$00                    ; AA34
    STA $0C0D                   ; AA36
    LDA #$08                    ; AA39
    STA $0C0E                   ; AA3B
    LDA #$0A                    ; AA3E
    STA $0C0F                   ; AA40
    LDA #$00                    ; AA43
    STA $0C11                   ; AA45
    LDA #$02                    ; AA48
    STA $04                     ; AA4A
    LDA #$0C                    ; AA4C
    STA $05                     ; AA4E
    RTS                         ; AA50
B1E4_AA51:
    LDA #$00                    ; AA51
    STA $056F                   ; AA53
    STA $0570                   ; AA56
    STA $0571                   ; AA59
    STA $0572                   ; AA5C
    STA $0579                   ; AA5F
    STA $058E                   ; AA62
    STA $0593                   ; AA65
    STA $057A                   ; AA68
    STA $0581                   ; AA6B
    RTS                         ; AA6E
B1E4_AA6F:
    .byte $02
B1E4_AA70:
    .byte $21
B1E4_AA71:
    .byte $01
B1E4_AA72:
    .byte $11
B1E4_AA73:
    .byte $2C
B1E4_AA74:
    .byte $20
B1E4_AA75:
    .byte $12
B1E4_AA76:
    .byte $3C,$02,$21,$11,$01,$20,$2C,$3C,$12
B1E4_AA7F:
    LDA FrameCounter            ; AA7F
    AND #$0F                    ; AA81
    BNE B1E4_AA8D               ; AA83
    LDA $057A                   ; AA85
    EOR #$01                    ; AA88
    STA $057A                   ; AA8A
B1E4_AA8D:
    LDA $057A                   ; AA8D
    ASL A                       ; AA90
    ASL A                       ; AA91
    ASL A                       ; AA92
    TAY                         ; AA93
    LDA B1E4_AA6F,Y             ; AA94
    STA $0401                   ; AA97
    LDA B1E4_AA70,Y             ; AA9A
    STA $0402                   ; AA9D
    LDA B1E4_AA71,Y             ; AAA0
    STA $0403                   ; AAA3
    LDA B1E4_AA72,Y             ; AAA6
    STA $0420                   ; AAA9
    LDA B1E4_AA73,Y             ; AAAC
    STA $0421                   ; AAAF
    LDA B1E4_AA74,Y             ; AAB2
    STA $0422                   ; AAB5
    LDA B1E4_AA75,Y             ; AAB8
    STA $0423                   ; AABB
    LDA B1E4_AA76,Y             ; AABE
    STA $0440                   ; AAC1
    RTS                         ; AAC4
B1E4_AAC5:
    LDA $057B                   ; AAC5
    ASL A                       ; AAC8
    TAY                         ; AAC9
    LDA B1E4_AAF1,Y             ; AACA
    STA $05                     ; AACD
    LDA B1E4_AAF2,Y             ; AACF
    STA $04                     ; AAD2
    LDA #$C6                    ; AAD4
    STA $02                     ; AAD6
    LDA #$00                    ; AAD8
    STA $03                     ; AADA
    LDA #$05                    ; AADC
    STA $06                     ; AADE
    LDA #$01                    ; AAE0
    STA $07                     ; AAE2
    JSR QueueScreenBlockX2      ; AAE4
    LDA NMIFlag                 ; AAE7
    AND #$7F                    ; AAE9
    STA NMIFlag                 ; AAEB
    JSR WaitNMI                 ; AAED
    RTS                         ; AAF0
B1E4_AAF1:
    .byte $08
B1E4_AAF2:
    .byte $1E,$08,$14,$08,$0A,$08,$00
B1E4_AAF9:
    STA $057C                   ; AAF9
    STA $057D                   ; AAFC
    STA $057E                   ; AAFF
    STA $057F                   ; AB02
    RTS                         ; AB05
B1E4_AB06:
    LDA $057C                   ; AB06
    ASL A                       ; AB09
    TAY                         ; AB0A
    LDA #$EE                    ; AB0B
    STA $02                     ; AB0D
    LDA #$00                    ; AB0F
    STA $03                     ; AB11
    JSR B1E4_AB47               ; AB13
    LDA $057D                   ; AB16
    ASL A                       ; AB19
    TAY                         ; AB1A
    LDA #$F0                    ; AB1B
    STA $02                     ; AB1D
    LDA #$00                    ; AB1F
    STA $03                     ; AB21
    JSR B1E4_AB47               ; AB23
    LDA $057E                   ; AB26
    ASL A                       ; AB29
    TAY                         ; AB2A
    LDA #$F2                    ; AB2B
    STA $02                     ; AB2D
    LDA #$00                    ; AB2F
    STA $03                     ; AB31
    JSR B1E4_AB47               ; AB33
    LDA $057F                   ; AB36
    ASL A                       ; AB39
    TAY                         ; AB3A
    LDA #$F4                    ; AB3B
    STA $02                     ; AB3D
    LDA #$00                    ; AB3F
    STA $03                     ; AB41
    JSR B1E4_AB47               ; AB43
    RTS                         ; AB46
B1E4_AB47:
    LDA B1E4_AB5D,Y             ; AB47
    STA $04                     ; AB4A
    LDA B1E4_AB5E,Y             ; AB4C
    STA $05                     ; AB4F
    LDA #$01                    ; AB51
    STA $06                     ; AB53
    LDA #$01                    ; AB55
    STA $07                     ; AB57
    JSR QueueScreenBlockX2      ; AB59
    RTS                         ; AB5C
B1E4_AB5D:
    .byte $80
B1E4_AB5E:
    .byte $08,$82,$08,$84,$08,$86,$08,$88,$08,$8A,$08,$8C,$08,$8E,$08,$90
    .byte $08,$92,$08
B1E4_AB71:
    LDA $0580                   ; AB71
    BEQ B1E4_ABB8               ; AB74
    LDA $057F                   ; AB76
    CMP #$09                    ; AB79
    BNE B1E4_ABB9               ; AB7B
    .byte $A9,$00,$8D,$7F,$05,$AD,$7E,$05,$C9,$09,$D0,$39,$A9,$00,$8D,$7E
    .byte $05,$AD,$7D,$05,$C9,$09,$D0,$36,$A9,$00,$8D,$7D,$05,$AD,$7C,$05
    .byte $C9,$09,$F0,$09,$EE,$7C,$05,$CE,$80,$05,$4C,$71,$AB,$A9,$09,$8D
    .byte $7C,$05,$8D,$7D,$05,$8D,$7E,$05,$8D,$7F,$05
B1E4_ABB8:
    RTS                         ; ABB8
B1E4_ABB9:
    INC $057F                   ; ABB9
    DEC $0580                   ; ABBC
    JMP B1E4_AB71               ; ABBF
    .byte $EE,$7E,$05,$CE,$80,$05,$4C,$71,$AB,$EE,$7D,$05,$CE,$80,$05,$4C
    .byte $71,$AB
B1E4_ABD4:
    LDA $057C                   ; ABD4
    BEQ B1E4_ABE2               ; ABD7
    .byte $A9,$04,$8D,$8D,$05,$20,$26,$AC,$60
B1E4_ABE2:
    LDA $057D                   ; ABE2
    BEQ B1E4_AC0D               ; ABE5
    .byte $C9,$04,$90,$09,$A9,$04,$8D,$8D,$05,$20,$26,$AC,$60,$AD,$7D,$05
    .byte $C9,$02,$F0,$09,$A9,$03,$8D,$8D,$05,$20,$26,$AC,$60,$A9,$02,$8D
    .byte $8D,$05,$20,$26,$AC,$60
B1E4_AC0D:
    LDA $057E                   ; AC0D
    CMP #$05                    ; AC10
    BCC B1E4_AC1D               ; AC12
    .byte $A9,$01,$8D,$8D,$05,$20,$26,$AC,$60
B1E4_AC1D:
    LDA #$00                    ; AC1D
    STA $058D                   ; AC1F
    JSR B1E4_AC26               ; AC22
    RTS                         ; AC25
B1E4_AC26:
    LDA $058D                   ; AC26
    ASL A                       ; AC29
    ASL A                       ; AC2A
    ASL A                       ; AC2B
    TAY                         ; AC2C
    LDA B1E4_AC58,Y             ; AC2D
    STA $0585                   ; AC30
    LDA B1E4_AC59,Y             ; AC33
    STA $0588                   ; AC36
    LDA B1E4_AC5A,Y             ; AC39
    STA $0589                   ; AC3C
    LDA B1E4_AC5B,Y             ; AC3F
    STA $058A                   ; AC42
    LDA B1E4_AC5C,Y             ; AC45
    STA $058B                   ; AC48
    LDA B1E4_AC5D,Y             ; AC4B
    STA $058C                   ; AC4E
    LDA B1E4_AC5E,Y             ; AC51
    STA $0590                   ; AC54
    RTS                         ; AC57
B1E4_AC58:
    .byte $FF
B1E4_AC59:
    .byte $A0
B1E4_AC5A:
    .byte $B0
B1E4_AC5B:
    .byte $D0
B1E4_AC5C:
    .byte $80
B1E4_AC5D:
    .byte $F0
B1E4_AC5E:
    .byte $98,$00,$F0,$90,$A6,$C8,$90,$F0,$D0,$00,$D8,$A0,$A0,$C0,$A0,$F0
    .byte $98,$00,$C0,$A0,$A0,$C0,$B0,$F0,$78,$00,$A0,$A0,$A0,$C0,$B0,$F0
    .byte $60,$00
    LDY #$00                    ; AC80
    LDA #$0A                    ; AC82
    STA $0C02                   ; AC84
    LDA #$00                    ; AC87
    STA $0C03                   ; AC89
    LDA #$00                    ; AC8C
    STA $0C04                   ; AC8E
    LDA #$00                    ; AC91
    STA $0C05                   ; AC93
    LDA #$88                    ; AC96
    STA $0C06                   ; AC98
    LDA #$00                    ; AC9B
    STA $0C07                   ; AC9D
    LDA #$80                    ; ACA0
    STA $0C08                   ; ACA2
    LDA #$00                    ; ACA5
    STA $0C09                   ; ACA7
    LDA #$00                    ; ACAA
    STA $0C0A                   ; ACAC
    LDA #$00                    ; ACAF
    STA $0C0B                   ; ACB1
    LDA #$FF                    ; ACB4
    STA $0C0C                   ; ACB6
    LDA #$00                    ; ACB9
    STA $0C0D                   ; ACBB
    LDA #$08                    ; ACBE
    STA $0C0E                   ; ACC0
    LDA #$0A                    ; ACC3
    STA $0C0F                   ; ACC5
    LDA #$02                    ; ACC8
    STA $0C10                   ; ACCA
    LDA #$00                    ; ACCD
    STA $0C11                   ; ACCF
    LDA #$02                    ; ACD2
    STA $04                     ; ACD4
    LDA #$0C                    ; ACD6
    STA $05                     ; ACD8
    JSR LEE13                   ; ACDA
    JSR SpawnObjectSlots1to13   ; ACDD
    RTS                         ; ACE0
B1E4_ACE1:
    LDA #$C0                    ; ACE1
    STA $04                     ; ACE3
    LDA #$08                    ; ACE5
    STA $05                     ; ACE7
    LDA #$D0                    ; ACE9
    STA $02                     ; ACEB
    LDA #$03                    ; ACED
    STA $03                     ; ACEF
    LDA #$0E                    ; ACF1
    STA $06                     ; ACF3
    LDA #$02                    ; ACF5
    STA $07                     ; ACF7
    JSR QueueScreenBlockX2      ; ACF9
    LDA NMIFlag                 ; ACFC
    AND #$7F                    ; ACFE
    STA NMIFlag                 ; AD00
    JSR WaitNMI                 ; AD02
    RTS                         ; AD05
B1E4_AD06:
    INC $0592                   ; AD06
    LDA $0592                   ; AD09
    CMP #$40                    ; AD0C
    BCC B1E4_AD13               ; AD0E
    JMP ReturnToMenu            ; AD10
B1E4_AD13:
    RTS                         ; AD13
    .incbin "baserom.bin", $3C8D14, $12EC   ; 0% read by CPU
