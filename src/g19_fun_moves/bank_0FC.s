; Fun Moves -- bank $0FC, file $1F8000-$1F9FFF, CPU $A000-$BFFF
; code 6395 bytes, CPU data 686, graphics 0, untouched 1422
.segment "BANK_0FC"

B0FC_A000:
    .byte $18
B0FC_A001:
    .addr B0FC_A011             ; A001
    .addr B0FC_A0F7             ; A003
    .addr B0FC_A1D1             ; A005
    .addr B0FC_A2D1             ; A007
    .addr B0FC_A3F9             ; A009
    .addr B0FC_A414             ; A00B
    .addr B0FC_A45B             ; A00D
    .addr B0FC_A50E             ; A00F
B0FC_A011:
    .addr B0FC_A013             ; A011
B0FC_A013:
    .addr B0FC_A015             ; A013
B0FC_A015:
    .addr B0FC_A019             ; A015
    .addr B0FC_A0DA             ; A017
B0FC_A019:
    .addr B0FC_A025             ; A019
    .byte $10,$02,$00,$00,$00,$00,$00,$01,$FF,$FF
B0FC_A025:
    LDA $3F                     ; A025
    BEQ B0FC_A039               ; A027
    LDA #$01                    ; A029
    STA EVTAction,X             ; A02B
    LDA EVTConvert,X            ; A02E
    AND #$8F                    ; A031
    ORA #$80                    ; A033
    STA EVTConvert,X            ; A035
    RTS                         ; A038
B0FC_A039:
    LDA PadPressed              ; A039
    AND #$08                    ; A03B
    BEQ B0FC_A05B               ; A03D
    LDA EVTYPosiL               ; A03F
    CMP #$40                    ; A042
    BEQ B0FC_A05B               ; A044
    LDA EVTYPosiL               ; A046
    SEC                         ; A049
    SBC #$18                    ; A04A
    STA EVTYPosiL               ; A04C
    LDA $0850                   ; A04F
    SBC #$00                    ; A052
    STA $0850                   ; A054
    DEC $0577                   ; A057
    RTS                         ; A05A
B0FC_A05B:
    LDA PadPressed              ; A05B
    AND #$04                    ; A05D
    BEQ B0FC_A07D               ; A05F
    LDA EVTYPosiL               ; A061
    CMP #$D0                    ; A064
    BEQ B0FC_A07D               ; A066
    LDA EVTYPosiL               ; A068
    CLC                         ; A06B
    ADC #$18                    ; A06C
    STA EVTYPosiL               ; A06E
    LDA $0850                   ; A071
    ADC #$00                    ; A074
    STA $0850                   ; A076
    INC $0577                   ; A079
    RTS                         ; A07C
B0FC_A07D:
    LDA PadPressed              ; A07D
    AND #$01                    ; A07F
    BEQ B0FC_A09F               ; A081
    LDA EVTXPosiL               ; A083
    CMP #$E0                    ; A086
    BEQ B0FC_A09F               ; A088
    LDA EVTXPosiL               ; A08A
    CLC                         ; A08D
    ADC #$18                    ; A08E
    STA EVTXPosiL               ; A090
    LDA $0880                   ; A093
    ADC #$00                    ; A096
    STA $0880                   ; A098
    INC $0576                   ; A09B
    RTS                         ; A09E
B0FC_A09F:
    LDA PadPressed              ; A09F
    AND #$02                    ; A0A1
    BEQ B0FC_A0C1               ; A0A3
    LDA EVTXPosiL               ; A0A5
    CMP #$50                    ; A0A8
    BEQ B0FC_A0C1               ; A0AA
    LDA EVTXPosiL               ; A0AC
    SEC                         ; A0AF
    SBC #$18                    ; A0B0
    STA EVTXPosiL               ; A0B2
    LDA $0880                   ; A0B5
    SBC #$00                    ; A0B8
    STA $0880                   ; A0BA
    DEC $0576                   ; A0BD
    RTS                         ; A0C0
B0FC_A0C1:
    LDA PadPressed              ; A0C1
    AND #$80                    ; A0C3
    BEQ B0FC_A0D9               ; A0C5
    LDA $05AD                   ; A0C7
    BNE B0FC_A0D9               ; A0CA
    LDA #$1C                    ; A0CC
    STA $0CDF                   ; A0CE
    LDA $0578                   ; A0D1
    EOR #$01                    ; A0D4
    STA $0578                   ; A0D6
B0FC_A0D9:
    RTS                         ; A0D9
B0FC_A0DA:
    .addr B0FC_A0E3             ; A0DA
    .byte $10,$01,$00,$00,$00,$00,$FF
B0FC_A0E3:
    .byte $A5,$3F,$D0,$0F,$A9,$00,$9D,$10,$08,$BD,$70,$09,$29,$8F,$09,$80
    .byte $9D,$70,$09,$60
B0FC_A0F7:
    .addr B0FC_A0F9             ; A0F7
B0FC_A0F9:
    .addr B0FC_A0FB             ; A0F9
B0FC_A0FB:
    .addr B0FC_A0FF             ; A0FB
    .addr B0FC_A167             ; A0FD
B0FC_A0FF:
    .addr B0FC_A108             ; A0FF
B0FC_A101:
    .byte $10
B0FC_A102:
    .byte $01,$00,$00,$00,$00,$FF
B0FC_A108:
    LDA $0578                   ; A108
    BEQ B0FC_A166               ; A10B
    LDY #$00                    ; A10D
    LDA EVTYPosiL,Y             ; A10F
    STA EVTYPosiL,X             ; A112
    STA $0573                   ; A115
    LDA EVTXPosiL,Y             ; A118
    STA EVTXPosiL,X             ; A11B
    STA $0574                   ; A11E
    LDA $0577                   ; A121
    STA $057B                   ; A124
B0FC_A127:
    LDA $057B                   ; A127
    BEQ B0FC_A13B               ; A12A
    LDA $0579                   ; A12C
    CLC                         ; A12F
    ADC #$07                    ; A130
    STA $0579                   ; A132
    DEC $057B                   ; A135
    JMP B0FC_A127               ; A138
B0FC_A13B:
    LDA $0579                   ; A13B
    CLC                         ; A13E
    ADC $0576                   ; A13F
    STA $0579                   ; A142
    STA $0572                   ; A145
    LDA $0572                   ; A148
    TAY                         ; A14B
    LDA $05BF,Y                 ; A14C
    STA $0571                   ; A14F
    LDA #$00                    ; A152
    STA $0579                   ; A154
    LDA #$01                    ; A157
    STA EVTAction,X             ; A159
    LDA EVTConvert,X            ; A15C
    AND #$8F                    ; A15F
    ORA #$80                    ; A161
    STA EVTConvert,X            ; A163
B0FC_A166:
    RTS                         ; A166
B0FC_A167:
    .addr B0FC_A170             ; A167
    .byte $10,$01,$00,$00,$00,$00,$00
B0FC_A170:
    LDA $0578                   ; A170
    BNE B0FC_A1D0               ; A173
    LDA #$01                    ; A175
    STA $05AD                   ; A177
    LDY #$00                    ; A17A
    LDA EVTYPosiL,Y             ; A17C
    STA $057F                   ; A17F
    LDA EVTXPosiL,Y             ; A182
    STA $0580                   ; A185
    LDA $0577                   ; A188
    STA $057B                   ; A18B
B0FC_A18E:
    LDA $057B                   ; A18E
    BEQ B0FC_A1A2               ; A191
    LDA $0579                   ; A193
    CLC                         ; A196
    ADC #$07                    ; A197
    STA $0579                   ; A199
    DEC $057B                   ; A19C
    JMP B0FC_A18E               ; A19F
B0FC_A1A2:
    LDA $0579                   ; A1A2
    CLC                         ; A1A5
    ADC $0576                   ; A1A6
    STA $0579                   ; A1A9
    STA $0581                   ; A1AC
    LDA $0581                   ; A1AF
    TAY                         ; A1B2
    LDA $05BF,Y                 ; A1B3
    STA $057A                   ; A1B6
    JSR TrySwapCells            ; A1B9
    LDA #$00                    ; A1BC
    STA $0579                   ; A1BE
    LDA #$00                    ; A1C1
    STA EVTAction,X             ; A1C3
    LDA EVTConvert,X            ; A1C6
    AND #$8F                    ; A1C9
    ORA #$80                    ; A1CB
    STA EVTConvert,X            ; A1CD
B0FC_A1D0:
    RTS                         ; A1D0
B0FC_A1D1:
    .addr B0FC_A1D3             ; A1D1
B0FC_A1D3:
    .addr B0FC_A1D5             ; A1D3
B0FC_A1D5:
    .addr B0FC_A1D9             ; A1D5
    .addr B0FC_A219             ; A1D7
B0FC_A1D9:
    .addr B0FC_A1E2             ; A1D9
    .byte $10,$01,$00,$00,$00,$00,$FF
B0FC_A1E2:
    LDA $067A                   ; A1E2
    BEQ B0FC_A218               ; A1E5
    LDA $0571                   ; A1E7
    STA $057D                   ; A1EA
    LDA $0573                   ; A1ED
    STA EVTYPosiL,X             ; A1F0
    LDA $0574                   ; A1F3
    STA EVTXPosiL,X             ; A1F6
    LDA #$F0                    ; A1F9
    STA $058C                   ; A1FB
    LDA #$0B                    ; A1FE
    STA $058D                   ; A200
    LDA $0572                   ; A203
    JSR QueueBoardCellBlock     ; A206
    LDA #$01                    ; A209
    STA EVTAction,X             ; A20B
    LDA EVTConvert,X            ; A20E
    AND #$8F                    ; A211
    ORA #$80                    ; A213
    STA EVTConvert,X            ; A215
B0FC_A218:
    RTS                         ; A218
B0FC_A219:
    .addr B0FC_A234             ; A219
    .byte $10,$01,$00,$00,$00,$00,$0F,$10,$11,$12,$13,$14,$1B,$1C,$1D,$1E
    .byte $1F,$20,$27,$28,$29,$2A,$2B,$2C,$FF
B0FC_A234:
    LDA EVTYPosiL,X             ; A234
    CMP $057F                   ; A237
    BNE B0FC_A28F               ; A23A
    LDA EVTXPosiL,X             ; A23C
    CMP $0580                   ; A23F
    BNE B0FC_A28F               ; A242
    LDA $058B                   ; A244
    BEQ B0FC_A27B               ; A247
    LDA #$00                    ; A249
    STA $05AD                   ; A24B
B0FC_A24E:
    LDA #$00                    ; A24E
    STA $057C                   ; A250
    STA $067A                   ; A253
    JSR StopObjectMotion        ; A256
    LDA $0572                   ; A259
    TAY                         ; A25C
    LDA $05BF,Y                 ; A25D
    ASL A                       ; A260
    TAY                         ; A261
    JSR GetPieceTileOffset      ; A262
    LDA $0572                   ; A265
    JSR QueueBoardCellBlock     ; A268
    LDA #$00                    ; A26B
    STA EVTAction,X             ; A26D
    LDA EVTConvert,X            ; A270
    AND #$8F                    ; A273
    ORA #$80                    ; A275
    STA EVTConvert,X            ; A277
    RTS                         ; A27A
B0FC_A27B:
    LDA $0636                   ; A27B
    CMP #$FF                    ; A27E
    BNE B0FC_A28C               ; A280
    LDA $0640                   ; A282
    CMP #$FF                    ; A285
    BNE B0FC_A28C               ; A287
    JMP B0FC_A28F               ; A289
B0FC_A28C:
    JMP B0FC_A24E               ; A28C
B0FC_A28F:
    LDA $057C                   ; A28F
    STA $058A                   ; A292
    JSR SetObjectSpeedFromDirection; A295
    LDA EVTConvert,X            ; A298
    ORA #$10                    ; A29B
    STA EVTConvert,X            ; A29D
    LDA $0592                   ; A2A0
    BEQ B0FC_A2AA               ; A2A3
    LDA #$12                    ; A2A5
    STA $057D                   ; A2A7
B0FC_A2AA:
    LDA $05A7                   ; A2AA
    BNE B0FC_A2B6               ; A2AD
    LDA $057D                   ; A2AF
    STA $08F0,X                 ; A2B2
    RTS                         ; A2B5
B0FC_A2B6:
    LDA $05A7                   ; A2B6
    CMP #$01                    ; A2B9
    BNE B0FC_A2C7               ; A2BB
    LDA $057D                   ; A2BD
    CLC                         ; A2C0
    ADC #$06                    ; A2C1
    STA $08F0,X                 ; A2C3
    RTS                         ; A2C6
B0FC_A2C7:
    LDA $057D                   ; A2C7
    CLC                         ; A2CA
    ADC #$0C                    ; A2CB
    STA $08F0,X                 ; A2CD
    RTS                         ; A2D0
B0FC_A2D1:
    .addr B0FC_A2D3             ; A2D1
B0FC_A2D3:
    .addr B0FC_A2D5             ; A2D3
B0FC_A2D5:
    .addr B0FC_A2D9             ; A2D5
    .addr B0FC_A357             ; A2D7
B0FC_A2D9:
    .addr B0FC_A2E2             ; A2D9
    .byte $10,$01,$00,$00,$00,$00,$FF
B0FC_A2E2:
    LDA $067B                   ; A2E2
    BEQ B0FC_A324               ; A2E5
    LDA $5200                   ; A2E7
    LDA $057A                   ; A2EA
    STA $057E                   ; A2ED
    LDA $057F                   ; A2F0
    STA EVTYPosiL,X             ; A2F3
    LDA $0580                   ; A2F6
    STA EVTXPosiL,X             ; A2F9
    LDA #$F0                    ; A2FC
    STA $058C                   ; A2FE
    LDA #$0B                    ; A301
    STA $058D                   ; A303
    LDA $0581                   ; A306
    JSR QueueBoardCellBlock     ; A309
    LDA #$00                    ; A30C
    STA $0850,X                 ; A30E
    STA $0880,X                 ; A311
    LDA #$01                    ; A314
    STA EVTAction,X             ; A316
    LDA EVTConvert,X            ; A319
    AND #$8F                    ; A31C
    ORA #$80                    ; A31E
    STA EVTConvert,X            ; A320
    RTS                         ; A323
B0FC_A324:
    LDA $0592                   ; A324
    BEQ B0FC_A33E               ; A327
    JSR ListCellsAboveMatches   ; A329
    LDA #$00                    ; A32C
    STA $058E                   ; A32E
    LDA #$12                    ; A331
    STA $0CDF                   ; A333
    LDA #$01                    ; A336
    STA $05AE                   ; A338
    JSR DrawMatchFrame          ; A33B
B0FC_A33E:
    LDA $0593                   ; A33E
    BEQ B0FC_A356               ; A341
    INC $058E                   ; A343
    JSR DrawMatchFrame          ; A346
    LDA $058E                   ; A349
    CMP #$0A                    ; A34C
    BCC B0FC_A356               ; A34E
    JSR RefillMatchedCells      ; A350
    JSR RedrawMatchedCells      ; A353
B0FC_A356:
    RTS                         ; A356
B0FC_A357:
    .addr B0FC_A372             ; A357
    .byte $10,$01,$00,$00,$00,$00,$15,$16,$17,$18,$19,$1A,$21,$22,$23,$24
    .byte $25,$26,$2D,$2E,$2F,$30,$31,$32,$FF
B0FC_A372:
    LDA EVTYPosiL,X             ; A372
    CMP $0573                   ; A375
    BNE B0FC_A3AE               ; A378
    LDA EVTXPosiL,X             ; A37A
    CMP $0574                   ; A37D
    BNE B0FC_A3AE               ; A380
    LDA $058B                   ; A382
    BEQ B0FC_A38B               ; A385
    JSR EndSwapMove             ; A387
    RTS                         ; A38A
B0FC_A38B:
    LDA $5000                   ; A38B
    LDA $0636                   ; A38E
    CMP #$FF                    ; A391
    BNE B0FC_A3A2               ; A393
    LDA $0640                   ; A395
    CMP #$FF                    ; A398
    BNE B0FC_A3A2               ; A39A
    JSR UndoSwap                ; A39C
    JMP B0FC_A3AE               ; A39F
B0FC_A3A2:
    INC $05A5                   ; A3A2
    LDA #$01                    ; A3A5
    STA $0592                   ; A3A7
    JSR EndSwapMove             ; A3AA
    RTS                         ; A3AD
