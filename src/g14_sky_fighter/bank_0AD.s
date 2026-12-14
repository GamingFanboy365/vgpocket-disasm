; Sky Fighter -- bank $0AD, file $15A000-$15BFFF, CPU $A000-$BFFF
; code 4926 bytes, CPU data 17, graphics 0, untouched 4797
.segment "BANK_0AD"

    .byte $0D
MoveEnemyKindsC0Up:
; MoveEnemySlot's kind chain continued from $D46B: kinds $C0, $D0, $D2, $D4, $D5 and $E0 move by their own rules, each ends in StepToNextEnemy
    CMP #$C0                    ; A001
    BEQ B0AD_A008               ; A003
    JMP B0AD_A070               ; A005
B0AD_A008:
    INC $0B40,X                 ; A008
    LDA $0690,X                 ; A00B
    CMP #$80                    ; A00E
    BEQ B0AD_A03F               ; A010
    INC $0630,X                 ; A012
    INC $0630,X                 ; A015
    INC $0630,X                 ; A018
    INC $0630,X                 ; A01B
    INC $0630,X                 ; A01E
    INC $0630,X                 ; A021
    LDA $0630,X                 ; A024
    CMP #$A0                    ; A027
    BCS B0AD_A02E               ; A029
    JMP B0AD_A06D               ; A02B
B0AD_A02E:
    LDA #$80                    ; A02E
    STA $0690,X                 ; A030
    LDA $0610,X                 ; A033
    SEC                         ; A036
    SBC #$08                    ; A037
    STA $0610,X                 ; A039
    JMP B0AD_A06D               ; A03C
B0AD_A03F:
    DEC $0630,X                 ; A03F
    DEC $0630,X                 ; A042
    LDA $0940,X                 ; A045
    CMP #$09                    ; A048
    BCS B0AD_A058               ; A04A
    INC $0940,X                 ; A04C
    LDY $0940,X                 ; A04F
    LDA LDB37,Y                 ; A052
    STA $0670,X                 ; A055
B0AD_A058:
    LDA $0630,X                 ; A058
    CMP #$08                    ; A05B
    BCS B0AD_A06D               ; A05D
    LDA #$00                    ; A05F
    STA $0B40,X                 ; A061
    STA $0650,X                 ; A064
    STA $0690,X                 ; A067
    STA $0940,X                 ; A06A
B0AD_A06D:
    JMP StepToNextEnemy         ; A06D
B0AD_A070:
    CMP #$D0                    ; A070
    BEQ B0AD_A077               ; A072
    JMP B0AD_A092               ; A074
B0AD_A077:
    INC $0B40,X                 ; A077
    INC $0630,X                 ; A07A
    INC $0630,X                 ; A07D
    LDA $0630,X                 ; A080
    CMP #$F8                    ; A083
    BCC B0AD_A08F               ; A085
    LDA #$00                    ; A087
    STA $0B40,X                 ; A089
    STA $0650,X                 ; A08C
B0AD_A08F:
    JMP StepToNextEnemy         ; A08F
B0AD_A092:
    CMP #$D2                    ; A092
    BEQ B0AD_A099               ; A094
    JMP B0AD_A0FC               ; A096
B0AD_A099:
    INC $0B40,X                 ; A099
    LDA $0940,X                 ; A09C
    CMP #$05                    ; A09F
    BCS B0AD_A0A8               ; A0A1
    LDA #$01                    ; A0A3
    STA $0690,X                 ; A0A5
B0AD_A0A8:
    CMP #$18                    ; A0A8
    BCC B0AD_A0B5               ; A0AA
    CMP #$1E                    ; A0AC
    BCS B0AD_A0B5               ; A0AE
    LDA #$01                    ; A0B0
    STA $0690,X                 ; A0B2
B0AD_A0B5:
    INC $0630,X                 ; A0B5
    INC $0630,X                 ; A0B8
    LDA $0690,X                 ; A0BB
    CMP #$00                    ; A0BE
    BEQ B0AD_A0C8               ; A0C0
    DEC $0690,X                 ; A0C2
    JMP B0AD_A0EA               ; A0C5
B0AD_A0C8:
    LDA $0940,X                 ; A0C8
    CMP #$18                    ; A0CB
    BCS B0AD_A0D5               ; A0CD
    INC $0610,X                 ; A0CF
    JMP B0AD_A0D8               ; A0D2
B0AD_A0D5:
    DEC $0610,X                 ; A0D5
B0AD_A0D8:
    LDA $0630,X                 ; A0D8
    CMP #$F8                    ; A0DB
    BCC B0AD_A0EA               ; A0DD
    LDA #$00                    ; A0DF
    STA $0B40,X                 ; A0E1
    STA $0650,X                 ; A0E4
    STA $0940,X                 ; A0E7
B0AD_A0EA:
    INC $0940,X                 ; A0EA
    LDA $0940,X                 ; A0ED
    CMP #$30                    ; A0F0
    BCC B0AD_A0F9               ; A0F2
    LDA #$00                    ; A0F4
    STA $0940,X                 ; A0F6
B0AD_A0F9:
    JMP StepToNextEnemy         ; A0F9
B0AD_A0FC:
    CMP #$D4                    ; A0FC
    BEQ B0AD_A103               ; A0FE
    JMP B0AD_A166               ; A100
B0AD_A103:
    INC $0B40,X                 ; A103
    LDA $0940,X                 ; A106
    CMP #$05                    ; A109
    BCS B0AD_A112               ; A10B
    LDA #$01                    ; A10D
    STA $0690,X                 ; A10F
B0AD_A112:
    CMP #$18                    ; A112
    BCC B0AD_A11F               ; A114
    CMP #$1E                    ; A116
    BCS B0AD_A11F               ; A118
    LDA #$01                    ; A11A
    STA $0690,X                 ; A11C
B0AD_A11F:
    INC $0630,X                 ; A11F
    INC $0630,X                 ; A122
    LDA $0690,X                 ; A125
    CMP #$00                    ; A128
    BEQ B0AD_A132               ; A12A
    DEC $0690,X                 ; A12C
    JMP B0AD_A154               ; A12F
B0AD_A132:
    LDA $0940,X                 ; A132
    CMP #$18                    ; A135
    BCS B0AD_A13F               ; A137
    DEC $0610,X                 ; A139
    JMP B0AD_A142               ; A13C
B0AD_A13F:
    INC $0610,X                 ; A13F
B0AD_A142:
    LDA $0630,X                 ; A142
    CMP #$F8                    ; A145
    BCC B0AD_A154               ; A147
    LDA #$00                    ; A149
    STA $0B40,X                 ; A14B
    STA $0650,X                 ; A14E
    STA $0940,X                 ; A151
B0AD_A154:
    INC $0940,X                 ; A154
    LDA $0940,X                 ; A157
    CMP #$30                    ; A15A
    BCC B0AD_A163               ; A15C
    LDA #$00                    ; A15E
    STA $0940,X                 ; A160
B0AD_A163:
    JMP StepToNextEnemy         ; A163
B0AD_A166:
    CMP #$D5                    ; A166
    BEQ B0AD_A16D               ; A168
    JMP B0AD_A185               ; A16A
B0AD_A16D:
    INC $0B40,X                 ; A16D
    INC $0630,X                 ; A170
    LDA $0630,X                 ; A173
    CMP #$F8                    ; A176
    BCC B0AD_A182               ; A178
    LDA #$00                    ; A17A
    STA $0B40,X                 ; A17C
    STA $0650,X                 ; A17F
B0AD_A182:
    JMP StepToNextEnemy         ; A182
B0AD_A185:
    CMP #$E0                    ; A185
    BEQ B0AD_A18C               ; A187
    JMP StepToNextEnemy         ; A189
B0AD_A18C:
    INC $0610,X                 ; A18C
    INC $0610,X                 ; A18F
    LDA $0B40,X                 ; A192
    CMP #$05                    ; A195
    BCS B0AD_A1A2               ; A197
    LDA LDB48                   ; A199
    STA $0670,X                 ; A19C
    JMP B0AD_A1A8               ; A19F
B0AD_A1A2:
    LDA LDB49                   ; A1A2
    STA $0670,X                 ; A1A5
B0AD_A1A8:
    INC $0B40,X                 ; A1A8
    LDA $0B40,X                 ; A1AB
    CMP #$0A                    ; A1AE
    BCC B0AD_A1B7               ; A1B0
    LDA #$00                    ; A1B2
    STA $0B40,X                 ; A1B4
B0AD_A1B7:
    LDA $0610,X                 ; A1B7
    CMP #$FA                    ; A1BA
    BCC B0AD_A1C6               ; A1BC
    LDA #$00                    ; A1BE
    STA $0650,X                 ; A1C0
    STA $0B40,X                 ; A1C3
B0AD_A1C6:
    JMP StepToNextEnemy         ; A1C6
StepToNextEnemy:
; INX, $0602 = X; back to MoveEnemies' loop ($CE15) while X < $20, else RTS
    INX                         ; A1C9
    STX $0602                   ; A1CA
    LDA $0602                   ; A1CD
    CMP #$20                    ; A1D0
    BCS B0AD_A1D7               ; A1D2
    JMP MoveEnemySlot           ; A1D4
B0AD_A1D7:
    RTS                         ; A1D7
PauseUntilStart:
; MoveEnemies on Start: each frame sprite $DF78 at ($7A,$60) until Start is pressed again, then ResumeMoveEnemies
    LDA #$00                    ; A1D8
    STA $0602                   ; A1DA
B0AD_A1DD:
    LDY $0602                   ; A1DD
    JSR JmpClrACTFun            ; A1E0
    LDA LDF78                   ; A1E3
    LDX #$7A                    ; A1E6
    LDY #$60                    ; A1E8
    JSR DrawSpriteAt            ; A1EA
    JSR EndFrame                ; A1ED
    INC $0602                   ; A1F0
    LDA $0602                   ; A1F3
    CMP #$0A                    ; A1F6
    BCC B0AD_A1FF               ; A1F8
    LDA #$00                    ; A1FA
    STA $0602                   ; A1FC
B0AD_A1FF:
    JSR JmpBiosKeyFun           ; A1FF
    LDA PadPressed              ; A202
    CMP #$10                    ; A204
    BNE B0AD_A1DD               ; A206
    JMP ResumeMoveEnemies       ; A208
CheckEnemiesTouchPlayer:
; player box X/Y +-8; each enemy slot (32) not in its cool-down $0BA0,X inside it: DamagePlayerByEnemy
    LDA $0600                   ; A20B
    CLC                         ; A20E
    ADC #$08                    ; A20F
    STA $0839                   ; A211
    LDA $0600                   ; A214
    SEC                         ; A217
    SBC #$08                    ; A218
    STA $0838                   ; A21A
    LDA $0601                   ; A21D
    CLC                         ; A220
    ADC #$08                    ; A221
    STA $083B                   ; A223
    LDA $0601                   ; A226
    SEC                         ; A229
    SBC #$08                    ; A22A
    STA $083A                   ; A22C
    LDA #$00                    ; A22F
    STA $0602                   ; A231
B0AD_A234:
    LDX $0602                   ; A234
    LDA $0BA0,X                 ; A237
    CMP #$00                    ; A23A
    BEQ B0AD_A244               ; A23C
    DEC $0BA0,X                 ; A23E
    JMP B0AD_A26E               ; A241
B0AD_A244:
    LDA $0650,X                 ; A244
    CMP #$00                    ; A247
    BNE B0AD_A24E               ; A249
    JMP B0AD_A26E               ; A24B
B0AD_A24E:
    LDA $0610,X                 ; A24E
    CMP $0838                   ; A251
    BCC B0AD_A26E               ; A254
    CMP $0839                   ; A256
    BCS B0AD_A26E               ; A259
    LDA $0630,X                 ; A25B
    CMP $083A                   ; A25E
    BCC B0AD_A26E               ; A261
    CMP $083B                   ; A263
    BCS B0AD_A26E               ; A266
    STX $0845                   ; A268
    JSR DamagePlayerByEnemy     ; A26B
B0AD_A26E:
    INC $0602                   ; A26E
    LDA $0602                   ; A271
    CMP #$20                    ; A274
    BCC B0AD_A234               ; A276
    RTS                         ; A278
DamagePlayerByEnemy:
; enemy $0845 touched the player: $0866 = 7, $060E = $20, $0BA0,X = 8; energy tens $0868 - 2 with sound $10, or below 2: energy 0, player explosion ($0840 = $20), sound $15
    LDX $0845                   ; A279
    LDA #$07                    ; A27C
    STA $0866                   ; A27E
    LDA #$20                    ; A281
    STA $060E                   ; A283
    LDA #$08                    ; A286
    STA $0BA0,X                 ; A288
    LDA $0868                   ; A28B
    CMP #$02                    ; A28E
    BCC B0AD_A2A0               ; A290
    DEC $0868                   ; A292
    DEC $0868                   ; A295
    LDA #$10                    ; A298
    STA $05CD                   ; A29A
    JMP B0AD_A2B7               ; A29D
