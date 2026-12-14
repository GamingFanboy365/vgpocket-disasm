; Shared engine (10 games) -- bank $019, file $032000-$033FFF, CPU $A000-$BFFF
; code 1896 bytes, CPU data 2861, graphics 0, untouched 3743
.segment "BANK_019"

    .byte $09,$15,$A0,$54,$A3,$76,$A3,$B0,$A3,$FA,$A3,$32,$A4,$68,$A4,$AB
    .byte $A4,$F4,$A4,$34,$A5,$17,$A0,$19,$A0,$1D,$A0,$92,$A0,$26,$A0,$10
    .byte $01,$00,$00,$00,$00,$0D
    LDA PadHeld1                ; A026
    AND #$02                    ; A028
    BEQ B019_A032               ; A02A
    JSR PipelinesAccelLeft      ; A02C
    JMP B019_A08E               ; A02F
B019_A032:
    LDA PadHeld1                ; A032
    AND #$01                    ; A034
    BEQ B019_A03E               ; A036
    JSR PipelinesAccelRight     ; A038
    JMP B019_A08E               ; A03B
B019_A03E:
    LDA PadHeld1                ; A03E
    AND #$08                    ; A040
    BEQ B019_A04A               ; A042
    JSR PipelinesAccelUp        ; A044
    JMP B019_A08E               ; A047
B019_A04A:
    LDA PadHeld1                ; A04A
    AND #$04                    ; A04C
    BEQ B019_A056               ; A04E
    JSR PipelinesAccelDown      ; A050
    JMP B019_A08E               ; A053
B019_A056:
    LDA PadHeld1                ; A056
    AND #$0A                    ; A058
    CMP #$0A                    ; A05A
    BNE B019_A064               ; A05C
    JSR PipelinesAccelUpLeft    ; A05E
    JMP B019_A08E               ; A061
B019_A064:
    LDA PadHeld1                ; A064
    AND #$06                    ; A066
    CMP #$06                    ; A068
    BNE B019_A072               ; A06A
    JSR PipelinesAccelDownLeft  ; A06C
    JMP B019_A08E               ; A06F
B019_A072:
    LDA PadHeld1                ; A072
    AND #$09                    ; A074
    CMP #$09                    ; A076
    BNE B019_A080               ; A078
    JSR PipelinesAccelUpRight   ; A07A
    JMP B019_A08E               ; A07D
B019_A080:
    LDA PadHeld1                ; A080
    AND #$05                    ; A082
    CMP #$05                    ; A084
    BNE B019_A091               ; A086
    JSR PipelinesAccelDownRight ; A088
    JMP B019_A08E               ; A08B
B019_A08E:
    JSR PipelinesSetMoveAction  ; A08E
B019_A091:
    RTS                         ; A091
    .byte $9E,$A0,$10,$04,$00,$00,$00,$00,$0D,$0E,$0F,$10
    LDA PadHeld1                ; A09E
    AND #$02                    ; A0A0
    BEQ B019_A0AF               ; A0A2
    JSR PipelinesAccelLeft      ; A0A4
    LDA ObjSpeedXHi,X           ; A0A7
    BMI B019_A0AF               ; A0AA
    JSR StopObjectX             ; A0AC
B019_A0AF:
    LDA PadHeld1                ; A0AF
    AND #$01                    ; A0B1
    BEQ B019_A0C0               ; A0B3
    JSR PipelinesAccelRight     ; A0B5
    LDA ObjSpeedXHi,X           ; A0B8
    BPL B019_A0C0               ; A0BB
    JSR StopObjectX             ; A0BD
B019_A0C0:
    LDA PadHeld1                ; A0C0
    AND #$08                    ; A0C2
    BEQ B019_A0D1               ; A0C4
    JSR PipelinesAccelUp        ; A0C6
    LDA ObjSpeedYHi,X           ; A0C9
    BMI B019_A0D1               ; A0CC
    JSR StopObjectY             ; A0CE
B019_A0D1:
    LDA PadHeld1                ; A0D1
    AND #$04                    ; A0D3
    BEQ B019_A0E2               ; A0D5
    JSR PipelinesAccelDown      ; A0D7
    LDA ObjSpeedYHi,X           ; A0DA
    BPL B019_A0E2               ; A0DD
    JSR StopObjectY             ; A0DF
B019_A0E2:
    JSR PipelinesCollideWithWalls; A0E2
    RTS                         ; A0E5
PipelinesCollideWithWalls:
; by the sign of the Y and X speeds checks the wall in front ($A1F8/$A212/$A1C4/$A1DE) and the speed limits
    LDA ObjSpeedYHi,X           ; A0E6
    ORA ObjSpeedYLo,X           ; A0E9
    ORA ObjSpeedYFrac,X         ; A0EC
    BEQ B019_A10A               ; A0EF
    LDA ObjSpeedYHi,X           ; A0F1
    BPL B019_A0FC               ; A0F4
    JSR PipelinesCheckWallUp    ; A0F6
    JSR PipelinesLimitSpeedUp   ; A0F9
B019_A0FC:
    LDA ObjSpeedYHi,X           ; A0FC
    BMI B019_A10A               ; A0FF
    JSR PipelinesResetActionOnFlag; A101
    JSR PipelinesCheckWallDown  ; A104
    JSR PipelinesLimitSpeedDown ; A107
B019_A10A:
    LDA ObjSpeedXHi,X           ; A10A
    ORA ObjSpeedXLo,X           ; A10D
    ORA ObjSpeedXFrac,X         ; A110
    BEQ B019_A134               ; A113
    LDA ObjSpeedXHi,X           ; A115
    BPL B019_A123               ; A118
    JSR PipelinesLimitSpeedLeft ; A11A
    JSR PipelinesCheckWallLeft  ; A11D
    JSR PipelinesCheckScrollLeft; A120
B019_A123:
    LDA ObjSpeedXHi,X           ; A123
    BMI B019_A134               ; A126
    JSR PipelinesResetActionOnFlag; A128
    JSR PipelinesLimitSpeedRight; A12B
    JSR PipelinesCheckWallRight ; A12E
    JSR PipelinesCheckScrollRight; A131
