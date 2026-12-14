; Target Shoot -- bank $195, file $32A000-$32BFFF, CPU $A000-$BFFF
; code 4788 bytes, CPU data 691, graphics 0, untouched 3212
.segment "BANK_195"

    .byte $0A
B195_A001:
    .addr B195_A02D             ; A001
    .addr B195_A057             ; A003
    .addr B195_A073             ; A005
    .addr B195_A08F             ; A007
    .addr B195_A0D5             ; A009
    .addr B195_A11B             ; A00B
    .addr B195_A176             ; A00D
    .addr B195_A1D1             ; A00F
    .addr B195_A2A5             ; A011
    .addr B195_A379             ; A013
    .addr B195_A394             ; A015
    .addr B195_A3AD             ; A017
    .addr B195_A3C6             ; A019
    .addr B195_A3D9             ; A01B
    .addr B195_A3FB             ; A01D
    .addr B195_A434             ; A01F
    .addr B195_A455             ; A021
    .addr B195_A4D1             ; A023
    .addr B195_A4F1             ; A025
    .addr B195_A51A             ; A027
    .addr B195_A52A             ; A029
    .addr B195_A55E             ; A02B
B195_A02D:
    .addr B195_A02F             ; A02D
B195_A02F:
    .addr B195_A031             ; A02F
B195_A031:
    .addr B195_A033             ; A031
B195_A033:
    .addr B195_A03C             ; A033
    .byte $18,$01,$00,$00,$00,$00,$02
B195_A03C:
    LDA PadPressed              ; A03C
    AND #$80                    ; A03E
    BEQ B195_A049               ; A040
    JSR ClearObject             ; A042
    JSR SpawnType1InSlot0       ; A045
    RTS                         ; A048
B195_A049:
    LDA PadPressed              ; A049
    AND #$40                    ; A04B
    BEQ B195_A056               ; A04D
    JSR ClearObject             ; A04F
    JSR SpawnType2InSlot0       ; A052
    RTS                         ; A055
B195_A056:
    RTS                         ; A056
B195_A057:
    .addr B195_A059             ; A057
B195_A059:
    .addr B195_A05B             ; A059
B195_A05B:
    .addr B195_A05D             ; A05B
B195_A05D:
    .addr B195_A066             ; A05D
    .byte $18,$01,$00,$00,$00,$00,$1F
B195_A066:
    JSR CheckObjectAnimEnd      ; A066
    BNE B195_A072               ; A069
    JSR ClearObject             ; A06B
    JSR SpawnType0InSlot0       ; A06E
    RTS                         ; A071
B195_A072:
    RTS                         ; A072
B195_A073:
    .addr B195_A075             ; A073
B195_A075:
    .addr B195_A077             ; A075
B195_A077:
    .addr B195_A079             ; A077
B195_A079:
    .addr B195_A082             ; A079
    .byte $18,$01,$00,$00,$00,$00,$1D
B195_A082:
    JSR CheckObjectAnimEnd      ; A082
    BNE B195_A08E               ; A085
    JSR ClearObject             ; A087
    JSR SpawnType0InSlot0       ; A08A
    RTS                         ; A08D
B195_A08E:
    RTS                         ; A08E
B195_A08F:
    .addr B195_A091             ; A08F
B195_A091:
    .addr B195_A093             ; A091
B195_A093:
    .addr B195_A099             ; A093
    .addr B195_A0B8             ; A095
    .addr B195_A0CB             ; A097
B195_A099:
    .addr B195_A0A2             ; A099
    .byte $10,$01,$00,$00,$00,$00,$06
B195_A0A2:
    JSR LoadTypeMotionSet1      ; A0A2
    JSR SpawnType5AtTypePos     ; A0A5
    LDA #$01                    ; A0A8
    STA $081E,X                 ; A0AA
    LDA $0AB2,X                 ; A0AD
    AND #$8F                    ; A0B0
    ORA #$A0                    ; A0B2
    STA $0AB2,X                 ; A0B4
    RTS                         ; A0B7
B195_A0B8:
    .addr B195_A0C1             ; A0B8
    .byte $10,$01,$00,$00,$00,$00,$06
B195_A0C1:
    JSR CheckObjectInBand64     ; A0C1
    JSR CheckObjectInBand96     ; A0C4
    JSR LoadTypeFields8to10     ; A0C7
    RTS                         ; A0CA
B195_A0CB:
    .addr B195_A0D4             ; A0CB
    .byte $10,$01,$00,$00,$00,$00,$06
B195_A0D4:
    .byte $60
B195_A0D5:
    .addr B195_A0D7             ; A0D5
B195_A0D7:
    .addr B195_A0D9             ; A0D7
B195_A0D9:
    .addr B195_A0DF             ; A0D9
    .addr B195_A0FE             ; A0DB
    .addr B195_A111             ; A0DD
B195_A0DF:
    .addr B195_A0E8             ; A0DF
    .byte $10,$01,$00,$00,$00,$00,$08
B195_A0E8:
    JSR LoadTypeMotionSet1      ; A0E8
    JSR SpawnType6AtTypePos     ; A0EB
    LDA #$01                    ; A0EE
    STA $081E,X                 ; A0F0
    LDA $0AB2,X                 ; A0F3
    AND #$8F                    ; A0F6
    ORA #$A0                    ; A0F8
    STA $0AB2,X                 ; A0FA
    RTS                         ; A0FD
B195_A0FE:
    .addr B195_A107             ; A0FE
    .byte $10
B195_A101:
    .byte $01
B195_A102:
    .byte $00,$00,$00,$00,$08
B195_A107:
    JSR CheckObjectInBand64     ; A107
    JSR CheckObjectInBand96     ; A10A
    JSR LoadTypeFields8to10     ; A10D
    RTS                         ; A110
B195_A111:
    .addr B195_A11A             ; A111
    .byte $10,$01,$00,$00,$00,$00,$08
B195_A11A:
    .byte $60
B195_A11B:
    .addr B195_A11D             ; A11B
B195_A11D:
    .addr B195_A11F             ; A11D
B195_A11F:
    .addr B195_A123             ; A11F
    .addr B195_A13F             ; A121
B195_A123:
    .addr B195_A12C             ; A123
    .byte $10,$01,$00,$00,$00,$00,$07
B195_A12C:
    JSR LoadTypeMotionSet2      ; A12C
    LDA #$01                    ; A12F
    STA $081E,X                 ; A131
    LDA $0AB2,X                 ; A134
    AND #$8F                    ; A137
    ORA #$A0                    ; A139
    STA $0AB2,X                 ; A13B
    RTS                         ; A13E
B195_A13F:
    .addr B195_A148             ; A13F
    .byte $10,$01,$00,$00,$00,$00,$07
B195_A148:
    LDA $0AD0,X                 ; A148
    TAY                         ; A14B
    LDA EVTType,Y               ; A14C
    CMP #$03                    ; A14F
    BEQ B195_A157               ; A151
    JSR ClearObject             ; A153
    RTS                         ; A156
B195_A157:
    STX $0579                   ; A157
    LDA $0878,X                 ; A15A
    STA $057A                   ; A15D
    LDA $0878,Y                 ; A160
    SEC                         ; A163
    SBC $057A                   ; A164
    CMP #$06                    ; A167
    BCS B195_A175               ; A169
    TYA                         ; A16B
    TAX                         ; A16C
    JSR ClearObject             ; A16D
    LDA $0579                   ; A170
    TAX                         ; A173
    RTS                         ; A174
B195_A175:
    RTS                         ; A175
B195_A176:
    .addr B195_A178             ; A176
B195_A178:
    .addr B195_A17A             ; A178
B195_A17A:
    .addr B195_A17E             ; A17A
    .addr B195_A19A             ; A17C
B195_A17E:
    .addr B195_A187             ; A17E
    .byte $10,$01,$00,$00,$00,$00,$07
B195_A187:
    JSR LoadTypeMotionSet2      ; A187
    LDA #$01                    ; A18A
    STA $081E,X                 ; A18C
    LDA $0AB2,X                 ; A18F
    AND #$8F                    ; A192
    ORA #$A0                    ; A194
    STA $0AB2,X                 ; A196
    RTS                         ; A199
B195_A19A:
    .addr B195_A1A3             ; A19A
    .byte $10,$01,$00,$00,$00,$00,$07
B195_A1A3:
    LDA $0AD0,X                 ; A1A3
    TAY                         ; A1A6
    LDA EVTType,Y               ; A1A7
    CMP #$04                    ; A1AA
    BEQ B195_A1B2               ; A1AC
    JSR ClearObject             ; A1AE
    RTS                         ; A1B1
B195_A1B2:
    STX $0579                   ; A1B2
    LDA $0878,X                 ; A1B5
    STA $057A                   ; A1B8
    LDA $0878,Y                 ; A1BB
    SEC                         ; A1BE
    SBC $057A                   ; A1BF
    CMP #$06                    ; A1C2
    BCS B195_A1D0               ; A1C4
    TYA                         ; A1C6
    TAX                         ; A1C7
    JSR ClearObject             ; A1C8
    LDA $0579                   ; A1CB
    TAX                         ; A1CE
    RTS                         ; A1CF
B195_A1D0:
    RTS                         ; A1D0
B195_A1D1:
    .addr B195_A1D3             ; A1D1
B195_A1D3:
    .addr B195_A1D5             ; A1D3
B195_A1D5:
    .addr B195_A28C             ; A1D5
    .addr B195_A1DB             ; A1D7
    .addr B195_A272             ; A1D9
B195_A1DB:
    .addr B195_A1F1             ; A1DB
    .byte $18,$01,$80,$FF,$00,$00,$04
B195_A1E4:
    JSR ClearObject             ; A1E4
    LDA #$70                    ; A1E7
    STA $057B                   ; A1E9
    JSR SpawnType7InSlot24      ; A1EC
    RTS                         ; A1EF
B195_A1F0:
    RTS                         ; A1F0
B195_A1F1:
    JSR PlaceObjectAtBand64Mark ; A1F1
    JSR SetRisingVelocity       ; A1F4
    LDA $0878,X                 ; A1F7
    CMP #$30                    ; A1FA
    BCC B195_A1E4               ; A1FC
    LDA PadPressed              ; A1FE
    AND #$80                    ; A200
    BEQ B195_A1F0               ; A202
    LDA $0B84,X                 ; A204
    AND #$40                    ; A207
    BEQ B195_A221               ; A209
    STX $0579                   ; A20B
    LDA $0B84,X                 ; A20E
    AND #$3F                    ; A211
    TAY                         ; A213
    LDA $0B66,Y                 ; A214
    AND #$0F                    ; A217
    CMP #$03                    ; A219
    BEQ B195_A236               ; A21B
    CMP #$04                    ; A21D
    BEQ B195_A254               ; A21F
B195_A221:
    LDA #$11                    ; A221
    STA $07CD                   ; A223
    LDA #$02                    ; A226
    STA $081E,X                 ; A228
    LDA $0AB2,X                 ; A22B
    AND #$8F                    ; A22E
    ORA #$A0                    ; A230
    STA $0AB2,X                 ; A232
    RTS                         ; A235
B195_A236:
    LDA #$12                    ; A236
    STA $07CD                   ; A238
    JSR RemoveHitPair           ; A23B
    LDA #$0A                    ; A23E
    JSR SpawnTypeAAtObject      ; A240
    LDA #$70                    ; A243
    STA $057B                   ; A245
    JSR SpawnType7InSlot24      ; A248
    LDA #$01                    ; A24B
    STA $0590                   ; A24D
    JSR AddToRoundScore         ; A250
    RTS                         ; A253
B195_A254:
    LDA #$12                    ; A254
    STA $07CD                   ; A256
    JSR RemoveHitPair           ; A259
    LDA #$0B                    ; A25C
    JSR SpawnTypeAAtObject      ; A25E
    LDA #$70                    ; A261
    STA $057B                   ; A263
    JSR SpawnType7InSlot24      ; A266
    LDA #$03                    ; A269
    STA $0590                   ; A26B
    JSR AddToRoundScore         ; A26E
    RTS                         ; A271
B195_A272:
    .addr B195_A27B             ; A272
    .byte $18,$01,$00,$00,$00,$00,$05
B195_A27B:
    JSR CheckObjectAnimEnd      ; A27B
    BNE B195_A28B               ; A27E
    JSR ClearObject             ; A280
    LDA #$70                    ; A283
    STA $057B                   ; A285
    JSR SpawnType7InSlot24      ; A288
B195_A28B:
    RTS                         ; A28B
B195_A28C:
    .addr B195_A295             ; A28C
    .byte $18,$01,$00,$00,$00,$00,$04
B195_A295:
    LDA #$01                    ; A295
    STA $081E,X                 ; A297
    LDA $0AB2,X                 ; A29A
    AND #$8F                    ; A29D
    ORA #$A0                    ; A29F
    STA $0AB2,X                 ; A2A1
    RTS                         ; A2A4
B195_A2A5:
    .addr B195_A2A7             ; A2A5
B195_A2A7:
    .addr B195_A2A9             ; A2A7