B0AD_A2A0:
    LDA #$00                    ; A2A0
    STA $0867                   ; A2A2
    STA $0868                   ; A2A5
    LDA #$20                    ; A2A8
    STA EVTXPosiL               ; A2AA
    LDA #$20                    ; A2AD
    STA $060E                   ; A2AF
    LDA #$15                    ; A2B2
    STA $05CD                   ; A2B4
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
    STA $05CD                   ; A2D1
    LDA #$00                    ; A2D4
    STA EVTDispX                ; A2D6
B0AD_A2D9:
    LDY #$00                    ; A2D9
B0AD_A2DB:
    LDA $0900,Y                 ; A2DB
    CMP #$00                    ; A2DE
    BNE B0AD_A311               ; A2E0
    STY $083D                   ; A2E2
    LDY $083D                   ; A2E5
    LDA #$10                    ; A2E8
    STA $0900,Y                 ; A2EA
    LDA $0600                   ; A2ED
    STA $0910,Y                 ; A2F0
    LDA $0601                   ; A2F3
    STA $0920,Y                 ; A2F6
    LDA $0852                   ; A2F9
    STA $0950,Y                 ; A2FC
    INC $0852                   ; A2FF
    LDA $0852                   ; A302
    CMP #$02                    ; A305
    BCC B0AD_A30E               ; A307
    LDA #$00                    ; A309
    STA $0852                   ; A30B
B0AD_A30E:
    JMP B0AD_A31C               ; A30E
B0AD_A311:
    INY                         ; A311
    STY $0602                   ; A312
    LDA $0602                   ; A315
    CMP #$0F                    ; A318
    BCC B0AD_A2DB               ; A31A
B0AD_A31C:
    JMP B0AD_A320               ; A31C
    .byte $60
B0AD_A320:
    LDA #$00                    ; A320
    STA $0602                   ; A322
B0AD_A325:
    LDY $0602                   ; A325
    LDA $0900,Y                 ; A328
    CMP #$00                    ; A32B
    BEQ B0AD_A35E               ; A32D
    LDA $0930,Y                 ; A32F
    CLC                         ; A332
    ADC #$01                    ; A333
    STA $0930,Y                 ; A335
    LDA $0920,Y                 ; A338
    SEC                         ; A33B
    SBC #$0F                    ; A33C
    STA $0920,Y                 ; A33E
    LDA $0930,Y                 ; A341
    CMP #$0F                    ; A344
    BCS B0AD_A356               ; A346
    LDA $0920,Y                 ; A348
    CMP #$10                    ; A34B
    BCC B0AD_A356               ; A34D
    CMP #$F8                    ; A34F
    BCS B0AD_A356               ; A351
    JMP B0AD_A35E               ; A353
B0AD_A356:
    LDA #$00                    ; A356
    STA $0900,Y                 ; A358
    STA $0930,Y                 ; A35B
B0AD_A35E:
    INC $0602                   ; A35E
    LDA $0602                   ; A361
    CMP #$0F                    ; A364
    BCC B0AD_A325               ; A366
    RTS                         ; A368
CheckShotsHitEnemies:
; each enemy slot (32) box +-6 against the 16 shots $0900: HandleShotHitEnemy with $0845/$0846
    LDA #$00                    ; A369
    STA $083F                   ; A36B
    STA $0844                   ; A36E
B0AD_A371:
    LDX $083F                   ; A371
    LDA $0650,X                 ; A374
    CMP #$00                    ; A377
    BEQ B0AD_A3E8               ; A379
    LDA $0610,X                 ; A37B
    SEC                         ; A37E
    SBC #$06                    ; A37F
    STA EVTYPosiL               ; A381
    LDA $0610,X                 ; A384
    CLC                         ; A387
    ADC #$06                    ; A388
    STA $0841                   ; A38A
    LDA $0630,X                 ; A38D
    SEC                         ; A390
    SBC #$06                    ; A391
    STA $0842                   ; A393
    LDA $0630,X                 ; A396
    CLC                         ; A399
    ADC #$06                    ; A39A
    STA $0843                   ; A39C
B0AD_A39F:
    LDA $0650,X                 ; A39F
    CMP #$00                    ; A3A2
    BEQ B0AD_A3E8               ; A3A4
    LDY $0844                   ; A3A6
    LDA $0900,Y                 ; A3A9
    CMP #$00                    ; A3AC
    BEQ B0AD_A3D9               ; A3AE
    LDA $0910,Y                 ; A3B0
    CMP EVTYPosiL               ; A3B3
    BCC B0AD_A3D9               ; A3B6
    CMP $0841                   ; A3B8
    BCS B0AD_A3D9               ; A3BB
    LDA $0920,Y                 ; A3BD
    CMP $0842                   ; A3C0
    BCC B0AD_A3D9               ; A3C3
    CMP $0843                   ; A3C5
    BCS B0AD_A3D9               ; A3C8
    LDA $083F                   ; A3CA
    STA $0845                   ; A3CD
    LDA $0844                   ; A3D0
    STA $0846                   ; A3D3
    JSR HandleShotHitEnemy      ; A3D6
B0AD_A3D9:
    INC $0844                   ; A3D9
    LDA $0844                   ; A3DC
    CMP #$10                    ; A3DF
    BCC B0AD_A39F               ; A3E1
    LDA #$00                    ; A3E3
    STA $0844                   ; A3E5
B0AD_A3E8:
    INC $083F                   ; A3E8
    LDA $083F                   ; A3EB
    CMP #$20                    ; A3EE
    BCS B0AD_A3F5               ; A3F0
    JMP B0AD_A371               ; A3F2
B0AD_A3F5:
    RTS                         ; A3F5
HandleShotHitEnemy:
; enemy $0845 hit by shot $0846: score digits $0D03-$0D06 + 1 (every second carry into $0D05, while $0D07 < 3, sets $0896 = $FF with the enemy X/Y in $0897/$0898), shot cleared, HP $09B0 - 1, sound $13
    LDX $0845                   ; A3F6
    INC $0D03                   ; A3F9
    LDA $0D03                   ; A3FC
    CMP #$0A                    ; A3FF
    BNE B0AD_A45C               ; A401
    LDA #$00                    ; A403
    STA $0D03                   ; A405
    INC $0D04                   ; A408
    LDA $0D04                   ; A40B
    CMP #$0A                    ; A40E
    BNE B0AD_A45C               ; A410
    LDA #$00                    ; A412
    STA $0D04                   ; A414
    INC $0D05                   ; A417
    INC $0D08                   ; A41A
    LDA $0D08                   ; A41D
    CMP #$02                    ; A420
    BCC B0AD_A441               ; A422
    LDA $0D07                   ; A424
    CMP #$03                    ; A427
    BCS B0AD_A441               ; A429
    LDA #$FF                    ; A42B
    STA $0896                   ; A42D
    LDA #$00                    ; A430
    STA $0D08                   ; A432
    LDA $0610,X                 ; A435
    STA $0897                   ; A438
    LDA $0630,X                 ; A43B
    STA $0898                   ; A43E
B0AD_A441:
    LDA $0D05                   ; A441
    CMP #$0A                    ; A444
    BNE B0AD_A45C               ; A446
    LDA #$00                    ; A448
    STA $0D05                   ; A44A
    INC $0D06                   ; A44D
    LDA $0D06                   ; A450
    CMP #$0A                    ; A453
    BNE B0AD_A45C               ; A455
    LDA #$00                    ; A457
    STA $0D06                   ; A459
B0AD_A45C:
    LDY $0846                   ; A45C
    LDA #$00                    ; A45F
    STA $0900,Y                 ; A461
    STA $0930,Y                 ; A464
    STA $0910,Y                 ; A467
    STA $0920,Y                 ; A46A
    DEC $09B0,X                 ; A46D
    LDA #$13                    ; A470
    STA $05CD                   ; A472
    LDA $09B0,X                 ; A475
    CMP #$00                    ; A478
    BEQ B0AD_A497               ; A47A
    LDY #$00                    ; A47C
B0AD_A47E:
    LDA $09D0,Y                 ; A47E
    CMP #$00                    ; A481
    BNE B0AD_A493               ; A483
    LDA $0845                   ; A485
    STA $0A00,Y                 ; A488
    LDA #$02                    ; A48B
    STA $09D0,Y                 ; A48D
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
    LDA $0610,X                 ; A4A0
    STA EVTParent,Y             ; A4A3
    LDA $0630,X                 ; A4A6
    SEC                         ; A4A9
    SBC #$06                    ; A4AA
    STA EVTSpeed,Y              ; A4AC
    LDA #$07                    ; A4AF
    STA EVTAngle,Y              ; A4B1
    LDA #$10                    ; A4B4
    STA $05CD                   ; A4B6
    JMP B0AD_A4C0               ; A4B9
B0AD_A4BC:
    INY                         ; A4BC
    JMP B0AD_A499               ; A4BD
B0AD_A4C0:
    LDA $0650,X                 ; A4C0
    CMP #$D5                    ; A4C3
    BNE B0AD_A4D8               ; A4C5
    LDA #$FF                    ; A4C7
    STA $0885                   ; A4C9
    LDA $0610,X                 ; A4CC
    STA $0886                   ; A4CF
    LDA $0630,X                 ; A4D2
    STA $0887                   ; A4D5
B0AD_A4D8:
    LDA #$00                    ; A4D8
    STA $0650,X                 ; A4DA
    STA $0630,X                 ; A4DD
    STA $0690,X                 ; A4E0
    STA EVTAction,X             ; A4E3
    STA $0940,X                 ; A4E6
    STA $0B40,X                 ; A4E9
B0AD_A4EC:
    LDY $0846                   ; A4EC
    LDA #$00                    ; A4EF
    STA $0900,Y                 ; A4F1
    STA $0930,Y                 ; A4F4
    RTS                         ; A4F7
StepEnemy30Path:
; enemy $0845 (kind $30): X/Y from the path tables $DB7B/$DBBA at step EVTAction,X, frame from $DA67 ($DA27 in stages 1 and 3); step + 1
    LDX $0845                   ; A4F8
    LDY EVTAction,X             ; A4FB
    LDA LDB7B,Y                 ; A4FE
    STA $0610,X                 ; A501
    LDA LDBBA,Y                 ; A504
    STA $0630,X                 ; A507
    LDA $0D01                   ; A50A
    CMP #$01                    ; A50D
    BEQ B0AD_A51E               ; A50F
    CMP #$03                    ; A511
    BEQ B0AD_A51E               ; A513
    LDA LDA67,Y                 ; A515
    STA $0670,X                 ; A518
    JMP B0AD_A524               ; A51B
B0AD_A51E:
    LDA LDA27,Y                 ; A51E
    STA $0670,X                 ; A521
B0AD_A524:
    INC EVTAction,X             ; A524
    RTS                         ; A527
StepEnemy40Path:
; enemy $0845 (kind $40): as StepEnemy30Path with the tables $DBF9/$DC38 and frames $DAE7/$DAA7
    LDX $0845                   ; A528
    LDY EVTAction,X             ; A52B
    LDA LDBF9,Y                 ; A52E
    STA $0610,X                 ; A531
    LDA LDC38,Y                 ; A534
    STA $0630,X                 ; A537
    LDA $0D01                   ; A53A
    CMP #$01                    ; A53D
    BEQ B0AD_A54E               ; A53F
    CMP #$03                    ; A541
    BEQ B0AD_A54E               ; A543
    LDA LDAE7,Y                 ; A545
    STA $0670,X                 ; A548
    JMP B0AD_A554               ; A54B
B0AD_A54E:
    LDA LDAA7,Y                 ; A54E
    STA $0670,X                 ; A551
B0AD_A554:
    INC EVTAction,X             ; A554
    RTS                         ; A557
AimEnemy90AtPlayer:
; kind $90 enemy at Y $50: kind $90 with X/Y distance to the player when the player is right of it, else kind $A0 with mirrored distances
    LDX $0845                   ; A558
    LDA $0600                   ; A55B
    CMP $0610,X                 ; A55E
    BCS B0AD_A566               ; A561
    JMP B0AD_A582               ; A563
B0AD_A566:
    LDA #$90                    ; A566
    STA $0650,X                 ; A568
    LDA $0600                   ; A56B
    SEC                         ; A56E
    SBC $0610,X                 ; A56F
    STA EVTAction,X             ; A572
    LDA $0601                   ; A575
    SEC                         ; A578
    SBC $0630,X                 ; A579
    STA $0940,X                 ; A57C
    JMP B0AD_A5B1               ; A57F
