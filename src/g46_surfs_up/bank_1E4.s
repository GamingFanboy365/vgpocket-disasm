; Surfs Up -- bank $1E4, file $3C8000-$3C9FFF, CPU $A000-$BFFF
; code 2770 bytes, CPU data 431, graphics 0, untouched 5219
.segment "BANK_1E4"

    .byte $08
B1E4_A001:
    .addr B1E4_A019             ; A001
    .addr B1E4_A447             ; A003
    .addr B1E4_A191             ; A005
    .addr B1E4_A228             ; A007
    .addr B1E4_A2AE             ; A009
    .addr B1E4_A339             ; A00B
    .addr B1E4_A3B7             ; A00D
    .addr B1E4_A605             ; A00F
    .addr B1E4_A4EF             ; A011
    .addr B1E4_A597             ; A013
    .addr B1E4_A699             ; A015
    .addr B1E4_A6CB             ; A017
B1E4_A019:
    .addr B1E4_A01B             ; A019
B1E4_A01B:
    .addr B1E4_A01D             ; A01B
B1E4_A01D:
    .addr B1E4_A025             ; A01D
    .addr B1E4_A0EC             ; A01F
    .addr B1E4_A138             ; A021
    .addr B1E4_A15E             ; A023
B1E4_A025:
    .addr B1E4_A035             ; A025
    .byte $10,$02,$00,$00,$00,$00
B1E4_A02D:
    .byte $04,$05
B1E4_A02F:
    .byte $00,$01
B1E4_A031:
    .byte $02,$03,$06,$06
B1E4_A035:
    LDA $3F                     ; A035
    BEQ B1E4_A04F               ; A037
    LDA EVTAction,X             ; A039
    STA $0591                   ; A03C
    LDA #$03                    ; A03F
    STA EVTAction,X             ; A041
    LDA EVTConvert,X            ; A044
    AND #$8F                    ; A047
    ORA #$90                    ; A049
    STA EVTConvert,X            ; A04B
    RTS                         ; A04E
B1E4_A04F:
    JSR HandlePlayerHit         ; A04F
    LDA $0579                   ; A052
    BNE B1E4_A081               ; A055
    LDA PadPressed              ; A057
    AND #$80                    ; A059
    BEQ B1E4_A094               ; A05B
    LDA #<B1E4_A02D             ; A05D
    STA $0A00,X                 ; A05F
    LDA #>B1E4_A02D             ; A062
    STA $0A10,X                 ; A064
    LDA #$FE                    ; A067
    STA $0920,X                 ; A069
    LDA #$FF                    ; A06C
    STA $0930,X                 ; A06E
    LDA #$01                    ; A071
    STA EVTAction,X             ; A073
    LDA EVTConvert,X            ; A076
    AND #$8F                    ; A079
    ORA #$A0                    ; A07B
    STA EVTConvert,X            ; A07D
    RTS                         ; A080
B1E4_A081:
    JSR StopObjectXY            ; A081
    LDA #$02                    ; A084
    STA EVTAction,X             ; A086
    LDA EVTConvert,X            ; A089
    AND #$8F                    ; A08C
    ORA #$A0                    ; A08E
    STA EVTConvert,X            ; A090
    RTS                         ; A093
B1E4_A094:
    LDA PadHeld                 ; A094
    AND #$02                    ; A096
    BEQ B1E4_A0B9               ; A098
    LDA #<B1E4_A02F             ; A09A
    STA $0A00,X                 ; A09C
    LDA #>B1E4_A02F             ; A09F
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
    LDA #<B1E4_A031             ; A0BF
    STA $0A00,X                 ; A0C1
    LDA #>B1E4_A031             ; A0C4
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
    LDA #<B1E4_A02D             ; A0DE
    STA $0A00,X                 ; A0E0
    LDA #>B1E4_A02D             ; A0E3
    STA $0A10,X                 ; A0E5
    JSR StopObjectXY            ; A0E8
    RTS                         ; A0EB
B1E4_A0EC:
    .addr B1E4_A0F6             ; A0EC
    .byte $10,$02,$00,$00,$00,$00,$06,$06
B1E4_A0F6:
    LDA $3F                     ; A0F6
    BEQ B1E4_A110               ; A0F8
    LDA EVTAction,X             ; A0FA
    STA $0591                   ; A0FD
B1E4_A100:
    LDA #$03                    ; A100
B1E4_A102:
    STA EVTAction,X             ; A102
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
    STA EVTAction,X             ; A12A
    LDA EVTConvert,X            ; A12D
    AND #$8F                    ; A130
    ORA #$80                    ; A132
    STA EVTConvert,X            ; A134
    RTS                         ; A137
B1E4_A138:
    .addr B1E4_A14D             ; A138
    .byte $10,$0C,$00,$00,$00,$00,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$0E
    .byte $0F,$0E,$0F
B1E4_A14D:
    LDA #$01                    ; A14D
    STA $0593                   ; A14F
    JSR CheckAnimLastTick       ; A152
    BEQ B1E4_A158               ; A155
    RTS                         ; A157
