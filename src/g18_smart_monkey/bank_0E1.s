; Smart Monkey -- bank $0E1, file $1C2000-$1C3FFF, CPU $A000-$BFFF
; code 3652 bytes, CPU data 62, graphics 0, untouched 4589
.segment "BANK_0E1"

    .byte $01
CheckShot1HitsFox:
; shot 1 ($0746/$0747) within 8 px of fox X $071A,X and 0-16 px above its Y $071E,X while the fox can be hit ($0736,X): shot removed (X $E0), fox starts falling ($0732, sprite $11, timer $073E = $20, $0742), points display $076A,X at the fox, sound $11
    LDA $071A,X                 ; A001
    SEC                         ; A004
    SBC #$08                    ; A005
    STA $B4                     ; A007
    LDA $071A,X                 ; A009
    CLC                         ; A00C
    ADC #$08                    ; A00D
    STA $B5                     ; A00F
    LDA $0746                   ; A011
    CMP $B4                     ; A014
    BCC B0E1_A073               ; A016
    CMP $B5                     ; A018
    BCS B0E1_A073               ; A01A
    LDA $071E,X                 ; A01C
    SEC                         ; A01F
    SBC #$10                    ; A020
    STA $B8                     ; A022
    LDA $0747                   ; A024
    CMP $B8                     ; A027
    BCC B0E1_A073               ; A029
    CMP $071E,X                 ; A02B
    BCS B0E1_A073               ; A02E
    LDA $0736,X                 ; A030
    BEQ B0E1_A073               ; A033
    LDA #$E0                    ; A035
    STA $0746                   ; A037
    LDA #$00                    ; A03A
    STA $074A                   ; A03C
    STA $0736,X                 ; A03F
    LDA #$01                    ; A042
    STA $0732,X                 ; A044
    LDA #$11                    ; A047
    STA $0722,X                 ; A049
    LDA #$20                    ; A04C
    STA $073E,X                 ; A04E
    LDA #$01                    ; A051
    STA $0742,X                 ; A053
    LDA #$00                    ; A056
    STA $072E,X                 ; A058
    LDA #$50                    ; A05B
    STA $076A,X                 ; A05D
    LDA $071A,X                 ; A060
    STA $076E,X                 ; A063
    LDA $071E,X                 ; A066
    SBC #$08                    ; A069
    STA $0772,X                 ; A06B
    LDA #$11                    ; A06E
    STA $05CD                   ; A070
B0E1_A073:
    RTS                         ; A073
CheckShot2HitsFox:
; the same as CheckShot1HitsFox for shot 2 ($0748/$0749, $074B)
    LDA $071A,X                 ; A074
    SEC                         ; A077
    SBC #$08                    ; A078
    STA $B4                     ; A07A
    LDA $071A,X                 ; A07C
    CLC                         ; A07F
    ADC #$08                    ; A080
    STA $B5                     ; A082
    LDA $0748                   ; A084
    CMP $B4                     ; A087
    BCC B0E1_A0E8               ; A089
    CMP $B5                     ; A08B
    BCS B0E1_A0E8               ; A08D
    LDA $071E,X                 ; A08F
    SEC                         ; A092
    SBC #$10                    ; A093
    STA $B8                     ; A095
    LDA $0749                   ; A097
    CMP $B8                     ; A09A
    BCC B0E1_A0E8               ; A09C
    CMP $071E,X                 ; A09E
    BCS B0E1_A0E8               ; A0A1
    LDA $0736,X                 ; A0A3
    BEQ B0E1_A073               ; A0A6
    LDA #$E0                    ; A0A8
    STA $0748                   ; A0AA
    LDA #$00                    ; A0AD
    STA $074B                   ; A0AF
    LDA #$00                    ; A0B2
    STA $0736,X                 ; A0B4
    LDA #$01                    ; A0B7
    STA $0732,X                 ; A0B9
    LDA #$11                    ; A0BC
    STA $0722,X                 ; A0BE
    LDA #$20                    ; A0C1
    STA $073E,X                 ; A0C3
    LDA #$01                    ; A0C6
    STA $0742,X                 ; A0C8
    LDA #$00                    ; A0CB
    STA $072E,X                 ; A0CD
    LDA #$50                    ; A0D0
    STA $076A,X                 ; A0D2
    LDA $071A,X                 ; A0D5
    STA $076E,X                 ; A0D8
    LDA $071E,X                 ; A0DB
    SBC #$08                    ; A0DE
    STA $0772,X                 ; A0E0
    LDA #$11                    ; A0E3
    STA $05CD                   ; A0E5
B0E1_A0E8:
    RTS                         ; A0E8
CheckShotsTouchFox:
; AbsDiffBA of each shot against the fox X and Y+8: a touch sets that shot's falling flag ($07D9 shot 1, $07DA shot 2) with sound $1E
    LDA $0746                   ; A0E9
    STA $BA                     ; A0EC
    LDA $071A,X                 ; A0EE
    STA $BB                     ; A0F1
    JSR AbsDiffBA               ; A0F3
    LDA $07A6                   ; A0F6
    CMP #$07                    ; A0F9
    BCS B0E1_A121               ; A0FB
    LDA $0747                   ; A0FD
    STA $BA                     ; A100
    LDA $071E,X                 ; A102
    CLC                         ; A105
    ADC #$08                    ; A106
    STA $BB                     ; A108
    JSR AbsDiffBA               ; A10A
    LDA $07A6                   ; A10D
    CMP #$08                    ; A110
    BCS B0E1_A121               ; A112
    LDA #$1E                    ; A114
    STA $05CD                   ; A116
    LDA #$01                    ; A119
    STA $07D9                   ; A11B
    JMP B0E1_A156               ; A11E
B0E1_A121:
    LDA $0748                   ; A121
    STA $BA                     ; A124
    LDA $071A,X                 ; A126
    STA $BB                     ; A129
    JSR AbsDiffBA               ; A12B
    LDA $07A6                   ; A12E
    CMP #$08                    ; A131
    BCS B0E1_A156               ; A133
    LDA $0749                   ; A135
    STA $BA                     ; A138
    LDA $071E,X                 ; A13A
    CLC                         ; A13D
    ADC #$08                    ; A13E
    STA $BB                     ; A140
    JSR AbsDiffBA               ; A142
    LDA $07A6                   ; A145
    CMP #$08                    ; A148
    BCS B0E1_A156               ; A14A
    LDA #$1E                    ; A14C
    STA $05CD                   ; A14E
    LDA #$01                    ; A151
    STA $07DA                   ; A153
B0E1_A156:
    RTS                         ; A156
CheckDroppedItemHitsFox:
; dropped item $0788/$0789 within 8 px X and 16 px Y of a fox that can be hit: SetComboPointsSprite, hit count $0604 + 1, the fox starts falling (as CheckShot1HitsFox), sound $1E
    LDA $071A,X                 ; A157
    STA $BA                     ; A15A
    LDA $0788                   ; A15C
    STA $BB                     ; A15F
    JSR AbsDiffBA               ; A161
    LDA $07A6                   ; A164
    CMP #$08                    ; A167
    BCS B0E1_A1BC               ; A169
    LDA $071E,X                 ; A16B
    STA $BA                     ; A16E
    LDA $0789                   ; A170
    STA $BB                     ; A173
    JSR AbsDiffBA               ; A175
    LDA $07A6                   ; A178
    CMP #$10                    ; A17B
    BCS B0E1_A1BC               ; A17D
    LDA $0736,X                 ; A17F
    BEQ B0E1_A1BC               ; A182
    JSR SetComboPointsSprite    ; A184
    INC $0604                   ; A187
    LDA #$00                    ; A18A
    STA $0736,X                 ; A18C
    STA $072E,X                 ; A18F
    LDA #$01                    ; A192
    STA $0732,X                 ; A194
    STA $0742,X                 ; A197
    LDA #$11                    ; A19A
    STA $0722,X                 ; A19C
    LDA #$20                    ; A19F
    STA $073E,X                 ; A1A1
    LDA #$50                    ; A1A4
    STA $076A,X                 ; A1A6
    LDA $071A,X                 ; A1A9
    STA $076E,X                 ; A1AC
    LDA $071E,X                 ; A1AF
    SBC #$08                    ; A1B2
    STA $0772,X                 ; A1B4
    LDA #$1E                    ; A1B7
    STA $05CD                   ; A1B9
B0E1_A1BC:
    RTS                         ; A1BC
SetComboPointsSprite:
; points sprite $0766,X = $2D, $2E, $2F or $48 for the hit count $0604 = 0, 1, 2 or more
    LDA $0604                   ; A1BD
    BEQ B0E1_A1D2               ; A1C0
    CMP #$01                    ; A1C2
    BEQ B0E1_A1DA               ; A1C4
    CMP #$02                    ; A1C6
    BEQ B0E1_A1E2               ; A1C8
    LDA #$48                    ; A1CA
    STA $0766,X                 ; A1CC
    JMP B0E1_A1E7               ; A1CF