B019_A134:
    RTS                         ; A134
    .byte $AD,$48,$06,$C9,$03,$B0,$0C,$18,$69,$01,$8D,$48,$06,$A9,$41,$20
    .byte $B5,$E1,$60,$A9,$30,$20,$B5,$E1,$60
PipelinesResetActionOnFlag:
; $0649 nonzero: $0649 = 0 and action 0 (request bit set); $0649 is only ever cleared in this game (PipelinesResetTimer)
    LDA $0649                   ; A14E
    BEQ B019_A15B               ; A151
    LDA #$00                    ; A153
    STA $0649                   ; A155
    JSR PipelinesSetAction      ; A158
B019_A15B:
    RTS                         ; A15B
PipelinesSetAction:
; action $0408 = A, state flags $04B8 = ($04B8 & $8F) | $80 (called with A = 0 by PipelinesResetActionOnFlag)
    STA ObjAction,X             ; A15C
    LDA ObjConvert,X            ; A15F
    AND #$8F                    ; A162
    ORA #$80                    ; A164
    STA ObjConvert,X            ; A166
    RTS                         ; A169
PipelinesSetMoveAction:
; action 1, state flags $04B8 |= $A0
    LDA #$01                    ; A16A
    STA ObjAction,X             ; A16C
    LDA ObjConvert,X            ; A16F
    AND #$8F                    ; A172
    ORA #$A0                    ; A174
    STA ObjConvert,X            ; A176
    RTS                         ; A179
PipelinesCheckScrollLeft:
; moving left: $0604 = 1 (no horizontal scroll) while X - camera $8A is $80 or more, else 0
    LDA ObjXLo,X                ; A17A
    SEC                         ; A17D
    SBC CameraX                 ; A17E
    CMP #$80                    ; A180
    BCC B019_A18A               ; A182
    LDA #$01                    ; A184
    STA $0604                   ; A186
    RTS                         ; A189
B019_A18A:
    LDA #$00                    ; A18A
    STA $0604                   ; A18C
    RTS                         ; A18F
PipelinesCheckScrollRight:
; moving right: $0604 = 1 (no horizontal scroll) while X - camera $8A is below $80, else 0
    LDA ObjXLo,X                ; A190
    SEC                         ; A193
    SBC CameraX                 ; A194
    CMP #$80                    ; A196
    BCS B019_A1A0               ; A198
    LDA #$01                    ; A19A
    STA $0604                   ; A19C
    RTS                         ; A19F
B019_A1A0:
    LDA #$00                    ; A1A0
    STA $0604                   ; A1A2
    RTS                         ; A1A5
PipelinesStopX:
; StopObjectX + ClearObjectAccelX
    JSR StopObjectX             ; A1A6
    JSR ClearObjectAccelX       ; A1A9
    RTS                         ; A1AC
PipelinesStopY:
; StopObjectY + ClearObjectAccelY
    JSR StopObjectY             ; A1AD
    JSR ClearObjectAccelY       ; A1B0
    RTS                         ; A1B3
    .byte $A9,$00,$9D,$08,$04,$BD,$B8,$04,$29,$8F,$09,$80,$9D,$B8,$04,$60
PipelinesCheckWallLeft:
; GetObjectLeftPoint/GetCollisionAtPoint, hole check, wall (type 1): stop and UndoMoveObjectX
    LDA #$00                    ; A1C4
    JSR GetObjectLeftPoint      ; A1C6
    JSR GetCollisionAtPoint     ; A1C9
    JSR PipelinesCheckHole      ; A1CC
    LDA $0E                     ; A1CF
    AND #$07                    ; A1D1
    CMP #$01                    ; A1D3
    BNE B019_A1DD               ; A1D5
    JSR PipelinesStopX          ; A1D7
    JSR UndoMoveObjectX         ; A1DA
B019_A1DD:
    RTS                         ; A1DD
PipelinesCheckWallRight:
; same with GetObjectRightPoint
    LDA #$00                    ; A1DE
    JSR GetObjectRightPoint     ; A1E0
    JSR GetCollisionAtPoint     ; A1E3
    JSR PipelinesCheckHole      ; A1E6
    LDA $0E                     ; A1E9
    AND #$07                    ; A1EB
    CMP #$01                    ; A1ED
    BNE B019_A1F7               ; A1EF
    JSR PipelinesStopX          ; A1F1
    JSR UndoMoveObjectX         ; A1F4
B019_A1F7:
    RTS                         ; A1F7
PipelinesCheckWallUp:
; same with GetObjectTopPoint, UndoMoveObjectY
    LDA #$00                    ; A1F8
    JSR GetObjectTopPoint       ; A1FA
    JSR GetCollisionAtPoint     ; A1FD
    JSR PipelinesCheckHole      ; A200
    LDA $0E                     ; A203
    AND #$07                    ; A205
    CMP #$01                    ; A207
    BNE B019_A211               ; A209
    JSR PipelinesStopY          ; A20B
    JSR UndoMoveObjectY         ; A20E
B019_A211:
    RTS                         ; A211
PipelinesCheckWallDown:
; same with GetObjectBottomPoint
    LDA #$00                    ; A212
    JSR GetObjectBottomPoint    ; A214
    JSR GetCollisionAtPoint     ; A217
    JSR PipelinesCheckHole      ; A21A
    LDA $0E                     ; A21D
    AND #$07                    ; A21F
    CMP #$01                    ; A221
    BNE B019_A22B               ; A223
    JSR PipelinesStopY          ; A225
    JSR UndoMoveObjectY         ; A228
B019_A22B:
    RTS                         ; A22B
PipelinesCheckHole:
; collision value >= $80: sound $1B, end event $0646 = 4
    LDA $0E                     ; A22C
    CMP #$80                    ; A22E
    BCS B019_A233               ; A230
    RTS                         ; A232
