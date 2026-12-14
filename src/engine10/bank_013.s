; Shared engine (10 games) -- bank $013, file $026000-$027FFF, CPU $A000-$BFFF
; code 4562 bytes, CPU data 2183, graphics 0, untouched 1704
.segment "BANK_013"

    .byte $03
    .addr B013_A011             ; A001
    .addr B013_A4A5             ; A003
    .addr B013_A513             ; A005
    .addr B013_A6BD             ; A007
    .addr B013_A6FB             ; A009
    .addr B013_A73A             ; A00B
    .addr B013_A779             ; A00D
    .addr B013_A896             ; A00F
B013_A011:
    .byte $13,$A0,$15,$A0,$25,$A0,$50,$A0,$89,$A0,$DF,$A0,$42,$A1,$8F,$A1
    .byte $F2,$A1,$3F,$A2,$2F,$A0,$10,$02,$00,$00,$00,$00,$00,$00
    LDA #$80                    ; A02F
    STA $04C8,X                 ; A031
    JSR MotorRallyProjectY      ; A034
    JSR MotorRallyProjectX      ; A037
    LDA $34                     ; A03A
    AND #$80                    ; A03C
    BEQ B013_A04F               ; A03E
    LDA #$01                    ; A040
    STA $0408,X                 ; A042
    LDA $04B8,X                 ; A045
    AND #$8F                    ; A048
    ORA #$80                    ; A04A
    STA $04B8,X                 ; A04C
B013_A04F:
    RTS                         ; A04F
    .byte $5A,$A0,$20,$02,$00,$00,$00,$00,$01,$01
    LDA #$80                    ; A05A
    STA $04C8,X                 ; A05C
    JSR MotorRallyProjectY      ; A05F
    JSR MotorRallyProjectX      ; A062
    JSR MotorRallyAccelerate    ; A065
    JSR MotorRallyCoast         ; A068
    JSR MotorRallyBrake         ; A06B
    JSR MotorRallyLimitSpeed    ; A06E
    JSR StopObjectX             ; A071
    JSR CheckAnimLastTick       ; A074
    BNE B013_A088               ; A077
    LDA #$02                    ; A079
    STA $0408,X                 ; A07B
    LDA $04B8,X                 ; A07E
    AND #$8F                    ; A081
    ORA #$A0                    ; A083
    STA $04B8,X                 ; A085
B013_A088:
    RTS                         ; A088
    .byte $93,$A0,$10,$02,$00,$00,$00,$00,$02,$03
    LDA #$80                    ; A093
    STA $04C8,X                 ; A095
    JSR MotorRallyProjectY      ; A098
    JSR MotorRallyProjectX      ; A09B
    JSR MotorRallyAccelerate    ; A09E
    JSR MotorRallyCoast         ; A0A1
    JSR MotorRallyBrake         ; A0A4
    JSR MotorRallyLimitSpeed    ; A0A7
    JSR StopObjectX             ; A0AA
    JSR MotorRallyApplyCurveDrift; A0AD
    JSR MotorRallyCheckRoadEdges; A0B0
    LDA $34                     ; A0B3
    AND #$02                    ; A0B5
    BEQ B013_A0C9               ; A0B7
    LDA #$03                    ; A0B9
    STA $0408,X                 ; A0BB
    LDA $04B8,X                 ; A0BE
    AND #$8F                    ; A0C1
    ORA #$A0                    ; A0C3
    STA $04B8,X                 ; A0C5
    RTS                         ; A0C8
B013_A0C9:
    LDA $34                     ; A0C9
    AND #$01                    ; A0CB
    BEQ B013_A0DE               ; A0CD
    LDA #$05                    ; A0CF
    STA $0408,X                 ; A0D1
    LDA $04B8,X                 ; A0D4
    AND #$8F                    ; A0D7
    ORA #$A0                    ; A0D9
    STA $04B8,X                 ; A0DB
B013_A0DE:
    RTS                         ; A0DE
    .byte $E9,$A0,$08,$02,$00,$00,$00,$00,$0C,$0C
    LDA #$80                    ; A0E9
    STA $04C8,X                 ; A0EB
    JSR MotorRallyProjectY      ; A0EE
    JSR MotorRallyProjectX      ; A0F1
    JSR MotorRallyAccelerate    ; A0F4
    JSR MotorRallyCoast         ; A0F7
    JSR MotorRallyBrake         ; A0FA
    JSR MotorRallyLimitSpeed    ; A0FD
    JSR StopObjectX             ; A100
    LDA $34                     ; A103
    AND #$02                    ; A105
    BNE B013_A123               ; A107
    LDA $0480,X                 ; A109
    CLC                         ; A10C
    SBC $0478,X                 ; A10D
    STA $0478,X                 ; A110
    LDA #$04                    ; A113
    STA $0408,X                 ; A115
    LDA $04B8,X                 ; A118
    AND #$8F                    ; A11B
    ORA #$B0                    ; A11D
    STA $04B8,X                 ; A11F
    RTS                         ; A122
B013_A123:
    JSR MotorRallySteer         ; A123
    LDA $0460,X                 ; A126
    ORA #$40                    ; A129
    STA $0460,X                 ; A12B
    JSR MotorRallyApplyCurveDrift; A12E
    JSR MotorRallyCheckRoadEdges; A131
    JSR CheckAnimLastTick       ; A134
    BNE B013_A141               ; A137
    LDA $04B8,X                 ; A139
    ORA #$10                    ; A13C
    STA $04B8,X                 ; A13E
B013_A141:
    RTS                         ; A141
    .byte $4C,$A1,$08,$02,$00,$00,$00,$00,$0C,$0C
    LDA #$80                    ; A14C
    STA $04C8,X                 ; A14E
    JSR MotorRallyProjectY      ; A151
    JSR MotorRallyProjectX      ; A154
    JSR MotorRallyAccelerate    ; A157
    JSR MotorRallyCoast         ; A15A
    JSR MotorRallyBrake         ; A15D
    JSR MotorRallyLimitSpeed    ; A160
    JSR StopObjectX             ; A163
    JSR MotorRallySteer         ; A166
    LDA $0460,X                 ; A169
    ORA #$40                    ; A16C
    STA $0460,X                 ; A16E
    JSR MotorRallyApplyCurveDrift; A171
    JSR MotorRallyCheckRoadEdges; A174
    JSR CheckAnimLastTick       ; A177
    BNE B013_A18E               ; A17A
    JSR StopObjectX             ; A17C
    LDA #$02                    ; A17F
    STA $0408,X                 ; A181
    LDA $04B8,X                 ; A184
    AND #$8F                    ; A187
    ORA #$A0                    ; A189
    STA $04B8,X                 ; A18B
B013_A18E:
    RTS                         ; A18E
    .byte $99,$A1,$08,$02,$00,$00,$00,$00,$04,$04
    LDA #$80                    ; A199
    STA $04C8,X                 ; A19B
    JSR MotorRallyProjectY      ; A19E
    JSR MotorRallyProjectX      ; A1A1
    JSR MotorRallyAccelerate    ; A1A4
    JSR MotorRallyCoast         ; A1A7
    JSR MotorRallyBrake         ; A1AA
    JSR MotorRallyLimitSpeed    ; A1AD
    JSR StopObjectX             ; A1B0
    LDA $34                     ; A1B3
    AND #$01                    ; A1B5
    BNE B013_A1D3               ; A1B7
    LDA $0480,X                 ; A1B9
    CLC                         ; A1BC
    SBC $0478,X                 ; A1BD
    STA $0478,X                 ; A1C0
    LDA #$06                    ; A1C3
    STA $0408,X                 ; A1C5
    LDA $04B8,X                 ; A1C8
    AND #$8F                    ; A1CB
    ORA #$B0                    ; A1CD
    STA $04B8,X                 ; A1CF
    RTS                         ; A1D2
B013_A1D3:
    JSR MotorRallySteer         ; A1D3
    LDA $0460,X                 ; A1D6
    AND #$BF                    ; A1D9
    STA $0460,X                 ; A1DB
    JSR MotorRallyApplyCurveDrift; A1DE
    JSR MotorRallyCheckRoadEdges; A1E1
    JSR CheckAnimLastTick       ; A1E4
    BNE B013_A1F1               ; A1E7
    LDA $04B8,X                 ; A1E9
    ORA #$10                    ; A1EC
    STA $04B8,X                 ; A1EE
B013_A1F1:
    RTS                         ; A1F1
    .byte $FC,$A1,$08,$02,$00,$00,$00,$00,$04,$04
    LDA #$80                    ; A1FC
    STA $04C8,X                 ; A1FE
    JSR MotorRallyProjectY      ; A201
    JSR MotorRallyProjectX      ; A204
    JSR MotorRallyAccelerate    ; A207
    JSR MotorRallyCoast         ; A20A
    JSR MotorRallyBrake         ; A20D
    JSR MotorRallyLimitSpeed    ; A210
    JSR StopObjectX             ; A213
    JSR MotorRallySteer         ; A216
    LDA $0460,X                 ; A219
    AND #$BF                    ; A21C
    STA $0460,X                 ; A21E
    JSR MotorRallyApplyCurveDrift; A221
    JSR MotorRallyCheckRoadEdges; A224
    JSR CheckAnimLastTick       ; A227
    BNE B013_A23E               ; A22A
    JSR StopObjectX             ; A22C
    LDA #$02                    ; A22F
    STA $0408,X                 ; A231
    LDA $04B8,X                 ; A234
    AND #$8F                    ; A237
    ORA #$A0                    ; A239
    STA $04B8,X                 ; A23B
B013_A23E:
    RTS                         ; A23E
    .byte $4B,$A2,$1E,$04,$00,$00,$00,$00,$00,$FF,$00,$FF
    LDA #$80                    ; A24B
    STA $04C8,X                 ; A24D
    JSR MotorRallyProjectY      ; A250
    JSR MotorRallyProjectX      ; A253
    JSR CheckAnimLastTick       ; A256
    BNE B013_A26A               ; A259
    LDA #$00                    ; A25B
    STA $0408,X                 ; A25D
    LDA $04B8,X                 ; A260
    AND #$8F                    ; A263
    ORA #$80                    ; A265
    STA $04B8,X                 ; A267
B013_A26A:
    RTS                         ; A26A
MotorRallyLimitSpeed:
; at speed Y high byte >= $06D7 and positive accel, ClearObjectAccelY
    LDA $0490,X                 ; A26B
    CMP $06D7                   ; A26E
    BCC B013_A27B               ; A271
    LDA $05B0,X                 ; A273
    BMI B013_A27B               ; A276
    JSR ClearObjectAccelY       ; A278
B013_A27B:
    RTS                         ; A27B
MotorRallyAccelerate:
; pad bit 7 held: accel Y $05A0 = $06D8
    LDA $34                     ; A27C
    AND #$80                    ; A27E
    BEQ B013_A292               ; A280
    LDA $06D8                   ; A282
    STA $05A0,X                 ; A285
    LDA #$00                    ; A288
    STA $05A8,X                 ; A28A
    LDA #$00                    ; A28D
    STA $05B0,X                 ; A28F
B013_A292:
    RTS                         ; A292
MotorRallyCoast:
; no button 7/6 held and moving: accel = -$06DB; stops the object (action 0) when speed drops to it
    LDA $34                     ; A293
    AND #$C0                    ; A295
    BNE B013_A2DA               ; A297
    LDA $0488,X                 ; A299
    ORA $0490,X                 ; A29C
    BEQ B013_A2DA               ; A29F
    LDA $06DB                   ; A2A1
    EOR #$FF                    ; A2A4
    CLC                         ; A2A6
    ADC #$01                    ; A2A7
    STA $05A0,X                 ; A2A9
    LDA #$FF                    ; A2AC
    STA $05A8,X                 ; A2AE
    LDA #$FF                    ; A2B1
    STA $05B0,X                 ; A2B3
    LDA $0490,X                 ; A2B6
    BNE B013_A2DA               ; A2B9
    LDA $0488,X                 ; A2BB
    CMP $06DB                   ; A2BE
    BEQ B013_A2C5               ; A2C1
    BCS B013_A2DA               ; A2C3
B013_A2C5:
    JSR ClearObjectAccelY       ; A2C5
    JSR StopObjectY             ; A2C8
    LDA #$00                    ; A2CB
    STA $0408,X                 ; A2CD
    LDA $04B8,X                 ; A2D0
    AND #$8F                    ; A2D3
    ORA #$80                    ; A2D5
    STA $04B8,X                 ; A2D7
B013_A2DA:
    RTS                         ; A2DA
MotorRallyBrake:
; pad bit 6 held (bit 7 not): accel = -$06DA; stops the object when speed drops to it
    LDA $34                     ; A2DB
    AND #$80                    ; A2DD
    BNE B013_A328               ; A2DF
    LDA $34                     ; A2E1
    AND #$40                    ; A2E3
    BEQ B013_A328               ; A2E5
    LDA $0488,X                 ; A2E7
    ORA $0490,X                 ; A2EA
    BEQ B013_A328               ; A2ED
    LDA $06DA                   ; A2EF
    EOR #$FF                    ; A2F2
    CLC                         ; A2F4
    ADC #$01                    ; A2F5
    STA $05A0,X                 ; A2F7
    LDA #$FF                    ; A2FA
    STA $05A8,X                 ; A2FC
    LDA #$FF                    ; A2FF
    STA $05B0,X                 ; A301
    LDA $0490,X                 ; A304
    BNE B013_A328               ; A307
    LDA $0488,X                 ; A309
    CMP $06DA                   ; A30C
    BEQ B013_A313               ; A30F
    BCS B013_A328               ; A311
B013_A313:
    JSR ClearObjectAccelY       ; A313
    JSR StopObjectY             ; A316
    LDA #$00                    ; A319
    STA $0408,X                 ; A31B
    LDA $04B8,X                 ; A31E
    AND #$8F                    ; A321
    ORA #$80                    ; A323
    STA $04B8,X                 ; A325
B013_A328:
    RTS                         ; A328
