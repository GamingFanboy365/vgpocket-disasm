; Flying Fish -- bank $1A5, file $34A000-$34BFFF, CPU $A000-$BFFF
; code 3969 bytes, CPU data 525, graphics 0, untouched 3937
.segment "BANK_1A5"

    .byte $0A
B1A5_A001:
    .addr B1A5_A023             ; A001
    .addr B1A5_A11F             ; A003
    .addr B1A5_A146             ; A005
    .addr B1A5_A187             ; A007
    .addr B1A5_A21F             ; A009
    .addr B1A5_A2A8             ; A00B
    .addr B1A5_A340             ; A00D
    .addr B1A5_A3E3             ; A00F
    .addr B1A5_A438             ; A011
    .addr B1A5_A48D             ; A013
    .addr B1A5_A543             ; A015
    .addr B1A5_A5AA             ; A017
    .addr B1A5_A61A             ; A019
    .addr B1A5_A66D             ; A01B
    .addr B1A5_A6C0             ; A01D
    .addr B1A5_A713             ; A01F
    .addr B1A5_A766             ; A021
B1A5_A023:
    .addr B1A5_A025             ; A023
B1A5_A025:
    .addr B1A5_A027             ; A025
B1A5_A027:
    .addr B1A5_A029             ; A027
B1A5_A029:
    .addr B1A5_A041             ; A029
    .byte $10,$01,$00,$00,$00,$00,$00,$01,$FF
B1A5_A034:
    LDA $0588                   ; A034
    BNE B1A5_A03C               ; A037
    JMP MovePlayerDown          ; A039
B1A5_A03C:
    DEC $0588                   ; A03C
    RTS                         ; A03F
B1A5_A040:
    RTS                         ; A040
B1A5_A041:
    LDA $0575                   ; A041
    BEQ B1A5_A040               ; A044
    JSR RandomNext              ; A046
    JSR CheckPlayerCatch        ; A049
    LDA $09E3,X                 ; A04C
    ORA #$10                    ; A04F
    STA $09E3,X                 ; A051
    LDA $0574                   ; A054
    STA $093B,X                 ; A057
    LDA $0574                   ; A05A
    CMP #$01                    ; A05D
    BEQ B1A5_A034               ; A05F
    CMP #$02                    ; A061
    BEQ B1A5_A0C6               ; A063
    LDA $0571                   ; A065
    CMP #$01                    ; A068
    BEQ B1A5_A0A1               ; A06A
    CMP #$02                    ; A06C
    BEQ MovePlayerDown          ; A06E
    LDA PadHeld                 ; A070
    AND #$01                    ; A072
    BEQ B1A5_A083               ; A074
    LDA $056F                   ; A076
    CMP #$E8                    ; A079
    BCS B1A5_A083               ; A07B
    CLC                         ; A07D
    ADC #$03                    ; A07E
    STA $056F                   ; A080
B1A5_A083:
    LDA PadHeld                 ; A083
    AND #$02                    ; A085
    BEQ B1A5_A096               ; A087
    LDA $056F                   ; A089
    CMP #$0A                    ; A08C
    BCC B1A5_A096               ; A08E
    SEC                         ; A090
    SBC #$03                    ; A091
    STA $056F                   ; A093
B1A5_A096:
    LDA PadHeld                 ; A096
    AND #$80                    ; A098
    BEQ ApplyPlayerPos          ; A09A
    LDA #$01                    ; A09C
    STA $0571                   ; A09E
B1A5_A0A1:
    LDA $0570                   ; A0A1
    CMP #$20                    ; A0A4
    BCC MovePlayerDown          ; A0A6
    SEC                         ; A0A8
    SBC #$08                    ; A0A9
    STA $0570                   ; A0AB
    JMP ApplyPlayerPos          ; A0AE
MovePlayerDown:
; evidence: sets $0571=2, adds 8 to player Y $0570 while below $A8, then ApplyPlayerPos
    LDA #$02                    ; A0B1
    STA $0571                   ; A0B3
    LDA $0570                   ; A0B6
    CMP #$A8                    ; A0B9
    BCS B1A5_A0F2               ; A0BB
    CLC                         ; A0BD
    ADC #$08                    ; A0BE
    STA $0570                   ; A0C0
    JMP ApplyPlayerPos          ; A0C3
B1A5_A0C6:
    LDA #$02                    ; A0C6
    STA $0571                   ; A0C8
    LDA $0570                   ; A0CB
    CMP #$A8                    ; A0CE
    BCS B1A5_A0DB               ; A0D0
    CLC                         ; A0D2
    ADC #$01                    ; A0D3
    STA $0570                   ; A0D5
    JMP ApplyPlayerPos          ; A0D8
B1A5_A0DB:
    LDA #$01                    ; A0DB
    STA $0578                   ; A0DD
    INC $057E                   ; A0E0
    JSR EraseLifeIcon           ; A0E3
    JSR ClearObject             ; A0E6
    LDA #$00                    ; A0E9
    STA $0574                   ; A0EB
    JSR DrawScore               ; A0EE
    RTS                         ; A0F1
B1A5_A0F2:
    LDA #$00                    ; A0F2
    STA $0571                   ; A0F4
    STA $0574                   ; A0F7
ApplyPlayerPos:
; evidence: sets $0A0D,X bit 7, copies $0570 to Y ($08BD/$0854) and $056F to X ($08D2/$0893)
    LDA $0A0D,X                 ; A0FA
    ORA #$80                    ; A0FD
B1A5_A0FF:
    STA $0A0D,X                 ; A0FF
B1A5_A102:
    LDA $0570                   ; A102
    STA $08BD,X                 ; A105
    STA $0854,X                 ; A108
    LDA #$00                    ; A10B
    STA $0869,X                 ; A10D
    LDA $056F                   ; A110
    STA $08D2,X                 ; A113
    STA $0893,X                 ; A116
    LDA #$00                    ; A119
    STA $08A8,X                 ; A11B
    RTS                         ; A11E
B1A5_A11F:
    .addr B1A5_A121             ; A11F
B1A5_A121:
    .addr B1A5_A123             ; A121
B1A5_A123:
    .addr B1A5_A125             ; A123
B1A5_A125:
    .addr B1A5_A12E             ; A125
    .byte $10,$01,$00,$00,$00,$00,$02
B1A5_A12E:
    LDA $0A0D,X                 ; A12E
    ORA #$80                    ; A131
    STA $0A0D,X                 ; A133
    LDA $0570                   ; A136
    CLC                         ; A139
    ADC #$20                    ; A13A
    STA $08BD,X                 ; A13C
    LDA $056F                   ; A13F
    STA $08D2,X                 ; A142
    RTS                         ; A145
B1A5_A146:
    .addr B1A5_A148             ; A146
B1A5_A148:
    .addr B1A5_A14A             ; A148
B1A5_A14A:
    .addr B1A5_A14C             ; A14A
B1A5_A14C:
    .addr B1A5_A155             ; A14C
    .byte $10,$01,$00,$00,$00,$00,$03
B1A5_A155:
    LDA $0570                   ; A155
    CMP #$60                    ; A158
    BCS B1A5_A174               ; A15A
    LDA $0A0D,X                 ; A15C
    ORA #$80                    ; A15F
    STA $0A0D,X                 ; A161
    LDA $0570                   ; A164
    CLC                         ; A167
    ADC #$60                    ; A168
    STA $08BD,X                 ; A16A
    LDA $056F                   ; A16D
    STA $08D2,X                 ; A170
    RTS                         ; A173
B1A5_A174:
    LDA $0A0D,X                 ; A174
    ORA #$80                    ; A177
    STA $0A0D,X                 ; A179
    LDA #$00                    ; A17C
    STA $08D2,X                 ; A17E
    LDA #$B8                    ; A181
    STA $08BD,X                 ; A183
    RTS                         ; A186
B1A5_A187:
    .addr B1A5_A189             ; A187
B1A5_A189:
    .addr B1A5_A18B             ; A189
B1A5_A18B:
    .addr B1A5_A18D             ; A18B
B1A5_A18D:
    .addr B1A5_A198             ; A18D
    .byte $10,$01,$00,$00,$00,$00,$08,$09,$FF
B1A5_A198:
    LDA $0BB1,X                 ; A198
    BEQ B1A5_A1A7               ; A19B
    JMP B1A5_A20C               ; A19D
    .byte $AD,$74,$05,$C9,$02,$F0,$65
B1A5_A1A7:
    LDA $0590                   ; A1A7
    STA $093B,X                 ; A1AA
    LDA $058A                   ; A1AD
    CMP #$01                    ; A1B0
    BEQ B1A5_A20C               ; A1B2
    LDA $0591                   ; A1B4
    BNE B1A5_A1E9               ; A1B7
    LDA $058B                   ; A1B9
    STA $0893,X                 ; A1BC
    LDA $058C                   ; A1BF
    STA $0854,X                 ; A1C2
    LDA #$00                    ; A1C5
    STA $0965,X                 ; A1C7
    LDA $058D                   ; A1CA
    STA $097A,X                 ; A1CD
    LDA #$FF                    ; A1D0
    STA $098F,X                 ; A1D2
    LDA #$F0                    ; A1D5
    STA $09A4,X                 ; A1D7
    LDA #$00                    ; A1DA
    STA $09B9,X                 ; A1DC
    LDA #$00                    ; A1DF
    STA $09CE,X                 ; A1E1
    LDA #$01                    ; A1E4
    STA $0591                   ; A1E6
B1A5_A1E9:
    LDA $058F                   ; A1E9
    STA $0C44,X                 ; A1EC
    LDA #$00                    ; A1EF
    STA $0C59,X                 ; A1F1
    LDA #$00                    ; A1F4
    STA $0C6E,X                 ; A1F6
    LDA $058C                   ; A1F9
    CMP $0854,X                 ; A1FC
    BCC B1A5_A20C               ; A1FF
    LDA $098F,X                 ; A201
    BNE B1A5_A20B               ; A204
    LDA #$01                    ; A206
    STA $0590                   ; A208
B1A5_A20B:
    RTS                         ; A20B
B1A5_A20C:
    LDA #$01                    ; A20C
    STA $058A                   ; A20E
    LDA #$02                    ; A211
    STA $0590                   ; A213
    LDA #$00                    ; A216
    STA $0BB1,X                 ; A218
    JSR ResetObjectMotion       ; A21B
    RTS                         ; A21E
B1A5_A21F:
    .addr B1A5_A221             ; A21F
B1A5_A221:
    .addr B1A5_A223             ; A221
B1A5_A223:
    .addr B1A5_A225             ; A223