B019_A233:
    LDA #$1B                    ; A233
    STA SndRequest              ; A235
    LDA #$04                    ; A238
    STA $0646                   ; A23A
    RTS                         ; A23D
    .byte $BD,$38,$04,$29,$0F,$C9,$0F,$B0,$14,$C9,$0B,$B0,$24,$C9,$07,$B0
    .byte $2C,$BD,$38,$04,$29,$F0,$18,$69,$03,$9D,$38,$04,$60,$BD,$38,$04
    .byte $29,$F0,$18,$69,$13,$9D,$38,$04,$BD,$40,$04,$69,$00,$9D,$40,$04
    .byte $60,$BD,$38,$04,$29,$F0,$18,$69,$0B,$9D,$38,$04,$60,$BD,$38,$04
    .byte $29,$F0,$18,$69,$0B,$9D,$38,$04,$60,$BD,$20,$04,$29,$0F,$C9,$0C
    .byte $B0,$14,$C9,$08,$B0,$1C,$C9,$04,$B0,$24,$BD,$20,$04,$29,$F0,$18
    .byte $69,$04,$9D,$20,$04,$60,$BD,$20,$04,$29,$F0,$18,$69,$0C,$9D,$20
    .byte $04,$60,$BD,$20,$04,$29,$F0,$18,$69,$0C,$9D,$20,$04,$60,$BD,$20
    .byte $04,$29,$F0,$18,$69,$04,$9D,$20,$04,$60
PipelinesLimitSpeedLeft:
; X speed high byte $FE: ClearObjectAccelX
    LDA ObjSpeedXLo,X           ; A2C8
    CMP #$FE                    ; A2CB
    BEQ B019_A2D0               ; A2CD
    RTS                         ; A2CF
B019_A2D0:
    JSR ClearObjectAccelX       ; A2D0
    RTS                         ; A2D3
PipelinesLimitSpeedRight:
; X speed high byte 1: ClearObjectAccelX
    LDA ObjSpeedXLo,X           ; A2D4
    CMP #$01                    ; A2D7
    BEQ B019_A2DC               ; A2D9
    RTS                         ; A2DB
B019_A2DC:
    JSR ClearObjectAccelX       ; A2DC
    RTS                         ; A2DF
PipelinesLimitSpeedUp:
; Y speed high byte $FE: ClearObjectAccelY
    LDA ObjSpeedYLo,X           ; A2E0
    CMP #$FE                    ; A2E3
    BEQ B019_A2E8               ; A2E5
    RTS                         ; A2E7
B019_A2E8:
    JSR ClearObjectAccelY       ; A2E8
    RTS                         ; A2EB
PipelinesLimitSpeedDown:
; Y speed high byte 1: ClearObjectAccelY
    LDA ObjSpeedYLo,X           ; A2EC
    CMP #$01                    ; A2EF
    BEQ B019_A2F4               ; A2F1
    RTS                         ; A2F3
B019_A2F4:
    JSR ClearObjectAccelY       ; A2F4
    RTS                         ; A2F7
PipelinesAccelUpLeft:
; PipelinesAccelLeft and PipelinesAccelUp; its pad test (Left+Up) is never reached because the single-direction tests come first
    JSR PipelinesAccelLeft      ; A2F8
    JSR PipelinesAccelUp        ; A2FB
    RTS                         ; A2FE
PipelinesAccelDownLeft:
; PipelinesAccelLeft and PipelinesAccelDown; never reached (see PipelinesAccelUpLeft)
    JSR PipelinesAccelLeft      ; A2FF
    JSR PipelinesAccelDown      ; A302
    RTS                         ; A305
PipelinesAccelUpRight:
; PipelinesAccelRight and PipelinesAccelUp; never reached
    JSR PipelinesAccelRight     ; A306
    JSR PipelinesAccelUp        ; A309
    RTS                         ; A30C
PipelinesAccelDownRight:
; PipelinesAccelRight and PipelinesAccelDown; never reached
    JSR PipelinesAccelRight     ; A30D
    JSR PipelinesAccelDown      ; A310
    RTS                         ; A313
PipelinesAccelUp:
; accel Y = -$10
    LDA #$F0                    ; A314
    STA ObjAccelYFrac,X         ; A316
    LDA #$FF                    ; A319
    STA ObjAccelYLo,X           ; A31B
    LDA #$FF                    ; A31E
    STA ObjAccelYHi,X           ; A320
    RTS                         ; A323
PipelinesAccelDown:
; accel Y = +$10
    LDA #$10                    ; A324
    STA ObjAccelYFrac,X         ; A326
    LDA #$00                    ; A329
    STA ObjAccelYLo,X           ; A32B
    LDA #$00                    ; A32E
    STA ObjAccelYHi,X           ; A330
    RTS                         ; A333
PipelinesAccelLeft:
; accel X = -$10
    LDA #$F0                    ; A334
    STA ObjAccelXFrac,X         ; A336
    LDA #$FF                    ; A339
    STA ObjAccelXLo,X           ; A33B
    LDA #$FF                    ; A33E
    STA ObjAccelXHi,X           ; A340
    RTS                         ; A343
PipelinesAccelRight:
; accel X = +$10
    LDA #$10                    ; A344
    STA ObjAccelXFrac,X         ; A346
    LDA #$00                    ; A349
    STA ObjAccelXLo,X           ; A34B
    LDA #$00                    ; A34E
    STA ObjAccelXHi,X           ; A350
    RTS                         ; A353
    .byte $56,$A3,$58,$A3,$5A,$A3,$63,$A3,$10,$01,$00,$00,$00,$00,$14
    LDA ObjMoveMask,X           ; A363
    ORA #$80                    ; A366
    STA ObjMoveMask,X           ; A368
    LDA #$20                    ; A36B
    STA ObjDispY,X              ; A36D
    LDA #$18                    ; A370
    STA ObjDispX,X              ; A372
    RTS                         ; A375
    .byte $78,$A3,$7A,$A3,$7C,$A3,$88,$A3,$20,$04,$00,$00,$00,$00,$16,$16
    .byte $16,$16
    JSR CheckAnimLastTick       ; A388
    BNE B019_A39D               ; A38B
    TXA                         ; A38D
    PHA                         ; A38E
    JSR ClearAllObjects         ; A38F
    PLA                         ; A392
    TAX                         ; A393
    JSR StopMusic               ; A394
    LDA #$30                    ; A397
    JSR SetStateMajor           ; A399
    RTS                         ; A39C