B0FC_A3AE:
    LDA $0589                   ; A3AE
    STA $058A                   ; A3B1
    JSR SetObjectSpeedFromDirection; A3B4
    LDA EVTConvert,X            ; A3B7
    ORA #$10                    ; A3BA
    STA EVTConvert,X            ; A3BC
    JSR CheckSwapArrived        ; A3BF
    LDA $05BE                   ; A3C2
    BNE B0FC_A3CC               ; A3C5
    LDA $0592                   ; A3C7
    BEQ B0FC_A3D2               ; A3CA
B0FC_A3CC:
    LDA #$12                    ; A3CC
    STA $057E                   ; A3CE
    RTS                         ; A3D1
B0FC_A3D2:
    LDA $05A7                   ; A3D2
    BNE B0FC_A3DE               ; A3D5
    LDA $057E                   ; A3D7
    STA $08F0,X                 ; A3DA
    RTS                         ; A3DD
B0FC_A3DE:
    LDA $05A7                   ; A3DE
    CMP #$01                    ; A3E1
    BNE B0FC_A3EF               ; A3E3
    LDA $057E                   ; A3E5
    CLC                         ; A3E8
    ADC #$06                    ; A3E9
    STA $08F0,X                 ; A3EB
    RTS                         ; A3EE
B0FC_A3EF:
    LDA $057E                   ; A3EF
    CLC                         ; A3F2
    ADC #$0C                    ; A3F3
    STA $08F0,X                 ; A3F5
    RTS                         ; A3F8
B0FC_A3F9:
    .addr B0FC_A3FB             ; A3F9
B0FC_A3FB:
    .addr B0FC_A3FD             ; A3FB
B0FC_A3FD:
    .addr B0FC_A3FF             ; A3FD
B0FC_A3FF:
    .addr B0FC_A408             ; A3FF
    .byte $10,$01,$00,$00,$00,$00,$02
B0FC_A408:
    LDA EVTSpeed,X              ; A408
    ORA #$80                    ; A40B
    STA EVTSpeed,X              ; A40D
    JSR StepWanderPosition      ; A410
    RTS                         ; A413
B0FC_A414:
    .addr B0FC_A416             ; A414
B0FC_A416:
    .addr B0FC_A418             ; A416
B0FC_A418:
    .addr B0FC_A41A             ; A418
B0FC_A41A:
    .addr B0FC_A423             ; A41A
    .byte $10,$01,$00,$00,$00,$00,$03
B0FC_A423:
    LDA PadPressed              ; A423
    AND #$04                    ; A425
    BEQ B0FC_A433               ; A427
    LDA $0590                   ; A429
    CMP #$02                    ; A42C
    BCS B0FC_A433               ; A42E
    INC $0590                   ; A430
B0FC_A433:
    LDA PadPressed              ; A433
    AND #$08                    ; A435
    BEQ B0FC_A441               ; A437
    LDA $0590                   ; A439
    BEQ B0FC_A441               ; A43C
    DEC $0590                   ; A43E
B0FC_A441:
    LDA EVTSpeed,X              ; A441
    ORA #$80                    ; A444
    STA EVTSpeed,X              ; A446
    LDA $0590                   ; A449
    ASL A                       ; A44C
    TAY                         ; A44D
    LDA B0FC_AC96,Y             ; A44E
    STA EVTDispX,X              ; A451
    LDA B0FC_AC97,Y             ; A454
    STA EVTDispY,X              ; A457
    RTS                         ; A45A
B0FC_A45B:
    .addr B0FC_A45D             ; A45B
B0FC_A45D:
    .addr B0FC_A45F             ; A45D
B0FC_A45F:
    .addr B0FC_A461             ; A45F
B0FC_A461:
    .addr B0FC_A47B             ; A461
    .byte $18,$02,$00,$00,$00,$00
B0FC_A469:
    .byte $33,$34
B0FC_A46B:
    .byte $44,$45
B0FC_A46D:
    .byte $37,$38,$36,$3C,$47,$4A,$3A,$3B,$3D,$3D,$43,$3D,$40,$3D
B0FC_A47B:
    LDA $05A7                   ; A47B
    BNE B0FC_A4AD               ; A47E
    LDA $05AE                   ; A480
    BNE B0FC_A490               ; A483
    LDA #<B0FC_A469             ; A485
    STA $0A00,X                 ; A487
    LDA #>B0FC_A469             ; A48A
    STA $0A10,X                 ; A48C
    RTS                         ; A48F
B0FC_A490:
    LDA $05AE                   ; A490
    CMP #$01                    ; A493
    BNE B0FC_A4A2               ; A495
    LDA #$6F                    ; A497
    STA $0A00,X                 ; A499
    LDA #$A4                    ; A49C
    STA $0A10,X                 ; A49E
    RTS                         ; A4A1
B0FC_A4A2:
    LDA #$75                    ; A4A2
    STA $0A00,X                 ; A4A4
    LDA #$A4                    ; A4A7
    STA $0A10,X                 ; A4A9
    RTS                         ; A4AC
B0FC_A4AD:
    LDA $05A7                   ; A4AD
    CMP #$01                    ; A4B0
    BNE B0FC_A4E1               ; A4B2
    LDA $05AE                   ; A4B4
    BNE B0FC_A4C4               ; A4B7
    LDA #<B0FC_A46B             ; A4B9
    STA $0A00,X                 ; A4BB
    LDA #>B0FC_A46B             ; A4BE
    STA $0A10,X                 ; A4C0
    RTS                         ; A4C3
B0FC_A4C4:
    LDA $05AE                   ; A4C4
    CMP #$01                    ; A4C7
    BNE B0FC_A4D6               ; A4C9
    LDA #$71                    ; A4CB
    STA $0A00,X                 ; A4CD
    LDA #$A4                    ; A4D0
    STA $0A10,X                 ; A4D2
    RTS                         ; A4D5
B0FC_A4D6:
    LDA #$77                    ; A4D6
    STA $0A00,X                 ; A4D8
    LDA #$A4                    ; A4DB
    STA $0A10,X                 ; A4DD
    RTS                         ; A4E0
B0FC_A4E1:
    LDA $05AE                   ; A4E1
    BNE B0FC_A4F1               ; A4E4
    LDA #<B0FC_A46D             ; A4E6
    STA $0A00,X                 ; A4E8
    LDA #>B0FC_A46D             ; A4EB
    STA $0A10,X                 ; A4ED
    RTS                         ; A4F0
B0FC_A4F1:
    LDA $05AE                   ; A4F1
    CMP #$01                    ; A4F4
    BNE B0FC_A503               ; A4F6
    LDA #$73                    ; A4F8
    STA $0A00,X                 ; A4FA
    LDA #$A4                    ; A4FD
; data region $1F84FF-$1F8502 (code): code that decoded code at $A4FD (bank 0FC) branches, falls or calls into; not decoded by disasm.py
    .byte $9D,$10,$0A,$60
B0FC_A503:
    LDA #$79                    ; A503
    STA $0A00,X                 ; A505
    LDA #$A4                    ; A508
    STA $0A10,X                 ; A50A
    RTS                         ; A50D
B0FC_A50E:
    .addr B0FC_A510             ; A50E
B0FC_A510:
    .addr B0FC_A512             ; A510
B0FC_A512:
    .addr B0FC_A514             ; A512
B0FC_A514:
    .addr B0FC_A51D             ; A514
    .byte $80,$01,$00,$00,$00,$00,$4B
B0FC_A51D:
    .byte $A5,$3F,$D0,$04,$20,$27,$EA,$60,$A9,$80,$9D,$90,$09,$A9,$88,$9D
    .byte $90,$08,$A9,$98,$9D,$A0,$08,$BD,$B0,$08,$C9,$FF,$F0,$04,$A9,$80
    .byte $85,$3F,$60
B0FC_A540:
    LDA #$00                    ; A540
    STA $05AD                   ; A542
    RTS                         ; A545
TrySwapCells:
; board cells $0572 and $0579: if they differ by 7 (vertical) or 1 (horizontal), sets the move directions $0589/$057C and SwapBoardCells, else $05AD = 0
    LDA #$00                    ; A546
    STA $058B                   ; A548
    LDA $0572                   ; A54B
    CMP $0579                   ; A54E
    BEQ B0FC_A540               ; A551
    BCC B0FC_A56A               ; A553
    LDA $0572                   ; A555
    SEC                         ; A558
    SBC $0579                   ; A559
    CMP #$07                    ; A55C
    BEQ B0FC_A57F               ; A55E
    CMP #$01                    ; A560
    BEQ B0FC_A58D               ; A562
    LDA #$00                    ; A564
    STA $05AD                   ; A566
    RTS                         ; A569
B0FC_A56A:
    LDA $0579                   ; A56A
    SEC                         ; A56D
    SBC $0572                   ; A56E
    CMP #$07                    ; A571
    BEQ B0FC_A59B               ; A573
    CMP #$01                    ; A575
    BEQ B0FC_A5A9               ; A577
    LDA #$00                    ; A579
    STA $05AD                   ; A57B
    RTS                         ; A57E
B0FC_A57F:
    LDA #$04                    ; A57F
    STA $0589                   ; A581
    LDA #$08                    ; A584
    STA $057C                   ; A586
    JSR SwapBoardCells          ; A589
    RTS                         ; A58C
B0FC_A58D:
    LDA #$01                    ; A58D
    STA $0589                   ; A58F
    LDA #$02                    ; A592
    STA $057C                   ; A594
    JSR SwapBoardCells          ; A597
    RTS                         ; A59A
B0FC_A59B:
    LDA #$08                    ; A59B
    STA $0589                   ; A59D
    LDA #$04                    ; A5A0
    STA $057C                   ; A5A2
    JSR SwapBoardCells          ; A5A5
    RTS                         ; A5A8
B0FC_A5A9:
    LDA #$02                    ; A5A9
    STA $0589                   ; A5AB
    LDA #$01                    ; A5AE
    STA $057C                   ; A5B0
    JSR SwapBoardCells          ; A5B3
    RTS                         ; A5B6
SwapBoardCells:
; $067A = $067B = 1; board $05BF[$0572] = $057A and $05BF[$0579] = $0571, then FindMatches
    LDA #$01                    ; A5B7
    STA $067A                   ; A5B9
    STA $067B                   ; A5BC
    LDA $0572                   ; A5BF
    TAY                         ; A5C2
    LDA $057A                   ; A5C3
    STA $05BF,Y                 ; A5C6
    LDA $0579                   ; A5C9
    TAY                         ; A5CC
    LDA $0571                   ; A5CD
    STA $05BF,Y                 ; A5D0
    JSR FindMatches             ; A5D3
    RTS                         ; A5D6
SetObjectSpeedFromDirection:
; direction bits $058A: bit 3 / bit 2 set the Y speed bytes $0910-$0930 negative / positive, bit 1 / bit 0 the X speed bytes $0940-$0960
    LDA $058A                   ; A5D7
    AND #$08                    ; A5DA
    BEQ B0FC_A5EC               ; A5DC
    LDA #$FF                    ; A5DE
    STA $0910,X                 ; A5E0
    STA $0930,X                 ; A5E3
    LDA #$FE                    ; A5E6
    STA $0920,X                 ; A5E8
    RTS                         ; A5EB
B0FC_A5EC:
    LDA $058A                   ; A5EC
    AND #$04                    ; A5EF
    BEQ B0FC_A601               ; A5F1
    LDA #$00                    ; A5F3
    STA $0910,X                 ; A5F5
    STA $0930,X                 ; A5F8
    LDA #$01                    ; A5FB
    STA $0920,X                 ; A5FD
    RTS                         ; A600
B0FC_A601:
    LDA $058A                   ; A601
    AND #$02                    ; A604
    BEQ B0FC_A616               ; A606
    LDA #$FF                    ; A608
    STA $0940,X                 ; A60A
    STA $0960,X                 ; A60D
    LDA #$FE                    ; A610
    STA $0950,X                 ; A612
    RTS                         ; A615
B0FC_A616:
    LDA $058A                   ; A616
    AND #$01                    ; A619
    BEQ B0FC_A62A               ; A61B
    LDA #$00                    ; A61D
    STA $0940,X                 ; A61F
    STA $0960,X                 ; A622
    LDA #$01                    ; A625
    STA $0950,X                 ; A627
B0FC_A62A:
    RTS                         ; A62A
B0FC_A62B:
    .byte $01
B0FC_A62C:
    .byte $D2,$01,$D8,$01,$DE,$01,$E4,$01,$EA,$01,$F0,$01,$F6,$02,$92,$02
    .byte $98,$02,$9E,$02,$A4,$02,$AA,$02,$B0,$02,$B6,$03,$52,$03,$58,$03
    .byte $5E,$03,$64,$03,$6A,$03,$70,$03,$76,$04,$12,$04,$18,$04,$1E,$04
    .byte $24,$04,$2A,$04,$30,$04,$36,$04,$D2,$04,$D8,$04,$DE,$04,$E4,$04
    .byte $EA,$04,$F0,$04,$F6,$05,$92,$05,$98,$05,$9E,$05,$A4,$05,$AA,$05
    .byte $B0,$05,$B6,$06,$52,$06,$58,$06,$5E,$06,$64,$06,$6A,$06,$70,$06
    .byte $76
StopObjectMotion:
; StopObjectY then StopObjectX for object X
    JSR StopObjectY             ; A68D
    JSR StopObjectX             ; A690
    RTS                         ; A693
QueueBoardCellBlock:
; A = board cell 0-48: PPU address from the table at $A62B, 2 x 2 tiles from screen offset $058C/$058D (QueueScreenBlockX2)
    ASL A                       ; A694
    TAY                         ; A695
    LDA B0FC_A62B,Y             ; A696
    STA $03                     ; A699
    LDA B0FC_A62C,Y             ; A69B
    STA $02                     ; A69E
    LDA $058C                   ; A6A0
    STA $04                     ; A6A3
    LDA $058D                   ; A6A5
    STA $05                     ; A6A8
    LDA #$02                    ; A6AA
    STA $06                     ; A6AC
    STA $07                     ; A6AE
    JSR QueueScreenBlockX2      ; A6B0
    RTS                         ; A6B3
B0FC_A6B4:
    JSR RecordRowMatch          ; A6B4
    JMP B0FC_A6D9               ; A6B7
FindRowMatches:
; scans the 7 x 7 board $05BF row by row for runs of three or more equal pieces; RecordRowMatch for each
    LDA $05BF,Y                 ; A6BA
    STA $0582                   ; A6BD
B0FC_A6C0:
    INY                         ; A6C0
    TYA                         ; A6C1
    SEC                         ; A6C2
    SBC $0585                   ; A6C3
    CMP #$07                    ; A6C6
    BCS B0FC_A6ED               ; A6C8
    LDA $05BF,Y                 ; A6CA
    CMP $0582                   ; A6CD
    BEQ B0FC_A6E7               ; A6D0
    LDA $0583                   ; A6D2
    CMP #$02                    ; A6D5
    BCS B0FC_A6B4               ; A6D7
B0FC_A6D9:
    LDA $05BF,Y                 ; A6D9
    STA $0582                   ; A6DC
    LDA #$00                    ; A6DF
    STA $0583                   ; A6E1
    JMP B0FC_A6C0               ; A6E4
B0FC_A6E7:
    INC $0583                   ; A6E7
    JMP B0FC_A6C0               ; A6EA
B0FC_A6ED:
    TYA                         ; A6ED
    STA $0585                   ; A6EE
    LDA $0583                   ; A6F1
    CMP #$02                    ; A6F4
    BCC B0FC_A6FB               ; A6F6
    JSR RecordRowMatch          ; A6F8
B0FC_A6FB:
    LDA #$00                    ; A6FB
    STA $0583                   ; A6FD
    LDA $0585                   ; A700
    CMP #$31                    ; A703
    BCC FindRowMatches          ; A705
    LDA #$00                    ; A707
    STA $0586                   ; A709
    LDA $0597                   ; A70C
    ASL A                       ; A70F
    TAX                         ; A710
    LDA #$FF                    ; A711
    STA $0636,X                 ; A713
    RTS                         ; A716
B0FC_A717:
    TYA                         ; A717
    CLC                         ; A718
    ADC #$07                    ; A719
    STA $0587                   ; A71B
    JMP B0FC_A725               ; A71E
B0FC_A721:
    TYA                         ; A721
    STA $0587                   ; A722