B1E4_A158:
    LDA #$01                    ; A158
    STA $058E                   ; A15A
    RTS                         ; A15D
B1E4_A15E:
    .addr B1E4_A174             ; A15E
    .byte $10,$0C,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF
B1E4_A174:
    LDA EVTConvert,X            ; A174
    ORA #$10                    ; A177
    STA EVTConvert,X            ; A179
    LDA $3F                     ; A17C
    BNE B1E4_A190               ; A17E
    LDA $0591                   ; A180
    STA EVTAction,X             ; A183
    LDA EVTConvert,X            ; A186
    AND #$8F                    ; A189
    ORA #$B0                    ; A18B
    STA EVTConvert,X            ; A18D
B1E4_A190:
    RTS                         ; A190
B1E4_A191:
    .addr B1E4_A193             ; A191
B1E4_A193:
    .addr B1E4_A195             ; A193
B1E4_A195:
    .addr B1E4_A199             ; A195
    .addr B1E4_A1E3             ; A197
B1E4_A199:
    .addr B1E4_A1A2             ; A199
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A1A2:
    LDA $058D                   ; A1A2
    BEQ B1E4_A1E2               ; A1A5
    LDA FrameCounter            ; A1A7
    AND #$0F                    ; A1A9
    BNE B1E4_A1E2               ; A1AB
    INC $0570                   ; A1AD
    LDA $0570                   ; A1B0
    CMP $0585                   ; A1B3
    BCC B1E4_A1E2               ; A1B6
    LDA #$00                    ; A1B8
    STA $0570                   ; A1BA
B1E4_A1BD:
    JSR RandomFrom20ToEF        ; A1BD
    LDA RandomSeed              ; A1C0
    CMP #$70                    ; A1C2
    BCC B1E4_A1BD               ; A1C4
    STA EVTXPosiL,X             ; A1C6
    LDA #$F0                    ; A1C9
    STA EVTYPosiL,X             ; A1CB
    LDA #$02                    ; A1CE
    STA $09D0,X                 ; A1D0
    LDA #$01                    ; A1D3
    STA EVTAction,X             ; A1D5
    LDA EVTConvert,X            ; A1D8
    AND #$8F                    ; A1DB
    ORA #$A0                    ; A1DD
    STA EVTConvert,X            ; A1DF
B1E4_A1E2:
    RTS                         ; A1E2
B1E4_A1E3:
    .addr B1E4_A1ED             ; A1E3
    .byte $10,$02,$00,$00,$00,$00,$29,$2A
B1E4_A1ED:
    .byte $BD,$40,$08,$C9,$50,$90,$1C,$BD,$70,$08,$C9,$10,$90,$15,$A9,$FE
    .byte $9D,$20,$09,$A9,$FF,$9D,$30,$09,$A9,$FE,$9D,$50,$09,$A9,$FF,$9D
    .byte $60,$09,$60,$20,$51,$A7,$A9,$00,$9D,$D0,$09,$A9,$00,$9D,$10,$08
    .byte $BD,$70,$09,$29,$8F,$09,$80,$9D,$70,$09,$60
B1E4_A228:
    .addr B1E4_A22A             ; A228
B1E4_A22A:
    .addr B1E4_A22C             ; A22A
B1E4_A22C:
    .addr B1E4_A230             ; A22C
    .addr B1E4_A278             ; A22E
B1E4_A230:
    .addr B1E4_A239             ; A230
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A239:
    INC $0571                   ; A239
    LDA $0571                   ; A23C
    CMP $0577                   ; A23F
    BCC B1E4_A277               ; A242
    LDA #$00                    ; A244
    STA $0571                   ; A246
    LDA #$F0                    ; A249
    STA EVTYPosiL,X             ; A24B
    JSR RandomBelow6            ; A24E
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
    STA EVTAction,X             ; A26A
    LDA EVTConvert,X            ; A26D
    AND #$8F                    ; A270
    ORA #$A0                    ; A272
    STA EVTConvert,X            ; A274
B1E4_A277:
    RTS                         ; A277
B1E4_A278:
    .addr B1E4_A284             ; A278
    .byte $10,$04,$00,$00,$00,$00,$2B,$2C,$2D,$2E
B1E4_A284:
    LDA EVTYPosiL,X             ; A284
    CMP #$40                    ; A287
    BCC B1E4_A296               ; A289
    LDA #$FF                    ; A28B
    STA $0920,X                 ; A28D
    LDA #$FF                    ; A290
    STA $0930,X                 ; A292
    RTS                         ; A295
B1E4_A296:
    JSR StopObjectXY            ; A296
    LDA #$00                    ; A299
    STA $09D0,X                 ; A29B
    LDA #$00                    ; A29E
    STA EVTAction,X             ; A2A0
    LDA EVTConvert,X            ; A2A3
    AND #$8F                    ; A2A6
    ORA #$80                    ; A2A8
    STA EVTConvert,X            ; A2AA
    RTS                         ; A2AD