B0AD_A582:
    LDA #$A0                    ; A582
    STA $0650,X                 ; A584
    LDA $0610,X                 ; A587
    SEC                         ; A58A
    SBC $0600                   ; A58B
    STA EVTAction,X             ; A58E
    LDA EVTAction,X             ; A591
    CLC                         ; A594
    ADC #$20                    ; A595
    STA EVTAction,X             ; A597
    LDA $0630,X                 ; A59A
    SEC                         ; A59D
    SBC $0601                   ; A59E
    STA $0940,X                 ; A5A1
    LDA $0940,X                 ; A5A4
    CMP #$28                    ; A5A7
    BCC B0AD_A5B1               ; A5A9
    SEC                         ; A5AB
    SBC #$20                    ; A5AC
    STA $0940,X                 ; A5AE
B0AD_A5B1:
    RTS                         ; A5B1
CheckEnergyPickup:
; energy pickup at $0886/$0887 (box +-$10) touching the player: $0885 = 0, sound $11, energy tens $0868 + 2 (at most 9)
    .byte $AD
; data region $15A5B3-$15A65B (code): bank 0AD $A5B2-$A65B pickup routines: JSR $A5B2 at $C29F (while $0885 = $FF, energy pickup: +2 to $0868, cap 9) and JSR $A610 at $C286 (while $0896 = $FF: INC $0D07); recursive descent from both entries covers $A5B2-$A65B, every path ends in RTS
    .byte $86,$08,$38,$E9,$10,$8D,$88,$08,$AD,$86,$08,$18,$69,$10,$8D,$89
    .byte $08,$AD,$87,$08,$38,$E9,$10,$8D,$8A,$08,$AD,$87,$08,$18,$69,$10
    .byte $8D,$8B,$08,$AD,$00,$06,$CD,$88,$08,$90,$31,$CD,$89,$08,$B0,$2C
    .byte $AD,$01,$06,$CD,$8A,$08,$90,$24,$CD,$8B,$08,$B0,$1F,$A9,$00,$8D
    .byte $85,$08,$A9,$11,$8D,$CD,$05,$AD,$68,$08,$18,$69,$02,$8D,$68,$08
    .byte $AD,$68,$08,$C9,$0A,$90,$05,$A9,$09,$8D,$68,$08,$60
CheckWeaponPickup:
; pickup at $0897/$0898 (box +-$10) touching the player: $0896 = 0, shot level $0D07 + 1 (shot sprite table $DB4B), sound $11
    .byte $AD,$97,$08,$38,$E9,$10,$8D,$88,$08,$AD,$97,$08,$18,$69,$10,$8D
    .byte $89,$08,$AD,$98,$08,$38,$E9,$10,$8D,$8A,$08,$AD,$98,$08,$18,$69
    .byte $10,$8D,$8B,$08,$AD,$00,$06,$CD,$88,$08,$90,$1F,$CD,$89,$08,$B0
    .byte $1A,$AD,$01,$06,$CD,$8A,$08,$90,$12,$CD,$8B,$08,$B0,$0D,$A9,$00
    .byte $8D,$96,$08,$EE,$07,$0D,$A9,$11,$8D,$CD,$05,$60
FireEnemyShots:
; unless $087F = $FF: each enemy whose timer $0B40 is 8 fires into a free slot of $0A20 (32): kind $E0 FireEnemyE0Ring, $D1 straight down, $D0/$B0/$D5/$C0 FireEnemySpreadShot, others aimed at the player
    LDA $087F                   ; A65C
    CMP #$FF                    ; A65F
    BNE B0AD_A664               ; A661
    RTS                         ; A663
B0AD_A664:
    LDA #$00                    ; A664
    STA $0845                   ; A666
FireEnemyShotsSlotLoop:
; FireEnemyShots' loop over enemy $0845 (JMP back from $A88E)
    LDX $0845                   ; A669
    LDA $0650,X                 ; A66C
    CMP #$00                    ; A66F
    BNE B0AD_A676               ; A671
    JMP FireEnemyShotsNextSlot  ; A673
B0AD_A676:
    LDA $0B40,X                 ; A676
    CMP #$08                    ; A679
    BEQ B0AD_A680               ; A67B
    JMP FireEnemyShotsNextSlot  ; A67D
B0AD_A680:
    LDY #$00                    ; A680
B0AD_A682:
    LDA $0A20,Y                 ; A682
    CMP #$00                    ; A685
    BEQ B0AD_A68C               ; A687
    JMP B0AD_A86F               ; A689
B0AD_A68C:
    LDA $0650,X                 ; A68C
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
    LDA $0670,X                 ; A6B9
    CMP $0872                   ; A6BC
    BNE B0AD_A70A               ; A6BF
    LDA $0610,X                 ; A6C1
    CMP $0879                   ; A6C4
    BNE B0AD_A70A               ; A6C7
    LDA $0873                   ; A6C9
    STA $0A80,Y                 ; A6CC
    LDA $0874                   ; A6CF
    STA EVTPROBank,Y            ; A6D2
    LDA $0875                   ; A6D5
    STA $0AC0,Y                 ; A6D8
    LDA $0876                   ; A6DB
    STA $0AE0,Y                 ; A6DE
    LDX $0845                   ; A6E1
    LDA $0610,X                 ; A6E4
    STA $0A40,Y                 ; A6E7
    LDA $0630,X                 ; A6EA
    STA $0A60,Y                 ; A6ED
    LDA #$FF                    ; A6F0
    STA $0A20,Y                 ; A6F2
    LDA $0877                   ; A6F5
    STA $0B00,Y                 ; A6F8
    LDA $0878                   ; A6FB
    STA $0B20,Y                 ; A6FE
    LDA $0670,X                 ; A701
    STA $0872                   ; A704
    JMP FireEnemyShotsNextSlot  ; A707
B0AD_A70A:
    LDX $0845                   ; A70A
    LDA $0610,X                 ; A70D
    CMP $0600                   ; A710
    BCS B0AD_A727               ; A713
    LDA $0600                   ; A715
    SEC                         ; A718
    SBC $0610,X                 ; A719
    STA $0A40,Y                 ; A71C
    LDA #$00                    ; A71F
    STA $0B00,Y                 ; A721
    JMP B0AD_A736               ; A724
B0AD_A727:
    LDA $0610,X                 ; A727
    SEC                         ; A72A
    SBC $0600                   ; A72B
    STA $0A40,Y                 ; A72E
    LDA #$FF                    ; A731
    STA $0B00,Y                 ; A733
B0AD_A736:
    LDA $0630,X                 ; A736
    CMP $0601                   ; A739
    BCS B0AD_A750               ; A73C
    LDA $0601                   ; A73E
    SEC                         ; A741
    SBC $0630,X                 ; A742
    STA $0A60,Y                 ; A745
    LDA #$00                    ; A748
    STA $0B20,Y                 ; A74A
    JMP B0AD_A75F               ; A74D
B0AD_A750:
    LDA $0630,X                 ; A750
    SEC                         ; A753
    SBC $0601                   ; A754
    STA $0A60,Y                 ; A757
    LDA #$FF                    ; A75A
    STA $0B20,Y                 ; A75C
B0AD_A75F:
    LDA $0A40,Y                 ; A75F
    CMP $0A60,Y                 ; A762
    BCC B0AD_A78A               ; A765
    LDA $0A40,Y                 ; A767
    STA $085C                   ; A76A
    LDA #$00                    ; A76D
    STA $085B                   ; A76F
B0AD_A772:
    LDA $085C                   ; A772
    CMP #$04                    ; A775
    BCC B0AD_A7AD               ; A777
    LSR $085C                   ; A779
    ROR $085B                   ; A77C
    INC $0861                   ; A77F
    LDA $0861                   ; A782
    STA $B0                     ; A785
    JMP B0AD_A772               ; A787
B0AD_A78A:
    LDA $0A60,Y                 ; A78A
    STA $085C                   ; A78D
    LDA #$00                    ; A790
    STA $085B                   ; A792
B0AD_A795:
    LDA $085C                   ; A795
    CMP #$04                    ; A798
    BCC B0AD_A7AD               ; A79A
    LSR $085C                   ; A79C
    ROR $085B                   ; A79F
    INC $0861                   ; A7A2
    LDA $0861                   ; A7A5
    STA $B2                     ; A7A8
    JMP B0AD_A795               ; A7AA
B0AD_A7AD:
    LDA $0A40,Y                 ; A7AD
    STA $085C                   ; A7B0
    LDA #$00                    ; A7B3
    STA $085B                   ; A7B5
    LDA $0A60,Y                 ; A7B8
    STA $0862                   ; A7BB
    LDA #$00                    ; A7BE
    STA $0863                   ; A7C0
B0AD_A7C3:
    LSR $085C                   ; A7C3
    ROR $085B                   ; A7C6
    LSR $0862                   ; A7C9
    ROR $0863                   ; A7CC
    DEC $0861                   ; A7CF
    LDA $0861                   ; A7D2
    CMP #$00                    ; A7D5
    BNE B0AD_A7C3               ; A7D7
    LDA $085C                   ; A7D9
    STA $0831                   ; A7DC
    LDA $085B                   ; A7DF
    STA $0830                   ; A7E2
    LDA $0862                   ; A7E5
    STA $0837                   ; A7E8
    LDA $0863                   ; A7EB
    STA $0836                   ; A7EE
    LDA $0830                   ; A7F1
    CMP #$81                    ; A7F4
    BCC B0AD_A7FB               ; A7F6
    INC $0831                   ; A7F8
B0AD_A7FB:
    LDA $0834                   ; A7FB
    CMP #$81                    ; A7FE
    BCC B0AD_A805               ; A800
    INC $0835                   ; A802
B0AD_A805:
    LDA $0831                   ; A805
    CMP #$03                    ; A808
    BCC B0AD_A81F               ; A80A
    LDA $0835                   ; A80C
    CMP #$03                    ; A80F
    BCC B0AD_A81F               ; A811
    LSR $085C                   ; A813
    ROR $085B                   ; A816
    LSR $0862                   ; A819
    ROR $0863                   ; A81C
B0AD_A81F:
    LDA $085C                   ; A81F
    STA $0A80,Y                 ; A822
    STA $0873                   ; A825
    LDA $085B                   ; A828
    STA EVTPROBank,Y            ; A82B
    STA $0874                   ; A82E
    LDA $0862                   ; A831
    STA $0AC0,Y                 ; A834
    STA $0875                   ; A837
    LDA $0863                   ; A83A
    STA $0AE0,Y                 ; A83D
    STA $0876                   ; A840
    LDX $0845                   ; A843
    LDA $0610,X                 ; A846
    STA $0A40,Y                 ; A849
    STA $0879                   ; A84C
    LDA $0630,X                 ; A84F
    STA $0A60,Y                 ; A852
    LDA #$FF                    ; A855
    STA $0A20,Y                 ; A857
    LDA $0670,X                 ; A85A
    STA $0872                   ; A85D
    LDA $0B00,Y                 ; A860
    STA $0877                   ; A863
    LDA $0B20,Y                 ; A866
    STA $0878                   ; A869
    JMP FireEnemyShotsNextSlot  ; A86C
B0AD_A86F:
    INY                         ; A86F
    STY $0602                   ; A870
    LDA $0602                   ; A873
    CMP #$20                    ; A876
    BCC B0AD_A881               ; A878
    LDY #$00                    ; A87A
    LDA #$00                    ; A87C
    STA $0A20,Y                 ; A87E
B0AD_A881:
    JMP B0AD_A682               ; A881
FireEnemyShotsNextSlot:
; FireEnemyShots: enemy $0845 + 1, loop until 32 (target of the per-kind branches)
    INC $0845                   ; A884
    LDA $0845                   ; A887
    CMP #$20                    ; A88A
    BCS B0AD_A891               ; A88C
    JMP FireEnemyShotsSlotLoop  ; A88E
B0AD_A891:
    RTS                         ; A891
B0AD_A892:
    LDX $0845                   ; A892
    LDA $0610,X                 ; A895
    STA $0A40,Y                 ; A898
    LDA $0630,X                 ; A89B
    STA $0A60,Y                 ; A89E
    LDA #$FF                    ; A8A1
    STA $0A20,Y                 ; A8A3
    LDA #$10                    ; A8A6
    STA $0BC0,Y                 ; A8A8
    JMP FireEnemyShotsNextSlot  ; A8AB