B0E1_A1D2:
    LDA #$2D                    ; A1D2
    STA $0766,X                 ; A1D4
    JMP B0E1_A1E7               ; A1D7
B0E1_A1DA:
    LDA #$2E                    ; A1DA
    STA $0766,X                 ; A1DC
    JMP B0E1_A1E7               ; A1DF
B0E1_A1E2:
    LDA #$2F                    ; A1E2
    STA $0766,X                 ; A1E4
B0E1_A1E7:
    RTS                         ; A1E7
CheckLadderFoxesCatchPlayer:
; monkey Y $0709 in the band of a ladder fox ($43-$4F, $60-$6F, $80-$8F, $A0-$AF) that is there ($0605 >= 4..1) and active ($0765/$0761/$075D/$0759 = 0): hit ($070B = 1, timer $070C = $40, sprite 2, sound $1A)
    LDA $0709                   ; A1E8
    CMP #$43                    ; A1EB
    BCC B0E1_A26C               ; A1ED
    CMP #$50                    ; A1EF
    BCS B0E1_A202               ; A1F1
    LDA $0605                   ; A1F3
    CMP #$04                    ; A1F6
    BCC B0E1_A202               ; A1F8
    LDA $0765                   ; A1FA
    BNE B0E1_A202               ; A1FD
    JMP B0E1_A24D               ; A1FF
B0E1_A202:
    LDA $0709                   ; A202
    CMP #$60                    ; A205
    BCC B0E1_A26C               ; A207
    CMP #$70                    ; A209
    BCS B0E1_A21C               ; A20B
    LDA $0605                   ; A20D
    CMP #$03                    ; A210
    BCC B0E1_A21C               ; A212
    LDA $0761                   ; A214
    BNE B0E1_A21C               ; A217
    JMP B0E1_A24D               ; A219
B0E1_A21C:
    LDA $0709                   ; A21C
    CMP #$80                    ; A21F
    BCC B0E1_A26C               ; A221
    CMP #$90                    ; A223
    BCS B0E1_A236               ; A225
    LDA $0605                   ; A227
    CMP #$02                    ; A22A
    BCC B0E1_A236               ; A22C
    LDA $075D                   ; A22E
    BNE B0E1_A236               ; A231
    JMP B0E1_A24D               ; A233
B0E1_A236:
    LDA $0709                   ; A236
    CMP #$A0                    ; A239
    BCC B0E1_A26C               ; A23B
    CMP #$B0                    ; A23D
    BCS B0E1_A26C               ; A23F
    LDA $0605                   ; A241
    CMP #$01                    ; A244
    BCC B0E1_A26C               ; A246
    LDA $0759                   ; A248
    BNE B0E1_A26C               ; A24B
B0E1_A24D:
    LDA #$00                    ; A24D
    STA $070D                   ; A24F
    STA $07E3                   ; A252
    STA $07A7                   ; A255
    LDA #$01                    ; A258
    STA $070B                   ; A25A
    LDA #$40                    ; A25D
    STA $070C                   ; A25F
    LDA #$02                    ; A262
    STA $070A                   ; A264
    LDA #$1A                    ; A267
    STA $05CD                   ; A269
B0E1_A26C:
    RTS                         ; A26C
CheckFoxThrowHitsPlayer:
; throw X (UpdateFoxThrows): within 8 px of the monkey X; at throw Y + $0A = monkey Y it bounces (Y speed $07CE = -2, sound $1F, writes $0722); else within 8 px of monkey Y + 6 the monkey is hit and the throw ends
    LDA $07B5,X                 ; A26D
    STA $BA                     ; A270
    LDA $0708                   ; A272
    STA $BB                     ; A275
    JSR AbsDiffBA               ; A277
    LDA $07A6                   ; A27A
    CMP #$08                    ; A27D
    BCS B0E1_A2E3               ; A27F
    LDA $07B9,X                 ; A281
    CLC                         ; A284
    ADC #$0A                    ; A285
    CMP $0709                   ; A287
    BNE B0E1_A29E               ; A28A
    LDA #$FE                    ; A28C
    STA $07CE,X                 ; A28E
    LDA #$0C                    ; A291
    STA $0722                   ; A293
    LDA #$1F                    ; A296
    STA $05CD                   ; A298
    JMP B0E1_A2E3               ; A29B
B0E1_A29E:
    LDA $07B9,X                 ; A29E
    STA $BA                     ; A2A1
    LDA $0709                   ; A2A3
    CLC                         ; A2A6
    ADC #$06                    ; A2A7
    STA $BB                     ; A2A9
    JSR AbsDiffBA               ; A2AB
    LDA $07A6                   ; A2AE
    CMP #$09                    ; A2B1
    BCS B0E1_A2E3               ; A2B3
    LDA #$20                    ; A2B5
    STA $07C0,X                 ; A2B7
    LDA #$FE                    ; A2BA
    STA $07CE,X                 ; A2BC
    LDA #$00                    ; A2BF
    STA $07B1,X                 ; A2C1
    LDA #$00                    ; A2C4
    STA $070D                   ; A2C6
    STA $07E3                   ; A2C9
    STA $07A7                   ; A2CC
    LDA #$01                    ; A2CF
    STA $070B                   ; A2D1
    LDA #$40                    ; A2D4
    STA $070C                   ; A2D6
    LDA #$02                    ; A2D9
    STA $070A                   ; A2DB
    LDA #$1A                    ; A2DE
    STA $05CD                   ; A2E0
B0E1_A2E3:
    RTS                         ; A2E3
UpdateFallingRock:
; MoveFallingRock, then rock sprite $0776 at $0777/$0778
    JSR MoveFallingRock         ; A2E4
    LDA #$00                    ; A2E7
    STA Addr8000Bank            ; A2E9
    JSR MapRom8000              ; A2EB
    LDA $0776                   ; A2EE
    LDX $0777                   ; A2F1
    LDY $0778                   ; A2F4
    JSR DrawSpriteAt            ; A2F7
    RTS                         ; A2FA
MoveFallingRock:
; once rock X $0777 >= $A8: X + 1 up to $D8 and Y $0778 + speed $07F5, the speed growing every 16 frames ($07F6), until Y $C0
    LDA $0777                   ; A2FB
    CMP #$A8                    ; A2FE
    BCC B0E1_A332               ; A300
    CMP #$D8                    ; A302
    BCS B0E1_A309               ; A304
    INC $0777                   ; A306
B0E1_A309:
    LDA $0778                   ; A309
    CMP #$C0                    ; A30C
    BCC B0E1_A318               ; A30E
    LDA #$00                    ; A310
    STA $07F5                   ; A312
    JMP B0E1_A332               ; A315
B0E1_A318:
    LDA $0778                   ; A318
    CLC                         ; A31B
    ADC $07F5                   ; A31C
    STA $0778                   ; A31F
    DEC $07F6                   ; A322
    LDA $07F6                   ; A325
    BNE B0E1_A332               ; A328
    INC $07F5                   ; A32A
    LDA #$10                    ; A32D
    STA $07F6                   ; A32F
B0E1_A332:
    RTS                         ; A332
CheckRockHitsPlayer:
; monkey Y - rock Y $0778 below $18: $07F5 = $FF and the monkey is hit (as CheckLadderFoxesCatchPlayer)
    LDA $0709                   ; A333
    SEC                         ; A336
    SBC $0778                   ; A337
    CMP #$18                    ; A33A
    BCS B0E1_A362               ; A33C
    LDA #$FF                    ; A33E
    STA $07F5                   ; A340
    LDA #$00                    ; A343
    STA $070D                   ; A345
    STA $07E3                   ; A348
    STA $07A7                   ; A34B
    LDA #$01                    ; A34E
    STA $070B                   ; A350
    LDA #$40                    ; A353
    STA $070C                   ; A355
    LDA #$02                    ; A358
    STA $070A                   ; A35A
    LDA #$1A                    ; A35D
    STA $05CD                   ; A35F
B0E1_A362:
    RTS                         ; A362
UpdatePlayerFall:
; after a hit ($070B): waits $070C frames, then the monkey drops 2 px a frame (X -1) to Y $CA, waits 32 frames, resets the foxes and the rope and takes a life ($0755)
    LDA $070B                   ; A363
    BNE B0E1_A36B               ; A366
    JMP B0E1_A477               ; A368
B0E1_A36B:
    LDA $070C                   ; A36B
    BEQ B0E1_A395               ; A36E
    DEC $070C                   ; A370
    LDA $070C                   ; A373
    CMP #$20                    ; A376
    BCS B0E1_A37F               ; A378
    LDA #$03                    ; A37A
    STA $070A                   ; A37C
B0E1_A37F:
    LDA #$00                    ; A37F
    STA Addr8000Bank            ; A381
    JSR MapRom8000              ; A383
    LDA $070A                   ; A386
    LDX $0708                   ; A389
    LDY $0709                   ; A38C
    JSR DrawSpriteAt            ; A38F
    JMP B0E1_A477               ; A392