MotorRallySteer:
; left/right held: X speed = $06D6*32 + $06D9, then ReadPadFacing/ApplyObjectFacing
    LDA $34                     ; A329
    AND #$03                    ; A32B
    BEQ B013_A350               ; A32D
    LDA $06D6                   ; A32F
    ASL A                       ; A332
    ASL A                       ; A333
    ASL A                       ; A334
    ASL A                       ; A335
    ASL A                       ; A336
    CLC                         ; A337
    ADC $06D9                   ; A338
    STA $04A0,X                 ; A33B
    LDA #$00                    ; A33E
    ADC #$00                    ; A340
    STA $04A8,X                 ; A342
    LDA #$00                    ; A345
    STA $04B0,X                 ; A347
    JSR ReadPadFacing           ; A34A
    JSR ApplyObjectFacing       ; A34D
B013_A350:
    RTS                         ; A350
MotorRallyGetRoadEdges:
; left edge $04 and right edge $05 of the road on the object's line: $80 -/+ ($4A*256/distance), minus the curve offset $0640
    LDA #$4A                    ; A351
    STA $01                     ; A353
    LDA $0420,X                 ; A355
    SEC                         ; A358
    SBC $06CE                   ; A359
    STA $00                     ; A35C
    JSR MotorRallyPerspectiveDivide; A35E
    STA $0F                     ; A361
    LDA $0448,X                 ; A363
    SEC                         ; A366
    SBC #$70                    ; A367
    LSR A                       ; A369
    CLC                         ; A36A
    ADC $06C8                   ; A36B
    TAY                         ; A36E
    STA $17                     ; A36F
    LDA $0F                     ; A371
    EOR #$FF                    ; A373
    CLC                         ; A375
    ADC #$81                    ; A376
    LDY $17                     ; A378
    SEC                         ; A37A
    SBC $0640,Y                 ; A37B
    STA $04                     ; A37E
    LDA $0F                     ; A380
    EOR #$00                    ; A382
    CLC                         ; A384
    ADC #$80                    ; A385
    LDY $17                     ; A387
    SEC                         ; A389
    SBC $0640,Y                 ; A38A
    STA $05                     ; A38D
    RTS                         ; A38F
MotorRallyCheckRoadEdges:
; screen X outside $04/$05: PlaySfx1Every16Frames, StopObjectX when moving outward
    LDA $B7                     ; A390
    AND #$7F                    ; A392
    STA $B7                     ; A394
    JSR MotorRallyGetRoadEdges  ; A396
    LDA $04                     ; A399
    BMI B013_A3DB               ; A39B
    LDA $0450,X                 ; A39D
    CMP $04                     ; A3A0
    BCS B013_A3DB               ; A3A2
    JSR PlaySfx1Every16Frames   ; A3A4
    LDA $0460,X                 ; A3A7
    EOR $04B0,X                 ; A3AA
    AND #$02                    ; A3AD
    BEQ B013_A3B4               ; A3AF
    JSR StopObjectX             ; A3B1
B013_A3B4:
    LDA $0490,X                 ; A3B4
    CMP #$02                    ; A3B7
    BCC B013_A3DA               ; A3B9
    BNE B013_A3C6               ; A3BB
    LDA $0488,X                 ; A3BD
    CMP #$10                    ; A3C0
    BEQ B013_A3C6               ; A3C2
    BCC B013_A3DA               ; A3C4
B013_A3C6:
    LDA #$10                    ; A3C6
    EOR #$FF                    ; A3C8
    CLC                         ; A3CA
    ADC #$01                    ; A3CB
    STA $05A0,X                 ; A3CD
    LDA #$FF                    ; A3D0
    STA $05A8,X                 ; A3D2
    LDA #$FF                    ; A3D5
    STA $05B0,X                 ; A3D7
B013_A3DA:
    RTS                         ; A3DA
B013_A3DB:
    LDA $05                     ; A3DB
    BPL B013_A41C               ; A3DD
    LDA $0450,X                 ; A3DF
    CMP $05                     ; A3E2
    BCC B013_A41C               ; A3E4
    JSR PlaySfx1Every16Frames   ; A3E6
    LDA $0460,X                 ; A3E9
    EOR $04B0,X                 ; A3EC
    AND #$02                    ; A3EF
    BNE B013_A3F6               ; A3F1
    JSR StopObjectX             ; A3F3
B013_A3F6:
    LDA $0490,X                 ; A3F6
    CMP #$02                    ; A3F9
    BCC B013_A41C               ; A3FB
    BNE B013_A408               ; A3FD
    LDA $0488,X                 ; A3FF
    CMP #$10                    ; A402
    BEQ B013_A408               ; A404
    BCC B013_A41C               ; A406
B013_A408:
    LDA #$10                    ; A408
    EOR #$FF                    ; A40A
    CLC                         ; A40C
    ADC #$01                    ; A40D
    STA $05A0,X                 ; A40F
    LDA #$FF                    ; A412
    STA $05A8,X                 ; A414
    LDA #$FF                    ; A417
    STA $05B0,X                 ; A419
B013_A41C:
    RTS                         ; A41C
MotorRallyApplyCurveDrift:
; by curve direction $06DD bit 0 and facing $0460 bit 1, calls $A457 or $A47E
    LDA $06DD                   ; A41D
    AND #$01                    ; A420
    BNE B013_A43A               ; A422
    LDA $0460,X                 ; A424
    AND #$02                    ; A427
    BEQ B013_A42F               ; A429
    JSR MotorRallyDriftLeft     ; A42B
    RTS                         ; A42E
B013_A42F:
    LDA $0460,X                 ; A42F
    AND #$02                    ; A432
    BNE B013_A439               ; A434
    JSR MotorRallyDriftRight    ; A436
B013_A439:
    RTS                         ; A439
B013_A43A:
    LDA $06DD                   ; A43A
    AND #$01                    ; A43D
    BEQ B013_A456               ; A43F
    LDA $0460,X                 ; A441
    AND #$02                    ; A444
    BEQ B013_A44C               ; A446
    JSR MotorRallyDriftRight    ; A448
    RTS                         ; A44B
B013_A44C:
    LDA $0460,X                 ; A44C
    AND #$02                    ; A44F
    BNE B013_A456               ; A451
    JSR MotorRallyDriftLeft     ; A453
B013_A456:
    RTS                         ; A456
MotorRallyDriftLeft:
; X speed -= $06DF*2 (24-bit)
    LDA $06DF                   ; A457
    STA $00                     ; A45A
    LDA #$00                    ; A45C
    STA $01                     ; A45E
    ASL $00                     ; A460
    ROL $01                     ; A462
    LDA $04A0,X                 ; A464
    SEC                         ; A467
    SBC $00                     ; A468
    STA $04A0,X                 ; A46A
    LDA $04A8,X                 ; A46D
    SBC $01                     ; A470
    STA $04A8,X                 ; A472
    LDA $04B0,X                 ; A475
    SBC #$00                    ; A478
    STA $04B0,X                 ; A47A
    RTS                         ; A47D
MotorRallyDriftRight:
; X speed += $06DF*2 (24-bit)
    LDA $06DF                   ; A47E
    STA $00                     ; A481
    LDA #$00                    ; A483
    STA $01                     ; A485
    ASL $00                     ; A487
    ROL $01                     ; A489
    LDA $04A0,X                 ; A48B
    CLC                         ; A48E
    ADC $00                     ; A48F
    STA $04A0,X                 ; A491
    LDA $04A8,X                 ; A494
    ADC $01                     ; A497
    STA $04A8,X                 ; A499
    LDA $04B0,X                 ; A49C
    ADC #$00                    ; A49F
    STA $04B0,X                 ; A4A1
    RTS                         ; A4A4
B013_A4A5:
    .byte $A7,$A4,$A9,$A4,$AB,$A4,$D4,$A4,$10,$21,$00,$00,$00,$00,$10,$11
    .byte $12,$13,$14,$15,$16,$17,$18,$18,$19,$19,$19,$19,$1A,$1A,$1A,$1A
    .byte $1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$FF
    LDA #$80                    ; A4D4
    STA $04C8,X                 ; A4D6
    LDA $04B8,X                 ; A4D9
    ORA #$10                    ; A4DC
    STA $04B8,X                 ; A4DE
    LDA $0420,X                 ; A4E1
    SEC                         ; A4E4
    SBC $06CE                   ; A4E5
    LSR A                       ; A4E8
    LSR A                       ; A4E9
    LSR A                       ; A4EA
    STA $0478,X                 ; A4EB
    LDA $3D                     ; A4EE
    BEQ B013_A4F7               ; A4F0
    LDA #$20                    ; A4F2
    STA $0478,X                 ; A4F4
B013_A4F7:
    JSR MotorRallyProjectY      ; A4F7
    JSR MotorRallyProjectX      ; A4FA
    JSR MotorRallyApplyRoadCurve; A4FD
    LDA $0420,X                 ; A500
    SEC                         ; A503
    SBC $06CE                   ; A504
    LDA $0428,X                 ; A507
    SBC $06CF                   ; A50A
    BEQ B013_A512               ; A50D
    JSR ClearObject             ; A50F
B013_A512:
    RTS                         ; A512
B013_A513:
    .byte $15,$A5,$17,$A5,$19,$A5,$41,$A5,$10,$20,$00,$03,$00,$00,$1C,$1D
    .byte $1E,$1F,$20,$21,$22,$23,$23,$23,$24,$24,$24,$24,$25,$25,$25,$26
    .byte $26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26,$26
    LDA #$80                    ; A541
    STA $04C8,X                 ; A543
    LDA $04B8,X                 ; A546
    ORA #$10                    ; A549
    STA $04B8,X                 ; A54B
    LDA $0420,X                 ; A54E
    SEC                         ; A551
    SBC $06CE                   ; A552
    LSR A                       ; A555
    LSR A                       ; A556
    LSR A                       ; A557
    STA $0478,X                 ; A558
    JSR MotorRallyProjectY      ; A55B
    JSR MotorRallyProjectX      ; A55E
    JSR MotorRallyApplyRoadCurve; A561
    LDY #$00                    ; A564
    LDA $0438,X                 ; A566
    CLC                         ; A569
    ADC #$80                    ; A56A
    STA $00                     ; A56C
    LDA $0438,Y                 ; A56E
    CLC                         ; A571
    ADC #$80                    ; A572
    STA $04                     ; A574
    LDA $00                     ; A576
    SEC                         ; A578
    SBC $04                     ; A579
    BCS B013_A582               ; A57B
    EOR #$FF                    ; A57D
    CLC                         ; A57F
    ADC #$01                    ; A580
B013_A582:
    CMP #$20                    ; A582
    BCS B013_A5D3               ; A584
    LDA $06D0                   ; A586
    ORA $06D1                   ; A589
    BEQ B013_A5D3               ; A58C
    LDY #$00                    ; A58E
    LDA $0420,X                 ; A590
    SEC                         ; A593
    SBC $0420,Y                 ; A594
    STA $00                     ; A597
    LDA $0428,X                 ; A599
    SBC $0428,Y                 ; A59C
    STA $01                     ; A59F
    BPL B013_A5B4               ; A5A1
    LDA $00                     ; A5A3
    EOR #$FF                    ; A5A5
    CLC                         ; A5A7
    ADC #$01                    ; A5A8
    STA $00                     ; A5AA
    LDA $01                     ; A5AC
    EOR #$FF                    ; A5AE
    ADC #$00                    ; A5B0
    STA $01                     ; A5B2
B013_A5B4:
    LDA $01                     ; A5B4
    BNE B013_A5D3               ; A5B6
    LDA $00                     ; A5B8
    CMP #$20                    ; A5BA
    BCS B013_A5D3               ; A5BC
    LDA $0488,Y                 ; A5BE
    STA $0488,X                 ; A5C1
    LDA $0490,Y                 ; A5C4
    CLC                         ; A5C7
    ADC #$02                    ; A5C8
    STA $0490,X                 ; A5CA
    LDA $0498,Y                 ; A5CD
    STA $0498,X                 ; A5D0
B013_A5D3:
    LDA $04F0,X                 ; A5D3
    AND #$40                    ; A5D6
    BEQ B013_A637               ; A5D8
    LDA $04F0,X                 ; A5DA
    AND #$3F                    ; A5DD
    TAY                         ; A5DF
    LDA $0438,Y                 ; A5E0
    STA $00                     ; A5E3
    LDA $0440,Y                 ; A5E5
    STA $01                     ; A5E8
    ASL $00                     ; A5EA
    ROL $01                     ; A5EC
    LDA $0438,X                 ; A5EE
    SEC                         ; A5F1
    SBC $00                     ; A5F2
    STA $00                     ; A5F4
    LDA $0440,X                 ; A5F6
    SBC $01                     ; A5F9
    STA $01                     ; A5FB
    BPL B013_A610               ; A5FD
    LDA $00                     ; A5FF
    EOR #$FF                    ; A601
    CLC                         ; A603
    ADC #$01                    ; A604
    STA $00                     ; A606
    LDA $01                     ; A608
    EOR #$FF                    ; A60A
    ADC #$00                    ; A60C
    STA $01                     ; A60E
B013_A610:
    LDA $01                     ; A610
    BNE B013_A637               ; A612
    LDA $0538,X                 ; A614
    CLC                         ; A617
    ADC $0538,Y                 ; A618
    CMP $00                     ; A61B
    BCC B013_A637               ; A61D
    JSR PlaySfx4                ; A61F
    LDA $04F0,X                 ; A622
    AND #$3F                    ; A625
    TAY                         ; A627
    LDA #$07                    ; A628
    STA $0408,Y                 ; A62A
    LDA $04B8,Y                 ; A62D
    AND #$8F                    ; A630
    ORA #$80                    ; A632
    STA $04B8,Y                 ; A634
