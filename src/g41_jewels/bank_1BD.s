; Jewels -- bank $1BD, file $37A000-$37BFFF, CPU $A000-$BFFF
; code 4975 bytes, CPU data 480, graphics 0, untouched 2749
.segment "BANK_1BD"

    .byte $0A
B1BD_A001:
    .addr B1BD_A015             ; A001
    .addr B1BD_A033             ; A003
    .addr B1BD_A06A             ; A005
    .addr B1BD_A09C             ; A007
    .addr B1BD_A0CE             ; A009
    .addr B1BD_A100             ; A00B
    .addr B1BD_A132             ; A00D
    .addr B1BD_A15F             ; A00F
    .addr B1BD_A17C             ; A011
    .addr B1BD_A199             ; A013
B1BD_A015:
    .addr B1BD_A017             ; A015
B1BD_A017:
    .addr B1BD_A019             ; A017
B1BD_A019:
    .addr B1BD_A01B             ; A019
B1BD_A01B:
    .addr B1BD_A024             ; A01B
    .byte $20,$01,$00,$00,$00,$00,$18
B1BD_A024:
    LDA PadPressed              ; A024
    AND #$10                    ; A026
    BEQ B1BD_A032               ; A028
    JSR ClearObject             ; A02A
    LDA #$45                    ; A02D
    JSR SetStateMajor           ; A02F
B1BD_A032:
    RTS                         ; A032
B1BD_A033:
    .addr B1BD_A035             ; A033
B1BD_A035:
    .addr B1BD_A037             ; A035
B1BD_A037:
    .addr B1BD_A039             ; A037
B1BD_A039:
    .addr B1BD_A04B             ; A039
    .byte $20,$0A,$00,$00,$00,$04,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14
B1BD_A04B:
    LDA $0A28,X                 ; A04B
    ORA #$10                    ; A04E
    STA $0A28,X                 ; A050
    LDA $058B                   ; A053
    STA $0968,X                 ; A056
    LDA $08A8,X                 ; A059
    CMP #$FC                    ; A05C
    BCS B1BD_A061               ; A05E
    RTS                         ; A060
B1BD_A061:
    JSR ClearObject             ; A061
    LDA #$00                    ; A064
    STA $0590                   ; A066
    RTS                         ; A069
B1BD_A06A:
    .addr B1BD_A06C             ; A06A
B1BD_A06C:
    .addr B1BD_A06E             ; A06C
B1BD_A06E:
    .addr B1BD_A070             ; A06E
B1BD_A070:
    .addr B1BD_A082             ; A070
    .byte $20,$0A,$00,$00,$00,$04,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14
B1BD_A082:
    LDA $0A28,X                 ; A082
    ORA #$10                    ; A085
    STA $0A28,X                 ; A087
    LDA $058C                   ; A08A
    STA $0968,X                 ; A08D
    LDA $08A8,X                 ; A090
    CMP #$FC                    ; A093
    BCS B1BD_A098               ; A095
    RTS                         ; A097
B1BD_A098:
    JSR ClearObject             ; A098
    RTS                         ; A09B
B1BD_A09C:
    .addr B1BD_A09E             ; A09C
B1BD_A09E:
    .addr B1BD_A0A0             ; A09E
B1BD_A0A0:
    .addr B1BD_A0A2             ; A0A0
B1BD_A0A2:
    .addr B1BD_A0B4             ; A0A2
    .byte $20,$0A,$00,$00,$00,$04,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14
B1BD_A0B4:
    LDA $0A28,X                 ; A0B4
    ORA #$10                    ; A0B7
    STA $0A28,X                 ; A0B9
    LDA $058D                   ; A0BC
    STA $0968,X                 ; A0BF
    LDA $08A8,X                 ; A0C2
    CMP #$FC                    ; A0C5
    BCS B1BD_A0CA               ; A0C7
    RTS                         ; A0C9
B1BD_A0CA:
    JSR ClearObject             ; A0CA
    RTS                         ; A0CD
B1BD_A0CE:
    .addr B1BD_A0D0             ; A0CE
B1BD_A0D0:
    .addr B1BD_A0D2             ; A0D0
B1BD_A0D2:
    .addr B1BD_A0D4             ; A0D2
B1BD_A0D4:
    .addr B1BD_A0E6             ; A0D4
    .byte $20,$0A,$00,$00,$00,$04,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14
B1BD_A0E6:
    LDA $0A28,X                 ; A0E6
    ORA #$10                    ; A0E9
    STA $0A28,X                 ; A0EB
    LDA $058E                   ; A0EE
    STA $0968,X                 ; A0F1
    LDA $08A8,X                 ; A0F4
    CMP #$FC                    ; A0F7
    BCS B1BD_A0FC               ; A0F9
    RTS                         ; A0FB
B1BD_A0FC:
    JSR ClearObject             ; A0FC
    RTS                         ; A0FF
B1BD_A100:
    .addr B1BD_A102             ; A100
B1BD_A102:
    .addr B1BD_A104             ; A102
B1BD_A104:
    .addr B1BD_A106             ; A104
B1BD_A106:
    .addr B1BD_A118             ; A106
    .byte $20,$0A,$00,$00,$00,$04,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14
B1BD_A118:
    LDA $0A28,X                 ; A118
    ORA #$10                    ; A11B
    STA $0A28,X                 ; A11D
    LDA $058F                   ; A120
    STA $0968,X                 ; A123
    LDA $08A8,X                 ; A126
    CMP #$FC                    ; A129
    BCS B1BD_A12E               ; A12B
    RTS                         ; A12D
B1BD_A12E:
    JSR ClearObject             ; A12E
    RTS                         ; A131
B1BD_A132:
    .addr B1BD_A134             ; A132
B1BD_A134:
    .addr B1BD_A136             ; A134
B1BD_A136:
    .addr B1BD_A138             ; A136
B1BD_A138:
    .addr B1BD_A144             ; A138
    .byte $20,$04,$00,$00,$00,$00,$FF,$FF,$FF,$FF
B1BD_A144:
    LDA PadPressed              ; A144
    AND #$80                    ; A146
    BEQ B1BD_A15E               ; A148
    LDA $056F                   ; A14A
    CMP #$08                    ; A14D
    BNE B1BD_A15E               ; A14F
    LDA #$00                    ; A151
    STA IRQEnable               ; A153
    JSR ClearObject             ; A155
    LDA #$42                    ; A158
    JSR SetStateMajor           ; A15A
    RTS                         ; A15D
B1BD_A15E:
    RTS                         ; A15E
B1BD_A15F:
    .addr B1BD_A161             ; A15F
B1BD_A161:
    .addr B1BD_A163             ; A161
B1BD_A163:
    .addr B1BD_A165             ; A163
B1BD_A165:
    .addr B1BD_A16E             ; A165
    .byte $20,$01,$00,$00,$40,$00,$15
B1BD_A16E:
    LDA #$00                    ; A16E
    STA $08C0,X                 ; A170
    LDA $0920,X                 ; A173
    ORA #$20                    ; A176
    STA $0920,X                 ; A178
    RTS                         ; A17B
B1BD_A17C:
    .addr B1BD_A17E             ; A17C
B1BD_A17E:
    .addr B1BD_A180             ; A17E
B1BD_A180:
    .addr B1BD_A182             ; A180
B1BD_A182:
    .addr B1BD_A18B             ; A182
    .byte $20,$01,$00,$00,$30,$00,$16
B1BD_A18B:
    LDA #$00                    ; A18B
    STA $08C0,X                 ; A18D
    LDA $0920,X                 ; A190
    ORA #$20                    ; A193
    STA $0920,X                 ; A195
    RTS                         ; A198
B1BD_A199:
    .addr B1BD_A19B             ; A199
B1BD_A19B:
    .addr B1BD_A19D             ; A19B
B1BD_A19D:
    .addr B1BD_A19F             ; A19D
B1BD_A19F:
    .addr B1BD_A1A8             ; A19F
    .byte $20,$01,$00,$00,$C0,$FF,$17
B1BD_A1A8:
    LDA #$00                    ; A1A8
    STA $08C0,X                 ; A1AA
    LDA $0920,X                 ; A1AD
    ORA #$20                    ; A1B0
    STA $0920,X                 ; A1B2
    RTS                         ; A1B5
DispatchGameState:
; called by StateMajor4 ($D5F2): JumpTableA on the low nibble of StateMajor ($2F) to the State4x handlers
    LDA StateMajor              ; A1B6
    AND #$0F                    ; A1B8
    JSR JumpTableA              ; A1BA
    .word State40               ; A1BD
    .word State41               ; A1BF
    .word State42               ; A1C1
    .word State43               ; A1C3
    .word State44               ; A1C5
    .word State45               ; A1C7
    .word State46               ; A1C9
    .word State47               ; A1CB
    .word State48               ; A1CD
    .word State49               ; A1CF
State40:
    LDA #$00                    ; A1D1
    STA $0EDF                   ; A1D3
    LDA #$88                    ; A1D6
    STA PPUCTRL_Shadow          ; A1D8
    LDA PPUMASK_Shadow          ; A1DA
    ORA #$1E                    ; A1DC
    STA PPUMASK_Shadow          ; A1DE
    LDA #$40                    ; A1E0
    STA Reg2010_Shadow          ; A1E2
    LDA #$00                    ; A1E4
    STA $8C                     ; A1E6
    STA $8D                     ; A1E8
    STA $8E                     ; A1EA
    STA $8F                     ; A1EC
    LDA #$00                    ; A1EE
    STA $55                     ; A1F0
    LDA #$00                    ; A1F2
    STA $58                     ; A1F4
    STA $59                     ; A1F6
    LDA #$01                    ; A1F8
    STA $52                     ; A1FA
    JSR LoadStage               ; A1FC
    LDA #$00                    ; A1FF
    STA $056F                   ; A201
    LDA #$01                    ; A204
    STA IRQEnable               ; A206
    LDA #$50                    ; A208
    STA PortC000Val             ; A20A
    LDA PPUCTRL_Shadow          ; A20C
    AND #$FC                    ; A20E
    ORA #$00                    ; A210
    STA $20                     ; A212
    JSR SpawnType06Slot0        ; A214
    JSR ResetGameVariables      ; A217
    LDA #$41                    ; A21A
    JSR SetStateMajor           ; A21C
    RTS                         ; A21F
State41:
    JSR DrawHiScore             ; A220
    RTS                         ; A223
State42:
    LDA #$00                    ; A224
    STA $0EDF                   ; A226
    LDA #$88                    ; A229
    LDA PPUMASK_Shadow          ; A22B
    ORA #$1E                    ; A22D
    STA PPUMASK_Shadow          ; A22F
    LDA #$40                    ; A231
    STA Reg2010_Shadow          ; A233
    LDA #$00                    ; A235
    STA $8C                     ; A237
    STA $8D                     ; A239
    STA $8E                     ; A23B
    STA $8F                     ; A23D
    LDA #$00                    ; A23F
    STA $55                     ; A241
    LDA #$00                    ; A243
    STA $58                     ; A245
    STA $59                     ; A247
    LDA #$00                    ; A249
    STA $52                     ; A24B
    JSR LoadStage               ; A24D
    JSR PickNextPiece           ; A250
    JSR SpawnTypes7to9          ; A253
    LDA #$43                    ; A256
    JSR SetStateMajor           ; A258
    RTS                         ; A25B
State43:
    JSR DrawScorePanel          ; A25C
    JSR TakeNextPiece           ; A25F
    JSR PickNextPiece           ; A262
    JSR DrawNextPiece           ; A265
    LDA #$03                    ; A268
    STA $057C                   ; A26A
    LDA #$09                    ; A26D
    STA $057E                   ; A26F
    LDA #$01                    ; A272
    STA $057D                   ; A274
    LDA #$00                    ; A277
    STA $0581                   ; A279
    LDA $05A1                   ; A27C
    STA $057F                   ; A27F
    LDA #$44                    ; A282
    JSR SetStateMajor           ; A284
    RTS                         ; A287
State44:
    JSR DrawScorePanel          ; A288
    LDA $05A1                   ; A28B
    STA $057F                   ; A28E
    JSR DrawFallingPiece        ; A291
    LDA #$45                    ; A294
    JSR SetStateMajor           ; A296
    RTS                         ; A299
State45:
    JSR DrawScorePanel          ; A29A
    LDA PadPressed              ; A29D
    AND #$10                    ; A29F
    BNE B1BD_A2A7               ; A2A1
    JSR UpdateFallingPiece      ; A2A3
    RTS                         ; A2A6
B1BD_A2A7:
    JSR SpawnType00Slot0        ; A2A7
    LDA #$49                    ; A2AA
    JSR SetStateMajor           ; A2AC
    RTS                         ; A2AF