B195_A2A9:
    .addr B195_A360             ; A2A9
    .addr B195_A2AF             ; A2AB
    .addr B195_A346             ; A2AD
B195_A2AF:
    .addr B195_A2C5             ; A2AF
    .byte $18,$01,$80,$FF,$00,$00,$04
B195_A2B8:
    JSR ClearObject             ; A2B8
    LDA #$70                    ; A2BB
    STA $057C                   ; A2BD
    JSR SpawnType8InSlot25      ; A2C0
    RTS                         ; A2C3
B195_A2C4:
    RTS                         ; A2C4
B195_A2C5:
    JSR PlaceObjectAtBand96Mark ; A2C5
    JSR SetRisingVelocity       ; A2C8
    LDA $0878,X                 ; A2CB
    CMP #$30                    ; A2CE
    BCC B195_A2B8               ; A2D0
    LDA PadPressed              ; A2D2
    AND #$40                    ; A2D4
    BEQ B195_A2C4               ; A2D6
    LDA $0B84,X                 ; A2D8
    AND #$40                    ; A2DB
    BEQ B195_A2F5               ; A2DD
    STX $0579                   ; A2DF
    LDA $0B84,X                 ; A2E2
    AND #$3F                    ; A2E5
    TAY                         ; A2E7
    LDA $0B66,Y                 ; A2E8
    AND #$0F                    ; A2EB
    CMP #$03                    ; A2ED
    BEQ B195_A30A               ; A2EF
    CMP #$04                    ; A2F1
    BEQ B195_A328               ; A2F3
B195_A2F5:
    LDA #$11                    ; A2F5
    STA $07CD                   ; A2F7
    LDA #$02                    ; A2FA
    STA $081E,X                 ; A2FC
    LDA $0AB2,X                 ; A2FF
    AND #$8F                    ; A302
    ORA #$A0                    ; A304
    STA $0AB2,X                 ; A306
    RTS                         ; A309
B195_A30A:
    LDA #$12                    ; A30A
    STA $07CD                   ; A30C
    JSR RemoveHitPair           ; A30F
    LDA #$0A                    ; A312
    JSR SpawnTypeAAtObject      ; A314
    LDA #$70                    ; A317
    STA $057C                   ; A319
    JSR SpawnType8InSlot25      ; A31C
    LDA #$01                    ; A31F
    STA $0590                   ; A321
    JSR AddToRoundScore         ; A324
    RTS                         ; A327
B195_A328:
    LDA #$12                    ; A328
    STA $07CD                   ; A32A
    JSR RemoveHitPair           ; A32D
    LDA #$0B                    ; A330
    JSR SpawnTypeAAtObject      ; A332
    LDA #$70                    ; A335
    STA $057C                   ; A337
    JSR SpawnType8InSlot25      ; A33A
    LDA #$03                    ; A33D
    STA $0590                   ; A33F
    JSR AddToRoundScore         ; A342
    RTS                         ; A345
B195_A346:
    .addr B195_A34F             ; A346
    .byte $18,$01,$00,$00,$00,$00,$05
B195_A34F:
    JSR CheckObjectAnimEnd      ; A34F
    BNE B195_A35F               ; A352
    JSR ClearObject             ; A354
    LDA #$70                    ; A357
    STA $057C                   ; A359
    JSR SpawnType8InSlot25      ; A35C
B195_A35F:
    RTS                         ; A35F
B195_A360:
    .addr B195_A369             ; A360
    .byte $18,$01,$00,$00,$00,$00,$04
B195_A369:
    LDA #$01                    ; A369
    STA $081E,X                 ; A36B
    LDA $0AB2,X                 ; A36E
    AND #$8F                    ; A371
    ORA #$A0                    ; A373
    STA $0AB2,X                 ; A375
    RTS                         ; A378
B195_A379:
    .addr B195_A37B             ; A379
B195_A37B:
    .addr B195_A37D             ; A37B
B195_A37D:
    .addr B195_A37F             ; A37D
B195_A37F:
    .addr B195_A38A             ; A37F
    .byte $10,$03,$00,$00,$00,$00,$0B,$0C,$0D
B195_A38A:
    JSR CheckObjectAnimEnd      ; A38A
    BNE B195_A393               ; A38D
    JSR ClearObject             ; A38F
    RTS                         ; A392
B195_A393:
    RTS                         ; A393
B195_A394:
    .addr B195_A396             ; A394
B195_A396:
    .addr B195_A398             ; A396
B195_A398:
    .addr B195_A39A             ; A398
B195_A39A:
    .addr B195_A3A3             ; A39A
    .byte $20,$01,$00,$00,$00,$00,$09
B195_A3A3:
    JSR CheckObjectAnimEnd      ; A3A3
    BNE B195_A3AC               ; A3A6
    JSR ClearObject             ; A3A8
    RTS                         ; A3AB
B195_A3AC:
    RTS                         ; A3AC
B195_A3AD:
    .addr B195_A3AF             ; A3AD
B195_A3AF:
    .addr B195_A3B1             ; A3AF
B195_A3B1:
    .addr B195_A3B3             ; A3B1
B195_A3B3:
    .addr B195_A3BC             ; A3B3
    .byte $20,$01,$00,$00,$00,$00,$0A
B195_A3BC:
    JSR CheckObjectAnimEnd      ; A3BC
    BNE B195_A3C5               ; A3BF
    JSR ClearObject             ; A3C1
    RTS                         ; A3C4
B195_A3C5:
    RTS                         ; A3C5
B195_A3C6:
    .addr B195_A3C8             ; A3C6
B195_A3C8:
    .addr B195_A3CA             ; A3C8
B195_A3CA:
    .addr B195_A3CC             ; A3CA
B195_A3CC:
    .addr B195_A3D8             ; A3CC
    .byte $18,$04,$00,$00,$00,$00,$0E,$FF,$0E,$FF
B195_A3D8:
    RTS                         ; A3D8
B195_A3D9:
    .addr B195_A3DB             ; A3D9
B195_A3DB:
    .addr B195_A3DD             ; A3DB
B195_A3DD:
    .addr B195_A3DF             ; A3DD
B195_A3DF:
    .addr B195_A3EF             ; A3DF
    .byte $18,$08,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01
B195_A3EF:
    JSR CheckObjectAnimEnd      ; A3EF
    BNE B195_A3FA               ; A3F2
    JSR ClearObject             ; A3F4
    JSR FinishRound             ; A3F7
B195_A3FA:
    RTS                         ; A3FA
B195_A3FB:
    .addr B195_A3FD             ; A3FB
B195_A3FD:
    .addr B195_A3FF             ; A3FD
B195_A3FF:
    .addr B195_A401             ; A3FF
B195_A401:
    .addr B195_A411             ; A401
    .byte $10,$08,$00,$00,$00,$00,$1E,$FF,$1E,$FF,$1E,$FF,$1E,$FF
B195_A411:
    LDA $3F                     ; A411
    BNE B195_A419               ; A413
    JSR ClearObject             ; A415
    RTS                         ; A418
B195_A419:
    LDA #$80                    ; A419
    STA $0AEE,X                 ; A41B
    LDA #$80                    ; A41E
    STA $090E,X                 ; A420
    LDA #$68                    ; A423
    STA $092C,X                 ; A425
    LDA $094A,X                 ; A428
    CMP #$FF                    ; A42B
    BEQ B195_A433               ; A42D
    LDA #$80                    ; A42F
    STA $3F                     ; A431
B195_A433:
    RTS                         ; A433
B195_A434:
    .addr B195_A436             ; A434
B195_A436:
    .addr B195_A438             ; A436
B195_A438:
    .addr B195_A43A             ; A438
B195_A43A:
    .addr B195_A443             ; A43A
    .byte $10,$01,$00,$00,$00,$00,$12
B195_A443:
    LDA PadPressed              ; A443
    AND #$80                    ; A445
    BEQ B195_A454               ; A447
    JSR ClearObject             ; A449
    LDA #$FE                    ; A44C
    STA $07CD                   ; A44E
    JMP ReturnToMenu            ; A451
B195_A454:
    RTS                         ; A454
B195_A455:
    .addr B195_A457             ; A455
B195_A457:
    .addr B195_A459             ; A457
B195_A459:
    .addr B195_A46D             ; A459
    .addr B195_A477             ; A45B
    .addr B195_A481             ; A45D
    .addr B195_A48B             ; A45F
    .addr B195_A495             ; A461
    .addr B195_A49F             ; A463
    .addr B195_A4A9             ; A465
    .addr B195_A4B3             ; A467
    .addr B195_A4BD             ; A469
    .addr B195_A4C7             ; A46B
B195_A46D:
    .addr B195_A476             ; A46D
    .byte $10,$01,$00,$00,$00,$00,$13
B195_A476:
    RTS                         ; A476
B195_A477:
    .addr B195_A480             ; A477
    .byte $10,$01,$00,$00,$00,$00,$14
B195_A480:
    RTS                         ; A480
B195_A481:
    .addr B195_A48A             ; A481
    .byte $10,$01,$00,$00,$00,$00,$15
B195_A48A:
    .byte $60
B195_A48B:
    .addr B195_A494             ; A48B
    .byte $10,$01,$00,$00,$00,$00,$16
B195_A494:
    .byte $60
B195_A495:
    .addr B195_A49E             ; A495
    .byte $10,$01,$00,$00,$00,$00,$17
B195_A49E:
    RTS                         ; A49E
B195_A49F:
    .addr B195_A4A8             ; A49F
    .byte $10,$01,$00,$00,$00,$00,$18
B195_A4A8:
    .byte $60
B195_A4A9:
    .addr B195_A4B2             ; A4A9
    .byte $10,$01,$00,$00,$00,$00,$19
B195_A4B2:
    .byte $60
B195_A4B3:
    .addr B195_A4BC             ; A4B3
    .byte $10,$01,$00,$00,$00,$00,$1A
B195_A4BC:
    .byte $60
B195_A4BD:
    .addr B195_A4C6             ; A4BD
    .byte $10,$01,$00,$00,$00,$00,$1B
B195_A4C6:
    .byte $60
B195_A4C7:
    .addr B195_A4D0             ; A4C7
    .byte $10,$01,$00,$00,$00,$00,$1C
B195_A4D0:
    .byte $60
B195_A4D1:
    .addr B195_A4D3             ; A4D1
B195_A4D3:
    .addr B195_A4D5             ; A4D3
B195_A4D5:
    .addr B195_A4D7             ; A4D5
B195_A4D7:
    .addr B195_A4E5             ; A4D7
    .byte $10,$06,$00,$00,$00,$00,$10,$FF,$10,$FF,$10,$FF
B195_A4E5:
    JSR CheckObjectAnimEnd      ; A4E5
    BNE B195_A4F0               ; A4E8
    JSR ClearObject             ; A4EA
    JSR SpawnType12Object       ; A4ED
B195_A4F0:
    RTS                         ; A4F0
B195_A4F1:
    .addr B195_A4F3             ; A4F1
B195_A4F3:
    .addr B195_A4F5             ; A4F3
B195_A4F5:
    .addr B195_A4F7             ; A4F5
B195_A4F7:
    .addr B195_A505             ; A4F7
    .byte $10,$06,$00,$00,$00,$00,$11,$FF,$11,$FF,$11,$FF
B195_A505:
    JSR CheckObjectAnimEnd      ; A505
    BNE B195_A519               ; A508
    STX $0599                   ; A50A
    JSR ClearObjectsAndSprites  ; A50D
    LDA $0599                   ; A510
    TAX                         ; A513
    LDA #$43                    ; A514
    JSR SetStateMajor           ; A516
B195_A519:
    RTS                         ; A519
B195_A51A:
    .addr B195_A51C             ; A51A
B195_A51C:
    .addr B195_A51E             ; A51C
B195_A51E:
    .addr B195_A520             ; A51E
B195_A520:
    .addr B195_A529             ; A520
    .byte $10,$01,$00,$00,$00,$00,$03
B195_A529:
    RTS                         ; A529
B195_A52A:
    .byte $2C,$A5,$2E,$A5,$30,$A5,$40,$A5,$20,$08,$00,$00,$00,$00,$0F,$FF
    .byte $0F,$FF,$0F,$FF,$0F,$FF,$20,$FA,$F2,$D0,$0F,$20,$25,$EF,$AD,$8F
    .byte $05,$C9,$09,$F0,$06,$A9,$41,$20,$F5,$E8,$60,$20,$7E,$AB,$A9,$47
    .byte $20,$F5,$E8,$60
B195_A55E:
    .addr B195_A560             ; A55E
B195_A560:
    .addr B195_A562             ; A560
B195_A562:
    .addr B195_A564             ; A562
B195_A564:
    .addr B195_A56D             ; A564
    .byte $80,$01,$00,$00,$00,$00,$20
B195_A56D:
    JSR CheckObjectAnimEnd      ; A56D
    BNE B195_A57F               ; A570
    STX $0599                   ; A572
    JSR ClearObjectsAndSprites  ; A575
    LDA $0599                   ; A578
    TAX                         ; A57B
    JSR CheckBestRoundPasses    ; A57C
