; Chuck Holes -- bank $143, file $286000-$287FFF, CPU $A000-$BFFF
; code 2357 bytes, CPU data 2720, graphics 0, untouched 3316
.segment "BANK_143"

; data region $286000-$286000 (unused): bank 143 $A000: bank ID byte ($06, the bank's offset in the module in 4 KB units, see $282000); nothing reads it
    .byte $06
DispatchGameState:
; called by StateMajor4 ($D247): JumpTableA on the low nibble of StateMajor ($2F) to the State4x handlers
    LDA StateMajor              ; A001
    AND #$0F                    ; A003
    JSR JumpTableA              ; A005
    .word State40               ; A008
    .word State41               ; A00A
    .word State42               ; A00C
    .word State43               ; A00E
    .word State44               ; A010
State40:
    LDA #$A8                    ; A012
    STA PPUCTRL_Shadow          ; A014
    LDA PPUMASK_Shadow          ; A016
    ORA #$1E                    ; A018
    STA PPUMASK_Shadow          ; A01A
    LDA #$40                    ; A01C
    STA Reg2010_Shadow          ; A01E
    LDA #$00                    ; A020
    STA StageNumber             ; A022
    JSR LoadStage               ; A024
    LDA #$00                    ; A027
    STA SndRequest              ; A029
    LDA #$00                    ; A02C
    STA BlinkTimer              ; A02E
    STA BlinkState              ; A031
    LDA #$03                    ; A034
    STA LivesLeft               ; A036
    LDA #$41                    ; A039
    JSR SetStateMajor           ; A03B
    RTS                         ; A03E
State41:
    JSR UpdateBlinkToggle       ; A03F
    LDA PadHeld                 ; A042
    AND #$80                    ; A044
    BEQ B143_A063               ; A046
    LDA #$00                    ; A048
    JSR SetAllScoreDigits       ; A04A
    LDA #$00                    ; A04D
    STA LevelTens               ; A04F
    LDA #$01                    ; A052
    STA LevelIndex              ; A054
    STA LevelOnes               ; A057
    JSR ClearAllObjects         ; A05A
    LDA #$42                    ; A05D
    JSR SetStateMajor           ; A05F
    RTS                         ; A062
B143_A063:
    JSR DrawBlinkingTitleText   ; A063
    RTS                         ; A066
State42:
    LDA LevelIndex              ; A067
    TAY                         ; A06A
    LDA B143_A5DA,Y             ; A06B
    STA LevelNoExitCheck        ; A06E
    LDA #$01                    ; A071
    STA StageNumber             ; A073
    JSR LoadStage               ; A075
    LDA #$01                    ; A078
    STA SndRequest              ; A07A
    JSR DrawLevelNumber         ; A07D
    LDA #$00                    ; A080
    STA ClockOnes               ; A082
    STA ClockFrames             ; A085
    LDA LevelIndex              ; A088
    TAY                         ; A08B
    LDA B143_A5E5,Y             ; A08C
    STA ClockTens               ; A08F
    JSR LoadLevelGrid           ; A092
    JSR DrawLevelGridSlowly     ; A095
    JSR InitLevelFlags          ; A098
    JSR SpawnObjectType9        ; A09B
    JSR SpawnPlayerObject       ; A09E
    JSR SpawnObjectType1        ; A0A1
    JSR SpawnObjectType2        ; A0A4
    JSR SpawnObjectType3        ; A0A7
    JSR SpawnObjectType4        ; A0AA
    JSR SpawnObjectType5        ; A0AD
    JSR SpawnObjectType6        ; A0B0
    JSR SpawnObjectType7        ; A0B3
    JSR SpawnObjectType8        ; A0B6
    JSR SpawnObjectTypeB        ; A0B9
    JSR SpawnObjectType11       ; A0BC
    JSR SpawnObjectTypeC        ; A0BF
    JSR SpawnObjectTypeD        ; A0C2
    JSR SpawnObjectTypeE        ; A0C5
    JSR SpawnObjectTypeF        ; A0C8
    JSR SpawnObjectType10       ; A0CB
    JSR DrawLives               ; A0CE
    JSR DrawClock               ; A0D1
    JSR DrawScore               ; A0D4
    LDA #$43                    ; A0D7
    JSR SetStateMajor           ; A0D9
    RTS                         ; A0DC
B143_A0DD:
    LDA PauseBlocked            ; A0DD
    BNE B143_A0E5               ; A0E0
    JSR HandlePause             ; A0E2
B143_A0E5:
    RTS                         ; A0E5
State43:
    LDA LevelRunning            ; A0E6
    BEQ B143_A0E5               ; A0E9
    JSR UpdateClock             ; A0EB
    LDA LifeLost                ; A0EE
    CMP #$01                    ; A0F1
    BEQ B143_A11D               ; A0F3
    LDA LevelDone               ; A0F5
    BEQ B143_A0DD               ; A0F8
    LDA LevelDone               ; A0FA
    CMP #$02                    ; A0FD
    BNE B143_A0E5               ; A0FF
    JSR AdvanceLevelNumber      ; A101
    LDA LevelIndex              ; A104
    CMP #$0B                    ; A107
    BCC B143_A114               ; A109
    JSR DrawGameEndBlock        ; A10B
    LDA #$44                    ; A10E
    JSR SetStateMajor           ; A110
    RTS                         ; A113
B143_A114:
    JSR ClearAllObjects         ; A114
    LDA #$42                    ; A117
    JSR SetStateMajor           ; A119
    RTS                         ; A11C
B143_A11D:
    JSR ClearAllObjects         ; A11D
    DEC LivesLeft               ; A120
    LDA LivesLeft               ; A123
    BEQ B143_A12E               ; A126
    LDA #$42                    ; A128
    JSR SetStateMajor           ; A12A
    RTS                         ; A12D
B143_A12E:
    JSR DrawGameOverBox         ; A12E
    LDA #$44                    ; A131
    JSR SetStateMajor           ; A133
    RTS                         ; A136
B143_A137:
    RTS                         ; A137
State44:
    INC BlinkTimer              ; A138
    LDA BlinkTimer              ; A13B
    CMP #$60                    ; A13E
    BNE B143_A137               ; A140
    LDA #$40                    ; A142
    JSR SetStateMajor           ; A144
    RTS                         ; A147
SpawnPlayerObject:
; type 0 in slot 0 (hit class 1) at the level's start (table $A676 by $057C): position, grid row $057A/$0571, column $057B/$0572
    LDA #$00                    ; A148
    STA SpawnType               ; A14A
    LDA LevelIndex              ; A14D
    ASL A                       ; A150
    ASL A                       ; A151
    TAY                         ; A152
    LDA B143_A676,Y             ; A153
    STA SpawnX                  ; A156
    LDA B143_A677,Y             ; A159
    STA SpawnY                  ; A15C
    LDA B143_A678,Y             ; A15F
    STA PlayerColumn            ; A162
    STA ProbeColumn             ; A165
    LDA B143_A679,Y             ; A168
    STA PlayerRow               ; A16B
    STA ProbeRow                ; A16E
    LDA #$00                    ; A171
    STA SpawnYHi                ; A173
    STA SpawnXHi                ; A176
    LDA #$0A                    ; A179
    STA SpawnSpriteAttr         ; A17B
    LDA #$01                    ; A17E
    STA SpawnHitClass           ; A180
    JSR FillSpawnRecordDefaults ; A183
    JSR SpawnObjectSlot0        ; A186
    RTS                         ; A189
SpawnObjectType1:
; type 1 in slots 1-13 from the level's entry in table $A6A2 ($057C * 16): position, grid column $057F, row $0580
    LDA #$01                    ; A18A
    STA SpawnType               ; A18C
    LDA LevelIndex              ; A18F
    ASL A                       ; A192
    ASL A                       ; A193
    ASL A                       ; A194
    ASL A                       ; A195
    TAY                         ; A196
    LDA B143_A6A2,Y             ; A197
    STA SpawnX                  ; A19A
    LDA B143_A6A3,Y             ; A19D
    STA SpawnY                  ; A1A0
    LDA B143_A6A4,Y             ; A1A3
    STA Type1Column             ; A1A6
    LDA B143_A6A5,Y             ; A1A9
    STA Type1Row                ; A1AC
    LDA #$00                    ; A1AF
    STA SpawnYHi                ; A1B1
    LDA #$00                    ; A1B4
    STA SpawnXHi                ; A1B6
    LDA #$2A                    ; A1B9
    STA SpawnSpriteAttr         ; A1BB
    JSR FillSpawnRecordDefaults ; A1BE
    JSR SpawnObjectSlots1to13   ; A1C1
    RTS                         ; A1C4
SpawnObjectType2:
; type 2 the same way (table $A6A6), grid $0595/$0596
    LDA #$02                    ; A1C5
    STA SpawnType               ; A1C7
    LDA LevelIndex              ; A1CA
    ASL A                       ; A1CD
    ASL A                       ; A1CE
    ASL A                       ; A1CF
    ASL A                       ; A1D0
    TAY                         ; A1D1
    LDA B143_A6A6,Y             ; A1D2
    STA SpawnX                  ; A1D5
    LDA B143_A6A7,Y             ; A1D8
    STA SpawnY                  ; A1DB
    LDA B143_A6A8,Y             ; A1DE
    STA Type2Column             ; A1E1
    LDA B143_A6A9,Y             ; A1E4
    STA Type2Row                ; A1E7
    LDA #$00                    ; A1EA
    STA SpawnYHi                ; A1EC
    LDA #$00                    ; A1EF
    STA SpawnXHi                ; A1F1
    LDA #$2A                    ; A1F4
    STA SpawnSpriteAttr         ; A1F6
    JSR FillSpawnRecordDefaults ; A1F9
    JSR SpawnObjectSlots1to13   ; A1FC
    RTS                         ; A1FF
SpawnObjectType3:
; type 3 (table $A6AA), grid $0597/$0598
    LDA #$03                    ; A200
    STA SpawnType               ; A202
    LDA LevelIndex              ; A205
    ASL A                       ; A208
    ASL A                       ; A209
    ASL A                       ; A20A
    ASL A                       ; A20B
    TAY                         ; A20C
    LDA B143_A6AA,Y             ; A20D
    STA SpawnX                  ; A210
    LDA B143_A6AB,Y             ; A213
    STA SpawnY                  ; A216
    LDA B143_A6AC,Y             ; A219
    STA Type3Column             ; A21C
    LDA B143_A6AD,Y             ; A21F
    STA Type3Row                ; A222
    LDA #$00                    ; A225
    STA SpawnYHi                ; A227
    LDA #$00                    ; A22A
    STA SpawnXHi                ; A22C
    LDA #$2A                    ; A22F
    STA SpawnSpriteAttr         ; A231
    JSR FillSpawnRecordDefaults ; A234
    JSR SpawnObjectSlots1to13   ; A237
    RTS                         ; A23A
SpawnObjectType4:
; type 4 (table $A6AE), grid $0599/$059A
    LDA #$04                    ; A23B
    STA SpawnType               ; A23D
    LDA LevelIndex              ; A240
    ASL A                       ; A243
    ASL A                       ; A244
    ASL A                       ; A245
    ASL A                       ; A246
    TAY                         ; A247
    LDA B143_A6AE,Y             ; A248
    STA SpawnX                  ; A24B
    LDA B143_A6AF,Y             ; A24E
    STA SpawnY                  ; A251
    LDA B143_A6B0,Y             ; A254
    STA Type4Column             ; A257
    LDA B143_A6B1,Y             ; A25A
    STA Type4Row                ; A25D
    LDA #$00                    ; A260
    STA SpawnYHi                ; A262
    LDA #$00                    ; A265
    STA SpawnXHi                ; A267
    LDA #$2A                    ; A26A
    STA SpawnSpriteAttr         ; A26C
    JSR FillSpawnRecordDefaults ; A26F
    JSR SpawnObjectSlots1to13   ; A272
    RTS                         ; A275
SpawnObjectType5:
; type 5 (table $A752), grid $058C/$058D
    LDA #$05                    ; A276
    STA SpawnType               ; A278
    LDA LevelIndex              ; A27B
    ASL A                       ; A27E
    ASL A                       ; A27F
    ASL A                       ; A280
    ASL A                       ; A281
    TAY                         ; A282
    LDA B143_A752,Y             ; A283
    STA SpawnX                  ; A286
    LDA B143_A753,Y             ; A289
    STA SpawnY                  ; A28C
    LDA B143_A754,Y             ; A28F
    STA Type5Column             ; A292
    LDA B143_A755,Y             ; A295
    STA Type5Row                ; A298
    LDA #$00                    ; A29B
    STA SpawnXHi                ; A29D
    STA SpawnYHi                ; A2A0
    LDA #$4A                    ; A2A3
    STA SpawnSpriteAttr         ; A2A5
    JSR FillSpawnRecordDefaults ; A2A8
    JSR SpawnObjectSlots1to13   ; A2AB
    RTS                         ; A2AE
SpawnObjectType6:
; type 6 (table $A756), grid $05A8/$05A9
    LDA #$06                    ; A2AF
    STA SpawnType               ; A2B1
    LDA LevelIndex              ; A2B4
    ASL A                       ; A2B7
    ASL A                       ; A2B8
    ASL A                       ; A2B9
    ASL A                       ; A2BA
    TAY                         ; A2BB
    LDA B143_A756,Y             ; A2BC
    STA SpawnX                  ; A2BF
    LDA B143_A757,Y             ; A2C2
    STA SpawnY                  ; A2C5
    LDA B143_A758,Y             ; A2C8
    STA Type6Column             ; A2CB
    LDA B143_A759,Y             ; A2CE
    STA Type6Row                ; A2D1
    LDA #$00                    ; A2D4
    STA SpawnXHi                ; A2D6
    STA SpawnYHi                ; A2D9
    LDA #$4A                    ; A2DC
    STA SpawnSpriteAttr         ; A2DE
    JSR FillSpawnRecordDefaults ; A2E1
    JSR SpawnObjectSlots1to13   ; A2E4
    RTS                         ; A2E7
SpawnObjectType7:
; type 7 (table $A75A), grid $05AC/$05AD
    LDA #$07                    ; A2E8
    STA SpawnType               ; A2EA
    LDA LevelIndex              ; A2ED
    ASL A                       ; A2F0
    ASL A                       ; A2F1
    ASL A                       ; A2F2
    ASL A                       ; A2F3
    TAY                         ; A2F4
    LDA B143_A75A,Y             ; A2F5
    STA SpawnX                  ; A2F8
    LDA B143_A75B,Y             ; A2FB
    STA SpawnY                  ; A2FE
    LDA B143_A75C,Y             ; A301
    STA Type7Column             ; A304
    LDA B143_A75D,Y             ; A307
    STA Type7Row                ; A30A
    LDA #$00                    ; A30D
    STA SpawnXHi                ; A30F
    STA SpawnYHi                ; A312
    LDA #$4A                    ; A315
    STA SpawnSpriteAttr         ; A317
    JSR FillSpawnRecordDefaults ; A31A
    JSR SpawnObjectSlots1to13   ; A31D
    RTS                         ; A320
SpawnObjectType8:
; type 8 (table $A75E), grid $05B0/$05B1
    LDA #$08                    ; A321
    STA SpawnType               ; A323
    LDA LevelIndex              ; A326
    ASL A                       ; A329
    ASL A                       ; A32A
    ASL A                       ; A32B
    ASL A                       ; A32C
    TAY                         ; A32D
    LDA B143_A75E,Y             ; A32E
    STA SpawnX                  ; A331
    LDA B143_A75F,Y             ; A334
    STA SpawnY                  ; A337
    LDA B143_A760,Y             ; A33A
    STA Type8Column             ; A33D
    LDA B143_A761,Y             ; A340
    STA Type8Row                ; A343
    LDA #$00                    ; A346
    STA SpawnXHi                ; A348
    STA SpawnYHi                ; A34B
    LDA #$4A                    ; A34E
    STA SpawnSpriteAttr         ; A350
    JSR FillSpawnRecordDefaults ; A353
    JSR SpawnObjectSlots1to13   ; A356
    RTS                         ; A359
SpawnObjectTypeD:
; type $0D (table $A802), grid $05B7/$05B8
    LDA #$0D                    ; A35A
    STA SpawnType               ; A35C
    LDA LevelIndex              ; A35F
    ASL A                       ; A362
    ASL A                       ; A363
    ASL A                       ; A364
    ASL A                       ; A365
    TAY                         ; A366
    LDA B143_A802,Y             ; A367
    STA SpawnX                  ; A36A
    LDA B143_A803,Y             ; A36D
    STA SpawnY                  ; A370
    LDA B143_A804,Y             ; A373
    STA TypeDColumn             ; A376
    LDA B143_A805,Y             ; A379
    STA TypeDRow                ; A37C
    LDA #$00                    ; A37F
    STA SpawnXHi                ; A381
    STA SpawnYHi                ; A384
    LDA #$4A                    ; A387
    STA SpawnSpriteAttr         ; A389
    JSR FillSpawnRecordDefaults ; A38C
    JSR SpawnObjectSlots1to13   ; A38F
    RTS                         ; A392
SpawnObjectTypeE:
; type $0E (table $A806), grid $05BB/$05BC
    LDA #$0E                    ; A393
    STA SpawnType               ; A395
    LDA LevelIndex              ; A398
    ASL A                       ; A39B
    ASL A                       ; A39C
    ASL A                       ; A39D
    ASL A                       ; A39E
    TAY                         ; A39F
    LDA B143_A806,Y             ; A3A0
    STA SpawnX                  ; A3A3
    LDA B143_A807,Y             ; A3A6
    STA SpawnY                  ; A3A9
    LDA B143_A808,Y             ; A3AC
    STA TypeEColumn             ; A3AF
    LDA B143_A809,Y             ; A3B2
    STA TypeERow                ; A3B5
    LDA #$00                    ; A3B8
    STA SpawnXHi                ; A3BA
    STA SpawnYHi                ; A3BD
    LDA #$4A                    ; A3C0
    STA SpawnSpriteAttr         ; A3C2
    JSR FillSpawnRecordDefaults ; A3C5
    JSR SpawnObjectSlots1to13   ; A3C8
    RTS                         ; A3CB
SpawnObjectTypeF:
; type $0F (table $A80A), grid $05BF/$05C0
    LDA #$0F                    ; A3CC
    STA SpawnType               ; A3CE
    LDA LevelIndex              ; A3D1
    ASL A                       ; A3D4
    ASL A                       ; A3D5
    ASL A                       ; A3D6
    ASL A                       ; A3D7
    TAY                         ; A3D8
    LDA B143_A80A,Y             ; A3D9
    STA SpawnX                  ; A3DC
    LDA B143_A80B,Y             ; A3DF
    STA SpawnY                  ; A3E2
    LDA B143_A80C,Y             ; A3E5
    STA TypeFColumn             ; A3E8
    LDA B143_A80D,Y             ; A3EB
    STA TypeFRow                ; A3EE
    LDA #$00                    ; A3F1
    STA SpawnXHi                ; A3F3
    STA SpawnYHi                ; A3F6
    LDA #$4A                    ; A3F9
    STA SpawnSpriteAttr         ; A3FB
    JSR FillSpawnRecordDefaults ; A3FE
    JSR SpawnObjectSlots1to13   ; A401
    RTS                         ; A404
B143_A405:
    RTS                         ; A405
SpawnObjectTypeB:
; only if the level's entry in $A5F2 is not 0: type $0B, hit class 4, slots 14-19, grid $057D/$057E
    LDA #$0B                    ; A406
    STA SpawnType               ; A408
    LDA LevelIndex              ; A40B
    ASL A                       ; A40E
    ASL A                       ; A40F
    TAY                         ; A410
    LDA B143_A5F2,Y             ; A411
    CMP #$00                    ; A414
    BEQ B143_A405               ; A416
    STA SpawnX                  ; A418
    LDA B143_A5F3,Y             ; A41B
    STA SpawnY                  ; A41E
    LDA B143_A5F4,Y             ; A421
    STA TypeBGridColumn         ; A424
    LDA B143_A5F5,Y             ; A427
    STA TypeBGridRow            ; A42A
    LDA #$00                    ; A42D
    STA SpawnXHi                ; A42F
    STA SpawnYHi                ; A432
    LDA #$2A                    ; A435
    STA SpawnSpriteAttr         ; A437
    LDA #$04                    ; A43A
    STA SpawnHitClass           ; A43C
    JSR FillSpawnRecordDefaults ; A43F
    JSR SpawnObjectSlots14to19  ; A442
    RTS                         ; A445
B143_A446:
    RTS                         ; A446
SpawnObjectTypeC:
; only if the level's entry in $A61E is not 0: type $0C, hit class 6, slots 14-19, grid $05C6/$05C7
    LDA #$0C                    ; A447
    STA SpawnType               ; A449
    LDA LevelIndex              ; A44C
    ASL A                       ; A44F
    ASL A                       ; A450
    TAY                         ; A451
    LDA B143_A61E,Y             ; A452
    CMP #$00                    ; A455
    BEQ B143_A446               ; A457
    STA SpawnX                  ; A459
    LDA B143_A61F,Y             ; A45C
    STA SpawnY                  ; A45F
    LDA B143_A620,Y             ; A462
    STA TypeCColumn             ; A465
    LDA B143_A621,Y             ; A468
    STA TypeCRow                ; A46B
    LDA #$00                    ; A46E
    STA SpawnYHi                ; A470
    STA SpawnXHi                ; A473
    LDA #$4A                    ; A476
    STA SpawnSpriteAttr         ; A478
    LDA #$06                    ; A47B
    STA SpawnHitClass           ; A47D
    JSR FillSpawnRecordDefaults ; A480
    JSR SpawnObjectSlots14to19  ; A483
    RTS                         ; A486
B143_A487:
    RTS                         ; A487
SpawnObjectType10:
; only if the level's entry in $A64A is not 0: type $10, hit class 8, slots 14-19
    LDA #$10                    ; A488
    STA SpawnType               ; A48A
    LDA LevelIndex              ; A48D
    ASL A                       ; A490
    TAY                         ; A491
    LDA B143_A64A,Y             ; A492
    CMP #$00                    ; A495
    BEQ B143_A487               ; A497
    STA SpawnX                  ; A499
    LDA B143_A64B,Y             ; A49C
    STA SpawnY                  ; A49F
    LDA #$00                    ; A4A2
    STA SpawnXHi                ; A4A4
    STA SpawnYHi                ; A4A7
    LDA #$0A                    ; A4AA
    STA SpawnSpriteAttr         ; A4AC
    LDA #$08                    ; A4AF
    STA SpawnHitClass           ; A4B1
    JSR FillSpawnRecordDefaults ; A4B4
    JSR SpawnObjectSlots14to19  ; A4B7
    RTS                         ; A4BA
SpawnObjectType11:
; type $11, hit class 5 (the class that ends the level in CheckPlayerHitObject), slots 14-19, position from $A660
    LDA #$11                    ; A4BB
    STA SpawnType               ; A4BD
    LDA LevelIndex              ; A4C0
    ASL A                       ; A4C3
    TAY                         ; A4C4
    LDA B143_A660,Y             ; A4C5
    STA SpawnX                  ; A4C8
    LDA B143_A661,Y             ; A4CB
    STA SpawnY                  ; A4CE
    LDA #$00                    ; A4D1
    STA SpawnXHi                ; A4D3
    STA SpawnYHi                ; A4D6
    LDA #$0A                    ; A4D9
    STA SpawnSpriteAttr         ; A4DB
    JSR FillSpawnRecordDefaults ; A4DE
    LDA #$05                    ; A4E1
    STA SpawnHitClass           ; A4E3
    JSR SpawnObjectSlots14to19  ; A4E6
    RTS                         ; A4E9
FillSpawnRecordDefaults:
; the default fields of the spawn record at $0E82
    LDA #$00                    ; A4EA
    STA SpawnAction             ; A4EC
    LDA #$00                    ; A4EF
    STA SpawnAnimSet            ; A4F1
    LDA #$00                    ; A4F4
    STA SpawnAngle              ; A4F6
    LDA #$00                    ; A4F9
    STA SpawnFlags              ; A4FB
    LDA #$FF                    ; A4FE
    STA SpawnHealth             ; A500
    LDA #$00                    ; A503
    STA SpawnDamage             ; A505
    LDA #$02                    ; A508
    STA SpawnProBank            ; A50A
    LDA #$00                    ; A50D
    STA SpawnFrameBank          ; A50F
    LDA #$00                    ; A512
    STA SpawnByte15             ; A514
    LDA #$82                    ; A517
    STA $04                     ; A519
    LDA #$0E                    ; A51B
    STA $05                     ; A51D
    RTS                         ; A51F
SpawnPauseObject:
; called by HandlePause when Start pauses ($E8F6): type $0A at X $80, Y $88 in slots 20-23 (never run in testing)
    LDY #$00                    ; A520
    LDA #$0A                    ; A522
    STA SpawnType               ; A524
    LDA #$00                    ; A527
    STA SpawnAction             ; A529
    LDA #$00                    ; A52C
    STA SpawnAnimSet            ; A52E
    LDA #$00                    ; A531
    STA SpawnAngle              ; A533
    LDA #$88                    ; A536
    STA SpawnY                  ; A538
    LDA #$00                    ; A53B
    STA SpawnYHi                ; A53D
    LDA #$80                    ; A540
    STA SpawnX                  ; A542
    LDA #$00                    ; A545
    STA SpawnXHi                ; A547
    LDA #$00                    ; A54A
    STA SpawnHitClass           ; A54C
    LDA #$00                    ; A54F
    STA SpawnFlags              ; A551
    LDA #$FF                    ; A554
    STA SpawnHealth             ; A556
    LDA #$00                    ; A559
    STA SpawnDamage             ; A55B
    LDA #$02                    ; A55E
    STA SpawnProBank            ; A560
    LDA #$00                    ; A563
    STA SpawnFrameBank          ; A565
    LDA #$2A                    ; A568
    STA SpawnSpriteAttr         ; A56A
    LDA #$00                    ; A56D
    STA SpawnByte15             ; A56F
    LDA #$82                    ; A572
    STA $04                     ; A574
    LDA #$0E                    ; A576
    STA $05                     ; A578
    JSR EmptyHook               ; A57A
    JSR SpawnObjectSlots20to23  ; A57D
    RTS                         ; A580
DrawClock:
; the digit blocks of $056F at nametable $00BA and $0582 at $00B8 (1 x 2, table $A5C6)
    LDA ClockOnes               ; A581
    ASL A                       ; A584
    TAY                         ; A585
    LDA B143_A5C6,Y             ; A586
    STA $04                     ; A589
    LDA B143_A5C7,Y             ; A58B
    STA $05                     ; A58E
    LDA #$BA                    ; A590
    STA $02                     ; A592
    LDA #$00                    ; A594
    STA $03                     ; A596
    LDA #$01                    ; A598
    STA $06                     ; A59A
    LDA #$02                    ; A59C
    STA $07                     ; A59E
    JSR QueueScreenBlockX2      ; A5A0
    LDA ClockTens               ; A5A3
    ASL A                       ; A5A6
    TAY                         ; A5A7
    LDA B143_A5C6,Y             ; A5A8
    STA $04                     ; A5AB
    LDA B143_A5C7,Y             ; A5AD
    STA $05                     ; A5B0
    LDA #$B8                    ; A5B2
    STA $02                     ; A5B4
    LDA #$00                    ; A5B6
    STA $03                     ; A5B8
    LDA #$01                    ; A5BA
    STA $06                     ; A5BC
    LDA #$02                    ; A5BE
    STA $07                     ; A5C0
    JSR QueueScreenBlockX2      ; A5C2
    RTS                         ; A5C5
B143_A5C6:
; data region $2865C6-$2865C6 (table): bank 143 $A5C6: low byte ($00) of entry 0 (block word $0A00, digit 0) of the 10-word digit block table $A5C6, read by LDA $A5C6,Y at $A586 and $A5A8 in DrawClock (Y = ClockOnes * 2, ClockTens * 2) and at $B2F6 in QueueDigit1x2, just before LDA $A5C7,Y with the same Y; $A5C7 of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 (a digit 0) occurred there; $A5C6 itself is also the discarded read after the RTS at $A5C5, so its own flag is not the evidence
    .byte $00
B143_A5C7:
    .byte $0A,$02,$0A,$04,$0A,$06,$0A,$08,$0A,$0A,$0A,$0C,$0A,$0E,$0A,$10
    .byte $0A,$12,$0A
B143_A5DA:
; data region $2865DA-$2865DA (unused): bank 143 $A5DA: the level-0 entry of the 1-byte-per-level table $A5DA (read at $A06B with LevelIndex); levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107), so it is never read
    .byte $00,$01,$04,$02,$00,$01,$03,$02,$03,$02