B019_A39D:
    LDA ObjMoveMask,X           ; A39D
    ORA #$80                    ; A3A0
    STA ObjMoveMask,X           ; A3A2
    LDA #$60                    ; A3A5
    STA ObjDispY,X              ; A3A7
    LDA #$80                    ; A3AA
    STA ObjDispX,X              ; A3AC
    RTS                         ; A3AF
    .byte $B2,$A3,$B4,$A3,$B6,$A3,$C2,$A3,$20,$04,$00,$00,$00,$00,$17,$17
    .byte $17,$17,$20,$58,$EB,$D0,$1A,$8A,$48,$20,$61,$EA,$68,$AA,$20,$56
    .byte $C3,$AD,$41,$06,$C9,$01,$F0,$1C,$CE,$41,$06,$A9,$41,$20,$B5,$E1
    .byte $60,$BD,$C8,$04,$09,$80,$9D,$C8,$04,$A9,$60,$9D,$48,$04,$A9,$80
    .byte $9D,$50,$04,$60,$A9,$30,$20,$B5,$E1,$60,$FC,$A3,$FE,$A3,$00,$A4
    .byte $0C,$A4,$20,$04,$00,$00,$00,$00,$19,$19,$19,$19,$20,$58,$EB,$D0
    .byte $0E,$8A,$48,$20,$61,$EA,$68,$AA,$20,$56,$C3,$20,$35,$A1,$60,$BD
    .byte $C8,$04,$09,$80,$9D,$C8,$04,$A9,$60,$9D,$48,$04,$A9,$80,$9D,$50
    .byte $04,$60,$34,$A4,$36,$A4,$38,$A4,$46,$A4,$20,$06,$00,$00,$00,$00
    .byte $18,$FF,$18,$FF,$18,$FF
    JSR CheckAnimLastTick       ; A446
    BNE B019_A454               ; A449
    LDA #$43                    ; A44B
    JSR SetStateMajor           ; A44D
    JSR ClearObject             ; A450
    RTS                         ; A453
B019_A454:
    LDA ObjMoveMask,X           ; A454
    ORA #$80                    ; A457
    STA ObjMoveMask,X           ; A459
    LDA #$60                    ; A45C
    STA ObjDispY,X              ; A45E
    LDA #$80                    ; A461
    STA ObjDispX,X              ; A463
    RTS                         ; A466
    .byte $60,$6A,$A4,$6C,$A4,$6E,$A4,$77,$A4,$10,$01,$00,$00,$00,$00,$11
    LDA #$04                    ; A477
    STA ObjHitLeft,X            ; A479
    STA ObjHitRight,X           ; A47C
    LDA #$04                    ; A47F
    STA ObjHitTop,X             ; A481
    STA ObjHitBottom,X          ; A484
    LDA ObjHitBy,X              ; A487
    AND #$40                    ; A48A
    BEQ B019_A4AA               ; A48C
    LDA ObjHitBy,X              ; A48E
    AND #$3F                    ; A491
    TAY                         ; A493
    LDA ObjHitClass,Y           ; A494
    AND #$0F                    ; A497
    CMP #$01                    ; A499
    BNE B019_A4AA               ; A49B
    LDA #$01                    ; A49D
    STA $0647                   ; A49F
    JSR ClearObject             ; A4A2
    LDA #$14                    ; A4A5
    STA SndRequest              ; A4A7
B019_A4AA:
    RTS                         ; A4AA
    .byte $AD,$A4,$AF,$A4,$B1,$A4,$BA,$A4,$10,$01,$00,$00,$00,$00,$12
    LDA #$08                    ; A4BA
    STA ObjHitLeft,X            ; A4BC
    STA ObjHitRight,X           ; A4BF
    LDA #$08                    ; A4C2
    STA ObjHitTop,X             ; A4C4
    STA ObjHitBottom,X          ; A4C7
    LDA ObjHitBy,X              ; A4CA
    AND #$40                    ; A4CD
    BEQ B019_A4ED               ; A4CF
    LDA ObjHitBy,X              ; A4D1
    AND #$3F                    ; A4D4
    TAY                         ; A4D6
    LDA ObjHitClass,Y           ; A4D7
    AND #$0F                    ; A4DA
    CMP #$01                    ; A4DC
    BNE B019_A4ED               ; A4DE
    LDA $0647                   ; A4E0
    BEQ B019_A4EE               ; A4E3
    JSR ClearObject             ; A4E5
    LDA #$14                    ; A4E8
    STA SndRequest              ; A4EA
B019_A4ED:
    RTS                         ; A4ED
B019_A4EE:
    LDA #$01                    ; A4EE
    STA $0649                   ; A4F0
    RTS                         ; A4F3
    .byte $F6,$A4,$F8,$A4,$FA,$A4,$03,$A5,$10,$01,$00,$00,$00,$00,$FF
    LDA #$02                    ; A503
    STA ObjHitLeft,X            ; A505
    STA ObjHitRight,X           ; A508
    LDA #$08                    ; A50B
    STA ObjHitTop,X             ; A50D
    STA ObjHitBottom,X          ; A510
    LDA ObjHitBy,X              ; A513
    AND #$40                    ; A516
    BEQ B019_A533               ; A518
    LDA ObjHitBy,X              ; A51A
    AND #$3F                    ; A51D
    TAY                         ; A51F
    LDA ObjHitClass,Y           ; A520
    AND #$0F                    ; A523
    CMP #$01                    ; A525
    BNE B019_A533               ; A527
    LDA #$1D                    ; A529
    STA SndRequest              ; A52B
    LDA #$01                    ; A52E
    STA $0646                   ; A530