B0E1_A395:
    LDA $0709                   ; A395
    CMP #$CA                    ; A398
    BCC B0E1_A3A4               ; A39A
    LDA #$05                    ; A39C
    STA $070A                   ; A39E
    JMP B0E1_A3CD               ; A3A1
B0E1_A3A4:
    LDA #$04                    ; A3A4
    STA $070A                   ; A3A6
    LDA #$00                    ; A3A9
    STA Addr8000Bank            ; A3AB
    JSR MapRom8000              ; A3AD
    LDA $070A                   ; A3B0
    LDX $0708                   ; A3B3
    LDY $0709                   ; A3B6
    JSR DrawSpriteAt            ; A3B9
    INC $0709                   ; A3BC
    INC $0709                   ; A3BF
    DEC $0708                   ; A3C2
    LDA #$20                    ; A3C5
    STA $0606                   ; A3C7
    JMP B0E1_A477               ; A3CA
B0E1_A3CD:
    LDA #$00                    ; A3CD
    STA Addr8000Bank            ; A3CF
    JSR MapRom8000              ; A3D1
    LDA $070A                   ; A3D4
    LDX $0708                   ; A3D7
    LDY $0709                   ; A3DA
    JSR DrawSpriteAt            ; A3DD
    DEC $0606                   ; A3E0
    LDA $0606                   ; A3E3
    BEQ B0E1_A3EB               ; A3E6
    JMP B0E1_A477               ; A3E8
B0E1_A3EB:
    JSR ResetFoxSlots           ; A3EB
    JSR RestoreRopeColumn       ; A3EE
    JSR ResetFoxStartY          ; A3F1
    STA $0708                   ; A3F4
    LDA #$D8                    ; A3F7
    STA $0708                   ; A3F9
    LDA #$40                    ; A3FC
    STA $0709                   ; A3FE
    LDA #$01                    ; A401
    STA $070A                   ; A403
    LDA #$01                    ; A406
    STA $070D                   ; A408
    LDA #$01                    ; A40B
    STA $07E3                   ; A40D
    DEC $0755                   ; A410
    LDA #$00                    ; A413
    STA $070B                   ; A415
    STA $0605                   ; A418
    STA $0780                   ; A41B
    LDA #$00                    ; A41E
    STA $07A8                   ; A420
    STA $07D2                   ; A423
    STA $0604                   ; A426
    STA $07B1                   ; A429
    STA $07B2                   ; A42C
    STA $07B3                   ; A42F
    STA $07B4                   ; A432
    STA $0610                   ; A435
    STA $0611                   ; A438
    STA $0612                   ; A43B
    STA $0613                   ; A43E
    LDA #$01                    ; A441
    STA $078B                   ; A443
    LDA #$FF                    ; A446
    STA $0707                   ; A448
    LDA #$A0                    ; A44B
    STA $07A9                   ; A44D
    LDA #$30                    ; A450
    STA $07D3                   ; A452
    LDA $0777                   ; A455
    CMP #$60                    ; A458
    BCC B0E1_A466               ; A45A
    LDA #$88                    ; A45C
    STA $0777                   ; A45E
    LDA #$1A                    ; A461
    STA $0778                   ; A463
B0E1_A466:
    LDA $0703                   ; A466
    CMP #$C0                    ; A469
    BNE B0E1_A477               ; A46B
    LDA #$01                    ; A46D
    STA $062D                   ; A46F
    LDA #$18                    ; A472
    STA $05CD                   ; A474
B0E1_A477:
    RTS                         ; A477
RestoreRopeColumn:
; QueueScreenBlock of a 1 x 15 tile column at screen offset $00FA from the stage screen
    LDA #$01                    ; A478
    STA $0719                   ; A47A
    LDA #$0F                    ; A47D
    STA $0718                   ; A47F
    LDA #$FA                    ; A482
    STA $0716                   ; A484
    STA $0714                   ; A487
    LDA #$00                    ; A48A
    STA $0717                   ; A48C
    STA $0715                   ; A48F
    JSR QueueScreenBlockVars    ; A492
    RTS                         ; A495
UpdateItem:
; monkey near the top (Y < $3C) with the item waiting ($078B) and $0705 set: takes it ($07A7 = 1); then DrawWaitingItem, DrawCarriedItem, MoveDroppedItem
    LDA $0709                   ; A496
    CMP #$3C                    ; A499
    BCS B0E1_A4B1               ; A49B
    LDA $078B                   ; A49D
    BEQ B0E1_A4B1               ; A4A0
    LDA $0705                   ; A4A2
    BEQ B0E1_A4B1               ; A4A5
    LDA #$00                    ; A4A7
    STA $078B                   ; A4A9
    LDA #$01                    ; A4AC
    STA $07A7                   ; A4AE
B0E1_A4B1:
    JSR DrawWaitingItem         ; A4B1
    JSR DrawCarriedItem         ; A4B4
    JSR MoveDroppedItem         ; A4B7
    RTS                         ; A4BA
DrawWaitingItem:
; once the timer $0707 runs out and while $078B: the item at X $D8, Y $28, sprite $2C, shown while $078A (counting down from $40) is $20 or more
    DEC $0707                   ; A4BB
    LDA $0707                   ; A4BE
    BNE B0E1_A4FB               ; A4C1
    INC $0707                   ; A4C3
    LDA $078B                   ; A4C6
    BEQ B0E1_A4FB               ; A4C9
    LDA #$D8                    ; A4CB
    STA $0788                   ; A4CD
    LDA #$28                    ; A4D0
    STA $0789                   ; A4D2
    DEC $078A                   ; A4D5
    LDA $078A                   ; A4D8
    CMP #$20                    ; A4DB
    BCS B0E1_A4E9               ; A4DD
    LDA $078A                   ; A4DF
    BNE B0E1_A4FB               ; A4E2
    LDA #$40                    ; A4E4
    STA $078A                   ; A4E6
B0E1_A4E9:
    LDA #$00                    ; A4E9
    STA Addr8000Bank            ; A4EB
    JSR MapRom8000              ; A4ED
    LDA #$2C                    ; A4F0
    LDX $0788                   ; A4F2
    LDY $0789                   ; A4F5
    JSR DrawSpriteAt            ; A4F8
B0E1_A4FB:
    RTS                         ; A4FB
DrawCarriedItem:
; while $07A7: sprite $2C at the monkey's X - 7, Y + 2
    LDA $07A7                   ; A4FC
    BEQ B0E1_A523               ; A4FF
    LDA $0709                   ; A501
    ADC #$02                    ; A504
    STA $0789                   ; A506
    LDA $0708                   ; A509
    SBC #$07                    ; A50C
    STA $0788                   ; A50E
    LDA #$00                    ; A511
    STA Addr8000Bank            ; A513
    JSR MapRom8000              ; A515
    LDA #$2C                    ; A518
    LDX $0788                   ; A51A
    LDY $0789                   ; A51D
    JSR DrawSpriteAt            ; A520
B0E1_A523:
    RTS                         ; A523
MoveDroppedItem:
; while $07A8: X - 2, Y + speed $07D2 (+1 every 3 frames), sprite $2C; at Y $CA ends: $078B = 1, $0707 = $FF, hit count $0604 = 0
    LDA $07A8                   ; A524
    BEQ B0E1_A586               ; A527
    LDA #$00                    ; A529
    STA $07A7                   ; A52B
    DEC $0788                   ; A52E
    DEC $0788                   ; A531
    LDA $0789                   ; A534
    CLC                         ; A537
    ADC $07D2                   ; A538
    STA $0789                   ; A53B
    DEC $07D3                   ; A53E
    LDA $07D3                   ; A541
    BNE B0E1_A54E               ; A544
    INC $07D2                   ; A546
    LDA #$03                    ; A549
    STA $07D3                   ; A54B
B0E1_A54E:
    LDA #$00                    ; A54E
    STA Addr8000Bank            ; A550
    JSR MapRom8000              ; A552
    LDA #$2C                    ; A555
    LDX $0788                   ; A557
    LDY $0789                   ; A55A
    JSR DrawSpriteAt            ; A55D
    LDA $0789                   ; A560
    CMP #$CA                    ; A563
    BCC B0E1_A586               ; A565
    LDA #$00                    ; A567
    STA $07A8                   ; A569
    STA $07D2                   ; A56C
    STA $0604                   ; A56F
    LDA #$01                    ; A572
    STA $078B                   ; A574
    LDA #$FF                    ; A577
    STA $0707                   ; A579
    LDA #$A0                    ; A57C
    STA $07A9                   ; A57E
    LDA #$30                    ; A581
    STA $07D3                   ; A583
B0E1_A586:
    RTS                         ; A586
UpdateRisingObject:
; object $074F/$0750 after the delay $0751: CheckShotsHitRisingObject, Y - 1 every 3 frames until below $20 (then Y $C0), sprite $0754 $32-$33 every 16 frames
    LDA $0751                   ; A587
    BEQ B0E1_A592               ; A58A
    DEC $0751                   ; A58C
    JMP B0E1_A5E3               ; A58F