State46:
    JSR DrawScorePanel          ; A2B0
    LDA $0590                   ; A2B3
    BNE B1BD_A2BB               ; A2B6
    JSR FindMatches             ; A2B8
B1BD_A2BB:
    RTS                         ; A2BB
State47:
    JSR DrawScorePanel          ; A2BC
    JSR FillWellWithTiles       ; A2BF
    LDA #$48                    ; A2C2
    JSR SetStateMajor           ; A2C4
    RTS                         ; A2C7
State48:
    JSR DrawScorePanel          ; A2C8
    JSR BlinkMessage0310        ; A2CB
    LDA PadHeld                 ; A2CE
    AND #$80                    ; A2D0
    BEQ B1BD_A2E4               ; A2D2
    JSR UpdateHiScore           ; A2D4
    JSR ClearAllObjects         ; A2D7
    LDA #$FE                    ; A2DA
    STA $0EDF                   ; A2DC
    LDA #$40                    ; A2DF
    JSR SetStateMajor           ; A2E1
B1BD_A2E4:
    RTS                         ; A2E4
State49:
    JSR DrawScorePanel          ; A2E5
    RTS                         ; A2E8
SpawnType06Slot0:
; type 6 at X $80, Y $90 in slot 0
    LDA #$06                    ; A2E9
    STA $0E02                   ; A2EB
    LDA #$90                    ; A2EE
    STA $0E06                   ; A2F0
    LDA #$80                    ; A2F3
    STA $0E08                   ; A2F5
    LDA #$0A                    ; A2F8
    STA $0E10                   ; A2FA
    JSR FillSpawnRecordDefaults ; A2FD
    LDA #$02                    ; A300
    STA $04                     ; A302
    LDA #$0E                    ; A304
    STA $05                     ; A306
    JSR SpawnObjectSlot0        ; A308
    RTS                         ; A30B
SpawnType00Slot0:
; type 0 at X $70, Y $90 in slot 0
    LDA #$00                    ; A30C
    STA $0E02                   ; A30E
    LDA #$90                    ; A311
    STA $0E06                   ; A313
    LDA #$70                    ; A316
    STA $0E08                   ; A318
    LDA #$2A                    ; A31B
    STA $0E10                   ; A31D
    JSR FillSpawnRecordDefaults ; A320
    LDA #$02                    ; A323
    STA $04                     ; A325
    LDA #$0E                    ; A327
    STA $05                     ; A329
    JSR SpawnObjectSlot0        ; A32B
    RTS                         ; A32E
DrawHiScore:
; high score $0595/$0596 as digit sprites at Y $B0 (TakeDecimalDigit, DrawSpriteByIndex), two zeros after it
    LDA #$00                    ; A32F
    STA Addr8000Bank            ; A331
    JSR MapRom8000              ; A333
    LDA #$00                    ; A336
    STA $00                     ; A338
    LDA #$00                    ; A33A
    STA $01                     ; A33C
    LDA #$89                    ; A33E
    STA $0E10                   ; A340
    JSR SetSpriteChrBanks       ; A343
    LDA #<LD306                 ; A346
    STA $04                     ; A348
    LDA #>LD306                 ; A34A
    STA $05                     ; A34C
    LDA #$00                    ; A34E
    CLC                         ; A350
    ADC #$18                    ; A351
    STA $02                     ; A353
    LDA #$04                    ; A355
    ADC #$00                    ; A357
    STA $03                     ; A359
    LDA #$04                    ; A35B
    STA $06                     ; A35D
    LDA #$00                    ; A35F
    STA $07                     ; A361
    JSR CopyMemory              ; A363
    LDA #$B0                    ; A366
    STA $0E06                   ; A368
    LDA #$6C                    ; A36B
    STA $0E08                   ; A36D
    JSR PrepareDigitSprite      ; A370
    LDA $0595                   ; A373
    STA $0591                   ; A376
    LDA $0596                   ; A379
    STA $0592                   ; A37C
    LDA #$10                    ; A37F
    STA $0593                   ; A381
    LDA #$27                    ; A384
    STA $0594                   ; A386
    JSR TakeDecimalDigit        ; A389
    LDY $00                     ; A38C
    LDA B1BD_A656,Y             ; A38E
    JSR DrawSpriteByIndex       ; A391
    LDA #$B0                    ; A394
    STA $0E06                   ; A396
    LDA #$74                    ; A399
    STA $0E08                   ; A39B
    JSR PrepareDigitSprite      ; A39E
    LDA #$E8                    ; A3A1
    STA $0593                   ; A3A3
    LDA #$03                    ; A3A6
    STA $0594                   ; A3A8
    JSR TakeDecimalDigit        ; A3AB
    LDY $00                     ; A3AE
    LDA B1BD_A656,Y             ; A3B0
    JSR DrawSpriteByIndex       ; A3B3
    LDA #$B0                    ; A3B6
    STA $0E06                   ; A3B8
    LDA #$7C                    ; A3BB
    STA $0E08                   ; A3BD
    JSR PrepareDigitSprite      ; A3C0
    LDA #$64                    ; A3C3
    STA $0593                   ; A3C5
    LDA #$00                    ; A3C8
    STA $0594                   ; A3CA
    JSR TakeDecimalDigit        ; A3CD
    LDY $00                     ; A3D0
    LDA B1BD_A656,Y             ; A3D2
    JSR DrawSpriteByIndex       ; A3D5
    LDA #$B0                    ; A3D8
    STA $0E06                   ; A3DA
    LDA #$84                    ; A3DD
    STA $0E08                   ; A3DF
    JSR PrepareDigitSprite      ; A3E2
    LDA #$0A                    ; A3E5
    STA $0593                   ; A3E7
    LDA #$00                    ; A3EA
    STA $0594                   ; A3EC
    JSR TakeDecimalDigit        ; A3EF
    LDY $00                     ; A3F2
    LDA B1BD_A656,Y             ; A3F4
    JSR DrawSpriteByIndex       ; A3F7
    LDA #$B0                    ; A3FA
    STA $0E06                   ; A3FC
    LDA #$8C                    ; A3FF
    STA $0E08                   ; A401
    JSR PrepareDigitSprite      ; A404
    LDY $0591                   ; A407
    LDA B1BD_A656,Y             ; A40A
    JSR DrawSpriteByIndex       ; A40D
    LDA #$B0                    ; A410
    STA $0E06                   ; A412
    LDA #$94                    ; A415
    STA $0E08                   ; A417
    JSR PrepareDigitSprite      ; A41A
    LDY #$00                    ; A41D
    LDA B1BD_A656,Y             ; A41F
    JSR DrawSpriteByIndex       ; A422
    LDA #$B0                    ; A425
    STA $0E06                   ; A427
    LDA #$9C                    ; A42A
    STA $0E08                   ; A42C
    JSR PrepareDigitSprite      ; A42F
    LDY #$00                    ; A432
    LDA B1BD_A656,Y             ; A434
    JSR DrawSpriteByIndex       ; A437
    RTS                         ; A43A
DrawScorePanel:
; score $0597 (Y $1B), jewels $0599 (Y $33) and level $059B (Y $4B) as digit sprites
    LDA #$00                    ; A43B
    STA Addr8000Bank            ; A43D
    JSR MapRom8000              ; A43F
    LDA #$00                    ; A442
    STA $00                     ; A444
    LDA #$00                    ; A446
    STA $01                     ; A448
    LDA #$89                    ; A44A
    STA $0E10                   ; A44C
    JSR SetSpriteChrBanks       ; A44F
    LDA #<LD306                 ; A452
    STA $04                     ; A454
    LDA #>LD306                 ; A456
    STA $05                     ; A458
    LDA #$00                    ; A45A
    CLC                         ; A45C
    ADC #$18                    ; A45D
    STA $02                     ; A45F
    LDA #$04                    ; A461
    ADC #$00                    ; A463
    STA $03                     ; A465
    LDA #$04                    ; A467
    STA $06                     ; A469
    LDA #$00                    ; A46B
    STA $07                     ; A46D
    JSR CopyMemory              ; A46F
    LDA #$1B                    ; A472
    STA $0E06                   ; A474
    LDA #$BD                    ; A477
    STA $0E08                   ; A479
    JSR PrepareDigitSprite      ; A47C
    LDA $0597                   ; A47F
    STA $0591                   ; A482
    LDA $0598                   ; A485
    STA $0592                   ; A488
    LDA #$10                    ; A48B
    STA $0593                   ; A48D
    LDA #$27                    ; A490
    STA $0594                   ; A492
    JSR TakeDecimalDigit        ; A495
    LDY $00                     ; A498
    LDA B1BD_A656,Y             ; A49A
    JSR DrawSpriteByIndex       ; A49D
    LDA #$1B                    ; A4A0
    STA $0E06                   ; A4A2
    LDA #$C5                    ; A4A5
    STA $0E08                   ; A4A7
    JSR PrepareDigitSprite      ; A4AA
    LDA #$E8                    ; A4AD
    STA $0593                   ; A4AF
    LDA #$03                    ; A4B2
    STA $0594                   ; A4B4
    JSR TakeDecimalDigit        ; A4B7
    LDY $00                     ; A4BA
    LDA B1BD_A656,Y             ; A4BC
    JSR DrawSpriteByIndex       ; A4BF
    LDA #$1B                    ; A4C2
    STA $0E06                   ; A4C4
    LDA #$CD                    ; A4C7
    STA $0E08                   ; A4C9
    JSR PrepareDigitSprite      ; A4CC
    LDA #$64                    ; A4CF
    STA $0593                   ; A4D1
    LDA #$00                    ; A4D4
    STA $0594                   ; A4D6
    JSR TakeDecimalDigit        ; A4D9
    LDY $00                     ; A4DC
    LDA B1BD_A656,Y             ; A4DE
    JSR DrawSpriteByIndex       ; A4E1
    LDA #$1B                    ; A4E4
    STA $0E06                   ; A4E6
    LDA #$D5                    ; A4E9
    STA $0E08                   ; A4EB
    JSR PrepareDigitSprite      ; A4EE
    LDA #$0A                    ; A4F1
    STA $0593                   ; A4F3
    LDA #$00                    ; A4F6
    STA $0594                   ; A4F8
    JSR TakeDecimalDigit        ; A4FB
    LDY $00                     ; A4FE
    LDA B1BD_A656,Y             ; A500
    JSR DrawSpriteByIndex       ; A503
    LDA #$1B                    ; A506
    STA $0E06                   ; A508
    LDA #$DD                    ; A50B
    STA $0E08                   ; A50D
    JSR PrepareDigitSprite      ; A510
    LDY $0591                   ; A513
    LDA B1BD_A656,Y             ; A516
    JSR DrawSpriteByIndex       ; A519
    LDA #$1B                    ; A51C
    STA $0E06                   ; A51E
    LDA #$E5                    ; A521
    STA $0E08                   ; A523
    JSR PrepareDigitSprite      ; A526
    LDY #$00                    ; A529
    LDA B1BD_A656,Y             ; A52B
    JSR DrawSpriteByIndex       ; A52E
    LDA #$1B                    ; A531
    STA $0E06                   ; A533
    LDA #$ED                    ; A536
    STA $0E08                   ; A538
    JSR PrepareDigitSprite      ; A53B
    LDY #$00                    ; A53E
    LDA B1BD_A656,Y             ; A540
    JSR DrawSpriteByIndex       ; A543
    LDA #$33                    ; A546
    STA $0E06                   ; A548
    LDA #$C5                    ; A54B
    STA $0E08                   ; A54D
    JSR PrepareDigitSprite      ; A550
    LDA $0599                   ; A553
    STA $0591                   ; A556
    LDA $059A                   ; A559
    STA $0592                   ; A55C
    LDA #$10                    ; A55F
    STA $0593                   ; A561
    LDA #$27                    ; A564
    STA $0594                   ; A566
    JSR TakeDecimalDigit        ; A569
    LDY $00                     ; A56C
    LDA B1BD_A656,Y             ; A56E
    JSR DrawSpriteByIndex       ; A571
    LDA #$33                    ; A574
    STA $0E06                   ; A576
    LDA #$CD                    ; A579
    STA $0E08                   ; A57B
    JSR PrepareDigitSprite      ; A57E
    LDA #$E8                    ; A581
    STA $0593                   ; A583
    LDA #$03                    ; A586
    STA $0594                   ; A588
    JSR TakeDecimalDigit        ; A58B
    LDY $00                     ; A58E
    LDA B1BD_A656,Y             ; A590
    JSR DrawSpriteByIndex       ; A593
    LDA #$33                    ; A596
    STA $0E06                   ; A598
    LDA #$D5                    ; A59B
    STA $0E08                   ; A59D
    JSR PrepareDigitSprite      ; A5A0
    LDA #$64                    ; A5A3
    STA $0593                   ; A5A5
    LDA #$00                    ; A5A8
    STA $0594                   ; A5AA
    JSR TakeDecimalDigit        ; A5AD
    LDY $00                     ; A5B0
    LDA B1BD_A656,Y             ; A5B2
    JSR DrawSpriteByIndex       ; A5B5
    LDA #$33                    ; A5B8
    STA $0E06                   ; A5BA
    LDA #$DD                    ; A5BD
    STA $0E08                   ; A5BF
    JSR PrepareDigitSprite      ; A5C2
    LDA #$0A                    ; A5C5
    STA $0593                   ; A5C7
    LDA #$00                    ; A5CA
    STA $0594                   ; A5CC
    JSR TakeDecimalDigit        ; A5CF
    LDY $00                     ; A5D2
    LDA B1BD_A656,Y             ; A5D4
    JSR DrawSpriteByIndex       ; A5D7
    LDA #$33                    ; A5DA
    STA $0E06                   ; A5DC
    LDA #$E5                    ; A5DF
    STA $0E08                   ; A5E1
    JSR PrepareDigitSprite      ; A5E4
    LDY $0591                   ; A5E7
    LDA B1BD_A656,Y             ; A5EA
    JSR DrawSpriteByIndex       ; A5ED
    LDA #$4B                    ; A5F0
    STA $0E06                   ; A5F2
    LDA #$CD                    ; A5F5
    STA $0E08                   ; A5F7
    JSR PrepareDigitSprite      ; A5FA
    LDA $059B                   ; A5FD
    STA $0591                   ; A600
    LDA #$00                    ; A603
    STA $0592                   ; A605
    LDA #$64                    ; A608
    STA $0593                   ; A60A
    LDA #$00                    ; A60D
    STA $0594                   ; A60F
    JSR TakeDecimalDigit        ; A612
    LDY $00                     ; A615
    LDA B1BD_A656,Y             ; A617
    JSR DrawSpriteByIndex       ; A61A
    LDA #$4B                    ; A61D
    STA $0E06                   ; A61F
    LDA #$D5                    ; A622
    STA $0E08                   ; A624
    JSR PrepareDigitSprite      ; A627
    LDA #$0A                    ; A62A
    STA $0593                   ; A62C
    LDA #$00                    ; A62F
    STA $0594                   ; A631
    JSR TakeDecimalDigit        ; A634
    LDY $00                     ; A637
    LDA B1BD_A656,Y             ; A639
    JSR DrawSpriteByIndex       ; A63C
    LDA #$4B                    ; A63F
    STA $0E06                   ; A641
    LDA #$DD                    ; A644
    STA $0E08                   ; A646
    JSR PrepareDigitSprite      ; A649
    LDY $0591                   ; A64C
    LDA B1BD_A656,Y             ; A64F
    JSR DrawSpriteByIndex       ; A652
    RTS                         ; A655