B1A5_A225:
    .addr B1A5_A230             ; A225
    .byte $10,$01,$00,$00,$00,$00,$0A,$0B,$FF
B1A5_A230:
    LDA $0BB1,X                 ; A230
    BEQ B1A5_A23F               ; A233
    JMP B1A5_A295               ; A235
    .byte $AD,$74,$05,$C9,$02,$F0,$56
B1A5_A23F:
    LDA $0598                   ; A23F
    STA $093B,X                 ; A242
    LDA $0592                   ; A245
    CMP #$01                    ; A248
    BEQ B1A5_A295               ; A24A
    LDA $0599                   ; A24C
    BNE B1A5_A272               ; A24F
    LDA $0593                   ; A251
    STA $0893,X                 ; A254
    LDA $0594                   ; A257
    STA $0854,X                 ; A25A
    LDA #$00                    ; A25D
    STA $0965,X                 ; A25F
    LDA $0595                   ; A262
    STA $097A,X                 ; A265
    LDA #$FF                    ; A268
    STA $098F,X                 ; A26A
    LDA #$01                    ; A26D
    STA $0599                   ; A26F
B1A5_A272:
    LDA $0597                   ; A272
    STA $0C44,X                 ; A275
    LDA #$00                    ; A278
    STA $0C59,X                 ; A27A
    LDA #$00                    ; A27D
    STA $0C6E,X                 ; A27F
    LDA $0594                   ; A282
    CMP $0854,X                 ; A285
    BCC B1A5_A295               ; A288
    LDA $098F,X                 ; A28A
    BNE B1A5_A294               ; A28D
    LDA #$01                    ; A28F
    STA $0598                   ; A291
B1A5_A294:
    RTS                         ; A294
B1A5_A295:
    LDA #$01                    ; A295
    STA $0592                   ; A297
    LDA #$02                    ; A29A
    STA $0598                   ; A29C
    LDA #$00                    ; A29F
    STA $0BB1,X                 ; A2A1
    JSR ResetObjectMotion       ; A2A4
    RTS                         ; A2A7
B1A5_A2A8:
    .addr B1A5_A2AA             ; A2A8
B1A5_A2AA:
    .addr B1A5_A2AC             ; A2AA
B1A5_A2AC:
    .addr B1A5_A2AE             ; A2AC
B1A5_A2AE:
    .addr B1A5_A2B9             ; A2AE
    .byte $10,$01,$00,$00,$00,$00,$08,$09,$FF
B1A5_A2B9:
    LDA $0BB1,X                 ; A2B9
    BEQ B1A5_A2C8               ; A2BC
    JMP B1A5_A32D               ; A2BE
    .byte $AD,$74,$05,$C9,$02,$F0,$65
B1A5_A2C8:
    LDA $05A0                   ; A2C8
    STA $093B,X                 ; A2CB
    LDA $059A                   ; A2CE
    CMP #$01                    ; A2D1
    BEQ B1A5_A32D               ; A2D3
    LDA $05A1                   ; A2D5
    BNE B1A5_A30A               ; A2D8
    LDA $059B                   ; A2DA
    STA $0893,X                 ; A2DD
    LDA $059C                   ; A2E0
    STA $0854,X                 ; A2E3
    LDA #$00                    ; A2E6
    STA $0965,X                 ; A2E8
    LDA $059D                   ; A2EB
    STA $097A,X                 ; A2EE
    LDA #$FF                    ; A2F1
    STA $098F,X                 ; A2F3
    LDA #$20                    ; A2F6
    STA $09A4,X                 ; A2F8
    LDA #$01                    ; A2FB
    STA $09B9,X                 ; A2FD
    LDA #$00                    ; A300
    STA $09CE,X                 ; A302
    LDA #$01                    ; A305
    STA $05A1                   ; A307
B1A5_A30A:
    LDA $059F                   ; A30A
    STA $0C44,X                 ; A30D
    LDA #$00                    ; A310
    STA $0C59,X                 ; A312
    LDA #$00                    ; A315
    STA $0C6E,X                 ; A317
    LDA $059C                   ; A31A
    CMP $0854,X                 ; A31D
    BCC B1A5_A32D               ; A320
    LDA $098F,X                 ; A322
    BNE B1A5_A32C               ; A325
    LDA #$01                    ; A327
    STA $05A0                   ; A329
B1A5_A32C:
    RTS                         ; A32C
B1A5_A32D:
    LDA #$01                    ; A32D
    STA $059A                   ; A32F
    LDA #$02                    ; A332
    STA $05A0                   ; A334
    LDA #$00                    ; A337
    STA $0BB1,X                 ; A339
    JSR ResetObjectMotion       ; A33C
    RTS                         ; A33F
B1A5_A340:
    .addr B1A5_A342             ; A340
B1A5_A342:
    .addr B1A5_A344             ; A342
B1A5_A344:
    .addr B1A5_A346             ; A344
B1A5_A346:
    .addr B1A5_A351             ; A346
    .byte $10,$02,$00,$00,$00,$00,$0C,$0D,$FF
B1A5_A351:
    LDA $0BB1,X                 ; A351
    BEQ B1A5_A360               ; A354
    JMP B1A5_A3D0               ; A356
    .byte $AD,$74,$05,$C9,$02,$F0,$70
B1A5_A360:
    LDA $05A8                   ; A360
    STA $093B,X                 ; A363
    LDA $05A2                   ; A366
    CMP #$01                    ; A369
    BEQ B1A5_A3D0               ; A36B
    LDA $0586                   ; A36D
    ASL A                       ; A370
    TAY                         ; A371
    LDA B1A5_A906,Y             ; A372
    STA $05A6                   ; A375
    LDA $05A9                   ; A378
    BNE B1A5_A3AD               ; A37B
    LDA $05A3                   ; A37D
    STA $0893,X                 ; A380
    LDA $05A4                   ; A383
    STA $0854,X                 ; A386
    LDA #$00                    ; A389
    STA $0965,X                 ; A38B
    LDA $05A5                   ; A38E
    STA $097A,X                 ; A391
    LDA #$FF                    ; A394
    STA $098F,X                 ; A396
    LDA #$40                    ; A399
    STA $09A4,X                 ; A39B
    LDA #$01                    ; A39E
    STA $09B9,X                 ; A3A0
    LDA #$00                    ; A3A3
    STA $09CE,X                 ; A3A5
    LDA #$01                    ; A3A8
    STA $05A9                   ; A3AA
B1A5_A3AD:
    LDA $05A7                   ; A3AD
    STA $0C44,X                 ; A3B0
    LDA #$00                    ; A3B3
    STA $0C59,X                 ; A3B5
    LDA #$00                    ; A3B8
    STA $0C6E,X                 ; A3BA
    LDA $05A4                   ; A3BD
    CMP $0854,X                 ; A3C0
    BCC B1A5_A3D0               ; A3C3
    LDA $098F,X                 ; A3C5
    BNE B1A5_A3CF               ; A3C8
    LDA #$01                    ; A3CA
    STA $05A8                   ; A3CC
B1A5_A3CF:
    RTS                         ; A3CF
B1A5_A3D0:
    LDA #$01                    ; A3D0
    STA $05A2                   ; A3D2
    LDA #$02                    ; A3D5
    STA $05A8                   ; A3D7
    LDA #$00                    ; A3DA
    STA $0BB1,X                 ; A3DC
    JSR ResetObjectMotion       ; A3DF
    RTS                         ; A3E2
B1A5_A3E3:
    .addr B1A5_A3E5             ; A3E3
B1A5_A3E5:
    .addr B1A5_A3E7             ; A3E5
B1A5_A3E7:
    .addr B1A5_A3EB             ; A3E7
    .addr B1A5_A40B             ; A3E9
B1A5_A3EB:
    .addr B1A5_A3F4             ; A3EB
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A3F4:
    LDA $0574                   ; A3F4
    CMP #$02                    ; A3F7
    BNE B1A5_A40A               ; A3F9
    LDA #$01                    ; A3FB
    STA $0815,X                 ; A3FD
    LDA $09E3,X                 ; A400
    AND #$8F                    ; A403
    ORA #$80                    ; A405
    STA $09E3,X                 ; A407
B1A5_A40A:
    RTS                         ; A40A
B1A5_A40B:
    .addr B1A5_A417             ; A40B
    .byte $10,$04,$00,$00,$00,$00,$10,$11,$12,$13
B1A5_A417:
    LDA $0574                   ; A417
    BEQ B1A5_A434               ; A41A
    LDA $0A0D,X                 ; A41C
    ORA #$80                    ; A41F
    STA $0A0D,X                 ; A421
    LDA $0570                   ; A424
    CLC                         ; A427
    ADC #$16                    ; A428
    STA $08BD,X                 ; A42A
    LDA $056F                   ; A42D
    STA $08D2,X                 ; A430
    RTS                         ; A433
B1A5_A434:
    JSR ClearObject             ; A434
    RTS                         ; A437
B1A5_A438:
    .addr B1A5_A43A             ; A438
B1A5_A43A:
    .addr B1A5_A43C             ; A43A
B1A5_A43C:
    .addr B1A5_A440             ; A43C
    .addr B1A5_A460             ; A43E
B1A5_A440:
    .addr B1A5_A449             ; A440
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A449:
    LDA $0574                   ; A449
    CMP #$02                    ; A44C
    BNE B1A5_A45F               ; A44E
    LDA #$01                    ; A450
    STA $0815,X                 ; A452
    LDA $09E3,X                 ; A455
    AND #$8F                    ; A458
    ORA #$80                    ; A45A
    STA $09E3,X                 ; A45C
B1A5_A45F:
    RTS                         ; A45F
B1A5_A460:
    .addr B1A5_A46C             ; A460
    .byte $10,$04,$00,$00,$00,$00,$14,$15,$16,$17
B1A5_A46C:
    LDA $0574                   ; A46C
    BEQ B1A5_A489               ; A46F
    LDA $0A0D,X                 ; A471
    ORA #$80                    ; A474
    STA $0A0D,X                 ; A476
    LDA $0570                   ; A479
    CLC                         ; A47C
    ADC #$0F                    ; A47D
    STA $08BD,X                 ; A47F
    LDA $056F                   ; A482
    STA $08D2,X                 ; A485
    RTS                         ; A488
B1A5_A489:
    JSR ClearObject             ; A489
    RTS                         ; A48C
B1A5_A48D:
    .addr B1A5_A48F             ; A48D
B1A5_A48F:
    .addr B1A5_A491             ; A48F
B1A5_A491:
    .addr B1A5_A499             ; A491
    .addr B1A5_A4C2             ; A493
    .addr B1A5_A4F3             ; A495
    .addr B1A5_A51A             ; A497