B013_A637:
    JSR CheckCarNearPlayer      ; A637
    LDA #$00                    ; A63A
    STA $04A0,X                 ; A63C
    STA $04A8,X                 ; A63F
    STA $04B0,X                 ; A642
    LDA $0568,X                 ; A645
    BEQ B013_A698               ; A648
    LDA $01                     ; A64A
    BNE B013_A698               ; A64C
    LDA $00                     ; A64E
    CMP #$20                    ; A650
    BCC B013_A698               ; A652
    CMP #$E0                    ; A654
    BCS B013_A698               ; A656
    LDA $0438,X                 ; A658
    CLC                         ; A65B
    ADC #$80                    ; A65C
    STA $00                     ; A65E
    LDA $0438,Y                 ; A660
    CLC                         ; A663
    ADC #$80                    ; A664
    STA $04                     ; A666
    LDA $00                     ; A668
    CMP $04                     ; A66A
    BEQ B013_A698               ; A66C
    LDA $06E2                   ; A66E
    BNE B013_A698               ; A671
    LDA #$01                    ; A673
    STA $06E2                   ; A675
    LDA #$80                    ; A678
    STA $04A0,X                 ; A67A
    LDA #$00                    ; A67D
    STA $04A8,X                 ; A67F
    LDA #$00                    ; A682
    STA $04B0,X                 ; A684
    BCC B013_A698               ; A687
    LDA #$80                    ; A689
    STA $04A0,X                 ; A68B
    LDA #$FF                    ; A68E
    STA $04A8,X                 ; A690
    LDA #$FF                    ; A693
    STA $04B0,X                 ; A695
B013_A698:
    LDA $0420,X                 ; A698
    SEC                         ; A69B
    SBC $06CE                   ; A69C
    LDA $0428,X                 ; A69F
    SBC $06CF                   ; A6A2
    BEQ B013_A6BC               ; A6A5
    JSR ClearObject             ; A6A7
    LDA $0560,X                 ; A6AA
    SEC                         ; A6AD
    SBC #$80                    ; A6AE
    LSR A                       ; A6B0
    LSR A                       ; A6B1
    LSR A                       ; A6B2
    LSR A                       ; A6B3
    LSR A                       ; A6B4
    LSR A                       ; A6B5
    TAY                         ; A6B6
    LDA #$00                    ; A6B7
    STA $06E4,Y                 ; A6B9
B013_A6BC:
    RTS                         ; A6BC
B013_A6BD:
    .byte $BF,$A6,$C1,$A6,$C3,$A6,$CF,$A6,$3C,$04,$00,$00,$00,$00,$27,$28
    .byte $29,$2A
    LDA #$80                    ; A6CF
    STA $04C8,X                 ; A6D1
    LDA #$40                    ; A6D4
    STA $0448,X                 ; A6D6
    LDA #$80                    ; A6D9
    STA $0450,X                 ; A6DB
    JSR CheckAnimLastTick       ; A6DE
    BNE B013_A6EC               ; A6E1
    JSR ClearObject             ; A6E3
    LDA #$42                    ; A6E6
    JSR SetStateMajor           ; A6E8
    RTS                         ; A6EB
B013_A6EC:
    LDA $0468,X                 ; A6EC
    CLC                         ; A6EF
    ADC #$01                    ; A6F0
    CMP $0470,X                 ; A6F2
    BNE B013_A6FA               ; A6F5
    JSR PlaySfx3                ; A6F7
B013_A6FA:
    RTS                         ; A6FA
B013_A6FB:
    .byte $FD,$A6,$FF,$A6,$01,$A7,$0B,$A7,$C0,$02,$00,$00,$00,$00,$2F,$FF
    LDA #$80                    ; A70B
    STA $04C8,X                 ; A70D
    LDA $04B8,X                 ; A710
    ORA #$10                    ; A713
    STA $04B8,X                 ; A715
    LDA #$40                    ; A718
    STA $0448,X                 ; A71A
    LDA #$80                    ; A71D
    STA $0450,X                 ; A71F
    LDY #$00                    ; A722
B013_A724:
    LDA $06E4,Y                 ; A724
    BNE B013_A734               ; A727
    INY                         ; A729
    CPY #$04                    ; A72A
    BNE B013_A724               ; A72C
    LDA #$00                    ; A72E
    STA $0478,X                 ; A730
    RTS                         ; A733
B013_A734:
    LDA #$01                    ; A734
    STA $0478,X                 ; A736
    RTS                         ; A739
B013_A73A:
    .byte $3C,$A7,$3E,$A7,$40,$A7,$4A,$A7,$C0,$02,$00,$00,$00,$00,$30,$FF
    LDA #$80                    ; A74A
    STA $04C8,X                 ; A74C
    LDA $04B8,X                 ; A74F
    ORA #$10                    ; A752
    STA $04B8,X                 ; A754
    LDA #$40                    ; A757
    STA $0448,X                 ; A759
    LDA #$80                    ; A75C
    STA $0450,X                 ; A75E
    LDY #$00                    ; A761
B013_A763:
    LDA $06E4,Y                 ; A763
    BNE B013_A773               ; A766
    INY                         ; A768
    CPY #$04                    ; A769
    BNE B013_A763               ; A76B
    LDA #$00                    ; A76D
    STA $0478,X                 ; A76F
    RTS                         ; A772
B013_A773:
    LDA #$01                    ; A773
    STA $0478,X                 ; A775
    RTS                         ; A778
B013_A779:
    .byte $7B,$A7,$7D,$A7,$81,$A7,$1F,$A8,$A9,$A7,$10,$20,$00,$00,$00,$00
    .byte $34,$35,$36,$37,$38,$39,$3A,$3B,$3B,$3B,$3C,$3C,$3C,$3C,$3D,$3D
    .byte $3D,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E
    LDA #$80                    ; A7A9
    STA $04C8,X                 ; A7AB
    LDA $04B8,X                 ; A7AE
    ORA #$10                    ; A7B1
    STA $04B8,X                 ; A7B3
    LDA $0420,X                 ; A7B6
    SEC                         ; A7B9
    SBC $06CE                   ; A7BA
    LSR A                       ; A7BD
    LSR A                       ; A7BE
    LSR A                       ; A7BF
    STA $0478,X                 ; A7C0
    JSR MotorRallyProjectY      ; A7C3
    JSR MotorRallyProjectX      ; A7C6
    JSR MotorRallyApplyRoadCurve; A7C9
    LDA $04F0,X                 ; A7CC
    AND #$40                    ; A7CF
    BEQ B013_A7FA               ; A7D1
    JSR PlaySfx4                ; A7D3
    LDA $04F0,X                 ; A7D6
    AND #$3F                    ; A7D9
    TAY                         ; A7DB
    LDA #$07                    ; A7DC
    STA $0408,Y                 ; A7DE
    LDA $04B8,Y                 ; A7E1
    AND #$8F                    ; A7E4
    ORA #$80                    ; A7E6
    STA $04B8,Y                 ; A7E8
    LDA #$01                    ; A7EB
    STA $0408,X                 ; A7ED
    LDA $04B8,X                 ; A7F0
    AND #$8F                    ; A7F3
    ORA #$80                    ; A7F5
    STA $04B8,X                 ; A7F7
B013_A7FA:
    LDA $0420,X                 ; A7FA
    SEC                         ; A7FD
    SBC $06CE                   ; A7FE
    LDA $0428,X                 ; A801
    SBC $06CF                   ; A804
    BCS B013_A81E               ; A807
    JSR ClearObject             ; A809
    LDA $0560,X                 ; A80C
    SEC                         ; A80F
    SBC #$80                    ; A810
    LSR A                       ; A812
    LSR A                       ; A813
    LSR A                       ; A814
    LSR A                       ; A815
    LSR A                       ; A816
    LSR A                       ; A817
    TAY                         ; A818
    LDA #$00                    ; A819
    STA $06E4,Y                 ; A81B
B013_A81E:
    RTS                         ; A81E
    .byte $48,$A8,$10,$21,$00,$00,$00,$00,$34,$35,$36,$37,$38,$39,$3A,$3B
    .byte $3B,$3B,$3C,$3C,$3C,$3C,$3D,$3D,$3D,$3E,$3E,$3E,$3E,$3E,$3E,$3E
    .byte $3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$FF
    LDA #$80                    ; A848
    STA $04C8,X                 ; A84A
    LDA $04B8,X                 ; A84D
    ORA #$10                    ; A850
    STA $04B8,X                 ; A852
    LDA $0420,X                 ; A855
    SEC                         ; A858
    SBC $06CE                   ; A859
    LSR A                       ; A85C
    LSR A                       ; A85D
    LSR A                       ; A85E
    STA $0478,X                 ; A85F
    JSR MotorRallyProjectY      ; A862
    JSR MotorRallyProjectX      ; A865
    JSR MotorRallyApplyRoadCurve; A868
    LDY #$00                    ; A86B
    LDA $0478,Y                 ; A86D
    AND #$01                    ; A870
    BNE B013_A879               ; A872
    LDA #$20                    ; A874
    STA $0478,X                 ; A876
B013_A879:
    LDA $0408,Y                 ; A879
    CMP #$07                    ; A87C
    BEQ B013_A895               ; A87E
    JSR ClearObject             ; A880
    LDA $0560,X                 ; A883
    SEC                         ; A886
    SBC #$80                    ; A887
    LSR A                       ; A889
    LSR A                       ; A88A
    LSR A                       ; A88B
    LSR A                       ; A88C
    LSR A                       ; A88D
    LSR A                       ; A88E
    TAY                         ; A88F
    LDA #$00                    ; A890
    STA $06E4,Y                 ; A892
B013_A895:
    RTS                         ; A895
B013_A896:
    .byte $98,$A8,$9A,$A8,$9C,$A8,$A5,$A8,$80,$01,$00,$00,$00,$00,$31
    LDA $3D                     ; A8A5
    BNE B013_A8AD               ; A8A7
    JSR ClearObject             ; A8A9
    RTS                         ; A8AC
B013_A8AD:
    LDA #$80                    ; A8AD
    STA $04C8,X                 ; A8AF
    LDA #$60                    ; A8B2
    STA $0448,X                 ; A8B4
    LDA #$80                    ; A8B7
    STA $0450,X                 ; A8B9
    LDA $0458,X                 ; A8BC
    CMP #$FF                    ; A8BF
    BEQ B013_A8C7               ; A8C1
    LDA #$80                    ; A8C3
    STA $3D                     ; A8C5
B013_A8C7:
    RTS                         ; A8C7
MotorRallyMain:
    LDA $2D                     ; A8C8
    AND #$0F                    ; A8CA
    JSR JumpTableA              ; A8CC
    .word MotorRallyState0      ; A8CF
    .word MotorRallyState1      ; A8D1
    .word MotorRallyState2      ; A8D3
    .word MotorRallyState3      ; A8D5
    .word MotorRallyState4      ; A8D7
MotorRallyState0:
    LDA #$00                    ; A8D9
    STA $92                     ; A8DB
    LDA #$00                    ; A8DD
    STA $1E                     ; A8DF
    LDA #$00                    ; A8E1
    STA $51                     ; A8E3
    LDA #$00                    ; A8E5
    STA $54                     ; A8E7
    STA $55                     ; A8E9
    LDA #$03                    ; A8EB
    STA $4E                     ; A8ED
    JSR LoadStage               ; A8EF
    JSR PlaySubGameMusic        ; A8F2
    LDA #$41                    ; A8F5
    JSR SetStateMajor           ; A8F7
    LDA #$00                    ; A8FA
    STA $06C0                   ; A8FC
    LDA #$40                    ; A8FF
    STA $06C1                   ; A901
    LDA #$00                    ; A904
    STA $06C2                   ; A906
    STA $06C3                   ; A909
    LDA #$00                    ; A90C
    STA $06C4                   ; A90E
    STA $06C5                   ; A911
    LDA #$00                    ; A914
    STA $06C8                   ; A916
    LDA #$20                    ; A919
    STA $06C9                   ; A91B
    LDA #$00                    ; A91E
    STA $06CA                   ; A920
    LDA #$00                    ; A923
    STA $06CB                   ; A925
    LDA #$60                    ; A928
    STA $06C6                   ; A92A
    LDA #$80                    ; A92D
    STA $06C7                   ; A92F
    LDA #$00                    ; A932
    STA $06D0                   ; A934
    LDA #$00                    ; A937
    STA $06D1                   ; A939
    LDA #$00                    ; A93C
    STA $06D5                   ; A93E
    LDA #$00                    ; A941
    STA $06D6                   ; A943
    LDA #$00                    ; A946
    STA $06CE                   ; A948
    STA $06CF                   ; A94B
    STA $06DC                   ; A94E
    STA $06E1                   ; A951
    STA $06D4                   ; A954
    JSR MotorRallyScrollHorizon ; A957
    JSR MotorRallyBuildRoadLines; A95A
    LDA $065F                   ; A95D
    STA $0660                   ; A960
    LDA #$01                    ; A963
    STA $45                     ; A965
    LDA #$70                    ; A967
    STA $1F                     ; A969
    LDA #$21                    ; A96B
    STA $1C                     ; A96D
    LDA #$C0                    ; A96F
    STA $1D                     ; A971
    LDA #$00                    ; A973
    STA $22                     ; A975
    LDA #$00                    ; A977
    STA $23                     ; A979
    LDA $18                     ; A97B
    STA $20                     ; A97D
    LDA $19                     ; A97F
    STA $21                     ; A981
    LDA #$00                    ; A983
    STA $A0                     ; A985
    LDA #$00                    ; A987
    STA $A1                     ; A989
    LDA #$00                    ; A98B
    STA $A2                     ; A98D
    LDA #$00                    ; A98F
    STA $A3                     ; A991
    LDA #$01                    ; A993
    STA $A4                     ; A995
    LDA #$00                    ; A997
    STA $A5                     ; A999
    LDA #$00                    ; A99B
    STA $A6                     ; A99D
    LDA #$00                    ; A99F
    STA $A7                     ; A9A1
    LDA #$01                    ; A9A3
    STA $A8                     ; A9A5
    LDA #$00                    ; A9A7
    STA $A9                     ; A9A9
    LDA #$FF                    ; A9AB
    STA $AA                     ; A9AD
    LDA #$00                    ; A9AF
    STA $AB                     ; A9B1
    LDA #$03                    ; A9B3
    STA $AC                     ; A9B5
    LDA #$00                    ; A9B7
    STA $AD                     ; A9B9
    LDA #$01                    ; A9BB
    STA $AE                     ; A9BD
    LDA #$00                    ; A9BF
    STA $AF                     ; A9C1
    LDA #$A0                    ; A9C3
    STA $04                     ; A9C5
    LDA #$00                    ; A9C7
    STA $05                     ; A9C9
    JSR DoNothing               ; A9CB
    JSR SpawnObjectSlot0        ; A9CE
    LDA #$03                    ; A9D1
    STA $A0                     ; A9D3
    LDA #$00                    ; A9D5
    STA $A1                     ; A9D7
    LDA #$00                    ; A9D9
    STA $A2                     ; A9DB
    LDA #$00                    ; A9DD
    STA $A3                     ; A9DF
    LDA #$40                    ; A9E1
    STA $A4                     ; A9E3
    LDA #$00                    ; A9E5
    STA $A5                     ; A9E7
    LDA #$80                    ; A9E9
    STA $A6                     ; A9EB
    LDA #$00                    ; A9ED
    STA $A7                     ; A9EF
    LDA #$00                    ; A9F1
    STA $A8                     ; A9F3
    LDA #$00                    ; A9F5
    STA $A9                     ; A9F7
    LDA #$FF                    ; A9F9
    STA $AA                     ; A9FB
    LDA #$00                    ; A9FD
    STA $AB                     ; A9FF
    LDA #$03                    ; AA01
    STA $AC                     ; AA03
    LDA #$00                    ; AA05
    STA $AD                     ; AA07
    LDA #$82                    ; AA09
    STA $AE                     ; AA0B
    LDA #$00                    ; AA0D
    STA $AF                     ; AA0F
    LDA #$A0                    ; AA11
    STA $04                     ; AA13
    LDA #$00                    ; AA15
    STA $05                     ; AA17
    JSR DoNothing               ; AA19
    JSR SpawnObjectSlots1to5    ; AA1C
    JSR MotorRallyInitBikeParams; AA1F
    JSR MotorRallyInitCourse    ; AA22
    LDA #$80                    ; AA25
    STA $B7                     ; AA27
    RTS                         ; AA29