; data region $2865E4-$2865E4 (table): level 10 entry of $A5DA (bank 143, 1 byte per level), read at $A06B with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $03
B143_A5E5:
; data region $2865E5-$2865E5 (unused): bank 143 $A5E5: the level-0 entry of the 1-byte-per-level table $A5E5 (read at $A08C with LevelIndex); never read (levels 1-10)
    .byte $00,$03,$03,$04,$04,$05,$05,$06,$06,$07
; data region $2865EF-$2865EF (table): level 10 entry of $A5E5 (bank 143, 1 byte per level), read at $A08C with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $07
; data region $2865F0-$2865F1 (unused): bank 143 $A5F0-$A5F1: two entries past level 10 of the table $A5E5 (values 8 and 8, continuing its 3, 3, 4, 4 ... 7, 7 progression for levels 11 and 12); the game ends after level 10 (CMP #$0B at $A107), so they are never read
    .byte $08,$08
B143_A5F2:
; data region $2865F2-$2865F5 (unused): bank 143 $A5F2-$A5F5: the level-0 entry of the 4-byte-per-level table $A5F2 (SpawnObjectTypeB, $A411 with LevelIndex * 4); never read (levels 1-10)
    .byte $00
B143_A5F3:
    .byte $00
B143_A5F4:
    .byte $00
B143_A5F5:
    .byte $00,$00,$00,$00,$00,$68,$B8,$40,$C8,$48,$A8,$3C,$C8,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$88,$48,$40,$C8,$00,$00,$00,$00,$88,$48,$3C
    .byte $C8,$00,$00,$00,$00,$38,$58,$5C,$C8
B143_A61E:
    .byte $00
B143_A61F:
    .byte $00
B143_A620:
    .byte $00
B143_A621:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$28,$C8,$02
    .byte $0C,$E8,$78,$0E,$07,$18,$C8,$01,$0C,$E8,$48,$0E,$04,$E8,$98,$0E
    .byte $09,$00
; data region $286643-$286645 (unused): bank 143 $A643-$A645: bytes 2-4 of the level-9 entry of the table $A61E (SpawnObjectTypeC, $A452 with LevelIndex * 4); the entry's first byte is 0, so SpawnObjectTypeC returns at $A457 without reading them
    .byte $00,$00,$00
; data region $286646-$286649 (table): level 10 entry of $A61E (bank 143, 4 bytes per level; this entry starts non-zero, so all 4 are read), read at $A452 with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $C8,$38,$0C,$03
B143_A64A:
; data region $28664A-$28664B (unused): bank 143 $A64A-$A64B: the level-0 entry of the 2-byte-per-level table $A64A (SpawnObjectType10, $A492 with LevelIndex * 2); never read (levels 1-10)
    .byte $00
B143_A64B:
    .byte $00,$00,$00,$00,$00,$00,$00,$E8,$88,$28,$38,$58,$B8,$00,$00,$58
    .byte $58,$88,$C8
; data region $28665E-$28665E (table): level 10 entry of $A64A (bank 143, 2 bytes per level; this entry starts with 0, so only that byte is read), read at $A492 with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $00
; data region $28665F-$28665F (unused): bank 143 $A65F: the second byte of the level-10 entry of $A64A; the entry's first byte is 0, so SpawnObjectType10 returns at $A497 without reading it
    .byte $00
B143_A660:
; data region $286660-$286661 (unused): bank 143 $A660-$A661: the level-0 entry of the 2-byte-per-level table $A660 (SpawnObjectType11, $A4C5 with LevelIndex * 2); never read (levels 1-10)
    .byte $00
B143_A661:
    .byte $00,$C8,$98,$B8,$D8,$E8,$88,$18,$D8,$18,$D8,$C8,$D8,$B8,$D8,$D8
    .byte $D8,$C8,$A8
; data region $286674-$286675 (table): level 10 entry of $A660 (bank 143, 2 bytes per level), read at $A4C5 with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $68,$D8
B143_A676:
; data region $286676-$286679 (unused): bank 143 $A676-$A679: the level-0 entry of the player start table $A676 (SpawnPlayerObject, $A153 with LevelIndex * 4); never read (levels 1-10)
    .byte $00
B143_A677:
    .byte $00
B143_A678:
    .byte $00
B143_A679:
    .byte $00,$38,$68,$03,$06,$28,$48,$02,$04,$48,$48,$04,$04,$18,$38,$01
    .byte $03,$88,$78,$08,$07,$48,$38,$04,$03,$D8,$38,$0D,$03,$48,$38,$04
    .byte $03,$18,$88,$01,$08
; data region $28669E-$2866A1 (table): level 10 entry of $A676 (bank 143, 4 bytes per level), read at $A153 with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $18,$C8,$01,$0C
B143_A6A2:
; data region $2866A2-$2866B1 (unused): bank 143 $A6A2-$A6B1: the level-0 entry of the 16-byte-per-level table $A6A2 (SpawnObjectType1 and the next spawners, $A197-$A25A with LevelIndex * 16); never read (levels 1-10)
    .byte $00
B143_A6A3:
    .byte $00
B143_A6A4:
    .byte $00
B143_A6A5:
    .byte $00
B143_A6A6:
    .byte $00
B143_A6A7:
    .byte $00
B143_A6A8:
    .byte $00
B143_A6A9:
    .byte $00
B143_A6AA:
    .byte $00
B143_A6AB:
    .byte $00
B143_A6AC:
    .byte $00
B143_A6AD:
    .byte $00
B143_A6AE:
    .byte $00
B143_A6AF:
    .byte $00
B143_A6B0:
    .byte $00
B143_A6B1:
    .byte $00,$38,$38,$03,$03,$68,$38,$06,$03,$98,$38,$09,$03,$C8,$38,$0C
    .byte $03,$58,$48,$05,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $06,$48,$38,$04,$03,$78,$78,$07,$07,$98,$78,$09,$07,$B8,$78,$0B
    .byte $07,$98,$88,$09,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$88,$58,$08,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$38,$38,$03,$03,$78,$48,$07,$04,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$88,$38,$08,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$78,$38,$07,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$98,$68,$09,$06,$B8,$68,$0B,$06,$D8,$68,$0D,$06,$78,$C8,$07
    .byte $0C
; data region $286742-$286751 (table): level 10 entry of $A6A2 (bank 143, 16 bytes per level), read at $A197 and the three routines after it with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $28,$58,$02,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B143_A752:
; data region $286752-$286761 (unused): bank 143 $A752-$A761: the level-0 entry of the 16-byte-per-level table $A752 (read at $A283-$A2FB with LevelIndex * 16); never read (levels 1-10)
    .byte $00
B143_A753:
    .byte $00
B143_A754:
    .byte $00
B143_A755:
    .byte $00
B143_A756:
    .byte $00
B143_A757:
    .byte $00
B143_A758:
    .byte $00
B143_A759:
    .byte $00
B143_A75A:
    .byte $00
B143_A75B:
    .byte $00
B143_A75C:
    .byte $00
B143_A75D:
    .byte $00
B143_A75E:
    .byte $00
B143_A75F:
    .byte $00
B143_A760:
    .byte $00
B143_A761:
    .byte $00,$58,$68,$05,$06,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$A8,$58,$0A,$05,$38,$88,$03,$08,$38,$98,$03,$09,$B8,$A8,$0B
    .byte $0A,$88,$38,$08,$03,$B8,$38,$0B,$03,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$88,$68,$08,$06,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$98,$68,$09,$06,$B8,$68,$0B,$06,$D8,$68,$0D,$06,$00,$00,$00
    .byte $00,$78,$68,$07,$06,$88,$A8,$08,$0A,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$B8,$58,$0B,$05,$D8,$58,$0D,$05,$28,$C8,$02,$0C,$00,$00,$00
    .byte $00,$58,$78,$05,$07,$58,$88,$05,$08,$00,$00,$00,$00,$00,$00,$00
    .byte $00
; data region $2867F2-$286801 (table): level 10 entry of $A752 (bank 143, 16 bytes per level), read at $A283 and the three routines after it with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $78,$68,$07,$06,$98,$68,$09,$06,$B8,$68,$0B,$06,$00,$00,$00,$00
B143_A802:
; data region $286802-$286811 (unused): bank 143 $A802-$A811: the level-0 entry of the 16-byte-per-level table $A802 (read at $A367-$A3EB with LevelIndex * 16); never read (levels 1-10)
    .byte $00
B143_A803:
    .byte $00
B143_A804:
    .byte $00
B143_A805:
    .byte $00
B143_A806:
    .byte $00
B143_A807:
    .byte $00
B143_A808:
    .byte $00
B143_A809:
    .byte $00
B143_A80A:
    .byte $00
B143_A80B:
    .byte $00
B143_A80C:
    .byte $00
B143_A80D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$38,$38,$03,$03,$C8,$38,$0C,$03,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$58,$38,$05,$03,$28,$58,$02,$05,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$B8,$38,$0B,$03,$D8,$38,$0D,$03,$38,$88,$03
    .byte $08,$00,$00,$00,$00,$18,$C8,$01,$0C,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$28,$38,$02,$03,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$A8,$48,$0A,$04,$D8,$48,$0D,$04,$B8,$88,$0B
    .byte $08
; data region $28689E-$2868A1 (unused): bank 143 $A89E-$A8A1: bytes 12-15 of the level-9 entry of $A802; the readers take only bytes 0-11 ($A802-$A80D,Y), so the last 4 of every entry are never read
    .byte $00,$00,$00,$00
; data region $2868A2-$2868AD (table): level 10 entry of $A802 (bank 143, 16 bytes per level, the first 12 read), read at $A367, $A3A0, $A3D9 with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $2868AE-$2868B1 (unused): bank 143 $A8AE-$A8B1: bytes 12-15 of the level-10 entry of $A802, never read (see $A89E)
    .byte $00,$00,$00,$00
LoadLevelGrid:
; CopyMemory of $E8 bytes from the level's entry (pointer table $A8DC by $057C) to the grid at $0600
    LDA #<B143_A8DC             ; A8B2
    STA HitCenterX              ; A8B4
    LDA #>B143_A8DC             ; A8B6
    STA HitCenterX+1            ; A8B8
    LDA LevelIndex              ; A8BA
    JSR LoadWordFromTable       ; A8BD
    LDA HitCenterX              ; A8C0
    STA $04                     ; A8C2
    LDA HitCenterX+1            ; A8C4
    STA $05                     ; A8C6
    LDA #$00                    ; A8C8
    STA $02                     ; A8CA
    LDA #$06                    ; A8CC
    STA $03                     ; A8CE
    LDA #$E8                    ; A8D0
    STA $06                     ; A8D2
    LDA #$00                    ; A8D4
    STA $07                     ; A8D6
    JSR CopyMemory              ; A8D8
    RTS                         ; A8DB
B143_A8DC:
; data region $2868DC-$2868DD (unused): bank 143 $A8DC-$A8DD: entry 0 (word $A8F2, the same pointer as entry 1) of the level grid pointer table $A8DC, whose address LoadLevelGrid loads (LDA #$DC / LDA #$A8 at $A8B2/$A8B6) for LoadWordFromTable with A = LevelIndex ($057C); LevelIndex is set to 1 (LDA #$01 / STA $057C at $A054) and only increased (INC $057C at $B4B2, its only other store), so entry 0 is never read: its high byte $A8DD has no flag in any recording while entries 1-9 are all marked read; the flag on $A8DC is only the discarded read after the RTS at $A8DB
    .byte $F2,$A8
    .addr B143_A8F2             ; A8DE
    .byte $E2,$A9,$D2,$AA,$C2,$AB,$B2,$AC,$A2,$AD,$92,$AE,$82,$AF,$72,$B0
; data region $2868F0-$2868F1 (table): level 10 entry of $A8DC (bank 143, pointer per level), read at LoadLevelGrid $A8BD with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $62,$B1
B143_A8F2:
    .incbin "baserom.bin", $2868F2, $0868   ; 97% read by CPU
; data region $28715A-$287161 (unused): bank 143 $B15A-$B161: the last 8 bytes of the $F0-byte level-9 grid block at $B072 (pointer table $A8DC); LoadLevelGrid copies only $E8 bytes of each grid to $0600 (LDA #$E8 at $A8D0), so they are never read
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $287162-$287249 (table): level 10 entry of (pointer $A8F0) (bank 143, level grid), read at LoadLevelGrid $A8D8 (CopyMemory of $E8 bytes to $0600) with the level $057C; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107); recordings of levels 2-9 read the same entries for those levels
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$03,$01,$05,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$05,$01,$05,$01,$02,$04,$02,$14,$02,$24,$02,$02,$01,$00
    .byte $00,$01,$05,$01,$05,$01,$02,$02,$02,$02,$02,$02,$02,$02,$01,$00
    .byte $00,$01,$05,$01,$05,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00
    .byte $00,$01,$05,$01,$05,$01,$00,$05,$05,$05,$05,$05,$05,$00,$01,$00
    .byte $00,$01,$05,$01,$05,$01,$00,$05,$01,$01,$01,$01,$05,$00,$01,$00
    .byte $00,$01,$05,$01,$05,$01,$00,$05,$01,$01,$01,$01,$05,$00,$01,$00
    .byte $00,$01,$05,$01,$05,$01,$02,$02,$02,$02,$02,$02,$02,$02,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$11,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $28724A-$287251 (unused): bank 143 $B24A-$B251: the last 8 bytes of the $F0-byte level-10 grid block at $B162, beyond the $E8 bytes LoadLevelGrid copies (see $B15A)
    .byte $00,$00,$00,$00,$00,$00,$00,$00
LoadWordFromTable:
; ($14) = word A of the pointer table at ($14)
    ASL A                       ; B252
    TAY                         ; B253
    LDA (HitCenterX),Y          ; B254
    PHA                         ; B256
    INY                         ; B257
    LDA (HitCenterX),Y          ; B258
    STA HitCenterX+1            ; B25A
    PLA                         ; B25C
    STA HitCenterX              ; B25D
    RTS                         ; B25F
DrawLives:
; 6 x 2 block for lives $0581 (table $B28C) at screen offset $0082, then ends the frame (NMIFlag bit 7 off, WaitNMI)
    LDA LivesLeft               ; B260
    ASL A                       ; B263
    TAY                         ; B264
    LDA B143_B28C,Y             ; B265
    STA $05                     ; B268
    LDA B143_B28D,Y             ; B26A
    STA $04                     ; B26D
    LDA #$82                    ; B26F
    STA $02                     ; B271
    LDA #$00                    ; B273
    STA $03                     ; B275
    LDA #$06                    ; B277
    STA $06                     ; B279
    LDA #$02                    ; B27B
    STA $07                     ; B27D
    JSR QueueScreenBlockX2      ; B27F
    LDA NMIFlag                 ; B282
    AND #$7F                    ; B284
    STA NMIFlag                 ; B286
    JSR WaitNMI                 ; B288
    RTS                         ; B28B
B143_B28C:
; data region $28728C-$28728C (unused): bank 143 $B28C: high byte of the 0-lives entry of the lives-block table $B28C, read by LDA $B28C,Y at $B265 in DrawLives with Y = LivesLeft * 2; DrawLives runs only with 1-3 lives (see the note at $B28D, which marks the low byte of this entry as unused for that reason; it has no flag), so Y is at least 2; that LDA is the only instruction naming $B28C; its only flag in the recordings is the discarded read after the RTS at $B28B
    .byte $09
B143_B28D:
; data region $28728D-$28728D (unused): bank 143 $B28D: the low byte of the 0-lives entry of the lives-block table $B28C (DrawLives, $B265/$B26A with LivesLeft * 2); DrawLives runs only at a level start with 1-3 lives (lives start at 3, and at 0 the game goes to game over at $A12E), so entry 0 is never read ($B28C is marked read only by the dummy read after the RTS at $B28B)
    .byte $80,$09,$00,$08,$80,$08,$00
DrawScore:
; score digits $05A3-$05A6 with QueueDigit1x2 at $00A6, $00A8, $00AA, $00AC
    LDA ScoreDigits             ; B294
    ASL A                       ; B297
    TAY                         ; B298
    LDA #$A6                    ; B299
    STA $02                     ; B29B
    LDA #$00                    ; B29D
    STA $03                     ; B29F
    JSR QueueDigit1x2           ; B2A1
    LDA ScoreDigits+1           ; B2A4
    ASL A                       ; B2A7
    TAY                         ; B2A8
    LDA #$A8                    ; B2A9
    STA $02                     ; B2AB
    LDA #$00                    ; B2AD
    STA $03                     ; B2AF
    JSR QueueDigit1x2           ; B2B1
    LDA ScoreDigits+2           ; B2B4
    ASL A                       ; B2B7
    TAY                         ; B2B8
    LDA #$AA                    ; B2B9
    STA $02                     ; B2BB
    LDA #$00                    ; B2BD
    STA $03                     ; B2BF
    JSR QueueDigit1x2           ; B2C1
    LDA ScoreDigits+3           ; B2C4
    ASL A                       ; B2C7
    TAY                         ; B2C8
    LDA #$AC                    ; B2C9
    STA $02                     ; B2CB
    LDA #$00                    ; B2CD
    STA $03                     ; B2CF
    JSR QueueDigit1x2           ; B2D1
    RTS                         ; B2D4
DrawLevelNumber:
; level digits $05CF (at $009E) and $05CE (at $009C) with QueueDigit1x2
    LDA LevelOnes               ; B2D5
    ASL A                       ; B2D8
    TAY                         ; B2D9
    LDA #$9E                    ; B2DA
    STA $02                     ; B2DC
    LDA #$00                    ; B2DE
    STA $03                     ; B2E0
    JSR QueueDigit1x2           ; B2E2
    LDA LevelTens               ; B2E5
    ASL A                       ; B2E8
    TAY                         ; B2E9
    LDA #$9C                    ; B2EA
    STA $02                     ; B2EC
    LDA #$00                    ; B2EE
    STA $03                     ; B2F0
    JSR QueueDigit1x2           ; B2F2
    RTS                         ; B2F5
QueueDigit1x2:
; the 1 x 2 digit block from the table $A5C6 by Y, QueueScreenBlockX2 at ($02)
    LDA B143_A5C6,Y             ; B2F6
    STA $04                     ; B2F9
    LDA B143_A5C7,Y             ; B2FB
    STA $05                     ; B2FE
    LDA #$01                    ; B300
    STA $06                     ; B302
    LDA #$02                    ; B304
    STA $07                     ; B306
    JSR QueueScreenBlockX2      ; B308
    RTS                         ; B30B
SpawnObjectType9:
; type 9 at a fixed position in slots 20-23
    LDA #$09                    ; B30C
    STA SpawnType               ; B30E
    LDA #$68                    ; B311
    STA SpawnY                  ; B313
    LDA #$00                    ; B316
    STA SpawnYHi                ; B318
    LDA #$88                    ; B31B
    STA SpawnX                  ; B31D
    LDA #$00                    ; B320
    STA SpawnXHi                ; B322
    LDA #$2A                    ; B325
    STA SpawnSpriteAttr         ; B327
    JSR FillSpawnRecordDefaults ; B32A
    JSR SpawnObjectSlots20to23  ; B32D
    RTS                         ; B330
UpdateBlinkToggle:
; $05A1 counts 16 frames, then $05A2 toggles between 0 and 1
    INC BlinkTimer              ; B331
    LDA BlinkTimer              ; B334
    CMP #$10                    ; B337
    BCC B143_B353               ; B339
    LDA #$00                    ; B33B
    STA BlinkTimer              ; B33D
    LDA BlinkState              ; B340
    CMP #$00                    ; B343
    BEQ B143_B34D               ; B345
    LDA #$00                    ; B347
    STA BlinkState              ; B349
    RTS                         ; B34C
B143_B34D:
    LDA #$01                    ; B34D
    STA BlinkState              ; B34F
    RTS                         ; B352
B143_B353:
    RTS                         ; B353
InitLevelFlags:
; clears $0585, $05A7, $05B4, $0579 and other level flags; step counter $0578 = $0F
    LDA #$00                    ; B354
    STA LevelRunning            ; B356
    LDA #$00                    ; B359
    STA LevelDone               ; B35B
    STA LifeLost                ; B35E
    STA TypeBBlinkTimer         ; B361
    STA PlayerStepDir           ; B364
    STA Type1FallCells          ; B367
    STA Type5FallCells          ; B36A
    STA TypeDtoFBelow           ; B36D
    STA CellTypeFound6          ; B370
    STA HitCause                ; B373
    STA PauseBlocked            ; B376
    STA CellTypeFound4          ; B379
    STA CellTypeFound3          ; B37C
    LDA #$0F                    ; B37F
    STA PlayerStepCount         ; B381
    LDA #$1F                    ; B384
    STA TypeCStepCount          ; B386
    LDA #$02                    ; B389
    STA TypeCStepDir            ; B38B
    RTS                         ; B38E
DrawBlinkingTitleText:
; title state: 9 x 1 block at $0558 from screen offset $0800 or $0840 by $05A2
    LDA BlinkState              ; B38F
    CMP #$01                    ; B392
    BEQ B143_B3B2               ; B394
    LDA #$00                    ; B396
    STA $04                     ; B398
    LDA #$08                    ; B39A
    STA $05                     ; B39C
    LDA #$58                    ; B39E
    STA $02                     ; B3A0
    LDA #$05                    ; B3A2
    STA $03                     ; B3A4
    LDA #$09                    ; B3A6
    STA $06                     ; B3A8
    LDA #$01                    ; B3AA
    STA $07                     ; B3AC
    JSR QueueScreenBlockX2      ; B3AE
    RTS                         ; B3B1
B143_B3B2:
    LDA #$40                    ; B3B2
    STA $04                     ; B3B4
    LDA #$08                    ; B3B6
    STA $05                     ; B3B8
    LDA #$58                    ; B3BA
    STA $02                     ; B3BC
    LDA #$05                    ; B3BE
    STA $03                     ; B3C0
    LDA #$09                    ; B3C2
    STA $06                     ; B3C4
    LDA #$01                    ; B3C6
    STA $07                     ; B3C8
    JSR QueueScreenBlockX2      ; B3CA
    RTS                         ; B3CD
DrawGameOverBox:
; 12 x 2 block at $03D4 from screen offset $0B80, when the last life is lost
    LDA #$80                    ; B3CE
    STA $04                     ; B3D0
    LDA #$0B                    ; B3D2
    STA $05                     ; B3D4
    LDA #$D4                    ; B3D6
    STA $02                     ; B3D8
    LDA #$03                    ; B3DA
    STA $03                     ; B3DC
    LDA #$0C                    ; B3DE
    STA $06                     ; B3E0
    LDA #$02                    ; B3E2
    STA $07                     ; B3E4
    JSR QueueScreenBlockX2      ; B3E6
    RTS                         ; B3E9
B143_B3EA:
    LDA LevelDone               ; B3EA
    CMP #$01                    ; B3ED
    BEQ B143_B3F7               ; B3EF
    LDA #$01                    ; B3F1
    STA LifeLost                ; B3F3
    RTS                         ; B3F6
B143_B3F7:
    LDA #$02                    ; B3F7
    STA LevelDone               ; B3F9
    RTS                         ; B3FC
UpdateClock:
; frame counter $0570 to $60 (6 while $05A7 = 1, adding score) steps the clock $0582/$056F down and DrawClock; at 0 sets $05B4 or $05A7 = 2
    LDA ClockTens               ; B3FD
    BNE B143_B407               ; B400
    LDA ClockOnes               ; B402
    BEQ B143_B3EA               ; B405
B143_B407:
    INC ClockFrames             ; B407
    LDA LevelDone               ; B40A
    CMP #$01                    ; B40D
    BEQ B143_B41B               ; B40F
    LDA ClockFrames             ; B411
    CMP #$60                    ; B414
    BCC B143_B440               ; B416
    JMP B143_B422               ; B418
B143_B41B:
    LDA ClockFrames             ; B41B
    CMP #$06                    ; B41E
    BCC B143_B440               ; B420
B143_B422:
    LDA #$00                    ; B422
    STA ClockFrames             ; B424
    LDA ClockOnes               ; B427
    BEQ B143_B441               ; B42A
    DEC ClockOnes               ; B42C
    JSR DrawClock               ; B42F
    LDA LevelDone               ; B432
    CMP #$01                    ; B435
    BNE B143_B440               ; B437
    JSR AddScoreOneWithSound    ; B439
    JSR DrawScore               ; B43C
    RTS                         ; B43F
B143_B440:
    RTS                         ; B440
B143_B441:
    LDA ClockTens               ; B441
    BEQ B143_B440               ; B444
    DEC ClockTens               ; B446
    LDA #$09                    ; B449
    STA ClockOnes               ; B44B
    JSR DrawClock               ; B44E
    LDA LevelDone               ; B451
    CMP #$01                    ; B454
    BNE B143_B440               ; B456
    JSR AddScoreOneWithSound    ; B458
    JSR DrawScore               ; B45B
    RTS                         ; B45E
AddScoreOneWithSound:
; sound $10, score digit $05A6 + 1 with carry up to $05A3; at 9999 SetAllScoreDigits 9 (UpdateClock's bonus count after a level)
    LDA #$10                    ; B45F
    STA SndRequest              ; B461
    LDA ScoreDigits+3           ; B464
    CMP #$09                    ; B467
    BEQ B143_B46F               ; B469
    INC ScoreDigits+3           ; B46B
    RTS                         ; B46E
B143_B46F:
    LDA ScoreDigits+2           ; B46F
    CMP #$09                    ; B472
    BEQ B143_B47F               ; B474
    INC ScoreDigits+2           ; B476
    LDA #$00                    ; B479
    STA ScoreDigits+3           ; B47B
    RTS                         ; B47E
B143_B47F:
    LDA ScoreDigits+1           ; B47F
    CMP #$09                    ; B482
    BEQ B143_B48F               ; B484
    INC ScoreDigits+1           ; B486
    LDA #$00                    ; B489
    STA ScoreDigits+2           ; B48B
    RTS                         ; B48E
B143_B48F:
    LDA ScoreDigits             ; B48F
    CMP #$09                    ; B492
    BEQ B143_B49F               ; B494
    INC ScoreDigits             ; B496
    LDA #$00                    ; B499
    STA ScoreDigits+1           ; B49B
    RTS                         ; B49E
B143_B49F:
    LDA #$09                    ; B49F
    JSR SetAllScoreDigits       ; B4A1
    RTS                         ; B4A4
SetAllScoreDigits:
; A into the four score digits $05A3-$05A6
    STA ScoreDigits             ; B4A5
    STA ScoreDigits+1           ; B4A8
    STA ScoreDigits+2           ; B4AB
    STA ScoreDigits+3           ; B4AE
    RTS                         ; B4B1
AdvanceLevelNumber:
; level $057C + 1 and the shown level digits $05CF (ones) / $05CE (tens) + 1
    INC LevelIndex              ; B4B2
    LDA LevelOnes               ; B4B5
    CMP #$09                    ; B4B8
    BEQ B143_B4C0               ; B4BA
    INC LevelOnes               ; B4BC
    RTS                         ; B4BF
B143_B4C0:
    INC LevelTens               ; B4C0
    LDA #$00                    ; B4C3
    STA LevelOnes               ; B4C5
    RTS                         ; B4C8
DrawLevelGridSlowly:
; grid cells $0630-$06DE one per frame: GetCellBlockSource, QueueScreenBlockX2 (2 x 2), WaitNMI
    LDA $5000                   ; B4C9
    LDA #$30                    ; B4CC
    STA GridOffset              ; B4CE
    LDA #$00                    ; B4D1
    STA GridOffset+1            ; B4D3
    LDA #$80                    ; B4D6
    STA GridCellPpuAddr         ; B4D8
    LDA #$01                    ; B4DB
    STA GridCellPpuAddr+1       ; B4DD
B143_B4E0:
    LDA GridOffset              ; B4E0
    CMP #$DF                    ; B4E3
    BCC B143_B4E8               ; B4E5
    RTS                         ; B4E7
B143_B4E8:
    LDA GridOffset              ; B4E8
    CLC                         ; B4EB
    ADC #$00                    ; B4EC
    STA $00                     ; B4EE
    LDA GridOffset+1            ; B4F0
    ADC #$06                    ; B4F3
    STA $01                     ; B4F5
    LDY #$00                    ; B4F7
    LDA ($00),Y                 ; B4F9
    STA CellValue               ; B4FB
    JSR GetCellBlockSource      ; B4FE
    LDA #$02                    ; B501
    STA $06                     ; B503
    LDA #$02                    ; B505
    STA $07                     ; B507
    JSR QueueScreenBlockX2      ; B509
    LDA NMIFlag                 ; B50C
    AND #$7F                    ; B50E
    STA NMIFlag                 ; B510
    JSR WaitNMI                 ; B512
    LDA GridOffset              ; B515
    CLC                         ; B518
    ADC #$01                    ; B519
    STA GridOffset              ; B51B
    LDA GridOffset+1            ; B51E
    ADC #$00                    ; B521
    STA GridOffset+1            ; B523
    LDA GridOffset              ; B526
    AND #$0F                    ; B529
    BNE B143_B53E               ; B52B
    LDA GridCellPpuAddr         ; B52D
    CLC                         ; B530
    ADC #$40                    ; B531
    STA GridCellPpuAddr         ; B533
    LDA GridCellPpuAddr+1       ; B536
    ADC #$00                    ; B539
    STA GridCellPpuAddr+1       ; B53B
B143_B53E:
    LDA GridCellPpuAddr         ; B53E
    CLC                         ; B541
    ADC #$04                    ; B542
    STA GridCellPpuAddr         ; B544
    LDA GridCellPpuAddr+1       ; B547
    ADC #$00                    ; B54A
    STA GridCellPpuAddr+1       ; B54C
    JMP B143_B4E0               ; B54F
; data region $287552-$287552 (unused): bank 143 $B552: a lone RTS after the JMP $B4E0 that ends the cell-drawing loop; no branch or call reaches it
    .byte $60
GetCellBlockSource:
; ($02) = PPU position $05D6/$05D7; ($04) = screen offset of cell $0577 ($11 and $15 fixed, else table $B58F by low nibble)
    LDA GridCellPpuAddr         ; B553
    STA $02                     ; B556
    LDA GridCellPpuAddr+1       ; B558
    STA $03                     ; B55B
    LDA CellValue               ; B55D
    CMP #$11                    ; B560
    BNE B143_B56D               ; B562
    LDA #$08                    ; B564
    STA $05                     ; B566
    LDA #$1C                    ; B568
    STA $04                     ; B56A
    RTS                         ; B56C
B143_B56D:
    LDA CellValue               ; B56D
    CMP #$15                    ; B570
    BNE B143_B57D               ; B572
    LDA #$08                    ; B574
    STA $05                     ; B576
    LDA #$8C                    ; B578
    STA $04                     ; B57A
    RTS                         ; B57C
B143_B57D:
    LDA CellValue               ; B57D
    AND #$0F                    ; B580
    ASL A                       ; B582
    TAX                         ; B583
    LDA B143_B58F,X             ; B584
    STA $05                     ; B587
    LDA B143_B590,X             ; B589
    STA $04                     ; B58C
    RTS                         ; B58E
B143_B58F:
; data region $28758F-$28758F (table): bank 143 $B58F: first byte of entry 0 of the 2-byte cell block table $B58F, read by LDA $B58F,X at $B584 with X = (CellValue AND $0F) * 2 (AND #$0F, ASL A, TAX at $B580-$B583), just before LDA $B590,X at $B589 with the same X; $B590 of entry 0 is marked read by the recordings and is not a discarded-read address, so X = 0 occurred there; $B58F itself is also the discarded read after the RTS at $B58E, so its own flag is not the evidence
    .byte $08
B143_B590:
    .byte $10,$0A,$80,$08,$18,$0A,$84,$0A,$88,$08,$14,$08,$20
DrawGameEndBlock:
; 6 x 2 block from screen offset $0C00 at nametable $03DA; State43 calls it when the level passes 10, before state $44
    LDA #$00                    ; B59D
    STA $04                     ; B59F
    LDA #$0C                    ; B5A1
    STA $05                     ; B5A3
    LDA #$DA                    ; B5A5
    STA $02                     ; B5A7
    LDA #$03                    ; B5A9
    STA $03                     ; B5AB
    LDA #$06                    ; B5AD
    STA $06                     ; B5AF
    LDA #$02                    ; B5B1
    STA $07                     ; B5B3
    JSR QueueScreenBlockX2      ; B5B5
    RTS                         ; B5B8
    .incbin "baserom.bin", $2875B9, $0A47   ; never accessed in recorded play