FireEnemySpreadShot:
; three shots from enemy $0845 in slots Y, Y+1, Y+2: Y speed 3 each, X speed 0, -1 and +1
    LDX $0845                   ; A8AE
    LDA $0610,X                 ; A8B1
    STA $0A40,Y                 ; A8B4
    LDA $0630,X                 ; A8B7
    STA $0A60,Y                 ; A8BA
    LDA #$FF                    ; A8BD
    STA $0A20,Y                 ; A8BF
    LDA #$00                    ; A8C2
    STA $0BC0,Y                 ; A8C4
    LDA #$00                    ; A8C7
    STA $0B00,Y                 ; A8C9
    STA $0B20,Y                 ; A8CC
    LDA #$00                    ; A8CF
    STA $0A80,Y                 ; A8D1
    STA EVTPROBank,Y            ; A8D4
    STA $0AE0,Y                 ; A8D7
    LDA #$03                    ; A8DA
    STA $0AC0,Y                 ; A8DC
    INY                         ; A8DF
    LDA $0610,X                 ; A8E0
    STA $0A40,Y                 ; A8E3
    LDA $0630,X                 ; A8E6
    STA $0A60,Y                 ; A8E9
    LDA #$FF                    ; A8EC
    STA $0A20,Y                 ; A8EE
    LDA #$00                    ; A8F1
    STA $0BC0,Y                 ; A8F3
    LDA #$FF                    ; A8F6
    STA $0B00,Y                 ; A8F8
    LDA #$00                    ; A8FB
    STA $0B20,Y                 ; A8FD
    LDA #$00                    ; A900
    STA EVTPROBank,Y            ; A902
    STA $0AE0,Y                 ; A905
    LDA #$01                    ; A908
    STA $0A80,Y                 ; A90A
    LDA #$03                    ; A90D
    STA $0AC0,Y                 ; A90F
    INY                         ; A912
    LDA $0610,X                 ; A913
    STA $0A40,Y                 ; A916
    LDA $0630,X                 ; A919
    STA $0A60,Y                 ; A91C
    LDA #$FF                    ; A91F
    STA $0A20,Y                 ; A921
    LDA #$00                    ; A924
    STA $0BC0,Y                 ; A926
    LDA #$00                    ; A929
    STA $0B00,Y                 ; A92B
    STA $0B20,Y                 ; A92E
    LDA #$00                    ; A931
    STA EVTPROBank,Y            ; A933
    STA $0AE0,Y                 ; A936
    LDA #$01                    ; A939
    STA $0A80,Y                 ; A93B
    LDA #$03                    ; A93E
    STA $0AC0,Y                 ; A940
    JMP FireEnemyShotsNextSlot  ; A943
MoveEnemyShots:
; unless $087F = $FF: each shot of $0A20 (kind $10+): $0BC0 = 0 moves by its 8.8 velocity and signs, $20 MoveRingShot, other values 4 px down; freed outside $08-$F7
    LDA $087F                   ; A946
    CMP #$FF                    ; A949
    BNE B0AD_A94E               ; A94B
    RTS                         ; A94D
B0AD_A94E:
    LDA #$00                    ; A94E
    STA $0846                   ; A950
B0AD_A953:
    LDY $0846                   ; A953
    LDA $0A20,Y                 ; A956
    CMP #$10                    ; A959
    BCS B0AD_A960               ; A95B
    JMP MoveEnemyShotsNextSlot  ; A95D
B0AD_A960:
    LDA $0BC0,Y                 ; A960
    CMP #$00                    ; A963
    BEQ B0AD_A971               ; A965
    CMP #$20                    ; A967
    BEQ B0AD_A96E               ; A969
    JMP B0AD_AA45               ; A96B
B0AD_A96E:
    JMP MoveRingShot            ; A96E
B0AD_A971:
    LDA $0A40,Y                 ; A971
    STA $0831                   ; A974
    LDA $0B60,Y                 ; A977
    STA $0830                   ; A97A
    LDA $0A60,Y                 ; A97D
    STA $0833                   ; A980
    LDA $0B80,Y                 ; A983
    STA $0832                   ; A986
    LDA $0A80,Y                 ; A989
    STA $0835                   ; A98C
    LDA EVTPROBank,Y            ; A98F
    STA $0834                   ; A992
    LDA $0AC0,Y                 ; A995
    STA $0837                   ; A998
    LDA $0AE0,Y                 ; A99B
    STA $0836                   ; A99E
    LDA $0B00,Y                 ; A9A1
    CMP #$FF                    ; A9A4
    BEQ B0AD_A9BE               ; A9A6
    LDA $0830                   ; A9A8
    CLC                         ; A9AB
    ADC $0834                   ; A9AC
    STA $085D                   ; A9AF
    LDA $0831                   ; A9B2
    ADC $0835                   ; A9B5
    STA $085E                   ; A9B8
    JMP B0AD_A9D1               ; A9BB
B0AD_A9BE:
    LDA $0830                   ; A9BE
    SEC                         ; A9C1
    SBC $0834                   ; A9C2
    STA $085D                   ; A9C5
    LDA $0831                   ; A9C8
    SBC $0835                   ; A9CB
    STA $085E                   ; A9CE
B0AD_A9D1:
    LDA $085D                   ; A9D1
    STA $0B60,Y                 ; A9D4
    LDA $085E                   ; A9D7
    STA $0A40,Y                 ; A9DA
    LDA $0B20,Y                 ; A9DD
    CMP #$FF                    ; A9E0
    BEQ B0AD_A9FA               ; A9E2
    LDA $0832                   ; A9E4
    CLC                         ; A9E7
    ADC $0836                   ; A9E8
    STA $085F                   ; A9EB
    LDA $0833                   ; A9EE
    ADC $0837                   ; A9F1
    STA $0860                   ; A9F4
    JMP B0AD_AA0D               ; A9F7
B0AD_A9FA:
    LDA $0832                   ; A9FA
    SEC                         ; A9FD
    SBC $0836                   ; A9FE
    STA $085F                   ; AA01
    LDA $0833                   ; AA04
    SBC $0837                   ; AA07
    STA $0860                   ; AA0A
B0AD_AA0D:
    LDA $085F                   ; AA0D
    STA $0B80,Y                 ; AA10
    LDA $0860                   ; AA13
    STA $0A60,Y                 ; AA16
    LDA $0A60,Y                 ; AA19
    CMP #$F8                    ; AA1C
    BCS B0AD_AA32               ; AA1E
    CMP #$08                    ; AA20
    BCC B0AD_AA32               ; AA22
    LDA $0A40,Y                 ; AA24
    CMP #$F8                    ; AA27
    BCS B0AD_AA32               ; AA29
    CMP #$08                    ; AA2B
    BCC B0AD_AA32               ; AA2D
    JMP MoveEnemyShotsNextSlot  ; AA2F
B0AD_AA32:
    LDA #$00                    ; AA32
    STA $0A20,Y                 ; AA34
MoveEnemyShotsNextSlot:
; MoveEnemyShots: shot $0846 + 1, loop until 32 (MoveRingShot jumps back here)
    INC $0846                   ; AA37
    LDA $0846                   ; AA3A
    CMP #$20                    ; AA3D
    BCS B0AD_AA44               ; AA3F
    JMP B0AD_A953               ; AA41
B0AD_AA44:
    RTS                         ; AA44
B0AD_AA45:
    LDA $0A60,Y                 ; AA45
    CLC                         ; AA48
    ADC #$04                    ; AA49
    STA $0A60,Y                 ; AA4B
    LDA $0A60,Y                 ; AA4E
    CMP #$F8                    ; AA51
    BCC B0AD_AA5D               ; AA53
    LDA #$00                    ; AA55
    STA $0A20,Y                 ; AA57
    STA $0BC0,Y                 ; AA5A
B0AD_AA5D:
    JMP MoveEnemyShotsNextSlot  ; AA5D
CheckEnemyShotsHitPlayer:
; each enemy shot within 8 px of the player: shot removed, $0866 = 6, sound $10, energy tens $0868 - 1, or at 0 energy explosion ($0840 = $20, sound $15)
    LDA #$00                    ; AA60
    STA $0846                   ; AA62
B0AD_AA65:
    LDY $0846                   ; AA65
    LDA $0A20,Y                 ; AA68
    CMP #$10                    ; AA6B
    BCS B0AD_AA72               ; AA6D
    JMP B0AD_AB03               ; AA6F
B0AD_AA72:
    LDA $0A40,Y                 ; AA72
    CMP $0600                   ; AA75
    BCC B0AD_AA87               ; AA78
    LDA $0A40,Y                 ; AA7A
    SEC                         ; AA7D
    SBC $0600                   ; AA7E
    STA $0602                   ; AA81
    JMP B0AD_AA91               ; AA84
B0AD_AA87:
    LDA $0600                   ; AA87
    SEC                         ; AA8A
    SBC $0A40,Y                 ; AA8B
    STA $0602                   ; AA8E
B0AD_AA91:
    LDA $0602                   ; AA91
    CMP #$09                    ; AA94
    BCC B0AD_AA9B               ; AA96
    JMP B0AD_AB03               ; AA98
B0AD_AA9B:
    LDA $0A60,Y                 ; AA9B
    CMP $0601                   ; AA9E
    BCC B0AD_AAB0               ; AAA1
    LDA $0A60,Y                 ; AAA3
    SEC                         ; AAA6
    SBC $0601                   ; AAA7
    STA $0602                   ; AAAA
    JMP B0AD_AABA               ; AAAD
B0AD_AAB0:
    LDA $0601                   ; AAB0
    SEC                         ; AAB3
    SBC $0A60,Y                 ; AAB4
    STA $0602                   ; AAB7
B0AD_AABA:
    LDA $0602                   ; AABA
    CMP #$09                    ; AABD
    BCC B0AD_AAC4               ; AABF
    JMP B0AD_AB03               ; AAC1
B0AD_AAC4:
    LDA #$06                    ; AAC4
    STA $0866                   ; AAC6
    LDA #$00                    ; AAC9
    STA $060E                   ; AACB
    STA $0A20,Y                 ; AACE
    LDA #$10                    ; AAD1
    STA $05CD                   ; AAD3
    LDA $0868                   ; AAD6
    CMP #$01                    ; AAD9
    BCC B0AD_AAE3               ; AADB
    DEC $0868                   ; AADD
    JMP B0AD_AB01               ; AAE0
B0AD_AAE3:
    LDA $0867                   ; AAE3
    CMP #$01                    ; AAE6
    BCC B0AD_AB02               ; AAE8
    LDA #$00                    ; AAEA
    STA $0867                   ; AAEC
    STA $0868                   ; AAEF
    LDA #$20                    ; AAF2
    STA EVTXPosiL               ; AAF4
    LDA #$15                    ; AAF7
    STA $05CD                   ; AAF9
    LDA #$00                    ; AAFC
    STA $060E                   ; AAFE
B0AD_AB01:
    RTS                         ; AB01
B0AD_AB02:
    RTS                         ; AB02
B0AD_AB03:
    INC $0846                   ; AB03
    LDA $0846                   ; AB06
    CMP #$20                    ; AB09
    BCS B0AD_AB10               ; AB0B
    JMP B0AD_AA65               ; AB0D
B0AD_AB10:
    RTS                         ; AB10
SpawnLargeEnemy:
; large enemy at ($80,0), HP $086D = $C0, sprite $089E by stage ($DF46-$DF49), $087F = $0895 = $FF
    .byte $A9,$80
    STA $086B                   ; AB13
    LDA #$00                    ; AB16
    STA $086C                   ; AB18
    LDA #$C0                    ; AB1B
    STA $086D                   ; AB1D
    LDA $0D01                   ; AB20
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
    STA $089E                   ; AB36
    JMP B0AD_AB54               ; AB39
B0AD_AB3C:
    LDA LDF47                   ; AB3C
    STA $089E                   ; AB3F
    JMP B0AD_AB54               ; AB42
B0AD_AB45:
    LDA LDF48                   ; AB45
    STA $089E                   ; AB48
    JMP B0AD_AB54               ; AB4B
B0AD_AB4E:
    LDA LDF49                   ; AB4E
    STA $089E                   ; AB51
B0AD_AB54:
    LDA #$00                    ; AB54
    STA $086E                   ; AB56
    LDA #$FF                    ; AB59
    STA $087F                   ; AB5B
    STA $0895                   ; AB5E
    RTS                         ; AB61
MoveLargeEnemySway50ToB0:
; stage 0: comes down to Y $40, then aimed fire every $30 frames and X swings between $50 and $B0; CheckLargeEnemyCollisions
    LDA $086C                   ; AB62
    CMP #$40                    ; AB65
    BCS B0AD_AB6F               ; AB67
    INC $086C                   ; AB69
    JMP B0AD_ABB8               ; AB6C
B0AD_AB6F:
    LDA $0882                   ; AB6F
    CMP #$FF                    ; AB72
    BNE B0AD_AB80               ; AB74
    LDA $086B                   ; AB76
    CMP #$80                    ; AB79
    BNE B0AD_AB80               ; AB7B
    JMP B0AD_ABB8               ; AB7D
B0AD_AB80:
    INC $08A1                   ; AB80
    LDA $08A1                   ; AB83
    CMP #$30                    ; AB86
    BCC B0AD_AB8D               ; AB88
    JSR LargeEnemyFireAimed     ; AB8A
B0AD_AB8D:
    LDA $086E                   ; AB8D
    CMP #$00                    ; AB90
    BEQ B0AD_AB97               ; AB92
    JMP B0AD_ABA9               ; AB94