B1E4_A2AE:
    .addr B1E4_A2B0             ; A2AE
B1E4_A2B0:
    .addr B1E4_A2B2             ; A2B0
B1E4_A2B2:
    .addr B1E4_A2B6             ; A2B2
    .addr B1E4_A2FE             ; A2B4
B1E4_A2B6:
    .addr B1E4_A2BF             ; A2B6
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A2BF:
    INC $0572                   ; A2BF
    LDA $0572                   ; A2C2
    CMP $0578                   ; A2C5
    BCC B1E4_A2FD               ; A2C8
    LDA #$00                    ; A2CA
    STA $0572                   ; A2CC
    LDA #$F0                    ; A2CF
    STA EVTYPosiL,X             ; A2D1
    JSR RandomBelow6            ; A2D4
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
    STA EVTAction,X             ; A2F0
    LDA EVTConvert,X            ; A2F3
    AND #$8F                    ; A2F6
    ORA #$A0                    ; A2F8
    STA EVTConvert,X            ; A2FA
B1E4_A2FD:
    RTS                         ; A2FD
B1E4_A2FE:
    .addr B1E4_A30A             ; A2FE
    .byte $10,$04,$00,$00,$00,$00,$19,$1A,$1B,$1C
B1E4_A30A:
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
    JSR StopObjectXY            ; A321
    LDA #$00                    ; A324
    STA $09D0,X                 ; A326
    LDA #$00                    ; A329
    STA EVTAction,X             ; A32B
    LDA EVTConvert,X            ; A32E
    AND #$8F                    ; A331
    ORA #$80                    ; A333
    STA EVTConvert,X            ; A335
    RTS                         ; A338
B1E4_A339:
    .addr B1E4_A33B             ; A339
B1E4_A33B:
    .addr B1E4_A33D             ; A33B
B1E4_A33D:
    .addr B1E4_A341             ; A33D
    .addr B1E4_A37C             ; A33F
B1E4_A341:
    .addr B1E4_A34A             ; A341
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A34A:
    INC $0573                   ; A34A
    LDA $0573                   ; A34D
    CMP $0588                   ; A350
    BCC B1E4_A37B               ; A353
    LDA #$00                    ; A355
    STA $0573                   ; A357
    LDA #$F0                    ; A35A
    STA EVTXPosiL,X             ; A35C
    JSR RandomFrom50ToEF        ; A35F
    LDA RandomSeed              ; A362
    STA EVTYPosiL,X             ; A364
    LDA #$05                    ; A367
    STA $09D0,X                 ; A369
    LDA #$01                    ; A36C
    STA EVTAction,X             ; A36E
    LDA EVTConvert,X            ; A371
    AND #$8F                    ; A374
    ORA #$A0                    ; A376
    STA EVTConvert,X            ; A378
B1E4_A37B:
    RTS                         ; A37B
B1E4_A37C:
    .addr B1E4_A388             ; A37C
    .byte $10,$04,$00,$00,$00,$00,$1D,$1E,$1F,$20
B1E4_A388:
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
    JSR StopObjectXY            ; A39F
    LDA #$00                    ; A3A2
    STA $09D0,X                 ; A3A4
    LDA #$00                    ; A3A7
    STA EVTAction,X             ; A3A9
    LDA EVTConvert,X            ; A3AC
    AND #$8F                    ; A3AF
    ORA #$80                    ; A3B1
    STA EVTConvert,X            ; A3B3
    RTS                         ; A3B6
B1E4_A3B7:
    .addr B1E4_A3B9             ; A3B7
B1E4_A3B9:
    .addr B1E4_A3BB             ; A3B9
B1E4_A3BB:
    .addr B1E4_A3BF             ; A3BB
    .addr B1E4_A3FA             ; A3BD
B1E4_A3BF:
    .addr B1E4_A3C8             ; A3BF
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A3C8:
    INC $0575                   ; A3C8
    LDA $0575                   ; A3CB
    CMP $0589                   ; A3CE
    BCC B1E4_A3F9               ; A3D1
    LDA #$00                    ; A3D3
    STA $0575                   ; A3D5
    JSR RandomFrom20ToEF        ; A3D8
    LDA RandomSeed              ; A3DB
    STA EVTXPosiL,X             ; A3DD
    LDA #$30                    ; A3E0
    STA EVTYPosiL,X             ; A3E2
    LDA #$07                    ; A3E5
    STA $09D0,X                 ; A3E7
    LDA #$01                    ; A3EA
    STA EVTAction,X             ; A3EC
    LDA EVTConvert,X            ; A3EF
    AND #$8F                    ; A3F2
    ORA #$A0                    ; A3F4
    STA EVTConvert,X            ; A3F6
B1E4_A3F9:
    RTS                         ; A3F9
B1E4_A3FA:
    .addr B1E4_A406             ; A3FA
    .byte $10,$04,$00,$00,$00,$00,$11,$12,$13,$14