B1A5_A499:
    .addr B1A5_A4A3             ; A499
    .byte $20,$02,$00,$00,$00,$00,$05,$FF
B1A5_A4A3:
    INC $0576                   ; A4A3
    LDA $0576                   ; A4A6
    CMP #$A0                    ; A4A9
    BCC B1A5_A4C1               ; A4AB
    LDA #$01                    ; A4AD
    STA $0815,X                 ; A4AF
    LDA $09E3,X                 ; A4B2
    AND #$8F                    ; A4B5
    ORA #$80                    ; A4B7
    STA $09E3,X                 ; A4B9
    LDA #$00                    ; A4BC
    STA $0576                   ; A4BE
B1A5_A4C1:
    RTS                         ; A4C1
B1A5_A4C2:
    .addr B1A5_A4CC             ; A4C2
    .byte $20,$02,$00,$00,$00,$00,$06,$FF
B1A5_A4CC:
    INC $0576                   ; A4CC
    LDA $0576                   ; A4CF
    CMP #$60                    ; A4D2
    BCC B1A5_A4F2               ; A4D4
    LDA #$01                    ; A4D6
    STA $0575                   ; A4D8
    JSR QueueReadyEndBlock      ; A4DB
    LDA #$02                    ; A4DE
    STA $0815,X                 ; A4E0
    LDA $09E3,X                 ; A4E3
    AND #$8F                    ; A4E6
    ORA #$80                    ; A4E8
    STA $09E3,X                 ; A4EA
    LDA #$00                    ; A4ED
    STA $0576                   ; A4EF
B1A5_A4F2:
    RTS                         ; A4F2
B1A5_A4F3:
    .addr B1A5_A4FC             ; A4F3
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A4FC:
    LDA $057E                   ; A4FC
    CMP #$04                    ; A4FF
    BCC B1A5_A519               ; A501
    LDA $0578                   ; A503
    CMP #$03                    ; A506
    BNE B1A5_A519               ; A508
    LDA #$03                    ; A50A
    STA $0815,X                 ; A50C
    LDA $09E3,X                 ; A50F
    AND #$8F                    ; A512
    ORA #$80                    ; A514
    STA $09E3,X                 ; A516
B1A5_A519:
    RTS                         ; A519
B1A5_A51A:
    .addr B1A5_A524             ; A51A
    .byte $10,$01,$00,$00,$00,$00,$07,$FF
B1A5_A524:
    LDA #$68                    ; A524
    STA $0893,X                 ; A526
    LDA #$58                    ; A529
    STA $0854,X                 ; A52B
    INC $0576                   ; A52E
    LDA $0576                   ; A531
    CMP #$B0                    ; A534
    BCC B1A5_A542               ; A536
    LDA #$00                    ; A538
    STA $0576                   ; A53A
    LDA #$01                    ; A53D
    STA $0589                   ; A53F
B1A5_A542:
    RTS                         ; A542
B1A5_A543:
    .addr B1A5_A545             ; A543
B1A5_A545:
    .addr B1A5_A547             ; A545
B1A5_A547:
    .addr B1A5_A54B             ; A547
    .addr B1A5_A569             ; A549
B1A5_A54B:
    .addr B1A5_A554             ; A54B
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A554:
    LDA $0578                   ; A554
    BEQ B1A5_A568               ; A557
    LDA #$01                    ; A559
    STA $0815,X                 ; A55B
    LDA $09E3,X                 ; A55E
    AND #$8F                    ; A561
    ORA #$80                    ; A563
    STA $09E3,X                 ; A565
B1A5_A568:
    RTS                         ; A568
B1A5_A569:
    .addr B1A5_A573             ; A569
    .byte $20,$02,$00,$00,$00,$00,$18,$19
B1A5_A573:
    LDA $0893,X                 ; A573
    CMP #$70                    ; A576
    BCC B1A5_A58A               ; A578
    LDA #$00                    ; A57A
    STA $09A4,X                 ; A57C
    LDA #$FD                    ; A57F
    STA $09B9,X                 ; A581
    LDA #$FF                    ; A584
    STA $09CE,X                 ; A586
    RTS                         ; A589
B1A5_A58A:
    LDA #$02                    ; A58A
    STA $0578                   ; A58C
    JSR ClearObjectVelX         ; A58F
    INC $0576                   ; A592
    LDA $0576                   ; A595
    CMP #$C0                    ; A598
    BCC B1A5_A5A9               ; A59A
    JSR ClearObject             ; A59C
    LDA #$03                    ; A59F
    STA $0578                   ; A5A1
    LDA #$00                    ; A5A4
    STA $0576                   ; A5A6
B1A5_A5A9:
    RTS                         ; A5A9
B1A5_A5AA:
    .addr B1A5_A5AC             ; A5AA
B1A5_A5AC:
    .addr B1A5_A5AE             ; A5AC
B1A5_A5AE:
    .addr B1A5_A5B4             ; A5AE
    .addr B1A5_A5D2             ; A5B0
    .addr B1A5_A606             ; A5B2
B1A5_A5B4:
    .addr B1A5_A5BD             ; A5B4
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A5BD:
    LDA $0578                   ; A5BD
    BEQ B1A5_A5D1               ; A5C0
    LDA #$01                    ; A5C2
    STA $0815,X                 ; A5C4
    LDA $09E3,X                 ; A5C7
    AND #$8F                    ; A5CA
    ORA #$80                    ; A5CC
    STA $09E3,X                 ; A5CE
B1A5_A5D1:
    RTS                         ; A5D1
B1A5_A5D2:
    .addr B1A5_A5DC             ; A5D2
    .byte $20,$01,$00,$00,$00,$00,$1A,$1B
B1A5_A5DC:
    LDA $0893,X                 ; A5DC
    CMP #$74                    ; A5DF
    BCS B1A5_A5F3               ; A5E1
    LDA #$00                    ; A5E3
    STA $09A4,X                 ; A5E5
    LDA #$03                    ; A5E8
    STA $09B9,X                 ; A5EA
    LDA #$00                    ; A5ED
    STA $09CE,X                 ; A5EF
    RTS                         ; A5F2
B1A5_A5F3:
    JSR ClearObjectVelX         ; A5F3
    LDA #$02                    ; A5F6
    STA $0815,X                 ; A5F8
    LDA $09E3,X                 ; A5FB
    AND #$8F                    ; A5FE
    ORA #$80                    ; A600
    STA $09E3,X                 ; A602
    RTS                         ; A605
B1A5_A606:
    .addr B1A5_A60F             ; A606
    .byte $20,$01,$00,$00,$00,$00,$1B
B1A5_A60F:
    LDA $0578                   ; A60F
    CMP #$03                    ; A612
    BNE B1A5_A619               ; A614
    JSR ClearObject             ; A616
B1A5_A619:
    RTS                         ; A619
B1A5_A61A:
    .addr B1A5_A61C             ; A61A
B1A5_A61C:
    .addr B1A5_A61E             ; A61C
B1A5_A61E:
    .addr B1A5_A622             ; A61E
    .addr B1A5_A642             ; A620
B1A5_A622:
    .addr B1A5_A62B             ; A622
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A62B:
    LDA $0578                   ; A62B
    CMP #$02                    ; A62E
    BNE B1A5_A641               ; A630
    LDA #$01                    ; A632
    STA $0815,X                 ; A634
    LDA $09E3,X                 ; A637
    AND #$8F                    ; A63A
    ORA #$80                    ; A63C
    STA $09E3,X                 ; A63E
B1A5_A641:
    RTS                         ; A641
B1A5_A642:
    .addr B1A5_A654             ; A642
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1A5_A654:
    LDA $09E3,X                 ; A654
    ORA #$10                    ; A657
    STA $09E3,X                 ; A659
    LDA $057C                   ; A65C
    STA $093B,X                 ; A65F
    LDA $0578                   ; A662
    CMP #$03                    ; A665
    BNE B1A5_A66C               ; A667
    JSR ClearObject             ; A669
B1A5_A66C:
    RTS                         ; A66C
B1A5_A66D:
    .addr B1A5_A66F             ; A66D
B1A5_A66F:
    .addr B1A5_A671             ; A66F
B1A5_A671:
    .addr B1A5_A675             ; A671
    .addr B1A5_A695             ; A673
B1A5_A675:
    .addr B1A5_A67E             ; A675
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A67E:
    LDA $0578                   ; A67E
    CMP #$02                    ; A681
    BNE B1A5_A694               ; A683
    LDA #$01                    ; A685
    STA $0815,X                 ; A687
    LDA $09E3,X                 ; A68A
    AND #$8F                    ; A68D
    ORA #$80                    ; A68F
    STA $09E3,X                 ; A691
B1A5_A694:
    RTS                         ; A694
B1A5_A695:
    .addr B1A5_A6A7             ; A695
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1A5_A6A7:
    LDA $09E3,X                 ; A6A7
    ORA #$10                    ; A6AA
    STA $09E3,X                 ; A6AC
    LDA $057D                   ; A6AF
    STA $093B,X                 ; A6B2
    LDA $0578                   ; A6B5
    CMP #$03                    ; A6B8
    BNE B1A5_A6BF               ; A6BA
    JSR ClearObject             ; A6BC
B1A5_A6BF:
    RTS                         ; A6BF
B1A5_A6C0:
    .addr B1A5_A6C2             ; A6C0
B1A5_A6C2:
    .addr B1A5_A6C4             ; A6C2
B1A5_A6C4:
    .addr B1A5_A6C8             ; A6C4
    .addr B1A5_A6E8             ; A6C6
B1A5_A6C8:
    .addr B1A5_A6D1             ; A6C8
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A6D1:
    LDA $0578                   ; A6D1
    CMP #$02                    ; A6D4
    BNE B1A5_A6E7               ; A6D6
    LDA #$01                    ; A6D8
    STA $0815,X                 ; A6DA
    LDA $09E3,X                 ; A6DD
    AND #$8F                    ; A6E0
    ORA #$80                    ; A6E2
    STA $09E3,X                 ; A6E4
B1A5_A6E7:
    RTS                         ; A6E7
B1A5_A6E8:
    .addr B1A5_A6FA             ; A6E8
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1A5_A6FA:
    LDA $09E3,X                 ; A6FA
    ORA #$10                    ; A6FD
    STA $09E3,X                 ; A6FF
    LDA $057C                   ; A702
    STA $093B,X                 ; A705
    LDA $0578                   ; A708
    CMP #$03                    ; A70B
    BNE B1A5_A712               ; A70D
    JSR ClearObject             ; A70F
B1A5_A712:
    RTS                         ; A712