B0AD_AB97:
    DEC $086B                   ; AB97
    LDA $086B                   ; AB9A
    CMP #$50                    ; AB9D
    BCS B0AD_ABA6               ; AB9F
    LDA #$10                    ; ABA1
    STA $086E                   ; ABA3
B0AD_ABA6:
    JMP B0AD_ABB8               ; ABA6
B0AD_ABA9:
    INC $086B                   ; ABA9
    LDA $086B                   ; ABAC
    CMP #$B1                    ; ABAF
    BCC B0AD_ABB8               ; ABB1
    LDA #$00                    ; ABB3
    STA $086E                   ; ABB5
B0AD_ABB8:
    JSR CheckLargeEnemyCollisions; ABB8
    RTS                         ; ABBB
CheckLargeEnemyCollisions:
; box $060A-$060D = ($086B, $086C) +-$18/+-$20: player inside starts its explosion ($0840 = $20); each shot $0900 inside is removed and takes 1 from HP $086D (at 0: sounds $10/$12, $0892 = $A0, lists $0A20/$0D20 cleared)
    LDA $086B                   ; ABBC
    CLC                         ; ABBF
    ADC #$18                    ; ABC0
    STA $060B                   ; ABC2
    LDA $086B                   ; ABC5
    SEC                         ; ABC8
    SBC #$18                    ; ABC9
    STA $060A                   ; ABCB
    LDA $086C                   ; ABCE
    CLC                         ; ABD1
    ADC #$20                    ; ABD2
    STA $060D                   ; ABD4
    LDA $086C                   ; ABD7
    SEC                         ; ABDA
    SBC #$20                    ; ABDB
    STA $060C                   ; ABDD
    LDA $0600                   ; ABE0
    CMP $060B                   ; ABE3
    BCS B0AD_ABFF               ; ABE6
    CMP $060A                   ; ABE8
    BCC B0AD_ABFF               ; ABEB
    LDA $0601                   ; ABED
    CMP $060D                   ; ABF0
    BCS B0AD_ABFF               ; ABF3
    CMP $060C                   ; ABF5
    BCC B0AD_ABFF               ; ABF8
    LDA #$20                    ; ABFA
    STA EVTXPosiL               ; ABFC
B0AD_ABFF:
    LDA #$00                    ; ABFF
    STA $0602                   ; AC01
B0AD_AC04:
    LDY $0602                   ; AC04
    LDA $0900,Y                 ; AC07
    CMP #$00                    ; AC0A
    BEQ B0AD_AC7A               ; AC0C
    LDA $0910,Y                 ; AC0E
    CMP $060B                   ; AC11
    BCS B0AD_AC7A               ; AC14
    CMP $060A                   ; AC16
    BCC B0AD_AC7A               ; AC19
    LDA $0920,Y                 ; AC1B
    CMP $060D                   ; AC1E
    BCS B0AD_AC7A               ; AC21
    CMP $060C                   ; AC23
    BCC B0AD_AC7A               ; AC26
    LDA $0910,Y                 ; AC28
    STA EVTParent               ; AC2B
    LDA #$4D                    ; AC2E
    STA EVTSpeed                ; AC30
    LDA #$07                    ; AC33
    STA EVTAngle                ; AC35
    LDA #$00                    ; AC38
    STA $0900,Y                 ; AC3A
    LDA #$13                    ; AC3D
    STA $05CD                   ; AC3F
    DEC $086D                   ; AC42
    LDA $086D                   ; AC45
    CMP #$01                    ; AC48
    BCS B0AD_AC7A               ; AC4A
    LDA #$00                    ; AC4C
    STA $086D                   ; AC4E
    LDA #$10                    ; AC51
    STA $05CD                   ; AC53
    LDA #$12                    ; AC56
    STA $05CD                   ; AC58
    LDA #$A0                    ; AC5B
    STA $0892                   ; AC5D
    LDA #$00                    ; AC60
    STA $0602                   ; AC62
    LDY $0602                   ; AC65
B0AD_AC68:
    LDA #$00                    ; AC68
    STA $0A20,Y                 ; AC6A
    STA $0D20,Y                 ; AC6D
    INC $0602                   ; AC70
    LDA $0602                   ; AC73
    CMP #$20                    ; AC76
    BCC B0AD_AC68               ; AC78
B0AD_AC7A:
    INC $0602                   ; AC7A
    LDA $0602                   ; AC7D
    CMP #$0F                    ; AC80
    BCC B0AD_AC04               ; AC82
    RTS                         ; AC84
LargeEnemyAttackStage0:
; at $0881 = $10: $0882 = $FF and at X $80 UpdateShotStream; at X $60/$A0 ($087A 0/$FF) every 6 counts 15 shots (slots 0-14) at (X, $4A)
    LDA $0881                   ; AC85
    CMP #$10                    ; AC88
    BNE B0AD_AC9E               ; AC8A
    LDA #$FF                    ; AC8C
    STA $0882                   ; AC8E
    LDA $086B                   ; AC91
    CMP #$80                    ; AC94
    BNE B0AD_AC9E               ; AC96
    JSR UpdateShotStream        ; AC98
    JMP B0AD_ACFE               ; AC9B
B0AD_AC9E:
    LDA $086B                   ; AC9E
    CMP #$60                    ; ACA1
    BNE B0AD_ACA8               ; ACA3
    JMP B0AD_ACB9               ; ACA5
B0AD_ACA8:
    CMP #$A0                    ; ACA8
    BNE B0AD_ACFE               ; ACAA
    LDA #$FF                    ; ACAC
    STA $087A                   ; ACAE
    LDA #$00                    ; ACB1
    STA $0602                   ; ACB3
    JMP B0AD_ACC1               ; ACB6
B0AD_ACB9:
    LDA #$00                    ; ACB9
    STA $087A                   ; ACBB
    STA $0602                   ; ACBE
B0AD_ACC1:
    INC $0880                   ; ACC1
    INC $0881                   ; ACC4
    LDA $0880                   ; ACC7
    CMP #$06                    ; ACCA
    BCS B0AD_ACD1               ; ACCC
    JMP B0AD_ACFE               ; ACCE
B0AD_ACD1:
    LDX $0602                   ; ACD1
    LDA $086B                   ; ACD4
    STA $0A40,X                 ; ACD7
    LDA #$4A                    ; ACDA
    STA $0A60,X                 ; ACDC
    LDA #$00                    ; ACDF
    STA $0A80,X                 ; ACE1
    STA $0AC0,X                 ; ACE4
    LDA #$FF                    ; ACE7
    STA $0A20,X                 ; ACE9
    INC $0602                   ; ACEC
    LDA $0602                   ; ACEF
    CMP #$0F                    ; ACF2
    BCC B0AD_ACD1               ; ACF4
    LDA #$00                    ; ACF6
    STA $0880                   ; ACF8
    STA $08A1                   ; ACFB
B0AD_ACFE:
    RTS                         ; ACFE
MoveFanShots:
; slots 0-14 of kind $FF: 8.8 velocity from the per-slot tables ($DE1F/$DE2F, or $DDDF/$DDEF when $087A is set) times 8 with sign tables; freed outside $08-$F7
    LDA #$00                    ; ACFF
    STA $0602                   ; AD01
B0AD_AD04:
    LDX $0602                   ; AD04
    LDA $0A20,X                 ; AD07
    CMP #$FF                    ; AD0A
    BEQ B0AD_AD11               ; AD0C
    JMP B0AD_AE23               ; AD0E
B0AD_AD11:
    LDA $087A                   ; AD11
    CMP #$00                    ; AD14
    BNE B0AD_AD27               ; AD16
    LDA LDE1F,X                 ; AD18
    STA $087B                   ; AD1B
    LDA LDE2F,X                 ; AD1E
    STA $087D                   ; AD21
    JMP B0AD_AD33               ; AD24
B0AD_AD27:
    LDA LDDDF,X                 ; AD27
    STA $087B                   ; AD2A
    LDA LDDEF,X                 ; AD2D
    STA $087D                   ; AD30
B0AD_AD33:
    LDA #$00                    ; AD33
    STA $087C                   ; AD35
    STA $087E                   ; AD38
    CLC                         ; AD3B
    ROL $087B                   ; AD3C
    ROL $087C                   ; AD3F
    CLC                         ; AD42
    ROL $087B                   ; AD43
    ROL $087C                   ; AD46
    CLC                         ; AD49
    ROL $087B                   ; AD4A
    ROL $087C                   ; AD4D
    CLC                         ; AD50
    ROL $087D                   ; AD51
    ROL $087E                   ; AD54
    CLC                         ; AD57
    ROL $087D                   ; AD58
    ROL $087E                   ; AD5B
    CLC                         ; AD5E
    ROL $087D                   ; AD5F
    ROL $087E                   ; AD62
    LDA $087A                   ; AD65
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
    LDA $0A80,X                 ; AD7D
    CLC                         ; AD80
    ADC $087B                   ; AD81
    STA $0A80,X                 ; AD84
    BCC B0AD_AD8C               ; AD87
    INC $0A40,X                 ; AD89
B0AD_AD8C:
    LDA $0A40,X                 ; AD8C
    CLC                         ; AD8F
    ADC $087C                   ; AD90
    STA $0A40,X                 ; AD93
    JMP B0AD_ADB9               ; AD96
B0AD_AD99:
    LDA $0A80,X                 ; AD99
    SEC                         ; AD9C
    SBC $087B                   ; AD9D
    STA $0A80,X                 ; ADA0
    BCS B0AD_ADA8               ; ADA3
    DEC $0A40,X                 ; ADA5
B0AD_ADA8:
    LDA $0A40,X                 ; ADA8
    SEC                         ; ADAB
    SBC $087C                   ; ADAC
    STA $0A40,X                 ; ADAF
    LDA $087A                   ; ADB2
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
    LDA $0AC0,X                 ; ADCA
    CLC                         ; ADCD
    ADC $087D                   ; ADCE
    STA $0AC0,X                 ; ADD1
    BCC B0AD_ADD9               ; ADD4
    INC $0A60,X                 ; ADD6
B0AD_ADD9:
    LDA $0A60,X                 ; ADD9
    CLC                         ; ADDC
    ADC $087E                   ; ADDD
    STA $0A60,X                 ; ADE0
    JMP B0AD_ADFF               ; ADE3
B0AD_ADE6:
    LDA $0AC0,X                 ; ADE6
    SEC                         ; ADE9
    SBC $087D                   ; ADEA
    STA $0AC0,X                 ; ADED
    BCS B0AD_ADF5               ; ADF0
    DEC $0A60,X                 ; ADF2
B0AD_ADF5:
    LDA $0A60,X                 ; ADF5
    SEC                         ; ADF8
    SBC $087E                   ; ADF9
    STA $0A60,X                 ; ADFC
B0AD_ADFF:
    LDA $0A40,X                 ; ADFF
    CMP #$08                    ; AE02
    BCC B0AD_AE1E               ; AE04
    LDA $0A40,X                 ; AE06
    CMP #$F8                    ; AE09
    BCS B0AD_AE1E               ; AE0B
    LDA $0A60,X                 ; AE0D
    CMP #$08                    ; AE10
    BCC B0AD_AE1E               ; AE12
    LDA $0A60,X                 ; AE14
    CMP #$F8                    ; AE17
    BCS B0AD_AE1E               ; AE19
    JMP B0AD_AE23               ; AE1B
B0AD_AE1E:
    LDA #$00                    ; AE1E
    STA $0A20,X                 ; AE20
B0AD_AE23:
    INC $0602                   ; AE23
    LDA $0602                   ; AE26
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
    STA $B3                     ; AE48
    JSR SetSpriteChrBanks       ; AE4A
    LDA #$49                    ; AE4D
    STA $04                     ; AE4F
    LDA #$8E                    ; AE51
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
    STA $0D00                   ; AE80
    STA $0D01                   ; AE83
    STA $0D02                   ; AE86
    STA $0D03                   ; AE89
    STA $0D04                   ; AE8C
    STA $0D05                   ; AE8F
    STA $0D06                   ; AE92
    STA $0D07                   ; AE95
    STA $0D08                   ; AE98
    JSR BlackOutAndEndFrame     ; AE9B
    JMP RunGame                 ; AE9E
UpdateShotStream:
; counter $0883 up to $80 (then reset with $0881/$0882): below $48 only $0884 = $10; from $48 to $6F a falling shot ($0C00 = $FF) at X $81, Y $43 in the first free slot, then MoveFallingShots; from $70 only MoveFallingShots
    LDA #$00                    ; AEA1
    STA $08A1                   ; AEA3
    INC $0883                   ; AEA6
    LDA $0883                   ; AEA9
    CMP #$80                    ; AEAC
    BCC B0AD_AEC3               ; AEAE
    LDA #$00                    ; AEB0
    STA $0882                   ; AEB2
    STA $0883                   ; AEB5
    LDA #$00                    ; AEB8
    STA $0881                   ; AEBA
    JSR MoveFallingShots        ; AEBD
    JMP B0AD_AF0A               ; AEC0
