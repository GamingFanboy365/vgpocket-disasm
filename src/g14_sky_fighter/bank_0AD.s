; Sky Fighter -- bank $0AD, file $15A000-$15BFFF, CPU $A000-$BFFF
; code 6404 bytes, CPU data 17, graphics 0, untouched 4797
.segment "BANK_0AD"

; data region $15A000-$15A000 (unused): bank number byte $0D (the bank's place in the program block, $0AD - $A0); bank 0AD code starts at $A001 and no code reads $A000 (no operand or immediate pair gives it in banks 0AC-0AF)
    .byte $0D
MoveEnemyKindsC0Up:
; MoveEnemySlot's kind chain continued from $D46B: kinds $C0, $D0, $D2, $D4, $D5 and $E0 move by their own rules, each ends in StepToNextEnemy
    CMP #$C0                    ; A001
    BEQ B0AD_A008               ; A003
    JMP B0AD_A070               ; A005
B0AD_A008:
    INC EnemyFireTimer,X        ; A008
    LDA EnemyState,X            ; A00B
    CMP #$80                    ; A00E
    BEQ B0AD_A03F               ; A010
    INC EnemyY,X                ; A012
    INC EnemyY,X                ; A015
    INC EnemyY,X                ; A018
    INC EnemyY,X                ; A01B
    INC EnemyY,X                ; A01E
    INC EnemyY,X                ; A021
    LDA EnemyY,X                ; A024
    CMP #$A0                    ; A027
    BCS B0AD_A02E               ; A029
    JMP B0AD_A06D               ; A02B
B0AD_A02E:
    LDA #$80                    ; A02E
    STA EnemyState,X            ; A030
    LDA EnemyX,X                ; A033
    SEC                         ; A036
    SBC #$08                    ; A037
    STA EnemyX,X                ; A039
    JMP B0AD_A06D               ; A03C
B0AD_A03F:
    DEC EnemyY,X                ; A03F
    DEC EnemyY,X                ; A042
    LDA EnemyMoveY,X            ; A045
    CMP #$09                    ; A048
    BCS B0AD_A058               ; A04A
    INC EnemyMoveY,X            ; A04C
    LDY EnemyMoveY,X            ; A04F
    LDA LDB37,Y                 ; A052
    STA EnemySprite,X           ; A055
B0AD_A058:
    LDA EnemyY,X                ; A058
    CMP #$08                    ; A05B
    BCS B0AD_A06D               ; A05D
    LDA #$00                    ; A05F
    STA EnemyFireTimer,X        ; A061
    STA EnemyKind,X             ; A064
    STA EnemyState,X            ; A067
    STA EnemyMoveY,X            ; A06A
B0AD_A06D:
    JMP StepToNextEnemy         ; A06D
B0AD_A070:
    CMP #$D0                    ; A070
    BEQ B0AD_A077               ; A072
    JMP B0AD_A092               ; A074
B0AD_A077:
    INC EnemyFireTimer,X        ; A077
    INC EnemyY,X                ; A07A
    INC EnemyY,X                ; A07D
    LDA EnemyY,X                ; A080
    CMP #$F8                    ; A083
    BCC B0AD_A08F               ; A085
    LDA #$00                    ; A087
    STA EnemyFireTimer,X        ; A089
    STA EnemyKind,X             ; A08C
B0AD_A08F:
    JMP StepToNextEnemy         ; A08F
B0AD_A092:
    CMP #$D2                    ; A092
    BEQ B0AD_A099               ; A094
    JMP B0AD_A0FC               ; A096
B0AD_A099:
    INC EnemyFireTimer,X        ; A099
    LDA EnemyMoveY,X            ; A09C
    CMP #$05                    ; A09F
    BCS B0AD_A0A8               ; A0A1
    LDA #$01                    ; A0A3
    STA EnemyState,X            ; A0A5
B0AD_A0A8:
    CMP #$18                    ; A0A8
    BCC B0AD_A0B5               ; A0AA
    CMP #$1E                    ; A0AC
    BCS B0AD_A0B5               ; A0AE
    LDA #$01                    ; A0B0
    STA EnemyState,X            ; A0B2
B0AD_A0B5:
    INC EnemyY,X                ; A0B5
    INC EnemyY,X                ; A0B8
    LDA EnemyState,X            ; A0BB
    CMP #$00                    ; A0BE
    BEQ B0AD_A0C8               ; A0C0
    DEC EnemyState,X            ; A0C2
    JMP B0AD_A0EA               ; A0C5
B0AD_A0C8:
    LDA EnemyMoveY,X            ; A0C8
    CMP #$18                    ; A0CB
    BCS B0AD_A0D5               ; A0CD
    INC EnemyX,X                ; A0CF
    JMP B0AD_A0D8               ; A0D2
B0AD_A0D5:
    DEC EnemyX,X                ; A0D5
B0AD_A0D8:
    LDA EnemyY,X                ; A0D8
    CMP #$F8                    ; A0DB
    BCC B0AD_A0EA               ; A0DD
    LDA #$00                    ; A0DF
    STA EnemyFireTimer,X        ; A0E1
    STA EnemyKind,X             ; A0E4
    STA EnemyMoveY,X            ; A0E7
B0AD_A0EA:
    INC EnemyMoveY,X            ; A0EA
    LDA EnemyMoveY,X            ; A0ED
    CMP #$30                    ; A0F0
    BCC B0AD_A0F9               ; A0F2
    LDA #$00                    ; A0F4
    STA EnemyMoveY,X            ; A0F6
B0AD_A0F9:
    JMP StepToNextEnemy         ; A0F9
B0AD_A0FC:
    CMP #$D4                    ; A0FC
    BEQ B0AD_A103               ; A0FE
    JMP B0AD_A166               ; A100
B0AD_A103:
    INC EnemyFireTimer,X        ; A103
    LDA EnemyMoveY,X            ; A106
    CMP #$05                    ; A109
    BCS B0AD_A112               ; A10B
    LDA #$01                    ; A10D
    STA EnemyState,X            ; A10F
B0AD_A112:
    CMP #$18                    ; A112
    BCC B0AD_A11F               ; A114
    CMP #$1E                    ; A116
    BCS B0AD_A11F               ; A118
    LDA #$01                    ; A11A
    STA EnemyState,X            ; A11C
B0AD_A11F:
    INC EnemyY,X                ; A11F
    INC EnemyY,X                ; A122
    LDA EnemyState,X            ; A125
    CMP #$00                    ; A128
    BEQ B0AD_A132               ; A12A
    DEC EnemyState,X            ; A12C
    JMP B0AD_A154               ; A12F
B0AD_A132:
    LDA EnemyMoveY,X            ; A132
    CMP #$18                    ; A135
    BCS B0AD_A13F               ; A137
    DEC EnemyX,X                ; A139
    JMP B0AD_A142               ; A13C
B0AD_A13F:
    INC EnemyX,X                ; A13F
B0AD_A142:
    LDA EnemyY,X                ; A142
    CMP #$F8                    ; A145
    BCC B0AD_A154               ; A147
    LDA #$00                    ; A149
    STA EnemyFireTimer,X        ; A14B
    STA EnemyKind,X             ; A14E
    STA EnemyMoveY,X            ; A151
B0AD_A154:
    INC EnemyMoveY,X            ; A154
    LDA EnemyMoveY,X            ; A157
    CMP #$30                    ; A15A
    BCC B0AD_A163               ; A15C
    LDA #$00                    ; A15E
    STA EnemyMoveY,X            ; A160
B0AD_A163:
    JMP StepToNextEnemy         ; A163
B0AD_A166:
    CMP #$D5                    ; A166
    BEQ B0AD_A16D               ; A168
    JMP B0AD_A185               ; A16A
B0AD_A16D:
    INC EnemyFireTimer,X        ; A16D
    INC EnemyY,X                ; A170
    LDA EnemyY,X                ; A173
    CMP #$F8                    ; A176
    BCC B0AD_A182               ; A178
    LDA #$00                    ; A17A
    STA EnemyFireTimer,X        ; A17C
    STA EnemyKind,X             ; A17F
B0AD_A182:
    JMP StepToNextEnemy         ; A182
B0AD_A185:
    CMP #$E0                    ; A185
    BEQ B0AD_A18C               ; A187
    JMP StepToNextEnemy         ; A189
B0AD_A18C:
    INC EnemyX,X                ; A18C
    INC EnemyX,X                ; A18F
    LDA EnemyFireTimer,X        ; A192
    CMP #$05                    ; A195
    BCS B0AD_A1A2               ; A197
    LDA LDB48                   ; A199
    STA EnemySprite,X           ; A19C
    JMP B0AD_A1A8               ; A19F
B0AD_A1A2:
    LDA LDB49                   ; A1A2
    STA EnemySprite,X           ; A1A5
B0AD_A1A8:
    INC EnemyFireTimer,X        ; A1A8
    LDA EnemyFireTimer,X        ; A1AB
    CMP #$0A                    ; A1AE
    BCC B0AD_A1B7               ; A1B0
    LDA #$00                    ; A1B2
    STA EnemyFireTimer,X        ; A1B4
B0AD_A1B7:
    LDA EnemyX,X                ; A1B7
    CMP #$FA                    ; A1BA
    BCC B0AD_A1C6               ; A1BC
    LDA #$00                    ; A1BE
    STA EnemyKind,X             ; A1C0
    STA EnemyFireTimer,X        ; A1C3
B0AD_A1C6:
    JMP StepToNextEnemy         ; A1C6
StepToNextEnemy:
; INX, $0602 = X; back to MoveEnemies' loop ($CE15) while X < $20, else RTS
    INX                         ; A1C9
    STX LoopIndex               ; A1CA
    LDA LoopIndex               ; A1CD
    CMP #$20                    ; A1D0
    BCS B0AD_A1D7               ; A1D2
    JMP MoveEnemySlot           ; A1D4
B0AD_A1D7:
    RTS                         ; A1D7
PauseUntilStart:
; MoveEnemies on Start: each frame sprite $DF78 at ($7A,$60) until Start is pressed again, then ResumeMoveEnemies
    LDA #$00                    ; A1D8
    STA LoopIndex               ; A1DA
B0AD_A1DD:
    LDY LoopIndex               ; A1DD
    JSR JmpClrACTFun            ; A1E0
    LDA LDF78                   ; A1E3
    LDX #$7A                    ; A1E6
    LDY #$60                    ; A1E8
    JSR DrawSpriteAt            ; A1EA
    JSR EndFrame                ; A1ED
    INC LoopIndex               ; A1F0
    LDA LoopIndex               ; A1F3
    CMP #$0A                    ; A1F6
    BCC B0AD_A1FF               ; A1F8
    LDA #$00                    ; A1FA
    STA LoopIndex               ; A1FC
B0AD_A1FF:
    JSR JmpBiosKeyFun           ; A1FF
    LDA PadPressed              ; A202
    CMP #$10                    ; A204
    BNE B0AD_A1DD               ; A206
    JMP ResumeMoveEnemies       ; A208
CheckEnemiesTouchPlayer:
; player box X/Y +-8; each enemy slot (32) not in its cool-down $0BA0,X inside it: DamagePlayerByEnemy
    LDA PlayerX                 ; A20B
    CLC                         ; A20E
    ADC #$08                    ; A20F
    STA PlayerBoxRight          ; A211
    LDA PlayerX                 ; A214
    SEC                         ; A217
    SBC #$08                    ; A218
    STA PlayerBoxLeft           ; A21A
    LDA PlayerY                 ; A21D
    CLC                         ; A220
    ADC #$08                    ; A221
    STA PlayerBoxBottom         ; A223
    LDA PlayerY                 ; A226
    SEC                         ; A229
    SBC #$08                    ; A22A
    STA PlayerBoxTop            ; A22C
    LDA #$00                    ; A22F
    STA LoopIndex               ; A231
B0AD_A234:
    LDX LoopIndex               ; A234
    LDA EnemyTouchCooldown,X    ; A237
    CMP #$00                    ; A23A
    BEQ B0AD_A244               ; A23C
    DEC EnemyTouchCooldown,X    ; A23E
    JMP B0AD_A26E               ; A241
B0AD_A244:
    LDA EnemyKind,X             ; A244
    CMP #$00                    ; A247
    BNE B0AD_A24E               ; A249
    JMP B0AD_A26E               ; A24B
B0AD_A24E:
    LDA EnemyX,X                ; A24E
    CMP PlayerBoxLeft           ; A251
    BCC B0AD_A26E               ; A254
    CMP PlayerBoxRight          ; A256
    BCS B0AD_A26E               ; A259
    LDA EnemyY,X                ; A25B
    CMP PlayerBoxTop            ; A25E
    BCC B0AD_A26E               ; A261
    CMP PlayerBoxBottom         ; A263
    BCS B0AD_A26E               ; A266
    STX EnemyIndex              ; A268
    JSR DamagePlayerByEnemy     ; A26B
B0AD_A26E:
    INC LoopIndex               ; A26E
    LDA LoopIndex               ; A271
    CMP #$20                    ; A274
    BCC B0AD_A234               ; A276
    RTS                         ; A278
DamagePlayerByEnemy:
; enemy $0845 touched the player: $0866 = 7, $060E = $20, $0BA0,X = 8; energy tens $0868 - 2 with sound $10, or below 2: energy 0, player explosion ($0840 = $20), sound $15
    LDX EnemyIndex              ; A279
    LDA #$07                    ; A27C
    STA PlayerHitFlash          ; A27E
    LDA #$20                    ; A281
    STA PlayerHideTimer         ; A283
    LDA #$08                    ; A286
    STA EnemyTouchCooldown,X    ; A288
    LDA EnergyTens              ; A28B
    CMP #$02                    ; A28E
    BCC B0AD_A2A0               ; A290
    DEC EnergyTens              ; A292
    DEC EnergyTens              ; A295
    LDA #$10                    ; A298
    STA SndRequest              ; A29A
    JMP B0AD_A2B7               ; A29D
B0AD_A2A0:
    LDA #$00                    ; A2A0
    STA EnergyOnes              ; A2A2
    STA EnergyTens              ; A2A5
    LDA #$20                    ; A2A8
    STA EVTXPosiL               ; A2AA
    LDA #$20                    ; A2AD
    STA PlayerHideTimer         ; A2AF
    LDA #$15                    ; A2B2
    STA SndRequest              ; A2B4
B0AD_A2B7:
    RTS                         ; A2B7
FireAndMovePlayerShots:
; A held and no explosion ($0840): sound $14 every 2nd call, kind $10 shot at the player X/Y in the first free of 15 slots ($0900); then each shot Y - $0F, freed after 15 steps or outside Y $10-$F7
    LDA PadHeld                 ; A2B8
    AND #$80                    ; A2BA
    BEQ B0AD_A31C               ; A2BC
    LDA EVTXPosiL               ; A2BE
    CMP #$00                    ; A2C1
    BNE B0AD_A31C               ; A2C3
    INC EVTDispX                ; A2C5
    LDA EVTDispX                ; A2C8
    CMP #$02                    ; A2CB
    BCC B0AD_A2D9               ; A2CD
    LDA #$14                    ; A2CF
    STA SndRequest              ; A2D1
    LDA #$00                    ; A2D4
    STA EVTDispX                ; A2D6
B0AD_A2D9:
    LDY #$00                    ; A2D9
B0AD_A2DB:
    LDA PlayerShotKind,Y        ; A2DB
    CMP #$00                    ; A2DE
    BNE B0AD_A311               ; A2E0
    STY FreeShotSlot            ; A2E2
    LDY FreeShotSlot            ; A2E5
    LDA #$10                    ; A2E8
    STA PlayerShotKind,Y        ; A2EA
    LDA PlayerX                 ; A2ED
    STA PlayerShotX,Y           ; A2F0
    LDA PlayerY                 ; A2F3
    STA PlayerShotY,Y           ; A2F6
    LDA ShotAlternate           ; A2F9
    STA PlayerShotAlt,Y         ; A2FC
    INC ShotAlternate           ; A2FF
    LDA ShotAlternate           ; A302
    CMP #$02                    ; A305
    BCC B0AD_A30E               ; A307
    LDA #$00                    ; A309
    STA ShotAlternate           ; A30B
B0AD_A30E:
    JMP B0AD_A31C               ; A30E
B0AD_A311:
    INY                         ; A311
    STY LoopIndex               ; A312
    LDA LoopIndex               ; A315
    CMP #$0F                    ; A318
    BCC B0AD_A2DB               ; A31A
B0AD_A31C:
    JMP B0AD_A320               ; A31C
; data region $15A31F-$15A31F (unused): RTS after the JMP $A320 at $A31C that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $A31F)
    .byte $60