B1A5_A713:
    .addr B1A5_A715             ; A713
B1A5_A715:
    .addr B1A5_A717             ; A715
B1A5_A717:
    .addr B1A5_A71B             ; A717
    .addr B1A5_A73B             ; A719
B1A5_A71B:
    .addr B1A5_A724             ; A71B
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A724:
    LDA $0578                   ; A724
    CMP #$02                    ; A727
    BNE B1A5_A73A               ; A729
    LDA #$01                    ; A72B
    STA $0815,X                 ; A72D
    LDA $09E3,X                 ; A730
    AND #$8F                    ; A733
    ORA #$80                    ; A735
    STA $09E3,X                 ; A737
B1A5_A73A:
    RTS                         ; A73A
B1A5_A73B:
    .addr B1A5_A74D             ; A73B
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1A5_A74D:
    LDA $09E3,X                 ; A74D
    ORA #$10                    ; A750
    STA $09E3,X                 ; A752
    LDA $057D                   ; A755
    STA $093B,X                 ; A758
    LDA $0578                   ; A75B
    CMP #$03                    ; A75E
    BNE B1A5_A765               ; A760
    JSR ClearObject             ; A762
B1A5_A765:
    RTS                         ; A765
B1A5_A766:
    .addr B1A5_A768             ; A766
B1A5_A768:
    .addr B1A5_A76A             ; A768
B1A5_A76A:
    .addr B1A5_A76C             ; A76A
B1A5_A76C:
    .addr B1A5_A775             ; A76C
    .byte $80,$01,$00,$00,$00,$00,$04
B1A5_A775:
    LDA $3F                     ; A775
    BNE B1A5_A77D               ; A777
    JSR ClearObject             ; A779
    RTS                         ; A77C
B1A5_A77D:
    LDA #$80                    ; A77D
    STA $0A0D,X                 ; A77F
    LDA #$60                    ; A782
    STA $08BD,X                 ; A784
    LDA #$70                    ; A787
    STA $08D2,X                 ; A789
    LDA $08E7,X                 ; A78C
    CMP #$FF                    ; A78F
    BEQ B1A5_A797               ; A791
    LDA #$80                    ; A793
    STA $3F                     ; A795
B1A5_A797:
    RTS                         ; A797
ResetObjectMotion:
; evidence: ClearObjectVelY, ClearObjectAccelY, ClearObjectVelX, ClearObjectAccelX, then zeroes the X and Y position triples
    JSR ClearObjectVelY         ; A798
    JSR ClearObjectAccelY       ; A79B
    JSR ClearObjectVelX         ; A79E
    JSR ClearObjectAccelX       ; A7A1
    LDA #$00                    ; A7A4
    STA $087E,X                 ; A7A6
    STA $0893,X                 ; A7A9
    STA $08A8,X                 ; A7AC
    STA $083F,X                 ; A7AF
    STA $0854,X                 ; A7B2
    STA $0869,X                 ; A7B5
    RTS                         ; A7B8
B1A5_A7B9:
    LDA #$09                    ; A7B9
    STA $057A                   ; A7BB
    STA $0579                   ; A7BE
    RTS                         ; A7C1
CheckPlayerCatch:
; unless $0574 is set: when object X has a hit partner ($0A76 bit 6), partner $0A61 low nibble 3: sound $12, partner $0BB1 = 1, $0574 = 1, catch count $057C/$057D + 1 and score digits $0579-$057B + 1; low nibble 4: sound $14, $0574 = 2
    LDA $0574                   ; A7C2
    BNE B1A5_A843               ; A7C5
    LDA $0A76,X                 ; A7C7
    AND #$40                    ; A7CA
    BEQ B1A5_A843               ; A7CC
    LDA $0A76,X                 ; A7CE
    AND #$3F                    ; A7D1
    TAY                         ; A7D3
    LDA $0A61,Y                 ; A7D4
    AND #$0F                    ; A7D7
    CMP #$03                    ; A7D9
    BNE B1A5_A830               ; A7DB
    LDA #$12                    ; A7DD
    STA $0E1F                   ; A7DF
    LDA #$01                    ; A7E2
    STA $0BB1,Y                 ; A7E4
    LDA #$01                    ; A7E7
    STA $0574                   ; A7E9
    LDA #$08                    ; A7EC
    STA $0588                   ; A7EE
    LDA $057C                   ; A7F1
    CMP #$09                    ; A7F4
    BNE B1A5_A80A               ; A7F6
    LDA #$00                    ; A7F8
    STA $057C                   ; A7FA
    LDA $057D                   ; A7FD
    CMP #$09                    ; A800
    BEQ B1A5_A80D               ; A802
    INC $057D                   ; A804
    JMP B1A5_A80D               ; A807
B1A5_A80A:
    INC $057C                   ; A80A
B1A5_A80D:
    LDA $0579                   ; A80D
    CMP #$09                    ; A810
    BNE B1A5_A844               ; A812
    LDA #$00                    ; A814
    STA $0579                   ; A816
    LDA $057A                   ; A819
    CMP #$09                    ; A81C
    BNE B1A5_A848               ; A81E
    LDA #$00                    ; A820
    STA $057A                   ; A822
    LDA $057B                   ; A825
    CMP #$09                    ; A828
    BEQ B1A5_A7B9               ; A82A
    INC $057B                   ; A82C
    RTS                         ; A82F
B1A5_A830:
    CMP #$04                    ; A830
    BNE B1A5_A843               ; A832
    LDA #$14                    ; A834
    STA $0E1F                   ; A836
    LDA #$01                    ; A839
    STA $0BB1,Y                 ; A83B
    LDA #$02                    ; A83E
    STA $0574                   ; A840
B1A5_A843:
    RTS                         ; A843
B1A5_A844:
    INC $0579                   ; A844
    RTS                         ; A847
B1A5_A848:
    INC $057A                   ; A848
    RTS                         ; A84B
DrawScore:
; evidence: draws decimal digits $057B/$057A/$0579 at offsets $1C/$1E/$20 with QueueScreenBlockX2; A80D carries $0579 into $057A
    LDA #$1E                    ; A84C
    STA $02                     ; A84E
    LDA #$00                    ; A850
    STA $03                     ; A852
    LDA $057A                   ; A854
    ASL A                       ; A857
    TAY                         ; A858
    LDA B1A5_A8BC,Y             ; A859
    STA $04                     ; A85C
    LDA B1A5_A8BD,Y             ; A85E
    STA $05                     ; A861
    LDA #$01                    ; A863
    STA $06                     ; A865
    LDA #$02                    ; A867
    STA $07                     ; A869
    JSR QueueScreenBlockX2      ; A86B
    LDA $0579                   ; A86E
    ASL A                       ; A871
    TAY                         ; A872
    LDA B1A5_A8BC,Y             ; A873
    STA $04                     ; A876
    LDA B1A5_A8BD,Y             ; A878
    STA $05                     ; A87B
    LDA #$20                    ; A87D
    STA $02                     ; A87F
    LDA #$00                    ; A881
    STA $03                     ; A883
    LDA #$01                    ; A885
    STA $06                     ; A887
    LDA #$02                    ; A889
    STA $07                     ; A88B
    JSR QueueScreenBlockX2      ; A88D
    LDA #$1C                    ; A890
    STA $02                     ; A892
    LDA #$00                    ; A894
    STA $03                     ; A896
    LDA $057B                   ; A898
    ASL A                       ; A89B
    TAY                         ; A89C
    LDA B1A5_A8BC,Y             ; A89D
    STA $04                     ; A8A0
    LDA B1A5_A8BD,Y             ; A8A2
    STA $05                     ; A8A5
    LDA #$01                    ; A8A7
    STA $06                     ; A8A9
    LDA #$02                    ; A8AB
    STA $07                     ; A8AD
    JSR QueueScreenBlockX2      ; A8AF
    LDA NMIFlag                 ; A8B2
    AND #$7F                    ; A8B4
    STA NMIFlag                 ; A8B6
    JSR WaitNMI                 ; A8B8
    RTS                         ; A8BB
B1A5_A8BC:
    .byte $1C
B1A5_A8BD:
    .byte $00,$1E,$00,$20,$00,$22,$00,$2A,$00,$2C,$00,$34,$00,$36,$00,$38
    .byte $00,$3A,$00
EraseLifeIcon:
; 2x2 stage block (offset $0018) to the PPU address picked by lives lost $057E (table $A8FC), then waits for the NMI
    LDA $057E                   ; A8D0
    ASL A                       ; A8D3
    TAY                         ; A8D4
    LDA B1A5_A8FC,Y             ; A8D5
    STA $02                     ; A8D8
    LDA B1A5_A8FD,Y             ; A8DA
    STA $03                     ; A8DD
    LDA #$18                    ; A8DF
    STA $04                     ; A8E1
    LDA #$00                    ; A8E3
    STA $05                     ; A8E5
    LDA #$02                    ; A8E7
    STA $06                     ; A8E9
    LDA #$02                    ; A8EB
    STA $07                     ; A8ED
    JSR QueueScreenBlockX2      ; A8EF
    LDA NMIFlag                 ; A8F2
    AND #$7F                    ; A8F4
    STA NMIFlag                 ; A8F6
    JSR WaitNMI                 ; A8F8
    RTS                         ; A8FB
B1A5_A8FC:
    .byte $12
B1A5_A8FD:
    .byte $00,$12,$00,$0E,$00,$0A,$00,$06,$00
B1A5_A906:
    .byte $FF,$00,$FF,$00,$F0,$00,$F0,$00,$80,$00,$80,$00,$60,$00
QueueReadyEndBlock:
; 6x2 stage block (offset $0930) to PPU $031C on both nametables (QueueScreenBlockX2, _2), then waits for the NMI; called when an object's $60-frame count ends and $0575 (play started) is set
    LDA #$30                    ; A914
    STA $04                     ; A916
    LDA #$09                    ; A918
    STA $05                     ; A91A
    LDA #$1C                    ; A91C
    STA $02                     ; A91E
    LDA #$03                    ; A920
    STA $03                     ; A922
    LDA #$06                    ; A924
    STA $06                     ; A926
    LDA #$02                    ; A928
    STA $07                     ; A92A
    JSR QueueScreenBlockX2      ; A92C
    LDA #$30                    ; A92F
    STA $04                     ; A931
    LDA #$09                    ; A933
    STA $05                     ; A935
    LDA #$1C                    ; A937
    STA $02                     ; A939
    LDA #$03                    ; A93B
    STA $03                     ; A93D
    LDA #$06                    ; A93F
    STA $06                     ; A941
    LDA #$02                    ; A943
    STA $07                     ; A945
    JSR QueueScreenBlockX2_2    ; A947
    LDA NMIFlag                 ; A94A
    AND #$7F                    ; A94C
    STA NMIFlag                 ; A94E
    JSR WaitNMI                 ; A950
    RTS                         ; A953
