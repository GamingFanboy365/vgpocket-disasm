; Smart Monkey -- bank $0E1, file $1C2000-$1C3FFF, CPU $A000-$BFFF
; code 1602 bytes, CPU data 51, graphics 0, untouched 6662
.segment "BANK_0E1"

    .byte $01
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
    .byte $20
; data region $1C22E5-$1C2332 (code): code that decoded code at $CB79 (bank 0E1) branches, falls or calls into; not decoded by disasm.py; bank 0E1 is the only bank of the module placed at $A000-$BFFF
    .byte $FB,$A2,$A9,$00,$85,$30,$20,$8B,$E6,$AD,$76,$07,$AE,$77,$07,$AC
    .byte $78,$07,$20,$97,$E9,$60,$AD,$77,$07,$C9,$A8,$90,$30,$C9,$D8,$B0
    .byte $03,$EE,$77,$07,$AD,$78,$07,$C9,$C0,$90,$08,$A9,$00,$8D,$F5,$07
    .byte $4C,$32,$A3,$AD,$78,$07,$18,$6D,$F5,$07,$8D,$78,$07,$CE,$F6,$07
    .byte $AD,$F6,$07,$D0,$08,$EE,$F5,$07,$A9,$10,$8D,$F6,$07,$60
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
    .byte $AD
; data region $1C2588-$1C268E (code): code that decoded code at $CB7F, $CB85, $CB88 (bank 0E1) branches, falls or calls into; not decoded by disasm.py; bank 0E1 is the only bank of the module placed at $A000-$BFFF
    .byte $51,$07,$F0,$06,$CE,$51,$07,$4C,$E3,$A5,$20,$42,$D3,$AD,$50,$07
    .byte $C9,$20,$90,$42,$CE,$53,$07,$AD,$53,$07,$D0,$08,$A9,$03,$8D,$53
    .byte $07,$CE,$50,$07,$CE,$52,$07,$AD,$52,$07,$D0,$14,$A9,$10,$8D,$52
    .byte $07,$EE,$54,$07,$AD,$54,$07,$C9,$34,$90,$05,$A9,$32,$8D,$54,$07
    .byte $A9,$00,$85,$30,$20,$8B,$E6,$AD,$54,$07,$AE,$4F,$07,$AC,$50,$07
    .byte $20,$97,$E9,$4C,$E3,$A5,$A9,$C0,$8D,$50,$07,$60,$AD,$82,$07,$C9
    .byte $20,$90,$43,$CE,$85,$07,$AD,$85,$07,$D0,$09,$AD,$F4,$07,$8D,$85
    .byte $07,$CE,$82,$07,$CE,$84,$07,$AD,$84,$07,$D0,$14,$A9,$10,$8D,$84
    .byte $07,$EE,$86,$07,$AD,$86,$07,$C9,$36,$90,$05,$A9,$34,$8D,$86,$07
    .byte $A9,$00,$85,$30,$20,$8B,$E6,$AD,$86,$07,$AE,$81,$07,$AC,$82,$07
    .byte $20,$97,$E9,$4C,$33,$A6,$A9,$C0,$8D,$82,$07,$60,$AD,$F9,$07,$F0
    .byte $06,$CE,$F9,$07,$4C,$8E,$A6,$AD,$F8,$07,$C9,$20,$90,$43,$CE,$FB
    .byte $07,$AD,$FB,$07,$D0,$09,$AD,$F4,$07,$8D,$FB,$07,$CE,$F8,$07,$CE
    .byte $FA,$07,$AD,$FA,$07,$D0,$14,$A9,$10,$8D,$FA,$07,$EE,$FC,$07,$AD
    .byte $FC,$07,$C9,$36,$D0,$05,$A9,$34,$8D,$FC,$07,$A9,$00,$85,$30,$20
    .byte $8B,$E6,$AD,$FC,$07,$AE,$F7,$07,$AC,$F8,$07,$20,$97,$E9,$4C,$8E
    .byte $A6,$A9,$C0,$8D,$F8,$07,$60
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
    .byte $A2
; data region $1C2717-$1C2D5F (code): code that decoded code at $CB1E, $CB21, $CB27 ... (bank 0E1) branches, falls or calls into; not decoded by disasm.py; bank 0E1 is the only bank of the module placed at $A000-$BFFF
    .incbin "baserom.bin", $1C2717, $0649   ; never accessed in recorded play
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
    JMP LD772                   ; AD9D
B0E1_ADA0:
    JSR EndFrame                ; ADA0
    JMP B0E1_AD63               ; ADA3
B0E1_ADA6:
    JSR ScreenOff               ; ADA6
    RTS                         ; ADA9
; data region $1C2DAA-$1C2E0A (code): code that decoded code at $C234 (bank 0E1) branches, falls or calls into; not decoded by disasm.py; bank 0E1 is the only bank of the module placed at $A000-$BFFF
    .byte $A9,$56,$8D,$02,$06,$A9,$18,$8D,$03,$06,$20,$FF,$C4,$20,$BF,$D8
    .byte $20,$59,$D6,$20,$76,$D2,$AD,$55,$07,$F0,$42,$20,$FF,$E9,$CE,$03
    .byte $06,$AD,$03,$06,$D0,$14,$A9,$18,$8D,$03,$06,$EE,$02,$06,$AD,$02
    .byte $06,$C9,$58,$D0,$05,$A9,$56,$8D,$02,$06,$A9,$00,$85,$30,$20,$8B
    .byte $E6,$AD,$02,$06,$A2,$80,$A0,$70,$20,$97,$E9,$20,$02,$EA,$A5,$34
    .byte $29,$80,$F0,$03,$4C,$72,$D7,$20,$05,$EA,$4C,$B7,$AD,$20,$DB,$E9
    .byte $60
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
    .incbin "baserom.bin", $1C2E45, $11BB   ; 0% read by CPU
