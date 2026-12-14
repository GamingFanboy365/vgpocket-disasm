; Shared engine (10 games) -- bank $016, file $02C000-$02DFFF, CPU $A000-$BFFF
; code 4054 bytes, CPU data 1612, graphics 0, untouched 2945
.segment "BANK_016"

    .byte $06
    .addr B016_A017             ; A001
    .addr B016_A0A1             ; A003
    .addr B016_A0B2             ; A005
    .addr B016_A0C2             ; A007
    .addr B016_A0FE             ; A009
    .addr B016_A11E             ; A00B
    .addr B016_A10E             ; A00D
    .addr B016_A143             ; A00F
    .addr B016_A133             ; A011
    .addr B016_A153             ; A013
    .addr B016_A21E             ; A015
B016_A017:
    .byte $19,$A0,$1B,$A0,$1D,$A0,$26,$A0,$10,$01,$00,$00,$00,$00,$44
    JSR GoBallClampMarble       ; A026
    JSR GoBallCheckHoles        ; A029
    LDA $34                     ; A02C
    AND #$08                    ; A02E
    BEQ B016_A049               ; A030
    LDA #$FE                    ; A032
    STA $05A0,X                 ; A034
    LDA #$FF                    ; A037
    STA $05A8,X                 ; A039
    LDA #$FF                    ; A03C
    STA $05B0,X                 ; A03E
    LDA $0498,X                 ; A041
    BMI B016_A049               ; A044
    JSR StopObjectY             ; A046
B016_A049:
    LDA $34                     ; A049
    AND #$04                    ; A04B
    BEQ B016_A066               ; A04D
    LDA #$02                    ; A04F
    STA $05A0,X                 ; A051
    LDA #$00                    ; A054
    STA $05A8,X                 ; A056
    LDA #$00                    ; A059
    STA $05B0,X                 ; A05B
    LDA $0498,X                 ; A05E
    BPL B016_A066               ; A061
    JSR StopObjectY             ; A063
B016_A066:
    LDA $34                     ; A066
    AND #$02                    ; A068
    BEQ B016_A083               ; A06A
    LDA #$FE                    ; A06C
    STA $05B8,X                 ; A06E
    LDA #$FF                    ; A071
    STA $05C0,X                 ; A073
    LDA #$FF                    ; A076
    STA $05C8,X                 ; A078
    LDA $04B0,X                 ; A07B
    BMI B016_A083               ; A07E
    JSR StopObjectX             ; A080
B016_A083:
    LDA $34                     ; A083
    AND #$01                    ; A085
    BEQ B016_A0A0               ; A087
    LDA #$02                    ; A089
    STA $05B8,X                 ; A08B
    LDA #$00                    ; A08E
    STA $05C0,X                 ; A090
    LDA #$00                    ; A093
    STA $05C8,X                 ; A095
    LDA $04B0,X                 ; A098
    BPL B016_A0A0               ; A09B
    JSR StopObjectX             ; A09D
B016_A0A0:
    RTS                         ; A0A0
B016_A0A1:
    .byte $A3,$A0,$A5,$A0,$A7,$A0,$B1,$A0,$30,$02,$00,$00,$00,$00,$45,$FF
    RTS                         ; A0B1
B016_A0B2:
    .byte $B4,$A0,$B6,$A0,$B8,$A0,$C1,$A0,$10,$01,$00,$00,$00,$00,$46,$60
B016_A0C2:
    .byte $C4,$A0,$C6,$A0,$C8,$A0,$D3,$A0,$10,$01,$00,$00,$00,$00,$47,$48
    .byte $49
    LDA $0620                   ; A0D3
    CMP #$03                    ; A0D6
    BCS B016_A0E9               ; A0D8
    LDA $04B8,X                 ; A0DA
    ORA #$20                    ; A0DD
    STA $04B8,X                 ; A0DF
    LDA $0620                   ; A0E2
    STA $0478,X                 ; A0E5
    RTS                         ; A0E8
B016_A0E9:
    JSR ClearObject             ; A0E9
    LDA #$09                    ; A0EC
    STA $A0                     ; A0EE
    JSR GoBallSpawnMessage      ; A0F0
    LDA #$00                    ; A0F3
    STA $0620                   ; A0F5
    LDA #$45                    ; A0F8
    JSR SetStateMajor           ; A0FA
    RTS                         ; A0FD
B016_A0FE:
    .byte $00,$A1,$02,$A1,$04,$A1,$0D,$A1,$10,$01,$00,$00,$00,$00,$4B
    RTS                         ; A10D
B016_A10E:
    .byte $10,$A1,$12,$A1,$14,$A1,$1D,$A1,$10,$01,$00,$00,$00,$00,$4D
    RTS                         ; A11D
B016_A11E:
    .byte $20,$A1,$22,$A1,$24,$A1,$32,$A1,$20,$06,$00,$00,$00,$00,$4C,$FF
    .byte $4C,$FF,$4C,$FF
    RTS                         ; A132
B016_A133:
    .byte $35,$A1,$37,$A1,$39,$A1,$42,$A1,$10,$01,$00,$00,$00,$00,$4F
    RTS                         ; A142
B016_A143:
    .byte $45,$A1,$47,$A1,$49,$A1,$52,$A1,$10,$01,$00,$00,$00,$00,$4E
    RTS                         ; A152
B016_A153:
    .byte $55,$A1,$57,$A1,$59,$A1,$62,$A1,$10,$01,$00,$00,$00,$00,$50
    RTS                         ; A162
GoBallCheckHoles:
; GoBallForEachHole over the hole list at $0632 with the per-hole test at $A176
    LDA #$32                    ; A163
    STA $00                     ; A165
    LDA #$06                    ; A167
    STA $01                     ; A169
    LDA #<B016_A176             ; A16B
    STA $02                     ; A16D
    LDA #>B016_A176             ; A16F
    STA $03                     ; A171
    JMP GoBallForEachHole       ; A173
B016_A176:
    LDA $0438,X                 ; A176
    SEC                         ; A179
    SBC $0633,Y                 ; A17A
    BCS B016_A184               ; A17D
    EOR #$FF                    ; A17F
    CLC                         ; A181
    ADC #$01                    ; A182
B016_A184:
    STA $0607                   ; A184
    LDA $0607                   ; A187
    CMP #$04                    ; A18A
    BCS B016_A1AF               ; A18C
    JSR GoBallCheckHoleY        ; A18E
    JMP B016_A1AF               ; A191
GoBallCheckHoleY:
; |marble Y - hole Y $0634,Y| < 4: the marble falls in (sound $1B, ClearObject); star hole (type 4): message 7, time $0617 + 3, next hole $0614; other: $0620 + 1 (marbles), message 8; SetStateMajor $44
    LDA $0420,X                 ; A194
    SEC                         ; A197
    SBC $0634,Y                 ; A198
    BCS B016_A1A2               ; A19B
    EOR #$FF                    ; A19D
    CLC                         ; A19F
    ADC #$01                    ; A1A0
B016_A1A2:
    STA $0608                   ; A1A2
    LDA $0608                   ; A1A5
    CMP #$04                    ; A1A8
    BCC B016_A1B0               ; A1AA
    JMP B016_A1AF               ; A1AC
B016_A1AF:
    RTS                         ; A1AF
B016_A1B0:
    LDA #$1B                    ; A1B0
    STA $07CD                   ; A1B2
    JSR ClearObject             ; A1B5
    LDA $0632,Y                 ; A1B8
    CMP #$04                    ; A1BB
    BNE B016_A1EB               ; A1BD
    LDA #$07                    ; A1BF
    STA $A0                     ; A1C1
    JSR GoBallSpawnMessage      ; A1C3
    LDA $0617                   ; A1C6
    CLC                         ; A1C9
    ADC #$03                    ; A1CA
    CMP #$36                    ; A1CC
    BCS B016_A1D6               ; A1CE
    CLC                         ; A1D0
    ADC #$03                    ; A1D1
    STA $0617                   ; A1D3
B016_A1D6:
    LDA $0614                   ; A1D6
    CMP #$06                    ; A1D9
    BNE B016_A1E2               ; A1DB
    LDA #$FF                    ; A1DD
    STA $0614                   ; A1DF
B016_A1E2:
    INC $0614                   ; A1E2
    LDA #$44                    ; A1E5
    JSR SetStateMajor           ; A1E7
    RTS                         ; A1EA
B016_A1EB:
    INC $0620                   ; A1EB
    LDA $0620                   ; A1EE
    CMP #$03                    ; A1F1
    BCS B016_A201               ; A1F3
    LDA #$08                    ; A1F5
    STA $A0                     ; A1F7
    JSR GoBallSpawnMessage      ; A1F9
    LDA #$44                    ; A1FC
    JSR SetStateMajor           ; A1FE
B016_A201:
    RTS                         ; A201
GoBallForEachHole:
; calls ($02) for each record at ($00) (step $0603) until one with bit 0 set
    LDY #$00                    ; A202
B016_A204:
    LDA ($00),Y                 ; A204
    AND #$01                    ; A206
    BNE B016_A21D               ; A208
    LDA #$A2                    ; A20A
    PHA                         ; A20C
    LDA #$13                    ; A20D
    PHA                         ; A20F
    JMP ($0002)                 ; A210
    .byte $EA
    TYA                         ; A214
    CLC                         ; A215
    ADC $0603                   ; A216
    TAY                         ; A219
    JMP B016_A204               ; A21A
B016_A21D:
    RTS                         ; A21D
B016_A21E:
    .byte $20,$A2,$22,$A2,$24,$A2,$2D,$A2,$80,$01,$00,$00,$00,$00,$51
    LDA $3D                     ; A22D
    BNE B016_A235               ; A22F
    JSR ClearObject             ; A231
    RTS                         ; A234
B016_A235:
    LDA #$80                    ; A235
    STA $04C8,X                 ; A237
    LDA #$60                    ; A23A
    STA $0448,X                 ; A23C
    LDA #$80                    ; A23F
    STA $0450,X                 ; A241
    LDA $0458,X                 ; A244
    CMP #$FF                    ; A247
    BEQ B016_A24F               ; A249
    LDA #$80                    ; A24B
    STA $3D                     ; A24D
B016_A24F:
    RTS                         ; A24F