B0AD_A320:
    LDA #$00                    ; A320
    STA LoopIndex               ; A322
B0AD_A325:
    LDY LoopIndex               ; A325
    LDA PlayerShotKind,Y        ; A328
    CMP #$00                    ; A32B
    BEQ B0AD_A35E               ; A32D
    LDA PlayerShotSteps,Y       ; A32F
    CLC                         ; A332
    ADC #$01                    ; A333
    STA PlayerShotSteps,Y       ; A335
    LDA PlayerShotY,Y           ; A338
    SEC                         ; A33B
    SBC #$0F                    ; A33C
    STA PlayerShotY,Y           ; A33E
    LDA PlayerShotSteps,Y       ; A341
    CMP #$0F                    ; A344
    BCS B0AD_A356               ; A346
    LDA PlayerShotY,Y           ; A348
    CMP #$10                    ; A34B
    BCC B0AD_A356               ; A34D
    CMP #$F8                    ; A34F
    BCS B0AD_A356               ; A351
    JMP B0AD_A35E               ; A353
B0AD_A356:
    LDA #$00                    ; A356
    STA PlayerShotKind,Y        ; A358
    STA PlayerShotSteps,Y       ; A35B
B0AD_A35E:
    INC LoopIndex               ; A35E
    LDA LoopIndex               ; A361
    CMP #$0F                    ; A364
    BCC B0AD_A325               ; A366
    RTS                         ; A368
CheckShotsHitEnemies:
; each enemy slot (32) box +-6 against the 16 shots $0900: HandleShotHitEnemy with $0845/$0846
    LDA #$00                    ; A369
    STA HitEnemyIndex           ; A36B
    STA HitShotIndex            ; A36E
B0AD_A371:
    LDX HitEnemyIndex           ; A371
    LDA EnemyKind,X             ; A374
    CMP #$00                    ; A377
    BEQ B0AD_A3E8               ; A379
    LDA EnemyX,X                ; A37B
    SEC                         ; A37E
    SBC #$06                    ; A37F
    STA EVTYPosiL               ; A381
    LDA EnemyX,X                ; A384
    CLC                         ; A387
    ADC #$06                    ; A388
    STA HitBoxRight             ; A38A
    LDA EnemyY,X                ; A38D
    SEC                         ; A390
    SBC #$06                    ; A391
    STA HitBoxTop               ; A393
    LDA EnemyY,X                ; A396
    CLC                         ; A399
    ADC #$06                    ; A39A
    STA HitBoxBottom            ; A39C
B0AD_A39F:
    LDA EnemyKind,X             ; A39F
    CMP #$00                    ; A3A2
    BEQ B0AD_A3E8               ; A3A4
    LDY HitShotIndex            ; A3A6
    LDA PlayerShotKind,Y        ; A3A9
    CMP #$00                    ; A3AC
    BEQ B0AD_A3D9               ; A3AE
    LDA PlayerShotX,Y           ; A3B0
    CMP EVTYPosiL               ; A3B3
    BCC B0AD_A3D9               ; A3B6
    CMP HitBoxRight             ; A3B8
    BCS B0AD_A3D9               ; A3BB
    LDA PlayerShotY,Y           ; A3BD
    CMP HitBoxTop               ; A3C0
    BCC B0AD_A3D9               ; A3C3
    CMP HitBoxBottom            ; A3C5
    BCS B0AD_A3D9               ; A3C8
    LDA HitEnemyIndex           ; A3CA
    STA EnemyIndex              ; A3CD
    LDA HitShotIndex            ; A3D0
    STA ShotIndex               ; A3D3
    JSR HandleShotHitEnemy      ; A3D6
B0AD_A3D9:
    INC HitShotIndex            ; A3D9
    LDA HitShotIndex            ; A3DC
    CMP #$10                    ; A3DF
    BCC B0AD_A39F               ; A3E1
    LDA #$00                    ; A3E3
    STA HitShotIndex            ; A3E5
B0AD_A3E8:
    INC HitEnemyIndex           ; A3E8
    LDA HitEnemyIndex           ; A3EB
    CMP #$20                    ; A3EE
    BCS B0AD_A3F5               ; A3F0
    JMP B0AD_A371               ; A3F2
B0AD_A3F5:
    RTS                         ; A3F5
HandleShotHitEnemy:
; enemy $0845 hit by shot $0846: score digits $0D03-$0D06 + 1 (every second carry into $0D05, while $0D07 < 3, sets $0896 = $FF with the enemy X/Y in $0897/$0898), shot cleared, HP $09B0 - 1, sound $13
    LDX EnemyIndex              ; A3F6
    INC ScoreDigits             ; A3F9
    LDA ScoreDigits             ; A3FC
    CMP #$0A                    ; A3FF
    BNE B0AD_A45C               ; A401
    LDA #$00                    ; A403
    STA ScoreDigits             ; A405
    INC ScoreDigits+1           ; A408
    LDA ScoreDigits+1           ; A40B
    CMP #$0A                    ; A40E
    BNE B0AD_A45C               ; A410
    LDA #$00                    ; A412
    STA ScoreDigits+1           ; A414
    INC ScoreDigits+2           ; A417
    INC WeaponDropCount         ; A41A
    LDA WeaponDropCount         ; A41D
    CMP #$02                    ; A420
    BCC B0AD_A441               ; A422
    LDA ShotLevel               ; A424
    CMP #$03                    ; A427
    BCS B0AD_A441               ; A429
    LDA #$FF                    ; A42B
    STA WeaponItemActive        ; A42D
    LDA #$00                    ; A430
    STA WeaponDropCount         ; A432
    LDA EnemyX,X                ; A435
    STA WeaponItemX             ; A438
    LDA EnemyY,X                ; A43B
    STA WeaponItemY             ; A43E
B0AD_A441:
    LDA ScoreDigits+2           ; A441
    CMP #$0A                    ; A444
    BNE B0AD_A45C               ; A446
    LDA #$00                    ; A448
    STA ScoreDigits+2           ; A44A
    INC ScoreDigits+3           ; A44D
    LDA ScoreDigits+3           ; A450
    CMP #$0A                    ; A453
    BNE B0AD_A45C               ; A455
    LDA #$00                    ; A457
    STA ScoreDigits+3           ; A459
B0AD_A45C:
    LDY ShotIndex               ; A45C
    LDA #$00                    ; A45F
    STA PlayerShotKind,Y        ; A461
    STA PlayerShotSteps,Y       ; A464
    STA PlayerShotX,Y           ; A467
    STA PlayerShotY,Y           ; A46A
    DEC EnemyHP,X               ; A46D
    LDA #$13                    ; A470
    STA SndRequest              ; A472
    LDA EnemyHP,X               ; A475
    CMP #$00                    ; A478
    BEQ B0AD_A497               ; A47A
    LDY #$00                    ; A47C
B0AD_A47E:
    LDA HitFlashTimer,Y         ; A47E
    CMP #$00                    ; A481
    BNE B0AD_A493               ; A483
    LDA EnemyIndex              ; A485
    STA HitFlashEnemy,Y         ; A488
    LDA #$02                    ; A48B
    STA HitFlashTimer,Y         ; A48D
    JMP B0AD_A4EC               ; A490
B0AD_A493:
    INY                         ; A493
    JMP B0AD_A47E               ; A494
B0AD_A497:
    LDY #$00                    ; A497
B0AD_A499:
    LDA EVTAngle,Y              ; A499
    CMP #$00                    ; A49C
    BNE B0AD_A4BC               ; A49E
    LDA EnemyX,X                ; A4A0
    STA EVTParent,Y             ; A4A3
    LDA EnemyY,X                ; A4A6
    SEC                         ; A4A9
    SBC #$06                    ; A4AA
    STA EVTSpeed,Y              ; A4AC
    LDA #$07                    ; A4AF
    STA EVTAngle,Y              ; A4B1
    LDA #$10                    ; A4B4
    STA SndRequest              ; A4B6
    JMP B0AD_A4C0               ; A4B9
B0AD_A4BC:
    INY                         ; A4BC
    JMP B0AD_A499               ; A4BD
B0AD_A4C0:
    LDA EnemyKind,X             ; A4C0
    CMP #$D5                    ; A4C3
    BNE B0AD_A4D8               ; A4C5
    LDA #$FF                    ; A4C7
    STA EnergyItemActive        ; A4C9
    LDA EnemyX,X                ; A4CC
    STA EnergyItemX             ; A4CF
    LDA EnemyY,X                ; A4D2
    STA EnergyItemY             ; A4D5
B0AD_A4D8:
    LDA #$00                    ; A4D8
    STA EnemyKind,X             ; A4DA
    STA EnemyY,X                ; A4DD
    STA EnemyState,X            ; A4E0
    STA EVTAction,X             ; A4E3
    STA EnemyMoveY,X            ; A4E6
    STA EnemyFireTimer,X        ; A4E9
B0AD_A4EC:
    LDY ShotIndex               ; A4EC
    LDA #$00                    ; A4EF
    STA PlayerShotKind,Y        ; A4F1
    STA PlayerShotSteps,Y       ; A4F4
    RTS                         ; A4F7
StepEnemy30Path:
; enemy $0845 (kind $30): X/Y from the path tables $DB7B/$DBBA at step EVTAction,X, frame from $DA67 ($DA27 in stages 1 and 3); step + 1
    LDX EnemyIndex              ; A4F8
    LDY EVTAction,X             ; A4FB
    LDA LDB7B,Y                 ; A4FE
    STA EnemyX,X                ; A501
    LDA LDBBA,Y                 ; A504
    STA EnemyY,X                ; A507
    LDA CurrentStage            ; A50A
    CMP #$01                    ; A50D
    BEQ B0AD_A51E               ; A50F
    CMP #$03                    ; A511
    BEQ B0AD_A51E               ; A513
    LDA LDA67,Y                 ; A515
    STA EnemySprite,X           ; A518
    JMP B0AD_A524               ; A51B
B0AD_A51E:
    LDA LDA27,Y                 ; A51E
    STA EnemySprite,X           ; A521
B0AD_A524:
    INC EVTAction,X             ; A524
    RTS                         ; A527
StepEnemy40Path:
; enemy $0845 (kind $40): as StepEnemy30Path with the tables $DBF9/$DC38 and frames $DAE7/$DAA7
    LDX EnemyIndex              ; A528
    LDY EVTAction,X             ; A52B
    LDA LDBF9,Y                 ; A52E
    STA EnemyX,X                ; A531
    LDA LDC38,Y                 ; A534
    STA EnemyY,X                ; A537
    LDA CurrentStage            ; A53A
    CMP #$01                    ; A53D
    BEQ B0AD_A54E               ; A53F
    CMP #$03                    ; A541
    BEQ B0AD_A54E               ; A543
    LDA LDAE7,Y                 ; A545
    STA EnemySprite,X           ; A548
    JMP B0AD_A554               ; A54B
B0AD_A54E:
    LDA LDAA7,Y                 ; A54E
    STA EnemySprite,X           ; A551
B0AD_A554:
    INC EVTAction,X             ; A554
    RTS                         ; A557
AimEnemy90AtPlayer:
; kind $90 enemy at Y $50: kind $90 with X/Y distance to the player when the player is right of it, else kind $A0 with mirrored distances
    LDX EnemyIndex              ; A558
    LDA PlayerX                 ; A55B
    CMP EnemyX,X                ; A55E
    BCS B0AD_A566               ; A561
    JMP B0AD_A582               ; A563
B0AD_A566:
    LDA #$90                    ; A566
    STA EnemyKind,X             ; A568
    LDA PlayerX                 ; A56B
    SEC                         ; A56E
    SBC EnemyX,X                ; A56F
    STA EVTAction,X             ; A572
    LDA PlayerY                 ; A575
    SEC                         ; A578
    SBC EnemyY,X                ; A579
    STA EnemyMoveY,X            ; A57C
    JMP B0AD_A5B1               ; A57F
B0AD_A582:
    LDA #$A0                    ; A582
    STA EnemyKind,X             ; A584
    LDA EnemyX,X                ; A587
    SEC                         ; A58A
    SBC PlayerX                 ; A58B
    STA EVTAction,X             ; A58E
    LDA EVTAction,X             ; A591
    CLC                         ; A594
    ADC #$20                    ; A595
    STA EVTAction,X             ; A597
    LDA EnemyY,X                ; A59A
    SEC                         ; A59D
    SBC PlayerY                 ; A59E
    STA EnemyMoveY,X            ; A5A1
    LDA EnemyMoveY,X            ; A5A4
    CMP #$28                    ; A5A7
    BCC B0AD_A5B1               ; A5A9
    SEC                         ; A5AB
    SBC #$20                    ; A5AC
    STA EnemyMoveY,X            ; A5AE
B0AD_A5B1:
    RTS                         ; A5B1