B1BD_A656:
    .byte $01,$02,$03,$04,$05,$06,$07,$08,$09,$0A
QueueWellBlock:
; block ($0578) of $057A x $057B tiles at screen offset ($0576) into both nametables; every third call RunDrawingFrame
    LDA $0578                   ; A660
    STA $04                     ; A663
    LDA $0579                   ; A665
    STA $05                     ; A668
    LDA $0576                   ; A66A
    STA $02                     ; A66D
    LDA $0577                   ; A66F
    STA $03                     ; A672
    LDA $057A                   ; A674
    STA $06                     ; A677
    LDA $057B                   ; A679
    STA $07                     ; A67C
    JSR QueueScreenBlockX2      ; A67E
    LDA $0578                   ; A681
    STA $04                     ; A684
    LDA $0579                   ; A686
    STA $05                     ; A689
    LDA $0576                   ; A68B
    STA $02                     ; A68E
    LDA $0577                   ; A690
    STA $03                     ; A693
    LDA $057A                   ; A695
    STA $06                     ; A698
    LDA $057B                   ; A69A
    STA $07                     ; A69D
    JSR QueueScreenBlockX2_2    ; A69F
    INC $0581                   ; A6A2
    LDA $0581                   ; A6A5
    CMP #$03                    ; A6A8
    BEQ B1BD_A6AD               ; A6AA
    RTS                         ; A6AC
B1BD_A6AD:
    JSR RunDrawingFrame         ; A6AD
    LDA #$00                    ; A6B0
    STA $0581                   ; A6B2
    RTS                         ; A6B5
RunDrawingFrame:
; one frame while the well is redrawn: objects converted, positioned and animated, DrawScorePanel, DrawObjects, WaitNMI
    LDA NMIFlag                 ; A6B6
    ORA #$80                    ; A6B8
    STA NMIFlag                 ; A6BA
    JSR ClrACTFun               ; A6BC
    JSR AllEVTCVTFun            ; A6BF
    JSR AllEVTPosiFun           ; A6C2
    JSR AllEVTActFunBanked      ; A6C5
    JSR DrawScorePanel          ; A6C8
    JSR DrawObjects             ; A6CB
    LDA NMIFlag                 ; A6CE
    AND #$7F                    ; A6D0
    STA NMIFlag                 ; A6D2
    JSR WaitNMI                 ; A6D4
    LDA NMIFlag                 ; A6D7
    ORA #$80                    ; A6D9
    STA NMIFlag                 ; A6DB
    JSR ClrACTFun               ; A6DD
    JSR DrawScorePanel          ; A6E0
    RTS                         ; A6E3
B1BD_A6E4:
    .byte $00
B1BD_A6E5:
    .byte $10,$00,$14,$00,$18,$00,$1C,$00,$20,$00,$24,$00,$90,$00,$94,$00
    .byte $98,$00,$9C,$00,$A0,$00,$A4,$01,$10,$01,$14,$01,$18,$01,$1C,$01
    .byte $20,$01,$24,$01,$90,$01,$94,$01,$98,$01,$9C,$01,$A0,$01,$A4,$02
    .byte $10,$02,$14,$02,$18,$02,$1C,$02,$20,$02,$24,$02,$90,$02,$94,$02
    .byte $98,$02,$9C,$02,$A0,$02,$A4,$03,$10,$03,$14,$03,$18,$03,$1C,$03
    .byte $20,$03,$24,$03,$90,$03,$94,$03,$98,$03,$9C,$03,$A0,$03,$A4,$04
    .byte $10,$04,$14,$04,$18,$04,$1C,$04,$20,$04,$24,$04,$90,$04,$94,$04
    .byte $98,$04,$9C,$04,$A0,$04,$A4,$05,$10,$05,$14,$05,$18,$05,$1C,$05
    .byte $20,$05,$24,$05,$90,$05,$94,$05,$98,$05,$9C,$05,$A0,$05,$A4,$06
    .byte $10,$06,$14,$06,$18,$06,$1C,$06,$20,$06,$24,$06,$90,$06,$94,$06
    .byte $98,$06,$9C,$06,$A0,$06,$A4
B1BD_A78C:
    .byte $08
B1BD_A78D:
    .byte $86,$08,$00,$08,$04,$08,$08,$08,$0C,$08,$80,$08,$84,$08,$88
B1BD_A79C:
    .byte $01,$02,$03,$04,$05,$06,$01,$02,$03,$04,$05,$06,$01,$02,$03,$04
B1BD_A7AC:
    RTS                         ; A7AC
PickNextPiece:
; unless $059E (bomb): three random kinds 1-6 (table $A79C) into $0570-$0572
    LDA $059E                   ; A7AD
    BNE B1BD_A7AC               ; A7B0
    JSR RandomNext              ; A7B2
    JSR RandomNext              ; A7B5
    LDA RandomSeed              ; A7B8
    AND #$0F                    ; A7BA
    TAY                         ; A7BC
    LDA B1BD_A79C,Y             ; A7BD
    STA $0570                   ; A7C0
    JSR RandomNext              ; A7C3
    LDA RandomSeed              ; A7C6
    AND #$0F                    ; A7C8
    TAY                         ; A7CA
    LDA B1BD_A79C,Y             ; A7CB
    STA $0571                   ; A7CE
    JSR RandomNext              ; A7D1
    JSR RandomNext              ; A7D4
    LDA RandomSeed              ; A7D7
    AND #$0F                    ; A7D9
    TAY                         ; A7DB
    LDA B1BD_A79C,Y             ; A7DC
    STA $0572                   ; A7DF
    RTS                         ; A7E2
B1BD_A7E3:
    RTS                         ; A7E3
TakeNextPiece:
; unless $059E: $0570-$0572 into the falling piece $0573-$0575
    LDA $059E                   ; A7E4
    BNE B1BD_A7E3               ; A7E7
    LDA $0570                   ; A7E9
    STA $0573                   ; A7EC
    LDA $0571                   ; A7EF
    STA $0574                   ; A7F2
    LDA $0572                   ; A7F5
    STA $0575                   ; A7F8
    RTS                         ; A7FB
DrawNextPiece:
; the three jewels of the next piece at screen offsets $0108, $0188, $0208
    LDA $0570                   ; A7FC
    ASL A                       ; A7FF
    TAY                         ; A800
    LDA B1BD_A78C,Y             ; A801
    STA $0579                   ; A804
    LDA B1BD_A78D,Y             ; A807
    STA $0578                   ; A80A
    LDA #$08                    ; A80D
    STA $0576                   ; A80F
    LDA #$01                    ; A812
    STA $0577                   ; A814
    LDA #$02                    ; A817
    STA $057A                   ; A819
    LDA #$02                    ; A81C
    STA $057B                   ; A81E
    JSR QueueWellBlock          ; A821
    LDA $0571                   ; A824
    ASL A                       ; A827
    TAY                         ; A828
    LDA B1BD_A78C,Y             ; A829
    STA $0579                   ; A82C
    LDA B1BD_A78D,Y             ; A82F
    STA $0578                   ; A832
    LDA #$88                    ; A835
    STA $0576                   ; A837
    LDA #$01                    ; A83A
    STA $0577                   ; A83C
    LDA #$02                    ; A83F
    STA $057A                   ; A841
    LDA #$02                    ; A844
    STA $057B                   ; A846
    JSR QueueWellBlock          ; A849
    LDA $0572                   ; A84C
    ASL A                       ; A84F
    TAY                         ; A850
    LDA B1BD_A78C,Y             ; A851
    STA $0579                   ; A854
    LDA B1BD_A78D,Y             ; A857
    STA $0578                   ; A85A
    LDA #$08                    ; A85D
    STA $0576                   ; A85F
    LDA #$02                    ; A862
    STA $0577                   ; A864
    LDA #$02                    ; A867
    STA $057A                   ; A869
    LDA #$02                    ; A86C
    STA $057B                   ; A86E
    JSR QueueWellBlock          ; A871
    RTS                         ; A874
DrawFallingPiece:
; by row $057D: the bottom jewel only, two, three, or three and the cleared cell above
    LDA $057D                   ; A875
    AND #$0F                    ; A878
    JSR JumpTableA              ; A87A
    .word DrawPieceBottomJewelOnly; A87D
    .word DrawPieceLowerTwoJewels; A87F
    .word DrawPieceThreeJewels  ; A881
    .word DrawFallingPieceFull  ; A883
    .word DrawFallingPieceFull  ; A885
    .word DrawFallingPieceFull  ; A887
    .word DrawFallingPieceFull  ; A889
    .word DrawFallingPieceFull  ; A88B
    .word DrawFallingPieceFull  ; A88D
    .word DrawFallingPieceFull  ; A88F
    .word DrawFallingPieceFull  ; A891
    .word DrawFallingPieceFull  ; A893
    .word DrawFallingPieceFull  ; A895
    .word DrawFallingPieceFull  ; A897
DrawPieceBottomJewelOnly:
; DrawFallingPiece at row 0: DrawPieceBottomJewel
    JSR DrawPieceBottomJewel    ; A899
    RTS                         ; A89C
DrawPieceLowerTwoJewels:
; row 1: DrawPieceBottomJewel, DrawPieceMiddleJewel
    JSR DrawPieceBottomJewel    ; A89D
    JSR DrawPieceMiddleJewel    ; A8A0
    RTS                         ; A8A3
DrawPieceThreeJewels:
; row 2: bottom, middle and top jewel (DrawFallingPieceFull also clears the cell above)
    JSR DrawPieceBottomJewel    ; A8A4
    JSR DrawPieceMiddleJewel    ; A8A7
    JSR DrawPieceTopJewel       ; A8AA
    RTS                         ; A8AD
