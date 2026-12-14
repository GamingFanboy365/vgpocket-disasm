; Quick Shot -- bank $081, file $102000-$103FFF, CPU $A000-$BFFF
; code 5880 bytes, CPU data 899, graphics 0, untouched 2177
.segment "BANK_081"

    .byte $02
B081_A001:
    .addr B081_A019             ; A001
    .addr B081_A04F             ; A003
    .addr B081_A099             ; A005
    .addr B081_A0D9             ; A007
    .addr B081_A16B             ; A009
    .addr B081_A17D             ; A00B
; data region $10200D-$10200E (table): bank 081 $A001: object type pointer 6 (the second shot type, spawned by SpawnPlayerShot with $058A = 1), read by EVTCVTFun ($E94A)
    .addr B081_A19E             ; A00D
    .addr B081_A1BF             ; A00F
; data region $102011-$102012 (table): bank 081 $A001: object type pointer 8 (dropped by kind-4 creatures: $B4B9[4] = 8 in DropFromColumn), read by EVTCVTFun ($E94A)
    .addr B081_A1DD             ; A011
    .addr B081_A1FB             ; A013
    .addr B081_A257             ; A015
    .addr B081_A27F             ; A017
B081_A019:
    .addr B081_A01B             ; A019
B081_A01B:
    .addr B081_A01D             ; A01B
B081_A01D:
    .addr B081_A01F             ; A01D
B081_A01F:
    .addr RunTitleCursorStart   ; A01F
    .byte $10,$04,$00,$00,$00,$00,$0A,$FF,$0A,$FF
RunTitleCursorStart:
; handler of object type 0 (title cursor on START): A clears it and starts the game (state $43); Right moves the cursor (MoveTitleCursorRight)
    LDA PadPressed              ; A02B
    AND #$80                    ; A02D
    BEQ B081_A03A               ; A02F
    JSR ClearObject             ; A031
    LDA #$43                    ; A034
    JSR SetStateMajor           ; A036
    RTS                         ; A039
B081_A03A:
    LDA PadPressed              ; A03A
    AND #$01                    ; A03C
    BEQ B081_A04E               ; A03E
    LDA #$15                    ; A040
    STA $0D1F                   ; A042
    JSR MoveTitleCursorRight    ; A045
    LDA #$00                    ; A048
    STA $05B1                   ; A04A
    RTS                         ; A04D
B081_A04E:
    RTS                         ; A04E
B081_A04F:
    .addr B081_A051             ; A04F
B081_A051:
    .addr B081_A053             ; A051
B081_A053:
    .addr B081_A055             ; A053
B081_A055:
    .addr RunTitleCursorScore   ; A055
    .byte $10,$04,$00,$00,$00,$00,$0B,$FF,$0B,$FF
RunTitleCursorScore:
; handler of object type 1 (cursor on SCORE): A clears it and goes to state $48 (top scores); Right moves the cursor
    LDA PadPressed              ; A061
    AND #$80                    ; A063
    BEQ B081_A070               ; A065
    JSR ClearObject             ; A067
    LDA #$48                    ; A06A
    JSR SetStateMajor           ; A06C
    RTS                         ; A06F
B081_A070:
    LDA PadPressed              ; A070
    AND #$01                    ; A072
    BEQ B081_A084               ; A074
    LDA #$15                    ; A076
    STA $0D1F                   ; A078
    JSR MoveTitleCursorRight    ; A07B
    LDA #$00                    ; A07E
    STA $05B1                   ; A080
    RTS                         ; A083
B081_A084:
    LDA PadPressed              ; A084
    AND #$02                    ; A086
    BEQ B081_A098               ; A088
    LDA #$15                    ; A08A
    STA $0D1F                   ; A08C
    JSR MoveTitleCursorLeft     ; A08F
    LDA #$00                    ; A092
    STA $05B1                   ; A094
    RTS                         ; A097
B081_A098:
    RTS                         ; A098
B081_A099:
    .addr B081_A09B             ; A099
B081_A09B:
    .addr B081_A09D             ; A09B
B081_A09D:
    .addr B081_A09F             ; A09D
B081_A09F:
    .addr B081_A0AB             ; A09F
    .byte $10,$04,$00,$00,$00,$00,$0C,$FF,$0C,$FF
B081_A0AB:
    LDA PadPressed              ; A0AB
    AND #$80                    ; A0AD
    BEQ B081_A0B5               ; A0AF
    JMP ReturnToMenu            ; A0B1
    .byte $60
B081_A0B5:
    LDA PadPressed              ; A0B5
    AND #$01                    ; A0B7
    BEQ B081_A0C4               ; A0B9
    JSR MoveTitleCursorRight    ; A0BB
    LDA #$00                    ; A0BE
    STA $05B1                   ; A0C0
    RTS                         ; A0C3
B081_A0C4:
    LDA PadPressed              ; A0C4
    AND #$02                    ; A0C6
    BEQ B081_A0D8               ; A0C8
    LDA #$15                    ; A0CA
    STA $0D1F                   ; A0CC
    JSR MoveTitleCursorLeft     ; A0CF
    LDA #$00                    ; A0D2
    STA $05B1                   ; A0D4
    RTS                         ; A0D7
B081_A0D8:
    RTS                         ; A0D8
B081_A0D9:
    .addr B081_A0DB             ; A0D9
B081_A0DB:
    .addr B081_A0DD             ; A0DB
B081_A0DD:
    .addr B081_A0DF             ; A0DD
B081_A0DF:
    .addr RunPlayer             ; A0DF
    .byte $20,$01,$00,$00,$00,$00,$00
RunPlayer:
; handler of object type 3: a hit by an object of collision class 3 ($09ED & $0F; class 4 never seen) ends it (SpawnPlayerDeathObject, sound $10); Right/Left set X speed +2/-2 within $0C-$EF; A calls TryFireShot
    LDA #$00                    ; A0E8
    STA $0921,X                 ; A0EA
    STA $0932,X                 ; A0ED
    STA $0943,X                 ; A0F0
    STA $0954,X                 ; A0F3
    STA $0965,X                 ; A0F6
    STA $0976,X                 ; A0F9
    STA $0888,X                 ; A0FC
B081_A0FF:
    LDA $09FE,X                 ; A0FF
B081_A102:
    AND #$40                    ; A102
    BEQ B081_A11C               ; A104
    STX $05A0                   ; A106
    LDA $09FE,X                 ; A109
    AND #$3F                    ; A10C
    TAY                         ; A10E
    LDA $09ED,Y                 ; A10F
    AND #$0F                    ; A112
    CMP #$03                    ; A114
    BEQ B081_A156               ; A116
    CMP #$04                    ; A118
    BEQ B081_A156               ; A11A
B081_A11C:
    LDA PadHeld                 ; A11C
    AND #$01                    ; A11E
    BEQ B081_A134               ; A120
    LDA $0877,X                 ; A122
    CMP #$F0                    ; A125
    BCS B081_A134               ; A127
    LDA #$02                    ; A129
    STA $0965,X                 ; A12B
    LDA #$00                    ; A12E
    STA $0976,X                 ; A130
    RTS                         ; A133
B081_A134:
    LDA PadHeld                 ; A134
    AND #$02                    ; A136
    BEQ B081_A14C               ; A138
    LDA $0877,X                 ; A13A
    CMP #$0C                    ; A13D
    BCC B081_A14C               ; A13F
    LDA #$FE                    ; A141
    STA $0965,X                 ; A143
    LDA #$FF                    ; A146
    STA $0976,X                 ; A148
    RTS                         ; A14B
B081_A14C:
    LDA PadPressed              ; A14C
    AND #$80                    ; A14E
    BEQ B081_A155               ; A150
    JSR TryFireShot             ; A152
B081_A155:
    RTS                         ; A155
B081_A156:
    TYA                         ; A156
    TAX                         ; A157
    JSR ClearObject             ; A158
    LDA $05A0                   ; A15B
    TAX                         ; A15E
    JSR ClearObject             ; A15F
    LDA #$10                    ; A162
    STA $0D1F                   ; A164
    JSR SpawnPlayerDeathObject  ; A167
    RTS                         ; A16A
B081_A16B:
    .addr B081_A16D             ; A16B
B081_A16D:
    .addr B081_A16F             ; A16D
B081_A16F:
    .addr B081_A171             ; A16F
B081_A171:
    .addr B081_A17C             ; A171
    .byte $10,$03,$00,$00,$00,$00,$02,$03,$04
B081_A17C:
    RTS                         ; A17C
B081_A17D:
    .addr B081_A17F             ; A17D
B081_A17F:
    .addr B081_A181             ; A17F
B081_A181:
    .addr B081_A183             ; A181
B081_A183:
    .addr RunPlayerShot         ; A183
    .byte $10,$01,$80,$FB,$00,$00,$05
RunPlayerShot:
; handler of object type 5 (moves up): above Y $18 it is freed ($0588 - 1), else CheckShotHitsFormation
    LDA $0844,X                 ; A18C
    CMP #$18                    ; A18F
    BCS B081_A19A               ; A191
    JSR ClearObject             ; A193
    DEC $0588                   ; A196
    RTS                         ; A199
B081_A19A:
    JSR CheckShotHitsFormation  ; A19A
    RTS                         ; A19D
B081_A19E:
    .byte $A0
; data region $10219F-$1021AC (table): bank 081 $A19E: object type 6 records (word chain to the handler, tick, frame count, speed and frame list = frame 6), read by EVTCVTFun ($E93E); laid out like type 5 at $A17D, whose same bytes the recordings read
    .byte $A1,$A2,$A1,$A4,$A1,$AD,$A1,$10,$01,$00,$FB,$00,$00,$06
; data region $1021AD-$1021BE (code): bank 081 $A1AD: handler of object type 6 (the second shot), reached through EVTRunFun ($EA08) from the type 6 record; same code as RunPlayerShot
    .byte $BD,$44,$08,$C9,$18,$B0,$07,$20,$16,$EA,$CE,$88,$05,$60,$20,$CF
    .byte $A3,$60
B081_A1BF:
    .addr B081_A1C1             ; A1BF
B081_A1C1:
    .addr B081_A1C3             ; A1C1
B081_A1C3:
    .addr B081_A1C5             ; A1C3
B081_A1C5:
    .addr RunFormationDrop      ; A1C5
    .byte $10,$01,$00,$02,$00,$00,$05
RunFormationDrop:
; handler of object type 7 (falls 2 pixels a frame): freed at Y $E0, else CheckDropHitsBarriers
    LDA $0844,X                 ; A1CE
    CMP #$E0                    ; A1D1
    BCC B081_A1D9               ; A1D3
    JSR ClearObject             ; A1D5
    RTS                         ; A1D8
B081_A1D9:
    JSR CheckDropHitsBarriers   ; A1D9
    RTS                         ; A1DC
B081_A1DD:
    .byte $DF
; data region $1021DE-$1021EB (table): bank 081 $A1DD: object type 8 records (word chain to the handler, tick, frame count, speed and frame list = frame 7), read by EVTCVTFun ($E93E); laid out like type 7 at $A1BF
    .byte $A1,$E1,$A1,$E3,$A1,$EC,$A1,$10,$01,$80,$02,$00,$00,$07
; data region $1021EC-$1021FA (code): bank 081 $A1EC: handler of object type 8, reached through EVTRunFun ($EA08) from the type 8 record; frees it at Y $E0, else JSR $A6E5
    .byte $BD,$44,$08,$C9,$E0,$90,$04,$20,$16,$EA,$60,$20,$E5,$A6,$60
B081_A1FB:
    .addr B081_A1FD             ; A1FB
B081_A1FD:
    .addr B081_A1FF             ; A1FD
B081_A1FF:
    .addr B081_A201             ; A1FF
B081_A201:
    .addr B081_A20A             ; A201
    .byte $10,$01,$00,$00,$00,$01,$01
B081_A20A:
    .byte $BD,$88,$08,$F0,$09,$20,$16,$EA,$A9,$00,$8D,$9C,$05,$60,$BD,$FE
    .byte $09,$29,$40,$F0,$16,$8E,$A0,$05,$BD,$FE,$09,$29,$3F,$A8,$B9,$ED
    .byte $09,$29,$0F,$C9,$01,$F0,$05,$C9,$02,$F0,$01,$60,$A9,$11,$8D,$1F
    .byte $0D,$98,$AA,$20,$16,$EA,$AD,$A0,$05,$AA,$20,$16,$EA,$A9,$00,$8D
    .byte $9C,$05,$CE,$88,$05,$8A,$48,$20,$1E,$A9,$68,$AA,$60
B081_A257:
    .addr B081_A259             ; A257
B081_A259:
    .addr B081_A25B             ; A259
B081_A25B:
    .addr B081_A25D             ; A25B
B081_A25D:
    .addr RunPlayerDeathObject  ; A25D
    .byte $10,$08,$00,$00,$00,$00,$08,$FF,$FF,$FF,$FF,$FF,$FF,$FF
RunPlayerDeathObject:
; handler of object type $0A: IRQEnable = 0 when its animation ends (CheckAnimationEnding)
    JSR CheckAnimationEnding    ; A26D
    BNE B081_A27E               ; A270
    LDA #$00                    ; A272
    STA IRQEnable               ; A274
    JSR ClearObject             ; A276
    LDA #$45                    ; A279
    JSR SetStateMajor           ; A27B
B081_A27E:
    RTS                         ; A27E
B081_A27F:
    .addr B081_A281             ; A27F
B081_A281:
    .addr B081_A283             ; A281
B081_A283:
    .addr B081_A285             ; A283
B081_A285:
    .addr RunPauseMessage       ; A285
    .byte $10,$08,$00,$00,$00,$00,$09,$FF,$09,$FF,$09,$FF,$09,$FF
RunPauseMessage:
; handler of object type $0B: while paused ($3F) keeps its display position at Y $80, X $78; when not paused (never seen) frees itself
    LDA $3F                     ; A295
    BNE B081_A29D               ; A297
    JSR ClearObject             ; A299
    RTS                         ; A29C
B081_A29D:
    LDA #$80                    ; A29D
    STA $09A9,X                 ; A29F
    LDA #$80                    ; A2A2
    STA $0899,X                 ; A2A4
    LDA #$78                    ; A2A7
    STA $08AA,X                 ; A2A9
    LDA $08BB,X                 ; A2AC
    CMP #$FF                    ; A2AF
    BEQ B081_A2B7               ; A2B1
    LDA #$80                    ; A2B3
    STA $3F                     ; A2B5
B081_A2B7:
    RTS                         ; A2B7
B081_A2B8:
    RTS                         ; A2B8
MoveTitleCursorRight:
; title cursor $0570 + 1 (up to 2): ClearObject, SpawnTitleCursor
    LDA $0570                   ; A2B9
    CMP #$02                    ; A2BC
    BEQ B081_A2B8               ; A2BE
    INC $0570                   ; A2C0
    JSR ClearObject             ; A2C3
    JSR SpawnTitleCursor        ; A2C6
    RTS                         ; A2C9
B081_A2CA:
    RTS                         ; A2CA
MoveTitleCursorLeft:
; title cursor $0570 - 1 unless already 0: ClearObject, SpawnTitleCursor (Left on the title screen)
    LDA $0570                   ; A2CB
    BEQ B081_A2CA               ; A2CE
    DEC $0570                   ; A2D0
    JSR ClearObject             ; A2D3
    JSR SpawnTitleCursor        ; A2D6
    RTS                         ; A2D9
B081_A2DA:
    .byte $24,$2C,$34,$5C,$64,$6C,$94,$9C,$A4,$CC,$D4,$DC
TryFireShot:
; SpawnPlayerShot unless the X of object X is within 4 pixels of a barrier column ($A2DA) whose level $0703+n is not 0
    LDA $0877,X                 ; A2E6
    STA $0595                   ; A2E9
    LDA #$04                    ; A2EC
    STA $0596                   ; A2EE
    LDA #$00                    ; A2F1
    STA $0700                   ; A2F3
    LDA #$00                    ; A2F6
    STA $059B                   ; A2F8
B081_A2FB:
    LDA $0700                   ; A2FB
    TAY                         ; A2FE
    LDA B081_A2DA,Y             ; A2FF
    STA $0599                   ; A302
    LDA $0700                   ; A305
    TAY                         ; A308
    LDA $0703,Y                 ; A309
    BEQ B081_A311               ; A30C
    JSR CheckNearBarrierColumn  ; A30E
B081_A311:
    INC $0700                   ; A311
    LDA $0700                   ; A314
    CMP #$0C                    ; A317
    BCS B081_A31E               ; A319
    JMP B081_A2FB               ; A31B
B081_A31E:
    LDA $059B                   ; A31E
    BNE B081_A326               ; A321
    JSR SpawnPlayerShot         ; A323
B081_A326:
    RTS                         ; A326
CheckNearBarrierColumn:
; $059B = 1 when |$0595 - $0599| is below $0596
    LDA $0595                   ; A327
    CMP $0599                   ; A32A
    BCC B081_A341               ; A32D
    LDA $0595                   ; A32F
    SEC                         ; A332
    SBC $0599                   ; A333
    CMP $0596                   ; A336
    BCS B081_A355               ; A339
    LDA #$01                    ; A33B
    STA $059B                   ; A33D
    RTS                         ; A340
B081_A341:
    LDA $0595                   ; A341
    SEC                         ; A344
    SBC $0599                   ; A345
    EOR #$FF                    ; A348
    CMP $0596                   ; A34A
    BCS B081_A355               ; A34D
    LDA #$01                    ; A34F
    STA $059B                   ; A351
    RTS                         ; A354
B081_A355:
    RTS                         ; A355
B081_A356:
    RTS                         ; A356
