; Fire Fight -- bank $060, file $0C0000-$0C1FFF, CPU $A000-$BFFF
; code 1688 bytes, CPU data 302, graphics 66, untouched 6257
.segment "BANK_060"

    .byte $00
B060_A001:
    LDA StateMajor              ; A001
    AND #$0F                    ; A003
    JSR JumpTableA              ; A005
    .word State40               ; A008
    .word State41               ; A00A
    .word State42               ; A00C
    .word State42               ; A00E
    .word State44               ; A010
    .word State45               ; A012
    .word State46               ; A014
    .word State47               ; A016
    .word State48               ; A018
    .word State49               ; A01A
    .word State4A               ; A01C
    .word State4B               ; A01E
    .word State4C               ; A020
    .word State4D               ; A022
    .word State4E               ; A024
    .word State4F               ; A026
State40:
    LDA #$44                    ; A028
    JSR SetStateMajor           ; A02A
    LDA #$FE                    ; A02D
    STA SndRequest              ; A02F
    JSR ResetScoreAndLives      ; A032
    RTS                         ; A035
    .byte $20,$79,$ED,$A9,$A8,$85,$18,$A5,$19,$09,$1E,$85,$19,$A9,$00,$85
    .byte $8C,$85,$8D,$85,$8E,$85,$8F,$85,$55,$85,$58,$85,$59
; data region $0C0053-$0C0064 (unused): never-run code inside a routine whose bytes before $A053 are identified: LDA #$00, STA $52, JSR $CAE6, LDA #$00, STA $0EDF, LDA #$41, JSR $E1FE, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives an address in it, and no decoded code branches into it
    .byte $A9,$00,$85,$52,$20,$E6,$CA,$A9,$00,$8D,$DF,$0E,$A9,$41,$20,$FE
    .byte $E1,$60
State41:
    JSR RandomNext              ; A065
    JSR BlinkPaletteEntry0460   ; A068
    LDA PadHeld                 ; A06B
    AND #$80                    ; A06D
    BEQ B060_A07B               ; A06F
    LDA #$44                    ; A071
    JSR SetStateMajor           ; A073
    LDA #$FE                    ; A076
    STA SndRequest              ; A078
B060_A07B:
    RTS                         ; A07B
State42:
    RTS                         ; A07C
State44:
    JSR ClearAllObjects         ; A07D
    LDA #$A8                    ; A080
    STA PPUCTRL_Shadow          ; A082
    LDA PPUMASK_Shadow          ; A084
    ORA #$1E                    ; A086
    STA PPUMASK_Shadow          ; A088
    LDA #$00                    ; A08A
    STA CameraY                 ; A08C
    STA CameraY+1               ; A08E
    STA CameraX                 ; A090
    STA CameraX+1               ; A092
    STA StageStartNametable     ; A094
    STA StageStartScrollY       ; A096
    STA StageStartScrollX       ; A098
    LDA CurrentStage            ; A09A
    CLC                         ; A09D
    ADC #$01                    ; A09E
    STA StageNumber             ; A0A0
    JSR LoadStage               ; A0A2
    LDA #$FF                    ; A0A5
    STA ScoreChanged            ; A0A7
    STA LivesChanged            ; A0AA
    JSR DrawScoreIfChanged      ; A0AD
    JSR DrawLivesIfChanged      ; A0B0
    JSR SpawnType00             ; A0B3
    LDA #$45                    ; A0B6
    JSR SetStateMajor           ; A0B8
    RTS                         ; A0BB
State45:
    RTS                         ; A0BC
State46:
    LDA #$01                    ; A0BD
    STA SndRequest              ; A0BF
    JSR ClearAllObjects         ; A0C2
    JSR ResetStageVariables     ; A0C5
    JSR LoadWindowList          ; A0C8
    JSR SpawnType03             ; A0CB
    JSR SpawnType04             ; A0CE
    JSR SpawnType06             ; A0D1
    JSR SpawnType07             ; A0D4
    JSR SpawnStageWindowObjects ; A0D7
    JSR SpawnInEmptyWindows     ; A0DA
    LDA #$47                    ; A0DD
    JSR SetStateMajor           ; A0DF
    RTS                         ; A0E2
State47:
    JSR HandlePause             ; A0E3
    JSR DrawScoreIfChanged      ; A0E6
    JSR DrawLivesIfChanged      ; A0E9
    LDA #$00                    ; A0EC
    STA WindowTogglesThisFrame  ; A0EE
    RTS                         ; A0F1
State48:
    JSR ClearAllObjects         ; A0F2
    JSR SpawnType11             ; A0F5
    JSR SpawnType12             ; A0F8
    LDA #$49                    ; A0FB
    JSR SetStateMajor           ; A0FD
    RTS                         ; A100
State49:
    RTS                         ; A101
