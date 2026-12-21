; Smart Monkey -- bank $0E1, file $1C2000-$1C3FFF, CPU $A000-$BFFF
; code 3652 bytes, CPU data 62, graphics 0, untouched 4589
.segment "BANK_0E1"

; data region $1C2000-$1C2000 (unused): bank 0E1 $A000: bank ID byte, the bank's number in the module in 8 KB units ($01; banks 0E4-0E7 hold $04-$07, 0EC $0C, 0EE $0E, 0EF $0F at their first byte); nothing reads it
    .byte $01
CheckShot1HitsFox:
; shot 1 ($0746/$0747) within 8 px of fox X $071A,X and 0-16 px above its Y $071E,X while the fox can be hit ($0736,X): shot removed (X $E0), fox starts falling ($0732, sprite $11, timer $073E = $20, $0742), points display $076A,X at the fox, sound $11
    LDA FoxX,X                  ; A001
    SEC                         ; A004
    SBC #$08                    ; A005
    STA WorkB4                  ; A007
    LDA FoxX,X                  ; A009
    CLC                         ; A00C
    ADC #$08                    ; A00D
    STA HitBandRight            ; A00F
    LDA Shot1X                  ; A011
    CMP WorkB4                  ; A014
    BCC B0E1_A073               ; A016
    CMP HitBandRight            ; A018
    BCS B0E1_A073               ; A01A
    LDA FoxY,X                  ; A01C
    SEC                         ; A01F
    SBC #$10                    ; A020
    STA HitBandTop              ; A022
    LDA Shot1Y                  ; A024
    CMP HitBandTop              ; A027
    BCC B0E1_A073               ; A029
    CMP FoxY,X                  ; A02B
    BCS B0E1_A073               ; A02E
    LDA FoxClimbing,X           ; A030
    BEQ B0E1_A073               ; A033
    LDA #$E0                    ; A035
    STA Shot1X                  ; A037
    LDA #$00                    ; A03A
    STA Shot1Active             ; A03C
    STA FoxClimbing,X           ; A03F
    LDA #$01                    ; A042
    STA FoxWalking,X            ; A044
    LDA #$11                    ; A047
    STA FoxSprite,X             ; A049
    LDA #$20                    ; A04C
    STA FoxHitWait,X            ; A04E
    LDA #$01                    ; A051
    STA FoxHit,X                ; A053
    LDA #$00                    ; A056
    STA FoxActive,X             ; A058
    LDA #$50                    ; A05B
    STA ComboTimer,X            ; A05D
    LDA FoxX,X                  ; A060
    STA ComboX,X                ; A063
    LDA FoxY,X                  ; A066
    SBC #$08                    ; A069
    STA ComboY,X                ; A06B
    LDA #$11                    ; A06E
    STA SndRequest              ; A070
B0E1_A073:
    RTS                         ; A073
CheckShot2HitsFox:
; the same as CheckShot1HitsFox for shot 2 ($0748/$0749, $074B)
    LDA FoxX,X                  ; A074
    SEC                         ; A077
    SBC #$08                    ; A078
    STA WorkB4                  ; A07A
    LDA FoxX,X                  ; A07C
    CLC                         ; A07F
    ADC #$08                    ; A080
    STA HitBandRight            ; A082
    LDA Shot2X                  ; A084
    CMP WorkB4                  ; A087
    BCC B0E1_A0E8               ; A089
    CMP HitBandRight            ; A08B
    BCS B0E1_A0E8               ; A08D
    LDA FoxY,X                  ; A08F
    SEC                         ; A092
    SBC #$10                    ; A093
    STA HitBandTop              ; A095
    LDA Shot2Y                  ; A097
    CMP HitBandTop              ; A09A
    BCC B0E1_A0E8               ; A09C
    CMP FoxY,X                  ; A09E
    BCS B0E1_A0E8               ; A0A1
    LDA FoxClimbing,X           ; A0A3
    BEQ B0E1_A073               ; A0A6
    LDA #$E0                    ; A0A8
    STA Shot2X                  ; A0AA
    LDA #$00                    ; A0AD
    STA Shot2Active             ; A0AF
    LDA #$00                    ; A0B2
    STA FoxClimbing,X           ; A0B4
    LDA #$01                    ; A0B7
    STA FoxWalking,X            ; A0B9
    LDA #$11                    ; A0BC
    STA FoxSprite,X             ; A0BE
    LDA #$20                    ; A0C1
    STA FoxHitWait,X            ; A0C3
    LDA #$01                    ; A0C6
    STA FoxHit,X                ; A0C8
    LDA #$00                    ; A0CB
    STA FoxActive,X             ; A0CD
    LDA #$50                    ; A0D0
    STA ComboTimer,X            ; A0D2
    LDA FoxX,X                  ; A0D5
    STA ComboX,X                ; A0D8
    LDA FoxY,X                  ; A0DB
    SBC #$08                    ; A0DE
    STA ComboY,X                ; A0E0
    LDA #$11                    ; A0E3
    STA SndRequest              ; A0E5
B0E1_A0E8:
    RTS                         ; A0E8
CheckShotsTouchFox:
; AbsDiffBA of each shot against the fox X and Y+8: a touch sets that shot's falling flag ($07D9 shot 1, $07DA shot 2) with sound $1E
    LDA Shot1X                  ; A0E9
    STA DiffA                   ; A0EC
    LDA FoxX,X                  ; A0EE
    STA DiffB                   ; A0F1
    JSR AbsDiffBA               ; A0F3
    LDA DiffResult              ; A0F6
    CMP #$07                    ; A0F9
    BCS B0E1_A121               ; A0FB
    LDA Shot1Y                  ; A0FD
    STA DiffA                   ; A100
    LDA FoxY,X                  ; A102
    CLC                         ; A105
    ADC #$08                    ; A106
    STA DiffB                   ; A108
    JSR AbsDiffBA               ; A10A
    LDA DiffResult              ; A10D
    CMP #$08                    ; A110
    BCS B0E1_A121               ; A112
    LDA #$1E                    ; A114
    STA SndRequest              ; A116
    LDA #$01                    ; A119
    STA Shot1Falling            ; A11B
    JMP B0E1_A156               ; A11E
B0E1_A121:
    LDA Shot2X                  ; A121
    STA DiffA                   ; A124
    LDA FoxX,X                  ; A126
    STA DiffB                   ; A129
    JSR AbsDiffBA               ; A12B
    LDA DiffResult              ; A12E
    CMP #$08                    ; A131
    BCS B0E1_A156               ; A133
    LDA Shot2Y                  ; A135
    STA DiffA                   ; A138
    LDA FoxY,X                  ; A13A
    CLC                         ; A13D
    ADC #$08                    ; A13E
    STA DiffB                   ; A140
    JSR AbsDiffBA               ; A142
    LDA DiffResult              ; A145
    CMP #$08                    ; A148
    BCS B0E1_A156               ; A14A
    LDA #$1E                    ; A14C
    STA SndRequest              ; A14E
    LDA #$01                    ; A151
    STA Shot2Falling            ; A153
B0E1_A156:
    RTS                         ; A156
CheckDroppedItemHitsFox:
; dropped item $0788/$0789 within 8 px X and 16 px Y of a fox that can be hit: SetComboPointsSprite, hit count $0604 + 1, the fox starts falling (as CheckShot1HitsFox), sound $1E
    LDA FoxX,X                  ; A157
    STA DiffA                   ; A15A
    LDA ItemX                   ; A15C
    STA DiffB                   ; A15F
    JSR AbsDiffBA               ; A161
    LDA DiffResult              ; A164
    CMP #$08                    ; A167
    BCS B0E1_A1BC               ; A169
    LDA FoxY,X                  ; A16B
    STA DiffA                   ; A16E
    LDA ItemY                   ; A170
    STA DiffB                   ; A173
    JSR AbsDiffBA               ; A175
    LDA DiffResult              ; A178
    CMP #$10                    ; A17B
    BCS B0E1_A1BC               ; A17D
    LDA FoxClimbing,X           ; A17F
    BEQ B0E1_A1BC               ; A182
    JSR SetComboPointsSprite    ; A184
    INC ComboHitCount           ; A187
    LDA #$00                    ; A18A
    STA FoxClimbing,X           ; A18C
    STA FoxActive,X             ; A18F
    LDA #$01                    ; A192
    STA FoxWalking,X            ; A194
    STA FoxHit,X                ; A197
    LDA #$11                    ; A19A
    STA FoxSprite,X             ; A19C
    LDA #$20                    ; A19F
    STA FoxHitWait,X            ; A1A1
    LDA #$50                    ; A1A4
    STA ComboTimer,X            ; A1A6
    LDA FoxX,X                  ; A1A9
    STA ComboX,X                ; A1AC
    LDA FoxY,X                  ; A1AF
    SBC #$08                    ; A1B2
    STA ComboY,X                ; A1B4
    LDA #$1E                    ; A1B7
    STA SndRequest              ; A1B9