MotorRallyState1:
    LDA #$00                    ; AA2A
    STA $34                     ; AA2C
    STA $32                     ; AA2E
    JSR MotorRallyDrawTime      ; AA30
    JSR MotorRallyDrawDistance  ; AA33
    JSR MotorRallyDrawSpeed     ; AA36
    JSR MotorRallyDrawGauges    ; AA39
    JSR UpdateEngineSound       ; AA3C
    RTS                         ; AA3F
MotorRallyState2:
    LDX #$00                    ; AA40
    LDA $0578,X                 ; AA42
    STA $06D6                   ; AA45
    LDA $0450,X                 ; AA48
    SEC                         ; AA4B
    SBC #$80                    ; AA4C
    STA $06CA                   ; AA4E
    JSR MotorRallySpawnRoadsideObjects; AA51
    JSR MotorRallySpawnTraffic  ; AA54
    LDA $06CE                   ; AA57
    CLC                         ; AA5A
    ADC $06D6                   ; AA5B
    STA $06CE                   ; AA5E
    LDA $06CF                   ; AA61
    ADC #$00                    ; AA64
    STA $06CF                   ; AA66
    JSR MotorRallyCountDownTime ; AA69
    JSR MotorRallyCountDownDistance; AA6C
    JSR MotorRallyDrawTime      ; AA6F
    JSR MotorRallyDrawDistance  ; AA72
    JSR MotorRallyDrawSpeed     ; AA75
    JSR MotorRallyDrawGauges    ; AA78
    JSR MotorRallyScrollHorizon ; AA7B
    JSR MotorRallyBuildRoadLines; AA7E
    LDA $065F                   ; AA81
    STA $0660                   ; AA84
    JSR UpdateEngineSound       ; AA87
    LDA #$00                    ; AA8A
    STA $B7                     ; AA8C
    JSR HandlePause             ; AA8E
    RTS                         ; AA91
MotorRallyState3:
    LDA $34                     ; AA92
    AND #$7F                    ; AA94
    STA $34                     ; AA96
    LDX #$00                    ; AA98
    LDA $0578,X                 ; AA9A
    STA $06D6                   ; AA9D
    LDA $0450,X                 ; AAA0
    SEC                         ; AAA3
    SBC #$80                    ; AAA4
    STA $06CA                   ; AAA6
    JSR MotorRallySpawnRoadsideObjects; AAA9
    LDA $06CE                   ; AAAC
    CLC                         ; AAAF
    ADC $06D6                   ; AAB0
    STA $06CE                   ; AAB3
    LDA $06CF                   ; AAB6
    ADC #$00                    ; AAB9
    STA $06CF                   ; AABB
    JSR MotorRallyDrawTime      ; AABE
    JSR MotorRallyDrawDistance  ; AAC1
    JSR MotorRallyDrawSpeed     ; AAC4
    JSR MotorRallyDrawGauges    ; AAC7
    JSR MotorRallyScrollHorizon ; AACA
    JSR MotorRallyBuildRoadLines; AACD
    LDA $065F                   ; AAD0
    STA $0660                   ; AAD3
    JSR UpdateEngineSound       ; AAD6
    LDA #$00                    ; AAD9
    STA $B7                     ; AADB
    LDA $34                     ; AADD
    AND #$40                    ; AADF
    BEQ B013_AB0F               ; AAE1
    LDA #$FE                    ; AAE3
    STA $07CD                   ; AAE5
    LDY $92                     ; AAE8
    LDA a:$0093,Y               ; AAEA
    CLC                         ; AAED
    ADC #$01                    ; AAEE
    STA a:$0093,Y               ; AAF0
    LDA a:$0093,Y               ; AAF3
    CMP #$04                    ; AAF6
    LDA #$40                    ; AAF8
    BCC B013_AAFE               ; AAFA
    LDA #$30                    ; AAFC
B013_AAFE:
    JSR SetStateMajor           ; AAFE
    JSR ClearAllObjects         ; AB01
    JSR BlackOutPalette         ; AB04
    LDA #$00                    ; AB07
    STA $45                     ; AB09
    LDA #$FF                    ; AB0B
    STA $1F                     ; AB0D
B013_AB0F:
    RTS                         ; AB0F
MotorRallyState4:
    LDA $34                     ; AB10
    AND #$7F                    ; AB12
    STA $34                     ; AB14
    LDX #$00                    ; AB16
    LDA $0578,X                 ; AB18
    STA $06D6                   ; AB1B
    LDA $0450,X                 ; AB1E
    SEC                         ; AB21
    SBC #$80                    ; AB22
    STA $06CA                   ; AB24
    JSR MotorRallySpawnRoadsideObjects; AB27
    LDA $06CE                   ; AB2A
    CLC                         ; AB2D
    ADC $06D6                   ; AB2E
    STA $06CE                   ; AB31
    LDA $06CF                   ; AB34
    ADC #$00                    ; AB37
    STA $06CF                   ; AB39
    JSR MotorRallyDrawTime      ; AB3C
    JSR MotorRallyDrawDistance  ; AB3F
    JSR MotorRallyDrawSpeed     ; AB42
    JSR MotorRallyDrawGauges    ; AB45
    JSR MotorRallyScrollHorizon ; AB48
    JSR MotorRallyBuildRoadLines; AB4B
    LDA $065F                   ; AB4E
    STA $0660                   ; AB51
    JSR UpdateEngineSound       ; AB54
    LDA #$00                    ; AB57
    STA $B7                     ; AB59
    LDA $34                     ; AB5B
    AND #$40                    ; AB5D
    BEQ B013_AB79               ; AB5F
    LDA #$FE                    ; AB61
    STA $07CD                   ; AB63
    LDA #$30                    ; AB66
    JSR SetStateMajor           ; AB68
    JSR ClearAllObjects         ; AB6B
    JSR BlackOutPalette         ; AB6E
    LDA #$00                    ; AB71
    STA $45                     ; AB73
    LDA #$FF                    ; AB75
    STA $1F                     ; AB77
B013_AB79:
    RTS                         ; AB79
MotorRallyScrollHorizon:
; $06C3 moved by the curve step $06DF and line offset $0590, copied to $1A; nametable bit of $18 toggled on wrap
    LDA $06C2                   ; AB7A
    CLC                         ; AB7D
    ADC $06DF                   ; AB7E
    STA $06C2                   ; AB81
    LDA #$00                    ; AB84
    ADC #$00                    ; AB86
    STA $0F                     ; AB88
    LDA $06DD                   ; AB8A
    AND #$01                    ; AB8D
    BNE B013_ABA2               ; AB8F
    LDA $06C3                   ; AB91
    SEC                         ; AB94
    SBC $0F                     ; AB95
    STA $06C3                   ; AB97
    BCS B013_ABA2               ; AB9A
    LDA $18                     ; AB9C
    EOR #$01                    ; AB9E
    STA $18                     ; ABA0
B013_ABA2:
    LDA $06DD                   ; ABA2
    AND #$01                    ; ABA5
    BEQ B013_ABBA               ; ABA7
    LDA $06C3                   ; ABA9
    CLC                         ; ABAC
    ADC $0F                     ; ABAD
    STA $06C3                   ; ABAF
    BCC B013_ABBA               ; ABB2
    LDA $18                     ; ABB4
    EOR #$01                    ; ABB6
    STA $18                     ; ABB8
B013_ABBA:
    LDX #$00                    ; ABBA
    LDA $0590,X                 ; ABBC
    BMI B013_ABD3               ; ABBF
    LDA $06C3                   ; ABC1
    SEC                         ; ABC4
    SBC $0590,X                 ; ABC5
    STA $06C3                   ; ABC8
    BCS B013_ABD3               ; ABCB
    LDA $18                     ; ABCD
    EOR #$01                    ; ABCF
    STA $18                     ; ABD1
B013_ABD3:
    LDA $0590,X                 ; ABD3
    BPL B013_ABEC               ; ABD6
    LDA $0590,X                 ; ABD8
    EOR #$FF                    ; ABDB
    SEC                         ; ABDD
    ADC $06C3                   ; ABDE
    STA $06C3                   ; ABE1
    BCC B013_ABEC               ; ABE4
    LDA $18                     ; ABE6
    EOR #$01                    ; ABE8
    STA $18                     ; ABEA
B013_ABEC:
    LDA $06C3                   ; ABEC
    STA $1A                     ; ABEF
    LDA $06C4                   ; ABF1
    CLC                         ; ABF4
    ADC $06E0                   ; ABF5
    STA $06C4                   ; ABF8
    LDA #$00                    ; ABFB
    ADC #$00                    ; ABFD
    STA $0F                     ; ABFF
    LDA $06DE                   ; AC01
    AND #$08                    ; AC04
    BNE B013_AC1A               ; AC06
    LDA $06DE                   ; AC08
    AND #$01                    ; AC0B
    BNE B013_AC1A               ; AC0D
    LDA $06C5                   ; AC0F
    BEQ B013_AC1A               ; AC12
    SEC                         ; AC14
    SBC $0F                     ; AC15
    STA $06C5                   ; AC17
B013_AC1A:
    LDA $06DE                   ; AC1A
    AND #$08                    ; AC1D
    BNE B013_AC35               ; AC1F
    LDA $06DE                   ; AC21
    AND #$01                    ; AC24
    BEQ B013_AC35               ; AC26
    LDA $06C5                   ; AC28
    CMP #$10                    ; AC2B
    BCS B013_AC35               ; AC2D
    CLC                         ; AC2F
    ADC $0F                     ; AC30
    STA $06C5                   ; AC32
B013_AC35:
    LDA $06C5                   ; AC35
    STA $1B                     ; AC38
    RTS                         ; AC3A
MotorRallyBuildRoadLines:
; phase $06D5 += $06D6; fills $0640 (curve offset) and $0600 ($18 & $FC | pattern from the table at $AC73) for lines $06C8..$06C9
    LDA $06D5                   ; AC3B
    CLC                         ; AC3E
    ADC $06D6                   ; AC3F
    STA $06D5                   ; AC42
    LDA $06D5                   ; AC45
    AND #$0F                    ; AC48
    ASL A                       ; AC4A
    TAY                         ; AC4B
    LDA B013_AC73,Y             ; AC4C
    STA $02                     ; AC4F
    INY                         ; AC51
    LDA B013_AC73,Y             ; AC52
    STA $03                     ; AC55
    LDY #$00                    ; AC57
    LDX $06C8                   ; AC59
B013_AC5C:
    LDA $06CA                   ; AC5C
    STA $0640,Y                 ; AC5F
    LDA $18                     ; AC62
    AND #$FC                    ; AC64
    ORA ($02),Y                 ; AC66
    STA $0600,Y                 ; AC68
    INY                         ; AC6B
    INX                         ; AC6C
    CPX $06C9                   ; AC6D
    BNE B013_AC5C               ; AC70
    RTS                         ; AC72
B013_AC73:
    .addr B013_AC93             ; AC73
    .addr B013_ACB3             ; AC75
    .addr B013_ACD3             ; AC77
    .addr B013_ACF3             ; AC79
    .addr B013_AD13             ; AC7B
    .addr B013_AD33             ; AC7D
    .addr B013_AD53             ; AC7F
    .addr B013_AD73             ; AC81
    .addr B013_AD93             ; AC83
    .addr B013_ADB3             ; AC85
    .addr B013_ADD3             ; AC87
    .addr B013_ADF3             ; AC89
    .addr B013_AE13             ; AC8B
    .addr B013_AE33             ; AC8D
    .addr B013_AE53             ; AC8F
    .addr B013_AE73             ; AC91
B013_AC93:
    .byte $00,$00,$00,$00,$00,$00,$00,$03,$00,$03,$00,$03,$03,$00,$00,$01
    .byte $03,$00,$00,$00,$00,$03,$03,$03,$03,$00,$00,$00,$00,$00,$00,$00
B013_ACB3:
    .byte $00,$00,$00,$00,$00,$00,$00,$03,$00,$03,$00,$03,$03,$00,$00,$01
    .byte $03,$00,$00,$00,$00,$03,$03,$03,$03,$03,$00,$00,$00,$00,$00,$00
B013_ACD3:
    .byte $00,$03,$00,$00,$00,$00,$00,$03,$00,$03,$00,$03,$03,$00,$00,$01
    .byte $03,$03,$00,$00,$00,$00,$03,$03,$03,$03,$03,$00,$00,$00,$00,$00