DrawFallingPieceFull:
; DrawPieceBottomJewel, DrawPieceMiddleJewel, DrawPieceTopJewel, ClearCellAbovePiece
    JSR DrawPieceBottomJewel    ; A8AE
    JSR DrawPieceMiddleJewel    ; A8B1
    JSR DrawPieceTopJewel       ; A8B4
    JSR ClearCellAbovePiece     ; A8B7
    RTS                         ; A8BA
DrawPieceBottomJewel:
; kind $0575 at cell $057E
    LDA $0575                   ; A8BB
    ASL A                       ; A8BE
    TAY                         ; A8BF
    LDA B1BD_A78C,Y             ; A8C0
    STA $0579                   ; A8C3
    LDA B1BD_A78D,Y             ; A8C6
    STA $0578                   ; A8C9
    LDA $057E                   ; A8CC
    ASL A                       ; A8CF
    TAY                         ; A8D0
    LDA B1BD_A6E4,Y             ; A8D1
    STA $0577                   ; A8D4
    LDA B1BD_A6E5,Y             ; A8D7
    STA $0576                   ; A8DA
    LDA #$02                    ; A8DD
    STA $057A                   ; A8DF
    STA $057B                   ; A8E2
    JSR QueueWellBlock          ; A8E5
    RTS                         ; A8E8
DrawPieceMiddleJewel:
; kind $0574 at cell $057E-6
    LDA $0574                   ; A8E9
    ASL A                       ; A8EC
    TAY                         ; A8ED
    LDA B1BD_A78C,Y             ; A8EE
    STA $0579                   ; A8F1
    LDA B1BD_A78D,Y             ; A8F4
    STA $0578                   ; A8F7
    LDA $057E                   ; A8FA
    SEC                         ; A8FD
    SBC #$06                    ; A8FE
    ASL A                       ; A900
    TAY                         ; A901
    LDA B1BD_A6E4,Y             ; A902
    STA $0577                   ; A905
    LDA B1BD_A6E5,Y             ; A908
    STA $0576                   ; A90B
    LDA #$02                    ; A90E
    STA $057A                   ; A910
    STA $057B                   ; A913
    JSR QueueWellBlock          ; A916
    RTS                         ; A919
DrawPieceTopJewel:
; kind $0573 at cell $057E-12
    LDA $0573                   ; A91A
    ASL A                       ; A91D
    TAY                         ; A91E
    LDA B1BD_A78C,Y             ; A91F
    STA $0579                   ; A922
    LDA B1BD_A78D,Y             ; A925
    STA $0578                   ; A928
    LDA $057E                   ; A92B
    SEC                         ; A92E
    SBC #$0C                    ; A92F
    ASL A                       ; A931
    TAY                         ; A932
    LDA B1BD_A6E4,Y             ; A933
    STA $0577                   ; A936
    LDA B1BD_A6E5,Y             ; A939
    STA $0576                   ; A93C
    LDA #$02                    ; A93F
    STA $057A                   ; A941
    STA $057B                   ; A944
    JSR QueueWellBlock          ; A947
    RTS                         ; A94A
ClearCellAbovePiece:
; cell $057E-18 redrawn from its own background
    LDA $057E                   ; A94B
    SEC                         ; A94E
    SBC #$12                    ; A94F
    ASL A                       ; A951
    TAY                         ; A952
    LDA B1BD_A6E4,Y             ; A953
    STA $0579                   ; A956
    LDA B1BD_A6E5,Y             ; A959
    STA $0578                   ; A95C
    LDA $057E                   ; A95F
    SEC                         ; A962
    SBC #$12                    ; A963
    ASL A                       ; A965
    TAY                         ; A966
    LDA B1BD_A6E4,Y             ; A967
    STA $0577                   ; A96A
    LDA B1BD_A6E5,Y             ; A96D
    STA $0576                   ; A970
    LDA #$02                    ; A973
    STA $057A                   ; A975
    STA $057B                   ; A978
    JSR QueueWellBlock          ; A97B
    RTS                         ; A97E
UpdateFallingPiece:
; HandlePieceInput; when the fall timer $057F runs out: state $44, CheckPieceLanded, one row down
    JSR HandlePieceInput        ; A97F
    DEC $057F                   ; A982
    LDA $057F                   ; A985
    BEQ B1BD_A98B               ; A988
    RTS                         ; A98A
B1BD_A98B:
    LDA #$44                    ; A98B
    JSR SetStateMajor           ; A98D
    JSR CheckPieceLanded        ; A990
    LDA $057E                   ; A993
    CLC                         ; A996
    ADC #$06                    ; A997
    STA $057E                   ; A999
    INC $057D                   ; A99C
    RTS                         ; A99F
B1BD_A9A0:
    RTS                         ; A9A0
CheckPieceLanded:
; on the bottom row or above a filled cell: sound $10, StorePieceInWell, state $46 (HandleBombPiece); state $47 if it stopped in the top rows
    LDA $057D                   ; A9A1
    CMP #$0D                    ; A9A4
    BCS B1BD_A9BB               ; A9A6
    LDA $057E                   ; A9A8
    CLC                         ; A9AB
    ADC #$06                    ; A9AC
    TAY                         ; A9AE
    LDA $05E3,Y                 ; A9AF
    BEQ B1BD_A9A0               ; A9B2
    LDA $057D                   ; A9B4
    CMP #$03                    ; A9B7
    BCC B1BD_A9CC               ; A9B9
B1BD_A9BB:
    LDA #$10                    ; A9BB
    STA $0EDF                   ; A9BD
    JSR StorePieceInWell        ; A9C0
    LDA #$46                    ; A9C3
    JSR SetStateMajor           ; A9C5
    JSR HandleBombPiece         ; A9C8
    RTS                         ; A9CB
B1BD_A9CC:
    LDA #$47                    ; A9CC
    JSR SetStateMajor           ; A9CE
    RTS                         ; A9D1
B1BD_A9D2:
    RTS                         ; A9D2
CountDownInputDelay:
; $0589 - 1 while not 0
    LDA $0589                   ; A9D3
    BEQ B1BD_A9D2               ; A9D6
    DEC $0589                   ; A9D8
    RTS                         ; A9DB
HandlePieceInput:
; A or B: sound $11, RotatePiece; Right/Left (every 4 frames): MovePieceRight/Left; Down: MovePieceDownOrLand
    JSR CountDownInputDelay     ; A9DC
    LDA PadPressed              ; A9DF
    AND #$C0                    ; A9E1
    BEQ B1BD_A9F1               ; A9E3
    LDA #$11                    ; A9E5
    STA $0EDF                   ; A9E7
    JSR RotatePiece             ; A9EA
    JSR DrawFallingPiece        ; A9ED
    RTS                         ; A9F0
B1BD_A9F1:
    LDA PadHeld                 ; A9F1
    AND #$01                    ; A9F3
    BEQ B1BD_AA05               ; A9F5
    LDA $0589                   ; A9F7
    BNE B1BD_AA05               ; A9FA
    JSR MovePieceRight          ; A9FC
    LDA #$04                    ; A9FF
    STA $0589                   ; AA01
    RTS                         ; AA04
B1BD_AA05:
    LDA PadHeld                 ; AA05
    AND #$02                    ; AA07
    BEQ B1BD_AA19               ; AA09
    LDA $0589                   ; AA0B
    BNE B1BD_AA19               ; AA0E
    JSR MovePieceLeft           ; AA10
    LDA #$04                    ; AA13
    STA $0589                   ; AA15
    RTS                         ; AA18
B1BD_AA19:
    LDA PadHeld                 ; AA19
    AND #$04                    ; AA1B
    BEQ B1BD_AA22               ; AA1D
    JSR MovePieceDown           ; AA1F
B1BD_AA22:
    RTS                         ; AA22
RotatePiece:
; $0573-$0575 rotated by one
    LDA $0575                   ; AA23
    STA $0580                   ; AA26
    LDA $0574                   ; AA29
    STA $0575                   ; AA2C
    LDA $0573                   ; AA2F
    STA $0574                   ; AA32
    LDA $0580                   ; AA35
    STA $0573                   ; AA38
    RTS                         ; AA3B
B1BD_AA3C:
    RTS                         ; AA3C
MovePieceRight:
; if column $057C < 5: ShiftPieceRightIfFree
    LDA $057C                   ; AA3D
    CMP #$05                    ; AA40
    BCS B1BD_AA3C               ; AA42
    JSR ShiftPieceRightIfFree   ; AA44
    RTS                         ; AA47
B1BD_AA48:
    INC $057C                   ; AA48
    LDA $057E                   ; AA4B
    STA $0580                   ; AA4E
    INC $057E                   ; AA51
    JSR EraseOldPieceCells      ; AA54
    JSR DrawFallingPiece        ; AA57
    RTS                         ; AA5A
ShiftPieceRightIfFree:
; if the cell to the right is empty: column + 1, EraseOldPieceCells, DrawFallingPiece
    LDA $057E                   ; AA5B
    CLC                         ; AA5E
    ADC #$01                    ; AA5F
    TAY                         ; AA61
    LDA $05E3,Y                 ; AA62
    BEQ B1BD_AA48               ; AA65
    RTS                         ; AA67
B1BD_AA68:
    RTS                         ; AA68
MovePieceLeft:
; if column $057C > 0: ShiftPieceLeftIfFree
    LDA $057C                   ; AA69
    BEQ B1BD_AA68               ; AA6C
    JSR ShiftPieceLeftIfFree    ; AA6E
    RTS                         ; AA71
B1BD_AA72:
    DEC $057C                   ; AA72
    LDA $057E                   ; AA75
    STA $0580                   ; AA78
    DEC $057E                   ; AA7B
    JSR EraseOldPieceCells      ; AA7E
    JSR DrawFallingPiece        ; AA81
    RTS                         ; AA84
ShiftPieceLeftIfFree:
; if the cell to the left is empty: column - 1, EraseOldPieceCells, DrawFallingPiece
    LDA $057E                   ; AA85
    SEC                         ; AA88
    SBC #$01                    ; AA89
    TAY                         ; AA8B
    LDA $05E3,Y                 ; AA8C
    BEQ B1BD_AA72               ; AA8F
    RTS                         ; AA91
B1BD_AA92:
    RTS                         ; AA92
MovePieceDown:
; if row $057D < 13: MovePieceDownOrLand
    LDA $057D                   ; AA93
    CMP #$0D                    ; AA96
    BCS B1BD_AA92               ; AA98
    JSR MovePieceDownOrLand     ; AA9A
    RTS                         ; AA9D
B1BD_AA9E:
    INC $057D                   ; AA9E
    LDA $057E                   ; AAA1
    CLC                         ; AAA4
    ADC #$06                    ; AAA5
    STA $057E                   ; AAA7
    JSR DrawFallingPiece        ; AAAA
    RTS                         ; AAAD
MovePieceDownOrLand:
; one row down if the cell below is empty, else sound $10, StorePieceInWell, state $46 or $47
    LDA $057E                   ; AAAE
    CLC                         ; AAB1
    ADC #$06                    ; AAB2
    TAY                         ; AAB4
    LDA $05E3,Y                 ; AAB5
    BEQ B1BD_AA9E               ; AAB8
    LDA #$10                    ; AABA
    STA $0EDF                   ; AABC
    LDA $057D                   ; AABF
    CMP #$03                    ; AAC2
    BCC B1BD_AAD2               ; AAC4
    JSR StorePieceInWell        ; AAC6
    LDA #$46                    ; AAC9
    JSR SetStateMajor           ; AACB
    JSR HandleBombPiece         ; AACE
    RTS                         ; AAD1
B1BD_AAD2:
    LDA #$47                    ; AAD2
    JSR SetStateMajor           ; AAD4
    RTS                         ; AAD7
EraseOldPieceCells:
; the up to three cells from $0580 upwards redrawn from their background
    LDA $057D                   ; AAD8
    CMP #$00                    ; AADB
    BEQ B1BD_AB49               ; AADD
    CMP #$01                    ; AADF
    BEQ B1BD_AB16               ; AAE1
    LDA $0580                   ; AAE3
    SEC                         ; AAE6
    SBC #$0C                    ; AAE7
    ASL A                       ; AAE9
    TAY                         ; AAEA
    LDA B1BD_A6E4,Y             ; AAEB
    STA $0579                   ; AAEE
    LDA B1BD_A6E5,Y             ; AAF1
    STA $0578                   ; AAF4
    LDA $0580                   ; AAF7
    SEC                         ; AAFA
    SBC #$0C                    ; AAFB
    ASL A                       ; AAFD
    TAY                         ; AAFE
    LDA B1BD_A6E4,Y             ; AAFF
    STA $0577                   ; AB02
    LDA B1BD_A6E5,Y             ; AB05
    STA $0576                   ; AB08
    LDA #$02                    ; AB0B
    STA $057A                   ; AB0D
    STA $057B                   ; AB10
    JSR QueueWellBlock          ; AB13