B0E1_A1BC:
    RTS                         ; A1BC
SetComboPointsSprite:
; points sprite $0766,X = $2D, $2E, $2F or $48 for the hit count $0604 = 0, 1, 2 or more
    LDA ComboHitCount           ; A1BD
    BEQ B0E1_A1D2               ; A1C0
    CMP #$01                    ; A1C2
    BEQ B0E1_A1DA               ; A1C4
    CMP #$02                    ; A1C6
    BEQ B0E1_A1E2               ; A1C8
    LDA #$48                    ; A1CA
    STA ComboSprite,X           ; A1CC
    JMP B0E1_A1E7               ; A1CF
B0E1_A1D2:
    LDA #$2D                    ; A1D2
    STA ComboSprite,X           ; A1D4
    JMP B0E1_A1E7               ; A1D7
B0E1_A1DA:
    LDA #$2E                    ; A1DA
    STA ComboSprite,X           ; A1DC
    JMP B0E1_A1E7               ; A1DF
B0E1_A1E2:
    LDA #$2F                    ; A1E2
    STA ComboSprite,X           ; A1E4
B0E1_A1E7:
    RTS                         ; A1E7
CheckLadderFoxesCatchPlayer:
; monkey Y $0709 in the band of a ladder fox ($43-$4F, $60-$6F, $80-$8F, $A0-$AF) that is there ($0605 >= 4..1) and active ($0765/$0761/$075D/$0759 = 0): hit ($070B = 1, timer $070C = $40, sprite 2, sound $1A)
    LDA PlayerY                 ; A1E8
    CMP #$43                    ; A1EB
    BCC B0E1_A26C               ; A1ED
    CMP #$50                    ; A1EF
    BCS B0E1_A202               ; A1F1
    LDA LadderFoxCount          ; A1F3
    CMP #$04                    ; A1F6
    BCC B0E1_A202               ; A1F8
    LDA LadderFox4Hidden        ; A1FA
    BNE B0E1_A202               ; A1FD
    JMP B0E1_A24D               ; A1FF
B0E1_A202:
    LDA PlayerY                 ; A202
    CMP #$60                    ; A205
    BCC B0E1_A26C               ; A207
    CMP #$70                    ; A209
    BCS B0E1_A21C               ; A20B
    LDA LadderFoxCount          ; A20D
    CMP #$03                    ; A210
    BCC B0E1_A21C               ; A212
    LDA LadderFox3Hidden        ; A214
    BNE B0E1_A21C               ; A217
    JMP B0E1_A24D               ; A219
B0E1_A21C:
    LDA PlayerY                 ; A21C
    CMP #$80                    ; A21F
    BCC B0E1_A26C               ; A221
    CMP #$90                    ; A223
    BCS B0E1_A236               ; A225
    LDA LadderFoxCount          ; A227
    CMP #$02                    ; A22A
    BCC B0E1_A236               ; A22C
    LDA LadderFox2Hidden        ; A22E
    BNE B0E1_A236               ; A231
    JMP B0E1_A24D               ; A233
B0E1_A236:
    LDA PlayerY                 ; A236
    CMP #$A0                    ; A239
    BCC B0E1_A26C               ; A23B
    CMP #$B0                    ; A23D
    BCS B0E1_A26C               ; A23F
    LDA LadderFoxCount          ; A241
    CMP #$01                    ; A244
    BCC B0E1_A26C               ; A246
    LDA LadderFox1Hidden        ; A248
    BNE B0E1_A26C               ; A24B
B0E1_A24D:
    LDA #$00                    ; A24D
    STA PlayerVisible           ; A24F
    STA PlayerInputOn           ; A252
    STA ItemCarried             ; A255
    LDA #$01                    ; A258
    STA PlayerHit               ; A25A
    LDA #$40                    ; A25D
    STA PlayerHitTimer          ; A25F
    LDA #$02                    ; A262
    STA PlayerSprite            ; A264
    LDA #$1A                    ; A267
    STA SndRequest              ; A269
B0E1_A26C:
    RTS                         ; A26C
CheckFoxThrowHitsPlayer:
; throw X (UpdateFoxThrows): within 8 px of the monkey X; at throw Y + $0A = monkey Y it bounces (Y speed $07CE = -2, sound $1F, writes $0722); else within 8 px of monkey Y + 6 the monkey is hit and the throw ends
    LDA ThrowX,X                ; A26D
    STA DiffA                   ; A270
    LDA PlayerX                 ; A272
    STA DiffB                   ; A275
    JSR AbsDiffBA               ; A277
    LDA DiffResult              ; A27A
    CMP #$08                    ; A27D
    BCS B0E1_A2E3               ; A27F
    LDA ThrowY,X                ; A281
    CLC                         ; A284
    ADC #$0A                    ; A285
    CMP PlayerY                 ; A287
    BNE B0E1_A29E               ; A28A
    LDA #$FE                    ; A28C
    STA ThrowSpeedY,X           ; A28E
    LDA #$0C                    ; A291
    STA FoxSprite               ; A293
    LDA #$1F                    ; A296
    STA SndRequest              ; A298
    JMP B0E1_A2E3               ; A29B
B0E1_A29E:
    LDA ThrowY,X                ; A29E
    STA DiffA                   ; A2A1
    LDA PlayerY                 ; A2A3
    CLC                         ; A2A6
    ADC #$06                    ; A2A7
    STA DiffB                   ; A2A9
    JSR AbsDiffBA               ; A2AB
    LDA DiffResult              ; A2AE
    CMP #$09                    ; A2B1
    BCS B0E1_A2E3               ; A2B3
    LDA #$20                    ; A2B5
    STA SplashTimer,X           ; A2B7
    LDA #$FE                    ; A2BA
    STA ThrowSpeedY,X           ; A2BC
    LDA #$00                    ; A2BF
    STA ThrowActive,X           ; A2C1
    LDA #$00                    ; A2C4
    STA PlayerVisible           ; A2C6
    STA PlayerInputOn           ; A2C9
    STA ItemCarried             ; A2CC
    LDA #$01                    ; A2CF
    STA PlayerHit               ; A2D1
    LDA #$40                    ; A2D4
    STA PlayerHitTimer          ; A2D6
    LDA #$02                    ; A2D9
    STA PlayerSprite            ; A2DB
    LDA #$1A                    ; A2DE
    STA SndRequest              ; A2E0
B0E1_A2E3:
    RTS                         ; A2E3
UpdateFallingRock:
; MoveFallingRock, then rock sprite $0776 at $0777/$0778
    JSR MoveFallingRock         ; A2E4
    LDA #$00                    ; A2E7
    STA Addr8000Bank            ; A2E9
    JSR MapRom8000              ; A2EB
    LDA RockFrame               ; A2EE
    LDX RockX                   ; A2F1
    LDY RockY                   ; A2F4
    JSR DrawSpriteAt            ; A2F7
    RTS                         ; A2FA
MoveFallingRock:
; once rock X $0777 >= $A8: X + 1 up to $D8 and Y $0778 + speed $07F5, the speed growing every 16 frames ($07F6), until Y $C0
    LDA RockX                   ; A2FB
    CMP #$A8                    ; A2FE
    BCC B0E1_A332               ; A300
    CMP #$D8                    ; A302
    BCS B0E1_A309               ; A304
    INC RockX                   ; A306
B0E1_A309:
    LDA RockY                   ; A309
    CMP #$C0                    ; A30C
    BCC B0E1_A318               ; A30E
    LDA #$00                    ; A310
    STA RockFallSpeed           ; A312
    JMP B0E1_A332               ; A315
B0E1_A318:
    LDA RockY                   ; A318
    CLC                         ; A31B
    ADC RockFallSpeed           ; A31C
    STA RockY                   ; A31F
    DEC RockSpeedTimer          ; A322
    LDA RockSpeedTimer          ; A325
    BNE B0E1_A332               ; A328
    INC RockFallSpeed           ; A32A
    LDA #$10                    ; A32D
    STA RockSpeedTimer          ; A32F
B0E1_A332:
    RTS                         ; A332
CheckRockHitsPlayer:
; monkey Y - rock Y $0778 below $18: $07F5 = $FF and the monkey is hit (as CheckLadderFoxesCatchPlayer)
    LDA PlayerY                 ; A333
    SEC                         ; A336
    SBC RockY                   ; A337
    CMP #$18                    ; A33A
    BCS B0E1_A362               ; A33C
    LDA #$FF                    ; A33E
    STA RockFallSpeed           ; A340
    LDA #$00                    ; A343
    STA PlayerVisible           ; A345
    STA PlayerInputOn           ; A348
    STA ItemCarried             ; A34B
    LDA #$01                    ; A34E
    STA PlayerHit               ; A350
    LDA #$40                    ; A353
    STA PlayerHitTimer          ; A355
    LDA #$02                    ; A358
    STA PlayerSprite            ; A35A
    LDA #$1A                    ; A35D
    STA SndRequest              ; A35F