B1A5_A954:
    LDA StateMajor              ; A954
    AND #$0F                    ; A956
    JSR JumpTableA              ; A958
    .word State40               ; A95B
    .word State41               ; A95D
    .word State42               ; A95F
State40:
    LDA #$88                    ; A961
    STA PPUCTRL_Shadow          ; A963
    LDA PPUMASK_Shadow          ; A965
    ORA #$1E                    ; A967
    STA PPUMASK_Shadow          ; A969
    LDA #$40                    ; A96B
    STA Reg2010_Shadow          ; A96D
    LDA #$00                    ; A96F
    STA $55                     ; A971
    LDA #$02                    ; A973
    STA $58                     ; A975
    LDA #$00                    ; A977
    STA $59                     ; A979
    LDA #$00                    ; A97B
    STA $52                     ; A97D
    JSR LoadStage               ; A97F
    LDA #$00                    ; A982
    STA $057E                   ; A984
    STA $0586                   ; A987
    STA $0589                   ; A98A
    STA $0579                   ; A98D
    STA $057A                   ; A990
    STA $057B                   ; A993
    STA $0583                   ; A996
    STA $0584                   ; A999
    STA $0585                   ; A99C
    LDA #$41                    ; A99F
    JSR SetStateMajor           ; A9A1
    LDA #$01                    ; A9A4
    STA IRQEnable               ; A9A6
    LDA #$58                    ; A9A8
    STA PortC000Val             ; A9AA
    LDA #$00                    ; A9AC
    STA $0E1F                   ; A9AE
    RTS                         ; A9B1
State41:
    LDA #$00                    ; A9B2
    STA $8C                     ; A9B4
    STA $8D                     ; A9B6
    STA $8E                     ; A9B8
    STA $8F                     ; A9BA
    LDA #$00                    ; A9BC
    STA $55                     ; A9BE
    LDA #$02                    ; A9C0
    STA $58                     ; A9C2
    LDA #$00                    ; A9C4
    STA $59                     ; A9C6
    STA $0574                   ; A9C8
    STA $0578                   ; A9CB
    STA $057C                   ; A9CE
    STA $057D                   ; A9D1
    JSR InitLevelTime           ; A9D4
    JSR DrawScore               ; A9D7
    JSR QueueRoundStartBlock    ; A9DA
    JSR QueueLevelBlock         ; A9DD
    JSR QueueRoundStartBanner   ; A9E0
    JSR SpawnStageObjects       ; A9E3
    LDA #$42                    ; A9E6
    JSR SetStateMajor           ; A9E8
    RTS                         ; A9EB
State42:
    JSR RandomNext              ; A9EC
    LDA $0575                   ; A9EF
    BEQ B1A5_AA4C               ; A9F2
    LDA $0589                   ; A9F4
    BNE B1A5_AA33               ; A9F7
    LDA $0578                   ; A9F9
    BEQ B1A5_AA3C               ; A9FC
    CMP #$01                    ; A9FE
    BEQ B1A5_AA4C               ; AA00
    CMP #$02                    ; AA02
    BEQ B1A5_AA4C               ; AA04
    LDA $057E                   ; AA06
    CMP #$04                    ; AA09
    BCS B1A5_AA4C               ; AA0B
    LDA $0586                   ; AA0D
    CMP #$07                    ; AA10
    BCC B1A5_AA2A               ; AA12
    JSR QueueAllLevelsBanner    ; AA14
    JSR QueueRoundStartBlock    ; AA17
    LDA $5000                   ; AA1A
    LDA #$02                    ; AA1D
    STA $0574                   ; AA1F
    LDA #$00                    ; AA22
    STA $0586                   ; AA24
    JMP B1A5_AA33               ; AA27
B1A5_AA2A:
    JSR ClearObjectsAndSprites  ; AA2A
    LDA #$41                    ; AA2D
    JSR SetStateMajor           ; AA2F
    RTS                         ; AA32
B1A5_AA33:
    JSR ClearObjectsAndSprites  ; AA33
    LDA #$40                    ; AA36
    JSR SetStateMajor           ; AA38
    RTS                         ; AA3B
B1A5_AA3C:
    JSR HandlePause             ; AA3C
    LDA $0574                   ; AA3F
    CMP #$02                    ; AA42
    BEQ B1A5_AA4C               ; AA44
    JSR UpdateTimeCounter       ; AA46
    JSR UpdateLaunchRecords     ; AA49
B1A5_AA4C:
    RTS                         ; AA4C
SpawnPlayer:
; evidence: sets player X/Y $056F/$0570 = $7C/$A8, spawns type 0 there with SpawnObjectSlot0
    LDA #$7C                    ; AA4D
    STA $056F                   ; AA4F
    LDA #$A8                    ; AA52
    STA $0570                   ; AA54
    LDA #$00                    ; AA57
    STA $0D42                   ; AA59
    LDA $0570                   ; AA5C
    STA $0D46                   ; AA5F
    LDA #$00                    ; AA62
    STA $0D47                   ; AA64
    LDA $056F                   ; AA67
    STA $0D48                   ; AA6A
    LDA #$00                    ; AA6D
    STA $0D49                   ; AA6F
    LDA #$0A                    ; AA72
    STA $0D50                   ; AA74
    LDA #$01                    ; AA77
    STA $0D4A                   ; AA79
    JSR FillSpawnTemplate       ; AA7C
    JSR SpawnObjectSlot0        ; AA7F
    RTS                         ; AA82
SpawnObjectType1:
; object type 1 at (0,0) in slots 1-16 (FillSpawnTemplate, SpawnObjectSlots1to16)
    LDA #$01                    ; AA83
    STA $0D42                   ; AA85
    LDA #$00                    ; AA88
    STA $0D48                   ; AA8A
    STA $0D49                   ; AA8D
    STA $0D46                   ; AA90
    STA $0D47                   ; AA93
    LDA #$00                    ; AA96
    STA $0D4A                   ; AA98
    LDA #$0A                    ; AA9B
    STA $0D50                   ; AA9D
    JSR FillSpawnTemplate       ; AAA0
    JSR SpawnObjectSlots1to16   ; AAA3
    RTS                         ; AAA6
SpawnObjectType2:
; object type 2 at X 0, Y $B8 in slots 1-16
    LDA #$02                    ; AAA7
    STA $0D42                   ; AAA9
    LDA #$B8                    ; AAAC
    STA $0D46                   ; AAAE
    LDA #$00                    ; AAB1
    STA $0D48                   ; AAB3
    STA $0D49                   ; AAB6
    STA $0D47                   ; AAB9
    LDA #$00                    ; AABC
    STA $0D4A                   ; AABE
    LDA #$0A                    ; AAC1
    STA $0D50                   ; AAC3
    JSR FillSpawnTemplate       ; AAC6
    JSR SpawnObjectSlots1to16   ; AAC9
    RTS                         ; AACC
SpawnObjectType3:
; object type 3 at the position of launch record 0 ($058B X, $058C Y) in slots 1-16
    LDA #$03                    ; AACD
    STA $0D42                   ; AACF
    LDA $058C                   ; AAD2
    STA $0D46                   ; AAD5
    LDA $058B                   ; AAD8
    STA $0D48                   ; AADB
    LDA #$00                    ; AADE
    STA $0D49                   ; AAE0
    STA $0D47                   ; AAE3
    LDA #$2A                    ; AAE6
    STA $0D50                   ; AAE8
    LDA #$03                    ; AAEB
    STA $0D4A                   ; AAED
    LDA #$00                    ; AAF0
    STA $0D51                   ; AAF2
    JSR FillSpawnTemplate       ; AAF5
    JSR SpawnObjectSlots1to16   ; AAF8
    RTS                         ; AAFB
SpawnObjectType4:
; object type 4 at launch record 1 ($0593/$0594) in slots 1-16
    LDA #$04                    ; AAFC
    STA $0D42                   ; AAFE
    LDA $0594                   ; AB01
    STA $0D46                   ; AB04
    LDA $0593                   ; AB07
    STA $0D48                   ; AB0A
    LDA #$00                    ; AB0D
    STA $0D49                   ; AB0F
    STA $0D47                   ; AB12
    LDA #$2A                    ; AB15
    STA $0D50                   ; AB17
    LDA #$03                    ; AB1A
    STA $0D4A                   ; AB1C
    LDA #$00                    ; AB1F
    STA $0D51                   ; AB21
    JSR FillSpawnTemplate       ; AB24
    JSR SpawnObjectSlots1to16   ; AB27
    RTS                         ; AB2A
SpawnObjectType5:
; object type 5 at launch record 2 ($059B/$059C) in slots 1-16
    LDA #$05                    ; AB2B
    STA $0D42                   ; AB2D
    LDA $059C                   ; AB30
    STA $0D46                   ; AB33
    LDA $059B                   ; AB36
    STA $0D48                   ; AB39
    LDA #$00                    ; AB3C
    STA $0D49                   ; AB3E
    STA $0D47                   ; AB41
    LDA #$2A                    ; AB44
    STA $0D50                   ; AB46
    LDA #$03                    ; AB49
    STA $0D4A                   ; AB4B
    LDA #$00                    ; AB4E
    STA $0D51                   ; AB50
    JSR FillSpawnTemplate       ; AB53
    JSR SpawnObjectSlots1to16   ; AB56
    RTS                         ; AB59
SpawnObjectType6:
; object type 6 at launch record 3 ($05A3/$05A4) in slots 1-16
    LDA #$06                    ; AB5A
    STA $0D42                   ; AB5C
    LDA $05A4                   ; AB5F
    STA $0D46                   ; AB62
    LDA $05A3                   ; AB65
    STA $0D48                   ; AB68
    LDA #$00                    ; AB6B
    STA $0D49                   ; AB6D
    STA $0D47                   ; AB70
    LDA #$2A                    ; AB73
    STA $0D50                   ; AB75
    LDA #$04                    ; AB78
    STA $0D4A                   ; AB7A
    LDA #$00                    ; AB7D
    STA $0D51                   ; AB7F
    JSR FillSpawnTemplate       ; AB82
    JSR SpawnObjectSlots1to16   ; AB85
    RTS                         ; AB88