B019_A533:
    RTS                         ; A533
    .byte $36,$A5,$38,$A5,$3A,$A5,$43,$A5,$80,$01,$00,$00,$00,$00,$1A
    LDA PauseState              ; A543
    BNE B019_A54B               ; A545
    JSR ClearObject             ; A547
    RTS                         ; A54A
B019_A54B:
    LDA #$80                    ; A54B
    STA ObjMoveMask,X           ; A54D
    LDA #$60                    ; A550
    STA ObjDispY,X              ; A552
    LDA #$80                    ; A555
    STA ObjDispX,X              ; A557
    LDA ObjFrame,X              ; A55A
    CMP #$FF                    ; A55D
    BEQ B019_A565               ; A55F
    LDA #$80                    ; A561
    STA PauseState              ; A563
B019_A565:
    RTS                         ; A565
PipelinesMain:
    LDA MajorState              ; A566
    AND #$0F                    ; A568
    JSR JumpTableA              ; A56A
    .word PipelinesState0       ; A56D
    .word PipelinesState1       ; A56F
    .word PipelinesState2       ; A571
    .word PipelinesState3       ; A573
    .word PipelinesState4       ; A575
    .word PipelinesState5       ; A577
    .word PipelinesState6       ; A579
    .word PipelinesState7       ; A57B
    .word PipelinesState8       ; A57D
PipelinesState0:
    LDA #$01                    ; A57F
    STA MirroringValue          ; A581
    LDA #$03                    ; A583
    STA $0641                   ; A585
    LDA #$00                    ; A588
    STA $0648                   ; A58A
    LDA #$41                    ; A58D
    JSR SetStateMajor           ; A58F
    RTS                         ; A592
PipelinesState1:
    LDA #$88                    ; A593
    STA PpuCtrlCopy             ; A595
    LDA #$00                    ; A597
    STA MapRecordByte1          ; A599
    LDA #$00                    ; A59B
    STA CameraY                 ; A59D
    LDA #$00                    ; A59F
    STA CameraY+1               ; A5A1
    LDA #$00                    ; A5A3
    STA CameraX                 ; A5A5
    LDA #$00                    ; A5A7
    STA CameraX+1               ; A5A9
    LDA #$00                    ; A5AB
    STA CamScreenRow            ; A5AD
    LDA #$00                    ; A5AF
    STA CamScreenCol            ; A5B1
    LDA #$00                    ; A5B3
    STA CamMetaRow              ; A5B5
    LDA #$00                    ; A5B7
    STA CamMetaCol              ; A5B9
    JSR PipelinesGetMapNumber   ; A5BB
    STA MapNumber               ; A5BE
    JSR LoadMap                 ; A5C0
    JSR PlaySubGameMusic        ; A5C3
    LDA #$05                    ; A5C6
    STA ObjRecord               ; A5C8
    LDA #$00                    ; A5CA
    STA ObjRecord+4             ; A5CC
    LDA #$00                    ; A5CE
    STA ObjRecord+5             ; A5D0
    LDA #$00                    ; A5D2
    STA ObjRecord+6             ; A5D4
    LDA #$00                    ; A5D6
    STA ObjRecord+7             ; A5D8
    LDA #$00                    ; A5DA
    STA ObjRecord+8             ; A5DC
    JSR PipelinesSpawnObject    ; A5DE
    LDA #$42                    ; A5E1
    JSR SetStateMajor           ; A5E3
    RTS                         ; A5E6
PipelinesState2:
    JSR PipelinesInitStatusSprites; A5E7
    JSR PipelinesResetTimer     ; A5EA
    JSR PipelinesSetTimerTiles  ; A5ED
    RTS                         ; A5F0
PipelinesState3:
    LDA #$44                    ; A5F1
    JSR SetStateMajor           ; A5F3
    LDA #$00                    ; A5F6
    STA ObjRecord               ; A5F8
    LDA #$00                    ; A5FA
    STA ObjRecord+1             ; A5FC
    LDA #$00                    ; A5FE
    STA ObjRecord+2             ; A600
    LDA #$00                    ; A602
    STA ObjRecord+3             ; A604
    JSR PipelinesGetStartPos    ; A606
    LDA #$01                    ; A609
    STA ObjRecord+8             ; A60B
    LDA #$00                    ; A60D
    STA ObjRecord+9             ; A60F
    LDA #$FF                    ; A611
    STA ObjRecord+10            ; A613
    LDA #$00                    ; A615
    STA ObjRecord+11            ; A617
    LDA #$09                    ; A619
    STA ObjRecord+12            ; A61B
    LDA #$02                    ; A61D
    STA ObjRecord+13            ; A61F
    LDA #$04                    ; A621
    STA ObjRecord+14            ; A623
    LDA #$00                    ; A625
    STA ObjRecord+15            ; A627
    LDA #$A0                    ; A629
    STA $04                     ; A62B
    LDA #$00                    ; A62D
    STA $05                     ; A62F
    JSR DoNothing               ; A631
    JSR SpawnObjectSlot0        ; A634
    LDA #$01                    ; A637
    STA ObjRecord               ; A639
    LDA #$00                    ; A63B
    STA ObjRecord+4             ; A63D
    LDA #$00                    ; A63F
    STA ObjRecord+5             ; A641
    LDA #$00                    ; A643
    STA ObjRecord+6             ; A645
    LDA #$00                    ; A647
    STA ObjRecord+7             ; A649
    LDA #$00                    ; A64B
    STA ObjRecord+8             ; A64D
    JSR PipelinesSpawnObject    ; A64F
    LDA #$06                    ; A652
    STA ObjRecord               ; A654
    JSR PipelinesGetType6Pos    ; A656
    LDA #$02                    ; A659
    STA ObjRecord+8             ; A65B
    JSR PipelinesSpawnObject    ; A65D
    LDA #$07                    ; A660
    STA ObjRecord               ; A662
    JSR PipelinesGetType7Pos    ; A664
    LDA #$03                    ; A667
    STA ObjRecord+8             ; A669
    JSR PipelinesSpawnObject    ; A66B
    LDA #$08                    ; A66E
    STA ObjRecord               ; A670
    JSR PipelinesGetType8Pos    ; A672
    LDA #$04                    ; A675
    STA ObjRecord+8             ; A677
    JSR PipelinesSpawnObject    ; A679
    RTS                         ; A67C