B013_ACF3:
    .byte $00,$03,$00,$00,$00,$00,$00,$03,$00,$03,$00,$03,$03,$00,$00,$01
    .byte $03,$03,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$00,$00,$00,$00
B013_AD13:
    .byte $00,$03,$00,$03,$00,$00,$00,$03,$00,$03,$00,$00,$03,$00,$00,$00
    .byte $03,$03,$03,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$00,$00,$00
B013_AD33:
    .byte $00,$03,$00,$03,$00,$00,$03,$03,$00,$03,$00,$00,$03,$03,$00,$00
    .byte $03,$03,$03,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$00,$00,$00
B013_AD53:
    .byte $00,$03,$00,$03,$00,$00,$03,$03,$00,$03,$03,$00,$03,$03,$00,$00
    .byte $03,$03,$03,$03,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$00,$00
B013_AD73:
    .byte $00,$03,$00,$03,$00,$00,$03,$03,$00,$03,$03,$00,$03,$03,$00,$00
    .byte $00,$03,$03,$03,$00,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$00
B013_AD93:
    .byte $03,$03,$03,$03,$03,$03,$03,$00,$03,$00,$03,$00,$00,$03,$03,$00
    .byte $00,$03,$03,$03,$03,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$01
B013_ADB3:
    .byte $03,$03,$03,$03,$03,$03,$03,$00,$03,$00,$03,$00,$00,$03,$03,$00
    .byte $00,$03,$03,$03,$03,$00,$00,$00,$00,$00,$03,$03,$03,$03,$03,$01
B013_ADD3:
    .byte $03,$00,$03,$03,$03,$03,$03,$00,$03,$00,$03,$00,$00,$03,$03,$00
    .byte $00,$00,$03,$03,$03,$03,$00,$00,$00,$00,$00,$03,$03,$03,$03,$01
B013_ADF3:
    .byte $03,$00,$03,$03,$03,$03,$03,$00,$03,$00,$03,$00,$00,$03,$03,$00
    .byte $00,$00,$03,$03,$03,$03,$00,$00,$00,$00,$00,$00,$03,$03,$03,$01
B013_AE13:
    .byte $03,$00,$03,$00,$03,$03,$03,$00,$03,$00,$03,$03,$00,$03,$03,$01
    .byte $00,$00,$00,$03,$03,$03,$03,$00,$00,$00,$00,$00,$00,$03,$03,$01
B013_AE33:
    .byte $03,$00,$03,$00,$03,$03,$00,$00,$03,$00,$03,$03,$00,$00,$03,$01
    .byte $00,$00,$00,$03,$03,$03,$03,$00,$00,$00,$00,$00,$00,$03,$03,$01
B013_AE53:
    .byte $03,$00,$03,$00,$03,$03,$00,$00,$03,$00,$00,$03,$00,$00,$03,$01
    .byte $00,$00,$00,$00,$03,$03,$03,$03,$00,$00,$00,$00,$00,$00,$03,$01
B013_AE73:
    .byte $03,$00,$03,$00,$03,$03,$00,$00,$03,$00,$00,$03,$00,$00,$03,$01
    .byte $03,$00,$00,$00,$03,$03,$03,$03,$03,$00,$00,$00,$00,$00,$00,$01
MotorRallyProjectX:
; screen X $0450 = signed X ($0438/$0440) divided by the distance (Y $0420 - $06CE) through $AFFD, + $80
    LDA $0440,X                 ; AE93
    ASL A                       ; AE96
    LDA $0438,X                 ; AE97
    EOR $0440,X                 ; AE9A
    ADC #$00                    ; AE9D
    STA $01                     ; AE9F
    LDA $0420,X                 ; AEA1
    SEC                         ; AEA4
    SBC $06CE                   ; AEA5
    STA $00                     ; AEA8
    JSR MotorRallyPerspectiveDivide; AEAA
    EOR $0440,X                 ; AEAD
    CLC                         ; AEB0
    ADC #$80                    ; AEB1
    STA $0450,X                 ; AEB3
    RTS                         ; AEB6
MotorRallyApplyRoadCurve:
; shifts screen X $0450 by the per-line curve table $0640 (index ($0448-$70)/2 + $06C8); a shift of $80 or more puts the object back to Y $06CE/$06CF-1
    LDA $0448,X                 ; AEB7
    SEC                         ; AEBA
    SBC #$70                    ; AEBB
    LSR A                       ; AEBD
    CLC                         ; AEBE
    ADC $06C8                   ; AEBF
    TAY                         ; AEC2
    LDA $0450,X                 ; AEC3
    PHA                         ; AEC6
    SEC                         ; AEC7
    SBC $0640,Y                 ; AEC8
    STA $0450,X                 ; AECB
    PLA                         ; AECE
    SEC                         ; AECF
    SBC $0450,X                 ; AED0
    BCS B013_AED7               ; AED3
    EOR #$FF                    ; AED5
B013_AED7:
    CMP #$80                    ; AED7
    BCC B013_AEEA               ; AED9
    LDA $06CE                   ; AEDB
    STA $0420,X                 ; AEDE
    LDA $06CF                   ; AEE1
    SEC                         ; AEE4
    SBC #$01                    ; AEE5
    STA $0428,X                 ; AEE7
B013_AEEA:
    RTS                         ; AEEA
MotorRallyProjectY:
; screen Y $0448 from the row table $AEFD indexed by distance (Y $0420 - $06CE)
    LDA $0420,X                 ; AEEB
    SEC                         ; AEEE
    SBC $06CE                   ; AEEF
    TAY                         ; AEF2
    LDA B013_AEFD,Y             ; AEF3
    CLC                         ; AEF6
    ADC #$68                    ; AEF7
    STA $0448,X                 ; AEF9
    RTS                         ; AEFC
B013_AEFD:
    .byte $48,$45,$43,$41,$40,$3E,$3C,$3B,$39,$38,$36,$35,$34,$33,$32,$31
    .byte $30,$2F,$2E,$2D,$2C,$2B,$2A,$29,$29,$28,$27,$27,$26,$25,$25,$24
    .byte $24,$23,$22,$22,$21,$21,$20,$20,$20,$1F,$1F,$1E,$1E,$1D,$1D,$1D
    .byte $1C,$1C,$1C,$1B,$1B,$1B,$1A,$1A,$1A,$19,$19,$19,$19,$18,$18,$18
    .byte $18,$17,$17,$17,$17,$16,$16,$16,$16,$15,$15,$15,$15,$15,$14,$14
    .byte $14,$14,$14,$14,$13,$13,$13,$13,$13,$13,$12,$12,$12,$12,$12,$12
    .byte $12,$11,$11,$11,$11,$11,$11,$11,$10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D
    .byte $0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
    .byte $0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A
    .byte $0A,$0A,$0A,$0A,$0A,$0A,$0A,$09,$09,$09,$09,$09,$09,$09,$09,$09
    .byte $09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09
    .byte $09,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
MotorRallyPerspectiveDivide:
; 16-step long division: ($01 * 256) / ($00 * 8 + 256), result in A
    LDA $00                     ; AFFD
    STA $06                     ; AFFF
    LDA #$00                    ; B001
    STA $07                     ; B003
    LDA #$00                    ; B005
    STA $00                     ; B007
    STA $02                     ; B009
    STA $03                     ; B00B
    ASL $06                     ; B00D
    ROL $07                     ; B00F
    ASL $06                     ; B011
    ROL $07                     ; B013
    ASL $06                     ; B015
    ROL $07                     ; B017
    INC $07                     ; B019
    LDY #$10                    ; B01B
B013_B01D:
    ASL $00                     ; B01D
    ROL $01                     ; B01F
    ROL $02                     ; B021
    ROL $03                     ; B023
    LDA $03                     ; B025
    CMP $07                     ; B027
    BCC B013_B042               ; B029
    BNE B013_B033               ; B02B
    LDA $02                     ; B02D
    CMP $06                     ; B02F
    BCC B013_B042               ; B031
B013_B033:
    LDA $02                     ; B033
    SEC                         ; B035
    SBC $06                     ; B036
    STA $02                     ; B038
    LDA $03                     ; B03A
    SBC $07                     ; B03C
    STA $03                     ; B03E
    INC $00                     ; B040
B013_B042:
    DEY                         ; B042
    BNE B013_B01D               ; B043
    LDA $00                     ; B045
    RTS                         ; B047
MotorRallyInitBikeParams:
; max speed $06D7=5, accel $06D8=2, steer $06D9=0, brake $06DA=$20
    LDA #$05                    ; B048
    STA $06D7                   ; B04A
    LDA #$02                    ; B04D
    STA $06D8                   ; B04F
    LDA #$00                    ; B052
    STA $06D9                   ; B054
    LDA #$20                    ; B057
    STA $06DA                   ; B059
    RTS                         ; B05C
MotorRallyInitCourse:
; coast $06DB=4; per-course values from $B6B9 (index by $93,$92) into $06CC/$06CD and the distance digits $06EF..
    LDA #$04                    ; B05D
    STA $06DB                   ; B05F
    LDY $92                     ; B062
    LDA a:$0093,Y               ; B064
    ASL A                       ; B067
    STA $0F                     ; B068
    ASL A                       ; B06A
    ASL A                       ; B06B
    CLC                         ; B06C
    ADC $0F                     ; B06D
    TAY                         ; B06F
    LDA B013_B6B9,Y             ; B070
    STA $06CC                   ; B073
    INY                         ; B076
    LDA B013_B6B9,Y             ; B077
    STA $06CD                   ; B07A
    LDA #$00                    ; B07D
    STA $06EE                   ; B07F
    INY                         ; B082
    LDA B013_B6B9,Y             ; B083
    STA $06EF                   ; B086
    INY                         ; B089
    LDA B013_B6B9,Y             ; B08A
    STA $06F0                   ; B08D
    INY                         ; B090
    LDA B013_B6B9,Y             ; B091
    STA $06F1                   ; B094
    INY                         ; B097
    LDA B013_B6B9,Y             ; B098
    STA $06F2                   ; B09B
    LDA #$00                    ; B09E
    STA $06F3                   ; B0A0
    LDA #$00                    ; B0A3
    STA $06E9                   ; B0A5
    INY                         ; B0A8
    LDA B013_B6B9,Y             ; B0A9
    STA $06EA                   ; B0AC
    INY                         ; B0AF
    LDA B013_B6B9,Y             ; B0B0
    STA $06EB                   ; B0B3
    INY                         ; B0B6
    LDA B013_B6B9,Y             ; B0B7
    STA $06EC                   ; B0BA
    INY                         ; B0BD
    LDA B013_B6B9,Y             ; B0BE
    STA $06ED                   ; B0C1
    LDA #$00                    ; B0C4
    STA $06E4                   ; B0C6
    STA $06E5                   ; B0C9
    STA $06E6                   ; B0CC
    STA $06E7                   ; B0CF
    RTS                         ; B0D2
MotorRallySpawnRoadsideObjects:
; calls $B0DB and $B168
    JSR MotorRallySpawnLeftObject; B0D3
    JSR MotorRallySpawnRightObject; B0D6
    RTS                         ; B0D9
B013_B0DA:
    RTS                         ; B0DA
MotorRallySpawnLeftObject:
; when $06CF reaches index $06E1 (and $06CE bit 7 set): next entry of the course list via $B6E1 / $B1F4, spawned at X $0078 ahead of the camera, SpawnObjectSlots1to5
    LDA $06E1                   ; B0DB
    CMP $06CF                   ; B0DE
    BNE B013_B0DA               ; B0E1
    LDA $06CE                   ; B0E3
    AND #$80                    ; B0E6
    BEQ B013_B0DA               ; B0E8
    LDY $92                     ; B0EA
    LDA a:$0093,Y               ; B0EC
    ASL A                       ; B0EF
    ASL A                       ; B0F0
    PHA                         ; B0F1
    CLC                         ; B0F2
    ADC #$00                    ; B0F3
    TAY                         ; B0F5
    LDA B013_B6E1,Y             ; B0F6
    STA $04                     ; B0F9
    LDA B013_B6E1+1,Y           ; B0FB
    STA $05                     ; B0FE
    LDA $06E1                   ; B100
    INC $06E1                   ; B103
    TAY                         ; B106
    PLA                         ; B107
    CLC                         ; B108
    ADC ($04),Y                 ; B109
    TAY                         ; B10B
    LDA B013_B1F4,Y             ; B10C
    CMP #$FF                    ; B10F
    BEQ B013_B0DA               ; B111
    STA $A0                     ; B113
    LDA #$00                    ; B115
    STA $A1                     ; B117
    LDA #$00                    ; B119
    STA $A2                     ; B11B
    LDA #$00                    ; B11D
    STA $A3                     ; B11F
    LDA $06CE                   ; B121
    CLC                         ; B124
    ADC #$FF                    ; B125
    STA $A4                     ; B127
    LDA $06CF                   ; B129
    ADC #$00                    ; B12C
    STA $A5                     ; B12E
    LDA #$78                    ; B130
    STA $A6                     ; B132
    LDA #$00                    ; B134
    STA $A7                     ; B136
    LDA #$00                    ; B138
    STA $A8                     ; B13A
    LDA #$00                    ; B13C
    STA $A9                     ; B13E
    LDA #$FF                    ; B140
    STA $AA                     ; B142
    LDA #$00                    ; B144
    STA $AB                     ; B146
    LDA #$03                    ; B148
    STA $AC                     ; B14A
    LDA #$00                    ; B14C
    STA $AD                     ; B14E
    LDA #$49                    ; B150
    STA $AE                     ; B152
    LDA #$00                    ; B154
    STA $AF                     ; B156
    LDA #$A0                    ; B158
    STA $04                     ; B15A
    LDA #$00                    ; B15C
    STA $05                     ; B15E
    JSR DoNothing               ; B160
    JSR SpawnObjectSlots1to5    ; B163
    RTS                         ; B166
B013_B167:
    RTS                         ; B167