B0FC_A725:
    LDA $0598                   ; A725
    ASL A                       ; A728
    TAX                         ; A729
    LDA $0587                   ; A72A
    STA $0640,X                 ; A72D
    LDA $0584                   ; A730
    STA $0641,X                 ; A733
    LDA $05A3                   ; A736
    CLC                         ; A739
    ADC $0584                   ; A73A
    STA $05A3                   ; A73D
    INC $05A3                   ; A740
    INC $0598                   ; A743
    LDA #$00                    ; A746
    STA $0584                   ; A748
    JMP B0FC_A76E               ; A74B
FindColumnMatches:
; the same down the columns (cell + 7): each run's cell and length into the pairs at $0640/$0641, count $0598, $05A3 += length + 1; list ends with $FF
    LDA $0585                   ; A74E
    TAY                         ; A751
    LDA $05BF,Y                 ; A752
    STA $0588                   ; A755
B0FC_A758:
    INY                         ; A758
    INY                         ; A759
    INY                         ; A75A
    INY                         ; A75B
    INY                         ; A75C
    INY                         ; A75D
    INY                         ; A75E
    LDA $05BF,Y                 ; A75F
    CMP $0588                   ; A762
    BEQ B0FC_A780               ; A765
    LDA $0584                   ; A767
    CMP #$02                    ; A76A
    BCS B0FC_A721               ; A76C
B0FC_A76E:
    LDA $05BF,Y                 ; A76E
    STA $0588                   ; A771
    LDA #$00                    ; A774
    STA $0584                   ; A776
    CPY #$2A                    ; A779
    BCS B0FC_A78A               ; A77B
    JMP B0FC_A758               ; A77D
B0FC_A780:
    INC $0584                   ; A780
    CPY #$2A                    ; A783
    BCS B0FC_A78A               ; A785
    JMP B0FC_A758               ; A787
B0FC_A78A:
    LDA $0584                   ; A78A
    CMP #$02                    ; A78D
    BCS B0FC_A717               ; A78F
    INC $0585                   ; A791
    LDA #$00                    ; A794
    STA $0584                   ; A796
    CPY #$30                    ; A799
    BCC FindColumnMatches       ; A79B
    LDA #$00                    ; A79D
    STA $0587                   ; A79F
    LDA $0598                   ; A7A2
    ASL A                       ; A7A5
    TAX                         ; A7A6
    LDA #$FF                    ; A7A7
    STA $0640,X                 ; A7A9
    RTS                         ; A7AC
UndoSwap:
; exchanges $0573/$057F, $0574/$0580 and $057C/$0589 and puts the two pieces back ($0571 to cell $0572, $057A to cell $0581); $058B = 1
    LDA $0573                   ; A7AD
    STA $058A                   ; A7B0
    LDA $057F                   ; A7B3
    STA $0573                   ; A7B6
    LDA $058A                   ; A7B9
    STA $057F                   ; A7BC
    LDA $0574                   ; A7BF
    STA $058A                   ; A7C2
    LDA $0580                   ; A7C5
    STA $0574                   ; A7C8
    LDA $058A                   ; A7CB
    STA $0580                   ; A7CE
    LDA $057C                   ; A7D1
    STA $058A                   ; A7D4
    LDA $0589                   ; A7D7
    STA $057C                   ; A7DA
    LDA $058A                   ; A7DD
    STA $0589                   ; A7E0
    LDA $0572                   ; A7E3
    TAY                         ; A7E6
    LDA $0571                   ; A7E7
    STA $05BF,Y                 ; A7EA
    LDA $0581                   ; A7ED
    TAY                         ; A7F0
    LDA $057A                   ; A7F1
    STA $05BF,Y                 ; A7F4
    LDA #$01                    ; A7F7
    STA $058B                   ; A7F9
    RTS                         ; A7FC
ListCellsAboveMatches:
; from the row matches ($0636) the cells from each matched cell up to the top row into $05F0, from the column matches ($0640) into $067C; both lists end with $FF
    LDA $0597                   ; A7FD
    STA $0591                   ; A800
    LDY #$00                    ; A803
    LDA #$00                    ; A805
    STA $058F                   ; A807
    LDA $0636                   ; A80A
    CMP #$FF                    ; A80D
    BEQ B0FC_A880               ; A80F
B0FC_A811:
    LDA $058F                   ; A811
    ASL A                       ; A814
    TAX                         ; A815
    LDA $0596                   ; A816
    STA $064A,X                 ; A819
    LDA $0597                   ; A81C
    BEQ B0FC_A880               ; A81F
    DEC $0597                   ; A821
    LDA $058F                   ; A824
    ASL A                       ; A827
    TAX                         ; A828
    LDA $0636,X                 ; A829
    STA $0586                   ; A82C
    LDA $0637,X                 ; A82F
    STA $0583                   ; A832
    LDA #$01                    ; A835
    STA $0596                   ; A837
    INC $058F                   ; A83A
B0FC_A83D:
    DEC $0586                   ; A83D
    LDA $0586                   ; A840
    STA $058E                   ; A843
    STA $05F0,Y                 ; A846
    INY                         ; A849
B0FC_A84A:
    LDA $0586                   ; A84A
    CMP #$07                    ; A84D
    BCC B0FC_A867               ; A84F
    LDA $0586                   ; A851
    SEC                         ; A854
    SBC #$07                    ; A855
    STA $0586                   ; A857
    LDA $0586                   ; A85A
    STA $05F0,Y                 ; A85D
    INY                         ; A860
    INC $0596                   ; A861
    JMP B0FC_A84A               ; A864
B0FC_A867:
    LDA $0583                   ; A867
    BEQ B0FC_A87D               ; A86A
    DEC $0583                   ; A86C
    LDA #$01                    ; A86F
    STA $0596                   ; A871
    LDA $058E                   ; A874
    STA $0586                   ; A877
    JMP B0FC_A83D               ; A87A
B0FC_A87D:
    JMP B0FC_A811               ; A87D
B0FC_A880:
    LDA $0591                   ; A880
    STA $0597                   ; A883
    LDA #$FF                    ; A886
    STA $05F0,Y                 ; A888
    LDA $0598                   ; A88B
    STA $0591                   ; A88E
    LDY #$00                    ; A891
    LDA #$00                    ; A893
    STA $058F                   ; A895
    LDA $0640                   ; A898
    CMP #$FF                    ; A89B
    BEQ B0FC_A8DE               ; A89D
B0FC_A89F:
    LDA $058F                   ; A89F
    ASL A                       ; A8A2
    TAX                         ; A8A3
    TYA                         ; A8A4
    STA $0652,X                 ; A8A5
    LDA $0598                   ; A8A8
    BEQ B0FC_A8DE               ; A8AB
    DEC $0598                   ; A8AD
    LDA $058F                   ; A8B0
    ASL A                       ; A8B3
    TAX                         ; A8B4
    LDA $0640,X                 ; A8B5
    STA $0587                   ; A8B8
    LDA $0641,X                 ; A8BB
    STA $0584                   ; A8BE
    INC $058F                   ; A8C1
B0FC_A8C4:
    LDA $0587                   ; A8C4
    SEC                         ; A8C7
    SBC #$07                    ; A8C8
    STA $0587                   ; A8CA
    LDA $0587                   ; A8CD
    STA $067C,Y                 ; A8D0
    INY                         ; A8D3
    LDA $0587                   ; A8D4
    CMP #$07                    ; A8D7
    BCS B0FC_A8C4               ; A8D9
    JMP B0FC_A89F               ; A8DB
B0FC_A8DE:
    LDA #$FF                    ; A8DE
    STA $067C,Y                 ; A8E0
    LDA $0591                   ; A8E3
    STA $0598                   ; A8E6
    RTS                         ; A8E9
DrawMatchFrame:
; queues every matched cell of the two lists with the tile block of frame $058E (table $A9D6), WaitFrameRunObjects after each
    LDA $0597                   ; A8EA
    STA $0591                   ; A8ED
    LDA $0636                   ; A8F0
    CMP #$FF                    ; A8F3
    BEQ B0FC_A958               ; A8F5
    LDA #$00                    ; A8F7
    STA $058F                   ; A8F9
    LDY #$00                    ; A8FC
B0FC_A8FE:
    LDA $0597                   ; A8FE
    BEQ B0FC_A958               ; A901
    DEC $0597                   ; A903
    LDA $058F                   ; A906
    ASL A                       ; A909
    TAX                         ; A90A
    LDA $064C,X                 ; A90B
    STA $0596                   ; A90E
    LDA $0637,X                 ; A911
    STA $0583                   ; A914
    INC $058F                   ; A917
B0FC_A91A:
    LDA $05F0,Y                 ; A91A
    CMP #$FF                    ; A91D
    BEQ B0FC_A958               ; A91F
    TYA                         ; A921
    STA $0590                   ; A922
    LDA $058E                   ; A925
    ASL A                       ; A928
    TAY                         ; A929
    LDA B0FC_A9D6,Y             ; A92A
    STA $058C                   ; A92D
    LDA B0FC_A9D7,Y             ; A930
    STA $058D                   ; A933
    LDA $0590                   ; A936
    TAY                         ; A939
    LDA $05F0,Y                 ; A93A
    JSR QueueBoardCellBlock     ; A93D
    JSR WaitFrameRunObjects     ; A940
    LDA $0590                   ; A943
    TAY                         ; A946
    TYA                         ; A947
    CLC                         ; A948
    ADC $0596                   ; A949
    TAY                         ; A94C
    LDA $0583                   ; A94D
    BEQ B0FC_A8FE               ; A950
    DEC $0583                   ; A952
    JMP B0FC_A91A               ; A955
B0FC_A958:
    LDA $0591                   ; A958
    STA $0597                   ; A95B
    LDA $0598                   ; A95E
    STA $0591                   ; A961
    LDY #$00                    ; A964
    LDA $0640                   ; A966
    CMP #$FF                    ; A969
    BEQ B0FC_A9C5               ; A96B
    LDA #$00                    ; A96D
    STA $058F                   ; A96F
B0FC_A972:
    LDA $0598                   ; A972
    BEQ B0FC_A9C5               ; A975
    DEC $0598                   ; A977
    LDA $058F                   ; A97A
    ASL A                       ; A97D
    TAX                         ; A97E
    LDA $0641,X                 ; A97F
    STA $0584                   ; A982
    LDA $0652,X                 ; A985
    TAY                         ; A988
    INC $058F                   ; A989
B0FC_A98C:
    LDA $067C,Y                 ; A98C
    CMP #$FF                    ; A98F
    BEQ B0FC_A9C5               ; A991
    TYA                         ; A993
    STA $0590                   ; A994
    LDA $058E                   ; A997
    ASL A                       ; A99A
    TAY                         ; A99B
    LDA B0FC_A9D6,Y             ; A99C
    STA $058C                   ; A99F
    LDA B0FC_A9D7,Y             ; A9A2
    STA $058D                   ; A9A5
    LDA $0590                   ; A9A8
    TAY                         ; A9AB
    LDA $067C,Y                 ; A9AC
    JSR QueueBoardCellBlock     ; A9AF
    JSR WaitFrameRunObjects     ; A9B2
    LDA $0590                   ; A9B5
    TAY                         ; A9B8
    LDA $0584                   ; A9B9
    BEQ B0FC_A972               ; A9BC
    DEC $0584                   ; A9BE
    INY                         ; A9C1
    JMP B0FC_A98C               ; A9C2
B0FC_A9C5:
    LDA $0591                   ; A9C5
    STA $0598                   ; A9C8
    LDA #$00                    ; A9CB
    STA $0592                   ; A9CD
    LDA #$01                    ; A9D0
    STA $0593                   ; A9D2
    RTS                         ; A9D5
B0FC_A9D6:
    .byte $40
B0FC_A9D7:
    .byte $0C,$40,$0C,$40,$0C,$44,$0C,$44,$0C,$44,$0C,$48,$0C,$48,$0C,$48
    .byte $0C,$4C,$0C,$4C,$0C,$4C,$0C
DrawSwapTargetCell:
; board cell $0581: GetPieceTileOffset of its piece, then QueueBoardCellBlock
    LDA $0581                   ; A9EE
    TAY                         ; A9F1
    LDA $05BF,Y                 ; A9F2
    ASL A                       ; A9F5
    TAY                         ; A9F6
    JSR GetPieceTileOffset      ; A9F7
    LDA $0581                   ; A9FA
    JSR QueueBoardCellBlock     ; A9FD
    RTS                         ; AA00
RefillMatchedCells:
; MatchCountToPoints, AddPointsToTotal, AddPointsToDigits; then moves the pieces above each match down ($05BF) and fills the top with random pieces 0-5 (RandomNext)
    JSR MatchCountToPoints      ; AA01
    JSR AddPointsToTotal        ; AA04
    JSR AddPointsToDigits       ; AA07
    TXA                         ; AA0A
    STA $058E                   ; AA0B
    LDA $0640                   ; AA0E
    CMP #$FF                    ; AA11
    BEQ B0FC_AA76               ; AA13
    LDA #$00                    ; AA15
    STA $0595                   ; AA17
    LDY #$00                    ; AA1A
B0FC_AA1C:
    LDA $0598                   ; AA1C
    BEQ B0FC_AA71               ; AA1F
    JSR TakeColumnMatch         ; AA21
B0FC_AA24:
    LDA $067C,Y                 ; AA24
    STA $0590                   ; AA27
    CPX $0599                   ; AA2A
    BEQ B0FC_AA44               ; AA2D
    LDA $067C,X                 ; AA2F
    STA $058F                   ; AA32
    INY                         ; AA35
    INX                         ; AA36
    LDA $067C,Y                 ; AA37
    CMP #$FF                    ; AA3A
    BEQ B0FC_AA76               ; AA3C
    JSR CopyBoardCell           ; AA3E
    JMP B0FC_AA24               ; AA41
B0FC_AA44:
    JSR RandomNext              ; AA44
    LDA RandomSeed              ; AA47
    AND #$0F                    ; AA49
    CMP #$06                    ; AA4B
    BCS B0FC_AA44               ; AA4D
    TYA                         ; AA4F
    STA $0591                   ; AA50
    LDA $0590                   ; AA53
    TAY                         ; AA56
    LDA RandomSeed              ; AA57
    AND #$0F                    ; AA59
    STA $05BF,Y                 ; AA5B
    LDA $0591                   ; AA5E
    TAY                         ; AA61
    INY                         ; AA62
    CPY $0599                   ; AA63
    BEQ B0FC_AA1C               ; AA66
    LDA $067C,Y                 ; AA68
    STA $0590                   ; AA6B
    JMP B0FC_AA44               ; AA6E
B0FC_AA71:
    LDA $058E                   ; AA71
    TAX                         ; AA74
    RTS                         ; AA75
B0FC_AA76:
    LDA #$00                    ; AA76
    STA $0595                   ; AA78
    LDY #$00                    ; AA7B
    LDA $0636                   ; AA7D
    CMP #$FF                    ; AA80
    BEQ B0FC_AA71               ; AA82
B0FC_AA84:
    LDA $0595                   ; AA84
    ASL A                       ; AA87
    TAX                         ; AA88
    LDA $064C,X                 ; AA89
    STA $0596                   ; AA8C
    LDA $0597                   ; AA8F
    BEQ B0FC_AA71               ; AA92
    DEC $0597                   ; AA94
    JSR TakeRowMatch            ; AA97
B0FC_AA9A:
    LDA $05F0,Y                 ; AA9A
    CMP #$FF                    ; AA9D
    BEQ B0FC_AA71               ; AA9F
    STA $0590                   ; AAA1
    LDA $05F1,Y                 ; AAA4
    STA $058F                   ; AAA7
    LDA $0596                   ; AAAA
    BEQ B0FC_AAD1               ; AAAD
    TYA                         ; AAAF
    STA $0594                   ; AAB0
    LDA $0590                   ; AAB3
    TAY                         ; AAB6
    LDA $058F                   ; AAB7
    TAX                         ; AABA
    LDA $05BF,X                 ; AABB
    STA $05BF,Y                 ; AABE
    LDA $0594                   ; AAC1
    TAY                         ; AAC4
    INY                         ; AAC5
    DEC $0596                   ; AAC6
    LDA $0596                   ; AAC9
    BEQ B0FC_AAD5               ; AACC
    JMP B0FC_AA9A               ; AACE
B0FC_AAD1:
    LDA $0590                   ; AAD1
    TAX                         ; AAD4