B1BD_AB16:
    LDA $0580                   ; AB16
    SEC                         ; AB19
    SBC #$06                    ; AB1A
    ASL A                       ; AB1C
    TAY                         ; AB1D
    LDA B1BD_A6E4,Y             ; AB1E
    STA $0579                   ; AB21
    LDA B1BD_A6E5,Y             ; AB24
    STA $0578                   ; AB27
    LDA $0580                   ; AB2A
    SEC                         ; AB2D
    SBC #$06                    ; AB2E
    ASL A                       ; AB30
    TAY                         ; AB31
    LDA B1BD_A6E4,Y             ; AB32
    STA $0577                   ; AB35
    LDA B1BD_A6E5,Y             ; AB38
    STA $0576                   ; AB3B
    LDA #$02                    ; AB3E
    STA $057A                   ; AB40
    STA $057B                   ; AB43
    JSR QueueWellBlock          ; AB46
B1BD_AB49:
    LDA $0580                   ; AB49
    ASL A                       ; AB4C
    TAY                         ; AB4D
    LDA B1BD_A6E4,Y             ; AB4E
    STA $0579                   ; AB51
    LDA B1BD_A6E5,Y             ; AB54
    STA $0578                   ; AB57
    LDA $0580                   ; AB5A
    ASL A                       ; AB5D
    TAY                         ; AB5E
    LDA B1BD_A6E4,Y             ; AB5F
    STA $0577                   ; AB62
    LDA B1BD_A6E5,Y             ; AB65
    STA $0576                   ; AB68
    LDA #$02                    ; AB6B
    STA $057A                   ; AB6D
    STA $057B                   ; AB70
    JSR QueueWellBlock          ; AB73
    RTS                         ; AB76
StorePieceInWell:
; $0573-$0575 into the well cells $057E-12, $057E-6, $057E
    LDA $057D                   ; AB77
    CMP #$01                    ; AB7A
    BEQ B1BD_AB9C               ; AB7C
    CMP #$02                    ; AB7E
    BEQ B1BD_AB8F               ; AB80
    LDA $057E                   ; AB82
    SEC                         ; AB85
    SBC #$0C                    ; AB86
    TAY                         ; AB88
    LDA $0573                   ; AB89
    STA $05E3,Y                 ; AB8C
B1BD_AB8F:
    LDA $057E                   ; AB8F
    SEC                         ; AB92
    SBC #$06                    ; AB93
    TAY                         ; AB95
    LDA $0574                   ; AB96
    STA $05E3,Y                 ; AB99
B1BD_AB9C:
    LDY $057E                   ; AB9C
    LDA $0575                   ; AB9F
    STA $05E3,Y                 ; ABA2
    RTS                         ; ABA5
FindMatches:
; for every cell: CountMatchRight, CountMatchDownRight, CountMatchDown, CountMatchDownLeft; none: state $43; else sound $12, FlashMatchedJewels, AddMatchScore, SpawnTypes1to5, ClearMatchedCells, CollapseWellColumns
    LDA #$00                    ; ABA6
    STA $057C                   ; ABA8
    STA $0585                   ; ABAB
    STA $05A2                   ; ABAE
    LDA #$01                    ; ABB1
    STA $057D                   ; ABB3
    LDA #$06                    ; ABB6
    STA $057E                   ; ABB8
    JSR ClearMatchCellList      ; ABBB
    JSR ClearMatchKindList      ; ABBE
B1BD_ABC1:
    LDA #$00                    ; ABC1
    STA $05A2                   ; ABC3
    JSR LoadPieceCursor         ; ABC6
    JSR CountMatchRight         ; ABC9
    LDA #$00                    ; ABCC
    STA $05A2                   ; ABCE
    JSR LoadPieceCursor         ; ABD1
    JSR CountMatchDownRight     ; ABD4
    LDA #$00                    ; ABD7
    STA $05A2                   ; ABD9
    JSR LoadPieceCursor         ; ABDC
    JSR CountMatchDown          ; ABDF
    LDA #$00                    ; ABE2
    STA $05A2                   ; ABE4
    JSR LoadPieceCursor         ; ABE7
    JSR CountMatchDownLeft      ; ABEA
    INC $057E                   ; ABED
    LDA $057E                   ; ABF0
    CMP #$54                    ; ABF3
    BCS B1BD_AC03               ; ABF5
    JSR NextWellCell            ; ABF7
    JMP B1BD_ABC1               ; ABFA
B1BD_ABFD:
    LDA #$43                    ; ABFD
    JSR SetStateMajor           ; ABFF
    RTS                         ; AC02
B1BD_AC03:
    LDA $05A3                   ; AC03
    BEQ B1BD_ABFD               ; AC06
    LDA #$12                    ; AC08
    STA $0EDF                   ; AC0A
    JSR FlashMatchedJewels      ; AC0D
    JSR AddMatchScore           ; AC10
    JSR SpawnTypes1to5          ; AC13
    LDA #$00                    ; AC16
    STA $05A2                   ; AC18
    JSR ClearMatchedCells       ; AC1B
    JSR CollapseWellColumns     ; AC1E
    RTS                         ; AC21
B1BD_AC22:
    RTS                         ; AC22
B1BD_AC23:
    LDA $05A2                   ; AC23
    CMP #$02                    ; AC26
    BCC B1BD_AC22               ; AC28
    JSR RecordMatchRight        ; AC2A
    RTS                         ; AC2D
CountMatchRight:
; counts equal jewels to the right of cell $0584 in $05A2; at three or more: records them ($AD47, never run in testing)
    LDY $0584                   ; AC2E
    LDA $05E3,Y                 ; AC31
    BEQ B1BD_AC23               ; AC34
    STA $0586                   ; AC36
B1BD_AC39:
    INC $0582                   ; AC39
    LDA $0582                   ; AC3C
    CMP #$06                    ; AC3F
    BCS B1BD_AC23               ; AC41
    JSR GetWellCellIndex        ; AC43
    LDY $0584                   ; AC46
    LDA $05E3,Y                 ; AC49
    BEQ B1BD_AC23               ; AC4C
    CMP $0586                   ; AC4E
    BNE B1BD_AC23               ; AC51
    INC $05A2                   ; AC53
    JMP B1BD_AC39               ; AC56
B1BD_AC59:
    RTS                         ; AC59
B1BD_AC5A:
    LDA $05A2                   ; AC5A
    CMP #$02                    ; AC5D
    BCC B1BD_AC59               ; AC5F
    JSR RecordMatchDownRight    ; AC61
    RTS                         ; AC64
CountMatchDownRight:
; the same down and to the right; RecordMatchDownRight
    LDY $0584                   ; AC65
    LDA $05E3,Y                 ; AC68
    BEQ B1BD_AC5A               ; AC6B
    STA $0586                   ; AC6D
B1BD_AC70:
    INC $0582                   ; AC70
    INC $0583                   ; AC73
    LDA $0582                   ; AC76
    CMP #$06                    ; AC79
    BCS B1BD_AC5A               ; AC7B
    LDA $0583                   ; AC7D
    CMP #$0E                    ; AC80
    BCS B1BD_AC5A               ; AC82
    JSR GetWellCellIndex        ; AC84
    LDY $0584                   ; AC87
    LDA $05E3,Y                 ; AC8A
    BEQ B1BD_AC5A               ; AC8D
    CMP $0586                   ; AC8F
    BNE B1BD_AC5A               ; AC92
    INC $05A2                   ; AC94
    JMP B1BD_AC70               ; AC97
B1BD_AC9A:
    RTS                         ; AC9A
B1BD_AC9B:
    LDA $05A2                   ; AC9B
    CMP #$02                    ; AC9E
    BCC B1BD_AC9A               ; ACA0
    JSR RecordMatchDown         ; ACA2
    RTS                         ; ACA5
CountMatchDown:
; the same downwards; RecordMatchDown
    LDY $0584                   ; ACA6
    LDA $05E3,Y                 ; ACA9
    BEQ B1BD_AC9B               ; ACAC
    STA $0586                   ; ACAE
B1BD_ACB1:
    INC $0583                   ; ACB1
    LDA $0583                   ; ACB4
    CMP #$0E                    ; ACB7
    BCS B1BD_AC9B               ; ACB9
    JSR GetWellCellIndex        ; ACBB
    LDY $0584                   ; ACBE
    LDA $05E3,Y                 ; ACC1
    BEQ B1BD_AC9B               ; ACC4
    CMP $0586                   ; ACC6
    BNE B1BD_AC9B               ; ACC9
    INC $05A2                   ; ACCB
    JMP B1BD_ACB1               ; ACCE
B1BD_ACD1:
    RTS                         ; ACD1
B1BD_ACD2:
    LDA $05A2                   ; ACD2
    CMP #$02                    ; ACD5
    BCC B1BD_ACD1               ; ACD7
    JSR RecordMatchDownLeft     ; ACD9
    RTS                         ; ACDC
CountMatchDownLeft:
; the same down and to the left; RecordMatchDownLeft
    LDY $0584                   ; ACDD
    LDA $05E3,Y                 ; ACE0
    BEQ B1BD_ACD2               ; ACE3
    STA $0586                   ; ACE5
B1BD_ACE8:
    DEC $0582                   ; ACE8
    INC $0583                   ; ACEB
    LDA $0582                   ; ACEE
    CMP #$FF                    ; ACF1
    BEQ B1BD_ACD2               ; ACF3
    LDA $0583                   ; ACF5
    CMP #$0E                    ; ACF8
    BCS B1BD_ACD2               ; ACFA
    JSR GetWellCellIndex        ; ACFC
    LDY $0584                   ; ACFF
    LDA $05E3,Y                 ; AD02
    BEQ B1BD_ACD2               ; AD05
    CMP $0586                   ; AD07
    BNE B1BD_ACD2               ; AD0A
    INC $05A2                   ; AD0C
    JMP B1BD_ACE8               ; AD0F
LoadPieceCursor:
; $057C-$057E into the cursor $0582-$0584
    LDA $057C                   ; AD12
    STA $0582                   ; AD15
    LDA $057D                   ; AD18
    STA $0583                   ; AD1B
    LDA $057E                   ; AD1E
    STA $0584                   ; AD21
    RTS                         ; AD24
    .byte $AD,$82,$05,$8D,$7C,$05,$AD,$83,$05,$8D,$7D,$05,$AD,$84,$05,$8D
    .byte $7E,$05,$60
GetWellCellIndex:
; $0584 = row offset of row $0583 + column $0582
    LDY $0583                   ; AD38
    LDA B1BD_AE17,Y             ; AD3B
    CLC                         ; AD3E
    ADC $0582                   ; AD3F
    STA $0584                   ; AD42
    RTS                         ; AD45
B1BD_AD46:
    RTS                         ; AD46
RecordMatchRight:
; LoadPieceCursor, then the matched cells to the right of the cursor ($05A2 + 1 of them) added to the match list (FindCellInMatchList, AddCellToMatchList)
    JSR LoadPieceCursor         ; AD47
B1BD_AD4A:
    LDA $0585                   ; AD4A
    STA $0587                   ; AD4D
    JSR FindCellInMatchList     ; AD50
    JSR AddCellToMatchList      ; AD53
    INC $0582                   ; AD56
    DEC $05A2                   ; AD59
    LDA $05A2                   ; AD5C
    CMP #$FF                    ; AD5F
    BEQ B1BD_AD46               ; AD61
    JMP B1BD_AD4A               ; AD63
B1BD_AD66:
    RTS                         ; AD66
RecordMatchDownRight:
; adds the matched cells down-right of the cursor to the match list
    JSR LoadPieceCursor         ; AD67
B1BD_AD6A:
    LDA $0585                   ; AD6A
    STA $0587                   ; AD6D
    JSR FindCellInMatchList     ; AD70
    JSR AddCellToMatchList      ; AD73
    INC $0582                   ; AD76
    INC $0583                   ; AD79
    DEC $05A2                   ; AD7C
    LDA $05A2                   ; AD7F
    CMP #$FF                    ; AD82
    BEQ B1BD_AD66               ; AD84
    JMP B1BD_AD6A               ; AD86
B1BD_AD89:
    RTS                         ; AD89
RecordMatchDownLeft:
; the same down-left
    JSR LoadPieceCursor         ; AD8A
B1BD_AD8D:
    LDA $0585                   ; AD8D
    STA $0587                   ; AD90
    JSR FindCellInMatchList     ; AD93
    JSR AddCellToMatchList      ; AD96
    DEC $0582                   ; AD99
    INC $0583                   ; AD9C
    DEC $05A2                   ; AD9F
    LDA $05A2                   ; ADA2
    CMP #$FF                    ; ADA5
    BEQ B1BD_AD89               ; ADA7
    JMP B1BD_AD8D               ; ADA9