B0E1_A362:
    RTS                         ; A362
UpdatePlayerFall:
; after a hit ($070B): waits $070C frames, then the monkey drops 2 px a frame (X -1) to Y $CA, waits 32 frames, resets the foxes and the rope and takes a life ($0755)
    LDA PlayerHit               ; A363
    BNE B0E1_A36B               ; A366
    JMP B0E1_A477               ; A368
B0E1_A36B:
    LDA PlayerHitTimer          ; A36B
    BEQ B0E1_A395               ; A36E
    DEC PlayerHitTimer          ; A370
    LDA PlayerHitTimer          ; A373
    CMP #$20                    ; A376
    BCS B0E1_A37F               ; A378
    LDA #$03                    ; A37A
    STA PlayerSprite            ; A37C
B0E1_A37F:
    LDA #$00                    ; A37F
    STA Addr8000Bank            ; A381
    JSR MapRom8000              ; A383
    LDA PlayerSprite            ; A386
    LDX PlayerX                 ; A389
    LDY PlayerY                 ; A38C
    JSR DrawSpriteAt            ; A38F
    JMP B0E1_A477               ; A392
B0E1_A395:
    LDA PlayerY                 ; A395
    CMP #$CA                    ; A398
    BCC B0E1_A3A4               ; A39A
    LDA #$05                    ; A39C
    STA PlayerSprite            ; A39E
    JMP B0E1_A3CD               ; A3A1
B0E1_A3A4:
    LDA #$04                    ; A3A4
    STA PlayerSprite            ; A3A6
    LDA #$00                    ; A3A9
    STA Addr8000Bank            ; A3AB
    JSR MapRom8000              ; A3AD
    LDA PlayerSprite            ; A3B0
    LDX PlayerX                 ; A3B3
    LDY PlayerY                 ; A3B6
    JSR DrawSpriteAt            ; A3B9
    INC PlayerY                 ; A3BC
    INC PlayerY                 ; A3BF
    DEC PlayerX                 ; A3C2
    LDA #$20                    ; A3C5
    STA PlayerFallWait          ; A3C7
    JMP B0E1_A477               ; A3CA
B0E1_A3CD:
    LDA #$00                    ; A3CD
    STA Addr8000Bank            ; A3CF
    JSR MapRom8000              ; A3D1
    LDA PlayerSprite            ; A3D4
    LDX PlayerX                 ; A3D7
    LDY PlayerY                 ; A3DA
    JSR DrawSpriteAt            ; A3DD
    DEC PlayerFallWait          ; A3E0
    LDA PlayerFallWait          ; A3E3
    BEQ B0E1_A3EB               ; A3E6
    JMP B0E1_A477               ; A3E8
B0E1_A3EB:
    JSR ResetFoxSlots           ; A3EB
    JSR RestoreRopeColumn       ; A3EE
    JSR ResetFoxStartY          ; A3F1
    STA PlayerX                 ; A3F4
    LDA #$D8                    ; A3F7
    STA PlayerX                 ; A3F9
    LDA #$40                    ; A3FC
    STA PlayerY                 ; A3FE
    LDA #$01                    ; A401
    STA PlayerSprite            ; A403
    LDA #$01                    ; A406
    STA PlayerVisible           ; A408
    LDA #$01                    ; A40B
    STA PlayerInputOn           ; A40D
    DEC Lives                   ; A410
    LDA #$00                    ; A413
    STA PlayerHit               ; A415
    STA LadderFoxCount          ; A418
    STA RockPushers             ; A41B
    LDA #$00                    ; A41E
    STA ItemDropped             ; A420
    STA ItemFallSpeed           ; A423
    STA ComboHitCount           ; A426
    STA ThrowActive             ; A429
    STA ThrowActive+1           ; A42C
    STA ThrowActive+2           ; A42F
    STA ThrowActive+3           ; A432
    STA ThrowPointsTimer        ; A435
    STA ThrowPointsTimer+1      ; A438
    STA ThrowPointsTimer+2      ; A43B
    STA ThrowPointsTimer+3      ; A43E
    LDA #$01                    ; A441
    STA ItemWaiting             ; A443
    LDA #$FF                    ; A446
    STA ItemWaitTimer           ; A448
    LDA #$A0                    ; A44B
    STA ItemDropInit            ; A44D
    LDA #$30                    ; A450
    STA ItemSpeedTimer          ; A452
    LDA RockX                   ; A455
    CMP #$60                    ; A458
    BCC B0E1_A466               ; A45A
    LDA #$88                    ; A45C
    STA RockX                   ; A45E
    LDA #$1A                    ; A461
    STA RockY                   ; A463
B0E1_A466:
    LDA TitleCursorY            ; A466
    CMP #$C0                    ; A469
    BNE B0E1_A477               ; A46B
    LDA #$01                    ; A46D
    STA TurnOver                ; A46F
    LDA #$18                    ; A472
    STA SndRequest              ; A474
B0E1_A477:
    RTS                         ; A477
RestoreRopeColumn:
; QueueScreenBlock of a 1 x 15 tile column at screen offset $00FA from the stage screen
    LDA #$01                    ; A478
    STA BlockCols               ; A47A
    LDA #$0F                    ; A47D
    STA BlockRows               ; A47F
    LDA #$FA                    ; A482
    STA BlockSrcOffset          ; A484
    STA BlockPpuOffset          ; A487
    LDA #$00                    ; A48A
    STA BlockSrcOffset+1        ; A48C
    STA BlockPpuOffset+1        ; A48F
    JSR QueueScreenBlockVars    ; A492
    RTS                         ; A495
UpdateItem:
; monkey near the top (Y < $3C) with the item waiting ($078B) and $0705 set: takes it ($07A7 = 1); then DrawWaitingItem, DrawCarriedItem, MoveDroppedItem
    LDA PlayerY                 ; A496
    CMP #$3C                    ; A499
    BCS B0E1_A4B1               ; A49B
    LDA ItemWaiting             ; A49D
    BEQ B0E1_A4B1               ; A4A0
    LDA ClimbedUp               ; A4A2
    BEQ B0E1_A4B1               ; A4A5
    LDA #$00                    ; A4A7
    STA ItemWaiting             ; A4A9
    LDA #$01                    ; A4AC
    STA ItemCarried             ; A4AE
B0E1_A4B1:
    JSR DrawWaitingItem         ; A4B1
    JSR DrawCarriedItem         ; A4B4
    JSR MoveDroppedItem         ; A4B7
    RTS                         ; A4BA
DrawWaitingItem:
; once the timer $0707 runs out and while $078B: the item at X $D8, Y $28, sprite $2C, shown while $078A (counting down from $40) is $20 or more
    DEC ItemWaitTimer           ; A4BB
    LDA ItemWaitTimer           ; A4BE
    BNE B0E1_A4FB               ; A4C1
    INC ItemWaitTimer           ; A4C3
    LDA ItemWaiting             ; A4C6
    BEQ B0E1_A4FB               ; A4C9
    LDA #$D8                    ; A4CB
    STA ItemX                   ; A4CD
    LDA #$28                    ; A4D0
    STA ItemY                   ; A4D2
    DEC ItemBlinkTimer          ; A4D5
    LDA ItemBlinkTimer          ; A4D8
    CMP #$20                    ; A4DB
    BCS B0E1_A4E9               ; A4DD
    LDA ItemBlinkTimer          ; A4DF
    BNE B0E1_A4FB               ; A4E2
    LDA #$40                    ; A4E4
    STA ItemBlinkTimer          ; A4E6
B0E1_A4E9:
    LDA #$00                    ; A4E9
    STA Addr8000Bank            ; A4EB
    JSR MapRom8000              ; A4ED
    LDA #$2C                    ; A4F0
    LDX ItemX                   ; A4F2
    LDY ItemY                   ; A4F5
    JSR DrawSpriteAt            ; A4F8
B0E1_A4FB:
    RTS                         ; A4FB
DrawCarriedItem:
; while $07A7: sprite $2C at the monkey's X - 7, Y + 2
    LDA ItemCarried             ; A4FC
    BEQ B0E1_A523               ; A4FF
    LDA PlayerY                 ; A501
    ADC #$02                    ; A504
    STA ItemY                   ; A506
    LDA PlayerX                 ; A509
    SBC #$07                    ; A50C
    STA ItemX                   ; A50E
    LDA #$00                    ; A511
    STA Addr8000Bank            ; A513
    JSR MapRom8000              ; A515
    LDA #$2C                    ; A518
    LDX ItemX                   ; A51A
    LDY ItemY                   ; A51D
    JSR DrawSpriteAt            ; A520
B0E1_A523:
    RTS                         ; A523