MotorRallySpawnRightObject:
; same for index $06D4 (with $06CE bit 7 clear), X $0088
    LDA $06D4                   ; B168
    CMP $06CF                   ; B16B
    BNE B013_B167               ; B16E
    LDA $06CE                   ; B170
    AND #$80                    ; B173
    BNE B013_B167               ; B175
    LDY $92                     ; B177
    LDA a:$0093,Y               ; B179
    ASL A                       ; B17C
    ASL A                       ; B17D
    PHA                         ; B17E
    CLC                         ; B17F
    ADC #$02                    ; B180
    TAY                         ; B182
    LDA B013_B6E1,Y             ; B183
    STA $04                     ; B186
    LDA B013_B6E1+1,Y           ; B188
    STA $05                     ; B18B
    LDA $06D4                   ; B18D
    INC $06D4                   ; B190
    TAY                         ; B193
    PLA                         ; B194
    CLC                         ; B195
    ADC ($04),Y                 ; B196
    TAY                         ; B198
    LDA B013_B1F4,Y             ; B199
    CMP #$FF                    ; B19C
    BEQ B013_B167               ; B19E
    STA $A0                     ; B1A0
    LDA #$00                    ; B1A2
    STA $A1                     ; B1A4
    LDA #$00                    ; B1A6
    STA $A2                     ; B1A8
    LDA #$00                    ; B1AA
    STA $A3                     ; B1AC
    LDA $06CE                   ; B1AE
    CLC                         ; B1B1
    ADC #$FF                    ; B1B2
    STA $A4                     ; B1B4
    LDA $06CF                   ; B1B6
    ADC #$00                    ; B1B9
    STA $A5                     ; B1BB
    LDA #$88                    ; B1BD
    STA $A6                     ; B1BF
    LDA #$FF                    ; B1C1
    STA $A7                     ; B1C3
    LDA #$00                    ; B1C5
    STA $A8                     ; B1C7
    LDA #$00                    ; B1C9
    STA $A9                     ; B1CB
    LDA #$FF                    ; B1CD
    STA $AA                     ; B1CF
    LDA #$00                    ; B1D1
    STA $AB                     ; B1D3
    LDA #$03                    ; B1D5
    STA $AC                     ; B1D7
    LDA #$00                    ; B1D9
    STA $AD                     ; B1DB
    LDA #$49                    ; B1DD
    STA $AE                     ; B1DF
    LDA #$00                    ; B1E1
    STA $AF                     ; B1E3
    LDA #$A0                    ; B1E5
    STA $04                     ; B1E7
    LDA #$00                    ; B1E9
    STA $05                     ; B1EB
    JSR DoNothing               ; B1ED
    JSR SpawnObjectSlots1to5    ; B1F0
    RTS                         ; B1F3
B013_B1F4:
    .byte $FF,$01,$01,$01,$FF,$01,$01,$01,$FF,$01,$01,$01,$FF,$01,$01,$01
B013_B204:
    RTS                         ; B204
MotorRallySpawnTraffic:
; timer $06E3 reloaded from the per-course table $B303; spawns an object one line ahead of $06CE
    LDA #$00                    ; B205
    STA $06E2                   ; B207
    LDA $06E3                   ; B20A
    BEQ B013_B214               ; B20D
    DEC $06E3                   ; B20F
    BNE B013_B204               ; B212
B013_B214:
    LDY $92                     ; B214
    LDA a:$0093,Y               ; B216
    TAY                         ; B219
    LDA B013_B303,Y             ; B21A
    STA $06E3                   ; B21D
    LDA $3E                     ; B220
    CMP #$C0                    ; B222
    LDA #$02                    ; B224
    BCC B013_B243               ; B226
    LDA $06F2                   ; B228
    BNE B013_B236               ; B22B
    LDA $06F1                   ; B22D
    CMP #$04                    ; B230
    LDA #$02                    ; B232
    BCC B013_B236               ; B234
B013_B236:
    LDX #$00                    ; B236
    LDA $0490,X                 ; B238
    CMP #$03                    ; B23B
    LDA #$02                    ; B23D
    BCC B013_B243               ; B23F
    LDA #$06                    ; B241
B013_B243:
    STA $A0                     ; B243
    LDA #$00                    ; B245
    STA $A1                     ; B247
    LDA #$00                    ; B249
    STA $A2                     ; B24B
    LDA #$00                    ; B24D
    STA $A3                     ; B24F
    LDA $06CE                   ; B251
    CLC                         ; B254
    ADC #$FF                    ; B255
    STA $A4                     ; B257
    LDA $06CF                   ; B259
    ADC #$00                    ; B25C
    STA $A5                     ; B25E
    LDX #$00                    ; B260
    LDA $0490,X                 ; B262
    CMP #$03                    ; B265
    BCS B013_B278               ; B267
    LDA $06CE                   ; B269
    CLC                         ; B26C
    ADC #$04                    ; B26D
    STA $A4                     ; B26F
    LDA $06CF                   ; B271
    ADC #$00                    ; B274
    STA $A5                     ; B276
B013_B278:
    LDA $3E                     ; B278
    AND #$03                    ; B27A
    ASL A                       ; B27C
    TAY                         ; B27D
    LDA $0490,X                 ; B27E
    CMP #$03                    ; B281
    BCS B013_B28C               ; B283
    LDA $0440,X                 ; B285
    AND #$01                    ; B288
    ASL A                       ; B28A
    TAY                         ; B28B
B013_B28C:
    LDA B013_B2FB,Y             ; B28C
    STA $A6                     ; B28F
    INY                         ; B291
    LDA B013_B2FB,Y             ; B292
    STA $A7                     ; B295
    LDA #$02                    ; B297
    STA $A8                     ; B299
    LDA #$00                    ; B29B
    STA $A9                     ; B29D
    LDA #$FF                    ; B29F
    STA $AA                     ; B2A1
    LDA #$00                    ; B2A3
    STA $AB                     ; B2A5
    LDA #$03                    ; B2A7
    STA $AC                     ; B2A9
    LDA #$00                    ; B2AB
    STA $AD                     ; B2AD
    LDY $92                     ; B2AF
    LDA a:$0093,Y               ; B2B1
    TAY                         ; B2B4
    LDA B013_B30B,Y             ; B2B5
    STA $0F                     ; B2B8
    LDY #$00                    ; B2BA
B013_B2BC:
    LDA $06E4,Y                 ; B2BC
    BEQ B013_B2C7               ; B2BF
    INY                         ; B2C1
    CPY $0F                     ; B2C2
    BNE B013_B2BC               ; B2C4
    RTS                         ; B2C6
B013_B2C7:
    TYA                         ; B2C7
    ASL A                       ; B2C8
    ASL A                       ; B2C9
    ASL A                       ; B2CA
    ASL A                       ; B2CB
    ASL A                       ; B2CC
    ASL A                       ; B2CD
    CLC                         ; B2CE
    ADC #$81                    ; B2CF
    STA $06E4,Y                 ; B2D1
    STA $AE                     ; B2D4
    LDY $92                     ; B2D6
    LDA a:$0093,Y               ; B2D8
    TAY                         ; B2DB
    LDA $3E                     ; B2DC
    CMP B013_B307,Y             ; B2DE
    LDA #$00                    ; B2E1
    BCC B013_B2E7               ; B2E3
    LDA #$01                    ; B2E5
B013_B2E7:
    STA $AF                     ; B2E7
    LDA #$A0                    ; B2E9
    STA $04                     ; B2EB
    LDA #$00                    ; B2ED
    STA $05                     ; B2EF
    JSR DoNothing               ; B2F1
    JSR SpawnObjectSlots1to5    ; B2F4
    JSR RandomNext              ; B2F7
    RTS                         ; B2FA
B013_B2FB:
    .byte $D0,$FF,$30,$00,$F0,$FF,$10,$00
B013_B303:
    .byte $A0,$80,$60,$40
B013_B307:
    .byte $80,$60,$40,$20
B013_B30B:
    .byte $01,$01,$02,$02
MotorRallyCountDownTime:
; 60-frame counter $06E9 then clock digits $06EA..$06ED (9/5/...); at 00:00 spawns object type 4
    LDA $06EA                   ; B30F
    ORA $06EB                   ; B312
    ORA $06EC                   ; B315
    ORA $06ED                   ; B318
    BEQ B013_B368               ; B31B
    LDA $06E9                   ; B31D
    SEC                         ; B320
    SBC #$01                    ; B321
    STA $06E9                   ; B323
    BCS B013_B367               ; B326
    CLC                         ; B328
    ADC #$3C                    ; B329
    STA $06E9                   ; B32B
    LDA $06EA                   ; B32E
    SEC                         ; B331
    SBC #$01                    ; B332
    STA $06EA                   ; B334
    BCS B013_B367               ; B337
    LDA #$09                    ; B339
    STA $06EA                   ; B33B
    LDA $06EB                   ; B33E
    SEC                         ; B341
    SBC #$01                    ; B342
    STA $06EB                   ; B344
    BCS B013_B367               ; B347
    LDA #$05                    ; B349
    STA $06EB                   ; B34B
    LDA $06EC                   ; B34E
    SEC                         ; B351
    SBC #$01                    ; B352
    STA $06EC                   ; B354
    BCS B013_B367               ; B357
    LDA #$09                    ; B359
    STA $06EC                   ; B35B
    LDA $06ED                   ; B35E
    SEC                         ; B361
    SBC #$01                    ; B362
    STA $06ED                   ; B364
B013_B367:
    RTS                         ; B367
B013_B368:
    LDA #$04                    ; B368
    STA $A0                     ; B36A
    LDA #$00                    ; B36C
    STA $A1                     ; B36E
    LDA #$00                    ; B370
    STA $A2                     ; B372
    LDA #$00                    ; B374
    STA $A3                     ; B376
    LDA #$40                    ; B378
    STA $A4                     ; B37A
    LDA #$00                    ; B37C
    STA $A5                     ; B37E
    LDA #$80                    ; B380
    STA $A6                     ; B382
    LDA #$00                    ; B384
    STA $A7                     ; B386
    LDA #$00                    ; B388
    STA $A8                     ; B38A
    LDA #$00                    ; B38C
    STA $A9                     ; B38E
    LDA #$FF                    ; B390
    STA $AA                     ; B392
    LDA #$00                    ; B394
    STA $AB                     ; B396
    LDA #$03                    ; B398
    STA $AC                     ; B39A
    LDA #$00                    ; B39C
    STA $AD                     ; B39E
    LDA #$81                    ; B3A0
    STA $AE                     ; B3A2
    LDA #$00                    ; B3A4
    STA $AF                     ; B3A6
    LDA #$A0                    ; B3A8
    STA $04                     ; B3AA
    LDA #$00                    ; B3AC
    STA $05                     ; B3AE
    JSR DoNothing               ; B3B0
    JSR SpawnObjectSlots1to5    ; B3B3
    LDA #$40                    ; B3B6
    STA $24                     ; B3B8
    LDA #$44                    ; B3BA
    JSR SetStateMajor           ; B3BC
    RTS                         ; B3BF
MotorRallyCountDownDistance:
; $06EE -= $06D6 (mod 7), then decimal digits $06EF..$06F3 count down
    LDA $06EF                   ; B3C0
    ORA $06F0                   ; B3C3
    ORA $06F1                   ; B3C6
    ORA $06F2                   ; B3C9
    ORA $06F3                   ; B3CC
    BEQ B013_B42D               ; B3CF
    LDA $06EE                   ; B3D1
    SEC                         ; B3D4
    SBC $06D6                   ; B3D5
    STA $06EE                   ; B3D8
    BCS B013_B42C               ; B3DB
    CLC                         ; B3DD
    ADC #$07                    ; B3DE
    STA $06EE                   ; B3E0
    LDA $06EF                   ; B3E3
    SEC                         ; B3E6
    SBC #$01                    ; B3E7
    STA $06EF                   ; B3E9
    BCS B013_B42C               ; B3EC
    LDA #$09                    ; B3EE
    STA $06EF                   ; B3F0
    LDA $06F0                   ; B3F3
    SEC                         ; B3F6
    SBC #$01                    ; B3F7
    STA $06F0                   ; B3F9
    BCS B013_B42C               ; B3FC
    LDA #$09                    ; B3FE
    STA $06F0                   ; B400
    LDA $06F1                   ; B403
    SEC                         ; B406
    SBC #$01                    ; B407
    STA $06F1                   ; B409
    BCS B013_B42C               ; B40C
    LDA #$09                    ; B40E
    STA $06F1                   ; B410
    LDA $06F2                   ; B413
    SEC                         ; B416
    SBC #$01                    ; B417
    STA $06F2                   ; B419
    BCS B013_B42C               ; B41C
    LDA #$09                    ; B41E
    STA $06F2                   ; B420
    LDA $06F3                   ; B423
    SEC                         ; B426
    SBC #$01                    ; B427
    STA $06F3                   ; B429
B013_B42C:
    RTS                         ; B42C
B013_B42D:
    LDA #$05                    ; B42D
    STA $A0                     ; B42F
    LDA #$00                    ; B431
    STA $A1                     ; B433
    LDA #$00                    ; B435
    STA $A2                     ; B437
    LDA #$00                    ; B439
    STA $A3                     ; B43B
    LDA #$40                    ; B43D
    STA $A4                     ; B43F
    LDA #$00                    ; B441
    STA $A5                     ; B443
    LDA #$80                    ; B445
    STA $A6                     ; B447
    LDA #$00                    ; B449
    STA $A7                     ; B44B
    LDA #$00                    ; B44D
    STA $A8                     ; B44F
    LDA #$00                    ; B451
    STA $A9                     ; B453
    LDA #$FF                    ; B455
    STA $AA                     ; B457
    LDA #$00                    ; B459
    STA $AB                     ; B45B
    LDA #$03                    ; B45D
    STA $AC                     ; B45F
    LDA #$00                    ; B461
    STA $AD                     ; B463
    LDA #$81                    ; B465
    STA $AE                     ; B467
    LDA #$00                    ; B469
    STA $AF                     ; B46B
    LDA #$A0                    ; B46D
    STA $04                     ; B46F
    LDA #$00                    ; B471
    STA $05                     ; B473
    JSR DoNothing               ; B475
    JSR SpawnObjectSlots1to5    ; B478
    LDA #$40                    ; B47B
    STA $24                     ; B47D
    LDA #$43                    ; B47F
    JSR SetStateMajor           ; B481
    RTS                         ; B484