B0FC_AAD5:
    JSR RandomNext              ; AAD5
    LDA RandomSeed              ; AAD8
    AND #$0F                    ; AADA
    CMP #$06                    ; AADC
    BCS B0FC_AAD5               ; AADE
    LDA RandomSeed              ; AAE0
    AND #$0F                    ; AAE2
    STA $05BF,X                 ; AAE4
    INY                         ; AAE7
    LDA $0591                   ; AAE8
    STA $0596                   ; AAEB
    LDA $0583                   ; AAEE
    BEQ B0FC_AAF9               ; AAF1
    DEC $0583                   ; AAF3
    JMP B0FC_AA9A               ; AAF6
B0FC_AAF9:
    JMP B0FC_AA84               ; AAF9
RedrawMatchedCells:
; ResetSwapState, redraws every cell of the two lists (DrawBoardCell) one per frame, DrawStatusDigits, FindMatches; no new match: ShortenTimeBar and clears $05AD/$05AE, else $0592 = 1
    JSR ResetSwapState          ; AAFC
    LDA $0640                   ; AAFF
    CMP #$FF                    ; AB02
    BEQ B0FC_AB1B               ; AB04
    LDY #$00                    ; AB06
B0FC_AB08:
    LDA $067C,Y                 ; AB08
    CMP #$FF                    ; AB0B
    BEQ B0FC_AB1B               ; AB0D
    STA $058E                   ; AB0F
    JSR DrawBoardCell           ; AB12
    JSR WaitFrameRunObjects     ; AB15
    JMP B0FC_AB08               ; AB18
B0FC_AB1B:
    LDA $0636                   ; AB1B
    CMP #$FF                    ; AB1E
    BEQ B0FC_AB37               ; AB20
    LDY #$00                    ; AB22
B0FC_AB24:
    LDA $05F0,Y                 ; AB24
    CMP #$FF                    ; AB27
    BEQ B0FC_AB37               ; AB29
    STA $058E                   ; AB2B
    JSR DrawBoardCell           ; AB2E
    JSR WaitFrameRunObjects     ; AB31
    JMP B0FC_AB24               ; AB34
B0FC_AB37:
    JSR DrawStatusDigits        ; AB37
    LDA #$00                    ; AB3A
    STA $0593                   ; AB3C
    JSR FindMatches             ; AB3F
    LDA $0640                   ; AB42
    CMP #$FF                    ; AB45
    BNE B0FC_AB5F               ; AB47
    LDA $0636                   ; AB49
    CMP #$FF                    ; AB4C
    BNE B0FC_AB5F               ; AB4E
    JSR ShortenTimeBar          ; AB50
    JSR ResetSwapState          ; AB53
    LDA #$00                    ; AB56
    STA $05AD                   ; AB58
    STA $05AE                   ; AB5B
    RTS                         ; AB5E
B0FC_AB5F:
    LDA #$01                    ; AB5F
    STA $0592                   ; AB61
    RTS                         ; AB64
DrawBoardCell:
; cell $058E: GetPieceTileOffset of its piece, QueueBoardCellBlock; returns Y + 1
    TYA                         ; AB65
    STA $058F                   ; AB66
    LDA $058E                   ; AB69
    TAY                         ; AB6C
    LDA $05BF,Y                 ; AB6D
    ASL A                       ; AB70
    TAY                         ; AB71
    JSR GetPieceTileOffset      ; AB72
    LDA $058E                   ; AB75
    JSR QueueBoardCellBlock     ; AB78
    LDA $058F                   ; AB7B
    TAY                         ; AB7E
    INY                         ; AB7F
    RTS                         ; AB80
FindMatches:
; clears the match lists ($0636 and $0640 = $FF, counts $0597/$0598, $05A3), then FindRowMatches and FindColumnMatches; keeps X
    TXA                         ; AB81
    STA $058E                   ; AB82
    LDA #$00                    ; AB85
    STA $0585                   ; AB87
    STA $0583                   ; AB8A
    STA $0586                   ; AB8D
    STA $0587                   ; AB90
    STA $0597                   ; AB93
    STA $05A3                   ; AB96
    LDA #$FF                    ; AB99
    STA $0636                   ; AB9B
    LDY #$00                    ; AB9E
    JSR FindRowMatches          ; ABA0
    LDA #$00                    ; ABA3
    STA $0585                   ; ABA5
    STA $0584                   ; ABA8
    STA $0598                   ; ABAB
    LDA #$FF                    ; ABAE
    STA $0640                   ; ABB0
    JSR FindColumnMatches       ; ABB3
    LDA $058E                   ; ABB6
    TAX                         ; ABB9
    RTS                         ; ABBA
ResetSwapState:
; clears $057F-$058B and $0596; $057D = $057E = 6
    LDA #$00                    ; ABBB
    STA $057F                   ; ABBD
    STA $0580                   ; ABC0
    STA $0581                   ; ABC3
    STA $0582                   ; ABC6
    STA $0583                   ; ABC9
    STA $0584                   ; ABCC
    STA $0585                   ; ABCF
    STA $0586                   ; ABD2
    STA $0587                   ; ABD5
    STA $0588                   ; ABD8
    STA $0589                   ; ABDB
    STA $058A                   ; ABDE
    STA $058B                   ; ABE1
    STA $0596                   ; ABE4
    LDA #$06                    ; ABE7
    STA $057D                   ; ABE9
    STA $057E                   ; ABEC
    RTS                         ; ABEF
TakeRowMatch:
; entry $0595 of the row match list $0636/$0637 into cell $0586 and length $0583; $0595 + 1, $0596 - 1
    LDA $0595                   ; ABF0
    ASL A                       ; ABF3
    TAX                         ; ABF4
    LDA $0636,X                 ; ABF5
    STA $0586                   ; ABF8
    LDA $0637,X                 ; ABFB
    STA $0583                   ; ABFE
    INC $0595                   ; AC01
    DEC $0596                   ; AC04
    LDA $0596                   ; AC07
    STA $0591                   ; AC0A
    RTS                         ; AC0D
RecordRowMatch:
; Y = cell: appends cell and run length $0583 to the list at $0636, $05A3 += length + 1, $0597 + 1
    TYA                         ; AC0E
    STA $0586                   ; AC0F
    LDA $0597                   ; AC12
    ASL A                       ; AC15
    TAX                         ; AC16
    LDA $0586                   ; AC17
    STA $0636,X                 ; AC1A
    LDA $0583                   ; AC1D
    STA $0637,X                 ; AC20
    LDA $05A3                   ; AC23
    CLC                         ; AC26
    ADC $0583                   ; AC27
    STA $05A3                   ; AC2A
    INC $05A3                   ; AC2D
    INC $0597                   ; AC30
    RTS                         ; AC33
TakeColumnMatch:
; $0598 - 1; entry $0595 of the column list $0640/$0641 into $0587/$0584 (+1), $0654 entry into $0599; X = Y + length
    DEC $0598                   ; AC34
    LDA $0595                   ; AC37
    ASL A                       ; AC3A
    TAX                         ; AC3B
    LDA $0640,X                 ; AC3C
    STA $0587                   ; AC3F
    LDA $0641,X                 ; AC42
    STA $0584                   ; AC45
    LDA $0654,X                 ; AC48
    STA $0599                   ; AC4B
    INC $0595                   ; AC4E
    INC $0584                   ; AC51
    TYA                         ; AC54
    CLC                         ; AC55
    ADC $0584                   ; AC56
    TAX                         ; AC59
    RTS                         ; AC5A
CopyBoardCell:
; board $05BF[$0590] = $05BF[$058F]; keeps X and Y
    TYA                         ; AC5B
    STA $0591                   ; AC5C
    TXA                         ; AC5F
    STA $0594                   ; AC60
    LDA $0590                   ; AC63
    TAY                         ; AC66
    LDA $058F                   ; AC67
    TAX                         ; AC6A
    LDA $05BF,X                 ; AC6B
    STA $05BF,Y                 ; AC6E
    LDA $0591                   ; AC71
    TAY                         ; AC74
    LDA $0594                   ; AC75
    TAX                         ; AC78
    RTS                         ; AC79
B0FC_AC7A:
    .byte $10
B0FC_AC7B:
    .byte $18,$58,$C8,$F0,$B8,$00,$98,$70,$18,$A8,$A8,$90,$B8,$80,$18,$08
    .byte $48,$18,$28,$10,$D8,$50,$98,$F0,$18,$A8,$A8
B0FC_AC96:
    .byte $44
B0FC_AC97:
    .byte $6C,$44,$92,$44,$BA
StepWanderPosition:
; every 16 calls moves $058E to the next of 14 positions (wrapping) and puts the table entry at $AC7A in EVTDispX/EVTDispY of object X
    INC $0595                   ; AC9C
    LDA $0595                   ; AC9F
    CMP #$10                    ; ACA2
    BCC B0FC_ACBA               ; ACA4
    LDA #$00                    ; ACA6
    STA $0595                   ; ACA8
    LDA $058E                   ; ACAB
    CMP #$0D                    ; ACAE
    BCC B0FC_ACB7               ; ACB0
    LDA #$FF                    ; ACB2
    STA $058E                   ; ACB4
B0FC_ACB7:
    INC $058E                   ; ACB7
B0FC_ACBA:
    LDA $058E                   ; ACBA
    ASL A                       ; ACBD
    TAY                         ; ACBE
    LDA B0FC_AC7A,Y             ; ACBF
    STA EVTDispX,X              ; ACC2
    LDA B0FC_AC7B,Y             ; ACC5
    STA EVTDispY,X              ; ACC8
    RTS                         ; ACCB
MatchCountToPoints:
; $05A3 (pieces matched): 3 -> 5, 4 -> 6, anything else -> $10
    LDA $05A3                   ; ACCC
    CMP #$03                    ; ACCF
    BNE B0FC_ACD9               ; ACD1
    LDA #$05                    ; ACD3
    STA $05A3                   ; ACD5
    RTS                         ; ACD8
B0FC_ACD9:
    LDA $05A3                   ; ACD9
    CMP #$04                    ; ACDC
    BNE B0FC_ACE6               ; ACDE
    LDA #$06                    ; ACE0
    STA $05A3                   ; ACE2
    RTS                         ; ACE5
B0FC_ACE6:
    LDA #$10                    ; ACE6
    STA $05A3                   ; ACE8
    RTS                         ; ACEB
AddPointsToTotal:
; 16-bit $05AF (high) / $05B0 (low) += $05A3
    LDA $05B0                   ; ACEC
    CLC                         ; ACEF
    ADC $05A3                   ; ACF0
    STA $05B0                   ; ACF3
    LDA $05AF                   ; ACF6
    ADC #$00                    ; ACF9
    STA $05AF                   ; ACFB
    RTS                         ; ACFE
AddPointsToDigits:
; adds $05A3 to the decimal digits $059F-$05A2 one unit at a time; stops at 9999
    LDA $05A3                   ; ACFF
    BEQ B0FC_AD46               ; AD02
    LDA $059F                   ; AD04
    CMP #$09                    ; AD07
    BNE B0FC_AD47               ; AD09
    LDA #$00                    ; AD0B
    STA $059F                   ; AD0D
    LDA $05A0                   ; AD10
    CMP #$09                    ; AD13
    BNE B0FC_AD50               ; AD15
    LDA #$00                    ; AD17
    STA $05A0                   ; AD19
    LDA $05A1                   ; AD1C
    CMP #$09                    ; AD1F
    BNE B0FC_AD59               ; AD21
    LDA #$00                    ; AD23
    STA $05A1                   ; AD25
    LDA $05A2                   ; AD28
    CMP #$09                    ; AD2B
    BEQ B0FC_AD38               ; AD2D
    INC $05A2                   ; AD2F
    DEC $05A3                   ; AD32
    JMP AddPointsToDigits       ; AD35
B0FC_AD38:
    LDA #$09                    ; AD38
    STA $05A2                   ; AD3A
    STA $05A1                   ; AD3D
    STA $05A0                   ; AD40
    STA $059F                   ; AD43
B0FC_AD46:
    RTS                         ; AD46
B0FC_AD47:
    INC $059F                   ; AD47
    DEC $05A3                   ; AD4A
    JMP AddPointsToDigits       ; AD4D
B0FC_AD50:
    INC $05A0                   ; AD50
    DEC $05A3                   ; AD53
    JMP AddPointsToDigits       ; AD56
B0FC_AD59:
    INC $05A1                   ; AD59
    DEC $05A3                   ; AD5C
    JMP AddPointsToDigits       ; AD5F
DrawStatusDigits:
; digits $05A2/$05A1/$05A0/$059F at PPU $0404-$040A, then $05A5 as two digits at PPU $058A/$058C
    LDA #$04                    ; AD62
    STA $02                     ; AD64
    LDA #$04                    ; AD66
    STA $03                     ; AD68
    LDA $05A2                   ; AD6A
    JSR QueueDigitTile          ; AD6D
    LDA #$06                    ; AD70
    STA $02                     ; AD72
    LDA #$04                    ; AD74
    STA $03                     ; AD76
    LDA $05A1                   ; AD78
    JSR QueueDigitTile          ; AD7B
    LDA #$08                    ; AD7E
    STA $02                     ; AD80
    LDA #$04                    ; AD82
    STA $03                     ; AD84
    LDA $05A0                   ; AD86
    JSR QueueDigitTile          ; AD89
    LDA #$0A                    ; AD8C
    STA $02                     ; AD8E
    LDA #$04                    ; AD90
    STA $03                     ; AD92
    LDA $059F                   ; AD94
    JSR QueueDigitTile          ; AD97
    LDA $05A5                   ; AD9A
    STA $05A8                   ; AD9D
    LDA #$00                    ; ADA0
    STA $05A9                   ; ADA2
    JSR SplitTensDigit          ; ADA5
    LDA #$8A                    ; ADA8
    STA $02                     ; ADAA
    LDA #$05                    ; ADAC
    STA $03                     ; ADAE
    LDA $05A9                   ; ADB0
    JSR QueueDigitTile          ; ADB3
    LDA #$8C                    ; ADB6
    STA $02                     ; ADB8
    LDA #$05                    ; ADBA
    STA $03                     ; ADBC
    LDA $05A8                   ; ADBE
    JSR QueueDigitTile          ; ADC1
    RTS                         ; ADC4
QueueDigitTile:
; digit A: tile from table $ADDD (1 x 1 block) queued to PPU ($02)
    ASL A                       ; ADC5
    TAY                         ; ADC6
    LDA B0FC_ADDD,Y             ; ADC7
    STA $05                     ; ADCA
    LDA B0FC_ADDE,Y             ; ADCC
    STA $04                     ; ADCF
    LDA #$01                    ; ADD1
    STA $06                     ; ADD3
    LDA #$01                    ; ADD5
    STA $07                     ; ADD7
    JSR QueueScreenBlockX2      ; ADD9
    RTS                         ; ADDC
B0FC_ADDD:
    .byte $0B
B0FC_ADDE:
    .byte $16,$0B,$18,$0B,$1A,$0B,$1C,$0B,$1E,$0B,$20,$0B,$22,$0B,$24,$0B
    .byte $26,$0B,$28
GetPieceTileOffset:
; Y = piece * 2: screen offset $058C/$058D from the table of piece set $05A7 (0 $B343, 1 $B34F, else $B35B)
    LDA $05A7                   ; ADF1
    BNE B0FC_AE03               ; ADF4
    LDA B0FC_B343,Y             ; ADF6
    STA $058C                   ; ADF9
    LDA B0FC_B344,Y             ; ADFC
    STA $058D                   ; ADFF
    RTS                         ; AE02
B0FC_AE03:
    LDA $05A7                   ; AE03
    CMP #$01                    ; AE06
    BNE B0FC_AE17               ; AE08
    LDA B0FC_B34F,Y             ; AE0A
    STA $058C                   ; AE0D
    LDA B0FC_B350,Y             ; AE10
    STA $058D                   ; AE13
    RTS                         ; AE16
B0FC_AE17:
    LDA B0FC_B35B,Y             ; AE17
    STA $058C                   ; AE1A
    LDA B0FC_B35C,Y             ; AE1D
    STA $058D                   ; AE20
    RTS                         ; AE23
SplitTensDigit:
; $05A8 into tens $05A9 and ones $05A8; the subtract path for values of 10 or more is not decoded; starts with an unused read of $5800
    LDA $5800                   ; AE24
    LDA $05A8                   ; AE27
    CMP #$0A                    ; AE2A
    BCC B0FC_AE3D               ; AE2C
    LDA $05A8                   ; AE2E
    SEC                         ; AE31
    SBC #$0A                    ; AE32
    STA $05A8                   ; AE34
    INC $05A9                   ; AE37
    JMP SplitTensDigit          ; AE3A