SpawnObjectType7:
; object type 7 at (0,0) in slots 1-16
    LDA #$07                    ; AB89
    STA $0D42                   ; AB8B
    STA $0D42                   ; AB8E
    LDA #$00                    ; AB91
    STA $0D48                   ; AB93
    STA $0D49                   ; AB96
    STA $0D46                   ; AB99
    STA $0D47                   ; AB9C
    LDA #$00                    ; AB9F
    STA $0D4A                   ; ABA1
    LDA #$4A                    ; ABA4
    STA $0D50                   ; ABA6
    JSR FillSpawnTemplate       ; ABA9
    JSR SpawnObjectSlots1to16   ; ABAC
    RTS                         ; ABAF
SpawnObjectType8:
; object type 8 at (0,0) in slots 1-16
    LDA #$08                    ; ABB0
    STA $0D42                   ; ABB2
    STA $0D42                   ; ABB5
    LDA #$00                    ; ABB8
    STA $0D48                   ; ABBA
    STA $0D49                   ; ABBD
    STA $0D46                   ; ABC0
    STA $0D47                   ; ABC3
    LDA #$00                    ; ABC6
    STA $0D4A                   ; ABC8
    LDA #$4A                    ; ABCB
    STA $0D50                   ; ABCD
    JSR FillSpawnTemplate       ; ABD0
    JSR SpawnObjectSlots1to16   ; ABD3
    RTS                         ; ABD6
SpawnObjectType9:
; clears $0575/$0576, object type 9 at ($78,$68) in slots 1-16
    LDA #$00                    ; ABD7
    STA $0575                   ; ABD9
    STA $0576                   ; ABDC
    LDA #$09                    ; ABDF
    STA $0D42                   ; ABE1
    STA $0D42                   ; ABE4
    LDA #$78                    ; ABE7
    STA $0D48                   ; ABE9
    LDA #$68                    ; ABEC
    STA $0D46                   ; ABEE
    LDA #$00                    ; ABF1
    STA $0D49                   ; ABF3
    STA $0D47                   ; ABF6
    LDA #$00                    ; ABF9
    STA $0D4A                   ; ABFB
    LDA #$0A                    ; ABFE
    STA $0D50                   ; AC00
    JSR FillSpawnTemplate       ; AC03
    JSR SpawnObjectSlots1to16   ; AC06
    RTS                         ; AC09
SpawnObjectType10:
; object type $0A at ($F0,$60) in slots 1-16
    LDA #$0A                    ; AC0A
    STA $0D42                   ; AC0C
    STA $0D42                   ; AC0F
    LDA #$F0                    ; AC12
    STA $0D48                   ; AC14
    LDA #$60                    ; AC17
    STA $0D46                   ; AC19
    LDA #$00                    ; AC1C
    STA $0D49                   ; AC1E
    STA $0D47                   ; AC21
    LDA #$00                    ; AC24
    STA $0D4A                   ; AC26
    LDA #$6A                    ; AC29
    STA $0D50                   ; AC2B
    JSR FillSpawnTemplate       ; AC2E
    JSR SpawnObjectSlots1to16   ; AC31
    RTS                         ; AC34
SpawnObjectType11:
; object type $0B at ($00,$70) in slots 1-16
    LDA #$0B                    ; AC35
    STA $0D42                   ; AC37
    STA $0D42                   ; AC3A
    LDA #$00                    ; AC3D
    STA $0D48                   ; AC3F
    LDA #$70                    ; AC42
    STA $0D46                   ; AC44
    LDA #$00                    ; AC47
    STA $0D49                   ; AC49
    STA $0D47                   ; AC4C
    LDA #$00                    ; AC4F
    STA $0D4A                   ; AC51
    LDA #$6A                    ; AC54
    STA $0D50                   ; AC56
    JSR FillSpawnTemplate       ; AC59
    JSR SpawnObjectSlots1to16   ; AC5C
    RTS                         ; AC5F
SpawnObjectType12:
; object type $0C at ($9A,$60) in slots 1-16
    LDA #$0C                    ; AC60
    STA $0D42                   ; AC62
    STA $0D42                   ; AC65
    LDA #$9A                    ; AC68
    STA $0D48                   ; AC6A
    LDA #$60                    ; AC6D
    STA $0D46                   ; AC6F
    LDA #$00                    ; AC72
    STA $0D49                   ; AC74
    STA $0D47                   ; AC77
    LDA #$00                    ; AC7A
    STA $0D4A                   ; AC7C
    LDA #$6A                    ; AC7F
    STA $0D50                   ; AC81
    JSR FillSpawnTemplate       ; AC84
    JSR SpawnObjectSlots1to16   ; AC87
    RTS                         ; AC8A
SpawnObjectType13:
; object type $0D at ($92,$60) in slots 1-16
    LDA #$0D                    ; AC8B
    STA $0D42                   ; AC8D
    STA $0D42                   ; AC90
    LDA #$92                    ; AC93
    STA $0D48                   ; AC95
    LDA #$60                    ; AC98
    STA $0D46                   ; AC9A
    LDA #$00                    ; AC9D
    STA $0D49                   ; AC9F
    STA $0D47                   ; ACA2
    LDA #$00                    ; ACA5
    STA $0D4A                   ; ACA7
    LDA #$6A                    ; ACAA
    STA $0D50                   ; ACAC
    JSR FillSpawnTemplate       ; ACAF
    JSR SpawnObjectSlots1to16   ; ACB2
    RTS                         ; ACB5
SpawnObjectType14:
; object type $0E at ($85,$70) in slots 1-16
    LDA #$0E                    ; ACB6
    STA $0D42                   ; ACB8
    STA $0D42                   ; ACBB
    LDA #$85                    ; ACBE
    STA $0D48                   ; ACC0
    LDA #$70                    ; ACC3
    STA $0D46                   ; ACC5
    LDA #$00                    ; ACC8
    STA $0D49                   ; ACCA
    STA $0D47                   ; ACCD
    LDA #$00                    ; ACD0
    STA $0D4A                   ; ACD2
    LDA #$6A                    ; ACD5
    STA $0D50                   ; ACD7
    JSR FillSpawnTemplate       ; ACDA
    JSR SpawnObjectSlots1to16   ; ACDD
    RTS                         ; ACE0
SpawnObjectType15:
; object type $0F at ($7D,$70) in slots 1-16
    LDA #$0F                    ; ACE1
    STA $0D42                   ; ACE3
    STA $0D42                   ; ACE6
    LDA #$7D                    ; ACE9
    STA $0D48                   ; ACEB
    LDA #$70                    ; ACEE
    STA $0D46                   ; ACF0
    LDA #$00                    ; ACF3
    STA $0D49                   ; ACF5
    STA $0D47                   ; ACF8
    LDA #$00                    ; ACFB
    STA $0D4A                   ; ACFD
    LDA #$6A                    ; AD00
    STA $0D50                   ; AD02
    JSR FillSpawnTemplate       ; AD05
    JSR SpawnObjectSlots1to16   ; AD08
    RTS                         ; AD0B
UpdateLaunchRecords:
; four 8-byte records at $058A (state, X, Y, Y speed, timer, Y acceleration): state 0, or a state other than 2 whose timer $058E has run out, becomes 2 with random X $0A-$E7, Y $58-$97, Y speed high byte $F9-$FC, GetLaunchGravity and timer $20-$4F; other states except 2 count the timer down
    LDA #$8A                    ; AD0C
    STA $00                     ; AD0E
    LDA #$05                    ; AD10
    STA $01                     ; AD12
    LDA #$08                    ; AD14
    STA $0572                   ; AD16
    LDA #$20                    ; AD19
    STA $0573                   ; AD1B
    LDY #$00                    ; AD1E
    LDX #$00                    ; AD20
B1A5_AD22:
    TYA                         ; AD22
    CMP $0573                   ; AD23
    BEQ B1A5_AD97               ; AD26
    LDA ($00),Y                 ; AD28
    BEQ B1A5_AD3E               ; AD2A
    CMP #$02                    ; AD2C
    BEQ B1A5_AD8E               ; AD2E
    LDA $058E,Y                 ; AD30
    BEQ B1A5_AD3E               ; AD33
    SEC                         ; AD35
    SBC #$01                    ; AD36
    STA $058E,Y                 ; AD38
    JMP B1A5_AD8E               ; AD3B
B1A5_AD3E:
    LDA #$02                    ; AD3E
    STA ($00),Y                 ; AD40
B1A5_AD42:
    JSR RandomNext              ; AD42
    LDA RandomSeed              ; AD45
    CMP #$0A                    ; AD47
    BCC B1A5_AD42               ; AD49
    CMP #$E8                    ; AD4B
    BCS B1A5_AD42               ; AD4D
    STA $058B,Y                 ; AD4F
B1A5_AD52:
    JSR RandomNext              ; AD52
    LDA RandomSeed              ; AD55
    CMP #$58                    ; AD57
    BCC B1A5_AD52               ; AD59
    CMP #$98                    ; AD5B
    BCS B1A5_AD52               ; AD5D
    STA $058C,Y                 ; AD5F
B1A5_AD62:
    JSR RandomNext              ; AD62
    LDA RandomSeed              ; AD65
    CMP #$F9                    ; AD67
    BCC B1A5_AD62               ; AD69
    CMP #$FD                    ; AD6B
    BCS B1A5_AD62               ; AD6D
    STA $058D,Y                 ; AD6F
    JSR GetLaunchGravity        ; AD72
    STA $058F,Y                 ; AD75
B1A5_AD78:
    JSR RandomNext              ; AD78
    CMP #$20                    ; AD7B
    BCC B1A5_AD78               ; AD7D
    CMP #$50                    ; AD7F
    BCS B1A5_AD78               ; AD81
    STA $058E,Y                 ; AD83
    LDA #$00                    ; AD86
    STA $0590,Y                 ; AD88
    STA $0591,Y                 ; AD8B
B1A5_AD8E:
    TYA                         ; AD8E
    CLC                         ; AD8F
    ADC $0572                   ; AD90
    TAY                         ; AD93
    JMP B1A5_AD22               ; AD94
B1A5_AD97:
    RTS                         ; AD97
SpawnStageObjects:
; evidence: calls SpawnPlayer and the type 1-$0F spawn routines AA83-ACE1 in turn
    JSR SpawnPlayer             ; AD98
    JSR SpawnObjectType1        ; AD9B
    JSR SpawnObjectType2        ; AD9E
    JSR SpawnObjectType3        ; ADA1
    JSR SpawnObjectType4        ; ADA4
    JSR SpawnObjectType5        ; ADA7
    JSR SpawnObjectType6        ; ADAA
    JSR SpawnObjectType7        ; ADAD
    JSR SpawnObjectType8        ; ADB0
    JSR SpawnObjectType9        ; ADB3
    JSR SpawnObjectType10       ; ADB6
    JSR SpawnObjectType11       ; ADB9
    JSR SpawnObjectType12       ; ADBC
    JSR SpawnObjectType13       ; ADBF
    JSR SpawnObjectType14       ; ADC2
    JSR SpawnObjectType15       ; ADC5
    RTS                         ; ADC8