MotorRallyGetSpeedDigits:
; player speed Y / 8 into $B1 (old in $B0), split into hundreds $0F, tens $11, ones $10
    LDA $B1                     ; B485
    STA $B0                     ; B487
    LDX #$00                    ; B489
    LDA $0490,X                 ; B48B
    STA $01                     ; B48E
    LDA $0488,X                 ; B490
    STA $00                     ; B493
    LSR $01                     ; B495
    ROR $00                     ; B497
    LSR $01                     ; B499
    ROR $00                     ; B49B
    LSR $01                     ; B49D
    ROR $00                     ; B49F
    LDA $00                     ; B4A1
    STA $B1                     ; B4A3
    LDA #$00                    ; B4A5
    STA $0F                     ; B4A7
    STA $11                     ; B4A9
    STA $10                     ; B4AB
B013_B4AD:
    LDA $00                     ; B4AD
    CMP #$64                    ; B4AF
    BCC B013_B4BD               ; B4B1
    SEC                         ; B4B3
    SBC #$64                    ; B4B4
    STA $00                     ; B4B6
    INC $0F                     ; B4B8
    JMP B013_B4AD               ; B4BA
B013_B4BD:
    LDA $00                     ; B4BD
    CMP #$0A                    ; B4BF
    BCC B013_B4CD               ; B4C1
    SEC                         ; B4C3
    SBC #$0A                    ; B4C4
    STA $00                     ; B4C6
    INC $11                     ; B4C8
    JMP B013_B4BD               ; B4CA
B013_B4CD:
    LDA $00                     ; B4CD
    STA $10                     ; B4CF
    RTS                         ; B4D1
B013_B4D2:
    RTS                         ; B4D2
MotorRallyDrawTime:
; frame phase 0: queues 4 tiles at $2EEA from digits $06ED,$06EC,colon,$06EB
    LDA $24                     ; B4D3
    AND #$03                    ; B4D5
    CMP #$00                    ; B4D7
    BNE B013_B4D2               ; B4D9
    LDY $92                     ; B4DB
    LDA a:$0093,Y               ; B4DD
    ASL A                       ; B4E0
    TAY                         ; B4E1
    LDA B013_B68E,Y             ; B4E2
    STA $04                     ; B4E5
    INY                         ; B4E7
    LDA B013_B68E,Y             ; B4E8
    STA $05                     ; B4EB
    LDX $2B                     ; B4ED
    LDA #$2E                    ; B4EF
    STA $0300,X                 ; B4F1
    INX                         ; B4F4
    LDA #$EA                    ; B4F5
    STA $0300,X                 ; B4F7
    INX                         ; B4FA
    LDA #$44                    ; B4FB
    STA $0300,X                 ; B4FD
    INX                         ; B500
    LDY $06ED                   ; B501
    LDA ($04),Y                 ; B504
    STA $0300,X                 ; B506
    INX                         ; B509
    LDY $06EC                   ; B50A
    LDA ($04),Y                 ; B50D
    STA $0300,X                 ; B50F
    INX                         ; B512
    LDY #$0A                    ; B513
    LDA ($04),Y                 ; B515
    STA $0300,X                 ; B517
    INX                         ; B51A
    LDY $06EB                   ; B51B
    LDA ($04),Y                 ; B51E
    STA $0300,X                 ; B520
    INX                         ; B523
    LDY $06EA                   ; B524
    LDA ($04),Y                 ; B527
    STA $0300,X                 ; B529
    INX                         ; B52C
    STX $2B                     ; B52D
    RTS                         ; B52F
B013_B530:
    RTS                         ; B530
MotorRallyDrawDistance:
; frame phase 1: queues tiles at $2EF0 from $06F3..$06F0
    LDA $24                     ; B531
    AND #$03                    ; B533
    CMP #$01                    ; B535
    BNE B013_B530               ; B537
    LDY $92                     ; B539
    LDA a:$0093,Y               ; B53B
    ASL A                       ; B53E
    TAY                         ; B53F
    LDA B013_B68E,Y             ; B540
    STA $04                     ; B543
    INY                         ; B545
    LDA B013_B68E,Y             ; B546
    STA $05                     ; B549
    LDX $2B                     ; B54B
    LDA #$2E                    ; B54D
    STA $0300,X                 ; B54F
    INX                         ; B552
    LDA #$F0                    ; B553
    STA $0300,X                 ; B555
    INX                         ; B558
    LDA #$44                    ; B559
    STA $0300,X                 ; B55B
    INX                         ; B55E
    LDY $06F3                   ; B55F
    LDA ($04),Y                 ; B562
    STA $0300,X                 ; B564
    INX                         ; B567
    LDY $06F2                   ; B568
    LDA ($04),Y                 ; B56B
    STA $0300,X                 ; B56D
    INX                         ; B570
    LDY $06F1                   ; B571
    LDA ($04),Y                 ; B574
    STA $0300,X                 ; B576
    INX                         ; B579
    LDY $06F0                   ; B57A
    LDA ($04),Y                 ; B57D
    STA $0300,X                 ; B57F
    INX                         ; B582
    LDY $06EF                   ; B583
    LDA ($04),Y                 ; B586
    STA $0300,X                 ; B588
    INX                         ; B58B
    STX $2B                     ; B58C
    RTS                         ; B58E
MotorRallyDrawSpeed:
; frame phase 2: MotorRallyGetSpeedDigits, queues 3 digits at $2F4C
    LDA $24                     ; B58F
    AND #$03                    ; B591
    CMP #$02                    ; B593
    BNE B013_B5DA               ; B595
    JSR MotorRallyGetSpeedDigits; B597
    LDY $92                     ; B59A
    LDA a:$0093,Y               ; B59C
    ASL A                       ; B59F
    TAY                         ; B5A0
    LDA B013_B68E,Y             ; B5A1
    STA $04                     ; B5A4
    INY                         ; B5A6
    LDA B013_B68E,Y             ; B5A7
    STA $05                     ; B5AA
    LDX $2B                     ; B5AC
    LDA #$2F                    ; B5AE
    STA $0300,X                 ; B5B0
    INX                         ; B5B3
    LDA #$4C                    ; B5B4
    STA $0300,X                 ; B5B6
    INX                         ; B5B9
    LDA #$42                    ; B5BA
    STA $0300,X                 ; B5BC
    INX                         ; B5BF
    LDY $0F                     ; B5C0
    LDA ($04),Y                 ; B5C2
    STA $0300,X                 ; B5C4
    INX                         ; B5C7
    LDY $11                     ; B5C8
    LDA ($04),Y                 ; B5CA
    STA $0300,X                 ; B5CC
    INX                         ; B5CF
    LDY $10                     ; B5D0
    LDA ($04),Y                 ; B5D2
    STA $0300,X                 ; B5D4
    INX                         ; B5D7
    STX $2B                     ; B5D8
B013_B5DA:
    RTS                         ; B5DA
B013_B5DB:
    RTS                         ; B5DB
MotorRallyDrawGauges:
; frame phase 3: queues a vertical column at $2F23 or $2F39 (alternating) with random heights
    LDA $24                     ; B5DC
    AND #$03                    ; B5DE
    CMP #$03                    ; B5E0
    BNE B013_B5DB               ; B5E2
    LDY $92                     ; B5E4
    LDA a:$0093,Y               ; B5E6
    ASL A                       ; B5E9
    TAY                         ; B5EA
    LDA B013_B6A1,Y             ; B5EB
    STA $04                     ; B5EE
    INY                         ; B5F0
    LDA B013_B6A1,Y             ; B5F1
    STA $05                     ; B5F4
    LDX $2B                     ; B5F6
    LDA $3E                     ; B5F8
    AND #$07                    ; B5FA
    ASL A                       ; B5FC
    TAY                         ; B5FD
    JSR RandomNext              ; B5FE
    LDA #$2F                    ; B601
    STA $0300,X                 ; B603
    INX                         ; B606
    LDA $24                     ; B607
    AND #$04                    ; B609
    BEQ B013_B60F               ; B60B
    LDA #$16                    ; B60D
B013_B60F:
    CLC                         ; B60F
    ADC #$23                    ; B610
    STA $0300,X                 ; B612
    INX                         ; B615
    LDA #$81                    ; B616
    STA $0300,X                 ; B618
    INX                         ; B61B
    LDA ($04),Y                 ; B61C
    STA $0300,X                 ; B61E
    INX                         ; B621
    INY                         ; B622
    LDA ($04),Y                 ; B623
    STA $0300,X                 ; B625
    INX                         ; B628
    LDA $3E                     ; B629
    AND #$07                    ; B62B
    ASL A                       ; B62D
    TAY                         ; B62E
    JSR RandomNext              ; B62F
    LDA #$2F                    ; B632
    STA $0300,X                 ; B634
    INX                         ; B637
    LDA $24                     ; B638
    AND #$04                    ; B63A
    BEQ B013_B640               ; B63C
    LDA #$16                    ; B63E
B013_B640:
    CLC                         ; B640
    ADC #$24                    ; B641
    STA $0300,X                 ; B643
    INX                         ; B646
    LDA #$81                    ; B647
    STA $0300,X                 ; B649
    INX                         ; B64C
    LDA ($04),Y                 ; B64D
    STA $0300,X                 ; B64F
    INX                         ; B652
    INY                         ; B653
    LDA ($04),Y                 ; B654
    STA $0300,X                 ; B656
    INX                         ; B659
    LDA $3E                     ; B65A
    AND #$07                    ; B65C
    ASL A                       ; B65E
    TAY                         ; B65F
    JSR RandomNext              ; B660
    LDA #$2F                    ; B663
    STA $0300,X                 ; B665
    INX                         ; B668
    LDA $24                     ; B669
    AND #$04                    ; B66B
    BEQ B013_B671               ; B66D
    LDA #$16                    ; B66F
B013_B671:
    CLC                         ; B671
    ADC #$25                    ; B672
    STA $0300,X                 ; B674
    INX                         ; B677
    LDA #$81                    ; B678
    STA $0300,X                 ; B67A
    INX                         ; B67D
    LDA ($04),Y                 ; B67E
    STA $0300,X                 ; B680
    INX                         ; B683
    INY                         ; B684
    LDA ($04),Y                 ; B685
    STA $0300,X                 ; B687
    INX                         ; B68A
    STX $2B                     ; B68B
    RTS                         ; B68D
B013_B68E:
    .addr B013_B696             ; B68E
    .addr B013_B696             ; B690
    .addr B013_B696             ; B692
    .addr B013_B696             ; B694
B013_B696:
    .byte $14,$15,$16,$17,$18,$1A,$1B,$1C,$1D,$1E,$48
B013_B6A1:
    .addr B013_B6A9             ; B6A1
    .addr B013_B6A9             ; B6A3
    .addr B013_B6A9             ; B6A5
    .addr B013_B6A9             ; B6A7
B013_B6A9:
    .byte $44,$44,$44,$33,$44,$34,$44,$35,$44,$43,$33,$43,$34,$43,$35,$43
B013_B6B9:
    .byte $80,$70,$08,$01,$01,$04,$08,$00,$02,$00,$80,$70,$08,$01,$01,$04
    .byte $08,$00,$02,$00,$80,$70,$08,$01,$01,$04,$08,$00,$02,$00,$80,$70
    .byte $08,$01,$01,$04,$08,$00,$02,$00
B013_B6E1:
    .addr B013_B6F1             ; B6E1
    .addr B013_B7F1             ; B6E3
    .addr B013_B8F1             ; B6E5
    .addr B013_B9F1             ; B6E7
    .addr B013_BAF1             ; B6E9
    .addr B013_BBF1             ; B6EB
    .addr B013_BCF1             ; B6ED
    .addr B013_BDF1             ; B6EF
B013_B6F1:
    .byte $02,$03,$01,$01,$02,$03,$02,$00,$00,$02,$02,$02,$02,$03,$01,$03
    .byte $02,$00,$02,$00,$01,$03,$00,$02,$01,$01,$03,$02,$03,$00,$02,$02
    .byte $01,$02,$03,$03,$03,$02,$03,$01,$00,$02,$00,$00,$00,$02,$00,$01
    .byte $03,$03,$00,$00,$00,$03,$01,$02,$01,$00,$01,$01,$02,$03,$00,$02
    .byte $01,$03,$00,$03,$01,$01,$02,$02,$03,$02,$03,$02,$00,$03,$00,$00
    .byte $01,$00,$01,$01,$02,$00,$00,$02,$01,$03,$03,$03,$02,$00,$02,$03
    .byte $03,$01,$03,$00,$03,$01,$03,$03,$02,$02,$03,$03,$03,$02,$03,$02
    .byte $00,$02,$01,$03,$01,$01,$00,$02,$01,$01,$03,$00,$01,$00,$00,$03
    .byte $02,$01,$02,$02,$01,$01,$02,$00,$00,$01,$00,$02,$00,$01,$01,$02
    .byte $00,$02,$00,$02,$00,$02,$03,$02,$00,$03,$03,$00,$02,$03,$02,$01
    .byte $02,$03,$03,$00,$03,$02,$02,$01,$02,$00,$02,$01,$03,$01,$00,$00
    .byte $02,$03,$01,$03,$00,$01,$03,$02,$02,$01,$00,$00,$01,$00,$03,$01
    .byte $00,$02,$03,$00,$02,$00,$00,$03,$02,$02,$00,$03,$00,$01,$02,$00
    .byte $02,$02,$02,$00,$00,$03,$01,$02,$03,$02,$02,$02,$03,$00,$01,$03
    .byte $03,$03,$01,$01,$01,$02,$00,$00,$02,$00,$03,$00,$00,$03,$01,$02
    .byte $02,$03,$01,$03,$00,$03,$01,$02,$00,$02,$00,$00,$03,$02,$02,$03