B1BD_ADAC:
    RTS                         ; ADAC
RecordMatchDown:
; the same downwards
    JSR LoadPieceCursor         ; ADAD
B1BD_ADB0:
    LDA $0585                   ; ADB0
    STA $0587                   ; ADB3
    JSR FindCellInMatchList     ; ADB6
    JSR AddCellToMatchList      ; ADB9
    INC $0583                   ; ADBC
    DEC $05A2                   ; ADBF
    LDA $05A2                   ; ADC2
    CMP #$FF                    ; ADC5
    BEQ B1BD_ADAC               ; ADC7
    JMP B1BD_ADB0               ; ADC9
B1BD_ADCC:
    RTS                         ; ADCC
FindCellInMatchList:
; searches the match list for cell $0584 from entry $0587 down; $0587 = $FF if absent
    JSR GetWellCellIndex        ; ADCD
    LDY $0587                   ; ADD0
    LDA $05A3,Y                 ; ADD3
    CMP $0584                   ; ADD6
    BEQ B1BD_ADCC               ; ADD9
    DEC $0587                   ; ADDB
    LDA $0587                   ; ADDE
    CMP #$FF                    ; ADE1
    BEQ B1BD_ADCC               ; ADE3
    JMP FindCellInMatchList     ; ADE5
B1BD_ADE8:
    RTS                         ; ADE8
AddCellToMatchList:
; if not found: cell $0584 and kind $0586 appended, $0585 + 1
    LDA $0587                   ; ADE9
    CMP #$FF                    ; ADEC
    BNE B1BD_ADE8               ; ADEE
    LDY $0585                   ; ADF0
    LDA $0584                   ; ADF3
    STA $05A3,Y                 ; ADF6
    LDA $0586                   ; ADF9
    STA $05C3,Y                 ; ADFC
    INC $0585                   ; ADFF
    RTS                         ; AE02
NextWellCell:
; column $057C + 1, wrapping to 0 on the next row
    INC $057C                   ; AE03
    LDA $057C                   ; AE06
    CMP #$06                    ; AE09
    BCS B1BD_AE0E               ; AE0B
    RTS                         ; AE0D
B1BD_AE0E:
    LDA #$00                    ; AE0E
    STA $057C                   ; AE10
    INC $057D                   ; AE13
    RTS                         ; AE16
B1BD_AE17:
    .byte $00,$06,$0C,$12,$18,$1E,$24,$2A,$30,$36,$3C,$42,$48,$4E
FlashMatchedJewels:
; ten times: DrawMatchedJewelsCycled, EraseMatchedJewels
    LDA #$0A                    ; AE25
    STA $0588                   ; AE27
B1BD_AE2A:
    LDA #$00                    ; AE2A
    STA $05A2                   ; AE2C
    JSR DrawMatchedJewelsCycled ; AE2F
    LDA #$00                    ; AE32
    STA $05A2                   ; AE34
    JSR EraseMatchedJewels      ; AE37
    DEC $0588                   ; AE3A
    LDA $0588                   ; AE3D
    BEQ B1BD_AE45               ; AE40
    JMP B1BD_AE2A               ; AE42
B1BD_AE45:
    RTS                         ; AE45
DrawMatchedJewelsCycled:
; every matched cell drawn with the next jewel kind (1-6)
    LDY $05A2                   ; AE46
    LDA $05A3,Y                 ; AE49
    ASL A                       ; AE4C
    TAY                         ; AE4D
    LDA B1BD_A6E4,Y             ; AE4E
    STA $0577                   ; AE51
    LDA B1BD_A6E5,Y             ; AE54
    STA $0576                   ; AE57
    LDY $05A2                   ; AE5A
    LDA $05C3,Y                 ; AE5D
    CMP #$06                    ; AE60
    BCS B1BD_AE8A               ; AE62
    CLC                         ; AE64
    ADC #$01                    ; AE65
B1BD_AE67:
    STA $05C3,Y                 ; AE67
    ASL A                       ; AE6A
    TAY                         ; AE6B
    LDA B1BD_A78C,Y             ; AE6C
    STA $0579                   ; AE6F
    LDA B1BD_A78D,Y             ; AE72
    STA $0578                   ; AE75
    JSR QueueWellBlock2x2       ; AE78
    INC $05A2                   ; AE7B
    LDA $05A2                   ; AE7E
    CMP $0585                   ; AE81
    BEQ B1BD_AE89               ; AE84
    JMP DrawMatchedJewelsCycled ; AE86
B1BD_AE89:
    RTS                         ; AE89
B1BD_AE8A:
    LDA #$01                    ; AE8A
    JMP B1BD_AE67               ; AE8C
EraseMatchedJewels:
; every matched cell redrawn from its background
    LDY $05A2                   ; AE8F
    LDA $05A3,Y                 ; AE92
    ASL A                       ; AE95
    TAY                         ; AE96
    LDA B1BD_A6E4,Y             ; AE97
    STA $0577                   ; AE9A
    STA $0579                   ; AE9D
    LDA B1BD_A6E5,Y             ; AEA0
    STA $0576                   ; AEA3
    STA $0578                   ; AEA6
    JSR QueueWellBlock2x2       ; AEA9
    INC $05A2                   ; AEAC
    LDA $05A2                   ; AEAF
    CMP $0585                   ; AEB2
    BEQ B1BD_AEBA               ; AEB5
    JMP EraseMatchedJewels      ; AEB7
B1BD_AEBA:
    RTS                         ; AEBA
QueueWellBlock2x2:
; QueueWellBlock with 2 x 2 tiles
    LDA #$02                    ; AEBB
    STA $057A                   ; AEBD
    LDA #$02                    ; AEC0
    STA $057B                   ; AEC2
    JSR QueueWellBlock          ; AEC5
    RTS                         ; AEC8
ClearMatchedCells:
; well cells of the match list set to 0
    LDY $05A2                   ; AEC9
    LDA $05A3,Y                 ; AECC
    TAY                         ; AECF
    LDA #$00                    ; AED0
    STA $05E3,Y                 ; AED2
    INC $05A2                   ; AED5
    LDA $05A2                   ; AED8
    CMP $0585                   ; AEDB
    BEQ B1BD_AEE3               ; AEDE
    JMP ClearMatchedCells       ; AEE0
B1BD_AEE3:
    RTS                         ; AEE3
CollapseWellColumns:
; for columns 0-5: GatherColumnJewels, RebuildColumn
    LDA #$00                    ; AEE4
    STA $0582                   ; AEE6
    LDA #$01                    ; AEE9
    STA $0583                   ; AEEB
    LDA #$00                    ; AEEE
    STA $05A2                   ; AEF0
    JSR GatherColumnJewels      ; AEF3
    JSR RebuildColumn           ; AEF6
    LDA #$01                    ; AEF9
    STA $0582                   ; AEFB
    LDA #$01                    ; AEFE
    STA $0583                   ; AF00
    LDA #$00                    ; AF03
    STA $05A2                   ; AF05
    JSR GatherColumnJewels      ; AF08
    JSR RebuildColumn           ; AF0B
    LDA #$02                    ; AF0E
    STA $0582                   ; AF10
    LDA #$01                    ; AF13
    STA $0583                   ; AF15
    LDA #$00                    ; AF18
    STA $05A2                   ; AF1A
    JSR GatherColumnJewels      ; AF1D
    JSR RebuildColumn           ; AF20
    LDA #$03                    ; AF23
    STA $0582                   ; AF25
    LDA #$01                    ; AF28
    STA $0583                   ; AF2A
    LDA #$00                    ; AF2D
    STA $05A2                   ; AF2F
    JSR GatherColumnJewels      ; AF32
    JSR RebuildColumn           ; AF35
    LDA #$04                    ; AF38
    STA $0582                   ; AF3A
    LDA #$01                    ; AF3D
    STA $0583                   ; AF3F
    LDA #$00                    ; AF42
    STA $05A2                   ; AF44
    JSR GatherColumnJewels      ; AF47
    JSR RebuildColumn           ; AF4A
    LDA #$05                    ; AF4D
    STA $0582                   ; AF4F
    LDA #$01                    ; AF52
    STA $0583                   ; AF54
    LDA #$00                    ; AF57
    STA $05A2                   ; AF59
    JSR GatherColumnJewels      ; AF5C
    JSR RebuildColumn           ; AF5F
    RTS                         ; AF62
B1BD_AF63:
    RTS                         ; AF63
B1BD_AF64:
    INC $0583                   ; AF64
GatherColumnJewels:
; the jewels of column $0582 from row $0583 down, pushed onto $05C3 ($05A2 = count)
    LDA $0583                   ; AF67
    CMP #$0E                    ; AF6A
    BCS B1BD_AF63               ; AF6C
    JSR GetWellCellIndex        ; AF6E
    LDY $0584                   ; AF71
    LDA $05E3,Y                 ; AF74
    BEQ B1BD_AF64               ; AF77
    LDX $05A2                   ; AF79
    STA $05C3,X                 ; AF7C
    INX                         ; AF7F
    STX $05A2                   ; AF80
    JMP B1BD_AF64               ; AF83
B1BD_AF86:
    RTS                         ; AF86
RebuildColumn:
; if any: StackColumnJewels, RedrawColumn
    LDA $05A2                   ; AF87
    BEQ B1BD_AF86               ; AF8A
    DEC $05A2                   ; AF8C
    JSR StackColumnJewels       ; AF8F
    JSR RedrawColumn            ; AF92
    RTS                         ; AF95
StackColumnJewels:
; the gathered jewels written from row 13 upwards, the cells above cleared
    LDA #$0D                    ; AF96
    STA $0583                   ; AF98
B1BD_AF9B:
    JSR GetWellCellIndex        ; AF9B
    LDY $0584                   ; AF9E
    LDX $05A2                   ; AFA1
    LDA $05C3,X                 ; AFA4
    STA $05E3,Y                 ; AFA7
    DEX                         ; AFAA
    CPX #$FF                    ; AFAB
    BEQ B1BD_AFB9               ; AFAD
    STX $05A2                   ; AFAF
    DEC $0583                   ; AFB2
    JMP B1BD_AF9B               ; AFB5
B1BD_AFB8:
    RTS                         ; AFB8
B1BD_AFB9:
    DEC $0583                   ; AFB9
B1BD_AFBC:
    LDA $0583                   ; AFBC
    CMP #$00                    ; AFBF
    BEQ B1BD_AFB8               ; AFC1
    JSR GetWellCellIndex        ; AFC3
    LDY $0584                   ; AFC6
    LDA #$00                    ; AFC9
    STA $05E3,Y                 ; AFCB
    DEC $0583                   ; AFCE
    JMP B1BD_AFBC               ; AFD1
B1BD_AFD4:
    RTS                         ; AFD4
RedrawColumn:
; rows 1-13 of column $0582 drawn with DrawWellCell
    LDA #$01                    ; AFD5
    STA $0583                   ; AFD7
B1BD_AFDA:
    JSR GetWellCellIndex        ; AFDA
    LDY $0584                   ; AFDD
    LDA $05E3,Y                 ; AFE0
    JSR DrawWellCell            ; AFE3
    INC $0583                   ; AFE6
    LDA $0583                   ; AFE9
    CMP #$0E                    ; AFEC
    BEQ B1BD_AFD4               ; AFEE
    JMP B1BD_AFDA               ; AFF0
B1BD_AFF3:
    LDA $0584                   ; AFF3
    ASL A                       ; AFF6
    TAY                         ; AFF7
    LDA B1BD_A6E4,Y             ; AFF8
    STA $0577                   ; AFFB
    STA $0579                   ; AFFE
    LDA B1BD_A6E5,Y             ; B001
    STA $0576                   ; B004
    STA $0578                   ; B007
    JSR QueueWellBlock2x2       ; B00A
    RTS                         ; B00D
DrawWellCell:
; jewel kind A at cell $0584; kind 0 redraws the cell from its background
    BEQ B1BD_AFF3               ; B00E
    ASL A                       ; B010
    TAY                         ; B011
    LDA B1BD_A78C,Y             ; B012
    STA $0579                   ; B015
    LDA B1BD_A78D,Y             ; B018
    STA $0578                   ; B01B
    LDA $0584                   ; B01E
    ASL A                       ; B021
    TAY                         ; B022
    LDA B1BD_A6E4,Y             ; B023
    STA $0577                   ; B026
    LDA B1BD_A6E5,Y             ; B029
    STA $0576                   ; B02C
    JSR QueueWellBlock2x2       ; B02F
    RTS                         ; B032