B1E4_A406:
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
    JSR StopObjectXY            ; A42F
    LDA #$00                    ; A432
    STA $09D0,X                 ; A434
    LDA #$00                    ; A437
    STA EVTAction,X             ; A439
    LDA EVTConvert,X            ; A43C
    AND #$8F                    ; A43F
    ORA #$80                    ; A441
    STA EVTConvert,X            ; A443
    RTS                         ; A446
B1E4_A447:
    .addr B1E4_A449             ; A447
B1E4_A449:
    .addr B1E4_A44B             ; A449
B1E4_A44B:
    .addr B1E4_A44F             ; A44B
    .addr B1E4_A48E             ; A44D
B1E4_A44F:
    .addr B1E4_A458             ; A44F
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A458:
    INC $0574                   ; A458
    LDA $0574                   ; A45B
    CMP $058B                   ; A45E
    BCC B1E4_A48D               ; A461
    LDA #$00                    ; A463
    STA $0574                   ; A465
B1E4_A468:
    JSR RandomFrom20ToEF        ; A468
    LDA RandomSeed              ; A46B
    CMP #$60                    ; A46D
    BCC B1E4_A468               ; A46F
    STA EVTXPosiL,X             ; A471
    LDA #$F0                    ; A474
    STA EVTYPosiL,X             ; A476
    LDA #$06                    ; A479
    STA $09D0,X                 ; A47B
    LDA #$01                    ; A47E
    STA EVTAction,X             ; A480
    LDA EVTConvert,X            ; A483
    AND #$8F                    ; A486
    ORA #$A0                    ; A488
    STA EVTConvert,X            ; A48A
B1E4_A48D:
    RTS                         ; A48D
B1E4_A48E:
    .addr B1E4_A497             ; A48E
    .byte $10,$01,$00,$00,$00,$00,$21
B1E4_A497:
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
    JSR AddScore                ; A4CE
    JSR DrawScore               ; A4D1
B1E4_A4D4:
    JSR StopObjectXY            ; A4D4
    LDA #$00                    ; A4D7
    STA $09D0,X                 ; A4D9
    STA $0581                   ; A4DC
    LDA #$00                    ; A4DF
    STA EVTAction,X             ; A4E1
    LDA EVTConvert,X            ; A4E4
    AND #$8F                    ; A4E7
    ORA #$80                    ; A4E9
    STA EVTConvert,X            ; A4EB
    RTS                         ; A4EE
B1E4_A4EF:
    .addr B1E4_A4F1             ; A4EF
B1E4_A4F1:
    .addr B1E4_A4F3             ; A4F1
B1E4_A4F3:
    .addr B1E4_A4F7             ; A4F3
    .addr B1E4_A536             ; A4F5
B1E4_A4F7:
    .addr B1E4_A500             ; A4F7
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A500:
    INC $0582                   ; A500
    LDA $0582                   ; A503
    CMP $058C                   ; A506
    BCC B1E4_A535               ; A509
    LDA #$00                    ; A50B
    STA $0582                   ; A50D
B1E4_A510:
    JSR RandomFrom20ToEF        ; A510
    LDA RandomSeed              ; A513
    CMP #$C0                    ; A515
    BCS B1E4_A510               ; A517
    STA EVTXPosiL,X             ; A519
    LDA #$F0                    ; A51C
    STA EVTYPosiL,X             ; A51E
    LDA #$09                    ; A521
    STA $09D0,X                 ; A523
    LDA #$01                    ; A526
    STA EVTAction,X             ; A528
    LDA EVTConvert,X            ; A52B
    AND #$8F                    ; A52E
    ORA #$A0                    ; A530
    STA EVTConvert,X            ; A532
B1E4_A535:
    RTS                         ; A535
B1E4_A536:
    .addr B1E4_A53F             ; A536
    .byte $10,$01,$00,$00,$00,$00,$22
B1E4_A53F:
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
    JSR AddScore                ; A576
    JSR DrawScore               ; A579
B1E4_A57C:
    JSR StopObjectXY            ; A57C
    LDA #$00                    ; A57F
    STA $09D0,X                 ; A581
    STA $0583                   ; A584
    LDA #$00                    ; A587
    STA EVTAction,X             ; A589
    LDA EVTConvert,X            ; A58C
    AND #$8F                    ; A58F
    ORA #$80                    ; A591
    STA EVTConvert,X            ; A593
    RTS                         ; A596
B1E4_A597:
    .addr B1E4_A599             ; A597
B1E4_A599:
    .addr B1E4_A59B             ; A599
B1E4_A59B:
    .addr B1E4_A59F             ; A59B
    .addr B1E4_A5D1             ; A59D
B1E4_A59F:
    .addr B1E4_A5A8             ; A59F
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A5A8:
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
    STA EVTAction,X             ; A5C3
    LDA EVTConvert,X            ; A5C6
    AND #$8F                    ; A5C9
    ORA #$A0                    ; A5CB
    STA EVTConvert,X            ; A5CD
