; Shared engine (10 games) -- bank $015, file $02A000-$02BFFF, CPU $A000-$BFFF
; code 4553 bytes, CPU data 2225, graphics 16, untouched 1564
.segment "BANK_015"

; data region $02A000-$02A000 (unused): bank number byte $05 at the start of bank 015 (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $05
AirWarMain:
    LDA #$70                    ; A001
    STA $0672                   ; A003
    LDA SubGameNumber           ; A006
    ORA #$80                    ; A008
    STA SubGameNumber           ; A00A
    LDA #$00                    ; A00C
    STA $0665                   ; A00E
    STA WaveWaitDone            ; A011
    LDA PpuCtrlCopy             ; A013
    ORA #$08                    ; A015
    STA PpuCtrlCopy             ; A017
    LDA #$00                    ; A019
    STA FrameBusy               ; A01B
    LDA #<B015_BA07             ; A01D
    STA WaveScriptPtr           ; A01F
    LDA #>B015_BA07             ; A021
    STA WaveScriptPtr+1         ; A023
    JSR InitShooter             ; A025
    JSR AirWarInitScreen        ; A028
    JSR AirWarInitPalettes      ; A02B
    LDA #$00                    ; A02E
    STA MirroringValue          ; A030
AirWarLoop:
; frame loop of AirWarMain: wait for the NMI, input, map scroll, pause, objects, collisions, sprites, wave script; leaves to major state 3 when $0665 is set
    JSR AirWarWaitFrame         ; A032
    JSR BeginShooterFrame       ; A035
    JSR BiosKeyFun              ; A038
    LDA #$80                    ; A03B
    STA MapScrollRequest        ; A03D
    JSR UpdateMapScroll         ; A03F
    JSR AirWarCheckPause        ; A042
    JSR AirWarUpdateHitFlash    ; A045
    JSR AirWarCheckCollisions   ; A048
    LDA #$00                    ; A04B
    STA SpriteCount             ; A04D
    JSR StartSpriteCycle        ; A04F
    JSR AirWarDrawPause         ; A052
    JSR AirWarUpdateObjects     ; A055
    JSR HideRemainingSprites    ; A058
    JSR AirWarRunWaveScript     ; A05B
    LDA #$01                    ; A05E
    STA FrameBusy               ; A060
    LDA $0665                   ; A062
    BNE B015_A06A               ; A065
    JMP AirWarLoop              ; A067
B015_A06A:
    LDA #$FE                    ; A06A
    STA SndRequest              ; A06C
    LDA #$30                    ; A06F
    JSR SetStateMajor           ; A071
    RTS                         ; A074
AirWarWaitFrame:
; waits until the NMI routine clears $3C
    LDA FrameBusy               ; A075
    BNE AirWarWaitFrame         ; A077
    RTS                         ; A079
AirWarInitScreen:
; rendering off, AirWarDrawStatusBar, camera and map position, LoadMap 8, scroll $7A/$7B = 0, $83 = $80, IRQ split on ($45 = 1)
    LDA #$00                    ; A07A
    STA PPUMASK                 ; A07C
    JSR AirWarDrawStatusBar     ; A07F
    LDA #$00                    ; A082
    STA MapRecordByte1          ; A084
    LDA #$00                    ; A086
    STA CameraY                 ; A088
    LDA #$1F                    ; A08A
    STA CameraY+1               ; A08C
    STA CamScreenRow            ; A08E
    LDA #$00                    ; A090
    STA CameraX                 ; A092
    LDA #$00                    ; A094
    STA CameraX+1               ; A096
    STA CamScreenCol            ; A098
    LDA #$00                    ; A09A
    STA CamMetaRow              ; A09C
    LDA #$00                    ; A09E
    STA CamMetaCol              ; A0A0
    LDA #$08                    ; A0A2
    STA MapNumber               ; A0A4
    JSR LoadMap                 ; A0A6
    LDA #$00                    ; A0A9
    STA MapSpeedY               ; A0AB
    LDA #$00                    ; A0AD
    STA MapSpeedX               ; A0AF
    LDA #$80                    ; A0B1
    STA MapScrollRequest        ; A0B3
    LDA #$01                    ; A0B5
    STA IrqEnableIndex          ; A0B7
    CLI                         ; A0B9
    RTS                         ; A0BA
AirWarInitPalettes:
; sprite palettes $0170-$017F from the table at $A0D6, first 8 bytes also to the backup $0647
    LDX #$00                    ; A0BB
B015_A0BD:
    LDA B015_A0D6,X             ; A0BD
    STA PaletteCopy+16,X        ; A0C0
    INX                         ; A0C3
    CPX #$10                    ; A0C4
    BNE B015_A0BD               ; A0C6
    LDX #$00                    ; A0C8
B015_A0CA:
    LDA B015_A0D6,X             ; A0CA
    STA $0647,X                 ; A0CD
    INX                         ; A0D0
    CPX #$08                    ; A0D1
    BNE B015_A0CA               ; A0D3
    RTS                         ; A0D5
B015_A0D6:
; data region $02A0D6-$02A0D6 (palette): bank 015 $A0D6: first byte ($0F) of the 16 Air War sprite palette bytes $A0D6-$A0E5, read by LDA $A0D6,X at $A0BD (X = 0-15, to PaletteCopy+16) and at $A0CA (X = 0-7, to the backup $0647) in AirWarInitPalettes; a traced run of Air War reads it at both with X = 0
    .byte $0F,$39,$39,$39,$0F,$39,$39,$39,$0F,$30,$21,$02,$0F,$30,$16,$06
AirWarUpdateHitFlash:
; every 4 frames while $0661 is set: jump table on $0661 (restore or red sprite colours)
    LDA ShooterFrameCount       ; A0E6
    AND #$03                    ; A0E8
    BEQ B015_A0ED               ; A0EA
    RTS                         ; A0EC
B015_A0ED:
    LDA $0661                   ; A0ED
    BNE B015_A0F3               ; A0F0
    RTS                         ; A0F2
B015_A0F3:
    JSR JumpTableY              ; A0F3
; data region $02A0F6-$02A0F7 (unused): bank 015 $A0F6-$A0F7: entry 0 (AirWarHitFlashNone $A100) of the JumpTableY table after JSR JumpTableY at $A0F3, indexed by $0661: the LDA $0661 / BNE $A0F3 / RTS at $A0ED-$A0F2 skips the jump when $0661 is 0, so entry 0 is never taken
    .word AirWarHitFlashNone    ; A0F6
    .word AirWarHitFlashRestore ; A0F8
    .word AirWarHitFlashRed     ; A0FA
    .word AirWarHitFlashRed     ; A0FC
; data region $02A0FE-$02A0FF (unused): bank 015 $A0FE-$A0FF: entry 4 (AirWarHitFlashRed) of the JumpTableY table after JSR JumpTableY at $A0F3, indexed by $0661: $0661 is only ever set to 3 ($B94B) and counted down by DEC $0661 at $A10F, so it never holds 4
    .word AirWarHitFlashRed     ; A0FE
AirWarHitFlashNone:
; $0661 = 0: RTS
    RTS                         ; A100
AirWarHitFlashRestore:
; $0661 = 1: sprite palettes 0-1 back from $0647
    LDX #$00                    ; A101
B015_A103:
    LDA $0647,X                 ; A103
    STA PaletteCopy+16,X        ; A106
    INX                         ; A109
    CPX #$08                    ; A10A
    BNE B015_A103               ; A10C
    RTS                         ; A10E
AirWarHitFlashRed:
; $0661 = 2-4: DEC $0661, colour $16 into $0171/$0172/$0175/$0176
    DEC $0661                   ; A10F
    LDA #$16                    ; A112
    STA PaletteCopy+17          ; A114
    STA PaletteCopy+18          ; A117
    STA PaletteCopy+21          ; A11A
    STA PaletteCopy+22          ; A11D
    RTS                         ; A120
B015_A121:
    RTS                         ; A121
AirWarCheckPause:
; player alive ($98 bit 7) and Start pressed: toggles pause $DD; on resume restores scroll speed $7A from $C7
    LDA ShooterPlayerFlags      ; A122
    BMI B015_A127               ; A124
    RTS                         ; A126
B015_A127:
    LDA PadPressed1             ; A127
    AND #$10                    ; A129
    BEQ B015_A121               ; A12B
    LDA ShooterPaused           ; A12D
    EOR #$01                    ; A12F
    STA ShooterPaused           ; A131
    LDA ShooterPaused           ; A133
    BEQ B015_A138               ; A135
    RTS                         ; A137
B015_A138:
    LDA SavedScrollSpeed        ; A138
    STA ScrollSpeedCopy         ; A13A
    STA MapSpeedY               ; A13C
    RTS                         ; A13E
B015_A13F:
    RTS                         ; A13F
AirWarDrawPause:
; while paused ($DD): scroll speed 0, AirWarDrawPauseText
    LDA ShooterPaused           ; A140
    BEQ B015_A13F               ; A142
    LDA #$00                    ; A144
    STA MapSpeedY               ; A146
    JSR AirWarDrawPauseText     ; A148
    RTS                         ; A14B
AirWarDrawPauseText:
; six sprites (tiles $89-$93) in a row at Y $60, X $6C-$94
    LDX #$03                    ; A14C
    LDA #$60                    ; A14E
    STA WorkVecX                ; A150
    LDA #$6C                    ; A152
    STA WorkVecX+1              ; A154
    LDA #$89                    ; A156
    JSR AirWarPutSprite         ; A158
    LDA #$60                    ; A15B
    STA WorkVecX                ; A15D
    LDA #$74                    ; A15F
    STA WorkVecX+1              ; A161
    LDA #$8B                    ; A163
    JSR AirWarPutSprite         ; A165
    LDA #$60                    ; A168
    STA WorkVecX                ; A16A
    LDA #$7C                    ; A16C
    STA WorkVecX+1              ; A16E
    LDA #$8D                    ; A170
    JSR AirWarPutSprite         ; A172
    LDA #$60                    ; A175
    STA WorkVecX                ; A177
    LDA #$84                    ; A179
    STA WorkVecX+1              ; A17B
    LDA #$8F                    ; A17D
    JSR AirWarPutSprite         ; A17F
    LDA #$60                    ; A182
    STA WorkVecX                ; A184
    LDA #$8C                    ; A186
    STA WorkVecX+1              ; A188
    LDA #$91                    ; A18A
    JSR AirWarPutSprite         ; A18C
    LDA #$60                    ; A18F
    STA WorkVecX                ; A191
    LDA #$94                    ; A193
    STA WorkVecX+1              ; A195
    LDA #$93                    ; A197
    JSR AirWarPutSprite         ; A199
    RTS                         ; A19C
AirWarPutSprite:
; one OAM entry at offset $CC: Y $E0, tile A, attribute X, X $E1 (then $E1 += 8, $CC += $C4, $CA += 1)
    LDY SpriteCount             ; A19D
    CPY #$40                    ; A19F
    BCC B015_A1A4               ; A1A1
    RTS                         ; A1A3
B015_A1A4:
    PHA                         ; A1A4
    TXA                         ; A1A5
    PHA                         ; A1A6
    LDX OamOffset               ; A1A7
    PLA                         ; A1A9
    STA OAMSprites+2,X          ; A1AA
    PLA                         ; A1AD
    STA OAMSprites+1,X          ; A1AE
    LDA WorkVecX                ; A1B1
    STA OAMSprites,X            ; A1B3
    LDA WorkVecX+1              ; A1B6
    STA OAMSprites+3,X          ; A1B8
    CLC                         ; A1BB
    ADC #$08                    ; A1BC
    STA WorkVecX+1              ; A1BE
    LDA OAMSprites+2,X          ; A1C0
    TAX                         ; A1C3
    LDA OamOffset               ; A1C4
    CLC                         ; A1C6
    ADC #$C4                    ; A1C7
    STA OamOffset               ; A1C9
    LDA SpriteCount             ; A1CB
    CLC                         ; A1CD
    ADC #$01                    ; A1CE
    STA SpriteCount             ; A1D0
    RTS                         ; A1D2
AirWarUpdateObjects:
; AirWarUpdateObjectsOrdered
    JSR AirWarUpdateObjectsOrdered; A1D3
    RTS                         ; A1D6
AirWarUpdateObjectsOrdered:
; picks one of four call orders by $9F & 3 for player, bullets, shots and enemies (pointer table at $A1EA)
    LDA ShooterFrameCount       ; A1D7
    AND #$03                    ; A1D9
    ASL A                       ; A1DB
    TAY                         ; A1DC
    LDA B015_A1EA,Y             ; A1DD
    STA WorkVecX                ; A1E0
    LDA B015_A1EA+1,Y           ; A1E2
    STA WorkVecX+1              ; A1E5
    JMP (WorkVecX)              ; A1E7
B015_A1EA:
    .addr B015_A1F2             ; A1EA
    .addr B015_A1FE             ; A1EC
    .addr B015_A20A             ; A1EE
    .addr B015_A216             ; A1F0
B015_A1F2:
    JSR AirWarUpdatePlayer      ; A1F2
    JSR AirWarUpdateBullets     ; A1F5
    JSR AirWarUpdateShots       ; A1F8
    JMP AirWarUpdateEnemies     ; A1FB
B015_A1FE:
    JSR AirWarUpdateBullets     ; A1FE
    JSR AirWarUpdatePlayer      ; A201
    JSR AirWarUpdateShots       ; A204
    JMP AirWarUpdateEnemies     ; A207
B015_A20A:
    JSR AirWarUpdatePlayer      ; A20A
    JSR AirWarUpdateEnemies     ; A20D
    JSR AirWarUpdateBullets     ; A210
    JMP AirWarUpdateShots       ; A213
B015_A216:
    JSR AirWarUpdatePlayer      ; A216
    JSR AirWarUpdateEnemies     ; A219
    JSR AirWarUpdateBullets     ; A21C
    JMP AirWarUpdateShots       ; A21F
AirWarUpdatePlayer:
; unless paused AirWarRunPlayer, then AirWarDrawPlayer (player record $98-$9C)
    LDX #$00                    ; A222
    LDA ShooterPaused           ; A224
    BNE B015_A233               ; A226
    LDA ShooterPlayerFlags,X    ; A228
    BPL B015_A23E               ; A22A
    TXA                         ; A22C
    PHA                         ; A22D
    JSR AirWarRunPlayer         ; A22E
    PLA                         ; A231
    TAX                         ; A232
B015_A233:
    LDA ShooterPlayerFlags,X    ; A233
    BPL B015_A23E               ; A235
    TXA                         ; A237
    PHA                         ; A238
    JSR AirWarDrawPlayer        ; A239
    PLA                         ; A23C
    TAX                         ; A23D
B015_A23E:
    RTS                         ; A23E
AirWarRunPlayer:
; jump through the table at $AA07 by player type $99 (0 flying, 1 exploding)
    LDA ShooterPlayerType,X     ; A23F
    ASL A                       ; A241
    TAY                         ; A242
    LDA B015_AA07,Y             ; A243
    STA WorkVecX                ; A246
    LDA B015_AA07+1,Y           ; A248
    STA WorkVecX+1              ; A24B
    JMP (WorkVecX)              ; A24D
B015_A250:
    RTS                         ; A250
AirWarDrawPlayer:
; frame $9A of the frame table at $A523 at X $9B, Y $9C (AirWarDrawObjectFrame)
    CPX #$00                    ; A251
    BEQ B015_A25C               ; A253
    TXA                         ; A255
    EOR ShooterFrameCount       ; A256
    AND #$01                    ; A258
    BEQ B015_A250               ; A25A
B015_A25C:
    LDA ShooterPlayerY,X        ; A25C
    STA DrawY                   ; A25E
    LDA ShooterPlayerX,X        ; A260
    STA DrawX                   ; A262
    LDA ShooterPlayerType,X     ; A264
    ASL A                       ; A266
    TAY                         ; A267
    LDA B015_A523,Y             ; A268
    STA WorkVecX                ; A26B
    LDA B015_A523+1,Y           ; A26D
    STA WorkVecX+1              ; A270
    LDA ShooterPlayerFrame,X    ; A272
    ASL A                       ; A274
    TAY                         ; A275
    LDA ShooterPlayerFlags,X    ; A276
    JMP AirWarDrawObjectFrame   ; A278
AirWarUpdateShots:
; slots $A0-$AF starting two further each frame ($D4): AirWarRunShot and AirWarMoveShot unless paused, AirWarDrawShot
    LDA ShotDrawStart           ; A27B
    CLC                         ; A27D
    ADC #$02                    ; A27E
    CMP #$10                    ; A280
    BCC B015_A286               ; A282
    SBC #$10                    ; A284
B015_A286:
    STA ShotDrawStart           ; A286
    TAX                         ; A288
B015_A289:
    LDA ShooterPaused           ; A289
    BNE B015_A29E               ; A28B
    LDA ObjRecord,X             ; A28D
    BPL B015_A2A9               ; A28F
    TXA                         ; A291
    PHA                         ; A292
    JSR AirWarRunShot           ; A293
    PLA                         ; A296
    TAX                         ; A297
    PHA                         ; A298
    JSR AirWarMoveShot          ; A299
    PLA                         ; A29C
    TAX                         ; A29D
B015_A29E:
    LDA ObjRecord,X             ; A29E
    BPL B015_A2A9               ; A2A0
    TXA                         ; A2A2
    PHA                         ; A2A3
    JSR AirWarDrawShot          ; A2A4
    PLA                         ; A2A7
    TAX                         ; A2A8
B015_A2A9:
    INX                         ; A2A9
    CPX #$10                    ; A2AA
    BNE B015_A2B0               ; A2AC
    LDX #$00                    ; A2AE
B015_A2B0:
    CPX ShotDrawStart           ; A2B0
    BNE B015_A289               ; A2B2
    RTS                         ; A2B4
AirWarRunShot:
; jump through the table at $AC64 by type $03C0
    LDA ShotType,X              ; A2B5
    ASL A                       ; A2B8
    TAY                         ; A2B9
    LDA B015_AC64,Y             ; A2BA
    STA WorkVecX                ; A2BD
    LDA B015_AC64+1,Y           ; A2BF
    STA WorkVecX+1              ; A2C2
    JMP (WorkVecX)              ; A2C4
B015_A2C7:
    RTS                         ; A2C7
AirWarDrawShot:
; on alternate frames: frame $03D0 at X $03F0, Y $0430 (table at $A547)
    TXA                         ; A2C8
    EOR ShooterFrameCount       ; A2C9
    LSR A                       ; A2CB
    BCC B015_A2C7               ; A2CC
    LDA ObjXFrac,X              ; A2CE
    STA DrawY                   ; A2D1
    LDA ShotX,X                 ; A2D3
    STA DrawX                   ; A2D6
    LDA ShotType,X              ; A2D8
    ASL A                       ; A2DB
    TAY                         ; A2DC
    LDA B015_A547,Y             ; A2DD
    STA WorkVecX                ; A2E0
    LDA B015_A547+1,Y           ; A2E2
    STA WorkVecX+1              ; A2E5
    LDA ShotFrame,X             ; A2E7
    ASL A                       ; A2EA
    TAY                         ; A2EB
    LDA ObjRecord,X             ; A2EC
    JMP AirWarDrawObjectFrame   ; A2EE
AirWarMoveShot:
; adds speeds $0400/$0410 and $0440/$0450 to the position; frees the slot off screen (X outside, Y >= $E8)
    LDA ObjRecord,X             ; A2F1
    ASL A                       ; A2F3
    ASL A                       ; A2F4
    BMI B015_A33A               ; A2F5
    ASL A                       ; A2F7
    BMI B015_A320               ; A2F8
    LDA ShotXFrac,X             ; A2FA
    ADC ObjType,X               ; A2FD
    STA ShotXFrac,X             ; A300
    LDA ShotX,X                 ; A303
    ADC ObjAnimSet,X            ; A306
    STA ShotX,X                 ; A309
    CLC                         ; A30C
    ADC #$07                    ; A30D
    CMP #$0E                    ; A30F
    BCC B015_A341               ; A311
    LDA ObjYLo,X                ; A313
    CLC                         ; A316
    ADC ObjXHi,X                ; A317
    STA ObjYLo,X                ; A31A
    JMP B015_A331               ; A31D
B015_A320:
    LDA ShotX,X                 ; A320
    ADC ObjAnimSet,X            ; A323
    STA ShotX,X                 ; A326
    CLC                         ; A329
    ADC #$07                    ; A32A
    CMP #$0E                    ; A32C
    BCC B015_A341               ; A32E
    CLC                         ; A330
B015_A331:
    LDA ObjXFrac,X              ; A331
    ADC ObjDispX,X              ; A334
    STA ObjXFrac,X              ; A337
B015_A33A:
    LDA ObjXFrac,X              ; A33A
    CMP #$E8                    ; A33D
    BCC B015_A343               ; A33F
B015_A341:
    LSR ObjRecord,X             ; A341
B015_A343:
    RTS                         ; A343
AirWarUpdateEnemies:
; runs and moves every enemy $B0-$BF unless paused, then draws them starting two further each frame ($D6)
    LDX #$00                    ; A344
    LDA ShooterPaused           ; A346
    BNE B015_A360               ; A348
B015_A34A:
    LDA EngineSpeedOld,X        ; A34A
    BPL B015_A35B               ; A34C
    TXA                         ; A34E
    PHA                         ; A34F
    JSR AirWarRunEnemy          ; A350
    PLA                         ; A353
    TAX                         ; A354
    PHA                         ; A355
    JSR AirWarMoveEnemy         ; A356
    PLA                         ; A359
    TAX                         ; A35A
B015_A35B:
    INX                         ; A35B
    CPX #$10                    ; A35C
    BNE B015_A34A               ; A35E
B015_A360:
    LDA EnemyDrawStart          ; A360
    CLC                         ; A362
    ADC #$02                    ; A363
    CMP #$10                    ; A365
    BCC B015_A36B               ; A367
    SBC #$10                    ; A369
B015_A36B:
    STA EnemyDrawStart          ; A36B
    TAX                         ; A36D
B015_A36E:
    LDA EngineSpeedOld,X        ; A36E
    BPL B015_A379               ; A370
    TXA                         ; A372
    PHA                         ; A373
    JSR AirWarDrawEnemy         ; A374
    PLA                         ; A377
    TAX                         ; A378
B015_A379:
    INX                         ; A379
    CPX #$10                    ; A37A
    BNE B015_A380               ; A37C
    LDX #$00                    ; A37E
B015_A380:
    CPX EnemyDrawStart          ; A380
    BNE B015_A36E               ; A382
    RTS                         ; A384
AirWarRunEnemy:
; jump through the table at $AC9A by enemy type $0480
    LDA ObjAnimFrames,X         ; A385
    ASL A                       ; A388
    TAY                         ; A389
    LDA B015_AC9A,Y             ; A38A
    STA WorkVecX                ; A38D
    LDA B015_AC9B,Y             ; A38F
    STA WorkVecX+1              ; A392
    JMP (WorkVecX)              ; A394
AirWarDrawEnemy:
; frame $0490 at X $04B0, Y $04F0 (table at $A585)
    LDA ObjHitBy,X              ; A397
    STA DrawY                   ; A39A
    LDA ObjSpeedXHi,X           ; A39C
    STA DrawX                   ; A39F
    LDA ObjAnimFrames,X         ; A3A1
    ASL A                       ; A3A4
    TAY                         ; A3A5
    LDA B015_A585,Y             ; A3A6
    STA WorkVecX                ; A3A9
    LDA B015_A585+1,Y           ; A3AB
    STA WorkVecX+1              ; A3AE
    LDA ObjSpeedYLo,X           ; A3B0
    ASL A                       ; A3B3
    TAY                         ; A3B4
    LDA EngineSpeedOld,X        ; A3B5
    JMP AirWarDrawObjectFrame   ; A3B7
AirWarMoveEnemy:
; adds speeds $04C0/$04D0 and $0500/$0510 to X $04A0/$04B0 and Y $04E0/$04F0; frees the slot off screen
    LDA EngineSpeedOld,X        ; A3BA
    ASL A                       ; A3BC
    ASL A                       ; A3BD
    BPL B015_A3C3               ; A3BE
    JMP B015_A406               ; A3C0
B015_A3C3:
    ASL A                       ; A3C3
    BMI B015_A3EC               ; A3C4
    LDA ObjSpeedXFrac,X         ; A3C6
    ADC ObjParent,X             ; A3C9
    STA ObjSpeedXFrac,X         ; A3CC
    LDA ObjSpeedXHi,X           ; A3CF
    ADC ObjAngle,X              ; A3D2
    STA ObjSpeedXHi,X           ; A3D5
    CLC                         ; A3D8
    ADC #$07                    ; A3D9
    CMP #$0E                    ; A3DB
    BCC B015_A40D               ; A3DD
    LDA ObjDamage,X             ; A3DF
    CLC                         ; A3E2
    ADC ObjAnimListLo,X         ; A3E3
    STA ObjDamage,X             ; A3E6
    JMP B015_A3FD               ; A3E9
B015_A3EC:
    LDA ObjSpeedXHi,X           ; A3EC
    ADC ObjAngle,X              ; A3EF
    STA ObjSpeedXHi,X           ; A3F2
    CLC                         ; A3F5
    ADC #$07                    ; A3F6
    CMP #$0E                    ; A3F8
    BCC B015_A40D               ; A3FA
    CLC                         ; A3FC
B015_A3FD:
    LDA ObjHitBy,X              ; A3FD
    ADC ObjHandlerLo,X          ; A400
    STA ObjHitBy,X              ; A403
B015_A406:
    LDA ObjHitBy,X              ; A406
    CMP #$E8                    ; A409
    BCC B015_A40F               ; A40B
B015_A40D:
    LSR EngineSpeedOld,X        ; A40D
B015_A40F:
    RTS                         ; A40F
AirWarUpdateBullets:
; slots $0580-$058F starting four further each frame ($D7): AirWarRunBullet and AirWarMoveBullet unless paused, AirWarDrawBullet
    LDA BulletDrawStart         ; A410
    CLC                         ; A412
    ADC #$04                    ; A413
    CMP #$10                    ; A415
    BCC B015_A41B               ; A417
    SBC #$10                    ; A419
B015_A41B:
    STA BulletDrawStart         ; A41B
    TAX                         ; A41D
B015_A41E:
    LDA ShooterPaused           ; A41E
    BNE B015_A434               ; A420
    LDA ObjStepYHi,X            ; A422
    BPL B015_A440               ; A425
    TXA                         ; A427
    PHA                         ; A428
    JSR AirWarRunBullet         ; A429
    PLA                         ; A42C
    TAX                         ; A42D
    PHA                         ; A42E
    JSR AirWarMoveBullet        ; A42F
    PLA                         ; A432
    TAX                         ; A433
B015_A434:
    LDA ObjStepYHi,X            ; A434
    BPL B015_A440               ; A437
    TXA                         ; A439
    PHA                         ; A43A
    JSR AirWarDrawBullet        ; A43B
    PLA                         ; A43E
    TAX                         ; A43F
B015_A440:
    INX                         ; A440
    CPX #$10                    ; A441
    BNE B015_A447               ; A443
    LDX #$00                    ; A445
B015_A447:
    CPX BulletDrawStart         ; A447
    BNE B015_A41E               ; A449
    RTS                         ; A44B
AirWarRunBullet:
; jump through the table at $B2A7 by type $0590
    LDA ObjStepXLo,X            ; A44C
    ASL A                       ; A44F
    TAY                         ; A450
    LDA B015_B2A7,Y             ; A451
    STA WorkVecX                ; A454
    LDA B015_B2A7+1,Y           ; A456
    STA WorkVecX+1              ; A459
    JMP (WorkVecX)              ; A45B
AirWarDrawBullet:
; frame $05A0 at X $0600, Y $05C0 (table at $A5E0)
    LDA ObjAccelXLo,X           ; A45E
    STA DrawY                   ; A461
    LDA $0600,X                 ; A463
    STA DrawX                   ; A466
    LDA ObjStepXLo,X            ; A468
    ASL A                       ; A46B
    TAY                         ; A46C
    LDA B015_A5E0,Y             ; A46D
    STA WorkVecX                ; A470
    LDA B015_A5E0+1,Y           ; A472
    STA WorkVecX+1              ; A475
    LDA ObjAccelYFrac,X         ; A477
    ASL A                       ; A47A
    TAY                         ; A47B
    LDA ObjStepYHi,X            ; A47C
    JMP AirWarDrawObjectFrame   ; A47F
AirWarMoveBullet:
; adds speeds $0610/$0620 and $05D0/$05E0 to X $05F0/$0600 and Y $05B0/$05C0; frees the slot off screen
    LDA ObjStepYHi,X            ; A482
    ASL A                       ; A485
    ASL A                       ; A486
    BPL B015_A48C               ; A487
    JMP B015_A4CF               ; A489
B015_A48C:
    ASL A                       ; A48C
    BMI B015_A4B5               ; A48D
    LDA ObjClearMark,X          ; A48F
    ADC $0610,X                 ; A492
    STA ObjClearMark,X          ; A495
    LDA $0600,X                 ; A498
    ADC $0620,X                 ; A49B
    STA $0600,X                 ; A49E
    CLC                         ; A4A1
    ADC #$07                    ; A4A2
    CMP #$0E                    ; A4A4
    BCC B015_A4D6               ; A4A6
    LDA ObjAccelYHi,X           ; A4A8
    CLC                         ; A4AB
    ADC ObjHitTop2,X            ; A4AC
    STA ObjAccelYHi,X           ; A4AF
    JMP B015_A4C6               ; A4B2
B015_A4B5:
    LDA $0600,X                 ; A4B5
    ADC $0620,X                 ; A4B8
    STA $0600,X                 ; A4BB
    CLC                         ; A4BE
    ADC #$08                    ; A4BF
    CMP #$0E                    ; A4C1
    BCC B015_A4D6               ; A4C3
    CLC                         ; A4C5
B015_A4C6:
    LDA ObjAccelXLo,X           ; A4C6
    ADC ObjHitBottom2,X         ; A4C9
    STA ObjAccelXLo,X           ; A4CC
B015_A4CF:
    LDA ObjAccelXLo,X           ; A4CF
    CMP #$D8                    ; A4D2
    BCC B015_A4D9               ; A4D4
B015_A4D6:
    LSR ObjStepYHi,X            ; A4D6
B015_A4D9:
    RTS                         ; A4D9
AirWarDrawObjectFrame:
; palette/priority bits of the flags in A into $EC/$ED, sprite list pointer from ($E0)+Y into $12/$13, then DrawMetasprite
    AND #$0F                    ; A4DA
    TAX                         ; A4DC
    LDA B015_A503,X             ; A4DD
    STA SpriteAttrBits          ; A4E0
    LDA B015_A513,X             ; A4E2
    STA SpriteAttrBits+1        ; A4E5
    LDA (WorkVecX),Y            ; A4E7
    STA HitCenterY              ; A4E9
    INY                         ; A4EB
    LDA (WorkVecX),Y            ; A4EC
    STA HitCenterY+1            ; A4EE
    JMP DrawMetasprite          ; A4F0
; data region $02A4F3-$02A502 (unused): bank 015 $A4F3-$A502: 16-byte table nothing reads: -4 to -32 in steps of 4, then -8 to -64 in steps of 8 (signed bytes), just before the attribute tables $A503/$A513 of AirWarDrawObjectFrame; the same 16 bytes stand before the same tables in Aero Engine (bank 016 $A809), where nothing reads them either; no operand, data word or lo/hi immediate pair in banks 010-01F gives an address in $A4F3-$A502, and no recording reads it
    .byte $FC,$F8,$F4,$F0,$EC,$E8,$E4,$E0,$F8,$F0,$E8,$E0,$D8,$D0,$C8,$C0
B015_A503:
    .byte $00,$00
; data region $02A505-$02A505 (table): bank 015 $A505-$A505: entry 2 of the attribute-bits table $A503 (16 entries), read by LDA $A503,X at $A4DD in AirWarDrawObjectFrame with X = flags AND $0F
    .byte $00,$00,$40,$40,$40,$40,$80,$80,$80,$80,$C0,$C0,$C0,$C0
B015_A513:
    .byte $00,$01,$02,$03,$00,$01,$02,$03,$00,$01,$02,$03,$00,$01,$02,$03
B015_A523:
    .addr B015_A531             ; A523
    .addr B015_A527             ; A525
B015_A527:
    .addr B015_A8D8             ; A527
    .addr B015_A8DD             ; A529
    .addr B015_A8E6             ; A52B
    .addr B015_A8EF             ; A52D
B015_A52F:
    .byte $F8,$A8
B015_A531:
    .addr B015_A658             ; A531
    .addr B015_A669             ; A533
    .addr B015_A669             ; A535
    .addr B015_A669             ; A537
    .addr B015_A669             ; A539
    .addr B015_A69C             ; A53B
    .addr B015_A67A             ; A53D
    .addr B015_A67A             ; A53F
    .addr B015_A67A             ; A541
    .addr B015_A67A             ; A543
    .addr B015_A68B             ; A545
B015_A547:
    .addr B015_A575             ; A547
    .addr B015_A557             ; A549
    .addr B015_A56F             ; A54B
    .addr B015_A527             ; A54D
    .addr B015_A561             ; A54F
    .addr B015_A563             ; A551
    .addr B015_B2A6             ; A553
    .addr B015_A57D             ; A555
B015_A557:
; data region $02A557-$02A560 (table): bank 015 $A557-$A560: Air War: words of the frame list $A557 (type 1 of the shot type table $A547), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $58,$A9,$5D,$A9,$4F,$A9,$66,$A9,$4A,$A9
B015_A561:
; data region $02A561-$02A562 (table): bank 015 $A561-$A562: Air War: words of the frame list $A561 (type 4 of the shot type table $A547), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $6B,$A9
B015_A563:
; data region $02A563-$02A56E (table): bank 015 $A563-$A56E: Air War: words of the frame list $A563 (type 5 of the shot type table $A547), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $79,$A9,$7E,$A9,$70,$A9,$83,$A9,$8C,$A9,$95,$A9
B015_A56F:
; data region $02A56F-$02A570 (table): bank 015 $A56F-$A570: Air War: words of the frame list $A56F (type 2 of the shot type table $A547), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $9E,$A9
    .addr B015_A9A3             ; A571
; data region $02A573-$02A574 (table): bank 015 $A573-$A574: Air War: words of the frame list $A56F (type 2 of the shot type table $A547), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $A8,$A9
B015_A575:
; data region $02A575-$02A576 (table): bank 015 $A575-$A576: Air War: words of the frame list $A575 (type 0 of the shot type table $A547), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $B2,$A9,$BB,$A9
    .addr B015_A9C4             ; A579
    .byte $BB,$A9
B015_A57D:
    .addr B015_A8F8             ; A57D
    .addr B015_A8EF             ; A57F
    .addr B015_A8DD             ; A581
    .addr B015_A8E6             ; A583
B015_A585:
; data region $02A585-$02A586 (table): bank 015 $A585-$A586: Air War: words of the enemy type table $A585 (AirWarDrawEnemy $A3A6), each the frame list of one type (entry 0), read with the type number * 2
    .addr B015_A5D8             ; A585
    .addr B015_A6AD             ; A587
    .addr B015_A6AD             ; A589
    .addr B015_A6AD             ; A58B
    .addr B015_A6AD             ; A58D
    .addr B015_A6AD             ; A58F
    .addr B015_A6C5             ; A591
    .addr B015_A6C5             ; A593
    .addr B015_A6D1             ; A595
    .addr B015_A6D1             ; A597
    .addr B015_A6D1             ; A599
    .addr B015_A6E9             ; A59B
    .addr B015_A6F5             ; A59D
    .addr B015_A701             ; A59F
    .addr B015_A6CF             ; A5A1
    .addr B015_A5D5             ; A5A3
    .addr B015_A5D5             ; A5A5
    .addr B015_A5D5             ; A5A7
    .addr B015_A5D5             ; A5A9
    .addr B015_A5D5             ; A5AB
    .addr B015_A5D5             ; A5AD
    .addr B015_A5D5             ; A5AF
    .addr B015_A5D5             ; A5B1
    .addr B015_A5D5             ; A5B3
    .addr B015_A5D5             ; A5B5
    .addr B015_A5D5             ; A5B7
    .addr B015_A5D5             ; A5B9
    .addr B015_A5D5             ; A5BB
    .addr B015_A5D5             ; A5BD
    .addr B015_A5D5             ; A5BF
    .addr B015_A5D5             ; A5C1
    .addr B015_A5D5             ; A5C3
    .addr B015_A527             ; A5C5
    .addr B015_A5D5             ; A5C7
    .addr B015_A5D5             ; A5C9
    .addr B015_A5D5             ; A5CB
    .addr B015_A5D5             ; A5CD
    .addr B015_A5D5             ; A5CF
    .addr B015_A5D5             ; A5D1
    .addr B015_A5DA             ; A5D3
B015_A5D5:
    .addr B015_A5D7             ; A5D5
B015_A5D7:
    .byte $80
B015_A5D8:
; data region $02A5D8-$02A5D9 (table): bank 015 $A5D8-$A5D9: Air War: words of the frame list $A5D8 (type 0 of the enemy type table $A585), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $37,$A6
B015_A5DA:
    .byte $0C,$A6
; data region $02A5DC-$02A5DF (table): bank 015 $A5DC-$A5DF: Air War: words of the frame list $A5DA (type 39 of the enemy type table $A585), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $15,$A6,$1E,$A6
B015_A5E0:
    .addr B015_A5F6             ; A5E0
    .addr B015_A5F4             ; A5E2
    .addr B015_A5FE             ; A5E4
    .addr B015_A600             ; A5E6
    .addr B015_A602             ; A5E8
    .addr B015_A604             ; A5EA
    .addr B015_A606             ; A5EC
    .addr B015_A608             ; A5EE
    .addr B015_A60A             ; A5F0
    .addr B015_A52F             ; A5F2
B015_A5F4:
    .byte $AD,$A9
B015_A5F6:
    .byte $CD,$A9,$D2,$A9,$D7,$A9,$DC,$A9
B015_A5FE:
; data region $02A5FE-$02A5FF (table): bank 015 $A5FE-$A5FF: Air War: words of the frame list $A5FE (type 2 of the bullet type table $A5E0), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $E1,$A9
B015_A600:
    .byte $E6,$A9
B015_A602:
; data region $02A602-$02A603 (table): bank 015 $A602-$A603: Air War: words of the frame list $A602 (type 4 of the bullet type table $A5E0), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $EB,$A9
B015_A604:
; data region $02A604-$02A605 (table): bank 015 $A604-$A605: Air War: words of the frame list $A604 (type 5 of the bullet type table $A5E0), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $F4,$A9
B015_A606:
; data region $02A606-$02A607 (table): bank 015 $A606-$A607: Air War: words of the frame list $A606 (type 6 of the bullet type table $A5E0), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $FD,$A9
B015_A608:
; data region $02A608-$02A609 (table): bank 015 $A608-$A609: Air War: words of the frame list $A608 (type 7 of the bullet type table $A5E0), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $02,$AA
B015_A60A:
    .byte $37,$A6,$F8,$01,$00,$F8,$F8,$03,$00,$00,$80,$F8,$05,$00,$F8,$F8
    .byte $07,$00,$00,$80,$F8,$09,$00,$E8,$F8,$0B,$00,$F0,$F8,$0D,$00,$F8
    .byte $F8,$0F,$00,$00,$F8,$11,$00,$08,$F8,$13,$00,$10,$80,$F8,$15,$00
    .byte $E0,$F8,$17,$00,$E8,$F8,$19,$00,$F0,$F8,$1B,$00,$F8,$F8,$1D,$00
    .byte $08,$F8,$1F,$00,$10,$F8,$1B,$00,$18,$F8,$21,$00,$20,$80
B015_A658:
    .byte $F0,$23,$00,$F8,$F0,$25,$00,$00,$00,$27,$00,$F8,$00,$29,$00,$00
    .byte $80
B015_A669:
    .byte $F0,$2B,$00,$F8,$F0,$2D,$00,$00,$00,$2F,$00,$F8,$00,$31,$00,$00
    .byte $80
B015_A67A:
    .byte $F0,$2D,$40,$F8,$F0,$2B,$40,$00,$00,$31,$40,$F8,$00,$2F,$40,$00
    .byte $80
B015_A68B:
    .byte $F0,$25,$40,$F8,$F0,$23,$40,$00,$00,$29,$40,$F8,$00,$27,$40,$00
    .byte $80
B015_A69C:
    .byte $F0,$33,$00,$F8,$F0,$35,$00,$00,$00,$37,$00,$F8,$00,$39,$00,$00
    .byte $80
B015_A6AD:
    .addr B015_A703             ; A6AD
    .byte $0C,$A7,$15,$A7,$1E,$A7,$27,$A7,$30,$A7,$39,$A7,$42,$A7,$4B,$A7
    .byte $54,$A7,$5D,$A7,$66,$A7
B015_A6C5:
    .byte $6F,$A7,$78,$A7,$81,$A7,$8A,$A7
; data region $02A6CD-$02A6CE (table): bank 015 $A6CD-$A6CE: Air War: words of the frame list $A6C5 (type 6 of the enemy type table $A585), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $93,$A7
B015_A6CF:
; data region $02A6CF-$02A6D0 (table): bank 015 $A6CF-$A6D0: Air War: words of the frame list $A6CF (type 14 of the enemy type table $A585), each a sprite list pointer, read by AirWarDrawObjectFrame $A4DA (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $9C,$A7
B015_A6D1:
    .addr B015_A7A5             ; A6D1
    .addr B015_A7AE             ; A6D3
    .addr B015_A7B7             ; A6D5
    .addr B015_A7C0             ; A6D7
    .byte $C9,$A7,$D2,$A7,$DB,$A7,$E4,$A7,$ED,$A7
    .addr B015_A7F6             ; A6E3
    .addr B015_A7FF             ; A6E5
    .addr B015_A808             ; A6E7
B015_A6E9:
    .addr B015_A811             ; A6E9
    .byte $1A,$A8,$23,$A8,$11,$A8,$2C,$A8,$35,$A8
B015_A6F5:
    .byte $3E,$A8,$47,$A8,$50,$A8,$3E,$A8,$59,$A8,$62,$A8
B015_A701:
    .byte $6B,$A8
B015_A703:
    .byte $F8,$01,$00,$F8,$F8,$03,$00,$00,$80,$F8,$05,$00,$F8,$F8,$07,$00
    .byte $00,$80,$F8,$09,$00,$F8,$F8,$0B,$00,$00,$80,$F8,$0D,$00,$F8,$F8
    .byte $0F,$00,$00,$80,$F8,$11,$00,$F8,$F8,$13,$00,$00,$80,$F8,$15,$00
    .byte $F8,$F8,$17,$00,$00,$80,$F8,$03,$C0,$F8,$F8,$01,$C0,$00,$80,$F8
    .byte $17,$40,$F8,$F8,$15,$40,$00,$80,$F8,$13,$40,$F8,$F8,$11,$40,$00
    .byte $80,$F8,$0F,$C0,$F8,$F8,$0D,$C0,$00,$80,$F8,$13,$C0,$F8,$F8,$11
    .byte $C0,$00,$80,$F8,$17,$C0,$F8,$F8,$15,$C0,$00,$80,$F8,$29,$00,$F8
    .byte $F8,$2B,$00,$00,$80,$F8,$2D,$00,$F8,$F8,$2F,$00,$00,$80,$F8,$31
    .byte $00,$F8,$F8,$33,$00,$00,$80,$F8,$2F,$C0,$F8,$F8,$2D,$C0,$00,$80
; data region $02A793-$02A79B (sprite): bank 015 $A793-$A79B: Air War: sprite list $A793-$A79B (frame 4 of list $A6C5): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$2B,$C0,$F8,$F8,$29,$C0,$00,$80
; data region $02A79C-$02A7A3 (sprite): bank 015 $A79C-$A7A3: Air War: sprite list $A79C-$A7A4 (frame 0 of list $A6CF): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$3D,$00,$F8,$F8,$3F,$00,$00,$80
B015_A7A5:
    .byte $F8,$01,$00,$F8,$F8,$03,$00,$00,$80
B015_A7AE:
    .byte $F8,$05,$00,$F8,$F8,$07,$00,$00,$80
B015_A7B7:
    .byte $F8,$09,$00,$F8,$F8,$0B,$00,$00,$80
B015_A7C0:
    .byte $F8,$0D,$00,$F8,$F8,$0F,$00,$00,$80,$F8,$11,$00,$F8,$F8,$13,$00
    .byte $00,$80,$F8,$15,$00,$F8,$F8,$17,$00,$00,$80,$F8,$01,$80,$F8,$F8
    .byte $03,$80,$00,$80,$F8,$07,$C0,$F8,$F8,$05,$C0,$00,$80,$F8,$0B,$C0
    .byte $F8,$F8,$09,$C0,$00,$80
B015_A7F6:
    .byte $F8,$0F,$40,$F8,$F8,$0D,$40,$00,$80
B015_A7FF:
    .byte $F8,$0B,$40,$F8,$F8,$09,$40,$00,$80
B015_A808:
    .byte $F8,$07,$40,$F8,$F8,$05,$40,$00,$80
B015_A811:
    .byte $F8,$21,$00,$F8,$F8,$23,$00,$00,$80,$F8,$25,$00,$F8,$F8,$27,$00
    .byte $00,$80,$F8,$29,$00,$F8,$F8,$2B,$00,$00,$80,$F8,$2B,$40,$F8,$F8
    .byte $29,$40,$00,$80,$F8,$27,$40,$F8,$F8,$25,$40,$00,$80,$F8,$2D,$00
    .byte $F8,$F8,$2F,$00,$00,$80,$F8,$31,$00,$F8,$F8,$33,$00,$00,$80,$F8
    .byte $35,$00,$F8,$F8,$37,$00,$00,$80,$F8,$37,$40,$F8,$F8,$35,$40,$00
    .byte $80,$F8,$33,$40,$F8,$F8,$31,$40,$00,$80,$E0,$01,$00,$E4,$E0,$03
    .byte $00,$EC,$E0,$05,$00,$F4,$E0,$07,$00,$FC,$E0,$09,$00,$04,$E0,$0B
    .byte $00,$0C,$E0,$0D,$00,$14,$F0,$0F,$00,$E4,$F0,$11,$00,$EC,$F0,$13
    .byte $00,$F4,$F0,$15,$00,$FC,$F0,$17,$00,$04,$F0,$19,$00,$0C,$F0,$1B
    .byte $00,$14,$00,$1D,$00,$E4,$00,$1F,$00,$EC,$00,$21,$00,$F4,$00,$23
    .byte $00,$FC,$00,$25,$00,$04,$00,$27,$00,$0C,$00,$29,$00,$14,$10,$2B
    .byte $00,$E4,$10,$2D,$00,$EC,$10,$2F,$00,$F4,$10,$31,$00,$04,$10,$33
    .byte $00,$0C,$10,$35,$00,$14,$80
B015_A8D8:
    .byte $F8,$01,$00,$FC,$80
B015_A8DD:
    .byte $F8,$03,$00,$F8,$F8,$03,$40,$00,$80
B015_A8E6:
    .byte $F8,$05,$00,$F8,$F8,$05,$40,$00,$80
B015_A8EF:
    .byte $F8,$07,$00,$F8,$F8,$07,$40,$00,$80
B015_A8F8:
    .byte $F0,$09,$00,$F4,$F0,$0B,$00,$FC,$F0,$09,$40,$04,$00,$09,$80,$F4
    .byte $00,$0B,$80,$FC,$00,$09,$C0,$04,$80,$F8,$01,$00,$FC,$80,$F8,$03
    .byte $00,$F8,$F8,$03,$40,$00,$80,$F8,$05,$00,$F8,$F8,$05,$40,$00,$80
    .byte $F8,$07,$00,$F8,$F8,$07,$40,$00,$80,$F0,$09,$00,$F4,$F0,$0B,$00
    .byte $FC,$F0,$09,$40,$04,$00
; data region $02A93E-$02A949 (unused): bank 015 $A93E-$A949: end of a sprite list $A931-$A949 that no frame list holds (6 sprites of 4 bytes: Y offset, tile, attribute, X offset, and the $80 end byte, the format DrawMetasprite reads; the same shape as the list $A8F8 with tiles $0D/$0B/$0D in the bottom row): no data word, operand or lo/hi pair in bank 015 gives $A931, and no recording reads it
    .byte $0D,$40,$F4,$00,$0B,$80,$FC,$00,$0D,$00,$04,$80
; data region $02A94A-$02A94E (sprite): bank 015 $A94A-$A94E: Air War: sprite list $A94A-$A94E (frame 4 of list $A557): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$0F,$00,$FC,$80
; data region $02A94F-$02A957 (sprite): bank 015 $A94F-$A957: Air War: sprite list $A94F-$A957 (frame 2 of list $A557): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$11,$00,$F8,$F8,$13,$00,$00,$80
; data region $02A958-$02A95C (sprite): bank 015 $A958-$A95C: Air War: sprite list $A958-$A95C (frame 0 of list $A557): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$15,$00,$FC,$80
; data region $02A95D-$02A965 (sprite): bank 015 $A95D-$A965: Air War: sprite list $A95D-$A965 (frame 1 of list $A557): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$13,$40,$F8,$F8,$11,$40,$00,$80
; data region $02A966-$02A96A (sprite): bank 015 $A966-$A96A: Air War: sprite list $A966-$A96A (frame 3 of list $A557): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$0F,$40,$FC,$80
; data region $02A96B-$02A96F (sprite): bank 015 $A96B-$A96F: Air War: sprite list $A96B-$A96F (frame 0 of list $A561): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$17,$00,$FC,$80
; data region $02A970-$02A978 (sprite): bank 015 $A970-$A978: Air War: sprite list $A970-$A978 (frame 2 of list $A563): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$19,$00,$F8,$F8,$1B,$00,$00,$80
; data region $02A979-$02A97D (sprite): bank 015 $A979-$A97D: Air War: sprite list $A979-$A97D (frame 0 of list $A563): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$1D,$00,$FC,$80
; data region $02A97E-$02A982 (sprite): bank 015 $A97E-$A982: Air War: sprite list $A97E-$A982 (frame 1 of list $A563): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$1D,$80,$FC,$80
; data region $02A983-$02A98B (sprite): bank 015 $A983-$A98B: Air War: sprite list $A983-$A98B (frame 3 of list $A563): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$1B,$40,$F8,$F8,$19,$40,$00,$80
; data region $02A98C-$02A994 (sprite): bank 015 $A98C-$A994: Air War: sprite list $A98C-$A994 (frame 4 of list $A563): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$1F,$00,$F8,$F8,$21,$00,$00,$80
; data region $02A995-$02A99D (sprite): bank 015 $A995-$A99D: Air War: sprite list $A995-$A99D (frame 5 of list $A563): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$1B,$C0,$F8,$F8,$19,$C0,$00,$80
; data region $02A99E-$02A9A2 (sprite): bank 015 $A99E-$A9A2: Air War: sprite list $A99E-$A9A2 (frame 0 of list $A56F): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$27,$00,$FC,$80
B015_A9A3:
    .byte $F8,$29,$00,$FC,$80,$F8,$27,$40,$FC,$80,$F8,$2B,$00,$FC,$80,$F8
    .byte $2D,$00,$F8,$F8,$2D,$40,$00,$80,$F8,$2F,$00,$F8,$F8,$2F,$40,$00
    .byte $80
B015_A9C4:
    .byte $F8,$31,$00,$F8,$F8,$31,$40,$00,$80,$F8,$33,$00,$FC,$80,$F8,$33
    .byte $40,$FC,$80,$F8,$33,$C0,$FC,$80,$F8,$35,$40,$FC,$80,$F8,$37,$00
    .byte $FC,$80,$F8,$39,$00,$FC,$80
; data region $02A9EB-$02A9F3 (sprite): bank 015 $A9EB-$A9F3: Air War: sprite list $A9EB-$A9F3 (frame 0 of list $A602): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$3B,$00,$F8,$F8,$3B,$40,$00,$80
; data region $02A9F4-$02A9FC (sprite): bank 015 $A9F4-$A9FC: Air War: sprite list $A9F4-$A9FC (frame 0 of list $A604): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$3B,$00,$F8,$F8,$3B,$40,$00,$80
; data region $02A9FD-$02AA01 (sprite): bank 015 $A9FD-$AA01: Air War: sprite list $A9FD-$AA01 (frame 0 of list $A606): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$3D,$00,$FC,$80
; data region $02AA02-$02AA06 (sprite): bank 015 $AA02-$AA06: Air War: sprite list $AA02-$AA06 (frame 0 of list $A608): 1 sprite of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$3F,$00,$FC,$80
B015_AA07:
    .addr B015_AA0B             ; AA07
    .addr B015_AB7B             ; AA09
B015_AA0B:
    LDA ShooterPlayerFlags,X    ; AA0B
    AND #$20                    ; AA0D
    BEQ B015_AA12               ; AA0F
    RTS                         ; AA11
B015_AA12:
    LDY PlayerMoveSpeed         ; AA12
    LDA PadHeld1                ; AA14
    AND #$03                    ; AA16
    ASL A                       ; AA18
    TAX                         ; AA19
    LDA B015_AA4E,X             ; AA1A
    STA WorkVecX                ; AA1D
    LDA B015_AA4E+1,X           ; AA1F
    STA WorkVecX+1              ; AA22
    JSR JmpE0                   ; AA24
    LDA PadHeld1                ; AA27
    LSR A                       ; AA29
    LSR A                       ; AA2A
    AND #$03                    ; AA2B
    ASL A                       ; AA2D
    TAX                         ; AA2E
    LDA B015_AA56,X             ; AA2F
    STA WorkVecX                ; AA32
    LDA B015_AA56+1,X           ; AA34
    STA WorkVecX+1              ; AA37
    JSR JmpE0                   ; AA39
    LDA PadPressed1             ; AA3C
    AND #$80                    ; AA3E
    BEQ B015_AA4A               ; AA40
    LDA #$13                    ; AA42
    STA SndRequest              ; AA44
    JSR AirWarFireShots         ; AA47
B015_AA4A:
    JSR AirWarUpdateInvincibility; AA4A
    RTS                         ; AA4D
B015_AA4E:
; data region $02AA4E-$02AA4E (table): bank 015 $AA4E: low byte of word 0 ($AA5E) of the four-word jump table $AA4E, read by LDA $AA4E,X at $AA1A (high byte by the LDA at $AA1F, then JSR JmpE0) with X = (PadHeld1 AND 3) * 2, the left/right bits; a traced run of Air War reads it there with X = 0
    .addr B015_AA5E             ; AA4E
    .addr B015_AA6C             ; AA50
    .addr B015_AA8B             ; AA52
; data region $02AA54-$02AA55 (table): bank 015 $AA54-$AA55: entry 3 ($AA5E, Left and Right both held) of the word table $AA4E, read by LDA $AA4E,X / $AA4F,X at $AA1A/$AA1F with X = (PadHeld1 AND 3) * 2, then JSR JmpE0
    .addr B015_AA5E             ; AA54
B015_AA56:
    .addr B015_B2A6             ; AA56
    .addr B015_AAA0             ; AA58
    .addr B015_AAAF             ; AA5A
; data region $02AA5C-$02AA5D (table): bank 015 $AA5C-$AA5D: entry 3 ($B2A6, Up and Down both held) of the word table $AA56, read by LDA $AA56,X / $AA57,X at $AA2F/$AA34 with X = (PadHeld1 / 4 AND 3) * 2, then JSR JmpE0
    .addr B015_B2A6             ; AA5C
B015_AA5E:
    LDA ShooterPlayerFrame      ; AA5E
    CMP #$05                    ; AA60
    BEQ B015_AA6B               ; AA62
    BCS B015_AA69               ; AA64
    INC ShooterPlayerFrame      ; AA66
    RTS                         ; AA68
B015_AA69:
    DEC ShooterPlayerFrame      ; AA69
B015_AA6B:
    RTS                         ; AA6B
B015_AA6C:
    LDA ShooterPlayerX          ; AA6C
    SEC                         ; AA6E
    ADC B015_AA83,Y             ; AA6F
    CMP #$F4                    ; AA72
    BCC B015_AA78               ; AA74
    LDA #$F4                    ; AA76
B015_AA78:
    STA ShooterPlayerX          ; AA78
    LDA ShooterPlayerFrame      ; AA7A
    CMP #$0A                    ; AA7C
    BEQ B015_AA82               ; AA7E
    INC ShooterPlayerFrame      ; AA80
B015_AA82:
    RTS                         ; AA82
B015_AA83:
; data region $02AA83-$02AA84 (unused): bank 015 $AA83-$AA84: entries 0 and 1 ($01, $02) of the 8-byte step table $AA83 ($01-$05, $04, $03, $02), read by ADC/SBC $AA83,Y at $AA6F/$AA8E/$AAA3/$AAB2 with Y = PlayerMoveSpeed $D2; the only store to $D2 in banks 010-01F is STA $D2 at $F9FA after LDA #$02 (no zero-page indexed store has a base that reaches it with a slot index), so Y is always 2 and only entry 2 ($AA85) is read
    .byte $01,$02,$03
; data region $02AA86-$02AA8A (unused): bank 015 $AA86-$AA8A: entries 3-7 ($04, $05, $04, $03, $02) of the 8-byte step table $AA83, read by ADC/SBC $AA83,Y at $AA6F/$AA8E/$AAA3/$AAB2 with Y = PlayerMoveSpeed $D2; never read: the only store to $D2 in banks 010-01F is STA $D2 at $F9FA after LDA #$02 (see the line for $02AA83), so Y is always 2 and only entry 2 ($AA85) is read; no recording read them
    .byte $04,$05,$04,$03,$02
B015_AA8B:
    LDA ShooterPlayerX          ; AA8B
    CLC                         ; AA8D
    SBC B015_AA83,Y             ; AA8E
    CMP #$0C                    ; AA91
    BCS B015_AA97               ; AA93
    LDA #$0C                    ; AA95
B015_AA97:
    STA ShooterPlayerX          ; AA97
    LDA ShooterPlayerFrame      ; AA99
    BEQ B015_AA9F               ; AA9B
    DEC ShooterPlayerFrame      ; AA9D
B015_AA9F:
    RTS                         ; AA9F
B015_AAA0:
    LDA ShooterPlayerY          ; AAA0
    SEC                         ; AAA2
    ADC B015_AA83,Y             ; AAA3
    CMP #$C7                    ; AAA6
    BCC B015_AAAC               ; AAA8
    LDA #$C7                    ; AAAA
B015_AAAC:
    STA ShooterPlayerY          ; AAAC
    RTS                         ; AAAE
B015_AAAF:
    LDA ShooterPlayerY          ; AAAF
    CLC                         ; AAB1
    SBC B015_AA83,Y             ; AAB2
    CMP #$30                    ; AAB5
    BCS B015_AABB               ; AAB7
    LDA #$30                    ; AAB9
B015_AABB:
    STA ShooterPlayerY          ; AABB
    RTS                         ; AABD
B015_AABE:
; data region $02AABE-$02AABE (table): bank 015 $AABE: entry 0 (1 shot, power 0) of the three-byte shot-count table $AABE, read by LDA $AABE,Y at $AAC3 and LDX $AABE,Y at $AACE in AirWarFireShots with Y = ShotPower $D9 (0-2: cleared at $FA0A/$FA11, INC at $B80C only while it is not 2); a traced run of Air War reads it at both with Y = 0
    .byte $01,$02
; data region $02AAC0-$02AAC0 (table): bank 015 $AAC0-$AAC0: entry 2 (3 shots, power 2) of the shot-count table $AABE, read by LDA/LDX $AABE,Y at $AAC3/$AACE in AirWarFireShots with Y = ShotPower
    .byte $03
AirWarFireShots:
; FindFreeShotSlots for 1-3 shots by power $D9 and starts each one (AirWarSetShotStart, AirWarGetShotSpeed)
    LDY ShotPower               ; AAC1
    LDA B015_AABE,Y             ; AAC3
    JSR FindFreeShotSlots       ; AAC6
    BPL B015_AACC               ; AAC9
    RTS                         ; AACB
B015_AACC:
    LDY ShotPower               ; AACC
    LDX B015_AABE,Y             ; AACE
B015_AAD1:
    LDY $0683,X                 ; AAD1
    LDA #$9E                    ; AAD4
    STA a:ObjRecord,Y           ; AAD6
    LDA #$02                    ; AAD9
    STA ShotType,Y              ; AADB
    JSR AirWarSetShotStart      ; AADE
    JSR AirWarGetShotSpeed      ; AAE1
    LDA WorkVecX                ; AAE4
    STA ObjAnimSet,Y            ; AAE6
    LDA WorkVecX+1              ; AAE9
    STA ObjDispX,Y              ; AAEB
    DEX                         ; AAEE
    BNE B015_AAD1               ; AAEF
    RTS                         ; AAF1
AirWarGetShotSpeed:
; $E0/$E1 = shot speed: straight up ($F6) below power 2, else a spread from the tables at $AB0C/$AB10
    LDA ShotPower               ; AAF2
    CMP #$02                    ; AAF4
    BCS B015_AB01               ; AAF6
    LDA #<LF600                 ; AAF8
    STA WorkVecX                ; AAFA
    LDA #>LF600                 ; AAFC
    STA WorkVecX+1              ; AAFE
    RTS                         ; AB00
B015_AB01:
    LDA B015_AB0C,X             ; AB01
    STA WorkVecX                ; AB04
    LDA B015_AB10,X             ; AB06
    STA WorkVecX+1              ; AB09
    RTS                         ; AB0B
B015_AB0C:
; data region $02AB0C-$02AB13 (table): bank 015 $AB0C-$AB13: the two 4-byte tables $AB0C and $AB10, read by LDA $AB0C,X / LDA $AB10,X at $AB01/$AB06 (shot speeds into WorkVecX)
    .byte $00,$02,$00,$FE
B015_AB10:
    .byte $00,$F7,$F6,$F7
AirWarSetShotStart:
; jump table on power $D9: frame and start position of a shot at the player
    LDA ShotPower               ; AB14
    JSR JumpTableY              ; AB16
    .word AirWarShotStartSingle ; AB19
    .word AirWarShotStartDouble ; AB1B
; data region $02AB1D-$02AB1E (table): bank 015 $AB1D-$AB1E: entry 2 (AirWarShotStartSpread) of the JumpTableY table after JSR JumpTableY at $AB16 in AirWarSetShotStart, indexed by ShotPower (0-2; INC ShotPower at $B80C stops at 2)
    .word AirWarShotStartSpread ; AB1D
AirWarShotStartSingle:
; power 0: frame from $AB6F, X = player X, Y = player Y - 8
    LDA B015_AB6F,X             ; AB1F
    STA ShotFrame,Y             ; AB22
    LDA ShooterPlayerX          ; AB25
    STA ShotX,Y                 ; AB27
    LDA ShooterPlayerY          ; AB2A
    SEC                         ; AB2C
    SBC #$08                    ; AB2D
    STA ObjXFrac,Y              ; AB2F
    RTS                         ; AB32
AirWarShotStartDouble:
; power 1: alternates X = player X + 8 / - 8 ($DA), Y = player Y - 8
    INC ShotAlternate           ; AB33
    LDA B015_AB73,X             ; AB35
    STA ShotFrame,Y             ; AB38
    LDA ShooterPlayerY          ; AB3B
    SEC                         ; AB3D
    SBC #$08                    ; AB3E
    STA ObjXFrac,Y              ; AB40
    LDA ShotAlternate           ; AB43
    AND #$01                    ; AB45
    BNE B015_AB52               ; AB47
    LDA ShooterPlayerX          ; AB49
    CLC                         ; AB4B
    ADC #$08                    ; AB4C
    STA ShotX,Y                 ; AB4E
    RTS                         ; AB51
B015_AB52:
    LDA ShooterPlayerX          ; AB52
    SEC                         ; AB54
    SBC #$08                    ; AB55
    STA ShotX,Y                 ; AB57
    RTS                         ; AB5A
AirWarShotStartSpread:
; power 2: frame from $AB77, X = player X, Y = player Y - 8
    LDA B015_AB77,X             ; AB5B
    STA ShotFrame,Y             ; AB5E
    LDA ShooterPlayerX          ; AB61
    STA ShotX,Y                 ; AB63
    LDA ShooterPlayerY          ; AB66
    SEC                         ; AB68
    SBC #$08                    ; AB69
    STA ObjXFrac,Y              ; AB6B
    RTS                         ; AB6E
B015_AB6F:
; data region $02AB6F-$02AB6F (table): bank 015 $AB6F-$AB6F: entry 0 of the 4-byte frame table $AB6F, read by LDA $AB6F,X at $AB1F in AirWarShotStartSingle
    .byte $01,$01
; data region $02AB71-$02AB73 (table): bank 015 $AB71-$AB73: entries 2-3 of the frame table $AB6F (read by LDA $AB6F,X at $AB1F) and entry 0 of the 4-byte table $AB73 (read by LDA $AB73,X at $AB35)
    .byte $01,$01
B015_AB73:
    .byte $01,$01,$01
; data region $02AB76-$02AB7A (table): bank 015 $AB76-$AB7A: entry 3 of the table $AB73 (read by LDA $AB73,X at $AB35) and the 4-byte table $AB77 (read by LDA $AB77,X at $AB5B)
    .byte $01
B015_AB77:
    .byte $00,$02,$01,$00
B015_AB7B:
    INC InvincibleTimer,X       ; AB7B
    LDA InvincibleTimer,X       ; AB7D
    LSR A                       ; AB7F
    LSR A                       ; AB80
    LSR A                       ; AB81
    LSR A                       ; AB82
    STA ShooterPlayerFrame,X    ; AB83
    CMP #$04                    ; AB85
    BNE B015_ABAB               ; AB87
    STA ShooterPlayerFlags,X    ; AB89
    CPX #$00                    ; AB8B
    BNE B015_ABA1               ; AB8D
    DEC $0663                   ; AB8F
    BMI B015_ABA2               ; AB92
    JSR InitShooterPlayer       ; AB94
    LDA ShooterPlayerFlags      ; AB97
    ORA #$40                    ; AB99
    STA ShooterPlayerFlags      ; AB9B
    LDA #$80                    ; AB9D
    STA InvincibleTimer         ; AB9F
B015_ABA1:
    RTS                         ; ABA1
B015_ABA2:
    LDA #$00                    ; ABA2
    STA $066B                   ; ABA4
    JSR AirWarSpawnGameOver     ; ABA7
B015_ABAA:
    RTS                         ; ABAA
B015_ABAB:
    CPX #$00                    ; ABAB
    BNE B015_ABAA               ; ABAD
    LDY #$0F                    ; ABAF
B015_ABB1:
    LDA a:ObjRecord,Y           ; ABB1
    BPL B015_ABBA               ; ABB4
    DEY                         ; ABB6
    BPL B015_ABB1               ; ABB7
    RTS                         ; ABB9
B015_ABBA:
    LDA #$01                    ; ABBA
    JSR AirWarGetRandomOffset   ; ABBC
    LDA WorkVecX                ; ABBF
    CLC                         ; ABC1
    ADC ShooterPlayerX          ; ABC2
    STA ShotX,Y                 ; ABC4
    LDA #$00                    ; ABC7
    STA ShotFrame,Y             ; ABC9
    STA ObjFlags,Y              ; ABCC
    ADC WorkVecX+1              ; ABCF
    BNE B015_ABEF               ; ABD1
    LDA WorkVecY                ; ABD3
    CLC                         ; ABD5
    ADC ShooterPlayerY          ; ABD6
    STA ObjXFrac,Y              ; ABD8
    LDA #$00                    ; ABDB
    ADC WorkVecY+1              ; ABDD
    BNE B015_ABEF               ; ABDF
    LDA ShooterFrameCount       ; ABE1
    AND #$01                    ; ABE3
    ORA #$AE                    ; ABE5
    STA a:ObjRecord,Y           ; ABE7
    LDA #$07                    ; ABEA
    STA ShotType,Y              ; ABEC
B015_ABEF:
    RTS                         ; ABEF
AirWarGetRandomOffset:
; $E0/$E1 and $E2/$E3 = signed random offsets from the table at $FED8 (indices $0641/$0642), halved A+1 times
    STA ShooterLoopCount        ; ABF0
    LDA #$D8                    ; ABF2
    CLC                         ; ABF4
    ADC $0642                   ; ABF5
    STA WorkVecX                ; ABF8
    LDA #$FE                    ; ABFA
    STA WorkVecX+1              ; ABFC
    LDA (WorkVecX),Y            ; ABFE
    STA WorkVecY                ; AC00
    LDA #$D8                    ; AC02
    CLC                         ; AC04
    ADC $0641                   ; AC05
    STA WorkVecX                ; AC08
    LDA (WorkVecX),Y            ; AC0A
    STA WorkVecX                ; AC0C
    LDA #$00                    ; AC0E
    STA WorkVecX+1              ; AC10
    STA WorkVecY+1              ; AC12
B015_AC14:
    LDA WorkVecX                ; AC14
    CMP #$80                    ; AC16
    ROR A                       ; AC18
    STA WorkVecX                ; AC19
    LDA WorkVecY                ; AC1B
    CMP #$80                    ; AC1D
    ROR A                       ; AC1F
    STA WorkVecY                ; AC20
    DEC ShooterLoopCount        ; AC22
    BPL B015_AC14               ; AC24
    LDA WorkVecX                ; AC26
    BPL B015_AC2C               ; AC28
    DEC WorkVecX+1              ; AC2A
B015_AC2C:
    LDA WorkVecY                ; AC2C
    BPL B015_AC32               ; AC2E
    DEC WorkVecY+1              ; AC30
B015_AC32:
    RTS                         ; AC32
AirWarSpawnGameOver:
; lives $0663 ran out: player off ($98 >>= 1), bullet slot 0 = type 8 at X $80, Y $80, at rest
    LSR ShooterPlayerFlags      ; AC33
    LDY #$00                    ; AC35
    LDA #$8A                    ; AC37
    STA ObjStepYHi,Y            ; AC39
    LDA #$08                    ; AC3C
    STA ObjStepXLo,Y            ; AC3E
    LDA #$80                    ; AC41
    STA ObjAccelXLo,Y           ; AC43
    STA $0600,Y                 ; AC46
    LDA #$00                    ; AC49
    STA ObjAccelYFrac,Y         ; AC4B
    STA ObjAccelYHi,Y           ; AC4E
    STA ObjHitTop2,Y            ; AC51
    STA ObjHitBottom2,Y         ; AC54
    STA ObjClearMark,Y          ; AC57
    STA $0610,Y                 ; AC5A
    STA $0620,Y                 ; AC5D
    STA $0630,Y                 ; AC60
    RTS                         ; AC63
B015_AC64:
; data region $02AC64-$02AC64 (table): bank 015 $AC64: low byte of entry 0 ($AC74) of the Air War shot handler table $AC64 (8 words), read by LDA $AC64,Y at $A2BA in AirWarRunShot with Y = ShotType,X * 2 (high byte $AC65 by the LDA at $A2BF, then JMP ($00E0)); the handler $AC74 runs in recordings and no other entry or operand gives $AC74, so entry 0 is read
    .addr B015_AC74             ; AC64
    .addr B015_AC87             ; AC66
    .addr B015_AC87             ; AC68
    .addr B015_AC87             ; AC6A
    .addr B015_AC87             ; AC6C
    .addr B015_AC87             ; AC6E
    .addr B015_AC87             ; AC70
    .addr B015_AC88             ; AC72
B015_AC74:
    LDA ObjRecord,X             ; AC74
    ORA #$2C                    ; AC76
    STA ObjRecord,X             ; AC78
    INC ShotFrame,X             ; AC7A
    LDA ShotFrame,X             ; AC7D
    CMP #$04                    ; AC80
    BNE B015_AC86               ; AC82
    STA ObjRecord,X             ; AC84
B015_AC86:
    RTS                         ; AC86
B015_AC87:
    RTS                         ; AC87
B015_AC88:
    INC ObjFlags,X              ; AC88
    LDA ObjFlags,X              ; AC8B
    CMP #$08                    ; AC8E
    BEQ B015_AC97               ; AC90
    LSR A                       ; AC92
    STA ShotFrame,X             ; AC93
    RTS                         ; AC96
B015_AC97:
    LSR ObjRecord,X             ; AC97
    RTS                         ; AC99
B015_AC9A:
; data region $02AC9A-$02AC9A (table): bank 015 $AC9A: low byte of entry 0 ($ACEA, a lone RTS) of the Air War enemy handler table $AC9A, read by LDA $AC9A,Y at $A38A in AirWarRunEnemy with Y = 2 * enemy type; the high byte is the table line at $02AC9B, read by the next LDA at $A38F; certain: the instruction pair and the table base; not shown: that an enemy of type 0 is ever run (no recording executes $ACEA)
    .byte $EA
B015_AC9B:
; data region $02AC9B-$02AC9B (table): bank 015 $AC9B-$AC9B: high byte of entry 0 ($ACEA) of the enemy handler table $AC9A, read by LDA $AC9A,Y / $AC9B,Y at $A38A/$A38F in AirWarRunEnemy with Y = 2 * enemy type, then JMP ($00E0)
    .byte $AC
    .addr B015_ACEB             ; AC9C
    .byte $EC,$AC,$1E,$AE,$2C,$AE,$7F,$AE,$D2,$AE,$31,$AF,$55,$AF
    .addr B015_AFBF             ; ACAC
    .addr B015_AFBF             ; ACAE
    .byte $8B,$B0,$8B,$B0,$93,$B0,$5A,$B2,$5A,$B2,$5A,$B2,$EA,$AC,$EA,$AC
    .byte $EA,$AC,$EA,$AC,$EA,$AC,$EA,$AC,$EA,$AC,$EA,$AC,$EA,$AC,$EA,$AC
    .byte $EA,$AC,$EA,$AC,$EA,$AC,$EA,$AC,$EA,$AC
    .addr B015_B25B             ; ACDA
    .addr B015_B268             ; ACDC
    .byte $A6,$B2,$A6,$B2,$A6,$B2,$A6,$B2,$A6,$B2,$C1,$B2
; data region $02ACEA-$02ACEA (code): bank 015 $ACEA-$ACEA: RTS: the handler of enemy types 0 and 17-31 (their entries in the enemy handler table $AC9A, JMP ($00E0) at $A394)
    RTS                         ; ACEA
B015_ACEB:
    RTS                         ; ACEB
    LDA ObjShooterByte46,X      ; ACEC
    JSR JumpTableY              ; ACEF
    .word AirWarEnemy2Place     ; ACF2
    .word AirWarEnemy2Turn      ; ACF4
    .word AirWarEnemy2Fly       ; ACF6
AirWarEnemy2Place:
; enemy type 2, phase 0: next phase, then a start position and direction by spawn column (X / 16, jump table)
    INC ObjShooterByte46,X      ; ACF8
    LDA ObjSpeedXHi,X           ; ACFB
    LSR A                       ; ACFE
    LSR A                       ; ACFF
    LSR A                       ; AD00
    LSR A                       ; AD01
    JSR JumpTableY              ; AD02
    .word AirWarEnemy2Start0    ; AD05
    .word AirWarEnemy2Start1    ; AD07
    .word AirWarEnemy2Start2    ; AD09
    .word AirWarEnemy2Start3    ; AD0B
    .word AirWarEnemy2Start4    ; AD0D
    .word AirWarEnemy2Start5    ; AD0F
    .word AirWarEnemy2Start6    ; AD11
    .word AirWarEnemy2Start7    ; AD13
    .word AirWarEnemy2Start8    ; AD15
    .word AirWarEnemy2Start9    ; AD17
    .word AirWarEnemy2Start10   ; AD19
    .word AirWarEnemy2Start11   ; AD1B
AirWarEnemy2Start0:
; X $10, Y $80, direction $00
    LDA #$10                    ; AD1D
    STA ObjSpeedXHi,X           ; AD1F
    LDA #$80                    ; AD22
    STA ObjHitBy,X              ; AD24
    LDA #$00                    ; AD27
    STA ObjSpriteAttr,X         ; AD29
    STA ObjProBank,X            ; AD2C
    RTS                         ; AD2F
AirWarEnemy2Start1:
; X $80, Y $D4, direction $20
    LDA #$80                    ; AD30
    STA ObjSpeedXHi,X           ; AD32
    LDA #$D4                    ; AD35
    STA ObjHitBy,X              ; AD37
    LDA #$20                    ; AD3A
    STA ObjSpriteAttr,X         ; AD3C
    STA ObjProBank,X            ; AD3F
    RTS                         ; AD42
AirWarEnemy2Start2:
; X $F8, Y $80, direction $40
    LDA #$F8                    ; AD43
    STA ObjSpeedXHi,X           ; AD45
    LDA #$80                    ; AD48
    STA ObjHitBy,X              ; AD4A
    LDA #$40                    ; AD4D
    STA ObjSpriteAttr,X         ; AD4F
    STA ObjProBank,X            ; AD52
    RTS                         ; AD55
AirWarEnemy2Start3:
; X $80, Y $08, direction $60
    LDA #$80                    ; AD56
    STA ObjSpeedXHi,X           ; AD58
    LDA #$08                    ; AD5B
    STA ObjHitBy,X              ; AD5D
    LDA #$60                    ; AD60
    STA ObjSpriteAttr,X         ; AD62
    STA ObjProBank,X            ; AD65
    RTS                         ; AD68
AirWarEnemy2Start4:
; X $50, Y $80, direction $00
    LDA #$50                    ; AD69
    STA ObjSpeedXHi,X           ; AD6B
    LDA #$80                    ; AD6E
    STA ObjHitBy,X              ; AD70
    LDA #$00                    ; AD73
    STA ObjSpriteAttr,X         ; AD75
    STA ObjProBank,X            ; AD78
    RTS                         ; AD7B
AirWarEnemy2Start5:
; X $80, Y $B0, direction $20
    LDA #$80                    ; AD7C
    STA ObjSpeedXHi,X           ; AD7E
    LDA #$B0                    ; AD81
    STA ObjHitBy,X              ; AD83
    LDA #$20                    ; AD86
    STA ObjSpriteAttr,X         ; AD88
    STA ObjProBank,X            ; AD8B
    RTS                         ; AD8E
AirWarEnemy2Start6:
; X $B0, Y $80, direction $40
    LDA #$B0                    ; AD8F
    STA ObjSpeedXHi,X           ; AD91
    LDA #$80                    ; AD94
    STA ObjHitBy,X              ; AD96
    LDA #$40                    ; AD99
    STA ObjSpriteAttr,X         ; AD9B
    STA ObjProBank,X            ; AD9E
    RTS                         ; ADA1
AirWarEnemy2Start7:
; X $80, Y $40, direction $60
    LDA #$80                    ; ADA2
    STA ObjSpeedXHi,X           ; ADA4
    LDA #$40                    ; ADA7
    STA ObjHitBy,X              ; ADA9
    LDA #$60                    ; ADAC
    STA ObjSpriteAttr,X         ; ADAE
    STA ObjProBank,X            ; ADB1
    RTS                         ; ADB4
AirWarEnemy2Start8:
; X $60, Y $80, direction $40
    LDA #$60                    ; ADB5
    STA ObjSpeedXHi,X           ; ADB7
    LDA #$80                    ; ADBA
    STA ObjHitBy,X              ; ADBC
    LDA #$40                    ; ADBF
    STA ObjSpriteAttr,X         ; ADC1
    STA ObjProBank,X            ; ADC4
    RTS                         ; ADC7
AirWarEnemy2Start9:
; X $80, Y $80, direction $40
    LDA #$80                    ; ADC8
    STA ObjSpeedXHi,X           ; ADCA
    LDA #$80                    ; ADCD
    STA ObjHitBy,X              ; ADCF
    LDA #$40                    ; ADD2
    STA ObjSpriteAttr,X         ; ADD4
    STA ObjProBank,X            ; ADD7
    RTS                         ; ADDA
AirWarEnemy2Start10:
; X $A0, Y $80, direction $40
    LDA #$A0                    ; ADDB
    STA ObjSpeedXHi,X           ; ADDD
    LDA #$80                    ; ADE0
    STA ObjHitBy,X              ; ADE2
    LDA #$40                    ; ADE5
    STA ObjSpriteAttr,X         ; ADE7
    STA ObjProBank,X            ; ADEA
    RTS                         ; ADED
AirWarEnemy2Start11:
; X $C0, Y $80, direction $40
    LDA #$C0                    ; ADEE
    STA ObjSpeedXHi,X           ; ADF0
    LDA #$80                    ; ADF3
    STA ObjHitBy,X              ; ADF5
    LDA #$40                    ; ADF8
    STA ObjSpriteAttr,X         ; ADFA
    STA ObjProBank,X            ; ADFD
    RTS                         ; AE00
AirWarEnemy2Turn:
; phase 1: speed 2 along direction $0560, turning one step per frame until it equals $0550, then speed 1 and next phase
    LDY #$02                    ; AE01
    JSR SetEnemyVelocity        ; AE03
    INC ObjSpriteAttr,X         ; AE06
    JSR SetEnemyFrameDiv10      ; AE09
    LDA ObjSpriteAttr,X         ; AE0C
    CMP ObjProBank,X            ; AE0F
    BNE B015_AE1C               ; AE12
    LDY #$01                    ; AE14
    JSR SetEnemyVelocity        ; AE16
    INC ObjShooterByte46,X      ; AE19
B015_AE1C:
    RTS                         ; AE1C
AirWarEnemy2Fly:
; phase 2: RTS (keeps its velocity)
    RTS                         ; AE1D
    LDA #$02                    ; AE1E
    JSR SteerTowardPlayer       ; AE20
    LDY #$01                    ; AE23
    JSR SetEnemyVelocity        ; AE25
    JSR SetEnemyFrameDiv10      ; AE28
    RTS                         ; AE2B
; data region $02AE2C-$02AE2C (code): bank 015 $AE2C: opcode of JSR $DE63, the first instruction of the enemy handler $AE2C (entry 4, word at $ACA2, of the enemy handler table $AC9A; AirWarRunEnemy jumps through it at $A394); the rest is the code region at $02AE2D; its CPU-read flag alone is the discarded read after the RTS at $AE2B
    JSR SetEnemyFrameDiv10      ; AE2C
    LDY ObjShooterByte46,X      ; AE2F
    BEQ B015_AE38               ; AE32
    DEY                         ; AE34
    BEQ B015_AE52               ; AE35
    RTS                         ; AE37
B015_AE38:
    LDA ObjSpeedXHi,X           ; AE38
    BPL B015_AE3E               ; AE3B
    RTS                         ; AE3D
B015_AE3E:
    INC ObjShooterByte46,X      ; AE3E
    LDA ObjHitBy,X              ; AE41
    BPL B015_AE4C               ; AE44
    LDA #$FF                    ; AE46
    STA ObjProBank,X            ; AE48
    RTS                         ; AE4B
B015_AE4C:
    LDA #$01                    ; AE4C
    STA ObjProBank,X            ; AE4E
    RTS                         ; AE51
B015_AE52:
    LDY #$04                    ; AE52
    JSR SetEnemyVelocity        ; AE54
    LDA ObjSpriteAttr,X         ; AE57
    CLC                         ; AE5A
    ADC ObjProBank,X            ; AE5B
    STA ObjSpriteAttr,X         ; AE5E
    LDA ObjSpeedXHi,X           ; AE61
    BPL B015_AE7E               ; AE64
    INC ObjShooterByte46,X      ; AE66
    LDA #$00                    ; AE69
    STA ObjParent,X             ; AE6B
    STA ObjAnimListLo,X         ; AE6E
    STA ObjHandlerLo,X          ; AE71
    LDA #$02                    ; AE74
    STA ObjAngle,X              ; AE76
    LDA #$20                    ; AE79
    STA ObjSpriteAttr,X         ; AE7B
B015_AE7E:
    RTS                         ; AE7E
    JSR SetEnemyFrameDiv10      ; AE7F
    LDY ObjShooterByte46,X      ; AE82
    BEQ B015_AE8B               ; AE85
    DEY                         ; AE87
    BEQ B015_AEA5               ; AE88
    RTS                         ; AE8A
B015_AE8B:
    LDA ObjSpeedXHi,X           ; AE8B
    BMI B015_AE91               ; AE8E
    RTS                         ; AE90
B015_AE91:
    INC ObjShooterByte46,X      ; AE91
    LDA ObjHitBy,X              ; AE94
    BMI B015_AE9F               ; AE97
    LDA #$FF                    ; AE99
    STA ObjProBank,X            ; AE9B
    RTS                         ; AE9E
B015_AE9F:
    LDA #$01                    ; AE9F
    STA ObjProBank,X            ; AEA1
    RTS                         ; AEA4
B015_AEA5:
    LDY #$04                    ; AEA5
    JSR SetEnemyVelocity        ; AEA7
    LDA ObjSpriteAttr,X         ; AEAA
    CLC                         ; AEAD
    ADC ObjProBank,X            ; AEAE
    STA ObjSpriteAttr,X         ; AEB1
    LDA ObjSpeedXHi,X           ; AEB4
    BMI B015_AE7E               ; AEB7
    INC ObjShooterByte46,X      ; AEB9
    LDA #$00                    ; AEBC
    STA ObjParent,X             ; AEBE
    STA ObjAnimListLo,X         ; AEC1
    STA ObjHandlerLo,X          ; AEC4
    LDA #$FE                    ; AEC7
    STA ObjAngle,X              ; AEC9
    LDA #$60                    ; AECC
    STA ObjSpriteAttr,X         ; AECE
    RTS                         ; AED1
    LDA ObjShooterByte46,X      ; AED2
    JSR JumpTableY              ; AED5
    .word AirWarEnemy6Descend   ; AED8
    .word AirWarEnemy6Turn      ; AEDA
    .word AirWarEnemy6Climb     ; AEDC
    .word AirWarEnemy6Fly       ; AEDE
AirWarEnemy6Descend:
; phase 0 of enemy types 6 and 7: once Y $04F0 >= $80, frame + 1, next phase, Y speed $0510 = 1
    LDA ObjHitBy,X              ; AEE0
    CMP #$80                    ; AEE3
    BCC B015_AEF2               ; AEE5
    INC ObjSpeedYLo,X           ; AEE7
    INC ObjShooterByte46,X      ; AEEA
    LDA #$01                    ; AEED
    STA ObjHandlerLo,X          ; AEEF
B015_AEF2:
    RTS                         ; AEF2
AirWarEnemy6Turn:
; phase 1: once Y >= $90, frame + 1, next phase, Y speed -1 ($0500/$0510 = $00/$FF)
    LDA ObjHitBy,X              ; AEF3
    CMP #$90                    ; AEF6
    BCC B015_AF0A               ; AEF8
    INC ObjSpeedYLo,X           ; AEFA
    INC ObjShooterByte46,X      ; AEFD
    LDA #$00                    ; AF00
    STA ObjAnimListLo,X         ; AF02
    LDA #$FF                    ; AF05
    STA ObjHandlerLo,X          ; AF07
B015_AF0A:
    RTS                         ; AF0A
AirWarEnemy6Climb:
; type 6 phase 2: once Y < $80, frame + 1, next phase, Y speed $FE
    LDA ObjHitBy,X              ; AF0B
    CMP #$80                    ; AF0E
    BCS B015_AF1D               ; AF10
    INC ObjSpeedYLo,X           ; AF12
    INC ObjShooterByte46,X      ; AF15
    LDA #$FE                    ; AF18
    STA ObjHandlerLo,X          ; AF1A
B015_AF1D:
    RTS                         ; AF1D
AirWarEnemy6Fly:
; phase 3 of types 6 and 7: RTS (keeps its velocity)
    RTS                         ; AF1E
B015_AF1F:
    RTS                         ; AF1F
AirWarFireAimedBullet:
; FindFreeBulletSlot; GetVelocityTowardPlayer (A = 1), SetBulletVelocity, PlaceBulletAtEnemy
    JSR FindFreeBulletSlot      ; AF20
    BMI B015_AF1F               ; AF23
    LDA #$01                    ; AF25
    JSR GetVelocityTowardPlayer ; AF27
    JSR SetBulletVelocity       ; AF2A
    JSR PlaceBulletAtEnemy      ; AF2D
    RTS                         ; AF30
    LDA ObjShooterByte46,X      ; AF31
    JSR JumpTableY              ; AF34
    .word AirWarEnemy6Descend   ; AF37
    .word AirWarEnemy6Turn      ; AF39
    .word AirWarEnemy7Climb     ; AF3B
    .word AirWarEnemy6Fly       ; AF3D
AirWarEnemy7Climb:
; type 7 phase 2: as AirWarEnemy6Climb, then AirWarFireAimedBullet
    LDA ObjHitBy,X              ; AF3F
    CMP #$80                    ; AF42
    BCS B015_AF54               ; AF44
    INC ObjSpeedYLo,X           ; AF46
    INC ObjShooterByte46,X      ; AF49
    LDA #$FE                    ; AF4C
    STA ObjHandlerLo,X          ; AF4E
    JSR AirWarFireAimedBullet   ; AF51
B015_AF54:
    RTS                         ; AF54
    JSR SetEnemyFrameDiv10      ; AF55
    LDY ObjShooterByte46,X      ; AF58
    BEQ B015_AF61               ; AF5B
    DEY                         ; AF5D
    BEQ B015_AF80               ; AF5E
B015_AF60:
    RTS                         ; AF60
B015_AF61:
    LDA ObjHitBy,X              ; AF61
    BPL B015_AF60               ; AF64
    INC ObjShooterByte46,X      ; AF66
    LDA ObjSpriteAttr,X         ; AF69
    STA ObjDataPtrLo,X          ; AF6C
    LDA ObjSpeedXHi,X           ; AF6F
    BPL B015_AF7A               ; AF72
    LDA #$FF                    ; AF74
    STA ObjProBank,X            ; AF76
    RTS                         ; AF79
B015_AF7A:
    LDA #$01                    ; AF7A
    STA ObjProBank,X            ; AF7C
    RTS                         ; AF7F
B015_AF80:
    LDA ShooterFrameCount       ; AF80
    AND #$07                    ; AF82
    BNE B015_AF95               ; AF84
    LDA #$00                    ; AF86
    STA ObjParent,X             ; AF88
    STA ObjAngle,X              ; AF8B
    STA ObjAnimListLo,X         ; AF8E
    STA ObjHandlerLo,X          ; AF91
    RTS                         ; AF94
B015_AF95:
    LDA ObjSpriteAttr,X         ; AF95
    CLC                         ; AF98
    ADC ObjProBank,X            ; AF99
    STA ObjSpriteAttr,X         ; AF9C
    LDY #$04                    ; AF9F
    JSR SetEnemyVelocity        ; AFA1
    LDA ObjSpriteAttr,X         ; AFA4
    AND #$7F                    ; AFA7
    CMP ObjDataPtrLo,X          ; AFA9
    BNE B015_AFBE               ; AFAC
    INC ObjShooterByte46,X      ; AFAE
    LDA #$00                    ; AFB1
    STA ObjSpriteAttr,X         ; AFB3
    STA ObjAnimListLo,X         ; AFB6
    LDA #$02                    ; AFB9
    STA ObjHandlerLo,X          ; AFBB
B015_AFBE:
    RTS                         ; AFBE
B015_AFBF:
    JSR SetEnemyFrameDiv10      ; AFBF
    JSR AirWarEnemyFireAtCentre ; AFC2
    LDA ShooterFrameCount       ; AFC5
    AND #$07                    ; AFC7
    BNE B015_AFDA               ; AFC9
    LDA #$00                    ; AFCB
    STA ObjParent,X             ; AFCD
    STA ObjAngle,X              ; AFD0
    STA ObjAnimListLo,X         ; AFD3
    STA ObjHandlerLo,X          ; AFD6
    RTS                         ; AFD9
B015_AFDA:
    LDA ObjSpriteAttr,X         ; AFDA
    AND #$7F                    ; AFDD
    CMP #$00                    ; AFDF
    BNE B015_AFF1               ; AFE1
    LDA ObjProBank,X            ; AFE3
    EOR #$FF                    ; AFE6
    CLC                         ; AFE8
    ADC #$01                    ; AFE9
    STA ObjProBank,X            ; AFEB
    JMP B015_B000               ; AFEE
B015_AFF1:
    CMP #$40                    ; AFF1
    BNE B015_B000               ; AFF3
    LDA ObjProBank,X            ; AFF5
    EOR #$FF                    ; AFF8
    CLC                         ; AFFA
    ADC #$01                    ; AFFB
    STA ObjProBank,X            ; AFFD
B015_B000:
    LDA ObjSpriteAttr,X         ; B000
    CLC                         ; B003
    ADC ObjProBank,X            ; B004
    STA ObjSpriteAttr,X         ; B007
    LDY #$02                    ; B00A
    JSR SetEnemyVelocity        ; B00C
    RTS                         ; B00F
AirWarEnemyFireAtCentre:
; when the enemy's X is in $80-$8F and $0520 is 0: $0520 = 1 and AirWarSpawnBullet
    LDA ObjSpeedXHi,X           ; B010
    AND #$F0                    ; B013
    CMP #$80                    ; B015
    BEQ B015_B01A               ; B017
    RTS                         ; B019
B015_B01A:
    LDA ObjDataPtrLo,X          ; B01A
    BEQ B015_B020               ; B01D
    RTS                         ; B01F
B015_B020:
    LDA #$01                    ; B020
    STA ObjDataPtrLo,X          ; B022
    JSR FindFreeBulletSlot      ; B025
    BMI B015_B02D               ; B028
    JSR AirWarSpawnBullet       ; B02A
B015_B02D:
    RTS                         ; B02D
AirWarSpawnBullet:
; bullet Y: speed 2 in random direction $0641 (GetDirectionVelocity, SetBulletVelocity), type 1, at the enemy's X/Y
    TYA                         ; B02E
    PHA                         ; B02F
    LDY #$02                    ; B030
    LDA $0641                   ; B032
    JSR GetDirectionVelocity    ; B035
    PLA                         ; B038
    TAY                         ; B039
    JSR SetBulletVelocity       ; B03A
    LDA #$01                    ; B03D
    STA ObjStepXLo,Y            ; B03F
    LDA #$00                    ; B042
    STA ObjAccelYFrac,Y         ; B044
AirWarPlaceBullet:
; bullet Y at the enemy's X/Y ($0600/$05C0), flags $0580 = $8F, fractions cleared (tail of AirWarSpawnBullet)
    LDA ObjSpeedXHi,X           ; B047
    STA $0600,Y                 ; B04A
    LDA ObjHitBy,X              ; B04D
    STA ObjAccelXLo,Y           ; B050
    LDA #$8F                    ; B053
    STA ObjStepYHi,Y            ; B055
    LDA #$00                    ; B058
    STA ObjClearMark,Y          ; B05A
    STA ObjAccelYHi,Y           ; B05D
    STA $0630,Y                 ; B060
    RTS                         ; B063
; data region $02B064-$02B064 (unused): bank 015 $B064: opcode of LDY $0570,X, the first instruction of the routine $B064 whose remaining bytes are the unused region at $02B065: no JSR/JMP operand, table word or lo/hi immediate pair in bank 015 or the fixed banks gives $B064; its CPU-read flag alone is the discarded read after the RTS at $B063
    .byte $BC
; data region $02B065-$02B084 (unused): bank 015 $B065-$B084: rest of a routine $B064 that nothing calls (LDY $0570,X / BEQ $B070 / DEY / BEQ $B079 / JSR AirWarAnimateEnemy / RTS / ... / LDA #$00 / JSR $DEF6 / JSR $DEE1 / RTS, a phase handler like the enemy handlers): no operand, data word or lo/hi immediate pair in bank 015 gives $B064, and no recording executes it (it is not in the enemy handler table $AC9A)
    .byte $70,$05,$F0,$07,$88,$F0,$0D,$20,$85,$B0,$60,$BD,$30,$05,$30,$03
    .byte $FE,$70,$05,$60,$FE,$70,$05,$A9,$00,$20,$F6,$DE,$20,$E1,$DE,$60
AirWarAnimateEnemy:
; StepEnemyAnimation with $53 (5 frames, delay 3)
    LDA #$53                    ; B085
    JSR StepEnemyAnimation      ; B087
    RTS                         ; B08A
    JSR AirWarAnimateEnemy      ; B08B
    LDA #$20                    ; B08E
    JMP AddEnemySpeedY          ; B090
    LDA ObjShooterByte46,X      ; B093
    JSR JumpTableY              ; B096
    .word AirWarEnemy13Enter    ; B099
    .word AirWarEnemy13FireRing ; B09B
    .word AirWarEnemy13Patrol   ; B09D
    .word AirWarEnemy13DropBullets; B09F
; data region $02B0A1-$02B0A6 (table): bank 015 $B0A1-$B0A6: entries 4-6 (AirWarEnemy13FireSpread, AirWarEnemy13Patrol, AirWarEnemy13Repeat) of the JumpTableY table after JSR JumpTableY at $B096, indexed by the phase ObjShooterByte46 of enemy type 13
    .word AirWarEnemy13FireSpread; B0A1
    .word AirWarEnemy13Patrol   ; B0A3
    .word AirWarEnemy13Repeat   ; B0A5
AirWarEnemy13Enter:
; enemy type 13 phase 0: flag bit 6 of $B0,X set while Y < $60; then cleared, enemy stopped, next phase
    LDA EngineSpeedOld,X        ; B0A7
    ORA #$40                    ; B0A9
    STA EngineSpeedOld,X        ; B0AB
    LDA ObjHitBy,X              ; B0AD
    CMP #$60                    ; B0B0
    BCC B015_B0CB               ; B0B2
    LDA EngineSpeedOld,X        ; B0B4
    AND #$BF                    ; B0B6
    STA EngineSpeedOld,X        ; B0B8
    LDA #$00                    ; B0BA
    STA ObjParent,X             ; B0BC
    STA ObjAngle,X              ; B0BF
    STA ObjAnimListLo,X         ; B0C2
    STA ObjHandlerLo,X          ; B0C5
    INC ObjShooterByte46,X      ; B0C8
B015_B0CB:
    RTS                         ; B0CB
AirWarEnemy13FireRing:
; phase 1: next phase; FindFreeBulletSlots 8 and AirWarSpawnRingBullet in directions $00-$70 (step $10); X speed -2
    INC ObjShooterByte46,X      ; B0CC
    LDA #$08                    ; B0CF
    JSR FindFreeBulletSlots     ; B0D1
    BMI B015_B0CB               ; B0D4
    LDY $0684                   ; B0D6
    LDA #$00                    ; B0D9
    JSR AirWarSpawnRingBullet   ; B0DB
    LDY $0685                   ; B0DE
    LDA #$10                    ; B0E1
    JSR AirWarSpawnRingBullet   ; B0E3
    LDY $0686                   ; B0E6
    LDA #$20                    ; B0E9
    JSR AirWarSpawnRingBullet   ; B0EB
    LDY $0687                   ; B0EE
    LDA #$30                    ; B0F1
    JSR AirWarSpawnRingBullet   ; B0F3
    LDY $0688                   ; B0F6
    LDA #$40                    ; B0F9
    JSR AirWarSpawnRingBullet   ; B0FB
    LDY $0689                   ; B0FE
    LDA #$50                    ; B101
    JSR AirWarSpawnRingBullet   ; B103
    LDY $068A                   ; B106
    LDA #$60                    ; B109
    JSR AirWarSpawnRingBullet   ; B10B
    LDY $068B                   ; B10E
    LDA #$70                    ; B111
    JSR AirWarSpawnRingBullet   ; B113
    LDA #$00                    ; B116
    STA ObjParent,X             ; B118
    LDA #$FE                    ; B11B
    STA ObjAngle,X              ; B11D
    RTS                         ; B120
AirWarSpawnRingBullet:
; bullet Y (from $0684+): speed 4 in direction A (GetDirectionVelocity, SetBulletVelocity), type 9, AirWarPlaceBullet
    STY $0C                     ; B121
    LDY #$04                    ; B123
    JSR GetDirectionVelocity    ; B125
    STA SavedSpeedY             ; B128
    LDY $0C                     ; B12A
    JSR SetBulletVelocity       ; B12C
    LDA #$09                    ; B12F
    STA ObjStepXLo,Y            ; B131
    LDA #$00                    ; B134
    STA ObjAccelYFrac,Y         ; B136
    JSR AirWarPlaceBullet       ; B139
    RTS                         ; B13C
AirWarEnemy13Patrol:
; phases 2 and 5: counts $0520 up; when it wraps next phase and X speed 0; else reverses the X speed at X < $28 or X >= $D8
    INC ObjDataPtrLo,X          ; B13D
    LDA ObjDataPtrLo,X          ; B140
    BNE B015_B151               ; B143
    INC ObjShooterByte46,X      ; B145
    LDA #$00                    ; B148
    STA ObjParent,X             ; B14A
    STA ObjAngle,X              ; B14D
    RTS                         ; B150
B015_B151:
    LDA ObjSpeedXHi,X           ; B151
    CMP #$28                    ; B154
    BCS B015_B164               ; B156
B015_B158:
    LDA ObjAngle,X              ; B158
    EOR #$FF                    ; B15B
    CLC                         ; B15D
    ADC #$01                    ; B15E
    STA ObjAngle,X              ; B160
B015_B163:
    RTS                         ; B163
B015_B164:
    LDA ObjSpeedXHi,X           ; B164
    CMP #$D8                    ; B167
    BCC B015_B163               ; B169
    JMP B015_B158               ; B16B
AirWarEnemy13DropBullets:
; phase 3: counts $0520 up; when it wraps next phase and X speed -1; else every 4 frames a bullet (type 3, Y speed +4) at X + 1, Y + $0C
    INC ObjDataPtrLo,X          ; B16E
    LDA ObjDataPtrLo,X          ; B171
    BNE B015_B184               ; B174
    INC ObjShooterByte46,X      ; B176
    LDA #$00                    ; B179
    STA ObjParent,X             ; B17B
    LDA #$FF                    ; B17E
    STA ObjAngle,X              ; B180
B015_B183:
    RTS                         ; B183
B015_B184:
    LDA ShooterFrameCount       ; B184
    AND #$03                    ; B186
    BNE B015_B183               ; B188
    JSR FindFreeBulletSlot      ; B18A
    BPL B015_B190               ; B18D
    RTS                         ; B18F
B015_B190:
    LDA ObjSpeedXHi,X           ; B190
    CLC                         ; B193
    ADC #$01                    ; B194
    STA $0600,Y                 ; B196
    LDA ObjHitBy,X              ; B199
    CLC                         ; B19C
    ADC #$0C                    ; B19D
    STA ObjAccelXLo,Y           ; B19F
    LDA #$8F                    ; B1A2
    STA ObjStepYHi,Y            ; B1A4
    LDA #$03                    ; B1A7
    STA ObjStepXLo,Y            ; B1A9
    LDA #$04                    ; B1AC
    STA ObjHitBottom2,Y         ; B1AE
    LDA #$00                    ; B1B1
    STA ObjHitTop2,Y            ; B1B3
    STA $0610,Y                 ; B1B6
    STA $0620,Y                 ; B1B9
    STA ObjAccelYFrac,Y         ; B1BC
    STA ObjClearMark,Y          ; B1BF
    STA ObjAccelYHi,Y           ; B1C2
    STA $0630,Y                 ; B1C5
    RTS                         ; B1C8
AirWarEnemy13FireSpread:
; phase 4: AirWarFireSpreadAtPlayer and AirWarEnemy13Patrol; X speed -2 when $0520 wraps
    JSR AirWarFireSpreadAtPlayer; B1C9
    JSR AirWarEnemy13Patrol     ; B1CC
    LDA ObjDataPtrLo,X          ; B1CF
    BNE B015_B1DE               ; B1D2
    LDA #$00                    ; B1D4
    STA ObjParent,X             ; B1D6
    LDA #$FE                    ; B1D9
    STA ObjAngle,X              ; B1DB
B015_B1DE:
    RTS                         ; B1DE
AirWarFireSpreadAtPlayer:
; every 64 frames: FindFreeBulletSlots 5, SteerTowardPlayer (step 8), bullets at speed 2 in direction $0560 and (bytes never decoded) +2, +4, -2, -4
    LDA ShooterFrameCount       ; B1DF
    AND #$3F                    ; B1E1
    BNE B015_B1DE               ; B1E3
    LDA #$05                    ; B1E5
    JSR FindFreeBulletSlots     ; B1E7
    BPL B015_B1ED               ; B1EA
    RTS                         ; B1EC
B015_B1ED:
    LDA #$08                    ; B1ED
    JSR SteerTowardPlayer       ; B1EF
    LDY #$02                    ; B1F2
    LDA ObjSpriteAttr,X         ; B1F4
    JSR GetDirectionVelocity    ; B1F7
    LDY $0684                   ; B1FA
    JSR SetBulletVelocity       ; B1FD
    JSR PlaceBulletAtEnemy      ; B200
; data region $02B203-$02B204 (code): bank 015 $B203-$B204: LDY #$02, the instruction after JSR $FE12 at $B200 in AirWarFireSpreadAtPlayer, straight-line code between the JSR and the code region at $02B205 (LDA $0560,X / ...); no recording runs this routine; the CPU-read flags on the two bytes are the discarded reads of the taken branches at $B2FB and $B2F7 (page crossing)
    LDY #$02                    ; B203
; data region $02B205-$02B253 (code): bank 015 $B205-$B253: rest of AirWarFireSpreadAtPlayer after JSR PlaceBulletAtEnemy at $B200 (straight-line code from $B203): four more bullets, each LDY #$02 / LDA $0560,X / ADC #$02 (#$04, SBC #$02, #$04) / JSR $D9E1 / LDY $0685-$0688 / JSR $FDFD / JSR $FE12, then RTS at $B253
    LDA ObjSpriteAttr,X         ; B205
    CLC                         ; B208
    ADC #$02                    ; B209
    JSR GetDirectionVelocity    ; B20B
    LDY $0685                   ; B20E
    JSR SetBulletVelocity       ; B211
    JSR PlaceBulletAtEnemy      ; B214
    LDY #$02                    ; B217
    LDA ObjSpriteAttr,X         ; B219
    CLC                         ; B21C
    ADC #$04                    ; B21D
    JSR GetDirectionVelocity    ; B21F
    LDY $0686                   ; B222
    JSR SetBulletVelocity       ; B225
    JSR PlaceBulletAtEnemy      ; B228
    LDY #$02                    ; B22B
    LDA ObjSpriteAttr,X         ; B22D
    SEC                         ; B230
    SBC #$02                    ; B231
    JSR GetDirectionVelocity    ; B233
    LDY $0687                   ; B236
    JSR SetBulletVelocity       ; B239
    JSR PlaceBulletAtEnemy      ; B23C
    LDY #$02                    ; B23F
    LDA ObjSpriteAttr,X         ; B241
    SEC                         ; B244
    SBC #$04                    ; B245
    JSR GetDirectionVelocity    ; B247
    LDY $0688                   ; B24A
    JSR SetBulletVelocity       ; B24D
    JSR PlaceBulletAtEnemy      ; B250
    RTS                         ; B253
AirWarEnemy13Repeat:
; phase 6: back to phase 1 (AirWarEnemy13FireRing)
    LDA #$01                    ; B254
    STA ObjShooterByte46,X      ; B256
    RTS                         ; B259
; data region $02B25A-$02B25A (code): bank 015 $B25A-$B25A: RTS: the handler of enemy types 14-16 (their entries $B25A in the enemy handler table $AC9A, JMP ($00E0) at $A394)
    RTS                         ; B25A
B015_B25B:
    LDA #$41                    ; B25B
    JSR StepEnemyAnimation      ; B25D
    BNE B015_B264               ; B260
    LSR EngineSpeedOld,X        ; B262
B015_B264:
    RTS                         ; B264
B015_B265:
    LSR EngineSpeedOld,X        ; B265
    RTS                         ; B267
B015_B268:
    DEC ObjDataPtrLo,X          ; B268
    BEQ B015_B265               ; B26B
    LDA ObjSpriteAttr,X         ; B26D
    CLC                         ; B270
    ADC ObjProBank,X            ; B271
    STA ObjSpriteAttr,X         ; B274
    LDY #$0C                    ; B277
    JSR SetEnemyVelocity        ; B279
    JSR FindFreeEnemySlotY      ; B27C
    BMI B015_B265               ; B27F
    LDA EngineSpeedOld,X        ; B281
    ORA #$20                    ; B283
    STA a:EngineSpeedOld,Y      ; B285
    LDA ObjShooterByte46,X      ; B288
    STA ObjAnimFrames,Y         ; B28B
    LDA #$00                    ; B28E
    STA ObjSpeedYLo,Y           ; B290
    STA ObjDataPtrLo,Y          ; B293
    STA ObjHitTop,Y             ; B296
    LDA ObjSpeedXHi,X           ; B299
    STA ObjSpeedXHi,Y           ; B29C
    LDA ObjHitBy,X              ; B29F
    STA ObjHitBy,Y              ; B2A2
    RTS                         ; B2A5
B015_B2A6:
    RTS                         ; B2A6
B015_B2A7:
; data region $02B2A7-$02B2A7 (table): bank 015 $B2A7: low byte of entry 0 ($B2E3) of the Air War bullet handler table $B2A7, read by LDA $B2A7,Y at $A451 in AirWarRunBullet with Y = 2 * bullet type $0590,X (high byte $B2A8 by the LDA at $A456, then JMP ($00E0)); the handler $B2E3 runs in recordings and the other entries hold $B2E2, so entry 0 is read
    .addr B015_B2E3             ; B2A7
    .addr B015_B2E2             ; B2A9
    .addr B015_B2E2             ; B2AB
    .addr B015_B2E2             ; B2AD
    .addr B015_B2E2             ; B2AF
    .addr B015_B2E2             ; B2B1
    .addr B015_B2E2             ; B2B3
    .addr B015_B2E2             ; B2B5
    .addr B015_B2D1             ; B2B7
    .addr B015_B2E2             ; B2B9
; data region $02B2BB-$02B2C0 (table): bank 015 $B2BB-$B2C0: entries 10-12 ($B2E2) of the bullet handler table $B2A7 (13 entries), read by LDA $B2A7,Y / $B2A8,Y at $A451/$A456 in AirWarRunBullet with Y = 2 * bullet type, then JMP ($00E0)
    .addr B015_B2E2             ; B2BB
    .addr B015_B2E2             ; B2BD
    .addr B015_B2E2             ; B2BF
    LDA ObjSpeedXHi,X           ; B2C1
    CMP ObjProBank,X            ; B2C4
    LDA #$10                    ; B2C7
    BCS B015_B2CE               ; B2C9
    JMP AddEnemySpeedX          ; B2CB
B015_B2CE:
    JMP SubEnemySpeedX          ; B2CE
B015_B2D1:
    INC $0630,X                 ; B2D1
    LDA $0630,X                 ; B2D4
    BNE B015_B2E1               ; B2D7
    LSR ObjStepYHi,X            ; B2D9
    LDA #$01                    ; B2DC
    STA $0665                   ; B2DE
B015_B2E1:
    RTS                         ; B2E1
B015_B2E2:
    RTS                         ; B2E2
B015_B2E3:
    INC $0630,X                 ; B2E3
    LDA $0630,X                 ; B2E6
    LSR A                       ; B2E9
    LSR A                       ; B2EA
    AND #$03                    ; B2EB
    STA ObjAccelYFrac,X         ; B2ED
    RTS                         ; B2F0
AirWarUpdateInvincibility:
; after a respawn $9D counts down: player blink bit 0 of $98 toggles every 4 frames, bits $41 cleared at the end
    LDA InvincibleTimer         ; B2F1
    BEQ B015_B303               ; B2F3
    DEC InvincibleTimer         ; B2F5
    BEQ B015_B304               ; B2F7
    AND #$03                    ; B2F9
    BNE B015_B303               ; B2FB
    LDA ShooterPlayerFlags      ; B2FD
    EOR #$01                    ; B2FF
    STA ShooterPlayerFlags      ; B301
B015_B303:
    RTS                         ; B303
B015_B304:
    LDA ShooterPlayerFlags      ; B304
    AND #$BE                    ; B306
    STA ShooterPlayerFlags      ; B308
    RTS                         ; B30A
B015_B30B:
    DEC $0643                   ; B30B
B015_B30E:
    RTS                         ; B30E
AirWarRunWaveScript:
; when the wave script runs ($066B) and not paused: every ($066F mask) frames, waits $0643 frames or runs the next command
    LDA $066B                   ; B30F
    BEQ B015_B30E               ; B312
    LDA ShooterPaused           ; B314
    BNE B015_B30E               ; B316
    INC $066C                   ; B318
    LDA $066C                   ; B31B
    AND $066F                   ; B31E
    BNE B015_B30E               ; B321
    LDA $0643                   ; B323
    BNE B015_B30B               ; B326
AirWarRunWaveCommand:
; command byte at ($CD) through the table at $B4AC
    LDY #$00                    ; B328
    LDA (WaveScriptPtr),Y       ; B32A
    INY                         ; B32C
    ASL A                       ; B32D
    TAX                         ; B32E
    LDA B015_B4AC,X             ; B32F
    STA WorkVecX                ; B332
    LDA B015_B4AC+1,X           ; B334
    STA WorkVecX+1              ; B337
    JMP (WorkVecX)              ; B339
B015_B33C:
; data region $02B33C-$02B356 (code): bank 015 $B33C-$B356: handler $B33C, entry 37 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    LDA #$0F                    ; B33C
    LDX #$0F                    ; B33E
B015_B340:
    STA PaletteCopy+16,X        ; B340
    DEX                         ; B343
    BPL B015_B340               ; B344
    LDX #$20                    ; B346
B015_B348:
    STA Unused0190,X            ; B348
    DEX                         ; B34B
    BPL B015_B348               ; B34C
    LDA ShooterPlayerFlags      ; B34E
    ORA #$20                    ; B350
    STA ShooterPlayerFlags      ; B352
    JMP StepWaveScript          ; B354
B015_B357:
; data region $02B357-$02B357 (code): bank 015 $B357-$B357: handler $B357, entry 38 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    RTS                         ; B357
; data region $02B358-$02B35C (unused): bank 015 $B358-$B35C: LDA #$02 / JMP AdvanceWaveScript after the RTS of wave command handler $B357 (entry $26): nothing jumps to $B358 (no operand, table entry or lo/hi pair in bank 015); the same two instructions form the next handler $B35D
    .byte $A9,$02,$4C,$8B,$FE
B015_B35D:
; data region $02B35D-$02B361 (code): bank 015 $B35D-$B361: handler $B35D, entry 39 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    LDA #$02                    ; B35D
    JMP AdvanceWaveScript       ; B35F
B015_B362:
; data region $02B362-$02B362 (code): bank 015 $B362-$B362: handler $B362, entry 40 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    RTS                         ; B362
; data region $02B363-$02B365 (unused): bank 015 $B363-$B365: JMP StepWaveScript $FE95 after the RTS of wave command handler $B362 (entry $28): no operand, data word or lo/hi immediate pair in bank 015 gives $B363, and no recording executes it
    JMP StepWaveScript          ; B363
B015_B366:
; data region $02B366-$02B36B (code): bank 015 $B366-$B36B: handler $B366, entry 41 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    JSR AirWarDestroyAllEnemies ; B366
    JMP StepWaveScript          ; B369
B015_B36C:
    LDA WaveWaitDone            ; B36C
    BEQ B015_B377               ; B36E
    LDA #$00                    ; B370
    STA WaveWaitDone            ; B372
    JMP StepWaveScript          ; B374
B015_B377:
    RTS                         ; B377
B015_B378:
; data region $02B378-$02B378 (code): bank 015 $B378: opcode of JMP $FE95, the handler of entry 43 (word at $B502) of the Air War wave-script command table $B4AC; its operand is the code region at $02B379; its CPU-read flag alone is the discarded read after the RTS at $B377
    JMP StepWaveScript          ; B378
; data region $02B37B-$02B37E (unused): bank 015 $B37B-$B37E: JMP StepWaveScript $FE95 and RTS after the JMP $FE95 of wave command handler $B378 (entry $2B): no operand, data word or lo/hi immediate pair in bank 015 gives $B37B or $B37E, and no recording executes it
    .byte $4C,$95,$FE,$60
B015_B37F:
; data region $02B37F-$02B38B (code): bank 015 $B37F-$B38B: handler $B37F, entry 32 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    LDA $066B                   ; B37F
    EOR #$01                    ; B382
    STA $066B                   ; B384
    LDA #$01                    ; B387
    JMP AdvanceWaveScript       ; B389
B015_B38C:
    LDA (WaveScriptPtr),Y       ; B38C
    STA $066F                   ; B38E
    LDA #$02                    ; B391
    JMP AdvanceWaveScript       ; B393
B015_B396:
; data region $02B396-$02B39F (code): bank 015 $B396-$B39F: handler $B396, entry 34 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    LDA (WaveScriptPtr),Y       ; B396
    STA $0643                   ; B398
    LDA #$02                    ; B39B
    JMP AdvanceWaveScript       ; B39D
B015_B3A0:
    LDA (WaveScriptPtr),Y       ; B3A0
    LDA #$FF                    ; B3A2
    STA MapSpeedY               ; B3A4
    STA ScrollSpeedCopy         ; B3A6
    STA SavedScrollSpeed        ; B3A8
    LDA #$02                    ; B3AA
    JMP AdvanceWaveScript       ; B3AC
B015_B3AF:
    LDA (WaveScriptPtr),Y       ; B3AF
    STA SndRequest              ; B3B1
    LDA #$02                    ; B3B4
    JMP AdvanceWaveScript       ; B3B6
B015_B3B9:
; data region $02B3B9-$02B3BE (code): bank 015 $B3B9-$B3BE: handler $B3B9, entry 47 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    LDA #$01                    ; B3B9
    STA $0665                   ; B3BB
    RTS                         ; B3BE
B015_B3BF:
; data region $02B3BF-$02B3BF (code): bank 015 $B3BF-$B3BF: handler $B3BF, entry 36 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    RTS                         ; B3BF
B015_B3C0:
    LDX $066D                   ; B3C0
    INC $066D                   ; B3C3
    LDA (WaveScriptPtr),Y       ; B3C6
    STA $064F,X                 ; B3C8
    LDA WaveScriptPtr           ; B3CB
    CLC                         ; B3CD
    ADC #$02                    ; B3CE
    STA WaveScriptPtr           ; B3D0
    STA $0653,X                 ; B3D2
    LDA WaveScriptPtr+1         ; B3D5
    ADC #$00                    ; B3D7
    STA WaveScriptPtr+1         ; B3D9
    STA $0657,X                 ; B3DB
    JMP AirWarRunWaveCommand    ; B3DE
B015_B3E1:
    DEC $066D                   ; B3E1
    LDA #$01                    ; B3E4
    JSR AdvanceWaveScript       ; B3E6
    JMP AirWarRunWaveCommand    ; B3E9
B015_B3EC:
    LDX $066D                   ; B3EC
    DEX                         ; B3EF
    LDA $064F,X                 ; B3F0
    CMP #$FF                    ; B3F3
    BNE B015_B3FA               ; B3F5
    JMP B015_B3FF               ; B3F7
B015_B3FA:
    DEC $064F,X                 ; B3FA
    BEQ B015_B3E1               ; B3FD
B015_B3FF:
    LDA $0653,X                 ; B3FF
    STA WaveScriptPtr           ; B402
    LDA $0657,X                 ; B404
    STA WaveScriptPtr+1         ; B407
    JMP AirWarRunWaveCommand    ; B409
; data region $02B40C-$02B40D (unused): bank 015 $B40C-$B40D: two bytes $08 $08 between the JMP $B328 at $B409 and the uncalled routine $B40E: the Air War copy of $B1F1-$B1F2 of bank 016 (see $02D1F1). The recordings flag them as read only because of the 6502's discarded read on a page crossing: AirWarRunWaveCommand's LDA $B4AC,X / LDA $B4AD,X at $B32F/$B334 with X = $60 (wave command $30, table entry $B50C/$B50D) first reads $B40C/$B40D and throws the value away (in a run the two flags appear between frames 640 and 700, where the script's first two commands $30 execute, and the instruction trace of those frames has no effective address $B40C or $B40D). No absolute operand, data word or lo/hi immediate pair in bank 015 or the fixed banks gives $B40C/$B40D and no indexed operand of decoded code has its base in the 255 bytes below
    .byte $08,$08
; data region $02B40E-$02B464 (unused): bank 015 $B40E-$B464: a routine at $B40E that nothing calls or points to (no operand, data word or immediate lo/hi pair for it in bank 015; the only words $B40E-$B4AB elsewhere are operands of other banks mapped at $A000): it sets ($E8) = $B475 and calls AllocEnemyChrBank $FBC7 like the formation commands, then uses the tables $B463-$B481, and ends with LDA #$03 / JMP AdvanceWaveScript $FE8B like a 3-byte wave command; no entry of the command table $B4AC holds it (instructions decoded from that entry)
    .byte $A9,$B4,$85,$E9,$A9,$75,$85,$E8,$20,$C7,$FB,$90,$03,$4C,$60,$B4
    .byte $A0,$01,$B1,$CD,$85,$E0,$C8,$B1,$CD,$85,$E1,$A9,$0F,$85,$D0,$46
    .byte $E1,$66,$E0,$B0,$03,$4C,$5C,$B4,$A9,$08,$20,$82,$B4,$30,$03,$4C
    .byte $60,$B4,$A0,$00,$98,$48,$20,$74,$FD,$68,$A8,$B5,$B0,$19,$65,$B4
    .byte $B5,$B0,$B9,$6D,$B4,$9D,$90,$04,$E8,$C8,$C0,$08,$D0,$E6,$C6,$D0
    .byte $10,$CD,$A9,$03,$4C,$8B,$FE
; data region $02B465-$02B481 (unused): bank 015 $B465-$B481: data of the unused routine $B40E: the 8-byte table $B465 (ORA $B465,Y at $B44B), the 8-byte table $B46D (LDA $B46D,Y at $B450) and the 13-byte formation record $B475 it puts in WorkX ($E8/$E9) for AllocEnemyChrBank $FBC7 (LDA #$B4 / STA $E9 / LDA #$75 / STA $E8 at $B40E); $B40E is not called (see its line)
    .byte $00,$20,$20,$20,$20,$20,$20,$20,$00,$10,$10,$10,$10,$10,$10,$10
    .byte $0B,$30,$00,$02,$00,$80,$15,$00,$00,$02,$00,$05,$32
; data region $02B482-$02B4AB (unused): bank 015 $B482-$B4AB: subroutine $B482 called by JSR at $B438 (in code reached from a routine at $B40E that nothing calls or points to (no operand, data word or immediate lo/hi pair for it in bank 015; the only words $B40E-$B4AB elsewhere are operands of other banks mapped at $A000): it sets ($E8) = $B475 and calls AllocEnemyChrBank $FBC7 like the formation commands, then uses the tables $B463-$B481, and ends with LDA #$03 / JMP AdvanceWaveScript $FE8B like a 3-byte wave command; no entry of the command table $B4AC holds it) (instructions decoded from that entry)
    .byte $85,$E4,$A9,$00,$85,$E6,$A9,$21,$38,$E5,$E4,$85,$E7,$A6,$E6,$A4
    .byte $E4,$A9,$00,$15,$B0,$E8,$88,$D0,$FA,$0A,$B0,$03,$A6,$E6,$60,$E6
    .byte $E6,$A5,$E6,$C5,$E7,$D0,$E6,$A9,$FF,$60
B015_B4AC:
    .addr B015_B50E             ; B4AC
    .addr B015_B526             ; B4AE
    .addr B015_B53E             ; B4B0
    .addr B015_B556             ; B4B2
    .addr B015_B56E             ; B4B4
    .addr B015_B586             ; B4B6
    .addr B015_B59E             ; B4B8
    .addr B015_B5B6             ; B4BA
    .addr B015_B5CE             ; B4BC
    .addr B015_B5E6             ; B4BE
    .addr B015_B5FE             ; B4C0
    .addr B015_B616             ; B4C2
    .addr B015_B62E             ; B4C4
    .addr B015_B652             ; B4C6
    .addr B015_B652             ; B4C8
    .addr B015_B652             ; B4CA
    .addr B015_B652             ; B4CC
    .addr B015_B652             ; B4CE
    .addr B015_B526             ; B4D0
    .addr B015_B53E             ; B4D2
    .addr B015_B56E             ; B4D4
    .addr B015_B586             ; B4D6
    .addr B015_B50E             ; B4D8
    .addr B015_B50E             ; B4DA
    .addr B015_B50E             ; B4DC
    .addr B015_B50E             ; B4DE
    .addr B015_B50E             ; B4E0
    .addr B015_B50E             ; B4E2
    .addr B015_B50E             ; B4E4
    .addr B015_B50E             ; B4E6
    .addr B015_B50E             ; B4E8
    .addr B015_B50E             ; B4EA
    .addr B015_B37F             ; B4EC
    .addr B015_B38C             ; B4EE
    .addr B015_B396             ; B4F0
    .addr B015_B3A0             ; B4F2
    .addr B015_B3BF             ; B4F4
    .addr B015_B33C             ; B4F6
    .addr B015_B357             ; B4F8
    .addr B015_B35D             ; B4FA
    .addr B015_B362             ; B4FC
    .addr B015_B366             ; B4FE
    .addr B015_B36C             ; B500
    .addr B015_B378             ; B502
    .addr B015_B3C0             ; B504
    .addr B015_B3EC             ; B506
    .addr StepWaveScript        ; B508
    .addr B015_B3B9             ; B50A
    .addr B015_B3AF             ; B50C
B015_B50E:
    LDA #>B015_B519             ; B50E
    STA WorkY                   ; B510
    LDA #<B015_B519             ; B512
    STA WorkX                   ; B514
    JMP SpawnWaveFormation      ; B516
B015_B519:
    .byte $02,$27,$17,$07,$00,$80,$01,$00,$02,$00,$00,$01,$11
B015_B526:
    LDA #>B015_B531             ; B526
    STA WorkY                   ; B528
    LDA #<B015_B531             ; B52A
    STA WorkX                   ; B52C
    JMP SpawnWaveFormation      ; B52E
B015_B531:
    .byte $02,$27,$17,$07,$00,$80,$02,$00,$00,$00,$00,$01,$11
B015_B53E:
    LDA #>B015_B549             ; B53E
    STA WorkY                   ; B540
    LDA #<B015_B549             ; B542
    STA WorkX                   ; B544
    JMP SpawnWaveFormation      ; B546
B015_B549:
    .byte $02,$27,$17,$07,$00,$80,$03,$00,$02,$00,$00,$01,$11
B015_B556:
; data region $02B556-$02B560 (code): bank 015 $B556-$B560: handler $B556, entry 3 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    LDA #>B015_B561             ; B556
    STA WorkY                   ; B558
    LDA #<B015_B561             ; B55A
    STA WorkX                   ; B55C
    JMP SpawnWaveFormation      ; B55E
B015_B561:
; data region $02B561-$02B56D (table): bank 015 $B561-$B56D: 13-byte enemy formation record $B561: handler $B556 (entry 3 of the Air War wave-script command table $B4AC) sets WorkX/WorkY ($E8/$E9) to it (LDA #$B5 / STA $E9 / LDA #$61 / STA $E8) and jumps to SpawnWaveFormation $FBB9, which reads it through (WorkX),Y (AllocEnemyChrBank $FC05, SetEnemyPalette0 $FCB1 / SetEnemyPalette1 $FC44, SpawnWaveEnemies)
    .byte $02,$27,$17,$07,$03,$80,$04,$FE,$00,$00,$60,$01,$11
B015_B56E:
; data region $02B56E-$02B578 (code): bank 015 $B56E-$B578: handler $B56E, entry 4 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    LDA #>B015_B579             ; B56E
    STA WorkY                   ; B570
    LDA #<B015_B579             ; B572
    STA WorkX                   ; B574
    JMP SpawnWaveFormation      ; B576
B015_B579:
; data region $02B579-$02B585 (table): bank 015 $B579-$B585: 13-byte enemy formation record $B579: handler $B56E (entry 20 of the Air War wave-script command table $B4AC) sets WorkX/WorkY ($E8/$E9) to it (LDA #$B5 / STA $E9 / LDA #$79 / STA $E8) and jumps to SpawnWaveFormation $FBB9, which reads it through (WorkX),Y (AllocEnemyChrBank $FC05, SetEnemyPalette0 $FCB1 / SetEnemyPalette1 $FC44, SpawnWaveEnemies)
    .byte $02,$27,$17,$07,$02,$80,$05,$02,$00,$00,$20,$01,$11
B015_B586:
    LDA #>B015_B591             ; B586
    STA WorkY                   ; B588
    LDA #<B015_B591             ; B58A
    STA WorkX                   ; B58C
    JMP SpawnWaveFormation      ; B58E
B015_B591:
    .byte $02,$30,$24,$0F,$00,$80,$06,$00,$02,$00,$20,$01,$11
B015_B59E:
    LDA #>B015_B5A9             ; B59E
    STA WorkY                   ; B5A0
    LDA #<B015_B5A9             ; B5A2
    STA WorkX                   ; B5A4
    JMP SpawnWaveFormation      ; B5A6
B015_B5A9:
    .byte $02,$30,$24,$0F,$00,$80,$07,$00,$02,$00,$20,$01,$11
B015_B5B6:
    LDA #>B015_B5C1             ; B5B6
    STA WorkY                   ; B5B8
    LDA #<B015_B5C1             ; B5BA
    STA WorkX                   ; B5BC
    JMP SpawnWaveFormation      ; B5BE
B015_B5C1:
    .byte $03,$30,$10,$04,$00,$80,$08,$00,$02,$00,$00,$01,$11
B015_B5CE:
    LDA #>B015_B5D9             ; B5CE
    STA WorkY                   ; B5D0
    LDA #<B015_B5D9             ; B5D2
    STA WorkX                   ; B5D4
    JMP SpawnWaveFormation      ; B5D6
B015_B5D9:
    .byte $03,$30,$10,$04,$03,$80,$09,$FE,$00,$01,$60,$01,$11
B015_B5E6:
    LDA #>B015_B5F1             ; B5E6
    STA WorkY                   ; B5E8
    LDA #<B015_B5F1             ; B5EA
    STA WorkX                   ; B5EC
    JMP SpawnWaveFormation      ; B5EE
B015_B5F1:
    .byte $03,$30,$10,$04,$02,$80,$0A,$02,$00,$FF,$20,$01,$11
B015_B5FE:
    LDA #>B015_B609             ; B5FE
    STA WorkY                   ; B600
    LDA #<B015_B609             ; B602
    STA WorkX                   ; B604
    JMP SpawnWaveFormation      ; B606
B015_B609:
    .byte $03,$30,$1B,$0F,$00,$80,$0B,$00,$02,$00,$00,$01,$11
B015_B616:
    LDA #>B015_B621             ; B616
    STA WorkY                   ; B618
    LDA #<B015_B621             ; B61A
    STA WorkX                   ; B61C
    JMP SpawnWaveFormation      ; B61E
B015_B621:
    .byte $03,$30,$16,$0F,$00,$80,$0C,$00,$02,$00,$00,$01,$11
B015_B62E:
    LDA #$01                    ; B62E
    STA $065F                   ; B630
    LDA #>B015_B63E             ; B633
    STA WorkY                   ; B635
    LDA #<B015_B63E             ; B637
    STA WorkX                   ; B639
    JMP SpawnWaveFormation      ; B63B
B015_B63E:
    .byte $04,$2B,$1B,$0F,$00,$80,$0D,$00,$02,$00,$00,$7F,$13,$00,$30,$00
    .byte $0F,$0B,$04,$00
B015_B652:
; data region $02B652-$02B652 (code): bank 015 $B652-$B652: handler $B652, entry 13 of the Air War wave-script command table $B4AC (instructions decoded from that entry)
    RTS                         ; B652
AirWarCheckCollisions:
; not paused and player not exploding: odd frames AirWarCheckShotHits, even frames AirWarCheckPlayerHitsEnemy and AirWarCheckBulletHitsPlayer
    LDA ShooterPaused           ; B653
    BNE B015_B66B               ; B655
    LDA ShooterPlayerType       ; B657
    CMP #$04                    ; B659
    BEQ B015_B66B               ; B65B
    LDA ShooterFrameCount       ; B65D
    LSR A                       ; B65F
    BCC B015_B665               ; B660
    JMP AirWarCheckShotHits     ; B662
B015_B665:
    JSR AirWarCheckPlayerHitsEnemy; B665
    JSR AirWarCheckBulletHitsPlayer; B668
B015_B66B:
    RTS                         ; B66B
AirWarCheckShotHits:
; every live, hittable enemy with HP $0530 against all shots (AirWarCheckShotHitsEnemy)
    LDX #$00                    ; B66C
B015_B66E:
    TXA                         ; B66E
    PHA                         ; B66F
    LDA EngineSpeedOld,X        ; B670
    BPL B015_B688               ; B672
    AND #$40                    ; B674
    BNE B015_B688               ; B676
    LDA ObjHitTop,X             ; B678
    BEQ B015_B688               ; B67B
    JSR AirWarGetEnemyBox       ; B67D
    LDY #$0F                    ; B680
B015_B682:
    JSR AirWarCheckShotHitsEnemy; B682
    DEY                         ; B685
    BPL B015_B682               ; B686
B015_B688:
    PLA                         ; B688
    TAX                         ; B689
    INX                         ; B68A
    CPX #$10                    ; B68B
    BNE B015_B66E               ; B68D
    RTS                         ; B68F
AirWarCheckShotHitsEnemy:
; shot Y (live, type not 0) against the enemy box; on a hit AirWarDamageEnemy and stop testing this enemy
    TYA                         ; B690
    PHA                         ; B691
    LDA a:ObjRecord,Y           ; B692
    BPL B015_B6A7               ; B695
    LDA ShotType,Y              ; B697
    BEQ B015_B6A7               ; B69A
    JSR AirWarTestShotOverlap   ; B69C
    BCS B015_B6A7               ; B69F
    PLA                         ; B6A1
    PLA                         ; B6A2
    PLA                         ; B6A3
    JMP B015_B688               ; B6A4
B015_B6A7:
    PLA                         ; B6A7
    TAY                         ; B6A8
    RTS                         ; B6A9
AirWarTestShotOverlap:
; shot position / 2 within $EA/$EB of the enemy centre $E8/$E9: AirWarDamageEnemy, carry clear
    LDA ShotX,Y                 ; B6AA
    LSR A                       ; B6AD
    SEC                         ; B6AE
    SBC WorkX                   ; B6AF
    BPL B015_B6B8               ; B6B1
    EOR #$FF                    ; B6B3
    CLC                         ; B6B5
    ADC #$01                    ; B6B6
B015_B6B8:
    CMP WorkHalfWidth           ; B6B8
    BCS B015_B6D3               ; B6BA
    LDA ObjXFrac,Y              ; B6BC
    LSR A                       ; B6BF
    SEC                         ; B6C0
    SBC WorkY                   ; B6C1
    BPL B015_B6CA               ; B6C3
    EOR #$FF                    ; B6C5
    CLC                         ; B6C7
    ADC #$01                    ; B6C8
B015_B6CA:
    CMP WorkHalfHeight          ; B6CA
    BCS B015_B6D3               ; B6CC
    JSR AirWarDamageEnemy       ; B6CE
    CLC                         ; B6D1
    RTS                         ; B6D2
B015_B6D3:
    SEC                         ; B6D3
    RTS                         ; B6D4
AirWarGetEnemyBox:
; $E8/$E9 = enemy X/Y / 2, $EA/$EB = half sizes from the table at $BD9B + 4
    LDA ObjSpeedXHi,X           ; B6D5
    LSR A                       ; B6D8
    STA WorkX                   ; B6D9
    LDA ObjHitBy,X              ; B6DB
    LSR A                       ; B6DE
    STA WorkY                   ; B6DF
    LDA ObjAnimFrames,X         ; B6E1
    ASL A                       ; B6E4
    TAY                         ; B6E5
    LDA B015_BD9B,Y             ; B6E6
    CLC                         ; B6E9
    ADC #$04                    ; B6EA
    STA WorkHalfWidth           ; B6EC
    LDA B015_BD9C,Y             ; B6EE
    CLC                         ; B6F1
    ADC #$04                    ; B6F2
    STA WorkHalfHeight          ; B6F4
    RTS                         ; B6F6
AirWarDestroyAllEnemies:
; wave command $29: AirWarDestroyEnemy for each of the 16 enemy slots in use ($B0,X bit 7); no wave script has this command
; data region $02B6F7-$02B6F7 (code): bank 015 $B6F7: opcode of LDX #$0F, the first instruction of the subroutine $B6F7 (loop over the 16 enemy slots, JSR $B74F for each live one), called by JSR $B6F7 at $B366 and JMP $B6F7 at $B704; the rest is the code region at $02B6F8; its CPU-read flag alone is the discarded read after the RTS at $B6F6
    LDX #$0F                    ; B6F7
B015_B6F9:
    LDA EngineSpeedOld,X        ; B6F9
    BPL B015_B700               ; B6FB
    JSR AirWarDestroyEnemy      ; B6FD
B015_B700:
    DEX                         ; B700
    BPL B015_B6F9               ; B701
    RTS                         ; B703
; data region $02B704-$02B713 (unused): bank 015 $B704-$B713: JMP $B6F7 at $B704 and a routine $B707 (LDX #$0F / LDA $B0,X / BPL $B713 / JSR $B74F / DEX / BPL $B709 / RTS: runs $B74F for the live enemies, like $B6F7 with the branch reversed) that nothing calls: no operand, data word or lo/hi immediate pair in bank 015 gives $B704 or $B707, and no recording executes it
    .byte $4C,$F7,$B6,$A2,$0F,$B5,$B0,$10,$06,$20,$4F,$B7,$CA,$10,$F6,$60
AirWarRemoveShot:
; shot Y: type and frame 0
    LDA #$00                    ; B714
    STA ShotType,Y              ; B716
    STA ShotFrame,Y             ; B719
    RTS                         ; B71C
B015_B71D:
    RTS                         ; B71D
AirWarDamageEnemy:
; removes the shot (kept if it has bit 6 on a last hit); HP $0530 negative = cannot be destroyed; else HP - 1, at 0 AirWarAddEnemyScore and the death handler from the table at $B80F
    JSR AirWarStartHitFlash     ; B71E
    LDA ObjHitTop,X             ; B721
    BMI AirWarRemoveShot        ; B724
    CMP #$01                    ; B726
    BNE B015_B731               ; B728
    LDA a:ObjRecord,Y           ; B72A
    AND #$40                    ; B72D
    BNE B015_B734               ; B72F
B015_B731:
    JSR AirWarRemoveShot        ; B731
B015_B734:
    DEC ObjHitTop,X             ; B734
    BNE B015_B71D               ; B737
    JSR AirWarAddEnemyScore     ; B739
    LDA ObjAnimFrames,X         ; B73C
    ASL A                       ; B73F
    TAY                         ; B740
    LDA B015_B80F,Y             ; B741
    STA WorkVecX                ; B744
    LDA B015_B810,Y             ; B746
    STA WorkVecX+1              ; B749
    JMP (WorkVecX)              ; B74B
B015_B74E:
; data region $02B74E-$02B765 (code): bank 015 $B74E-$B765: subroutine $B74F called by JSR at $B6FD (in code reached from handler $B366, entry 41 of the Air War wave-script command table $B4AC) (instructions decoded from that entry)
    RTS                         ; B74E
AirWarDestroyEnemy:
; enemy X with HP $0530 not negative: jumps to its death handler from the table at $B80F, as AirWarDamageEnemy at HP 0 but without the score
    LDA ObjHitTop,X             ; B74F
    BMI B015_B74E               ; B752
    LDA ObjAnimFrames,X         ; B754
    ASL A                       ; B757
    TAY                         ; B758
    LDA B015_B80F,Y             ; B759
    STA WorkVecX                ; B75C
    LDA B015_B810,Y             ; B75E
    STA WorkVecX+1              ; B761
    JMP (WorkVecX)              ; B763
; data region $02B766-$02B767 (unused): bank 015 $B766-$B767: two RTS bytes after the JMP ($00E0) at $B763 that ends $B74F: no branch, operand, data word or lo/hi pair in bank 015 reaches $B766/$B767
    .byte $60,$60
AirWarCheckPlayerHitsEnemy:
; player box against every live enemy: types >= $25 are pick-ups (AirWarCollectPowerUp), others kill the player unless invincible
    LDA ShooterPlayerType       ; B768
    BNE B015_B7C3               ; B76A
    LDA ShooterPlayerX          ; B76C
    LSR A                       ; B76E
    STA WorkX                   ; B76F
    LDA ShooterPlayerY          ; B771
    LSR A                       ; B773
    STA WorkY                   ; B774
    LDA #$0F                    ; B776
    STA ShooterLoopCount        ; B778
B015_B77A:
    LDX ShooterLoopCount        ; B77A
    LDA EngineSpeedOld,X        ; B77C
    BPL B015_B7BF               ; B77E
    LDA EngineSpeedOld,X        ; B780
    AND #$20                    ; B782
    BNE B015_B7BF               ; B784
    LDA ObjAnimFrames,X         ; B786
    ASL A                       ; B789
    TAY                         ; B78A
    LDA B015_BD9B,Y             ; B78B
    CLC                         ; B78E
    ADC #$02                    ; B78F
    STA WorkHalfWidth           ; B791
    LDA ObjSpeedXHi,X           ; B793
    LSR A                       ; B796
    SEC                         ; B797
    SBC WorkX                   ; B798
    BPL B015_B7A1               ; B79A
    EOR #$FF                    ; B79C
    CLC                         ; B79E
    ADC #$01                    ; B79F
B015_B7A1:
    CMP WorkHalfWidth           ; B7A1
    BCS B015_B7BF               ; B7A3
    LDA B015_BD9C,Y             ; B7A5
    CLC                         ; B7A8
    ADC #$02                    ; B7A9
    STA WorkHalfHeight          ; B7AB
    LDA ObjHitBy,X              ; B7AD
    LSR A                       ; B7B0
    SEC                         ; B7B1
    SBC WorkY                   ; B7B2
    BPL B015_B7BB               ; B7B4
    EOR #$FF                    ; B7B6
    CLC                         ; B7B8
    ADC #$01                    ; B7B9
B015_B7BB:
    CMP WorkHalfHeight          ; B7BB
    BCC B015_B7C4               ; B7BD
B015_B7BF:
    DEC ShooterLoopCount        ; B7BF
    BPL B015_B77A               ; B7C1
B015_B7C3:
    RTS                         ; B7C3
B015_B7C4:
    LDA ObjAnimFrames,X         ; B7C4
    SEC                         ; B7C7
    SBC #$25                    ; B7C8
    BCS B015_B7F8               ; B7CA
    BIT ShooterPlayerFlags      ; B7CC
    BVS B015_B7BF               ; B7CE
    LDA ObjHitTop,X             ; B7D0
    BEQ B015_B7BF               ; B7D3
    JMP AirWarKillPlayer        ; B7D5
AirWarKillPlayer:
; unless invincible ($98 bit 6): sound $12, player type 1 (exploding), frame 0
    BIT ShooterPlayerFlags      ; B7D8
    BVS B015_B7F7               ; B7DA
    LDA #$12                    ; B7DC
    STA SndRequest              ; B7DE
    LDA ShooterPlayerFlags      ; B7E1
    ORA #$04                    ; B7E3
    STA ShooterPlayerFlags      ; B7E5
    LDA #$01                    ; B7E7
    STA ShooterPlayerType       ; B7E9
    LDA #$00                    ; B7EB
    STA ShooterPlayerFrame      ; B7ED
    STA InvincibleTimer         ; B7EF
    LDA ShooterPlayerFlags      ; B7F1
    ORA #$44                    ; B7F3
    STA ShooterPlayerFlags      ; B7F5
B015_B7F7:
    RTS                         ; B7F7
B015_B7F8:
    JSR AirWarCollectPowerUp    ; B7F8
    RTS                         ; B7FB
AirWarCollectPowerUp:
; sound $10, removes the item; power $D9 + 1, or score at full power
    LDA #$10                    ; B7FC
    STA SndRequest              ; B7FE
    LSR EngineSpeedOld,X        ; B801
    LDA ShotPower               ; B803
    CMP #$02                    ; B805
    BNE B015_B80C               ; B807
    JMP AirWarAddEnemyScore     ; B809
B015_B80C:
    INC ShotPower               ; B80C
    RTS                         ; B80E
B015_B80F:
; data region $02B80F-$02B80F (table): bank 015 $B80F: low byte of entry 0 ($B877) of the word table $B80F, read by LDA $B80F,Y at $B741 with Y = 2 * enemy type $0480,X after AirWarAddEnemyScore; the high byte is the table line at $02B810, read by the next LDA at $B746; not shown: that an enemy of type 0 is ever destroyed (entries 1-3 hold the same $B877 and are the ones recordings read)
    .byte $77
B015_B810:
; data region $02B810-$02B810 (table): bank 015 $B810-$B810: high byte of entry 0 ($B877) of the word table $B80F, read by LDA $B80F,Y / $B810,Y at $B759/$B75E with Y = 2 * enemy type, then JMP ($00E0) at $B763
    .byte $B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77
    .byte $B8
    .addr B015_B877             ; B821
    .byte $77,$B8,$77,$B8,$77,$B8,$6B,$B8
; data region $02B82B-$02B86A (table): bank 015 $B82B-$B86A: entries 14-45 of the word table $B80F (46 entries, $B80F-$B86A, before the code at $B86B), read by LDA $B80F,Y / $B810,Y at $B759/$B75E with Y = 2 * enemy type
    .byte $77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8
    .byte $77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8
    .byte $77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8
    .byte $77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8,$77,$B8
    LDA #$00                    ; B86B
    STA $065F                   ; B86D
    LDA #$01                    ; B870
    STA WaveWaitDone            ; B872
    JMP B015_B877               ; B874
B015_B877:
    LDA #$11                    ; B877
    STA SndRequest              ; B879
    LDA #$20                    ; B87C
    STA ObjShooterByte46,X      ; B87E
    LDA ShooterFrameCount       ; B881
    LSR A                       ; B883
    LSR A                       ; B884
    AND #$01                    ; B885
    ORA #$8E                    ; B887
    STA EngineSpeedOld,X        ; B889
    LDA #$21                    ; B88B
    STA ObjAnimFrames,X         ; B88D
    LDA #$00                    ; B890
    STA ObjSpeedYLo,X           ; B892
    STA ObjHitTop,X             ; B895
    LDA #$06                    ; B898
    STA ObjDataPtrLo,X          ; B89A
    TXA                         ; B89D
    EOR ShooterFrameCount       ; B89E
    ASL A                       ; B8A0
    ASL A                       ; B8A1
    ASL A                       ; B8A2
    STA ObjProBank,X            ; B8A3
    TXA                         ; B8A6
    EOR $0641                   ; B8A7
    STA ObjSpriteAttr,X         ; B8AA
    INC $0666                   ; B8AD
    BNE B015_B8B5               ; B8B0
    INC $0667                   ; B8B2
B015_B8B5:
    LDA $0666                   ; B8B5
    AND #$0F                    ; B8B8
    BNE B015_B8D4               ; B8BA
    LDA $0666                   ; B8BC
    LSR A                       ; B8BF
    LSR A                       ; B8C0
    LSR A                       ; B8C1
    LSR A                       ; B8C2
    AND #$07                    ; B8C3
    ASL A                       ; B8C5
    TAY                         ; B8C6
    LDA B015_B8D5,Y             ; B8C7
    STA WorkVecX                ; B8CA
    LDA B015_B8D5+1,Y           ; B8CC
    STA WorkVecX+1              ; B8CF
    JMP (WorkVecX)              ; B8D1
B015_B8D4:
    RTS                         ; B8D4
B015_B8D5:
; data region $02B8D5-$02B8D5 (table): bank 015 $B8D5: low byte of entry 0 ($B928) of the 8-word jump table $B8D5, read by LDA $B8D5,Y at $B8C7 with Y = (($0666 / 16) AND 7) * 2 (LSR x4 / AND #$07 / ASL at $B8BF-$B8C5), so the index is 0-7; the high byte is the table line at $02B8D6, read by the LDA at $B8CC before JMP ($00E0)
    .addr B015_B928             ; B8D5
    .addr LFE9B                 ; B8D7
    .addr B015_B928             ; B8D9
    .addr LFE9B                 ; B8DB
    .addr B015_B928             ; B8DD
    .addr LFE9B                 ; B8DF
; data region $02B8E1-$02B8E4 (table): bank 015 $B8E1-$B8E4: entries 6-7 ($B928, $FE9B) of the word table $B8D5, read by LDA $B8D5,Y / $B8D6,Y at $B8C7/$B8CC with Y = ($0666 / 16 AND 7) * 2
    .addr B015_B928             ; B8E1
    .addr LFE9B                 ; B8E3
; data region $02B8E5-$02B8EC (unused): bank 015 $B8E5-$B8EC: an 8-byte table ($01 $00 $01 $01 $00 $00 $00 $00) between the 8-entry word table $B8D5 (the pick-up drop handlers, indexed by ($0666 / 16 AND 7) * 2 at $B8C7/$B8CC) and the uncalled LDA #$25 at $B8ED. Certain: nothing reads it. The indexed operands of bank 015 with a base in the 255 bytes below are LDA $B8D5,Y / $B8D6,Y ($B8C7/$B8CC, Y = 0-14, last byte $B8E4) and LDA $B80F,Y / $B810,Y ($B741/$B746 and $B759/$B75E, Y = 2 * enemy type; the types stored in $0480 are record byte 6 = 1-13 at $FD3B, #$21 at $B88D, #$27 at $B92F and the $20 that $B87E leaves in $0570 for $B28B, so Y <= $4E); no absolute operand, data word or lo/hi immediate pair in bank 015 or the fixed banks 01E/01F gives $B8E5-$B8EC, and no recording reads it. Aero Engine has the same eight bytes at $B6F7 (bank 016), also right before its uncalled LDA #$25. Inferred: one byte per entry of the 8-entry drop table (the same index 0-7), a per-drop choice left from an earlier drop routine; $25 is the lowest pick-up type (SBC #$25 at $B7C8), while the final code always creates type $27 ($B92D)
    .byte $01,$00,$01,$01,$00,$00,$00,$00
; data region $02B8ED-$02B8EE (unused): bank 015 $B8ED-$B8EE: LDA #$25 that falls into $B8EF (the enemy-spawn code entered by BPL $B8EF at $B93E with A = 2); no branch, jump, data word or immediate lo/hi pair in bank 015 or the fixed banks targets $B8ED, and no recording executes it (Aero Engine has the same LDA #$25 as an uncalled RTS-terminated routine at $016:$B700)
    .byte $A9,$25
B015_B8EF:
    STA ShooterLoopCount        ; B8EF
    LDA #$88                    ; B8F1
    ORA ShooterLoopCount        ; B8F3
    STA a:EngineSpeedOld,Y      ; B8F5
    LDA #$60                    ; B8F8
    STA ObjAnimListLo,Y         ; B8FA
    LDA #$00                    ; B8FD
    STA ObjParent,Y             ; B8FF
    STA ObjAngle,Y              ; B902
    STA ObjHandlerLo,Y          ; B905
    STA ObjDataPtrLo,Y          ; B908
    STA ObjHitTop,Y             ; B90B
    LDA ObjHitBy,X              ; B90E
    STA ObjHitBy,Y              ; B911
    LDA ObjSpeedXHi,X           ; B914
    STA ObjSpeedXHi,Y           ; B917
    BMI B015_B921               ; B91A
    CLC                         ; B91C
    ADC #$18                    ; B91D
    BNE B015_B924               ; B91F
B015_B921:
    SEC                         ; B921
    SBC #$18                    ; B922
B015_B924:
    STA ObjProBank,Y            ; B924
    RTS                         ; B927
B015_B928:
    JSR FindFreeEnemySlotY      ; B928
    BMI B015_B940               ; B92B
    LDA #$27                    ; B92D
    STA ObjAnimFrames,Y         ; B92F
    LDA #$00                    ; B932
    STA ObjSpeedYLo,Y           ; B934
    LDA #$14                    ; B937
    STA ObjHitBottom,Y          ; B939
    LDA #$02                    ; B93C
    BPL B015_B8EF               ; B93E
B015_B940:
    DEC $0666                   ; B940
    RTS                         ; B943
AirWarStartHitFlash:
; when $065F is set, $0661 = 3 (palette flash)
    LDA $065F                   ; B944
    BEQ B015_B94E               ; B947
    LDA #$03                    ; B949
    STA $0661                   ; B94B
B015_B94E:
    RTS                         ; B94E
AirWarAddEnemyScore:
; $0540 of the enemy: low nibble = digit, high nibble = amount; AirWarAddScore
    LDA ObjHitBottom,X          ; B94F
    AND #$0F                    ; B952
    STA WorkVecX                ; B954
    LDA ObjHitBottom,X          ; B956
    LSR A                       ; B959
    LSR A                       ; B95A
    LSR A                       ; B95B
    LSR A                       ; B95C
    STA WorkVecX+1              ; B95D
    TXA                         ; B95F
    PHA                         ; B960
    JSR AirWarAddScore          ; B961
    PLA                         ; B964
    TAX                         ; B965
    RTS                         ; B966
AirWarAddScore:
; adds $E1 to score digit $E0 of $0674-$067A with decimal carry
    LDX WorkVecX                ; B967
    LDA WorkVecX+1              ; B969
B015_B96B:
    CLC                         ; B96B
    ADC $0674,X                 ; B96C
    STA $0674,X                 ; B96F
    CMP #$0A                    ; B972
    BCC B015_B98A               ; B974
    SBC #$0A                    ; B976
    STA $0674,X                 ; B978
    LDA #$01                    ; B97B
    INX                         ; B97D
    CPX #$07                    ; B97E
    BNE B015_B96B               ; B980
    LDA #$09                    ; B982
B015_B984:
    STA $0673,X                 ; B984
    DEX                         ; B987
    BNE B015_B984               ; B988
B015_B98A:
    RTS                         ; B98A
AirWarCheckBulletHitsPlayer:
; every live bullet within the player box (8 + size table $B9F3/$B9FD): marks it and AirWarKillPlayer
    LDA ShooterPlayerFlags      ; B98B
    BMI B015_B990               ; B98D
    RTS                         ; B98F
B015_B990:
    LDA ShooterPlayerX          ; B990
    STA WorkX                   ; B992
    LDA ShooterPlayerY          ; B994
    STA WorkY                   ; B996
    LDA #$08                    ; B998
    STA WorkHalfWidth           ; B99A
    LDA #$08                    ; B99C
    STA WorkHalfHeight          ; B99E
    LDY #$0F                    ; B9A0
B015_B9A2:
    LDA ObjStepYHi,Y            ; B9A2
    BPL B015_B9EC               ; B9A5
    TXA                         ; B9A7
    PHA                         ; B9A8
    LDX ObjStepXLo,Y            ; B9A9
    LDA B015_B9F3,X             ; B9AC
    CLC                         ; B9AF
    ADC WorkHalfWidth           ; B9B0
    STA WorkVecX                ; B9B2
    LDA B015_B9FD,X             ; B9B4
    CLC                         ; B9B7
    ADC WorkHalfHeight          ; B9B8
    STA WorkVecX+1              ; B9BA
    PLA                         ; B9BC
    TAX                         ; B9BD
    LDA $0600,Y                 ; B9BE
    SEC                         ; B9C1
    SBC WorkX                   ; B9C2
    BPL B015_B9CB               ; B9C4
    EOR #$FF                    ; B9C6
    CLC                         ; B9C8
    ADC #$01                    ; B9C9
B015_B9CB:
    CMP WorkVecX                ; B9CB
    BCS B015_B9EC               ; B9CD
    LDA ObjAccelXLo,Y           ; B9CF
    SEC                         ; B9D2
    SBC WorkY                   ; B9D3
    BPL B015_B9DC               ; B9D5
    EOR #$FF                    ; B9D7
    CLC                         ; B9D9
    ADC #$01                    ; B9DA
B015_B9DC:
    CMP WorkVecX+1              ; B9DC
    BCS B015_B9EC               ; B9DE
    LDA ObjStepYHi,Y            ; B9E0
    ASL A                       ; B9E3
    BMI B015_B9EC               ; B9E4
    STA ObjStepYHi,Y            ; B9E6
    JSR AirWarKillPlayer        ; B9E9
B015_B9EC:
    DEY                         ; B9EC
    BPL B015_B9A2               ; B9ED
    RTS                         ; B9EF
; data region $02B9F0-$02B9F0 (unused): bank 015 $B9F0: opcode $4C of the JMP $B7D8 whose operand is the unused region at $02B9F1: no JSR/JMP operand, table word or lo/hi immediate pair in bank 015 or the fixed banks gives $B9F0, and the RTS at $B9EF ends the code before it
    .byte $4C
; data region $02B9F1-$02B9F2 (unused): bank 015 $B9F1-$B9F2: operand of JMP $B7D8 at $B9F0, after the RTS at $B9EF: no operand, data word or lo/hi immediate pair in bank 015 gives $B9F0, and no recording executes it
    .byte $D8,$B7
B015_B9F3:
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$06
B015_B9FD:
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$06
B015_BA07:
    .byte $2C,$FF,$30,$FE,$30,$03,$21,$0F,$23,$FF,$23,$01,$23,$01,$2C,$08
    .byte $2E,$2D,$2C,$08,$00,$00,$10,$2D,$2C,$08,$2E,$2D,$2C,$08,$00,$10
    .byte $10,$2D,$2C,$08,$2E,$2D,$2C,$08,$08,$00,$10,$09,$00,$10,$2D,$2C
    .byte $08,$2E,$2D,$2C,$04,$01,$00,$B0,$2D,$2C,$08,$2E,$2D,$2C,$01,$02
    .byte $22,$22,$2D,$2C,$08,$2E,$2D,$2C,$04,$01,$00,$0F,$2D,$2C,$08,$2E
    .byte $2D,$2C,$08,$2E,$2D,$2C,$04,$01,$F0,$00,$2D,$2C,$08,$2E,$2D,$2C
    .byte $01,$02,$22,$22,$2D,$2C,$08,$2E,$2D,$2C,$08,$05,$10,$10,$2D,$2C
    .byte $08,$2E,$2D,$2C,$08,$05,$10,$10,$2D,$2C,$08,$2E,$2D,$2C,$08,$06
    .byte $10,$40,$2D,$2C,$08,$2E,$2D,$2C,$08,$07,$04,$10,$2D,$2C,$08,$2E
    .byte $2D,$2C,$08,$08,$00,$20,$09,$00,$20,$2D,$2C,$08,$2E,$2D,$2C,$08
    .byte $0A,$08,$20,$2D,$2C,$08,$2E,$2D,$2C,$01,$0B,$08,$20,$2D,$2C,$08
    .byte $2E,$2D,$0C,$00,$01,$2A,$21,$0F,$23,$FF,$23,$01,$23,$01,$2C,$08
    .byte $00,$00,$10,$2D,$2C,$08,$2E,$2D,$2C,$04,$01,$00,$F0,$2D,$2C,$08
    .byte $2E
; data region $02BAD8-$02BB37 (table): bank 015 $BAD8-$BB37: commands of the Air War wave script (start $BA07, set at $A01D-$A023), read through (WaveScriptPtr),Y by AirWarRunWaveCommand $B32A and the command handlers of the table $B4AC; walking the script from $BA07 with each command's length (formation commands $00-$0C/$12-$1F 3 bytes, $21-$23/$27/$30 2, loop start $2C 2, the rest 1) parses every byte to the endless loop end $2D at $BCCE
    .byte $2D,$2C,$08,$06,$10,$40,$2D,$2C,$08,$2E,$2D,$2C,$04,$01,$00,$0F
    .byte $2D,$2C,$08,$2E,$2D,$2C,$01,$02,$22,$22,$2D,$2C,$08,$2E,$2D,$2C
    .byte $08,$08,$00,$08,$09,$00,$08,$2D,$2C,$08,$2E,$2D,$2C,$08,$2E,$2D
    .byte $2C,$08,$04,$10,$40,$2D,$2C,$08,$2E,$2D,$2C,$08,$05,$10,$10,$2D
    .byte $2C,$08,$2E,$2D,$2C,$04,$01,$F0,$00,$2D,$2C,$08,$2E,$2D,$2C,$08
    .byte $07,$04,$10,$2D,$2C,$08,$2E,$2D,$2C,$08,$08,$00,$10,$09,$00,$10
    .byte $2D,$2C,$08,$2E,$2D,$2C,$08,$0A,$08,$20,$2D,$2C,$08,$2E,$2D,$2C
    .byte $01,$0B,$08,$20,$2D,$2C,$08,$2E,$2D,$0C,$00,$01,$2A
; data region $02BB55-$02BBFF (table): bank 015 $BB55-$BBFF: commands of the Air War wave script (start $BA07, set at $A01D-$A023), read through (WaveScriptPtr),Y by AirWarRunWaveCommand $B32A and the command handlers of the table $B4AC; walking the script from $BA07 with each command's length (formation commands $00-$0C/$12-$1F 3 bytes, $21-$23/$27/$30 2, loop start $2C 2, the rest 1) parses every byte to the endless loop end $2D at $BCCE
    .byte $23,$01,$23,$01,$2C,$08,$06,$10,$40,$2D,$2C,$04,$2E,$2D,$2C,$04
    .byte $01,$00,$F0,$2D,$2C,$04,$2E,$2D,$2C,$04,$01,$F0,$00,$2D,$2C,$04
    .byte $2E,$2D,$2C,$01,$02,$22,$22,$2D,$2C,$04,$2E,$2D,$2C,$08,$08,$00
    .byte $08,$09,$00,$08,$2D,$2C,$04,$2E,$2D,$2C,$08,$03,$10,$40,$2D,$2C
    .byte $04,$2E,$2D,$2C,$08,$05,$10,$10,$2D,$2C,$04,$2E,$2D,$2C,$08,$07
    .byte $04,$10,$2D,$2C,$04,$2E,$2D,$2C,$08,$08,$00,$10,$09,$00,$10,$2D
    .byte $2C,$04,$2E,$2D,$2C,$08,$0A,$08,$20,$2D,$2C,$04,$2E,$2D,$2C,$01
    .byte $0B,$08,$20,$2D,$2C,$04,$2E,$2D,$2C,$08,$04,$10,$40,$2D,$2C,$04
    .byte $2E,$2D,$0B,$08,$20,$2C,$04,$2E,$2D,$0B,$10,$10,$2C,$04,$2E,$2D
    .byte $0B,$20,$08,$2C,$04,$2E,$2D,$0B,$40,$04,$2C,$04,$2E,$2D,$0B,$80
    .byte $02,$2C,$04,$2E,$2D,$0B,$20,$08,$2C,$04,$2E,$2D,$0B,$10,$10,$2C
    .byte $04,$2E,$2D,$0B,$08,$20,$2C,$04,$2E,$2D,$0B,$04,$40,$2C,$04,$2E
    .byte $2D,$0B,$02,$80,$2C,$10,$2E,$2D,$0C,$00,$01,$2A,$23,$01,$23,$01
    .byte $2C,$08,$06,$10,$40,$2D,$2C,$08,$2E,$2D,$2C,$08,$03,$10,$40,$2D
    .byte $2C,$08,$2E,$2D,$2C,$01,$02,$22,$22,$2D,$2C,$08,$2E,$2D,$2C,$08
    .byte $07,$04,$10,$2D,$2C,$08,$2E,$2D,$2C,$08,$04,$10,$40,$2D,$2C,$01
    .byte $0B,$08,$20,$2D,$2C,$08,$2E,$2D,$2C,$08
; data region $02BC5F-$02BCCE (table): bank 015 $BC5F-$BCCE: commands of the Air War wave script (start $BA07, set at $A01D-$A023), read through (WaveScriptPtr),Y by AirWarRunWaveCommand $B32A and the command handlers of the table $B4AC; walking the script from $BA07 with each command's length (formation commands $00-$0C/$12-$1F 3 bytes, $21-$23/$27/$30 2, loop start $2C 2, the rest 1) parses every byte to the endless loop end $2D at $BCCE
    .byte $05,$10,$10,$2D,$2C,$10,$2E,$2D,$2C,$08,$0A,$08,$20,$2D,$2C,$08
    .byte $2E,$2D,$2C,$08,$08,$00,$08,$09,$00,$08,$2D,$2C,$08,$2E,$2D,$2C
    .byte $01,$0B,$08,$20,$2D,$0B,$08,$20,$2C,$02,$2E,$2D,$0B,$10,$10,$2C
    .byte $02,$2E,$2D,$0B,$20,$08,$2C,$02,$2E,$2D,$0B,$40,$04,$2C,$02,$2E
    .byte $2D,$0B,$80,$02,$2C,$02,$2E,$2D,$0B,$20,$08,$2C,$02,$2E,$2D,$0B
    .byte $10,$10,$2C,$02,$2E,$2D,$0B,$08,$20,$2C,$02,$2E,$2D,$0B,$04,$40
    .byte $2C,$02,$2E,$2D,$0B,$02,$80,$2C,$02,$2E,$2D,$0C,$00,$01,$2A,$2D
; data region $02BCCF-$02BCCF (unused): bank 015 $BCCF-$BCCF: command $2F after the end of the Air War wave script: the $2D at $BCCE closes the loop opened by $2C $FF at $BA07, which the loop-end handler $B3EC always repeats (CMP #$FF / JMP $B3FF), so the script never reaches $BCCF; nothing else points to it
    .byte $2F
AirWarDrawStatusBar:
; 96 tiles from $BCFF to PPU $2C00 and 8 attribute bytes from $BD5F to $2FC0
    LDA #$2C                    ; BCD0
    STA PPUADDR                 ; BCD2
    LDA #$00                    ; BCD5
    STA PPUADDR                 ; BCD7
    LDX #$00                    ; BCDA
B015_BCDC:
    LDA B015_BCFF,X             ; BCDC
    STA PPUDATA                 ; BCDF
    INX                         ; BCE2
    CPX #$60                    ; BCE3
    BNE B015_BCDC               ; BCE5
    LDA #$2F                    ; BCE7
    STA PPUADDR                 ; BCE9
    LDA #$C0                    ; BCEC
    STA PPUADDR                 ; BCEE
    LDX #$00                    ; BCF1
B015_BCF3:
    LDA B015_BD5F,X             ; BCF3
    STA PPUDATA                 ; BCF6
    INX                         ; BCF9
    CPX #$08                    ; BCFA
    BNE B015_BCF3               ; BCFC
    RTS                         ; BCFE
B015_BCFF:
; data region $02BCFF-$02BCFF (map): bank 015 $BCFF: first of the 96 status bar tile bytes $BCFF-$BD5E that the loop at $BCDA-$BCE5 writes to PPU $2C00 (LDA $BCFF,X at $BCDC, X = 0-$5F, STA PPUDATA); a traced run of Air War reads it there with X = 0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$E0,$E1,$00,$E2,$E2,$E2,$E2,$00,$00,$00,$E3,$E4
    .byte $00,$E5,$E5,$E5,$E5,$E5,$E5,$E5,$E5,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B015_BD5F:
    .byte $00,$03,$00,$C0,$05,$05,$05,$00
AirWarUpdateStatusBar:
; called by the NMI routine ($F8F2): AirWarEraseLifeIcon and AirWarDrawScore
    JSR AirWarEraseLifeIcon     ; BD67
    JSR AirWarDrawScore         ; BD6A
    RTS                         ; BD6D
AirWarEraseLifeIcon:
; tile 0 at PPU $2C27 + lives $0663
    LDA #$2C                    ; BD6E
    STA PPUADDR                 ; BD70
    LDA #$27                    ; BD73
    CLC                         ; BD75
    ADC $0663                   ; BD76
    STA PPUADDR                 ; BD79
    LDA #$00                    ; BD7C
    STA PPUDATA                 ; BD7E
    RTS                         ; BD81
AirWarDrawScore:
; 8 digits $0673-$067A as tiles $E5+ at PPU $2C31
    LDA #$2C                    ; BD82
    STA PPUADDR                 ; BD84
    LDA #$31                    ; BD87
    STA PPUADDR                 ; BD89
    LDY #$07                    ; BD8C
B015_BD8E:
    LDA $0673,Y                 ; BD8E
    CLC                         ; BD91
    ADC #$E5                    ; BD92
    STA PPUDATA                 ; BD94
    DEY                         ; BD97
    BPL B015_BD8E               ; BD98
    RTS                         ; BD9A
B015_BD9B:
; data region $02BD9B-$02BD9B (table): bank 015 $BD9B: width byte of entry 0 of the enemy size table $BD9B (width, height pairs), read by LDA $BD9B,Y at $B6E6 and $B78B with Y = 2 * enemy type; the height byte is the table line at $02BD9C, read by the LDA $BD9C,Y at $B6EE; not shown: that the test is made for an enemy of type 0
    .byte $08
B015_BD9C:
; data region $02BD9C-$02BD9C (table): bank 015 $BD9C-$BD9C: entry 0 height byte of the enemy size table $BD9B (width, height pairs), read by LDA $BD9B,Y / $BD9C,Y at $B6E6/$B6EE with Y = 2 * enemy type
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$10,$10,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02BDEB-$02BDEC (table): bank 015 $BDEB-$BDEC: the width and height bytes of enemy type 40 in the size table $BD9B, read by LDA $BD9B,Y / $BD9C,Y at $B6E6/$B6EE with Y = 2 * enemy type
    .byte $08,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