B195_A57F:
    RTS                         ; A57F
LoadTypeMotionSet1:
; evidence: reads bytes 2-7 of the type record (table $B05F by $0D46,X) into $0A58/$0A76/$0A94/$09FE/$0A1C/$0A3A, then ClearObjectAccelX
    LDA $0D46,X                 ; A580
    ASL A                       ; A583
    TAY                         ; A584
    LDA B195_B05F,Y             ; A585
    STA $00                     ; A588
    LDA B195_B05F+1,Y           ; A58A
    STA $01                     ; A58D
    LDY #$02                    ; A58F
    LDA ($00),Y                 ; A591
    STA $0A58,X                 ; A593
    INY                         ; A596
    LDA ($00),Y                 ; A597
    STA $0A76,X                 ; A599
    INY                         ; A59C
    LDA ($00),Y                 ; A59D
    STA $0A94,X                 ; A59F
    INY                         ; A5A2
    LDA ($00),Y                 ; A5A3
    STA $09FE,X                 ; A5A5
    INY                         ; A5A8
    LDA ($00),Y                 ; A5A9
    STA $0A1C,X                 ; A5AB
    INY                         ; A5AE
    LDA ($00),Y                 ; A5AF
    STA $0A3A,X                 ; A5B1
    JSR ClearObjectAccelX       ; A5B4
    RTS                         ; A5B7
LoadTypeFields8to10:
; evidence: reads bytes 8-10 of the type record into $0E18/$0E36/$0E54
    LDA $0D46,X                 ; A5B8
    ASL A                       ; A5BB
    TAY                         ; A5BC
    LDA B195_B05F,Y             ; A5BD
    STA $00                     ; A5C0
    LDA B195_B05F+1,Y           ; A5C2
    STA $01                     ; A5C5
    LDY #$08                    ; A5C7
    LDA ($00),Y                 ; A5C9
    STA $0E18,X                 ; A5CB
    INY                         ; A5CE
    LDA ($00),Y                 ; A5CF
    STA $0E36,X                 ; A5D1
    INY                         ; A5D4
    LDA ($00),Y                 ; A5D5
    STA $0E54,X                 ; A5D7
    RTS                         ; A5DA
LoadTypeMotionSet2:
; evidence: reads bytes 13-18 of the type record into the same six fields as A580, then clears X and Y accel
    LDA $0D46,X                 ; A5DB
    ASL A                       ; A5DE
    TAY                         ; A5DF
    LDA B195_B05F,Y             ; A5E0
    STA $00                     ; A5E3
    LDA B195_B05F+1,Y           ; A5E5
    STA $01                     ; A5E8
    LDY #$0D                    ; A5EA
    LDA ($00),Y                 ; A5EC
    STA $0A58,X                 ; A5EE
    INY                         ; A5F1
    LDA ($00),Y                 ; A5F2
    STA $0A76,X                 ; A5F4
    INY                         ; A5F7
    LDA ($00),Y                 ; A5F8
    STA $0A94,X                 ; A5FA
    INY                         ; A5FD
    LDA ($00),Y                 ; A5FE
    STA $09FE,X                 ; A600
    INY                         ; A603
    LDA ($00),Y                 ; A604
    STA $0A1C,X                 ; A606
    INY                         ; A609
    LDA ($00),Y                 ; A60A
    STA $0A3A,X                 ; A60C
    JSR ClearObjectAccelX       ; A60F
    JSR ClearObjectAccelY       ; A612
    RTS                         ; A615
SpawnType5AtTypePos:
; evidence: spawn template type 5, X/Y from bytes 11-12 of the current object's type record
    LDA #$05                    ; A616
    STA $0F82                   ; A618
    LDA #$2A                    ; A61B
    STA $0F90                   ; A61D
    LDA #$05                    ; A620
    STA $0F8A                   ; A622
    LDA #$00                    ; A625
    STA $0F83                   ; A627
    LDA $0D46,X                 ; A62A
    ASL A                       ; A62D
    TAY                         ; A62E
    LDA B195_B05F,Y             ; A62F
    STA $00                     ; A632
    LDA B195_B05F+1,Y           ; A634
    STA $01                     ; A637
    LDY #$0B                    ; A639
    LDA ($00),Y                 ; A63B
    STA $0F88                   ; A63D
    INY                         ; A640
    LDA ($00),Y                 ; A641
    STA $0F86                   ; A643
    LDA #$00                    ; A646
    STA $0F89                   ; A648
    STA $0F87                   ; A64B
    LDA #$00                    ; A64E
    STA $0F84                   ; A650
    LDA #$00                    ; A653
    STA $0F85                   ; A655
    LDA #$00                    ; A658
    STA $0F8B                   ; A65A
    LDA #$FF                    ; A65D
    STA $0F8C                   ; A65F
    LDA #$00                    ; A662
    STA $0F8D                   ; A664
    LDA #$0A                    ; A667
    STA $0F8E                   ; A669
    LDA #$0E                    ; A66C
    STA $0F8F                   ; A66E
    LDA $0D46,X                 ; A671
    STA $0F91                   ; A674
    LDA #$82                    ; A677
    STA $04                     ; A679
    LDA #$0F                    ; A67B
    STA $05                     ; A67D
    JSR SpawnObjectSlots1to19   ; A67F
    RTS                         ; A682
SpawnType6AtTypePos:
; evidence: spawn template type 6, X/Y from bytes 11-12 of the type record
    LDA #$06                    ; A683
    STA $0F82                   ; A685
    LDA #$2A                    ; A688
    STA $0F90                   ; A68A
    LDA #$06                    ; A68D
    STA $0F8A                   ; A68F
    LDA #$00                    ; A692
    STA $0F83                   ; A694
    LDA $0D46,X                 ; A697
    ASL A                       ; A69A
    TAY                         ; A69B
    LDA B195_B05F,Y             ; A69C
    STA $00                     ; A69F
    LDA B195_B05F+1,Y           ; A6A1
    STA $01                     ; A6A4
    LDY #$0B                    ; A6A6
    LDA ($00),Y                 ; A6A8
    STA $0F88                   ; A6AA
    INY                         ; A6AD
    LDA ($00),Y                 ; A6AE
    STA $0F86                   ; A6B0
    LDA #$00                    ; A6B3
    STA $0F89                   ; A6B5
    STA $0F87                   ; A6B8
    LDA #$00                    ; A6BB
    STA $0F84                   ; A6BD
    LDA #$00                    ; A6C0
    STA $0F85                   ; A6C2
    LDA #$00                    ; A6C5
    STA $0F8B                   ; A6C7
    LDA #$FF                    ; A6CA
    STA $0F8C                   ; A6CC
    LDA #$00                    ; A6CF
    STA $0F8D                   ; A6D1
    LDA #$0A                    ; A6D4
    STA $0F8E                   ; A6D6
    LDA #$0E                    ; A6D9
    STA $0F8F                   ; A6DB
    LDA $0D46,X                 ; A6DE
    STA $0F91                   ; A6E1
    LDA #$82                    ; A6E4
    STA $04                     ; A6E6
    LDA #$0F                    ; A6E8
    STA $05                     ; A6EA
    JSR SpawnObjectSlots1to19   ; A6EC
    RTS                         ; A6EF
SpawnType7InSlot24:
; evidence: spawn template type 7 at X $68, Y $057B into slots 24-25
    LDA #$07                    ; A6F0
    STA $0F82                   ; A6F2
    LDA #$2A                    ; A6F5
    STA $0F90                   ; A6F7
    LDA #$01                    ; A6FA
    STA $0F8A                   ; A6FC
    LDA $058C                   ; A6FF
    STA $0F83                   ; A702
    LDA #$68                    ; A705
    STA $0F88                   ; A707
    LDA $057B                   ; A70A
    STA $0F86                   ; A70D
    LDA #$00                    ; A710
    STA $0F89                   ; A712
    STA $0F87                   ; A715
    LDA #$00                    ; A718
    STA $0F84                   ; A71A
    LDA #$00                    ; A71D
    STA $0F85                   ; A71F
    LDA #$00                    ; A722
    STA $0F8B                   ; A724
    LDA #$FF                    ; A727
    STA $0F8C                   ; A729
    LDA #$00                    ; A72C
    STA $0F8D                   ; A72E
    LDA #$0A                    ; A731
    STA $0F8E                   ; A733
    LDA #$0E                    ; A736
    STA $0F8F                   ; A738
    LDA #$00                    ; A73B
    STA $0F91                   ; A73D
    LDA #$82                    ; A740
    STA $04                     ; A742
    LDA #$0F                    ; A744
    STA $05                     ; A746
    JSR SpawnObjectSlots24to25  ; A748
    RTS                         ; A74B
SpawnType8InSlot25:
; evidence: spawn template type 8 at X $98, Y $057C into slots 24-25
    LDA #$08                    ; A74C
    STA $0F82                   ; A74E
    LDA #$2A                    ; A751
    STA $0F90                   ; A753
    LDA #$02                    ; A756
    STA $0F8A                   ; A758
    LDA $058C                   ; A75B
    STA $0F83                   ; A75E
    LDA #$98                    ; A761
    STA $0F88                   ; A763
    LDA $057C                   ; A766
    STA $0F86                   ; A769
    LDA #$00                    ; A76C
    STA $0F89                   ; A76E
    STA $0F87                   ; A771
    LDA #$00                    ; A774
    STA $0F84                   ; A776
    LDA #$00                    ; A779
    STA $0F85                   ; A77B
    LDA #$00                    ; A77E
    STA $0F8B                   ; A780
    LDA #$FF                    ; A783
    STA $0F8C                   ; A785
    LDA #$00                    ; A788
    STA $0F8D                   ; A78A
    LDA #$0A                    ; A78D
    STA $0F8E                   ; A78F
    LDA #$0E                    ; A792
    STA $0F8F                   ; A794
    LDA #$00                    ; A797
    STA $0F91                   ; A799
    LDA #$82                    ; A79C
    STA $04                     ; A79E
    LDA #$0F                    ; A7A0
    STA $05                     ; A7A2
    JSR SpawnObjectSlots24to25  ; A7A4
    RTS                         ; A7A7
RemoveHitPair:
; evidence: ClearObject on slot Y, spawns type 9 at object $0579's position, then ClearObject on $0579
    TYA                         ; A7A8
    TAX                         ; A7A9
    JSR ClearObject             ; A7AA
    LDA $0579                   ; A7AD
    TAX                         ; A7B0
    JSR SpawnType9AtObject      ; A7B1
    JSR ClearObject             ; A7B4
    RTS                         ; A7B7
SpawnType9AtObject:
; evidence: spawn template type 9 at object X's position ($0878,X/$08D2,X), slots 20-23
    LDA #$09                    ; A7B8
    STA $0F82                   ; A7BA
    LDA #$2A                    ; A7BD
    STA $0F90                   ; A7BF
    LDA #$00                    ; A7C2
    STA $0F8A                   ; A7C4
    LDA #$00                    ; A7C7
    STA $0F83                   ; A7C9
    LDA $08D2,X                 ; A7CC
    STA $0F88                   ; A7CF
    LDA $0878,X                 ; A7D2
    STA $0F86                   ; A7D5
    LDA #$00                    ; A7D8
    STA $0F89                   ; A7DA
    STA $0F87                   ; A7DD
    LDA #$00                    ; A7E0
    STA $0F84                   ; A7E2
    LDA #$00                    ; A7E5
    STA $0F85                   ; A7E7
    LDA #$00                    ; A7EA
    STA $0F8B                   ; A7EC
    LDA #$FF                    ; A7EF
    STA $0F8C                   ; A7F1
    LDA #$00                    ; A7F4
    STA $0F8D                   ; A7F6
    LDA #$0A                    ; A7F9
    STA $0F8E                   ; A7FB
    LDA #$0E                    ; A7FE
    STA $0F8F                   ; A800
    LDA #$00                    ; A803
    STA $0F91                   ; A805
    LDA #$82                    ; A808
    STA $04                     ; A80A
    LDA #$0F                    ; A80C
    STA $05                     ; A80E
    JSR SpawnObjectSlots20to23  ; A810
    RTS                         ; A813
SpawnTypeAAtObject:
; evidence: spawn template with type in A at object X's position, slots 20-23
    STA $0F82                   ; A814
    LDA #$2A                    ; A817
    STA $0F90                   ; A819
    LDA #$00                    ; A81C
    STA $0F8A                   ; A81E
    LDA #$00                    ; A821
    STA $0F83                   ; A823
    LDA $08D2,X                 ; A826
    STA $0F88                   ; A829
    LDA $0878,X                 ; A82C
    STA $0F86                   ; A82F
    LDA #$00                    ; A832
    STA $0F89                   ; A834
    STA $0F87                   ; A837
    LDA #$00                    ; A83A
    STA $0F84                   ; A83C
    LDA #$00                    ; A83F
    STA $0F85                   ; A841
    LDA #$00                    ; A844
    STA $0F8B                   ; A846
    LDA #$FF                    ; A849
    STA $0F8C                   ; A84B
    LDA #$00                    ; A84E
    STA $0F8D                   ; A850
    LDA #$0A                    ; A853
    STA $0F8E                   ; A855
    LDA #$0E                    ; A858
    STA $0F8F                   ; A85A
    LDA #$00                    ; A85D
    STA $0F91                   ; A85F
    LDA #$82                    ; A862
    STA $04                     ; A864
    LDA #$0F                    ; A866
    STA $05                     ; A868
    JSR SpawnObjectSlots20to23  ; A86A
    RTS                         ; A86D