B1E4_A5D0:
    RTS                         ; A5D0
B1E4_A5D1:
    .addr B1E4_A5DB             ; A5D1
    .byte $10,$02,$00,$00,$00,$00,$23,$24
B1E4_A5DB:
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
    JSR StopObjectXY            ; A5F2
    LDA #$00                    ; A5F5
    STA EVTAction,X             ; A5F7
    LDA EVTConvert,X            ; A5FA
    AND #$8F                    ; A5FD
    ORA #$80                    ; A5FF
    STA EVTConvert,X            ; A601
    RTS                         ; A604
B1E4_A605:
    .addr B1E4_A607             ; A605
B1E4_A607:
    .addr B1E4_A609             ; A607
B1E4_A609:
    .addr B1E4_A60D             ; A609
    .addr B1E4_A648             ; A60B
B1E4_A60D:
    .addr B1E4_A616             ; A60D
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A616:
    INC $0576                   ; A616
    LDA $0576                   ; A619
    CMP $058A                   ; A61C
    BCC B1E4_A647               ; A61F
    LDA #$00                    ; A621
    STA $0576                   ; A623
    JSR RandomFrom20ToEF        ; A626
    LDA RandomSeed              ; A629
    STA EVTXPosiL,X             ; A62B
    LDA #$F0                    ; A62E
    STA EVTYPosiL,X             ; A630
    LDA #$08                    ; A633
    STA $09D0,X                 ; A635
    LDA #$01                    ; A638
    STA EVTAction,X             ; A63A
    LDA EVTConvert,X            ; A63D
    AND #$8F                    ; A640
    ORA #$A0                    ; A642
    STA EVTConvert,X            ; A644
B1E4_A647:
    RTS                         ; A647
B1E4_A648:
    .addr B1E4_A654             ; A648
    .byte $10,$04,$00,$00,$00,$00,$15,$16,$17,$18
B1E4_A654:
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
    JSR StopObjectXY            ; A681
    LDA #$00                    ; A684
    STA $09D0,X                 ; A686
    LDA #$00                    ; A689
    STA EVTAction,X             ; A68B
    LDA EVTConvert,X            ; A68E
    AND #$8F                    ; A691
    ORA #$80                    ; A693
    STA EVTConvert,X            ; A695
    RTS                         ; A698
B1E4_A699:
    .addr B1E4_A69B             ; A699
B1E4_A69B:
    .addr B1E4_A69D             ; A69B
B1E4_A69D:
    .addr B1E4_A69F             ; A69D
B1E4_A69F:
    .addr B1E4_A6A8             ; A69F
    .byte $10,$01,$00,$00,$00,$00,$10
B1E4_A6A8:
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
B1E4_A6CB:
    .addr B1E4_A6CD             ; A6CB
B1E4_A6CD:
    .addr B1E4_A6CF             ; A6CD
B1E4_A6CF:
    .addr B1E4_A6D3             ; A6CF
    .addr B1E4_A716             ; A6D1
B1E4_A6D3:
    .addr B1E4_A6DC             ; A6D3
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A6DC:
    LDA $058D                   ; A6DC
    BEQ B1E4_A715               ; A6DF
    LDA FrameCounter            ; A6E1
    AND #$0F                    ; A6E3
    BNE B1E4_A715               ; A6E5
    INC $058F                   ; A6E7
    LDA $058F                   ; A6EA
    CMP $0590                   ; A6ED
    BCC B1E4_A715               ; A6F0
    LDA #$00                    ; A6F2
    STA $058F                   ; A6F4
    LDA #$08                    ; A6F7
    STA EVTXPosiL,X             ; A6F9
    LDA #$88                    ; A6FC
    STA EVTYPosiL,X             ; A6FE
    LDA #$05                    ; A701
    STA $09D0,X                 ; A703
    LDA #$01                    ; A706
    STA EVTAction,X             ; A708
    LDA EVTConvert,X            ; A70B
    AND #$8F                    ; A70E
    ORA #$A0                    ; A710
    STA EVTConvert,X            ; A712
B1E4_A715:
    RTS                         ; A715
B1E4_A716:
    .addr B1E4_A722             ; A716
    .byte $10,$04,$00,$00,$00,$00,$25,$26,$27,$28
B1E4_A722:
    LDA EVTXPosiL,X             ; A722
    CMP #$F0                    ; A725
    BCS B1E4_A739               ; A727
    LDA #$60                    ; A729
    STA $0940,X                 ; A72B
    LDA #$00                    ; A72E
    STA $0950,X                 ; A730
    LDA #$00                    ; A733
    STA $0960,X                 ; A735
    RTS                         ; A738
B1E4_A739:
    JSR StopObjectXY            ; A739
    LDA #$00                    ; A73C
    STA $09D0,X                 ; A73E
    LDA #$00                    ; A741
    STA EVTAction,X             ; A743
    LDA EVTConvert,X            ; A746
    AND #$8F                    ; A749
    ORA #$80                    ; A74B
    STA EVTConvert,X            ; A74D
    RTS                         ; A750