MoveDroppedItem:
; while $07A8: X - 2, Y + speed $07D2 (+1 every 3 frames), sprite $2C; at Y $CA ends: $078B = 1, $0707 = $FF, hit count $0604 = 0
    LDA ItemDropped             ; A524
    BEQ B0E1_A586               ; A527
    LDA #$00                    ; A529
    STA ItemCarried             ; A52B
    DEC ItemX                   ; A52E
    DEC ItemX                   ; A531
    LDA ItemY                   ; A534
    CLC                         ; A537
    ADC ItemFallSpeed           ; A538
    STA ItemY                   ; A53B
    DEC ItemSpeedTimer          ; A53E
    LDA ItemSpeedTimer          ; A541
    BNE B0E1_A54E               ; A544
    INC ItemFallSpeed           ; A546
    LDA #$03                    ; A549
    STA ItemSpeedTimer          ; A54B
B0E1_A54E:
    LDA #$00                    ; A54E
    STA Addr8000Bank            ; A550
    JSR MapRom8000              ; A552
    LDA #$2C                    ; A555
    LDX ItemX                   ; A557
    LDY ItemY                   ; A55A
    JSR DrawSpriteAt            ; A55D
    LDA ItemY                   ; A560
    CMP #$CA                    ; A563
    BCC B0E1_A586               ; A565
    LDA #$00                    ; A567
    STA ItemDropped             ; A569
    STA ItemFallSpeed           ; A56C
    STA ComboHitCount           ; A56F
    LDA #$01                    ; A572
    STA ItemWaiting             ; A574
    LDA #$FF                    ; A577
    STA ItemWaitTimer           ; A579
    LDA #$A0                    ; A57C
    STA ItemDropInit            ; A57E
    LDA #$30                    ; A581
    STA ItemSpeedTimer          ; A583
B0E1_A586:
    RTS                         ; A586
UpdateRisingObject:
; object $074F/$0750 after the delay $0751: CheckShotsHitRisingObject, Y - 1 every 3 frames until below $20 (then Y $C0), sprite $0754 $32-$33 every 16 frames
    LDA RisingObjDelay          ; A587
    BEQ B0E1_A592               ; A58A
    DEC RisingObjDelay          ; A58C
    JMP B0E1_A5E3               ; A58F
B0E1_A592:
    JSR CheckShotsHitRisingObject; A592
    LDA RisingObjY              ; A595
    CMP #$20                    ; A598
    BCC B0E1_A5DE               ; A59A
    DEC RisingObjStepTimer      ; A59C
    LDA RisingObjStepTimer      ; A59F
    BNE B0E1_A5AC               ; A5A2
    LDA #$03                    ; A5A4
    STA RisingObjStepTimer      ; A5A6
    DEC RisingObjY              ; A5A9
B0E1_A5AC:
    DEC RisingObjAnimTimer      ; A5AC
    LDA RisingObjAnimTimer      ; A5AF
    BNE B0E1_A5C8               ; A5B2
    LDA #$10                    ; A5B4
    STA RisingObjAnimTimer      ; A5B6
    INC RisingObjSprite         ; A5B9
    LDA RisingObjSprite         ; A5BC
    CMP #$34                    ; A5BF
    BCC B0E1_A5C8               ; A5C1
    LDA #$32                    ; A5C3
    STA RisingObjSprite         ; A5C5
B0E1_A5C8:
    LDA #$00                    ; A5C8
    STA Addr8000Bank            ; A5CA
    JSR MapRom8000              ; A5CC
    LDA RisingObjSprite         ; A5CF
    LDX RisingObjX              ; A5D2
    LDY RisingObjY              ; A5D5
    JSR DrawSpriteAt            ; A5D8
    JMP B0E1_A5E3               ; A5DB
B0E1_A5DE:
    LDA #$C0                    ; A5DE
    STA RisingObjY              ; A5E0
B0E1_A5E3:
    RTS                         ; A5E3
UpdateRisingObjectB:
; object $0781/$0782: Y - 1 every $07F4 frames until below $20 (then Y $C0), sprite $0786 $34-$35
    LDA RisingObjBY             ; A5E4
    CMP #$20                    ; A5E7
    BCC B0E1_A62E               ; A5E9
    DEC RisingObjBStepTimer     ; A5EB
    LDA RisingObjBStepTimer     ; A5EE
    BNE B0E1_A5FC               ; A5F1
    LDA RisingObjStepDelay      ; A5F3
    STA RisingObjBStepTimer     ; A5F6
    DEC RisingObjBY             ; A5F9
B0E1_A5FC:
    DEC RisingObjBAnimTimer     ; A5FC
    LDA RisingObjBAnimTimer     ; A5FF
    BNE B0E1_A618               ; A602
    LDA #$10                    ; A604
    STA RisingObjBAnimTimer     ; A606
    INC RisingObjBSprite        ; A609
    LDA RisingObjBSprite        ; A60C
    CMP #$36                    ; A60F
    BCC B0E1_A618               ; A611
    LDA #$34                    ; A613
    STA RisingObjBSprite        ; A615
B0E1_A618:
    LDA #$00                    ; A618
    STA Addr8000Bank            ; A61A
    JSR MapRom8000              ; A61C
    LDA RisingObjBSprite        ; A61F
    LDX RisingObjBX             ; A622
    LDY RisingObjBY             ; A625
    JSR DrawSpriteAt            ; A628
    JMP B0E1_A633               ; A62B
B0E1_A62E:
    LDA #$C0                    ; A62E
    STA RisingObjBY             ; A630
B0E1_A633:
    RTS                         ; A633
UpdateRisingObjectC:
; object $07F7/$07F8 after the delay $07F9: as UpdateRisingObjectB, sprite $07FC $34-$35
    LDA RisingObjCDelay         ; A634
    BEQ B0E1_A63F               ; A637
    DEC RisingObjCDelay         ; A639
    JMP B0E1_A68E               ; A63C
B0E1_A63F:
    LDA RisingObjCY             ; A63F
    CMP #$20                    ; A642
    BCC B0E1_A689               ; A644
    DEC RisingObjCStepTimer     ; A646
    LDA RisingObjCStepTimer     ; A649
    BNE B0E1_A657               ; A64C
    LDA RisingObjStepDelay      ; A64E
    STA RisingObjCStepTimer     ; A651
    DEC RisingObjCY             ; A654
B0E1_A657:
    DEC RisingObjCAnimTimer     ; A657
    LDA RisingObjCAnimTimer     ; A65A
    BNE B0E1_A673               ; A65D
    LDA #$10                    ; A65F
    STA RisingObjCAnimTimer     ; A661
    INC RisingObjCSprite        ; A664
    LDA RisingObjCSprite        ; A667
    CMP #$36                    ; A66A
    BNE B0E1_A673               ; A66C
    LDA #$34                    ; A66E
    STA RisingObjCSprite        ; A670
B0E1_A673:
    LDA #$00                    ; A673
    STA Addr8000Bank            ; A675
    JSR MapRom8000              ; A677
    LDA RisingObjCSprite        ; A67A
    LDX RisingObjCX             ; A67D
    LDY RisingObjCY             ; A680
    JSR DrawSpriteAt            ; A683
    JMP B0E1_A68E               ; A686
B0E1_A689:
    LDA #$C0                    ; A689
    STA RisingObjCY             ; A68B
B0E1_A68E:
    RTS                         ; A68E
UpdateComboPoints:
; the 4 points displays: while $076A,X counts down, AddComboPoints and sprite $0766,X at $076E/$0772; else sprite $2D
    LDX #$00                    ; A68F
B0E1_A691:
    LDA ComboTimer,X            ; A691
    BEQ B0E1_A6C2               ; A694
    DEC ComboTimer,X            ; A696
    JSR AddComboPoints          ; A699
    LDA ComboX,X                ; A69C
    STA PointsSpriteX           ; A69F
    LDA ComboY,X                ; A6A1
    STA PointsSpriteY           ; A6A4
    TXA                         ; A6A6
    STA SavedSlot               ; A6A7
    LDA #$00                    ; A6AA
    STA Addr8000Bank            ; A6AC
    JSR MapRom8000              ; A6AE
    LDA ComboSprite,X           ; A6B1
    LDX PointsSpriteX           ; A6B4
    LDY PointsSpriteY           ; A6B6
    JSR DrawSpriteAt            ; A6B8
    LDA SavedSlot               ; A6BB
    TAX                         ; A6BE
    JMP B0E1_A6C7               ; A6BF
B0E1_A6C2:
    LDA #$2D                    ; A6C2
    STA ComboSprite,X           ; A6C4
B0E1_A6C7:
    INX                         ; A6C7
    TXA                         ; A6C8
    CMP #$04                    ; A6C9
    BNE B0E1_A691               ; A6CB
    RTS                         ; A6CD