SetRisingVelocity:
; evidence: sets Y velocity $0A1C:$09FE = $FFA0 (sign $0A3A = $FF), the fields SetObjectSpeed loads first and MoveObjectY uses
    LDA #$FF                    ; A86E
    STA $0A3A,X                 ; A870
    LDA #$FF                    ; A873
    STA $0A1C,X                 ; A875
    LDA #$A0                    ; A878
    STA $09FE,X                 ; A87A
    RTS                         ; A87D
AddToRoundScore:
; evidence: jump table on round $058E adds $0590 to digit $0586/$0588/$058A and redraws with B1BD/B202/B247
    LDA $058E                   ; A87E
    AND #$03                    ; A881
    JSR JumpTableA              ; A883
    .word AddToRound1Score      ; A886
    .word AddToRound2Score      ; A888
    .word AddToRound3Score      ; A88A
    .byte $60
AddToRound1Score:
; AddToRoundScore, round 0: digit $0586 + $0590 with carry into $0587, DrawRound1Score
    LDA $0586                   ; A88D
    CLC                         ; A890
    ADC $0590                   ; A891
    CMP #$0A                    ; A894
    BCC B195_A89E               ; A896
    SEC                         ; A898
    SBC #$0A                    ; A899
    INC $0587                   ; A89B
B195_A89E:
    STA $0586                   ; A89E
    JSR DrawRound1Score         ; A8A1
    RTS                         ; A8A4
AddToRound2Score:
; round 1: digits $0588/$0589, DrawRound2Score
    LDA $0588                   ; A8A5
    CLC                         ; A8A8
    ADC $0590                   ; A8A9
    CMP #$0A                    ; A8AC
    BCC B195_A8B6               ; A8AE
    SEC                         ; A8B0
    SBC #$0A                    ; A8B1
    INC $0589                   ; A8B3
B195_A8B6:
    STA $0588                   ; A8B6
    JSR DrawRound2Score         ; A8B9
    RTS                         ; A8BC
AddToRound3Score:
; round 2: digits $058A/$058B, DrawRound3Score
    LDA $058A                   ; A8BD
    CLC                         ; A8C0
    ADC $0590                   ; A8C1
    CMP #$0A                    ; A8C4
    BCC B195_A8CE               ; A8C6
    SEC                         ; A8C8
    SBC #$0A                    ; A8C9
    INC $058B                   ; A8CB
B195_A8CE:
    STA $058A                   ; A8CE
    JSR DrawRound3Score         ; A8D1
    RTS                         ; A8D4
B195_A8D5:
    INC $058E                   ; A8D5
    LDA #$43                    ; A8D8
    JSR SetStateMajor           ; A8DA
    RTS                         ; A8DD
FinishRound:
; evidence: if round $058E is 2 runs the result routines and sets state $42, else increments $058E and sets state $43
    LDA $058E                   ; A8DE
    CMP #$02                    ; A8E1
    BNE B195_A8D5               ; A8E3
    JSR PackScoresAsBcd         ; A8E5
    JSR SelectBestRound         ; A8E8
    JSR SpawnType15Object       ; A8EB
    JSR SpawnRoundScoreDigits   ; A8EE
    LDA #$42                    ; A8F1
    JSR SetStateMajor           ; A8F3
    RTS                         ; A8F6
PackScoresAsBcd:
; $0591 = required score digits $0582/$0581, $0592-$0594 = round scores $0587/$0586, $0589/$0588, $058B/$058A as packed BCD bytes
    LDA $0581                   ; A8F7
    STA $0591                   ; A8FA
    LDA $0582                   ; A8FD
    ASL A                       ; A900
    ASL A                       ; A901
    ASL A                       ; A902
    ASL A                       ; A903
    AND #$F0                    ; A904
    ORA $0591                   ; A906
    STA $0591                   ; A909
    LDA $0586                   ; A90C
    STA $0592                   ; A90F
    LDA $0587                   ; A912
    ASL A                       ; A915
    ASL A                       ; A916
    ASL A                       ; A917
    ASL A                       ; A918
    AND #$F0                    ; A919
    ORA $0592                   ; A91B
    STA $0592                   ; A91E
    LDA $0588                   ; A921
    STA $0593                   ; A924
    LDA $0589                   ; A927
    ASL A                       ; A92A
    ASL A                       ; A92B
    ASL A                       ; A92C
    ASL A                       ; A92D
    AND #$F0                    ; A92E
    ORA $0593                   ; A930
    STA $0593                   ; A933
    LDA $058A                   ; A936
    STA $0594                   ; A939
    LDA $058B                   ; A93C
    ASL A                       ; A93F
    ASL A                       ; A940
    ASL A                       ; A941
    ASL A                       ; A942
    AND #$F0                    ; A943
    ORA $0594                   ; A945
    STA $0594                   ; A948
    RTS                         ; A94B
SelectBestRound:
; round $058E = index (0-2) of the highest of the packed round scores $0592-$0594
    LDA $0594                   ; A94C
    CMP $0593                   ; A94F
    BCS B195_A962               ; A952
    LDA $0593                   ; A954
    CMP $0592                   ; A957
    BCS B195_A973               ; A95A
    LDA #$00                    ; A95C
    STA $058E                   ; A95E
    RTS                         ; A961
B195_A962:
    CMP $0592                   ; A962
    BCS B195_A96D               ; A965
    LDA #$00                    ; A967
    STA $058E                   ; A969
    RTS                         ; A96C
B195_A96D:
    LDA #$02                    ; A96D
    STA $058E                   ; A96F
    RTS                         ; A972
B195_A973:
    LDA #$01                    ; A973
    STA $058E                   ; A975
    RTS                         ; A978
CheckBestRoundPasses:
; JumpTableA on the best round $058E (SelectBestRound)
    LDA $058E                   ; A979
    AND #$03                    ; A97C
    JSR JumpTableA              ; A97E
    .word CheckRound1Passes     ; A981
    .word CheckRound2Passes     ; A983
    .word CheckRound3Passes     ; A985
    .byte $60
B195_A988:
    JSR SpawnTypeFObject        ; A988
    LDA #$46                    ; A98B
    JSR SetStateMajor           ; A98D
    RTS                         ; A990
CheckRound1Passes:
; round 1 score $0592 >= required $0591: AddToTotalScore with its digits, StartNextLevel; else SpawnTypeFObject and state $46
    LDA $0592                   ; A991
    CMP $0591                   ; A994
    BCC B195_A988               ; A997
    LDA $0587                   ; A999
    STA $0592                   ; A99C
    LDA $0586                   ; A99F
    STA $0591                   ; A9A2
    JSR AddToTotalScore         ; A9A5
    JSR StartNextLevel          ; A9A8
    RTS                         ; A9AB
B195_A9AC:
    JSR SpawnTypeFObject        ; A9AC
    LDA #$46                    ; A9AF
    JSR SetStateMajor           ; A9B1
    RTS                         ; A9B4
CheckRound2Passes:
; the same with round 2 ($0593, digits $0588/$0589)
    LDA $0593                   ; A9B5
    CMP $0591                   ; A9B8
    BCC B195_A9AC               ; A9BB
    LDA $0589                   ; A9BD
    STA $0592                   ; A9C0
    LDA $0588                   ; A9C3
    STA $0591                   ; A9C6
    JSR AddToTotalScore         ; A9C9
    JSR StartNextLevel          ; A9CC
    RTS                         ; A9CF
B195_A9D0:
    JSR SpawnTypeFObject        ; A9D0
    LDA #$46                    ; A9D3
    JSR SetStateMajor           ; A9D5
    RTS                         ; A9D8
CheckRound3Passes:
; the same with round 3 ($0594, digits $058A/$058B)
    LDA $0594                   ; A9D9
    CMP $0591                   ; A9DC
    BCC B195_A9D0               ; A9DF
    LDA $058B                   ; A9E1
    STA $0592                   ; A9E4
    LDA $058A                   ; A9E7
    STA $0591                   ; A9EA
    JSR AddToTotalScore         ; A9ED
    JSR StartNextLevel          ; A9F0
    RTS                         ; A9F3
AddToTotalScore:
; evidence: adds $0591/$0592 to digits $0583/$0584 with decimal carry
    LDA $0583                   ; A9F4
    CLC                         ; A9F7
    ADC $0591                   ; A9F8
    CMP #$0A                    ; A9FB
    BCS B195_AA11               ; A9FD
    STA $0583                   ; A9FF
    LDA $0584                   ; AA02
    CLC                         ; AA05
    ADC $0592                   ; AA06
    CMP #$0A                    ; AA09
    BCS B195_AA29               ; AA0B
    STA $0584                   ; AA0D
    RTS                         ; AA10
B195_AA11:
    SEC                         ; AA11
    SBC #$0A                    ; AA12
    STA $0583                   ; AA14
    LDA $0584                   ; AA17
    CLC                         ; AA1A
    ADC $0592                   ; AA1B
    CLC                         ; AA1E
    ADC #$01                    ; AA1F
    CMP #$0A                    ; AA21
    BCS B195_AA29               ; AA23
    STA $0584                   ; AA25
    RTS                         ; AA28
B195_AA29:
    SEC                         ; AA29
    SBC #$0A                    ; AA2A
    STA $0584                   ; AA2C
    INC $0585                   ; AA2F
    LDA $0585                   ; AA32
    CMP #$0A                    ; AA35
    BCS B195_AA3A               ; AA37
    RTS                         ; AA39
B195_AA3A:
    LDA #$00                    ; AA3A
    STA $0585                   ; AA3C
    RTS                         ; AA3F
StartNextLevel:
; evidence: spawns B442 object, increments level $058F, clears round scores $0586-$058B, $058E, $0595/$0596, state $45
    JSR SpawnType14Object       ; AA40
    INC $058F                   ; AA43
    LDA #$00                    ; AA46
    STA $0586                   ; AA48
    STA $0587                   ; AA4B
    STA $0588                   ; AA4E
    STA $0589                   ; AA51
    STA $058A                   ; AA54
    STA $058B                   ; AA57
    STA $058E                   ; AA5A
    STA $0595                   ; AA5D
    STA $0596                   ; AA60
    LDA #$45                    ; AA63
    JSR SetStateMajor           ; AA65
    RTS                         ; AA68
B195_AA69:
    RTS                         ; AA69
CheckObjectInBand64:
; evidence: if object X position $08D2 is $64-$69 stores its Y $0878 in $0597 and sets flag $0595
    LDA $08D2,X                 ; AA6A
    CMP #$64                    ; AA6D
    BCC B195_AA69               ; AA6F
    CMP #$6A                    ; AA71
    BCS B195_AA69               ; AA73
    LDA $0878,X                 ; AA75
    STA $0597                   ; AA78
    LDA #$01                    ; AA7B
    STA $0595                   ; AA7D
    RTS                         ; AA80
B195_AA81:
    RTS                         ; AA81
CheckObjectInBand96:
; evidence: if object X position $08D2 is $96-$9B stores its Y $0878 in $0598 and sets flag $0596
    LDA $08D2,X                 ; AA82
    CMP #$96                    ; AA85
    BCC B195_AA81               ; AA87
    CMP #$9C                    ; AA89
    BCS B195_AA81               ; AA8B
    LDA $0878,X                 ; AA8D
    STA $0598                   ; AA90
    LDA #$01                    ; AA93
    STA $0596                   ; AA95
    RTS                         ; AA98
B195_AA99:
    RTS                         ; AA99
PlaceObjectAtBand64Mark:
; if flag $0595 (CheckObjectInBand64): object X to X $68, Y $0597, flag cleared
    LDA $0595                   ; AA9A
    BEQ B195_AA99               ; AA9D
    LDA #$68                    ; AA9F
    STA $08D2,X                 ; AAA1
    LDA $0597                   ; AAA4
    STA $0878,X                 ; AAA7
    LDA #$00                    ; AAAA
    STA $0595                   ; AAAC
    RTS                         ; AAAF
B195_AAB0:
    RTS                         ; AAB0
PlaceObjectAtBand96Mark:
; if flag $0596 (CheckObjectInBand96): object X to X $98, Y $0598, flag cleared
    LDA $0596                   ; AAB1
    BEQ B195_AAB0               ; AAB4
    LDA #$98                    ; AAB6
    STA $08D2,X                 ; AAB8
    LDA $0598                   ; AABB
    STA $0878,X                 ; AABE
    LDA #$00                    ; AAC1
    STA $0596                   ; AAC3
    RTS                         ; AAC6