SpawnPlayerShot:
; while shots on screen $0588 < the limit $0589: sound $16, $0588 + 1, shot type 5 or 6 (by $058A) at the X of object X, 8 above it, in slots 5-7
    LDA $0588                   ; A357
    CMP $0589                   ; A35A
    BCS B081_A356               ; A35D
    LDA #$16                    ; A35F
    STA $0D1F                   ; A361
    INC $0588                   ; A364
    LDY $058A                   ; A367
    LDA B081_A3CB,Y             ; A36A
    STA $0C42                   ; A36D
    LDA B081_A3CD,Y             ; A370
    STA $0C4A                   ; A373
    LDA #$00                    ; A376
    STA $0C43                   ; A378
    LDA #$00                    ; A37B
    STA $0C44                   ; A37D
    LDA #$00                    ; A380
    STA $0C45                   ; A382
    LDA $0877,X                 ; A385
    STA $0C48                   ; A388
    LDA $0844,X                 ; A38B
    SEC                         ; A38E
    SBC #$08                    ; A38F
    STA $0C46                   ; A391
    LDA #$00                    ; A394
    STA $0C47                   ; A396
    STA $0C49                   ; A399
    LDA #$00                    ; A39C
    STA $0C4B                   ; A39E
    LDA #$FF                    ; A3A1
    STA $0C4C                   ; A3A3
    LDA #$00                    ; A3A6
    STA $0C4D                   ; A3A8
    LDA #$02                    ; A3AB
    STA $0C4E                   ; A3AD
    LDA #$00                    ; A3B0
    STA $0C4F                   ; A3B2
    LDA #$0A                    ; A3B5
    STA $0C50                   ; A3B7
    LDA #$00                    ; A3BA
    STA $0C51                   ; A3BC
    LDA #$42                    ; A3BF
    STA $04                     ; A3C1
    LDA #$0C                    ; A3C3
    STA $05                     ; A3C5
    JSR SpawnObjectSlots5to7    ; A3C7
    RTS                         ; A3CA
B081_A3CB:
    .byte $05
; data region $1023CC-$1023CE (table): bank 081 $A3CB/$A3CD: shot object type and $0C4A by shot type $058A (0-1; 1 after CollectShotTypeItem at $A541), read by SpawnPlayerShot ($A357)
    .byte $06
B081_A3CD:
    .byte $01,$02
CheckShotHitsFormation:
; shot X against every creature with state 2 or more (positions $AF56 + formation offset $0590/$0591) until one is hit ($05A1)
    LDA $0877,X                 ; A3CF
    STA $0595                   ; A3D2
    LDA $0844,X                 ; A3D5
    STA $0597                   ; A3D8
    LDA $0AB9,X                 ; A3DB
    CLC                         ; A3DE
    ADC #$04                    ; A3DF
    STA $0596                   ; A3E1
    LDA $0AA8,X                 ; A3E4
    CLC                         ; A3E7
    ADC #$04                    ; A3E8
    STA $0598                   ; A3EA
    LDA #$00                    ; A3ED
    STA $0572                   ; A3EF
    STA $05A1                   ; A3F2
B081_A3F5:
    LDA $0572                   ; A3F5
    ASL A                       ; A3F8
    TAY                         ; A3F9
    LDA B081_AF56,Y             ; A3FA
    CLC                         ; A3FD
    ADC $0590                   ; A3FE
    STA $0599                   ; A401
    LDA B081_AF57,Y             ; A404
    CLC                         ; A407
    ADC $0591                   ; A408
    STA $059A                   ; A40B
    LDA $0572                   ; A40E
    ASL A                       ; A411
    ASL A                       ; A412
    ASL A                       ; A413
    TAY                         ; A414
    LDA $0600,Y                 ; A415
    CMP #$02                    ; A418
    BCC B081_A41F               ; A41A
    JSR CheckShotHitsCreature   ; A41C
B081_A41F:
    INC $0572                   ; A41F
    LDA $0572                   ; A422
    CMP #$20                    ; A425
    BCS B081_A431               ; A427
    LDA $05A1                   ; A429
    BNE B081_A431               ; A42C
    JMP B081_A3F5               ; A42E
B081_A431:
    RTS                         ; A431
CheckShotHitsCreature:
; CheckOverlapX and CheckOverlapY; on a hit HitCreatureByKind and $05A1 = 1
    LDA #$00                    ; A432
    STA $059B                   ; A434
    JSR CheckOverlapX           ; A437
    JSR CheckOverlapY           ; A43A
    LDA $059B                   ; A43D
    BEQ B081_A44A               ; A440
    JSR HitCreatureByKind       ; A442
    LDA #$01                    ; A445
    STA $05A1                   ; A447
B081_A44A:
    RTS                         ; A44A
B081_A44B:
    RTS                         ; A44B
CheckOverlapX:
; $059B = 1 when |$0595 - $0599| is below $0596
    LDA $0595                   ; A44C
    CMP $0599                   ; A44F
    BCC B081_A466               ; A452
    LDA $0595                   ; A454
    SEC                         ; A457
    SBC $0599                   ; A458
    CMP $0596                   ; A45B
    BCS B081_A44B               ; A45E
    LDA #$01                    ; A460
    STA $059B                   ; A462
    RTS                         ; A465
B081_A466:
    LDA $0595                   ; A466
    SEC                         ; A469
    SBC $0599                   ; A46A
    EOR #$FF                    ; A46D
    CMP $0596                   ; A46F
    BCS B081_A44B               ; A472
    LDA #$01                    ; A474
    STA $059B                   ; A476
    RTS                         ; A479
B081_A47A:
    RTS                         ; A47A
CheckOverlapY:
; only if $059B is set: $059B = 1 again when |$0597 - $059A| is below $0598
    LDA $059B                   ; A47B
    BEQ B081_A47A               ; A47E
    LDA #$00                    ; A480
    STA $059B                   ; A482
    LDA $0597                   ; A485
    CMP $059A                   ; A488
    BCC B081_A49F               ; A48B
    LDA $0597                   ; A48D
    SEC                         ; A490
    SBC $059A                   ; A491
    CMP $0598                   ; A494
    BCS B081_A47A               ; A497
    LDA #$01                    ; A499
    STA $059B                   ; A49B
    RTS                         ; A49E
B081_A49F:
    LDA $0597                   ; A49F
    SEC                         ; A4A2
    SBC $059A                   ; A4A3
    EOR #$FF                    ; A4A6
    CMP $0598                   ; A4A8
    BCS B081_A47A               ; A4AB
    LDA #$01                    ; A4AD
    STA $059B                   ; A4AF
    RTS                         ; A4B2
HitCreatureByKind:
; jumps through the table after JumpTableA by the kind of creature $0572 ($0601 & $0F)
    LDA $0572                   ; A4B3
    ASL A                       ; A4B6
    ASL A                       ; A4B7
    ASL A                       ; A4B8
    TAY                         ; A4B9
    LDA $0601,Y                 ; A4BA
    AND #$0F                    ; A4BD
    JSR JumpTableA              ; A4BF
    .word HitCreatureKind0      ; A4C2
; data region $1024C4-$1024C5 (table): bank 081 $A4C2: jump table of HitCreatureByKind ($A4B3), entries 1-8 (kinds of creatures in states 2-4 tested by CheckShotHitsFormation: formation kinds 1-4, items 5-8)
    .word ScoreCreatureKind1    ; A4C4
    .word ScoreCreatureKind2    ; A4C6
    .word ScoreCreatureKind3    ; A4C8
; data region $1024CA-$1024D3 (table): bank 081 $A4C2: jump table of HitCreatureByKind ($A4B3), entries 1-8 (kinds of creatures in states 2-4 tested by CheckShotHitsFormation: formation kinds 1-4, items 5-8)
    .word ScoreCreatureKind4    ; A4CA
    .word CollectExtraShotItem  ; A4CC
    .word CollectBarrierItem    ; A4CE
    .word CollectShotTypeItem   ; A4D0
    .word CollectFreezeItem     ; A4D2
HitCreatureKind0:
; RTS only; kind 0 entry of HitCreatureByKind
    RTS                         ; A4D4
ScoreCreatureKind1:
; sound $11, ShootCreature, AddScoreAndDraw with 20
    LDA #$11                    ; A4D5
    STA $0D1F                   ; A4D7
    JSR ShootCreature           ; A4DA
    LDA #$14                    ; A4DD
    STA $05A6                   ; A4DF
    JSR AddScoreAndDraw         ; A4E2
    RTS                         ; A4E5
ScoreCreatureKind2:
; sound $11, ShootCreature, AddScoreAndDraw with 15
    LDA #$11                    ; A4E6
    STA $0D1F                   ; A4E8
    JSR ShootCreature           ; A4EB
    LDA #$0F                    ; A4EE
    STA $05A6                   ; A4F0
    JSR AddScoreAndDraw         ; A4F3
    RTS                         ; A4F6
ScoreCreatureKind3:
; sound $11, ShootCreature, AddScoreAndDraw with 10
    LDA #$11                    ; A4F7
    STA $0D1F                   ; A4F9
    JSR ShootCreature           ; A4FC
    LDA #$0A                    ; A4FF
    STA $05A6                   ; A501
    JSR AddScoreAndDraw         ; A504
    RTS                         ; A507
ScoreCreatureKind4:
; sound $11, ShootCreature, AddScoreAndDraw with 50
    LDA #$11                    ; A508
    STA $0D1F                   ; A50A
    JSR ShootCreature           ; A50D
    LDA #$32                    ; A510
    STA $05A6                   ; A512
    JSR AddScoreAndDraw         ; A515
    RTS                         ; A518
CollectExtraShotItem:
; sound $12, shot limit $0589 + 1 (up to 4), RemoveCreature
    LDA #$12                    ; A519
    STA $0D1F                   ; A51B
    LDA $0589                   ; A51E
    CMP #$04                    ; A521
    BCS B081_A528               ; A523
    INC $0589                   ; A525
B081_A528:
    JSR RemoveCreature          ; A528
    RTS                         ; A52B
CollectBarrierItem:
; sound $12, RemoveCreature, RepairBarriers
    LDA #$12                    ; A52C
    STA $0D1F                   ; A52E
    JSR RemoveCreature          ; A531
    TXA                         ; A534
    PHA                         ; A535
    JSR RepairBarriers          ; A536
    PLA                         ; A539
    TAX                         ; A53A
    RTS                         ; A53B
CollectShotTypeItem:
; sound $12, shot type $058A = 1, RemoveCreature
    LDA #$12                    ; A53C
    STA $0D1F                   ; A53E
    LDA #$01                    ; A541
    STA $058A                   ; A543
    JSR RemoveCreature          ; A546
    RTS                         ; A549
CollectFreezeItem:
; sound $12, freeze timer $05A7 = $A0, RemoveCreature
    LDA #$12                    ; A54A
    STA $0D1F                   ; A54C
    LDA #$A0                    ; A54F
    STA $05A7                   ; A551
    JSR RemoveCreature          ; A554
    RTS                         ; A557
ShootCreature:
; creature $0572 gets state 1 and a hit animation (frames $17-$1B), DrawCreature; the shot (object X) is freed and $0588 - 1
    LDA $0572                   ; A558
    ASL A                       ; A55B
    ASL A                       ; A55C
    ASL A                       ; A55D
    TAY                         ; A55E
    LDA #$01                    ; A55F
    STA $0600,Y                 ; A561
    LDA #$09                    ; A564
    STA $0601,Y                 ; A566
    LDA #$00                    ; A569
    STA $0602,Y                 ; A56B
    LDA #$06                    ; A56E
    STA $0603,Y                 ; A570
    LDA #$17                    ; A573
    STA $0604,Y                 ; A575
    LDA #$1B                    ; A578
    STA $0605,Y                 ; A57A
    TXA                         ; A57D
    PHA                         ; A57E
    JSR DrawCreature            ; A57F
    PLA                         ; A582
    TAX                         ; A583
    JSR ClearObject             ; A584
    DEC $0588                   ; A587
    RTS                         ; A58A
RemoveCreature:
; creature $0572 state 0, EraseCreature; the shot (object X) is freed and $0588 - 1
    LDA $0572                   ; A58B
    ASL A                       ; A58E
    ASL A                       ; A58F
    ASL A                       ; A590
    TAY                         ; A591
    LDA #$00                    ; A592
    STA $0600,Y                 ; A594
    TXA                         ; A597
    PHA                         ; A598
    JSR EraseCreature           ; A599
    PLA                         ; A59C
    TAX                         ; A59D
    JSR ClearObject             ; A59E
    DEC $0588                   ; A5A1
    RTS                         ; A5A4
RepairBarriers:
; each of the 12 barrier levels $0703+n below 6 goes up one, DrawBarrier
    LDA #$00                    ; A5A5
    STA $0700                   ; A5A7
B081_A5AA:
    LDA $0700                   ; A5AA
    TAY                         ; A5AD
    LDA $0703,Y                 ; A5AE
    CMP #$06                    ; A5B1
    BCS B081_A5BE               ; A5B3
    CLC                         ; A5B5
    ADC #$01                    ; A5B6
    STA $0703,Y                 ; A5B8
    JSR DrawBarrier             ; A5BB
B081_A5BE:
    INC $0700                   ; A5BE
    LDA $0700                   ; A5C1
    CMP #$0C                    ; A5C4
    BCS B081_A5CB               ; A5C6
    JMP B081_A5AA               ; A5C8
B081_A5CB:
    RTS                         ; A5CB
DrawBarrier:
; barrier $0700: 1x3 tile block for its level (tables at $B0AE) at the PPU offset from $B096
    LDA $0700                   ; A5CC
    ASL A                       ; A5CF
    TAY                         ; A5D0
    LDA B081_B0AE,Y             ; A5D1
    STA $00                     ; A5D4
    LDA B081_B0AE+1,Y           ; A5D6
    STA $01                     ; A5D9
    LDY $0700                   ; A5DB
    LDA $0703,Y                 ; A5DE
    ASL A                       ; A5E1
    TAY                         ; A5E2
    LDA ($00),Y                 ; A5E3
    STA $0573                   ; A5E5
    INY                         ; A5E8
    LDA ($00),Y                 ; A5E9
    STA $0574                   ; A5EB
    LDA $0700                   ; A5EE
    ASL A                       ; A5F1
    TAY                         ; A5F2
    LDA B081_B096,Y             ; A5F3
    STA $0575                   ; A5F6
    LDA B081_B097,Y             ; A5F9
    STA $0576                   ; A5FC
    LDA #$01                    ; A5FF
    STA $0577                   ; A601
    LDA #$03                    ; A604
    STA $0578                   ; A606
    JSR QueueTileBlock          ; A609
    RTS                         ; A60C
B081_A60D:
    RTS                         ; A60D
CheckDropHitsBarriers:
; object X at Y $B0 or below: against the 12 barriers (hit boxes by level from the tables at $AFD6) until one is hit
    LDA $0844,X                 ; A60E
    CMP #$B0                    ; A611
    BCC B081_A60D               ; A613
    LDA $0877,X                 ; A615
    STA $0595                   ; A618
    LDA $0844,X                 ; A61B
    STA $0597                   ; A61E
    LDA $0AB9,X                 ; A621
    CLC                         ; A624
    ADC #$01                    ; A625
    STA $0596                   ; A627
    LDA $0AA8,X                 ; A62A
    CLC                         ; A62D
    ADC #$02                    ; A62E
    STA $0598                   ; A630
    LDA #$00                    ; A633
    STA $0700                   ; A635
    STA $05A1                   ; A638
B081_A63B:
    LDA $0700                   ; A63B
    ASL A                       ; A63E
    TAY                         ; A63F
    LDA B081_AFD6,Y             ; A640
    STA $00                     ; A643
    LDA B081_AFD6+1,Y           ; A645
    STA $01                     ; A648
    LDA $0700                   ; A64A
    TAY                         ; A64D
    LDA $0703,Y                 ; A64E
    ASL A                       ; A651
    TAY                         ; A652
    LDA ($00),Y                 ; A653
    STA $0599                   ; A655
    INY                         ; A658
    LDA ($00),Y                 ; A659
    STA $059A                   ; A65B
    LDA $0700                   ; A65E
    TAY                         ; A661
    LDA $0703,Y                 ; A662
    BEQ B081_A66A               ; A665
    JSR CheckDropHitsBarrier    ; A667
B081_A66A:
    INC $0700                   ; A66A
    LDA $0700                   ; A66D
    CMP #$0C                    ; A670
    BCS B081_A67C               ; A672
    LDA $05A1                   ; A674
    BNE B081_A67C               ; A677
    JMP B081_A63B               ; A679
B081_A67C:
    RTS                         ; A67C
CheckDropHitsBarrier:
; CheckOverlapX and CheckOverlapY; on a hit DamageBarrier and $05A1 = 1
    LDA #$00                    ; A67D
    STA $059B                   ; A67F
    JSR CheckOverlapX           ; A682
    JSR CheckOverlapY           ; A685
    LDA $059B                   ; A688
    BEQ B081_A695               ; A68B
    JSR DamageBarrier           ; A68D
    LDA #$01                    ; A690
    STA $05A1                   ; A692
B081_A695:
    RTS                         ; A695
DamageBarrier:
; barrier $0700 level - 1, its tiles redrawn, object X freed
    LDA $0700                   ; A696
    ASL A                       ; A699
    TAY                         ; A69A
    LDA B081_B0AE,Y             ; A69B
    STA $00                     ; A69E
    LDA B081_B0AE+1,Y           ; A6A0
    STA $01                     ; A6A3
    LDY $0700                   ; A6A5
    LDA $0703,Y                 ; A6A8
    SEC                         ; A6AB
    SBC #$01                    ; A6AC
    STA $0703,Y                 ; A6AE
    ASL A                       ; A6B1
    TAY                         ; A6B2
    LDA ($00),Y                 ; A6B3
    STA $0573                   ; A6B5
    INY                         ; A6B8
    LDA ($00),Y                 ; A6B9
    STA $0574                   ; A6BB
    LDA $0700                   ; A6BE
    ASL A                       ; A6C1
    TAY                         ; A6C2
    LDA B081_B096,Y             ; A6C3
    STA $0575                   ; A6C6
    LDA B081_B097,Y             ; A6C9
    STA $0576                   ; A6CC
    LDA #$01                    ; A6CF
    STA $0577                   ; A6D1
    LDA #$03                    ; A6D4
    STA $0578                   ; A6D6
    TXA                         ; A6D9
    PHA                         ; A6DA
    JSR QueueTileBlock          ; A6DB
    PLA                         ; A6DE
    TAX                         ; A6DF
    JSR ClearObject             ; A6E0
    RTS                         ; A6E3
    .byte $60,$BD,$44,$08,$C9,$B0,$90,$F8,$BD,$77,$08,$8D,$95,$05,$BD,$44
    .byte $08,$8D,$97,$05,$BD,$B9,$0A,$18,$69,$01,$8D,$96,$05,$BD,$A8,$0A
    .byte $18,$69,$02,$8D,$98,$05,$A9,$00,$8D,$00,$07,$8D,$A1,$05,$AD,$00
    .byte $07,$0A,$A8,$B9,$D6,$AF,$85,$00,$B9,$D7,$AF,$85,$01,$AD,$00,$07
    .byte $A8,$B9,$03,$07,$0A,$A8,$B1,$00,$8D,$99,$05,$C8,$B1,$00,$8D,$9A
    .byte $05,$AD,$00,$07,$A8,$B9,$03,$07,$F0,$03,$20