AddComboPoints:
; on the first frame of a points display ($076A,X = $4A): score digit $07D7 + 1, 2, 4 or 8 for sprite $2D, $2E, $2F or $48
    LDA ComboTimer,X            ; A6CE
    CMP #$4A                    ; A6D1
    BNE B0E1_A715               ; A6D3
    LDA ComboSprite,X           ; A6D5
    CMP #$2D                    ; A6D8
    BNE B0E1_A6E2               ; A6DA
    INC ScoreDigits+3           ; A6DC
    JMP B0E1_A715               ; A6DF
B0E1_A6E2:
    LDA ComboSprite,X           ; A6E2
    CMP #$2E                    ; A6E5
    BNE B0E1_A6F2               ; A6E7
    INC ScoreDigits+3           ; A6E9
    INC ScoreDigits+3           ; A6EC
    JMP B0E1_A715               ; A6EF
B0E1_A6F2:
    LDA ComboSprite,X           ; A6F2
    CMP #$2F                    ; A6F5
    BNE B0E1_A705               ; A6F7
    LDA ScoreDigits+3           ; A6F9
    CLC                         ; A6FC
    ADC #$04                    ; A6FD
    STA ScoreDigits+3           ; A6FF
    JMP B0E1_A715               ; A702
B0E1_A705:
    LDA ComboSprite,X           ; A705
    CMP #$48                    ; A708
    BNE B0E1_A715               ; A70A
    LDA ScoreDigits+3           ; A70C
    CLC                         ; A70F
    ADC #$08                    ; A710
    STA ScoreDigits+3           ; A712
B0E1_A715:
    RTS                         ; A715
UpdateFoxesBottomBranch:
; bottom-branch levels: for each active fox slot ($072E,X): WalkFoxOnBottomBranch, AscendFox, WalkFoxToRock, PushRock, WalkFoxBack, the shot and item hit tests; then UpdateHitFoxBottomBranch
    LDX #$00                    ; A716
B0E1_A718:
    LDA FoxActive,X             ; A718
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
    LDA FoxWalking,X            ; A742
    BNE B0E1_A74A               ; A745
    JMP WalkFoxExit             ; A747
B0E1_A74A:
    LDA FoxX,X                  ; A74A
    CMP B0E1_AE45,X             ; A74D
    BCC B0E1_A75C               ; A750
    LDA #$01                    ; A752
    STA FoxClimbing,X           ; A754
    LDA #$00                    ; A757
    STA FoxWalking,X            ; A759
B0E1_A75C:
    LDA FoxX,X                  ; A75C
    CMP #$10                    ; A75F
    BNE B0E1_A78F               ; A761
    LDA FoxLeavingSlot          ; A763
    CMP #$05                    ; A766
    BEQ B0E1_A788               ; A768
    TXA                         ; A76A
    CMP FoxLeavingSlot          ; A76B
    BNE B0E1_A7DE               ; A76E
    DEC FoxLeaveTimer           ; A770
    LDA FoxLeaveTimer           ; A773
    BNE B0E1_A7DE               ; A776
    LDA #$60                    ; A778
    STA FoxLeaveTimer           ; A77A
    LDA #$05                    ; A77D
    STA FoxLeavingSlot          ; A77F
    INC FoxX,X                  ; A782
    JMP B0E1_A78F               ; A785
B0E1_A788:
    TXA                         ; A788
    STA FoxLeavingSlot          ; A789
    JMP WalkFoxExit             ; A78C
B0E1_A78F:
    DEC FoxStepTimer,X          ; A78F
    LDA FoxStepTimer,X          ; A792
    BNE B0E1_A79F               ; A795
    LDA #$02                    ; A797
    STA FoxStepTimer,X          ; A799
    INC FoxX,X                  ; A79C
B0E1_A79F:
    DEC FoxAnimTimer,X          ; A79F
    LDA FoxAnimTimer,X          ; A7A2
    BNE B0E1_A7BB               ; A7A5
    LDA #$08                    ; A7A7
    STA FoxAnimTimer,X          ; A7A9
    INC FoxSprite,X             ; A7AC
    LDA FoxSprite,X             ; A7AF
    CMP #$16                    ; A7B2
    BCC B0E1_A7BB               ; A7B4
    LDA #$14                    ; A7B6
    STA FoxSprite,X             ; A7B8
B0E1_A7BB:
    LDA FoxX,X                  ; A7BB
    STA DiffA                   ; A7BE
    LDA FoxY,X                  ; A7C0
    STA DiffB                   ; A7C3
    TXA                         ; A7C5
    STA SavedSlot               ; A7C6
    LDA #$00                    ; A7C9
    STA Addr8000Bank            ; A7CB
    JSR MapRom8000              ; A7CD
    LDA FoxSprite,X             ; A7D0
    LDX DiffA                   ; A7D3
    LDY DiffB                   ; A7D5
    JSR DrawSpriteAt            ; A7D7
    LDA SavedSlot               ; A7DA
    TAX                         ; A7DD
B0E1_A7DE:
    RTS                         ; A7DE
AscendFox:
; fox going up ($0736,X): Y - 1 every 2 frames, sprites $0C-$0E, SetFoxThrowFrame; at $AE51,X starts a throw (unless $07F0, sound $14); above Y $1A it is on the top branch ($0607,X)
    LDA FoxClimbing,X           ; A7DF
    BNE B0E1_A7E7               ; A7E2
    JMP B0E1_A86D               ; A7E4
B0E1_A7E7:
    LDA FoxY,X                  ; A7E7
    CMP #$1A                    ; A7EA
    BCS B0E1_A7F8               ; A7EC
    LDA #$01                    ; A7EE
    STA FoxOnTopBranch,X        ; A7F0
    LDA #$00                    ; A7F3
    STA FoxClimbing,X           ; A7F5
B0E1_A7F8:
    DEC FoxStepTimer,X          ; A7F8
    LDA FoxStepTimer,X          ; A7FB
    BNE B0E1_A82B               ; A7FE
    LDA #$02                    ; A800
    STA FoxStepTimer,X          ; A802
    DEC FoxY,X                  ; A805
    LDA FoxesDontPush           ; A808
    BNE B0E1_A82B               ; A80B
    LDA FoxY,X                  ; A80D
    CMP B0E1_AE51,X             ; A810
    BNE B0E1_A82B               ; A813
    LDA #$01                    ; A815
    STA ThrowActive,X           ; A817
    LDA FoxX,X                  ; A81A
    STA ThrowX,X                ; A81D
    LDA FoxY,X                  ; A820
    STA ThrowY,X                ; A823
    LDA #$14                    ; A826
    STA SndRequest              ; A828
B0E1_A82B:
    DEC FoxAnimTimer,X          ; A82B
    LDA FoxAnimTimer,X          ; A82E
    BNE B0E1_A847               ; A831
    LDA #$08                    ; A833
    STA FoxAnimTimer,X          ; A835
    INC FoxSprite,X             ; A838
    LDA FoxSprite,X             ; A83B
    CMP #$0F                    ; A83E
    BCC B0E1_A847               ; A840
    LDA #$0C                    ; A842
    STA FoxSprite,X             ; A844
B0E1_A847:
    JSR SetFoxThrowFrame        ; A847
    LDA FoxX,X                  ; A84A
    STA DiffA                   ; A84D
    LDA FoxY,X                  ; A84F
    STA DiffB                   ; A852
    TXA                         ; A854
    STA SavedSlot               ; A855
    LDA #$00                    ; A858
    STA Addr8000Bank            ; A85A
    JSR MapRom8000              ; A85C
    LDA FoxSprite,X             ; A85F
    LDX DiffA                   ; A862
    LDY DiffB                   ; A864
    JSR DrawSpriteAt            ; A866
    LDA SavedSlot               ; A869
    TAX                         ; A86C
B0E1_A86D:
    LDA FoxLanded,X             ; A86D
    BEQ B0E1_A882               ; A870
    LDA FoxSprite,X             ; A872
    CMP #$28                    ; A875
    BEQ B0E1_A882               ; A877
    CMP #$29                    ; A879
    BEQ B0E1_A882               ; A87B
    LDA #$28                    ; A87D
    STA FoxSprite,X             ; A87F
B0E1_A882:
    RTS                         ; A882
WalkFoxToRock:
; fox on the top branch ($0607,X): SetRockPushX, walks right to $0601 (sprites $14/$15) or left (sprites $28/$29); at $0601 starts pushing ($0780 + 1, $07EC,X = $60), at X $B0 walks back ($073A,X); with $07F0 it walks back at once
    LDA FoxOnTopBranch,X        ; A883
    BNE B0E1_A88B               ; A886
    JMP B0E1_A95C               ; A888
B0E1_A88B:
    LDA FoxesDontPush           ; A88B
    BEQ B0E1_A89D               ; A88E
    LDA #$00                    ; A890
    STA FoxOnTopBranch,X        ; A892
    LDA #$01                    ; A895
    STA FoxLanded,X             ; A897
    JMP B0E1_A95C               ; A89A