FillSpawnTemplate:
; evidence: sets the fixed template fields $0D43-$0D45, $0D4B-$0D4F, $0D51 and $04/$05 = $0D42 before every SpawnObject call
    LDA #$00                    ; ADC9
    STA $0D43                   ; ADCB
    LDA #$00                    ; ADCE
    STA $0D44                   ; ADD0
    LDA #$00                    ; ADD3
    STA $0D45                   ; ADD5
    LDA #$00                    ; ADD8
    STA $0D4B                   ; ADDA
    LDA #$FF                    ; ADDD
    STA $0D4C                   ; ADDF
    LDA #$00                    ; ADE2
    STA $0D4D                   ; ADE4
    LDA #$0A                    ; ADE7
    STA $0D4E                   ; ADE9
    LDA #$08                    ; ADEC
    STA $0D4F                   ; ADEE
    LDA #$00                    ; ADF1
    STA $0D51                   ; ADF3
    LDA #$42                    ; ADF6
    STA $04                     ; ADF8
    LDA #$0D                    ; ADFA
    STA $05                     ; ADFC
    RTS                         ; ADFE
B1A5_ADFF:
    LDA #$01                    ; ADFF
    STA $0578                   ; AE01
    JSR DrawScore               ; AE04
    LDA $057D                   ; AE07
    CMP $0587                   ; AE0A
    BCS B1A5_AE19               ; AE0D
    INC $057E                   ; AE0F
    JSR EraseLifeIcon           ; AE12
    JSR QueueRoundFailedBlock   ; AE15
    RTS                         ; AE18
B1A5_AE19:
    INC $0586                   ; AE19
    JSR QueueRoundClearedBlock  ; AE1C
    RTS                         ; AE1F
UpdateTimeCounter:
; evidence: every $60 frames ($057F) counts digits $0580/$0581/$0582 up and redraws; at 999 jumps to ADFF which sets $0578 = 1
    LDA $0582                   ; AE20
    CMP #$09                    ; AE23
    BNE B1A5_AE35               ; AE25
    LDA $0581                   ; AE27
    CMP #$09                    ; AE2A
    BNE B1A5_AE35               ; AE2C
    LDA $0580                   ; AE2E
    CMP #$09                    ; AE31
    BEQ B1A5_ADFF               ; AE33
B1A5_AE35:
    INC $057F                   ; AE35
    LDA $057F                   ; AE38
    CMP #$60                    ; AE3B
    BCC B1A5_AE51               ; AE3D
    LDA #$00                    ; AE3F
    STA $057F                   ; AE41
    LDA $0580                   ; AE44
    CMP #$09                    ; AE47
    BEQ B1A5_AE52               ; AE49
    INC $0580                   ; AE4B
    JSR DrawTimeDigits          ; AE4E
B1A5_AE51:
    RTS                         ; AE51
B1A5_AE52:
    LDA #$00                    ; AE52
    STA $0580                   ; AE54
    LDA $0581                   ; AE57
    CMP #$09                    ; AE5A
    BEQ B1A5_AE65               ; AE5C
    INC $0581                   ; AE5E
    JSR DrawTimeDigits          ; AE61
    RTS                         ; AE64
B1A5_AE65:
    LDA #$00                    ; AE65
    STA $0581                   ; AE67
    LDA $0582                   ; AE6A
    CMP #$09                    ; AE6D
    BEQ B1A5_AE78               ; AE6F
    INC $0582                   ; AE71
    JSR DrawTimeDigits          ; AE74
    RTS                         ; AE77
B1A5_AE78:
    LDA #$00                    ; AE78
    STA $0580                   ; AE7A
    STA $0581                   ; AE7D
    STA $0582                   ; AE80
    JSR DrawTimeDigits          ; AE83
    RTS                         ; AE86
DrawTimeDigits:
; evidence: draws digits $0582/$0581/$0580 at offsets $34/$36/$38 with QueueScreenBlockX2
    LDA $0582                   ; AE87
    ASL A                       ; AE8A
    TAY                         ; AE8B
    LDA B1A5_AF97,Y             ; AE8C
    STA $04                     ; AE8F
    LDA B1A5_AF98,Y             ; AE91
    STA $05                     ; AE94
    LDA #$34                    ; AE96
    STA $02                     ; AE98
    LDA #$00                    ; AE9A
    STA $03                     ; AE9C
    LDA #$01                    ; AE9E
    STA $06                     ; AEA0
    LDA #$02                    ; AEA2
    STA $07                     ; AEA4
    JSR QueueScreenBlockX2      ; AEA6
    LDA $0581                   ; AEA9
    ASL A                       ; AEAC
    TAY                         ; AEAD
    LDA B1A5_AF97,Y             ; AEAE
    STA $04                     ; AEB1
    LDA B1A5_AF98,Y             ; AEB3
    STA $05                     ; AEB6
    LDA #$36                    ; AEB8
    STA $02                     ; AEBA
    LDA #$00                    ; AEBC
    STA $03                     ; AEBE
    LDA #$01                    ; AEC0
    STA $06                     ; AEC2
    LDA #$02                    ; AEC4
    STA $07                     ; AEC6
    JSR QueueScreenBlockX2      ; AEC8
    LDA $0580                   ; AECB
    ASL A                       ; AECE
    TAY                         ; AECF
    LDA B1A5_AF97,Y             ; AED0
    STA $04                     ; AED3
    LDA B1A5_AF98,Y             ; AED5
    STA $05                     ; AED8
    LDA #$38                    ; AEDA
    STA $02                     ; AEDC
    LDA #$00                    ; AEDE
    STA $03                     ; AEE0
    LDA #$01                    ; AEE2
    STA $06                     ; AEE4
    LDA #$02                    ; AEE6
    STA $07                     ; AEE8
    JSR QueueScreenBlockX2      ; AEEA
    RTS                         ; AEED
InitLevelTime:
; evidence: sets $0581/$0580 from a table by level $0586 and $0582 = 9, DrawTimeDigits, waits NMI
    LDA $0586                   ; AEEE
    ASL A                       ; AEF1
    TAY                         ; AEF2
    LDA B1A5_AFB9,Y             ; AEF3
    STA $0581                   ; AEF6
    LDA B1A5_AFBA,Y             ; AEF9
    STA $0580                   ; AEFC
    LDA #$09                    ; AEFF
    STA $0582                   ; AF01
    JSR DrawTimeDigits          ; AF04
    LDA NMIFlag                 ; AF07
    AND #$7F                    ; AF09
    STA NMIFlag                 ; AF0B
    JSR WaitNMI                 ; AF0D
    LDA $0586                   ; AF10
    ASL A                       ; AF13
    TAY                         ; AF14
    LDA B1A5_AFAC,Y             ; AF15
    STA $0587                   ; AF18
    LDA $0586                   ; AF1B
    ASL A                       ; AF1E
    TAY                         ; AF1F
    LDA B1A5_AFAB,Y             ; AF20
    ASL A                       ; AF23
    TAY                         ; AF24
    LDA B1A5_AF97,Y             ; AF25
    STA $04                     ; AF28
    LDA B1A5_AF98,Y             ; AF2A
    STA $05                     ; AF2D
    LDA #$2A                    ; AF2F
    STA $02                     ; AF31
    LDA #$00                    ; AF33
    STA $03                     ; AF35
    LDA #$01                    ; AF37
    STA $06                     ; AF39
    LDA #$02                    ; AF3B
    STA $07                     ; AF3D
    JSR QueueScreenBlockX2      ; AF3F
    LDA #$1C                    ; AF42
    STA $04                     ; AF44
    LDA #$00                    ; AF46
    STA $05                     ; AF48
    LDA #$22                    ; AF4A
    STA $02                     ; AF4C
    LDA #$00                    ; AF4E
    STA $03                     ; AF50
    JSR QueueBlock1x2           ; AF52
    LDA NMIFlag                 ; AF55
    AND #$7F                    ; AF57
    STA NMIFlag                 ; AF59
    JSR WaitNMI                 ; AF5B
    LDA #$1C                    ; AF5E
    STA $04                     ; AF60
    LDA #$00                    ; AF62
    STA $05                     ; AF64
    LDA #$2C                    ; AF66
    STA $02                     ; AF68
    LDA #$00                    ; AF6A
    STA $03                     ; AF6C
    JSR QueueBlock1x2           ; AF6E
    LDA NMIFlag                 ; AF71
    AND #$7F                    ; AF73
    STA NMIFlag                 ; AF75
    JSR WaitNMI                 ; AF77
    LDA #$18                    ; AF7A
    STA $04                     ; AF7C
    LDA #$00                    ; AF7E
    STA $05                     ; AF80
    LDA #$3A                    ; AF82
    STA $02                     ; AF84
    LDA #$00                    ; AF86
    STA $03                     ; AF88
    JSR QueueBlock1x2           ; AF8A
    LDA NMIFlag                 ; AF8D
    AND #$7F                    ; AF8F
    STA NMIFlag                 ; AF91
    JSR WaitNMI                 ; AF93
    RTS                         ; AF96
B1A5_AF97:
    .byte $3A
B1A5_AF98:
    .byte $00,$38,$00,$36,$00,$34,$00,$2C,$00,$2A,$00,$22,$00,$20,$00,$1E
    .byte $00,$1C,$00
B1A5_AFAB:
    .byte $06
B1A5_AFAC:
    .byte $03,$05,$04,$06,$03,$05,$04,$06,$03,$05,$04,$05,$04
B1A5_AFB9:
    .byte $03
B1A5_AFBA:
    .byte $09,$03,$09,$03,$09,$03,$09,$03,$09,$03,$09,$03,$09