SpawnRoundScoreDigits:
; evidence: jump table on round $058E to AAD9/AB10/AB47, each spawns four digit objects via B331
    LDA $8000                   ; AAC7
    LDA $058E                   ; AACA
    AND #$03                    ; AACD
    JSR JumpTableA              ; AACF
    .word SpawnRound1ScoreDigits; AAD2
    .word SpawnRound2ScoreDigits; AAD4
    .word SpawnRound3ScoreDigits; AAD6
    .byte $60
SpawnRound1ScoreDigits:
; SpawnRoundScoreDigits for round 0: digits $0587, $0586, 0, 0 at X $74/$7C/$84/$8C (SpawnDigitObject)
    LDA $0587                   ; AAD9
    STA $058D                   ; AADC
    LDA #$74                    ; AADF
    STA $059A                   ; AAE1
    JSR SpawnDigitObject        ; AAE4
    LDA $0586                   ; AAE7
    STA $058D                   ; AAEA
    LDA #$7C                    ; AAED
    STA $059A                   ; AAEF
    JSR SpawnDigitObject        ; AAF2
    LDA #$00                    ; AAF5
    STA $058D                   ; AAF7
    LDA #$84                    ; AAFA
    STA $059A                   ; AAFC
    JSR SpawnDigitObject        ; AAFF
    LDA #$00                    ; AB02
    STA $058D                   ; AB04
    LDA #$8C                    ; AB07
    STA $059A                   ; AB09
    JSR SpawnDigitObject        ; AB0C
    RTS                         ; AB0F
SpawnRound2ScoreDigits:
; round 1: digits $0589, $0588, 0, 0
    LDA $0589                   ; AB10
    STA $058D                   ; AB13
    LDA #$74                    ; AB16
    STA $059A                   ; AB18
    JSR SpawnDigitObject        ; AB1B
    LDA $0588                   ; AB1E
    STA $058D                   ; AB21
    LDA #$7C                    ; AB24
    STA $059A                   ; AB26
    JSR SpawnDigitObject        ; AB29
    LDA #$00                    ; AB2C
    STA $058D                   ; AB2E
    LDA #$84                    ; AB31
    STA $059A                   ; AB33
    JSR SpawnDigitObject        ; AB36
    LDA #$00                    ; AB39
    STA $058D                   ; AB3B
    LDA #$8C                    ; AB3E
    STA $059A                   ; AB40
    JSR SpawnDigitObject        ; AB43
    RTS                         ; AB46
SpawnRound3ScoreDigits:
; round 2: digits $058B, $058A, 0, 0
    LDA $058B                   ; AB47
    STA $058D                   ; AB4A
    LDA #$74                    ; AB4D
    STA $059A                   ; AB4F
    JSR SpawnDigitObject        ; AB52
    LDA $058A                   ; AB55
    STA $058D                   ; AB58
    LDA #$7C                    ; AB5B
    STA $059A                   ; AB5D
    JSR SpawnDigitObject        ; AB60
    LDA #$00                    ; AB63
    STA $058D                   ; AB65
    LDA #$84                    ; AB68
    STA $059A                   ; AB6A
    JSR SpawnDigitObject        ; AB6D
    LDA #$00                    ; AB70
    STA $058D                   ; AB72
    LDA #$8C                    ; AB75
    STA $059A                   ; AB77
    JSR SpawnDigitObject        ; AB7A
    RTS                         ; AB7D
    .byte $A9,$80,$85,$04,$A9,$09,$85,$05,$A9,$94,$85,$02,$A9,$03,$85,$03
    .byte $A9,$0C,$85,$06,$A9,$02,$85,$07,$20,$29,$D7,$A9,$80,$85,$04,$A9
    .byte $09,$85,$05,$A9,$94,$85,$02,$A9,$03,$85,$03,$A9,$0C,$85,$06,$A9
    .byte $02,$85,$07,$20,$BC,$D7,$A5,$3E,$29,$7F,$85,$3E,$20,$2B,$E8,$60
B195_ABBE:
    LDA StateMajor              ; ABBE
    AND #$0F                    ; ABC0
    JSR JumpTableA              ; ABC2
    .word State40               ; ABC5
    .word State41               ; ABC7
    .word State42               ; ABC9
    .word State43               ; ABCB
    .word State44               ; ABCD
    .word State45               ; ABCF
    .word State46               ; ABD1
    .word State47               ; ABD3
State40:
    JSR InitGameVars            ; ABD5
    LDA #$41                    ; ABD8
    JSR SetStateMajor           ; ABDA
    RTS                         ; ABDD
State41:
    LDA #$00                    ; ABDE
    STA $07CD                   ; ABE0
    JSR ClearObjectsAndSprites  ; ABE3
    LDA #$88                    ; ABE6
    STA PPUCTRL_Shadow          ; ABE8
    LDA PPUMASK_Shadow          ; ABEA
    ORA #$1E                    ; ABEC
    STA PPUMASK_Shadow          ; ABEE
    LDA #$40                    ; ABF0
    STA Reg2010_Shadow          ; ABF2
    LDA #$00                    ; ABF4
    STA $8C                     ; ABF6
    STA $8D                     ; ABF8
    STA $8E                     ; ABFA
    STA $8F                     ; ABFC
    LDA #$00                    ; ABFE
    STA $55                     ; AC00
    LDA #$02                    ; AC02
    STA $58                     ; AC04
    LDA #$00                    ; AC06
    STA $59                     ; AC08
    LDA #$00                    ; AC0A
    STA $52                     ; AC0C
    JSR LoadStage               ; AC0E
    JSR DrawZeroDigits          ; AC11
    JSR SpawnType13Object       ; AC14
    LDA #$98                    ; AC17
    STA $0593                   ; AC19
    LDA #$62                    ; AC1C
    STA $0594                   ; AC1E
    LDA $058F                   ; AC21
    CLC                         ; AC24
    ADC #$01                    ; AC25
    STA $058D                   ; AC27
    JSR SpawnDigitObjectAlt     ; AC2A
    JSR SpawnType11Object       ; AC2D
    JSR LoadLevelTimer          ; AC30
    JSR DrawRequiredScore       ; AC33
    JSR DrawTotalScore          ; AC36
    LDA #$42                    ; AC39
    JSR SetStateMajor           ; AC3B
    RTS                         ; AC3E
State42:
    RTS                         ; AC3F
State43:
    LDA #$00                    ; AC40
    STA $058C                   ; AC42
    JSR LoadLevelTimer          ; AC45
    JSR SpawnTypeCInSlot26      ; AC48
    JSR SpawnType7InSlot24      ; AC4B
    JSR SpawnType8InSlot25      ; AC4E
    JSR SpawnType0InSlot0       ; AC51
    JSR DrawRequiredScore       ; AC54
    JSR DrawTotalScore          ; AC57
    JSR DrawRoundScores         ; AC5A
    LDA #$01                    ; AC5D
    STA $0573                   ; AC5F
    LDA #$01                    ; AC62
    STA $058C                   ; AC64
    LDA #$44                    ; AC67
    JSR SetStateMajor           ; AC69
    RTS                         ; AC6C
State44:
    JSR AdvanceSpawnTimer       ; AC6D
    JSR CountDownClock          ; AC70
    JSR TrySpawnRandomObject    ; AC73
    JSR CheckTimeUp             ; AC76
    JSR DrawClockSprites        ; AC79
    JSR HandlePause             ; AC7C
    RTS                         ; AC7F
State45:
    RTS                         ; AC80
State46:
    RTS                         ; AC81
State47:
    LDA PadPressed              ; AC82
    AND #$10                    ; AC84
    BNE B195_AC89               ; AC86
    RTS                         ; AC88
B195_AC89:
    JMP ReturnToMenu            ; AC89
SpawnType0InSlot0:
; evidence: spawn template type 0 at X $84, Y $B0 with SpawnObjectSlot0
    LDA #$00                    ; AC8C
    STA $0F82                   ; AC8E
    LDA #$0A                    ; AC91
    STA $0F90                   ; AC93
    LDA #$00                    ; AC96
    STA $0F8A                   ; AC98
    LDA #$00                    ; AC9B
    STA $0F83                   ; AC9D
    LDA #$84                    ; ACA0
    STA $0F88                   ; ACA2
    LDA #$B0                    ; ACA5
    STA $0F86                   ; ACA7
    LDA #$00                    ; ACAA
    STA $0F89                   ; ACAC
    STA $0F87                   ; ACAF
    LDA #$00                    ; ACB2
    STA $0F84                   ; ACB4
    LDA #$00                    ; ACB7
    STA $0F85                   ; ACB9
    LDA #$00                    ; ACBC
    STA $0F8B                   ; ACBE
    LDA #$FF                    ; ACC1
    STA $0F8C                   ; ACC3
    LDA #$00                    ; ACC6
    STA $0F8D                   ; ACC8
    LDA #$0A                    ; ACCB
    STA $0F8E                   ; ACCD
    LDA #$0E                    ; ACD0
    STA $0F8F                   ; ACD2
    LDA #$00                    ; ACD5
    STA $0F91                   ; ACD7
    LDA #$82                    ; ACDA
    STA $04                     ; ACDC
    LDA #$0F                    ; ACDE
    STA $05                     ; ACE0
    JSR SpawnObjectSlot0        ; ACE2
    RTS                         ; ACE5
SpawnType1InSlot0:
; spawn template type 1 at X $80, Y $B0 with SpawnObjectSlot0
    LDA #$01                    ; ACE6
    STA $0F82                   ; ACE8
    LDA #$0A                    ; ACEB
    STA $0F90                   ; ACED
    LDA #$00                    ; ACF0
    STA $0F8A                   ; ACF2
    LDA #$00                    ; ACF5
    STA $0F83                   ; ACF7
    LDA #$80                    ; ACFA
    STA $0F88                   ; ACFC
    LDA #$B0                    ; ACFF
    STA $0F86                   ; AD01
    LDA #$00                    ; AD04
    STA $0F89                   ; AD06
    STA $0F87                   ; AD09
    LDA #$00                    ; AD0C
    STA $0F84                   ; AD0E
    LDA #$00                    ; AD11
    STA $0F85                   ; AD13
    LDA #$00                    ; AD16
    STA $0F8B                   ; AD18
    LDA #$FF                    ; AD1B
    STA $0F8C                   ; AD1D
    LDA #$00                    ; AD20
    STA $0F8D                   ; AD22
    LDA #$0A                    ; AD25
    STA $0F8E                   ; AD27
    LDA #$0E                    ; AD2A
    STA $0F8F                   ; AD2C
    LDA #$00                    ; AD2F
    STA $0F91                   ; AD31
    LDA #$82                    ; AD34
    STA $04                     ; AD36
    LDA #$0F                    ; AD38
    STA $05                     ; AD3A
    JSR SpawnObjectSlot0        ; AD3C
    RTS                         ; AD3F
SpawnType2InSlot0:
; spawn template type 2 at X $84, Y $B0 with SpawnObjectSlot0
    LDA #$02                    ; AD40
    STA $0F82                   ; AD42
    LDA #$0A                    ; AD45
    STA $0F90                   ; AD47
    LDA #$00                    ; AD4A
    STA $0F8A                   ; AD4C
    LDA #$00                    ; AD4F
    STA $0F83                   ; AD51
    LDA #$84                    ; AD54
    STA $0F88                   ; AD56
    LDA #$B0                    ; AD59
    STA $0F86                   ; AD5B
    LDA #$00                    ; AD5E
    STA $0F89                   ; AD60
    STA $0F87                   ; AD63
    LDA #$00                    ; AD66
    STA $0F84                   ; AD68
    LDA #$00                    ; AD6B
    STA $0F85                   ; AD6D
    LDA #$00                    ; AD70
    STA $0F8B                   ; AD72
    LDA #$FF                    ; AD75
    STA $0F8C                   ; AD77
    LDA #$00                    ; AD7A
    STA $0F8D                   ; AD7C
    LDA #$0A                    ; AD7F
    STA $0F8E                   ; AD81
    LDA #$0E                    ; AD84
    STA $0F8F                   ; AD86
    LDA #$00                    ; AD89
    STA $0F91                   ; AD8B
    LDA #$82                    ; AD8E
    STA $04                     ; AD90
    LDA #$0F                    ; AD92
    STA $05                     ; AD94
    JSR SpawnObjectSlot0        ; AD96
    RTS                         ; AD99
