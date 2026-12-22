; Ricochet -- bank $155, file $2AA000-$2ABFFF, CPU $A000-$BFFF
; code 5119 bytes, CPU data 41, graphics 0, untouched 3137
.segment "BANK_155"

; data region $2AA000-$2AA000 (unused): bank 155 $A000: bank number byte $05 (the value RunGame stores in AddrA000Bank for this bank, LDA #$05 at $CAEB; MapRomA000 writes it unchanged), like $04 at 154:$8000; no instruction operand reads $A000 (the $00 $A0 byte pairs in banks 154-157 are inside other instructions)
    .byte $05
FindHitBrick:
; looks at the cells beside the ball's cell ($063E +/- 1, 16 pixels) in EVTType: brick type into $0601, VRAM address $0606, hit-side flags; then SetBallDirectionFromHit
    LDA BrickCell               ; A001
    STA SavedBrickCell          ; A004
    LDA BrickPixelX             ; A007
    STA SavedBrickX             ; A00A
    STA HitBrickX               ; A00D
    LDA BrickPixelY             ; A010
    STA SavedBrickY             ; A013
    STA HitBrickY               ; A016
    LDA BlockTarget             ; A019
    STA SavedBrickTarget        ; A01C
    LDA BlockTarget+1           ; A01F
    STA SavedBrickTarget+1      ; A022
    LDA SavedBrickX             ; A025
    STA NeighbourX              ; A028
    LDA SavedBrickY             ; A02B
    STA NeighbourY              ; A02E
    LDA $5003                   ; A031
    LDA BrickCell               ; A034
    CMP #$F8                    ; A037
    BEQ B155_A045               ; A039
    LDA BrickCell               ; A03B
    CMP #$F8                    ; A03E
    BCC B155_A045               ; A040
    JMP B155_A0CA               ; A042
B155_A045:
    INC BrickCell               ; A045
    LDY BrickCell               ; A048
    LDA EVTType,Y               ; A04B
    CMP #$00                    ; A04E
    BNE B155_A055               ; A050
    JMP B155_A0CA               ; A052
B155_A055:
    LDA BrickPixelX             ; A055
    CLC                         ; A058
    ADC #$10                    ; A059
    STA BrickPixelX             ; A05B
    STA HitBrickX               ; A05E
    STA NeighbourX              ; A061
    LDA BrickPixelY             ; A064
    STA NeighbourY              ; A067
    JSR SetBoxFrom063A          ; A06A
    LDA NeighbourLeft           ; A06D
    SEC                         ; A070
    SBC BallX                   ; A071
    STA NeighbourDistance       ; A074
    LDA NeighbourDistance       ; A077
    CMP BallRadius              ; A07A
    BEQ B155_A08A               ; A07D
    LDA NeighbourDistance       ; A07F
    CMP BallRadius              ; A082
    BCC B155_A08A               ; A085
    JMP B155_A0CA               ; A087
B155_A08A:
    LDA BrickCell               ; A08A
    STA HitBrickCell            ; A08D
    LDY BrickCell               ; A090
    LDA EVTType,Y               ; A093
    STA BrickType               ; A096
    LDA #$02                    ; A099
    STA WordOperand             ; A09B
    LDA #$00                    ; A09E
    STA WordOperand+1           ; A0A0
    LDA BlockTarget             ; A0A3
    CLC                         ; A0A6
    ADC WordOperand             ; A0A7
    STA BlockTarget             ; A0AA
    LDA BlockTarget+1           ; A0AD
    ADC WordOperand+1           ; A0B0
    STA BlockTarget+1           ; A0B3
    LDA StrongBall              ; A0B6
    CMP #$01                    ; A0B9
    BEQ B155_A0C7               ; A0BB
    LDA #$01                    ; A0BD
    STA HitRight                ; A0BF
    LDA #$01                    ; A0C2
    STA BallStepStop            ; A0C4
B155_A0C7:
    JMP FindHitBrickEnd         ; A0C7
B155_A0CA:
    LDA SavedBrickCell          ; A0CA
    STA BrickCell               ; A0CD
    LDA SavedBrickTarget        ; A0D0
    STA BlockTarget             ; A0D3
    LDA SavedBrickTarget+1      ; A0D6
    STA BlockTarget+1           ; A0D9
    LDA SavedBrickX             ; A0DC
    STA BrickPixelX             ; A0DF
    STA HitBrickX               ; A0E2
    STA NeighbourX              ; A0E5
    LDA SavedBrickY             ; A0E8
    STA BrickPixelY             ; A0EB
    STA HitBrickY               ; A0EE
    STA NeighbourY              ; A0F1
    LDA BrickCell               ; A0F4
    CMP #$08                    ; A0F7
    BCS B155_A0FE               ; A0F9
    JMP B155_A186               ; A0FB
B155_A0FE:
    DEC BrickCell               ; A0FE
    LDY BrickCell               ; A101
    LDA EVTType,Y               ; A104
    CMP #$00                    ; A107
    BNE B155_A10E               ; A109
    JMP B155_A186               ; A10B
B155_A10E:
    LDA BrickPixelX             ; A10E
    SEC                         ; A111
    SBC #$10                    ; A112
    STA BrickPixelX             ; A114
    STA HitBrickX               ; A117
    STA NeighbourX              ; A11A
    LDA BrickPixelY             ; A11D
    STA NeighbourY              ; A120
    STA HitBrickY               ; A123
    JSR SetBoxFrom063A          ; A126
    LDA BallX                   ; A129
    SEC                         ; A12C
    SBC NeighbourRight          ; A12D
    STA NeighbourDistance       ; A130
    LDA NeighbourDistance       ; A133
    CMP BallRadius              ; A136
    BEQ B155_A146               ; A139
    LDA NeighbourDistance       ; A13B
    CMP BallRadius              ; A13E
    BCC B155_A146               ; A141
    JMP B155_A186               ; A143
B155_A146:
    LDA BrickCell               ; A146
    STA HitBrickCell            ; A149
    LDY BrickCell               ; A14C
    LDA EVTType,Y               ; A14F
    STA BrickType               ; A152
    LDA #$02                    ; A155
    STA WordOperand             ; A157
    LDA #$00                    ; A15A
    STA WordOperand+1           ; A15C
    LDA BlockTarget             ; A15F
    SEC                         ; A162
    SBC WordOperand             ; A163
    STA BlockTarget             ; A166
    LDA BlockTarget+1           ; A169
    SBC WordOperand+1           ; A16C
    STA BlockTarget+1           ; A16F
    LDA StrongBall              ; A172
    CMP #$01                    ; A175
    BEQ B155_A183               ; A177
    LDA #$01                    ; A179
    STA HitLeft                 ; A17B
    LDA #$01                    ; A17E
    STA BallStepStop            ; A180
B155_A183:
    JMP FindHitBrickEnd         ; A183
B155_A186:
    LDA SavedBrickCell          ; A186
    STA BrickCell               ; A189
    LDA SavedBrickTarget        ; A18C
    STA BlockTarget             ; A18F
    LDA SavedBrickTarget+1      ; A192
    STA BlockTarget+1           ; A195
    LDA SavedBrickX             ; A198
    STA BrickPixelX             ; A19B
    STA HitBrickX               ; A19E
    STA NeighbourX              ; A1A1
    LDA SavedBrickY             ; A1A4
    STA BrickPixelY             ; A1A7
    STA HitBrickY               ; A1AA
    STA NeighbourY              ; A1AD
    LDA BrickCell               ; A1B0
    AND #$F0                    ; A1B3
    CMP #$10                    ; A1B5
    BCS B155_A1BC               ; A1B7
    JMP B155_A24A               ; A1B9
B155_A1BC:
    LDA BrickCell               ; A1BC
    SEC                         ; A1BF
    SBC #$10                    ; A1C0
    STA BrickCell               ; A1C2
    LDY BrickCell               ; A1C5
    LDA EVTType,Y               ; A1C8
    CMP #$00                    ; A1CB
    BNE B155_A1D2               ; A1CD
    JMP B155_A24A               ; A1CF
B155_A1D2:
    LDA BrickPixelY             ; A1D2
    SEC                         ; A1D5
    SBC #$08                    ; A1D6
    STA BrickPixelY             ; A1D8
    STA HitBrickY               ; A1DB
    STA NeighbourY              ; A1DE
    LDA BrickPixelX             ; A1E1
    STA NeighbourX              ; A1E4
    STA HitBrickX               ; A1E7
    JSR SetBoxFrom063A          ; A1EA
    LDA BallY                   ; A1ED
    SEC                         ; A1F0
    SBC NeighbourBottom         ; A1F1
    STA NeighbourDistance       ; A1F4
    LDA NeighbourDistance       ; A1F7
    CMP BallRadius              ; A1FA
    BEQ B155_A20A               ; A1FD
    LDA NeighbourDistance       ; A1FF
    CMP BallRadius              ; A202
    BCC B155_A20A               ; A205
    JMP B155_A24A               ; A207
B155_A20A:
    LDA BrickCell               ; A20A
    STA HitBrickCell            ; A20D
    LDY BrickCell               ; A210
    LDA EVTType,Y               ; A213
    STA BrickType               ; A216
    LDA #$20                    ; A219
    STA WordOperand             ; A21B
    LDA #$00                    ; A21E
    STA WordOperand+1           ; A220
    LDA BlockTarget             ; A223
    SEC                         ; A226
    SBC WordOperand             ; A227
    STA BlockTarget             ; A22A
    LDA BlockTarget+1           ; A22D
    SBC WordOperand+1           ; A230
    STA BlockTarget+1           ; A233
    LDA StrongBall              ; A236
    CMP #$01                    ; A239
    BEQ B155_A247               ; A23B
    LDA #$01                    ; A23D
    STA HitAbove                ; A23F
    LDA #$01                    ; A242
    STA BallStepStop            ; A244
B155_A247:
    JMP FindHitBrickEnd         ; A247
B155_A24A:
    LDA SavedBrickCell          ; A24A
    STA BrickCell               ; A24D
    LDA SavedBrickTarget        ; A250
    STA BlockTarget             ; A253
    LDA SavedBrickTarget+1      ; A256
    STA BlockTarget+1           ; A259
    LDA SavedBrickX             ; A25C
    STA BrickPixelX             ; A25F
    STA HitBrickX               ; A262
    STA NeighbourX              ; A265
    LDA SavedBrickY             ; A268
    STA BrickPixelY             ; A26B
    STA HitBrickY               ; A26E
    STA NeighbourY              ; A271
    LDA BrickCell               ; A274
    AND #$F0                    ; A277
    CMP #$A0                    ; A279
    BEQ B155_A289               ; A27B
    LDA BrickCell               ; A27D
    AND #$F0                    ; A280
    CMP #$A0                    ; A282
    BCC B155_A289               ; A284
    JMP B155_A314               ; A286
B155_A289:
    LDA BrickCell               ; A289
    CLC                         ; A28C
    ADC #$10                    ; A28D
    STA BrickCell               ; A28F
    LDY BrickCell               ; A292
    LDA EVTType,Y               ; A295
    CMP #$00                    ; A298
    BNE B155_A29F               ; A29A
    JMP B155_A314               ; A29C
B155_A29F:
    LDA BrickPixelY             ; A29F
    CLC                         ; A2A2
    ADC #$08                    ; A2A3
    STA BrickPixelY             ; A2A5
    STA HitBrickY               ; A2A8
    STA NeighbourY              ; A2AB
    LDA BrickPixelX             ; A2AE
    STA NeighbourX              ; A2B1
    JSR SetBoxFrom063A          ; A2B4
    LDA NeighbourTop            ; A2B7
    SEC                         ; A2BA
    SBC BallY                   ; A2BB
    STA NeighbourDistance       ; A2BE
    LDA NeighbourDistance       ; A2C1
    CMP BallRadius              ; A2C4
    BEQ B155_A2D4               ; A2C7
    LDA NeighbourDistance       ; A2C9
    CMP BallRadius              ; A2CC
    BCC B155_A2D4               ; A2CF
    JMP B155_A314               ; A2D1
B155_A2D4:
    LDA BrickCell               ; A2D4
    STA HitBrickCell            ; A2D7
    LDY BrickCell               ; A2DA
    LDA EVTType,Y               ; A2DD
    STA BrickType               ; A2E0
    LDA #$20                    ; A2E3
    STA WordOperand             ; A2E5
    LDA #$00                    ; A2E8
    STA WordOperand+1           ; A2EA
    LDA BlockTarget             ; A2ED
    CLC                         ; A2F0
    ADC WordOperand             ; A2F1
    STA BlockTarget             ; A2F4
    LDA BlockTarget+1           ; A2F7
    ADC WordOperand+1           ; A2FA
    STA BlockTarget+1           ; A2FD
    LDA StrongBall              ; A300
    CMP #$01                    ; A303
    BEQ B155_A311               ; A305
    LDA #$01                    ; A307
    STA HitBelow                ; A309
    LDA #$01                    ; A30C
    STA BallStepStop            ; A30E
B155_A311:
    JMP FindHitBrickEnd         ; A311
B155_A314:
    LDA SavedBrickCell          ; A314
    STA BrickCell               ; A317
    LDA SavedBrickTarget        ; A31A
    STA BlockTarget             ; A31D
    LDA SavedBrickTarget+1      ; A320
    STA BlockTarget+1           ; A323
    LDA SavedBrickX             ; A326
    STA BrickPixelX             ; A329
    STA HitBrickX               ; A32C
    STA NeighbourX              ; A32F
    LDA SavedBrickY             ; A332
    STA BrickPixelY             ; A335
    STA HitBrickY               ; A338
    STA NeighbourY              ; A33B
    LDA BrickCell               ; A33E
    AND #$F0                    ; A341
    CMP #$00                    ; A343
    BCS B155_A34A               ; A345
    JMP B155_A41B               ; A347
B155_A34A:
    LDA BrickCell               ; A34A
    CMP #$08                    ; A34D
    BCS B155_A354               ; A34F
    JMP B155_A41B               ; A351
B155_A354:
    LDA BrickCell               ; A354
    SEC                         ; A357
    SBC #$11                    ; A358
    STA BrickCell               ; A35A
    LDY BrickCell               ; A35D
    LDA EVTType,Y               ; A360
    CMP #$00                    ; A363
    BNE B155_A36A               ; A365
    JMP B155_A41B               ; A367
B155_A36A:
    LDA BrickPixelY             ; A36A
    SEC                         ; A36D
    SBC #$08                    ; A36E
    STA BrickPixelY             ; A370
    STA HitBrickY               ; A373
    STA NeighbourY              ; A376
    LDA BrickPixelX             ; A379
    SEC                         ; A37C
    SBC #$10                    ; A37D
    STA BrickPixelX             ; A37F
    STA HitBrickX               ; A382
    STA NeighbourX              ; A385
    JSR SetBoxFrom063A          ; A388
    LDA BallY                   ; A38B
    SEC                         ; A38E
    SBC NeighbourBottom         ; A38F
    STA NeighbourDistance       ; A392
    LDA BallX                   ; A395
    SEC                         ; A398
    SBC NeighbourRight          ; A399
    CLC                         ; A39C
    ADC NeighbourDistance       ; A39D
    STA NeighbourDistance       ; A3A0
    LDA NeighbourDistance       ; A3A3
    CMP BallRadius              ; A3A6
    BEQ B155_A3B6               ; A3A9
    LDA NeighbourDistance       ; A3AB
    CMP BallRadius              ; A3AE
    BCC B155_A3B6               ; A3B1
    JMP B155_A41B               ; A3B3
B155_A3B6:
    LDA BrickCell               ; A3B6
    STA HitBrickCell            ; A3B9
    LDY BrickCell               ; A3BC
    LDA EVTType,Y               ; A3BF
    STA BrickType               ; A3C2
    LDA #$22                    ; A3C5
    STA WordOperand             ; A3C7
    LDA #$00                    ; A3CA
    STA WordOperand+1           ; A3CC
    LDA BlockTarget             ; A3CF
    SEC                         ; A3D2
    SBC WordOperand             ; A3D3
    STA BlockTarget             ; A3D6
    LDA BlockTarget+1           ; A3D9
    SBC WordOperand+1           ; A3DC
    STA BlockTarget+1           ; A3DF
    LDA StrongBall              ; A3E2
    CMP #$01                    ; A3E5
    BEQ B155_A418               ; A3E7
    LDA BallDirection           ; A3E9
    CMP #$02                    ; A3EC
    BNE B155_A3F8               ; A3EE
    LDA #$01                    ; A3F0
    STA HitLeft                 ; A3F2
    JMP B155_A413               ; A3F5
B155_A3F8:
    LDA BallDirection           ; A3F8
    CMP #$01                    ; A3FB
    BNE B155_A407               ; A3FD
    LDA #$01                    ; A3FF
    STA HitLeft                 ; A401
    JMP B155_A413               ; A404
B155_A407:
    LDA BallDirection           ; A407
    CMP #$00                    ; A40A
    BNE B155_A418               ; A40C
    LDA #$01                    ; A40E
    STA HitAbove                ; A410
B155_A413:
    LDA #$01                    ; A413
    STA BallStepStop            ; A415
B155_A418:
    JMP FindHitBrickEnd         ; A418
B155_A41B:
    LDA SavedBrickCell          ; A41B
    STA BrickCell               ; A41E
    LDA SavedBrickTarget        ; A421
    STA BlockTarget             ; A424
    LDA SavedBrickTarget+1      ; A427
    STA BlockTarget+1           ; A42A
    LDA SavedBrickX             ; A42D
    STA BrickPixelX             ; A430
    STA HitBrickX               ; A433
    STA NeighbourX              ; A436
    LDA SavedBrickY             ; A439
    STA BrickPixelY             ; A43C
    STA HitBrickY               ; A43F
    STA NeighbourY              ; A442
    LDA BrickCell               ; A445
    AND #$F0                    ; A448
    CMP #$00                    ; A44A
    BCS B155_A451               ; A44C
    JMP B155_A52C               ; A44E
B155_A451:
    LDA BrickCell               ; A451
    CMP #$F8                    ; A454
    BEQ B155_A462               ; A456
    LDA BrickCell               ; A458
    CMP #$F8                    ; A45B
    BCC B155_A462               ; A45D
    JMP B155_A52C               ; A45F
B155_A462:
    LDA SndMuteRequest          ; A462
    LDA BrickCell               ; A465
    SEC                         ; A468
    SBC #$0F                    ; A469
    STA BrickCell               ; A46B
    LDY BrickCell               ; A46E
    LDA EVTType,Y               ; A471
    CMP #$00                    ; A474
    BNE B155_A47B               ; A476
    JMP B155_A52C               ; A478
B155_A47B:
    LDA BrickPixelY             ; A47B
    SEC                         ; A47E
    SBC #$08                    ; A47F
    STA BrickPixelY             ; A481
    STA HitBrickY               ; A484
    STA NeighbourY              ; A487
    LDA BrickPixelX             ; A48A
    CLC                         ; A48D
    ADC #$10                    ; A48E
    STA BrickPixelX             ; A490
    STA HitBrickX               ; A493
    STA NeighbourX              ; A496
    JSR SetBoxFrom063A          ; A499
    LDA BallY                   ; A49C
    SEC                         ; A49F
    SBC NeighbourBottom         ; A4A0
    STA NeighbourDistance       ; A4A3
    LDA NeighbourLeft           ; A4A6
    SEC                         ; A4A9
    SBC BallX                   ; A4AA
    CLC                         ; A4AD
    ADC NeighbourDistance       ; A4AE
    STA NeighbourDistance       ; A4B1
    LDA NeighbourDistance       ; A4B4
    CMP BallRadius              ; A4B7
    BEQ B155_A4C7               ; A4BA
    LDA NeighbourDistance       ; A4BC
    CMP BallRadius              ; A4BF
    BCC B155_A4C7               ; A4C2
    JMP B155_A52C               ; A4C4
B155_A4C7:
    LDA BrickCell               ; A4C7
    STA HitBrickCell            ; A4CA
    LDY BrickCell               ; A4CD
    LDA EVTType,Y               ; A4D0
    STA BrickType               ; A4D3
    LDA #$1E                    ; A4D6
    STA WordOperand             ; A4D8
    LDA #$00                    ; A4DB
    STA WordOperand+1           ; A4DD
    LDA BlockTarget             ; A4E0
    SEC                         ; A4E3
    SBC WordOperand             ; A4E4
    STA BlockTarget             ; A4E7
    LDA BlockTarget+1           ; A4EA
    SBC WordOperand+1           ; A4ED
    STA BlockTarget+1           ; A4F0
    LDA StrongBall              ; A4F3
    CMP #$01                    ; A4F6
    BEQ B155_A529               ; A4F8
    LDA BallDirection           ; A4FA
    CMP #$01                    ; A4FD
    BNE B155_A509               ; A4FF
    LDA #$01                    ; A501
    STA HitAbove                ; A503
    JMP B155_A524               ; A506
B155_A509:
    LDA BallDirection           ; A509
    CMP #$03                    ; A50C
    BNE B155_A518               ; A50E
    LDA #$01                    ; A510
    STA HitRight                ; A512
    JMP B155_A524               ; A515
B155_A518:
    LDA BallDirection           ; A518
    CMP #$00                    ; A51B
    BNE B155_A529               ; A51D
    LDA #$01                    ; A51F
    STA HitRight                ; A521
B155_A524:
    LDA #$01                    ; A524
    STA BallStepStop            ; A526
B155_A529:
    JMP FindHitBrickEnd         ; A529
B155_A52C:
    LDA SavedBrickCell          ; A52C
    STA BrickCell               ; A52F
    LDA SavedBrickTarget        ; A532
    STA BlockTarget             ; A535
    LDA SavedBrickTarget+1      ; A538
    STA BlockTarget+1           ; A53B
    LDA SavedBrickX             ; A53E
    STA BrickPixelX             ; A541
    STA HitBrickX               ; A544
    STA NeighbourX              ; A547
    LDA SavedBrickY             ; A54A
    STA BrickPixelY             ; A54D
    STA HitBrickY               ; A550
    STA NeighbourY              ; A553
    LDA BrickCell               ; A556
    CMP #$00                    ; A559
    BCS B155_A560               ; A55B
    JMP B155_A63C               ; A55D
B155_A560:
    LDA BrickCell               ; A560
    AND #$F0                    ; A563
    CMP #$A0                    ; A565
    BEQ B155_A575               ; A567
    LDA BrickCell               ; A569
    AND #$F0                    ; A56C
    CMP #$A0                    ; A56E
    BCC B155_A575               ; A570
    JMP B155_A63C               ; A572
B155_A575:
    LDA BrickCell               ; A575
    CLC                         ; A578
    ADC #$0F                    ; A579
    STA BrickCell               ; A57B
    LDY BrickCell               ; A57E
    LDA EVTType,Y               ; A581
    CMP #$00                    ; A584
    BNE B155_A58B               ; A586
    JMP B155_A63C               ; A588
B155_A58B:
    LDA BrickPixelY             ; A58B
    CLC                         ; A58E
    ADC #$08                    ; A58F
    STA BrickPixelY             ; A591
    STA HitBrickY               ; A594
    STA NeighbourY              ; A597
    LDA BrickPixelX             ; A59A
    SEC                         ; A59D
    SBC #$10                    ; A59E
    STA BrickPixelX             ; A5A0
    STA HitBrickX               ; A5A3
    STA NeighbourX              ; A5A6
    JSR SetBoxFrom063A          ; A5A9
    LDA NeighbourTop            ; A5AC
    SEC                         ; A5AF
    SBC BallY                   ; A5B0
    STA NeighbourDistance       ; A5B3
    LDA BallX                   ; A5B6
    SEC                         ; A5B9
    SBC NeighbourRight          ; A5BA
    CLC                         ; A5BD
    ADC NeighbourDistance       ; A5BE
    STA NeighbourDistance       ; A5C1
    LDA NeighbourDistance       ; A5C4
    CMP BallRadius              ; A5C7
    BEQ B155_A5D7               ; A5CA
    LDA NeighbourDistance       ; A5CC
    CMP BallRadius              ; A5CF
    BCC B155_A5D7               ; A5D2
    JMP B155_A63C               ; A5D4
B155_A5D7:
    LDA BrickCell               ; A5D7
    STA HitBrickCell            ; A5DA
    LDY BrickCell               ; A5DD
    LDA EVTType,Y               ; A5E0
    STA BrickType               ; A5E3
    LDA #$1E                    ; A5E6
    STA WordOperand             ; A5E8
    LDA #$00                    ; A5EB
    STA WordOperand+1           ; A5ED
    LDA BlockTarget             ; A5F0
    CLC                         ; A5F3
    ADC WordOperand             ; A5F4
    STA BlockTarget             ; A5F7
    LDA BlockTarget+1           ; A5FA
    ADC WordOperand+1           ; A5FD
    STA BlockTarget+1           ; A600
    LDA StrongBall              ; A603
    CMP #$01                    ; A606
    BEQ B155_A639               ; A608
    LDA BallDirection           ; A60A
    CMP #$03                    ; A60D
    BNE B155_A619               ; A60F
    LDA #$01                    ; A611
    STA HitBelow                ; A613
    JMP B155_A634               ; A616
B155_A619:
    LDA BallDirection           ; A619
    CMP #$02                    ; A61C
    BNE B155_A628               ; A61E
    LDA #$01                    ; A620
    STA HitBelow                ; A622
    JMP B155_A634               ; A625
B155_A628:
    LDA BallDirection           ; A628
    CMP #$01                    ; A62B
    BNE B155_A639               ; A62D
    LDA #$01                    ; A62F
    STA HitLeft                 ; A631
B155_A634:
    LDA #$01                    ; A634
    STA BallStepStop            ; A636
B155_A639:
    JMP FindHitBrickEnd         ; A639
B155_A63C:
    LDA SavedBrickCell          ; A63C
    STA BrickCell               ; A63F
    LDA SavedBrickTarget        ; A642
    STA BlockTarget             ; A645
    LDA SavedBrickTarget+1      ; A648
    STA BlockTarget+1           ; A64B
    LDA SavedBrickX             ; A64E
    STA BrickPixelX             ; A651
    STA HitBrickX               ; A654
    STA NeighbourX              ; A657
    LDA SavedBrickY             ; A65A
    STA BrickPixelY             ; A65D
    STA HitBrickY               ; A660
    STA NeighbourY              ; A663
    LDA BrickCell               ; A666
    CMP #$F8                    ; A669
    BEQ B155_A677               ; A66B
    LDA BrickCell               ; A66D
    CMP #$F8                    ; A670
    BCC B155_A677               ; A672
    JMP FindHitBrickEnd         ; A674
B155_A677:
    LDA BrickCell               ; A677
    AND #$F0                    ; A67A
    CMP #$A0                    ; A67C
    BEQ B155_A68C               ; A67E
    LDA BrickCell               ; A680
    AND #$F0                    ; A683
    CMP #$A0                    ; A685
    BCC B155_A68C               ; A687
    JMP FindHitBrickEnd         ; A689
B155_A68C:
    LDA BrickCell               ; A68C
    CLC                         ; A68F
    ADC #$11                    ; A690
    STA BrickCell               ; A692
    LDY BrickCell               ; A695
    LDA EVTType,Y               ; A698
    CMP #$00                    ; A69B
    BNE B155_A6A2               ; A69D
    JMP FindHitBrickEnd         ; A69F
B155_A6A2:
    LDA BrickPixelY             ; A6A2
    CLC                         ; A6A5
    ADC #$08                    ; A6A6
    STA BrickPixelY             ; A6A8
    STA HitBrickY               ; A6AB
    STA NeighbourY              ; A6AE
    LDA BrickPixelX             ; A6B1
    CLC                         ; A6B4
    ADC #$10                    ; A6B5
    STA BrickPixelX             ; A6B7
    STA HitBrickX               ; A6BA
    STA NeighbourX              ; A6BD
    JSR SetBoxFrom063A          ; A6C0
    LDA NeighbourTop            ; A6C3
    SEC                         ; A6C6
    SBC BallY                   ; A6C7
    STA NeighbourDistance       ; A6CA
    LDA NeighbourLeft           ; A6CD
    SEC                         ; A6D0
    SBC BallX                   ; A6D1
    CLC                         ; A6D4
    ADC NeighbourDistance       ; A6D5
    STA NeighbourDistance       ; A6D8
    LDA NeighbourDistance       ; A6DB
    CMP BallRadius              ; A6DE
    BEQ B155_A6EE               ; A6E1
    LDA NeighbourDistance       ; A6E3
    CMP BallRadius              ; A6E6
    BCC B155_A6EE               ; A6E9
    JMP FindHitBrickEnd         ; A6EB
B155_A6EE:
    LDA BrickCell               ; A6EE
    STA HitBrickCell            ; A6F1
    LDY BrickCell               ; A6F4
    LDA EVTType,Y               ; A6F7
    STA BrickType               ; A6FA
    LDA #$22                    ; A6FD
    STA WordOperand             ; A6FF
    LDA #$00                    ; A702
    STA WordOperand+1           ; A704
    LDA BlockTarget             ; A707
    CLC                         ; A70A
    ADC WordOperand             ; A70B
    STA BlockTarget             ; A70E
    LDA BlockTarget+1           ; A711
    ADC WordOperand+1           ; A714
    STA BlockTarget+1           ; A717
    LDA StrongBall              ; A71A
    CMP #$01                    ; A71D
    BEQ FindHitBrickEnd         ; A71F
    LDA BallDirection           ; A721
    CMP #$02                    ; A724
    BNE B155_A730               ; A726
    LDA #$01                    ; A728
    STA HitBelow                ; A72A
    JMP B155_A74B               ; A72D
B155_A730:
    LDA BallDirection           ; A730
    CMP #$03                    ; A733
    BNE B155_A73F               ; A735
    LDA #$01                    ; A737
    STA HitRight                ; A739
    JMP B155_A74B               ; A73C
B155_A73F:
    LDA BallDirection           ; A73F
    CMP #$00                    ; A742
    BNE FindHitBrickEnd         ; A744
    LDA #$01                    ; A746
    STA HitRight                ; A748
B155_A74B:
    LDA #$01                    ; A74B
    STA BallStepStop            ; A74D
    JMP FindHitBrickEnd         ; A750
FindHitBrickEnd:
; the tail of FindHitBrick that every side test jumps to (JMPs from $A0C7, $A183, $A247, $A311, $A418): SetBallDirectionFromHit, RTS
    JSR SetBallDirectionFromHit ; A753
    RTS                         ; A756
MoveBall:
; by direction $061E moves ball X/Y $061A/$061B one pixel at a time with fractions $06DA/$06DC (speeds $06DE/$06E0), $061C steps per frame, CheckBallSideWalls and CheckBallHitsBrick each step
    LDA BallDirection           ; A757
    CMP #$00                    ; A75A
    BEQ B155_A761               ; A75C
    JMP B155_A7D6               ; A75E
B155_A761:
    LDA BallXFrac               ; A761
    CLC                         ; A764
    ADC BallSpeedX              ; A765
    STA BallXFrac               ; A768
    LDA BallX                   ; A76B
    ADC #$01                    ; A76E
    STA BallX                   ; A770
    LDA #$00                    ; A773
    STA BallGoingLeft           ; A775
    INC BallStepCount           ; A778
    LDA BallYFrac               ; A77B
    SEC                         ; A77E
    SBC BallSpeedY              ; A77F
    STA BallYFrac               ; A782
    LDA BallY                   ; A785
    SBC #$01                    ; A788
    STA BallY                   ; A78A
    LDA #$01                    ; A78D
    STA BallGoingUp             ; A78F
    INC BallStepCountY          ; A792
    LDA #$00                    ; A795
    STA HitRight                ; A797
    STA HitLeft                 ; A79A
    STA HitBelow                ; A79D
    STA HitAbove                ; A7A0
    LDA #$C1                    ; A7A3
    STA BlockTarget             ; A7A5
    LDA #$00                    ; A7A8
    STA BlockTarget+1           ; A7AA
    LDA #$00                    ; A7AD
    STA CellDivX                ; A7AF
    STA CellDivX+1              ; A7B2
    STA CellDivY                ; A7B5
    STA CellDivY+1              ; A7B8
    JSR CheckBallSideWalls      ; A7BB
    JSR CheckBallHitsBrick      ; A7BE
    LDA BallStepStop            ; A7C1
    CMP #$01                    ; A7C4
    BEQ B155_A7D3               ; A7C6
    LDA BallStepCount           ; A7C8
    CMP BallStepsPerFrame       ; A7CB
    BEQ B155_A7D3               ; A7CE
    JMP B155_A761               ; A7D0
B155_A7D3:
    JMP B155_A92F               ; A7D3
B155_A7D6:
    LDA BallDirection           ; A7D6
    CMP #$01                    ; A7D9
    BEQ B155_A7E0               ; A7DB
    JMP B155_A848               ; A7DD
B155_A7E0:
    LDA BallXFrac               ; A7E0
    SEC                         ; A7E3
    SBC BallSpeedX              ; A7E4
    STA BallXFrac               ; A7E7
    LDA BallX                   ; A7EA
    SBC #$01                    ; A7ED
    STA BallX                   ; A7EF
    LDA #$01                    ; A7F2
    STA BallGoingLeft           ; A7F4
    INC BallStepCount           ; A7F7
    LDA BallYFrac               ; A7FA
    SEC                         ; A7FD
    SBC BallSpeedY              ; A7FE
    STA BallYFrac               ; A801
    LDA BallY                   ; A804
    SBC #$01                    ; A807
    STA BallY                   ; A809
    LDA #$01                    ; A80C
    STA BallGoingUp             ; A80E
    LDA #$00                    ; A811
    STA HitRight                ; A813
    STA HitLeft                 ; A816
    STA HitBelow                ; A819
    STA HitAbove                ; A81C
    LDA #$00                    ; A81F
    STA CellDivX                ; A821
    STA CellDivX+1              ; A824
    STA CellDivY                ; A827
    STA CellDivY+1              ; A82A
    JSR CheckBallSideWalls      ; A82D
    JSR CheckBallHitsBrick      ; A830
    LDA BallStepStop            ; A833
    CMP #$01                    ; A836
    BEQ B155_A845               ; A838
    LDA BallStepCount           ; A83A
    CMP BallStepsPerFrame       ; A83D
    BEQ B155_A845               ; A840
    JMP B155_A7E0               ; A842
B155_A845:
    JMP B155_A92F               ; A845
B155_A848:
    LDA BallDirection           ; A848
    CMP #$02                    ; A84B
    BEQ B155_A852               ; A84D
    JMP B155_A8C0               ; A84F
B155_A852:
    LDA $5004                   ; A852
    LDA BallXFrac               ; A855
    SEC                         ; A858
    SBC BallSpeedX              ; A859
    STA BallXFrac               ; A85C
    LDA BallX                   ; A85F
    SBC #$01                    ; A862
    STA BallX                   ; A864
    LDA #$01                    ; A867
    STA BallGoingLeft           ; A869
    INC BallStepCount           ; A86C
    LDA $5005                   ; A86F
    LDA BallYFrac               ; A872
    CLC                         ; A875
    ADC BallSpeedY              ; A876
    STA BallYFrac               ; A879
    LDA BallY                   ; A87C
    ADC #$01                    ; A87F
    STA BallY                   ; A881
    LDA #$00                    ; A884
    STA BallGoingUp             ; A886
    LDA #$00                    ; A889
    STA HitRight                ; A88B
    STA HitLeft                 ; A88E
    STA HitBelow                ; A891
    STA HitAbove                ; A894
    LDA #$00                    ; A897
    STA CellDivX                ; A899
    STA CellDivX+1              ; A89C
    STA CellDivY                ; A89F
    STA CellDivY+1              ; A8A2
    JSR CheckBallSideWalls      ; A8A5
    JSR CheckBallHitsBrick      ; A8A8
    LDA BallStepStop            ; A8AB
    CMP #$01                    ; A8AE
    BEQ B155_A8BD               ; A8B0
    LDA BallStepCount           ; A8B2
    CMP BallStepsPerFrame       ; A8B5
    BEQ B155_A8BD               ; A8B8
    JMP B155_A852               ; A8BA
B155_A8BD:
    JMP B155_A92F               ; A8BD
B155_A8C0:
    LDA BallDirection           ; A8C0
    CMP #$03                    ; A8C3
    BEQ B155_A8CA               ; A8C5
    JMP B155_A92F               ; A8C7
B155_A8CA:
    LDA BallXFrac               ; A8CA
    CLC                         ; A8CD
    ADC BallSpeedX              ; A8CE
    STA BallXFrac               ; A8D1
    LDA BallX                   ; A8D4
    ADC #$01                    ; A8D7
    STA BallX                   ; A8D9
    LDA #$00                    ; A8DC
    STA BallGoingLeft           ; A8DE
    INC BallStepCount           ; A8E1
    LDA BallYFrac               ; A8E4
    CLC                         ; A8E7
    ADC BallSpeedY              ; A8E8
    STA BallYFrac               ; A8EB
    LDA BallY                   ; A8EE
    ADC #$01                    ; A8F1
    STA BallY                   ; A8F3
    LDA #$00                    ; A8F6
    STA BallGoingUp             ; A8F8
    LDA #$00                    ; A8FB
    STA HitRight                ; A8FD
    STA HitLeft                 ; A900
    STA HitBelow                ; A903
    STA HitAbove                ; A906
    LDA #$00                    ; A909
    STA CellDivX                ; A90B
    STA CellDivX+1              ; A90E
    STA CellDivY                ; A911
    STA CellDivY+1              ; A914
    JSR CheckBallSideWalls      ; A917
    JSR CheckBallHitsBrick      ; A91A
    LDA BallStepStop            ; A91D
    CMP #$01                    ; A920
    BEQ B155_A92F               ; A922
    LDA BallStepCount           ; A924
    CMP BallStepsPerFrame       ; A927
    BEQ B155_A92F               ; A92A
    JMP B155_A8CA               ; A92C
B155_A92F:
    LDA #$00                    ; A92F
    STA BallStepCount           ; A931
    STA BallStepCountY          ; A934
    STA BallStepStop            ; A937
    RTS                         ; A93A
RevealBlockRows:
; copies the queued block ($0602 source, $0606 target, step $0604) one row per frame until $06B3, counting rows in $06B9
    LDA #$00                    ; A93B
    STA RevealSteps             ; A93D
    LDA RevealRowCount          ; A940
    STA RevealRowsLeft          ; A943
B155_A946:
    JSR QueueBlockVarsBoth      ; A946
    JSR EndFrame                ; A949
    LDA BlockSource             ; A94C
    CMP RevealEnd               ; A94F
    BCS B155_A977               ; A952
    LDA BlockSource             ; A954
    CLC                         ; A957
    ADC BlockWidth              ; A958
    STA BlockSource             ; A95B
    LDA BlockTarget             ; A95E
    CLC                         ; A961
    ADC BlockWidth              ; A962
    STA BlockTarget             ; A965
    LDA RevealSteps             ; A968
    CLC                         ; A96B
    ADC #$01                    ; A96C
    STA RevealSteps             ; A96E
    JSR EndFrame                ; A971
    JMP B155_A946               ; A974
B155_A977:
    LDA RevealRowsLeft          ; A977
    SEC                         ; A97A
    SBC #$01                    ; A97B
    STA RevealRowsLeft          ; A97D
    LDA RevealRowsLeft          ; A980
    CMP #$00                    ; A983
    BEQ B155_A9D8               ; A985
    LDA RevealEnd               ; A987
    CLC                         ; A98A
    ADC RevealRowStride         ; A98B
    STA RevealEnd               ; A98E
B155_A991:
    DEC RevealSteps             ; A991
    LDA BlockSource             ; A994
    SEC                         ; A997
    SBC BlockWidth              ; A998
    STA BlockSource             ; A99B
    LDA BlockTarget             ; A99E
    SEC                         ; A9A1
    SBC BlockWidth              ; A9A2
    STA BlockTarget             ; A9A5
    LDA RevealSteps             ; A9A8
    CMP #$00                    ; A9AB
    BNE B155_A991               ; A9AD
    LDA BlockSource             ; A9AF
    CLC                         ; A9B2
    ADC RevealRowStride         ; A9B3
    STA BlockSource             ; A9B6
    LDA BlockSource+1           ; A9B9
    ADC RevealRowStride+1       ; A9BC
    STA BlockSource+1           ; A9BF
    LDA BlockTarget             ; A9C2
    CLC                         ; A9C5
    ADC RevealRowStride         ; A9C6
    STA BlockTarget             ; A9C9
    LDA BlockTarget+1           ; A9CC
    ADC RevealRowStride+1       ; A9CF
    STA BlockTarget+1           ; A9D2
    JMP B155_A946               ; A9D5
B155_A9D8:
    LDA #$C1                    ; A9D8
    STA BlockTarget             ; A9DA
    LDA #$00                    ; A9DD
    STA BlockTarget+1           ; A9DF
    LDA #$02                    ; A9E2
    STA BlockWidth              ; A9E4
    LDA #$01                    ; A9E7
    STA BlockHeight             ; A9E9
    RTS                         ; A9EC
QueueBlockVarsBoth:
; QueueScreenBlock and QueueScreenBlock_2 with $0602 source, $0606 target, $0604/$0605 size
    LDA BlockSource             ; A9ED
    STA $04                     ; A9F0
    LDA BlockSource+1           ; A9F2
    STA $05                     ; A9F5
    LDA BlockTarget             ; A9F7
    STA $02                     ; A9FA
    LDA BlockTarget+1           ; A9FC
    STA $03                     ; A9FF
    LDA BlockWidth              ; AA01
    STA $06                     ; AA04
    LDA BlockHeight             ; AA06
    STA $07                     ; AA09
    JSR QueueScreenBlock        ; AA0B
    LDA BlockSource             ; AA0E
    STA $04                     ; AA11
    LDA BlockSource+1           ; AA13
    STA $05                     ; AA16
    LDA BlockTarget             ; AA18
    STA $02                     ; AA1B
    LDA BlockTarget+1           ; AA1D
    STA $03                     ; AA20
    LDA BlockWidth              ; AA22
    STA $06                     ; AA25
    LDA BlockHeight             ; AA27
    STA $07                     ; AA2A
    JSR QueueScreenBlock_2      ; AA2C
    RTS                         ; AA2F
DrawGameOverWord:
; RevealBlockRows: 6 x 2 tile steps from screen offset $0480 to $0188 (18 tiles)
    LDA #$80                    ; AA30
    STA BlockSource             ; AA32
    LDA #$04                    ; AA35
    STA BlockSource+1           ; AA37
    LDA #$88                    ; AA3A
    STA BlockTarget             ; AA3C
    LDA #$01                    ; AA3F
    STA BlockTarget+1           ; AA41
    LDA #$06                    ; AA44
    STA BlockWidth              ; AA46
    LDA #$02                    ; AA49
    STA BlockHeight             ; AA4B
    LDA #$8C                    ; AA4E
    STA RevealEnd               ; AA50
    LDA #$40                    ; AA53
    STA RevealRowStride         ; AA55
    LDA #$00                    ; AA58
    STA RevealRowStride+1       ; AA5A
    LDA #$01                    ; AA5D
    STA RevealRowsLeft          ; AA5F
    STA RevealRowCount          ; AA62
    JSR RevealBlockRows         ; AA65
    RTS                         ; AA68
EraseGameOverWord:
; RevealBlockRows of screen offset $0188 onto itself, 6 x 2 tile steps
    LDA #$88                    ; AA69
    STA BlockSource             ; AA6B
    LDA #$01                    ; AA6E
    STA BlockSource+1           ; AA70
    LDA #$88                    ; AA73
    STA BlockTarget             ; AA75
    LDA #$01                    ; AA78
    STA BlockTarget+1           ; AA7A
    LDA #$06                    ; AA7D
    STA BlockWidth              ; AA7F
    LDA #$02                    ; AA82
    STA BlockHeight             ; AA84
    LDA #$94                    ; AA87
    STA RevealEnd               ; AA89
    LDA #$40                    ; AA8C
    STA RevealRowStride         ; AA8E
    LDA #$00                    ; AA91
    STA RevealRowStride+1       ; AA93
    LDA #$01                    ; AA96
    STA RevealRowsLeft          ; AA98
    STA RevealRowCount          ; AA9B
    JSR RevealBlockRows         ; AA9E
    RTS                         ; AAA1
DrawLostWord:
; RevealBlockRows: 4 x 2 tile steps from screen offset $0400 to $018C (8 tiles)
    LDA #$00                    ; AAA2
    STA BlockSource             ; AAA4
    LDA #$04                    ; AAA7
    STA BlockSource+1           ; AAA9
    LDA #$8C                    ; AAAC
    STA BlockTarget             ; AAAE
    LDA #$01                    ; AAB1
    STA BlockTarget+1           ; AAB3
    LDA #$04                    ; AAB6
    STA BlockWidth              ; AAB8
    LDA #$02                    ; AABB
    STA BlockHeight             ; AABD
    LDA BlockSource             ; AAC0
    CLC                         ; AAC3
    ADC BlockWidth              ; AAC4
    STA RevealEnd               ; AAC7
    LDA #$40                    ; AACA
    STA RevealRowStride         ; AACC
    LDA #$00                    ; AACF
    STA RevealRowStride+1       ; AAD1
    LDA #$01                    ; AAD4
    STA RevealRowsLeft          ; AAD6
    STA RevealRowCount          ; AAD9
    JSR RevealBlockRows         ; AADC
    RTS                         ; AADF
EraseLostWord:
; RevealBlockRows of screen offset $018C onto itself, 4 x 2 tile steps
    LDA #$8C                    ; AAE0
    STA BlockSource             ; AAE2
    LDA #$01                    ; AAE5
    STA BlockSource+1           ; AAE7
    LDA #$8C                    ; AAEA
    STA BlockTarget             ; AAEC
    LDA #$01                    ; AAEF
    STA BlockTarget+1           ; AAF1
    LDA #$04                    ; AAF4
    STA BlockWidth              ; AAF6
    LDA #$02                    ; AAF9
    STA BlockHeight             ; AAFB
    LDA BlockSource             ; AAFE
    CLC                         ; AB01
    ADC BlockWidth              ; AB02
    STA RevealEnd               ; AB05
    LDA #$40                    ; AB08
    STA RevealRowStride         ; AB0A
    LDA #$00                    ; AB0D
    STA RevealRowStride+1       ; AB0F
    LDA #$01                    ; AB12
    STA RevealRowsLeft          ; AB14
    STA RevealRowCount          ; AB17
    JSR RevealBlockRows         ; AB1A
    RTS                         ; AB1D
DrawPassWord:
; RevealBlockRows: 4 x 2 tile steps from screen offset $0440 to $018C; the level-cleared text routine at $ABC4 runs it 24 times
    LDA #$40                    ; AB1E
    STA BlockSource             ; AB20
    LDA #$04                    ; AB23
    STA BlockSource+1           ; AB25
    LDA #$8C                    ; AB28
    STA BlockTarget             ; AB2A
    LDA #$01                    ; AB2D
    STA BlockTarget+1           ; AB2F
    LDA #$04                    ; AB32
    STA BlockWidth              ; AB34
    LDA #$02                    ; AB37
    STA BlockHeight             ; AB39
    LDA BlockSource             ; AB3C
    CLC                         ; AB3F
    ADC BlockWidth              ; AB40
    STA RevealEnd               ; AB43
    LDA #$40                    ; AB46
    STA RevealRowStride         ; AB48
    LDA #$00                    ; AB4B
    STA RevealRowStride+1       ; AB4D
    LDA #$01                    ; AB50
    STA RevealRowsLeft          ; AB52
    STA RevealRowCount          ; AB55
    JSR RevealBlockRows         ; AB58
    RTS                         ; AB5B
ErasePassWord:
; RevealBlockRows of screen offset $018C onto itself, 4 x 2 tile steps (same code as EraseLostWord); run 12 times by $ABC4
    LDA #$8C                    ; AB5C
    STA BlockSource             ; AB5E
    LDA #$01                    ; AB61
    STA BlockSource+1           ; AB63
    LDA #$8C                    ; AB66
    STA BlockTarget             ; AB68
    LDA #$01                    ; AB6B
    STA BlockTarget+1           ; AB6D
    LDA #$04                    ; AB70
    STA BlockWidth              ; AB72
    LDA #$02                    ; AB75
    STA BlockHeight             ; AB77
    LDA BlockSource             ; AB7A
    CLC                         ; AB7D
    ADC BlockWidth              ; AB7E
    STA RevealEnd               ; AB81
    LDA #$40                    ; AB84
    STA RevealRowStride         ; AB86
    LDA #$00                    ; AB89
    STA RevealRowStride+1       ; AB8B
    LDA #$01                    ; AB8E
    STA RevealRowsLeft          ; AB90
    STA RevealRowCount          ; AB93
    JSR RevealBlockRows         ; AB96
    RTS                         ; AB99
ShowGameOverText:
; DrawGameOverWord $06BC (24) times, then EraseGameOverWord $06BD (12) times
    JSR DrawGameOverWord        ; AB9A
    DEC TextDrawCount           ; AB9D
    LDA TextDrawCount           ; ABA0
    CMP #$00                    ; ABA3
    BNE ShowGameOverText        ; ABA5
    LDA #$18                    ; ABA7
    STA TextDrawCount           ; ABA9
B155_ABAC:
    JSR EraseGameOverWord       ; ABAC
    DEC TextEraseCount          ; ABAF
    LDA TextEraseCount          ; ABB2
    CMP #$00                    ; ABB5
    BNE B155_ABAC               ; ABB7
    LDA #$0C                    ; ABB9
    STA TextEraseCount          ; ABBB
    LDA #$00                    ; ABBE
    STA TextEraseDone           ; ABC0
    RTS                         ; ABC3
ShowPassText:
; level cleared (RunLevelClearText): DrawPassWord $06BC (24) times, then ErasePassWord $06BD (12) times; resets both counts and $06C9
    JSR DrawPassWord            ; ABC4
    DEC TextDrawCount           ; ABC7
    LDA TextDrawCount           ; ABCA
    CMP #$00                    ; ABCD
    BNE ShowPassText            ; ABCF
    LDA #$18                    ; ABD1
    STA TextDrawCount           ; ABD3
B155_ABD6:
    JSR ErasePassWord           ; ABD6
    DEC TextEraseCount          ; ABD9
    LDA TextEraseCount          ; ABDC
    CMP #$00                    ; ABDF
    BNE B155_ABD6               ; ABE1
    LDA #$0C                    ; ABE3
    STA TextEraseCount          ; ABE5
    LDA #$00                    ; ABE8
    STA TextEraseDone           ; ABEA
    RTS                         ; ABED
ShowLostText:
; DrawLostWord 24 times, then EraseLostWord 12 times
    JSR DrawLostWord            ; ABEE
    DEC TextDrawCount           ; ABF1
    LDA TextDrawCount           ; ABF4
    CMP #$00                    ; ABF7
    BNE ShowLostText            ; ABF9
    LDA #$18                    ; ABFB
    STA TextDrawCount           ; ABFD
B155_AC00:
    JSR EraseLostWord           ; AC00
    DEC TextEraseCount          ; AC03
    LDA TextEraseCount          ; AC06
    CMP #$00                    ; AC09
    BNE B155_AC00               ; AC0B
    LDA #$0C                    ; AC0D
    STA TextEraseCount          ; AC0F
    LDA #$00                    ; AC12
    STA TextEraseDone           ; AC14
    RTS                         ; AC17
ShowVictoryText:
; game complete (RunGameCompleteText, level 10): DrawVictoryWord 24 times, then EraseVictoryWord 12 times
    JSR DrawVictoryWord         ; AC18
    DEC TextDrawCount           ; AC1B
    LDA TextDrawCount           ; AC1E
    CMP #$00                    ; AC21
    BNE ShowVictoryText         ; AC23
    LDA #$18                    ; AC25
    STA TextDrawCount           ; AC27
B155_AC2A:
    JSR EraseVictoryWord        ; AC2A
    DEC TextEraseCount          ; AC2D
    LDA TextEraseCount          ; AC30
    CMP #$00                    ; AC33
    BNE B155_AC2A               ; AC35
    LDA #$0C                    ; AC37
    STA TextEraseCount          ; AC39
    LDA #$00                    ; AC3C
    STA TextEraseDone           ; AC3E
    RTS                         ; AC41
DrawLevelWord:
; RevealBlockRows: 4 x 2 tile steps from screen offset $0500 to $018A
    LDA #$00                    ; AC42
    STA BlockSource             ; AC44
    LDA #$05                    ; AC47
    STA BlockSource+1           ; AC49
    LDA #$8A                    ; AC4C
    STA BlockTarget             ; AC4E
    LDA #$01                    ; AC51
    STA BlockTarget+1           ; AC53
    LDA #$04                    ; AC56
    STA BlockWidth              ; AC58
    LDA #$02                    ; AC5B
    STA BlockHeight             ; AC5D
    LDA #$04                    ; AC60
    STA RevealEnd               ; AC62
    LDA #$40                    ; AC65
    STA RevealRowStride         ; AC67
    LDA #$00                    ; AC6A
    STA RevealRowStride+1       ; AC6C
    LDA #$01                    ; AC6F
    STA RevealRowsLeft          ; AC71
    STA RevealRowCount          ; AC74
    JSR RevealBlockRows         ; AC77
    RTS                         ; AC7A
EraseLevelWord:
; RevealBlockRows of screen offset $018A onto itself
    LDA #$8A                    ; AC7B
    STA BlockSource             ; AC7D
    LDA #$01                    ; AC80
    STA BlockSource+1           ; AC82
    LDA #$8A                    ; AC85
    STA BlockTarget             ; AC87
    LDA #$01                    ; AC8A
    STA BlockTarget+1           ; AC8C
    LDA #$04                    ; AC8F
    STA BlockWidth              ; AC91
    LDA #$02                    ; AC94
    STA BlockHeight             ; AC96
    LDA BlockSource             ; AC99
    CLC                         ; AC9C
    ADC BlockWidth              ; AC9D
    STA RevealEnd               ; ACA0
    LDA #$40                    ; ACA3
    STA RevealRowStride         ; ACA5
    LDA #$00                    ; ACA8
    STA RevealRowStride+1       ; ACAA
    LDA #$01                    ; ACAD
    STA RevealRowsLeft          ; ACAF
    STA RevealRowCount          ; ACB2
    JSR RevealBlockRows         ; ACB5
    RTS                         ; ACB8
ShowLevelText:
; DrawLevelWord and DrawLevelDigits 24 times, then EraseLevelWord and EraseLevelDigits 12 times
    JSR DrawLevelWord           ; ACB9
    JSR DrawLevelDigits         ; ACBC
    DEC TextDrawCount           ; ACBF
    LDA TextDrawCount           ; ACC2
    CMP #$00                    ; ACC5
    BNE ShowLevelText           ; ACC7
    LDA #$18                    ; ACC9
    STA TextDrawCount           ; ACCB
B155_ACCE:
    JSR EraseLevelWord          ; ACCE
    JSR EraseLevelDigits        ; ACD1
    DEC TextEraseCount          ; ACD4
    LDA TextEraseCount          ; ACD7
    CMP #$00                    ; ACDA
    BNE B155_ACCE               ; ACDC
    LDA #$0C                    ; ACDE
    STA TextEraseCount          ; ACE0
    LDA #$00                    ; ACE3
    STA TextEraseDone           ; ACE5
    RTS                         ; ACE8
DrawLevelDigits:
; level $06C5 split into tens $06C0 and ones $06BF; each a 2 x 2 tile block from screen offset $0508 + 2n to $0194 (ones) / $0192 (tens)
    LDA #$00                    ; ACE9
    STA LevelTensCount          ; ACEB
    LDA LevelShown              ; ACEE
    STA LevelOnes               ; ACF1
    LDA #$00                    ; ACF4
    STA LevelTens               ; ACF6
    LDA #$08                    ; ACF9
    STA BlockSource             ; ACFB
B155_ACFE:
    LDA LevelOnes               ; ACFE
    CMP #$0A                    ; AD01
    BCC B155_AD1D               ; AD03
    LDA LevelOnes               ; AD05
    SEC                         ; AD08
    SBC #$0A                    ; AD09
    STA LevelOnes               ; AD0B
    LDA LevelTens               ; AD0E
    CLC                         ; AD11
    ADC #$01                    ; AD12
    STA LevelTens               ; AD14
    DEC LevelTensCount          ; AD17
    JMP B155_ACFE               ; AD1A
B155_AD1D:
    LDA LevelOnes               ; AD1D
    STA DigitStepCount          ; AD20
    LDA DigitStepCount          ; AD23
    CMP #$00                    ; AD26
    BEQ B155_AD3D               ; AD28
B155_AD2A:
    LDA BlockSource             ; AD2A
    CLC                         ; AD2D
    ADC #$02                    ; AD2E
    STA BlockSource             ; AD30
    DEC DigitStepCount          ; AD33
    LDA DigitStepCount          ; AD36
    CMP #$00                    ; AD39
    BNE B155_AD2A               ; AD3B
B155_AD3D:
    LDA #$05                    ; AD3D
    STA BlockSource+1           ; AD3F
    LDA #$94                    ; AD42
    STA BlockTarget             ; AD44
    LDA #$01                    ; AD47
    STA BlockTarget+1           ; AD49
    LDA #$02                    ; AD4C
    STA BlockWidth              ; AD4E
    LDA #$02                    ; AD51
    STA BlockHeight             ; AD53
    LDA BlockSource             ; AD56
    STA RevealEnd               ; AD59
    LDA #$40                    ; AD5C
    STA RevealRowStride         ; AD5E
    LDA #$00                    ; AD61
    STA RevealRowStride+1       ; AD63
    LDA #$01                    ; AD66
    STA RevealRowsLeft          ; AD68
    STA RevealRowCount          ; AD6B
    JSR RevealBlockRows         ; AD6E
    LDA #$08                    ; AD71
    STA BlockSource             ; AD73
    LDA LevelTens               ; AD76
    STA DigitStepCount          ; AD79
    LDA DigitStepCount          ; AD7C
    CMP #$00                    ; AD7F
    BEQ B155_ADCA               ; AD81
B155_AD83:
    LDA BlockSource             ; AD83
    CLC                         ; AD86
    ADC #$02                    ; AD87
    STA BlockSource             ; AD89
    DEC DigitStepCount          ; AD8C
    LDA DigitStepCount          ; AD8F
    CMP #$00                    ; AD92
    BNE B155_AD83               ; AD94
    LDA #$05                    ; AD96
    STA BlockSource+1           ; AD98
    LDA #$92                    ; AD9B
    STA BlockTarget             ; AD9D
    LDA #$01                    ; ADA0
    STA BlockTarget+1           ; ADA2
    LDA #$02                    ; ADA5
    STA BlockWidth              ; ADA7
    LDA #$02                    ; ADAA
    STA BlockHeight             ; ADAC
    LDA BlockSource             ; ADAF
    STA RevealEnd               ; ADB2
    LDA #$40                    ; ADB5
    STA RevealRowStride         ; ADB7
    LDA #$00                    ; ADBA
    STA RevealRowStride+1       ; ADBC
    LDA #$01                    ; ADBF
    STA RevealRowsLeft          ; ADC1
    STA RevealRowCount          ; ADC4
    JSR RevealBlockRows         ; ADC7
B155_ADCA:
    RTS                         ; ADCA
EraseLevelDigits:
; RevealBlockRows of screen offsets $0192 and $0194 onto themselves
    LDA #$92                    ; ADCB
    STA BlockSource             ; ADCD
    LDA #$01                    ; ADD0
    STA BlockSource+1           ; ADD2
    LDA #$92                    ; ADD5
    STA BlockTarget             ; ADD7
    LDA #$01                    ; ADDA
    STA BlockTarget+1           ; ADDC
    LDA #$02                    ; ADDF
    STA BlockWidth              ; ADE1
    LDA #$02                    ; ADE4
    STA BlockHeight             ; ADE6
    LDA BlockSource             ; ADE9
    STA RevealEnd               ; ADEC
    LDA #$40                    ; ADEF
    STA RevealRowStride         ; ADF1
    LDA #$00                    ; ADF4
    STA RevealRowStride+1       ; ADF6
    LDA #$01                    ; ADF9
    STA RevealRowsLeft          ; ADFB
    STA RevealRowCount          ; ADFE
    JSR RevealBlockRows         ; AE01
    LDA #$94                    ; AE04
    STA BlockSource             ; AE06
    LDA #$01                    ; AE09
    STA BlockSource+1           ; AE0B
    LDA #$94                    ; AE0E
    STA BlockTarget             ; AE10
    LDA #$01                    ; AE13
    STA BlockTarget+1           ; AE15
    LDA #$02                    ; AE18
    STA BlockWidth              ; AE1A
    LDA #$02                    ; AE1D
    STA BlockHeight             ; AE1F
    LDA BlockSource             ; AE22
    STA RevealEnd               ; AE25
    LDA #$40                    ; AE28
    STA RevealRowStride         ; AE2A
    LDA #$00                    ; AE2D
    STA RevealRowStride+1       ; AE2F
    LDA #$01                    ; AE32
    STA RevealRowsLeft          ; AE34
    STA RevealRowCount          ; AE37
    JSR RevealBlockRows         ; AE3A
    RTS                         ; AE3D
DrawVictoryWord:
; RevealBlockRows: 6 x 2 tile steps from screen offset $04C0 to $018A; the game-complete text routine at $AC18 runs it 24 times
    LDA #$C0                    ; AE3E
    STA BlockSource             ; AE40
    LDA #$04                    ; AE43
    STA BlockSource+1           ; AE45
    LDA #$8A                    ; AE48
    STA BlockTarget             ; AE4A
    LDA #$01                    ; AE4D
    STA BlockTarget+1           ; AE4F
    LDA #$06                    ; AE52
    STA BlockWidth              ; AE54
    LDA #$02                    ; AE57
    STA BlockHeight             ; AE59
    LDA #$C6                    ; AE5C
    STA RevealEnd               ; AE5E
    LDA #$40                    ; AE61
    STA RevealRowStride         ; AE63
    LDA #$00                    ; AE66
    STA RevealRowStride+1       ; AE68
    LDA #$01                    ; AE6B
    STA RevealRowsLeft          ; AE6D
    STA RevealRowCount          ; AE70
    JSR RevealBlockRows         ; AE73
    RTS                         ; AE76
EraseVictoryWord:
; RevealBlockRows of screen offset $018A onto itself, 6 x 2 tile steps; run 12 times by $AC18
    LDA #$8A                    ; AE77
    STA BlockSource             ; AE79
    LDA #$01                    ; AE7C
    STA BlockSource+1           ; AE7E
    LDA #$8A                    ; AE81
    STA BlockTarget             ; AE83
    LDA #$01                    ; AE86
    STA BlockTarget+1           ; AE88
    LDA #$06                    ; AE8B
    STA BlockWidth              ; AE8D
    LDA #$02                    ; AE90
    STA BlockHeight             ; AE92
    LDA #$90                    ; AE95
    STA RevealEnd               ; AE97
    LDA #$40                    ; AE9A
    STA RevealRowStride         ; AE9C
    LDA #$00                    ; AE9F
    STA RevealRowStride+1       ; AEA1
    LDA #$01                    ; AEA4
    STA RevealRowsLeft          ; AEA6
    STA RevealRowCount          ; AEA9
    JSR RevealBlockRows         ; AEAC
    RTS                         ; AEAF
ApplyItem:
; caught item: 16-entry jump table by item kind $069A; every handler ends by clearing the item flag $0694
    LDA ItemKind                ; AEB0
    JSR JumpTableA              ; AEB3
; data region $2AAEB6-$2AAEBB (table): entries 0-2 (ItemNextLevel, ItemStrongBall, ItemLoseBall) of ApplyItem's jump table after JSR JumpTableA at $AEB3, indexed by ItemKind $069A = RandomByte AND #$0F (set at $D782, 0-15); not taken in recorded play
    .word ItemNextLevel         ; AEB6
    .word ItemStrongBall        ; AEB8
    .word ItemLoseBall          ; AEBA
    .word ItemExtraBall         ; AEBC
    .word ItemWidenPaddle       ; AEBE
    .word ItemLoseBall2         ; AEC0
    .word ItemShrinkPaddle      ; AEC2
; data region $2AAEC4-$2AAED5 (table): entries 7-15 (ItemFastBall ... ItemLoseBall4) of ApplyItem's jump table at $AEB6 (ItemKind 0-15, see $AEB6); not taken in recorded play
    .word ItemFastBall          ; AEC4
    .word ItemLoseLife          ; AEC6
    .word ItemSlowBall          ; AEC8
    .word ItemExtraBall2        ; AECA
    .word ItemStrongBall2       ; AECC
    .word ItemLoseBall3         ; AECE
    .word ItemExtraBall3        ; AED0
    .word ItemWidenPaddle2      ; AED2
    .word ItemLoseBall4         ; AED4
ItemNextLevel:
; item 0: below level 9, level $0600 + 1, $06C5 + 1, $06B2 = 1 and $06D8 = 1 (level ends as cleared)
    LDA Level                   ; AED6
    CMP #$09                    ; AED9
    BCS B155_AEFA               ; AEDB
    INC LevelShown              ; AEDD
    INC Level                   ; AEE0
    LDA #$01                    ; AEE3
    STA LevelCleared            ; AEE5
    LDA #$01                    ; AEE8
    STA LevelEnd                ; AEEA
    JMP B155_AEFA               ; AEED
; data region $2AAEF0-$2AAEF8 (unused): LDA #$01 / STA GameComplete $06EE / LDA #$01 / STA LevelEnd $06D8 after the JMP $AEFA at $AEED in ItemNextLevel: the level-9 test branches past it (BCS $AEFA at $AEDB) and no branch, jump or word reaches $AEF0
    .byte $A9,$01,$8D,$EE,$06,$A9,$01,$8D,$D8,$06
B155_AEFA:
    JMP B155_B032               ; AEFA
ItemStrongBall:
; item 1: ball kind $0699 = 2 (brick handlers then break any brick), $069C = 1
    LDA #$02                    ; AEFD
    STA BallKind                ; AEFF
    LDA #$01                    ; AF02
    STA StrongBall              ; AF04
    STA StrongBallShown         ; AF07
    JMP B155_B032               ; AF0A
ItemLoseBall:
; item 2: balls left $069B - 1 if not 0, redraw flag $06A5
    LDA BallsLeft               ; AF0D
    CMP #$00                    ; AF10
    BEQ B155_AF1C               ; AF12
    DEC BallsLeft               ; AF14
    LDA #$01                    ; AF17
    STA BallCountRedraw         ; AF19
B155_AF1C:
    JMP B155_B032               ; AF1C
ItemExtraBall:
; item 3: balls left $069B + 1, redraw flag $06A5
    INC BallsLeft               ; AF1F
    LDA #$01                    ; AF22
    STA BallCountRedraw         ; AF24
    JMP B155_B032               ; AF27
ItemWidenPaddle:
; item 4: paddle size $0610 + 1 (up to 4), half-width $0615 + 4, zone width $06CC + 1
    LDA PaddleSize              ; AF2A
    CMP #$04                    ; AF2D
    BEQ B155_AF40               ; AF2F
    INC PaddleSize              ; AF31
    INC ZoneWidth               ; AF34
    LDA PaddleHalfWidth         ; AF37
    CLC                         ; AF3A
    ADC #$04                    ; AF3B
    STA PaddleHalfWidth         ; AF3D
B155_AF40:
    JMP B155_B032               ; AF40
ItemLoseBall2:
; item 5: same as item 2
    LDA BallsLeft               ; AF43
    CMP #$00                    ; AF46
    BEQ B155_AF52               ; AF48
    DEC BallsLeft               ; AF4A
    LDA #$01                    ; AF4D
    STA BallCountRedraw         ; AF4F
B155_AF52:
    JMP B155_B032               ; AF52
ItemShrinkPaddle:
; item 6: paddle size $0610 - 1 (down to 0), half-width $0615 - 4, zone width $06CC - 1
    LDA PaddleSize              ; AF55
    CMP #$00                    ; AF58
    BEQ B155_AF6B               ; AF5A
    DEC PaddleSize              ; AF5C
    DEC ZoneWidth               ; AF5F
    LDA PaddleHalfWidth         ; AF62
    SEC                         ; AF65
    SBC #$04                    ; AF66
    STA PaddleHalfWidth         ; AF68
B155_AF6B:
    JMP B155_B032               ; AF6B
ItemFastBall:
; item 7: ball steps per frame $061C = 2, speed fractions $06DE/$06E0/$06E2/$06E3 = $80, $06E4/$06E5 = $60
    LDA #$02                    ; AF6E
    STA BallStepsPerFrame       ; AF70
    LDA #$80                    ; AF73
    STA BallSpeedX              ; AF75
    STA BaseSpeedX              ; AF78
    LDA #$80                    ; AF7B
    STA BallSpeedY              ; AF7D
    STA BaseSpeedY              ; AF80
    LDA #$60                    ; AF83
    STA ZoneSpeedStep           ; AF85
    STA ZoneSpeedAdjust         ; AF88
    JMP B155_B032               ; AF8B
ItemLoseLife:
; item 8: if balls are left, $069B - 1 and the level ends as a lost ball ($06EF = 1, $06D8 = 1)
    LDA #$01                    ; AF8E
    STA BallFellOut             ; AF90
    LDA BallsLeft               ; AF93
    CMP #$00                    ; AF96
    BEQ B155_AFAC               ; AF98
    DEC BallsLeft               ; AF9A
    LDA #$01                    ; AF9D
    STA BallLost                ; AF9F
    LDA #$01                    ; AFA2
    STA LevelEnd                ; AFA4
    LDA #$00                    ; AFA7
    STA StrongBallShown         ; AFA9
B155_AFAC:
    JMP B155_B032               ; AFAC
ItemSlowBall:
; item 9: $061C = 1 step per frame, speed fractions $14/$1E, $06E4/$06E5 = $10
    LDA #$01                    ; AFAF
    STA BallStepsPerFrame       ; AFB1
    LDA #$14                    ; AFB4
    STA BallSpeedX              ; AFB6
    STA BaseSpeedX              ; AFB9
    LDA #$1E                    ; AFBC
    STA BallSpeedY              ; AFBE
    STA BaseSpeedY              ; AFC1
    LDA #$10                    ; AFC4
    STA ZoneSpeedStep           ; AFC6
    STA ZoneSpeedAdjust         ; AFC9
    JMP B155_B032               ; AFCC
ItemExtraBall2:
; item 10: same as item 3
    INC BallsLeft               ; AFCF
    LDA #$01                    ; AFD2
    STA BallCountRedraw         ; AFD4
    JMP B155_B032               ; AFD7
ItemStrongBall2:
; item 11: same as item 1
    LDA #$02                    ; AFDA
    STA BallKind                ; AFDC
    LDA #$01                    ; AFDF
    STA StrongBall              ; AFE1
    STA StrongBallShown         ; AFE4
    JMP B155_B032               ; AFE7
ItemLoseBall3:
; item 12: same as item 2
    LDA BallsLeft               ; AFEA
    CMP #$00                    ; AFED
    BEQ B155_AFF9               ; AFEF
    DEC BallsLeft               ; AFF1
    LDA #$01                    ; AFF4
    STA BallCountRedraw         ; AFF6
B155_AFF9:
    JMP B155_B032               ; AFF9
ItemExtraBall3:
; item 13: same as item 3
    INC BallsLeft               ; AFFC
    LDA #$01                    ; AFFF
    STA BallCountRedraw         ; B001
    JMP B155_B032               ; B004
ItemWidenPaddle2:
; item 14: as item 4, but the final store of $0615 was never executed in the recorded runs
    LDA PaddleSize              ; B007
    CMP #$04                    ; B00A
    BEQ B155_B01D               ; B00C
    INC PaddleSize              ; B00E
    INC ZoneWidth               ; B011
    LDA PaddleHalfWidth         ; B014
    CLC                         ; B017
    ADC #$04                    ; B018
; data region $2AB01A-$2AB01C (code): bank 155 $B01A-$B01D: reached from the fall-through of ADC $B018
    STA PaddleHalfWidth         ; B01A
B155_B01D:
    JMP B155_B032               ; B01D
ItemLoseBall4:
; item 15: same as item 2
    LDA BallsLeft               ; B020
    CMP #$00                    ; B023
    BEQ B155_B02F               ; B025
    DEC BallsLeft               ; B027
    LDA #$01                    ; B02A
    STA BallCountRedraw         ; B02C
B155_B02F:
    JMP B155_B032               ; B02F
B155_B032:
    LDA #$00                    ; B032
    STA ItemActive              ; B034
    RTS                         ; B037
BounceBallOffPaddle:
; unless latched ($06C4): splits the paddle into zones $0700-$0709 ($06CC wide), sets the ball speeds $06DE/$06E0 by the zone the ball X is in, direction $061E = 1, latch, sound $11
    LDA BounceLatch             ; B038
    BEQ B155_B040               ; B03B
    JMP BounceBallOffPaddleDone ; B03D
B155_B040:
    JSR SetPaddleBox            ; B040
    LDA ZoneSpeedStep           ; B043
    STA ZoneSpeedAdjust         ; B046
    LDY #$00                    ; B049
    LDA PaddleX                 ; B04B
    SEC                         ; B04E
    SBC PaddleHalfWidth         ; B04F
    STA PaddleZones,Y           ; B052
    STA ZoneEdge                ; B055
B155_B058:
    LDA ZoneEdge                ; B058
    CLC                         ; B05B
    ADC ZoneWidth               ; B05C
    STA ZoneEdge                ; B05F
    STA PaddleZones,Y           ; B062
    INY                         ; B065
    TYA                         ; B066
    CMP #$0A                    ; B067
    BCC B155_B058               ; B069
    LDA BallX                   ; B06B
    CMP PaddleZones             ; B06E
    BCC B155_B0A1               ; B071
    LDA BallX                   ; B073
    CMP PaddleZones+1           ; B076
    BCS B155_B0A1               ; B079
    LDA BaseSpeedX              ; B07B
    CLC                         ; B07E
    ADC ZoneSpeedAdjust         ; B07F
    STA BallSpeedX              ; B082
    LDA BaseSpeedY              ; B085
    SEC                         ; B088
    SBC ZoneSpeedAdjust         ; B089
    STA BallSpeedY              ; B08C
    LDA #$01                    ; B08F
    STA BallDirection           ; B091
    LDA #$01                    ; B094
    STA BounceLatch             ; B096
    LDA #$11                    ; B099
    STA SndRequest              ; B09B
    JMP BounceBallOffPaddleDone ; B09E
B155_B0A1:
    LDA ZoneSpeedAdjust         ; B0A1
    LSR A                       ; B0A4
    STA ZoneSpeedAdjust         ; B0A5
    LDA BallX                   ; B0A8
    CMP PaddleZones+1           ; B0AB
    BCC B155_B0DE               ; B0AE
    LDA BallX                   ; B0B0
    CMP PaddleZones+2           ; B0B3
    BCS B155_B0DE               ; B0B6
    LDA BaseSpeedX              ; B0B8
    CLC                         ; B0BB
    ADC ZoneSpeedAdjust         ; B0BC
    STA BallSpeedX              ; B0BF
    LDA BaseSpeedY              ; B0C2
    SEC                         ; B0C5
    SBC ZoneSpeedAdjust         ; B0C6
    STA BallSpeedY              ; B0C9
    LDA #$01                    ; B0CC
    STA BallDirection           ; B0CE
    LDA #$01                    ; B0D1
    STA BounceLatch             ; B0D3
    LDA #$11                    ; B0D6
    STA SndRequest              ; B0D8
    JMP BounceBallOffPaddleDone ; B0DB
B155_B0DE:
    LDA ZoneSpeedAdjust         ; B0DE
    LSR A                       ; B0E1
    STA ZoneSpeedAdjust         ; B0E2
    LDA BallX                   ; B0E5
    CMP PaddleZones+2           ; B0E8
    BCC B155_B11B               ; B0EB
    LDA BallX                   ; B0ED
    CMP PaddleZones+3           ; B0F0
    BCS B155_B11B               ; B0F3
    LDA BaseSpeedX              ; B0F5
    CLC                         ; B0F8
    ADC ZoneSpeedAdjust         ; B0F9
    STA BallSpeedX              ; B0FC
    LDA BaseSpeedY              ; B0FF
    SEC                         ; B102
    SBC ZoneSpeedAdjust         ; B103
    STA BallSpeedY              ; B106
    LDA #$01                    ; B109
    STA BallDirection           ; B10B
    LDA #$01                    ; B10E
    STA BounceLatch             ; B110
    LDA #$11                    ; B113
    STA SndRequest              ; B115
    JMP BounceBallOffPaddleDone ; B118
B155_B11B:
    LDA ZoneSpeedAdjust         ; B11B
    LSR A                       ; B11E
    STA ZoneSpeedAdjust         ; B11F
    LDA BallX                   ; B122
    CMP PaddleZones+3           ; B125
    BCC B155_B158               ; B128
    LDA BallX                   ; B12A
    CMP PaddleZones+4           ; B12D
    BCS B155_B158               ; B130
    LDA BaseSpeedX              ; B132
    SEC                         ; B135
    SBC ZoneSpeedAdjust         ; B136
    STA BallSpeedX              ; B139
    LDA BaseSpeedY              ; B13C
    CLC                         ; B13F
    ADC ZoneSpeedAdjust         ; B140
    STA BallSpeedY              ; B143
    LDA #$01                    ; B146
    STA BallDirection           ; B148
    LDA #$01                    ; B14B
    STA BounceLatch             ; B14D
    LDA #$11                    ; B150
    STA SndRequest              ; B152
    JMP BounceBallOffPaddleDone ; B155
B155_B158:
    LDA BallX                   ; B158
    CMP PaddleZones+4           ; B15B
    BCC B155_B18E               ; B15E
    LDA BallX                   ; B160
    CMP PaddleZones+5           ; B163
    BCS B155_B18E               ; B166
    LDA BaseSpeedX              ; B168
    SEC                         ; B16B
    SBC ZoneSpeedAdjust         ; B16C
    STA BallSpeedX              ; B16F
    LDA BaseSpeedY              ; B172
    CLC                         ; B175
    ADC ZoneSpeedAdjust         ; B176
    STA BallSpeedY              ; B179
    LDA #$01                    ; B17C
    STA BallDirection           ; B17E
    LDA #$01                    ; B181
    STA BounceLatch             ; B183
    LDA #$11                    ; B186
    STA SndRequest              ; B188
    JMP BounceBallOffPaddleDone ; B18B
B155_B18E:
    LDA ZoneSpeedAdjust         ; B18E
    ASL A                       ; B191
    STA ZoneSpeedAdjust         ; B192
    LDA BallX                   ; B195
    CMP PaddleZones+5           ; B198
    BCC B155_B1CB               ; B19B
    LDA BallX                   ; B19D
    CMP PaddleZones+6           ; B1A0
    BCS B155_B1CB               ; B1A3
    LDA BaseSpeedX              ; B1A5
    CLC                         ; B1A8
    ADC ZoneSpeedAdjust         ; B1A9
    STA BallSpeedX              ; B1AC
    LDA BaseSpeedY              ; B1AF
    SEC                         ; B1B2
    SBC ZoneSpeedAdjust         ; B1B3
    STA BallSpeedY              ; B1B6
    LDA #$00                    ; B1B9
    STA BallDirection           ; B1BB
    LDA #$01                    ; B1BE
    STA BounceLatch             ; B1C0
    LDA #$11                    ; B1C3
    STA SndRequest              ; B1C5
    JMP BounceBallOffPaddleDone ; B1C8
B155_B1CB:
    LDA ZoneSpeedAdjust         ; B1CB
    ASL A                       ; B1CE
    STA ZoneSpeedAdjust         ; B1CF
    LDA BallX                   ; B1D2
    CMP PaddleZones+7           ; B1D5
    BCC B155_B208               ; B1D8
    LDA BallX                   ; B1DA
    CMP PaddleZones+8           ; B1DD
    BCS B155_B208               ; B1E0
    LDA BaseSpeedX              ; B1E2
    CLC                         ; B1E5
    ADC ZoneSpeedAdjust         ; B1E6
    STA BallSpeedX              ; B1E9
    LDA BaseSpeedY              ; B1EC
    SEC                         ; B1EF
    SBC ZoneSpeedAdjust         ; B1F0
    STA BallSpeedY              ; B1F3
    LDA #$00                    ; B1F6
    STA BallDirection           ; B1F8
    LDA #$01                    ; B1FB
    STA BounceLatch             ; B1FD
    LDA #$11                    ; B200
    STA SndRequest              ; B202
    JMP BounceBallOffPaddleDone ; B205
B155_B208:
    LDA ZoneSpeedAdjust         ; B208
    ASL A                       ; B20B
    STA ZoneSpeedAdjust         ; B20C
    LDA BallX                   ; B20F
    CMP PaddleZones+8           ; B212
    BCC BounceBallOffPaddleDone ; B215
    LDA BallX                   ; B217
    CMP PaddleZones+9           ; B21A
    BEQ B155_B227               ; B21D
    LDA BallX                   ; B21F
    CMP PaddleZones+9           ; B222
    BCS BounceBallOffPaddleDone ; B225
B155_B227:
    LDA BaseSpeedX              ; B227
    CLC                         ; B22A
    ADC ZoneSpeedAdjust         ; B22B
    STA BallSpeedX              ; B22E
    LDA BaseSpeedY              ; B231
    SEC                         ; B234
    SBC ZoneSpeedAdjust         ; B235
    STA BallSpeedY              ; B238
    LDA #$00                    ; B23B
    STA BallDirection           ; B23D
    LDA #$01                    ; B240
    STA BounceLatch             ; B242
    LDA #$11                    ; B245
    STA SndRequest              ; B247
    JMP BounceBallOffPaddleDone ; B24A
BounceBallOffPaddleDone:
; the RTS that ends BounceBallOffPaddle; each zone branch jumps here after setting the speeds, latch $06C4 and sound $11
    RTS                         ; B24D
RearmPaddleBounce:
; clears the latch $06C4 once ball Y + 6 is above the paddle Y $0614
    LDA BallY                   ; B24E
    CLC                         ; B251
    ADC #$06                    ; B252
    CLC                         ; B254
    STA BallBottomY             ; B255
    LDA BallBottomY             ; B258
    CMP PaddleY                 ; B25B
    BCS B155_B265               ; B25E
    LDA #$00                    ; B260
    STA BounceLatch             ; B262
B155_B265:
    RTS                         ; B265
PauseGame:
; Start: sound $15, then until Start again draws sprite $25 at $80/$70, blinking ($06D6/$06D7)
    LDA PadPressed              ; B266
    AND #$10                    ; B268
    BNE B155_B26F               ; B26A
    JMP B155_B2CE               ; B26C
B155_B26F:
    LDA #$15                    ; B26F
    STA SndRequest              ; B271
    LDA #$01                    ; B274
    STA PauseSpriteOn           ; B276
    JSR JmpClrACTFun            ; B279
    JSR EndFrame                ; B27C
B155_B27F:
    JSR JmpReadPadsTwice        ; B27F
    JSR JmpClrACTFun            ; B282
    LDA PadPressed              ; B285
    AND #$10                    ; B287
    BNE B155_B2C9               ; B289
    LDA PauseSpriteOn           ; B28B
    CMP #$01                    ; B28E
    BNE B155_B2A6               ; B290
    INC PauseBlinkOn            ; B292
    LDA PauseBlinkOn            ; B295
    CMP #$40                    ; B298
    BNE B155_B2BA               ; B29A
    LDA #$00                    ; B29C
    STA PauseBlinkOn            ; B29E
    LDA #$00                    ; B2A1
    STA PauseSpriteOn           ; B2A3
B155_B2A6:
    INC PauseBlinkOff           ; B2A6
    LDA PauseBlinkOff           ; B2A9
    CMP #$20                    ; B2AC
    BNE B155_B2C3               ; B2AE
    LDA #$00                    ; B2B0
    STA PauseBlinkOff           ; B2B2
    LDA #$01                    ; B2B5
    STA PauseSpriteOn           ; B2B7
B155_B2BA:
    LDA #$25                    ; B2BA
    LDX #$80                    ; B2BC
    LDY #$70                    ; B2BE
    JSR DrawSpriteAt            ; B2C0
B155_B2C3:
    JSR EndFrame                ; B2C3
    JMP B155_B27F               ; B2C6
B155_B2C9:
    LDA #$15                    ; B2C9
    STA SndRequest              ; B2CB
B155_B2CE:
    RTS                         ; B2CE
; data region $2AB2CF-$2AB315 (unused): bank 155 $B2CF-$B315: the first 71 bytes of the routine at $B2CF (LDA $06D2 / CMP #$01 / BEQ $B313 / INC $06D3 / LDA $06D3 / CMP #$08 / BNE $B2F4 / LDA #$00 / STA $06D3 / INC $06D4 / LDA $06D4 / CMP #$03 / BNE $B2F4 / LDA #$00 ...), which steps a 3-frame animation every 8 frames ($06D3/$06D4), draws two sprites from the tables $B41B/$B41E at X $06D0/$06D1, Y $C0 with JSR $E997 and moves them left, or draws sprite $24 at ($80,$70) once $06D2 is 1 (BEQ $B313); nothing reaches it: it follows the RTS at $B2CE, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 150-157 gives $B2CF or any of the 26 instruction addresses after it up to $B313; the read flags in the log are only the discarded read after the RTS at $B2CE ($B2CF) and the discarded read of the page-crossing BNE at $B3BC ($B315); the bytes after it are noted at $B316
    .byte $AD,$D2,$06,$C9,$01,$F0,$3D,$EE,$D3,$06,$AD,$D3,$06,$C9,$08,$D0
    .byte $14,$A9,$00,$8D,$D3,$06,$EE,$D4,$06,$AD,$D4,$06,$C9,$03,$D0,$05
    .byte $A9,$00,$8D,$D4,$06,$AC,$D4,$06,$B9,$1B,$B4,$AE,$D0,$06,$A0,$C0
    .byte $20,$97,$E9,$AC,$D4,$06,$B9,$1E,$B4,$AE,$D1,$06,$A0,$C0,$20,$97
    .byte $E9,$4C,$1F,$B3,$AC,$D7,$06
; data region $2AB316-$2AB33D (unused): rest of the routine at $B2CF that nothing calls (from $B316 to its RTS at $B33D): it moves two sprites from the tables $B41B/$B41E left along Y = $C0 (frame step every 8 frames in $06D3/$06D4, DrawSpriteAt $E997) and draws sprite $24 at $80,$70 once $06D2 is set; no JSR/JMP operand, word or immediate pair for $B2CF in banks 154-157, and its variables $06D0-$06D4 are otherwise only cleared
    .byte $A9,$24,$A2,$80,$A0,$70,$20,$97,$E9,$AD,$D1,$06,$38,$E9,$01,$8D
    .byte $D1,$06,$AD,$D0,$06,$38,$E9,$01,$8D,$D0,$06,$AD,$D0,$06,$C9,$01
    .byte $B0,$05,$A9,$01,$8D,$D2,$06,$60
FillTopRowsWithBlock:
; QueueScreenBlockVars of the 2 x 2 block at screen offset $0344 to offsets $00-$1C, two per frame
    LDA #$00                    ; B33E
    STA BlockTarget             ; B340
    LDA #$00                    ; B343
    STA BlockTarget+1           ; B345
    LDA #$44                    ; B348
    STA BlockSource             ; B34A
    LDA #$03                    ; B34D
    STA BlockSource+1           ; B34F
    LDA #$02                    ; B352
    STA BlockWidth              ; B354
    LDA #$02                    ; B357
    STA BlockHeight             ; B359
B155_B35C:
    JSR QueueScreenBlockVars    ; B35C
    INC TopRowsStep             ; B35F
    LDA TopRowsStep             ; B362
    CMP #$02                    ; B365
    BNE B155_B371               ; B367
    LDA #$00                    ; B369
    STA TopRowsStep             ; B36B
    JSR EndFrame                ; B36E
B155_B371:
    LDA BlockTarget             ; B371
    CMP #$1C                    ; B374
    BCS B155_B398               ; B376
    LDA #$02                    ; B378
    STA WordOperand             ; B37A
    LDA #$00                    ; B37D
    STA WordOperand+1           ; B37F
    LDA BlockTarget             ; B382
    CLC                         ; B385
    ADC WordOperand             ; B386
    STA BlockTarget             ; B389
    LDA BlockTarget+1           ; B38C
    ADC WordOperand+1           ; B38F
    STA BlockTarget+1           ; B392
    JMP B155_B35C               ; B395
B155_B398:
    LDA #$C1                    ; B398
    STA BlockTarget             ; B39A
    LDA #$00                    ; B39D
    STA BlockTarget+1           ; B39F
    LDA #$02                    ; B3A2
    STA BlockWidth              ; B3A4
    LDA #$01                    ; B3A7
    STA BlockHeight             ; B3A9
    LDA #$02                    ; B3AC
    STA WordOperand             ; B3AE
    LDA #$00                    ; B3B1
    STA WordOperand+1           ; B3B3
    RTS                         ; B3B6
DrawLevelNumber:
; when $06C6 is set: level $06C5 as two DrawDigit digits at $034E/$034F
    LDA LevelRedraw             ; B3B7
    CMP #$01                    ; B3BA
    BNE B155_B415               ; B3BC
    LDA LevelShown              ; B3BE
    STA LevelDigitOnes          ; B3C1
    LDA #$00                    ; B3C4
    STA LevelDigitTens          ; B3C6
B155_B3C9:
    LDA LevelDigitOnes          ; B3C9
    CMP #$0A                    ; B3CC
    BCC B155_B3E5               ; B3CE
    LDA LevelDigitOnes          ; B3D0
    SEC                         ; B3D3
    SBC #$0A                    ; B3D4
    STA LevelDigitOnes          ; B3D6
    LDA LevelDigitTens          ; B3D9
    CLC                         ; B3DC
    ADC #$01                    ; B3DD
    STA LevelDigitTens          ; B3DF
    JMP B155_B3C9               ; B3E2
B155_B3E5:
    LDA LevelDigitOnes          ; B3E5
    STA BlockSource             ; B3E8
    LDA #$00                    ; B3EB
    STA BlockSource+1           ; B3ED
    LDA #$4F                    ; B3F0
    STA BlockTarget             ; B3F2
    LDA #$03                    ; B3F5
    STA BlockTarget+1           ; B3F7
    JSR DrawDigit               ; B3FA
    LDA LevelDigitTens          ; B3FD
    STA BlockSource             ; B400
    LDA #$00                    ; B403
    STA BlockSource+1           ; B405
    LDA #$4E                    ; B408
    STA BlockTarget             ; B40A
    LDA #$03                    ; B40D
    STA BlockTarget+1           ; B40F
    JSR DrawDigit               ; B412
B155_B415:
    LDA #$00                    ; B415
    STA LevelRedraw             ; B417
    RTS                         ; B41A
; data region $2AB41B-$2AB41B (unused): bank 155 $B41B: entry 0 ($1E) of the 3-byte sprite table at $B41B, read only by LDA $B41B,Y at $B2F7 (Y = $06D4, 0-2: reset at 3 by CMP #$03 at $B2EB) in the routine $B2CF, which nothing reaches (noted at $B2CF); no other operand, pointer word or lo/hi immediate pair in banks 150-157 gives $B41B; the read flag in the log is only the discarded read after the RTS at $B41A; entries 1-2 and the table $B41E are noted at $B41C
    .byte $1E
; data region $2AB41C-$2AB420 (unused): entries 1-2 of the sprite table $B41B ($1F, $20) and the table $B41E ($21-$23), read only by LDA $B41B,Y / LDA $B41E,Y at $B2F7/$B305 (Y = $06D4, 0-2) in the uncalled routine $B2CF; the byte $B41B itself is only the 6502's dummy read after the RTS at $B41A
    .byte $1F,$20,$21,$22,$23
DrawScore:
; when $06AC is set: carries the score digits $06A6-$06AB, then six DrawDigit digits at $0358-$035D
    LDA ScoreRedraw             ; B421
    CMP #$01                    ; B424
    BNE B155_B499               ; B426
    JSR EndFrame                ; B428
    LDA #$00                    ; B42B
    STA ScoreDigitIndex         ; B42D
    LDA #$05                    ; B430
    STA ScoreDigitColumn        ; B432
B155_B435:
    LDY ScoreDigitIndex         ; B435
    LDA ScoreDigits,Y           ; B438
    CMP #$0A                    ; B43B
    BCC B155_B460               ; B43D
    LDY ScoreDigitIndex         ; B43F
    LDA ScoreDigits,Y           ; B442
    SEC                         ; B445
    SBC #$0A                    ; B446
    STA ScoreDigits,Y           ; B448
    INC ScoreDigitIndex         ; B44B
    LDY ScoreDigitIndex         ; B44E
    LDA ScoreDigits,Y           ; B451
    CLC                         ; B454
    ADC #$01                    ; B455
    STA ScoreDigits,Y           ; B457
    DEC ScoreDigitIndex         ; B45A
    JMP B155_B435               ; B45D
B155_B460:
    LDY ScoreDigitIndex         ; B460
    LDA ScoreDigits,Y           ; B463
    STA BlockSource             ; B466
    LDA #$00                    ; B469
    STA BlockSource+1           ; B46B
    LDA ScoreDigitColumn        ; B46E
    CLC                         ; B471
    ADC #$58                    ; B472
    STA BlockTarget             ; B474
    LDA #$03                    ; B477
    STA BlockTarget+1           ; B479
    LDA #$01                    ; B47C
    STA BlockWidth              ; B47E
    LDA #$02                    ; B481
    STA BlockHeight             ; B483
    JSR DrawDigit               ; B486
    DEC ScoreDigitColumn        ; B489
    LDA ScoreDigitIndex         ; B48C
    CMP #$04                    ; B48F
    BCS B155_B499               ; B491
    INC ScoreDigitIndex         ; B493
    JMP B155_B435               ; B496
B155_B499:
    LDA #$00                    ; B499
    STA ScoreRedraw             ; B49B
    RTS                         ; B49E
    .incbin "baserom.bin", $2AB49F, $0B61   ; 0% read by CPU