State4A:
    JSR ClearAllObjects         ; A102
    LDA #$FE                    ; A105
    STA SndRequest              ; A107
    JSR DrawScoreIfChanged      ; A10A
    JSR DrawLivesIfChanged      ; A10D
    LDA WindowCountLeft         ; A110
    BNE B060_A119               ; A113
    JSR AdvanceStage            ; A115
    RTS                         ; A118
B060_A119:
    JSR RedrawWindowsState4Up   ; A119
    JSR SpawnType13             ; A11C
    LDA #$4B                    ; A11F
    JSR SetStateMajor           ; A121
    LDA #$00                    ; A124
    STA ArrivalOnes             ; A126
    STA ArrivalTens             ; A129
    RTS                         ; A12C
State4B:
    JSR DrawScoreIfChanged      ; A12D
    RTS                         ; A130
State4C:
    JSR ClearAllObjects         ; A131
    LDA #$00                    ; A134
    STA EndScreenPart           ; A136
    STA EndScreenTimer          ; A139
    JSR DrawEndScreenPart       ; A13C
    LDA #$4D                    ; A13F
    JSR SetStateMajor           ; A141
    RTS                         ; A144
State4D:
    JSR DrawEndScreenPart       ; A145
    INC EndScreenTimer          ; A148
    LDA EndScreenTimer          ; A14B
    BNE B060_A155               ; A14E
    LDA #$40                    ; A150
    JSR SetStateMajor           ; A152
B060_A155:
    RTS                         ; A155
State4E:
    JSR ClearAllObjects         ; A156
    JSR SpawnType16             ; A159
    JSR SpawnType16Action3      ; A15C
    LDA #$4F                    ; A15F
    JSR SetStateMajor           ; A161
    JSR DrawScoreIfChanged      ; A164
    JSR DrawLivesIfChanged      ; A167
    RTS                         ; A16A
State4F:
    RTS                         ; A16B