GoBallSpawnMessage:
; record at $A0 (type from the caller's $A0) at Y $68, X $78, handler bank 6, frame bank 7, palette 4; $0602 = 1; SpawnObjectSlots1to5
    LDA #$00                    ; A250
    STA $A1                     ; A252
    LDA #$00                    ; A254
    STA $A2                     ; A256
    LDA #$00                    ; A258
    STA $A3                     ; A25A
    LDA #$68                    ; A25C
    STA $A4                     ; A25E
    LDA #$00                    ; A260
    STA $A5                     ; A262
    LDA #$78                    ; A264
    STA $A6                     ; A266
    LDA #$00                    ; A268
    STA $A7                     ; A26A
    LDA #$01                    ; A26C
    STA $0602                   ; A26E
    LDA #$00                    ; A271
    STA $A8                     ; A273
    LDA #$00                    ; A275
    STA $A9                     ; A277
    LDA #$FF                    ; A279
    STA $AA                     ; A27B
    LDA #$00                    ; A27D
    STA $AB                     ; A27F
    LDA #$06                    ; A281
    STA $AC                     ; A283
    LDA #$07                    ; A285
    STA $AD                     ; A287
    LDA #$04                    ; A289
    STA $AE                     ; A28B
    LDA #$00                    ; A28D
    STA $AF                     ; A28F
    LDA #$A0                    ; A291
    STA $04                     ; A293
    LDA #$00                    ; A295
    STA $05                     ; A297
    JSR SpawnObjectSlots1to5    ; A299
    RTS                         ; A29C
GoBallClampMarble:
; stops the marble (speed, acceleration, last step undone) at the board edges: Y $2C-$D4, X $1C-$E4
    LDA $0420,X                 ; A29D
    CMP #$80                    ; A2A0
    BCS B016_A2B9               ; A2A2
    LDA $0498,X                 ; A2A4
    BPL B016_A2CE               ; A2A7
    LDA $0420,X                 ; A2A9
    CMP #$2C                    ; A2AC
    BCS B016_A2CE               ; A2AE
    JSR StopObjectY             ; A2B0
    JSR ClearObjectAccelY       ; A2B3
    JSR UndoMoveObjectY         ; A2B6
B016_A2B9:
    LDA $0498,X                 ; A2B9
    BMI B016_A2CE               ; A2BC
    LDA $0420,X                 ; A2BE
    CMP #$D4                    ; A2C1
    BCC B016_A2CE               ; A2C3
    JSR StopObjectY             ; A2C5
    JSR ClearObjectAccelY       ; A2C8
    JSR UndoMoveObjectY         ; A2CB
B016_A2CE:
    LDA $0438,X                 ; A2CE
    CMP #$80                    ; A2D1
    BCS B016_A2EA               ; A2D3
    LDA $04B0,X                 ; A2D5
    BPL B016_A2FF               ; A2D8
    LDA $0438,X                 ; A2DA
    CMP #$1C                    ; A2DD
    BCS B016_A2FF               ; A2DF
    JSR StopObjectX             ; A2E1
    JSR ClearObjectAccelX       ; A2E4
    JSR UndoMoveObjectX         ; A2E7
B016_A2EA:
    LDA $04B0,X                 ; A2EA
    BMI B016_A2FF               ; A2ED
    LDA $0438,X                 ; A2EF
    CMP #$E4                    ; A2F2
    BCC B016_A2FF               ; A2F4
    JSR StopObjectX             ; A2F6
    JSR ClearObjectAccelX       ; A2F9
    JSR UndoMoveObjectX         ; A2FC
B016_A2FF:
    RTS                         ; A2FF
AeroEngineMain:
    LDA #$78                    ; A300
    STA $0672                   ; A302
    LDA $90                     ; A305
    ORA #$40                    ; A307
    STA $90                     ; A309
    LDA #$00                    ; A30B
    STA $CF                     ; A30D
    STA $0665                   ; A30F
    LDA #$1E                    ; A312
    STA $19                     ; A314
    LDA $18                     ; A316
    ORA #$08                    ; A318
    STA $18                     ; A31A
    LDA #$00                    ; A31C
    STA $3C                     ; A31E
    LDA #<B016_B7C4             ; A320
    STA $CD                     ; A322
    LDA #>B016_B7C4             ; A324
    STA $CE                     ; A326
    JSR InitShooter             ; A328
    JSR AeroEngineInitScreen    ; A32B
    JSR AeroEngineInitPalettes  ; A32E
    LDA #$01                    ; A331
    STA $1E                     ; A333
AeroEngineLoop:
; frame loop of AeroEngineMain: wait for the NMI, top score, input, pause, map scroll, objects, collisions, sprites, wave script; leaves to major state 3 when $0665 is set
    JSR AeroEngineWaitFrame     ; A335
    JSR BeginShooterFrame       ; A338
    JSR AeroEngineUpdateTopScore; A33B
    JSR BiosKeyFun              ; A33E
    JSR AeroEngineCheckPause    ; A341
    LDA #$80                    ; A344
    STA $83                     ; A346
    JSR UpdateMapScroll         ; A348
    JSR AeroEngineUpdateHitFlash; A34B
    JSR AeroEngineCheckCollisions; A34E
    LDA #$00                    ; A351
    STA $CA                     ; A353
    JSR StartSpriteCycle        ; A355
    JSR AeroEngineDrawPause     ; A358
    JSR AeroEngineUpdateObjects ; A35B
    JSR HideRemainingSprites    ; A35E
    JSR AeroEngineRunWaveScript ; A361
    LDA #$01                    ; A364
    STA $3C                     ; A366
    LDA $0665                   ; A368
    BNE B016_A370               ; A36B
    JMP AeroEngineLoop          ; A36D
B016_A370:
    LDA #$FE                    ; A370
    STA $07CD                   ; A372
    LDA #$30                    ; A375
    JSR SetStateMajor           ; A377
    RTS                         ; A37A
AeroEngineWaitFrame:
; waits until the NMI routine clears $3C
    LDA $3C                     ; A37B
    BNE AeroEngineWaitFrame     ; A37D
    RTS                         ; A37F
AeroEngineInitScreen:
; rendering off, AeroEngineDrawStatusBar, camera and map position, LoadMap 9, scroll 0, $83 = $80, IRQ split on
    LDA #$00                    ; A380
    STA PPUMASK                 ; A382
    JSR AeroEngineDrawStatusBar ; A385
    LDA #$00                    ; A388
    STA $7E                     ; A38A
    LDA #$00                    ; A38C
    STA $88                     ; A38E
    LDA #$00                    ; A390
    STA $89                     ; A392
    STA $5A                     ; A394
    LDA #$00                    ; A396
    STA $8A                     ; A398
    LDA #$00                    ; A39A
    STA $8B                     ; A39C
    STA $5B                     ; A39E
    LDA #$00                    ; A3A0
    STA $5E                     ; A3A2
    LDA #$00                    ; A3A4
    STA $5F                     ; A3A6
    LDA #$09                    ; A3A8
    STA $58                     ; A3AA
    JSR LoadMap                 ; A3AC
    LDA #$00                    ; A3AF
    STA $7A                     ; A3B1
    LDA #$00                    ; A3B3
    STA $7B                     ; A3B5
    LDA #$80                    ; A3B7
    STA $83                     ; A3B9
    LDA #$01                    ; A3BB
    STA $45                     ; A3BD
    RTS                         ; A3BF
AeroEngineInitPalettes:
; sprite palettes from the table at $A3DB, first 8 bytes also to the backup $0647
    LDX #$00                    ; A3C0
B016_A3C2:
    LDA B016_A3DB,X             ; A3C2
    STA $0170,X                 ; A3C5
    INX                         ; A3C8
    CPX #$10                    ; A3C9
    BNE B016_A3C2               ; A3CB
    LDX #$00                    ; A3CD
B016_A3CF:
    LDA B016_A3DB,X             ; A3CF
    STA $0647,X                 ; A3D2
    INX                         ; A3D5
    CPX #$08                    ; A3D6
    BNE B016_A3CF               ; A3D8
    RTS                         ; A3DA
B016_A3DB:
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$01,$21,$30,$0F,$06,$17,$38
AeroEngineUpdateHitFlash:
; every 4 frames while $0661 is set: jump table on $0661
    LDA $9F                     ; A3EB
    AND #$03                    ; A3ED
    BEQ B016_A3F2               ; A3EF
    RTS                         ; A3F1
B016_A3F2:
    LDA $0661                   ; A3F2
    BNE B016_A3F8               ; A3F5
    RTS                         ; A3F7
B016_A3F8:
    JSR JumpTableY              ; A3F8
    .word AeroEngineHitFlashNone; A3FB
    .word AeroEngineHitFlashRestore; A3FD
    .word AeroEngineHitFlashCycle; A3FF
    .word AeroEngineHitFlashCycle; A401
    .word AeroEngineHitFlashCycle; A403
AeroEngineHitFlashNone:
; $0661 = 0: RTS
    RTS                         ; A405
AeroEngineHitFlashRestore:
; $0661 = 1: sprite palettes 0-1 back from $0647
    LDX #$00                    ; A406
B016_A408:
    LDA $0647,X                 ; A408
    STA $0170,X                 ; A40B
    INX                         ; A40E
    CPX #$08                    ; A40F
    BNE B016_A408               ; A411
    RTS                         ; A413
AeroEngineHitFlashCycle:
; $0661 = 2-4: DEC $0661, rotates colours 1-3 of sprite palettes 0 and 1
    DEC $0661                   ; A414
    LDA $0171                   ; A417
    STA $E0                     ; A41A
    LDA $0173                   ; A41C
    STA $0171                   ; A41F
    LDA $0172                   ; A422
    STA $0173                   ; A425
    LDA $E0                     ; A428
    STA $0172                   ; A42A
    LDA $0175                   ; A42D
    STA $E0                     ; A430
    LDA $0177                   ; A432
    STA $0175                   ; A435
    LDA $0176                   ; A438
    STA $0177                   ; A43B
    LDA $E0                     ; A43E
    STA $0176                   ; A440
    RTS                         ; A443
B016_A444:
    RTS                         ; A444
AeroEngineCheckPause:
; player alive and Start pressed: toggles pause $DD; on resume restores scroll speed $7B from $C7
    LDA $98                     ; A445
    BMI B016_A44A               ; A447
    RTS                         ; A449
B016_A44A:
    LDA $32                     ; A44A
    AND #$10                    ; A44C
    BEQ B016_A444               ; A44E
    LDA $DD                     ; A450
    EOR #$01                    ; A452
    STA $DD                     ; A454
    LDA $DD                     ; A456
    BEQ B016_A45B               ; A458
    RTS                         ; A45A
B016_A45B:
    LDA $C7                     ; A45B
    STA $C6                     ; A45D
    STA $7B                     ; A45F
    RTS                         ; A461
B016_A462:
    RTS                         ; A462
AeroEngineDrawPause:
; while paused: scroll speed 0, AeroEngineDrawPauseText
    LDA $DD                     ; A463
    BEQ B016_A462               ; A465
    LDA #$00                    ; A467
    STA $7B                     ; A469
    JSR AeroEngineDrawPauseText ; A46B
    RTS                         ; A46E
AeroEngineDrawPauseText:
; five sprites (tiles $85-$8D) in a row at Y $60, X $6C-$8C
    LDX #$03                    ; A46F
    LDA #$60                    ; A471
    STA $E0                     ; A473
    LDA #$6C                    ; A475
    STA $E1                     ; A477
    LDA #$85                    ; A479
    JSR AeroEnginePutSprite     ; A47B
    LDA #$60                    ; A47E
    STA $E0                     ; A480
    LDA #$74                    ; A482
    STA $E1                     ; A484
    LDA #$87                    ; A486
    JSR AeroEnginePutSprite     ; A488
    LDA #$60                    ; A48B
    STA $E0                     ; A48D
    LDA #$7C                    ; A48F
    STA $E1                     ; A491
    LDA #$89                    ; A493
    JSR AeroEnginePutSprite     ; A495
    LDA #$60                    ; A498
    STA $E0                     ; A49A
    LDA #$84                    ; A49C
    STA $E1                     ; A49E
    LDA #$8B                    ; A4A0
    JSR AeroEnginePutSprite     ; A4A2
    LDA #$60                    ; A4A5
    STA $E0                     ; A4A7
    LDA #$8C                    ; A4A9
    STA $E1                     ; A4AB
    LDA #$8D                    ; A4AD
    JSR AeroEnginePutSprite     ; A4AF
    RTS                         ; A4B2
AeroEnginePutSprite:
; one OAM entry at offset $CC: Y $E0, tile A, attribute X, X $E1 (then $E1 += 8)
    LDY $CA                     ; A4B3
    CPY #$40                    ; A4B5
    BCC B016_A4BA               ; A4B7
    RTS                         ; A4B9
B016_A4BA:
    PHA                         ; A4BA
    TXA                         ; A4BB
    PHA                         ; A4BC
    LDX $CC                     ; A4BD
    PLA                         ; A4BF
    STA $0202,X                 ; A4C0
    PLA                         ; A4C3
    STA $0201,X                 ; A4C4
    LDA $E0                     ; A4C7
    STA $0200,X                 ; A4C9
    LDA $E1                     ; A4CC
    STA $0203,X                 ; A4CE
    CLC                         ; A4D1
    ADC #$08                    ; A4D2
    STA $E1                     ; A4D4
    LDA $0202,X                 ; A4D6
    TAX                         ; A4D9
    LDA $CC                     ; A4DA
    CLC                         ; A4DC
    ADC #$C4                    ; A4DD
    STA $CC                     ; A4DF
    LDA $CA                     ; A4E1
    CLC                         ; A4E3
    ADC #$01                    ; A4E4
    STA $CA                     ; A4E6
    RTS                         ; A4E8
AeroEngineUpdateObjects:
; AeroEngineUpdateObjectsOrdered
    JSR AeroEngineUpdateObjectsOrdered; A4E9
    RTS                         ; A4EC
AeroEngineUpdateObjectsOrdered:
; one of four call orders by $9F & 3 for player, bullets, shots and enemies (table at $A500)
    LDA $9F                     ; A4ED
    AND #$03                    ; A4EF
    ASL A                       ; A4F1
    TAY                         ; A4F2
    LDA B016_A500,Y             ; A4F3
    STA $E0                     ; A4F6
    LDA B016_A500+1,Y           ; A4F8
    STA $E1                     ; A4FB
    JMP ($00E0)                 ; A4FD
B016_A500:
    .addr B016_A508             ; A500
    .addr B016_A514             ; A502
    .addr B016_A520             ; A504
    .addr B016_A52C             ; A506
B016_A508:
    JSR AeroEngineUpdatePlayer  ; A508
    JSR AeroEngineUpdateBullets ; A50B
    JSR AeroEngineUpdateShots   ; A50E
    JMP AeroEngineUpdateEnemies ; A511
B016_A514:
    JSR AeroEngineUpdateBullets ; A514
    JSR AeroEngineUpdatePlayer  ; A517
    JSR AeroEngineUpdateShots   ; A51A
    JMP AeroEngineUpdateEnemies ; A51D
B016_A520:
    JSR AeroEngineUpdatePlayer  ; A520
    JSR AeroEngineUpdateEnemies ; A523
    JSR AeroEngineUpdateBullets ; A526
    JMP AeroEngineUpdateShots   ; A529
B016_A52C:
    JSR AeroEngineUpdatePlayer  ; A52C
    JSR AeroEngineUpdateEnemies ; A52F
    JSR AeroEngineUpdateBullets ; A532
    JMP AeroEngineUpdateShots   ; A535
AeroEngineUpdatePlayer:
; unless paused AeroEngineRunPlayer, then AeroEngineDrawPlayer
    LDX #$00                    ; A538
    LDA $DD                     ; A53A
    BNE B016_A549               ; A53C
    LDA $98,X                   ; A53E
    BPL B016_A554               ; A540
    TXA                         ; A542
    PHA                         ; A543
    JSR AeroEngineRunPlayer     ; A544
    PLA                         ; A547
    TAX                         ; A548
B016_A549:
    LDA $98,X                   ; A549
    BPL B016_A554               ; A54B
    TXA                         ; A54D
    PHA                         ; A54E
    JSR AeroEngineDrawPlayer    ; A54F
    PLA                         ; A552
    TAX                         ; A553
B016_A554:
    RTS                         ; A554
AeroEngineRunPlayer:
; jump through the table at $AB6C by player type $99
    LDA $99,X                   ; A555
    ASL A                       ; A557
    TAY                         ; A558
    LDA B016_AB6C,Y             ; A559
    STA $E0                     ; A55C
    LDA B016_AB6C+1,Y           ; A55E
    STA $E1                     ; A561
    JMP ($00E0)                 ; A563
B016_A566:
    RTS                         ; A566
AeroEngineDrawPlayer:
; frame $9A of the table at $A839 at X $9B, Y $9C
    CPX #$00                    ; A567
    BEQ B016_A572               ; A569
    TXA                         ; A56B
    EOR $9F                     ; A56C
    AND #$01                    ; A56E
    BEQ B016_A566               ; A570
B016_A572:
    LDA $9C,X                   ; A572
    STA $DC                     ; A574
    LDA $9B,X                   ; A576
    STA $DB                     ; A578
    LDA $99,X                   ; A57A
    ASL A                       ; A57C
    TAY                         ; A57D
    LDA B016_A839,Y             ; A57E
    STA $E0                     ; A581
    LDA B016_A839+1,Y           ; A583
    STA $E1                     ; A586
    LDA $9A,X                   ; A588
    ASL A                       ; A58A
    TAY                         ; A58B
    LDA $98,X                   ; A58C
    JMP AeroEngineDrawObjectFrame; A58E
AeroEngineUpdateShots:
; slots $A0-$AF from $D4 + 2: run and move unless paused, draw
    LDA $D4                     ; A591
    CLC                         ; A593
    ADC #$02                    ; A594
    CMP #$10                    ; A596
    BCC B016_A59C               ; A598
    SBC #$10                    ; A59A
B016_A59C:
    STA $D4                     ; A59C
    TAX                         ; A59E
B016_A59F:
    LDA $DD                     ; A59F
    BNE B016_A5B4               ; A5A1
    LDA $A0,X                   ; A5A3
    BPL B016_A5BF               ; A5A5
    TXA                         ; A5A7
    PHA                         ; A5A8
    JSR AeroEngineRunShot       ; A5A9
    PLA                         ; A5AC
    TAX                         ; A5AD
    PHA                         ; A5AE
    JSR AeroEngineMoveShot      ; A5AF
    PLA                         ; A5B2
    TAX                         ; A5B3
B016_A5B4:
    LDA $A0,X                   ; A5B4
    BPL B016_A5BF               ; A5B6
    TXA                         ; A5B8
    PHA                         ; A5B9
    JSR AeroEngineDrawShot      ; A5BA
    PLA                         ; A5BD
    TAX                         ; A5BE
B016_A5BF:
    INX                         ; A5BF
    CPX #$10                    ; A5C0
    BNE B016_A5C6               ; A5C2
    LDX #$00                    ; A5C4
B016_A5C6:
    CPX $D4                     ; A5C6
    BNE B016_A59F               ; A5C8
    RTS                         ; A5CA
AeroEngineRunShot:
; jump through the table at $AD41 by type $03C0
    LDA $03C0,X                 ; A5CB
    ASL A                       ; A5CE
    TAY                         ; A5CF
    LDA B016_AD41,Y             ; A5D0
    STA $E0                     ; A5D3
    LDA B016_AD42,Y             ; A5D5
    STA $E1                     ; A5D8
    JMP ($00E0)                 ; A5DA
B016_A5DD:
    RTS                         ; A5DD
AeroEngineDrawShot:
; alternate frames: frame $03D0 at X $03F0, Y $0430 (table at $A85B)
    TXA                         ; A5DE
    EOR $9F                     ; A5DF
    LSR A                       ; A5E1
    BCC B016_A5DD               ; A5E2
    LDA $0430,X                 ; A5E4
    STA $DC                     ; A5E7
    LDA $03F0,X                 ; A5E9
    STA $DB                     ; A5EC
    LDA $03C0,X                 ; A5EE
    ASL A                       ; A5F1
    TAY                         ; A5F2
    LDA B016_A85B,Y             ; A5F3
    STA $E0                     ; A5F6
    LDA B016_A85B+1,Y           ; A5F8
    STA $E1                     ; A5FB
    LDA $03D0,X                 ; A5FD
    ASL A                       ; A600
    TAY                         ; A601
    LDA $A0,X                   ; A602
    JMP AeroEngineDrawObjectFrame; A604
AeroEngineMoveShot:
; adds the speeds to the position, frees the slot off screen
    LDA $A0,X                   ; A607
    ASL A                       ; A609
    ASL A                       ; A60A
    BMI B016_A650               ; A60B
    ASL A                       ; A60D
    BMI B016_A636               ; A60E
    LDA $03E0,X                 ; A610
    ADC $0400,X                 ; A613
    STA $03E0,X                 ; A616
    LDA $03F0,X                 ; A619
    ADC $0410,X                 ; A61C
    STA $03F0,X                 ; A61F
    CLC                         ; A622
    .byte $69,$07,$C9,$0E,$90,$2E,$BD,$20,$04,$18,$7D,$40,$04,$9D,$20,$04
    .byte $4C,$47,$A6
B016_A636:
    LDA $03F0,X                 ; A636
    ADC $0410,X                 ; A639
    STA $03F0,X                 ; A63C
    CLC                         ; A63F
    ADC #$07                    ; A640
    CMP #$0E                    ; A642
    BCC B016_A657               ; A644
    CLC                         ; A646
    LDA $0430,X                 ; A647
    ADC $0450,X                 ; A64A
    STA $0430,X                 ; A64D
B016_A650:
    LDA $0430,X                 ; A650
    CMP #$E0                    ; A653
    BCC B016_A659               ; A655
B016_A657:
    LSR $A0,X                   ; A657
B016_A659:
    RTS                         ; A659
AeroEngineUpdateEnemies:
; runs and moves enemies $B0-$BF unless paused, draws them from $D6 + 2
    LDX #$00                    ; A65A
    LDA $DD                     ; A65C
    BNE B016_A676               ; A65E
B016_A660:
    LDA $B0,X                   ; A660
    BPL B016_A671               ; A662
    TXA                         ; A664
    PHA                         ; A665
    JSR AeroEngineRunEnemy      ; A666
    PLA                         ; A669
    TAX                         ; A66A
    PHA                         ; A66B
    JSR AeroEngineMoveEnemy     ; A66C
    PLA                         ; A66F
    TAX                         ; A670
B016_A671:
    INX                         ; A671
    CPX #$10                    ; A672
    BNE B016_A660               ; A674
B016_A676:
    LDA $D6                     ; A676
    CLC                         ; A678
    ADC #$02                    ; A679
    CMP #$10                    ; A67B
    BCC B016_A681               ; A67D
    SBC #$10                    ; A67F
B016_A681:
    STA $D6                     ; A681
    TAX                         ; A683
B016_A684:
    LDA $B0,X                   ; A684
    BPL B016_A68F               ; A686
    TXA                         ; A688
    PHA                         ; A689
    JSR AeroEngineDrawEnemy     ; A68A
    PLA                         ; A68D
    TAX                         ; A68E
B016_A68F:
    INX                         ; A68F
    CPX #$10                    ; A690
    BNE B016_A696               ; A692
    LDX #$00                    ; A694
B016_A696:
    CPX $D6                     ; A696
    BNE B016_A684               ; A698
    RTS                         ; A69A
AeroEngineRunEnemy:
; jump through the enemy type table by $0480
    LDA $0480,X                 ; A69B
    ASL A                       ; A69E
    TAY                         ; A69F
    LDA B016_AD48,Y             ; A6A0
    STA $E0                     ; A6A3
    LDA B016_AD49,Y             ; A6A5
    STA $E1                     ; A6A8
    JMP ($00E0)                 ; A6AA
AeroEngineDrawEnemy:
; frame $0490 at X $04B0, Y $04F0 (table at $A865)
    LDA $04F0,X                 ; A6AD
    STA $DC                     ; A6B0
    LDA $04B0,X                 ; A6B2
    STA $DB                     ; A6B5
    LDA $0480,X                 ; A6B7
    ASL A                       ; A6BA
    TAY                         ; A6BB
    LDA B016_A865,Y             ; A6BC
    STA $E0                     ; A6BF
    LDA B016_A865+1,Y           ; A6C1
    STA $E1                     ; A6C4
    LDA $0490,X                 ; A6C6
    ASL A                       ; A6C9
    TAY                         ; A6CA
    LDA $B0,X                   ; A6CB
    JMP AeroEngineDrawObjectFrame; A6CD
AeroEngineMoveEnemy:
; adds speeds $04C0/$04D0 and $0500/$0510 to X and Y; frees the slot off screen
    LDA $B0,X                   ; A6D0
    ASL A                       ; A6D2
    ASL A                       ; A6D3
    BPL B016_A6D9               ; A6D4
    JMP B016_A71C               ; A6D6
B016_A6D9:
    ASL A                       ; A6D9
    BMI B016_A702               ; A6DA
    LDA $04A0,X                 ; A6DC
    ADC $04C0,X                 ; A6DF
    STA $04A0,X                 ; A6E2
    LDA $04B0,X                 ; A6E5
    ADC $04D0,X                 ; A6E8
    STA $04B0,X                 ; A6EB
    CLC                         ; A6EE
    ADC #$07                    ; A6EF
    CMP #$0E                    ; A6F1
    BCC B016_A723               ; A6F3
    LDA $04E0,X                 ; A6F5
    CLC                         ; A6F8
    ADC $0500,X                 ; A6F9
    STA $04E0,X                 ; A6FC
    JMP B016_A713               ; A6FF
B016_A702:
    LDA $04B0,X                 ; A702
    ADC $04D0,X                 ; A705
    STA $04B0,X                 ; A708
    CLC                         ; A70B
    ADC #$07                    ; A70C
    CMP #$0E                    ; A70E
    BCC B016_A723               ; A710
    CLC                         ; A712
B016_A713:
    LDA $04F0,X                 ; A713
    ADC $0510,X                 ; A716
    STA $04F0,X                 ; A719
B016_A71C:
    LDA $04F0,X                 ; A71C
    CMP #$E8                    ; A71F
    BCC B016_A725               ; A721
B016_A723:
    LSR $B0,X                   ; A723
B016_A725:
    RTS                         ; A725
AeroEngineUpdateBullets:
; slots $0580-$058F from $D7 + 4: run and move unless paused, draw
    LDA $D7                     ; A726
    CLC                         ; A728
    ADC #$04                    ; A729
    CMP #$10                    ; A72B
    BCC B016_A731               ; A72D
    SBC #$10                    ; A72F
B016_A731:
    STA $D7                     ; A731
    TAX                         ; A733
B016_A734:
    LDA $DD                     ; A734
    BNE B016_A74A               ; A736
    LDA $0580,X                 ; A738
    BPL B016_A756               ; A73B
    TXA                         ; A73D
    PHA                         ; A73E
    JSR AeroEngineRunBullet     ; A73F
    PLA                         ; A742
    TAX                         ; A743
    PHA                         ; A744
    JSR AeroEngineMoveBullet    ; A745
    PLA                         ; A748
    TAX                         ; A749
B016_A74A:
    LDA $0580,X                 ; A74A
    BPL B016_A756               ; A74D
    TXA                         ; A74F
    PHA                         ; A750
    JSR AeroEngineDrawBullet    ; A751
    PLA                         ; A754
    TAX                         ; A755
B016_A756:
    INX                         ; A756
    CPX #$10                    ; A757
    BNE B016_A75D               ; A759
    LDX #$00                    ; A75B
B016_A75D:
    CPX $D7                     ; A75D
    BNE B016_A734               ; A75F
    RTS                         ; A761
AeroEngineRunBullet:
; jump through the table at $B0A6 by type $0590
    LDA $0590,X                 ; A762
    ASL A                       ; A765
    TAY                         ; A766
    LDA B016_B0A6,Y             ; A767
    STA $E0                     ; A76A
    LDA B016_B0A7,Y             ; A76C
    STA $E1                     ; A76F
    JMP ($00E0)                 ; A771
AeroEngineDrawBullet:
; frame $05A0 at X $0600, Y $05C0 (table at $A902)
    LDA $05C0,X                 ; A774
    STA $DC                     ; A777
    LDA $0600,X                 ; A779
    STA $DB                     ; A77C
    LDA $0590,X                 ; A77E
    ASL A                       ; A781
    TAY                         ; A782
    LDA B016_A902,Y             ; A783
    STA $E0                     ; A786
    LDA B016_A902+1,Y           ; A788
    STA $E1                     ; A78B
    LDA $05A0,X                 ; A78D
    ASL A                       ; A790
    TAY                         ; A791
    LDA $0580,X                 ; A792
    JMP AeroEngineDrawObjectFrame; A795
AeroEngineMoveBullet:
; adds speeds $0610/$0620 and $05D0/$05E0 to X and Y; frees the slot off screen
    LDA $0580,X                 ; A798
    ASL A                       ; A79B
    ASL A                       ; A79C
    BPL B016_A7A2               ; A79D
    JMP B016_A7E5               ; A79F
B016_A7A2:
    ASL A                       ; A7A2
    BMI B016_A7CB               ; A7A3
    LDA $05F0,X                 ; A7A5
    ADC $0610,X                 ; A7A8
    STA $05F0,X                 ; A7AB
    LDA $0600,X                 ; A7AE
    ADC $0620,X                 ; A7B1
    STA $0600,X                 ; A7B4
    CLC                         ; A7B7
    ADC #$07                    ; A7B8
    CMP #$0E                    ; A7BA
    BCC B016_A7EC               ; A7BC
    LDA $05B0,X                 ; A7BE
    CLC                         ; A7C1
    ADC $05D0,X                 ; A7C2
    STA $05B0,X                 ; A7C5
    JMP B016_A7DC               ; A7C8
B016_A7CB:
    LDA $0600,X                 ; A7CB
    ADC $0620,X                 ; A7CE
    STA $0600,X                 ; A7D1
    CLC                         ; A7D4
    ADC #$08                    ; A7D5
    CMP #$10                    ; A7D7
    BCC B016_A7EC               ; A7D9
    CLC                         ; A7DB
B016_A7DC:
    LDA $05C0,X                 ; A7DC
    ADC $05E0,X                 ; A7DF
    STA $05C0,X                 ; A7E2
B016_A7E5:
    LDA $05C0,X                 ; A7E5
    CMP #$D8                    ; A7E8
    BCC B016_A7EF               ; A7EA
B016_A7EC:
    LSR $0580,X                 ; A7EC
B016_A7EF:
    RTS                         ; A7EF
AeroEngineDrawObjectFrame:
; attribute bits from the flags in A, sprite list from ($E0)+Y, then DrawMetasprite
    AND #$0F                    ; A7F0
    TAX                         ; A7F2
    LDA B016_A819,X             ; A7F3
    STA $EC                     ; A7F6
    LDA B016_A829,X             ; A7F8
    STA $ED                     ; A7FB
    LDA ($E0),Y                 ; A7FD
    STA $12                     ; A7FF
    INY                         ; A801
    LDA ($E0),Y                 ; A802
    STA $13                     ; A804
    JMP DrawMetasprite          ; A806
    .byte $FC,$F8,$F4,$F0,$EC,$E8,$E4,$E0,$F8,$F0,$E8,$E0,$D8,$D0,$C8,$C0
B016_A819:
    .byte $00,$00,$00,$00,$40,$40,$40,$40,$80,$80,$80,$80,$C0,$C0,$C0,$C0
B016_A829:
    .byte $00,$01,$02,$03,$00,$01,$02,$03,$00,$01,$02,$03,$00,$01,$02,$03
B016_A839:
    .addr B016_A845             ; A839
    .addr B016_A83D             ; A83B
B016_A83D:
    .byte $61,$A9,$6E,$A9,$7B,$A9,$84,$A9
B016_A845:
    .byte $A7,$A9,$A7,$A9,$A7,$A9,$A7,$A9,$A7,$A9,$9A,$A9,$8D,$A9,$8D,$A9
    .byte $8D,$A9,$8D,$A9,$8D,$A9
B016_A85B:
    .addr B016_A85F             ; A85B
    .addr B016_A85F             ; A85D
B016_A85F:
    .byte $B4,$A9,$B9,$A9,$BE,$A9
B016_A865:
    .addr B016_A8B8             ; A865
    .addr B016_A8B8             ; A867
    .addr B016_A8B8             ; A869
    .addr B016_A8C0             ; A86B
    .addr B016_A8C0             ; A86D
    .addr B016_A8C8             ; A86F
    .addr B016_A8C8             ; A871
    .addr B016_A8D2             ; A873
    .addr B016_A8D2             ; A875
    .addr B016_A8D2             ; A877
    .addr B016_A8F2             ; A879
    .addr B016_A8B5             ; A87B
    .addr B016_A8B5             ; A87D
    .addr B016_A8B5             ; A87F
    .addr B016_A8B5             ; A881
    .addr B016_A8B5             ; A883
    .addr B016_A8B5             ; A885
    .addr B016_A8B5             ; A887
    .addr B016_A8B5             ; A889
    .addr B016_A8B5             ; A88B
    .addr B016_A8B5             ; A88D
    .addr B016_A8B5             ; A88F
    .addr B016_A8B5             ; A891
    .addr B016_A8B5             ; A893
    .addr B016_A8B5             ; A895
    .addr B016_A8B5             ; A897
    .addr B016_A8B5             ; A899
    .addr B016_A8B5             ; A89B
    .addr B016_A8B5             ; A89D
    .addr B016_A8B5             ; A89F
    .addr B016_A8B5             ; A8A1
    .addr B016_A8B5             ; A8A3
    .addr B016_A8F4             ; A8A5
    .addr B016_A8B5             ; A8A7
    .addr B016_A8B5             ; A8A9
    .addr B016_A8B5             ; A8AB
    .addr B016_A8B5             ; A8AD
    .addr B016_A8B5             ; A8AF
    .addr B016_A8B5             ; A8B1
    .addr B016_A8FE             ; A8B3
B016_A8B5:
    .byte $B7,$A8,$80
B016_A8B8:
    .byte $3F,$AA,$48,$AA,$51,$AA,$5A,$AA
B016_A8C0:
    .byte $63,$AA,$6C,$AA,$75,$AA,$7E,$AA
B016_A8C8:
    .byte $87,$AA,$94,$AA,$A1,$AA,$AE,$AA,$40,$A9
B016_A8D2:
    .byte $BB,$AA,$C4,$AA,$CD,$AA,$D6,$AA,$DF,$AA,$E8,$AA,$F1,$AA,$FA,$AA
    .byte $03,$AB,$0C,$AB,$15,$AB,$1E,$AB,$27,$AB,$30,$AB,$39,$AB,$42,$AB
B016_A8F2:
    .byte $4B,$AB
B016_A8F4:
    .byte $D2,$A9,$DB,$A9,$F4,$A9,$0D,$AA,$26,$AA
B016_A8FE:
    .byte $22,$A9,$2B,$A9
B016_A902:
    .addr B016_A8B5             ; A902
    .addr B016_A914             ; A904
    .addr B016_A916             ; A906
    .addr B016_A918             ; A908
    .addr B016_A91A             ; A90A
    .byte $1C,$A9,$B5,$A8,$B5,$A8,$D0,$A8
B016_A914:
    .byte $C3,$A9
B016_A916:
    .byte $C3,$A9
B016_A918:
    .byte $C8,$A9
B016_A91A:
    .byte $CD,$A9,$B4,$A9,$B9,$A9,$BE,$A9,$F8,$01,$00,$F8,$F8,$03,$00,$00
    .byte $80,$F8,$05,$00,$EC,$F8,$07,$00,$F4,$F8,$09,$00,$FC,$F8,$0B,$00
    .byte $04,$F8,$0D,$00,$0C,$80,$F8,$0F,$00,$E0,$F8,$11,$00,$E8,$F8,$13
    .byte $00,$F0,$F8,$15,$00,$F8,$F8,$17,$00,$00,$F8,$19,$00,$08,$F8,$15
    .byte $00,$10,$F8,$1B,$00,$18,$80,$F8,$1D,$00,$F4,$F8,$1F,$00,$FC,$F8
    .byte $1D,$40,$04,$80,$F8,$21,$00,$F4,$F8,$23,$00,$FC,$F8,$21,$40,$04
    .byte $80,$F8,$25,$00,$F8,$F8,$27,$00,$00,$80,$F8,$29,$00,$F8,$F8,$29
    .byte $40,$00,$80,$F8,$2B,$00,$F4,$F8,$2D,$00,$FC,$F8,$2F,$00,$04,$80
    .byte $F8,$31,$00,$F4,$F8,$33,$00,$FC,$F8,$35,$00,$04,$80,$F8,$37,$00
    .byte $F4,$F8,$39,$00,$FC,$F8,$3B,$00,$04,$80,$F8,$01,$00,$FC,$80,$F8
    .byte $03,$00,$FC,$80,$F8,$05,$00,$FC,$80,$F8,$07,$00,$FC,$80,$F8,$09
    .byte $00,$FC,$80,$F8,$0B,$00,$FC,$80,$F8,$0D,$00,$F8,$F8,$0F,$00,$00
    .byte $80,$F0,$11,$00,$F4,$F0,$13,$00,$FC,$F0,$15,$00,$04,$00,$17,$00
    .byte $F4,$00,$19,$00,$FC,$00,$1B,$00,$04,$80,$F0,$1D,$00,$F4,$F0,$1F
    .byte $00,$FC,$F0,$21,$00,$04,$00,$23,$00,$F4,$00,$25,$00,$FC,$00,$27
    .byte $00,$04,$80,$F0,$29,$00,$F4,$F0,$2B,$00,$FC,$F0,$2D,$00,$04,$00
    .byte $2F,$00,$F4,$00,$31,$00,$FC,$00,$33,$00,$04,$80,$F0,$35,$00,$F4
    .byte $F0,$37,$00,$FC,$F0,$39,$00,$04,$00,$3B,$00,$F4,$00,$3D,$00,$FC
    .byte $00,$3F,$00,$04,$80,$F8,$01,$00,$F8,$F8,$03,$00,$00,$80,$F8,$05
    .byte $00,$F8,$F8,$07,$00,$00,$80,$F8,$09,$00,$F8,$F8,$0B,$00,$00,$80
    .byte $F8,$07,$40,$F8,$F8,$05,$40,$00,$80,$F8,$0D,$00,$F8,$F8,$0F,$00
    .byte $00,$80,$F8,$11,$00,$F8,$F8,$13,$00,$00,$80,$F8,$15,$00,$F8,$F8
    .byte $17,$00,$00,$80,$F8,$11,$80,$F8,$F8,$13,$80,$00,$80,$F8,$19,$00
    .byte $F4,$F8,$1B,$00,$FC,$F8,$1D,$00,$04,$80,$F8,$1F,$00,$F4,$F8,$21
    .byte $00,$FC,$F8,$23,$00,$04,$80,$F8,$25,$00,$F4,$F8,$27,$00,$FC,$F8
    .byte $29,$00,$04,$80,$F8,$2B,$00,$F4,$F8,$2D,$00,$FC,$F8,$2F,$00,$04
    .byte $80,$F8,$01,$00,$F8,$F8,$03,$00,$00,$80,$F8,$05,$00,$F8,$F8,$07
    .byte $00,$00,$80,$F8,$09,$00,$F8,$F8,$0B,$00,$00,$80,$F8,$0D,$00,$F8
    .byte $F8,$0F,$00,$00,$80,$F8,$11,$00,$F8,$F8,$13,$00,$00,$80,$F8,$0D
    .byte $80,$F8,$F8,$0F,$80,$00,$80,$F8,$09,$80,$F8,$F8,$0B,$80,$00,$80
    .byte $F8,$05,$80,$F8,$F8,$07,$80,$00,$80,$F8,$03,$C0,$F8,$F8,$01,$C0
    .byte $00,$80,$F8,$07,$C0,$F8,$F8,$05,$C0,$00,$80,$F8,$0B,$C0,$F8,$F8
    .byte $09,$C0,$00,$80,$F8,$0F,$C0,$F8,$F8,$0D,$C0,$00,$80,$F8,$13,$40
    .byte $F8,$F8,$11,$40,$00,$80,$F8,$0F,$40,$F8,$F8,$0D,$40,$00,$80,$F8
    .byte $0B,$40,$F8,$F8,$09,$40,$00,$80,$F8,$07,$40,$F8,$F8,$05,$40,$00
    .byte $80,$F0,$25,$00,$F0,$F0,$27,$00,$F8,$F0,$29,$00,$00,$F0,$2B,$00
    .byte $08,$00,$2D,$00,$F0,$00,$2F,$00,$F8,$00,$31,$00,$00,$00,$2B,$80
    .byte $08,$80
B016_AB6C:
    .addr B016_AB70             ; AB6C
    .addr B016_ACE2             ; AB6E
B016_AB70:
    LDA $98,X                   ; AB70
    AND #$20                    ; AB72
    BEQ B016_AB77               ; AB74
    RTS                         ; AB76
B016_AB77:
    LDY $D2                     ; AB77
    LDA $34                     ; AB79
    AND #$03                    ; AB7B
    ASL A                       ; AB7D
    TAX                         ; AB7E
    LDA B016_ABB3,X             ; AB7F
    STA $E0                     ; AB82
    LDA B016_ABB3+1,X           ; AB84
    STA $E1                     ; AB87
    JSR JmpE0                   ; AB89
    LDA $34                     ; AB8C
    LSR A                       ; AB8E
    LSR A                       ; AB8F
    AND #$03                    ; AB90
    ASL A                       ; AB92
    TAX                         ; AB93
    LDA B016_ABBB,X             ; AB94
    STA $E0                     ; AB97
    LDA B016_ABBB+1,X           ; AB99
    STA $E1                     ; AB9C
    JSR JmpE0                   ; AB9E
    LDA $32                     ; ABA1
    AND #$80                    ; ABA3
    BEQ B016_ABAF               ; ABA5
    LDA #$13                    ; ABA7
    STA $07CD                   ; ABA9
    JSR AeroEngineFireShots     ; ABAC
B016_ABAF:
    JSR AeroEngineUpdateInvincibility; ABAF
    RTS                         ; ABB2
B016_ABB3:
    .addr B016_ABC3             ; ABB3
    .addr B016_ABD9             ; ABB5
    .addr B016_ABE8             ; ABB7
    .addr B016_ABC3             ; ABB9
B016_ABBB:
    .addr B016_B0A5             ; ABBB
    .addr B016_ABF7             ; ABBD
    .addr B016_AC0E             ; ABBF
    .addr B016_B0A5             ; ABC1
B016_ABC3:
    LDA $9A                     ; ABC3
    CMP #$05                    ; ABC5
    BEQ B016_ABD0               ; ABC7
    BCS B016_ABCE               ; ABC9
    INC $9A                     ; ABCB
    RTS                         ; ABCD
B016_ABCE:
    DEC $9A                     ; ABCE
B016_ABD0:
    RTS                         ; ABD0
B016_ABD1:
    .byte $01,$02,$03,$04,$05,$04,$03,$02
B016_ABD9:
    LDA $9B                     ; ABD9
    SEC                         ; ABDB
    ADC B016_ABD1,Y             ; ABDC
    CMP #$E8                    ; ABDF
    BCC B016_ABE5               ; ABE1
    LDA #$E8                    ; ABE3
B016_ABE5:
    STA $9B                     ; ABE5
    RTS                         ; ABE7
B016_ABE8:
    LDA $9B                     ; ABE8
    CLC                         ; ABEA
    SBC B016_ABD1,Y             ; ABEB
    CMP #$10                    ; ABEE
    BCS B016_ABF4               ; ABF0
    LDA #$10                    ; ABF2
B016_ABF4:
    STA $9B                     ; ABF4
    RTS                         ; ABF6
B016_ABF7:
    LDA $9C                     ; ABF7
    SEC                         ; ABF9
    ADC B016_ABD1,Y             ; ABFA
    CMP #$BC                    ; ABFD
    BCC B016_AC03               ; ABFF
    LDA #$BC                    ; AC01
B016_AC03:
    STA $9C                     ; AC03
    LDA $9A                     ; AC05
    CMP #$0A                    ; AC07
    BEQ B016_AC0D               ; AC09
    INC $9A                     ; AC0B
B016_AC0D:
    RTS                         ; AC0D
B016_AC0E:
    LDA $9C                     ; AC0E
    SEC                         ; AC10
    SBC B016_ABD1,Y             ; AC11
    CMP #$10                    ; AC14
    BCS B016_AC1A               ; AC16
    LDA #$10                    ; AC18
B016_AC1A:
    STA $9C                     ; AC1A
    LDA $9A                     ; AC1C
    CMP #$00                    ; AC1E
    BEQ B016_AC24               ; AC20
    DEC $9A                     ; AC22
B016_AC24:
    RTS                         ; AC24
B016_AC25:
    .byte $01,$02,$03
AeroEngineFireShots:
; FindFreeShotSlots for 1-3 shots by power $D9 and starts each (type 1)
    LDY $D9                     ; AC28
    LDA B016_AC25,Y             ; AC2A
    JSR FindFreeShotSlots       ; AC2D
    BPL B016_AC33               ; AC30
    RTS                         ; AC32
B016_AC33:
    LDY $D9                     ; AC33
    LDX B016_AC25,Y             ; AC35
B016_AC38:
    LDY $0683,X                 ; AC38
    LDA #$9E                    ; AC3B
    STA a:$00A0,Y               ; AC3D
    LDA #$01                    ; AC40
    STA $03C0,Y                 ; AC42
    JSR AeroEngineSetShotStart  ; AC45
    JSR AeroEngineGetShotSpeed  ; AC48
    LDA $E0                     ; AC4B
    STA $0410,Y                 ; AC4D
    LDA $E1                     ; AC50
    STA $0450,Y                 ; AC52
    DEX                         ; AC55
    BNE B016_AC38               ; AC56
    RTS                         ; AC58
AeroEngineGetShotSpeed:
; $E0/$E1: straight right (X speed 8) below power 2, else a spread from the tables at $AC73/$AC77
    LDA $D9                     ; AC59
    CMP #$02                    ; AC5B
    BCS B016_AC68               ; AC5D
    LDA #$08                    ; AC5F
    STA $E0                     ; AC61
    LDA #$00                    ; AC63
    STA $E1                     ; AC65
    RTS                         ; AC67
B016_AC68:
    LDA B016_AC73,X             ; AC68
    STA $E0                     ; AC6B
    LDA B016_AC77,X             ; AC6D
    STA $E1                     ; AC70
    RTS                         ; AC72
B016_AC73:
    .byte $08,$08,$08,$08
B016_AC77:
    .byte $00,$F8,$08,$00
AeroEngineSetShotStart:
; jump table on power $D9: frame and start position of a shot at the player
    LDA $D9                     ; AC7B
    JSR JumpTableY              ; AC7D
    .word AeroEngineShotStartSingle; AC80
    .word AeroEngineShotStartDouble; AC82
    .word AeroEngineShotStartSpread; AC84
AeroEngineShotStartSingle:
; X = player X + 8, Y = player Y
    LDA B016_ACD6,X             ; AC86
    STA $03D0,Y                 ; AC89
    LDA $9B                     ; AC8C
    CLC                         ; AC8E
    ADC #$08                    ; AC8F
    STA $03F0,Y                 ; AC91
    LDA $9C                     ; AC94
    STA $0430,Y                 ; AC96
    RTS                         ; AC99
AeroEngineShotStartDouble:
; X = player X + 8, Y alternates player Y + 8 / - 8 ($DA)
    INC $DA                     ; AC9A
    LDA B016_ACDA,X             ; AC9C
    STA $03D0,Y                 ; AC9F
    LDA $9B                     ; ACA2
    CLC                         ; ACA4
    ADC #$08                    ; ACA5
    STA $03F0,Y                 ; ACA7
    LDA $DA                     ; ACAA
    AND #$01                    ; ACAC
    BNE B016_ACB9               ; ACAE
    LDA $9C                     ; ACB0
    CLC                         ; ACB2
    ADC #$08                    ; ACB3
    STA $0430,Y                 ; ACB5
    RTS                         ; ACB8
B016_ACB9:
    LDA $9C                     ; ACB9
    SEC                         ; ACBB
    SBC #$08                    ; ACBC
    STA $0430,Y                 ; ACBE
    RTS                         ; ACC1
AeroEngineShotStartSpread:
; X = player X + 8, Y = player Y, frame from $ACDE
    LDA B016_ACDE,X             ; ACC2
    STA $03D0,Y                 ; ACC5
    LDA $9B                     ; ACC8
    CLC                         ; ACCA
    ADC #$08                    ; ACCB
    STA $03F0,Y                 ; ACCD
    LDA $9C                     ; ACD0
    STA $0430,Y                 ; ACD2
    RTS                         ; ACD5
B016_ACD6:
    .byte $00,$00,$00,$00
B016_ACDA:
    .byte $00,$00,$00,$00
B016_ACDE:
    .byte $00,$01,$02,$00
B016_ACE2:
    LDA $9F                     ; ACE2
    AND #$1F                    ; ACE4
    BEQ B016_ACE9               ; ACE6
    RTS                         ; ACE8
B016_ACE9:
    INC $9A                     ; ACE9
    LDA $9A                     ; ACEB
    CMP #$04                    ; ACED
    BNE B016_AD40               ; ACEF
    DEC $0663                   ; ACF1
    LDA $0663                   ; ACF4
    BNE B016_AD33               ; ACF7
    LDA #$00                    ; ACF9
    STA $066B                   ; ACFB
    JSR AeroEngineSpawnGameOver ; ACFE
    RTS                         ; AD01
AeroEngineSpawnGameOver:
; player off ($98 >>= 1), bullet slot 0 = type 8 at X $80, Y $80, at rest
    LSR $98                     ; AD02
    LDY #$00                    ; AD04
    LDA #$8A                    ; AD06
    STA $0580,Y                 ; AD08
    LDA #$08                    ; AD0B
    STA $0590,Y                 ; AD0D
    LDA #$80                    ; AD10
    STA $05C0,Y                 ; AD12
    STA $0600,Y                 ; AD15
    LDA #$00                    ; AD18
    STA $05A0,Y                 ; AD1A
    STA $05B0,Y                 ; AD1D
    STA $05D0,Y                 ; AD20
    STA $05E0,Y                 ; AD23
    STA $05F0,Y                 ; AD26
    STA $0610,Y                 ; AD29
    STA $0620,Y                 ; AD2C
    STA $0630,Y                 ; AD2F
    RTS                         ; AD32
B016_AD33:
    JSR InitShooterPlayer       ; AD33
    LDA $98                     ; AD36
    ORA #$40                    ; AD38
    STA $98                     ; AD3A
    LDA #$80                    ; AD3C
    STA $9D                     ; AD3E
B016_AD40:
    RTS                         ; AD40
B016_AD41:
    .byte $47
B016_AD42:
    .byte $AD,$47,$AD,$47,$AD
    RTS                         ; AD47
B016_AD48:
    .byte $98
B016_AD49:
    .byte $AD,$99,$AD,$9F,$AD,$AF,$AD,$D2,$AD,$2A,$AE,$4B,$AE,$DB,$AE,$3A
    .byte $AF,$4E,$AF,$DE,$AF,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98
    .byte $AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98
    .byte $AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$9B
    .byte $B0,$A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0,$60
AeroEngineAnimateEnemy:
; StepEnemyAnimation with $38 (3 frames, delay 8)
    LDA #$38                    ; AD99
    JSR StepEnemyAnimation      ; AD9B
    RTS                         ; AD9E
    JSR AeroEngineAnimateEnemy  ; AD9F
    LDA #$20                    ; ADA2
    LDY $04F0,X                 ; ADA4
    BMI B016_ADAC               ; ADA7
    JMP AddEnemySpeedY          ; ADA9
B016_ADAC:
    JMP SubEnemySpeedY          ; ADAC
    JSR AeroEngineAnimateEnemy  ; ADAF
    LDA $0570,X                 ; ADB2
    BEQ B016_ADB8               ; ADB5
    RTS                         ; ADB7
B016_ADB8:
    LDA $04B0,X                 ; ADB8
    BPL B016_ADBE               ; ADBB
    RTS                         ; ADBD
B016_ADBE:
    INC $0570,X                 ; ADBE
    LDA $04F0,X                 ; ADC1
    BMI B016_ADCC               ; ADC4
    LDA #$01                    ; ADC6
    STA $0510,X                 ; ADC8
    RTS                         ; ADCB
B016_ADCC:
    LDA #$FF                    ; ADCC
    STA $0510,X                 ; ADCE
    RTS                         ; ADD1
    JSR AeroEngineAnimateEnemy  ; ADD2
    LDA $0570,X                 ; ADD5
    CMP #$02                    ; ADD8
    BNE B016_ADDD               ; ADDA
    RTS                         ; ADDC
B016_ADDD:
    LDA $0570,X                 ; ADDD
    BEQ B016_ADE6               ; ADE0
    JSR AeroEngineEnemyFire     ; ADE2
    RTS                         ; ADE5
B016_ADE6:
    LDA $04B0,X                 ; ADE6
    CMP #$B0                    ; ADE9
    BCS B016_ADF0               ; ADEB
    INC $0570,X                 ; ADED
B016_ADF0:
    RTS                         ; ADF0
AeroEngineEnemyFire:
; every 32 frames: a bullet (type 1) moving left (X speed $FC) from 16 pixels left of the enemy; $0570 + 1
    LDA $9F                     ; ADF1
    AND #$1F                    ; ADF3
    BEQ B016_ADF8               ; ADF5
    RTS                         ; ADF7
B016_ADF8:
    JSR FindFreeBulletSlot      ; ADF8
    BPL B016_ADFE               ; ADFB
    RTS                         ; ADFD
B016_ADFE:
    INC $0570,X                 ; ADFE
    LDA #$8F                    ; AE01
    STA $0580,Y                 ; AE03
    LDA #$01                    ; AE06
    STA $0590,Y                 ; AE08
    LDA #$00                    ; AE0B
    STA $05A0,Y                 ; AE0D
    LDA #$FC                    ; AE10
    STA $0620,Y                 ; AE12
    LDA #$00                    ; AE15
    STA $05E0,Y                 ; AE17
    LDA $04F0,X                 ; AE1A
    STA $05C0,Y                 ; AE1D
    LDA $04B0,X                 ; AE20
    SEC                         ; AE23
    SBC #$10                    ; AE24
    STA $0600,Y                 ; AE26
    RTS                         ; AE29
    JSR AeroEngineAnimateEnemy  ; AE2A
    LDA $0570,X                 ; AE2D
    CMP #$01                    ; AE30
    BNE B016_AE35               ; AE32
    RTS                         ; AE34
B016_AE35:
    LDA $04B0,X                 ; AE35
    CMP #$40                    ; AE38
    BCC B016_AE3D               ; AE3A
    RTS                         ; AE3C
B016_AE3D:
    INC $0570,X                 ; AE3D
    LDA #$00                    ; AE40
    STA $04D0,X                 ; AE42
    LDA #$02                    ; AE45
    STA $0510,X                 ; AE47
    RTS                         ; AE4A
    JSR AeroEngineAnimateEnemy  ; AE4B
    LDA $0570,X                 ; AE4E
    JSR JumpTableY              ; AE51
    .word AeroEngineEnemy6Wait  ; AE54
    .word AeroEngineEnemy6Attack; AE56
    .word AeroEngineEnemy6Fly   ; AE58
AeroEngineEnemy6Wait:
; enemy type 6 phase 0: counts $0550 to $20, then next phase and X speed $04D0 = 0
    INC $0550,X                 ; AE5A
    LDA $0550,X                 ; AE5D
    CMP #$20                    ; AE60
    BNE B016_AE71               ; AE62
    INC $0570,X                 ; AE64
    LDA #$00                    ; AE67
    STA $0550,X                 ; AE69
    LDA #$00                    ; AE6C
    STA $04D0,X                 ; AE6E
B016_AE71:
    RTS                         ; AE71
AeroEngineEnemy6Attack:
; phase 1: AeroEngineFollowPlayerY and AeroEngineEnemyFireType2; after 256 frames ($0550) next phase and X speed $FE (leaves left)
    JSR AeroEngineFollowPlayerY ; AE72
    JSR AeroEngineEnemyFireType2; AE75
    INC $0550,X                 ; AE78
    LDA $0550,X                 ; AE7B
    BNE B016_AE88               ; AE7E
    INC $0570,X                 ; AE80
    LDA #$FE                    ; AE83
    STA $04D0,X                 ; AE85
B016_AE88:
    RTS                         ; AE88
AeroEngineFollowPlayerY:
; Y speed $0510 = +1 or -1 toward the player's Y $9C; unchanged when equal
    LDA $04F0,X                 ; AE89
    CMP $9C                     ; AE8C
    BNE B016_AE91               ; AE8E
    RTS                         ; AE90
B016_AE91:
    LDA $04F0,X                 ; AE91
    CMP $9C                     ; AE94
    BCS B016_AE9E               ; AE96
    LDA #$01                    ; AE98
    STA $0510,X                 ; AE9A
    RTS                         ; AE9D
B016_AE9E:
    LDA #$FF                    ; AE9E
    STA $0510,X                 ; AEA0
    RTS                         ; AEA3
AeroEngineEnemyFireType2:
; every 32 frames: a bullet (type 2) moving left (X speed $FC) from 16 pixels left of the enemy (AeroEngineEnemyFire without the phase step)
    LDA $9F                     ; AEA4
    AND #$1F                    ; AEA6
    BEQ B016_AEAB               ; AEA8
    RTS                         ; AEAA
B016_AEAB:
    JSR FindFreeBulletSlot      ; AEAB
    BPL B016_AEB1               ; AEAE
    RTS                         ; AEB0
B016_AEB1:
    LDA #$8F                    ; AEB1
    STA $0580,Y                 ; AEB3
    LDA #$02                    ; AEB6
    STA $0590,Y                 ; AEB8
    LDA #$00                    ; AEBB
    STA $05A0,Y                 ; AEBD
    LDA #$FC                    ; AEC0
    STA $0620,Y                 ; AEC2
    LDA #$00                    ; AEC5
    STA $05E0,Y                 ; AEC7
    LDA $04F0,X                 ; AECA
    STA $05C0,Y                 ; AECD
    LDA $04B0,X                 ; AED0
    SEC                         ; AED3
    SBC #$10                    ; AED4
    STA $0600,Y                 ; AED6
    RTS                         ; AED9
AeroEngineEnemy6Fly:
; phase 2: RTS (keeps its velocity)
    RTS                         ; AEDA
    JSR SetEnemyFrameDiv8       ; AEDB
    LDA $0570,X                 ; AEDE
    JSR JumpTableY              ; AEE1
    .word AeroEngineEnemyTurnStart; AEE4
    .word AeroEngineEnemyTurnUp ; AEE6
    .word AeroEngineEnemyTurnDown; AEE8
    .word AeroEngineEnemyFly    ; AEEA
AeroEngineEnemyTurnStart:
; phase 0 (from $AEDB): waits until X < $80, then phase 1 (turn one way) or 2 (the other) by the sign of Y
    LDA $04B0,X                 ; AEEC
    BPL B016_AEF2               ; AEEF
    RTS                         ; AEF1
B016_AEF2:
    LDA $04F0,X                 ; AEF2
    BMI B016_AEFB               ; AEF5
    INC $0570,X                 ; AEF7
    RTS                         ; AEFA
B016_AEFB:
    LDA #$02                    ; AEFB
    STA $0570,X                 ; AEFD
    RTS                         ; AF00
AeroEngineEnemyTurnUp:
; phase 1: direction + 1, speed 2 (SetEnemyVelocity), AeroEngineEnemyEndTurn
    INC $0560,X                 ; AF01
    LDY #$02                    ; AF04
    JSR SetEnemyVelocity        ; AF06
    JSR AeroEngineEnemyEndTurn  ; AF09
    RTS                         ; AF0C
AeroEngineEnemyTurnDown:
; phase 2: direction - 1, speed 2, AeroEngineEnemyEndTurn
    DEC $0560,X                 ; AF0D
    LDY #$02                    ; AF10
    JSR SetEnemyVelocity        ; AF12
    JSR AeroEngineEnemyEndTurn  ; AF15
    RTS                         ; AF18
AeroEngineEnemyEndTurn:
; when direction $0560 & $7F reaches $0550: phase 3, Y speed 0, X speed $FE (straight left)
    LDA $0560,X                 ; AF19
    AND #$7F                    ; AF1C
    CMP $0550,X                 ; AF1E
    BNE B016_AF38               ; AF21
    LDA #$03                    ; AF23
    STA $0570,X                 ; AF25
    LDA #$00                    ; AF28
    STA $0500,X                 ; AF2A
    STA $0510,X                 ; AF2D
    STA $04C0,X                 ; AF30
    LDA #$FE                    ; AF33
    STA $04D0,X                 ; AF35
B016_AF38:
    RTS                         ; AF38
AeroEngineEnemyFly:
; phase 3: RTS
    RTS                         ; AF39
    .byte $20,$9E,$DE,$BD,$B0,$04,$10,$01,$60,$A9,$02,$20,$71,$DD,$A0,$02
    .byte $20,$9D,$DA,$60,$BD,$70,$05,$C9,$01,$D0,$04,$20,$C3,$AF,$60,$BD
    .byte $B0,$04,$C9,$80,$90,$01,$60,$A9,$00,$9D,$C0,$04,$9D,$D0,$04,$A9
    .byte $02,$20,$71,$DD,$20,$9E,$DE,$A0,$04,$BD,$60,$05,$20,$E1,$D9,$FE
    .byte $50,$05,$BD,$50,$05,$C9,$00,$D0,$03,$FE,$70,$05,$A5,$9F,$29,$3F
    .byte $F0,$01,$60,$20,$7C,$FB,$10,$01,$60,$A9,$8F,$99,$80,$05,$A9,$04
    .byte $99,$90,$05,$A9,$00,$99,$A0,$05,$A5,$E0,$99,$10,$06,$A5,$E1,$99
    .byte $20,$06,$A5,$E2,$99,$D0,$05,$A5,$E3,$99,$E0,$05,$BD,$F0,$04,$99
    .byte $C0,$05,$BD,$B0,$04,$99,$00,$06,$60,$BD,$F0,$04,$30,$0B,$A9,$00
    .byte $9D,$00,$05,$A9,$FE,$9D,$10,$05,$60,$A9,$00,$9D,$00,$05,$A9,$02
    .byte $9D,$10,$05,$60,$BD,$70,$05,$20,$B0,$F9,$EA,$AF,$FD,$AF,$66,$B0
    .byte $BD,$B0,$04,$C9,$C0,$B0,$0B,$FE,$70,$05,$A9,$00,$9D,$C0,$04,$9D
    .byte $D0,$04,$60,$FE,$50,$05,$BD,$50,$05,$D0,$09,$FE,$70,$05,$A9,$02
    .byte $9D,$10,$05,$60,$20,$12,$B0,$60,$A5,$9F,$29,$3F,$F0,$01,$60,$A9
    .byte $03,$20,$8D,$FB,$10,$01,$60,$BD,$B0,$04,$85,$E0,$BD,$F0,$04,$85
    .byte $E1,$86,$D0,$A2,$03,$BC,$83,$06,$A5,$E0,$38,$E9,$10,$99,$00,$06
    .byte $A5,$E1,$18,$7D,$62,$B0,$99,$C0,$05,$A9,$8F,$99,$80,$05,$A9,$04
    .byte $99,$90,$05,$A9,$00,$99,$E0,$05,$99,$A0,$05,$99,$30,$06,$A9,$F5
    .byte $99,$20,$06,$CA,$D0,$CF,$A6,$D0,$60,$0C,$00,$F4,$FE,$50,$05,$BD
    .byte $50,$05,$D0,$0E,$A9,$01,$9D,$70,$05,$A9,$00,$9D,$00,$05,$9D,$10
    .byte $05,$60,$BD,$F0,$04,$C9,$A8,$90,$0C,$BD,$10,$05,$49,$FF,$18,$69
    .byte $01,$9D,$10,$05,$60,$BD,$F0,$04,$C9,$20,$B0,$03,$4C,$83,$B0,$60
    .byte $60
    LDA #$58                    ; B09B
    JSR StepEnemyAnimation      ; B09D
    BNE B016_B0A4               ; B0A0
    LSR $B0,X                   ; B0A2
B016_B0A4:
    RTS                         ; B0A4
B016_B0A5:
    RTS                         ; B0A5
B016_B0A6:
    .byte $CA
B016_B0A7:
    .byte $B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$B8
    .byte $B0
    INC $0630,X                 ; B0B8
    LDA $0630,X                 ; B0BB
    BNE B016_B0C8               ; B0BE
    LSR $0580,X                 ; B0C0
    LDA #$01                    ; B0C3
    STA $0665                   ; B0C5
B016_B0C8:
    RTS                         ; B0C8
    RTS                         ; B0C9
    .byte $FE,$30,$06,$BD,$30,$06,$4A,$4A,$29,$03,$9D,$A0,$05,$60
AeroEngineUpdateInvincibility:
; after a respawn $9D counts down, player blinks (bit 0 of $98), bits $41 cleared at the end
    LDA $9D                     ; B0D8
    BEQ B016_B0EA               ; B0DA
    DEC $9D                     ; B0DC
    BEQ B016_B0EB               ; B0DE
    AND #$03                    ; B0E0
    BNE B016_B0EA               ; B0E2
    LDA $98                     ; B0E4
    EOR #$01                    ; B0E6
    STA $98                     ; B0E8
B016_B0EA:
    RTS                         ; B0EA
B016_B0EB:
    LDA $98                     ; B0EB
    AND #$BE                    ; B0ED
    STA $98                     ; B0EF
    RTS                         ; B0F1
B016_B0F2:
    DEC $0643                   ; B0F2
B016_B0F5:
    RTS                         ; B0F5
AeroEngineRunWaveScript:
; when the wave script runs and not paused: every ($066F mask) frames, waits $0643 frames or runs the next command
    LDA $066B                   ; B0F6
    BEQ B016_B0F5               ; B0F9
    LDA $DD                     ; B0FB
    BNE B016_B0F5               ; B0FD
    INC $066C                   ; B0FF
    LDA $066C                   ; B102
    AND $066F                   ; B105
    BNE B016_B0F5               ; B108
    LDA $0643                   ; B10A
    BNE B016_B0F2               ; B10D
AeroEngineRunWaveCommand:
; command byte at ($CD) through the table at $B291
    LDY #$00                    ; B10F
    LDA ($CD),Y                 ; B111
    INY                         ; B113
    ASL A                       ; B114
    TAX                         ; B115
    LDA B016_B291,X             ; B116
    STA $E0                     ; B119
    LDA B016_B291+1,X           ; B11B
    STA $E1                     ; B11E
    JMP ($00E0)                 ; B120
B016_B123:
    .byte $A9,$0F,$A2,$0F,$9D,$70,$01,$CA,$10,$FA,$A2,$20,$9D,$90,$01,$CA
    .byte $10,$FA,$A5,$98,$09,$20,$85,$98,$4C,$95,$FE
B016_B13E:
    .byte $60,$A9,$02,$4C,$8B,$FE
B016_B144:
    .byte $A9,$02,$4C,$8B,$FE
B016_B149:
    .byte $60,$4C,$95,$FE
B016_B14D:
    .byte $20,$8D,$B4,$4C,$95,$FE
B016_B153:
    .byte $A5,$CF,$F0,$07,$A9,$00,$85,$CF,$4C,$95,$FE,$60
B016_B15F:
    .byte $4C,$95,$FE,$4C,$95,$FE,$60
B016_B166:
    .byte $AD,$6B,$06,$49,$01,$8D,$6B,$06,$A9,$01,$4C,$8B,$FE
B016_B173:
    LDA ($CD),Y                 ; B173
    STA $066F                   ; B175
    LDA #$02                    ; B178
    JMP AdvanceWaveScript       ; B17A
B016_B17D:
    .byte $B1,$CD,$8D,$43,$06,$A9,$02,$4C,$8B,$FE
B016_B187:
    LDA ($CD),Y                 ; B187
    STA $7B                     ; B189
    STA $C6                     ; B18B
    STA $C7                     ; B18D
    LDA #$02                    ; B18F
    JMP AdvanceWaveScript       ; B191
B016_B194:
    LDA ($CD),Y                 ; B194
    STA $07CD                   ; B196
    LDA #$02                    ; B199
    JMP AdvanceWaveScript       ; B19B
B016_B19E:
    .byte $A9,$01,$8D,$65,$06,$60
B016_B1A4:
    .byte $60
B016_B1A5:
    LDX $066D                   ; B1A5
    INC $066D                   ; B1A8
    LDA ($CD),Y                 ; B1AB
    STA $064F,X                 ; B1AD
    LDA $CD                     ; B1B0
    CLC                         ; B1B2
    ADC #$02                    ; B1B3
    STA $CD                     ; B1B5
    STA $0653,X                 ; B1B7
    LDA $CE                     ; B1BA
    ADC #$00                    ; B1BC
    STA $CE                     ; B1BE
    STA $0657,X                 ; B1C0
    JMP AeroEngineRunWaveCommand; B1C3
B016_B1C6:
    DEC $066D                   ; B1C6
    LDA #$01                    ; B1C9
    JSR AdvanceWaveScript       ; B1CB
    JMP AeroEngineRunWaveCommand; B1CE
B016_B1D1:
    LDX $066D                   ; B1D1
    DEX                         ; B1D4
    LDA $064F,X                 ; B1D5
    CMP #$FF                    ; B1D8
    BNE B016_B1DF               ; B1DA
    JMP B016_B1E4               ; B1DC
B016_B1DF:
    DEC $064F,X                 ; B1DF
    BEQ B016_B1C6               ; B1E2
B016_B1E4:
    LDA $0653,X                 ; B1E4
    STA $CD                     ; B1E7
    LDA $0657,X                 ; B1E9
    STA $CE                     ; B1EC
    JMP AeroEngineRunWaveCommand; B1EE
    .byte $08,$08,$A9,$B2,$85,$E9,$A9,$5A,$85,$E8,$20,$C7,$FB,$90,$03,$4C
    .byte $45,$B2,$A0,$01,$B1,$CD,$85,$E0,$C8,$B1,$CD,$85,$E1,$A9,$0F,$85
    .byte $D0,$46,$E1,$66,$E0,$B0,$03,$4C,$41,$B2,$A9,$08,$20,$67,$B2,$30
    .byte $03,$4C,$45,$B2,$A0,$00,$98,$48,$20,$74,$FD,$68,$A8,$B5,$B0,$19
    .byte $4A,$B2,$B5,$B0,$B9,$52,$B2,$9D,$90,$04,$E8,$C8,$C0,$08,$D0,$E6
    .byte $C6,$D0,$10,$CD,$A9,$03,$4C,$8B,$FE,$00,$20,$20,$20,$20,$20,$20
    .byte $20,$00,$10,$10,$10,$10,$10,$10,$10,$0B,$30,$00,$02,$00,$80,$15
    .byte $00,$00,$02,$00,$05,$32,$85,$E4,$A9,$00,$85,$E6,$A9,$21,$38,$E5
    .byte $E4,$85,$E7,$A6,$E6,$A4,$E4,$A9,$00,$15,$B0,$E8,$88,$D0,$FA,$0A
    .byte $B0,$03,$A6,$E6,$60,$E6,$E6,$A5,$E6,$C5,$E7,$D0,$E6,$A9,$FF,$60
B016_B291:
    .addr B016_B2F3             ; B291
    .addr B016_B30B             ; B293
    .addr B016_B323             ; B295
    .addr B016_B33B             ; B297
    .addr B016_B353             ; B299
    .addr B016_B36B             ; B29B
    .addr B016_B383             ; B29D
    .addr B016_B39B             ; B29F
    .addr B016_B3B3             ; B2A1
    .addr B016_B3CB             ; B2A3
    .addr B016_B3E8             ; B2A5
    .addr B016_B3E8             ; B2A7
    .addr B016_B3E8             ; B2A9
    .addr B016_B3E8             ; B2AB
    .addr B016_B3E8             ; B2AD
    .addr B016_B3E8             ; B2AF
    .addr B016_B3E8             ; B2B1
    .addr B016_B3E8             ; B2B3
    .addr B016_B30B             ; B2B5
    .addr B016_B323             ; B2B7
    .addr B016_B353             ; B2B9
    .addr B016_B36B             ; B2BB
    .addr B016_B2F3             ; B2BD
    .addr B016_B2F3             ; B2BF
    .addr B016_B2F3             ; B2C1
    .addr B016_B2F3             ; B2C3
    .addr B016_B2F3             ; B2C5
    .addr B016_B2F3             ; B2C7
    .addr B016_B2F3             ; B2C9
    .addr B016_B2F3             ; B2CB
    .addr B016_B2F3             ; B2CD
    .addr B016_B2F3             ; B2CF
    .addr B016_B166             ; B2D1
    .addr B016_B173             ; B2D3
    .addr B016_B17D             ; B2D5
    .addr B016_B187             ; B2D7
    .addr B016_B1A4             ; B2D9
    .addr B016_B123             ; B2DB
    .addr B016_B13E             ; B2DD
    .addr B016_B144             ; B2DF
    .addr B016_B149             ; B2E1
    .addr B016_B14D             ; B2E3
    .addr B016_B153             ; B2E5
    .addr B016_B15F             ; B2E7
    .addr B016_B1A5             ; B2E9
    .addr B016_B1D1             ; B2EB
    .addr StepWaveScript        ; B2ED
    .addr B016_B19E             ; B2EF
    .addr B016_B194             ; B2F1
B016_B2F3:
    LDA #>B016_B2FE             ; B2F3
    STA $E9                     ; B2F5
    LDA #<B016_B2FE             ; B2F7
    STA $E8                     ; B2F9
    JMP SpawnWaveFormation      ; B2FB
B016_B2FE:
    .byte $02,$06,$17,$38,$03,$80,$01,$FE,$00,$00,$00,$02,$11
B016_B30B:
    LDA #>B016_B316             ; B30B
    STA $E9                     ; B30D
    LDA #<B016_B316             ; B30F
    STA $E8                     ; B311
    JMP SpawnWaveFormation      ; B313
B016_B316:
    .byte $02,$06,$17,$38,$03,$80,$02,$FE,$00,$00,$00,$02,$11
B016_B323:
    LDA #>B016_B32E             ; B323
    STA $E9                     ; B325
    LDA #<B016_B32E             ; B327
    STA $E8                     ; B329
    JMP SpawnWaveFormation      ; B32B
B016_B32E:
    .byte $02,$2D,$10,$30,$03,$80,$03,$FE,$00,$00,$00,$02,$11
B016_B33B:
    LDA #>B016_B346             ; B33B
    STA $E9                     ; B33D
    LDA #<B016_B346             ; B33F
    STA $E8                     ; B341
    JMP SpawnWaveFormation      ; B343
B016_B346:
    .byte $02,$2D,$10,$30,$03,$80,$04,$FF,$00,$00,$00,$02,$11
B016_B353:
    LDA #>B016_B35E             ; B353
    STA $E9                     ; B355
    LDA #<B016_B35E             ; B357
    STA $E8                     ; B359
    JMP SpawnWaveFormation      ; B35B
B016_B35E:
    .byte $02,$09,$19,$39,$03,$80,$05,$FE,$00,$00,$00,$02,$11
B016_B36B:
    LDA #>B016_B376             ; B36B
    STA $E9                     ; B36D
    LDA #<B016_B376             ; B36F
    STA $E8                     ; B371
    JMP SpawnWaveFormation      ; B373
B016_B376:
    .byte $02,$09,$19,$39,$03,$80,$06,$FE,$00,$00,$00,$02,$11
B016_B383:
    LDA #>B016_B38E             ; B383
    STA $E9                     ; B385
    LDA #<B016_B38E             ; B387
    STA $E8                     ; B389
    JMP SpawnWaveFormation      ; B38B
B016_B38E:
    .byte $03,$01,$21,$30,$03,$80,$07,$FE,$00,$60,$60,$02,$11
B016_B39B:
    .byte $A9,$B3,$85,$E9,$A9,$A6,$85,$E8,$4C,$B9,$FB,$03,$01,$21,$30,$03
    .byte $80,$08,$FE,$00,$00,$60,$02,$11
B016_B3B3:
    .byte $A9,$B3,$85,$E9,$A9,$BE,$85,$E8,$4C,$B9,$FB,$03,$01,$21,$30,$03
    .byte $80,$09,$FE,$00,$00,$60,$02,$11
B016_B3CB:
    .byte $A9,$01,$8D,$5F,$06,$A9,$DB,$85,$E8,$A9,$B3,$85,$E9,$4C,$B9,$FB
    .byte $03,$08,$18,$38,$03,$80,$0A,$FE,$00,$00,$00,$40,$13
B016_B3E8:
    .byte $60
AeroEngineCheckCollisions:
; odd frames AeroEngineCheckShotHits, even frames AeroEngineCheckPlayerHitsEnemy and AeroEngineCheckBulletHitsPlayer
    LDA $DD                     ; B3E9
    BNE B016_B401               ; B3EB
    LDA $99                     ; B3ED
    CMP #$04                    ; B3EF
    BEQ B016_B401               ; B3F1
    LDA $9F                     ; B3F3
    LSR A                       ; B3F5
    BCC B016_B3FB               ; B3F6
    JMP AeroEngineCheckShotHits ; B3F8
B016_B3FB:
    JSR AeroEngineCheckPlayerHitsEnemy; B3FB
    JSR AeroEngineCheckBulletHitsPlayer; B3FE
B016_B401:
    RTS                         ; B401
AeroEngineCheckShotHits:
; every live, hittable enemy with HP against all shots
    LDX #$00                    ; B402
B016_B404:
    TXA                         ; B404
    PHA                         ; B405
    LDA $B0,X                   ; B406
    BPL B016_B41E               ; B408
    AND #$40                    ; B40A
    BNE B016_B41E               ; B40C
    LDA $0530,X                 ; B40E
    BEQ B016_B41E               ; B411
    JSR AeroEngineGetEnemyBox   ; B413
    LDY #$0F                    ; B416
B016_B418:
    JSR AeroEngineCheckShotHitsEnemy; B418
    DEY                         ; B41B
    BPL B016_B418               ; B41C
B016_B41E:
    PLA                         ; B41E
    TAX                         ; B41F
    INX                         ; B420
    CPX #$10                    ; B421
    BNE B016_B404               ; B423
    RTS                         ; B425
AeroEngineCheckShotHitsEnemy:
; shot Y against the enemy box; on a hit stop testing this enemy
    TYA                         ; B426
    PHA                         ; B427
    LDA a:$00A0,Y               ; B428
    BPL B016_B43D               ; B42B
    LDA $03C0,Y                 ; B42D
    BEQ B016_B43D               ; B430
    JSR AeroEngineTestShotOverlap; B432
    BCS B016_B43D               ; B435
    PLA                         ; B437
    PLA                         ; B438
    PLA                         ; B439
    JMP B016_B41E               ; B43A
B016_B43D:
    PLA                         ; B43D
    TAY                         ; B43E
    RTS                         ; B43F
AeroEngineTestShotOverlap:
; shot position / 2 within $EA/$EB of the enemy centre $E8/$E9: AeroEngineDamageEnemy, carry clear
    LDA $03F0,Y                 ; B440
    LSR A                       ; B443
    SEC                         ; B444
    SBC $E8                     ; B445
    BPL B016_B44E               ; B447
    EOR #$FF                    ; B449
    CLC                         ; B44B
    ADC #$01                    ; B44C
B016_B44E:
    CMP $EA                     ; B44E
    BCS B016_B469               ; B450
    LDA $0430,Y                 ; B452
    LSR A                       ; B455
    SEC                         ; B456
    SBC $E9                     ; B457
    BPL B016_B460               ; B459
    EOR #$FF                    ; B45B
    CLC                         ; B45D
    ADC #$01                    ; B45E
B016_B460:
    CMP $EB                     ; B460
    BCS B016_B469               ; B462
    JSR AeroEngineDamageEnemy   ; B464
    CLC                         ; B467
    RTS                         ; B468
B016_B469:
    SEC                         ; B469
    RTS                         ; B46A
AeroEngineGetEnemyBox:
; $E8/$E9 = enemy X/Y / 2, half sizes from the table at $BC91 + 4
    LDA $04B0,X                 ; B46B
    LSR A                       ; B46E
    STA $E8                     ; B46F
    LDA $04F0,X                 ; B471
    LSR A                       ; B474
    STA $E9                     ; B475
    LDA $0480,X                 ; B477
    ASL A                       ; B47A
    TAY                         ; B47B
    LDA B016_BC91,Y             ; B47C
    CLC                         ; B47F
    ADC #$04                    ; B480
    STA $EA                     ; B482
    LDA B016_BC92,Y             ; B484
    CLC                         ; B487
    ADC #$04                    ; B488
    STA $EB                     ; B48A
    RTS                         ; B48C
    .byte $A2,$0F,$B5,$B0,$10,$03,$20,$E5,$B4,$CA,$10,$F6,$60,$4C,$8D,$B4
    .byte $A2,$0F,$B5,$B0,$10,$06,$20,$E5,$B4,$CA,$10,$F6,$60
AeroEngineRemoveShot:
; clears bit 7 of shot Y's $A0 flags
    LDA a:$00A0,Y               ; B4AA
    AND #$7F                    ; B4AD
    STA a:$00A0,Y               ; B4AF
    RTS                         ; B4B2
B016_B4B3:
    RTS                         ; B4B3
AeroEngineDamageEnemy:
; AeroEngineStartHitFlash; removes the shot (kept if it has bit 6 on a last hit); HP $0530 - 1, at 0 score and the death handler from $B5AE
    JSR AeroEngineStartHitFlash ; B4B4
    LDA $0530,X                 ; B4B7
    BMI AeroEngineRemoveShot    ; B4BA
    CMP #$01                    ; B4BC
    BNE B016_B4C7               ; B4BE
    LDA a:$00A0,Y               ; B4C0
    AND #$40                    ; B4C3
    BNE B016_B4CA               ; B4C5
B016_B4C7:
    JSR AeroEngineRemoveShot    ; B4C7
B016_B4CA:
    DEC $0530,X                 ; B4CA
    BNE B016_B4B3               ; B4CD
    JSR AeroEngineAddEnemyScore ; B4CF
    LDA $0480,X                 ; B4D2
    ASL A                       ; B4D5
    TAY                         ; B4D6
    LDA B016_B5AE,Y             ; B4D7
    STA $E0                     ; B4DA
    LDA B016_B5AE+1,Y           ; B4DC
    STA $E1                     ; B4DF
    JMP ($00E0)                 ; B4E1
    .byte $60,$BD,$30,$05,$30,$FA,$BD,$80,$04,$0A,$A8,$B9,$AE,$B5,$85,$E0
    .byte $B9,$AF,$B5,$85,$E1,$6C,$E0,$00,$60,$60
AeroEngineCheckPlayerHitsEnemy:
; player box against every live enemy: types >= $25 are pick-ups, others kill the player unless invincible
    LDA $99                     ; B4FE
    BNE B016_B559               ; B500
    LDA $9B                     ; B502
    LSR A                       ; B504
    STA $E8                     ; B505
    LDA $9C                     ; B507
    LSR A                       ; B509
    STA $E9                     ; B50A
    LDA #$0F                    ; B50C
    STA $D0                     ; B50E
B016_B510:
    LDX $D0                     ; B510
    LDA $B0,X                   ; B512
    BPL B016_B555               ; B514
    LDA $B0,X                   ; B516
    AND #$20                    ; B518
    BNE B016_B555               ; B51A
    LDA $0480,X                 ; B51C
    ASL A                       ; B51F
    TAY                         ; B520
    LDA B016_BC91,Y             ; B521
    CLC                         ; B524
    ADC #$02                    ; B525
    STA $EA                     ; B527
    LDA $04B0,X                 ; B529
    LSR A                       ; B52C
    SEC                         ; B52D
    SBC $E8                     ; B52E
    BPL B016_B537               ; B530
    EOR #$FF                    ; B532
    CLC                         ; B534
    ADC #$01                    ; B535
B016_B537:
    CMP $EA                     ; B537
    BCS B016_B555               ; B539
    LDA B016_BC92,Y             ; B53B
    CLC                         ; B53E
    ADC #$02                    ; B53F
    STA $EB                     ; B541
    LDA $04F0,X                 ; B543
    LSR A                       ; B546
    SEC                         ; B547
    SBC $E9                     ; B548
    BPL B016_B551               ; B54A
    EOR #$FF                    ; B54C
    CLC                         ; B54E
    ADC #$01                    ; B54F
B016_B551:
    CMP $EB                     ; B551
    BCC B016_B55A               ; B553
B016_B555:
    DEC $D0                     ; B555
    BPL B016_B510               ; B557
B016_B559:
    RTS                         ; B559
B016_B55A:
    LDA $0480,X                 ; B55A
    SEC                         ; B55D
    SBC #$25                    ; B55E
    BCS B016_B58D               ; B560
    BIT $98                     ; B562
    BVS B016_B555               ; B564
    LDA $0530,X                 ; B566
    BEQ B016_B555               ; B569
    JMP AeroEngineKillPlayer    ; B56B
AeroEngineKillPlayer:
; unless invincible: sound $12, player type 1 (exploding), frame 0, invincible bit
    BIT $98                     ; B56E
    BVS B016_B58C               ; B570
    LDA #$12                    ; B572
    STA $07CD                   ; B574
    LDY #$00                    ; B577
B016_B579:
    LDA #$01                    ; B579
    STA $99                     ; B57B
    LDA #$00                    ; B57D
    STA $9A                     ; B57F
    STA $9D                     ; B581
    DEY                         ; B583
    BPL B016_B579               ; B584
    LDA $98                     ; B586
    ORA #$40                    ; B588
    STA $98                     ; B58A
B016_B58C:
    RTS                         ; B58C
B016_B58D:
    LDA #$10                    ; B58D
    STA $07CD                   ; B58F
    LSR $B0,X                   ; B592
    LDA #$00                    ; B594
    STA $9E                     ; B596
    LDA $0490,X                 ; B598
    CMP $D8                     ; B59B
    BNE B016_B5AB               ; B59D
    LDA $D9                     ; B59F
    CMP #$02                    ; B5A1
    BNE B016_B5A8               ; B5A3
    JMP AeroEngineAddEnemyScore ; B5A5
B016_B5A8:
    INC $D9                     ; B5A8
    RTS                         ; B5AA
B016_B5AB:
    STA $D8                     ; B5AB
    RTS                         ; B5AD
B016_B5AE:
    .addr B016_B641             ; B5AE
    .addr B016_B641             ; B5B0
    .addr B016_B641             ; B5B2
    .addr B016_B641             ; B5B4
    .addr B016_B641             ; B5B6
    .addr B016_B641             ; B5B8
    .addr B016_B641             ; B5BA
    .addr B016_B641             ; B5BC
    .addr B016_B641             ; B5BE
    .addr B016_B641             ; B5C0
    .addr B016_B635             ; B5C2
    .addr B016_B641             ; B5C4
    .addr B016_B641             ; B5C6
    .addr B016_B641             ; B5C8
    .addr B016_B641             ; B5CA
    .addr B016_B641             ; B5CC
    .addr B016_B641             ; B5CE
    .addr B016_B641             ; B5D0
    .addr B016_B641             ; B5D2
    .addr B016_B641             ; B5D4
    .addr B016_B641             ; B5D6
    .addr B016_B641             ; B5D8
    .addr B016_B641             ; B5DA
    .addr B016_B641             ; B5DC
    .addr B016_B641             ; B5DE
    .addr B016_B641             ; B5E0
    .addr B016_B641             ; B5E2
    .addr B016_B641             ; B5E4
    .addr B016_B641             ; B5E6
    .addr B016_B641             ; B5E8
    .addr B016_B641             ; B5EA
    .addr B016_B641             ; B5EC
    .addr B016_B641             ; B5EE
    .addr B016_B641             ; B5F0
    .addr B016_B641             ; B5F2
    .addr B016_B641             ; B5F4
    .addr B016_B641             ; B5F6
    .addr B016_B641             ; B5F8
    .addr B016_B641             ; B5FA
    .addr B016_B641             ; B5FC
    .addr B016_B641             ; B5FE
    .addr B016_B641             ; B600
    .addr B016_B641             ; B602
    .addr B016_B641             ; B604
    .addr B016_B641             ; B606
    .addr B016_B641             ; B608
    .addr B016_B60C             ; B60A
B016_B60C:
    .byte $A9,$20,$9D,$80,$04,$A9,$00,$9D,$70,$05,$A9,$8F,$95,$B0,$A9,$00
    .byte $9D,$90,$04,$9D,$D0,$04,$9D,$10,$05,$9D,$50,$05,$9D,$60,$05,$9D
    .byte $30,$05,$9D,$20,$05,$9D,$60,$05,$60
B016_B635:
    .byte $A9,$00,$8D,$5F,$06,$A9,$01,$85,$CF,$4C,$41,$B6
B016_B641:
    LDA #$11                    ; B641
    STA $07CD                   ; B643
    LDA #$20                    ; B646
    STA $0480,X                 ; B648
    LDA #$00                    ; B64B
    STA $0570,X                 ; B64D
    LDA #$8F                    ; B650
    STA $B0,X                   ; B652
    LDA #$00                    ; B654
    STA $0490,X                 ; B656
    STA $04D0,X                 ; B659
    STA $0510,X                 ; B65C
    STA $0550,X                 ; B65F
    STA $0560,X                 ; B662
    STA $0530,X                 ; B665
    STA $0520,X                 ; B668
    INC $0666                   ; B66B
    BNE B016_B676               ; B66E
    INC $0667                   ; B670
    LDA $0667                   ; B673
B016_B676:
    LDA $0666                   ; B676
    AND #$0F                    ; B679
    BNE B016_B695               ; B67B
    LDA $0666                   ; B67D
    LSR A                       ; B680
    LSR A                       ; B681
    LSR A                       ; B682
    LSR A                       ; B683
    AND #$07                    ; B684
    ASL A                       ; B686
    TAY                         ; B687
    LDA B016_B699,Y             ; B688
    STA $E0                     ; B68B
    LDA B016_B699+1,Y           ; B68D
    STA $E1                     ; B690
    JMP ($00E0)                 ; B692
B016_B695:
    RTS                         ; B695
    .byte $4C,$02,$B7
B016_B699:
    .addr B016_B6A9             ; B699
    .addr B016_B0A5             ; B69B
    .addr B016_B6A9             ; B69D
    .addr B016_B0A5             ; B69F
    .addr B016_B6A9             ; B6A1
    .addr B016_B0A5             ; B6A3
    .addr B016_B6A9             ; B6A5
    .addr B016_B0A5             ; B6A7
B016_B6A9:
    .byte $20,$A8,$FB,$10,$04,$CE,$66,$06,$60,$A9,$27,$99,$80,$04,$A9,$00
    .byte $99,$90,$04,$A9,$14,$99,$40,$05,$A9,$02,$10,$01,$60,$85,$D0,$A9
    .byte $88,$05,$D0,$99,$B0,$00,$A9,$FF,$99,$D0,$04,$A9,$00,$99,$00,$05
    .byte $99,$C0,$04,$99,$10,$05,$99,$20,$05,$99,$30,$05,$BD,$F0,$04,$99
    .byte $F0,$04,$BD,$B0,$04,$99,$B0,$04,$A9,$00,$99,$50,$05,$60,$01,$00
    .byte $01,$01,$00,$00,$00,$00,$60,$A9,$25,$60
AeroEngineStartHitFlash:
; when $065F is set, $0661 = 3 (the store never ran in testing)
    LDA $065F                   ; B703
    BEQ B016_B70D               ; B706
    LDA #$03                    ; B708
    STA $0661                   ; B70A
B016_B70D:
    RTS                         ; B70D
AeroEngineAddEnemyScore:
; $0540: low nibble = digit, high nibble = amount; AeroEngineAddScore
    LDA $0540,X                 ; B70E
    AND #$0F                    ; B711
    STA $E0                     ; B713
    LDA $0540,X                 ; B715
    LSR A                       ; B718
    LSR A                       ; B719
    LSR A                       ; B71A
    LSR A                       ; B71B
    STA $E1                     ; B71C
    TXA                         ; B71E
    PHA                         ; B71F
    JSR AeroEngineAddScore      ; B720
    PLA                         ; B723
    TAX                         ; B724
    RTS                         ; B725
AeroEngineAddScore:
; adds $E1 to score digit $E0 of $0674-$067A with decimal carry
    LDX $E0                     ; B726
    LDA $E1                     ; B728
B016_B72A:
    CLC                         ; B72A
    ADC $0674,X                 ; B72B
    STA $0674,X                 ; B72E
    CMP #$0A                    ; B731
    BCC B016_B749               ; B733
    SBC #$0A                    ; B735
    STA $0674,X                 ; B737
    LDA #$01                    ; B73A
    INX                         ; B73C
    CPX #$07                    ; B73D
    BNE B016_B72A               ; B73F
    LDA #$09                    ; B741
B016_B743:
    STA $0673,X                 ; B743
    DEX                         ; B746
    BNE B016_B743               ; B747
B016_B749:
    RTS                         ; B749
AeroEngineCheckBulletHitsPlayer:
; every live bullet within the player box: AeroEngineKillPlayer
    LDA $98                     ; B74A
    BMI B016_B74F               ; B74C
    RTS                         ; B74E
B016_B74F:
    LDA $9B                     ; B74F
    STA $E8                     ; B751
    LDA $9C                     ; B753
    STA $E9                     ; B755
    LDA #$08                    ; B757
    STA $EA                     ; B759
    LDA #$08                    ; B75B
    STA $EB                     ; B75D
    LDY #$0F                    ; B75F
B016_B761:
    LDA $0580,Y                 ; B761
    BPL B016_B7AB               ; B764
    TXA                         ; B766
    PHA                         ; B767
    LDX $0590,Y                 ; B768
    LDA B016_B7B2,X             ; B76B
    CLC                         ; B76E
    ADC $EA                     ; B76F
    STA $E0                     ; B771
    LDA B016_B7BB,X             ; B773
    CLC                         ; B776
    ADC $EB                     ; B777
    STA $E1                     ; B779
    PLA                         ; B77B
    TAX                         ; B77C
    LDA $0600,Y                 ; B77D
    SEC                         ; B780
    SBC $E8                     ; B781
    BPL B016_B78A               ; B783
    EOR #$FF                    ; B785
    CLC                         ; B787
    ADC #$01                    ; B788
B016_B78A:
    CMP $E0                     ; B78A
    BCS B016_B7AB               ; B78C
    LDA $05C0,Y                 ; B78E
    SEC                         ; B791
    SBC $E9                     ; B792
    BPL B016_B79B               ; B794
    EOR #$FF                    ; B796
    CLC                         ; B798
    ADC #$01                    ; B799
B016_B79B:
    CMP $E1                     ; B79B
    BCS B016_B7AB               ; B79D
    LDA $0580,Y                 ; B79F
    ASL A                       ; B7A2
    BMI B016_B7AB               ; B7A3
    STA $0580,Y                 ; B7A5
    JSR AeroEngineKillPlayer    ; B7A8
B016_B7AB:
    DEY                         ; B7AB
    BPL B016_B761               ; B7AC
    RTS                         ; B7AE
    .byte $4C,$6E,$B5
B016_B7B2:
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04
B016_B7BB:
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04
B016_B7C4:
    .byte $30,$FE,$30,$04,$2C,$FF,$21,$0F,$23,$01,$23,$01,$23,$01,$2C,$08
    .byte $2E,$2D,$2C,$04,$00,$00,$10,$2D,$2C,$08,$2E,$2D,$2C,$04,$00,$20
    .byte $00,$2D,$2C,$08,$2E,$2D,$2C,$08,$06,$10,$40,$2D,$2C,$08,$2E,$2D
    .byte $2C,$0C,$01,$10,$08,$2D,$2C,$08,$2E,$2D,$2C,$08,$02,$10,$08,$2D
    .byte $2C,$08,$2E,$2D,$03,$20,$09,$2C,$10,$2E,$2D,$03,$20,$09,$2C,$08
    .byte $2E,$2D,$2C,$0C,$01,$10,$08,$2D,$2C,$08,$2E,$2D,$2C,$04,$04,$20
    .byte $08,$2D,$2C,$10,$2E,$2D,$05,$20,$00,$2C,$10,$2E,$2D,$05,$00,$08
    .byte $2C,$10,$2E,$2D,$2C,$08,$06,$10,$40,$2D,$2C,$10,$2E,$2D,$07,$00
    .byte $08,$2C,$10,$2E,$2D,$2C,$01,$08,$10,$08,$2D,$2C,$10,$2E,$2D,$09
    .byte $80,$00,$2A,$2C,$10,$2E,$2D,$2C,$04,$00,$00,$10,$00,$10,$00,$2D
    .byte $2C,$08,$2E,$2D,$2C,$04,$00,$00,$80,$2D,$2C,$08,$2E,$2D,$07,$00
    .byte $08,$2C,$08,$2E,$2D,$07,$10,$20,$2C,$08,$2E,$2D,$2C,$0C,$01,$10
    .byte $08,$2D,$2C,$08,$2E,$2D,$2C,$08,$06,$10,$40,$2D,$2C,$08,$2E,$2D
    .byte $2C,$04,$04,$20,$08,$2D,$2C,$08,$2E,$2D,$05,$10,$10,$2C,$08,$06
    .byte $10,$40,$2D,$2C,$08,$2E,$2D,$2C,$08,$2E,$2D,$2C,$06,$02,$10,$20
    .byte $2D,$2C,$08,$2E,$2D,$2C,$01,$08,$10,$08,$2D,$2C,$08,$2E,$2D,$07
    .byte $30,$C0,$2C,$08,$2E,$2D,$09,$80,$00,$2A,$2C,$10,$2E,$2D,$2C,$10
    .byte $01,$10,$08,$2D,$2C,$04,$2E,$2D,$2C,$04,$00,$01,$00,$00,$00,$10
    .byte $00,$00,$10,$00,$2D,$2C,$04,$2E,$2D,$07,$00,$08,$2C,$04,$2E,$2D
    .byte $07,$10,$08,$2C,$04,$2E,$2D,$07,$30,$C0,$2C,$04,$2E,$2D,$2C,$10
    .byte $01,$10,$08,$2D,$2C,$04,$2E,$2D,$2C,$08,$06,$10,$20,$2D,$2C,$04
    .byte $2E,$2D,$2C,$04,$04,$20,$08,$2D,$2C,$04,$2E,$2D,$05,$10,$10,$2C
    .byte $04,$2E,$2D,$2C,$06,$02,$10,$08,$2D,$2C,$04,$2E,$2D,$2C,$01,$08
    .byte $10,$08,$2D,$2C,$04,$2E,$2D,$05,$30,$60,$2C,$04,$2E,$2D,$09,$80
    .byte $00,$2A,$2C,$10,$2E,$2D,$2C,$10,$01,$10,$08,$2D,$2C,$04,$2E,$2D
    .byte $2C,$04,$00,$01,$00,$00,$00,$10,$00,$00,$10,$00,$2D,$2C,$04,$2E
    .byte $2D,$07,$00,$08,$2C,$04,$2E,$2D,$07,$08,$08,$2C,$04,$2E,$2D,$07
    .byte $30,$60,$2C,$04,$2E,$2D,$2C,$10,$01,$10,$08,$2D,$2C,$04,$2E,$2D
    .byte $09,$80,$00,$2A,$2C,$04,$2E,$2D,$2C,$08,$06,$10,$20,$2D,$2C,$04
    .byte $2E,$2D,$2C,$04,$04,$20,$08,$2D,$2C,$04,$2E,$2D,$05,$10,$08,$2C
    .byte $04,$2E,$2D,$2C,$06,$02,$10,$08,$2D,$2C,$04,$2E,$2D,$2C,$01,$08
    .byte $10,$08,$2D,$2C,$04,$2E,$2D,$05,$30,$60,$2C,$04,$2E,$2D,$09,$80
    .byte $00,$2A,$2D,$2F
AeroEngineDrawStatusBar:
; 192 tiles from $B9F7 to PPU $2C00 and 16 attribute bytes from $BAB7 to $2FC0
    LDA #$2C                    ; B9C8
    STA PPUADDR                 ; B9CA
    LDA #$00                    ; B9CD
    STA PPUADDR                 ; B9CF
    LDX #$00                    ; B9D2
B016_B9D4:
    LDA B016_B9F7,X             ; B9D4
    STA PPUDATA                 ; B9D7
    INX                         ; B9DA
    CPX #$C0                    ; B9DB
    BNE B016_B9D4               ; B9DD
    LDA #$2F                    ; B9DF
    STA PPUADDR                 ; B9E1
    LDA #$C0                    ; B9E4
    STA PPUADDR                 ; B9E6
    LDX #$00                    ; B9E9
B016_B9EB:
    LDA B016_BAB7,X             ; B9EB
    STA PPUDATA                 ; B9EE
    INX                         ; B9F1
    CPX #$10                    ; B9F2
    BNE B016_B9EB               ; B9F4
    RTS                         ; B9F6
B016_B9F7:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$02,$03,$04,$04,$04,$05,$06,$07,$06,$08,$04,$04,$04,$09,$0A
    .byte $01,$02,$03,$04,$04,$04,$05,$06,$07,$06,$08,$04,$04,$04,$09,$0A
    .byte $0B,$00,$0C,$0C,$0C,$0C,$00,$00,$0D,$0E,$0F,$10,$11,$12,$00,$13
    .byte $0B,$00,$00,$14,$15,$16,$00,$00,$17,$17,$17,$17,$17,$17,$17,$13
    .byte $1D,$00,$1E,$1E,$1E,$1E,$00,$00,$1F,$20,$21,$22,$23,$24,$00,$25
    .byte $1D,$00,$26,$27,$15,$28,$29,$00,$17,$17,$17,$17,$17,$17,$17,$25
    .byte $2E,$2F,$30,$31,$31,$31,$32,$33,$34,$33,$35,$31,$31,$31,$36,$37
    .byte $2E,$2F,$30,$31,$31,$31,$32,$33,$34,$33,$35,$31,$31,$31,$36,$37
    .byte $00,$00,$00,$38,$00,$00,$00,$39,$00,$3A,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B016_BAB7:
    .byte $80,$20,$70,$10,$40,$50,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00
AeroEngineUpdateTopScore:
; when the score $0673-$067A is above the top score $067B-$0682: AeroEngineCopyTopScore
    LDY #$07                    ; BAC7
B016_BAC9:
    LDA $0673,Y                 ; BAC9
    CMP $067B,Y                 ; BACC
    BCC B016_BAD7               ; BACF
    BEQ B016_BAD7               ; BAD1
    JSR AeroEngineCopyTopScore  ; BAD3
    RTS                         ; BAD6
B016_BAD7:
    DEY                         ; BAD7
    BPL B016_BAC9               ; BAD8
    RTS                         ; BADA
AeroEngineCopyTopScore:
; copies the 8 score digits to the top score
    LDY #$07                    ; BADB
B016_BADD:
    LDA $0673,Y                 ; BADD
    STA $067B,Y                 ; BAE0
    DEY                         ; BAE3
    BPL B016_BADD               ; BAE4
    RTS                         ; BAE6
AeroEngineUpdateStatusBar:
; called by the NMI routine ($F96A): saves $E0/$E1 and runs AeroEngineUpdateStatusPart
    LDA $E0                     ; BAE7
    PHA                         ; BAE9
    LDA $E1                     ; BAEA
    PHA                         ; BAEC
    JSR AeroEngineUpdateStatusPart; BAED
    PLA                         ; BAF0
    STA $E1                     ; BAF1
    PLA                         ; BAF3
    STA $E0                     ; BAF4
    RTS                         ; BAF6
AeroEngineUpdateStatusPart:
; one of four status-bar updates by $9F & 3 (table at $BB0A)
    LDA $9F                     ; BAF7
    AND #$03                    ; BAF9
    ASL A                       ; BAFB
    TAY                         ; BAFC
    LDA B016_BB0A,Y             ; BAFD
    STA $E0                     ; BB00
    LDA B016_BB0A+1,Y           ; BB02
    STA $E1                     ; BB05
    JMP ($00E0)                 ; BB07
B016_BB0A:
    .addr B016_BBE5             ; BB0A
    .addr B016_BC36             ; BB0C
    .addr B016_BB12             ; BB0E
    .addr B016_BB76             ; BB10
B016_BB12:
    LDA #$2C                    ; BB12
    STA PPUADDR                 ; BB14
    STA $E1                     ; BB17
    LDA #$42                    ; BB19
    CLC                         ; BB1B
    ADC $0663                   ; BB1C
    STA PPUADDR                 ; BB1F
    STA $E0                     ; BB22
    LDA #$00                    ; BB24
    STA PPUDATA                 ; BB26
    LDA $E1                     ; BB29
    STA PPUADDR                 ; BB2B
    LDA $E0                     ; BB2E
    CLC                         ; BB30
    ADC #$20                    ; BB31
    ADC #$00                    ; BB33
    STA PPUADDR                 ; BB35
    LDA #$00                    ; BB38
    STA PPUDATA                 ; BB3A
    RTS                         ; BB3D
B016_BB3E:
    LDA #$2C                    ; BB3E
    STA PPUADDR                 ; BB40
    STA $E1                     ; BB43
    LDA #$4A                    ; BB45
    STA PPUADDR                 ; BB47
    STA $E0                     ; BB4A
    LDA #$00                    ; BB4C
    STA PPUDATA                 ; BB4E
    STA PPUDATA                 ; BB51
    STA PPUDATA                 ; BB54
    STA PPUDATA                 ; BB57
    LDA $E1                     ; BB5A
    STA PPUADDR                 ; BB5C
    LDA $E0                     ; BB5F
    CLC                         ; BB61
    ADC #$20                    ; BB62
    STA PPUADDR                 ; BB64
    LDA #$00                    ; BB67
    STA PPUDATA                 ; BB69
    STA PPUDATA                 ; BB6C
    STA PPUDATA                 ; BB6F
    STA PPUDATA                 ; BB72
    RTS                         ; BB75
B016_BB76:
    LDY $D9                     ; BB76
    BEQ B016_BB3E               ; BB78
    DEY                         ; BB7A
    BEQ B016_BB81               ; BB7B
    JSR AeroEngineDrawPowerIcon2; BB7D
    RTS                         ; BB80
B016_BB81:
    JSR AeroEngineDrawPowerIcon1; BB81
    RTS                         ; BB84
AeroEngineDrawPowerIcon1:
; power $D9 = 1: tiles $0F/$10 over $21/$22 at PPU $2C4A
    LDA #$2C                    ; BB85
    STA PPUADDR                 ; BB87
    STA $E1                     ; BB8A
    LDA #$4A                    ; BB8C
    STA PPUADDR                 ; BB8E
    STA $E0                     ; BB91
    LDA #$0F                    ; BB93
    STA PPUDATA                 ; BB95
    LDA #$10                    ; BB98
    STA PPUDATA                 ; BB9A
    LDA $E1                     ; BB9D
    STA PPUADDR                 ; BB9F
    LDA $E0                     ; BBA2
    CLC                         ; BBA4
    ADC #$20                    ; BBA5
    STA PPUADDR                 ; BBA7
    LDA #$21                    ; BBAA
    STA PPUDATA                 ; BBAC
    LDA #$22                    ; BBAF
    STA PPUDATA                 ; BBB1
    RTS                         ; BBB4
AeroEngineDrawPowerIcon2:
; power $D9 = 2: tiles $11/$12 over $23/$24 at PPU $2C4C
    LDA #$2C                    ; BBB5
    STA PPUADDR                 ; BBB7
    STA $E1                     ; BBBA
    LDA #$4C                    ; BBBC
    STA PPUADDR                 ; BBBE
    STA $E0                     ; BBC1
    LDA #$11                    ; BBC3
    STA PPUDATA                 ; BBC5
    LDA #$12                    ; BBC8
    STA PPUDATA                 ; BBCA
    LDA $E1                     ; BBCD
    STA PPUADDR                 ; BBCF
    LDA $E0                     ; BBD2
    CLC                         ; BBD4
    ADC #$20                    ; BBD5
    STA PPUADDR                 ; BBD7
    LDA #$23                    ; BBDA
    STA PPUDATA                 ; BBDC
    LDA #$24                    ; BBDF
    STA PPUDATA                 ; BBE1
    RTS                         ; BBE4
B016_BBE5:
    LDA #$2C                    ; BBE5
    STA PPUADDR                 ; BBE7
    LDA #$58                    ; BBEA
    STA PPUADDR                 ; BBEC
    LDA $0681                   ; BBEF
    TAX                         ; BBF2
    LDA B016_BC87,X             ; BBF3
    STA PPUDATA                 ; BBF6
    LDA $0680                   ; BBF9
    TAX                         ; BBFC
    LDA B016_BC87,X             ; BBFD
    STA PPUDATA                 ; BC00
    LDA $067F                   ; BC03
    TAX                         ; BC06
    LDA B016_BC87,X             ; BC07
    STA PPUDATA                 ; BC0A
    LDA $067E                   ; BC0D
    TAX                         ; BC10
    LDA B016_BC87,X             ; BC11
    STA PPUDATA                 ; BC14
    LDA $067D                   ; BC17
    TAX                         ; BC1A
    LDA B016_BC87,X             ; BC1B
    STA PPUDATA                 ; BC1E
    LDA $067C                   ; BC21
    TAX                         ; BC24
    LDA B016_BC87,X             ; BC25
    STA PPUDATA                 ; BC28
    LDA $067B                   ; BC2B
    TAX                         ; BC2E
    LDA B016_BC87,X             ; BC2F
    STA PPUDATA                 ; BC32
    RTS                         ; BC35
B016_BC36:
    LDA #$2C                    ; BC36
    STA PPUADDR                 ; BC38
    LDA #$78                    ; BC3B
    STA PPUADDR                 ; BC3D
    LDA $0679                   ; BC40
    TAX                         ; BC43
    LDA B016_BC87,X             ; BC44
    STA PPUDATA                 ; BC47
    LDA $0678                   ; BC4A
    TAX                         ; BC4D
    LDA B016_BC87,X             ; BC4E
    STA PPUDATA                 ; BC51
    LDA $0677                   ; BC54
    TAX                         ; BC57
    LDA B016_BC87,X             ; BC58
    STA PPUDATA                 ; BC5B
    LDA $0676                   ; BC5E
    TAX                         ; BC61
    LDA B016_BC87,X             ; BC62
    STA PPUDATA                 ; BC65
    LDA $0675                   ; BC68
    TAX                         ; BC6B
    LDA B016_BC87,X             ; BC6C
    STA PPUDATA                 ; BC6F
    LDA $0674                   ; BC72
    TAX                         ; BC75
    LDA B016_BC87,X             ; BC76
    STA PPUDATA                 ; BC79
    LDA $0673                   ; BC7C
    TAX                         ; BC7F
    LDA B016_BC87,X             ; BC80
    STA PPUDATA                 ; BC83
    RTS                         ; BC86
B016_BC87:
    .byte $17,$18,$19,$1A,$1B,$1C,$2A,$2B,$2C,$2D
B016_BC91:
    .byte $08
B016_BC92:
    .byte $08,$08,$08,$08,$08,$08,$08,$0C,$08,$0C,$08,$08,$08,$08,$08,$08
    .byte $08,$10,$10,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