FillWellWithTiles:
; cells $53 down to 6 drawn with block 7 (the game-over fill), one per frame
    LDA #$53                    ; B033
    STA $057E                   ; B035
B1BD_B038:
    LDA #$07                    ; B038
    ASL A                       ; B03A
    TAY                         ; B03B
    LDA B1BD_A78C,Y             ; B03C
    STA $0579                   ; B03F
    LDA B1BD_A78D,Y             ; B042
    STA $0578                   ; B045
    LDA $057E                   ; B048
    ASL A                       ; B04B
    TAY                         ; B04C
    LDA B1BD_A6E4,Y             ; B04D
    STA $0577                   ; B050
    LDA B1BD_A6E5,Y             ; B053
    STA $0576                   ; B056
    LDA #$02                    ; B059
    STA $057A                   ; B05B
    STA $057B                   ; B05E
    JSR QueueBlockAndRunFrame   ; B061
    DEC $057E                   ; B064
    LDA $057E                   ; B067
    CMP #$05                    ; B06A
    BEQ B1BD_B071               ; B06C
    JMP B1BD_B038               ; B06E
B1BD_B071:
    RTS                         ; B071
B1BD_B072:
    RTS                         ; B072
BlinkMessage0310:
; every 8 frames alternates the 12 x 2 block at screen offset $0310 between the blocks at $0828 and $08A8
    JSR CountDownInputDelay     ; B073
    LDA $0589                   ; B076
    BNE B1BD_B072               ; B079
    LDA #$08                    ; B07B
    STA $0589                   ; B07D
    LDA $058A                   ; B080
    EOR #$01                    ; B083
    STA $058A                   ; B085
    LDA $058A                   ; B088
    BEQ B1BD_B0AF               ; B08B
    LDA #$03                    ; B08D
    STA $0577                   ; B08F
    LDA #$10                    ; B092
    STA $0576                   ; B094
    LDA #$08                    ; B097
    STA $0579                   ; B099
    LDA #$28                    ; B09C
    STA $0578                   ; B09E
    LDA #$0C                    ; B0A1
    STA $057A                   ; B0A3
    LDA #$02                    ; B0A6
    STA $057B                   ; B0A8
    JSR QueueBlockAndRunFrame   ; B0AB
    RTS                         ; B0AE
B1BD_B0AF:
    LDA #$03                    ; B0AF
    STA $0577                   ; B0B1
    LDA #$10                    ; B0B4
    STA $0576                   ; B0B6
    LDA #$08                    ; B0B9
    STA $0579                   ; B0BB
    LDA #$A8                    ; B0BE
    STA $0578                   ; B0C0
    LDA #$0C                    ; B0C3
    STA $057A                   ; B0C5
    LDA #$02                    ; B0C8
    STA $057B                   ; B0CA
    JSR QueueBlockAndRunFrame   ; B0CD
    RTS                         ; B0D0
QueueBlockAndRunFrame:
; QueueWellBlock without the counter: both nametables, then RunDrawingFrame
    LDA $0578                   ; B0D1
    STA $04                     ; B0D4
    LDA $0579                   ; B0D6
    STA $05                     ; B0D9
    LDA $0576                   ; B0DB
    STA $02                     ; B0DE
    LDA $0577                   ; B0E0
    STA $03                     ; B0E3
    LDA $057A                   ; B0E5
    STA $06                     ; B0E8
    LDA $057B                   ; B0EA
    STA $07                     ; B0ED
    JSR QueueScreenBlockX2      ; B0EF
    LDA $0578                   ; B0F2
    STA $04                     ; B0F5
    LDA $0579                   ; B0F7
    STA $05                     ; B0FA
    LDA $0576                   ; B0FC
    STA $02                     ; B0FF
    LDA $0577                   ; B101
    STA $03                     ; B104
    LDA $057A                   ; B106
    STA $06                     ; B109
    LDA $057B                   ; B10B
    STA $07                     ; B10E
    JSR QueueScreenBlockX2_2    ; B110
    JSR RunDrawingFrame         ; B113
    RTS                         ; B116
ResetGameVariables:
; ClearWell, score, jewels and flags 0, level $059B = 1, fall delay $05A1 = $28
    JSR ClearWell               ; B117
    LDA #$00                    ; B11A
    STA $058A                   ; B11C
    STA $0590                   ; B11F
    STA $0597                   ; B122
    STA $0598                   ; B125
    STA $0599                   ; B128
    STA $059A                   ; B12B
    STA $059E                   ; B12E
    STA $059F                   ; B131
    LDA #$01                    ; B134
    STA $059B                   ; B136
    LDA #$28                    ; B139
    STA $05A1                   ; B13B
    RTS                         ; B13E
B1BD_B13F:
    RTS                         ; B13F
ClearWell:
; the 84 cells at $05E3 set to 0
    LDX #$00                    ; B140
B1BD_B142:
    LDA #$00                    ; B142
    STA $05E3,X                 ; B144
    INX                         ; B147
    CPX #$54                    ; B148
    BEQ B1BD_B13F               ; B14A
    JMP B1BD_B142               ; B14C
B1BD_B14F:
    RTS                         ; B14F
ClearMatchCellList:
; 32 bytes at $05A3
    LDX #$00                    ; B150
B1BD_B152:
    LDA #$00                    ; B152
    STA $05A3,X                 ; B154
    INX                         ; B157
    CPX #$20                    ; B158
    BEQ B1BD_B14F               ; B15A
    JMP B1BD_B152               ; B15C
B1BD_B15F:
    RTS                         ; B15F
ClearMatchKindList:
; 32 bytes at $05C3
    LDX #$00                    ; B160
B1BD_B162:
    LDA #$00                    ; B162
    STA $05C3,X                 ; B164
    INX                         ; B167
    CPX #$20                    ; B168
    BEQ B1BD_B15F               ; B16A
    JMP B1BD_B162               ; B16C
SpawnTypes7to9:
; types 7, 8 and 9 in slots 1-10
    LDA #$07                    ; B16F
    STA $0E02                   ; B171
    LDA #$28                    ; B174
    STA $0E06                   ; B176
    LDA #$00                    ; B179
    STA $0E08                   ; B17B
    LDA #$0A                    ; B17E
    STA $0E10                   ; B180
    JSR FillSpawnRecordDefaults ; B183
    LDA #$02                    ; B186
    STA $04                     ; B188
    LDA #$0E                    ; B18A
    STA $05                     ; B18C
    JSR SpawnObjectSlots1to10   ; B18E
    LDA #$08                    ; B191
    STA $0E02                   ; B193
    LDA #$40                    ; B196
    STA $0E06                   ; B198
    LDA #$40                    ; B19B
    STA $0E08                   ; B19D
    LDA #$0A                    ; B1A0
    STA $0E10                   ; B1A2
    JSR FillSpawnRecordDefaults ; B1A5
    LDA #$02                    ; B1A8
    STA $04                     ; B1AA
    LDA #$0E                    ; B1AC
    STA $05                     ; B1AE
    JSR SpawnObjectSlots1to10   ; B1B0
    LDA #$09                    ; B1B3
    STA $0E02                   ; B1B5
    LDA #$58                    ; B1B8
    STA $0E06                   ; B1BA
    LDA #$80                    ; B1BD
    STA $0E08                   ; B1BF
    LDA #$0A                    ; B1C2
    STA $0E10                   ; B1C4
    JSR FillSpawnRecordDefaults ; B1C7
    LDA #$02                    ; B1CA
    STA $04                     ; B1CC
    LDA #$0E                    ; B1CE
    STA $05                     ; B1D0
    JSR SpawnObjectSlots1to10   ; B1D2
    RTS                         ; B1D5
SpawnTypes1to5:
; types 1-5 in a row at Y $68, X $60-$80, slots 1-10; $0590 = 1
    LDA #$01                    ; B1D6
    STA $0E02                   ; B1D8
    LDA #$68                    ; B1DB
    STA $0E06                   ; B1DD
    LDA #$60                    ; B1E0
    STA $0E08                   ; B1E2
    LDA #$0A                    ; B1E5
    STA $0E10                   ; B1E7
    JSR FillSpawnRecordDefaults ; B1EA
    LDA #$02                    ; B1ED
    STA $04                     ; B1EF
    LDA #$0E                    ; B1F1
    STA $05                     ; B1F3
    JSR SpawnObjectSlots1to10   ; B1F5
    LDA #$02                    ; B1F8
    STA $0E02                   ; B1FA
    LDA #$68                    ; B1FD
    STA $0E06                   ; B1FF
    LDA #$68                    ; B202
    STA $0E08                   ; B204
    LDA #$0A                    ; B207
    STA $0E10                   ; B209
    JSR FillSpawnRecordDefaults ; B20C
    LDA #$02                    ; B20F
    STA $04                     ; B211
    LDA #$0E                    ; B213
    STA $05                     ; B215
    JSR SpawnObjectSlots1to10   ; B217
    LDA #$03                    ; B21A
    STA $0E02                   ; B21C
    LDA #$68                    ; B21F
    STA $0E06                   ; B221
    LDA #$70                    ; B224
    STA $0E08                   ; B226
    LDA #$0A                    ; B229
    STA $0E10                   ; B22B
    JSR FillSpawnRecordDefaults ; B22E
    LDA #$02                    ; B231
    STA $04                     ; B233
    LDA #$0E                    ; B235
    STA $05                     ; B237
    JSR SpawnObjectSlots1to10   ; B239
    LDA #$04                    ; B23C
    STA $0E02                   ; B23E
    LDA #$68                    ; B241
    STA $0E06                   ; B243
    LDA #$78                    ; B246
    STA $0E08                   ; B248
    LDA #$0A                    ; B24B
    STA $0E10                   ; B24D
    JSR FillSpawnRecordDefaults ; B250
    LDA #$02                    ; B253
    STA $04                     ; B255
    LDA #$0E                    ; B257
    STA $05                     ; B259
    JSR SpawnObjectSlots1to10   ; B25B
    LDA #$05                    ; B25E
    STA $0E02                   ; B260
    LDA #$68                    ; B263
    STA $0E06                   ; B265
    LDA #$80                    ; B268
    STA $0E08                   ; B26A
    LDA #$0A                    ; B26D
    STA $0E10                   ; B26F
    JSR FillSpawnRecordDefaults ; B272
    LDA #$02                    ; B275
    STA $04                     ; B277
    LDA #$0E                    ; B279
    STA $05                     ; B27B
    JSR SpawnObjectSlots1to10   ; B27D
    LDA #$01                    ; B280
    STA $0590                   ; B282
    RTS                         ; B285
TakeDecimalDigit:
; $0591/$0592 divided by $0593/$0594 (Divide32by16): digit in $00, remainder back in $0591/$0592
    LDA $0591                   ; B286
    STA $00                     ; B289
    LDA $0592                   ; B28B
    STA $01                     ; B28E
    LDA #$00                    ; B290
    STA $02                     ; B292
    STA $03                     ; B294
    LDA $0593                   ; B296
    STA $04                     ; B299
    LDA $0594                   ; B29B
    STA $05                     ; B29E
    JSR Divide32by16            ; B2A0
    LDA $06                     ; B2A3
    STA $0591                   ; B2A5
    LDA $07                     ; B2A8
    STA $0592                   ; B2AA
    RTS                         ; B2AD
AddMatchScore:
; score + table $B3BB[count]; the points as digits $058B-$058D; jewels + count; every 80 jewels: bomb flag $059E, next piece of kind 7, AdvanceLevel
    LDY $0585                   ; B2AE
    LDA B1BD_B3BB,Y             ; B2B1
    STA $05A2                   ; B2B4
    LDA $0597                   ; B2B7
    CLC                         ; B2BA
    ADC $05A2                   ; B2BB
    STA $0597                   ; B2BE
    LDA $0598                   ; B2C1
    ADC #$00                    ; B2C4
    STA $0598                   ; B2C6
    LDA $05A2                   ; B2C9
    STA $0591                   ; B2CC
    LDA #$00                    ; B2CF
    STA $0592                   ; B2D1
    LDA #$64                    ; B2D4
    STA $0593                   ; B2D6
    LDA #$00                    ; B2D9
    STA $0594                   ; B2DB
    JSR TakeDecimalDigit        ; B2DE
    LDA $00                     ; B2E1
    STA $058B                   ; B2E3
    LDA #$0A                    ; B2E6
    STA $0593                   ; B2E8
    LDA #$00                    ; B2EB
    STA $0594                   ; B2ED
    JSR TakeDecimalDigit        ; B2F0
    LDA $00                     ; B2F3
    STA $058C                   ; B2F5
    LDA $0591                   ; B2F8
    STA $058D                   ; B2FB
    LDA #$00                    ; B2FE
    STA $058E                   ; B300
    STA $058F                   ; B303
    LDA $0599                   ; B306
    CLC                         ; B309
    ADC $0585                   ; B30A
    STA $0599                   ; B30D
    LDA $059A                   ; B310
    ADC #$00                    ; B313
    STA $059A                   ; B315
    LDA $059F                   ; B318
    CLC                         ; B31B
    ADC $0585                   ; B31C
    STA $059F                   ; B31F
    LDA $059F                   ; B322
    CMP #$50                    ; B325
    BCS B1BD_B32A               ; B327
    RTS                         ; B329