SpawnType00:
; type 0 at X $80, Y 0 (slot from the caller's SpawnObject wrapper)
    LDA #$00                    ; A16C
    STA SpawnType               ; A16E
    LDA #$00                    ; A171
    STA SpawnAction             ; A173
    LDA #$08                    ; A176
    STA SpawnSpriteAttr         ; A178
    LDA #$00                    ; A17B
    STA SpawnHitClass           ; A17D
    LDA #$00                    ; A180
    STA SpawnByte15             ; A182
    LDA #$00                    ; A185
    STA SpawnXHi                ; A187
    LDA #$80                    ; A18A
    STA SpawnX                  ; A18C
    LDA #$00                    ; A18F
    STA SpawnYHi                ; A191
    STA SpawnY                  ; A194
    JSR FinishSpawnRecord       ; A197
    JSR SpawnObjectSlots1to7    ; A19A
    LDA #$01                    ; A19D
    STA SpawnType               ; A19F
    LDA #$00                    ; A1A2
    STA SpawnAction             ; A1A4
    LDA #$28                    ; A1A7
    STA SpawnSpriteAttr         ; A1A9
    LDA #$00                    ; A1AC
    STA SpawnHitClass           ; A1AE
    LDA #$00                    ; A1B1
    STA SpawnByte15             ; A1B3
    LDA #$00                    ; A1B6
    STA SpawnXHi                ; A1B8
    STA SpawnYHi                ; A1BB
    LDA #$80                    ; A1BE
    STA SpawnX                  ; A1C0
    LDA #$FF                    ; A1C3
    STA SpawnY                  ; A1C5
    JSR FinishSpawnRecord       ; A1C8
    JSR SpawnObjectSlots1to7    ; A1CB
    RTS                         ; A1CE
SpawnType03:
; type 3, hit class 2, at X $80, Y $C8
    LDA #$03                    ; A1CF
    STA SpawnType               ; A1D1
    LDA #$00                    ; A1D4
    STA SpawnAction             ; A1D6
    LDA #$08                    ; A1D9
    STA SpawnSpriteAttr         ; A1DB
    LDA #$02                    ; A1DE
    STA SpawnHitClass           ; A1E0
    LDA #$00                    ; A1E3
    STA SpawnByte15             ; A1E5
    LDA #$00                    ; A1E8
    STA SpawnXHi                ; A1EA
    STA SpawnYHi                ; A1ED
    LDA #$80                    ; A1F0
    STA SpawnX                  ; A1F2
    LDA #$C8                    ; A1F5
    STA SpawnY                  ; A1F7
    JSR FinishSpawnRecord       ; A1FA
    JSR SpawnObjectSlot0        ; A1FD
    RTS                         ; A200
SpawnType04:
; type 4, hit class 1, slots 1-7
    LDA #$04                    ; A201
    STA SpawnType               ; A203
    LDA #$00                    ; A206
    STA SpawnAction             ; A208
    LDA #$08                    ; A20B
    STA SpawnSpriteAttr         ; A20D
    LDA #$01                    ; A210
    STA SpawnHitClass           ; A212
    LDA #$00                    ; A215
    STA SpawnByte15             ; A217
    JSR FinishSpawnRecord       ; A21A
    JSR SpawnObjectSlots1to7    ; A21D
    RTS                         ; A220
SpawnType06:
; type 6 at X $CC, Y $DD
    LDA #$06                    ; A221
    STA SpawnType               ; A223
    LDA #$00                    ; A226
    STA SpawnAction             ; A228
    LDA #$08                    ; A22B
    STA SpawnSpriteAttr         ; A22D
    LDA #$00                    ; A230
    STA SpawnHitClass           ; A232
    LDA #$00                    ; A235
    STA SpawnByte15             ; A237
    LDA #$00                    ; A23A
    STA SpawnXHi                ; A23C
    STA SpawnYHi                ; A23F
    LDA #$CC                    ; A242
    STA SpawnX                  ; A244
    LDA #$DD                    ; A247
    STA SpawnY                  ; A249
    JSR FinishSpawnRecord       ; A24C
    JSR SpawnObjectSlots1to7    ; A24F
    RTS                         ; A252
SpawnType07:
; type 7, hit class 3, at X $12, Y $40 (action 5 on stage 8), slots 8-23, $0571 = 2
    LDA #$00                    ; A253
    STA SpawnAction             ; A255
    LDA CurrentStage            ; A258
    CMP #$08                    ; A25B
    BNE B060_A264               ; A25D
    LDA #$05                    ; A25F
    STA SpawnAction             ; A261
B060_A264:
    LDA #$07                    ; A264
    STA SpawnType               ; A266
    LDA #$28                    ; A269
    STA SpawnSpriteAttr         ; A26B
    LDA #$03                    ; A26E
    STA SpawnHitClass           ; A270
    LDA #$00                    ; A273
    STA SpawnByte15             ; A275
    LDA #$00                    ; A278
    STA SpawnXHi                ; A27A
    STA SpawnYHi                ; A27D
    LDA #$12                    ; A280
    STA SpawnX                  ; A282
    LDA #$40                    ; A285
    STA SpawnY                  ; A287
    LDA #$02                    ; A28A
    STA Type7TurnTimer          ; A28C
    JSR FinishSpawnRecord       ; A28F
    JSR SpawnObjectSlots8to23   ; A292
    RTS                         ; A295
SpawnStageWindowObjects:
; SpawnWindowObject as many times as the stage's entry in $A6F2
    LDY CurrentStage            ; A296
    LDA B060_A6F2,Y             ; A299
    STA $02                     ; A29C
B060_A29E:
    JSR SpawnWindowObject       ; A29E
    DEC $02                     ; A2A1
    LDA $02                     ; A2A3
    BNE B060_A29E               ; A2A5
    RTS                         ; A2A7
SpawnWindowObject:
; random free window (index below $0572, $067F = 0): kind 0-2 (RandomBelow) as action and $067F = kind+1, type 5 in slots 8-23
    JSR RandomNext              ; A2A8
    LDA RandomSeed              ; A2AB
    AND #$F0                    ; A2AD
    CMP WindowCount             ; A2AF
    BCC B060_A2B7               ; A2B2
    JMP SpawnWindowObject       ; A2B4
B060_A2B7:
    TAY                         ; A2B7
    LDA WindowRecords,Y         ; A2B8
    BNE SpawnWindowObject       ; A2BB
    LDA #$03                    ; A2BD
    STA $00                     ; A2BF
    JSR RandomBelow             ; A2C1
    LDA $00                     ; A2C4
    STA SpawnAction             ; A2C6
    CLC                         ; A2C9
    ADC #$01                    ; A2CA
    STA WindowRecords,Y         ; A2CC
    LDA #$00                    ; A2CF
    STA WindowRecords+3,Y       ; A2D1
    LDA #$05                    ; A2D4
    STA SpawnType               ; A2D6
    LDA #$48                    ; A2D9
    STA SpawnSpriteAttr         ; A2DB
    LDA #$09                    ; A2DE
    STA SpawnHitClass           ; A2E0
    STY SpawnByte15             ; A2E3
    JSR FinishSpawnRecord       ; A2E6
    JSR SpawnObjectSlots8to23   ; A2E9
    RTS                         ; A2EC
SpawnInEmptyWindows:
; SpawnType08InWindow for every window whose state is 0, up to the $FF end mark
    LDY #$00                    ; A2ED
B060_A2EF:
    LDA WindowRecords,Y         ; A2EF
    CMP #$FF                    ; A2F2
    BEQ B060_A30C               ; A2F4
    CMP #$00                    ; A2F6
    BEQ B060_A302               ; A2F8
B060_A2FA:
    TYA                         ; A2FA
    CLC                         ; A2FB
    ADC #$10                    ; A2FC
    TAY                         ; A2FE
    JMP B060_A2EF               ; A2FF
B060_A302:
    TYA                         ; A302
    PHA                         ; A303
    JSR SpawnType08InWindow     ; A304
    PLA                         ; A307
    TAY                         ; A308
    JMP B060_A2FA               ; A309
B060_A30C:
    RTS                         ; A30C
SpawnType08InWindow:
; window Y: $0682 = 5, random kind + stage table $A6E8 as action, $067F = action+4, type 8
    LDA #$05                    ; A30D
    STA WindowRecords+3,Y       ; A30F
    LDA #$03                    ; A312
    STA $00                     ; A314
    JSR RandomBelow             ; A316
    LDA $00                     ; A319
    LDX CurrentStage            ; A31B
    LDA B060_A6E8,X             ; A31E
    CLC                         ; A321
    ADC $00                     ; A322
    STA SpawnAction             ; A324
    CLC                         ; A327
    ADC #$04                    ; A328
    STA WindowRecords,Y         ; A32A
    JSR GetWindowScreenOffset   ; A32D
    LDA #$08                    ; A330
    STA SpawnType               ; A332
    LDA #$68                    ; A335
    STA SpawnSpriteAttr         ; A337
    LDA #$0A                    ; A33A
    STA SpawnHitClass           ; A33C
    STY SpawnByte15             ; A33F
    JSR FinishSpawnRecord       ; A342
    JSR SpawnObjectSlots8to23   ; A345
    RTS                         ; A348
LoadWindowList:
; X/Y pairs of the stage ($05AF, table $A6FC) into the 16-byte window records, $FF end mark, $0572 = end index
    LDA CurrentStage            ; A349
    ASL A                       ; A34C
    TAX                         ; A34D
    LDA B060_A6FC,X             ; A34E
    STA $00                     ; A351
    LDA B060_A6FC+1,X           ; A353
    STA $01                     ; A356
    LDX #$00                    ; A358
    LDY #$00                    ; A35A
B060_A35C:
    LDA ($00),Y                 ; A35C
    INY                         ; A35E
    CMP #$FF                    ; A35F
    BEQ B060_A379               ; A361
    STA WindowRecords+1,X       ; A363
    LDA ($00),Y                 ; A366
    INY                         ; A368
    STA WindowRecords+2,X       ; A369
    LDA #$00                    ; A36C
    STA WindowRecords,X         ; A36E
    TXA                         ; A371
    CLC                         ; A372
    ADC #$10                    ; A373
    TAX                         ; A375
    JMP B060_A35C               ; A376
B060_A379:
    LDA #$FF                    ; A379
    STA WindowRecords,X         ; A37B
    STX WindowCount             ; A37E
    RTS                         ; A381
DrawScoreIfChanged:
; if $0574: four digit blocks for $05C2-$05BF at screen offsets $06E2-$06E8 (QueueDigitBlock)
    LDA ScoreChanged            ; A382
    BEQ B060_A3C4               ; A385
    LDA #$00                    ; A387
    STA ScoreChanged            ; A389
    LDA #$06                    ; A38C
    STA $03                     ; A38E
    LDA #$E2                    ; A390
    STA $02                     ; A392
    LDA ScoreDigits+3           ; A394
    JSR QueueDigitBlock         ; A397
    LDA #$06                    ; A39A
    STA $03                     ; A39C
    LDA #$E4                    ; A39E
    STA $02                     ; A3A0
    LDA ScoreDigits+2           ; A3A2
    JSR QueueDigitBlock         ; A3A5
    LDA #$06                    ; A3A8
    STA $03                     ; A3AA
    LDA #$E6                    ; A3AC
    STA $02                     ; A3AE
    LDA ScoreDigits+1           ; A3B0
    JSR QueueDigitBlock         ; A3B3
    LDA #$06                    ; A3B6
    STA $03                     ; A3B8
    LDA #$E8                    ; A3BA
    STA $02                     ; A3BC
    LDA ScoreDigits             ; A3BE
    JSR QueueDigitBlock         ; A3C1
B060_A3C4:
    RTS                         ; A3C4
QueueDigitBlock:
; digit A: the 1x1 block at offset $0800 + 2*A, queued at ($02)
    ASL A                       ; A3C5
    CLC                         ; A3C6
    ADC #$00                    ; A3C7
    STA $04                     ; A3C9
    LDA #$08                    ; A3CB
    ADC #$00                    ; A3CD
    STA $05                     ; A3CF
    LDA #$01                    ; A3D1
    STA $06                     ; A3D3
    STA $07                     ; A3D5
    JSR QueueScreenBlockX2      ; A3D7
    RTS                         ; A3DA
DrawLivesIfChanged:
; if $0575: the digit block for $05C5 at screen offset $06F8
    LDA LivesChanged            ; A3DB
    BEQ B060_A405               ; A3DE
    LDA #$00                    ; A3E0
    STA LivesChanged            ; A3E2
    LDA Lives                   ; A3E5
    ASL A                       ; A3E8
    CLC                         ; A3E9
    ADC #$00                    ; A3EA
    STA $04                     ; A3EC
    LDA #$08                    ; A3EE
    ADC #$00                    ; A3F0
    STA $05                     ; A3F2
    LDA #$06                    ; A3F4
    STA $03                     ; A3F6
    LDA #$F8                    ; A3F8
    STA $02                     ; A3FA
    LDA #$01                    ; A3FC
    STA $06                     ; A3FE
    STA $07                     ; A400
    JSR QueueScreenBlockX2      ; A402
B060_A405:
    RTS                         ; A405
SpawnType11:
; type $11, action 1, at X $80, Y $10
    LDA #$01                    ; A406
    STA SpawnAction             ; A408
    LDA #$11                    ; A40B
    STA SpawnType               ; A40D
    LDA #$00                    ; A410
    STA SpawnHitClass           ; A412
    LDA #$48                    ; A415
    STA SpawnSpriteAttr         ; A417
    LDA #$00                    ; A41A
    STA SpawnByte15             ; A41C
    LDA #$10                    ; A41F
    STA SpawnY                  ; A421
    LDA #$80                    ; A424
    STA SpawnX                  ; A426
    LDA #$00                    ; A429
    STA SpawnYHi                ; A42B
    STA SpawnXHi                ; A42E
    JSR FinishSpawnRecord       ; A431
    JSR SpawnObjectSlots1to7    ; A434
    RTS                         ; A437
SpawnType12:
; type $12 at X $80, Y $10
    LDA #$12                    ; A438
    STA SpawnType               ; A43A
    LDA #$00                    ; A43D
    STA SpawnHitClass           ; A43F
    LDA #$00                    ; A442
    STA SpawnByte15             ; A444
    LDA #$00                    ; A447
    STA SpawnAction             ; A449
    LDA #$08                    ; A44C
    STA SpawnSpriteAttr         ; A44E
    LDA #$10                    ; A451
    STA SpawnY                  ; A453
    LDA #$80                    ; A456
    STA SpawnX                  ; A458
    LDA #$00                    ; A45B
    STA SpawnYHi                ; A45D
    STA SpawnXHi                ; A460
    JSR FinishSpawnRecord       ; A463
    JSR SpawnObjectSlots1to7    ; A466
    RTS                         ; A469
SpawnType13:
; type $13 at X $FF, Y $C4
    LDA #$13                    ; A46A
    STA SpawnType               ; A46C
    LDA #$00                    ; A46F
    STA SpawnAction             ; A471
    LDA #$08                    ; A474
    STA SpawnSpriteAttr         ; A476
    LDA #$00                    ; A479
    STA SpawnHitClass           ; A47B
    LDA #$00                    ; A47E
    STA SpawnByte15             ; A480
    LDA #$C4                    ; A483
    STA SpawnY                  ; A485
    LDA #$FF                    ; A488
    STA SpawnX                  ; A48A
    LDA #$00                    ; A48D
    STA SpawnYHi                ; A48F
    STA SpawnXHi                ; A492
    JSR FinishSpawnRecord       ; A495
    JSR SpawnObjectSlots1to7    ; A498
    RTS                         ; A49B
BlinkPaletteEntry0460:
; every 32 frames ($057D) toggles $0460 between $20 and $22 (title state $41)
    INC PaletteBlinkTimer       ; A49C
    LDA PaletteBlinkTimer       ; A49F
    CMP #$20                    ; A4A2
    BCC B060_A4B9               ; A4A4
    LDA #$00                    ; A4A6
    STA PaletteBlinkTimer       ; A4A8
    LDY #$20                    ; A4AB
    LDA PaletteBytes+96         ; A4AD
    CMP #$22                    ; A4B0
    BEQ B060_A4B6               ; A4B2
    LDY #$22                    ; A4B4
B060_A4B6:
    STY PaletteBytes+96         ; A4B6
B060_A4B9:
    RTS                         ; A4B9
ResetStageVariables:
; ClearWindowTables and clears $0570-$0581
    JSR ClearWindowTables       ; A4BA
    LDA #$00                    ; A4BD
    STA Type0AnimDone           ; A4BF
    STA Type7TurnTimer          ; A4C2
    STA WindowCount             ; A4C5
    STA GravityPhase            ; A4C8
    STA Item0DTaken             ; A4CB
    STA Item0CTaken             ; A4CE
    STA ArrivalOnes             ; A4D1
    STA ArrivalTens             ; A4D4
    STA Type15SpawnTimer        ; A4D7
    STA WindowCountLeft         ; A4DA
    STA Type15Pending           ; A4DD
    STA PaletteBlinkTimer       ; A4E0
    STA SwayTimer               ; A4E3
    STA SwayDirection           ; A4E6
    STA BouncerLost             ; A4E9
    STA EndScreenPart           ; A4EC
    STA EndScreenTimer          ; A4EF
    STA Unused0583              ; A4F2
    STA WindowTogglesThisFrame  ; A4F5
    LDA #$FF                    ; A4F8
    STA ScoreChanged            ; A4FA
    STA LivesChanged            ; A4FD
    RTS                         ; A500
ClearWindowTables:
; clears $067F-$077E and $066F-$067E
    LDX #$00                    ; A501
B060_A503:
    LDA #$00                    ; A503
    STA WindowRecords,X         ; A505
    INX                         ; A508
    CPX #$00                    ; A509
    BNE B060_A503               ; A50B
    LDX #$00                    ; A50D
B060_A50F:
    LDA #$00                    ; A50F
    STA $066F,X                 ; A511
    INX                         ; A514
    CPX #$10                    ; A515
    BNE B060_A50F               ; A517
    RTS                         ; A519
ResetScoreAndLives:
; clears $05AF-$05B3 and the score $05BF-$05C4, lives $05C5 = 5
    LDA #$00                    ; A51A
    STA CurrentStage            ; A51C
    STA PadObjSlot              ; A51F
    STA BouncerSlot             ; A522
    STA Unused05B2              ; A525
    STA TruckSlot               ; A528
    STA ScoreDigits             ; A52B
    STA ScoreDigits+1           ; A52E
    STA ScoreDigits+2           ; A531
    STA ScoreDigits+3           ; A534
    STA PointsCount             ; A537
    STA PointsCount+1           ; A53A
    LDA #$05                    ; A53D
    STA Lives                   ; A53F
    RTS                         ; A542
SpawnType16:
; type $16 at X 0, Y $68, slots 1-7
    LDA #$16                    ; A543
    STA SpawnType               ; A545
    LDA #$00                    ; A548
    STA SpawnAction             ; A54A
    LDA #$08                    ; A54D
    STA SpawnSpriteAttr         ; A54F
    LDA #$00                    ; A552
    STA SpawnHitClass           ; A554
    LDA #$00                    ; A557
    STA SpawnByte15             ; A559
    LDA #$00                    ; A55C
    STA SpawnXHi                ; A55E
    STA SpawnX                  ; A561
    STA SpawnYHi                ; A564
    LDA #$68                    ; A567
    STA SpawnY                  ; A569
    JSR FinishSpawnRecord       ; A56C
    JSR SpawnObjectSlots1to7    ; A56F
    RTS                         ; A572
SpawnType16Action3:
; type $16, action 3, at X $FF, Y $88
    LDA #$16                    ; A573
    STA SpawnType               ; A575
    LDA #$03                    ; A578
    STA SpawnAction             ; A57A
    LDA #$08                    ; A57D
    STA SpawnSpriteAttr         ; A57F
    LDA #$00                    ; A582
    STA SpawnHitClass           ; A584
    LDA #$00                    ; A587
    STA SpawnByte15             ; A589
    LDA #$00                    ; A58C
    STA SpawnXHi                ; A58E
    STA SpawnYHi                ; A591
    LDA #$FF                    ; A594
    STA SpawnX                  ; A596
    LDA #$88                    ; A599
    STA SpawnY                  ; A59B
    JSR FinishSpawnRecord       ; A59E
    JSR SpawnObjectSlots1to7    ; A5A1
    RTS                         ; A5A4
FinishSpawnRecord:
; default fields of the record at $0E02 and ($04) = $0E02
    LDA #$00                    ; A5A5
    STA SpawnAnimSet            ; A5A7
    LDA #$00                    ; A5AA
    STA SpawnAngle              ; A5AC
    LDA #$00                    ; A5AF
    STA SpawnFlags              ; A5B1
    LDA #$FF                    ; A5B4
    STA SpawnHealth             ; A5B6
    LDA #$00                    ; A5B9
    STA SpawnDamage             ; A5BB
    LDA #$06                    ; A5BE
    STA SpawnProBank            ; A5C0
    LDA #$02                    ; A5C3
    STA SpawnFrameBank          ; A5C5
    LDA #$02                    ; A5C8
    STA $04                     ; A5CA
    LDA #$0E                    ; A5CC
    STA $05                     ; A5CE
    RTS                         ; A5D0
AdvanceStage:
; $05AF + 1; state $44 below 10, else state $4C
    INC CurrentStage            ; A5D1
    LDA CurrentStage            ; A5D4
    CMP #$0A                    ; A5D7
    BCC B060_A5E1               ; A5D9
    LDA #$4C                    ; A5DB
    JSR SetStateMajor           ; A5DD
    RTS                         ; A5E0
B060_A5E1:
    LDA #$44                    ; A5E1
    JSR SetStateMajor           ; A5E3
    RTS                         ; A5E6
DrawEndScreenPart:
; while $0581 < 3: a 4 x 3 block from screen offset $08C0 + 8n to $02D4 + 8n, $0581 + 1 (states $4C/$4D after stage 10)
    LDA EndScreenPart           ; A5E7
    CMP #$03                    ; A5EA
    BCS B060_A61A               ; A5EC
    LDA EndScreenPart           ; A5EE
    ASL A                       ; A5F1
    ASL A                       ; A5F2
    ASL A                       ; A5F3
    PHA                         ; A5F4
    CLC                         ; A5F5
    ADC #$D4                    ; A5F6
    STA $02                     ; A5F8
    LDA #$00                    ; A5FA
    ADC #$02                    ; A5FC
    STA $03                     ; A5FE
    PLA                         ; A600
    CLC                         ; A601
    ADC #$C0                    ; A602
    STA $04                     ; A604
    LDA #$08                    ; A606
    ADC #$00                    ; A608
    STA $05                     ; A60A
    LDA #$04                    ; A60C
    STA $06                     ; A60E
    LDA #$03                    ; A610
    STA $07                     ; A612
    JSR QueueScreenBlockX2      ; A614
    INC EndScreenPart           ; A617
B060_A61A:
    RTS                         ; A61A
GetWindowScreenOffset:
; screen offset of window Y from its record ($0681,Y - 8 and $0680,Y - 8)
    LDA WindowRecords+2,Y       ; A61B
    SEC                         ; A61E
    SBC #$08                    ; A61F
    STA $00                     ; A621
    LDA #$00                    ; A623
    STA $01                     ; A625
    ASL $00                     ; A627
    ROL $01                     ; A629
    ASL $00                     ; A62B
    ROL $01                     ; A62D
    ASL $00                     ; A62F
    ROL $01                     ; A631
    LDA WindowRecords+1,Y       ; A633
    SEC                         ; A636
    SBC #$08                    ; A637
    STA $04                     ; A639
    LSR $04                     ; A63B
    LSR $04                     ; A63D
    LDA $00                     ; A63F
    CLC                         ; A641
    ADC $04                     ; A642
    STA WindowRecords+5,Y       ; A644
    LDA $01                     ; A647
    ADC #$00                    ; A649
    STA WindowRecords+6,Y       ; A64B
    RTS                         ; A64E
RedrawWindowsState4Up:
; RedrawWindow for each window whose state is 4 or more
    LDY #$00                    ; A64F
B060_A651:
    LDA WindowRecords,Y         ; A651
    BEQ B060_A661               ; A654
    CMP #$FF                    ; A656
    BEQ B060_A669               ; A658
    CMP #$04                    ; A65A
    BCC B060_A661               ; A65C
    JSR RedrawWindow            ; A65E
B060_A661:
    TYA                         ; A661
    CLC                         ; A662
    ADC #$10                    ; A663
    TAY                         ; A665
    JMP B060_A651               ; A666
B060_A669:
    RTS                         ; A669
RedrawWindow:
; 2x2 block from screen offset $0684,Y back to the same offset
    LDA WindowRecords+5,Y       ; A66A
    STA $04                     ; A66D
    STA $02                     ; A66F
    LDA WindowRecords+6,Y       ; A671
    STA $05                     ; A674
    STA $03                     ; A676
    LDA #$02                    ; A678
    STA $06                     ; A67A
    STA $07                     ; A67C
    JSR QueueScreenBlockX2      ; A67E
    RTS                         ; A681
SpawnPauseObject:
; HandlePause on Start (JSR at $E9B3): sound $17, spawns object type $17 at X $92, Y $88 (banks 6/2) from slot 2 to 13, as in the other games' SpawnPauseObject
    LDA #$17                    ; A682
    STA SndRequest              ; A684
    LDY #$00                    ; A687
    LDA #$17                    ; A689
    STA SpawnType               ; A68B
    LDA #$00                    ; A68E
    STA SpawnAction             ; A690
    LDA #$00                    ; A693
    STA SpawnAnimSet            ; A695
    LDA #$00                    ; A698
    STA SpawnAngle              ; A69A
    LDA #$88                    ; A69D
    STA SpawnY                  ; A69F
    LDA #$00                    ; A6A2
    STA SpawnYHi                ; A6A4
    LDA #$92                    ; A6A7
    STA SpawnX                  ; A6A9
    LDA #$00                    ; A6AC
    STA SpawnXHi                ; A6AE
    LDA #$00                    ; A6B1
    STA SpawnHitClass           ; A6B3
    LDA #$00                    ; A6B6
    STA SpawnFlags              ; A6B8
    LDA #$FF                    ; A6BB
    STA SpawnHealth             ; A6BD
    LDA #$00                    ; A6C0
    STA SpawnDamage             ; A6C2
    LDA #$06                    ; A6C5
    STA SpawnProBank            ; A6C7
    LDA #$02                    ; A6CA
    STA SpawnFrameBank          ; A6CC
    LDA #$08                    ; A6CF
    STA SpawnSpriteAttr         ; A6D1
    LDA #$00                    ; A6D4
    STA SpawnByte15             ; A6D6
    LDA #$02                    ; A6D9
    STA $04                     ; A6DB
    LDA #$0E                    ; A6DD
    STA $05                     ; A6DF
    JSR EmptyHook               ; A6E1
    JSR SpawnObjectSlots1to7    ; A6E4
    RTS                         ; A6E7
B060_A6E8:
; data region $0C06E8-$0C06F1 (table): bank 060 $A6E8: one byte per stage, read by SpawnType08InWindow ($A31E) indexed by stage $05AF; AdvanceStage ($A5D1) keeps $05AF in 0-9 (CMP #$0A), so 10 entries
    .byte $09,$06,$06,$03,$00,$03,$00,$09,$09,$06
B060_A6F2:
; data region $0C06F2-$0C06FB (table): bank 060 $A6F2: windows to spawn per stage, read by SpawnStageWindowObjects ($A299) indexed by stage $05AF (0-9, AdvanceStage CMP #$0A)
    .byte $05,$04,$03,$04,$05,$06,$06,$04,$07,$07
B060_A6FC:
; data region $0C06FC-$0C070F (table): bank 060 $A6FC: 10 word pointers to the stages' window lists, read by LoadWindowList ($A34E) indexed by stage $05AF (0-9)
    .addr B060_A710             ; A6FC
    .addr B060_A725             ; A6FE
    .addr B060_A734             ; A700
    .addr B060_A743             ; A702
    .addr B060_A756             ; A704
    .addr B060_A76B             ; A706
    .addr B060_A788             ; A708
    .addr B060_A7A5             ; A70A
    .addr B060_A7BC             ; A70C
    .addr B060_A7D9             ; A70E
B060_A710:
; data region $0C0710-$0C07F7 (table): bank 060 $A710-$A7F7: the window lists of stages 0-9 (X/Y byte pairs, each ended by $FF), read by LoadWindowList ($A35C) through the pointers at $A6FC
    .byte $48,$38,$78,$38,$88,$38,$B8,$38,$48,$58,$58,$58,$78,$58,$A8,$58
    .byte $58,$78,$88,$78,$FF
B060_A725:
    .byte $38,$28,$38,$48,$38,$68,$C8,$28,$C8,$48,$C8,$68,$C8,$88,$FF
B060_A734:
    .byte $28,$68,$48,$68,$68,$68,$98,$78,$A8,$68,$B8,$58,$C8,$48,$FF
B060_A743:
    .byte $68,$38,$78,$38,$88,$38,$98,$38,$58,$68,$98,$68,$A8,$68,$78,$88
    .byte $88,$88,$FF
B060_A756:
    .byte $28,$38,$58,$38,$A8,$38,$D8,$38,$28,$68,$58,$68,$D8,$68,$28,$88
    .byte $A8,$88,$D8,$88,$FF
B060_A76B:
    .byte $28,$28,$48,$28,$68,$28,$A8,$38,$B8,$38,$C8,$38,$38,$48,$48,$48
    .byte $68,$48,$A8,$58,$48,$68,$68,$68,$98,$78,$58,$88,$FF
B060_A788:
    .byte $98,$38,$38,$48,$58,$48,$D8,$48,$38,$58,$58,$58,$78,$58,$98,$58
    .byte $38,$68,$78,$68,$98,$68,$B8,$68,$78,$78,$B8,$88,$FF
B060_A7A5:
    .byte $28,$38,$58,$38,$A8,$38,$28,$68,$58,$68,$A8,$68,$D8,$68,$28,$88
    .byte $58,$88,$A8,$88,$D8,$88,$FF
B060_A7BC:
    .byte $38,$28,$A8,$28,$C8,$28,$88,$38,$38,$48,$58,$48,$A8,$48,$C8,$48
    .byte $78,$58,$88,$58,$38,$68,$58,$68,$C8,$68,$78,$78,$FF
B060_A7D9:
    .incbin "baserom.bin", $0C07D9, $1827   ; 0% drawn as graphics, 0% read by CPU