StopObjectXY:
; StopObjectX then StopObjectY
    JSR StopObjectX             ; A751
    JSR StopObjectY             ; A754
    RTS                         ; A757
RandomFrom20ToEF:
; RandomNext until RandomSeed is in $20-$EF
    JSR RandomNext              ; A758
    LDA RandomSeed              ; A75B
    CMP #$20                    ; A75D
    BCC RandomFrom20ToEF        ; A75F
    CMP #$F0                    ; A761
    BCS RandomFrom20ToEF        ; A763
    RTS                         ; A765
RandomBelow6:
; RandomNext until the low nibble of RandomSeed is below 6
    JSR RandomNext              ; A766
    LDA RandomSeed              ; A769
    AND #$0F                    ; A76B
    CMP #$06                    ; A76D
    BCS RandomBelow6            ; A76F
    RTS                         ; A771
RandomFrom50ToEF:
; RandomNext until RandomSeed is in $50-$EF
    JSR RandomNext              ; A772
    LDA RandomSeed              ; A775
    CMP #$50                    ; A777
    BCC RandomFrom50ToEF        ; A779
    CMP #$F0                    ; A77B
    BCS RandomFrom50ToEF        ; A77D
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
HandlePlayerHit:
; when not already hit ($0579) and touched: class 6 sets $0581, class 9 sets $0583 (both sound $12); any other loses a life ($057B, sound $14, DrawLives) and sets $0579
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
    LDA #$12                    ; A7B4
    STA $0CDF                   ; A7B6
    LDA #$00                    ; A7B9
    STA $0579                   ; A7BB
    LDA #$01                    ; A7BE
    STA $0581                   ; A7C0
    RTS                         ; A7C3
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
    JSR DrawLives               ; A7E0
    LDA #$01                    ; A7E3
    STA $0579                   ; A7E5
    RTS                         ; A7E8
DispatchGameState:
; jump-table target of StateMajor4: JumpTableA on the low nibble of StateMajor to State40-State44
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
    JSR SetScoreDigits          ; A814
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
    JSR SpawnAllObjects         ; A82C
    JSR ResetRoundVars          ; A82F
    JSR DrawLives               ; A832
    JSR DrawScore               ; A835
    JSR UpdateDifficulty        ; A838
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
    JSR DrawGameOverBlock       ; A854
    JSR WaitThenReturnToMenu    ; A857
    RTS                         ; A85A
B1E4_A85B:
    LDA $0593                   ; A85B
    BNE B1E4_A863               ; A85E
    JSR HandlePause             ; A860
B1E4_A863:
    JSR UpdateDifficulty        ; A863
    JSR CyclePalette            ; A866
    RTS                         ; A869
State43:
    RTS                         ; A86A
State44:
    RTS                         ; A86B
SpawnAllObjects:
; calls the eleven spawners below (types 0-9 and 11)
    JSR SpawnPlayer             ; A86C
    JSR SpawnBonus200           ; A86F
    JSR SpawnType2Object        ; A872
    JSR SpawnType3Object        ; A875
    JSR SpawnType4Object        ; A878
    JSR SpawnType5Object        ; A87B
    JSR SpawnType6Object        ; A87E
    JSR SpawnType7Object        ; A881
    JSR SpawnBonus500           ; A884
    JSR SpawnType9Object        ; A887
    JSR SpawnType11Object       ; A88A
    RTS                         ; A88D
SpawnPlayer:
; object type 0 at X $88, Y $80 into slot 0, hit class 1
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
    JSR FillSpawnRecord         ; A8B1
    JSR SpawnObjectSlot0        ; A8B4
    RTS                         ; A8B7
SpawnType2Object:
; object type 2, hit class 2, slots 1-13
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
    JSR FillSpawnRecord         ; A8D5
    JSR SpawnObjectSlots1to13   ; A8D8
    RTS                         ; A8DB
SpawnType3Object:
; object type 3, hit class 3, slots 1-13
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
    JSR FillSpawnRecord         ; A8F9
    JSR SpawnObjectSlots1to13   ; A8FC
    RTS                         ; A8FF
SpawnType4Object:
; object type 4, hit class 4, slots 1-13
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
    JSR FillSpawnRecord         ; A91D
    JSR SpawnObjectSlots1to13   ; A920
    RTS                         ; A923
SpawnType5Object:
; object type 5, hit class 5, slots 1-13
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
    JSR FillSpawnRecord         ; A941
    JSR SpawnObjectSlots1to13   ; A944
    RTS                         ; A947
SpawnBonus200:
; object type 1, hit class 6: touching it sets $0581 and its handler adds 2 to the score ($0580, AddScore)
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
    JSR FillSpawnRecord         ; A965
    JSR SpawnObjectSlots1to13   ; A968
    RTS                         ; A96B