B013_B7F1:
    .byte $03,$01,$03,$03,$00,$01,$02,$01,$02,$01,$03,$00,$02,$03,$03,$02
    .byte $00,$01,$03,$02,$00,$03,$03,$03,$03,$03,$03,$00,$01,$03,$03,$01
    .byte $01,$01,$03,$02,$00,$00,$02,$02,$00,$02,$00,$03,$03,$02,$01,$00
    .byte $03,$00,$00,$03,$01,$03,$02,$03,$03,$02,$00,$00,$02,$02,$03,$01
    .byte $03,$02,$02,$02,$00,$03,$03,$00,$02,$02,$02,$01,$02,$00,$02,$00
    .byte $00,$01,$03,$00,$02,$00,$00,$00,$01,$02,$01,$03,$01,$00,$00,$00
    .byte $00,$01,$00,$00,$00,$00,$03,$01,$03,$02,$00,$03,$03,$00,$00,$03
    .byte $02,$00,$01,$03,$00,$02,$03,$00,$03,$00,$03,$00,$02,$00,$00,$00
    .byte $01,$02,$01,$02,$01,$01,$00,$03,$00,$02,$03,$03,$02,$03,$01,$03
    .byte $01,$00,$03,$03,$01,$00,$00,$01,$00,$03,$01,$01,$02,$03,$00,$02
    .byte $00,$00,$01,$01,$01,$02,$03,$01,$00,$01,$03,$02,$00,$00,$02,$01
    .byte $01,$02,$03,$00,$03,$02,$03,$01,$01,$01,$01,$01,$03,$01,$00,$03
    .byte $00,$03,$03,$01,$03,$00,$03,$02,$03,$00,$00,$01,$00,$00,$03,$02
    .byte $03,$02,$02,$02,$02,$02,$03,$02,$01,$02,$01,$00,$00,$01,$00,$01
    .byte $01,$00,$00,$03,$00,$03,$02,$00,$01,$02,$02,$02,$02,$03,$00,$00
    .byte $02,$03,$03,$01,$00,$02,$02,$03,$00,$03,$02,$02,$02,$00,$00,$02
B013_B8F1:
    .byte $00,$03,$01,$01,$02,$02,$02,$02,$03,$00,$00,$03,$03,$00,$00,$01
    .byte $02,$01,$00,$01,$03,$02,$02,$00,$02,$00,$00,$03,$03,$01,$03,$00
    .byte $00,$03,$03,$01,$00,$01,$00,$00,$00,$02,$00,$02,$02,$03,$01,$03
    .byte $00,$01,$03,$02,$03,$03,$00,$01,$00,$00,$03,$03,$02,$01,$03,$01
    .byte $01,$01,$01,$02,$03,$02,$00,$02,$01,$03,$00,$01,$03,$01,$01,$00
    .byte $03,$03,$01,$00,$02,$00,$00,$02,$01,$00,$02,$02,$00,$03,$02,$00
    .byte $00,$01,$02,$03,$01,$02,$02,$00,$01,$03,$01,$02,$03,$02,$01,$03
    .byte $03,$02,$02,$03,$02,$03,$02,$03,$02,$03,$03,$00,$03,$00,$01,$01
    .byte $00,$02,$01,$02,$00,$00,$02,$02,$00,$03,$03,$03,$01,$01,$00,$00
    .byte $01,$03,$02,$03,$03,$01,$01,$00,$01,$02,$00,$02,$01,$00,$03,$03
    .byte $01,$00,$03,$02,$00,$02,$03,$00,$02,$03,$01,$03,$01,$03,$00,$03
    .byte $00,$01,$00,$01,$03,$00,$02,$01,$00,$01,$02,$02,$02,$02,$02,$00
    .byte $00,$00,$00,$03,$03,$00,$02,$02,$00,$02,$00,$02,$03,$03,$03,$00
    .byte $00,$01,$01,$03,$00,$00,$01,$02,$03,$03,$00,$02,$00,$03,$00,$03
    .byte $00,$02,$00,$01,$03,$03,$03,$00,$01,$01,$01,$00,$00,$02,$03,$03
    .byte $02,$02,$01,$03,$01,$00,$02,$00,$00,$00,$00,$00,$01,$02,$02,$00
B013_B9F1:
    .byte $01,$01,$02,$00,$00,$03,$02,$03,$01,$03,$02,$01,$03,$00,$02,$00
    .byte $01,$01,$00,$03,$03,$01,$01,$01,$01,$01,$00,$02,$01,$00,$00,$00
    .byte $00,$02,$03,$00,$00,$03,$03,$01,$01,$01,$03,$01,$01,$00,$01,$03
    .byte $01,$02,$02,$01,$00,$03,$02,$02,$02,$02,$02,$02,$02,$00,$02,$01
    .byte $00,$00,$00,$01,$01,$00,$01,$00,$00,$03,$02,$00,$01,$03,$03,$00
    .byte $02,$00,$03,$03,$03,$01,$00,$00,$01,$02,$00,$02,$02,$03,$03,$00
    .byte $01,$00,$03,$03,$03,$01,$01,$02,$02,$00,$01,$02,$03,$00,$02,$03
    .byte $01,$00,$02,$03,$01,$03,$00,$01,$00,$02,$03,$01,$01,$00,$01,$01
    .byte $03,$02,$00,$02,$00,$03,$03,$01,$03,$01,$02,$00,$03,$00,$00,$01
    .byte $01,$01,$00,$00,$00,$03,$02,$03,$02,$02,$02,$02,$01,$00,$02,$01
    .byte $03,$01,$01,$03,$02,$01,$03,$03,$00,$01,$03,$00,$02,$02,$02,$00
    .byte $03,$00,$01,$02,$03,$02,$02,$01,$00,$01,$03,$03,$00,$03,$03,$02
    .byte $00,$01,$00,$00,$00,$00,$01,$02,$00,$00,$01,$03,$03,$03,$00,$02
    .byte $02,$00,$01,$01,$02,$03,$00,$02,$01,$03,$00,$03,$01,$00,$00,$02
    .byte $02,$00,$03,$02,$03,$00,$01,$01,$00,$00,$03,$02,$02,$02,$02,$01
    .byte $02,$02,$00,$01,$02,$03,$03,$00,$01,$01,$02,$02,$01,$00,$00,$03
B013_BAF1:
    .byte $02,$03,$00,$02,$02,$00,$02,$00,$03,$03,$03,$03,$00,$00,$03,$03
    .byte $03,$02,$01,$02,$02,$01,$00,$02,$00,$03,$01,$00,$02,$02,$01,$03
    .byte $03,$01,$00,$03,$01,$01,$01,$02,$01,$01,$03,$00,$00,$01,$01,$02
    .byte $02,$03,$02,$00,$02,$03,$03,$00,$03,$00,$01,$01,$03,$03,$01,$00
    .byte $02,$03,$02,$00,$00,$02,$02,$01,$02,$03,$00,$00,$02,$00,$02,$00
    .byte $02,$01,$01,$03,$03,$01,$00,$02,$01,$01,$01,$02,$01,$02,$01,$00
    .byte $01,$00,$00,$03,$00,$00,$01,$00,$03,$01,$02,$02,$03,$02,$03,$00
    .byte $03,$02,$02,$03,$00,$00,$03,$00,$03,$01,$02,$01,$02,$00,$01,$02
    .byte $02,$02,$00,$03,$00,$02,$01,$03,$03,$02,$01,$00,$02,$02,$00,$02
    .byte $02,$03,$03,$00,$01,$00,$03,$02,$03,$01,$01,$03,$01,$01,$01,$02
    .byte $01,$01,$03,$03,$01,$01,$00,$03,$02,$02,$00,$01,$03,$01,$00,$02
    .byte $02,$03,$03,$03,$02,$00,$02,$00,$03,$01,$00,$00,$02,$00,$00,$00
    .byte $00,$03,$01,$01,$01,$01,$00,$02,$01,$03,$01,$01,$02,$02,$01,$00
    .byte $03,$00,$01,$02,$00,$01,$02,$02,$03,$00,$03,$01,$02,$02,$00,$00
    .byte $01,$01,$02,$00,$02,$01,$02,$01,$03,$03,$02,$00,$00,$02,$01,$00
    .byte $01,$02,$02,$03,$02,$02,$00,$01,$01,$02,$00,$00,$00,$02,$03,$02
B013_BBF1:
    .byte $03,$01,$01,$00,$00,$01,$02,$00,$00,$02,$00,$02,$00,$00,$01,$02
    .byte $01,$02,$02,$00,$01,$00,$03,$03,$03,$00,$01,$03,$00,$01,$02,$02
    .byte $03,$03,$00,$01,$01,$02,$03,$00,$01,$01,$03,$03,$03,$02,$01,$02
    .byte $03,$00,$01,$03,$00,$03,$01,$01,$00,$02,$00,$00,$03,$02,$00,$00
    .byte $00,$03,$01,$03,$03,$00,$03,$03,$01,$03,$02,$03,$00,$01,$00,$00
    .byte $01,$03,$02,$02,$03,$02,$00,$00,$01,$03,$03,$01,$00,$02,$03,$00
    .byte $02,$03,$01,$03,$01,$02,$00,$03,$00,$01,$03,$02,$03,$03,$00,$00
    .byte $01,$00,$03,$03,$02,$01,$02,$03,$01,$00,$02,$01,$03,$00,$01,$03
    .byte $01,$02,$00,$03,$00,$01,$03,$02,$03,$03,$00,$00,$00,$00,$03,$03
    .byte $02,$02,$02,$01,$02,$01,$01,$01,$00,$01,$03,$00,$01,$01,$00,$03
    .byte $02,$02,$01,$00,$03,$01,$00,$02,$01,$00,$02,$02,$00,$03,$02,$03
    .byte $00,$02,$00,$00,$02,$02,$01,$00,$03,$01,$01,$02,$00,$01,$02,$02
    .byte $00,$00,$02,$03,$02,$01,$03,$02,$02,$01,$01,$02,$02,$01,$01,$02
    .byte $00,$03,$01,$00,$02,$03,$00,$03,$01,$00,$03,$02,$03,$03,$03,$02
    .byte $00,$03,$01,$02,$02,$01,$03,$01,$02,$01,$01,$02,$02,$02,$00,$02
    .byte $01,$02,$01,$01,$03,$01,$00,$01,$02,$03,$02,$02,$03,$00,$01,$01
B013_BCF1:
    .byte $00,$00,$03,$02,$01,$02,$02,$01,$02,$01,$01,$00,$01,$01,$02,$01
    .byte $00,$02,$03,$03,$00,$00,$03,$00,$02,$02,$02,$01,$02,$03,$02,$01
    .byte $02,$02,$00,$00,$02,$00,$02,$01,$01,$01,$03,$02,$02,$02,$01,$01
    .byte $03,$01,$00,$02,$01,$03,$03,$03,$02,$00,$03,$00,$03,$01,$00,$00
    .byte $02,$02,$03,$03,$02,$02,$00,$01,$00,$00,$01,$02,$01,$02,$03,$00
    .byte $00,$00,$00,$02,$03,$02,$01,$02,$01,$02,$00,$01,$03,$02,$01,$01
    .byte $02,$03,$02,$02,$03,$01,$00,$01,$01,$02,$00,$02,$03,$01,$01,$01
    .byte $03,$01,$03,$03,$01,$02,$00,$01,$03,$03,$02,$01,$00,$00,$02,$03
    .byte $00,$02,$03,$03,$00,$00,$01,$01,$02,$00,$03,$01,$03,$02,$03,$00
    .byte $02,$00,$01,$01,$03,$03,$02,$00,$01,$00,$02,$00,$00,$02,$02,$00
    .byte $00,$03,$03,$01,$01,$00,$01,$01,$03,$02,$00,$03,$01,$02,$00,$00
    .byte $03,$00,$01,$01,$02,$00,$01,$03,$02,$01,$02,$03,$03,$02,$03,$03
    .byte $00,$01,$02,$00,$03,$01,$02,$01,$02,$03,$01,$03,$01,$01,$02,$03
    .byte $02,$02,$01,$01,$00,$02,$02,$03,$02,$01,$02,$00,$03,$01,$03,$00
    .byte $02,$00,$00,$00,$01,$02,$01,$02,$01,$00,$03,$03,$00,$02,$03,$00
    .byte $01,$02,$03,$03,$00,$00,$01,$02,$02,$00,$00,$01,$02,$02,$03,$03
B013_BDF1:
    .byte $01,$02,$00,$01,$03,$00,$02,$02,$00,$00,$02,$02,$01,$01,$00,$00
    .byte $02,$03,$00,$01,$03,$03,$02,$01,$01,$03,$02,$00,$00,$02,$03,$00
    .byte $02,$00,$00,$03,$02,$02,$00,$02,$01,$00,$02,$01,$01,$03,$01,$01
    .byte $00,$01,$00,$01,$03,$03,$00,$01,$03,$02,$01,$03,$03,$00,$03,$00
    .byte $00,$01,$02,$02,$01,$00,$01,$03,$02,$00,$03,$02,$02,$00,$01,$00
    .byte $00,$02,$02,$01,$03,$03,$01,$00,$01,$00,$02,$00,$01,$01,$03,$01
    .byte $03,$03,$03,$02,$00,$00,$03,$03,$02,$03,$00,$02,$03,$03,$02,$01
    .byte $00,$03,$00,$03,$03,$03,$03,$00,$02,$02,$02,$01,$02,$01,$02,$00
    .byte $03,$02,$03,$03,$00,$00,$03,$00,$02,$01,$03,$01,$01,$01,$02,$01
    .byte $03,$03,$00,$02,$00,$00,$03,$03,$02,$00,$00,$01,$00,$03,$01,$01
    .byte $01,$03,$01,$02,$00,$00,$01,$01,$01,$00,$02,$03,$02,$01,$02,$02
    .byte $02,$03,$03,$02,$01,$02,$01,$03,$02,$01,$02,$00,$01,$03,$00,$01
    .byte $00,$02,$03,$01,$00,$01,$01,$01,$03,$01,$02,$01,$01,$00,$02,$01
    .byte $03,$02,$01,$03,$03,$00,$00,$03,$00,$01,$02,$02,$00,$02,$03,$02
    .byte $01,$02,$03,$02,$00,$03,$02,$02,$01,$03,$02,$01,$02,$01,$02,$03
    .byte $01,$02,$01,$01,$00,$03,$02,$02,$03,$01,$02,$03,$02,$00,$02,$02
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