CheckEnergyPickup:
; energy pickup at $0886/$0887 (box +-$10) touching the player: $0885 = 0, sound $11, energy tens $0868 + 2 (at most 9)
; data region $15A5B2-$15A5B2 (code): bank 0AD $A5B2: first byte (LDA opcode) of the pickup routine at $A5B2 (LDA $0886 / SEC / SBC #$10 / STA $0888 ...), called by JSR $A5B2 at 0AE:$C29F (decoded code; none of these calls ran in the recordings); the read flag in the log is only the discarded read after the RTS at $A5B1; the bytes after it are noted at $A5B3
    LDA EnergyItemX             ; A5B2
    SEC                         ; A5B5
    SBC #$10                    ; A5B6
    STA PickupBoxLeft           ; A5B8
    LDA EnergyItemX             ; A5BB
    CLC                         ; A5BE
    ADC #$10                    ; A5BF
    STA PickupBoxRight          ; A5C1
    LDA EnergyItemY             ; A5C4
    SEC                         ; A5C7
    SBC #$10                    ; A5C8
    STA PickupBoxTop            ; A5CA
    LDA EnergyItemY             ; A5CD
    CLC                         ; A5D0
    ADC #$10                    ; A5D1
    STA PickupBoxBottom         ; A5D3
    LDA PlayerX                 ; A5D6
    CMP PickupBoxLeft           ; A5D9
    BCC B0AD_A60F               ; A5DC
    CMP PickupBoxRight          ; A5DE
    BCS B0AD_A60F               ; A5E1
    LDA PlayerY                 ; A5E3
    CMP PickupBoxTop            ; A5E6
    BCC B0AD_A60F               ; A5E9
    CMP PickupBoxBottom         ; A5EB
    BCS B0AD_A60F               ; A5EE
    LDA #$00                    ; A5F0
    STA EnergyItemActive        ; A5F2
    LDA #$11                    ; A5F5
    STA SndRequest              ; A5F7
    LDA EnergyTens              ; A5FA
    CLC                         ; A5FD
    ADC #$02                    ; A5FE
    STA EnergyTens              ; A600
    LDA EnergyTens              ; A603
    CMP #$0A                    ; A606
    BCC B0AD_A60F               ; A608
    LDA #$09                    ; A60A
    STA EnergyTens              ; A60C
B0AD_A60F:
    RTS                         ; A60F
CheckWeaponPickup:
; pickup at $0897/$0898 (box +-$10) touching the player: $0896 = 0, shot level $0D07 + 1 (shot sprite table $DB4B), sound $11
    LDA WeaponItemX             ; A610
    SEC                         ; A613
    SBC #$10                    ; A614
    STA PickupBoxLeft           ; A616
    LDA WeaponItemX             ; A619
    CLC                         ; A61C
    ADC #$10                    ; A61D
    STA PickupBoxRight          ; A61F
    LDA WeaponItemY             ; A622
    SEC                         ; A625
    SBC #$10                    ; A626
    STA PickupBoxTop            ; A628
    LDA WeaponItemY             ; A62B
    CLC                         ; A62E
    ADC #$10                    ; A62F
    STA PickupBoxBottom         ; A631
    LDA PlayerX                 ; A634
    CMP PickupBoxLeft           ; A637
    BCC B0AD_A65B               ; A63A
    CMP PickupBoxRight          ; A63C
    BCS B0AD_A65B               ; A63F
    LDA PlayerY                 ; A641
    CMP PickupBoxTop            ; A644
    BCC B0AD_A65B               ; A647
    CMP PickupBoxBottom         ; A649
    BCS B0AD_A65B               ; A64C
    LDA #$00                    ; A64E
    STA WeaponItemActive        ; A650
    INC ShotLevel               ; A653
    LDA #$11                    ; A656
    STA SndRequest              ; A658
B0AD_A65B:
    RTS                         ; A65B
FireEnemyShots:
; unless $087F = $FF: each enemy whose timer $0B40 is 8 fires into a free slot of $0A20 (32): kind $E0 FireEnemyE0Ring, $D1 straight down, $D0/$B0/$D5/$C0 FireEnemySpreadShot, others aimed at the player
    LDA BigEnemyActive          ; A65C
    CMP #$FF                    ; A65F
    BNE B0AD_A664               ; A661
    RTS                         ; A663
B0AD_A664:
    LDA #$00                    ; A664
    STA EnemyIndex              ; A666
FireEnemyShotsSlotLoop:
; FireEnemyShots' loop over enemy $0845 (JMP back from $A88E)
    LDX EnemyIndex              ; A669
    LDA EnemyKind,X             ; A66C
    CMP #$00                    ; A66F
    BNE B0AD_A676               ; A671
    JMP FireEnemyShotsNextSlot  ; A673
B0AD_A676:
    LDA EnemyFireTimer,X        ; A676
    CMP #$08                    ; A679
    BEQ B0AD_A680               ; A67B
    JMP FireEnemyShotsNextSlot  ; A67D
B0AD_A680:
    LDY #$00                    ; A680
B0AD_A682:
    LDA EShotKind,Y             ; A682
    CMP #$00                    ; A685
    BEQ B0AD_A68C               ; A687
    JMP B0AD_A86F               ; A689
B0AD_A68C:
    LDA EnemyKind,X             ; A68C
    CMP #$E0                    ; A68F
    BNE B0AD_A696               ; A691
    JMP FireEnemyE0Ring         ; A693
B0AD_A696:
    CMP #$D1                    ; A696
    BNE B0AD_A69D               ; A698
    JMP B0AD_A892               ; A69A
B0AD_A69D:
    CMP #$D0                    ; A69D
    BNE B0AD_A6A4               ; A69F
    JMP FireEnemySpreadShot     ; A6A1
B0AD_A6A4:
    CMP #$B0                    ; A6A4
    BNE B0AD_A6AB               ; A6A6
    JMP FireEnemySpreadShot     ; A6A8
B0AD_A6AB:
    CMP #$D5                    ; A6AB
    BNE B0AD_A6B2               ; A6AD
    JMP FireEnemySpreadShot     ; A6AF
B0AD_A6B2:
    CMP #$C0                    ; A6B2
    BNE B0AD_A6B9               ; A6B4
    JMP FireEnemySpreadShot     ; A6B6
B0AD_A6B9:
    LDA EnemySprite,X           ; A6B9
    CMP LastShooterSprite       ; A6BC
    BNE B0AD_A70A               ; A6BF
    LDA EnemyX,X                ; A6C1
    CMP LastShooterX            ; A6C4
    BNE B0AD_A70A               ; A6C7
    LDA LastShotSpeed           ; A6C9
    STA EShotSpeedXHi,Y         ; A6CC
    LDA LastShotSpeed+1         ; A6CF
    STA EVTPROBank,Y            ; A6D2
    LDA LastShotSpeed+2         ; A6D5
    STA EShotSpeedYHi,Y         ; A6D8
    LDA LastShotSpeed+3         ; A6DB
    STA EShotSpeedYLo,Y         ; A6DE
    LDX EnemyIndex              ; A6E1
    LDA EnemyX,X                ; A6E4
    STA EShotX,Y                ; A6E7
    LDA EnemyY,X                ; A6EA
    STA EShotY,Y                ; A6ED
    LDA #$FF                    ; A6F0
    STA EShotKind,Y             ; A6F2
    LDA LastShotSignX           ; A6F5
    STA EShotSignX,Y            ; A6F8
    LDA LastShotSignY           ; A6FB
    STA EShotSignY,Y            ; A6FE
    LDA EnemySprite,X           ; A701
    STA LastShooterSprite       ; A704
    JMP FireEnemyShotsNextSlot  ; A707
B0AD_A70A:
    LDX EnemyIndex              ; A70A
    LDA EnemyX,X                ; A70D
    CMP PlayerX                 ; A710
    BCS B0AD_A727               ; A713
    LDA PlayerX                 ; A715
    SEC                         ; A718
    SBC EnemyX,X                ; A719
    STA EShotX,Y                ; A71C
    LDA #$00                    ; A71F
    STA EShotSignX,Y            ; A721
    JMP B0AD_A736               ; A724
B0AD_A727:
    LDA EnemyX,X                ; A727
    SEC                         ; A72A
    SBC PlayerX                 ; A72B
    STA EShotX,Y                ; A72E
    LDA #$FF                    ; A731
    STA EShotSignX,Y            ; A733
B0AD_A736:
    LDA EnemyY,X                ; A736
    CMP PlayerY                 ; A739
    BCS B0AD_A750               ; A73C
    LDA PlayerY                 ; A73E
    SEC                         ; A741
    SBC EnemyY,X                ; A742
    STA EShotY,Y                ; A745
    LDA #$00                    ; A748
    STA EShotSignY,Y            ; A74A
    JMP B0AD_A75F               ; A74D
B0AD_A750:
    LDA EnemyY,X                ; A750
    SEC                         ; A753
    SBC PlayerY                 ; A754
    STA EShotY,Y                ; A757
    LDA #$FF                    ; A75A
    STA EShotSignY,Y            ; A75C
B0AD_A75F:
    LDA EShotX,Y                ; A75F
    CMP EShotY,Y                ; A762
    BCC B0AD_A78A               ; A765
    LDA EShotX,Y                ; A767
    STA ShotDX+1                ; A76A
    LDA #$00                    ; A76D
    STA ShotDX                  ; A76F
B0AD_A772:
    LDA ShotDX+1                ; A772
    CMP #$04                    ; A775
    BCC B0AD_A7AD               ; A777
    LSR ShotDX+1                ; A779
    ROR ShotDX                  ; A77C
    INC ShiftCount              ; A77F
    LDA ShiftCount              ; A782
    STA ShiftCopyX              ; A785
    JMP B0AD_A772               ; A787
B0AD_A78A:
    LDA EShotY,Y                ; A78A
    STA ShotDX+1                ; A78D
    LDA #$00                    ; A790
    STA ShotDX                  ; A792
B0AD_A795:
    LDA ShotDX+1                ; A795
    CMP #$04                    ; A798
    BCC B0AD_A7AD               ; A79A
    LSR ShotDX+1                ; A79C
    ROR ShotDX                  ; A79F
    INC ShiftCount              ; A7A2
    LDA ShiftCount              ; A7A5
    STA ShiftCopyY              ; A7A8
    JMP B0AD_A795               ; A7AA
B0AD_A7AD:
    LDA EShotX,Y                ; A7AD
    STA ShotDX+1                ; A7B0
    LDA #$00                    ; A7B3
    STA ShotDX                  ; A7B5
    LDA EShotY,Y                ; A7B8
    STA ShotDYHi                ; A7BB
    LDA #$00                    ; A7BE
    STA ShotDYLo                ; A7C0
B0AD_A7C3:
    LSR ShotDX+1                ; A7C3
    ROR ShotDX                  ; A7C6
    LSR ShotDYHi                ; A7C9
    ROR ShotDYLo                ; A7CC
    DEC ShiftCount              ; A7CF
    LDA ShiftCount              ; A7D2
    CMP #$00                    ; A7D5
    BNE B0AD_A7C3               ; A7D7
    LDA ShotDX+1                ; A7D9
    STA Work16A+1               ; A7DC
    LDA ShotDX                  ; A7DF
    STA Work16A                 ; A7E2
    LDA ShotDYHi                ; A7E5
    STA Work16D+1               ; A7E8
    LDA ShotDYLo                ; A7EB
    STA Work16D                 ; A7EE
    LDA Work16A                 ; A7F1
    CMP #$81                    ; A7F4
    BCC B0AD_A7FB               ; A7F6
    INC Work16A+1               ; A7F8
B0AD_A7FB:
    LDA Work16C                 ; A7FB
    CMP #$81                    ; A7FE
    BCC B0AD_A805               ; A800
    INC Work16C+1               ; A802
B0AD_A805:
    LDA Work16A+1               ; A805
    CMP #$03                    ; A808
    BCC B0AD_A81F               ; A80A
    LDA Work16C+1               ; A80C
    CMP #$03                    ; A80F
    BCC B0AD_A81F               ; A811
    LSR ShotDX+1                ; A813
    ROR ShotDX                  ; A816
    LSR ShotDYHi                ; A819
    ROR ShotDYLo                ; A81C
B0AD_A81F:
    LDA ShotDX+1                ; A81F
    STA EShotSpeedXHi,Y         ; A822
    STA LastShotSpeed           ; A825
    LDA ShotDX                  ; A828
    STA EVTPROBank,Y            ; A82B
    STA LastShotSpeed+1         ; A82E
    LDA ShotDYHi                ; A831
    STA EShotSpeedYHi,Y         ; A834
    STA LastShotSpeed+2         ; A837
    LDA ShotDYLo                ; A83A
    STA EShotSpeedYLo,Y         ; A83D
    STA LastShotSpeed+3         ; A840
    LDX EnemyIndex              ; A843
    LDA EnemyX,X                ; A846
    STA EShotX,Y                ; A849
    STA LastShooterX            ; A84C
    LDA EnemyY,X                ; A84F
    STA EShotY,Y                ; A852
    LDA #$FF                    ; A855
    STA EShotKind,Y             ; A857
    LDA EnemySprite,X           ; A85A
    STA LastShooterSprite       ; A85D
    LDA EShotSignX,Y            ; A860
    STA LastShotSignX           ; A863
    LDA EShotSignY,Y            ; A866
    STA LastShotSignY           ; A869
    JMP FireEnemyShotsNextSlot  ; A86C
B0AD_A86F:
    INY                         ; A86F
    STY LoopIndex               ; A870
    LDA LoopIndex               ; A873
    CMP #$20                    ; A876
    BCC B0AD_A881               ; A878
    LDY #$00                    ; A87A
    LDA #$00                    ; A87C
    STA EShotKind,Y             ; A87E
B0AD_A881:
    JMP B0AD_A682               ; A881
FireEnemyShotsNextSlot:
; FireEnemyShots: enemy $0845 + 1, loop until 32 (target of the per-kind branches)
    INC EnemyIndex              ; A884
    LDA EnemyIndex              ; A887
    CMP #$20                    ; A88A
    BCS B0AD_A891               ; A88C
    JMP FireEnemyShotsSlotLoop  ; A88E
B0AD_A891:
    RTS                         ; A891
B0AD_A892:
    LDX EnemyIndex              ; A892
    LDA EnemyX,X                ; A895
    STA EShotX,Y                ; A898
    LDA EnemyY,X                ; A89B
    STA EShotY,Y                ; A89E
    LDA #$FF                    ; A8A1
    STA EShotKind,Y             ; A8A3
    LDA #$10                    ; A8A6
    STA EShotMode,Y             ; A8A8
    JMP FireEnemyShotsNextSlot  ; A8AB
FireEnemySpreadShot:
; three shots from enemy $0845 in slots Y, Y+1, Y+2: Y speed 3 each, X speed 0, -1 and +1
    LDX EnemyIndex              ; A8AE
    LDA EnemyX,X                ; A8B1
    STA EShotX,Y                ; A8B4
    LDA EnemyY,X                ; A8B7
    STA EShotY,Y                ; A8BA
    LDA #$FF                    ; A8BD
    STA EShotKind,Y             ; A8BF
    LDA #$00                    ; A8C2
    STA EShotMode,Y             ; A8C4
    LDA #$00                    ; A8C7
    STA EShotSignX,Y            ; A8C9
    STA EShotSignY,Y            ; A8CC
    LDA #$00                    ; A8CF
    STA EShotSpeedXHi,Y         ; A8D1
    STA EVTPROBank,Y            ; A8D4
    STA EShotSpeedYLo,Y         ; A8D7
    LDA #$03                    ; A8DA
    STA EShotSpeedYHi,Y         ; A8DC
    INY                         ; A8DF
    LDA EnemyX,X                ; A8E0
    STA EShotX,Y                ; A8E3
    LDA EnemyY,X                ; A8E6
    STA EShotY,Y                ; A8E9
    LDA #$FF                    ; A8EC
    STA EShotKind,Y             ; A8EE
    LDA #$00                    ; A8F1
    STA EShotMode,Y             ; A8F3
    LDA #$FF                    ; A8F6
    STA EShotSignX,Y            ; A8F8
    LDA #$00                    ; A8FB
    STA EShotSignY,Y            ; A8FD
    LDA #$00                    ; A900
    STA EVTPROBank,Y            ; A902
    STA EShotSpeedYLo,Y         ; A905
    LDA #$01                    ; A908
    STA EShotSpeedXHi,Y         ; A90A
    LDA #$03                    ; A90D
    STA EShotSpeedYHi,Y         ; A90F
    INY                         ; A912
    LDA EnemyX,X                ; A913
    STA EShotX,Y                ; A916
    LDA EnemyY,X                ; A919
    STA EShotY,Y                ; A91C
    LDA #$FF                    ; A91F
    STA EShotKind,Y             ; A921
    LDA #$00                    ; A924
    STA EShotMode,Y             ; A926
    LDA #$00                    ; A929
    STA EShotSignX,Y            ; A92B
    STA EShotSignY,Y            ; A92E
    LDA #$00                    ; A931
    STA EVTPROBank,Y            ; A933
    STA EShotSpeedYLo,Y         ; A936
    LDA #$01                    ; A939
    STA EShotSpeedXHi,Y         ; A93B
    LDA #$03                    ; A93E
    STA EShotSpeedYHi,Y         ; A940
    JMP FireEnemyShotsNextSlot  ; A943
MoveEnemyShots:
; unless $087F = $FF: each shot of $0A20 (kind $10+): $0BC0 = 0 moves by its 8.8 velocity and signs, $20 MoveRingShot, other values 4 px down; freed outside $08-$F7
    LDA BigEnemyActive          ; A946
    CMP #$FF                    ; A949
    BNE B0AD_A94E               ; A94B
    RTS                         ; A94D
B0AD_A94E:
    LDA #$00                    ; A94E
    STA ShotIndex               ; A950
B0AD_A953:
    LDY ShotIndex               ; A953
    LDA EShotKind,Y             ; A956
    CMP #$10                    ; A959
    BCS B0AD_A960               ; A95B
    JMP MoveEnemyShotsNextSlot  ; A95D
B0AD_A960:
    LDA EShotMode,Y             ; A960
    CMP #$00                    ; A963
    BEQ B0AD_A971               ; A965
    CMP #$20                    ; A967
    BEQ B0AD_A96E               ; A969
    JMP B0AD_AA45               ; A96B
B0AD_A96E:
    JMP MoveRingShot            ; A96E
B0AD_A971:
    LDA EShotX,Y                ; A971
    STA Work16A+1               ; A974
    LDA EShotXFrac,Y            ; A977
    STA Work16A                 ; A97A
    LDA EShotY,Y                ; A97D
    STA Work16B+1               ; A980
    LDA EShotYFrac,Y            ; A983
    STA Work16B                 ; A986
    LDA EShotSpeedXHi,Y         ; A989
    STA Work16C+1               ; A98C
    LDA EVTPROBank,Y            ; A98F
    STA Work16C                 ; A992
    LDA EShotSpeedYHi,Y         ; A995
    STA Work16D+1               ; A998
    LDA EShotSpeedYLo,Y         ; A99B
    STA Work16D                 ; A99E
    LDA EShotSignX,Y            ; A9A1
    CMP #$FF                    ; A9A4
    BEQ B0AD_A9BE               ; A9A6
    LDA Work16A                 ; A9A8
    CLC                         ; A9AB
    ADC Work16C                 ; A9AC
    STA NewX16                  ; A9AF
    LDA Work16A+1               ; A9B2
    ADC Work16C+1               ; A9B5
    STA NewX16+1                ; A9B8
    JMP B0AD_A9D1               ; A9BB
B0AD_A9BE:
    LDA Work16A                 ; A9BE
    SEC                         ; A9C1
    SBC Work16C                 ; A9C2
    STA NewX16                  ; A9C5
    LDA Work16A+1               ; A9C8
    SBC Work16C+1               ; A9CB
    STA NewX16+1                ; A9CE
B0AD_A9D1:
    LDA NewX16                  ; A9D1
    STA EShotXFrac,Y            ; A9D4
    LDA NewX16+1                ; A9D7
    STA EShotX,Y                ; A9DA
    LDA EShotSignY,Y            ; A9DD
    CMP #$FF                    ; A9E0
    BEQ B0AD_A9FA               ; A9E2
    LDA Work16B                 ; A9E4
    CLC                         ; A9E7
    ADC Work16D                 ; A9E8
    STA NewY16                  ; A9EB
    LDA Work16B+1               ; A9EE
    ADC Work16D+1               ; A9F1
    STA NewY16+1                ; A9F4
    JMP B0AD_AA0D               ; A9F7
B0AD_A9FA:
    LDA Work16B                 ; A9FA
    SEC                         ; A9FD
    SBC Work16D                 ; A9FE
    STA NewY16                  ; AA01
    LDA Work16B+1               ; AA04
    SBC Work16D+1               ; AA07
    STA NewY16+1                ; AA0A
B0AD_AA0D:
    LDA NewY16                  ; AA0D
    STA EShotYFrac,Y            ; AA10
    LDA NewY16+1                ; AA13
    STA EShotY,Y                ; AA16
    LDA EShotY,Y                ; AA19
    CMP #$F8                    ; AA1C
    BCS B0AD_AA32               ; AA1E
    CMP #$08                    ; AA20
    BCC B0AD_AA32               ; AA22
    LDA EShotX,Y                ; AA24
    CMP #$F8                    ; AA27
    BCS B0AD_AA32               ; AA29
    CMP #$08                    ; AA2B
    BCC B0AD_AA32               ; AA2D
    JMP MoveEnemyShotsNextSlot  ; AA2F
B0AD_AA32:
    LDA #$00                    ; AA32
    STA EShotKind,Y             ; AA34
MoveEnemyShotsNextSlot:
; MoveEnemyShots: shot $0846 + 1, loop until 32 (MoveRingShot jumps back here)
    INC ShotIndex               ; AA37
    LDA ShotIndex               ; AA3A
    CMP #$20                    ; AA3D
    BCS B0AD_AA44               ; AA3F
    JMP B0AD_A953               ; AA41
B0AD_AA44:
    RTS                         ; AA44
B0AD_AA45:
    LDA EShotY,Y                ; AA45
    CLC                         ; AA48
    ADC #$04                    ; AA49
    STA EShotY,Y                ; AA4B
    LDA EShotY,Y                ; AA4E
    CMP #$F8                    ; AA51
    BCC B0AD_AA5D               ; AA53
    LDA #$00                    ; AA55
    STA EShotKind,Y             ; AA57
    STA EShotMode,Y             ; AA5A
B0AD_AA5D:
    JMP MoveEnemyShotsNextSlot  ; AA5D
CheckEnemyShotsHitPlayer:
; each enemy shot within 8 px of the player: shot removed, $0866 = 6, sound $10, energy tens $0868 - 1, or at 0 energy explosion ($0840 = $20, sound $15)
    LDA #$00                    ; AA60
    STA ShotIndex               ; AA62
B0AD_AA65:
    LDY ShotIndex               ; AA65
    LDA EShotKind,Y             ; AA68
    CMP #$10                    ; AA6B
    BCS B0AD_AA72               ; AA6D
    JMP B0AD_AB03               ; AA6F
B0AD_AA72:
    LDA EShotX,Y                ; AA72
    CMP PlayerX                 ; AA75
    BCC B0AD_AA87               ; AA78
    LDA EShotX,Y                ; AA7A
    SEC                         ; AA7D
    SBC PlayerX                 ; AA7E
    STA LoopIndex               ; AA81
    JMP B0AD_AA91               ; AA84
B0AD_AA87:
    LDA PlayerX                 ; AA87
    SEC                         ; AA8A
    SBC EShotX,Y                ; AA8B
    STA LoopIndex               ; AA8E
B0AD_AA91:
    LDA LoopIndex               ; AA91
    CMP #$09                    ; AA94
    BCC B0AD_AA9B               ; AA96
    JMP B0AD_AB03               ; AA98
B0AD_AA9B:
    LDA EShotY,Y                ; AA9B
    CMP PlayerY                 ; AA9E
    BCC B0AD_AAB0               ; AAA1
    LDA EShotY,Y                ; AAA3
    SEC                         ; AAA6
    SBC PlayerY                 ; AAA7
    STA LoopIndex               ; AAAA
    JMP B0AD_AABA               ; AAAD
B0AD_AAB0:
    LDA PlayerY                 ; AAB0
    SEC                         ; AAB3
    SBC EShotY,Y                ; AAB4
    STA LoopIndex               ; AAB7
B0AD_AABA:
    LDA LoopIndex               ; AABA
    CMP #$09                    ; AABD
    BCC B0AD_AAC4               ; AABF
    JMP B0AD_AB03               ; AAC1
B0AD_AAC4:
    LDA #$06                    ; AAC4
    STA PlayerHitFlash          ; AAC6
    LDA #$00                    ; AAC9
    STA PlayerHideTimer         ; AACB
    STA EShotKind,Y             ; AACE
    LDA #$10                    ; AAD1
    STA SndRequest              ; AAD3
    LDA EnergyTens              ; AAD6
    CMP #$01                    ; AAD9
    BCC B0AD_AAE3               ; AADB
    DEC EnergyTens              ; AADD
    JMP B0AD_AB01               ; AAE0
B0AD_AAE3:
    LDA EnergyOnes              ; AAE3
    CMP #$01                    ; AAE6
    BCC B0AD_AB02               ; AAE8
    LDA #$00                    ; AAEA
    STA EnergyOnes              ; AAEC
    STA EnergyTens              ; AAEF
    LDA #$20                    ; AAF2
    STA EVTXPosiL               ; AAF4
    LDA #$15                    ; AAF7
    STA SndRequest              ; AAF9
    LDA #$00                    ; AAFC
    STA PlayerHideTimer         ; AAFE
B0AD_AB01:
    RTS                         ; AB01
B0AD_AB02:
    RTS                         ; AB02
B0AD_AB03:
    INC ShotIndex               ; AB03
    LDA ShotIndex               ; AB06
    CMP #$20                    ; AB09
    BCS B0AD_AB10               ; AB0B
    JMP B0AD_AA65               ; AB0D
B0AD_AB10:
    RTS                         ; AB10
SpawnLargeEnemy:
; large enemy at ($80,0), HP $086D = $C0, sprite $089E by stage ($DF46-$DF49), $087F = $0895 = $FF
    .byte $A9,$80
    STA BigEnemyX               ; AB13
    LDA #$00                    ; AB16
    STA BigEnemyY               ; AB18
    LDA #$C0                    ; AB1B
    STA BigEnemyHP              ; AB1D
    LDA CurrentStage            ; AB20
    CMP #$00                    ; AB23
    BEQ B0AD_AB33               ; AB25
    CMP #$01                    ; AB27
    BEQ B0AD_AB3C               ; AB29
    CMP #$02                    ; AB2B
    BEQ B0AD_AB45               ; AB2D
    CMP #$03                    ; AB2F
    BEQ B0AD_AB4E               ; AB31
B0AD_AB33:
    LDA LDF46                   ; AB33
    STA BigEnemySprite          ; AB36
    JMP B0AD_AB54               ; AB39
B0AD_AB3C:
    LDA LDF47                   ; AB3C
    STA BigEnemySprite          ; AB3F
    JMP B0AD_AB54               ; AB42
B0AD_AB45:
    LDA LDF48                   ; AB45
    STA BigEnemySprite          ; AB48
    JMP B0AD_AB54               ; AB4B
B0AD_AB4E:
    LDA LDF49                   ; AB4E
    STA BigEnemySprite          ; AB51
B0AD_AB54:
    LDA #$00                    ; AB54
    STA BigEnemySwayDir         ; AB56
    LDA #$FF                    ; AB59
    STA BigEnemyActive          ; AB5B
    STA BigEnemySpawned         ; AB5E
    RTS                         ; AB61
MoveLargeEnemySway50ToB0:
; stage 0: comes down to Y $40, then aimed fire every $30 frames and X swings between $50 and $B0; CheckLargeEnemyCollisions
    LDA BigEnemyY               ; AB62
    CMP #$40                    ; AB65
    BCS B0AD_AB6F               ; AB67
    INC BigEnemyY               ; AB69
    JMP B0AD_ABB8               ; AB6C
B0AD_AB6F:
    LDA StreamActive            ; AB6F
    CMP #$FF                    ; AB72
    BNE B0AD_AB80               ; AB74
    LDA BigEnemyX               ; AB76
    CMP #$80                    ; AB79
    BNE B0AD_AB80               ; AB7B
    JMP B0AD_ABB8               ; AB7D
B0AD_AB80:
    INC AimFireTimer            ; AB80
    LDA AimFireTimer            ; AB83
    CMP #$30                    ; AB86
    BCC B0AD_AB8D               ; AB88
    JSR LargeEnemyFireAimed     ; AB8A
B0AD_AB8D:
    LDA BigEnemySwayDir         ; AB8D
    CMP #$00                    ; AB90
    BEQ B0AD_AB97               ; AB92
    JMP B0AD_ABA9               ; AB94
B0AD_AB97:
    DEC BigEnemyX               ; AB97
    LDA BigEnemyX               ; AB9A
    CMP #$50                    ; AB9D
    BCS B0AD_ABA6               ; AB9F
    LDA #$10                    ; ABA1
    STA BigEnemySwayDir         ; ABA3
B0AD_ABA6:
    JMP B0AD_ABB8               ; ABA6
B0AD_ABA9:
    INC BigEnemyX               ; ABA9
    LDA BigEnemyX               ; ABAC
    CMP #$B1                    ; ABAF
    BCC B0AD_ABB8               ; ABB1
    LDA #$00                    ; ABB3
    STA BigEnemySwayDir         ; ABB5
B0AD_ABB8:
    JSR CheckLargeEnemyCollisions; ABB8
    RTS                         ; ABBB
CheckLargeEnemyCollisions:
; box $060A-$060D = ($086B, $086C) +-$18/+-$20: player inside starts its explosion ($0840 = $20); each shot $0900 inside is removed and takes 1 from HP $086D (at 0: sounds $10/$12, $0892 = $A0, lists $0A20/$0D20 cleared)
    LDA BigEnemyX               ; ABBC
    CLC                         ; ABBF
    ADC #$18                    ; ABC0
    STA BigBoxRight             ; ABC2
    LDA BigEnemyX               ; ABC5
    SEC                         ; ABC8
    SBC #$18                    ; ABC9
    STA BigBoxLeft              ; ABCB
    LDA BigEnemyY               ; ABCE
    CLC                         ; ABD1
    ADC #$20                    ; ABD2
    STA BigBoxBottom            ; ABD4
    LDA BigEnemyY               ; ABD7
    SEC                         ; ABDA
    SBC #$20                    ; ABDB
    STA BigBoxTop               ; ABDD
    LDA PlayerX                 ; ABE0
    CMP BigBoxRight             ; ABE3
    BCS B0AD_ABFF               ; ABE6
    CMP BigBoxLeft              ; ABE8
    BCC B0AD_ABFF               ; ABEB
    LDA PlayerY                 ; ABED
    CMP BigBoxBottom            ; ABF0
    BCS B0AD_ABFF               ; ABF3
    CMP BigBoxTop               ; ABF5
    BCC B0AD_ABFF               ; ABF8
    LDA #$20                    ; ABFA
    STA EVTXPosiL               ; ABFC
B0AD_ABFF:
    LDA #$00                    ; ABFF
    STA LoopIndex               ; AC01
B0AD_AC04:
    LDY LoopIndex               ; AC04
    LDA PlayerShotKind,Y        ; AC07
    CMP #$00                    ; AC0A
    BEQ B0AD_AC7A               ; AC0C
    LDA PlayerShotX,Y           ; AC0E
    CMP BigBoxRight             ; AC11
    BCS B0AD_AC7A               ; AC14
    CMP BigBoxLeft              ; AC16
    BCC B0AD_AC7A               ; AC19
    LDA PlayerShotY,Y           ; AC1B
    CMP BigBoxBottom            ; AC1E
    BCS B0AD_AC7A               ; AC21
    CMP BigBoxTop               ; AC23
    BCC B0AD_AC7A               ; AC26
    LDA PlayerShotX,Y           ; AC28
    STA EVTParent               ; AC2B
    LDA #$4D                    ; AC2E
    STA EVTSpeed                ; AC30
    LDA #$07                    ; AC33
    STA EVTAngle                ; AC35
    LDA #$00                    ; AC38
    STA PlayerShotKind,Y        ; AC3A
    LDA #$13                    ; AC3D
    STA SndRequest              ; AC3F
    DEC BigEnemyHP              ; AC42
    LDA BigEnemyHP              ; AC45
    CMP #$01                    ; AC48
    BCS B0AD_AC7A               ; AC4A
    LDA #$00                    ; AC4C
    STA BigEnemyHP              ; AC4E
    LDA #$10                    ; AC51
    STA SndRequest              ; AC53
    LDA #$12                    ; AC56
    STA SndRequest              ; AC58
    LDA #$A0                    ; AC5B
    STA BigEnemyDeathTimer      ; AC5D
    LDA #$00                    ; AC60
    STA LoopIndex               ; AC62
    LDY LoopIndex               ; AC65
B0AD_AC68:
    LDA #$00                    ; AC68
    STA EShotKind,Y             ; AC6A
    STA AimShotActive,Y         ; AC6D
    INC LoopIndex               ; AC70
    LDA LoopIndex               ; AC73
    CMP #$20                    ; AC76
    BCC B0AD_AC68               ; AC78
B0AD_AC7A:
    INC LoopIndex               ; AC7A
    LDA LoopIndex               ; AC7D
    CMP #$0F                    ; AC80
    BCC B0AD_AC04               ; AC82
    RTS                         ; AC84
LargeEnemyAttackStage0:
; at $0881 = $10: $0882 = $FF and at X $80 UpdateShotStream; at X $60/$A0 ($087A 0/$FF) every 6 counts 15 shots (slots 0-14) at (X, $4A)
    LDA AttackCounter           ; AC85
    CMP #$10                    ; AC88
    BNE B0AD_AC9E               ; AC8A
    LDA #$FF                    ; AC8C
    STA StreamActive            ; AC8E
    LDA BigEnemyX               ; AC91
    CMP #$80                    ; AC94
    BNE B0AD_AC9E               ; AC96
    JSR UpdateShotStream        ; AC98
    JMP B0AD_ACFE               ; AC9B
B0AD_AC9E:
    LDA BigEnemyX               ; AC9E
    CMP #$60                    ; ACA1
    BNE B0AD_ACA8               ; ACA3
    JMP B0AD_ACB9               ; ACA5
B0AD_ACA8:
    CMP #$A0                    ; ACA8
    BNE B0AD_ACFE               ; ACAA
    LDA #$FF                    ; ACAC
    STA FanMirror               ; ACAE
    LDA #$00                    ; ACB1
    STA LoopIndex               ; ACB3
    JMP B0AD_ACC1               ; ACB6
B0AD_ACB9:
    LDA #$00                    ; ACB9
    STA FanMirror               ; ACBB
    STA LoopIndex               ; ACBE
B0AD_ACC1:
    INC VolleyCounter           ; ACC1
    INC AttackCounter           ; ACC4
    LDA VolleyCounter           ; ACC7
    CMP #$06                    ; ACCA
    BCS B0AD_ACD1               ; ACCC
    JMP B0AD_ACFE               ; ACCE
B0AD_ACD1:
    LDX LoopIndex               ; ACD1
    LDA BigEnemyX               ; ACD4
    STA EShotX,X                ; ACD7
    LDA #$4A                    ; ACDA
    STA EShotY,X                ; ACDC
    LDA #$00                    ; ACDF
    STA EShotSpeedXHi,X         ; ACE1
    STA EShotSpeedYHi,X         ; ACE4
    LDA #$FF                    ; ACE7
    STA EShotKind,X             ; ACE9
    INC LoopIndex               ; ACEC
    LDA LoopIndex               ; ACEF
    CMP #$0F                    ; ACF2
    BCC B0AD_ACD1               ; ACF4
    LDA #$00                    ; ACF6
    STA VolleyCounter           ; ACF8
    STA AimFireTimer            ; ACFB
B0AD_ACFE:
    RTS                         ; ACFE
MoveFanShots:
; slots 0-14 of kind $FF: 8.8 velocity from the per-slot tables ($DE1F/$DE2F, or $DDDF/$DDEF when $087A is set) times 8 with sign tables; freed outside $08-$F7
    LDA #$00                    ; ACFF
    STA LoopIndex               ; AD01
B0AD_AD04:
    LDX LoopIndex               ; AD04
    LDA EShotKind,X             ; AD07
    CMP #$FF                    ; AD0A
    BEQ B0AD_AD11               ; AD0C
    JMP B0AD_AE23               ; AD0E
B0AD_AD11:
    LDA FanMirror               ; AD11
    CMP #$00                    ; AD14
    BNE B0AD_AD27               ; AD16
    LDA LDE1F,X                 ; AD18
    STA FanStepX                ; AD1B
    LDA LDE2F,X                 ; AD1E
    STA FanStepY                ; AD21
    JMP B0AD_AD33               ; AD24
B0AD_AD27:
    LDA LDDDF,X                 ; AD27
    STA FanStepX                ; AD2A
    LDA LDDEF,X                 ; AD2D
    STA FanStepY                ; AD30
B0AD_AD33:
    LDA #$00                    ; AD33
    STA FanStepX+1              ; AD35
    STA FanStepY+1              ; AD38
    CLC                         ; AD3B
    ROL FanStepX                ; AD3C
    ROL FanStepX+1              ; AD3F
    CLC                         ; AD42
    ROL FanStepX                ; AD43
    ROL FanStepX+1              ; AD46
    CLC                         ; AD49
    ROL FanStepX                ; AD4A
    ROL FanStepX+1              ; AD4D
    CLC                         ; AD50
    ROL FanStepY                ; AD51
    ROL FanStepY+1              ; AD54
    CLC                         ; AD57
    ROL FanStepY                ; AD58
    ROL FanStepY+1              ; AD5B
    CLC                         ; AD5E
    ROL FanStepY                ; AD5F
    ROL FanStepY+1              ; AD62
    LDA FanMirror               ; AD65
    CMP #$00                    ; AD68
    BNE B0AD_AD76               ; AD6A
    LDA LDE3F,X                 ; AD6C
    CMP #$FF                    ; AD6F
    BEQ B0AD_AD99               ; AD71
    JMP B0AD_AD7D               ; AD73
B0AD_AD76:
    LDA LDDFF,X                 ; AD76
    CMP #$FF                    ; AD79
    BEQ B0AD_AD99               ; AD7B
B0AD_AD7D:
    LDA EShotSpeedXHi,X         ; AD7D
    CLC                         ; AD80
    ADC FanStepX                ; AD81
    STA EShotSpeedXHi,X         ; AD84
    BCC B0AD_AD8C               ; AD87
    INC EShotX,X                ; AD89
B0AD_AD8C:
    LDA EShotX,X                ; AD8C
    CLC                         ; AD8F
    ADC FanStepX+1              ; AD90
    STA EShotX,X                ; AD93
    JMP B0AD_ADB9               ; AD96
B0AD_AD99:
    LDA EShotSpeedXHi,X         ; AD99
    SEC                         ; AD9C
    SBC FanStepX                ; AD9D
    STA EShotSpeedXHi,X         ; ADA0
    BCS B0AD_ADA8               ; ADA3
    DEC EShotX,X                ; ADA5
B0AD_ADA8:
    LDA EShotX,X                ; ADA8
    SEC                         ; ADAB
    SBC FanStepX+1              ; ADAC
    STA EShotX,X                ; ADAF
    LDA FanMirror               ; ADB2
    CMP #$00                    ; ADB5
    BNE B0AD_ADC3               ; ADB7
B0AD_ADB9:
    LDA LDE4F,X                 ; ADB9
    CMP #$FF                    ; ADBC
    BEQ B0AD_ADE6               ; ADBE
    JMP B0AD_ADCA               ; ADC0
B0AD_ADC3:
    LDA LDE0F,X                 ; ADC3
    CMP #$FF                    ; ADC6
    BEQ B0AD_ADE6               ; ADC8
B0AD_ADCA:
    LDA EShotSpeedYHi,X         ; ADCA
    CLC                         ; ADCD
    ADC FanStepY                ; ADCE
    STA EShotSpeedYHi,X         ; ADD1
    BCC B0AD_ADD9               ; ADD4
    INC EShotY,X                ; ADD6
B0AD_ADD9:
    LDA EShotY,X                ; ADD9
    CLC                         ; ADDC
    ADC FanStepY+1              ; ADDD
    STA EShotY,X                ; ADE0
    JMP B0AD_ADFF               ; ADE3
B0AD_ADE6:
    LDA EShotSpeedYHi,X         ; ADE6
    SEC                         ; ADE9
    SBC FanStepY                ; ADEA
    STA EShotSpeedYHi,X         ; ADED
    BCS B0AD_ADF5               ; ADF0
    DEC EShotY,X                ; ADF2
B0AD_ADF5:
    LDA EShotY,X                ; ADF5
    SEC                         ; ADF8
    SBC FanStepY+1              ; ADF9
    STA EShotY,X                ; ADFC
B0AD_ADFF:
    LDA EShotX,X                ; ADFF
    CMP #$08                    ; AE02
    BCC B0AD_AE1E               ; AE04
    LDA EShotX,X                ; AE06
    CMP #$F8                    ; AE09
    BCS B0AD_AE1E               ; AE0B
    LDA EShotY,X                ; AE0D
    CMP #$08                    ; AE10
    BCC B0AD_AE1E               ; AE12
    LDA EShotY,X                ; AE14
    CMP #$F8                    ; AE17
    BCS B0AD_AE1E               ; AE19
    JMP B0AD_AE23               ; AE1B
B0AD_AE1E:
    LDA #$00                    ; AE1E
    STA EShotKind,X             ; AE20
B0AD_AE23:
    INC LoopIndex               ; AE23
    LDA LoopIndex               ; AE26
    CMP #$0F                    ; AE29
    BCS B0AD_AE30               ; AE2B
    JMP B0AD_AD04               ; AE2D
B0AD_AE30:
    RTS                         ; AE30
ShowGameOver:
; player explosion over (from DrawAllSprites, $C76B): sprites $DF4B/$DF4C at ($80,$68)/($80,$78) until A, clears $0D00-$0D08, BlackOutAndEndFrame, JMP RunGame
    JSR JmpClrACTFun            ; AE31
    JSR EndFrame                ; AE34
    LDA #$0C                    ; AE37
    STA Addr8000Bank            ; AE39
    JSR MapRom8000              ; AE3B
    LDA #$00                    ; AE3E
    STA $00                     ; AE40
    LDA #$00                    ; AE42
    STA $01                     ; AE44
    LDA #$0C                    ; AE46
    STA SprChrSetup             ; AE48
    JSR SetSpriteChrBanks       ; AE4A
    LDA #<B0AC_8E49             ; AE4D
    STA $04                     ; AE4F
    LDA #>B0AC_8E49             ; AE51
    STA $05                     ; AE53
    JSR LoadPaletteBlocks       ; AE55
    LDA LDF4B                   ; AE58
    LDX #$80                    ; AE5B
    LDY #$68                    ; AE5D
    JSR DrawSpriteAt            ; AE5F
    LDA LDF4C                   ; AE62
    LDX #$80                    ; AE65
    LDY #$78                    ; AE67
    JSR DrawSpriteAt            ; AE69
    JSR EndFrame                ; AE6C
B0AD_AE6F:
    JSR JmpBiosKeyFun           ; AE6F
    LDA PadPressed              ; AE72
    AND #$80                    ; AE74
    BNE B0AD_AE7E               ; AE76
    JSR EndFrame                ; AE78
    JMP B0AD_AE6F               ; AE7B
B0AD_AE7E:
    LDA #$00                    ; AE7E
    STA EnergyResetFlag         ; AE80
    STA CurrentStage            ; AE83
    STA GameUnused0D02          ; AE86
    STA ScoreDigits             ; AE89
    STA ScoreDigits+1           ; AE8C
    STA ScoreDigits+2           ; AE8F
    STA ScoreDigits+3           ; AE92
    STA ShotLevel               ; AE95
    STA WeaponDropCount         ; AE98
    JSR BlackOutAndEndFrame     ; AE9B
    JMP RunGame                 ; AE9E
UpdateShotStream:
; counter $0883 up to $80 (then reset with $0881/$0882): below $48 only $0884 = $10; from $48 to $6F a falling shot ($0C00 = $FF) at X $81, Y $43 in the first free slot, then MoveFallingShots; from $70 only MoveFallingShots
    LDA #$00                    ; AEA1
    STA AimFireTimer            ; AEA3
    INC StreamCounter           ; AEA6
    LDA StreamCounter           ; AEA9
    CMP #$80                    ; AEAC
    BCC B0AD_AEC3               ; AEAE
    LDA #$00                    ; AEB0
    STA StreamActive            ; AEB2
    STA StreamCounter           ; AEB5
    LDA #$00                    ; AEB8
    STA AttackCounter           ; AEBA
    JSR MoveFallingShots        ; AEBD
    JMP B0AD_AF0A               ; AEC0
B0AD_AEC3:
    LDA StreamCounter           ; AEC3
    CMP #$48                    ; AEC6
    BCS B0AD_AED2               ; AEC8
    LDA #$10                    ; AECA
    STA StreamWarmup            ; AECC
    JMP B0AD_AF0A               ; AECF
B0AD_AED2:
    LDA #$00                    ; AED2
    STA LoopIndex               ; AED4
B0AD_AED7:
    LDX LoopIndex               ; AED7
    LDA FallShotActive,X        ; AEDA
    CMP #$00                    ; AEDD
    BNE B0AD_AF00               ; AEDF
    LDA StreamCounter           ; AEE1
    CMP #$70                    ; AEE4
    BCC B0AD_AEEE               ; AEE6
    JSR MoveFallingShots        ; AEE8
    JMP B0AD_AF0A               ; AEEB
B0AD_AEEE:
    LDA #$43                    ; AEEE
    STA FallShotY,X             ; AEF0
    LDA #$81                    ; AEF3
    STA FallShotX,X             ; AEF5
    LDA #$FF                    ; AEF8
    STA FallShotActive,X        ; AEFA
    JSR MoveFallingShots        ; AEFD
B0AD_AF00:
    INC LoopIndex               ; AF00
    LDA LoopIndex               ; AF03
    CMP #$20                    ; AF06
    BCC B0AD_AED7               ; AF08
B0AD_AF0A:
    RTS                         ; AF0A
MoveFallingShots:
; the 32 slots $0C00: Y $0C40 + $10, freed at $F0 or more; a shot within 6 pixels of the player ($0600/$0601) starts the player explosion ($0840 = $20)
    LDA #$00                    ; AF0B
    STA LoopIndex               ; AF0D
B0AD_AF10:
    LDX LoopIndex               ; AF10
    LDA FallShotActive,X        ; AF13
    CMP #$00                    ; AF16
    BEQ B0AD_AF2F               ; AF18
    LDA FallShotY,X             ; AF1A
    CLC                         ; AF1D
    ADC #$10                    ; AF1E
    STA FallShotY,X             ; AF20
    LDA FallShotY,X             ; AF23
    CMP #$F0                    ; AF26
    BCC B0AD_AF2F               ; AF28
    LDA #$00                    ; AF2A
    STA FallShotActive,X        ; AF2C
B0AD_AF2F:
    INC LoopIndex               ; AF2F
    LDA LoopIndex               ; AF32
    CMP #$20                    ; AF35
    BCC B0AD_AF10               ; AF37
    LDA #$00                    ; AF39
    STA LoopIndex               ; AF3B
B0AD_AF3E:
    LDX LoopIndex               ; AF3E
    LDA FallShotActive,X        ; AF41
    CMP #$00                    ; AF44
    BNE B0AD_AF4B               ; AF46
    JMP B0AD_AF8E               ; AF48
B0AD_AF4B:
    LDA PlayerX                 ; AF4B
    SEC                         ; AF4E
    SBC #$06                    ; AF4F
    STA EVTYPosiL               ; AF51
    LDA PlayerX                 ; AF54
    CLC                         ; AF57
    ADC #$06                    ; AF58
    STA HitBoxRight             ; AF5A
    LDA PlayerY                 ; AF5D
    SEC                         ; AF60
    SBC #$06                    ; AF61
    STA HitBoxTop               ; AF63
    LDA PlayerY                 ; AF66
    CLC                         ; AF69
    ADC #$06                    ; AF6A
    STA HitBoxBottom            ; AF6C
    LDA FallShotX,X             ; AF6F
    CMP EVTYPosiL               ; AF72
    BCC B0AD_AF8E               ; AF75
    CMP HitBoxRight             ; AF77
    BCS B0AD_AF8E               ; AF7A
    LDA FallShotY,X             ; AF7C
    CMP HitBoxTop               ; AF7F
    BCC B0AD_AF8E               ; AF82
    CMP HitBoxBottom            ; AF84
    BCS B0AD_AF8E               ; AF87
    LDA #$20                    ; AF89
    STA EVTXPosiL               ; AF8B
B0AD_AF8E:
    INC LoopIndex               ; AF8E
    LDA LoopIndex               ; AF91
    CMP #$20                    ; AF94
    BCC B0AD_AF3E               ; AF96
    RTS                         ; AF98
FinishStage:
; after the large enemy's end ($0892): stage $0D01 + 1, score digit $0D05 + 1, $0D20 list cleared; below stage 4 StartStage, else sprite $DF77 at ($80,$68) until A and a full reset (RunGame)
; data region $15AF99-$15B4B4 (code): bank 0AD map-top code: JMP $AF99 at $C461 (stage clear: INC $0D01, after stage 4 (CMP #$04) the all-clear wait and JMP $C0AD, else JMP $C0D4 StartStage) and the per-stage JSR $B04D/$B0F0/$B20A/$B264/$B2F0/$B40E/$B46A in GameFrameLoop ($C1E2-$C252) and $C40B-$C41B; recursive descent from these entries covers $AEA1-$B4E4 with no undefined opcode, leaving the bank only to $C0AD/$C0D4 and kernel $E496-$E523
    JSR JmpClrACTFun            ; AF99
    JSR EndFrame                ; AF9C
    INC CurrentStage            ; AF9F
    LDA ScoreDigits+2           ; AFA2
    CMP #$09                    ; AFA5
    BCS B0AD_AFAF               ; AFA7
    INC ScoreDigits+2           ; AFA9
    JMP B0AD_AFB7               ; AFAC
B0AD_AFAF:
    INC ScoreDigits+3           ; AFAF
    LDA #$00                    ; AFB2
    STA ScoreDigits+2           ; AFB4
B0AD_AFB7:
    LDA #$00                    ; AFB7
    STA LoopIndex               ; AFB9
B0AD_AFBC:
    LDY LoopIndex               ; AFBC
    LDA #$00                    ; AFBF
    STA AimShotActive,Y         ; AFC1
    INC LoopIndex               ; AFC4
    LDA LoopIndex               ; AFC7
    CMP #$10                    ; AFCA
    BCC B0AD_AFBC               ; AFCC
    LDA CurrentStage            ; AFCE
    CMP #$04                    ; AFD1
    BCC B0AD_B012               ; AFD3
    LDA #$00                    ; AFD5
    STA LoopIndex               ; AFD7
B0AD_AFDA:
    LDY LoopIndex               ; AFDA
    LDA #$00                    ; AFDD
    STA EnergyResetFlag,Y       ; AFDF
    INC LoopIndex               ; AFE2
    LDA LoopIndex               ; AFE5
    CMP #$20                    ; AFE8
    BCC B0AD_AFDA               ; AFEA
    LDA #$00                    ; AFEC
    STA CurrentStage            ; AFEE
    LDA #$00                    ; AFF1
    STA EnergyResetFlag         ; AFF3
    LDA LDF77                   ; AFF6
    LDX #$80                    ; AFF9
    LDY #$68                    ; AFFB
    JSR DrawSpriteAt            ; AFFD
    JSR EndFrame                ; B000
B0AD_B003:
    JSR JmpBiosKeyFun           ; B003
    LDA PadPressed              ; B006
    AND #$80                    ; B008
    BNE B0AD_B02A               ; B00A
    JSR EndFrame                ; B00C
    JMP B0AD_B003               ; B00F
B0AD_B012:
    LDY LoopIndex               ; B012
    LDA #$00                    ; B015
    STA AimShotActive,Y         ; B017
    INC LoopIndex               ; B01A
    LDA LoopIndex               ; B01D
    CMP #$10                    ; B020
    BCC B0AD_B012               ; B022
    JSR BlackOutAndEndFrame     ; B024
    JMP StartStage              ; B027
B0AD_B02A:
    LDA #$00                    ; B02A
    STA EnergyResetFlag         ; B02C
    STA CurrentStage            ; B02F
    STA GameUnused0D02          ; B032
    STA ScoreDigits             ; B035
    STA ScoreDigits+1           ; B038
    STA ScoreDigits+2           ; B03B
    STA ScoreDigits+3           ; B03E
    STA ShotLevel               ; B041
    STA WeaponDropCount         ; B044
    JSR BlackOutAndEndFrame     ; B047
    JMP RunGame                 ; B04A
LargeEnemyAttackStage2:
; at $0881 = 8 UpdateShotStream at X $80; at X $90 every 4 counts 7 shots at X -$18/+$18, Y $4A into free slots of $0A20
    LDA AttackCounter           ; B04D
    CMP #$08                    ; B050
    BNE B0AD_B066               ; B052
    LDA #$FF                    ; B054
    STA StreamActive            ; B056
    LDA BigEnemyX               ; B059
    CMP #$80                    ; B05C
    BNE B0AD_B066               ; B05E
    JSR UpdateShotStream        ; B060
    JMP B0AD_B0EF               ; B063
B0AD_B066:
    LDA BigEnemyX               ; B066
    CMP #$90                    ; B069
    BEQ B0AD_B070               ; B06B
    JMP B0AD_B0EF               ; B06D
B0AD_B070:
    LDA #$00                    ; B070
    STA FanMirror               ; B072
    STA LoopIndex               ; B075
    INC VolleyCounter           ; B078
    INC AttackCounter           ; B07B
    LDA #$00                    ; B07E
    STA BurstCount              ; B080
    LDA VolleyCounter           ; B083
    CMP #$04                    ; B086
    BCS FireLargeEnemyBurst7    ; B088
    JMP B0AD_B0EF               ; B08A
FireLargeEnemyBurst7:
; kind $FF shots into free slots of $0A20: 4 at X -$18 and 3 at X +$18 of the large enemy, Y $4A; $088D + 1; searches again from slot 0 when all 32 slots are taken, so it never ends if none is free
    LDA #$00                    ; B08D
    STA RingShotCount           ; B08F
    STA LoopIndex               ; B092
B0AD_B095:
    LDY RingShotCount           ; B095
    LDA EShotKind,Y             ; B098
    CMP #$00                    ; B09B
    BEQ B0AD_B0AC               ; B09D
    INC RingShotCount           ; B09F
    LDA RingShotCount           ; B0A2
    CMP #$20                    ; B0A5
    BCS FireLargeEnemyBurst7    ; B0A7
    JMP B0AD_B095               ; B0A9
B0AD_B0AC:
    LDX LoopIndex               ; B0AC
    LDA LoopIndex               ; B0AF
    CMP #$04                    ; B0B2
    BCS B0AD_B0C2               ; B0B4
    LDA BigEnemyX               ; B0B6
    SEC                         ; B0B9
    SBC #$18                    ; B0BA
    STA EShotX,Y                ; B0BC
    JMP B0AD_B0CB               ; B0BF
B0AD_B0C2:
    LDA BigEnemyX               ; B0C2
    CLC                         ; B0C5
    ADC #$18                    ; B0C6
    STA EShotX,Y                ; B0C8
B0AD_B0CB:
    LDA #$4A                    ; B0CB
    STA EShotY,Y                ; B0CD
    LDA #$00                    ; B0D0
    STA EShotSpeedXHi,Y         ; B0D2
    STA EShotSpeedYHi,Y         ; B0D5
    LDA #$FF                    ; B0D8
    STA EShotKind,Y             ; B0DA
    INC LoopIndex               ; B0DD
    LDA LoopIndex               ; B0E0
    CMP #$07                    ; B0E3
    BCC B0AD_B095               ; B0E5
    LDA #$00                    ; B0E7
    STA VolleyCounter           ; B0E9
    INC BurstCount              ; B0EC
B0AD_B0EF:
    RTS                         ; B0EF
MoveBurstShotsA:
; kind $FF shots: every $30 frames (while $088D < 3) another burst ($B08D); 8.8 velocity from tables $DE5F/$DE74 times 16, X sign $DE89; freed outside $08-$F7
    LDA #$00                    ; B0F0
    STA LoopIndex               ; B0F2
B0AD_B0F5:
    LDX LoopIndex               ; B0F5
    LDA EShotKind,X             ; B0F8
    CMP #$FF                    ; B0FB
    BEQ B0AD_B102               ; B0FD
    JMP B0AD_B1FC               ; B0FF
B0AD_B102:
    LDA BurstCount              ; B102
    CMP #$03                    ; B105
    BCS B0AD_B11B               ; B107
    INC BurstTimer              ; B109
    LDA BurstTimer              ; B10C
    CMP #$30                    ; B10F
    BCC B0AD_B11B               ; B111
    LDA #$00                    ; B113
    STA BurstTimer              ; B115
    JSR FireLargeEnemyBurst7    ; B118
B0AD_B11B:
    LDA FanMirror               ; B11B
    CMP #$00                    ; B11E
    BNE B0AD_B131               ; B120
    LDA LDE5F,X                 ; B122
    STA FanStepX                ; B125
    LDA LDE74,X                 ; B128
    STA FanStepY                ; B12B
    JMP B0AD_B13D               ; B12E
B0AD_B131:
    LDA LDE5F,X                 ; B131
    STA FanStepX                ; B134
    LDA LDE74,X                 ; B137
    STA FanStepY                ; B13A
B0AD_B13D:
    LDA #$00                    ; B13D
    STA FanStepX+1              ; B13F
    STA FanStepY+1              ; B142
    CLC                         ; B145
    ROL FanStepX                ; B146
    ROL FanStepX+1              ; B149
    CLC                         ; B14C
    ROL FanStepX                ; B14D
    ROL FanStepX+1              ; B150
    CLC                         ; B153
    ROL FanStepX                ; B154
    ROL FanStepX+1              ; B157
    CLC                         ; B15A
    ROL FanStepX                ; B15B
    ROL FanStepX+1              ; B15E
    CLC                         ; B161
    ROL FanStepY                ; B162
    ROL FanStepY+1              ; B165
    CLC                         ; B168
    ROL FanStepY                ; B169
    ROL FanStepY+1              ; B16C
    CLC                         ; B16F
    ROL FanStepY                ; B170
    ROL FanStepY+1              ; B173
    CLC                         ; B176
    ROL FanStepY                ; B177
    ROL FanStepY+1              ; B17A
    LDA LDE89,X                 ; B17D
    CMP #$FF                    ; B180
    BEQ B0AD_B1A3               ; B182
    JMP B0AD_B187               ; B184
B0AD_B187:
    LDA EShotSpeedXHi,X         ; B187
    CLC                         ; B18A
    ADC FanStepX                ; B18B
    STA EShotSpeedXHi,X         ; B18E
    BCC B0AD_B196               ; B191
    INC EShotX,X                ; B193
B0AD_B196:
    LDA EShotX,X                ; B196
    CLC                         ; B199
    ADC FanStepX+1              ; B19A
    STA EShotX,X                ; B19D
    JMP B0AD_B1BC               ; B1A0
B0AD_B1A3:
    LDA EShotSpeedXHi,X         ; B1A3
    SEC                         ; B1A6
    SBC FanStepX                ; B1A7
    STA EShotSpeedXHi,X         ; B1AA
    BCS B0AD_B1B2               ; B1AD
    DEC EShotX,X                ; B1AF
B0AD_B1B2:
    LDA EShotX,X                ; B1B2
    SEC                         ; B1B5
    SBC FanStepX+1              ; B1B6
    STA EShotX,X                ; B1B9
B0AD_B1BC:
    LDA EShotSpeedYHi,X         ; B1BC
    CLC                         ; B1BF
    ADC FanStepY                ; B1C0
    STA EShotSpeedYHi,X         ; B1C3
    BCC B0AD_B1CB               ; B1C6
    INC EShotY,X                ; B1C8
B0AD_B1CB:
    LDA EShotY,X                ; B1CB
    CLC                         ; B1CE
    ADC FanStepY+1              ; B1CF
    STA EShotY,X                ; B1D2
    JMP B0AD_B1D8               ; B1D5
B0AD_B1D8:
    LDA EShotX,X                ; B1D8
    CMP #$08                    ; B1DB
    BCC B0AD_B1F7               ; B1DD
    LDA EShotX,X                ; B1DF
    CMP #$F8                    ; B1E2
    BCS B0AD_B1F7               ; B1E4
    LDA EShotY,X                ; B1E6
    CMP #$08                    ; B1E9
    BCC B0AD_B1F7               ; B1EB
    LDA EShotY,X                ; B1ED
    CMP #$F8                    ; B1F0
    BCS B0AD_B1F7               ; B1F2
    JMP B0AD_B1FC               ; B1F4
B0AD_B1F7:
    LDA #$00                    ; B1F7
    STA EShotKind,X             ; B1F9
B0AD_B1FC:
    INC LoopIndex               ; B1FC
    LDA LoopIndex               ; B1FF
    CMP #$20                    ; B202
    BCS B0AD_B209               ; B204
    JMP B0AD_B0F5               ; B206
B0AD_B209:
    RTS                         ; B209
MoveLargeEnemySway68To98:
; stages 1 and 2: comes down to Y $40, then aimed fire every $20 frames and X swings between $68 and $98; CheckLargeEnemyCollisions
    LDA BigEnemyY               ; B20A
    CMP #$40                    ; B20D
    BCS B0AD_B217               ; B20F
    INC BigEnemyY               ; B211
    JMP B0AD_B260               ; B214
B0AD_B217:
    LDA StreamActive            ; B217
    CMP #$FF                    ; B21A
    BNE B0AD_B228               ; B21C
    LDA BigEnemyX               ; B21E
    CMP #$80                    ; B221
    BNE B0AD_B228               ; B223
    JMP B0AD_B260               ; B225
B0AD_B228:
    INC AimFireTimer            ; B228
    LDA AimFireTimer            ; B22B
    CMP #$20                    ; B22E
    BCC B0AD_B235               ; B230
    JSR LargeEnemyFireAimed     ; B232
B0AD_B235:
    LDA BigEnemySwayDir         ; B235
    CMP #$00                    ; B238
    BEQ B0AD_B23F               ; B23A
    JMP B0AD_B251               ; B23C
B0AD_B23F:
    DEC BigEnemyX               ; B23F
    LDA BigEnemyX               ; B242
    CMP #$68                    ; B245
    BCS B0AD_B24E               ; B247
    LDA #$10                    ; B249
    STA BigEnemySwayDir         ; B24B
B0AD_B24E:
    JMP B0AD_B260               ; B24E
B0AD_B251:
    INC BigEnemyX               ; B251
    LDA BigEnemyX               ; B254
    CMP #$98                    ; B257
    BCC B0AD_B260               ; B259
    LDA #$00                    ; B25B
    STA BigEnemySwayDir         ; B25D
B0AD_B260:
    JSR CheckLargeEnemyCollisions; B260
    RTS                         ; B263
LargeEnemyAttackStage1:
; at $0881 = $0A UpdateShotStream at X $80; at X $81 every 6 counts 2 shots at ($80,$4A) ($B2AC)
    LDA AttackCounter           ; B264
    CMP #$0A                    ; B267
    BNE B0AD_B27D               ; B269
    LDA #$FF                    ; B26B
    STA StreamActive            ; B26D
    LDA BigEnemyX               ; B270
    CMP #$80                    ; B273
    BNE B0AD_B27D               ; B275
    JSR UpdateShotStream        ; B277
    JMP B0AD_B2EF               ; B27A
B0AD_B27D:
    LDA BigEnemyX               ; B27D
    CMP #$81                    ; B280
    BEQ B0AD_B287               ; B282
    JMP B0AD_B2EF               ; B284
B0AD_B287:
    LDA #$00                    ; B287
    STA FanMirror               ; B289
    STA LoopIndex               ; B28C
    INC VolleyCounter           ; B28F
    INC AttackCounter           ; B292
    LDA VolleyCounter           ; B295
    CMP #$06                    ; B298
    BCS B0AD_B29F               ; B29A
    JMP B0AD_B2EF               ; B29C
B0AD_B29F:
    LDA #$00                    ; B29F
    STA BurstCount              ; B2A1
B0AD_B2A4:
    LDA #$00                    ; B2A4
    STA RingShotCount           ; B2A6
    STA LoopIndex               ; B2A9
FireLargeEnemyBurst2:
; two kind $FF shots at ($80,$4A) into free slots of $0A20, the search going on from slot $088E; $088D + 1; with all 32 slots taken it goes back to $B2A4 and never ends
    LDY RingShotCount           ; B2AC
    LDA EShotKind,Y             ; B2AF
    CMP #$00                    ; B2B2
    BEQ B0AD_B2C3               ; B2B4
    INC RingShotCount           ; B2B6
    LDA RingShotCount           ; B2B9
    CMP #$20                    ; B2BC
    BCS B0AD_B2A4               ; B2BE
    JMP FireLargeEnemyBurst2    ; B2C0
B0AD_B2C3:
    LDX LoopIndex               ; B2C3
    LDA #$80                    ; B2C6
    STA EShotX,Y                ; B2C8
    LDA #$4A                    ; B2CB
    STA EShotY,Y                ; B2CD
    LDA #$00                    ; B2D0
    STA EShotSpeedXHi,Y         ; B2D2
    STA EShotSpeedYHi,Y         ; B2D5
    LDA #$FF                    ; B2D8
    STA EShotKind,Y             ; B2DA
    INC LoopIndex               ; B2DD
    LDA LoopIndex               ; B2E0
    CMP #$02                    ; B2E3
    BCC FireLargeEnemyBurst2    ; B2E5
    LDA #$00                    ; B2E7
    STA VolleyCounter           ; B2E9
    INC BurstCount              ; B2EC
B0AD_B2EF:
    RTS                         ; B2EF
MoveBurstShotsB:
; kind $FF shots: every 4 frames (while $088D < $0C) 2 more ($B2AC); 8.8 velocity from tables $DE9E/$DEB6 times 8, signs $DECE/$DEE6; freed outside $08-$F7
    LDA #$00                    ; B2F0
    STA LoopIndex               ; B2F2
    LDA BurstCount              ; B2F5
    CMP #$0C                    ; B2F8
    BCS B0AD_B30E               ; B2FA
    INC BurstTimer              ; B2FC
    LDA BurstTimer              ; B2FF
    CMP #$04                    ; B302
    BCC B0AD_B30E               ; B304
    LDA #$00                    ; B306
    STA BurstTimer              ; B308
    JSR FireLargeEnemyBurst2    ; B30B
B0AD_B30E:
    LDA #$00                    ; B30E
    STA LoopIndex               ; B310
B0AD_B313:
    LDX LoopIndex               ; B313
    LDA EShotKind,X             ; B316
    CMP #$FF                    ; B319
    BEQ B0AD_B320               ; B31B
    JMP B0AD_B400               ; B31D
B0AD_B320:
    LDA LDE9E,X                 ; B320
    STA FanStepX                ; B323
    LDA LDEB6,X                 ; B326
    STA FanStepY                ; B329
    JMP B0AD_B32F               ; B32C
B0AD_B32F:
    LDA #$00                    ; B32F
    STA FanStepX+1              ; B331
    STA FanStepY+1              ; B334
    CLC                         ; B337
    ROL FanStepX                ; B338
    ROL FanStepX+1              ; B33B
    CLC                         ; B33E
    ROL FanStepX                ; B33F
    ROL FanStepX+1              ; B342
    CLC                         ; B345
    ROL FanStepX                ; B346
    ROL FanStepX+1              ; B349
    CLC                         ; B34C
    ROL FanStepY                ; B34D
    ROL FanStepY+1              ; B350
    CLC                         ; B353
    ROL FanStepY                ; B354
    ROL FanStepY+1              ; B357
    CLC                         ; B35A
    ROL FanStepY                ; B35B
    ROL FanStepY+1              ; B35E
    LDA LDECE,X                 ; B361
    CMP #$FF                    ; B364
    BEQ B0AD_B387               ; B366
    JMP B0AD_B36B               ; B368
B0AD_B36B:
    LDA EShotSpeedXHi,X         ; B36B
    CLC                         ; B36E
    ADC FanStepX                ; B36F
    STA EShotSpeedXHi,X         ; B372
    BCC B0AD_B37A               ; B375
    INC EShotX,X                ; B377
B0AD_B37A:
    LDA EShotX,X                ; B37A
    CLC                         ; B37D
    ADC FanStepX+1              ; B37E
    STA EShotX,X                ; B381
    JMP B0AD_B3A0               ; B384
B0AD_B387:
    LDA EShotSpeedXHi,X         ; B387
    SEC                         ; B38A
    SBC FanStepX                ; B38B
    STA EShotSpeedXHi,X         ; B38E
    BCS B0AD_B396               ; B391
    DEC EShotX,X                ; B393
B0AD_B396:
    LDA EShotX,X                ; B396
    SEC                         ; B399
    SBC FanStepX+1              ; B39A
    STA EShotX,X                ; B39D
B0AD_B3A0:
    LDA LDEE6,X                 ; B3A0
    CMP #$FF                    ; B3A3
    BEQ B0AD_B3C3               ; B3A5
    LDA EShotSpeedYHi,X         ; B3A7
    CLC                         ; B3AA
    ADC FanStepY                ; B3AB
    STA EShotSpeedYHi,X         ; B3AE
    BCC B0AD_B3B6               ; B3B1
    INC EShotY,X                ; B3B3
B0AD_B3B6:
    LDA EShotY,X                ; B3B6
    CLC                         ; B3B9
    ADC FanStepY+1              ; B3BA
    STA EShotY,X                ; B3BD
    JMP B0AD_B3DC               ; B3C0
B0AD_B3C3:
    LDA EShotSpeedYHi,X         ; B3C3
    SEC                         ; B3C6
    SBC FanStepY                ; B3C7
    STA EShotSpeedYHi,X         ; B3CA
    BCS B0AD_B3D2               ; B3CD
    DEC EShotY,X                ; B3CF
B0AD_B3D2:
    LDA EShotY,X                ; B3D2
    SEC                         ; B3D5
    SBC FanStepY+1              ; B3D6
    STA EShotY,X                ; B3D9
B0AD_B3DC:
    LDA EShotX,X                ; B3DC
    CMP #$08                    ; B3DF
    BCC B0AD_B3FB               ; B3E1
    LDA EShotX,X                ; B3E3
    CMP #$F8                    ; B3E6
    BCS B0AD_B3FB               ; B3E8
    LDA EShotY,X                ; B3EA
    CMP #$08                    ; B3ED
    BCC B0AD_B3FB               ; B3EF
    LDA EShotY,X                ; B3F1
    CMP #$F8                    ; B3F4
    BCS B0AD_B3FB               ; B3F6
    JMP B0AD_B400               ; B3F8
B0AD_B3FB:
    LDA #$00                    ; B3FB
    STA EShotKind,X             ; B3FD
B0AD_B400:
    INC LoopIndex               ; B400
    LDA LoopIndex               ; B403
    CMP #$20                    ; B406
    BCS B0AD_B40D               ; B408
    JMP B0AD_B313               ; B40A
B0AD_B40D:
    RTS                         ; B40D
FireLargeEnemyPair:
; stage 3: 2 shots at ($80,$52) into free slots of $0A20, $088D + 1
    LDA #$00                    ; B40E
    STA FanMirror               ; B410
    STA EVTDispY                ; B413
    STA LoopIndex               ; B416
    LDA #$00                    ; B419
    STA BurstCount              ; B41B
B0AD_B41E:
    LDA #$00                    ; B41E
    STA RingShotCount           ; B420
    STA LoopIndex               ; B423
B0AD_B426:
    LDY RingShotCount           ; B426
    LDA EShotKind,Y             ; B429
    CMP #$00                    ; B42C
    BEQ B0AD_B43D               ; B42E
    INC RingShotCount           ; B430
    LDA RingShotCount           ; B433
    CMP #$20                    ; B436
    BCS B0AD_B41E               ; B438
    JMP B0AD_B426               ; B43A
B0AD_B43D:
    LDX LoopIndex               ; B43D
    LDA #$80                    ; B440
    STA EShotX,Y                ; B442
    LDA #$52                    ; B445
    STA EShotY,Y                ; B447
    LDA #$00                    ; B44A
    STA EShotSpeedXHi,Y         ; B44C
    STA EShotSpeedYHi,Y         ; B44F
    LDA #$FF                    ; B452
    STA EShotKind,Y             ; B454
    INC LoopIndex               ; B457
    LDA LoopIndex               ; B45A
    CMP #$02                    ; B45D
    BCC B0AD_B426               ; B45F
    LDA #$00                    ; B461
    STA VolleyCounter           ; B463
    INC BurstCount              ; B466
    RTS                         ; B469
FireLargeEnemyFan:
; stage 3: $087A = 0 (player X >= $80) or $FF; 15 shots in slots 0-14 at ($80,$50)
    LDA #$00                    ; B46A
    STA Unused089B              ; B46C
    LDA PlayerX                 ; B46F
    CMP #$80                    ; B472
    BCS B0AD_B479               ; B474
    JMP B0AD_B481               ; B476
B0AD_B479:
    LDA #$00                    ; B479
    STA FanMirror               ; B47B
    JMP B0AD_B486               ; B47E
B0AD_B481:
    LDA #$FF                    ; B481
    STA FanMirror               ; B483
B0AD_B486:
    LDA #$00                    ; B486
    STA LoopIndex               ; B488
B0AD_B48B:
    LDX LoopIndex               ; B48B
    LDA #$80                    ; B48E
    STA EShotX,X                ; B490
    LDA #$50                    ; B493
    STA EShotY,X                ; B495
    LDA #$00                    ; B498
    STA EShotSpeedXHi,X         ; B49A
    STA EShotSpeedYHi,X         ; B49D
    LDA #$FF                    ; B4A0
    STA EShotKind,X             ; B4A2
    INC LoopIndex               ; B4A5
    LDA LoopIndex               ; B4A8
    CMP #$0F                    ; B4AB
    BCC B0AD_B48B               ; B4AD
    LDA #$00                    ; B4AF
    STA VolleyCounter           ; B4B1
    RTS                         ; B4B4
SpawnEnemyE0Left:
; first free enemy slot: kind $E0 at X 0, Y $50, HP $09B0 = 5, sprite $DB48 (wave type $0C)
    LDA #$00                    ; B4B5
    STA LoopIndex               ; B4B7
B0AD_B4BA:
    LDY LoopIndex               ; B4BA
    LDA EnemyKind,Y             ; B4BD
    CMP #$00                    ; B4C0
    BNE B0AD_B4DF               ; B4C2
    LDA #$E0                    ; B4C4
    STA EnemyKind,Y             ; B4C6
    LDA #$00                    ; B4C9
    STA EnemyX,Y                ; B4CB
    LDA #$50                    ; B4CE
    STA EnemyY,Y                ; B4D0
    LDA #$05                    ; B4D3
    STA EnemyHP,Y               ; B4D5
    LDA LDB48                   ; B4D8
    STA EnemySprite,Y           ; B4DB
    RTS                         ; B4DE
B0AD_B4DF:
    INC LoopIndex               ; B4DF
    JMP B0AD_B4BA               ; B4E2
FireEnemyE0Ring:
; kind $E0 at X $87-$88: clears the velocity of all 32 shots, then 18 shots from it with speeds $DEFE/$DF10 times 8, signs $DF22/$DF34, $0BC0 = $20
    LDA EnemyX,X                ; B4E5
    CMP #$87                    ; B4E8
    BCC B0AD_B4F3               ; B4EA
    CMP #$89                    ; B4EC
    BCS B0AD_B4F3               ; B4EE
    JMP B0AD_B4F6               ; B4F0
B0AD_B4F3:
    JMP B0AD_B5AD               ; B4F3
B0AD_B4F6:
    STX EnemyIndex              ; B4F6
    LDA #$00                    ; B4F9
    STA LoopIndex               ; B4FB
B0AD_B4FE:
    LDX LoopIndex               ; B4FE
    LDA #$00                    ; B501
    STA EShotSpeedXHi,X         ; B503
    STA EVTPROBank,X            ; B506
    STA EShotSpeedYHi,X         ; B509
    STA EShotSpeedYLo,X         ; B50C
    INC LoopIndex               ; B50F
    LDA LoopIndex               ; B512
    CMP #$20                    ; B515
    BCC B0AD_B4FE               ; B517
    LDX EnemyIndex              ; B519
    LDA #$00                    ; B51C
    STA RingShotCount           ; B51E
B0AD_B521:
    LDA #$00                    ; B521
    STA LoopIndex               ; B523
B0AD_B526:
    LDY LoopIndex               ; B526
    LDA EShotKind,Y             ; B529
    CMP #$00                    ; B52C
    BNE B0AD_B5A7               ; B52E
    LDA EnemyX,X                ; B530
    STA EShotX,Y                ; B533
    LDA EnemyY,X                ; B536
    STA EShotY,Y                ; B539
    LDA #$FF                    ; B53C
    STA EShotKind,Y             ; B53E
    STX EnemyIndex              ; B541
    LDX RingShotCount           ; B544
    LDA LDF22,X                 ; B547
    STA RingShotSignX,Y         ; B54A
    LDA LDF34,X                 ; B54D
    STA RingShotSignY,Y         ; B550
    LDA LDEFE,X                 ; B553
    STA EShotSpeedXHi,Y         ; B556
    LDA LDF10,X                 ; B559
    STA EShotSpeedYHi,Y         ; B55C
    STY ShotIndex               ; B55F
    LDX ShotIndex               ; B562
    CLC                         ; B565
    ROL EShotSpeedXHi,X         ; B566
    ROL EVTPROBank,X            ; B569
    CLC                         ; B56C
    ROL EShotSpeedXHi,X         ; B56D
    ROL EVTPROBank,X            ; B570
    CLC                         ; B573
    ROL EShotSpeedXHi,X         ; B574
    ROL EVTPROBank,X            ; B577
    CLC                         ; B57A
    ROL EShotSpeedYHi,X         ; B57B
    ROL EShotSpeedYLo,X         ; B57E
    CLC                         ; B581
    ROL EShotSpeedYHi,X         ; B582
    ROL EShotSpeedYLo,X         ; B585
    CLC                         ; B588
    ROL EShotSpeedYHi,X         ; B589
    ROL EShotSpeedYLo,X         ; B58C
    LDX EnemyIndex              ; B58F
    LDA #$20                    ; B592
    STA EShotMode,Y             ; B594
    INC RingShotCount           ; B597
    INC LoopIndex               ; B59A
    LDA RingShotCount           ; B59D
    CMP #$12                    ; B5A0
    BCS B0AD_B5AD               ; B5A2
    JMP B0AD_B521               ; B5A4
B0AD_B5A7:
    INC LoopIndex               ; B5A7
    JMP B0AD_B526               ; B5AA
B0AD_B5AD:
    LDX EnemyIndex              ; B5AD
    JMP FireEnemyShotsNextSlot  ; B5B0
MoveRingShot:
; shot Y with $0BC0 = $20: 8.8 move with fraction bytes $0CA0/$0CC0 and signs $0CE0/$08E0; freed outside $08-$F7; back to MoveEnemyShotsNextSlot
    LDA RingShotSignX,Y         ; B5B3
    CMP #$FF                    ; B5B6
    BEQ B0AD_B5DC               ; B5B8
    LDA EShotSpeedXHi,Y         ; B5BA
    CLC                         ; B5BD
    ADC RingShotXFrac,Y         ; B5BE
    STA RingShotXFrac,Y         ; B5C1
    BCC B0AD_B5CF               ; B5C4
    LDA EShotX,Y                ; B5C6
    CLC                         ; B5C9
    ADC #$01                    ; B5CA
    STA EShotX,Y                ; B5CC
B0AD_B5CF:
    LDA EShotX,Y                ; B5CF
    CLC                         ; B5D2
    ADC EVTPROBank,Y            ; B5D3
    STA EShotX,Y                ; B5D6
    JMP B0AD_B5FB               ; B5D9
B0AD_B5DC:
    LDA RingShotXFrac,Y         ; B5DC
    SEC                         ; B5DF
    SBC EShotSpeedXHi,Y         ; B5E0
    STA RingShotXFrac,Y         ; B5E3
    BCS B0AD_B5F1               ; B5E6
    LDA EShotX,Y                ; B5E8
    SEC                         ; B5EB
    SBC #$01                    ; B5EC
    STA EShotX,Y                ; B5EE
B0AD_B5F1:
    LDA EShotX,Y                ; B5F1
    SEC                         ; B5F4
    SBC EVTPROBank,Y            ; B5F5
    STA EShotX,Y                ; B5F8
B0AD_B5FB:
    LDA RingShotSignY,Y         ; B5FB
    CMP #$FF                    ; B5FE
    BEQ B0AD_B624               ; B600
    LDA EShotSpeedYHi,Y         ; B602
    CLC                         ; B605
    ADC RingShotYFrac,Y         ; B606
    STA RingShotYFrac,Y         ; B609
    BCC B0AD_B617               ; B60C
    LDA EShotY,Y                ; B60E
    CLC                         ; B611
    ADC #$01                    ; B612
    STA EShotY,Y                ; B614
B0AD_B617:
    LDA EShotY,Y                ; B617
    CLC                         ; B61A
    ADC EShotSpeedYLo,Y         ; B61B
    STA EShotY,Y                ; B61E
    JMP B0AD_B643               ; B621
B0AD_B624:
    LDA RingShotYFrac,Y         ; B624
    SEC                         ; B627
    SBC EShotSpeedYHi,Y         ; B628
    STA RingShotYFrac,Y         ; B62B
    BCS B0AD_B639               ; B62E
    LDA EShotY,Y                ; B630
    SEC                         ; B633
    SBC #$01                    ; B634
    STA EShotY,Y                ; B636
B0AD_B639:
    LDA EShotY,Y                ; B639
    SEC                         ; B63C
    SBC EShotSpeedYLo,Y         ; B63D
    STA EShotY,Y                ; B640
B0AD_B643:
    LDA EShotY,Y                ; B643
    CMP #$F8                    ; B646
    BCS B0AD_B65C               ; B648
    CMP #$08                    ; B64A
    BCC B0AD_B65C               ; B64C
    LDA EShotX,Y                ; B64E
    CMP #$F8                    ; B651
    BCS B0AD_B65C               ; B653
    CMP #$08                    ; B655
    BCC B0AD_B65C               ; B657
    JMP B0AD_B664               ; B659
B0AD_B65C:
    LDA #$00                    ; B65C
    STA EShotKind,Y             ; B65E
    STA EShotMode,Y             ; B661
B0AD_B664:
    JMP MoveEnemyShotsNextSlot  ; B664
LargeEnemyFireAimed:
; $08A1 = 0; first free slot of $0D20 (16): shot at X $086B, Y $4A with the signs and distances to the player ($0DB0/$0DC0, $0845/$0846) for its direction
    LDA #$00                    ; B667
    STA AimFireTimer            ; B669
    LDA #$00                    ; B66C
    STA LoopIndex               ; B66E
B0AD_B671:
    LDX LoopIndex               ; B671
    LDA AimShotActive,X         ; B674
    CMP #$00                    ; B677
    BEQ B0AD_B685               ; B679
    INC LoopIndex               ; B67B
    LDA LoopIndex               ; B67E
    CMP #$10                    ; B681
    BCC B0AD_B671               ; B683
B0AD_B685:
    LDA #$FF                    ; B685
    STA AimShotActive,X         ; B687
    LDA BigEnemyX               ; B68A
    STA AimShotX,X              ; B68D
    LDA #$4A                    ; B690
    STA AimShotY,X              ; B692
    LDA #$00                    ; B695
    STA AimShotXFrac,X          ; B697
    STA AimShotYFrac,X          ; B69A
    LDA BigEnemyX               ; B69D
    CMP PlayerX                 ; B6A0
    BCS B0AD_B6B7               ; B6A3
    LDA PlayerX                 ; B6A5
    SEC                         ; B6A8
    SBC BigEnemyX               ; B6A9
    STA EnemyIndex              ; B6AC
    LDA #$00                    ; B6AF
    STA AimShotSignX,X          ; B6B1
    JMP B0AD_B6C6               ; B6B4
B0AD_B6B7:
    LDA BigEnemyX               ; B6B7
    SEC                         ; B6BA
    SBC PlayerX                 ; B6BB
    STA EnemyIndex              ; B6BE
    LDA #$FF                    ; B6C1
    STA AimShotSignX,X          ; B6C3
B0AD_B6C6:
    LDA BigEnemyY               ; B6C6
    CMP PlayerY                 ; B6C9
    BCS B0AD_B6E0               ; B6CC
    LDA PlayerY                 ; B6CE
    SEC                         ; B6D1
    SBC BigEnemyY               ; B6D2
    STA ShotIndex               ; B6D5
    LDA #$00                    ; B6D8
    STA AimShotSignY,X          ; B6DA
    JMP B0AD_B6EF               ; B6DD
B0AD_B6E0:
    LDA BigEnemyY               ; B6E0
    SEC                         ; B6E3
    SBC PlayerY                 ; B6E4
    STA ShotIndex               ; B6E7
    LDA #$FF                    ; B6EA
    STA AimShotSignY,X          ; B6EC
B0AD_B6EF:
    LDA EnemyIndex              ; B6EF
    CMP ShotIndex               ; B6F2
    BCS B0AD_B74A               ; B6F5
    LDA #$01                    ; B6F7
    STA AimShotStepYHi,X        ; B6F9
    LDA #$00                    ; B6FC
    STA AimShotStepYLo,X        ; B6FE
    STA AimShotStepXHi,X        ; B701
    STA AimQuotient             ; B704
    LDA EnemyIndex              ; B707
    STA AimQuotient+1           ; B70A
    LDA ShotIndex               ; B70D
    STA AimDivisor              ; B710
    LDA #$00                    ; B713
    STA AimRemainder            ; B715
    LDY #$10                    ; B718
    CLC                         ; B71A
    ROL AimQuotient             ; B71B
    ROL AimQuotient+1           ; B71E
B0AD_B721:
    ROL AimRemainder            ; B721
    BCS B0AD_B72E               ; B724
    LDA AimRemainder            ; B726
    CMP AimDivisor              ; B729
    BCC B0AD_B738               ; B72C
B0AD_B72E:
    LDA AimRemainder            ; B72E
    SBC AimDivisor              ; B731
    STA AimRemainder            ; B734
    SEC                         ; B737
B0AD_B738:
    ROL AimQuotient             ; B738
    ROL AimQuotient+1           ; B73B
    DEY                         ; B73E
    BNE B0AD_B721               ; B73F
    LDA AimQuotient             ; B741
    STA AimShotStepXLo,X        ; B744
    JMP B0AD_B79A               ; B747
B0AD_B74A:
    LDA #$01                    ; B74A
    STA AimShotStepXHi,X        ; B74C
    LDA #$00                    ; B74F
    STA AimShotStepXLo,X        ; B751
    STA AimShotStepYHi,X        ; B754
    STA AimQuotient             ; B757
    LDA ShotIndex               ; B75A
    STA AimQuotient+1           ; B75D
    LDA EnemyIndex              ; B760
    STA AimDivisor              ; B763
    LDA #$00                    ; B766
    STA AimRemainder            ; B768
    LDY #$10                    ; B76B
    CLC                         ; B76D
    ROL AimQuotient             ; B76E
    ROL AimQuotient+1           ; B771
B0AD_B774:
    ROL AimRemainder            ; B774
    BCS B0AD_B781               ; B777
    LDA AimRemainder            ; B779
    CMP AimDivisor              ; B77C
    BCC B0AD_B78B               ; B77F
B0AD_B781:
    LDA AimRemainder            ; B781
    SBC AimDivisor              ; B784
    STA AimRemainder            ; B787
    SEC                         ; B78A
B0AD_B78B:
    ROL AimQuotient             ; B78B
    ROL AimQuotient+1           ; B78E
    DEY                         ; B791
    BNE B0AD_B774               ; B792
    LDA AimQuotient             ; B794
    STA AimShotStepYLo,X        ; B797
B0AD_B79A:
    RTS                         ; B79A
MoveAimedShots:
; the 16 shots of $0D20 (LargeEnemyFireAimed): 8.8 move with signs $0DB0/$0DC0, freed outside $08-$F7, CheckAimedShotHitsPlayer
    LDA #$00                    ; B79B
    STA LoopIndex               ; B79D
B0AD_B7A0:
    LDX LoopIndex               ; B7A0
    LDA AimShotActive,X         ; B7A3
    CMP #$00                    ; B7A6
    BNE B0AD_B7AD               ; B7A8
    JMP B0AD_B86E               ; B7AA
B0AD_B7AD:
    LDA AimShotStepXHi,X        ; B7AD
    STA Work16A+1               ; B7B0
    LDA AimShotStepXLo,X        ; B7B3
    STA Work16A                 ; B7B6
    LDA AimShotX,X              ; B7B9
    STA Work16C+1               ; B7BC
    LDA AimShotXFrac,X          ; B7BF
    STA Work16C                 ; B7C2
    LDA AimShotSignX,X          ; B7C5
    CMP #$00                    ; B7C8
    BNE B0AD_B7E2               ; B7CA
    LDA Work16A                 ; B7CC
    CLC                         ; B7CF
    ADC Work16C                 ; B7D0
    STA NewX16                  ; B7D3
    LDA Work16A+1               ; B7D6
    ADC Work16C+1               ; B7D9
    STA NewX16+1                ; B7DC
    JMP B0AD_B7F5               ; B7DF
B0AD_B7E2:
    LDA Work16C                 ; B7E2
    SEC                         ; B7E5
    SBC Work16A                 ; B7E6
    STA NewX16                  ; B7E9
    LDA Work16C+1               ; B7EC
    SBC Work16A+1               ; B7EF
    STA NewX16+1                ; B7F2
B0AD_B7F5:
    LDA NewX16                  ; B7F5
    STA AimShotXFrac,X          ; B7F8
    LDA NewX16+1                ; B7FB
    STA AimShotX,X              ; B7FE
    LDA AimShotStepYHi,X        ; B801
    STA Work16B+1               ; B804
    LDA AimShotStepYLo,X        ; B807
    STA Work16B                 ; B80A
    LDA AimShotY,X              ; B80D
    STA Work16D+1               ; B810
    LDA AimShotYFrac,X          ; B813
    STA Work16D                 ; B816
    LDA AimShotSignY,X          ; B819
    CMP #$00                    ; B81C
    BNE B0AD_B836               ; B81E
    LDA Work16B                 ; B820
    CLC                         ; B823
    ADC Work16D                 ; B824
    STA NewY16                  ; B827
    LDA Work16B+1               ; B82A
    ADC Work16D+1               ; B82D
    STA NewY16+1                ; B830
    JMP B0AD_B849               ; B833
B0AD_B836:
    LDA Work16D                 ; B836
    SEC                         ; B839
    SBC Work16B                 ; B83A
    STA NewY16                  ; B83D
    LDA Work16D+1               ; B840
    SBC Work16B+1               ; B843
    STA NewY16+1                ; B846
B0AD_B849:
    LDA NewY16                  ; B849
    STA AimShotYFrac,X          ; B84C
    LDA NewY16+1                ; B84F
    STA AimShotY,X              ; B852
    LDA AimShotY,X              ; B855
    CMP #$F8                    ; B858
    BCS B0AD_B86E               ; B85A
    CMP #$08                    ; B85C
    BCC B0AD_B86E               ; B85E
    LDA AimShotX,X              ; B860
    CMP #$F8                    ; B863
    BCS B0AD_B86E               ; B865
    CMP #$08                    ; B867
    BCC B0AD_B86E               ; B869
    JMP B0AD_B879               ; B86B
B0AD_B86E:
    LDA #$00                    ; B86E
    STA AimShotActive,X         ; B870
    STA AimShotY,X              ; B873
    STA AimShotX,X              ; B876
B0AD_B879:
    JSR CheckAimedShotHitsPlayer; B879
    INC LoopIndex               ; B87C
    LDA LoopIndex               ; B87F
    CMP #$10                    ; B882
    BCS B0AD_B889               ; B884
    JMP B0AD_B7A0               ; B886
B0AD_B889:
    RTS                         ; B889
CheckAimedShotHitsPlayer:
; shot $0602 of the $0D20 list within $0C pixels of the player: $0866 = 7, $060E = $20, sound $10, shot freed, energy tens $0868 - 1 (explosion at 0)
    LDX LoopIndex               ; B88A
    LDA AimShotX,X              ; B88D
    SEC                         ; B890
    SBC #$0C                    ; B891
    STA RingShotCount           ; B893
    LDA AimShotX,X              ; B896
    CLC                         ; B899
    ADC #$0C                    ; B89A
    STA AimHitBoxHigh           ; B89C
    LDA PlayerX                 ; B89F
    CMP RingShotCount           ; B8A2
    BCC B0AD_B8CE               ; B8A5
    CMP AimHitBoxHigh           ; B8A7
    BCS B0AD_B8CE               ; B8AA
    LDA AimShotY,X              ; B8AC
    SEC                         ; B8AF
    SBC #$0C                    ; B8B0
    STA RingShotCount           ; B8B2
    LDA AimShotY,X              ; B8B5
    CLC                         ; B8B8
    ADC #$0C                    ; B8B9
    STA AimHitBoxHigh           ; B8BB
    LDA PlayerY                 ; B8BE
    CMP RingShotCount           ; B8C1
    BCC B0AD_B8CE               ; B8C4
    CMP AimHitBoxHigh           ; B8C6
    BCS B0AD_B8CE               ; B8C9
    JMP B0AD_B8CF               ; B8CB
B0AD_B8CE:
    RTS                         ; B8CE
B0AD_B8CF:
    LDA #$07                    ; B8CF
    STA PlayerHitFlash          ; B8D1
    LDA #$20                    ; B8D4
    STA PlayerHideTimer         ; B8D6
    LDA #$10                    ; B8D9
    STA SndRequest              ; B8DB
    LDA #$00                    ; B8DE
    STA AimShotActive,X         ; B8E0
    LDA EnergyTens              ; B8E3
    CMP #$01                    ; B8E6
    BCC B0AD_B8F0               ; B8E8
    DEC EnergyTens              ; B8EA
    JMP B0AD_B907               ; B8ED
B0AD_B8F0:
    LDA #$00                    ; B8F0
    STA EnergyOnes              ; B8F2
    STA EnergyTens              ; B8F5
    LDA #$20                    ; B8F8
    STA EVTXPosiL               ; B8FA
    LDA #$15                    ; B8FD
    STA SndRequest              ; B8FF
    LDA #$20                    ; B902
    STA PlayerHideTimer         ; B904
B0AD_B907:
    RTS                         ; B907
    .incbin "baserom.bin", $15B908, $06F8   ; never accessed in recorded play