SpawnBonus500:
; object type 8, hit class 9: touching it sets $0583 and its handler adds 5 to the score ($0580, AddScore)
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
    JSR FillSpawnRecord         ; A989
    JSR SpawnObjectSlots1to13   ; A98C
    RTS                         ; A98F
SpawnType9Object:
; object type 9, slots 1-13; does not set the hit class $0C0A, so it keeps the previous spawn's (9 when called from SpawnAllObjects)
    LDA #$09                    ; A990
    STA $0C02                   ; A992
    LDA #$00                    ; A995
    STA $0C06                   ; A997
    STA $0C07                   ; A99A
    STA $0C08                   ; A99D
    STA $0C09                   ; A9A0
    LDA #$4A                    ; A9A3
    STA $0C10                   ; A9A5
    JSR FillSpawnRecord         ; A9A8
    JSR SpawnObjectSlots1to13   ; A9AB
    RTS                         ; A9AE
SpawnType6Object:
; object type 6, hit class 7, slots 1-13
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
    JSR FillSpawnRecord         ; A9CC
    JSR SpawnObjectSlots1to13   ; A9CF
    RTS                         ; A9D2
SpawnType7Object:
; object type 7, hit class 8, slots 1-13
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
    JSR FillSpawnRecord         ; A9F0
    JSR SpawnObjectSlots1to13   ; A9F3
    RTS                         ; A9F6
SpawnType11Object:
; object type 11, hit class 5, slots 1-13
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
    JSR FillSpawnRecord         ; AA14
    JSR SpawnObjectSlots1to13   ; AA17
    RTS                         ; AA1A
FillSpawnRecord:
; the common fields of the spawn record at $0C02 (action 0, HP $FF, bank 8, $0AB0 = $0A) and $04/$05 = $0C02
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
ResetRoundVars:
; zeroes $056F-$0572 (spawn timers) and the flags $0579, $057A, $0581, $058E, $0593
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
CyclePalette:
; every 16 frames toggles $057A and copies one of two 8-byte sets to palette entries $0401-$0403, $0420-$0423, $0440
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
DrawLives:
; QueueScreenBlockX2 of a 5x1 block picked by the lives $057B to PPU $00C6, then waits a frame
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
SetScoreDigits:
; A to the four score digits $057C-$057F
    STA $057C                   ; AAF9
    STA $057D                   ; AAFC
    STA $057E                   ; AAFF
    STA $057F                   ; AB02
    RTS                         ; AB05
DrawScore:
; the four score digits $057C-$057F at PPU $00EE-$00F4 through QueueDigitTile
    LDA $057C                   ; AB06
    ASL A                       ; AB09
    TAY                         ; AB0A
    LDA #$EE                    ; AB0B
    STA $02                     ; AB0D
    LDA #$00                    ; AB0F
    STA $03                     ; AB11
    JSR QueueDigitTile          ; AB13
    LDA $057D                   ; AB16
    ASL A                       ; AB19
    TAY                         ; AB1A
    LDA #$F0                    ; AB1B
    STA $02                     ; AB1D
    LDA #$00                    ; AB1F
    STA $03                     ; AB21
    JSR QueueDigitTile          ; AB23
    LDA $057E                   ; AB26
    ASL A                       ; AB29
    TAY                         ; AB2A
    LDA #$F2                    ; AB2B
    STA $02                     ; AB2D
    LDA #$00                    ; AB2F
    STA $03                     ; AB31
    JSR QueueDigitTile          ; AB33
    LDA $057F                   ; AB36
    ASL A                       ; AB39
    TAY                         ; AB3A
    LDA #$F4                    ; AB3B
    STA $02                     ; AB3D
    LDA #$00                    ; AB3F
    STA $03                     ; AB41
    JSR QueueDigitTile          ; AB43
    RTS                         ; AB46
QueueDigitTile:
; QueueScreenBlockX2 of one tile (screen offset from a table by Y) to PPU ($02)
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
    .byte $08
; data region $3C8B5F-$3C8B70 (table): QueueDigitTile $AB47: screen-offset words for digits 1-9 of the table at $AB5D, indexed by digit*2 (score digits $057C-$057F, 0-9 kept by AddScore $AB71 / DrawScore $AB06)
    .byte $82,$08,$84,$08,$86,$08,$88,$08,$8A,$08,$8C,$08,$8E,$08,$90,$08
    .byte $92,$08
AddScore:
; adds $0580 to the four score digits $057C-$057F one unit at a time with decimal carry, 9999 at most
    LDA $0580                   ; AB71
    BEQ B1E4_ABB8               ; AB74
    LDA $057F                   ; AB76
    CMP #$09                    ; AB79
    BNE B1E4_ABB9               ; AB7B
    LDA #$00                    ; AB7D
    STA $057F                   ; AB7F
    LDA $057E                   ; AB82
    CMP #$09                    ; AB85
    BNE B1E4_ABC2               ; AB87
    LDA #$00                    ; AB89
    STA $057E                   ; AB8B
    LDA $057D                   ; AB8E
    CMP #$09                    ; AB91
    BNE B1E4_ABCB               ; AB93
    LDA #$00                    ; AB95
    STA $057D                   ; AB97
    LDA $057C                   ; AB9A
    CMP #$09                    ; AB9D
    BEQ B1E4_ABAA               ; AB9F
    INC $057C                   ; ABA1
    DEC $0580                   ; ABA4
    JMP AddScore                ; ABA7