B0FC_AE3D:
    RTS                         ; AE3D
ShortenTimeBar:
; $059C (bar length) - 3, not below 0, and EraseTimeBarSegment at its end ($05AB/$05AC - 4, or $0158)
    LDA $059C                   ; AE3E
    CMP #$03                    ; AE41
    BCC B0FC_AE61               ; AE43
    LDA $059C                   ; AE45
    SEC                         ; AE48
    SBC #$03                    ; AE49
    STA $059C                   ; AE4B
    LDA $05AB                   ; AE4E
    SEC                         ; AE51
    SBC #$04                    ; AE52
    STA $02                     ; AE54
    LDA $05AC                   ; AE56
    SBC #$00                    ; AE59
    STA $03                     ; AE5B
    JSR EraseTimeBarSegment     ; AE5D
    RTS                         ; AE60
B0FC_AE61:
    LDA #$00                    ; AE61
    STA $059C                   ; AE63
    LDA #$58                    ; AE66
    STA $02                     ; AE68
    LDA #$01                    ; AE6A
    STA $03                     ; AE6C
    JSR EraseTimeBarSegment     ; AE6E
    RTS                         ; AE71
B0FC_AE72:
    RTS                         ; AE72
CheckSwapArrived:
; unless $058B: $05BE = 1 and $0589 = 0 once object X reaches $0573 (Y, bits 3/2 of $0589) or $0574 (X, bits 1/0); starts with an unused read of $5100
    LDA $5100                   ; AE73
    LDA #$00                    ; AE76
    STA $05BE                   ; AE78
    LDA $058B                   ; AE7B
    BNE B0FC_AE72               ; AE7E
    LDA $0589                   ; AE80
    AND #$08                    ; AE83
    BEQ B0FC_AE9D               ; AE85
    LDA EVTYPosiL,X             ; AE87
    CMP $0573                   ; AE8A
    BCC B0FC_AE92               ; AE8D
    BEQ B0FC_AE92               ; AE8F
    RTS                         ; AE91
B0FC_AE92:
    LDA #$00                    ; AE92
    STA $0589                   ; AE94
    LDA #$01                    ; AE97
    STA $05BE                   ; AE99
    RTS                         ; AE9C
B0FC_AE9D:
    LDA $0589                   ; AE9D
    AND #$04                    ; AEA0
    BEQ B0FC_AEAD               ; AEA2
    LDA EVTYPosiL,X             ; AEA4
    CMP $0573                   ; AEA7
    BCS B0FC_AE92               ; AEAA
    RTS                         ; AEAC
B0FC_AEAD:
    LDA $0589                   ; AEAD
    AND #$02                    ; AEB0
    BEQ B0FC_AEBF               ; AEB2
    LDA EVTXPosiL,X             ; AEB4
    CMP $0574                   ; AEB7
    BEQ B0FC_AE92               ; AEBA
    BCC B0FC_AE92               ; AEBC
    RTS                         ; AEBE
B0FC_AEBF:
    LDA $0589                   ; AEBF
    AND #$01                    ; AEC2
    BEQ B0FC_AE72               ; AEC4
    LDA EVTXPosiL,X             ; AEC6
    CMP $0574                   ; AEC9
    BEQ B0FC_AE92               ; AECC
    BCS B0FC_AE92               ; AECE
    RTS                         ; AED0
EndSwapMove:
; $0589 = $067B = 0, StopObjectMotion, DrawSwapTargetCell, object action 0
    LDA #$00                    ; AED1
    STA $0589                   ; AED3
    STA $067B                   ; AED6
    JSR StopObjectMotion        ; AED9
    JSR DrawSwapTargetCell      ; AEDC
    LDA #$00                    ; AEDF
    STA EVTAction,X             ; AEE1
    LDA EVTConvert,X            ; AEE4
    AND #$8F                    ; AEE7
    ORA #$80                    ; AEE9
    STA EVTConvert,X            ; AEEB
    RTS                         ; AEEE
DispatchGameState:
; called by StateMajor4 ($C367): JumpTableA on the low nibble of StateMajor to State40-State49
    LDA StateMajor              ; AEEF
    AND #$0F                    ; AEF1
    JSR JumpTableA              ; AEF3
    .word State40               ; AEF6
    .word State41               ; AEF8
    .word State42               ; AEFA
    .word State43               ; AEFC
    .word State44               ; AEFE
    .word State45               ; AF00
    .word State46               ; AF02
    .word State47               ; AF04
    .word State48               ; AF06
    .word State49               ; AF08
State40:
    LDA #$A8                    ; AF0A
    STA PPUCTRL_Shadow          ; AF0C
    LDA PPUMASK_Shadow          ; AF0E
    ORA #$1E                    ; AF10
    STA PPUMASK_Shadow          ; AF12
    LDA #$40                    ; AF14
    STA Reg2010_Shadow          ; AF16
    JSR InitRecordTable         ; AF18
    LDA #$41                    ; AF1B
    JSR SetStateMajor           ; AF1D
    RTS                         ; AF20
State41:
    JSR ClearAllObjects         ; AF21
    LDA #$00                    ; AF24
    STA $52                     ; AF26
    JSR LoadStage               ; AF28
    LDA #$00                    ; AF2B
    STA $0CDF                   ; AF2D
    JSR SpawnType4Object        ; AF30
    LDA #$44                    ; AF33
    JSR SetStateMajor           ; AF35
    RTS                         ; AF38
State42:
    LDA #$00                    ; AF39
    STA $55                     ; AF3B
    STA $58                     ; AF3D
    STA $59                     ; AF3F
    JSR DrawNextBoardCell       ; AF41
    LDA $0575                   ; AF44
    CMP #$02                    ; AF47
    BNE B0FC_AF5F               ; AF49
    JSR SpawnPlayer             ; AF4B
    JSR SpawnType1Object        ; AF4E
    JSR SpawnType2Object        ; AF51
    JSR SpawnType3Object        ; AF54
    JSR SpawnType6Object        ; AF57
    LDA #$43                    ; AF5A
    JSR SetStateMajor           ; AF5C
B0FC_AF5F:
    RTS                         ; AF5F
State43:
    LDA $05AD                   ; AF60
    CMP #$05                    ; AF63
    BNE B0FC_AF77               ; AF65
    INC $058E                   ; AF67
    LDA $058E                   ; AF6A
    CMP #$40                    ; AF6D
    BCC B0FC_AFAA               ; AF6F
    LDA #$41                    ; AF71
    JSR SetStateMajor           ; AF73
    RTS                         ; AF76
B0FC_AF77:
    JSR UpdateTimeBar           ; AF77
    JSR SetSwapSpritePalettes   ; AF7A
    LDA $5700                   ; AF7D
    LDA $05A9                   ; AF80
    CMP $05A6                   ; AF83
    BCC B0FC_AFAA               ; AF86
    LDA $05A4                   ; AF88
    CMP #$09                    ; AF8B
    BEQ B0FC_AF9D               ; AF8D
    INC $05A4                   ; AF8F
    LDA #$00                    ; AF92
    STA $05A5                   ; AF94
    STA $05A9                   ; AF97
    STA $05A8                   ; AF9A
B0FC_AF9D:
    LDA $05A6                   ; AF9D
    CMP #$09                    ; AFA0
    BEQ B0FC_AFA7               ; AFA2
    INC $05A6                   ; AFA4
B0FC_AFA7:
    JSR DrawLevelAndTarget      ; AFA7
B0FC_AFAA:
    RTS                         ; AFAA
State44:
    LDA PadPressed              ; AFAB
    AND #$80                    ; AFAD
    BEQ B0FC_AFD1               ; AFAF
    LDA #$12                    ; AFB1
    STA $0CDF                   ; AFB3
    LDA $0590                   ; AFB6
    BNE B0FC_AFC1               ; AFB9
    LDA #$45                    ; AFBB
    JSR SetStateMajor           ; AFBD
    RTS                         ; AFC0
B0FC_AFC1:
    LDA $0590                   ; AFC1
    CMP #$01                    ; AFC4
    BNE B0FC_AFCE               ; AFC6
    LDA #$48                    ; AFC8
    JSR SetStateMajor           ; AFCA
    RTS                         ; AFCD
B0FC_AFCE:
    JMP ReturnToMenu            ; AFCE
B0FC_AFD1:
    LDA PadPressed              ; AFD1
    AND #$01                    ; AFD3
    BEQ B0FC_AFE1               ; AFD5
    LDA $0590                   ; AFD7
    CMP #$02                    ; AFDA
    BCS B0FC_AFE1               ; AFDC
    INC $0590                   ; AFDE
B0FC_AFE1:
    LDA PadPressed              ; AFE1
    AND #$02                    ; AFE3
    BEQ B0FC_AFEF               ; AFE5
    LDA $0590                   ; AFE7
    BEQ B0FC_AFEF               ; AFEA
    DEC $0590                   ; AFEC
B0FC_AFEF:
    INC $0591                   ; AFEF
    LDA $0591                   ; AFF2
    CMP #$05                    ; AFF5
    BCC B0FC_B00D               ; AFF7
    LDA #$00                    ; AFF9
    STA $0591                   ; AFFB
    LDA $058F                   ; AFFE
    CMP #$07                    ; B001
    BCC B0FC_B00A               ; B003
    LDA #$FF                    ; B005
    STA $058F                   ; B007
B0FC_B00A:
    INC $058F                   ; B00A
B0FC_B00D:
    JSR AnimateTitleChoice      ; B00D
    RTS                         ; B010
State45:
    JSR ClearAllObjects         ; B011
    LDA #$02                    ; B014
    STA $52                     ; B016
    JSR LoadStage               ; B018
    JSR SpawnType5Object        ; B01B
    JSR ResetGameState          ; B01E
    LDA #$46                    ; B021
    JSR SetStateMajor           ; B023
    RTS                         ; B026
State46:
    LDA PadPressed              ; B027
    AND #$80                    ; B029
    BEQ B0FC_B037               ; B02B
    LDA #$12                    ; B02D
    STA $0CDF                   ; B02F
    LDA #$47                    ; B032
    JSR SetStateMajor           ; B034
B0FC_B037:
    RTS                         ; B037
State47:
    LDA #$01                    ; B038
    STA $52                     ; B03A
    JSR LoadStage               ; B03C
    JSR ClearAllObjects         ; B03F
    JSR LoadDefaultSequence     ; B042
    LDA $0590                   ; B045
    STA $05A7                   ; B048
    JSR ResetGameState          ; B04B
    LDA #$00                    ; B04E
    STA $05B0                   ; B050
    STA $05AF                   ; B053
    LDA #$42                    ; B056
    JSR SetStateMajor           ; B058
    RTS                         ; B05B
State48:
    LDA #$03                    ; B05C
    STA $52                     ; B05E
    JSR LoadStage               ; B060
    JSR ClearAllObjects         ; B063
    JSR DrawRecordTable         ; B066
    JSR DrawResultValue         ; B069
    LDA #$49                    ; B06C
    JSR SetStateMajor           ; B06E
    RTS                         ; B071
State49:
    LDA PadPressed              ; B072
    AND #$80                    ; B074
    BEQ B0FC_B07D               ; B076
    LDA #$41                    ; B078
    JSR SetStateMajor           ; B07A
B0FC_B07D:
    RTS                         ; B07D
SpawnPlayer:
; record type 0 at X $50, Y $40 with SpawnObjectSlot0
    LDA #$00                    ; B07E
    STA $0C02                   ; B080
    LDA #$00                    ; B083
    STA $0C03                   ; B085
    LDA #$00                    ; B088
    STA $0C04                   ; B08A
    LDA #$00                    ; B08D
    STA $0C05                   ; B08F
    LDA #$40                    ; B092
    STA $0C06                   ; B094
    LDA #$00                    ; B097
    STA $0C07                   ; B099
    LDA #$50                    ; B09C
    STA $0C08                   ; B09E
    LDA #$00                    ; B0A1
    STA $0C09                   ; B0A3
    LDA #$00                    ; B0A6
    STA $0C0A                   ; B0A8
    LDA #$00                    ; B0AB
    STA $0C0B                   ; B0AD
    LDA #$FF                    ; B0B0
    STA $0C0C                   ; B0B2
    LDA #$00                    ; B0B5
    STA $0C0D                   ; B0B7
    LDA #$18                    ; B0BA
    STA $0C0E                   ; B0BC
    LDA #$16                    ; B0BF
    STA $0C0F                   ; B0C1
    LDA #$0A                    ; B0C4
    STA $0C10                   ; B0C6
    LDA #$00                    ; B0C9
    STA $0C11                   ; B0CB
    LDA #$02                    ; B0CE
    STA $04                     ; B0D0
    LDA #$0C                    ; B0D2
    STA $05                     ; B0D4
    JSR SpawnObjectSlot0        ; B0D6
    RTS                         ; B0D9
SpawnType1Object:
; object record type 1 at $0C02 with SpawnObjectSlots1to13
    LDA #$01                    ; B0DA
    STA $0C02                   ; B0DC
    LDA #$00                    ; B0DF
    STA $0C03                   ; B0E1
    LDA #$00                    ; B0E4
    STA $0C04                   ; B0E6
    LDA #$00                    ; B0E9
    STA $0C05                   ; B0EB
    LDA #$00                    ; B0EE
    STA $0C06                   ; B0F0
    STA $0C07                   ; B0F3
    STA $0C08                   ; B0F6
    STA $0C09                   ; B0F9
    LDA #$00                    ; B0FC
    STA $0C0A                   ; B0FE
    LDA #$00                    ; B101
    STA $0C0B                   ; B103
    LDA #$FF                    ; B106
    STA $0C0C                   ; B108
    LDA #$00                    ; B10B
    STA $0C0D                   ; B10D
    LDA #$18                    ; B110
    STA $0C0E                   ; B112
    LDA #$16                    ; B115
    STA $0C0F                   ; B117
    LDA #$0A                    ; B11A
    STA $0C10                   ; B11C
    LDA #$00                    ; B11F
    STA $0C11                   ; B121
    LDA #$02                    ; B124
    STA $04                     ; B126
    LDA #$0C                    ; B128
    STA $05                     ; B12A
    JSR SpawnObjectSlots1to13   ; B12C
    RTS                         ; B12F
SpawnType2Object:
; object record type 2 with SpawnObjectSlots1to13
    LDA #$02                    ; B130
    STA $0C02                   ; B132
    LDA #$00                    ; B135
    STA $0C03                   ; B137
    LDA #$00                    ; B13A
    STA $0C04                   ; B13C
    LDA #$00                    ; B13F
    STA $0C05                   ; B141
    LDA #$00                    ; B144
    STA $0C06                   ; B146
    STA $0C08                   ; B149
    STA $0C07                   ; B14C
    STA $0C09                   ; B14F
    LDA #$00                    ; B152
    STA $0C0A                   ; B154
    LDA #$00                    ; B157
    STA $0C0B                   ; B159
    LDA #$FF                    ; B15C
    STA $0C0C                   ; B15E
    LDA #$00                    ; B161
    STA $0C0D                   ; B163
    LDA #$18                    ; B166
    STA $0C0E                   ; B168
    LDA #$16                    ; B16B
    STA $0C0F                   ; B16D
    LDA #$2A                    ; B170
    STA $0C10                   ; B172
    LDA #$00                    ; B175
    STA $0C11                   ; B177
    LDA #$02                    ; B17A
    STA $04                     ; B17C
    LDA #$0C                    ; B17E
    STA $05                     ; B180
    JSR SpawnObjectSlots1to13   ; B182
    RTS                         ; B185
SpawnType3Object:
; object record type 3 with SpawnObjectSlots1to13
    LDA #$03                    ; B186
    STA $0C02                   ; B188
    LDA #$00                    ; B18B
    STA $0C03                   ; B18D
    LDA #$00                    ; B190
    STA $0C04                   ; B192
    LDA #$00                    ; B195
    STA $0C05                   ; B197
    LDA #$00                    ; B19A
    STA $0C06                   ; B19C
    STA $0C08                   ; B19F
    STA $0C07                   ; B1A2
    STA $0C09                   ; B1A5
    LDA #$00                    ; B1A8
    STA $0C0A                   ; B1AA
    LDA #$00                    ; B1AD
    STA $0C0B                   ; B1AF
    LDA #$FF                    ; B1B2
    STA $0C0C                   ; B1B4
    LDA #$00                    ; B1B7
    STA $0C0D                   ; B1B9
    LDA #$18                    ; B1BC
    STA $0C0E                   ; B1BE
    LDA #$16                    ; B1C1
    STA $0C0F                   ; B1C3
    LDA #$2A                    ; B1C6
    STA $0C10                   ; B1C8
    LDA #$00                    ; B1CB
    STA $0C11                   ; B1CD
    LDA #$02                    ; B1D0
    STA $04                     ; B1D2
    LDA #$0C                    ; B1D4
    STA $05                     ; B1D6
    JSR SpawnObjectSlots1to13   ; B1D8
    RTS                         ; B1DB