B0E1_A89D:
    JSR SetRockPushX            ; A89D
    LDA FoxX,X                  ; A8A0
    CMP RockPushX               ; A8A3
    BCC B0E1_A8AB               ; A8A6
    JMP B0E1_A8DF               ; A8A8
B0E1_A8AB:
    DEC FoxStepTimer,X          ; A8AB
    LDA FoxStepTimer,X          ; A8AE
    BNE B0E1_A8BB               ; A8B1
    LDA #$02                    ; A8B3
    STA FoxStepTimer,X          ; A8B5
    INC FoxX,X                  ; A8B8
B0E1_A8BB:
    DEC FoxAnimTimer,X          ; A8BB
    LDA FoxAnimTimer,X          ; A8BE
    BNE B0E1_A910               ; A8C1
    LDA #$08                    ; A8C3
    STA FoxAnimTimer,X          ; A8C5
    LDA FoxSprite,X             ; A8C8
    CMP #$14                    ; A8CB
    BEQ B0E1_A8D7               ; A8CD
    LDA #$14                    ; A8CF
    STA FoxSprite,X             ; A8D1
    JMP B0E1_A910               ; A8D4
B0E1_A8D7:
    LDA #$15                    ; A8D7
    STA FoxSprite,X             ; A8D9
    JMP B0E1_A910               ; A8DC
B0E1_A8DF:
    DEC FoxStepTimer,X          ; A8DF
    LDA FoxStepTimer,X          ; A8E2
    BNE B0E1_A8EF               ; A8E5
    LDA #$02                    ; A8E7
    STA FoxStepTimer,X          ; A8E9
    DEC FoxX,X                  ; A8EC
B0E1_A8EF:
    DEC FoxAnimTimer,X          ; A8EF
    LDA FoxAnimTimer,X          ; A8F2
    BNE B0E1_A910               ; A8F5
    LDA #$08                    ; A8F7
    STA FoxAnimTimer,X          ; A8F9
    LDA FoxSprite,X             ; A8FC
    CMP #$28                    ; A8FF
    BEQ B0E1_A90B               ; A901
    LDA #$28                    ; A903
    STA FoxSprite,X             ; A905
    JMP B0E1_A910               ; A908
B0E1_A90B:
    LDA #$29                    ; A90B
    STA FoxSprite,X             ; A90D
B0E1_A910:
    LDA FoxX,X                  ; A910
    STA DiffA                   ; A913
    LDA FoxY,X                  ; A915
    STA DiffB                   ; A918
    TXA                         ; A91A
    STA SavedSlot               ; A91B
    LDA #$00                    ; A91E
    STA Addr8000Bank            ; A920
    JSR MapRom8000              ; A922
    LDA FoxSprite,X             ; A925
    LDX DiffA                   ; A928
    LDY DiffB                   ; A92A
    JSR DrawSpriteAt            ; A92C
    LDA SavedSlot               ; A92F
    TAX                         ; A932
    LDA FoxX,X                  ; A933
    CMP #$B0                    ; A936
    BNE B0E1_A947               ; A938
    LDA #$00                    ; A93A
    STA FoxOnTopBranch,X        ; A93C
    LDA #$01                    ; A93F
    STA FoxLanded,X             ; A941
    JMP B0E1_A95C               ; A944
B0E1_A947:
    LDA FoxX,X                  ; A947
    CMP RockPushX               ; A94A
    BNE B0E1_A95C               ; A94D
    INC RockPushers             ; A94F
    LDA #$00                    ; A952
    STA FoxOnTopBranch,X        ; A954
    LDA #$60                    ; A957
    STA FoxPushTimer,X          ; A959
B0E1_A95C:
    RTS                         ; A95C
PushRock:
; while $07EC,X counts down: sprites $26/$27 at the fox; at the end $0780 - 1, rock X $0777 + 8, ShiftPushingFoxes, rock frame $0776 + 1 ($1E-$21), the fox walks back ($073A,X)
    LDA FoxPushTimer,X          ; A95D
    BNE B0E1_A965               ; A960
    JMP B0E1_A9D4               ; A962
B0E1_A965:
    DEC FoxAnimTimer,X          ; A965
    LDA FoxAnimTimer,X          ; A968
    BNE B0E1_A986               ; A96B
    LDA #$08                    ; A96D
    STA FoxAnimTimer,X          ; A96F
    LDA FoxSprite,X             ; A972
    CMP #$26                    ; A975
    BNE B0E1_A981               ; A977
    LDA #$27                    ; A979
    STA FoxSprite,X             ; A97B
    JMP B0E1_A986               ; A97E
B0E1_A981:
    LDA #$26                    ; A981
    STA FoxSprite,X             ; A983
B0E1_A986:
    LDA FoxX,X                  ; A986
    STA DiffA                   ; A989
    LDA FoxY,X                  ; A98B
    STA DiffB                   ; A98E
    TXA                         ; A990
    STA SavedSlot               ; A991
    LDA #$00                    ; A994
    STA Addr8000Bank            ; A996
    LDY DiffB                   ; A998
    JSR MapRom8000              ; A99A
    LDA FoxSprite,X             ; A99D
    LDX DiffA                   ; A9A0
    JSR DrawSpriteAt            ; A9A2
    LDA SavedSlot               ; A9A5
    TAX                         ; A9A8
    DEC FoxPushTimer,X          ; A9A9
    LDA FoxPushTimer,X          ; A9AC
    BNE B0E1_A9D4               ; A9AF
    DEC RockPushers             ; A9B1
    LDA #$01                    ; A9B4
    STA FoxLanded,X             ; A9B6
    LDA RockX                   ; A9B9
    CLC                         ; A9BC
    ADC #$08                    ; A9BD
    STA RockX                   ; A9BF
    JSR ShiftPushingFoxes       ; A9C2
    INC RockFrame               ; A9C5
    LDA RockFrame               ; A9C8
    CMP #$22                    ; A9CB
    BNE B0E1_A9D4               ; A9CD
    LDA #$1E                    ; A9CF
    STA RockFrame               ; A9D1
B0E1_A9D4:
    RTS                         ; A9D4
WalkFoxBack:
; fox in state $073A,X: X - 1 every 2 frames, sprites $28-$29; below X $10 it restarts at X $10, Y $C2 as a walking fox ($0732,X)
    LDA FoxLanded,X             ; A9D5
    BNE B0E1_A9DD               ; A9D8
    JMP B0E1_AA4F               ; A9DA
B0E1_A9DD:
    LDA FoxX,X                  ; A9DD
    CMP #$10                    ; A9E0
    BCS B0E1_AA00               ; A9E2
    LDA #$10                    ; A9E4
    STA FoxX,X                  ; A9E6
    LDA #$C2                    ; A9E9
    STA FoxY,X                  ; A9EB
    LDA #$14                    ; A9EE
    STA FoxSprite,X             ; A9F0
    LDA #$00                    ; A9F3
    STA FoxLanded,X             ; A9F5
    LDA #$01                    ; A9F8
    STA FoxWalking,X            ; A9FA
    JMP B0E1_AA4F               ; A9FD
B0E1_AA00:
    DEC FoxStepTimer,X          ; AA00
    LDA FoxStepTimer,X          ; AA03
    BNE B0E1_AA10               ; AA06
    LDA #$02                    ; AA08
    STA FoxStepTimer,X          ; AA0A
    DEC FoxX,X                  ; AA0D
B0E1_AA10:
    DEC FoxAnimTimer,X          ; AA10
    LDA FoxAnimTimer,X          ; AA13
    BNE B0E1_AA2C               ; AA16
    LDA #$08                    ; AA18
    STA FoxAnimTimer,X          ; AA1A
    INC FoxSprite,X             ; AA1D
    LDA FoxSprite,X             ; AA20
    CMP #$2A                    ; AA23
    BCC B0E1_AA2C               ; AA25
    LDA #$28                    ; AA27
    STA FoxSprite,X             ; AA29
B0E1_AA2C:
    LDA FoxX,X                  ; AA2C
    STA DiffA                   ; AA2F
    LDA FoxY,X                  ; AA31
    STA DiffB                   ; AA34
    TXA                         ; AA36
    STA SavedSlot               ; AA37
    LDA #$00                    ; AA3A
    STA Addr8000Bank            ; AA3C
    JSR MapRom8000              ; AA3E
    LDA FoxSprite,X             ; AA41
    LDX DiffA                   ; AA44
    LDY DiffB                   ; AA46
    JSR DrawSpriteAt            ; AA48
    LDA SavedSlot               ; AA4B
    TAX                         ; AA4E
B0E1_AA4F:
    RTS                         ; AA4F
UpdateHitFoxBottomBranch:
; as UpdateHitFox for the bottom-branch levels: waits $073E,X (sprite $12), then falls 1 px a frame (sprite $13) to Y $C4; foxes left $07AA - 1, sound $18, the slot restarts at X $10, Y $C2
    LDA FoxHit,X                ; AA50
    BNE B0E1_AA58               ; AA53
    JMP UpdateHitFoxExit        ; AA55