SpawnType13InSlot0:
; evidence: spawn template type $0D at X $84, Y $B0 with SpawnObjectSlot0
    LDA #$0D                    ; AD9A
    STA $0F82                   ; AD9C
    LDA #$0A                    ; AD9F
    STA $0F90                   ; ADA1
    LDA #$00                    ; ADA4
    STA $0F8A                   ; ADA6
    LDA #$00                    ; ADA9
    STA $0F83                   ; ADAB
    LDA #$84                    ; ADAE
    STA $0F88                   ; ADB0
    LDA #$B0                    ; ADB3
    STA $0F86                   ; ADB5
    LDA #$00                    ; ADB8
    STA $0F89                   ; ADBA
    STA $0F87                   ; ADBD
    LDA #$00                    ; ADC0
    STA $0F84                   ; ADC2
    LDA #$00                    ; ADC5
    STA $0F85                   ; ADC7
    LDA #$00                    ; ADCA
    STA $0F8B                   ; ADCC
    LDA #$FF                    ; ADCF
    STA $0F8C                   ; ADD1
    LDA #$00                    ; ADD4
    STA $0F8D                   ; ADD6
    LDA #$0A                    ; ADD9
    STA $0F8E                   ; ADDB
    LDA #$0E                    ; ADDE
    STA $0F8F                   ; ADE0
    LDA #$00                    ; ADE3
    STA $0F91                   ; ADE5
    LDA #$82                    ; ADE8
    STA $04                     ; ADEA
    LDA #$0F                    ; ADEC
    STA $05                     ; ADEE
    JSR SpawnObjectSlot0        ; ADF0
    RTS                         ; ADF3
B195_ADF4:
    .byte $14
B195_ADF5:
    .byte $00,$16,$00,$18,$00,$1A,$00,$52,$00,$54,$00,$56,$00,$58,$00,$5A
    .byte $00,$36,$00
CountDownClock:
; clock digits $057D (lowest) to $0580 - 1 with decimal borrow, stopping at 0000 (State44, every frame)
    LDA $057D                   ; AE08
    CMP #$00                    ; AE0B
    BEQ B195_AE13               ; AE0D
    DEC $057D                   ; AE0F
    RTS                         ; AE12
B195_AE13:
    LDA #$09                    ; AE13
    STA $057D                   ; AE15
    LDA $057E                   ; AE18
    CMP #$00                    ; AE1B
    BEQ B195_AE23               ; AE1D
    DEC $057E                   ; AE1F
    RTS                         ; AE22
B195_AE23:
    LDA #$09                    ; AE23
    STA $057E                   ; AE25
    LDA $057F                   ; AE28
    CMP #$00                    ; AE2B
    BEQ B195_AE33               ; AE2D
    DEC $057F                   ; AE2F
    RTS                         ; AE32
B195_AE33:
    LDA #$09                    ; AE33
    STA $057F                   ; AE35
    LDA $0580                   ; AE38
    CMP #$00                    ; AE3B
    BEQ B195_AE43               ; AE3D
    DEC $0580                   ; AE3F
    RTS                         ; AE42
B195_AE43:
    RTS                         ; AE43
AdvanceSpawnTimer:
; $0573 += 1, back to 1 after $F0
    LDA $0573                   ; AE44
    CMP #$F0                    ; AE47
    BEQ B195_AE4F               ; AE49
    INC $0573                   ; AE4B
    RTS                         ; AE4E
B195_AE4F:
    LDA #$01                    ; AE4F
    STA $0573                   ; AE51
    RTS                         ; AE54
DivideByteVars:
; evidence: Divide32by16 of $0574 by $0575; results to $0576 and $0577
    LDA $0574                   ; AE55
    STA $00                     ; AE58
    LDA #$00                    ; AE5A
    STA $01                     ; AE5C
    STA $02                     ; AE5E
    STA $03                     ; AE60
    LDA $0575                   ; AE62
    STA $04                     ; AE65
    LDA #$00                    ; AE67
    STA $05                     ; AE69
    JSR Divide32by16            ; AE6B
    LDA $06                     ; AE6E
    STA $0576                   ; AE70
    LDA $00                     ; AE73
    STA $0577                   ; AE75
    RTS                         ; AE78
GetSpawnTimerMod40:
; DivideByteVars of $0573 by $28: remainder in $0576, quotient in $0577 (and $00)
    LDA $0573                   ; AE79
    STA $0574                   ; AE7C
    LDA #$28                    ; AE7F
    STA $0575                   ; AE81
    JSR DivideByteVars          ; AE84
    RTS                         ; AE87
B195_AE88:
    RTS                         ; AE88
TrySpawnRandomObject:
; when the remainder of $0573 / 40 equals the quotient ($00): random start $0578 (0-6, position table $B05F) and random type (tables $B04F/$B057), SpawnObjectSlots1to19
    JSR GetSpawnTimerMod40      ; AE89
    LDA $0576                   ; AE8C
    CMP $00                     ; AE8F
    BNE B195_AE88               ; AE91
    JSR RandomNext              ; AE93
    LDA RandomSeed              ; AE96
    STA $0574                   ; AE98
    LDA #$07                    ; AE9B
    STA $0575                   ; AE9D
    JSR DivideByteVars          ; AEA0
    LDA $0576                   ; AEA3
    STA $0578                   ; AEA6
    JSR RandomNext              ; AEA9
    LDA RandomSeed              ; AEAC
    STA $0574                   ; AEAE
    LDA #$07                    ; AEB1
    STA $0575                   ; AEB3
    JSR DivideByteVars          ; AEB6
    LDA $0576                   ; AEB9
    TAY                         ; AEBC
    LDA B195_B04F,Y             ; AEBD
    STA $0F82                   ; AEC0
    LDA B195_B057,Y             ; AEC3
    STA $0F8A                   ; AEC6
    LDA #$2A                    ; AEC9
    STA $0F90                   ; AECB
    LDA #$00                    ; AECE
    STA $0F83                   ; AED0
    LDA $0578                   ; AED3
    ASL A                       ; AED6
    TAY                         ; AED7
    LDA B195_B05F,Y             ; AED8
    STA $00                     ; AEDB
    LDA B195_B05F+1,Y           ; AEDD
    STA $01                     ; AEE0
    LDY #$00                    ; AEE2
    LDA ($00),Y                 ; AEE4
    STA $0F88                   ; AEE6
    INY                         ; AEE9
    LDA ($00),Y                 ; AEEA
    STA $0F86                   ; AEEC
    LDA #$00                    ; AEEF
    STA $0F89                   ; AEF1
    STA $0F87                   ; AEF4
    LDA #$00                    ; AEF7
    STA $0F84                   ; AEF9
    LDA #$00                    ; AEFC
    STA $0F85                   ; AEFE
    LDA #$00                    ; AF01
    STA $0F8B                   ; AF03
    LDA #$FF                    ; AF06
    STA $0F8C                   ; AF08
    LDA #$00                    ; AF0B
    STA $0F8D                   ; AF0D
    LDA #$0A                    ; AF10
    STA $0F8E                   ; AF12
    LDA #$0E                    ; AF15
    STA $0F8F                   ; AF17
    LDA $0578                   ; AF1A
    STA $0F91                   ; AF1D
    LDA #$82                    ; AF20
    STA $04                     ; AF22
    LDA #$0F                    ; AF24
    STA $05                     ; AF26
    JSR SpawnObjectSlots1to19   ; AF28
    RTS                         ; AF2B
B195_AF2C:
    .byte $E8
B195_AF2D:
    .byte $D2,$E8,$DA,$E8,$E4
SpawnTypeCInSlot26:
; spawn template type $0C at the position for round $058E (table $AF2C), SpawnObjectSlot26
    LDA #$0C                    ; AF32
    STA $0F82                   ; AF34
    LDA #$2A                    ; AF37
    STA $0F90                   ; AF39
    LDA #$00                    ; AF3C
    STA $0F8A                   ; AF3E
    LDA #$00                    ; AF41
    STA $0F83                   ; AF43
    LDA $058E                   ; AF46
    ASL A                       ; AF49
    TAY                         ; AF4A
    LDA B195_AF2C,Y             ; AF4B
    STA $0F88                   ; AF4E
    LDA B195_AF2D,Y             ; AF51
    STA $0F86                   ; AF54
    LDA #$00                    ; AF57
    STA $0F89                   ; AF59
    STA $0F87                   ; AF5C
    LDA #$00                    ; AF5F
    STA $0F84                   ; AF61
    LDA #$00                    ; AF64
    STA $0F85                   ; AF66
    LDA #$00                    ; AF69
    STA $0F8B                   ; AF6B
    LDA #$FF                    ; AF6E
    STA $0F8C                   ; AF70
    LDA #$00                    ; AF73
    STA $0F8D                   ; AF75
    LDA #$0A                    ; AF78
    STA $0F8E                   ; AF7A
    LDA #$0E                    ; AF7D
    STA $0F8F                   ; AF7F
    LDA #$00                    ; AF82
    STA $0F91                   ; AF84
    LDA #$82                    ; AF87
    STA $04                     ; AF89
    LDA #$0F                    ; AF8B
    STA $05                     ; AF8D
    JSR SpawnObjectSlot26       ; AF8F
    RTS                         ; AF92
SpawnPauseObject:
; called by HandlePause ($ED1A) when Start pauses: record $0F82 type $0E at object 0's position ($0878/$0896, $08D2/$08F0), SpawnObjectSlots1to19
    LDY #$00                    ; AF93
    LDA #$0E                    ; AF95
    STA $0F82                   ; AF97
    LDA #$00                    ; AF9A
    STA $0F83                   ; AF9C
    LDA #$00                    ; AF9F
    STA $0F84                   ; AFA1
    LDA #$00                    ; AFA4
    STA $0F85                   ; AFA6
    LDA $0878,Y                 ; AFA9
    STA $0F86                   ; AFAC
    LDA $0896,Y                 ; AFAF
    STA $0F87                   ; AFB2
    LDA $08D2,Y                 ; AFB5
    STA $0F88                   ; AFB8
    LDA $08F0,Y                 ; AFBB
    STA $0F89                   ; AFBE
    LDA #$00                    ; AFC1
    STA $0F8A                   ; AFC3
    LDA #$00                    ; AFC6
    STA $0F8B                   ; AFC8
    LDA #$FF                    ; AFCB
    STA $0F8C                   ; AFCD
    LDA #$00                    ; AFD0
    STA $0F8D                   ; AFD2
    LDA #$6A                    ; AFD5
    STA $0F90                   ; AFD7
    LDA #$0A                    ; AFDA
    STA $0F8E                   ; AFDC
    LDA #$0E                    ; AFDF
    STA $0F8F                   ; AFE1
    LDA #$00                    ; AFE4
    STA $0F91                   ; AFE6
    LDA #$82                    ; AFE9
    STA $04                     ; AFEB
    LDA #$0F                    ; AFED
    STA $05                     ; AFEF
    JSR SpawnObjectSlots1to19   ; AFF1
    RTS                         ; AFF4
SpawnTypeFObject:
; evidence: spawn template type $0F at X $60, Y $80 in slots 1-19
    LDA #$0F                    ; AFF5
    STA $0F82                   ; AFF7
    LDA #$4A                    ; AFFA
    STA $0F90                   ; AFFC
    LDA #$00                    ; AFFF
    STA $0F8A                   ; B001
    LDA #$00                    ; B004
    STA $0F83                   ; B006
    LDA #$60                    ; B009
    STA $0F88                   ; B00B
    LDA #$80                    ; B00E
    STA $0F86                   ; B010
    LDA #$00                    ; B013
    STA $0F89                   ; B015
    STA $0F87                   ; B018
    LDA #$00                    ; B01B
    STA $0F84                   ; B01D
    LDA #$00                    ; B020
    STA $0F85                   ; B022
    LDA #$00                    ; B025
    STA $0F8B                   ; B027
    LDA #$FF                    ; B02A
    STA $0F8C                   ; B02C
    LDA #$00                    ; B02F
    STA $0F8D                   ; B031
    LDA #$0A                    ; B034
    STA $0F8E                   ; B036
    LDA #$0E                    ; B039
    STA $0F8F                   ; B03B
    LDA #$00                    ; B03E
    STA $0F91                   ; B040
    LDA #$82                    ; B043
    STA $04                     ; B045
    LDA #$0F                    ; B047
    STA $05                     ; B049
    JSR SpawnObjectSlots1to19   ; B04B
    RTS                         ; B04E
B195_B04F:
    .byte $03,$03,$03,$04,$03,$03,$03,$04
B195_B057:
    .byte $03,$03,$03,$04,$03,$03,$03,$04
B195_B05F:
    .addr B195_B06F             ; B05F
    .addr B195_B082             ; B061
    .addr B195_B095             ; B063
    .addr B195_B0A8             ; B065
    .addr B195_B0BB             ; B067
    .addr B195_B0CE             ; B069
    .addr B195_B0E1             ; B06B
    .addr B195_B0F4             ; B06D
B195_B06F:
    .byte $E6,$90,$20,$FE,$FF,$80,$FD,$FF,$0A,$00,$00,$E6,$94,$20,$FE,$FF
    .byte $C0,$FF,$FF
B195_B082:
    .byte $E6,$94,$10,$FE,$FF,$60,$FD,$FF,$0C,$00,$00,$E6,$98,$10,$FE,$FF
    .byte $E0,$FF,$FF
B195_B095:
    .byte $E6,$98,$00,$FE,$FF,$40,$FD,$FF,$0E,$00,$00,$E6,$9C,$00,$FE,$FF
    .byte $C0,$FF,$FF
B195_B0A8:
    .byte $E6,$9C,$80,$FE,$FF,$A0,$FD,$FF,$0A,$00,$00,$E6,$A0,$80,$FE,$FF
    .byte $D0,$FF,$FF