SpawnType6Object:
; object record type 6 with SpawnObjectSlots1to13
    LDA #$06                    ; B1DC
    STA $0C02                   ; B1DE
    LDA #$00                    ; B1E1
    STA $0C03                   ; B1E3
    LDA #$00                    ; B1E6
    STA $0C04                   ; B1E8
    LDA #$00                    ; B1EB
    STA $0C05                   ; B1ED
    LDA #$50                    ; B1F0
    STA $0C06                   ; B1F2
    LDA #$20                    ; B1F5
    STA $0C08                   ; B1F7
    LDA #$00                    ; B1FA
    STA $0C07                   ; B1FC
    STA $0C09                   ; B1FF
    LDA #$00                    ; B202
    STA $0C0A                   ; B204
    LDA #$00                    ; B207
    STA $0C0B                   ; B209
    LDA #$FF                    ; B20C
    STA $0C0C                   ; B20E
    LDA #$00                    ; B211
    STA $0C0D                   ; B213
    LDA #$18                    ; B216
    STA $0C0E                   ; B218
    LDA #$16                    ; B21B
    STA $0C0F                   ; B21D
    LDA #$42                    ; B220
    STA $0C10                   ; B222
    LDA #$00                    ; B225
    STA $0C11                   ; B227
    LDA #$02                    ; B22A
    STA $04                     ; B22C
    LDA #$0C                    ; B22E
    STA $05                     ; B230
    JSR SpawnObjectSlots1to13   ; B232
    RTS                         ; B235
SpawnType4Object:
; object record type 4 with SpawnObjectSlots1to13 (State41, the title)
    LDA #$04                    ; B236
    STA $0C02                   ; B238
    LDA #$00                    ; B23B
    STA $0C03                   ; B23D
    STA $0C04                   ; B240
    STA $0C05                   ; B243
    STA $0C06                   ; B246
    STA $0C08                   ; B249
    STA $0C07                   ; B24C
    STA $0C09                   ; B24F
    LDA #$00                    ; B252
    STA $0C0A                   ; B254
    LDA #$00                    ; B257
    STA $0C0B                   ; B259
    LDA #$FF                    ; B25C
    STA $0C0C                   ; B25E
    LDA #$00                    ; B261
    STA $0C0D                   ; B263
    LDA #$18                    ; B266
    STA $0C0E                   ; B268
    LDA #$16                    ; B26B
    STA $0C0F                   ; B26D
    LDA #$0A                    ; B270
    STA $0C10                   ; B272
    LDA #$00                    ; B275
    STA $0C11                   ; B277
    LDA #$02                    ; B27A
    STA $04                     ; B27C
    LDA #$0C                    ; B27E
    STA $05                     ; B280
    JSR SpawnObjectSlots1to13   ; B282
    RTS                         ; B285
SpawnType5Object:
; object record type 5 at X $70, Y $48 with SpawnObjectSlots1to13 (State45, the piece selection)
    LDA #$05                    ; B286
    STA $0C02                   ; B288
    LDA #$00                    ; B28B
    STA $0C03                   ; B28D
    STA $0C04                   ; B290
    STA $0C05                   ; B293
    STA $0C07                   ; B296
    STA $0C09                   ; B299
    LDA #$48                    ; B29C
    STA $0C06                   ; B29E
    LDA #$70                    ; B2A1
    STA $0C08                   ; B2A3
    LDA #$00                    ; B2A6
    STA $0C0A                   ; B2A8
    LDA #$00                    ; B2AB
    STA $0C0B                   ; B2AD
    LDA #$FF                    ; B2B0
    STA $0C0C                   ; B2B2
    LDA #$00                    ; B2B5
    STA $0C0D                   ; B2B7
    LDA #$18                    ; B2BA
    STA $0C0E                   ; B2BC
    LDA #$16                    ; B2BF
    STA $0C0F                   ; B2C1
    LDA #$0A                    ; B2C4
    STA $0C10                   ; B2C6
    LDA #$00                    ; B2C9
    STA $0C11                   ; B2CB
    LDA #$02                    ; B2CE
    STA $04                     ; B2D0
    LDA #$0C                    ; B2D2
    STA $05                     ; B2D4
    JSR SpawnObjectSlots1to13   ; B2D6
    RTS                         ; B2D9
LoadDefaultSequence:
; copies 50 bytes from table $B628 to the list at $05BF (read in order by the State42 code at $B2F9)
    LDY #$00                    ; B2DA
B0FC_B2DC:
    LDA B0FC_B628,Y             ; B2DC
    STA $05BF,Y                 ; B2DF
    INY                         ; B2E2
    CPY #$32                    ; B2E3
    BCS B0FC_B2EA               ; B2E5
    JMP B0FC_B2DC               ; B2E7
B0FC_B2EA:
    RTS                         ; B2EA
B0FC_B2EB:
    LDA #$02                    ; B2EB
    STA $0575                   ; B2ED
    LDA #$01                    ; B2F0
    STA $05A4                   ; B2F2
    JSR DrawLevelAndTarget      ; B2F5
    RTS                         ; B2F8
DrawNextBoardCell:
; State42: piece of cell $0572 to $0571, next cell; GetCellAddressAndTiles and queues its 2 x 2 block, ends the frame; after cell 49 $0575 = 2, level $05A4 = 1, DrawLevelAndTarget
    LDA $0575                   ; B2F9
    BNE B0FC_B303               ; B2FC
    LDA #$01                    ; B2FE
    STA $0575                   ; B300
B0FC_B303:
    LDA $0572                   ; B303
    TAY                         ; B306
    LDA $05BF,Y                 ; B307
    STA $0571                   ; B30A
    INY                         ; B30D
    CPY #$32                    ; B30E
    BCS B0FC_B2EB               ; B310
    TYA                         ; B312
    STA $0572                   ; B313
    STA $0574                   ; B316
    LDA #$01                    ; B319
    STA $056F                   ; B31B
    LDA #$CC                    ; B31E
    STA $0570                   ; B320
    JSR GetCellAddressAndTiles  ; B323
    LDA $0570                   ; B326
    STA $02                     ; B329
    LDA $056F                   ; B32B
    STA $03                     ; B32E
    LDA #$02                    ; B330
    STA $06                     ; B332
    STA $07                     ; B334
    JSR QueueScreenBlockX2      ; B336
    LDA NMIFlag                 ; B339
    AND #$7F                    ; B33B
    STA NMIFlag                 ; B33D
    JSR WaitNMI                 ; B33F
    RTS                         ; B342
B0FC_B343:
    .byte $C0
B0FC_B344:
    .byte $0B,$C4,$0B,$C8,$0B,$CC,$0B,$D0,$0B,$D4,$0B
B0FC_B34F:
    .byte $D8
B0FC_B350:
    .byte $0B,$DC,$0B,$E0,$0B,$E4,$0B,$E8,$0B,$EC,$0B
B0FC_B35B:
    .byte $56
B0FC_B35C:
    .byte $0B,$5A,$0B,$5E,$0B,$62,$0B,$66,$0B,$6A,$0B
GetCellAddressAndTiles:
; cell $0574 -> PPU address $056F/$0570 (rows $C0 apart, columns 6), $0573 = row; tile offset of piece $0571 for set $05A7 into $04/$05
    LDA $0574                   ; B367
    CMP #$08                    ; B36A
    BCC B0FC_B38E               ; B36C
    LDA $0574                   ; B36E
    SEC                         ; B371
    SBC #$07                    ; B372
    STA $0574                   ; B374
    INC $0573                   ; B377
    LDA $0570                   ; B37A
    CLC                         ; B37D
    ADC #$C0                    ; B37E
    STA $0570                   ; B380
    LDA $056F                   ; B383
    ADC #$00                    ; B386
    STA $056F                   ; B388
    JMP GetCellAddressAndTiles  ; B38B
B0FC_B38E:
    LDA $0570                   ; B38E
    CLC                         ; B391
    ADC #$06                    ; B392
    STA $0570                   ; B394
    LDA $056F                   ; B397
    ADC #$00                    ; B39A
    STA $056F                   ; B39C
    DEC $0574                   ; B39F
    BNE B0FC_B38E               ; B3A2
    LDA $0571                   ; B3A4
    ASL A                       ; B3A7
    TAY                         ; B3A8
    LDA $05A7                   ; B3A9
    BNE B0FC_B3B9               ; B3AC
    LDA B0FC_B343,Y             ; B3AE
    STA $04                     ; B3B1
    LDA B0FC_B344,Y             ; B3B3
    STA $05                     ; B3B6
    RTS                         ; B3B8
B0FC_B3B9:
    LDA $05A7                   ; B3B9
    CMP #$01                    ; B3BC
    BNE B0FC_B3CB               ; B3BE
    LDA B0FC_B34F,Y             ; B3C0
    STA $04                     ; B3C3
    LDA B0FC_B350,Y             ; B3C5
    STA $05                     ; B3C8
    RTS                         ; B3CA
B0FC_B3CB:
    LDA B0FC_B35B,Y             ; B3CB
    STA $04                     ; B3CE
    LDA B0FC_B35C,Y             ; B3D0
    STA $05                     ; B3D3
    RTS                         ; B3D5
ResetGameState:
; clears about 30 game variables ($0572-$05A5, $067A/$067B); $057D = $057E = 6, $05A6 = 3
    LDA #$00                    ; B3D6
    STA $05A5                   ; B3D8
    STA $0572                   ; B3DB
    STA $0574                   ; B3DE
    STA $0573                   ; B3E1
    STA $0578                   ; B3E4
    STA $0575                   ; B3E7
    STA $05AD                   ; B3EA
    STA $05AE                   ; B3ED
    STA $0576                   ; B3F0
    STA $0577                   ; B3F3
    STA $057C                   ; B3F6
    STA $0589                   ; B3F9
    STA $058E                   ; B3FC
    STA $058F                   ; B3FF
    STA $0590                   ; B402
    STA $0591                   ; B405
    STA $0594                   ; B408
    STA $0592                   ; B40B
    STA $0593                   ; B40E
    STA $059A                   ; B411
    STA $059C                   ; B414
    STA $059E                   ; B417
    STA $059F                   ; B41A
    STA $05A0                   ; B41D
    STA $05A1                   ; B420
    STA $05A2                   ; B423
    STA $05A3                   ; B426
    STA $067A                   ; B429
    STA $067B                   ; B42C
    LDA #$06                    ; B42F
    STA $057D                   ; B431
    STA $057E                   ; B434
    LDA #$03                    ; B437
    STA $05A6                   ; B439
    RTS                         ; B43C
SetSwapSpritePalettes:
; sprite palette 0 ($0411-$0413) from piece $057D and palette 1 ($0415-$0417) from piece $057E, table by set $05A7 ($B65A, $B676, $B68E)
    LDA $05A7                   ; B43D
    BNE B0FC_B473               ; B440
    LDA $057D                   ; B442
    ASL A                       ; B445
    ASL A                       ; B446
    TAY                         ; B447
    LDA B0FC_B65A,Y             ; B448
    STA $0411                   ; B44B
    LDA B0FC_B65B,Y             ; B44E
    STA $0412                   ; B451
    LDA B0FC_B65C,Y             ; B454
    STA $0413                   ; B457
    LDA $057E                   ; B45A
    ASL A                       ; B45D
    ASL A                       ; B45E
    TAY                         ; B45F
    LDA B0FC_B65A,Y             ; B460
    STA $0415                   ; B463
    LDA B0FC_B65B,Y             ; B466
    STA $0416                   ; B469
    LDA B0FC_B65C,Y             ; B46C
    STA $0417                   ; B46F
    RTS                         ; B472
B0FC_B473:
    LDA $05A7                   ; B473
    CMP #$01                    ; B476
    BNE B0FC_B4AB               ; B478
    LDA $057D                   ; B47A
    ASL A                       ; B47D
    ASL A                       ; B47E
    TAY                         ; B47F
    LDA B0FC_B676,Y             ; B480
    STA $0411                   ; B483
    LDA B0FC_B677,Y             ; B486
    STA $0412                   ; B489
    LDA B0FC_B678,Y             ; B48C
    STA $0413                   ; B48F
    LDA $057E                   ; B492
    ASL A                       ; B495
    ASL A                       ; B496
    TAY                         ; B497
    LDA B0FC_B676,Y             ; B498
    STA $0415                   ; B49B
    LDA B0FC_B677,Y             ; B49E
    STA $0416                   ; B4A1
    LDA B0FC_B678,Y             ; B4A4
    STA $0417                   ; B4A7
    RTS                         ; B4AA
B0FC_B4AB:
    LDA $057D                   ; B4AB
    ASL A                       ; B4AE
    ASL A                       ; B4AF
    TAY                         ; B4B0
    LDA B0FC_B68E,Y             ; B4B1
    STA $0411                   ; B4B4
    LDA B0FC_B68F,Y             ; B4B7
    STA $0412                   ; B4BA
    LDA B0FC_B690,Y             ; B4BD
    STA $0413                   ; B4C0
    LDA $057E                   ; B4C3
    ASL A                       ; B4C6
    ASL A                       ; B4C7
    TAY                         ; B4C8
    LDA B0FC_B68E,Y             ; B4C9
    STA $0415                   ; B4CC
    LDA B0FC_B68F,Y             ; B4CF
    STA $0416                   ; B4D2
    LDA B0FC_B690,Y             ; B4D5
    STA $0417                   ; B4D8
    RTS                         ; B4DB
B0FC_B4DC:
    JSR ShowGameOver            ; B4DC
    JSR EnterScoreInRecordTable ; B4DF
    RTS                         ; B4E2
UpdateTimeBar:
; every 9 frames steps the bar end through 8 tiles ($B6A5) at PPU $0158 + 2 * $059C; after each cycle the bar grows ($059C); at 16 LoseChance, after the third ShowGameOver and EnterScoreInRecordTable
    INC $059B                   ; B4E3
    LDA $059B                   ; B4E6
    CMP #$09                    ; B4E9
    BCC B0FC_B55E               ; B4EB
    LDA #$00                    ; B4ED
    STA $059B                   ; B4EF
    LDA $059A                   ; B4F2
    CMP #$07                    ; B4F5
    BCC B0FC_B517               ; B4F7
    LDA #$FF                    ; B4F9
    STA $059A                   ; B4FB
    LDA $059C                   ; B4FE
    CMP #$10                    ; B501
    BCC B0FC_B514               ; B503
    LDA $059E                   ; B505
    CMP #$03                    ; B508
    BCS B0FC_B4DC               ; B50A
    JSR LoseChance              ; B50C
    LDA #$FF                    ; B50F
    STA $059C                   ; B511
B0FC_B514:
    INC $059C                   ; B514
B0FC_B517:
    INC $059A                   ; B517
    LDA $059A                   ; B51A
    ASL A                       ; B51D
    TAY                         ; B51E
    LDA B0FC_B6A5,Y             ; B51F
    STA $05                     ; B522
    LDA B0FC_B6A6,Y             ; B524
    STA $04                     ; B527
    LDA #$58                    ; B529
    STA $02                     ; B52B
    LDA #$01                    ; B52D
    STA $03                     ; B52F
    LDA $059C                   ; B531
    STA $059D                   ; B534
B0FC_B537:
    LDA $059D                   ; B537
    BEQ B0FC_B555               ; B53A
    LDA $02                     ; B53C
    CLC                         ; B53E
    ADC #$02                    ; B53F
    STA $02                     ; B541
    STA $05AB                   ; B543
    LDA $03                     ; B546
    ADC #$00                    ; B548
    STA $03                     ; B54A
    STA $05AC                   ; B54C
    DEC $059D                   ; B54F
    JMP B0FC_B537               ; B552
B0FC_B555:
    LDA #$01                    ; B555
    STA $06                     ; B557
    STA $07                     ; B559
    JSR QueueScreenBlockX2      ; B55B