PipelinesState4:
    JSR PipelinesUpdateTimer    ; A67D
    JSR PipelinesSetTimerTiles  ; A680
    JSR PipelinesHideLostHearts ; A683
    JSR PipelinesCheckEndEvent  ; A686
    LDA $0604                   ; A689
    BNE B019_A6A1               ; A68C
    LDA #$00                    ; A68E
    STA MapSpeedY               ; A690
    LDA #$00                    ; A692
    STA MapSpeedX               ; A694
    LDA #$80                    ; A696
    STA MapScrollRequest        ; A698
    LDX #$00                    ; A69A
    LDA ObjStepXLo,X            ; A69C
    STA MapSpeedX               ; A69F
B019_A6A1:
    JSR HandlePause             ; A6A1
    RTS                         ; A6A4
PipelinesState5:
    LDA #$00                    ; A6A5
    STA PadPressed1             ; A6A7
    STA PadHeld1                ; A6A9
    JSR PipelinesStopScroll     ; A6AB
    LDA $064A                   ; A6AE
    BNE B019_A6B6               ; A6B1
    JSR PipelinesSpawnType4     ; A6B3
B019_A6B6:
    RTS                         ; A6B6
PipelinesState6:
    LDA #$00                    ; A6B7
    STA PadPressed1             ; A6B9
    STA PadHeld1                ; A6BB
    JSR PipelinesStopScroll     ; A6BD
    LDA $064A                   ; A6C0
    BNE B019_A6C8               ; A6C3
    JSR PipelinesSpawnType3     ; A6C5
B019_A6C8:
    RTS                         ; A6C8
PipelinesState7:
    LDA #$00                    ; A6C9
    STA PadPressed1             ; A6CB
    STA PadHeld1                ; A6CD
    JSR PipelinesStopScroll     ; A6CF
    LDA $064A                   ; A6D2
    BNE B019_A6DA               ; A6D5
    JSR PipelinesSpawnType2     ; A6D7
B019_A6DA:
    RTS                         ; A6DA
PipelinesState8:
    LDA $0641                   ; A6DB
    SEC                         ; A6DE
    SBC #$01                    ; A6DF
    CMP #$00                    ; A6E1
    BEQ B019_A6F1               ; A6E3
    STA $0641                   ; A6E5
    LDA #$41                    ; A6E8
    JSR SetStateMajor           ; A6EA
    JSR StopMusic               ; A6ED
    RTS                         ; A6F0
B019_A6F1:
    LDA #$47                    ; A6F1
    JSR SetStateMajor           ; A6F3
    RTS                         ; A6F6
PipelinesStopScroll:
; scroll $7A/$7B = 0, $83 = $80; reads object 0's last Y step $0578 into A but does not store it
    LDA #$00                    ; A6F7
    STA MapSpeedY               ; A6F9
    LDA #$00                    ; A6FB
    STA MapSpeedX               ; A6FD
    LDA #$80                    ; A6FF
    STA MapScrollRequest        ; A701
    LDX #$00                    ; A703
    LDA ObjStepYLo,X            ; A705
    RTS                         ; A708
PipelinesInitStatusSprites:
; CopyMemory $3C bytes $A725 -> $0605 (the status sprite list with hearts and timer)
    LDA #<B019_A725             ; A709
    STA $04                     ; A70B
    LDA #>B019_A725             ; A70D
    STA $05                     ; A70F
    LDA #$05                    ; A711
    STA $02                     ; A713
    LDA #$06                    ; A715
    STA $03                     ; A717
    LDA #$3C                    ; A719
    STA $06                     ; A71B
    LDA #$00                    ; A71D
    STA $07                     ; A71F
    JSR CopyMemory              ; A721
    RTS                         ; A724
B019_A725:
    .byte $C0,$05,$55,$A7,$59,$A7,$00,$00,$5D,$A7,$08,$10,$08,$10,$08,$10
    .byte $08,$10,$13,$07,$F8,$F0,$07,$01,$F8,$F8,$07,$01,$F8,$00,$07,$01
    .byte $00,$F0,$08,$03,$00,$F8,$09,$03,$00,$00,$08,$03,$00,$08,$08,$03
    .byte $0D,$08,$18,$17,$0D,$16,$07,$20,$0D,$27,$20,$08
PipelinesResetTimer:
; timer digits $0642/$0643/$0644 = 2,6,0 (the 2:60 start), clears $0645-$064A
    LDA #$00                    ; A761
    STA $0645                   ; A763
    STA $0646                   ; A766
    STA $0647                   ; A769
    STA $0649                   ; A76C
    STA $064A                   ; A76F
    LDA #$02                    ; A772
    STA $0642                   ; A774
    LDA #$06                    ; A777
    STA $0643                   ; A779
    LDA #$00                    ; A77C
    STA $0644                   ; A77E
    RTS                         ; A781
PipelinesSetTimerTiles:
; digit tiles of $0642-$0644 into $0627, $062F, $0633 of the status sprites
    LDA $0642                   ; A782
    JSR PipelinesGetDigitTile   ; A785
    STA $0627                   ; A788
    LDA $0643                   ; A78B
    JSR PipelinesGetDigitTile   ; A78E
    STA $062F                   ; A791
    LDA $0644                   ; A794
    JSR PipelinesGetDigitTile   ; A797
    STA $0633                   ; A79A
    RTS                         ; A79D
PipelinesGetDigitTile:
; A = tile of digit A from the table at $A7A3
    TAX                         ; A79E
    LDA B019_A7A3,X             ; A79F
    RTS                         ; A7A2
B019_A7A3:
    .byte $08,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12