B0E1_AA58:
    LDA FoxHitWait,X            ; AA58
    BEQ B0E1_AA92               ; AA5B
    DEC FoxHitWait,X            ; AA5D
    LDA FoxHitWait,X            ; AA60
    CMP #$10                    ; AA63
    BCS B0E1_AA6C               ; AA65
    LDA #$12                    ; AA67
    STA FoxSprite,X             ; AA69
B0E1_AA6C:
    LDA FoxX,X                  ; AA6C
    STA DiffA                   ; AA6F
    LDA FoxY,X                  ; AA71
    STA DiffB                   ; AA74
    TXA                         ; AA76
    STA SavedSlot               ; AA77
    LDA #$00                    ; AA7A
    STA Addr8000Bank            ; AA7C
    JSR MapRom8000              ; AA7E
    LDA FoxSprite,X             ; AA81
    LDX DiffA                   ; AA84
    LDY DiffB                   ; AA86
    JSR DrawSpriteAt            ; AA88
    LDA SavedSlot               ; AA8B
    TAX                         ; AA8E
    JMP B0E1_AAE5               ; AA8F
B0E1_AA92:
    LDA #$13                    ; AA92
    STA FoxSprite,X             ; AA94
    LDA FoxX,X                  ; AA97
    STA DiffA                   ; AA9A
    LDA FoxY,X                  ; AA9C
    STA DiffB                   ; AA9F
    TXA                         ; AAA1
    STA SavedSlot               ; AAA2
    LDA #$00                    ; AAA5
    STA Addr8000Bank            ; AAA7
    JSR MapRom8000              ; AAA9
    LDA FoxSprite,X             ; AAAC
    LDX DiffA                   ; AAAF
    LDY DiffB                   ; AAB1
    JSR DrawSpriteAt            ; AAB3
    LDA SavedSlot               ; AAB6
    TAX                         ; AAB9
    INC FoxY,X                  ; AABA
    LDA FoxY,X                  ; AABD
    CMP #$C4                    ; AAC0
    BCC B0E1_AAE5               ; AAC2
    LDA #$18                    ; AAC4
    STA SndRequest              ; AAC6
    DEC FoxesLeft               ; AAC9
    LDA #$10                    ; AACC
    STA FoxX,X                  ; AACE
    LDA #$C2                    ; AAD1
    STA FoxY,X                  ; AAD3
    LDA #$14                    ; AAD6
    STA FoxSprite,X             ; AAD8
    LDA #$01                    ; AADB
    STA FoxActive,X             ; AADD
    LDA #$00                    ; AAE0
    STA FoxHit,X                ; AAE2
B0E1_AAE5:
    RTS                         ; AAE5
SetRockPushX:
; push position $0601 = rock X $0777 minus $0D, $1A, $27 or $34 for 0, 1, 2 or 3+ foxes already pushing ($0780)
    LDA RockPushers             ; AAE6
    BEQ B0E1_AB17               ; AAE9
    CMP #$01                    ; AAEB
    BEQ B0E1_AB0B               ; AAED
    CMP #$02                    ; AAEF
    BEQ B0E1_AAFF               ; AAF1
    LDA RockX                   ; AAF3
    SEC                         ; AAF6
    SBC #$34                    ; AAF7
    STA RockPushX               ; AAF9
    JMP B0E1_AB20               ; AAFC
B0E1_AAFF:
    LDA RockX                   ; AAFF
    SEC                         ; AB02
    SBC #$27                    ; AB03
    STA RockPushX               ; AB05
    JMP B0E1_AB20               ; AB08
B0E1_AB0B:
    LDA RockX                   ; AB0B
    SEC                         ; AB0E
    SBC #$1A                    ; AB0F
    STA RockPushX               ; AB11
    JMP B0E1_AB20               ; AB14
B0E1_AB17:
    LDA RockX                   ; AB17
    SEC                         ; AB1A
    SBC #$0D                    ; AB1B
    STA RockPushX               ; AB1D
B0E1_AB20:
    RTS                         ; AB20
ShiftPushingFoxes:
; each fox slot whose push timer $07EC-$07EF is running: its X $071A-$071D + $15
    LDA FoxPushTimer            ; AB21
    BEQ B0E1_AB2F               ; AB24
    LDA FoxX                    ; AB26
    CLC                         ; AB29
    ADC #$15                    ; AB2A
    STA FoxX                    ; AB2C
B0E1_AB2F:
    LDA FoxPushTimer+1          ; AB2F
    BEQ B0E1_AB3D               ; AB32
    LDA FoxX+1                  ; AB34
    CLC                         ; AB37
    ADC #$15                    ; AB38
    STA FoxX+1                  ; AB3A
B0E1_AB3D:
    LDA FoxPushTimer+2          ; AB3D
    BEQ B0E1_AB4B               ; AB40
    LDA FoxX+2                  ; AB42
    CLC                         ; AB45
    ADC #$15                    ; AB46
    STA FoxX+2                  ; AB48
B0E1_AB4B:
    LDA FoxPushTimer+3          ; AB4B
    BEQ B0E1_AB59               ; AB4E
    LDA FoxX+3                  ; AB50
    CLC                         ; AB53
    ADC #$15                    ; AB54
    STA FoxX+3                  ; AB56
B0E1_AB59:
    RTS                         ; AB59
UpdateTopBranchWalker:
; walker $078C/$078D: right one px every 2 frames (sprites $51-$52, SpawnFallingApple) to X $AE45/$AE79[$0793], then left (sprites $3A-$3B) to X $10, and again
    LDA WalkerGoingRight        ; AB5A
    BEQ B0E1_ABD4               ; AB5D
    JSR SpawnFallingApple       ; AB5F
    LDA WalkerTurnCount         ; AB62
    AND #$03                    ; AB65
    TAX                         ; AB67
    LDA WalkerTurnTableB        ; AB68
    BEQ B0E1_AB78               ; AB6B
    LDA WalkerX                 ; AB6D
    CMP B0E1_AE79,X             ; AB70
    BCC B0E1_AB95               ; AB73
    JMP B0E1_AB80               ; AB75
B0E1_AB78:
    LDA WalkerX                 ; AB78
    CMP B0E1_AE45,X             ; AB7B
    BCC B0E1_AB95               ; AB7E
B0E1_AB80:
    INC WalkerTurnCount         ; AB80
    LDA #$01                    ; AB83
    STA WalkerGoingLeft         ; AB85
    LDA #$00                    ; AB88
    STA WalkerGoingRight        ; AB8A
    LDA #$3A                    ; AB8D
    STA WalkerSprite            ; AB8F
    JMP B0E1_AC31               ; AB92
B0E1_AB95:
    DEC WalkerStepTimer         ; AB95
    LDA WalkerStepTimer         ; AB98
    BNE B0E1_ABA5               ; AB9B
    LDA #$02                    ; AB9D
    STA WalkerStepTimer         ; AB9F
    INC WalkerX                 ; ABA2
B0E1_ABA5:
    DEC WalkerAnimTimer         ; ABA5
    LDA WalkerAnimTimer         ; ABA8
    BNE B0E1_ABC1               ; ABAB
    LDA #$08                    ; ABAD
    STA WalkerAnimTimer         ; ABAF
    INC WalkerSprite            ; ABB2
    LDA WalkerSprite            ; ABB5
    CMP #$53                    ; ABB8
    BCC B0E1_ABC1               ; ABBA
    LDA #$51                    ; ABBC
    STA WalkerSprite            ; ABBE
B0E1_ABC1:
    LDA #$00                    ; ABC1
    STA Addr8000Bank            ; ABC3
    JSR MapRom8000              ; ABC5
    LDA WalkerSprite            ; ABC8
    LDX WalkerX                 ; ABCB
    LDY WalkerY                 ; ABCE
    JSR DrawSpriteAt            ; ABD1
B0E1_ABD4:
    LDA WalkerGoingLeft         ; ABD4
    BEQ B0E1_AC31               ; ABD7
    LDA WalkerX                 ; ABD9
    CMP #$10                    ; ABDC
    BCS B0E1_ABF2               ; ABDE
    LDA #$00                    ; ABE0
    STA WalkerGoingLeft         ; ABE2
    LDA #$01                    ; ABE5
    STA WalkerGoingRight        ; ABE7
    LDA #$51                    ; ABEA
    STA WalkerSprite            ; ABEC
    JMP B0E1_AC31               ; ABEF
B0E1_ABF2:
    DEC WalkerStepTimer         ; ABF2
    LDA WalkerStepTimer         ; ABF5
    BNE B0E1_AC02               ; ABF8
    LDA #$02                    ; ABFA
    STA WalkerStepTimer         ; ABFC
    DEC WalkerX                 ; ABFF