B0E1_A592:
    JSR CheckShotsHitRisingObject; A592
    LDA $0750                   ; A595
    CMP #$20                    ; A598
    BCC B0E1_A5DE               ; A59A
    DEC $0753                   ; A59C
    LDA $0753                   ; A59F
    BNE B0E1_A5AC               ; A5A2
    LDA #$03                    ; A5A4
    STA $0753                   ; A5A6
    DEC $0750                   ; A5A9
B0E1_A5AC:
    DEC $0752                   ; A5AC
    LDA $0752                   ; A5AF
    BNE B0E1_A5C8               ; A5B2
    LDA #$10                    ; A5B4
    STA $0752                   ; A5B6
    INC $0754                   ; A5B9
    LDA $0754                   ; A5BC
    CMP #$34                    ; A5BF
    BCC B0E1_A5C8               ; A5C1
    LDA #$32                    ; A5C3
    STA $0754                   ; A5C5
B0E1_A5C8:
    LDA #$00                    ; A5C8
    STA Addr8000Bank            ; A5CA
    JSR MapRom8000              ; A5CC
    LDA $0754                   ; A5CF
    LDX $074F                   ; A5D2
    LDY $0750                   ; A5D5
    JSR DrawSpriteAt            ; A5D8
    JMP B0E1_A5E3               ; A5DB
B0E1_A5DE:
    LDA #$C0                    ; A5DE
    STA $0750                   ; A5E0
B0E1_A5E3:
    RTS                         ; A5E3
UpdateRisingObjectB:
; object $0781/$0782: Y - 1 every $07F4 frames until below $20 (then Y $C0), sprite $0786 $34-$35
    LDA $0782                   ; A5E4
    CMP #$20                    ; A5E7
    BCC B0E1_A62E               ; A5E9
    DEC $0785                   ; A5EB
    LDA $0785                   ; A5EE
    BNE B0E1_A5FC               ; A5F1
    LDA $07F4                   ; A5F3
    STA $0785                   ; A5F6
    DEC $0782                   ; A5F9
B0E1_A5FC:
    DEC $0784                   ; A5FC
    LDA $0784                   ; A5FF
    BNE B0E1_A618               ; A602
    LDA #$10                    ; A604
    STA $0784                   ; A606
    INC $0786                   ; A609
    LDA $0786                   ; A60C
    CMP #$36                    ; A60F
    BCC B0E1_A618               ; A611
    LDA #$34                    ; A613
    STA $0786                   ; A615
B0E1_A618:
    LDA #$00                    ; A618
    STA Addr8000Bank            ; A61A
    JSR MapRom8000              ; A61C
    LDA $0786                   ; A61F
    LDX $0781                   ; A622
    LDY $0782                   ; A625
    JSR DrawSpriteAt            ; A628
    JMP B0E1_A633               ; A62B
B0E1_A62E:
    LDA #$C0                    ; A62E
    STA $0782                   ; A630
B0E1_A633:
    RTS                         ; A633
UpdateRisingObjectC:
; object $07F7/$07F8 after the delay $07F9: as UpdateRisingObjectB, sprite $07FC $34-$35
    LDA $07F9                   ; A634
    BEQ B0E1_A63F               ; A637
    DEC $07F9                   ; A639
    JMP B0E1_A68E               ; A63C
B0E1_A63F:
    LDA $07F8                   ; A63F
    CMP #$20                    ; A642
    BCC B0E1_A689               ; A644
    DEC $07FB                   ; A646
    LDA $07FB                   ; A649
    BNE B0E1_A657               ; A64C
    LDA $07F4                   ; A64E
    STA $07FB                   ; A651
    DEC $07F8                   ; A654
B0E1_A657:
    DEC $07FA                   ; A657
    LDA $07FA                   ; A65A
    BNE B0E1_A673               ; A65D
    LDA #$10                    ; A65F
    STA $07FA                   ; A661
    INC $07FC                   ; A664
    LDA $07FC                   ; A667
    CMP #$36                    ; A66A
    BNE B0E1_A673               ; A66C
    LDA #$34                    ; A66E
    STA $07FC                   ; A670
B0E1_A673:
    LDA #$00                    ; A673
    STA Addr8000Bank            ; A675
    JSR MapRom8000              ; A677
    LDA $07FC                   ; A67A
    LDX $07F7                   ; A67D
    LDY $07F8                   ; A680
    JSR DrawSpriteAt            ; A683
    JMP B0E1_A68E               ; A686
B0E1_A689:
    LDA #$C0                    ; A689
    STA $07F8                   ; A68B
B0E1_A68E:
    RTS                         ; A68E
UpdateComboPoints:
; the 4 points displays: while $076A,X counts down, AddComboPoints and sprite $0766,X at $076E/$0772; else sprite $2D
    LDX #$00                    ; A68F
B0E1_A691:
    LDA $076A,X                 ; A691
    BEQ B0E1_A6C2               ; A694
    DEC $076A,X                 ; A696
    JSR AddComboPoints          ; A699
    LDA $076E,X                 ; A69C
    STA $B6                     ; A69F
    LDA $0772,X                 ; A6A1
    STA $B7                     ; A6A4
    TXA                         ; A6A6
    STA $07A5                   ; A6A7
    LDA #$00                    ; A6AA
    STA Addr8000Bank            ; A6AC
    JSR MapRom8000              ; A6AE
    LDA $0766,X                 ; A6B1
    LDX $B6                     ; A6B4
    LDY $B7                     ; A6B6
    JSR DrawSpriteAt            ; A6B8
    LDA $07A5                   ; A6BB
    TAX                         ; A6BE
    JMP B0E1_A6C7               ; A6BF
B0E1_A6C2:
    LDA #$2D                    ; A6C2
    STA $0766,X                 ; A6C4
B0E1_A6C7:
    INX                         ; A6C7
    TXA                         ; A6C8
    CMP #$04                    ; A6C9
    BNE B0E1_A691               ; A6CB
    RTS                         ; A6CD
AddComboPoints:
; on the first frame of a points display ($076A,X = $4A): score digit $07D7 + 1, 2, 4 or 8 for sprite $2D, $2E, $2F or $48
    LDA $076A,X                 ; A6CE
    CMP #$4A                    ; A6D1
    BNE B0E1_A715               ; A6D3
    LDA $0766,X                 ; A6D5
    CMP #$2D                    ; A6D8
    BNE B0E1_A6E2               ; A6DA
    INC $07D7                   ; A6DC
    JMP B0E1_A715               ; A6DF
B0E1_A6E2:
    LDA $0766,X                 ; A6E2
    CMP #$2E                    ; A6E5
    BNE B0E1_A6F2               ; A6E7
    INC $07D7                   ; A6E9
    INC $07D7                   ; A6EC
    JMP B0E1_A715               ; A6EF
B0E1_A6F2:
    LDA $0766,X                 ; A6F2
    CMP #$2F                    ; A6F5
    BNE B0E1_A705               ; A6F7
    LDA $07D7                   ; A6F9
    CLC                         ; A6FC
    ADC #$04                    ; A6FD
    STA $07D7                   ; A6FF
    JMP B0E1_A715               ; A702
B0E1_A705:
    LDA $0766,X                 ; A705
    CMP #$48                    ; A708
    BNE B0E1_A715               ; A70A
    LDA $07D7                   ; A70C
    CLC                         ; A70F
    ADC #$08                    ; A710
    STA $07D7                   ; A712
B0E1_A715:
    RTS                         ; A715
UpdateFoxesBottomBranch:
; bottom-branch levels: for each active fox slot ($072E,X): WalkFoxOnBottomBranch, AscendFox, WalkFoxToRock, PushRock, WalkFoxBack, the shot and item hit tests; then UpdateHitFoxBottomBranch
    LDX #$00                    ; A716
B0E1_A718:
    LDA $072E,X                 ; A718
    BEQ B0E1_A738               ; A71B
    JSR WalkFoxOnBottomBranch   ; A71D
    JSR AscendFox               ; A720
    JSR WalkFoxToRock           ; A723
    JSR PushRock                ; A726
    JSR WalkFoxBack             ; A729
    JSR CheckShot1HitsFox       ; A72C
    JSR CheckShot2HitsFox       ; A72F
    JSR CheckDroppedItemHitsFox ; A732
    JSR CheckShotsTouchFox      ; A735
B0E1_A738:
    JSR UpdateHitFoxBottomBranch; A738
    INX                         ; A73B
    TXA                         ; A73C
    CMP #$04                    ; A73D
    BNE B0E1_A718               ; A73F
    RTS                         ; A741
WalkFoxOnBottomBranch:
; bottom-branch levels: walking fox ($0732,X): X + 1 every 2 frames (one fox leaves X $10 at a time, $07DD/$07DE), sprite $14-$15; at X $AE45,X it starts going up ($0736,X); variant of WalkFox
    LDA $0732,X                 ; A742
    BNE B0E1_A74A               ; A745
    JMP WalkFoxExit             ; A747