; data region $10273F-$102777 (code): bank 081 $A73F: code of the type 8 barrier check: rest of the loop at $A6E5 (called by the type 8 handler at $A1F7) and its JSR $A754 hit test and $A76D damage dispatch
    .byte $54,$A7,$EE,$00,$07,$AD,$00,$07,$C9,$0C,$B0,$08,$AD,$A1,$05,$D0
    .byte $03,$4C,$12,$A7,$60,$A9,$00,$8D,$9B,$05,$20,$4C,$A4,$20,$7B,$A4
    .byte $AD,$9B,$05,$F0,$08,$20,$6D,$A7,$A9,$01,$8D,$A1,$05,$60,$20,$16
    .byte $EA,$AD,$00,$07,$29,$0F,$20,$49,$E1
; data region $102778-$10278F (table): bank 081 $A778: jump table after JSR JumpTableA at $A775, 12 words indexed by barrier $0700 (0-11, CMP #$0C at $A747)
    .byte $90,$A7,$90,$A7,$90,$A7,$99,$A7,$99,$A7,$99,$A7,$A2,$A7,$A2,$A7
    .byte $A2,$A7,$AB,$A7,$AB,$A7,$AB,$A7
; data region $102790-$1027D2 (code): bank 081 $A790: handlers of the $A778 jump table (damage the group of 3 barriers from $0701 = 0/3/6/9) and their loop at $A7B4, reached from the type 8 barrier check
    .byte $A9,$00,$8D,$01,$07,$20,$B4,$A7,$60,$A9,$03,$8D,$01,$07,$20,$B4
    .byte $A7,$60,$A9,$06,$8D,$01,$07,$20,$B4,$A7,$60,$A9,$09,$8D,$01,$07
    .byte $20,$B4,$A7,$60,$A9,$00,$8D,$02,$07,$AD,$01,$07,$A8,$B9,$03,$07
    .byte $F0,$4A,$AD,$01,$07,$0A,$A8,$B9,$AE,$B0,$85,$00,$B9,$AF,$B0,$85
    .byte $01,$AC,$01,$07,$B9,$03,$07,$38,$E9,$01,$99,$03,$07,$0A,$A8,$B1
    .byte $00,$8D,$73,$05,$C8,$B1,$00,$8D,$74,$05,$AD
; data region $1027EB-$1027EB (code): bank 081 $A790: handlers of the $A778 jump table (damage the group of 3 barriers from $0701 = 0/3/6/9) and their loop at $A7B4, reached from the type 8 barrier check
    .byte $01,$07,$0A,$A8,$B9,$96,$B0,$8D,$75,$05,$B9,$97,$B0,$8D,$76,$05
    .byte $A9,$01,$8D,$77,$05,$A9,$03,$8D,$78,$05
; data region $102805-$10281C (code): bank 081 $A790: handlers of the $A778 jump table (damage the group of 3 barriers from $0701 = 0/3/6/9) and their loop at $A7B4, reached from the type 8 barrier check
    .byte $8A,$48,$20,$96,$B1,$68,$AA,$EE,$02,$07,$EE,$01,$07,$AD,$02,$07
    .byte $C9,$03,$B0,$03,$4C,$B9,$A7,$60
B081_A81D:
    .byte $00
B081_A81E:
    .byte $08,$02,$08,$04,$08,$06,$08,$08,$08,$0A,$08
; data region $102829-$102830 (table): bank 081 $A81D: digit tile sources 0-9 (words), read by DrawLevelNumber ($B54C) with level $057E (1-9: set to 1 at $AA00/$AB51, INC at $B9F9, 10 ends the game at $B9FF) and by DrawLives
    .byte $0C,$08,$0E,$08,$10,$08,$12,$08
AddScoreAndDraw:
; score $05A4/$05A5 += $05A6, then its five digits (DivideKeepRemainder by 10000 ... 10) and a last digit queued as tiles at offset $86
    TXA                         ; A831
    PHA                         ; A832
    LDA $05A4                   ; A833
    CLC                         ; A836
    ADC $05A6                   ; A837
    STA $05A4                   ; A83A
    LDA $05A5                   ; A83D
    ADC #$00                    ; A840
    STA $05A5                   ; A842
    LDA $05A4                   ; A845
    STA $057F                   ; A848
    LDA $05A5                   ; A84B
    STA $0580                   ; A84E
    LDA #$10                    ; A851
    STA $0581                   ; A853
    LDA #$27                    ; A856
    STA $0582                   ; A858
    JSR DivideKeepRemainder     ; A85B
    LDA $00                     ; A85E
    ASL A                       ; A860
    TAY                         ; A861
    LDA B081_A81D,Y             ; A862
    STA $0573                   ; A865
    LDA B081_A81E,Y             ; A868
    STA $0574                   ; A86B
    LDA #$86                    ; A86E
    STA $0575                   ; A870
    LDA #$00                    ; A873
    STA $0576                   ; A875
    LDA #$01                    ; A878
    STA $0577                   ; A87A
    STA $0578                   ; A87D
    JSR QueueTileBlock          ; A880
    LDA #$E8                    ; A883
    STA $0581                   ; A885
    LDA #$03                    ; A888
    STA $0582                   ; A88A
    JSR DivideKeepRemainder     ; A88D
    LDA $00                     ; A890
    ASL A                       ; A892
    TAY                         ; A893
    LDA B081_A81D,Y             ; A894
    STA $0573                   ; A897
    LDA B081_A81E,Y             ; A89A
    STA $0574                   ; A89D
    LDA $0575                   ; A8A0
    CLC                         ; A8A3
    ADC #$02                    ; A8A4
    STA $0575                   ; A8A6
    JSR QueueTileBlock          ; A8A9
    LDA #$64                    ; A8AC
    STA $0581                   ; A8AE
    LDA #$00                    ; A8B1
    STA $0582                   ; A8B3
    JSR DivideKeepRemainder     ; A8B6
    LDA $00                     ; A8B9
    ASL A                       ; A8BB
    TAY                         ; A8BC
    LDA B081_A81D,Y             ; A8BD
    STA $0573                   ; A8C0
    LDA B081_A81E,Y             ; A8C3
    STA $0574                   ; A8C6
    LDA $0575                   ; A8C9
    CLC                         ; A8CC
    ADC #$02                    ; A8CD
    STA $0575                   ; A8CF
    JSR QueueTileBlock          ; A8D2
    LDA #$0A                    ; A8D5
    STA $0581                   ; A8D7
    LDA #$00                    ; A8DA
    STA $0582                   ; A8DC
    JSR DivideKeepRemainder     ; A8DF
    LDA $00                     ; A8E2
    ASL A                       ; A8E4
    TAY                         ; A8E5
    LDA B081_A81D,Y             ; A8E6
    STA $0573                   ; A8E9
    LDA B081_A81E,Y             ; A8EC
    STA $0574                   ; A8EF
    LDA $0575                   ; A8F2
    CLC                         ; A8F5
    ADC #$02                    ; A8F6
    STA $0575                   ; A8F8
    JSR QueueTileBlock          ; A8FB
    LDA $057F                   ; A8FE
    ASL A                       ; A901
    TAY                         ; A902
    LDA B081_A81D,Y             ; A903
    STA $0573                   ; A906
    LDA B081_A81E,Y             ; A909
    STA $0574                   ; A90C
    LDA $0575                   ; A90F
    CLC                         ; A912
    ADC #$02                    ; A913
    STA $0575                   ; A915
    JSR QueueTileBlock          ; A918
    PLA                         ; A91B
    TAX                         ; A91C
    RTS                         ; A91D
    .byte $20,$25,$A9,$20,$73,$B5,$60,$EE,$A2,$05,$AD,$A2,$05,$C9,$0A,$B0
    .byte $01,$60,$AD,$A2,$05,$38,$E9,$0A,$8D,$A2,$05,$EE,$A3,$05,$60
SpawnPlayerDeathObject:
; object type $0A at the X/Y of object X in slot 0
    LDA #$0A                    ; A93D
    STA $0C42                   ; A93F
    LDA #$00                    ; A942
    STA $0C4A                   ; A944
    LDA #$00                    ; A947
    STA $0C43                   ; A949
    LDA #$00                    ; A94C
    STA $0C44                   ; A94E
    LDA #$00                    ; A951
    STA $0C45                   ; A953
    LDA $0877,X                 ; A956
    STA $0C48                   ; A959
    LDA $0844,X                 ; A95C
    STA $0C46                   ; A95F
    LDA #$00                    ; A962
    STA $0C47                   ; A964
    STA $0C49                   ; A967
    LDA #$00                    ; A96A
    STA $0C4B                   ; A96C
    LDA #$FF                    ; A96F
    STA $0C4C                   ; A971
    LDA #$00                    ; A974
    STA $0C4D                   ; A976
    LDA #$02                    ; A979
    STA $0C4E                   ; A97B
    LDA #$00                    ; A97E
    STA $0C4F                   ; A980
    LDA #$0A                    ; A983
    STA $0C50                   ; A985
    LDA #$00                    ; A988
    STA $0C51                   ; A98A
    LDA #$42                    ; A98D
    STA $04                     ; A98F
    LDA #$0C                    ; A991
    STA $05                     ; A993
    JSR SpawnObjectSlot0        ; A995
    RTS                         ; A998
DispatchGameState:
; called by StateMajor4 ($C481): JumpTableA on the low nibble of StateMajor to State40-State49
    LDA StateMajor              ; A999
    AND #$0F                    ; A99B
    JSR JumpTableA              ; A99D
    .word State40               ; A9A0
    .word State41               ; A9A2
    .word State42               ; A9A4
    .word State43               ; A9A6
    .word State44               ; A9A8
    .word State45               ; A9AA
    .word State46               ; A9AC
    .word State47               ; A9AE
    .word State48               ; A9B0
    .word State49               ; A9B2
State40:
    JSR InitGameVariables       ; A9B4
    LDA #$41                    ; A9B7
    JSR SetStateMajor           ; A9B9
    RTS                         ; A9BC
State41:
    LDA #$00                    ; A9BD
    STA $0D1F                   ; A9BF
    LDA #$88                    ; A9C2
    STA PPUCTRL_Shadow          ; A9C4
    LDA PPUMASK_Shadow          ; A9C6
    ORA #$1E                    ; A9C8
    STA PPUMASK_Shadow          ; A9CA
    LDA #$40                    ; A9CC
    STA Reg2010_Shadow          ; A9CE
    LDA #$00                    ; A9D0
    STA $8C                     ; A9D2
    STA $8D                     ; A9D4
    STA $8E                     ; A9D6
    STA $8F                     ; A9D8
    LDA #$00                    ; A9DA
    STA $55                     ; A9DC
    LDA #$00                    ; A9DE
    STA $58                     ; A9E0
    STA $59                     ; A9E2
    LDA #$00                    ; A9E4
    STA $52                     ; A9E6
    JSR LoadStage               ; A9E8
    JSR SpawnTitleCursor        ; A9EB
    LDA #$00                    ; A9EE
    STA $05A3                   ; A9F0
    STA $05A4                   ; A9F3
    STA $05A5                   ; A9F6
    LDA #$03                    ; A9F9
    STA $05A2                   ; A9FB
    LDA #$01                    ; A9FE
    STA $057E                   ; AA00
    LDA #$42                    ; AA03
    JSR SetStateMajor           ; AA05
    RTS                         ; AA08
State42:
    INC $05B1                   ; AA09
    LDA $05B1                   ; AA0C
    CMP #$FF                    ; AA0F
    BNE B081_AA23               ; AA11
    LDA #$00                    ; AA13
    STA $05B1                   ; AA15
    STA $05B2                   ; AA18
    JSR ClearAllObjects         ; AA1B
    LDA #$46                    ; AA1E
    JSR SetStateMajor           ; AA20
B081_AA23:
    RTS                         ; AA23
State43:
    LDA #$00                    ; AA24
    STA $0D1F                   ; AA26
    JSR InitLevelVariables      ; AA29
    LDA #$88                    ; AA2C
    STA PPUCTRL_Shadow          ; AA2E
    LDA PPUMASK_Shadow          ; AA30
    ORA #$1E                    ; AA32
    STA PPUMASK_Shadow          ; AA34
    LDA #$00                    ; AA36
    STA $8C                     ; AA38
    STA $8D                     ; AA3A
    STA $8E                     ; AA3C
    STA $8F                     ; AA3E
    LDA #$00                    ; AA40
    STA $55                     ; AA42
    LDA #$00                    ; AA44
    STA $58                     ; AA46
    STA $59                     ; AA48
    JSR SetLevelStage           ; AA4A
    JSR LoadStage               ; AA4D
    JSR SetLevelBackdrop        ; AA50
    JSR LoadFormationKinds      ; AA53
    JSR DrawLevelNumber         ; AA56
    JSR DrawLives               ; AA59
    JSR DrawScore               ; AA5C
    JSR SetFormationVramOffset  ; AA5F
    JSR SetFormationYOffset     ; AA62
    JSR DrawFormation           ; AA65
    LDA #$00                    ; AA68
    STA $056F                   ; AA6A
    LDA #$00                    ; AA6D
    STA $0571                   ; AA6F
    LDA #$01                    ; AA72
    STA IRQEnable               ; AA74
    LDA #$25                    ; AA76
    STA PortC000Val             ; AA78
    LDA #$00                    ; AA7A
    STA $05A7                   ; AA7C
    LDA PPUCTRL_Shadow          ; AA7F
    AND #$FC                    ; AA81
    ORA #$00                    ; AA83
    STA $20                     ; AA85
    STA $057A                   ; AA87
    JSR SpawnPlayer             ; AA8A
    JSR SpawnObjectType4        ; AA8D
    LDA #$20                    ; AA90
    STA $05B3                   ; AA92
    LDA #$44                    ; AA95
    JSR SetStateMajor           ; AA97
    RTS                         ; AA9A
State44:
    JSR MoveFormation           ; AA9B
    JSR CheckFormationEdges     ; AA9E
    JSR CheckLowestRowCleared   ; AAA1
    JSR CountDownFreeze         ; AAA4
    JSR MoveFormationDown       ; AAA7
    JSR AnimateRandomCreature   ; AAAA
    JSR UpdateFormationCreatures; AAAD
    JSR UpdateFormationFire     ; AAB0
    JSR CheckFormationCleared   ; AAB3
    JSR HandlePause             ; AAB6
    RTS                         ; AAB9
State45:
    JSR ClearAllObjects         ; AABA
    LDA #$FE                    ; AABD
    STA $0D1F                   ; AABF
    LDA #$00                    ; AAC2
    STA IRQEnable               ; AAC4
    JSR LoseLife                ; AAC6
    RTS                         ; AAC9
State46:
    LDA #$00                    ; AACA
    STA $0D1F                   ; AACC
    LDA #$88                    ; AACF
    STA PPUCTRL_Shadow          ; AAD1
    LDA PPUMASK_Shadow          ; AAD3
    ORA #$1E                    ; AAD5
    STA PPUMASK_Shadow          ; AAD7
    LDA #$00                    ; AAD9
    STA $8C                     ; AADB
    STA $8D                     ; AADD
    STA $8E                     ; AADF
    STA $8F                     ; AAE1
    LDA #$00                    ; AAE3
    STA $55                     ; AAE5
    LDA #$00                    ; AAE7
    STA $58                     ; AAE9
    STA $59                     ; AAEB
    LDA #$05                    ; AAED
    STA $52                     ; AAEF
    JSR LoadStage               ; AAF1
    JSR DrawInfoScreenText      ; AAF4
    LDA #$47                    ; AAF7
    JSR SetStateMajor           ; AAF9
    RTS                         ; AAFC
State47:
    INC $05B1                   ; AAFD
    JSR RunInfoScreen           ; AB00
    RTS                         ; AB03
State48:
    LDA #$88                    ; AB04
    STA PPUCTRL_Shadow          ; AB06
    LDA PPUMASK_Shadow          ; AB08
    ORA #$1E                    ; AB0A
    STA PPUMASK_Shadow          ; AB0C
    LDA #$00                    ; AB0E
    STA $8C                     ; AB10
    STA $8D                     ; AB12
    STA $8E                     ; AB14
    STA $8F                     ; AB16
    LDA #$00                    ; AB18
    STA $55                     ; AB1A
    LDA #$00                    ; AB1C
    STA $58                     ; AB1E
    LDA #$00                    ; AB20
    STA $59                     ; AB22
    LDA #$04                    ; AB24
    STA $52                     ; AB26
    JSR LoadStage               ; AB28
    JSR DrawTopScoreTable       ; AB2B
    JSR DrawPlayerScoreOnTable  ; AB2E
    LDA #$49                    ; AB31
    JSR SetStateMajor           ; AB33
    RTS                         ; AB36
State49:
    INC $05B1                   ; AB37
    LDA $05B1                   ; AB3A
    CMP #$FF                    ; AB3D
    BNE B081_AB46               ; AB3F
    LDA #$41                    ; AB41
    JSR SetStateMajor           ; AB43
B081_AB46:
    RTS                         ; AB46
InitGameVariables:
; title cursor 0, level $057E = 1, lives $05A3/$05A2 = 0/3, InitTopScoreTable
    LDA #$00                    ; AB47
    STA $0570                   ; AB49
    STA $05B1                   ; AB4C
    LDA #$01                    ; AB4F
    STA $057E                   ; AB51
    LDA #$00                    ; AB54
    STA $05A3                   ; AB56
    LDA #$03                    ; AB59
    STA $05A2                   ; AB5B
    JSR InitTopScoreTable       ; AB5E
    RTS                         ; AB61
B081_AB62:
    RTS                         ; AB62
InitTopScoreTable:
; 24 bytes (eight entries: score high, low, level) from $AB73 to $0720
    LDY #$00                    ; AB63
B081_AB65:
    LDA B081_AB73,Y             ; AB65
    STA $0720,Y                 ; AB68
    INY                         ; AB6B
    CPY #$18                    ; AB6C
    BCS B081_AB62               ; AB6E
    JMP B081_AB65               ; AB70
B081_AB73:
    .byte $13,$88,$08,$0F,$A0,$07,$0B,$B8,$06,$09,$C4,$05,$07,$D0,$04,$05
    .byte $DC,$03,$03,$E8,$02,$01,$F4,$01
InitLevelVariables:
; clears the formation counters, shot limit 1, four rows $05AE, descent limit $05AC = $0B, travel $057B = $40; InitBarriers, PutAllCreaturesInFormation, SetFormationSpeed
    LDA #$00                    ; AB8B
    STA $0579                   ; AB8D
    STA $057C                   ; AB90
    STA $057D                   ; AB93
    STA $0583                   ; AB96
    STA $0588                   ; AB99
    STA $0594                   ; AB9C
    STA $058F                   ; AB9F
    STA $0591                   ; ABA2
    STA $0590                   ; ABA5
    STA $059C                   ; ABA8
    STA $0584                   ; ABAB
    STA $059E                   ; ABAE
    STA $059D                   ; ABB1
    STA $05AB                   ; ABB4
    STA $05AA                   ; ABB7
    STA $058A                   ; ABBA
    LDA #$01                    ; ABBD
    STA $0589                   ; ABBF
    LDA #$08                    ; ABC2
    STA $05A8                   ; ABC4
    STA $05A9                   ; ABC7
    LDA #$04                    ; ABCA
    STA $05AE                   ; ABCC
    LDA #$0B                    ; ABCF
    STA $05AC                   ; ABD1
    LDA #$40                    ; ABD4
    STA $057B                   ; ABD6
    JSR InitBarriers            ; ABD9
    JSR PutAllCreaturesInFormation; ABDC
    LDA #$0C                    ; ABDF
    STA $059F                   ; ABE1
    LDA #$08                    ; ABE4
    STA $0585                   ; ABE6
    JSR SetFormationSpeed       ; ABE9
    RTS                         ; ABEC
B081_ABED:
    RTS                         ; ABED
PutAllCreaturesInFormation:
; state 2 in all 32 creature records ($0600, 8 bytes each)
    LDA #$00                    ; ABEE
    STA $0572                   ; ABF0
B081_ABF3:
    LDY $0572                   ; ABF3
    LDA #$02                    ; ABF6
    STA $0600,Y                 ; ABF8
    LDA $0572                   ; ABFB
    CLC                         ; ABFE
    ADC #$08                    ; ABFF
    STA $0572                   ; AC01
    LDA $0572                   ; AC04
    BEQ B081_ABED               ; AC07
    JMP B081_ABF3               ; AC09
B081_AC0C:
    .byte $80
B081_AC0D:
    .byte $00,$80,$00
; data region $102C10-$102C1F (table): bank 081 $AC0C: formation speed words of levels 1-9, read by SetFormationSpeed ($AC20) with level $057E (1-9: set to 1 at $AA00/$AB51, INC at $B9F9, 10 ends the game at $B9FF)
    .byte $80,$00,$80,$00,$C0,$00,$C0,$00,$C0,$00,$00,$01,$00,$01,$00,$01
SetFormationSpeed:
; $058C/$058D from the word table at $AC0C by level $057E
    LDA $057E                   ; AC20
    ASL A                       ; AC23
    TAY                         ; AC24
    LDA B081_AC0C,Y             ; AC25
    STA $058C                   ; AC28
    LDA B081_AC0D,Y             ; AC2B
    STA $058D                   ; AC2E
    RTS                         ; AC31
B081_AC32:
    RTS                         ; AC32
InitBarriers:
; the 12 barrier levels $0703-$070E = 6
    LDY #$00                    ; AC33
B081_AC35:
    LDA #$06                    ; AC35
    STA $0703,Y                 ; AC37
    INY                         ; AC3A
    CPY #$0C                    ; AC3B
    BCS B081_AC32               ; AC3D
    JMP B081_AC35               ; AC3F
SpawnPlayer:
; object type 3 at X $64, Y $E0 in slot 0
    LDA #$03                    ; AC42
    STA $0C42                   ; AC44
    LDA #$00                    ; AC47
    STA $0C43                   ; AC49
    LDA #$00                    ; AC4C
    STA $0C44                   ; AC4E
    LDA #$00                    ; AC51
    STA $0C45                   ; AC53
    LDA #$64                    ; AC56
    STA $0C48                   ; AC58
    LDA #$E0                    ; AC5B
    STA $0C46                   ; AC5D
    LDA #$00                    ; AC60
    STA $0C47                   ; AC62
    STA $0C49                   ; AC65
    LDA #$06                    ; AC68
    STA $0C4A                   ; AC6A
    LDA #$00                    ; AC6D
    STA $0C4B                   ; AC6F
    LDA #$FF                    ; AC72
    STA $0C4C                   ; AC74
    LDA #$00                    ; AC77
    STA $0C4D                   ; AC79
    LDA #$02                    ; AC7C
    STA $0C4E                   ; AC7E
    LDA #$00                    ; AC81
    STA $0C4F                   ; AC83
    LDA #$0A                    ; AC86
    STA $0C50                   ; AC88
    LDA #$00                    ; AC8B
    STA $0C51                   ; AC8D
    LDA #$42                    ; AC90
    STA $04                     ; AC92
    LDA #$0C                    ; AC94
    STA $05                     ; AC96
    JSR SpawnObjectSlot0        ; AC98
    RTS                         ; AC9B
SpawnObjectType4:
; object type 4 at X $85, Y $BC into slots 3-4; called right after SpawnPlayer at the start of a level
    LDA #$04                    ; AC9C
    STA $0C42                   ; AC9E
    LDA #$00                    ; ACA1
    STA $0C43                   ; ACA3
    LDA #$00                    ; ACA6
    STA $0C44                   ; ACA8
    LDA #$00                    ; ACAB
    STA $0C45                   ; ACAD
    LDA #$85                    ; ACB0
    STA $0C48                   ; ACB2
    LDA #$BC                    ; ACB5
    STA $0C46                   ; ACB7
    LDA #$00                    ; ACBA
    STA $0C47                   ; ACBC
    STA $0C49                   ; ACBF
    LDA #$00                    ; ACC2
    STA $0C4A                   ; ACC4
    LDA #$00                    ; ACC7
    STA $0C4B                   ; ACC9
    LDA #$FF                    ; ACCC
    STA $0C4C                   ; ACCE
    LDA #$00                    ; ACD1
    STA $0C4D                   ; ACD3
    LDA #$02                    ; ACD6
    STA $0C4E                   ; ACD8
    LDA #$00                    ; ACDB
    STA $0C4F                   ; ACDD
    LDA #$0A                    ; ACE0
    STA $0C50                   ; ACE2
    LDA #$00                    ; ACE5
    STA $0C51                   ; ACE7
    LDA #$42                    ; ACEA
    STA $04                     ; ACEC
    LDA #$0C                    ; ACEE
    STA $05                     ; ACF0
    JSR SpawnObjectSlots3to4    ; ACF2
    RTS                         ; ACF5
SpawnTitleCursor:
; object type $0570 (0-2) at X $3C/$7C/$B8, Y $BC in slot 0
    LDY $0570                   ; ACF6
    LDA B081_AD58,Y             ; ACF9
    STA $0C42                   ; ACFC
    LDA #$00                    ; ACFF
    STA $0C43                   ; AD01
    LDA #$00                    ; AD04
    STA $0C44                   ; AD06
    LDA #$00                    ; AD09
    STA $0C45                   ; AD0B
    LDY $0570                   ; AD0E
    LDA B081_AD5B,Y             ; AD11
    STA $0C48                   ; AD14
    LDA #$BC                    ; AD17
    STA $0C46                   ; AD19
    LDA #$00                    ; AD1C
    STA $0C47                   ; AD1E
    STA $0C49                   ; AD21
    LDA #$00                    ; AD24
    STA $0C4A                   ; AD26
    LDA #$00                    ; AD29
    STA $0C4B                   ; AD2B
    LDA #$FF                    ; AD2E
    STA $0C4C                   ; AD30
    LDA #$00                    ; AD33
    STA $0C4D                   ; AD35
    LDA #$02                    ; AD38
    STA $0C4E                   ; AD3A
    LDA #$00                    ; AD3D
    STA $0C4F                   ; AD3F
    LDA #$0A                    ; AD42
    STA $0C50                   ; AD44
    LDA #$00                    ; AD47
    STA $0C51                   ; AD49
    LDA #$42                    ; AD4C
    STA $04                     ; AD4E
    LDA #$0C                    ; AD50
    STA $05                     ; AD52
    JSR SpawnObjectSlot0        ; AD54
    RTS                         ; AD57
B081_AD58:
    .byte $00,$01,$02
B081_AD5B:
    .byte $3C,$7C,$B8
B081_AD5E:
    .addr B081_AD72             ; AD5E
    .addr B081_AD72             ; AD60
; data region $102D62-$102D71 (table): bank 081 $AD5E: formation pointers of levels 1-9, read by LoadFormationKinds ($B0F0) with level $057E (1-9: set to 1 at $AA00/$AB51, INC at $B9F9, 10 ends the game at $B9FF)
    .addr B081_AD92             ; AD62
    .addr B081_ADB2             ; AD64
    .addr B081_ADD2             ; AD66
    .addr B081_ADF2             ; AD68
    .addr B081_AE12             ; AD6A
    .addr B081_AE32             ; AD6C
    .addr B081_AE52             ; AD6E
    .addr B081_AE72             ; AD70
B081_AD72:
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AD92:
; data region $102D92-$102DB1 (map): bank 081 $AD92: level 2 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$01,$01,$04,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_ADB2:
; data region $102DB2-$102DD1 (map): bank 081 $ADB2: level 3 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$01,$01,$01,$04,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_ADD2:
; data region $102DD2-$102DF1 (map): bank 081 $ADD2: level 4 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$04,$01,$01,$04,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_ADF2:
; data region $102DF2-$102E11 (map): bank 081 $ADF2: level 5 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$01,$01,$04,$01,$01,$04,$02,$02,$02,$02,$02,$02,$04
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE12:
; data region $102E12-$102E31 (map): bank 081 $AE12: level 6 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$04,$01,$01,$04,$01,$02,$02,$04,$02,$02,$04,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE32:
; data region $102E32-$102E51 (map): bank 081 $AE32: level 7 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $04,$01,$01,$01,$01,$01,$01,$04,$02,$04,$02,$02,$02,$02,$04,$02
    .byte $03,$03,$04,$03,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE52:
; data region $102E52-$102E71 (map): bank 081 $AE52: level 8 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $04,$01,$01,$04,$01,$01,$01,$04,$02,$04,$02,$02,$02,$04,$02,$02
    .byte $03,$03,$04,$03,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE72:
; data region $102E72-$102E91 (map): bank 081 $AE72: level 9 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $04,$01,$04,$01,$04,$01,$04,$01,$02,$04,$02,$02,$02,$04,$02,$02
    .byte $03,$03,$04,$03,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE92:
    .byte $48
B081_AE93:
    .byte $01,$4E,$01,$54,$01,$5A,$01,$60,$01,$66,$01,$6C,$01,$72,$01,$C8
    .byte $01,$CE,$01,$D4,$01,$DA,$01,$E0,$01,$E6,$01,$EC,$01,$F2,$01,$48
    .byte $02,$4E,$02,$54,$02,$5A,$02,$60,$02,$66,$02,$6C,$02,$72,$02,$C8
    .byte $02,$CE,$02,$D4,$02,$DA,$02,$E0,$02,$E6,$02,$EC,$02,$F2,$02
B081_AED2:
    .byte $48
B081_AED3:
    .byte $01,$48,$01,$88,$01,$C8,$01,$08,$02
; data region $102EDC-$102EE7 (table): bank 081 $AED2: stage-screen offsets of the row above the formation, read by RestoreRowAboveFormation ($B704) with descent $0594 (INC at $B6D7, stops at limit $05AC = $0B set at $ABD1, so 1-10 here)
    .byte $48,$02,$88,$02,$C8,$02,$08,$03,$48,$03,$88,$03,$C8,$03,$08,$04
    .byte $48,$04,$88,$04,$C8,$04,$08,$05
B081_AEF4:
    .byte $00
B081_AEF5:
    .byte $00,$40,$00,$80,$00,$C0,$00,$00,$01
; data region $102EFE-$102EFF (table): bank 081 $AEF4: formation VRAM offsets, read by SetFormationVramOffset ($B120) with descent $0594 (INC at $B6D7, stops at limit $05AC = $0B set at $ABD1, so 1-10 here)
    .byte $40,$01,$80,$01,$C0,$01,$00,$02,$40,$02,$80,$02,$C0,$02,$00,$03
    .byte $40,$03,$80,$03,$C0,$03,$00,$04
B081_AF16:
    .byte $40
B081_AF17:
    .byte $08,$44,$08,$48,$08,$4C,$08
; data region $102F1E-$102F27 (table): bank 081 $AF16: tile sources by kind 1-9 (formation kinds 1-4 of the level tables, items 5-8 from $AF96, 9 set by ShootCreature), read by DrawCreature ($B2C6)
    .byte $50,$08,$54,$08,$58,$08,$5C,$08,$60,$08,$64,$08,$68,$08,$6C,$08
    .byte $70,$08,$74,$08,$78,$08,$7C,$08,$C0,$08,$C4,$08,$C8,$08,$CC,$08
    .byte $D0,$08,$D4,$08
; data region $102F42-$102F45 (table): bank 081 $AF16: tile sources of animation frames $10-$1A (kind animations $B3AB, hit animation $17-$1B of ShootCreature), read by DrawCreatureAnimFrame ($B285)
    .byte $D8,$08,$DC,$08,$E0,$08,$E4,$08,$E8,$08,$EC,$08,$F0,$08,$F4,$08
    .byte $F8,$08,$FC,$08
B081_AF56:
    .byte $28
B081_AF57:
    .byte $30,$40,$30,$58,$30,$70,$30,$88,$30,$A0,$30,$B8,$30,$D0,$30,$28
    .byte $40,$40,$40,$58,$40,$70,$40,$88,$40,$A0,$40,$B8,$40,$D0,$40,$28
    .byte $50,$40,$50,$58,$50,$70,$50,$88,$50,$A0,$50,$B8,$50,$D0,$50,$28
    .byte $60,$40,$60,$58,$60,$70,$60,$88,$60,$A0,$60,$B8,$60,$D0,$60
B081_AF96:
    .byte $05
; data region $102F97-$102FB5 (table): bank 081 $AF96: item table, 32 entries indexed by RandomSeed AND #$1F in MaybeLeaveItem ($B3C0)
    .byte $00,$00,$00,$00,$00,$06,$00,$00,$00,$00,$00,$07,$00,$00,$00,$00
    .byte $00,$08,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$06,$00
B081_AFB6:
    .byte $00,$08,$01,$08,$02,$08,$03,$08,$04,$08,$05,$08,$06,$08,$07,$08
    .byte $07,$08,$06,$08,$05,$08,$04,$08,$03,$08,$02,$08,$01,$08,$00,$08
B081_AFD6:
    .addr B081_AFEE             ; AFD6
    .addr B081_AFFC             ; AFD8
    .addr B081_B00A             ; AFDA
    .addr B081_B018             ; AFDC
    .addr B081_B026             ; AFDE
    .addr B081_B034             ; AFE0
    .addr B081_B042             ; AFE2
    .addr B081_B050             ; AFE4
    .addr B081_B05E             ; AFE6
    .addr B081_B06C             ; AFE8
    .addr B081_B07A             ; AFEA
    .addr B081_B088             ; AFEC
B081_AFEE:
; data region $102FEE-$102FF5 (table): bank 081 $AFEE: barrier 0 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$24,$D4,$24,$D4,$24,$CC,$24,$CC,$24,$C4,$24,$C4
B081_AFFC:
; data region $102FFC-$102FFD (table): bank 081 $AFFC: barrier 1 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$2C,$D4,$2C,$D4,$2C,$CC,$2C,$CC,$2C,$C4,$2C,$C4
B081_B00A:
    .byte $00,$00,$34,$D4,$34,$D4,$34,$CC,$34,$CC,$34,$C4,$34,$C4
B081_B018:
    .byte $00,$00,$5C,$D4,$5C,$D4,$5C,$CC,$5C,$CC,$5C,$C4,$5C,$C4
B081_B026:
; data region $103026-$103029 (table): bank 081 $B026: barrier 4 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$64,$D4,$64,$D4,$64,$CC,$64,$CC,$64,$C4,$64,$C4
B081_B034:
    .byte $00,$00,$6C,$D4,$6C,$D4,$6C,$CC,$6C,$CC,$6C,$C4,$6C,$C4
B081_B042:
; data region $103042-$103045 (table): bank 081 $B042: barrier 6 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$94,$D4,$94,$D4,$94,$CC,$94,$CC,$94,$C4,$94,$C4
B081_B050:
    .byte $00,$00,$9C,$D4,$9C,$D4,$9C,$CC,$9C,$CC,$9C,$C4,$9C,$C4
B081_B05E:
    .byte $00,$00,$A4,$D4,$A4,$D4,$A4,$CC,$A4,$CC,$A4,$C4,$A4,$C4
B081_B06C:
; data region $10306C-$10306D (table): bank 081 $B06C: barrier 9 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$CC,$D4,$CC,$D4,$CC,$CC,$CC,$CC,$CC,$C4,$CC,$C4
B081_B07A:
; data region $10307A-$10307F (table): bank 081 $B07A: barrier 10 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$D4,$D4,$D4,$D4,$D4,$CC,$D4,$CC,$D4,$C4,$D4,$C4
B081_B088:
    .byte $00,$00,$DC,$D4,$DC,$D4,$DC,$CC,$DC,$CC,$DC,$C4,$DC,$C4
B081_B096:
    .byte $08
B081_B097:
    .byte $06,$0A,$06,$0C,$06,$16,$06,$18,$06,$1A,$06,$24,$06,$26,$06,$28
    .byte $06,$32,$06,$34,$06,$36,$06
B081_B0AE:
    .addr B081_B0C6             ; B0AE
    .addr B081_B0D4             ; B0B0
    .addr B081_B0E2             ; B0B2
    .addr B081_B0C6             ; B0B4
    .addr B081_B0D4             ; B0B6
    .addr B081_B0E2             ; B0B8
    .addr B081_B0C6             ; B0BA
    .addr B081_B0D4             ; B0BC
    .addr B081_B0E2             ; B0BE
    .addr B081_B0C6             ; B0C0
    .addr B081_B0D4             ; B0C2
    .addr B081_B0E2             ; B0C4
B081_B0C6:
    .byte $00,$0E,$02,$0E,$04,$0E,$06,$0E,$08,$0E,$0A,$0E
; data region $1030D2-$1030D3 (table): bank 081 $B0C6: barrier 0 record of the table $B0AE, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by DrawBarrier/DamageBarrier ($A5CC/$A696, tile sources)
    .byte $24,$0E
B081_B0D4:
    .byte $0C,$0E,$0E,$0E,$10,$0E,$12,$0E,$14,$0E,$16,$0E
; data region $1030E0-$1030E1 (table): bank 081 $B0D4: barrier 1 record of the table $B0AE, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by DrawBarrier/DamageBarrier ($A5CC/$A696, tile sources)
    .byte $26,$0E
B081_B0E2:
    .byte $18,$0E,$1A,$0E,$1C,$0E,$1E,$0E,$20,$0E,$22,$0E
; data region $1030EE-$1030EF (table): bank 081 $B0E2: barrier 2 record of the table $B0AE, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by DrawBarrier/DamageBarrier ($A5CC/$A696, tile sources)
    .byte $28,$0E
LoadFormationKinds:
; the 32 creature kinds $0601+8n from the table at $AD5E by level $057E
    LDA $057E                   ; B0F0
    ASL A                       ; B0F3
    TAY                         ; B0F4
    LDA B081_AD5E,Y             ; B0F5
    STA $00                     ; B0F8
    LDA B081_AD5E+1,Y           ; B0FA
    STA $01                     ; B0FD
    LDY #$00                    ; B0FF
    LDA #$00                    ; B101
    STA $0572                   ; B103
B081_B106:
    LDX $0572                   ; B106
    LDA ($00),Y                 ; B109
    STA $0601,X                 ; B10B
    INY                         ; B10E
    LDA $0572                   ; B10F
    CLC                         ; B112
    ADC #$08                    ; B113
    STA $0572                   ; B115
    CPY #$20                    ; B118
    BCS B081_B11F               ; B11A
    JMP B081_B106               ; B11C
B081_B11F:
    RTS                         ; B11F
SetFormationVramOffset:
; $0592/$0593 from the table at $AEF4 by descent $0594
    LDA $0594                   ; B120
    ASL A                       ; B123
    TAY                         ; B124
    LDA B081_AEF4,Y             ; B125
    STA $0592                   ; B128
    LDA B081_AEF5,Y             ; B12B
    STA $0593                   ; B12E
    RTS                         ; B131
SetFormationYOffset:
; $0591 = descent $0594 * 8
    LDA $0594                   ; B132
    ASL A                       ; B135
    ASL A                       ; B136
    ASL A                       ; B137
    STA $0591                   ; B138
    RTS                         ; B13B
DrawFormation:
; DrawCreature-style tile blocks for all 32 creatures by kind
    LDA #$00                    ; B13C
    STA $0572                   ; B13E
B081_B141:
    LDA $0572                   ; B141
    ASL A                       ; B144
    TAY                         ; B145
    LDA B081_AE92,Y             ; B146
    STA $0575                   ; B149
    LDA B081_AE93,Y             ; B14C
    STA $0576                   ; B14F
    LDA $0575                   ; B152
    CLC                         ; B155
    ADC $0592                   ; B156
    STA $0575                   ; B159
    LDA $0576                   ; B15C
    ADC $0593                   ; B15F
    STA $0576                   ; B162
    LDA $0572                   ; B165
    ASL A                       ; B168
    ASL A                       ; B169
    ASL A                       ; B16A
    TAY                         ; B16B
    LDA $0601,Y                 ; B16C
    ASL A                       ; B16F
    TAY                         ; B170
    LDA B081_AF16,Y             ; B171
    STA $0573                   ; B174
    LDA B081_AF17,Y             ; B177
    STA $0574                   ; B17A
    LDA #$02                    ; B17D
    STA $0577                   ; B17F
    STA $0578                   ; B182
    JSR QueueTileBlock          ; B185
    INC $0572                   ; B188
    LDA $0572                   ; B18B
    CMP #$20                    ; B18E
    BCS B081_B195               ; B190
    JMP B081_B141               ; B192
B081_B195:
    RTS                         ; B195
QueueTileBlock:
; QueueScreenBlockX2 with source $0573/$0574, PPU offset $0575/$0576, size $0577 x $0578; after every 5 blocks WaitFrameDrawingObjects
    LDA $0573                   ; B196
    STA $04                     ; B199
    LDA $0574                   ; B19B
    STA $05                     ; B19E
    LDA $0575                   ; B1A0
    STA $02                     ; B1A3
    LDA $0576                   ; B1A5
    STA $03                     ; B1A8
    LDA $0577                   ; B1AA
    STA $06                     ; B1AD
    LDA $0578                   ; B1AF
    STA $07                     ; B1B2
    JSR QueueScreenBlockX2      ; B1B4
    INC $0579                   ; B1B7
    LDA $0579                   ; B1BA
    CMP #$05                    ; B1BD
    BCS B081_B1C2               ; B1BF
    RTS                         ; B1C1
B081_B1C2:
    JSR WaitFrameDrawingObjects ; B1C2
    LDA #$00                    ; B1C5
    STA $0579                   ; B1C7
    RTS                         ; B1CA
UpdateFormationCreatures:
; UpdateCreature for the 32 creatures
    LDA #$00                    ; B1CB
    STA $0572                   ; B1CD
B081_B1D0:
    JSR UpdateCreature          ; B1D0
    INC $0572                   ; B1D3
    LDA $0572                   ; B1D6
    CMP #$20                    ; B1D9
    BCS B081_B1E0               ; B1DB
    JMP B081_B1D0               ; B1DD
B081_B1E0:
    RTS                         ; B1E0
UpdateCreature:
; jumps through the table after JumpTableA by the state of creature $0572 ($0600+8n & $0F)
    LDA $0572                   ; B1E1
    ASL A                       ; B1E4
    ASL A                       ; B1E5
    ASL A                       ; B1E6
    TAY                         ; B1E7
    LDA $0600,Y                 ; B1E8
    AND #$0F                    ; B1EB
    JSR JumpTableA              ; B1ED
    .word UpdateCreatureState0  ; B1F0
    .word UpdateHitCreature     ; B1F2
    .word UpdateCreatureState2  ; B1F4
    .word UpdateAnimatingCreature; B1F6
    .word UpdateCreatureItem    ; B1F8
    .word UpdateCreatureState5  ; B1FA
UpdateCreatureState0:
; RTS only; state 0 entry of UpdateCreature
    RTS                         ; B1FC
B081_B1FD:
    RTS                         ; B1FD
UpdateHitCreature:
; creature state 1: steps the hit animation; at its end state 0, EraseCreature, MaybeLeaveItem
    JSR StepCreatureTick        ; B1FE
    CMP $0586                   ; B201
    BNE B081_B1FD               ; B204
    JSR StepCreatureFrame       ; B206
    CMP $0586                   ; B209
    BCS B081_B217               ; B20C
    LDA #$00                    ; B20E
    STA $0602,Y                 ; B210
    JSR DrawCreatureAnimFrame   ; B213
    RTS                         ; B216
B081_B217:
    LDA #$00                    ; B217
    STA $0600,Y                 ; B219
    JSR EraseCreature           ; B21C
    JSR MaybeLeaveItem          ; B21F
    RTS                         ; B222
UpdateCreatureState2:
; RTS only; state 2 entry of UpdateCreature
    RTS                         ; B223
B081_B224:
    RTS                         ; B224
UpdateAnimatingCreature:
; creature state 3: steps its animation; at its end back to state 2
    JSR StepCreatureTick        ; B225
    CMP $0586                   ; B228
    BNE B081_B224               ; B22B
    JSR StepCreatureFrame       ; B22D
    CMP $0586                   ; B230
    BCS B081_B23E               ; B233
    LDA #$00                    ; B235
    STA $0602,Y                 ; B237
    JSR DrawCreatureAnimFrame   ; B23A
    RTS                         ; B23D
B081_B23E:
    LDA #$02                    ; B23E
    STA $0600,Y                 ; B240
    RTS                         ; B243
B081_B244:
    RTS                         ; B244
UpdateCreatureItem:
; creature state 4: after $C0 frames state 0 and EraseCreature
    JSR StepCreatureTick        ; B245
    CMP $0586                   ; B248
    BNE B081_B244               ; B24B
    LDA #$00                    ; B24D
    STA $0600,Y                 ; B24F
    JSR EraseCreature           ; B252
    RTS                         ; B255
UpdateCreatureState5:
; RTS only; state 5 entry of UpdateCreature
    RTS                         ; B256
StepCreatureTick:
; tick $0602 + 1 of creature $0572; its length $0603 -> $0586
    LDA $0572                   ; B257
    ASL A                       ; B25A
    ASL A                       ; B25B
    ASL A                       ; B25C
    TAY                         ; B25D
    LDA $0603,Y                 ; B25E
    STA $0586                   ; B261
    LDA $0602,Y                 ; B264
    CLC                         ; B267
    ADC #$01                    ; B268
    STA $0602,Y                 ; B26A
    RTS                         ; B26D
StepCreatureFrame:
; frame $0604 + 1 of creature $0572; last frame $0605 -> $0586
    LDA $0572                   ; B26E
    ASL A                       ; B271
    ASL A                       ; B272
    ASL A                       ; B273
    TAY                         ; B274
    LDA $0605,Y                 ; B275
    STA $0586                   ; B278
    LDA $0604,Y                 ; B27B
    CLC                         ; B27E
    ADC #$01                    ; B27F
    STA $0604,Y                 ; B281
    RTS                         ; B284
DrawCreatureAnimFrame:
; 2x2 tile block for frame $0604 (table at $AF16) at the creature's offset ($AE92 + $0592/$0593)
    LDA $0572                   ; B285
    ASL A                       ; B288
    TAX                         ; B289
    LDA B081_AE92,X             ; B28A
    STA $0575                   ; B28D
    LDA B081_AE93,X             ; B290
    STA $0576                   ; B293
    LDA $0575                   ; B296
    CLC                         ; B299
    ADC $0592                   ; B29A
    STA $0575                   ; B29D
    LDA $0576                   ; B2A0
    ADC $0593                   ; B2A3
    STA $0576                   ; B2A6
    LDA $0604,Y                 ; B2A9
    ASL A                       ; B2AC
    TAX                         ; B2AD
    LDA B081_AF16,X             ; B2AE
    STA $0573                   ; B2B1
    LDA B081_AF17,X             ; B2B4
    STA $0574                   ; B2B7
    LDA #$02                    ; B2BA
    STA $0577                   ; B2BC
    STA $0578                   ; B2BF
    JSR QueueTileBlock          ; B2C2
    RTS                         ; B2C5
DrawCreature:
; 2x2 tile block for kind $0601 (table at $AF16) at the creature's offset
    LDA $0572                   ; B2C6
    ASL A                       ; B2C9
    TAX                         ; B2CA
    LDA B081_AE92,X             ; B2CB
    STA $0575                   ; B2CE
    LDA B081_AE93,X             ; B2D1
    STA $0576                   ; B2D4
    LDA $0575                   ; B2D7
    CLC                         ; B2DA
    ADC $0592                   ; B2DB
    STA $0575                   ; B2DE
    LDA $0576                   ; B2E1
    ADC $0593                   ; B2E4
    STA $0576                   ; B2E7
    LDA $0601,Y                 ; B2EA
    ASL A                       ; B2ED
    TAX                         ; B2EE
    LDA B081_AF16,X             ; B2EF
    STA $0573                   ; B2F2
    LDA B081_AF17,X             ; B2F5
    STA $0574                   ; B2F8
    LDA #$02                    ; B2FB
    STA $0577                   ; B2FD
    STA $0578                   ; B300
    JSR QueueTileBlock          ; B303
    RTS                         ; B306
EraseCreature:
; copies the stage screen's own 2x2 tiles back over the creature's offset
    LDA $0572                   ; B307
    ASL A                       ; B30A
    TAX                         ; B30B
    LDA B081_AE92,X             ; B30C
    STA $0575                   ; B30F
    LDA B081_AE93,X             ; B312
    STA $0576                   ; B315
    LDA $0575                   ; B318
    CLC                         ; B31B
    ADC $0592                   ; B31C
    STA $0575                   ; B31F
    STA $0573                   ; B322
    LDA $0576                   ; B325
    ADC $0593                   ; B328
    STA $0576                   ; B32B
    STA $0574                   ; B32E
    LDA #$02                    ; B331
    STA $0577                   ; B333
    STA $0578                   ; B336
    JSR QueueTileBlock          ; B339
    RTS                         ; B33C
DivideKeepRemainder:
; $057F/$0580 / $0581/$0582 with Divide32by16: quotient in $00, remainder back to $057F/$0580
    LDA $057F                   ; B33D
    STA $00                     ; B340
    LDA $0580                   ; B342
    STA $01                     ; B345
    LDA #$00                    ; B347
    STA $02                     ; B349
    STA $03                     ; B34B
    LDA $0581                   ; B34D
    STA $04                     ; B350
    LDA $0582                   ; B352
    STA $05                     ; B355
    JSR Divide32by16            ; B357
    LDA $06                     ; B35A
    STA $057F                   ; B35C
    LDA $07                     ; B35F
    STA $0580                   ; B361
    RTS                         ; B364
B081_B365:
    RTS                         ; B365
AnimateRandomCreature:
; every 16 frames a random creature still in formation gets an animation from $B3AB by kind and state 3
    INC $0583                   ; B366
    LDA $0583                   ; B369
    CMP #$10                    ; B36C
    BCC B081_B365               ; B36E
    LDA #$00                    ; B370
    STA $0583                   ; B372
    JSR RandomNext              ; B375
    LDA RandomSeed              ; B378
    AND #$1F                    ; B37A
    ASL A                       ; B37C
    ASL A                       ; B37D
    ASL A                       ; B37E
    TAY                         ; B37F
    LDA $0600,Y                 ; B380
    CMP #$02                    ; B383
    BNE B081_B365               ; B385
    LDA $0601,Y                 ; B387
    ASL A                       ; B38A
    ASL A                       ; B38B
    TAX                         ; B38C
    LDA B081_B3AB,X             ; B38D
    STA $0602,Y                 ; B390
    LDA B081_B3AC,X             ; B393
    STA $0603,Y                 ; B396
    LDA B081_B3AD,X             ; B399
    STA $0604,Y                 ; B39C
    LDA B081_B3AE,X             ; B39F
    STA $0605,Y                 ; B3A2
    LDA #$03                    ; B3A5
    STA $0600,Y                 ; B3A7
    RTS                         ; B3AA
B081_B3AB:
    .byte $00
B081_B3AC:
    .byte $18
B081_B3AD:
    .byte $0F
B081_B3AE:
    .byte $12,$00,$18,$0F,$12,$00,$18,$11,$14,$00,$18,$13,$16
; data region $1033BB-$1033BE (table): bank 081 $B3AB: animation records of formation kinds 1-4 (4 bytes each), read by AnimateRandomCreature ($B366) with kind*4
    .byte $00,$18,$15,$18
B081_B3BF:
    RTS                         ; B3BF
MaybeLeaveItem:
; random entry of the table at $AF96: a kind 5-8 turns creature $0572 into an item (state 4)
    JSR RandomNext              ; B3C0
    LDA RandomSeed              ; B3C3
    AND #$1F                    ; B3C5
    TAY                         ; B3C7
    LDA B081_AF96,Y             ; B3C8
    BEQ B081_B3BF               ; B3CB
    PHA                         ; B3CD
    LDA $0572                   ; B3CE
    ASL A                       ; B3D1
    ASL A                       ; B3D2
    ASL A                       ; B3D3
    TAY                         ; B3D4
    PLA                         ; B3D5
    STA $0601,Y                 ; B3D6
    LDA #$04                    ; B3D9
    STA $0600,Y                 ; B3DB
    LDA #$00                    ; B3DE
    STA $0602,Y                 ; B3E0
    LDA #$C0                    ; B3E3
    STA $0603,Y                 ; B3E5
    JSR DrawCreature            ; B3E8
    RTS                         ; B3EB
B081_B3EC:
    RTS                         ; B3EC
UpdateFormationFire:
; unless frozen ($05A7), every $0585 frames a random column (table $AFB6) drops something (DropFromColumn)
    LDA $05A7                   ; B3ED
    BNE B081_B3EC               ; B3F0
    INC $0584                   ; B3F2
    LDA $0584                   ; B3F5
    CMP $0585                   ; B3F8
    BCC B081_B3EC               ; B3FB
    LDA #$00                    ; B3FD
    STA $0584                   ; B3FF
    JSR RandomNext              ; B402
    LDA RandomSeed              ; B405
    AND #$1F                    ; B407
    TAY                         ; B409
    LDA B081_AFB6,Y             ; B40A
    CMP #$08                    ; B40D
    BEQ B081_B3EC               ; B40F
    STA $0572                   ; B411
    JSR DropFromColumn          ; B414
    RTS                         ; B417
B081_B418:
    RTS                         ; B418
DropFromColumn:
; the first creature with state 2 from row 0 down in column $0572 spawns object type 7 or 8 (by kind) at its position in slots 8-15
    LDA $0572                   ; B419
    ASL A                       ; B41C
    ASL A                       ; B41D
    ASL A                       ; B41E
    TAY                         ; B41F
    LDA $0600,Y                 ; B420
    CMP #$02                    ; B423
    BEQ B081_B437               ; B425
    LDA $0572                   ; B427
    CLC                         ; B42A
    ADC #$08                    ; B42B
    STA $0572                   ; B42D
    CMP #$20                    ; B430
    BCS B081_B418               ; B432
    JMP DropFromColumn          ; B434
B081_B437:
    LDA $0572                   ; B437
    ASL A                       ; B43A
    ASL A                       ; B43B
    ASL A                       ; B43C
    TAY                         ; B43D
    LDA $0601,Y                 ; B43E
    TAY                         ; B441
    LDA B081_B4B9,Y             ; B442
    STA $0C42                   ; B445
    LDA B081_B4BE,Y             ; B448
    STA $0C4A                   ; B44B
    LDA #$00                    ; B44E
    STA $0C43                   ; B450
    LDA #$00                    ; B453
    STA $0C44                   ; B455
    LDA #$00                    ; B458
    STA $0C45                   ; B45A
    LDA $0572                   ; B45D
    ASL A                       ; B460
    TAY                         ; B461
    LDA B081_AF56,Y             ; B462
    CLC                         ; B465
    ADC $0590                   ; B466
    STA $0599                   ; B469
    LDA B081_AF57,Y             ; B46C
    CLC                         ; B46F
    ADC $0591                   ; B470
    STA $059A                   ; B473
    LDA $0599                   ; B476
    STA $0C48                   ; B479
    LDA $059A                   ; B47C
    STA $0C46                   ; B47F
    LDA #$00                    ; B482
    STA $0C47                   ; B484
    STA $0C49                   ; B487
    LDA #$00                    ; B48A
    STA $0C4B                   ; B48C
    LDA #$FF                    ; B48F
    STA $0C4C                   ; B491
    LDA #$00                    ; B494
    STA $0C4D                   ; B496
    LDA #$02                    ; B499
    STA $0C4E                   ; B49B
    LDA #$00                    ; B49E
    STA $0C4F                   ; B4A0
    LDA #$0A                    ; B4A3
    STA $0C50                   ; B4A5
    LDA #$00                    ; B4A8
    STA $0C51                   ; B4AA
    LDA #$42                    ; B4AD
    STA $04                     ; B4AF
    LDA #$0C                    ; B4B1
    STA $05                     ; B4B3
    JSR SpawnObjectSlots8to15   ; B4B5
    RTS                         ; B4B8
B081_B4B9:
    .byte $07,$07,$07,$07
; data region $1034BD-$1034BD (table): bank 081 $B4B9: drop object type by kind 1-4 (kind 4 gives type 8), read by DropFromColumn ($B442)
    .byte $08
B081_B4BE:
    .byte $03,$03,$03,$03
; data region $1034C2-$1034C2 (table): bank 081 $B4BE: drop object $0C4A by kind 1-4, read by DropFromColumn ($B448)
    .byte $04,$60,$20,$38,$B5,$AD,$9E,$05,$CD,$9F,$05,$90,$F4,$A9,$00,$8D
    .byte $9E,$05,$AD,$9C,$05,$D0,$EA,$A9,$09,$8D,$42,$0C,$A9,$00,$8D,$43
    .byte $0C,$A9,$00,$8D,$44,$0C,$A9,$00,$8D,$45,$0C,$A9,$00,$8D,$48,$0C
    .byte $A9,$20,$8D,$46,$0C,$A9,$00,$8D,$47,$0C,$8D,$49,$0C,$A9,$05,$8D
    .byte $4A,$0C,$A9,$00,$8D,$4B,$0C,$A9,$FF,$8D,$4C,$0C,$A9,$00,$8D,$4D
    .byte $0C,$A9,$02,$8D,$4E,$0C,$A9,$00,$8D,$4F,$0C,$A9,$0A,$8D,$50,$0C
    .byte $A9,$00,$8D,$51,$0C,$A9,$42,$85,$04,$A9,$0C,$85,$05,$20,$19,$ED
    .byte $A9,$01,$8D,$9C,$05,$60,$AD,$9D,$05,$C9,$40,$F0,$04,$EE,$9D,$05
    .byte $60,$A9,$00,$8D,$9D,$05,$EE,$9E,$05,$60
DrawLevelNumber:
; level $057E as a digit tile at offset $A8
    LDA $057E                   ; B54C
    ASL A                       ; B54F
    TAY                         ; B550
    LDA B081_A81D,Y             ; B551
    STA $0573                   ; B554
    LDA B081_A81E,Y             ; B557
    STA $0574                   ; B55A
    LDA #$A8                    ; B55D
    STA $0575                   ; B55F
    LDA #$00                    ; B562
    STA $0576                   ; B564
    LDA #$01                    ; B567
    STA $0577                   ; B569
    STA $0578                   ; B56C
    JSR QueueTileBlock          ; B56F
    RTS                         ; B572
DrawLives:
; lives $05A3 and $05A2 as two digit tiles at offset $B4 (the second keeps the first's source high byte; all digits share it)
    LDA $05A3                   ; B573
    ASL A                       ; B576
    TAY                         ; B577
    LDA B081_A81D,Y             ; B578
    STA $0573                   ; B57B
    LDA B081_A81E,Y             ; B57E
    STA $0574                   ; B581
    LDA #$B4                    ; B584
    STA $0575                   ; B586
    LDA #$00                    ; B589
    STA $0576                   ; B58B
    LDA #$01                    ; B58E
    STA $0577                   ; B590
    STA $0578                   ; B593
    JSR QueueTileBlock          ; B596
    LDA $05A2                   ; B599
    ASL A                       ; B59C
    TAY                         ; B59D
    LDA B081_A81D,Y             ; B59E
    STA $0573                   ; B5A1
    LDA B081_A81E,Y             ; B5A4
    LDA $0575                   ; B5A7
    CLC                         ; B5AA
    ADC #$02                    ; B5AB
    STA $0575                   ; B5AD
    JSR QueueTileBlock          ; B5B0
    RTS                         ; B5B3
B081_B5B4:
    RTS                         ; B5B4
CountDownFreeze:
; $05A7 - 1 while set (never seen running)
    LDA $05A7                   ; B5B5
    BEQ B081_B5B4               ; B5B8
    DEC $05A7                   ; B5BA
    RTS                         ; B5BD
CheckFormationEdges:
; by direction $0571 checks the outer columns from $05A8 or $05A9 with CheckEdgeColumnEmpty
    LDA $0571                   ; B5BE
    BEQ B081_B5C7               ; B5C1
    JSR CheckRightFormationEdge ; B5C3
    RTS                         ; B5C6
B081_B5C7:
    LDA $05A8                   ; B5C7
    AND #$0F                    ; B5CA
    JSR JumpTableA              ; B5CC
    .word SkipLeftEdgeCheck     ; B5CF
; data region $1035D1-$1035DE (table): bank 081 $B5CF: jump table of CheckFormationEdges by left column $05A8 (8 at $ABC4, DEC at $B6C9 as columns empty), entries 1-8
    .word CheckLeftEdgeColumn0  ; B5D1
    .word CheckLeftEdgeColumn1  ; B5D3
    .word CheckLeftEdgeColumn2  ; B5D5
    .word CheckLeftEdgeColumn3  ; B5D7
    .word CheckLeftEdgeColumn4  ; B5D9
    .word CheckLeftEdgeColumn5  ; B5DB
    .word CheckLeftEdgeColumn6  ; B5DD
    .word CheckLeftEdgeColumn7  ; B5DF
SkipLeftEdgeCheck:
; RTS only; entry 0 of the $05A8 table in CheckFormationEdges
    RTS                         ; B5E1
CheckLeftEdgeColumn0:
; $0572 = 0, CheckEdgeColumnEmpty
    LDA #$00                    ; B5E2
    STA $0572                   ; B5E4
    JSR CheckEdgeColumnEmpty    ; B5E7
    RTS                         ; B5EA
CheckLeftEdgeColumn1:
; $0572 = 1, CheckEdgeColumnEmpty
    LDA #$01                    ; B5EB
    STA $0572                   ; B5ED
    JSR CheckEdgeColumnEmpty    ; B5F0
    RTS                         ; B5F3
CheckLeftEdgeColumn2:
; $0572 = 2, CheckEdgeColumnEmpty
    LDA #$02                    ; B5F4
    STA $0572                   ; B5F6
    JSR CheckEdgeColumnEmpty    ; B5F9
    RTS                         ; B5FC
CheckLeftEdgeColumn3:
; $0572 = 3, CheckEdgeColumnEmpty
    LDA #$03                    ; B5FD
    STA $0572                   ; B5FF
    JSR CheckEdgeColumnEmpty    ; B602
    RTS                         ; B605
CheckLeftEdgeColumn4:
; $0572 = 4, CheckEdgeColumnEmpty
    LDA #$04                    ; B606
    STA $0572                   ; B608
    JSR CheckEdgeColumnEmpty    ; B60B
    RTS                         ; B60E
CheckLeftEdgeColumn5:
; $0572 = 5, CheckEdgeColumnEmpty
    LDA #$05                    ; B60F
    STA $0572                   ; B611
    JSR CheckEdgeColumnEmpty    ; B614
    RTS                         ; B617
CheckLeftEdgeColumn6:
; $0572 = 6, CheckEdgeColumnEmpty
    LDA #$06                    ; B618
    STA $0572                   ; B61A
    JSR CheckEdgeColumnEmpty    ; B61D
    RTS                         ; B620
CheckLeftEdgeColumn7:
; $0572 = 7, CheckEdgeColumnEmpty
    LDA #$07                    ; B621
    STA $0572                   ; B623
    JSR CheckEdgeColumnEmpty    ; B626
    RTS                         ; B629
CheckRightFormationEdge:
; when direction $0571 is not 0: by $05A9 checks columns 7 down to 0 with CheckEdgeColumnEmpty
    LDA $05A9                   ; B62A
    AND #$0F                    ; B62D
    JSR JumpTableA              ; B62F
    .word SkipRightEdgeCheck    ; B632
; data region $103634-$103641 (table): bank 081 $B632: jump table of CheckFormationEdges by right column $05A9 (8 at $ABC7, DEC at $B6CD as columns empty), entries 1-8
    .word CheckRightEdgeColumn7 ; B634
    .word CheckRightEdgeColumn6 ; B636
    .word CheckRightEdgeColumn5 ; B638
    .word CheckRightEdgeColumn4 ; B63A
    .word CheckRightEdgeColumn3 ; B63C
    .word CheckRightEdgeColumn2 ; B63E
    .word CheckRightEdgeColumn1 ; B640
    .word CheckRightEdgeColumn0 ; B642
SkipRightEdgeCheck:
; RTS only; entry 0 of the $05A9 table
    RTS                         ; B644
CheckRightEdgeColumn7:
; $0572 = 7, CheckEdgeColumnEmpty
    LDA #$07                    ; B645
    STA $0572                   ; B647
    JSR CheckEdgeColumnEmpty    ; B64A
    RTS                         ; B64D
CheckRightEdgeColumn6:
; $0572 = 6, CheckEdgeColumnEmpty
    LDA #$06                    ; B64E
    STA $0572                   ; B650
    JSR CheckEdgeColumnEmpty    ; B653
    RTS                         ; B656
CheckRightEdgeColumn5:
; $0572 = 5, CheckEdgeColumnEmpty
    LDA #$05                    ; B657
    STA $0572                   ; B659
    JSR CheckEdgeColumnEmpty    ; B65C
    RTS                         ; B65F
CheckRightEdgeColumn4:
; $0572 = 4, CheckEdgeColumnEmpty
    LDA #$04                    ; B660
    STA $0572                   ; B662
    JSR CheckEdgeColumnEmpty    ; B665
    RTS                         ; B668
CheckRightEdgeColumn3:
; $0572 = 3, CheckEdgeColumnEmpty
    LDA #$03                    ; B669
    STA $0572                   ; B66B
    JSR CheckEdgeColumnEmpty    ; B66E
    RTS                         ; B671
CheckRightEdgeColumn2:
; $0572 = 2, CheckEdgeColumnEmpty
    LDA #$02                    ; B672
    STA $0572                   ; B674
    JSR CheckEdgeColumnEmpty    ; B677
    RTS                         ; B67A
CheckRightEdgeColumn1:
; $0572 = 1, CheckEdgeColumnEmpty
    LDA #$01                    ; B67B
    STA $0572                   ; B67D
    JSR CheckEdgeColumnEmpty    ; B680
    RTS                         ; B683
CheckRightEdgeColumn0:
; $0572 = 0, CheckEdgeColumnEmpty
    LDA #$00                    ; B684
    STA $0572                   ; B686
    JSR CheckEdgeColumnEmpty    ; B689
    RTS                         ; B68C
CheckEdgeColumnEmpty:
; column $0572: when it has no creature left (never seen) widens the travel $057B and steps $05A8/$05A9
    LDA $0572                   ; B68D
    ASL A                       ; B690
    ASL A                       ; B691
    ASL A                       ; B692
    TAY                         ; B693
    LDA $0600,Y                 ; B694
    BNE B081_B6A9               ; B697
    LDA $0572                   ; B699
    CLC                         ; B69C
    ADC #$08                    ; B69D
    STA $0572                   ; B69F
    CMP #$20                    ; B6A2
    BCS B081_B6AA               ; B6A4
    JMP CheckEdgeColumnEmpty    ; B6A6
B081_B6A9:
    RTS                         ; B6A9
B081_B6AA:
    LDA $057B                   ; B6AA
    CLC                         ; B6AD
    ADC #$18                    ; B6AE
    STA $057B                   ; B6B0
    LDA $058C                   ; B6B3
    CLC                         ; B6B6
    ADC #$10                    ; B6B7
    STA $058C                   ; B6B9
    LDA $058D                   ; B6BC
    ADC #$00                    ; B6BF
    STA $058D                   ; B6C1
    LDA $0571                   ; B6C4
    BNE B081_B6CD               ; B6C7
    DEC $05A8                   ; B6C9
    RTS                         ; B6CC
B081_B6CD:
    DEC $05A9                   ; B6CD
    RTS                         ; B6D0
B081_B6D1:
    RTS                         ; B6D1
MoveFormationDown:
; when $05AB is set: descent $0594 + 1; at the limit $05AC state $45, else RestoreRowAboveFormation, SetFormationVramOffset, RedrawFormationRows, $0591 + 8
    LDA $05AB                   ; B6D2
    BEQ B081_B6D1               ; B6D5
    INC $0594                   ; B6D7
    LDA $0594                   ; B6DA
    CMP $05AC                   ; B6DD
    BCS B081_B6FA               ; B6E0
    JSR RestoreRowAboveFormation; B6E2
    JSR SetFormationVramOffset  ; B6E5
    JSR RedrawFormationRows     ; B6E8
    LDA $0591                   ; B6EB
    CLC                         ; B6EE
    ADC #$08                    ; B6EF
    STA $0591                   ; B6F1
    LDA #$00                    ; B6F4
    STA $05AB                   ; B6F6
    RTS                         ; B6F9
B081_B6FA:
    LDA #$00                    ; B6FA
    STA IRQEnable               ; B6FC
    LDA #$45                    ; B6FE
    JSR SetStateMajor           ; B700
    RTS                         ; B703
RestoreRowAboveFormation:
; WaitFrameDrawingObjects, then 24 tiles of the stage screen at $AED2[$0594] queued over themselves
    JSR WaitFrameDrawingObjects ; B704
    LDA $0594                   ; B707
    ASL A                       ; B70A
    TAY                         ; B70B
    LDA B081_AED2,Y             ; B70C
    STA $04                     ; B70F
    STA $02                     ; B711
    LDA B081_AED3,Y             ; B713
    STA $05                     ; B716
    STA $03                     ; B718
    LDA #$18                    ; B71A
    STA $06                     ; B71C
    LDA #$01                    ; B71E
    STA $07                     ; B720
    JSR QueueScreenBlockX2      ; B722
    JSR WaitFrameDrawingObjects ; B725
    RTS                         ; B728
WaitFrameDrawingObjects:
; one frame of object processing (AllEVTCVTFun, AllEVTPosiFun, AllEVTActFunBanked, DrawObjects) and WaitNMI
    LDA NMIFlag                 ; B729
    ORA #$80                    ; B72B
    STA NMIFlag                 ; B72D
    JSR ClrACTFun               ; B72F
    JSR AllEVTCVTFun            ; B732
    JSR AllEVTPosiFun           ; B735
    JSR AllEVTActFunBanked      ; B738
    JSR DrawObjects             ; B73B
    LDA NMIFlag                 ; B73E
    AND #$7F                    ; B740
    STA NMIFlag                 ; B742
    JSR WaitNMI                 ; B744
    LDA NMIFlag                 ; B747
    ORA #$80                    ; B749
    STA NMIFlag                 ; B74B
    JSR ClrACTFun               ; B74D
    RTS                         ; B750
RedrawFormationRows:
; jumps through the table after JumpTableA by descent $0594: redraw 32, 24, 16 or 8 creatures
    LDA $0594                   ; B751
    AND #$1F                    ; B754
    JSR JumpTableA              ; B756
    .word SkipFormationRedraw   ; B759
    .word RedrawFormation32     ; B75B
    .word RedrawFormation32     ; B75D
    .word RedrawFormation32     ; B75F
    .word RedrawFormation32     ; B761
; data region $103763-$10376E (table): bank 081 $B759: jump table of RedrawFormationRows ($B751), entries 1-10 for descent $0594 (INC at $B6D7, stops at limit $05AC = $0B set at $ABD1, so 1-10 here)
    .word RedrawFormation32     ; B763
    .word RedrawFormation32     ; B765
    .word RedrawFormation32     ; B767
    .word RedrawFormation32     ; B769
    .word RedrawFormation32     ; B76B
    .word RedrawFormation32     ; B76D
    .word RedrawFormation24     ; B76F
    .word RedrawFormation24     ; B771
    .word RedrawFormation16     ; B773
    .word RedrawFormation16     ; B775
    .word RedrawFormation8      ; B777
    .word RedrawFormation8      ; B779
SkipFormationRedraw:
; RTS only; descent 0 entry of RedrawFormationRows
    RTS                         ; B77B
RedrawFormation32:
; $05AD = $20, RedrawFormation
    LDA #$20                    ; B77C
    STA $05AD                   ; B77E
    JSR RedrawFormation         ; B781
    RTS                         ; B784
RedrawFormation24:
; $05AD = $18, RedrawFormation
    LDA #$18                    ; B785
    STA $05AD                   ; B787
    JSR RedrawFormation         ; B78A
    RTS                         ; B78D
RedrawFormation16:
; $05AD = $10, RedrawFormation
    LDA #$10                    ; B78E
    STA $05AD                   ; B790
    JSR RedrawFormation         ; B793
    RTS                         ; B796
RedrawFormation8:
; $05AD = 8, RedrawFormation
    LDA #$08                    ; B797
    STA $05AD                   ; B799
    JSR RedrawFormation         ; B79C
    RTS                         ; B79F
RedrawFormation:
; creatures 0 to $05AD - 1: ClearEmptyCreatureKind, tile block by kind
    LDA #$00                    ; B7A0
    STA $0572                   ; B7A2
B081_B7A5:
    LDA $0572                   ; B7A5
    ASL A                       ; B7A8
    TAY                         ; B7A9
    LDA B081_AE92,Y             ; B7AA
    STA $0575                   ; B7AD
    LDA B081_AE93,Y             ; B7B0
    STA $0576                   ; B7B3
    LDA $0575                   ; B7B6
    CLC                         ; B7B9
    ADC $0592                   ; B7BA
    STA $0575                   ; B7BD
    LDA $0576                   ; B7C0
    ADC $0593                   ; B7C3
    STA $0576                   ; B7C6
    JSR ClearEmptyCreatureKind  ; B7C9
    LDA $0601,Y                 ; B7CC
    ASL A                       ; B7CF
    TAY                         ; B7D0
    LDA B081_AF16,Y             ; B7D1
    STA $0573                   ; B7D4
    LDA B081_AF17,Y             ; B7D7
    STA $0574                   ; B7DA
    LDA #$02                    ; B7DD
    STA $0577                   ; B7DF
    STA $0578                   ; B7E2
    JSR QueueTileBlock          ; B7E5
    INC $0572                   ; B7E8
    LDA $0572                   ; B7EB
    CMP $05AD                   ; B7EE
    BCS B081_B7F6               ; B7F1
    JMP B081_B7A5               ; B7F3
B081_B7F6:
    RTS                         ; B7F6
ClearEmptyCreatureKind:
; kind $0601 = 0 for creature $0572 if its state is 0
    LDA $0572                   ; B7F7
    ASL A                       ; B7FA
    ASL A                       ; B7FB
    ASL A                       ; B7FC
    TAY                         ; B7FD
    LDA $0600,Y                 ; B7FE
    BNE B081_B7F6               ; B801
    LDA #$00                    ; B803
    STA $0601,Y                 ; B805
    RTS                         ; B808
CheckLowestRowCleared:
; by rows left $05AE: CheckRowEmpty from creature 0, 8, 16 or 24
    LDA $05AE                   ; B809
    AND #$0F                    ; B80C
    JSR JumpTableA              ; B80E
    .word SkipRowCheck          ; B811
; data region $103813-$103818 (table): bank 081 $B811: jump table of CheckLowestRowCleared ($B809) by rows $05AE (4 at $ABCC, DEC at $B860 per cleared row), entries 1-4
    .word CheckRow0Empty        ; B813
    .word CheckRow1Empty        ; B815
    .word CheckRow2Empty        ; B817
    .word CheckRow3Empty        ; B819
SkipRowCheck:
; RTS only; entry 0 (no rows left) of CheckLowestRowCleared
    RTS                         ; B81B
CheckRow0Empty:
; CheckRowEmpty from creature 0
    LDA #$00                    ; B81C
    STA $0572                   ; B81E
    JSR CheckRowEmpty           ; B821
    RTS                         ; B824
CheckRow1Empty:
; CheckRowEmpty from creature 8
    LDA #$08                    ; B825
    STA $0572                   ; B827
    JSR CheckRowEmpty           ; B82A
    RTS                         ; B82D
CheckRow2Empty:
; CheckRowEmpty from creature 16
    LDA #$10                    ; B82E
    STA $0572                   ; B830
    JSR CheckRowEmpty           ; B833
    RTS                         ; B836
CheckRow3Empty:
; CheckRowEmpty from creature 24
    LDA #$18                    ; B837
    STA $0572                   ; B839
    JSR CheckRowEmpty           ; B83C
    RTS                         ; B83F
B081_B840:
    RTS                         ; B840
CheckRowEmpty:
; when the 8 creatures from $0572 are all gone: descent limit $05AC + 2, rows $05AE - 1
    LDX #$00                    ; B841
B081_B843:
    LDA $0572                   ; B843
    ASL A                       ; B846
    ASL A                       ; B847
    ASL A                       ; B848
    TAY                         ; B849
    LDA $0600,Y                 ; B84A
    BNE B081_B840               ; B84D
    INX                         ; B84F
    INC $0572                   ; B850
    CPX #$08                    ; B853
    BCS B081_B85A               ; B855
    JMP B081_B843               ; B857
B081_B85A:
    INC $05AC                   ; B85A
    INC $05AC                   ; B85D
    DEC $05AE                   ; B860
    RTS                         ; B863
B081_B864:
    DEC $05B3                   ; B864
    RTS                         ; B867
B081_B868:
    RTS                         ; B868
MoveFormation:
; after the start delay $05B3 and unless frozen: moves the formation offsets $057C/$058E and $058F/$0590 by the speed $058C/$058D (right; MoveFormationLeft for direction $0571 = 1), then CheckFormationTurn
    LDA $05B3                   ; B869
    BNE B081_B864               ; B86C
    LDA $05A7                   ; B86E
    BNE B081_B868               ; B871
    LDA $0571                   ; B873
    BEQ B081_B87C               ; B876
    JSR MoveFormationLeft       ; B878
    RTS                         ; B87B
B081_B87C:
    LDA $058E                   ; B87C
    CLC                         ; B87F
    ADC $058C                   ; B880
    STA $058E                   ; B883
    LDA $057C                   ; B886
    ADC $058D                   ; B889
    STA $057C                   ; B88C
    LDA $058F                   ; B88F
    CLC                         ; B892
    ADC $058C                   ; B893
    STA $058F                   ; B896
    LDA $0590                   ; B899
    ADC $058D                   ; B89C
    STA $0590                   ; B89F
    LDA $056F                   ; B8A2
    AND #$80                    ; B8A5
    STA $0587                   ; B8A7
    LDA $058B                   ; B8AA
    SEC                         ; B8AD
    SBC $058C                   ; B8AE
    STA $058B                   ; B8B1
    LDA $056F                   ; B8B4
    SBC $058D                   ; B8B7
    STA $056F                   ; B8BA
    LDA $056F                   ; B8BD
    CMP #$80                    ; B8C0
    BCS B081_B8C8               ; B8C2
    JSR CheckFormationTurn      ; B8C4
    RTS                         ; B8C7
B081_B8C8:
    AND #$80                    ; B8C8
    CMP $0587                   ; B8CA
    BEQ B081_B8DA               ; B8CD
    LDA $057A                   ; B8CF
    EOR #$01                    ; B8D2
    STA $057A                   ; B8D4
    JSR CountFormationPasses    ; B8D7
B081_B8DA:
    JSR CheckFormationTurn      ; B8DA
    RTS                         ; B8DD
MoveFormationLeft:
; the same with the X offset decreasing
    LDA $058E                   ; B8DE
    CLC                         ; B8E1
    ADC $058C                   ; B8E2
    STA $058E                   ; B8E5
    LDA $057C                   ; B8E8
    ADC $058D                   ; B8EB
    STA $057C                   ; B8EE
    LDA $058F                   ; B8F1
    SEC                         ; B8F4
    SBC $058C                   ; B8F5
    STA $058F                   ; B8F8
    LDA $0590                   ; B8FB
    SBC $058D                   ; B8FE
    STA $0590                   ; B901
    LDA $056F                   ; B904
    AND #$80                    ; B907
    STA $0587                   ; B909
    LDA $058B                   ; B90C
    CLC                         ; B90F
    ADC $058C                   ; B910
    STA $058B                   ; B913
    LDA $056F                   ; B916
    ADC $058D                   ; B919
    STA $056F                   ; B91C
    LDA $056F                   ; B91F
    CMP #$80                    ; B922
    BCC B081_B92A               ; B924
    JSR CheckFormationTurn      ; B926
    RTS                         ; B929
B081_B92A:
    AND #$80                    ; B92A
    CMP $0587                   ; B92C
    BEQ B081_B93C               ; B92F
    LDA $057A                   ; B931
    EOR #$01                    ; B934
    STA $057A                   ; B936
    JSR CountFormationPasses    ; B939
B081_B93C:
    JSR CheckFormationTurn      ; B93C
    RTS                         ; B93F
CheckFormationTurn:
; when the travel $057C reaches $057B ($20 the first time): direction $0571 reversed, travel cleared
    LDA $057D                   ; B940
    BEQ B081_B95E               ; B943
    LDA $057C                   ; B945
    CMP $057B                   ; B948
    BCC B081_B95D               ; B94B
    LDA $0571                   ; B94D
    EOR #$01                    ; B950
    STA $0571                   ; B952
    LDA #$00                    ; B955
    STA $057C                   ; B957
    STA $058E                   ; B95A
B081_B95D:
    RTS                         ; B95D
B081_B95E:
    LDA $057C                   ; B95E
    CMP #$20                    ; B961
    BCC B081_B95D               ; B963
    LDA $0571                   ; B965
    EOR #$01                    ; B968
    STA $0571                   ; B96A
    LDA #$00                    ; B96D
    STA $057C                   ; B96F
    STA $058E                   ; B972
    LDA #$01                    ; B975
    STA $057D                   ; B977
    RTS                         ; B97A
CountFormationPasses:
; $05AA + 1; at 4: $05AB = 1 (MoveFormationDown) and the count restarts
    INC $05AA                   ; B97B
    LDA $05AA                   ; B97E
    CMP #$04                    ; B981
    BCS B081_B986               ; B983
    RTS                         ; B985
B081_B986:
    LDA #$01                    ; B986
    STA $05AB                   ; B988
    LDA #$00                    ; B98B
    STA $05AA                   ; B98D
    RTS                         ; B990
DrawScore:
; AddScoreAndDraw with 0
    LDA #$00                    ; B991
    STA $05A6                   ; B993
    JSR AddScoreAndDraw         ; B996
    RTS                         ; B999
SetLevelBackdrop:
; colour from the table at $B9B9 by level into entry 0 of the eight palettes ($0400-$041C)
    LDY $057E                   ; B99A
    LDA B081_B9B9,Y             ; B99D
    STA PaletteBuffer           ; B9A0
    STA $0404                   ; B9A3
    STA $0408                   ; B9A6
    STA $040C                   ; B9A9
    STA $0410                   ; B9AC
    STA $0414                   ; B9AF
    STA $0418                   ; B9B2
    STA $041C                   ; B9B5
    RTS                         ; B9B8
B081_B9B9:
    .byte $21,$21
; data region $1039BB-$1039C2 (table): bank 081 $B9B9: backdrop colour of levels 1-9, read by SetLevelBackdrop ($B99A)
    .byte $13,$03,$13,$03,$21,$03,$13,$21
SetLevelStage:
; stage number $52 from the table at $B9CC by level $057E
    LDY $057E                   ; B9C3
    LDA B081_B9CC,Y             ; B9C6
    STA $52                     ; B9C9
    RTS                         ; B9CB
B081_B9CC:
    .byte $01,$01
; data region $1039CE-$1039D5 (table): bank 081 $B9CC: stage number of levels 1-9, read by SetLevelStage ($B9C3)
    .byte $01,$01,$02,$02,$02,$03,$03,$03
B081_B9D6:
    RTS                         ; B9D6
CheckFormationCleared:
; when no creature is left (never seen): next level (state $43), once the level number reaches 10 the final screen ($05B2 = 2, state $46)
    LDA #$00                    ; B9D7
    STA $0572                   ; B9D9
B081_B9DC:
    LDA $0572                   ; B9DC
    ASL A                       ; B9DF
    ASL A                       ; B9E0
    ASL A                       ; B9E1
    TAY                         ; B9E2
    LDA $0600,Y                 ; B9E3
    BNE B081_B9D6               ; B9E6
    INC $0572                   ; B9E8
    LDA $0572                   ; B9EB
    CMP #$20                    ; B9EE
    BCS B081_B9F5               ; B9F0
    JMP B081_B9DC               ; B9F2
B081_B9F5:
    LDA #$00                    ; B9F5
    STA IRQEnable               ; B9F7
    INC $057E                   ; B9F9
    LDA $057E                   ; B9FC
    CMP #$0A                    ; B9FF
    BCS B081_BA0C               ; BA01
    JSR ClearAllObjects         ; BA03
    LDA #$43                    ; BA06
    JSR SetStateMajor           ; BA08
    RTS                         ; BA0B
B081_BA0C:
    LDA #$00                    ; BA0C
    STA $05B1                   ; BA0E
    LDA #$02                    ; BA11
    STA $05B2                   ; BA13
    JSR ClearAllObjects         ; BA16
    LDA #$46                    ; BA19
    JSR SetStateMajor           ; BA1B
    RTS                         ; BA1E
B081_BA1F:
    RTS                         ; BA1F
InsertTopScore:
; score $05A5/$05A4 against the eight entries at $0720; overwrites the first lower entry with score and level (the entries below are not moved down)
    LDY #$00                    ; BA20
B081_BA22:
    LDA $0720,Y                 ; BA22
    CMP $05A5                   ; BA25
    BCS B081_BA3D               ; BA28
    LDA $05A5                   ; BA2A
    STA $0720,Y                 ; BA2D
    LDA $05A4                   ; BA30
    STA $0721,Y                 ; BA33
    LDA $057E                   ; BA36
    STA $0722,Y                 ; BA39
    RTS                         ; BA3C
B081_BA3D:
    CMP $05A5                   ; BA3D
    BEQ B081_BA4C               ; BA40
    INY                         ; BA42
    INY                         ; BA43
    INY                         ; BA44
    CPY #$18                    ; BA45
    BCS B081_BA1F               ; BA47
    JMP B081_BA22               ; BA49
B081_BA4C:
    LDA $0721,Y                 ; BA4C
    CMP $05A4                   ; BA4F
    BCS B081_BA67               ; BA52
    LDA $05A5                   ; BA54
    STA $0720,Y                 ; BA57
    LDA $05A4                   ; BA5A
    STA $0721,Y                 ; BA5D
    LDA $057E                   ; BA60
    STA $0722,Y                 ; BA63
    RTS                         ; BA66
B081_BA67:
    INY                         ; BA67
    INY                         ; BA68
    INY                         ; BA69
    CPY #$18                    ; BA6A
    BCS B081_BA1F               ; BA6C
    JMP B081_BA22               ; BA6E
B081_BA71:
    .byte $00
B081_BA72:
    .byte $08
; data region $103A73-$103A78 (table): bank 081 $BA71: digit tile sources 0-9, read by DrawPlayerScoreOnTable ($BBE8) for the score digits
    .byte $02,$08,$04,$08,$06,$08,$08,$08,$0A,$08
; data region $103A7D-$103A84 (table): bank 081 $BA71: digit tile sources 0-9, read by DrawPlayerScoreOnTable ($BBE8) for the score digits
    .byte $0C,$08,$0E,$08,$10,$08,$12,$08
B081_BA85:
    .byte $40
B081_BA86:
    .byte $08,$42,$08,$44,$08,$46,$08,$48,$08,$4A,$08,$4C,$08,$4E,$08,$50
    .byte $08
; data region $103A97-$103A98 (table): bank 081 $BA85: digit tile sources 0-9, read by DrawTopScoreTable ($BAB9) for the score digits
    .byte $52,$08
B081_BA99:
    .byte $96
B081_BA9A:
    .byte $02,$16,$03,$96,$03,$16,$04,$96,$04,$16,$05,$96,$05,$16,$06
B081_BAA9:
    .byte $B4
B081_BAAA:
    .byte $02,$34,$03,$B4,$03,$34,$04,$B4,$04,$34,$05,$B4,$05,$34,$06
DrawTopScoreTable:
; eight entries of $0720: five score digits, a last digit and the level, as tiles at the offsets from $BA99
    LDA #$00                    ; BAB9
    STA $05AF                   ; BABB
    STA $05B0                   ; BABE
B081_BAC1:
    LDY $05AF                   ; BAC1
    LDA $0720,Y                 ; BAC4
    STA $0580                   ; BAC7
    LDA $0721,Y                 ; BACA
    STA $057F                   ; BACD
    LDA #$10                    ; BAD0
    STA $0581                   ; BAD2
    LDA #$27                    ; BAD5
    STA $0582                   ; BAD7
    JSR DivideKeepRemainder     ; BADA
    LDA $00                     ; BADD
    ASL A                       ; BADF
    TAY                         ; BAE0
    LDA B081_BA85,Y             ; BAE1
    STA $0573                   ; BAE4
    LDA B081_BA86,Y             ; BAE7
    STA $0574                   ; BAEA
    LDA $05B0                   ; BAED
    ASL A                       ; BAF0
    TAY                         ; BAF1
    LDA B081_BA99,Y             ; BAF2
    STA $0575                   ; BAF5
    LDA B081_BA9A,Y             ; BAF8
    STA $0576                   ; BAFB
    LDA #$01                    ; BAFE
    STA $0577                   ; BB00
    STA $0578                   ; BB03
    JSR QueueTileBlock          ; BB06
    LDA #$E8                    ; BB09
    STA $0581                   ; BB0B
    LDA #$03                    ; BB0E
    STA $0582                   ; BB10
    JSR DivideKeepRemainder     ; BB13
    LDA $00                     ; BB16
    ASL A                       ; BB18
    TAY                         ; BB19
    LDA B081_BA85,Y             ; BB1A
    STA $0573                   ; BB1D
    LDA B081_BA86,Y             ; BB20
    STA $0574                   ; BB23
    LDA $0575                   ; BB26
    CLC                         ; BB29
    ADC #$02                    ; BB2A
    STA $0575                   ; BB2C
    JSR QueueTileBlock          ; BB2F
    LDA #$64                    ; BB32
    STA $0581                   ; BB34
    LDA #$00                    ; BB37
    STA $0582                   ; BB39
    JSR DivideKeepRemainder     ; BB3C
    LDA $00                     ; BB3F
    ASL A                       ; BB41
    TAY                         ; BB42
    LDA B081_BA85,Y             ; BB43
    STA $0573                   ; BB46
    LDA B081_BA86,Y             ; BB49
    STA $0574                   ; BB4C
    LDA $0575                   ; BB4F
    CLC                         ; BB52
    ADC #$02                    ; BB53
    STA $0575                   ; BB55
    JSR QueueTileBlock          ; BB58
    LDA #$0A                    ; BB5B
    STA $0581                   ; BB5D
    LDA #$00                    ; BB60
    STA $0582                   ; BB62
    JSR DivideKeepRemainder     ; BB65
    LDA $00                     ; BB68
    ASL A                       ; BB6A
    TAY                         ; BB6B
    LDA B081_BA85,Y             ; BB6C
    STA $0573                   ; BB6F
    LDA B081_BA86,Y             ; BB72
    STA $0574                   ; BB75
    LDA $0575                   ; BB78
    CLC                         ; BB7B
    ADC #$02                    ; BB7C
    STA $0575                   ; BB7E
    JSR QueueTileBlock          ; BB81
    LDA $057F                   ; BB84
    ASL A                       ; BB87
    TAY                         ; BB88
    LDA B081_BA85,Y             ; BB89
    STA $0573                   ; BB8C
    LDA B081_BA86,Y             ; BB8F
    STA $0574                   ; BB92
    LDA $0575                   ; BB95
    CLC                         ; BB98
    ADC #$02                    ; BB99
    STA $0575                   ; BB9B
    JSR QueueTileBlock          ; BB9E
    LDY $05AF                   ; BBA1
    LDA $0722,Y                 ; BBA4
    ASL A                       ; BBA7
    TAY                         ; BBA8
    LDA B081_BA85,Y             ; BBA9
    STA $0573                   ; BBAC
    LDA B081_BA86,Y             ; BBAF
    STA $0574                   ; BBB2
    LDA $05B0                   ; BBB5
    ASL A                       ; BBB8
    TAY                         ; BBB9
    LDA B081_BAA9,Y             ; BBBA
    STA $0575                   ; BBBD
    LDA B081_BAAA,Y             ; BBC0
    STA $0576                   ; BBC3
    LDA #$01                    ; BBC6
    STA $0577                   ; BBC8
    STA $0578                   ; BBCB
    JSR QueueTileBlock          ; BBCE
    LDA $05AF                   ; BBD1
    CLC                         ; BBD4
    ADC #$03                    ; BBD5
    STA $05AF                   ; BBD7
    INC $05B0                   ; BBDA
    LDA $05B0                   ; BBDD
    CMP #$08                    ; BBE0
    BCS B081_BBE7               ; BBE2
    JMP B081_BAC1               ; BBE4
B081_BBE7:
    RTS                         ; BBE7
DrawPlayerScoreOnTable:
; score $05A4/$05A5 as digits at offset $06A6
    LDA $05A4                   ; BBE8
    STA $057F                   ; BBEB
    LDA $05A5                   ; BBEE
    STA $0580                   ; BBF1
    LDA #$10                    ; BBF4
    STA $0581                   ; BBF6
    LDA #$27                    ; BBF9
    STA $0582                   ; BBFB
    JSR DivideKeepRemainder     ; BBFE
    LDA $00                     ; BC01
    ASL A                       ; BC03
    TAY                         ; BC04
    LDA B081_BA71,Y             ; BC05
    STA $0573                   ; BC08
    LDA B081_BA72,Y             ; BC0B
    STA $0574                   ; BC0E
    LDA #$A6                    ; BC11
    STA $0575                   ; BC13
    LDA #$06                    ; BC16
    STA $0576                   ; BC18
    LDA #$01                    ; BC1B
    STA $0577                   ; BC1D
    STA $0578                   ; BC20
    JSR QueueTileBlock          ; BC23
    LDA #$E8                    ; BC26
    STA $0581                   ; BC28
    LDA #$03                    ; BC2B
    STA $0582                   ; BC2D
    JSR DivideKeepRemainder     ; BC30
    LDA $00                     ; BC33
    ASL A                       ; BC35
    TAY                         ; BC36
    LDA B081_BA71,Y             ; BC37
    STA $0573                   ; BC3A
    LDA B081_BA72,Y             ; BC3D
    STA $0574                   ; BC40
    LDA $0575                   ; BC43
    CLC                         ; BC46
    ADC #$02                    ; BC47
    STA $0575                   ; BC49
    JSR QueueTileBlock          ; BC4C
    LDA #$64                    ; BC4F
    STA $0581                   ; BC51
    LDA #$00                    ; BC54
    STA $0582                   ; BC56
    JSR DivideKeepRemainder     ; BC59
    LDA $00                     ; BC5C
    ASL A                       ; BC5E
    TAY                         ; BC5F
    LDA B081_BA71,Y             ; BC60
    STA $0573                   ; BC63
    LDA B081_BA72,Y             ; BC66
    STA $0574                   ; BC69
    LDA $0575                   ; BC6C
    CLC                         ; BC6F
    ADC #$02                    ; BC70
    STA $0575                   ; BC72
    JSR QueueTileBlock          ; BC75
    LDA #$0A                    ; BC78
    STA $0581                   ; BC7A
    LDA #$00                    ; BC7D
    STA $0582                   ; BC7F
    JSR DivideKeepRemainder     ; BC82
    LDA $00                     ; BC85
    ASL A                       ; BC87
    TAY                         ; BC88
    LDA B081_BA71,Y             ; BC89
    STA $0573                   ; BC8C
    LDA B081_BA72,Y             ; BC8F
    STA $0574                   ; BC92
    LDA $0575                   ; BC95
    CLC                         ; BC98
    ADC #$02                    ; BC99
    STA $0575                   ; BC9B
    JSR QueueTileBlock          ; BC9E
    LDA $057F                   ; BCA1
    ASL A                       ; BCA4
    TAY                         ; BCA5
    LDA B081_BA71,Y             ; BCA6
    STA $0573                   ; BCA9
    LDA B081_BA72,Y             ; BCAC
    STA $0574                   ; BCAF
    LDA $0575                   ; BCB2
    CLC                         ; BCB5
    ADC #$02                    ; BCB6
    STA $0575                   ; BCB8
    JSR QueueTileBlock          ; BCBB
    RTS                         ; BCBE
LoseLife:
; lives $05A2/$05A3 (decimal) minus one; restart the level (state $43), or game over ($05B2 = 1, state $46)
    LDA $05A2                   ; BCBF
    BEQ B081_BCD2               ; BCC2
    DEC $05A2                   ; BCC4
    LDA $05A2                   ; BCC7
    BEQ B081_BCE0               ; BCCA
    LDA #$43                    ; BCCC
    JSR SetStateMajor           ; BCCE
    RTS                         ; BCD1
B081_BCD2:
    DEC $05A3                   ; BCD2
    LDA #$09                    ; BCD5
    STA $05A2                   ; BCD7
    LDA #$43                    ; BCDA
    JSR SetStateMajor           ; BCDC
    RTS                         ; BCDF
B081_BCE0:
    LDA $05A3                   ; BCE0
    BEQ B081_BCEB               ; BCE3
    LDA #$43                    ; BCE5
    JSR SetStateMajor           ; BCE7
    RTS                         ; BCEA
B081_BCEB:
    LDA #$01                    ; BCEB
    STA $05B2                   ; BCED
    LDA #$46                    ; BCF0
    JSR SetStateMajor           ; BCF2
    RTS                         ; BCF5
DrawInfoScreenText:
; jumps through the table after JumpTableA by $05B2: points table, game over or final text
    LDA $05B2                   ; BCF6
    AND #$0F                    ; BCF9
    JSR JumpTableA              ; BCFB
    .word DrawPointsScreenText  ; BCFE
    .word DrawGameOverText      ; BD00
; data region $103D02-$103D03 (table): bank 081 $BCFE: jump table of DrawInfoScreenText, entry 2 ($05B2 = 2 set at $BA13 after level 9, the final screen)
    .word DrawFinalText         ; BD02
DrawPointsScreenText:
; eight 16x1 tile blocks with QueueTileBlockAndWait ($05B2 = 0, after the title)
    LDA #$00                    ; BD04
    STA $0573                   ; BD06
    LDA #$08                    ; BD09
    STA $0574                   ; BD0B
    LDA #$90                    ; BD0E
    STA $0575                   ; BD10
    LDA #$02                    ; BD13
    STA $0576                   ; BD15
    LDA #$10                    ; BD18
    STA $0577                   ; BD1A
    LDA #$01                    ; BD1D
    STA $0578                   ; BD1F
    JSR QueueTileBlockAndWait   ; BD22
    LDA #$40                    ; BD25
    STA $0573                   ; BD27
    LDA #$08                    ; BD2A
    STA $0574                   ; BD2C
    LDA #$D0                    ; BD2F
    STA $0575                   ; BD31
    LDA #$02                    ; BD34
    STA $0576                   ; BD36
    JSR QueueTileBlockAndWait   ; BD39
    LDA #$80                    ; BD3C
    STA $0573                   ; BD3E
    LDA #$08                    ; BD41
    STA $0574                   ; BD43
    LDA #$10                    ; BD46
    STA $0575                   ; BD48
    LDA #$03                    ; BD4B
    STA $0576                   ; BD4D
    JSR QueueTileBlockAndWait   ; BD50
    LDA #$C0                    ; BD53
    STA $0573                   ; BD55
    LDA #$08                    ; BD58
    STA $0574                   ; BD5A
    LDA #$50                    ; BD5D
    STA $0575                   ; BD5F
    LDA #$03                    ; BD62
    STA $0576                   ; BD64
    JSR QueueTileBlockAndWait   ; BD67
    LDA #$00                    ; BD6A
    STA $0573                   ; BD6C
    LDA #$09                    ; BD6F
    STA $0574                   ; BD71
    LDA #$90                    ; BD74
    STA $0575                   ; BD76
    LDA #$03                    ; BD79
    STA $0576                   ; BD7B
    JSR QueueTileBlockAndWait   ; BD7E
    LDA #$40                    ; BD81
    STA $0573                   ; BD83
    LDA #$09                    ; BD86
    STA $0574                   ; BD88
    LDA #$D0                    ; BD8B
    STA $0575                   ; BD8D
    LDA #$03                    ; BD90
    STA $0576                   ; BD92
    JSR QueueTileBlockAndWait   ; BD95
    LDA #$80                    ; BD98
    STA $0573                   ; BD9A
    LDA #$09                    ; BD9D
    STA $0574                   ; BD9F
    LDA #$10                    ; BDA2
    STA $0575                   ; BDA4
    LDA #$04                    ; BDA7
    STA $0576                   ; BDA9
    JSR QueueTileBlockAndWait   ; BDAC
    LDA #$C0                    ; BDAF
    STA $0573                   ; BDB1
    LDA #$09                    ; BDB4
    STA $0574                   ; BDB6
    LDA #$50                    ; BDB9
    STA $0575                   ; BDBB
    LDA #$04                    ; BDBE
    STA $0576                   ; BDC0
    JSR QueueTileBlockAndWait   ; BDC3
    RTS                         ; BDC6
DrawGameOverText:
; three 24x1 tile blocks ($05B2 = 1, after the last life)
    LDA #$00                    ; BDC7
    STA $0573                   ; BDC9
    LDA #$0A                    ; BDCC
    STA $0574                   ; BDCE
    LDA #$48                    ; BDD1
    STA $0575                   ; BDD3
    LDA #$03                    ; BDD6
    STA $0576                   ; BDD8
    LDA #$18                    ; BDDB
    STA $0577                   ; BDDD
    LDA #$01                    ; BDE0
    STA $0578                   ; BDE2
    JSR QueueTileBlockAndWait   ; BDE5
    LDA #$40                    ; BDE8
    STA $0573                   ; BDEA
    LDA #$0A                    ; BDED
    STA $0574                   ; BDEF
    LDA #$88                    ; BDF2
    STA $0575                   ; BDF4
    LDA #$03                    ; BDF7
    STA $0576                   ; BDF9
    JSR QueueTileBlockAndWait   ; BDFC
    LDA #$80                    ; BDFF
    STA $0573                   ; BE01
    LDA #$0A                    ; BE04
    STA $0574                   ; BE06
    LDA #$C8                    ; BE09
    STA $0575                   ; BE0B
    LDA #$03                    ; BE0E
    STA $0576                   ; BE10
    JSR QueueTileBlockAndWait   ; BE13
    RTS                         ; BE16
DrawFinalText:
; two 12x1 tile blocks ($05B2 = 2, set by CheckFormationCleared)
    LDA #$C0                    ; BE17
    STA $0573                   ; BE19
    LDA #$0A                    ; BE1C
    STA $0574                   ; BE1E
    LDA #$54                    ; BE21
    STA $0575                   ; BE23
    LDA #$03                    ; BE26
    STA $0576                   ; BE28
    LDA #$0C                    ; BE2B
    STA $0577                   ; BE2D
    LDA #$01                    ; BE30
    STA $0578                   ; BE32
    JSR QueueTileBlockAndWait   ; BE35
    LDA #$00                    ; BE38
    STA $0573                   ; BE3A
    LDA #$0B                    ; BE3D
    STA $0574                   ; BE3F
    LDA #$94                    ; BE42
    STA $0575                   ; BE44
    LDA #$03                    ; BE47
    STA $0576                   ; BE49
    JSR QueueTileBlockAndWait   ; BE4C
    RTS                         ; BE4F
QueueTileBlockAndWait:
; QueueScreenBlockX2 with the block in $0573-$0578, then ends the frame and WaitNMI
    LDA $0573                   ; BE50
    STA $04                     ; BE53
    LDA $0574                   ; BE55
    STA $05                     ; BE58
    LDA $0575                   ; BE5A
    STA $02                     ; BE5D
    LDA $0576                   ; BE5F
    STA $03                     ; BE62
    LDA $0577                   ; BE64
    STA $06                     ; BE67
    LDA $0578                   ; BE69
    STA $07                     ; BE6C
    JSR QueueScreenBlockX2      ; BE6E
    LDA NMIFlag                 ; BE71
    AND #$7F                    ; BE73
    STA NMIFlag                 ; BE75
    JSR WaitNMI                 ; BE77
    RTS                         ; BE7A
RunInfoScreen:
; jumps through the table after JumpTableA by $05B2
    LDA $05B2                   ; BE7B
    AND #$0F                    ; BE7E
    JSR JumpTableA              ; BE80
    .word WaitPointsScreen      ; BE83
    .word WaitGameOverScreen    ; BE85
; data region $103E87-$103E88 (table): bank 081 $BE83: jump table of RunInfoScreen, entry 2 ($05B2 = 2 set at $BA13 after level 9)
    .word WaitFinalScreen       ; BE87
WaitPointsScreen:
; after $FF frames ($05B1) back to the title (state $41)
    LDA $05B1                   ; BE89
    CMP #$FF                    ; BE8C
    BNE B081_BE95               ; BE8E
    LDA #$41                    ; BE90
    JSR SetStateMajor           ; BE92
B081_BE95:
    RTS                         ; BE95
WaitGameOverScreen:
; after $FF frames InsertTopScore and state $48
    LDA $05B1                   ; BE96
    CMP #$FF                    ; BE99
    BNE B081_BEAA               ; BE9B
    LDA #$00                    ; BE9D
    STA $05B1                   ; BE9F
    JSR InsertTopScore          ; BEA2
    LDA #$48                    ; BEA5
    JSR SetStateMajor           ; BEA7
B081_BEAA:
    RTS                         ; BEAA
WaitFinalScreen:
; after $FF frames InsertTopScore and state $48
    LDA $05B1                   ; BEAB
    CMP #$FF                    ; BEAE
    BNE B081_BEBF               ; BEB0
    LDA #$00                    ; BEB2
    STA $05B1                   ; BEB4
    JSR InsertTopScore          ; BEB7
    LDA #$48                    ; BEBA
    JSR SetStateMajor           ; BEBC
B081_BEBF:
    RTS                         ; BEBF
SpawnPauseMessage:
; object type $0B at X $78, Y $80 in slots 1-2; called from the fixed bank ($E8F6)
    LDY #$00                    ; BEC0
    LDA #$0B                    ; BEC2
    STA $0C42                   ; BEC4
    LDA #$00                    ; BEC7
    STA $0C43                   ; BEC9
    LDA #$00                    ; BECC
    STA $0C44                   ; BECE
    LDA #$00                    ; BED1
    STA $0C45                   ; BED3
    LDA #$80                    ; BED6
    STA $0C46                   ; BED8
    LDA #$00                    ; BEDB
    STA $0C47                   ; BEDD
    LDA #$78                    ; BEE0
    STA $0C48                   ; BEE2
    LDA #$00                    ; BEE5
    STA $0C49                   ; BEE7
    LDA #$00                    ; BEEA
    STA $0C4A                   ; BEEC
    LDA #$00                    ; BEEF
    STA $0C4B                   ; BEF1
    LDA #$FF                    ; BEF4
    STA $0C4C                   ; BEF6
    LDA #$00                    ; BEF9
    STA $0C4D                   ; BEFB
    LDA #$0A                    ; BEFE
    STA $0C50                   ; BF00
    LDA #$02                    ; BF03
    STA $0C4E                   ; BF05
    LDA #$00                    ; BF08
    STA $0C4F                   ; BF0A
    LDA #$00                    ; BF0D
    STA $0C51                   ; BF0F
    LDA #$42                    ; BF12
    STA $04                     ; BF14
    LDA #$0C                    ; BF16
    STA $05                     ; BF18
    JSR SpawnObjectSlots1to2    ; BF1A
    RTS                         ; BF1D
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
    .byte $00,$00