B0AD_AEC3:
    LDA $0883                   ; AEC3
    CMP #$48                    ; AEC6
    BCS B0AD_AED2               ; AEC8
    LDA #$10                    ; AECA
    STA $0884                   ; AECC
    JMP B0AD_AF0A               ; AECF
B0AD_AED2:
    LDA #$00                    ; AED2
    STA $0602                   ; AED4
B0AD_AED7:
    LDX $0602                   ; AED7
    LDA $0C00,X                 ; AEDA
    CMP #$00                    ; AEDD
    BNE B0AD_AF00               ; AEDF
    LDA $0883                   ; AEE1
    CMP #$70                    ; AEE4
    BCC B0AD_AEEE               ; AEE6
    JSR MoveFallingShots        ; AEE8
    JMP B0AD_AF0A               ; AEEB
B0AD_AEEE:
    LDA #$43                    ; AEEE
    STA $0C40,X                 ; AEF0
    LDA #$81                    ; AEF3
    STA $0C20,X                 ; AEF5
    LDA #$FF                    ; AEF8
    STA $0C00,X                 ; AEFA
    JSR MoveFallingShots        ; AEFD
B0AD_AF00:
    INC $0602                   ; AF00
    LDA $0602                   ; AF03
    CMP #$20                    ; AF06
    BCC B0AD_AED7               ; AF08
B0AD_AF0A:
    RTS                         ; AF0A
MoveFallingShots:
; the 32 slots $0C00: Y $0C40 + $10, freed at $F0 or more; a shot within 6 pixels of the player ($0600/$0601) starts the player explosion ($0840 = $20)
    LDA #$00                    ; AF0B
    STA $0602                   ; AF0D
B0AD_AF10:
    LDX $0602                   ; AF10
    LDA $0C00,X                 ; AF13
    CMP #$00                    ; AF16
    BEQ B0AD_AF2F               ; AF18
    LDA $0C40,X                 ; AF1A
    CLC                         ; AF1D
    ADC #$10                    ; AF1E
    STA $0C40,X                 ; AF20
    LDA $0C40,X                 ; AF23
    CMP #$F0                    ; AF26
    BCC B0AD_AF2F               ; AF28
    LDA #$00                    ; AF2A
    STA $0C00,X                 ; AF2C
B0AD_AF2F:
    INC $0602                   ; AF2F
    LDA $0602                   ; AF32
    CMP #$20                    ; AF35
    BCC B0AD_AF10               ; AF37
    LDA #$00                    ; AF39
    STA $0602                   ; AF3B
B0AD_AF3E:
    LDX $0602                   ; AF3E
    LDA $0C00,X                 ; AF41
    CMP #$00                    ; AF44
    BNE B0AD_AF4B               ; AF46
    JMP B0AD_AF8E               ; AF48
B0AD_AF4B:
    LDA $0600                   ; AF4B
    SEC                         ; AF4E
    SBC #$06                    ; AF4F
    STA EVTYPosiL               ; AF51
    LDA $0600                   ; AF54
    CLC                         ; AF57
    ADC #$06                    ; AF58
    STA $0841                   ; AF5A
    LDA $0601                   ; AF5D
    SEC                         ; AF60
    SBC #$06                    ; AF61
    STA $0842                   ; AF63
    LDA $0601                   ; AF66
    CLC                         ; AF69
    ADC #$06                    ; AF6A
    STA $0843                   ; AF6C
    LDA $0C20,X                 ; AF6F
    CMP EVTYPosiL               ; AF72
    BCC B0AD_AF8E               ; AF75
    CMP $0841                   ; AF77
    BCS B0AD_AF8E               ; AF7A
    LDA $0C40,X                 ; AF7C
    CMP $0842                   ; AF7F
    BCC B0AD_AF8E               ; AF82
    CMP $0843                   ; AF84
    BCS B0AD_AF8E               ; AF87
    LDA #$20                    ; AF89
    STA EVTXPosiL               ; AF8B
B0AD_AF8E:
    INC $0602                   ; AF8E
    LDA $0602                   ; AF91
    CMP #$20                    ; AF94
    BCC B0AD_AF3E               ; AF96
    RTS                         ; AF98