B0E1_A74A:
    LDA $071A,X                 ; A74A
    CMP B0E1_AE45,X             ; A74D
    BCC B0E1_A75C               ; A750
    LDA #$01                    ; A752
    STA $0736,X                 ; A754
    LDA #$00                    ; A757
    STA $0732,X                 ; A759
B0E1_A75C:
    LDA $071A,X                 ; A75C
    CMP #$10                    ; A75F
    BNE B0E1_A78F               ; A761
    LDA $07DE                   ; A763
    CMP #$05                    ; A766
    BEQ B0E1_A788               ; A768
    TXA                         ; A76A
    CMP $07DE                   ; A76B
    BNE B0E1_A7DE               ; A76E
    DEC $07DD                   ; A770
    LDA $07DD                   ; A773
    BNE B0E1_A7DE               ; A776
    LDA #$60                    ; A778
    STA $07DD                   ; A77A
    LDA #$05                    ; A77D
    STA $07DE                   ; A77F
    INC $071A,X                 ; A782
    JMP B0E1_A78F               ; A785
B0E1_A788:
    TXA                         ; A788
    STA $07DE                   ; A789
    JMP WalkFoxExit             ; A78C
B0E1_A78F:
    DEC $072A,X                 ; A78F
    LDA $072A,X                 ; A792
    BNE B0E1_A79F               ; A795
    LDA #$02                    ; A797
    STA $072A,X                 ; A799
    INC $071A,X                 ; A79C
B0E1_A79F:
    DEC $0726,X                 ; A79F
    LDA $0726,X                 ; A7A2
    BNE B0E1_A7BB               ; A7A5
    LDA #$08                    ; A7A7
    STA $0726,X                 ; A7A9
    INC $0722,X                 ; A7AC
    LDA $0722,X                 ; A7AF
    CMP #$16                    ; A7B2
    BCC B0E1_A7BB               ; A7B4
    LDA #$14                    ; A7B6
    STA $0722,X                 ; A7B8
B0E1_A7BB:
    LDA $071A,X                 ; A7BB
    STA $BA                     ; A7BE
    LDA $071E,X                 ; A7C0
    STA $BB                     ; A7C3
    TXA                         ; A7C5
    STA $07A5                   ; A7C6
    LDA #$00                    ; A7C9
    STA Addr8000Bank            ; A7CB
    JSR MapRom8000              ; A7CD
    LDA $0722,X                 ; A7D0
    LDX $BA                     ; A7D3
    LDY $BB                     ; A7D5
    JSR DrawSpriteAt            ; A7D7
    LDA $07A5                   ; A7DA
    TAX                         ; A7DD
B0E1_A7DE:
    RTS                         ; A7DE
AscendFox:
; fox going up ($0736,X): Y - 1 every 2 frames, sprites $0C-$0E, SetFoxThrowFrame; at $AE51,X starts a throw (unless $07F0, sound $14); above Y $1A it is on the top branch ($0607,X)
    LDA $0736,X                 ; A7DF
    BNE B0E1_A7E7               ; A7E2
    JMP B0E1_A86D               ; A7E4
B0E1_A7E7:
    LDA $071E,X                 ; A7E7
    CMP #$1A                    ; A7EA
    BCS B0E1_A7F8               ; A7EC
    LDA #$01                    ; A7EE
    STA $0607,X                 ; A7F0
    LDA #$00                    ; A7F3
    STA $0736,X                 ; A7F5
B0E1_A7F8:
    DEC $072A,X                 ; A7F8
    LDA $072A,X                 ; A7FB
    BNE B0E1_A82B               ; A7FE
    LDA #$02                    ; A800
    STA $072A,X                 ; A802
    DEC $071E,X                 ; A805
    LDA $07F0                   ; A808
    BNE B0E1_A82B               ; A80B
    LDA $071E,X                 ; A80D
    CMP B0E1_AE51,X             ; A810
    BNE B0E1_A82B               ; A813
    LDA #$01                    ; A815
    STA $07B1,X                 ; A817
    LDA $071A,X                 ; A81A
    STA $07B5,X                 ; A81D
    LDA $071E,X                 ; A820
    STA $07B9,X                 ; A823
    LDA #$14                    ; A826
    STA $05CD                   ; A828
B0E1_A82B:
    DEC $0726,X                 ; A82B
    LDA $0726,X                 ; A82E
    BNE B0E1_A847               ; A831
    LDA #$08                    ; A833
    STA $0726,X                 ; A835
    INC $0722,X                 ; A838
    LDA $0722,X                 ; A83B
    CMP #$0F                    ; A83E
    BCC B0E1_A847               ; A840
    LDA #$0C                    ; A842
    STA $0722,X                 ; A844
B0E1_A847:
    JSR SetFoxThrowFrame        ; A847
    LDA $071A,X                 ; A84A
    STA $BA                     ; A84D
    LDA $071E,X                 ; A84F
    STA $BB                     ; A852
    TXA                         ; A854
    STA $07A5                   ; A855
    LDA #$00                    ; A858
    STA Addr8000Bank            ; A85A
    JSR MapRom8000              ; A85C
    LDA $0722,X                 ; A85F
    LDX $BA                     ; A862
    LDY $BB                     ; A864
    JSR DrawSpriteAt            ; A866
    LDA $07A5                   ; A869
    TAX                         ; A86C
B0E1_A86D:
    LDA $073A,X                 ; A86D
    BEQ B0E1_A882               ; A870
    LDA $0722,X                 ; A872
    CMP #$28                    ; A875
    BEQ B0E1_A882               ; A877
    CMP #$29                    ; A879
    BEQ B0E1_A882               ; A87B
    LDA #$28                    ; A87D
    STA $0722,X                 ; A87F
B0E1_A882:
    RTS                         ; A882
WalkFoxToRock:
; fox on the top branch ($0607,X): SetRockPushX, walks right to $0601 (sprites $14/$15) or left (sprites $28/$29); at $0601 starts pushing ($0780 + 1, $07EC,X = $60), at X $B0 walks back ($073A,X); with $07F0 it walks back at once
    LDA $0607,X                 ; A883
    BNE B0E1_A88B               ; A886
    JMP B0E1_A95C               ; A888
B0E1_A88B:
    LDA $07F0                   ; A88B
    BEQ B0E1_A89D               ; A88E
    LDA #$00                    ; A890
    STA $0607,X                 ; A892
    LDA #$01                    ; A895
    STA $073A,X                 ; A897
    JMP B0E1_A95C               ; A89A
B0E1_A89D:
    JSR SetRockPushX            ; A89D
    LDA $071A,X                 ; A8A0
    CMP $0601                   ; A8A3
    BCC B0E1_A8AB               ; A8A6
    JMP B0E1_A8DF               ; A8A8
B0E1_A8AB:
    DEC $072A,X                 ; A8AB
    LDA $072A,X                 ; A8AE
    BNE B0E1_A8BB               ; A8B1
    LDA #$02                    ; A8B3
    STA $072A,X                 ; A8B5
    INC $071A,X                 ; A8B8
B0E1_A8BB:
    DEC $0726,X                 ; A8BB
    LDA $0726,X                 ; A8BE
    BNE B0E1_A910               ; A8C1
    LDA #$08                    ; A8C3
    STA $0726,X                 ; A8C5
    LDA $0722,X                 ; A8C8
    CMP #$14                    ; A8CB
    BEQ B0E1_A8D7               ; A8CD
    LDA #$14                    ; A8CF
    STA $0722,X                 ; A8D1
    JMP B0E1_A910               ; A8D4
B0E1_A8D7:
    LDA #$15                    ; A8D7
    STA $0722,X                 ; A8D9
    JMP B0E1_A910               ; A8DC
B0E1_A8DF:
    DEC $072A,X                 ; A8DF
    LDA $072A,X                 ; A8E2
    BNE B0E1_A8EF               ; A8E5
    LDA #$02                    ; A8E7
    STA $072A,X                 ; A8E9
    DEC $071A,X                 ; A8EC
B0E1_A8EF:
    DEC $0726,X                 ; A8EF
    LDA $0726,X                 ; A8F2
    BNE B0E1_A910               ; A8F5
    LDA #$08                    ; A8F7
    STA $0726,X                 ; A8F9
    LDA $0722,X                 ; A8FC
    CMP #$28                    ; A8FF
    BEQ B0E1_A90B               ; A901
    LDA #$28                    ; A903
    STA $0722,X                 ; A905
    JMP B0E1_A910               ; A908
B0E1_A90B:
    LDA #$29                    ; A90B
    STA $0722,X                 ; A90D