B0FC_B55E:
    RTS                         ; B55E
LoseChance:
; queues the 20 x 1 tile row for chances lost $059E (table $B6B7) at PPU $0152, $059E + 1
    LDA $059E                   ; B55F
    ASL A                       ; B562
    TAY                         ; B563
    LDA B0FC_B6B7,Y             ; B564
    STA $05                     ; B567
    LDA B0FC_B6B8,Y             ; B569
    STA $04                     ; B56C
    LDA #$52                    ; B56E
    STA $02                     ; B570
    LDA #$01                    ; B572
    STA $03                     ; B574
    LDA #$14                    ; B576
    STA $06                     ; B578
    LDA #$01                    ; B57A
    STA $07                     ; B57C
    JSR QueueScreenBlockX2      ; B57E
    INC $059E                   ; B581
    RTS                         ; B584
AnimateTitleChoice:
; title: choice $0590 0 AnimatePlayButton, 1 AnimateScoreButton, else the EXIT button frame $058F at PPU $04AC/$04B4
    LDA $0590                   ; B585
    BNE B0FC_B58E               ; B588
    JSR AnimatePlayButton       ; B58A
    RTS                         ; B58D
B0FC_B58E:
    LDA $0590                   ; B58E
    CMP #$01                    ; B591
    BNE B0FC_B599               ; B593
    JSR AnimateScoreButton      ; B595
    RTS                         ; B598
B0FC_B599:
    LDA $058F                   ; B599
    ASL A                       ; B59C
    TAY                         ; B59D
    LDA B0FC_B6FF,Y             ; B59E
    STA $05                     ; B5A1
    LDA B0FC_B700,Y             ; B5A3
    STA $04                     ; B5A6
    LDA #$04                    ; B5A8
    STA $03                     ; B5AA
    LDA #$AC                    ; B5AC
    STA $02                     ; B5AE
    LDA #$04                    ; B5B0
    STA $06                     ; B5B2
    LDA #$06                    ; B5B4
    STA $07                     ; B5B6
    JSR QueueScreenBlockX2      ; B5B8
    LDA $058F                   ; B5BB
    ASL A                       ; B5BE
    TAY                         ; B5BF
    LDA B0FC_B6FF,Y             ; B5C0
    STA $05                     ; B5C3
    LDA B0FC_B700,Y             ; B5C5
    STA $04                     ; B5C8
    LDA #$04                    ; B5CA
    STA $03                     ; B5CC
    LDA #$AC                    ; B5CE
    STA $02                     ; B5D0
    LDA #$04                    ; B5D2
    STA $06                     ; B5D4
    LDA #$06                    ; B5D6
    STA $07                     ; B5D8
    JSR QueueScreenBlockX2_2    ; B5DA
    JSR WaitFrameRunObjects     ; B5DD
    LDA $058F                   ; B5E0
    ASL A                       ; B5E3
    TAY                         ; B5E4
    LDA B0FC_B70F,Y             ; B5E5
    STA $05                     ; B5E8
    LDA B0FC_B710,Y             ; B5EA
    STA $04                     ; B5ED
    LDA #$04                    ; B5EF
    STA $03                     ; B5F1
    LDA #$B4                    ; B5F3
    STA $02                     ; B5F5
    LDA #$04                    ; B5F7
    STA $06                     ; B5F9
    LDA #$06                    ; B5FB
    STA $07                     ; B5FD
    JSR QueueScreenBlockX2      ; B5FF
    LDA $058F                   ; B602
    ASL A                       ; B605
    TAY                         ; B606
    LDA B0FC_B70F,Y             ; B607
    STA $05                     ; B60A
    LDA B0FC_B710,Y             ; B60C
    STA $04                     ; B60F
    LDA #$04                    ; B611
    STA $03                     ; B613
    LDA #$B4                    ; B615
    STA $02                     ; B617
    LDA #$04                    ; B619
    STA $06                     ; B61B
    LDA #$06                    ; B61D
    STA $07                     ; B61F
    JSR QueueScreenBlockX2_2    ; B621
    JSR WaitFrameRunObjects     ; B624
    RTS                         ; B627
B0FC_B628:
    .byte $05,$01,$01,$04,$04,$02,$00,$02,$02,$03,$01,$05,$02,$05,$03,$03
    .byte $02,$02,$03,$05,$00,$04,$00,$05,$03,$01,$03,$05,$05,$05,$00,$04
    .byte $02,$04,$01,$00,$02,$05,$04,$03,$01,$03,$02,$04,$02,$01,$00,$05
    .byte $03,$3C
B0FC_B65A:
    .byte $0E
B0FC_B65B:
    .byte $3B
B0FC_B65C:
    .byte $20,$3C,$0E,$16,$20,$3C,$0E,$27,$20,$3C,$0E,$28,$20,$3C,$0E,$12
    .byte $20,$3C,$0E,$2A,$20,$3C,$0E,$3B,$20,$3C
B0FC_B676:
    .byte $0E
B0FC_B677:
    .byte $16
B0FC_B678:
    .byte $37,$3C,$0E,$16,$2A,$3C,$0E,$27,$37,$3C,$0E,$28,$20,$3C,$0E,$28
    .byte $20,$3C,$0E,$35,$2A,$3C
B0FC_B68E:
    .byte $0E
B0FC_B68F:
    .byte $27
B0FC_B690:
    .byte $37,$3C,$0E,$35,$37,$3C,$0E,$24,$37,$3C,$0E,$16,$37,$3C,$0E,$28
    .byte $38,$3C,$0E,$35,$24
B0FC_B6A5:
    .byte $0A
B0FC_B6A6:
    .byte $D6,$0A,$D8,$0A,$DA,$0A,$DC,$0A,$DE,$0A,$E0,$0A,$E2,$0A,$E4,$0A
    .byte $E6
B0FC_B6B7:
    .byte $0A
B0FC_B6B8:
    .byte $16,$0A,$56,$0A,$96,$0A,$D6
B0FC_B6BF:
    .byte $08
B0FC_B6C0:
    .byte $00,$08,$10,$08,$20,$08,$30,$09,$80,$08,$30,$08,$20,$08,$10
B0FC_B6CF:
    .byte $08
B0FC_B6D0:
    .byte $08,$08,$18,$08,$28,$08,$38,$09,$88,$08,$38,$08,$28,$08,$18
B0FC_B6DF:
    .byte $09
B0FC_B6E0:
    .byte $90,$09,$A0,$09,$B0,$0B,$00,$0B,$10,$0B,$00,$09,$B0,$09,$A0
B0FC_B6EF:
    .byte $09
B0FC_B6F0:
    .byte $98,$09,$A8,$09,$B8,$0B,$08,$0B,$18,$0B,$08,$09,$B8,$09,$A8
B0FC_B6FF:
    .byte $0B
B0FC_B700:
    .byte $20,$0B,$30,$0C,$80,$0C,$90,$0C,$A0,$0C,$90,$0C,$80,$0B,$30
B0FC_B70F:
    .byte $0B
B0FC_B710:
    .byte $28,$0B,$38,$0C,$88,$0C,$98,$0C,$A8,$0C,$98,$0C,$88,$0B,$38
WaitFrameRunObjects:
; keeps X and Y; with NMIFlag bit 7 set runs ClrACTFun, AllEVTCVTFun, AllEVTPosiFun, AllEVTActFunBanked and DrawObjects, then WaitNMI
    TXA                         ; B71F
    PHA                         ; B720
    TYA                         ; B721
    PHA                         ; B722
    LDA NMIFlag                 ; B723
    ORA #$80                    ; B725
    STA NMIFlag                 ; B727
    JSR ClrACTFun               ; B729
    JSR AllEVTCVTFun            ; B72C
    JSR AllEVTPosiFun           ; B72F
    JSR AllEVTActFunBanked      ; B732
    JSR DrawObjects             ; B735
    LDA NMIFlag                 ; B738
    AND #$7F                    ; B73A
    STA NMIFlag                 ; B73C
    JSR WaitNMI                 ; B73E
    LDA NMIFlag                 ; B741
    ORA #$80                    ; B743
    STA NMIFlag                 ; B745
    JSR ClrACTFun               ; B747
    PLA                         ; B74A
    TAY                         ; B74B
    PLA                         ; B74C
    TAX                         ; B74D
    RTS                         ; B74E
AnimatePlayButton:
; frame $058F of the PLAY button: two 4 x 6 blocks (tables $B6BF, $B6CF) at PPU $0504/$050C, on both nametables
    LDA $058F                   ; B74F
    ASL A                       ; B752
    TAY                         ; B753
    LDA B0FC_B6BF,Y             ; B754
    STA $05                     ; B757
    LDA B0FC_B6C0,Y             ; B759
    STA $04                     ; B75C
    LDA #$05                    ; B75E
    STA $03                     ; B760
    LDA #$04                    ; B762
    STA $02                     ; B764
    LDA #$04                    ; B766
    STA $06                     ; B768
    LDA #$06                    ; B76A
    STA $07                     ; B76C
    JSR QueueScreenBlockX2      ; B76E
    LDA $058F                   ; B771
    ASL A                       ; B774
    TAY                         ; B775
    LDA B0FC_B6BF,Y             ; B776
    STA $05                     ; B779
    LDA B0FC_B6C0,Y             ; B77B
    STA $04                     ; B77E
    LDA #$05                    ; B780
    STA $03                     ; B782
    LDA #$04                    ; B784
    STA $02                     ; B786
    LDA #$04                    ; B788
    STA $06                     ; B78A
    LDA #$06                    ; B78C
    STA $07                     ; B78E
    JSR QueueScreenBlockX2_2    ; B790
    JSR WaitFrameRunObjects     ; B793
    LDA $058F                   ; B796
    ASL A                       ; B799
    TAY                         ; B79A
    LDA B0FC_B6CF,Y             ; B79B
    STA $05                     ; B79E
    LDA B0FC_B6D0,Y             ; B7A0
    STA $04                     ; B7A3
    LDA #$05                    ; B7A5
    STA $03                     ; B7A7
    LDA #$0C                    ; B7A9
    STA $02                     ; B7AB
    LDA #$04                    ; B7AD
    STA $06                     ; B7AF
    LDA #$06                    ; B7B1
    STA $07                     ; B7B3
    JSR QueueScreenBlockX2      ; B7B5
    LDA $058F                   ; B7B8
    ASL A                       ; B7BB
    TAY                         ; B7BC
    LDA B0FC_B6CF,Y             ; B7BD
    STA $05                     ; B7C0
    LDA B0FC_B6D0,Y             ; B7C2
    STA $04                     ; B7C5
    LDA #$05                    ; B7C7
    STA $03                     ; B7C9
    LDA #$0C                    ; B7CB
    STA $02                     ; B7CD
    LDA #$04                    ; B7CF
    STA $06                     ; B7D1
    LDA #$06                    ; B7D3
    STA $07                     ; B7D5
    JSR QueueScreenBlockX2_2    ; B7D7
    JSR WaitFrameRunObjects     ; B7DA
    RTS                         ; B7DD
AnimateScoreButton:
; frame $058F of the SCORE button: two 4 x 6 blocks (tables $B6DF, $B6EF) at PPU $0418/$0420, on both nametables
    LDA $058F                   ; B7DE
    ASL A                       ; B7E1
    TAY                         ; B7E2
    LDA B0FC_B6DF,Y             ; B7E3
    STA $05                     ; B7E6
    LDA B0FC_B6E0,Y             ; B7E8
    STA $04                     ; B7EB
    LDA #$04                    ; B7ED
    STA $03                     ; B7EF
    LDA #$18                    ; B7F1
    STA $02                     ; B7F3
    LDA #$04                    ; B7F5
    STA $06                     ; B7F7
    LDA #$06                    ; B7F9
    STA $07                     ; B7FB
    JSR QueueScreenBlockX2      ; B7FD
    LDA $058F                   ; B800
    ASL A                       ; B803
    TAY                         ; B804
    LDA B0FC_B6DF,Y             ; B805
    STA $05                     ; B808
    LDA B0FC_B6E0,Y             ; B80A
    STA $04                     ; B80D
    LDA #$04                    ; B80F
    STA $03                     ; B811
    LDA #$18                    ; B813
    STA $02                     ; B815
    LDA #$04                    ; B817
    STA $06                     ; B819
    LDA #$06                    ; B81B
    STA $07                     ; B81D
    JSR QueueScreenBlockX2_2    ; B81F
    JSR WaitFrameRunObjects     ; B822
    LDA $058F                   ; B825
    ASL A                       ; B828
    TAY                         ; B829
    LDA B0FC_B6EF,Y             ; B82A
    STA $05                     ; B82D
    LDA B0FC_B6F0,Y             ; B82F
    STA $04                     ; B832
    LDA #$04                    ; B834
    STA $03                     ; B836
    LDA #$20                    ; B838
    STA $02                     ; B83A
    LDA #$04                    ; B83C
    STA $06                     ; B83E
    LDA #$06                    ; B840
    STA $07                     ; B842
    JSR QueueScreenBlockX2      ; B844
    LDA $058F                   ; B847
    ASL A                       ; B84A
    TAY                         ; B84B
    LDA B0FC_B6EF,Y             ; B84C
    STA $05                     ; B84F
    LDA B0FC_B6F0,Y             ; B851
    STA $04                     ; B854
    LDA #$04                    ; B856
    STA $03                     ; B858
    LDA #$20                    ; B85A
    STA $02                     ; B85C
    LDA #$04                    ; B85E
    STA $06                     ; B860
    LDA #$06                    ; B862
    STA $07                     ; B864
    JSR QueueScreenBlockX2_2    ; B866
    JSR WaitFrameRunObjects     ; B869
    RTS                         ; B86C
DrawLevelAndTarget:
; QueueDigitTile: level $05A4 at PPU $04CC, target $05A6 at $064A, count $05A5 as two digits at $058A/$058C
    LDA #$CC                    ; B86D
    STA $02                     ; B86F
    LDA #$04                    ; B871
    STA $03                     ; B873
    LDA $05A4                   ; B875
    JSR QueueDigitTile          ; B878
    LDA #$4A                    ; B87B
    STA $02                     ; B87D
    LDA #$06                    ; B87F
    STA $03                     ; B881
    LDA $05A6                   ; B883
    JSR QueueDigitTile          ; B886
    LDA $05A5                   ; B889
    STA $05A8                   ; B88C
    LDA #$00                    ; B88F
    STA $05A9                   ; B891
    JSR SplitTensDigit          ; B894
    LDA #$8A                    ; B897
    STA $02                     ; B899
    LDA #$05                    ; B89B
    STA $03                     ; B89D
    LDA $05A9                   ; B89F
    JSR QueueDigitTile          ; B8A2
    LDA #$8C                    ; B8A5
    STA $02                     ; B8A7
    LDA #$05                    ; B8A9
    STA $03                     ; B8AB
    LDA $05A8                   ; B8AD
    JSR QueueDigitTile          ; B8B0
    RTS                         ; B8B3
EraseTimeBarSegment:
; 3 x 1 tiles from screen offset $0A9C to PPU ($02); $059A = 0
    LDA #$9C                    ; B8B4
    STA $04                     ; B8B6
    LDA #$0A                    ; B8B8
    STA $05                     ; B8BA
    LDA #$03                    ; B8BC
    STA $06                     ; B8BE
    LDA #$01                    ; B8C0
    STA $07                     ; B8C2
    JSR QueueScreenBlockX2      ; B8C4
    LDA #$00                    ; B8C7
    STA $059A                   ; B8C9
    RTS                         ; B8CC
SpawnPauseObject:
; called by HandlePause ($E8F6) when Start pauses: record $0C02 type 7 at $0C06 = $88, $0C08 = $98, SpawnObjectSlots1to13
    .byte $A0
; data region $1F98CE-$1F992D (code): code that decoded code at $E8F6 (bank 0FC) branches, falls or calls into; not decoded by disasm.py; bank 0FC is the only bank of the module placed at $A000-$BFFF
    .byte $00,$A9,$07,$8D,$02,$0C,$A9,$00,$8D,$03,$0C,$A9,$00,$8D,$04,$0C
    .byte $A9,$00,$8D,$05,$0C,$A9,$88,$8D,$06,$0C,$A9,$00,$8D,$07,$0C,$A9
    .byte $98,$8D,$08,$0C,$A9,$00,$8D,$09,$0C,$A9,$00,$8D,$0A,$0C,$A9,$00
    .byte $8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9,$00,$8D,$0D,$0C,$A9,$18,$8D
    .byte $0E,$0C,$A9,$16,$8D,$0F,$0C,$A9,$62,$8D,$10,$0C,$A9,$00,$8D,$11
    .byte $0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$24,$EE,$20,$2A,$ED,$60