B1BD_B32A:
    LDA $059F                   ; B32A
    SEC                         ; B32D
    SBC #$50                    ; B32E
    STA $059F                   ; B330
    LDA #$01                    ; B333
    STA $059E                   ; B335
    LDA #$07                    ; B338
    STA $0573                   ; B33A
    STA $0574                   ; B33D
    STA $0575                   ; B340
    JSR AdvanceLevel            ; B343
    RTS                         ; B346
AdvanceLevel:
; level $059B + 1, SetLevelBackgroundColor, fall delay $05A1 from the table $B398 (2 from level 10)
    INC $059B                   ; B347
    JSR SetLevelBackgroundColor ; B34A
    LDA $059B                   ; B34D
    CMP #$0A                    ; B350
    BCS B1BD_B35C               ; B352
    TAY                         ; B354
    LDA B1BD_B398,Y             ; B355
    STA $05A1                   ; B358
    RTS                         ; B35B
B1BD_B35C:
    LDA #$02                    ; B35C
    STA $05A1                   ; B35E
    RTS                         ; B361
SetLevelBackgroundColor:
; colour from $B3A3 by the level mod 4 into the first entry of each palette
    LDA $059B                   ; B362
    STA $0591                   ; B365
    LDA #$00                    ; B368
    STA $0592                   ; B36A
    LDA #$04                    ; B36D
    STA $0593                   ; B36F
    LDA #$00                    ; B372
    STA $0594                   ; B374
    JSR TakeDecimalDigit        ; B377
    LDY $06                     ; B37A
    LDA B1BD_B3A3,Y             ; B37C
    STA PaletteBuffer           ; B37F
    STA $0404                   ; B382
    STA $0408                   ; B385
    STA $040C                   ; B388
    STA $0410                   ; B38B
    STA $0414                   ; B38E
    STA $0418                   ; B391
    STA $041C                   ; B394
    RTS                         ; B397
B1BD_B398:
    .byte $2C,$28
; data region $37B39A-$37B3A1 (table): bank 1BD $B39A-$B3A1: fall delays for levels 2-9, read by AdvanceLevel ($B347) after INC $059B (level starts at 1; level $0A and up uses 2 without the table)
    .byte $20,$18,$10,$0C,$0A,$08,$06,$04,$02
B1BD_B3A3:
; data region $37B3A3-$37B3A6 (table): bank 1BD $B3A3-$B3A6: backdrop colour by level mod 4 (TakeDecimalDigit remainder), read by SetLevelBackgroundColor ($B362) from AdvanceLevel
    .byte $16,$11,$19,$27,$16,$11,$19,$27,$16,$11,$19,$27,$16,$11,$19,$27
    .byte $16,$11,$19,$27,$16,$11,$19,$27
B1BD_B3BB:
    .byte $03,$03,$03,$03,$05,$07
; data region $37B3C1-$37B3E1 (table): bank 1BD $B3C1-$B3E1: points per matched jewel count $0585 = 6-38 (the table $B3BB runs up to the RTS at $B3E2; the well holds 84 cells), read by AddMatchScore ($B2AE)
    .byte $09,$0B,$0D,$0F,$11,$13,$15,$17,$19,$1B,$1D,$1F,$21,$23,$25,$27
    .byte $29,$2B,$2D,$2F,$31,$33,$35,$37,$39,$3B,$3D,$3F,$41,$43,$45,$47
    .byte $49
B1BD_B3E2:
    RTS                         ; B3E2
HandleBombPiece:
; if $059E is set: clears it and puts every cell holding the landed kind ($0586) into the match list (never run in testing)
    LDA $059E                   ; B3E3
    BEQ B1BD_B3E2               ; B3E6
    LDA #$00                    ; B3E8
    STA $059E                   ; B3EA
    LDA $057D                   ; B3ED
    CMP #$0D                    ; B3F0
    BCS B1BD_B411               ; B3F2
    JSR MatchAllCellsOfLandedKind; B3F4
    LDA #$12                    ; B3F7
    STA $0EDF                   ; B3F9
    JSR FlashMatchedJewels      ; B3FC
    JSR AddMatchScore           ; B3FF
    JSR SpawnTypes1to5          ; B402
    LDA #$00                    ; B405
    STA $05A2                   ; B407
    JSR ClearMatchedCells       ; B40A
    JSR CollapseWellColumns     ; B40D
    RTS                         ; B410
B1BD_B411:
    LDA #$00                    ; B411
    STA $0585                   ; B413
    JSR LoadPieceCursor         ; B416
    LDX #$00                    ; B419
B1BD_B41B:
    JSR GetWellCellIndex        ; B41B
    LDA $0584                   ; B41E
    STA $05A3,X                 ; B421
    LDY $0584                   ; B424
    LDA #$00                    ; B427
    STA $05E3,Y                 ; B429
    INX                         ; B42C
    INC $0585                   ; B42D
    DEC $0583                   ; B430
    CPX #$03                    ; B433
    BNE B1BD_B41B               ; B435
    LDA #$12                    ; B437
    STA $0EDF                   ; B439
    JSR FlashMatchedCellsBlock7 ; B43C
    JSR AddMatchScore           ; B43F
    JSR SpawnTypes1to5          ; B442
    LDA #$43                    ; B445
    JSR SetStateMajor           ; B447
    RTS                         ; B44A
FlashMatchedCellsBlock7:
; ten times: DrawMatchedCellsBlock7, RedrawMatchedCellsBackground (the bomb path of HandleBombPiece)
    LDA #$0A                    ; B44B
    STA $0588                   ; B44D
B1BD_B450:
    LDA #$00                    ; B450
    STA $05A2                   ; B452
    JSR DrawMatchedCellsBlock7  ; B455
    LDA #$00                    ; B458
    STA $05A2                   ; B45A
    JSR RedrawMatchedCellsBackground; B45D
    DEC $0588                   ; B460
    LDA $0588                   ; B463
    BEQ B1BD_B46B               ; B466
    JMP B1BD_B450               ; B468
B1BD_B46B:
    RTS                         ; B46B
DrawMatchedCellsBlock7:
; every cell of the match list ($0585 entries) drawn with block 7 (table $A78C) by QueueWellBlock2x2
    LDY $05A2                   ; B46C
    LDA $05A3,Y                 ; B46F
    ASL A                       ; B472
    TAY                         ; B473
    LDA B1BD_A6E4,Y             ; B474
    STA $0577                   ; B477
    LDA B1BD_A6E5,Y             ; B47A
    STA $0576                   ; B47D
    LDA #$07                    ; B480
    ASL A                       ; B482
    TAY                         ; B483
    LDA B1BD_A78C,Y             ; B484
    STA $0579                   ; B487
    LDA B1BD_A78D,Y             ; B48A
    STA $0578                   ; B48D
    JSR QueueWellBlock2x2       ; B490
    INC $05A2                   ; B493
    LDA $05A2                   ; B496
    CMP $0585                   ; B499
    BEQ B1BD_B4A1               ; B49C
    JMP DrawMatchedCellsBlock7  ; B49E
B1BD_B4A1:
    RTS                         ; B4A1
RedrawMatchedCellsBackground:
; every cell of the match list redrawn from its own background by QueueWellBlock2x2
    LDY $05A2                   ; B4A2
    LDA $05A3,Y                 ; B4A5
    ASL A                       ; B4A8
    TAY                         ; B4A9
    LDA B1BD_A6E4,Y             ; B4AA
    STA $0577                   ; B4AD
    STA $0579                   ; B4B0
    LDA B1BD_A6E5,Y             ; B4B3
    STA $0576                   ; B4B6
    STA $0578                   ; B4B9
    JSR QueueWellBlock2x2       ; B4BC
    INC $05A2                   ; B4BF
    LDA $05A2                   ; B4C2
    CMP $0585                   ; B4C5
    BEQ B1BD_B4CD               ; B4C8
    JMP RedrawMatchedCellsBackground; B4CA
B1BD_B4CD:
    RTS                         ; B4CD
MatchAllCellsOfLandedKind:
; kind of the cell below the piece into $0586 and into the piece's three cells; then every well cell of that kind into the match list ($05A3/$05C3, count $0585)
    JSR LoadPieceCursor         ; B4CE
    LDA $0584                   ; B4D1
    CLC                         ; B4D4
    ADC #$06                    ; B4D5
    TAY                         ; B4D7
    LDA $05E3,Y                 ; B4D8
    STA $0586                   ; B4DB
    JSR GetWellCellIndex        ; B4DE
    LDY $0584                   ; B4E1
    LDA $0586                   ; B4E4
    STA $05E3,Y                 ; B4E7
    DEC $0583                   ; B4EA
    JSR GetWellCellIndex        ; B4ED
    LDY $0584                   ; B4F0
    LDA $0586                   ; B4F3
    STA $05E3,Y                 ; B4F6
    DEC $0583                   ; B4F9
    JSR GetWellCellIndex        ; B4FC
    LDY $0584                   ; B4FF
    LDA $0586                   ; B502
    STA $05E3,Y                 ; B505
    LDA #$00                    ; B508
    STA $0585                   ; B50A
    LDA #$06                    ; B50D
    STA $057E                   ; B50F
B1BD_B512:
    LDX $057E                   ; B512
    LDA $05E3,X                 ; B515
    CMP $0586                   ; B518
    BEQ B1BD_B52A               ; B51B
    INC $057E                   ; B51D
    LDA $057E                   ; B520
    CMP #$54                    ; B523
    BCS B1BD_B549               ; B525
    JMP B1BD_B512               ; B527
B1BD_B52A:
    LDY $0585                   ; B52A
    LDA $057E                   ; B52D
    STA $05A3,Y                 ; B530
    LDA $0586                   ; B533
    STA $05C3,Y                 ; B536
    INC $0585                   ; B539
    INC $057E                   ; B53C
    LDA $057E                   ; B53F
    CMP #$54                    ; B542
    BCS B1BD_B549               ; B544
    JMP B1BD_B512               ; B546
B1BD_B549:
    RTS                         ; B549
UpdateHiScore:
; copies the score to the high score $0595/$0596 when it is higher
    LDA $0598                   ; B54A
    CMP $0596                   ; B54D
    BEQ B1BD_B555               ; B550
    BCS B1BD_B55E               ; B552
    RTS                         ; B554
B1BD_B555:
    LDA $0597                   ; B555
    CMP $0595                   ; B558
    BCS B1BD_B55E               ; B55B
    RTS                         ; B55D
B1BD_B55E:
    LDA $0597                   ; B55E
    STA $0595                   ; B561
    LDA $0598                   ; B564
    STA $0596                   ; B567
    RTS                         ; B56A
FillSpawnRecordDefaults:
; the default fields of the spawn record at $0E02
    LDA #$00                    ; B56B
    STA $0E03                   ; B56D
    LDA #$00                    ; B570
    STA $0E04                   ; B572
    LDA #$00                    ; B575
    STA $0E05                   ; B577
    LDA #$00                    ; B57A
    STA $0E07                   ; B57C
    STA $0E09                   ; B57F
    LDA #$00                    ; B582
    STA $0E0A                   ; B584
    LDA #$00                    ; B587
    STA $0E0B                   ; B589
    LDA #$FF                    ; B58C
    STA $0E0C                   ; B58E
    LDA #$00                    ; B591
    STA $0E0D                   ; B593
    LDA #$0A                    ; B596
    STA $0E0E                   ; B598
    LDA #$0C                    ; B59B
    STA $0E0F                   ; B59D
    LDA #$00                    ; B5A0
    STA $0E11                   ; B5A2
    RTS                         ; B5A5
PrepareDigitSprite:
; record fields $0E07, $0E09, $0E0B = 0 and $0E10 = $89 before DrawSpriteByIndex
    LDA #$00                    ; B5A6
    STA $0E0B                   ; B5A8
    STA $0E09                   ; B5AB
    STA $0E07                   ; B5AE
    LDA #$89                    ; B5B1
    STA $0E10                   ; B5B3
    RTS                         ; B5B6
    .incbin "baserom.bin", $37B5B7, $0A49   ; 0% read by CPU