B0E1_A910:
    LDA $071A,X                 ; A910
    STA $BA                     ; A913
    LDA $071E,X                 ; A915
    STA $BB                     ; A918
    TXA                         ; A91A
    STA $07A5                   ; A91B
    LDA #$00                    ; A91E
    STA Addr8000Bank            ; A920
    JSR MapRom8000              ; A922
    LDA $0722,X                 ; A925
    LDX $BA                     ; A928
    LDY $BB                     ; A92A
    JSR DrawSpriteAt            ; A92C
    LDA $07A5                   ; A92F
    TAX                         ; A932
    LDA $071A,X                 ; A933
    CMP #$B0                    ; A936
    BNE B0E1_A947               ; A938
    LDA #$00                    ; A93A
    STA $0607,X                 ; A93C
    LDA #$01                    ; A93F
    STA $073A,X                 ; A941
    JMP B0E1_A95C               ; A944
B0E1_A947:
    LDA $071A,X                 ; A947
    CMP $0601                   ; A94A
    BNE B0E1_A95C               ; A94D
    INC $0780                   ; A94F
    LDA #$00                    ; A952
    STA $0607,X                 ; A954
    LDA #$60                    ; A957
    STA $07EC,X                 ; A959
B0E1_A95C:
    RTS                         ; A95C
PushRock:
; while $07EC,X counts down: sprites $26/$27 at the fox; at the end $0780 - 1, rock X $0777 + 8, ShiftPushingFoxes, rock frame $0776 + 1 ($1E-$21), the fox walks back ($073A,X)
    LDA $07EC,X                 ; A95D
    BNE B0E1_A965               ; A960
    JMP B0E1_A9D4               ; A962
B0E1_A965:
    DEC $0726,X                 ; A965
    LDA $0726,X                 ; A968
    BNE B0E1_A986               ; A96B
    LDA #$08                    ; A96D
    STA $0726,X                 ; A96F
    LDA $0722,X                 ; A972
    CMP #$26                    ; A975
    BNE B0E1_A981               ; A977
    LDA #$27                    ; A979
    STA $0722,X                 ; A97B
    JMP B0E1_A986               ; A97E
B0E1_A981:
    LDA #$26                    ; A981
    STA $0722,X                 ; A983
B0E1_A986:
    LDA $071A,X                 ; A986
    STA $BA                     ; A989
    LDA $071E,X                 ; A98B
    STA $BB                     ; A98E
    TXA                         ; A990
    STA $07A5                   ; A991
    LDA #$00                    ; A994
    STA Addr8000Bank            ; A996
    LDY $BB                     ; A998
    JSR MapRom8000              ; A99A
    LDA $0722,X                 ; A99D
    LDX $BA                     ; A9A0
    JSR DrawSpriteAt            ; A9A2
    LDA $07A5                   ; A9A5
    TAX                         ; A9A8
    DEC $07EC,X                 ; A9A9
    LDA $07EC,X                 ; A9AC
    BNE B0E1_A9D4               ; A9AF
    DEC $0780                   ; A9B1
    LDA #$01                    ; A9B4
    STA $073A,X                 ; A9B6
    LDA $0777                   ; A9B9
    CLC                         ; A9BC
    ADC #$08                    ; A9BD
    STA $0777                   ; A9BF
    JSR ShiftPushingFoxes       ; A9C2
    INC $0776                   ; A9C5
    LDA $0776                   ; A9C8
    CMP #$22                    ; A9CB
    BNE B0E1_A9D4               ; A9CD
    LDA #$1E                    ; A9CF
    STA $0776                   ; A9D1
B0E1_A9D4:
    RTS                         ; A9D4
WalkFoxBack:
; fox in state $073A,X: X - 1 every 2 frames, sprites $28-$29; below X $10 it restarts at X $10, Y $C2 as a walking fox ($0732,X)
    LDA $073A,X                 ; A9D5
    BNE B0E1_A9DD               ; A9D8
    JMP B0E1_AA4F               ; A9DA
B0E1_A9DD:
    LDA $071A,X                 ; A9DD
    CMP #$10                    ; A9E0
    BCS B0E1_AA00               ; A9E2
    LDA #$10                    ; A9E4
    STA $071A,X                 ; A9E6
    LDA #$C2                    ; A9E9
    STA $071E,X                 ; A9EB
    LDA #$14                    ; A9EE
    STA $0722,X                 ; A9F0
    LDA #$00                    ; A9F3
    STA $073A,X                 ; A9F5
    LDA #$01                    ; A9F8
    STA $0732,X                 ; A9FA
    JMP B0E1_AA4F               ; A9FD
B0E1_AA00:
    DEC $072A,X                 ; AA00
    LDA $072A,X                 ; AA03
    BNE B0E1_AA10               ; AA06
    LDA #$02                    ; AA08
    STA $072A,X                 ; AA0A
    DEC $071A,X                 ; AA0D
B0E1_AA10:
    DEC $0726,X                 ; AA10
    LDA $0726,X                 ; AA13
    BNE B0E1_AA2C               ; AA16
    LDA #$08                    ; AA18
    STA $0726,X                 ; AA1A
    INC $0722,X                 ; AA1D
    LDA $0722,X                 ; AA20
    CMP #$2A                    ; AA23
    BCC B0E1_AA2C               ; AA25
    LDA #$28                    ; AA27
    STA $0722,X                 ; AA29
B0E1_AA2C:
    LDA $071A,X                 ; AA2C
    STA $BA                     ; AA2F
    LDA $071E,X                 ; AA31
    STA $BB                     ; AA34
    TXA                         ; AA36
    STA $07A5                   ; AA37
    LDA #$00                    ; AA3A
    STA Addr8000Bank            ; AA3C
    JSR MapRom8000              ; AA3E
    LDA $0722,X                 ; AA41
    LDX $BA                     ; AA44
    LDY $BB                     ; AA46
    JSR DrawSpriteAt            ; AA48
    LDA $07A5                   ; AA4B
    TAX                         ; AA4E
B0E1_AA4F:
    RTS                         ; AA4F
UpdateHitFoxBottomBranch:
; as UpdateHitFox for the bottom-branch levels: waits $073E,X (sprite $12), then falls 1 px a frame (sprite $13) to Y $C4; foxes left $07AA - 1, sound $18, the slot restarts at X $10, Y $C2
    LDA $0742,X                 ; AA50
    BNE B0E1_AA58               ; AA53
    JMP UpdateHitFoxExit        ; AA55
B0E1_AA58:
    LDA $073E,X                 ; AA58
    BEQ B0E1_AA92               ; AA5B
    DEC $073E,X                 ; AA5D
    LDA $073E,X                 ; AA60
    CMP #$10                    ; AA63
    BCS B0E1_AA6C               ; AA65
    LDA #$12                    ; AA67
    STA $0722,X                 ; AA69
B0E1_AA6C:
    LDA $071A,X                 ; AA6C
    STA $BA                     ; AA6F
    LDA $071E,X                 ; AA71
    STA $BB                     ; AA74
    TXA                         ; AA76
    STA $07A5                   ; AA77
    LDA #$00                    ; AA7A
    STA Addr8000Bank            ; AA7C
    JSR MapRom8000              ; AA7E
    LDA $0722,X                 ; AA81
    LDX $BA                     ; AA84
    LDY $BB                     ; AA86
    JSR DrawSpriteAt            ; AA88
    LDA $07A5                   ; AA8B
    TAX                         ; AA8E
    JMP B0E1_AAE5               ; AA8F
B0E1_AA92:
    LDA #$13                    ; AA92
    STA $0722,X                 ; AA94
    LDA $071A,X                 ; AA97
    STA $BA                     ; AA9A
    LDA $071E,X                 ; AA9C
    STA $BB                     ; AA9F
    TXA                         ; AAA1
    STA $07A5                   ; AAA2
    LDA #$00                    ; AAA5
    STA Addr8000Bank            ; AAA7
    JSR MapRom8000              ; AAA9
    LDA $0722,X                 ; AAAC
    LDX $BA                     ; AAAF
    LDY $BB                     ; AAB1
    JSR DrawSpriteAt            ; AAB3
    LDA $07A5                   ; AAB6
    TAX                         ; AAB9
    INC $071E,X                 ; AABA
    LDA $071E,X                 ; AABD
    CMP #$C4                    ; AAC0
    BCC B0E1_AAE5               ; AAC2
    LDA #$18                    ; AAC4
    STA $05CD                   ; AAC6
    DEC $07AA                   ; AAC9
    LDA #$10                    ; AACC
    STA $071A,X                 ; AACE
    LDA #$C2                    ; AAD1
    STA $071E,X                 ; AAD3
    LDA #$14                    ; AAD6
    STA $0722,X                 ; AAD8
    LDA #$01                    ; AADB
    STA $072E,X                 ; AADD
    LDA #$00                    ; AAE0
    STA $0742,X                 ; AAE2
B0E1_AAE5:
    RTS                         ; AAE5