ShowGameOver:
; $05AE = 3, $05AD = 5 (State43 then waits $40 frames), ClearAllObjects, queues a 16 x 3 block from screen offset $0CC0 at PPU $0416
    LDA #$03                    ; B92E
    STA $05AE                   ; B930
    LDA #$05                    ; B933
    STA $05AD                   ; B935
    LDA #$00                    ; B938
    STA $058E                   ; B93A
    STA $0590                   ; B93D
    JSR ClearAllObjects         ; B940
    LDA #$0C                    ; B943
    STA $05                     ; B945
    LDA #$C0                    ; B947
    STA $04                     ; B949
    LDA #$16                    ; B94B
    STA $02                     ; B94D
    LDA #$04                    ; B94F
    STA $03                     ; B951
    LDA #$10                    ; B953
    STA $06                     ; B955
    LDA #$03                    ; B957
    STA $07                     ; B959
    JSR QueueScreenBlockX2      ; B95B
    JSR WaitFrameRunObjects     ; B95E
    RTS                         ; B961
InitRecordTable:
; copies 24 bytes (eight 3-byte records) from $B973 to $0654
    LDY #$00                    ; B962
B0FC_B964:
    LDA B0FC_B973,Y             ; B964
    STA $0654,Y                 ; B967
    INY                         ; B96A
    CPY #$18                    ; B96B
    BCS B0FC_B972               ; B96D
    JMP B0FC_B964               ; B96F
B0FC_B972:
    RTS                         ; B972
B0FC_B973:
    .byte $13,$88,$08,$0F,$A0,$07,$0B,$B8,$06,$09,$C4,$05,$07,$D0,$04,$05
    .byte $DC,$03,$03,$E8,$02,$01,$F4,$01
B0FC_B98B:
    RTS                         ; B98B
EnterScoreInRecordTable:
; total $05AF/$05B0 and count $05A5 overwrite the first of the eight records at $0654 that is lower (the records below are not moved down)
    LDY #$00                    ; B98C
B0FC_B98E:
    LDA $0654,Y                 ; B98E
    CMP $05AF                   ; B991
    BCS B0FC_B9A9               ; B994
    LDA $05AF                   ; B996
    STA $0654,Y                 ; B999
    LDA $05B0                   ; B99C
    STA $0655,Y                 ; B99F
    LDA $05A5                   ; B9A2
    STA $0656,Y                 ; B9A5
    RTS                         ; B9A8
B0FC_B9A9:
    CMP $05AF                   ; B9A9
    BEQ B0FC_B9B8               ; B9AC
    INY                         ; B9AE
    INY                         ; B9AF
    INY                         ; B9B0
    CPY #$18                    ; B9B1
    BCS B0FC_B98B               ; B9B3
    JMP B0FC_B98E               ; B9B5
B0FC_B9B8:
    LDA $0655,Y                 ; B9B8
    CMP $05B0                   ; B9BB
    BCS B0FC_B9D3               ; B9BE
    LDA $05AF                   ; B9C0
    STA $0654,Y                 ; B9C3
    LDA $05B0                   ; B9C6
    STA $0655,Y                 ; B9C9
    LDA $05A5                   ; B9CC
    STA $0656,Y                 ; B9CF
    RTS                         ; B9D2
B0FC_B9D3:
    INY                         ; B9D3
    INY                         ; B9D4
    INY                         ; B9D5
    CPY #$18                    ; B9D6
    BCS B0FC_B98B               ; B9D8
    JMP B0FC_B98E               ; B9DA
DrawRecordTable:
; eight rows: each record's 16-bit value as five digits (TakeDecimalDigit) and its third byte as two digits (SplitTensDigit)
    LDA #$00                    ; B9DD
    STA $05B1                   ; B9DF
    STA $05B2                   ; B9E2
B0FC_B9E5:
    LDY $05B1                   ; B9E5
    LDA $0654,Y                 ; B9E8
    STA $05B3                   ; B9EB
    LDA $0655,Y                 ; B9EE
    STA $05B4                   ; B9F1
    LDA #$10                    ; B9F4
    STA $05B6                   ; B9F6
    LDA #$27                    ; B9F9
    STA $05B5                   ; B9FB
    JSR TakeDecimalDigit        ; B9FE
    LDA $00                     ; BA01
    ASL A                       ; BA03
    TAY                         ; BA04
    LDA B0FC_BC8F,Y             ; BA05
    STA $05B7                   ; BA08
    LDA B0FC_BC90,Y             ; BA0B
    STA $05B8                   ; BA0E
    LDA $05B2                   ; BA11
    ASL A                       ; BA14
    TAY                         ; BA15
    LDA B0FC_BCA3,Y             ; BA16
    STA $05B9                   ; BA19
    LDA B0FC_BCA4,Y             ; BA1C
    STA $05BA                   ; BA1F
    LDA #$01                    ; BA22
    STA $05BC                   ; BA24
    STA $05BD                   ; BA27
    JSR QueueBlockPaced         ; BA2A
    LDA #$E8                    ; BA2D
    STA $05B6                   ; BA2F
    LDA #$03                    ; BA32
    STA $05B5                   ; BA34
    JSR TakeDecimalDigit        ; BA37
    LDA $00                     ; BA3A
    ASL A                       ; BA3C
    TAY                         ; BA3D
    LDA B0FC_BC8F,Y             ; BA3E
    STA $05B7                   ; BA41
    LDA B0FC_BC90,Y             ; BA44
    STA $05B8                   ; BA47
    LDA $05B9                   ; BA4A
    CLC                         ; BA4D
    ADC #$02                    ; BA4E
    STA $05B9                   ; BA50
    JSR QueueBlockPaced         ; BA53
    LDA #$64                    ; BA56
    STA $05B6                   ; BA58
    LDA #$00                    ; BA5B
    STA $05B5                   ; BA5D
    JSR TakeDecimalDigit        ; BA60
    LDA $00                     ; BA63
    ASL A                       ; BA65
    TAY                         ; BA66
    LDA B0FC_BC8F,Y             ; BA67
    STA $05B7                   ; BA6A
    LDA B0FC_BC90,Y             ; BA6D
    STA $05B8                   ; BA70
    LDA $05B9                   ; BA73
    CLC                         ; BA76
    ADC #$02                    ; BA77
    STA $05B9                   ; BA79
    JSR QueueBlockPaced         ; BA7C
    LDA #$0A                    ; BA7F
    STA $05B6                   ; BA81
    LDA #$00                    ; BA84
    STA $05B5                   ; BA86
    JSR TakeDecimalDigit        ; BA89
    LDA $00                     ; BA8C
    ASL A                       ; BA8E
    TAY                         ; BA8F
    LDA B0FC_BC8F,Y             ; BA90
    STA $05B7                   ; BA93
    LDA B0FC_BC90,Y             ; BA96
    STA $05B8                   ; BA99
    LDA $05B9                   ; BA9C
    CLC                         ; BA9F
    ADC #$02                    ; BAA0
    STA $05B9                   ; BAA2
    JSR QueueBlockPaced         ; BAA5
    LDA $05B4                   ; BAA8
    ASL A                       ; BAAB
    TAY                         ; BAAC
    LDA B0FC_BC8F,Y             ; BAAD
    STA $05B7                   ; BAB0
    LDA B0FC_BC90,Y             ; BAB3
    STA $05B8                   ; BAB6
    LDA $05B9                   ; BAB9
    CLC                         ; BABC
    ADC #$02                    ; BABD
    STA $05B9                   ; BABF
    JSR QueueBlockPaced         ; BAC2
    LDY $05B1                   ; BAC5
    LDA $0656,Y                 ; BAC8
    STA $05A8                   ; BACB
    LDA #$00                    ; BACE
    STA $05A9                   ; BAD0
    JSR SplitTensDigit          ; BAD3
    LDA $05A9                   ; BAD6
    ASL A                       ; BAD9
    TAY                         ; BADA
    LDA B0FC_BC8F,Y             ; BADB
    STA $05B7                   ; BADE
    LDA B0FC_BC90,Y             ; BAE1
    STA $05B8                   ; BAE4
    LDA $05B2                   ; BAE7
    ASL A                       ; BAEA
    TAY                         ; BAEB
    LDA B0FC_BCC3,Y             ; BAEC
    STA $05B9                   ; BAEF
    LDA B0FC_BCC4,Y             ; BAF2
    STA $05BA                   ; BAF5
    LDA #$01                    ; BAF8
    STA $05BC                   ; BAFA
    STA $05BD                   ; BAFD
    JSR QueueBlockPaced         ; BB00
    LDA $05A8                   ; BB03
    ASL A                       ; BB06
    TAY                         ; BB07
    LDA B0FC_BC8F,Y             ; BB08
    STA $05B7                   ; BB0B
    LDA B0FC_BC90,Y             ; BB0E
    STA $05B8                   ; BB11
    LDA $05B2                   ; BB14
    ASL A                       ; BB17
    TAY                         ; BB18
    LDA B0FC_BCB3,Y             ; BB19
    STA $05B9                   ; BB1C
    LDA B0FC_BCB4,Y             ; BB1F
    STA $05BA                   ; BB22
    LDA #$01                    ; BB25
    STA $05BC                   ; BB27
    STA $05BD                   ; BB2A
    JSR QueueBlockPaced         ; BB2D
    LDA $05B1                   ; BB30
    CLC                         ; BB33
    ADC #$03                    ; BB34
    STA $05B1                   ; BB36
    INC $05B2                   ; BB39
    LDA $05B2                   ; BB3C
    CMP #$08                    ; BB3F
    BCS B0FC_BB46               ; BB41
    JMP B0FC_B9E5               ; BB43
B0FC_BB46:
    RTS                         ; BB46
DrawResultValue:
; the 16-bit value $05AF:$05B0 as five digits from PPU $0666
    LDA $05B0                   ; BB47
    STA $05B4                   ; BB4A
    LDA $05AF                   ; BB4D
    STA $05B3                   ; BB50
    LDA #$10                    ; BB53
    STA $05B6                   ; BB55
    LDA #$27                    ; BB58
    STA $05B5                   ; BB5A
    JSR TakeDecimalDigit        ; BB5D
    LDA $00                     ; BB60
    ASL A                       ; BB62
    TAY                         ; BB63
    LDA B0FC_BC7B,Y             ; BB64
    STA $05B7                   ; BB67
    LDA B0FC_BC7C,Y             ; BB6A
    STA $05B8                   ; BB6D
    LDA #$66                    ; BB70
    STA $05B9                   ; BB72
    LDA #$06                    ; BB75
    STA $05BA                   ; BB77
    LDA #$01                    ; BB7A
    STA $05BC                   ; BB7C
    STA $05BD                   ; BB7F
    JSR QueueBlockPaced         ; BB82
    LDA #$E8                    ; BB85
    STA $05B6                   ; BB87
    LDA #$03                    ; BB8A
    STA $05B5                   ; BB8C
    JSR TakeDecimalDigit        ; BB8F
    LDA $00                     ; BB92
    ASL A                       ; BB94
    TAY                         ; BB95
    LDA B0FC_BC7B,Y             ; BB96
    STA $05B7                   ; BB99
    LDA B0FC_BC7C,Y             ; BB9C
    STA $05B8                   ; BB9F
    LDA $05B9                   ; BBA2
    CLC                         ; BBA5
    ADC #$02                    ; BBA6
    STA $05B9                   ; BBA8
    JSR QueueBlockPaced         ; BBAB
    LDA #$64                    ; BBAE
    STA $05B6                   ; BBB0
    LDA #$00                    ; BBB3
    STA $05B5                   ; BBB5
    JSR TakeDecimalDigit        ; BBB8
    LDA $00                     ; BBBB
    ASL A                       ; BBBD
    TAY                         ; BBBE
    LDA B0FC_BC7B,Y             ; BBBF
    STA $05B7                   ; BBC2
    LDA B0FC_BC7C,Y             ; BBC5
    STA $05B8                   ; BBC8
    LDA $05B9                   ; BBCB
    CLC                         ; BBCE
    ADC #$02                    ; BBCF
    STA $05B9                   ; BBD1
    JSR QueueBlockPaced         ; BBD4
    LDA #$0A                    ; BBD7
    STA $05B6                   ; BBD9
    LDA #$00                    ; BBDC
    STA $05B5                   ; BBDE
    JSR TakeDecimalDigit        ; BBE1
    LDA $00                     ; BBE4
    ASL A                       ; BBE6
    TAY                         ; BBE7
    LDA B0FC_BC7B,Y             ; BBE8
    STA $05B7                   ; BBEB
    LDA B0FC_BC7C,Y             ; BBEE
    STA $05B8                   ; BBF1
    LDA $05B9                   ; BBF4
    CLC                         ; BBF7
    ADC #$02                    ; BBF8
    STA $05B9                   ; BBFA
    JSR QueueBlockPaced         ; BBFD
    LDA $05B4                   ; BC00
    ASL A                       ; BC03
    TAY                         ; BC04
    LDA B0FC_BC7B,Y             ; BC05
    STA $05B7                   ; BC08
    LDA B0FC_BC7C,Y             ; BC0B
    STA $05B8                   ; BC0E
    LDA $05B9                   ; BC11
    CLC                         ; BC14
    ADC #$02                    ; BC15
    STA $05B9                   ; BC17
    JSR QueueBlockPaced         ; BC1A
    RTS                         ; BC1D
TakeDecimalDigit:
; Divide32by16 of $05B3:$05B4 by $05B5:$05B6; quotient digit in $00, remainder back in $05B3:$05B4
    LDA $05B4                   ; BC1E
    STA $00                     ; BC21
    LDA $05B3                   ; BC23
    STA $01                     ; BC26
    LDA #$00                    ; BC28
    STA $02                     ; BC2A
    STA $03                     ; BC2C
    LDA $05B6                   ; BC2E
    STA $04                     ; BC31
    LDA $05B5                   ; BC33
    STA $05                     ; BC36
    JSR Divide32by16            ; BC38
    LDA $06                     ; BC3B
    STA $05B4                   ; BC3D
    LDA $07                     ; BC40
    STA $05B3                   ; BC42
    RTS                         ; BC45
QueueBlockPaced:
; QueueScreenBlockX2 from ($05B7) to PPU ($05B9), size $05BC x $05BD; every fifth call WaitFrameRunObjects
    LDA $05B7                   ; BC46
    STA $04                     ; BC49
    LDA $05B8                   ; BC4B
    STA $05                     ; BC4E
    LDA $05B9                   ; BC50
    STA $02                     ; BC53
    LDA $05BA                   ; BC55
    STA $03                     ; BC58
    LDA $05BC                   ; BC5A
    STA $06                     ; BC5D
    LDA $05BD                   ; BC5F
    STA $07                     ; BC62
    JSR QueueScreenBlockX2      ; BC64
    INC $0679                   ; BC67
    LDA $0679                   ; BC6A
    CMP #$05                    ; BC6D
    BCS B0FC_BC72               ; BC6F
    RTS                         ; BC71
B0FC_BC72:
    JSR WaitFrameRunObjects     ; BC72
    LDA #$00                    ; BC75
    STA $0679                   ; BC77
    RTS                         ; BC7A
B0FC_BC7B:
    .byte $00
B0FC_BC7C:
    .byte $08,$02,$08,$04,$08,$06,$08,$08,$08,$0A,$08,$0C,$08,$0E,$08,$10
    .byte $08,$12,$08
B0FC_BC8F:
    .byte $40
B0FC_BC90:
    .byte $08,$42,$08,$44,$08,$46,$08,$48,$08,$4A,$08,$4C,$08,$4E,$08,$50
    .byte $08,$52,$08
B0FC_BCA3:
    .byte $58
B0FC_BCA4:
    .byte $02,$D8,$02,$58,$03,$D8,$03,$58,$04,$D8,$04,$58,$05,$D8,$05
B0FC_BCB3:
    .byte $6C
B0FC_BCB4:
    .byte $02,$EC,$02,$6C,$03,$EC,$03,$6C,$04,$EC,$04,$6C,$05,$EC,$05
B0FC_BCC3:
    .byte $6A
B0FC_BCC4:
    .byte $02,$EA,$02,$6A,$03,$EA,$03,$6A,$04,$EA,$04,$6A,$05,$EA,$05,$00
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