FinishStage:
; after the large enemy's end ($0892): stage $0D01 + 1, score digit $0D05 + 1, $0D20 list cleared; below stage 4 StartStage, else sprite $DF77 at ($80,$68) until A and a full reset (RunGame)
; data region $15AF99-$15B4B4 (code): bank 0AD map-top code: JMP $AF99 at $C461 (stage clear: INC $0D01, after stage 4 (CMP #$04) the all-clear wait and JMP $C0AD, else JMP $C0D4 StartStage) and the per-stage JSR $B04D/$B0F0/$B20A/$B264/$B2F0/$B40E/$B46A in GameFrameLoop ($C1E2-$C252) and $C40B-$C41B; recursive descent from these entries covers $AEA1-$B4E4 with no undefined opcode, leaving the bank only to $C0AD/$C0D4 and kernel $E496-$E523
    .byte $20,$1D,$E5,$20,$23,$E5,$EE,$01,$0D,$AD,$05,$0D,$C9,$09,$B0,$06
    .byte $EE,$05,$0D,$4C,$B7,$AF,$EE,$06,$0D,$A9,$00,$8D,$05,$0D,$A9,$00
    .byte $8D,$02,$06,$AC,$02,$06,$A9,$00,$99,$20,$0D,$EE,$02,$06,$AD,$02
    .byte $06,$C9,$10,$90,$EE,$AD,$01,$0D,$C9,$04,$90,$3D,$A9,$00,$8D,$02
    .byte $06,$AC,$02,$06,$A9,$00,$99,$00,$0D,$EE,$02,$06,$AD,$02,$06,$C9
    .byte $20,$90,$EE,$A9,$00,$8D,$01,$0D,$A9,$00,$8D,$00,$0D,$AD,$77,$DF
    .byte $A2,$80,$A0,$68,$20,$96,$E4,$20,$23,$E5,$20,$20,$E5,$A5,$34,$29
    .byte $80,$D0,$1E,$20,$23,$E5,$4C,$03,$B0,$AC,$02,$06,$A9,$00,$99,$20
    .byte $0D,$EE,$02,$06,$AD,$02,$06,$C9,$10,$90,$EE,$20,$F6,$E4,$4C,$D4
    .byte $C0,$A9,$00,$8D,$00,$0D,$8D,$01,$0D,$8D,$02,$0D,$8D,$03,$0D,$8D
    .byte $04,$0D,$8D,$05,$0D,$8D,$06,$0D,$8D,$07,$0D,$8D,$08,$0D,$20,$F6
    .byte $E4,$4C,$AD,$C0
LargeEnemyAttackStage2:
; at $0881 = 8 UpdateShotStream at X $80; at X $90 every 4 counts 7 shots at X -$18/+$18, Y $4A into free slots of $0A20
    .byte $AD,$81,$08,$C9,$08,$D0,$12,$A9,$FF,$8D,$82,$08,$AD,$6B,$08,$C9
    .byte $80,$D0,$06,$20,$A1,$AE,$4C,$EF,$B0,$AD,$6B,$08,$C9,$90,$F0,$03
    .byte $4C,$EF,$B0,$A9,$00,$8D,$7A,$08,$8D,$02,$06,$EE,$80,$08,$EE,$81
    .byte $08,$A9,$00,$8D,$8D,$08,$AD,$80,$08,$C9,$04,$B0,$03,$4C,$EF,$B0
    .byte $A9,$00,$8D,$8E,$08,$8D,$02,$06,$AC,$8E,$08,$B9,$20,$0A,$C9,$00
    .byte $F0,$0D,$EE,$8E,$08,$AD,$8E,$08,$C9,$20,$B0,$E4,$4C,$95,$B0,$AE
    .byte $02,$06,$AD,$02,$06,$C9,$04,$B0,$0C,$AD,$6B,$08,$38,$E9,$18,$99
    .byte $40,$0A,$4C,$CB,$B0,$AD,$6B,$08,$18,$69,$18,$99,$40,$0A,$A9,$4A
    .byte $99,$60,$0A,$A9,$00,$99,$80,$0A,$99,$C0,$0A,$A9,$FF,$99,$20,$0A
    .byte $EE,$02,$06,$AD,$02,$06,$C9,$07,$90,$AE,$A9,$00,$8D,$80,$08,$EE
    .byte $8D,$08,$60
MoveBurstShotsA:
; kind $FF shots: every $30 frames (while $088D < 3) another burst ($B08D); 8.8 velocity from tables $DE5F/$DE74 times 16, X sign $DE89; freed outside $08-$F7
    .byte $A9,$00,$8D,$02,$06,$AE,$02,$06,$BD,$20,$0A,$C9,$FF,$F0,$03,$4C
    .byte $FC,$B1,$AD,$8D,$08,$C9,$03,$B0,$12,$EE,$8C,$08,$AD,$8C,$08,$C9
    .byte $30,$90,$08,$A9,$00,$8D,$8C,$08,$20,$8D,$B0,$AD,$7A,$08,$C9,$00
    .byte $D0,$0F,$BD,$5F,$DE,$8D,$7B,$08,$BD,$74,$DE,$8D,$7D,$08,$4C,$3D
    .byte $B1,$BD,$5F,$DE,$8D,$7B,$08,$BD,$74,$DE,$8D,$7D,$08,$A9,$00,$8D
    .byte $7C,$08,$8D,$7E,$08,$18,$2E,$7B,$08,$2E,$7C,$08,$18,$2E,$7B,$08
    .byte $2E,$7C,$08,$18,$2E,$7B,$08,$2E,$7C,$08,$18,$2E,$7B,$08,$2E,$7C
    .byte $08,$18,$2E,$7D,$08,$2E,$7E,$08,$18,$2E,$7D,$08,$2E,$7E,$08,$18
    .byte $2E,$7D,$08,$2E,$7E,$08,$18,$2E,$7D,$08,$2E,$7E,$08,$BD,$89,$DE
    .byte $C9,$FF,$F0,$1F,$4C,$87,$B1,$BD,$80,$0A,$18,$6D,$7B,$08,$9D,$80
    .byte $0A,$90,$03,$FE,$40,$0A,$BD,$40,$0A,$18,$6D,$7C,$08,$9D,$40,$0A
    .byte $4C,$BC,$B1,$BD,$80,$0A,$38,$ED,$7B,$08,$9D,$80,$0A,$B0,$03,$DE
    .byte $40,$0A,$BD,$40,$0A,$38,$ED,$7C,$08,$9D,$40,$0A,$BD,$C0,$0A,$18
    .byte $6D,$7D,$08,$9D,$C0,$0A,$90,$03,$FE,$60,$0A,$BD,$60,$0A,$18,$6D
    .byte $7E,$08,$9D,$60,$0A,$4C,$D8,$B1,$BD,$40,$0A,$C9,$08,$90,$18,$BD
    .byte $40,$0A,$C9,$F8,$B0,$11,$BD,$60,$0A,$C9,$08,$90,$0A,$BD,$60,$0A
    .byte $C9,$F8,$B0,$03,$4C,$FC,$B1,$A9,$00,$9D,$20,$0A,$EE,$02,$06,$AD
    .byte $02,$06,$C9,$20,$B0,$03,$4C,$F5,$B0,$60
MoveLargeEnemySway68To98:
; stages 1 and 2: comes down to Y $40, then aimed fire every $20 frames and X swings between $68 and $98; CheckLargeEnemyCollisions
    .byte $AD,$6C,$08,$C9,$40,$B0,$06,$EE,$6C,$08,$4C,$60,$B2,$AD,$82,$08
    .byte $C9,$FF,$D0,$0A,$AD,$6B,$08,$C9,$80,$D0,$03,$4C,$60,$B2,$EE,$A1
    .byte $08,$AD,$A1,$08,$C9,$20,$90,$03,$20,$67,$B6,$AD,$6E,$08,$C9,$00
    .byte $F0,$03,$4C,$51,$B2,$CE,$6B,$08,$AD,$6B,$08,$C9,$68,$B0,$05,$A9
    .byte $10,$8D,$6E,$08,$4C,$60,$B2,$EE,$6B,$08,$AD,$6B,$08,$C9,$98,$90
    .byte $05,$A9,$00,$8D,$6E,$08,$20,$BC,$AB,$60
LargeEnemyAttackStage1:
; at $0881 = $0A UpdateShotStream at X $80; at X $81 every 6 counts 2 shots at ($80,$4A) ($B2AC)
    .byte $AD,$81,$08,$C9,$0A,$D0,$12,$A9,$FF,$8D,$82,$08,$AD,$6B,$08,$C9
    .byte $80,$D0,$06,$20,$A1,$AE,$4C,$EF,$B2,$AD,$6B,$08,$C9,$81,$F0,$03
    .byte $4C,$EF,$B2,$A9,$00,$8D,$7A,$08,$8D,$02,$06,$EE,$80,$08,$EE,$81
    .byte $08,$AD,$80,$08,$C9,$06,$B0,$03,$4C,$EF,$B2,$A9,$00,$8D,$8D,$08
    .byte $A9,$00,$8D,$8E,$08,$8D,$02,$06,$AC,$8E,$08,$B9,$20,$0A,$C9,$00
    .byte $F0,$0D,$EE,$8E,$08,$AD,$8E,$08,$C9,$20,$B0,$E4,$4C,$AC,$B2,$AE
    .byte $02,$06,$A9,$80,$99,$40,$0A,$A9,$4A,$99,$60,$0A,$A9,$00,$99,$80
    .byte $0A,$99,$C0,$0A,$A9,$FF,$99,$20,$0A,$EE,$02,$06,$AD,$02,$06,$C9
    .byte $02,$90,$C5,$A9,$00,$8D,$80,$08,$EE,$8D,$08,$60
MoveBurstShotsB:
; kind $FF shots: every 4 frames (while $088D < $0C) 2 more ($B2AC); 8.8 velocity from tables $DE9E/$DEB6 times 8, signs $DECE/$DEE6; freed outside $08-$F7
    .byte $A9,$00,$8D,$02,$06,$AD,$8D,$08,$C9,$0C,$B0,$12,$EE,$8C,$08,$AD
    .byte $8C,$08,$C9,$04,$90,$08,$A9,$00,$8D,$8C,$08,$20,$AC,$B2,$A9,$00
    .byte $8D,$02,$06,$AE,$02,$06,$BD,$20,$0A,$C9,$FF,$F0,$03,$4C,$00,$B4
    .byte $BD,$9E,$DE,$8D,$7B,$08,$BD,$B6,$DE,$8D,$7D,$08,$4C,$2F,$B3,$A9
    .byte $00,$8D,$7C,$08,$8D,$7E,$08,$18,$2E,$7B,$08,$2E,$7C,$08,$18,$2E
    .byte $7B,$08,$2E,$7C,$08,$18,$2E,$7B,$08,$2E,$7C,$08,$18,$2E,$7D,$08
    .byte $2E,$7E,$08,$18,$2E,$7D,$08,$2E,$7E,$08,$18,$2E,$7D,$08,$2E,$7E
    .byte $08,$BD,$CE,$DE,$C9,$FF,$F0,$1F,$4C,$6B,$B3,$BD,$80,$0A,$18,$6D
    .byte $7B,$08,$9D,$80,$0A,$90,$03,$FE,$40,$0A,$BD,$40,$0A,$18,$6D,$7C
    .byte $08,$9D,$40,$0A,$4C,$A0,$B3,$BD,$80,$0A,$38,$ED,$7B,$08,$9D,$80
    .byte $0A,$B0,$03,$DE,$40,$0A,$BD,$40,$0A,$38,$ED,$7C,$08,$9D,$40,$0A
    .byte $BD,$E6,$DE,$C9,$FF,$F0,$1C,$BD,$C0,$0A,$18,$6D,$7D,$08,$9D,$C0
    .byte $0A,$90,$03,$FE,$60,$0A,$BD,$60,$0A,$18,$6D,$7E,$08,$9D,$60,$0A
    .byte $4C,$DC,$B3,$BD,$C0,$0A,$38,$ED,$7D,$08,$9D,$C0,$0A,$B0,$03,$DE
    .byte $60,$0A,$BD,$60,$0A,$38,$ED,$7E,$08,$9D,$60,$0A,$BD,$40,$0A,$C9
    .byte $08,$90,$18,$BD,$40,$0A,$C9,$F8,$B0,$11,$BD,$60,$0A,$C9,$08,$90
    .byte $0A,$BD,$60,$0A,$C9,$F8,$B0,$03,$4C,$00,$B4,$A9,$00,$9D,$20,$0A
    .byte $EE,$02,$06,$AD,$02,$06,$C9,$20,$B0,$03,$4C,$13,$B3,$60
FireLargeEnemyPair:
; stage 3: 2 shots at ($80,$52) into free slots of $0A20, $088D + 1
    .byte $A9,$00,$8D,$7A,$08,$8D,$90,$08,$8D,$02,$06,$A9,$00,$8D,$8D,$08
    .byte $A9,$00,$8D,$8E,$08,$8D,$02,$06,$AC,$8E,$08,$B9,$20,$0A,$C9,$00
    .byte $F0,$0D,$EE,$8E,$08,$AD,$8E,$08,$C9,$20,$B0,$E4,$4C,$26,$B4,$AE
    .byte $02,$06,$A9,$80,$99,$40,$0A,$A9,$52,$99,$60,$0A,$A9,$00,$99,$80
    .byte $0A,$99,$C0,$0A,$A9,$FF,$99,$20,$0A,$EE,$02,$06,$AD,$02,$06,$C9
    .byte $02,$90,$C5,$A9,$00,$8D,$80,$08,$EE,$8D,$08,$60
FireLargeEnemyFan:
; stage 3: $087A = 0 (player X >= $80) or $FF; 15 shots in slots 0-14 at ($80,$50)
    .byte $A9,$00,$8D,$9B,$08,$AD,$00,$06,$C9,$80,$B0,$03,$4C,$81,$B4,$A9
    .byte $00,$8D,$7A,$08,$4C,$86,$B4,$A9,$FF,$8D,$7A,$08,$A9,$00,$8D,$02
    .byte $06,$AE,$02,$06,$A9,$80,$9D,$40,$0A,$A9,$50,$9D,$60,$0A,$A9,$00
    .byte $9D,$80,$0A,$9D,$C0,$0A,$A9,$FF,$9D,$20,$0A,$EE,$02,$06,$AD,$02
    .byte $06,$C9,$0F,$90,$DC,$A9,$00,$8D,$80,$08,$60
SpawnEnemyE0Left:
; first free enemy slot: kind $E0 at X 0, Y $50, HP $09B0 = 5, sprite $DB48 (wave type $0C)
    LDA #$00                    ; B4B5
    STA $0602                   ; B4B7
B0AD_B4BA:
    LDY $0602                   ; B4BA
    LDA $0650,Y                 ; B4BD
    CMP #$00                    ; B4C0
    BNE B0AD_B4DF               ; B4C2
    LDA #$E0                    ; B4C4
    STA $0650,Y                 ; B4C6
    LDA #$00                    ; B4C9
    STA $0610,Y                 ; B4CB
    LDA #$50                    ; B4CE
    STA $0630,Y                 ; B4D0
    LDA #$05                    ; B4D3
    STA $09B0,Y                 ; B4D5
    LDA LDB48                   ; B4D8
    STA $0670,Y                 ; B4DB
    RTS                         ; B4DE
B0AD_B4DF:
    INC $0602                   ; B4DF
    JMP B0AD_B4BA               ; B4E2
FireEnemyE0Ring:
; kind $E0 at X $87-$88: clears the velocity of all 32 shots, then 18 shots from it with speeds $DEFE/$DF10 times 8, signs $DF22/$DF34, $0BC0 = $20
    LDA $0610,X                 ; B4E5
    CMP #$87                    ; B4E8
    BCC B0AD_B4F3               ; B4EA
    CMP #$89                    ; B4EC
    BCS B0AD_B4F3               ; B4EE
    JMP B0AD_B4F6               ; B4F0
B0AD_B4F3:
    JMP B0AD_B5AD               ; B4F3
B0AD_B4F6:
    STX $0845                   ; B4F6
    LDA #$00                    ; B4F9
    STA $0602                   ; B4FB
B0AD_B4FE:
    LDX $0602                   ; B4FE
    LDA #$00                    ; B501
    STA $0A80,X                 ; B503
    STA EVTPROBank,X            ; B506
    STA $0AC0,X                 ; B509
    STA $0AE0,X                 ; B50C
    INC $0602                   ; B50F
    LDA $0602                   ; B512
    CMP #$20                    ; B515
    BCC B0AD_B4FE               ; B517
    LDX $0845                   ; B519
    LDA #$00                    ; B51C
    STA $088E                   ; B51E
B0AD_B521:
    LDA #$00                    ; B521
    STA $0602                   ; B523
B0AD_B526:
    LDY $0602                   ; B526
    LDA $0A20,Y                 ; B529
    CMP #$00                    ; B52C
    BNE B0AD_B5A7               ; B52E
    LDA $0610,X                 ; B530
    STA $0A40,Y                 ; B533
    LDA $0630,X                 ; B536
    STA $0A60,Y                 ; B539
    LDA #$FF                    ; B53C
    STA $0A20,Y                 ; B53E
    STX $0845                   ; B541
    LDX $088E                   ; B544
    LDA LDF22,X                 ; B547
    STA $0CE0,Y                 ; B54A
    LDA LDF34,X                 ; B54D
    STA $08E0,Y                 ; B550
    LDA LDEFE,X                 ; B553
    STA $0A80,Y                 ; B556
    LDA LDF10,X                 ; B559
    STA $0AC0,Y                 ; B55C
    STY $0846                   ; B55F
    LDX $0846                   ; B562
    CLC                         ; B565
    ROL $0A80,X                 ; B566
    ROL EVTPROBank,X            ; B569
    CLC                         ; B56C
    ROL $0A80,X                 ; B56D
    ROL EVTPROBank,X            ; B570
    CLC                         ; B573
    ROL $0A80,X                 ; B574
    ROL EVTPROBank,X            ; B577
    CLC                         ; B57A
    ROL $0AC0,X                 ; B57B
    ROL $0AE0,X                 ; B57E
    CLC                         ; B581
    ROL $0AC0,X                 ; B582
    ROL $0AE0,X                 ; B585
    CLC                         ; B588
    ROL $0AC0,X                 ; B589
    ROL $0AE0,X                 ; B58C
    LDX $0845                   ; B58F
    LDA #$20                    ; B592
    STA $0BC0,Y                 ; B594
    INC $088E                   ; B597
    INC $0602                   ; B59A
    LDA $088E                   ; B59D
    CMP #$12                    ; B5A0
    BCS B0AD_B5AD               ; B5A2
    JMP B0AD_B521               ; B5A4
B0AD_B5A7:
    INC $0602                   ; B5A7
    JMP B0AD_B526               ; B5AA
B0AD_B5AD:
    LDX $0845                   ; B5AD
    JMP FireEnemyShotsNextSlot  ; B5B0
MoveRingShot:
; shot Y with $0BC0 = $20: 8.8 move with fraction bytes $0CA0/$0CC0 and signs $0CE0/$08E0; freed outside $08-$F7; back to MoveEnemyShotsNextSlot
    LDA $0CE0,Y                 ; B5B3
    CMP #$FF                    ; B5B6
    BEQ B0AD_B5DC               ; B5B8
    LDA $0A80,Y                 ; B5BA
    CLC                         ; B5BD
    ADC $0CA0,Y                 ; B5BE
    STA $0CA0,Y                 ; B5C1
    BCC B0AD_B5CF               ; B5C4
    LDA $0A40,Y                 ; B5C6
    CLC                         ; B5C9
    ADC #$01                    ; B5CA
    STA $0A40,Y                 ; B5CC
B0AD_B5CF:
    LDA $0A40,Y                 ; B5CF
    CLC                         ; B5D2
    ADC EVTPROBank,Y            ; B5D3
    STA $0A40,Y                 ; B5D6
    JMP B0AD_B5FB               ; B5D9
B0AD_B5DC:
    LDA $0CA0,Y                 ; B5DC
    SEC                         ; B5DF
    SBC $0A80,Y                 ; B5E0
    STA $0CA0,Y                 ; B5E3
    BCS B0AD_B5F1               ; B5E6
    LDA $0A40,Y                 ; B5E8
    SEC                         ; B5EB
    SBC #$01                    ; B5EC
    STA $0A40,Y                 ; B5EE
B0AD_B5F1:
    LDA $0A40,Y                 ; B5F1
    SEC                         ; B5F4
    SBC EVTPROBank,Y            ; B5F5
    STA $0A40,Y                 ; B5F8
B0AD_B5FB:
    LDA $08E0,Y                 ; B5FB
    CMP #$FF                    ; B5FE
    BEQ B0AD_B624               ; B600
    LDA $0AC0,Y                 ; B602
    CLC                         ; B605
    ADC $0CC0,Y                 ; B606
    STA $0CC0,Y                 ; B609
    BCC B0AD_B617               ; B60C
    LDA $0A60,Y                 ; B60E
    CLC                         ; B611
    ADC #$01                    ; B612
    STA $0A60,Y                 ; B614
B0AD_B617:
    LDA $0A60,Y                 ; B617
    CLC                         ; B61A
    ADC $0AE0,Y                 ; B61B
    STA $0A60,Y                 ; B61E
    JMP B0AD_B643               ; B621
B0AD_B624:
    LDA $0CC0,Y                 ; B624
    SEC                         ; B627
    SBC $0AC0,Y                 ; B628
    STA $0CC0,Y                 ; B62B
    BCS B0AD_B639               ; B62E
    LDA $0A60,Y                 ; B630
    SEC                         ; B633
    SBC #$01                    ; B634
    STA $0A60,Y                 ; B636
B0AD_B639:
    LDA $0A60,Y                 ; B639
    SEC                         ; B63C
    SBC $0AE0,Y                 ; B63D
    STA $0A60,Y                 ; B640
B0AD_B643:
    LDA $0A60,Y                 ; B643
    CMP #$F8                    ; B646
    BCS B0AD_B65C               ; B648
    CMP #$08                    ; B64A
    BCC B0AD_B65C               ; B64C
    LDA $0A40,Y                 ; B64E
    CMP #$F8                    ; B651
    BCS B0AD_B65C               ; B653
    CMP #$08                    ; B655
    BCC B0AD_B65C               ; B657
    JMP B0AD_B664               ; B659
B0AD_B65C:
    LDA #$00                    ; B65C
    STA $0A20,Y                 ; B65E
    STA $0BC0,Y                 ; B661
B0AD_B664:
    JMP MoveEnemyShotsNextSlot  ; B664
LargeEnemyFireAimed:
; $08A1 = 0; first free slot of $0D20 (16): shot at X $086B, Y $4A with the signs and distances to the player ($0DB0/$0DC0, $0845/$0846) for its direction
    LDA #$00                    ; B667
    STA $08A1                   ; B669
    LDA #$00                    ; B66C
    STA $0602                   ; B66E
B0AD_B671:
    LDX $0602                   ; B671
    LDA $0D20,X                 ; B674
    CMP #$00                    ; B677
    BEQ B0AD_B685               ; B679
    INC $0602                   ; B67B
    LDA $0602                   ; B67E
    CMP #$10                    ; B681
    BCC B0AD_B671               ; B683
B0AD_B685:
    LDA #$FF                    ; B685
    STA $0D20,X                 ; B687
    LDA $086B                   ; B68A
    STA $0D30,X                 ; B68D
    LDA #$4A                    ; B690
    STA $0D40,X                 ; B692
    LDA #$00                    ; B695
    STA $0D50,X                 ; B697
    STA $0D60,X                 ; B69A
    LDA $086B                   ; B69D
    CMP $0600                   ; B6A0
    BCS B0AD_B6B7               ; B6A3
    LDA $0600                   ; B6A5
    SEC                         ; B6A8
    SBC $086B                   ; B6A9
    STA $0845                   ; B6AC
    LDA #$00                    ; B6AF
    STA $0DB0,X                 ; B6B1
    JMP B0AD_B6C6               ; B6B4
B0AD_B6B7:
    LDA $086B                   ; B6B7
    SEC                         ; B6BA
    SBC $0600                   ; B6BB
    STA $0845                   ; B6BE
    LDA #$FF                    ; B6C1
    STA $0DB0,X                 ; B6C3
B0AD_B6C6:
    LDA $086C                   ; B6C6
    CMP $0601                   ; B6C9
    BCS B0AD_B6E0               ; B6CC
    LDA $0601                   ; B6CE
    SEC                         ; B6D1
    SBC $086C                   ; B6D2
    STA $0846                   ; B6D5
    LDA #$00                    ; B6D8
    STA $0DC0,X                 ; B6DA
    JMP B0AD_B6EF               ; B6DD
B0AD_B6E0:
    LDA $086C                   ; B6E0
    SEC                         ; B6E3
    SBC $0601                   ; B6E4
    STA $0846                   ; B6E7
    LDA #$FF                    ; B6EA
    STA $0DC0,X                 ; B6EC
B0AD_B6EF:
    LDA $0845                   ; B6EF
    CMP $0846                   ; B6F2
    BCS B0AD_B74A               ; B6F5
    LDA #$01                    ; B6F7
    STA $0D90,X                 ; B6F9
    LDA #$00                    ; B6FC
    STA $0DA0,X                 ; B6FE
    STA $0D70,X                 ; B701
    STA $08A3                   ; B704
    LDA $0845                   ; B707
    STA $08A4                   ; B70A
    LDA $0846                   ; B70D
    STA $08A5                   ; B710
    LDA #$00                    ; B713
    STA $08A7                   ; B715
    LDY #$10                    ; B718
    CLC                         ; B71A
    ROL $08A3                   ; B71B
    ROL $08A4                   ; B71E
B0AD_B721:
    ROL $08A7                   ; B721
    BCS B0AD_B72E               ; B724
    LDA $08A7                   ; B726
    CMP $08A5                   ; B729
    BCC B0AD_B738               ; B72C
B0AD_B72E:
    LDA $08A7                   ; B72E
    SBC $08A5                   ; B731
    STA $08A7                   ; B734
    SEC                         ; B737
B0AD_B738:
    ROL $08A3                   ; B738
    ROL $08A4                   ; B73B
    DEY                         ; B73E
    BNE B0AD_B721               ; B73F
    LDA $08A3                   ; B741
    STA $0D80,X                 ; B744
    JMP B0AD_B79A               ; B747
B0AD_B74A:
    LDA #$01                    ; B74A
    STA $0D70,X                 ; B74C
    LDA #$00                    ; B74F
    STA $0D80,X                 ; B751
    STA $0D90,X                 ; B754
    STA $08A3                   ; B757
    LDA $0846                   ; B75A
    STA $08A4                   ; B75D
    LDA $0845                   ; B760
    STA $08A5                   ; B763
    LDA #$00                    ; B766
    STA $08A7                   ; B768
    LDY #$10                    ; B76B
    CLC                         ; B76D
    ROL $08A3                   ; B76E
    ROL $08A4                   ; B771
B0AD_B774:
    ROL $08A7                   ; B774
    BCS B0AD_B781               ; B777
    LDA $08A7                   ; B779
    CMP $08A5                   ; B77C
    BCC B0AD_B78B               ; B77F
B0AD_B781:
    LDA $08A7                   ; B781
    SBC $08A5                   ; B784
    STA $08A7                   ; B787
    SEC                         ; B78A
B0AD_B78B:
    ROL $08A3                   ; B78B
    ROL $08A4                   ; B78E
    DEY                         ; B791
    BNE B0AD_B774               ; B792
    LDA $08A3                   ; B794
    STA $0DA0,X                 ; B797
B0AD_B79A:
    RTS                         ; B79A
MoveAimedShots:
; the 16 shots of $0D20 (LargeEnemyFireAimed): 8.8 move with signs $0DB0/$0DC0, freed outside $08-$F7, CheckAimedShotHitsPlayer
    LDA #$00                    ; B79B
    STA $0602                   ; B79D
B0AD_B7A0:
    LDX $0602                   ; B7A0
    LDA $0D20,X                 ; B7A3
    CMP #$00                    ; B7A6
    BNE B0AD_B7AD               ; B7A8
    JMP B0AD_B86E               ; B7AA
B0AD_B7AD:
    LDA $0D70,X                 ; B7AD
    STA $0831                   ; B7B0
    LDA $0D80,X                 ; B7B3
    STA $0830                   ; B7B6
    LDA $0D30,X                 ; B7B9
    STA $0835                   ; B7BC
    LDA $0D50,X                 ; B7BF
    STA $0834                   ; B7C2
    LDA $0DB0,X                 ; B7C5
    CMP #$00                    ; B7C8
    BNE B0AD_B7E2               ; B7CA
    LDA $0830                   ; B7CC
    CLC                         ; B7CF
    ADC $0834                   ; B7D0
    STA $085D                   ; B7D3
    LDA $0831                   ; B7D6
    ADC $0835                   ; B7D9
    STA $085E                   ; B7DC
    JMP B0AD_B7F5               ; B7DF
B0AD_B7E2:
    LDA $0834                   ; B7E2
    SEC                         ; B7E5
    SBC $0830                   ; B7E6
    STA $085D                   ; B7E9
    LDA $0835                   ; B7EC
    SBC $0831                   ; B7EF
    STA $085E                   ; B7F2
B0AD_B7F5:
    LDA $085D                   ; B7F5
    STA $0D50,X                 ; B7F8
    LDA $085E                   ; B7FB
    STA $0D30,X                 ; B7FE
    LDA $0D90,X                 ; B801
    STA $0833                   ; B804
    LDA $0DA0,X                 ; B807
    STA $0832                   ; B80A
    LDA $0D40,X                 ; B80D
    STA $0837                   ; B810
    LDA $0D60,X                 ; B813
    STA $0836                   ; B816
    LDA $0DC0,X                 ; B819
    CMP #$00                    ; B81C
    BNE B0AD_B836               ; B81E
    LDA $0832                   ; B820
    CLC                         ; B823
    ADC $0836                   ; B824
    STA $085F                   ; B827
    LDA $0833                   ; B82A
    ADC $0837                   ; B82D
    STA $0860                   ; B830
    JMP B0AD_B849               ; B833
B0AD_B836:
    LDA $0836                   ; B836
    SEC                         ; B839
    SBC $0832                   ; B83A
    STA $085F                   ; B83D
    LDA $0837                   ; B840
    SBC $0833                   ; B843
    STA $0860                   ; B846
B0AD_B849:
    LDA $085F                   ; B849
    STA $0D60,X                 ; B84C
    LDA $0860                   ; B84F
    STA $0D40,X                 ; B852
    LDA $0D40,X                 ; B855
    CMP #$F8                    ; B858
    BCS B0AD_B86E               ; B85A
    CMP #$08                    ; B85C
    BCC B0AD_B86E               ; B85E
    LDA $0D30,X                 ; B860
    CMP #$F8                    ; B863
    BCS B0AD_B86E               ; B865
    CMP #$08                    ; B867
    BCC B0AD_B86E               ; B869
    JMP B0AD_B879               ; B86B
B0AD_B86E:
    LDA #$00                    ; B86E
    STA $0D20,X                 ; B870
    STA $0D40,X                 ; B873
    STA $0D30,X                 ; B876
B0AD_B879:
    JSR CheckAimedShotHitsPlayer; B879
    INC $0602                   ; B87C
    LDA $0602                   ; B87F
    CMP #$10                    ; B882
    BCS B0AD_B889               ; B884
    JMP B0AD_B7A0               ; B886
B0AD_B889:
    RTS                         ; B889
CheckAimedShotHitsPlayer:
; shot $0602 of the $0D20 list within $0C pixels of the player: $0866 = 7, $060E = $20, sound $10, shot freed, energy tens $0868 - 1 (explosion at 0)
    LDX $0602                   ; B88A
    LDA $0D30,X                 ; B88D
    SEC                         ; B890
    SBC #$0C                    ; B891
    STA $088E                   ; B893
    LDA $0D30,X                 ; B896
    CLC                         ; B899
    ADC #$0C                    ; B89A
    STA $088F                   ; B89C
    LDA $0600                   ; B89F
    CMP $088E                   ; B8A2
    BCC B0AD_B8CE               ; B8A5
    CMP $088F                   ; B8A7
    BCS B0AD_B8CE               ; B8AA
    LDA $0D40,X                 ; B8AC
    SEC                         ; B8AF
    SBC #$0C                    ; B8B0
    STA $088E                   ; B8B2
    LDA $0D40,X                 ; B8B5
    CLC                         ; B8B8
    ADC #$0C                    ; B8B9
    STA $088F                   ; B8BB
    LDA $0601                   ; B8BE
    CMP $088E                   ; B8C1
    BCC B0AD_B8CE               ; B8C4
    CMP $088F                   ; B8C6
    BCS B0AD_B8CE               ; B8C9
    JMP B0AD_B8CF               ; B8CB
B0AD_B8CE:
    RTS                         ; B8CE
B0AD_B8CF:
    LDA #$07                    ; B8CF
    STA $0866                   ; B8D1
    LDA #$20                    ; B8D4
    STA $060E                   ; B8D6
    LDA #$10                    ; B8D9
    STA $05CD                   ; B8DB
    LDA #$00                    ; B8DE
    STA $0D20,X                 ; B8E0
    LDA $0868                   ; B8E3
    CMP #$01                    ; B8E6
    BCC B0AD_B8F0               ; B8E8
    DEC $0868                   ; B8EA
    JMP B0AD_B907               ; B8ED
B0AD_B8F0:
    LDA #$00                    ; B8F0
    STA $0867                   ; B8F2
    STA $0868                   ; B8F5
    LDA #$20                    ; B8F8
    STA EVTXPosiL               ; B8FA
    LDA #$15                    ; B8FD
    STA $05CD                   ; B8FF
    LDA #$20                    ; B902
    STA $060E                   ; B904
B0AD_B907:
    RTS                         ; B907
    .incbin "baserom.bin", $15B908, $06F8   ; never accessed in recorded play