SetRockPushX:
; push position $0601 = rock X $0777 minus $0D, $1A, $27 or $34 for 0, 1, 2 or 3+ foxes already pushing ($0780)
    LDA $0780                   ; AAE6
    BEQ B0E1_AB17               ; AAE9
    CMP #$01                    ; AAEB
    BEQ B0E1_AB0B               ; AAED
    CMP #$02                    ; AAEF
    BEQ B0E1_AAFF               ; AAF1
    LDA $0777                   ; AAF3
    SEC                         ; AAF6
    SBC #$34                    ; AAF7
    STA $0601                   ; AAF9
    JMP B0E1_AB20               ; AAFC
B0E1_AAFF:
    LDA $0777                   ; AAFF
    SEC                         ; AB02
    SBC #$27                    ; AB03
    STA $0601                   ; AB05
    JMP B0E1_AB20               ; AB08
B0E1_AB0B:
    LDA $0777                   ; AB0B
    SEC                         ; AB0E
    SBC #$1A                    ; AB0F
    STA $0601                   ; AB11
    JMP B0E1_AB20               ; AB14
B0E1_AB17:
    LDA $0777                   ; AB17
    SEC                         ; AB1A
    SBC #$0D                    ; AB1B
    STA $0601                   ; AB1D
B0E1_AB20:
    RTS                         ; AB20
ShiftPushingFoxes:
; each fox slot whose push timer $07EC-$07EF is running: its X $071A-$071D + $15
    LDA $07EC                   ; AB21
    BEQ B0E1_AB2F               ; AB24
    LDA $071A                   ; AB26
    CLC                         ; AB29
    ADC #$15                    ; AB2A
    STA $071A                   ; AB2C
B0E1_AB2F:
    LDA $07ED                   ; AB2F
    BEQ B0E1_AB3D               ; AB32
    LDA $071B                   ; AB34
    CLC                         ; AB37
    ADC #$15                    ; AB38
    STA $071B                   ; AB3A
B0E1_AB3D:
    LDA $07EE                   ; AB3D
    BEQ B0E1_AB4B               ; AB40
    LDA $071C                   ; AB42
    CLC                         ; AB45
    ADC #$15                    ; AB46
    STA $071C                   ; AB48
B0E1_AB4B:
    LDA $07EF                   ; AB4B
    BEQ B0E1_AB59               ; AB4E
    LDA $071D                   ; AB50
    CLC                         ; AB53
    ADC #$15                    ; AB54
    STA $071D                   ; AB56
B0E1_AB59:
    RTS                         ; AB59
UpdateTopBranchWalker:
; walker $078C/$078D: right one px every 2 frames (sprites $51-$52, SpawnFallingApple) to X $AE45/$AE79[$0793], then left (sprites $3A-$3B) to X $10, and again
    LDA $0792                   ; AB5A
    BEQ B0E1_ABD4               ; AB5D
    JSR SpawnFallingApple       ; AB5F
    LDA $0793                   ; AB62
    AND #$03                    ; AB65
    TAX                         ; AB67
    LDA $0630                   ; AB68
    BEQ B0E1_AB78               ; AB6B
    LDA $078C                   ; AB6D
    CMP B0E1_AE79,X             ; AB70
    BCC B0E1_AB95               ; AB73
    JMP B0E1_AB80               ; AB75
B0E1_AB78:
    LDA $078C                   ; AB78
    CMP B0E1_AE45,X             ; AB7B
    BCC B0E1_AB95               ; AB7E
B0E1_AB80:
    INC $0793                   ; AB80
    LDA #$01                    ; AB83
    STA $0791                   ; AB85
    LDA #$00                    ; AB88
    STA $0792                   ; AB8A
    LDA #$3A                    ; AB8D
    STA $078E                   ; AB8F
    JMP B0E1_AC31               ; AB92
B0E1_AB95:
    DEC $078F                   ; AB95
    LDA $078F                   ; AB98
    BNE B0E1_ABA5               ; AB9B
    LDA #$02                    ; AB9D
    STA $078F                   ; AB9F
    INC $078C                   ; ABA2
B0E1_ABA5:
    DEC $0790                   ; ABA5
    LDA $0790                   ; ABA8
    BNE B0E1_ABC1               ; ABAB
    LDA #$08                    ; ABAD
    STA $0790                   ; ABAF
    INC $078E                   ; ABB2
    LDA $078E                   ; ABB5
    CMP #$53                    ; ABB8
    BCC B0E1_ABC1               ; ABBA
    LDA #$51                    ; ABBC
    STA $078E                   ; ABBE
B0E1_ABC1:
    LDA #$00                    ; ABC1
    STA Addr8000Bank            ; ABC3
    JSR MapRom8000              ; ABC5
    LDA $078E                   ; ABC8
    LDX $078C                   ; ABCB
    LDY $078D                   ; ABCE
    JSR DrawSpriteAt            ; ABD1
B0E1_ABD4:
    LDA $0791                   ; ABD4
    BEQ B0E1_AC31               ; ABD7
    LDA $078C                   ; ABD9
    CMP #$10                    ; ABDC
    BCS B0E1_ABF2               ; ABDE
    LDA #$00                    ; ABE0
    STA $0791                   ; ABE2
    LDA #$01                    ; ABE5
    STA $0792                   ; ABE7
    LDA #$51                    ; ABEA
    STA $078E                   ; ABEC
    JMP B0E1_AC31               ; ABEF
B0E1_ABF2:
    DEC $078F                   ; ABF2
    LDA $078F                   ; ABF5
    BNE B0E1_AC02               ; ABF8
    LDA #$02                    ; ABFA
    STA $078F                   ; ABFC
    DEC $078C                   ; ABFF
B0E1_AC02:
    DEC $0790                   ; AC02
    LDA $0790                   ; AC05
    BNE B0E1_AC1E               ; AC08
    LDA #$08                    ; AC0A
    STA $0790                   ; AC0C
    INC $078E                   ; AC0F
    LDA $078E                   ; AC12
    CMP #$3C                    ; AC15
    BCC B0E1_AC1E               ; AC17
    LDA #$3A                    ; AC19
    STA $078E                   ; AC1B
B0E1_AC1E:
    LDA #$00                    ; AC1E
    STA Addr8000Bank            ; AC20
    JSR MapRom8000              ; AC22
    LDA $078E                   ; AC25
    LDX $078C                   ; AC28
    LDY $078D                   ; AC2B
    JSR DrawSpriteAt            ; AC2E
B0E1_AC31:
    RTS                         ; AC31
SpawnFallingApple:
; when the top-branch walker $078C is at X $48, $65, $82 or $9F: X + 1 and a falling object in slot $07A4 (0-3): $0795 = 1, position $079A/$079F from $078C/$078D
    LDA $078C                   ; AC32
    CMP #$48                    ; AC35
    BEQ B0E1_AC48               ; AC37
    CMP #$65                    ; AC39
    BEQ B0E1_AC48               ; AC3B
    CMP #$82                    ; AC3D
    BEQ B0E1_AC48               ; AC3F
    CMP #$9F                    ; AC41
    BEQ B0E1_AC48               ; AC43
    JMP B0E1_AC6F               ; AC45
B0E1_AC48:
    INC $078C                   ; AC48
    LDA $07A4                   ; AC4B
    TAX                         ; AC4E
    LDA #$01                    ; AC4F
    STA $0795,X                 ; AC51
    LDA $078C                   ; AC54
    STA $079A,X                 ; AC57
    LDA $078D                   ; AC5A
    STA $079F,X                 ; AC5D
    INC $07A4                   ; AC60
    LDA $07A4                   ; AC63
    CMP #$04                    ; AC66
    BNE B0E1_AC6F               ; AC68
    LDA #$00                    ; AC6A
    STA $07A4                   ; AC6C
B0E1_AC6F:
    RTS                         ; AC6F
UpdateFallingApples:
; the 4 slots $0795: sprite $1B at $079A/$079F, Y + 1 every 3 frames ($07C6) until $C4
    LDX #$00                    ; AC70
B0E1_AC72:
    LDA $0795,X                 ; AC72
    BEQ B0E1_ACB2               ; AC75
    LDA $079A,X                 ; AC77
    STA $BA                     ; AC7A
    LDA $079F,X                 ; AC7C
    STA $BB                     ; AC7F
    TXA                         ; AC81
    STA $07A5                   ; AC82
    LDA #$00                    ; AC85
    STA Addr8000Bank            ; AC87
    JSR MapRom8000              ; AC89
    LDA #$1B                    ; AC8C
    LDX $BA                     ; AC8E
    LDY $BB                     ; AC90
    JSR DrawSpriteAt            ; AC92
    LDA $07A5                   ; AC95
    TAX                         ; AC98
    DEC $07C6,X                 ; AC99
    BNE B0E1_ACA6               ; AC9C
    LDA #$03                    ; AC9E
    STA $07C6,X                 ; ACA0
    INC $079F,X                 ; ACA3
B0E1_ACA6:
    LDA $079F,X                 ; ACA6
    CMP #$C4                    ; ACA9
    BCC B0E1_ACB2               ; ACAB
    LDA #$00                    ; ACAD
    STA $0795,X                 ; ACAF