B195_B0BB:
    .byte $1A,$90,$A0,$01,$00,$60,$FD,$FF,$0A,$00,$00,$1A,$94,$A0,$01,$00
    .byte $E0,$FF,$FF
B195_B0CE:
    .byte $1A,$94,$A0,$01,$00,$40,$FD,$FF,$0A,$00,$00,$1A,$98,$A0,$01,$00
    .byte $D0,$FF,$FF
B195_B0E1:
    .byte $1A,$98,$40,$01,$00,$20,$FD,$FF,$0C,$00,$00,$1A,$9C,$40,$01,$00
    .byte $D0,$FF,$FF
B195_B0F4:
    .byte $1A,$9C,$C0,$01,$00,$20,$FD,$FF,$0D,$00,$00,$1A,$A0,$C0,$01,$00
    .byte $F0,$FF,$FF
DrawRequiredScore:
; evidence: draws digits $0582/$0581 (the level's required score from LoadLevelTimer, compared with the best round by CheckRound1-3Passes; not counted down by CountDownClock) as 1x1 blocks at offsets $14/$16 via QueueScreenBlockX2 (round 3: was DrawTimerHighDigits)
    LDA $0582                   ; B107
    ASL A                       ; B10A
    TAY                         ; B10B
    LDA B195_ADF4,Y             ; B10C
    STA $04                     ; B10F
    LDA B195_ADF5,Y             ; B111
    STA $05                     ; B114
    LDA #$14                    ; B116
    STA $02                     ; B118
    LDA #$00                    ; B11A
    STA $03                     ; B11C
    LDA #$01                    ; B11E
    STA $06                     ; B120
    LDA #$01                    ; B122
    STA $07                     ; B124
    JSR QueueScreenBlockX2      ; B126
    LDA $0581                   ; B129
    ASL A                       ; B12C
    TAY                         ; B12D
    LDA B195_ADF4,Y             ; B12E
    STA $04                     ; B131
    LDA B195_ADF5,Y             ; B133
    STA $05                     ; B136
    LDA #$16                    ; B138
    STA $02                     ; B13A
    LDA #$00                    ; B13C
    STA $03                     ; B13E
    LDA #$01                    ; B140
    STA $06                     ; B142
    LDA #$01                    ; B144
    STA $07                     ; B146
    JSR QueueScreenBlockX2      ; B148
    RTS                         ; B14B
DrawTotalScore:
; evidence: draws digits $0585/$0584/$0583 at offsets $52/$54/$56 via QueueScreenBlockX2
    LDA $0585                   ; B14C
    ASL A                       ; B14F
    TAY                         ; B150
    LDA B195_ADF4,Y             ; B151
    STA $04                     ; B154
    LDA B195_ADF5,Y             ; B156
    STA $05                     ; B159
    LDA #$52                    ; B15B
    STA $02                     ; B15D
    LDA #$00                    ; B15F
    STA $03                     ; B161
    LDA #$01                    ; B163
    STA $06                     ; B165
    LDA #$01                    ; B167
    STA $07                     ; B169
    JSR QueueScreenBlockX2      ; B16B
    LDA $0584                   ; B16E
    ASL A                       ; B171
    TAY                         ; B172
    LDA B195_ADF4,Y             ; B173
    STA $04                     ; B176
    LDA B195_ADF5,Y             ; B178
    STA $05                     ; B17B
    LDA #$54                    ; B17D
    STA $02                     ; B17F
    LDA #$00                    ; B181
    STA $03                     ; B183
    LDA #$01                    ; B185
    STA $06                     ; B187
    LDA #$01                    ; B189
    STA $07                     ; B18B
    JSR QueueScreenBlockX2      ; B18D
    LDA $0583                   ; B190
    ASL A                       ; B193
    TAY                         ; B194
    LDA B195_ADF4,Y             ; B195
    STA $04                     ; B198
    LDA B195_ADF5,Y             ; B19A
    STA $05                     ; B19D
    LDA #$56                    ; B19F
    STA $02                     ; B1A1
    LDA #$00                    ; B1A3
    STA $03                     ; B1A5
    LDA #$01                    ; B1A7
    STA $06                     ; B1A9
    LDA #$01                    ; B1AB
    STA $07                     ; B1AD
    JSR QueueScreenBlockX2      ; B1AF
    RTS                         ; B1B2
DrawRoundScores:
; DrawRound1Score, DrawRound2Score, DrawRound3Score
    JSR DrawRound1Score         ; B1B3
    JSR DrawRound2Score         ; B1B6
    JSR DrawRound3Score         ; B1B9
    RTS                         ; B1BC
DrawRound1Score:
; evidence: draws digits $0587/$0586 at offsets $30/$32
    LDA $0587                   ; B1BD
    ASL A                       ; B1C0
    TAY                         ; B1C1
    LDA B195_ADF4,Y             ; B1C2
    STA $04                     ; B1C5
    LDA B195_ADF5,Y             ; B1C7
    STA $05                     ; B1CA
    LDA #$30                    ; B1CC
    STA $02                     ; B1CE
    LDA #$00                    ; B1D0
    STA $03                     ; B1D2
    LDA #$01                    ; B1D4
    STA $06                     ; B1D6
    LDA #$01                    ; B1D8
    STA $07                     ; B1DA
    JSR QueueScreenBlockX2      ; B1DC
    LDA $0586                   ; B1DF
    ASL A                       ; B1E2
    TAY                         ; B1E3
    LDA B195_ADF4,Y             ; B1E4
    STA $04                     ; B1E7
    LDA B195_ADF5,Y             ; B1E9
    STA $05                     ; B1EC
    LDA #$32                    ; B1EE
    STA $02                     ; B1F0
    LDA #$00                    ; B1F2
    STA $03                     ; B1F4
    LDA #$01                    ; B1F6
    STA $06                     ; B1F8
    LDA #$01                    ; B1FA
    STA $07                     ; B1FC
    JSR QueueScreenBlockX2      ; B1FE
    RTS                         ; B201
DrawRound2Score:
; evidence: draws digits $0589/$0588 at offsets $70/$72
    LDA $0589                   ; B202
    ASL A                       ; B205
    TAY                         ; B206
    LDA B195_ADF4,Y             ; B207
    STA $04                     ; B20A
    LDA B195_ADF5,Y             ; B20C
    STA $05                     ; B20F
    LDA #$70                    ; B211
    STA $02                     ; B213
    LDA #$00                    ; B215
    STA $03                     ; B217
    LDA #$01                    ; B219
    STA $06                     ; B21B
    LDA #$01                    ; B21D
    STA $07                     ; B21F
    JSR QueueScreenBlockX2      ; B221
    LDA $0588                   ; B224
    ASL A                       ; B227
    TAY                         ; B228
    LDA B195_ADF4,Y             ; B229
    STA $04                     ; B22C
    LDA B195_ADF5,Y             ; B22E
    STA $05                     ; B231
    LDA #$72                    ; B233
    STA $02                     ; B235
    LDA #$00                    ; B237
    STA $03                     ; B239
    LDA #$01                    ; B23B
    STA $06                     ; B23D
    LDA #$01                    ; B23F
    STA $07                     ; B241
    JSR QueueScreenBlockX2      ; B243
    RTS                         ; B246
DrawRound3Score:
; evidence: draws digits $058B/$058A at offsets $B0/$B2
    LDA $058B                   ; B247
    ASL A                       ; B24A
    TAY                         ; B24B
    LDA B195_ADF4,Y             ; B24C
    STA $04                     ; B24F
    LDA B195_ADF5,Y             ; B251
    STA $05                     ; B254
    LDA #$B0                    ; B256
    STA $02                     ; B258
    LDA #$00                    ; B25A
    STA $03                     ; B25C
    LDA #$01                    ; B25E
    STA $06                     ; B260
    LDA #$01                    ; B262
    STA $07                     ; B264
    JSR QueueScreenBlockX2      ; B266
    LDA $058A                   ; B269
    ASL A                       ; B26C
    TAY                         ; B26D
    LDA B195_ADF4,Y             ; B26E
    STA $04                     ; B271
    LDA B195_ADF5,Y             ; B273
    STA $05                     ; B276
    LDA #$B2                    ; B278
    STA $02                     ; B27A
    LDA #$00                    ; B27C
    STA $03                     ; B27E
    LDA #$01                    ; B280
    STA $06                     ; B282
    LDA #$01                    ; B284
    STA $07                     ; B286
    JSR QueueScreenBlockX2      ; B288
    RTS                         ; B28B
B195_B28C:
    .byte $03
B195_B28D:
    .byte $00
B195_B28E:
    .byte $01
B195_B28F:
    .byte $02,$03,$00,$01,$06,$03,$00,$02,$00,$02,$05,$02,$00,$02,$05,$02
    .byte $04,$02,$05,$02,$08,$02,$00,$02,$08,$02,$00,$03,$00,$02,$00,$03
    .byte $02
LoadLevelTimer:
; evidence: from the 4-byte entry of level $058F in table $B28C: clock digits $0580/$057F and required score digits $0582/$0581; clears the clock's low digits $057D/$057E
    LDA $058F                   ; B2B0
    ASL A                       ; B2B3
    ASL A                       ; B2B4
    TAY                         ; B2B5
    LDA B195_B28C,Y             ; B2B6
    STA $0580                   ; B2B9
    LDA B195_B28D,Y             ; B2BC
    STA $057F                   ; B2BF
    LDA B195_B28E,Y             ; B2C2
    STA $0582                   ; B2C5
    LDA B195_B28F,Y             ; B2C8
    STA $0581                   ; B2CB
    LDA #$00                    ; B2CE
    STA $057D                   ; B2D0
    STA $057E                   ; B2D3
    RTS                         ; B2D6
CheckTimeUp:
; evidence: if $057D-$0580 are all zero: ClearObjectsAndSprites, SpawnType13InSlot0, sound $13, state $42
    LDA $0580                   ; B2D7
    BNE B195_B2FB               ; B2DA
    LDA $057F                   ; B2DC
    BNE B195_B2FB               ; B2DF
    LDA $057E                   ; B2E1
    BNE B195_B2FB               ; B2E4
    LDA $057D                   ; B2E6
    BNE B195_B2FB               ; B2E9
    JSR ClearObjectsAndSprites  ; B2EB
    JSR SpawnType13InSlot0      ; B2EE
    LDA #$13                    ; B2F1
    STA $07CD                   ; B2F3
    LDA #$42                    ; B2F6
    JSR SetStateMajor           ; B2F8
B195_B2FB:
    RTS                         ; B2FB
InitGameVars:
; evidence: sets $057B/$057C to $90 and zeroes level, round and score variables
    LDA #$90                    ; B2FC
    STA $057B                   ; B2FE
    STA $057C                   ; B301
    LDA #$00                    ; B304
    STA $058F                   ; B306
    STA $058E                   ; B309
    STA $058F                   ; B30C
    STA $0586                   ; B30F
    STA $0587                   ; B312
    STA $0588                   ; B315
    STA $0589                   ; B318
    STA $058A                   ; B31B
    STA $058B                   ; B31E
    STA $0583                   ; B321
    STA $0584                   ; B324
    STA $0585                   ; B327
    STA $0595                   ; B32A
    STA $0596                   ; B32D
    RTS                         ; B330
SpawnDigitObject:
; evidence: spawn template type $10, digit $058D, X $059A, Y $90 in slots 1-19
    LDA #$10                    ; B331
    STA $0F82                   ; B333
    LDA #$4A                    ; B336
    STA $0F90                   ; B338
    LDA #$00                    ; B33B
    STA $0F8A                   ; B33D
    LDA $058D                   ; B340
    STA $0F83                   ; B343
    LDA $059A                   ; B346
    STA $0F88                   ; B349
    LDA #$90                    ; B34C
    STA $0F86                   ; B34E
    LDA #$00                    ; B351
    STA $0F89                   ; B353
    STA $0F87                   ; B356
    LDA #$00                    ; B359
    STA $0F84                   ; B35B
    LDA #$00                    ; B35E
    STA $0F85                   ; B360
    LDA #$00                    ; B363
    STA $0F8B                   ; B365
    LDA #$FF                    ; B368
    STA $0F8C                   ; B36A
    LDA #$00                    ; B36D
    STA $0F8D                   ; B36F
    LDA #$0A                    ; B372
    STA $0F8E                   ; B374
    LDA #$0E                    ; B377
    STA $0F8F                   ; B379
    LDA #$00                    ; B37C
    STA $0F91                   ; B37E
    LDA #$82                    ; B381
    STA $04                     ; B383
    LDA #$0F                    ; B385
    STA $05                     ; B387
    JSR SpawnObjectSlots1to19   ; B389
    RTS                         ; B38C
SpawnDigitObjectAlt:
; evidence: spawn template type $10, digit $058D, at fixed X $94, Y $62
    LDA #$10                    ; B38D
    STA $0F82                   ; B38F
    LDA #$4A                    ; B392
    STA $0F90                   ; B394
    LDA #$00                    ; B397
    STA $0F8A                   ; B399
    LDA $058D                   ; B39C
    STA $0F83                   ; B39F
    LDA #$94                    ; B3A2
    STA $0F88                   ; B3A4
    LDA #$62                    ; B3A7
    STA $0F86                   ; B3A9
    LDA #$00                    ; B3AC
    STA $0F89                   ; B3AE
    STA $0F87                   ; B3B1
    LDA #$00                    ; B3B4
    STA $0F84                   ; B3B6
    LDA #$00                    ; B3B9
    STA $0F85                   ; B3BB
    LDA #$00                    ; B3BE
    STA $0F8B                   ; B3C0
    LDA #$FF                    ; B3C3
    STA $0F8C                   ; B3C5
    LDA #$00                    ; B3C8
    STA $0F8D                   ; B3CA
    LDA #$0A                    ; B3CD
    STA $0F8E                   ; B3CF
    LDA #$0E                    ; B3D2
    STA $0F8F                   ; B3D4
    LDA #$00                    ; B3D7
    STA $0F91                   ; B3D9
    LDA #$82                    ; B3DC
    STA $04                     ; B3DE
    LDA #$0F                    ; B3E0
    STA $05                     ; B3E2
    JSR SpawnObjectSlots1to19   ; B3E4
    RTS                         ; B3E7
SpawnType13Object:
; spawn template type $13 at X $7C, Y $60, slots 1-19
    LDA #$13                    ; B3E8
    STA $0F82                   ; B3EA
    LDA #$0A                    ; B3ED
    STA $0F90                   ; B3EF
    LDA #$00                    ; B3F2
    STA $0F8A                   ; B3F4
    LDA #$00                    ; B3F7
    STA $0F83                   ; B3F9
    LDA #$7C                    ; B3FC
    STA $0F88                   ; B3FE
    LDA #$60                    ; B401
    STA $0F86                   ; B403
    LDA #$00                    ; B406
    STA $0F89                   ; B408
    STA $0F87                   ; B40B
    LDA #$00                    ; B40E
    STA $0F84                   ; B410
    LDA #$00                    ; B413
    STA $0F85                   ; B415
    LDA #$00                    ; B418
    STA $0F8B                   ; B41A
    LDA #$FF                    ; B41D
    STA $0F8C                   ; B41F
    LDA #$00                    ; B422
    STA $0F8D                   ; B424
    LDA #$0A                    ; B427
    STA $0F8E                   ; B429
    LDA #$0E                    ; B42C
    STA $0F8F                   ; B42E
    LDA #$00                    ; B431
    STA $0F91                   ; B433
    LDA #$82                    ; B436
    STA $04                     ; B438
    LDA #$0F                    ; B43A
    STA $05                     ; B43C
    JSR SpawnObjectSlots1to19   ; B43E
    RTS                         ; B441
SpawnType14Object:
; evidence: spawn template type $14 at X $80, Y $60
    LDA #$14                    ; B442
    STA $0F82                   ; B444
    LDA #$4A                    ; B447
    STA $0F90                   ; B449
    LDA #$00                    ; B44C
    STA $0F8A                   ; B44E
    LDA #$00                    ; B451
    STA $0F83                   ; B453
    LDA #$80                    ; B456
    STA $0F88                   ; B458
    LDA #$60                    ; B45B
    STA $0F86                   ; B45D
    LDA #$00                    ; B460
    STA $0F89                   ; B462
    STA $0F87                   ; B465
    LDA #$00                    ; B468
    STA $0F84                   ; B46A
    LDA #$00                    ; B46D
    STA $0F85                   ; B46F
    LDA #$00                    ; B472
    STA $0F8B                   ; B474
    LDA #$FF                    ; B477
    STA $0F8C                   ; B479
    LDA #$00                    ; B47C
    STA $0F8D                   ; B47E
    LDA #$0A                    ; B481
    STA $0F8E                   ; B483
    LDA #$0E                    ; B486
    STA $0F8F                   ; B488
    LDA #$00                    ; B48B
    STA $0F91                   ; B48D
    LDA #$82                    ; B490
    STA $04                     ; B492
    LDA #$0F                    ; B494
    STA $05                     ; B496
    JSR SpawnObjectSlots1to19   ; B498
    RTS                         ; B49B
SpawnType11Object:
; spawn template type $11 at X $80, Y $80, slots 1-19
    LDA #$11                    ; B49C
    STA $0F82                   ; B49E
    LDA #$4A                    ; B4A1
    STA $0F90                   ; B4A3
    LDA #$00                    ; B4A6
    STA $0F8A                   ; B4A8
    LDA #$00                    ; B4AB
    STA $0F83                   ; B4AD
    LDA #$80                    ; B4B0
    STA $0F88                   ; B4B2
    LDA #$80                    ; B4B5
    STA $0F86                   ; B4B7
    LDA #$00                    ; B4BA
    STA $0F89                   ; B4BC
    STA $0F87                   ; B4BF
    LDA #$00                    ; B4C2
    STA $0F84                   ; B4C4
    LDA #$00                    ; B4C7
    STA $0F85                   ; B4C9
    LDA #$00                    ; B4CC
    STA $0F8B                   ; B4CE
    LDA #$FF                    ; B4D1
    STA $0F8C                   ; B4D3
    LDA #$00                    ; B4D6
    STA $0F8D                   ; B4D8
    LDA #$0A                    ; B4DB
    STA $0F8E                   ; B4DD
    LDA #$0E                    ; B4E0
    STA $0F8F                   ; B4E2
    LDA #$00                    ; B4E5
    STA $0F91                   ; B4E7
    LDA #$82                    ; B4EA
    STA $04                     ; B4EC
    LDA #$0F                    ; B4EE
    STA $05                     ; B4F0
    JSR SpawnObjectSlots1to19   ; B4F2
    RTS                         ; B4F5
SpawnType12Object:
; spawn template type $12 at X $80, Y $80, slots 1-19 (called by a handler when its animation ends)
    LDA #$12                    ; B4F6
    STA $0F82                   ; B4F8
    LDA #$4A                    ; B4FB
    STA $0F90                   ; B4FD
    LDA #$00                    ; B500
    STA $0F8A                   ; B502
    LDA #$00                    ; B505
    STA $0F83                   ; B507
    LDA #$80                    ; B50A
    STA $0F88                   ; B50C
    LDA #$80                    ; B50F
    STA $0F86                   ; B511
    LDA #$00                    ; B514
    STA $0F89                   ; B516
    STA $0F87                   ; B519
    LDA #$00                    ; B51C
    STA $0F84                   ; B51E
    LDA #$00                    ; B521
    STA $0F85                   ; B523
    LDA #$00                    ; B526
    STA $0F8B                   ; B528
    LDA #$FF                    ; B52B
    STA $0F8C                   ; B52D
    LDA #$00                    ; B530
    STA $0F8D                   ; B532
    LDA #$0A                    ; B535
    STA $0F8E                   ; B537
    LDA #$0E                    ; B53A
    STA $0F8F                   ; B53C
    LDA #$00                    ; B53F
    STA $0F91                   ; B541
    LDA #$82                    ; B544
    STA $04                     ; B546
    LDA #$0F                    ; B548
    STA $05                     ; B54A
    JSR SpawnObjectSlots1to19   ; B54C
    RTS                         ; B54F
SpawnType15Object:
; evidence: spawn template type $15 at X $80, Y $80
    LDA #$15                    ; B550
    STA $0F82                   ; B552
    LDA #$6A                    ; B555
    STA $0F90                   ; B557
    LDA #$00                    ; B55A
    STA $0F8A                   ; B55C
    LDA #$00                    ; B55F
    STA $0F83                   ; B561
    LDA #$80                    ; B564
    STA $0F88                   ; B566
    LDA #$80                    ; B569
    STA $0F86                   ; B56B
    LDA #$00                    ; B56E
    STA $0F89                   ; B570
    STA $0F87                   ; B573
    LDA #$00                    ; B576
    STA $0F84                   ; B578
    LDA #$00                    ; B57B
    STA $0F85                   ; B57D
    LDA #$00                    ; B580
    STA $0F8B                   ; B582
    LDA #$FF                    ; B585
    STA $0F8C                   ; B587
    LDA #$00                    ; B58A
    STA $0F8D                   ; B58C
    LDA #$0A                    ; B58F
    STA $0F8E                   ; B591
    LDA #$0E                    ; B594
    STA $0F8F                   ; B596
    LDA #$00                    ; B599
    STA $0F91                   ; B59B
    LDA #$82                    ; B59E
    STA $04                     ; B5A0
    LDA #$0F                    ; B5A2
    STA $05                     ; B5A4
    JSR SpawnObjectSlots1to19   ; B5A6
    RTS                         ; B5A9
DrawZeroDigits:
; QueueTileAt059B (digit 0 block $0014) at offsets $18, $1A, $58, $5A, $36
    LDA #$00                    ; B5AA
    STA $059C                   ; B5AC
    LDA #$18                    ; B5AF
    STA $059B                   ; B5B1
    JSR QueueTileAt059B         ; B5B4
    LDA #$1A                    ; B5B7
    STA $059B                   ; B5B9
    JSR QueueTileAt059B         ; B5BC
    LDA #$58                    ; B5BF
    STA $059B                   ; B5C1
    JSR QueueTileAt059B         ; B5C4
    LDA #$5A                    ; B5C7
    STA $059B                   ; B5C9
    JSR QueueTileAt059B         ; B5CC
    LDA #$36                    ; B5CF
    STA $059B                   ; B5D1
    JSR QueueTileAt059B         ; B5D4
    RTS                         ; B5D7
QueueTileAt059B:
; evidence: queues a 1x1 block from data pointer $0014 at screen offset $059B/$059C
    LDA #$14                    ; B5D8
    STA $04                     ; B5DA
    LDA #$00                    ; B5DC
    STA $05                     ; B5DE
    LDA $059B                   ; B5E0
    STA $02                     ; B5E3
    LDA $059C                   ; B5E5
    STA $03                     ; B5E8
    LDA #$01                    ; B5EA
    STA $06                     ; B5EC
    LDA #$01                    ; B5EE
    STA $07                     ; B5F0
    JSR QueueScreenBlockX2      ; B5F2
    RTS                         ; B5F5
DrawClockSprites:
; clock digits $0580, $057F, $057E, $057D as sprites (table $B6A2) at Y $B3, X $AC/$B4/$C4/$CC
    LDA #$00                    ; B5F6
    STA Addr8000Bank            ; B5F8
    JSR MapRom8000              ; B5FA
    LDA #$80                    ; B5FD
    STA $00                     ; B5FF
    LDA #$00                    ; B601
    STA $01                     ; B603
    LDA #$89                    ; B605
    STA $0F90                   ; B607
    JSR SetSpriteChrBanks       ; B60A
    LDA #<LE577                 ; B60D
    STA $04                     ; B60F
    LDA #>LE577                 ; B611
    STA $05                     ; B613
    LDA #$00                    ; B615
    CLC                         ; B617
    ADC #$14                    ; B618
    STA $02                     ; B61A
    LDA #$04                    ; B61C
    ADC #$00                    ; B61E
    STA $03                     ; B620
    LDA #$04                    ; B622
    STA $06                     ; B624
    LDA #$00                    ; B626
    STA $07                     ; B628
    JSR CopyMemory              ; B62A
    LDA #$B3                    ; B62D
    STA $0F86                   ; B62F
    LDA #$AC                    ; B632
    STA $0F88                   ; B634
    LDA #$00                    ; B637
    STA $0F8B                   ; B639
    LDA #$89                    ; B63C
    STA $0F90                   ; B63E
    LDY $0580                   ; B641
    LDA B195_B6A2,Y             ; B644
    JSR DrawSpriteByIndex       ; B647
    LDA #$B3                    ; B64A
    STA $0F86                   ; B64C
    LDA #$B4                    ; B64F
    STA $0F88                   ; B651
    LDA #$00                    ; B654
    STA $0F8B                   ; B656
    LDA #$89                    ; B659
    STA $0F90                   ; B65B
    LDY $057F                   ; B65E
    LDA B195_B6A2,Y             ; B661
    JSR DrawSpriteByIndex       ; B664
    LDA #$B3                    ; B667
    STA $0F86                   ; B669
    LDA #$C4                    ; B66C
    STA $0F88                   ; B66E
    LDA #$00                    ; B671
    STA $0F8B                   ; B673
    LDA #$89                    ; B676
    STA $0F90                   ; B678
    LDY $057E                   ; B67B
    LDA B195_B6A2,Y             ; B67E
    JSR DrawSpriteByIndex       ; B681
    LDA #$B3                    ; B684
    STA $0F86                   ; B686
    LDA #$CC                    ; B689
    STA $0F88                   ; B68B
    LDA #$00                    ; B68E
    STA $0F8B                   ; B690
    LDA #$89                    ; B693
    STA $0F90                   ; B695
    LDY $057D                   ; B698
    LDA B195_B6A2,Y             ; B69B
    JSR DrawSpriteByIndex       ; B69E
    RTS                         ; B6A1
B195_B6A2:
    .incbin "baserom.bin", $32B6A2, $095E   ; 0% read by CPU