PipelinesUpdateTimer:
; 60-frame counter $0645, then $A7C7
    LDA $0645                   ; A7AD
    CMP #$3C                    ; A7B0
    BEQ B019_A7BE               ; A7B2
    LDA $0645                   ; A7B4
    CLC                         ; A7B7
    ADC #$01                    ; A7B8
    STA $0645                   ; A7BA
    RTS                         ; A7BD
B019_A7BE:
    LDA #$00                    ; A7BE
    STA $0645                   ; A7C0
    JSR PipelinesCountDownTime  ; A7C3
    RTS                         ; A7C6
PipelinesCountDownTime:
; counts the timer down; at 0:00 sets end event $0646 = 2
    LDA $0643                   ; A7C7
    ORA $0644                   ; A7CA
    BEQ B019_A7EF               ; A7CD
    LDA $0644                   ; A7CF
    CMP #$00                    ; A7D2
    BEQ B019_A7E0               ; A7D4
    LDA $0644                   ; A7D6
    SEC                         ; A7D9
    SBC #$01                    ; A7DA
    STA $0644                   ; A7DC
    RTS                         ; A7DF
B019_A7E0:
    LDA $0643                   ; A7E0
    SEC                         ; A7E3
    SBC #$01                    ; A7E4
    STA $0643                   ; A7E6
    LDA #$09                    ; A7E9
    STA $0644                   ; A7EB
    RTS                         ; A7EE
B019_A7EF:
    LDA $0642                   ; A7EF
    BEQ B019_A800               ; A7F2
    SEC                         ; A7F4
    SBC #$01                    ; A7F5
    STA $0642                   ; A7F7
    LDA #$06                    ; A7FA
    STA $0643                   ; A7FC
    RTS                         ; A7FF
B019_A800:
    .byte $A9,$02,$8D,$46,$06,$60
PipelinesHideLostHearts:
; by lives $0641 moves heart sprites (Y bytes $0619/$061D/$0621) off screen ($D0)
    LDA $0641                   ; A806
    BEQ B019_A818               ; A809
    CMP #$01                    ; A80B
    BEQ B019_A824               ; A80D
    CMP #$02                    ; A80F
    BEQ B019_A82D               ; A811
    CMP #$03                    ; A813
    BEQ B019_A833               ; A815
    RTS                         ; A817
B019_A818:
    LDA #$D0                    ; A818
    STA $0619                   ; A81A
    STA $061D                   ; A81D
    STA $0621                   ; A820
    RTS                         ; A823
B019_A824:
    LDA #$D0                    ; A824
    STA $061D                   ; A826
    STA $0621                   ; A829
    RTS                         ; A82C
B019_A82D:
    LDA #$D0                    ; A82D
    STA $0621                   ; A82F
    RTS                         ; A832
B019_A833:
    RTS                         ; A833
B019_A834:
    RTS                         ; A834
PipelinesCheckEndEvent:
; end event $0646 1-4 selects state $45-$48 via $A863
    LDA $0646                   ; A835
    BEQ B019_A834               ; A838
    CMP #$01                    ; A83A
    BEQ B019_A84B               ; A83C
    CMP #$02                    ; A83E
    BEQ B019_A851               ; A840
    CMP #$03                    ; A842
    BEQ B019_A857               ; A844
    CMP #$04                    ; A846
    BEQ B019_A85D               ; A848
    RTS                         ; A84A
B019_A84B:
    LDA #$45                    ; A84B
    JSR PipelinesEndPlay        ; A84D
    RTS                         ; A850
B019_A851:
    LDA #$46                    ; A851
    JSR PipelinesEndPlay        ; A853
    RTS                         ; A856
B019_A857:
    LDA #$47                    ; A857
    JSR PipelinesEndPlay        ; A859
    RTS                         ; A85C
B019_A85D:
    LDA #$48                    ; A85D
    JSR PipelinesEndPlay        ; A85F
    RTS                         ; A862
PipelinesEndPlay:
; SetStateMajor A, player object action 0, ClearAllObjects, $064A = 0
    JSR SetStateMajor           ; A863
    LDY #$00                    ; A866
    LDA #$00                    ; A868
    STA ObjAction,Y             ; A86A
    LDA ObjConvert,Y            ; A86D
    AND #$BF                    ; A870
    ORA #$80                    ; A872
    STA ObjConvert,Y            ; A874
    JSR ClearAllObjects         ; A877
    LDA #$00                    ; A87A
    STA $064A                   ; A87C
    RTS                         ; A87F
PipelinesSpawnType4:
; object type 4 at 0,0 via $A9A8, $064A = 1
    LDA #$04                    ; A880
    STA ObjRecord               ; A882
    LDA #$00                    ; A884
    STA ObjRecord+4             ; A886
    LDA #$00                    ; A888
    STA ObjRecord+5             ; A88A
    LDA #$00                    ; A88C
    STA ObjRecord+6             ; A88E
    LDA #$00                    ; A890
    STA ObjRecord+7             ; A892
    LDA #$01                    ; A894
    STA $064A                   ; A896
    JSR PipelinesSpawnObject    ; A899
    RTS                         ; A89C
PipelinesSpawnType2:
; object type 2 at 0,0 via $A9A8, $064A = 1
    LDA #$02                    ; A89D
    STA ObjRecord               ; A89F
    LDA #$00                    ; A8A1
    STA ObjRecord+4             ; A8A3
    LDA #$00                    ; A8A5
    STA ObjRecord+5             ; A8A7
    LDA #$00                    ; A8A9
    STA ObjRecord+6             ; A8AB
    LDA #$00                    ; A8AD
    STA ObjRecord+7             ; A8AF
    LDA #$01                    ; A8B1
    STA $064A                   ; A8B3
    JSR PipelinesSpawnObject    ; A8B6
    RTS                         ; A8B9