B1E4_ABAA:
    LDA #$09                    ; ABAA
    STA $057C                   ; ABAC
    STA $057D                   ; ABAF
    STA $057E                   ; ABB2
    STA $057F                   ; ABB5
B1E4_ABB8:
    RTS                         ; ABB8
B1E4_ABB9:
    INC $057F                   ; ABB9
    DEC $0580                   ; ABBC
    JMP AddScore                ; ABBF
B1E4_ABC2:
    INC $057E                   ; ABC2
    DEC $0580                   ; ABC5
    JMP AddScore                ; ABC8
B1E4_ABCB:
    INC $057D                   ; ABCB
    DEC $0580                   ; ABCE
    JMP AddScore                ; ABD1
UpdateDifficulty:
; picks the level $058D from the score digits, then LoadDifficulty
    LDA $057C                   ; ABD4
    BEQ B1E4_ABE2               ; ABD7
    LDA #$04                    ; ABD9
    STA $058D                   ; ABDB
    JSR LoadDifficulty          ; ABDE
    RTS                         ; ABE1
B1E4_ABE2:
    LDA $057D                   ; ABE2
    BEQ B1E4_AC0D               ; ABE5
    CMP #$04                    ; ABE7
    BCC B1E4_ABF4               ; ABE9
    LDA #$04                    ; ABEB
    STA $058D                   ; ABED
    JSR LoadDifficulty          ; ABF0
    RTS                         ; ABF3
B1E4_ABF4:
    LDA $057D                   ; ABF4
    CMP #$02                    ; ABF7
    BEQ B1E4_AC04               ; ABF9
    LDA #$03                    ; ABFB
    STA $058D                   ; ABFD
    JSR LoadDifficulty          ; AC00
    RTS                         ; AC03
B1E4_AC04:
    LDA #$02                    ; AC04
    STA $058D                   ; AC06
    JSR LoadDifficulty          ; AC09
    RTS                         ; AC0C
B1E4_AC0D:
    LDA $057E                   ; AC0D
    CMP #$05                    ; AC10
    BCC B1E4_AC1D               ; AC12
    LDA #$01                    ; AC14
    STA $058D                   ; AC16
    JSR LoadDifficulty          ; AC19
    RTS                         ; AC1C
B1E4_AC1D:
    LDA #$00                    ; AC1D
    STA $058D                   ; AC1F
    JSR LoadDifficulty          ; AC22
    RTS                         ; AC25
LoadDifficulty:
; seven bytes for level $058D from a table: spawn intervals $0585, $0588-$058C and $0590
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
    .byte $98,$00
; data region $3C8C60-$3C8C66 (table): LoadDifficulty $AC26: level 1 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8; $058D is set only to the constants 0-4 by UpdateDifficulty $ABD4
    .byte $F0,$90,$A6,$C8,$90,$F0,$D0,$00
; data region $3C8C68-$3C8C6E (table): LoadDifficulty $AC26: level 2 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8 ($058D only 0-4)
    .byte $D8,$A0,$A0,$C0,$A0,$F0,$98,$00
; data region $3C8C70-$3C8C76 (table): LoadDifficulty $AC26: level 3 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8 ($058D only 0-4)
    .byte $C0,$A0,$A0,$C0,$B0,$F0,$78,$00
; data region $3C8C78-$3C8C7E (table): LoadDifficulty $AC26: level 4 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8 ($058D only 0-4)
    .byte $A0,$A0,$A0,$C0,$B0,$F0,$60,$00
SpawnPauseObject:
; called only by HandlePause (JSR $AC80 at $E8F6) when $3F is 0 and PadPressed bit 4 is set; object type 10 at X $80, Y $88, HP $FF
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
    JSR EmptyRoutine            ; ACDA
    JSR SpawnObjectSlots1to13   ; ACDD
    RTS                         ; ACE0
DrawGameOverBlock:
; QueueScreenBlockX2 of a 14x2 block to PPU $03D0 (screen middle), then waits a frame; used when no lives are left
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
WaitThenReturnToMenu:
; counts $0592 up to $40, then ReturnToMenu
    INC $0592                   ; AD06
    LDA $0592                   ; AD09
    CMP #$40                    ; AD0C
    BCC B1E4_AD13               ; AD0E
    JMP ReturnToMenu            ; AD10
B1E4_AD13:
    RTS                         ; AD13
    .incbin "baserom.bin", $3C8D14, $12EC   ; 0% read by CPU