B0E1_ACB2:
    INX                         ; ACB2
    TXA                         ; ACB3
    CMP #$04                    ; ACB4
    BNE B0E1_AC72               ; ACB6
    RTS                         ; ACB8
CheckShotsHitApples:
; each apple within 5 px of shot 1 ($0746/$0747) or shot 2 ($0748/$0749): points display $076A,X = $50 at the apple, $060F - 1, apple and shot removed
    LDX #$00                    ; ACB9
B0E1_ACBB:
    LDA $079A,X                 ; ACBB
    STA $BA                     ; ACBE
    LDA $0746                   ; ACC0
    STA $BB                     ; ACC3
    JSR AbsDiffBA               ; ACC5
    LDA $07A6                   ; ACC8
    CMP #$05                    ; ACCB
    BCS B0E1_AD0A               ; ACCD
    LDA $079F,X                 ; ACCF
    STA $BA                     ; ACD2
    LDA $0747                   ; ACD4
    STA $BB                     ; ACD7
    JSR AbsDiffBA               ; ACD9
    LDA $07A6                   ; ACDC
    CMP #$05                    ; ACDF
    BCS B0E1_AD0A               ; ACE1
    LDA #$50                    ; ACE3
    STA $076A,X                 ; ACE5
    LDA $079A,X                 ; ACE8
    STA $076E,X                 ; ACEB
    LDA $079F,X                 ; ACEE
    SBC #$08                    ; ACF1
    STA $0772,X                 ; ACF3
    DEC $060F                   ; ACF6
    LDA #$00                    ; ACF9
    STA $0795,X                 ; ACFB
    STA $079A,X                 ; ACFE
    STA $079F,X                 ; AD01
    STA $074A                   ; AD04
    JMP B0E1_AD56               ; AD07
B0E1_AD0A:
    LDA $079A,X                 ; AD0A
    STA $BA                     ; AD0D
    LDA $0748                   ; AD0F
    STA $BB                     ; AD12
    JSR AbsDiffBA               ; AD14
    LDA $07A6                   ; AD17
    CMP #$05                    ; AD1A
    BCS B0E1_AD56               ; AD1C
    LDA $079F,X                 ; AD1E
    STA $BA                     ; AD21
    LDA $0749                   ; AD23
    STA $BB                     ; AD26
    JSR AbsDiffBA               ; AD28
    LDA $07A6                   ; AD2B
    CMP #$05                    ; AD2E
    BCS B0E1_AD56               ; AD30
    LDA #$50                    ; AD32
    STA $076A,X                 ; AD34
    LDA $079A,X                 ; AD37
    STA $076E,X                 ; AD3A
    LDA $079F,X                 ; AD3D
    SBC #$08                    ; AD40
    STA $0772,X                 ; AD42
    DEC $060F                   ; AD45
    LDA #$00                    ; AD48
    STA $0795,X                 ; AD4A
    STA $079A,X                 ; AD4D
    STA $079F,X                 ; AD50
    STA $074B                   ; AD53
B0E1_AD56:
    INX                         ; AD56
    TXA                         ; AD57
    CMP #$04                    ; AD58
    BEQ B0E1_AD5F               ; AD5A
    JMP B0E1_ACBB               ; AD5C
B0E1_AD5F:
    RTS                         ; AD5F
ShowGameOverScreen:
; LoadPlayfield; with no lives ($0755 = 0) sprites $54/$55 at ($60/$88,$70) and the status until A is pressed (JMP $D772); with lives left ScreenOff and RTS
    JSR LoadPlayfield           ; AD60
B0E1_AD63:
    JSR DrawPlayerNumber        ; AD63
    JSR DrawScore               ; AD66
    JSR DrawLives               ; AD69
    LDA $0755                   ; AD6C
    BNE B0E1_ADA6               ; AD6F
    JSR JmpClrACTFun            ; AD71
    LDA #$00                    ; AD74
    STA Addr8000Bank            ; AD76
    JSR MapRom8000              ; AD78
    LDA #$54                    ; AD7B
    LDX #$60                    ; AD7D
    LDY #$70                    ; AD7F
    JSR DrawSpriteAt            ; AD81
    LDA #$00                    ; AD84
    STA Addr8000Bank            ; AD86
    JSR MapRom8000              ; AD88
    LDA #$55                    ; AD8B
    LDX #$88                    ; AD8D
    LDY #$70                    ; AD8F
    JSR DrawSpriteAt            ; AD91
    JSR JmpReadPadsTwice        ; AD94
    LDA PadPressed              ; AD97
    AND #$80                    ; AD99
    BEQ B0E1_ADA0               ; AD9B
    JMP PauseGameExit           ; AD9D
B0E1_ADA0:
    JSR EndFrame                ; ADA0
    JMP B0E1_AD63               ; ADA3
B0E1_ADA6:
    JSR ScreenOff               ; ADA6
    RTS                         ; ADA9
ShowVictoryScreen:
; LoadPlayfield; with lives left sprite $56-$57 (every $18 frames) at ($80,$70) and the status until A is pressed (JMP $D772); else ScreenOff and RTS
; data region $1C2DAA-$1C2E0A (code): code that decoded code at $C234 (bank 0E1) branches, falls or calls into; not decoded by disasm.py; bank 0E1 is the only bank of the module placed at $A000-$BFFF
    LDA #$56                    ; ADAA
    STA $0602                   ; ADAC
    LDA #$18                    ; ADAF
    STA $0603                   ; ADB1
    JSR LoadPlayfield           ; ADB4
B0E1_ADB7:
    JSR DrawPlayerNumber        ; ADB7
    JSR DrawScore               ; ADBA
    JSR DrawLives               ; ADBD
    LDA $0755                   ; ADC0
    BEQ B0E1_AE07               ; ADC3
    JSR JmpClrACTFun            ; ADC5
    DEC $0603                   ; ADC8
    LDA $0603                   ; ADCB
    BNE B0E1_ADE4               ; ADCE
    LDA #$18                    ; ADD0
    STA $0603                   ; ADD2
    INC $0602                   ; ADD5
    LDA $0602                   ; ADD8
    CMP #$58                    ; ADDB
    BNE B0E1_ADE4               ; ADDD
    LDA #$56                    ; ADDF
    STA $0602                   ; ADE1
B0E1_ADE4:
    LDA #$00                    ; ADE4
    STA Addr8000Bank            ; ADE6
    JSR MapRom8000              ; ADE8
    LDA $0602                   ; ADEB
    LDX #$80                    ; ADEE
    LDY #$70                    ; ADF0
    JSR DrawSpriteAt            ; ADF2
    JSR JmpReadPadsTwice        ; ADF5
    LDA PadPressed              ; ADF8
    AND #$80                    ; ADFA
    BEQ B0E1_AE01               ; ADFC
    JMP PauseGameExit           ; ADFE
B0E1_AE01:
    JSR EndFrame                ; AE01
    JMP B0E1_ADB7               ; AE04
B0E1_AE07:
    JSR ScreenOff               ; AE07
    RTS                         ; AE0A
AbsDiffBA:
; $07A6 = |$BA - $BB|
    LDA $BA                     ; AE0B
    CMP $BB                     ; AE0D
    BCC B0E1_AE1A               ; AE0F
    SEC                         ; AE11
    SBC $BB                     ; AE12
    STA $07A6                   ; AE14
    JMP B0E1_AE22               ; AE17
B0E1_AE1A:
    LDA $BB                     ; AE1A
    SEC                         ; AE1C
    SBC $BA                     ; AE1D
    STA $07A6                   ; AE1F
B0E1_AE22:
    RTS                         ; AE22
QueueScreenBlockVars:
; QueueScreenBlock with source $0716/$0717, target $0714/$0715, size $0719 x $0718
    LDA $0716                   ; AE23
    STA $04                     ; AE26
    LDA $0717                   ; AE28
    STA $05                     ; AE2B
    LDA $0714                   ; AE2D
    STA $02                     ; AE30
    LDA $0715                   ; AE32
    STA $03                     ; AE35
    LDA $0719                   ; AE37
    STA $06                     ; AE3A
    LDA $0718                   ; AE3C
    STA $07                     ; AE3F
    JSR QueueScreenBlock        ; AE41
    RTS                         ; AE44
B0E1_AE45:
    .byte $A0,$82,$65,$48
B0E1_AE49:
    .byte $48,$65,$82,$A0
B0E1_AE4D:
    .byte $90,$80,$60,$40
B0E1_AE51:
    .byte $40,$60,$80,$90
B0E1_AE55:
    .byte $9A,$7A,$5A,$3A,$1A,$FA,$DA,$BA,$9A,$7A,$5A,$3A,$1A,$FA
B0E1_AE63:
    .byte $02,$02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$01,$00
B0E1_AE71:
    .byte $18,$15,$10,$08
B0E1_AE75:
    .byte $08,$10,$15,$18
B0E1_AE79:
    .incbin "baserom.bin", $1C2E79, $1187   ; 0% read by CPU