B0E1_AC02:
    DEC WalkerAnimTimer         ; AC02
    LDA WalkerAnimTimer         ; AC05
    BNE B0E1_AC1E               ; AC08
    LDA #$08                    ; AC0A
    STA WalkerAnimTimer         ; AC0C
    INC WalkerSprite            ; AC0F
    LDA WalkerSprite            ; AC12
    CMP #$3C                    ; AC15
    BCC B0E1_AC1E               ; AC17
    LDA #$3A                    ; AC19
    STA WalkerSprite            ; AC1B
B0E1_AC1E:
    LDA #$00                    ; AC1E
    STA Addr8000Bank            ; AC20
    JSR MapRom8000              ; AC22
    LDA WalkerSprite            ; AC25
    LDX WalkerX                 ; AC28
    LDY WalkerY                 ; AC2B
    JSR DrawSpriteAt            ; AC2E
B0E1_AC31:
    RTS                         ; AC31
SpawnFallingApple:
; when the top-branch walker $078C is at X $48, $65, $82 or $9F: X + 1 and a falling object in slot $07A4 (0-3): $0795 = 1, position $079A/$079F from $078C/$078D
    LDA WalkerX                 ; AC32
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
    INC WalkerX                 ; AC48
    LDA AppleSlot               ; AC4B
    TAX                         ; AC4E
    LDA #$01                    ; AC4F
    STA AppleActive,X           ; AC51
    LDA WalkerX                 ; AC54
    STA AppleX,X                ; AC57
    LDA WalkerY                 ; AC5A
    STA AppleY,X                ; AC5D
    INC AppleSlot               ; AC60
    LDA AppleSlot               ; AC63
    CMP #$04                    ; AC66
    BNE B0E1_AC6F               ; AC68
    LDA #$00                    ; AC6A
    STA AppleSlot               ; AC6C
B0E1_AC6F:
    RTS                         ; AC6F
UpdateFallingApples:
; the 4 slots $0795: sprite $1B at $079A/$079F, Y + 1 every 3 frames ($07C6) until $C4
    LDX #$00                    ; AC70
B0E1_AC72:
    LDA AppleActive,X           ; AC72
    BEQ B0E1_ACB2               ; AC75
    LDA AppleX,X                ; AC77
    STA DiffA                   ; AC7A
    LDA AppleY,X                ; AC7C
    STA DiffB                   ; AC7F
    TXA                         ; AC81
    STA SavedSlot               ; AC82
    LDA #$00                    ; AC85
    STA Addr8000Bank            ; AC87
    JSR MapRom8000              ; AC89
    LDA #$1B                    ; AC8C
    LDX DiffA                   ; AC8E
    LDY DiffB                   ; AC90
    JSR DrawSpriteAt            ; AC92
    LDA SavedSlot               ; AC95
    TAX                         ; AC98
    DEC AppleStepTimer,X        ; AC99
    BNE B0E1_ACA6               ; AC9C
    LDA #$03                    ; AC9E
    STA AppleStepTimer,X        ; ACA0
    INC AppleY,X                ; ACA3
B0E1_ACA6:
    LDA AppleY,X                ; ACA6
    CMP #$C4                    ; ACA9
    BCC B0E1_ACB2               ; ACAB
    LDA #$00                    ; ACAD
    STA AppleActive,X           ; ACAF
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
    LDA AppleX,X                ; ACBB
    STA DiffA                   ; ACBE
    LDA Shot1X                  ; ACC0
    STA DiffB                   ; ACC3
    JSR AbsDiffBA               ; ACC5
    LDA DiffResult              ; ACC8
    CMP #$05                    ; ACCB
    BCS B0E1_AD0A               ; ACCD
    LDA AppleY,X                ; ACCF
    STA DiffA                   ; ACD2
    LDA Shot1Y                  ; ACD4
    STA DiffB                   ; ACD7
    JSR AbsDiffBA               ; ACD9
    LDA DiffResult              ; ACDC
    CMP #$05                    ; ACDF
    BCS B0E1_AD0A               ; ACE1
    LDA #$50                    ; ACE3
    STA ComboTimer,X            ; ACE5
    LDA AppleX,X                ; ACE8
    STA ComboX,X                ; ACEB
    LDA AppleY,X                ; ACEE
    SBC #$08                    ; ACF1
    STA ComboY,X                ; ACF3
    DEC ApplesLeft              ; ACF6
    LDA #$00                    ; ACF9
    STA AppleActive,X           ; ACFB
    STA AppleX,X                ; ACFE
    STA AppleY,X                ; AD01
    STA Shot1Active             ; AD04
    JMP B0E1_AD56               ; AD07
B0E1_AD0A:
    LDA AppleX,X                ; AD0A
    STA DiffA                   ; AD0D
    LDA Shot2X                  ; AD0F
    STA DiffB                   ; AD12
    JSR AbsDiffBA               ; AD14
    LDA DiffResult              ; AD17
    CMP #$05                    ; AD1A
    BCS B0E1_AD56               ; AD1C
    LDA AppleY,X                ; AD1E
    STA DiffA                   ; AD21
    LDA Shot2Y                  ; AD23
    STA DiffB                   ; AD26
    JSR AbsDiffBA               ; AD28
    LDA DiffResult              ; AD2B
    CMP #$05                    ; AD2E
    BCS B0E1_AD56               ; AD30
    LDA #$50                    ; AD32
    STA ComboTimer,X            ; AD34
    LDA AppleX,X                ; AD37
    STA ComboX,X                ; AD3A
    LDA AppleY,X                ; AD3D
    SBC #$08                    ; AD40
    STA ComboY,X                ; AD42
    DEC ApplesLeft              ; AD45
    LDA #$00                    ; AD48
    STA AppleActive,X           ; AD4A
    STA AppleX,X                ; AD4D
    STA AppleY,X                ; AD50
    STA Shot2Active             ; AD53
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
    LDA Lives                   ; AD6C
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
    STA VictorySprite           ; ADAC
    LDA #$18                    ; ADAF
    STA VictoryAnimTimer        ; ADB1
    JSR LoadPlayfield           ; ADB4
B0E1_ADB7:
    JSR DrawPlayerNumber        ; ADB7
    JSR DrawScore               ; ADBA
    JSR DrawLives               ; ADBD
    LDA Lives                   ; ADC0
    BEQ B0E1_AE07               ; ADC3
    JSR JmpClrACTFun            ; ADC5
    DEC VictoryAnimTimer        ; ADC8
    LDA VictoryAnimTimer        ; ADCB
    BNE B0E1_ADE4               ; ADCE
    LDA #$18                    ; ADD0
    STA VictoryAnimTimer        ; ADD2
    INC VictorySprite           ; ADD5
    LDA VictorySprite           ; ADD8
    CMP #$58                    ; ADDB
    BNE B0E1_ADE4               ; ADDD
    LDA #$56                    ; ADDF
    STA VictorySprite           ; ADE1
B0E1_ADE4:
    LDA #$00                    ; ADE4
    STA Addr8000Bank            ; ADE6
    JSR MapRom8000              ; ADE8
    LDA VictorySprite           ; ADEB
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
    LDA DiffA                   ; AE0B
    CMP DiffB                   ; AE0D
    BCC B0E1_AE1A               ; AE0F
    SEC                         ; AE11
    SBC DiffB                   ; AE12
    STA DiffResult              ; AE14
    JMP B0E1_AE22               ; AE17
B0E1_AE1A:
    LDA DiffB                   ; AE1A
    SEC                         ; AE1C
    SBC DiffA                   ; AE1D
    STA DiffResult              ; AE1F
B0E1_AE22:
    RTS                         ; AE22
QueueScreenBlockVars:
; QueueScreenBlock with source $0716/$0717, target $0714/$0715, size $0719 x $0718
    LDA BlockSrcOffset          ; AE23
    STA $04                     ; AE26
    LDA BlockSrcOffset+1        ; AE28
    STA $05                     ; AE2B
    LDA BlockPpuOffset          ; AE2D
    STA $02                     ; AE30
    LDA BlockPpuOffset+1        ; AE32
    STA $03                     ; AE35
    LDA BlockCols               ; AE37
    STA $06                     ; AE3A
    LDA BlockRows               ; AE3C
    STA $07                     ; AE3F
    JSR QueueScreenBlock        ; AE41
    RTS                         ; AE44
B0E1_AE45:
; data region $1C2E45-$1C2E45 (table): bank 0E1 $AE45: entry 0 ($A0) of the 4-byte turn X table at $AE45 ($A0, $82, $65, $48), read by CMP $AE45,X at $A74D in WalkFoxOnBottomBranch with X = the fox slot (the caller's loop at $A716: LDX #$00 ... INX / TXA / CMP #$04 / BNE, so 0-3) and by CMP $AE45,X at $AB7B in UpdateTopBranchWalker with X = WalkerTurnCount AND #$03 (AND at $AB65): fox slot 0 and turn 0 read this entry (entries 1-3 at $AE46-$AE48 have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $AE44 sets it too; the bytes after it are read in the recordings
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