GetLaunchGravity:
; A = Y speed high byte: $F9 -> $40, $FA -> $38, $FB -> $30, else $28 (stored as the record's Y acceleration $058F, used for $0C44)
    CMP #$F9                    ; AFC7
    BNE B1A5_AFCE               ; AFC9
    LDA #$40                    ; AFCB
    RTS                         ; AFCD
B1A5_AFCE:
    CMP #$FA                    ; AFCE
    BNE B1A5_AFD5               ; AFD0
    LDA #$38                    ; AFD2
    RTS                         ; AFD4
B1A5_AFD5:
    CMP #$FB                    ; AFD5
    BNE B1A5_AFDC               ; AFD7
    LDA #$30                    ; AFD9
    RTS                         ; AFDB
B1A5_AFDC:
    LDA #$28                    ; AFDC
    RTS                         ; AFDE
SpawnPauseObject:
; object type $10 at object 0's position in slots 1-16; called (JSR $AFDF) by HandlePause when Start pauses the game
    LDY #$00                    ; AFDF
    LDA #$10                    ; AFE1
    STA $0D42                   ; AFE3
    LDA #$00                    ; AFE6
    STA $0D43                   ; AFE8
    LDA #$00                    ; AFEB
    STA $0D44                   ; AFED
    LDA #$00                    ; AFF0
    STA $0D45                   ; AFF2
    LDA $0854,Y                 ; AFF5
    STA $0D46                   ; AFF8
    LDA $0869,Y                 ; AFFB
    STA $0D47                   ; AFFE
    LDA $0893,Y                 ; B001
    STA $0D48                   ; B004
    LDA $08A8,Y                 ; B007
    STA $0D49                   ; B00A
    LDA #$00                    ; B00D
    STA $0D4A                   ; B00F
    LDA #$00                    ; B012
    STA $0D4B                   ; B014
    LDA #$FF                    ; B017
    STA $0D4C                   ; B019
    LDA #$00                    ; B01C
    STA $0D4D                   ; B01E
    LDA #$0A                    ; B021
    STA $0D4E                   ; B023
    LDA #$08                    ; B026
    STA $0D4F                   ; B028
    LDA #$0A                    ; B02B
    STA $0D50                   ; B02D
    LDA #$00                    ; B030
    STA $0D51                   ; B032
    LDA #$42                    ; B035
    STA $04                     ; B037
    LDA #$0D                    ; B039
    STA $05                     ; B03B
    JSR EmptyStub               ; B03D
    JSR SpawnObjectSlots1to16   ; B040
    RTS                         ; B043
QueueRoundFailedBlock:
; 4x2 stage block (offset $0888) to PPU $031C on both nametables, waits for the NMI; called when the time runs out with fewer catches $057D than $0587 (after EraseLifeIcon)
    LDA #$88                    ; B044
    STA $04                     ; B046
    LDA #$08                    ; B048
    STA $05                     ; B04A
    LDA #$1C                    ; B04C
    STA $02                     ; B04E
    LDA #$03                    ; B050
    STA $03                     ; B052
    LDA #$04                    ; B054
    STA $06                     ; B056
    LDA #$02                    ; B058
    STA $07                     ; B05A
    JSR QueueScreenBlockX2      ; B05C
    LDA #$88                    ; B05F
    STA $04                     ; B061
    LDA #$08                    ; B063
    STA $05                     ; B065
    LDA #$1C                    ; B067
    STA $02                     ; B069
    LDA #$03                    ; B06B
    STA $03                     ; B06D
    LDA #$04                    ; B06F
    STA $06                     ; B071
    LDA #$02                    ; B073
    STA $07                     ; B075
    JSR QueueScreenBlockX2_2    ; B077
    LDA NMIFlag                 ; B07A
    AND #$7F                    ; B07C
    STA NMIFlag                 ; B07E
    JSR WaitNMI                 ; B080
    RTS                         ; B083
QueueLevelBlock:
; 6x2 stage block picked by level $0586 (table $B0D2) to PPU $031C on both nametables, waits for the NMI; called at round start
    LDA $0586                   ; B084
    ASL A                       ; B087
    TAY                         ; B088
    LDA B1A5_B0D2,Y             ; B089
    STA $04                     ; B08C
    LDA B1A5_B0D3,Y             ; B08E
    STA $05                     ; B091
    LDA #$1C                    ; B093
    STA $02                     ; B095
    LDA #$03                    ; B097
    STA $03                     ; B099
    LDA #$06                    ; B09B
    STA $06                     ; B09D
    LDA #$02                    ; B09F
    STA $07                     ; B0A1
    JSR QueueScreenBlockX2      ; B0A3
    LDA $0586                   ; B0A6
    ASL A                       ; B0A9
    TAY                         ; B0AA
    LDA B1A5_B0D2,Y             ; B0AB
    STA $04                     ; B0AE
    LDA B1A5_B0D3,Y             ; B0B0
    STA $05                     ; B0B3
    LDA #$1C                    ; B0B5
    STA $02                     ; B0B7
    LDA #$03                    ; B0B9
    STA $03                     ; B0BB
    LDA #$06                    ; B0BD
    STA $06                     ; B0BF
    LDA #$02                    ; B0C1
    STA $07                     ; B0C3
    JSR QueueScreenBlockX2_2    ; B0C5
    LDA NMIFlag                 ; B0C8
    AND #$7F                    ; B0CA
    STA NMIFlag                 ; B0CC
    JSR WaitNMI                 ; B0CE
    RTS                         ; B0D1
B1A5_B0D2:
    .byte $00
B1A5_B0D3:
    .byte $09,$0C,$09,$18,$09,$24,$09,$80,$09,$8C,$09,$98,$09
QueueAllLevelsBanner:
; 12x2 stage block (offset $0A00) to PPU $0294 on both nametables, waits for the NMI; called when the level counter $0586 reaches 7
    LDA #$00                    ; B0E0
    STA $04                     ; B0E2
    LDA #$0A                    ; B0E4
    STA $05                     ; B0E6
    LDA #$94                    ; B0E8
    STA $02                     ; B0EA
    LDA #$02                    ; B0EC
    STA $03                     ; B0EE
    LDA #$0C                    ; B0F0
    STA $06                     ; B0F2
    LDA #$02                    ; B0F4
    STA $07                     ; B0F6
    JSR QueueScreenBlockX2      ; B0F8
    LDA #$00                    ; B0FB
    STA $04                     ; B0FD
    LDA #$0A                    ; B0FF
    STA $05                     ; B101
    LDA #$94                    ; B103
    STA $02                     ; B105
    LDA #$02                    ; B107
    STA $03                     ; B109
    LDA #$0C                    ; B10B
    STA $06                     ; B10D
    LDA #$02                    ; B10F
    STA $07                     ; B111
    JSR QueueScreenBlockX2_2    ; B113
    LDA NMIFlag                 ; B116
    AND #$7F                    ; B118
    STA NMIFlag                 ; B11A
    JSR WaitNMI                 ; B11C
    RTS                         ; B11F
QueueBlock1x2:
; $06/$07 = 1x2, then QueueScreenBlockX2
    LDA #$01                    ; B120
    STA $06                     ; B122
    LDA #$02                    ; B124
    STA $07                     ; B126
    JSR QueueScreenBlockX2      ; B128
    RTS                         ; B12B
QueueRoundStartBlock:
; 4x2 stage block (offset $0890) to PPU $031C on both nametables, waits for the NMI; called at round start and after the last level
    LDA #$90                    ; B12C
    STA $04                     ; B12E
    LDA #$08                    ; B130
    STA $05                     ; B132
    LDA #$1C                    ; B134
    STA $02                     ; B136
    LDA #$03                    ; B138
    STA $03                     ; B13A
    LDA #$04                    ; B13C
    STA $06                     ; B13E
    LDA #$02                    ; B140
    STA $07                     ; B142
    JSR QueueScreenBlockX2      ; B144
    LDA #$90                    ; B147
    STA $04                     ; B149
    LDA #$08                    ; B14B
    STA $05                     ; B14D
    LDA #$1C                    ; B14F
    STA $02                     ; B151
    LDA #$03                    ; B153
    STA $03                     ; B155
    LDA #$04                    ; B157
    STA $06                     ; B159
    LDA #$02                    ; B15B
    STA $07                     ; B15D
    JSR QueueScreenBlockX2_2    ; B15F
    LDA NMIFlag                 ; B162
    AND #$7F                    ; B164
    STA NMIFlag                 ; B166
    JSR WaitNMI                 ; B168
    RTS                         ; B16B
QueueRoundClearedBlock:
; 4x2 stage block (offset $0898) to PPU $031C on both nametables, waits for the NMI; called when the time runs out with enough catches (level $0586 + 1)
    LDA #$98                    ; B16C
    STA $04                     ; B16E
    LDA #$08                    ; B170
    STA $05                     ; B172
    LDA #$1C                    ; B174
    STA $02                     ; B176
    LDA #$03                    ; B178
    STA $03                     ; B17A
    LDA #$04                    ; B17C
    STA $06                     ; B17E
    LDA #$02                    ; B180
    STA $07                     ; B182
    JSR QueueScreenBlockX2      ; B184
    LDA #$98                    ; B187
    STA $04                     ; B189
    LDA #$08                    ; B18B
    STA $05                     ; B18D
    LDA #$1C                    ; B18F
    STA $02                     ; B191
    LDA #$03                    ; B193
    STA $03                     ; B195
    LDA #$04                    ; B197
    STA $06                     ; B199
    LDA #$02                    ; B19B
    STA $07                     ; B19D
    JSR QueueScreenBlockX2_2    ; B19F
    LDA NMIFlag                 ; B1A2
    AND #$7F                    ; B1A4
    STA NMIFlag                 ; B1A6
    JSR WaitNMI                 ; B1A8
    RTS                         ; B1AB
QueueRoundStartBanner:
; 12x2 stage block (offset $0A18) to PPU $0294 on both nametables, waits for the NMI; called at round start
    LDA #$18                    ; B1AC
    STA $04                     ; B1AE
    LDA #$0A                    ; B1B0
    STA $05                     ; B1B2
    LDA #$94                    ; B1B4
    STA $02                     ; B1B6
    LDA #$02                    ; B1B8
    STA $03                     ; B1BA
    LDA #$0C                    ; B1BC
    STA $06                     ; B1BE
    LDA #$02                    ; B1C0
    STA $07                     ; B1C2
    JSR QueueScreenBlockX2      ; B1C4
    LDA #$18                    ; B1C7
    STA $04                     ; B1C9
    LDA #$0A                    ; B1CB
    STA $05                     ; B1CD
    LDA #$94                    ; B1CF
    STA $02                     ; B1D1
    LDA #$02                    ; B1D3
    STA $03                     ; B1D5
    LDA #$0C                    ; B1D7
    STA $06                     ; B1D9
    LDA #$02                    ; B1DB
    STA $07                     ; B1DD
    JSR QueueScreenBlockX2_2    ; B1DF
    LDA NMIFlag                 ; B1E2
    AND #$7F                    ; B1E4
    STA NMIFlag                 ; B1E6
    JSR WaitNMI                 ; B1E8
    RTS                         ; B1EB
    .incbin "baserom.bin", $34B1EC, $0E14   ; 0% read by CPU