PipelinesSpawnType3:
; object type 3 at 0,0 via $A9A8, $064A = 1
    LDA #$03                    ; A8BA
    STA ObjRecord               ; A8BC
    LDA #$00                    ; A8BE
    STA ObjRecord+4             ; A8C0
    LDA #$00                    ; A8C2
    STA ObjRecord+5             ; A8C4
    LDA #$00                    ; A8C6
    STA ObjRecord+6             ; A8C8
    LDA #$00                    ; A8CA
    STA ObjRecord+7             ; A8CC
    LDA #$01                    ; A8CE
    STA $064A                   ; A8D0
    JSR PipelinesSpawnObject    ; A8D3
    RTS                         ; A8D6
PipelinesGetStartPos:
; spawn Y/X $A4-$A7 of the player for level $0648 from $A8F5
    LDA $0648                   ; A8D7
    ASL A                       ; A8DA
    ASL A                       ; A8DB
    TAY                         ; A8DC
    LDA B019_A8F5,Y             ; A8DD
    STA ObjRecord+4             ; A8E0
    INY                         ; A8E2
    LDA B019_A8F5,Y             ; A8E3
    STA ObjRecord+5             ; A8E6
    INY                         ; A8E8
    LDA B019_A8F5,Y             ; A8E9
    STA ObjRecord+6             ; A8EC
    INY                         ; A8EE
    LDA B019_A8F5,Y             ; A8EF
    STA ObjRecord+7             ; A8F2
    RTS                         ; A8F4
B019_A8F5:
    .byte $84,$00,$1C,$00,$54,$00,$14,$00,$64,$00,$14,$00,$64,$00,$14,$00
PipelinesGetType6Pos:
; spawn position of object type 6 for level $0648 from $A923
    LDA $0648                   ; A905
    ASL A                       ; A908
    ASL A                       ; A909
    TAY                         ; A90A
    LDA B019_A923,Y             ; A90B
    STA ObjRecord+4             ; A90E
    INY                         ; A910
    LDA B019_A923,Y             ; A911
    STA ObjRecord+5             ; A914
    INY                         ; A916
    LDA B019_A923,Y             ; A917
    STA ObjRecord+6             ; A91A
    INY                         ; A91C
    LDA B019_A923,Y             ; A91D
    STA ObjRecord+7             ; A920
    RTS                         ; A922
B019_A923:
    .byte $30,$00,$50,$01,$30,$00,$00,$01,$20,$00,$8C,$00,$30,$00,$E0,$00
PipelinesGetType7Pos:
; spawn position of object type 7 for level $0648 from $A951
    LDA $0648                   ; A933
    ASL A                       ; A936
    ASL A                       ; A937
    TAY                         ; A938
    LDA B019_A951,Y             ; A939
    STA ObjRecord+4             ; A93C
    INY                         ; A93E
    LDA B019_A951,Y             ; A93F
    STA ObjRecord+5             ; A942
    INY                         ; A944
    LDA B019_A951,Y             ; A945
    STA ObjRecord+6             ; A948
    INY                         ; A94A
    LDA B019_A951,Y             ; A94B
    STA ObjRecord+7             ; A94E
    RTS                         ; A950
B019_A951:
    .byte $9F,$00,$82,$01,$5F,$00,$CB,$01,$CF,$00,$AD,$01,$7F,$00,$95,$01
PipelinesGetType8Pos:
; spawn position of object type 8 for level $0648 from $A97F
    LDA $0648                   ; A961
    ASL A                       ; A964
    ASL A                       ; A965
    TAY                         ; A966
    LDA B019_A97F,Y             ; A967
    STA ObjRecord+4             ; A96A
    INY                         ; A96C
    LDA B019_A97F,Y             ; A96D
    STA ObjRecord+5             ; A970
    INY                         ; A972
    LDA B019_A97F,Y             ; A973
    STA ObjRecord+6             ; A976
    INY                         ; A978
    LDA B019_A97F,Y             ; A979
    STA ObjRecord+7             ; A97C
    RTS                         ; A97E
B019_A97F:
    .byte $40,$00,$E8,$01,$60,$00,$E8,$01,$40,$00,$E8,$01,$40,$00,$E8,$01
PipelinesGetMapNumber:
; map $0A-$0D for level $0648 (stored in $58 before LoadMap)
    LDA $0648                   ; A98F
    BEQ B019_A99F               ; A992
    CMP #$01                    ; A994
    BEQ B019_A9A2               ; A996
    CMP #$02                    ; A998
    BEQ B019_A9A5               ; A99A
    LDA #$0D                    ; A99C
    RTS                         ; A99E
B019_A99F:
    LDA #$0A                    ; A99F
    RTS                         ; A9A1
B019_A9A2:
    LDA #$0B                    ; A9A2
    RTS                         ; A9A4
B019_A9A5:
    LDA #$0C                    ; A9A5
    RTS                         ; A9A7
PipelinesSpawnObject:
; fills the rest of the spawn record $A0-$AF and SpawnObjectSlots1to5
    LDA #$00                    ; A9A8
    STA ObjRecord+1             ; A9AA
    LDA #$00                    ; A9AC
    STA ObjRecord+2             ; A9AE
    LDA #$00                    ; A9B0
    STA ObjRecord+3             ; A9B2
    LDA #$00                    ; A9B4
    STA ObjRecord+9             ; A9B6
    LDA #$FF                    ; A9B8
    STA ObjRecord+10            ; A9BA
    LDA #$00                    ; A9BC
    STA ObjRecord+11            ; A9BE
    LDA #$09                    ; A9C0
    STA ObjRecord+12            ; A9C2
    LDA #$02                    ; A9C4
    STA ObjRecord+13            ; A9C6
    LDA #$04                    ; A9C8
    STA ObjRecord+14            ; A9CA
    LDA #$00                    ; A9CC
    STA ObjRecord+15            ; A9CE
    LDA #$A0                    ; A9D0
    STA $04                     ; A9D2
    LDA #$00                    ; A9D4
    STA $05                     ; A9D6
    JSR DoNothing               ; A9D8
    JSR SpawnObjectSlots1to5    ; A9DB
    RTS                         ; A9DE
    .incbin "baserom.bin", $0329DF, $1621   ; 44% read by CPU
