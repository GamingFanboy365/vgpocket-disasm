; Chuck Holes -- bank $141, file $282000-$283FFF, CPU $A000-$BFFF
; code 7267 bytes, CPU data 553, graphics 0, untouched 3218
.segment "BANK_141"

; data region $282000-$282000 (unused): bank 141 $A000: bank ID byte, the bank's offset in the module in 4 KB units ($02; bank 143 holds $06 and 147 $0E); nothing reads it; the object type table follows at $A001
    .byte $02
B141_A001:
; data region $282001-$282001 (table): bank 141 $A001: low byte of entry 0 (word $A025, object type 0, the player) of the object type table $A001, read by EVTCVTFun at $E947 (LDA $A001,Y with Y = 2 * the object type) just before the high byte $A002; $A002 is marked read by the recordings and is not a discarded-read address, so Y = 0 (a type-0 object) occurred there; $A001 itself is also the discarded read of the page-crossing branch at $A0EC, so its own flag is not the evidence
    .addr B141_A025             ; A001
    .addr B141_A22D             ; A003
    .addr B141_A354             ; A005
    .addr B141_A46C             ; A007
    .addr B141_A584             ; A009
    .addr B141_A69C             ; A00B
    .addr B141_A805             ; A00D
    .addr B141_A96E             ; A00F
    .addr B141_AAD7             ; A011
    .addr B141_AC40             ; A013
; data region $282015-$282016 (table): bank 141: object type table at $A001, 18 words up to the first descriptor, read by EVTCVTFun with the object type * 2
    .addr B141_B32B             ; A015
    .addr B141_AC92             ; A017
    .addr B141_AD48             ; A019
    .addr B141_AF98             ; A01B
    .addr B141_B0A5             ; A01D
    .addr B141_B1B2             ; A01F
    .addr B141_B2BF             ; A021
    .addr B141_B2E5             ; A023
B141_A025:
    .addr B141_A027             ; A025
B141_A027:
    .addr B141_A029             ; A027
B141_A029:
    .addr B141_A02D             ; A029
    .addr B141_A20B             ; A02B
B141_A02D:
    .addr B141_A03E             ; A02D
    .byte $07,$02,$00,$00,$00,$00
B141_A035:
    .byte $04,$05
B141_A037:
    .byte $06,$07
B141_A039:
    .byte $02,$03
B141_A03B:
    .byte $00
; data region $28203C-$28203C (table): bank 141 $A03C: second byte ($01) of the 2-frame animation list $A03B ($00,$01) that SetPlayerMovingRight stores in ObjAnimListLo/Hi (LDA #$3B / LDA #$A0 at $A1E1/$A1E6, executed), read by EVTActFun $EA59 (LDA ($04),Y with Y = ObjAnimFrame) when the frame index is 1; the player's action record $A02D has 2 frames (+3 = $02 at $A030), and the first byte $A03B is marked read by the recordings, like both bytes of the three sister lists $A035/$A037/$A039; its only flag in the recordings is the discarded read of the page-crossing branch at $A0D8
    .byte $01
B141_A03D:
    RTS                         ; A03D
B141_A03E:
    LDA LevelRunning            ; A03E
    BEQ B141_A03D               ; A041
    JSR CheckPlayerHitClass6    ; A043
    LDA PlayerStepCount         ; A046
    CMP #$0F                    ; A049
    BCS B141_A050               ; A04B
    JMP ContinuePlayerStep      ; A04D
B141_A050:
    LDA #$00                    ; A050
    STA PlayerPushing           ; A052
    LDA PlayerRow               ; A055
    STA ProbeRow                ; A058
    LDA PlayerColumn            ; A05B
    STA ProbeColumn             ; A05E
    JSR CheckPlayerHitObject    ; A061
    LDA PadHeld                 ; A064
    AND #$80                    ; A066
    BEQ B141_A070               ; A068
    LDA #$01                    ; A06A
    JSR SetObjectAction         ; A06C
    RTS                         ; A06F
B141_A070:
    LDA PadHeld                 ; A070
    AND #$08                    ; A072
    BEQ B141_A0D4               ; A074
    JSR ReadCellsAbovePlayer    ; A076
    LDA NearCell                ; A079
    AND #$0F                    ; A07C
    CMP #$03                    ; A07E
    BEQ B141_A091               ; A080
    CMP #$06                    ; A082
    BEQ B141_A091               ; A084
    CMP #$04                    ; A086
    BNE B141_A099               ; A088
    LDA FarCell                 ; A08A
    CMP #$11                    ; A08D
    BEQ B141_A094               ; A08F
B141_A091:
    JMP B141_A0CB               ; A091
B141_A094:
    LDA #$01                    ; A094
    STA PlayerPushing           ; A096
B141_A099:
    LDA NearCell                ; A099
    BEQ B141_A0CB               ; A09C
    CMP #$11                    ; A09E
    BEQ B141_A0CB               ; A0A0
    LDA NearCell                ; A0A2
    AND #$0F                    ; A0A5
    CMP #$05                    ; A0A7
    BEQ B141_A0CB               ; A0A9
    JSR StartPlayerStepUp       ; A0AB
SetPlayerMovingUp:
; player animation pointer $0B40/$0B5A,X = $A037, StopObjectX, Y speed $09BA/$09D4/$09EE = -1; after StartPlayerStepUp and from ContinuePlayerStep
    LDA #<B141_A037             ; A0AE
    STA ObjAnimListLo,X         ; A0B0
    LDA #>B141_A037             ; A0B3
    STA ObjAnimListHi,X         ; A0B5
    JSR StopObjectX             ; A0B8
    LDA #$00                    ; A0BB
    STA ObjSpeedYFrac,X         ; A0BD
    LDA #$FF                    ; A0C0
    STA ObjSpeedYLo,X           ; A0C2
    LDA #$FF                    ; A0C5
    STA ObjSpeedYHi,X           ; A0C7
    RTS                         ; A0CA
B141_A0CB:
    LDA #$00                    ; A0CB
    STA NearCell                ; A0CD
    JSR StopObject              ; A0D0
    RTS                         ; A0D3
B141_A0D4:
    LDA PadHeld                 ; A0D4
    AND #$04                    ; A0D6
    BEQ B141_A13C               ; A0D8
    JSR ReadCellsBelowPlayer    ; A0DA
    LDA NearCell                ; A0DD
    AND #$0F                    ; A0E0
    CMP #$03                    ; A0E2
    BEQ B141_A0F5               ; A0E4
    CMP #$06                    ; A0E6
    BEQ B141_A0F5               ; A0E8
    CMP #$04                    ; A0EA
    BNE B141_A101               ; A0EC
    LDA FarCell                 ; A0EE
    CMP #$11                    ; A0F1
    BEQ B141_A0FC               ; A0F3
B141_A0F5:
    LDA FarCell                 ; A0F5
    CMP #$01                    ; A0F8
    BNE B141_A133               ; A0FA
B141_A0FC:
    LDA #$01                    ; A0FC
    STA PlayerPushing           ; A0FE
B141_A101:
    LDA NearCell                ; A101
    BEQ B141_A133               ; A104
    CMP #$11                    ; A106
    BEQ B141_A133               ; A108
    LDA NearCell                ; A10A
    AND #$0F                    ; A10D
    CMP #$05                    ; A10F
    BEQ B141_A133               ; A111
    JSR StartPlayerStepDown     ; A113
SetPlayerMovingDown:
; animation $A035, StopObjectX, Y speed +1
    LDA #<B141_A035             ; A116
    STA ObjAnimListLo,X         ; A118
    LDA #>B141_A035             ; A11B
    STA ObjAnimListHi,X         ; A11D
    JSR StopObjectX             ; A120
    LDA #$00                    ; A123
    STA ObjSpeedYFrac,X         ; A125
    LDA #$01                    ; A128
    STA ObjSpeedYLo,X           ; A12A
    LDA #$00                    ; A12D
    STA ObjSpeedYHi,X           ; A12F
    RTS                         ; A132
B141_A133:
    LDA #$00                    ; A133
    STA NearCell                ; A135
    JSR StopObject              ; A138
    RTS                         ; A13B
B141_A13C:
    LDA PadHeld                 ; A13C
    AND #$02                    ; A13E
    BEQ B141_A19F               ; A140
    JSR ReadCellsLeftOfPlayer   ; A142
    LDA NearCell                ; A145
    AND #$0F                    ; A148
    CMP #$03                    ; A14A
    BEQ B141_A15D               ; A14C
    CMP #$06                    ; A14E
    BEQ B141_A15D               ; A150
    CMP #$04                    ; A152
    BNE B141_A169               ; A154
    LDA FarCell                 ; A156
    CMP #$11                    ; A159
    BEQ B141_A164               ; A15B
B141_A15D:
    LDA FarCell                 ; A15D
    CMP #$01                    ; A160
    BNE B141_A196               ; A162
B141_A164:
    LDA #$01                    ; A164
    STA PlayerPushing           ; A166
B141_A169:
    LDA NearCell                ; A169
    BEQ B141_A196               ; A16C
    CMP #$11                    ; A16E
    BEQ B141_A196               ; A170
    LDA NearCell                ; A172
    AND #$0F                    ; A175
    CMP #$05                    ; A177
    BEQ B141_A196               ; A179
    JSR StartPlayerStepLeft     ; A17B
SetPlayerMovingLeft:
; animation $A039, StopObjectY, X speed $0A08/$0A22/$0A3C = -1
    LDA #<B141_A039             ; A17E
    STA ObjAnimListLo,X         ; A180
    LDA #>B141_A039             ; A183
    STA ObjAnimListHi,X         ; A185
    JSR StopObjectY             ; A188
    LDA #$FF                    ; A18B
    STA ObjSpeedXLo,X           ; A18D
    LDA #$FF                    ; A190
    STA ObjSpeedXHi,X           ; A192
    RTS                         ; A195
B141_A196:
    LDA #$00                    ; A196
    STA NearCell                ; A198
    JSR StopObject              ; A19B
    RTS                         ; A19E
B141_A19F:
    LDA PadHeld                 ; A19F
    AND #$01                    ; A1A1
    BEQ B141_A202               ; A1A3
    JSR ReadCellsRightOfPlayer  ; A1A5
    LDA NearCell                ; A1A8
    AND #$0F                    ; A1AB
    CMP #$03                    ; A1AD
    BEQ B141_A1C0               ; A1AF
    CMP #$06                    ; A1B1
    BEQ B141_A1C0               ; A1B3
    CMP #$04                    ; A1B5
    BNE B141_A1CC               ; A1B7
    LDA FarCell                 ; A1B9
    CMP #$11                    ; A1BC
    BEQ B141_A1C7               ; A1BE
B141_A1C0:
    LDA FarCell                 ; A1C0
    CMP #$01                    ; A1C3
    BNE B141_A1F9               ; A1C5
B141_A1C7:
    LDA #$01                    ; A1C7
    STA PlayerPushing           ; A1C9
B141_A1CC:
    LDA NearCell                ; A1CC
    BEQ B141_A1F9               ; A1CF
    CMP #$11                    ; A1D1
    BEQ B141_A1F9               ; A1D3
    LDA NearCell                ; A1D5
    AND #$0F                    ; A1D8
    CMP #$05                    ; A1DA
    BEQ B141_A1F9               ; A1DC
    JSR StartPlayerStepRight    ; A1DE
SetPlayerMovingRight:
; animation $A03B, StopObjectY, X speed +1
    LDA #<B141_A03B             ; A1E1
    STA ObjAnimListLo,X         ; A1E3
    LDA #>B141_A03B             ; A1E6
    STA ObjAnimListHi,X         ; A1E8
    JSR StopObjectY             ; A1EB
    LDA #$01                    ; A1EE
    STA ObjSpeedXLo,X           ; A1F0
    LDA #$00                    ; A1F3
    STA ObjSpeedXHi,X           ; A1F5
    RTS                         ; A1F8
B141_A1F9:
    LDA #$00                    ; A1F9
    STA NearCell                ; A1FB
    JSR StopObject              ; A1FE
    RTS                         ; A201
B141_A202:
    LDA #$00                    ; A202
    STA NearCell                ; A204
    JSR StopObject              ; A207
    RTS                         ; A20A
B141_A20B:
; data region $28220B-$28220B (table): bank 141 $A20B: low byte of the handler word $A217 at +0 of action record $A20B (object type 0, group 0, set 0, action 1: entry 1 of action list $A029), read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A20C at $E9AA; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A217 runs), so this byte is really read; it is also the discarded read after the RTS at $A20A, which is why its own flag proves nothing
    .addr B141_A217             ; A20B
    .byte $10,$04,$00,$00,$00,$00,$0A,$FF,$0D,$FF
B141_A217:
    LDA #$01                    ; A217
    STA PauseBlocked            ; A219
    LDA #$16                    ; A21C
    STA SndRequest              ; A21E
    JSR CheckAnimLastTick       ; A221
    BEQ B141_A227               ; A224
    RTS                         ; A226
B141_A227:
    LDA #$01                    ; A227
    STA LifeLost                ; A229
    RTS                         ; A22C
B141_A22D:
; data region $28222D-$28222D (table): bank 141 $A22D: low byte of entry 0 (word $A22F, the set list) of the group list $A22D of object type 1 (type table $A001 entry 1), read by EVTCVTFun $E972 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A22E at $E977, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A22C, so its own flag proves nothing
    .addr B141_A22F             ; A22D
B141_A22F:
    .addr B141_A231             ; A22F
B141_A231:
    .addr B141_A237             ; A231
    .addr B141_A2EE             ; A233
; data region $282235-$282236 (table): bank 141: object action list at $A231, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_A346             ; A235
B141_A237:
    .addr B141_A240             ; A237
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_A240:
    LDA NearCell                ; A240
    CMP #$03                    ; A243
    BNE B141_A256               ; A245
    LDA TargetColumn            ; A247
    STA Type1Column             ; A24A
    LDA TargetRow               ; A24D
    STA Type1Row                ; A250
    JSR PlaceObjectAtCell       ; A253
B141_A256:
    LDA PlayerStepCount         ; A256
    CMP #$0F                    ; A259
    BCC B141_A2C4               ; A25B
    LDA CellTypeFound3          ; A25D
    CMP #$03                    ; A260
    BNE B141_A26A               ; A262
    LDA #$02                    ; A264
    JSR SetObjectAction         ; A266
    RTS                         ; A269
B141_A26A:
    LDA Type1Row                ; A26A
    STA CellRow                 ; A26D
    LDA Type1Column             ; A270
    STA CellColumn              ; A273
    JSR CheckFallingObjectHit   ; A276
    JSR CountOpenCellsBelowType1; A279
    LDA Type1FallCells          ; A27C
    CMP #$00                    ; A27F
    BEQ B141_A2C5               ; A281
    LDA ObjYLo,X                ; A283
    CLC                         ; A286
    ADC Type1FallPixels         ; A287
    STA Type1FallPixels         ; A28A
    LDA Type1Row                ; A28D
    STA CellRow                 ; A290
    LDA Type1Column             ; A293
    STA CellColumn              ; A296
    JSR DrawCellType1           ; A299
    LDA Type1Row                ; A29C
    CLC                         ; A29F
    ADC Type1FallCells          ; A2A0
    STA Type1Row                ; A2A3
    LDA Type1Row                ; A2A6
    STA CellRow                 ; A2A9
    LDA Type1Column             ; A2AC
    STA CellColumn              ; A2AF
    LDA #$03                    ; A2B2
    STA CellWrite               ; A2B4
    JSR WriteGridCell           ; A2B7
    LDA #$02                    ; A2BA
    STA ObjHitClass,X           ; A2BC
    LDA #$01                    ; A2BF
    JSR SetObjectAction         ; A2C1
B141_A2C4:
    RTS                         ; A2C4
B141_A2C5:
    LDA Type1Column             ; A2C5
    STA CellColumn              ; A2C8
    LDA Type1Row                ; A2CB
    STA CellRow                 ; A2CE
    JSR CheckCellBelowIsTypeDtoF; A2D1
    LDA TypeDtoFBelow           ; A2D4
    BEQ B141_A2C4               ; A2D7
    LDA Type1Column             ; A2D9
    STA CellColumn              ; A2DC
    LDA Type1Row                ; A2DF
    STA CellRow                 ; A2E2
    JSR DrawCellType1           ; A2E5
    LDA #$02                    ; A2E8
    JSR SetObjectAction         ; A2EA
    RTS                         ; A2ED
B141_A2EE:
    .addr B141_A2F7             ; A2EE
    .byte $10,$01,$00,$00,$00,$00,$11
B141_A2F7:
    LDA Type1Row                ; A2F7
    STA CellRow                 ; A2FA
    LDA Type1Column             ; A2FD
    STA CellColumn              ; A300
    JSR CheckFallingObjectHit   ; A303
    LDA ObjYLo,X                ; A306
    CMP Type1FallPixels         ; A309
    BCS B141_A31E               ; A30C
    LDA #$40                    ; A30E
    STA ObjAccelYFrac,X         ; A310
    LDA #$00                    ; A313
    STA ObjAccelYLo,X           ; A315
    LDA #$00                    ; A318
    STA ObjAccelYHi,X           ; A31A
    RTS                         ; A31D
B141_A31E:
    JSR StopObjectY             ; A31E
    LDA Type1FallPixels         ; A321
    STA ObjYLo,X                ; A324
    LDA Type1Row                ; A327
    STA CellRow                 ; A32A
    LDA Type1Column             ; A32D
    STA CellColumn              ; A330
    LDA #$03                    ; A333
    STA CellWrite               ; A335
    JSR DrawCellBlockA84        ; A338
    LDA #$11                    ; A33B
    STA SndRequest              ; A33D
    LDA #$00                    ; A340
    JSR SetObjectAction         ; A342
    RTS                         ; A345
B141_A346:
; data region $282346-$282346 (table): bank 141 $A346: first byte (low byte of the handler word $A350) of the action-2 record $A346 of object type 1, entry 2 of its action list $A231, read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A347 at $E9AA; action 2 is set on a type-1 object by LDA #$02 / JSR SetObjectAction ($BF38) at $A264 and $A2E8 in its own handlers, and by CheckFallingObjectHit ($BB2E, called at $A276 and $A303; LDA #$02 at $BB50/$BB5E/$BB78); the rest of the record is noted at $A347; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $A345
    .addr B141_A350             ; A346
    .byte $01,$01
; data region $28234A-$28234D (table): bank 141: speed bytes +4-+7 (all zero) of action record $A346 (entry 2 of the action table at $A231), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $28234E-$28234E (table): bank 141: object action record at $A346: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $28234F-$28234F (unused): bank 141 $A34F: a second $FF after the one-entry frame list ($FF at $A34E) of action record $A346, before its handler at $A350; the frame count is 1, so EVTActFun never reads it (every record here whose only frame is $FF has this extra $FF)
    .byte $FF
B141_A350:
; data region $282350-$282353 (code): bank 141: object handler code from $A350, the handler word of the action record at $A346, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; A350
    RTS                         ; A353
B141_A354:
    .addr B141_A356             ; A354
B141_A356:
    .addr B141_A358             ; A356
B141_A358:
    .addr B141_A35E             ; A358
    .addr B141_A406             ; A35A
; data region $28235C-$28235D (table): bank 141: object action list at $A358, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_A45E             ; A35C
B141_A35E:
    .addr B141_A367             ; A35E
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_A367:
    LDA NearCell                ; A367
    CMP #$13                    ; A36A
    BNE B141_A37D               ; A36C
    LDA TargetColumn            ; A36E
    STA Type2Column             ; A371
    LDA TargetRow               ; A374
    STA Type2Row                ; A377
    JSR PlaceObjectAtCell       ; A37A
B141_A37D:
    LDA PlayerStepCount         ; A37D
    CMP #$0F                    ; A380
    BCC B141_A3DC               ; A382
    LDA CellTypeFound3          ; A384
    CMP #$13                    ; A387
    BNE B141_A391               ; A389
    LDA #$02                    ; A38B
    JSR SetObjectAction         ; A38D
    RTS                         ; A390
B141_A391:
    JSR CountOpenCellsBelowType2; A391
    LDA Type2FallCells          ; A394
    CMP #$00                    ; A397
    BEQ B141_A3DD               ; A399
    LDA ObjYLo,X                ; A39B
    CLC                         ; A39E
    ADC Type2FallPixels         ; A39F
    STA Type2FallPixels         ; A3A2
    LDA Type2Row                ; A3A5
    STA CellRow                 ; A3A8
    LDA Type2Column             ; A3AB
    STA CellColumn              ; A3AE
    JSR DrawCellType1           ; A3B1
    LDA Type2Row                ; A3B4
    CLC                         ; A3B7
    ADC Type2FallCells          ; A3B8
    STA Type2Row                ; A3BB
    LDA Type2Row                ; A3BE
    STA CellRow                 ; A3C1
    LDA Type2Column             ; A3C4
    STA CellColumn              ; A3C7
    LDA #$13                    ; A3CA
    STA CellWrite               ; A3CC
    JSR WriteGridCell           ; A3CF
    LDA #$02                    ; A3D2
    STA ObjHitClass,X           ; A3D4
    LDA #$01                    ; A3D7
    JSR SetObjectAction         ; A3D9
B141_A3DC:
    RTS                         ; A3DC
B141_A3DD:
    LDA Type2Column             ; A3DD
    STA CellColumn              ; A3E0
    LDA Type2Row                ; A3E3
    STA CellRow                 ; A3E6
    JSR CheckCellBelowIsTypeDtoF; A3E9
    LDA TypeDtoFBelow           ; A3EC
    BEQ B141_A3DC               ; A3EF
    LDA Type2Column             ; A3F1
    STA CellColumn              ; A3F4
    LDA Type2Row                ; A3F7
    STA CellRow                 ; A3FA
    JSR DrawCellType1           ; A3FD
    LDA #$02                    ; A400
    JSR SetObjectAction         ; A402
    RTS                         ; A405
B141_A406:
    .addr B141_A40F             ; A406
    .byte $10,$01,$00,$00,$00,$00,$11
B141_A40F:
    LDA Type2Row                ; A40F
    STA CellRow                 ; A412
    LDA Type2Column             ; A415
    STA CellColumn              ; A418
    JSR CheckFallingObjectHit   ; A41B
    LDA ObjYLo,X                ; A41E
    CMP Type2FallPixels         ; A421
    BCS B141_A436               ; A424
    LDA #$40                    ; A426
    STA ObjAccelYFrac,X         ; A428
    LDA #$00                    ; A42B
    STA ObjAccelYLo,X           ; A42D
    LDA #$00                    ; A430
    STA ObjAccelYHi,X           ; A432
    RTS                         ; A435
B141_A436:
    JSR StopObjectY             ; A436
    LDA Type2FallPixels         ; A439
    STA ObjYLo,X                ; A43C
    LDA Type2Row                ; A43F
    STA CellRow                 ; A442
    LDA Type2Column             ; A445
    STA CellColumn              ; A448
    LDA #$13                    ; A44B
    STA CellWrite               ; A44D
    JSR DrawCellBlockA84        ; A450
    LDA #$11                    ; A453
    STA SndRequest              ; A455
    LDA #$00                    ; A458
    JSR SetObjectAction         ; A45A
    RTS                         ; A45D
B141_A45E:
; data region $28245E-$28245E (table): bank 141 $A45E: first byte (low byte of the handler word $A468) of the action-2 record $A45E of object type 2, entry 2 of its action list $A358, read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A45F at $E9AA; action 2 is set on a type-2 object by LDA #$02 / JSR SetObjectAction ($BF38) at $A38B and $A400 in its own handlers, and by CheckFallingObjectHit ($BB2E, called at $A41B); the rest of the record is noted at $A45F; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $A45D
    .addr B141_A468             ; A45E
    .byte $01,$01
; data region $282462-$282465 (table): bank 141: speed bytes +4-+7 (all zero) of action record $A45E (entry 2 of the action table at $A358), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282466-$282466 (table): bank 141: object action record at $A45E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282467-$282467 (unused): bank 141 $A467: a second $FF after the one-entry frame list of action record $A45E, before its handler at $A468; frame count 1, never read (see $A34F)
    .byte $FF
B141_A468:
; data region $282468-$28246B (code): bank 141: object handler code from $A468, the handler word of the action record at $A45E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; A468
    RTS                         ; A46B
B141_A46C:
    .addr B141_A46E             ; A46C
B141_A46E:
    .addr B141_A470             ; A46E
B141_A470:
    .addr B141_A476             ; A470
; data region $282472-$282475 (table): bank 141: object action list at $A470, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_A51E             ; A472
    .addr B141_A576             ; A474
B141_A476:
    .addr B141_A47F             ; A476
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_A47F:
    LDA NearCell                ; A47F
    CMP #$23                    ; A482
    BNE B141_A495               ; A484
    LDA TargetColumn            ; A486
    STA Type3Column             ; A489
    LDA TargetRow               ; A48C
    STA Type3Row                ; A48F
    JSR PlaceObjectAtCell       ; A492
B141_A495:
    LDA PlayerStepCount         ; A495
    CMP #$0F                    ; A498
    BCC B141_A4F4               ; A49A
    LDA CellTypeFound3          ; A49C
    CMP #$23                    ; A49F
    BNE B141_A4A9               ; A4A1
    LDA #$02                    ; A4A3
    JSR SetObjectAction         ; A4A5
    RTS                         ; A4A8
B141_A4A9:
    JSR CountOpenCellsBelowType3; A4A9
    LDA Type3FallCells          ; A4AC
    CMP #$00                    ; A4AF
    BEQ B141_A4F5               ; A4B1
    LDA ObjYLo,X                ; A4B3
    CLC                         ; A4B6
    ADC Type3FallPixels         ; A4B7
    STA Type3FallPixels         ; A4BA
    LDA Type3Row                ; A4BD
    STA CellRow                 ; A4C0
    LDA Type3Column             ; A4C3
    STA CellColumn              ; A4C6
    JSR DrawCellType1           ; A4C9
    LDA Type3Row                ; A4CC
    CLC                         ; A4CF
    ADC Type3FallCells          ; A4D0
    STA Type3Row                ; A4D3
    LDA Type3Row                ; A4D6
    STA CellRow                 ; A4D9
    LDA Type3Column             ; A4DC
    STA CellColumn              ; A4DF
    LDA #$23                    ; A4E2
    STA CellWrite               ; A4E4
    JSR WriteGridCell           ; A4E7
    LDA #$02                    ; A4EA
    STA ObjHitClass,X           ; A4EC
    LDA #$01                    ; A4EF
    JSR SetObjectAction         ; A4F1
B141_A4F4:
    RTS                         ; A4F4
B141_A4F5:
    LDA Type3Column             ; A4F5
    STA CellColumn              ; A4F8
    LDA Type3Row                ; A4FB
    STA CellRow                 ; A4FE
    JSR CheckCellBelowIsTypeDtoF; A501
    LDA TypeDtoFBelow           ; A504
    BEQ B141_A4F4               ; A507
    LDA Type3Column             ; A509
; data region $28250C-$28250D (code): bank 141 $A50C-$A50D: opcode and low operand byte of STA $0574 at $A50C, the instruction after the decoded LDA $0597 at $A509, which falls into it (the rest is noted at $A50E); not executed in the recordings: $A50C is flagged only by the discarded read of the page-crossing branch at $A5B2; $A50D is flagged only by the discarded read of the page-crossing branch at $A5C9
    STA CellColumn              ; A50C
    LDA Type3Row                ; A50F
    STA CellRow                 ; A512
    JSR DrawCellType1           ; A515
    LDA #$02                    ; A518
    JSR SetObjectAction         ; A51A
    RTS                         ; A51D
B141_A51E:
; data region $28251E-$282521 (table): bank 141: object action record at $A51E (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A527             ; A51E
    .byte $10,$01
; data region $282522-$282525 (table): bank 141: speed bytes +4-+7 (all zero) of action record $A51E (entry 1 of the action table at $A470), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282526-$282526 (table): bank 141: object action record at $A51E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $11
B141_A527:
; data region $282527-$282575 (code): bank 141: object handler code from $A527, the handler word of the action record at $A51E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA Type3Row                ; A527
    STA CellRow                 ; A52A
    LDA Type3Column             ; A52D
    STA CellColumn              ; A530
    JSR CheckFallingObjectHit   ; A533
    LDA ObjYLo,X                ; A536
    CMP Type3FallPixels         ; A539
    BCS B141_A54E               ; A53C
    LDA #$40                    ; A53E
    STA ObjAccelYFrac,X         ; A540
    LDA #$00                    ; A543
    STA ObjAccelYLo,X           ; A545
    LDA #$00                    ; A548
    STA ObjAccelYHi,X           ; A54A
    RTS                         ; A54D
B141_A54E:
    JSR StopObjectY             ; A54E
    LDA Type3FallPixels         ; A551
    STA ObjYLo,X                ; A554
    LDA Type3Row                ; A557
    STA CellRow                 ; A55A
    LDA Type3Column             ; A55D
    STA CellColumn              ; A560
    LDA #$23                    ; A563
    STA CellWrite               ; A565
    JSR DrawCellBlockA84        ; A568
    LDA #$11                    ; A56B
    STA SndRequest              ; A56D
    LDA #$00                    ; A570
    JSR SetObjectAction         ; A572
    RTS                         ; A575
B141_A576:
; data region $282576-$282579 (table): bank 141: object action record at $A576 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A580             ; A576
    .byte $01,$01
; data region $28257A-$28257D (table): bank 141: speed bytes +4-+7 (all zero) of action record $A576 (entry 2 of the action table at $A470), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $28257E-$28257E (table): bank 141: object action record at $A576: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $28257F-$28257F (unused): bank 141 $A57F: a second $FF after the one-entry frame list of action record $A576, before its handler at $A580; frame count 1, never read (see $A34F)
    .byte $FF
B141_A580:
; data region $282580-$282583 (code): bank 141: object handler code from $A580, the handler word of the action record at $A576, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; A580
    RTS                         ; A583
B141_A584:
    .addr B141_A586             ; A584
B141_A586:
    .addr B141_A588             ; A586
B141_A588:
    .addr B141_A58E             ; A588
; data region $28258A-$28258D (table): bank 141: object action list at $A588, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_A636             ; A58A
    .addr B141_A68E             ; A58C
B141_A58E:
    .addr B141_A597             ; A58E
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_A597:
    LDA NearCell                ; A597
    CMP #$33                    ; A59A
    BNE B141_A5AD               ; A59C
    LDA TargetColumn            ; A59E
    STA Type4Column             ; A5A1
    LDA TargetRow               ; A5A4
    STA Type4Row                ; A5A7
    JSR PlaceObjectAtCell       ; A5AA
B141_A5AD:
    LDA PlayerStepCount         ; A5AD
    CMP #$0F                    ; A5B0
    BCC B141_A60C               ; A5B2
    LDA CellTypeFound3          ; A5B4
    CMP #$33                    ; A5B7
    BNE B141_A5C1               ; A5B9
    LDA #$02                    ; A5BB
    JSR SetObjectAction         ; A5BD
    RTS                         ; A5C0
B141_A5C1:
    JSR CountOpenCellsBelowType4; A5C1
    LDA Type4FallCells          ; A5C4
    CMP #$00                    ; A5C7
    BEQ B141_A60D               ; A5C9
    LDA ObjYLo,X                ; A5CB
    CLC                         ; A5CE
    ADC Type4FallPixels         ; A5CF
    STA Type4FallPixels         ; A5D2
    LDA Type4Row                ; A5D5
    STA CellRow                 ; A5D8
    LDA Type4Column             ; A5DB
    STA CellColumn              ; A5DE
    JSR DrawCellType1           ; A5E1
    LDA Type4Row                ; A5E4
    CLC                         ; A5E7
    ADC Type4FallCells          ; A5E8
    STA Type4Row                ; A5EB
    LDA Type4Row                ; A5EE
    STA CellRow                 ; A5F1
; data region $2825F4-$2825F4 (code): bank 141 $A5F4: opcode byte of LDA $0599 at $A5F4, the instruction after the decoded STA $0573 at $A5F1, which falls into it (the rest is noted at $A5F5); not executed in the recordings: $A5F4 is flagged only by the discarded read of the page-crossing branch at $A507
    LDA Type4Column             ; A5F4
    STA CellColumn              ; A5F7
    LDA #$33                    ; A5FA
    STA CellWrite               ; A5FC
    JSR WriteGridCell           ; A5FF
    LDA #$02                    ; A602
    STA ObjHitClass,X           ; A604
    LDA #$01                    ; A607
    JSR SetObjectAction         ; A609
B141_A60C:
    RTS                         ; A60C
B141_A60D:
    LDA Type4Column             ; A60D
    STA CellColumn              ; A610
    LDA Type4Row                ; A613
    STA CellRow                 ; A616
    JSR CheckCellBelowIsTypeDtoF; A619
    LDA TypeDtoFBelow           ; A61C
    BEQ B141_A60C               ; A61F
    LDA Type4Column             ; A621
    STA CellColumn              ; A624
    LDA Type4Row                ; A627
    STA CellRow                 ; A62A
    JSR DrawCellType1           ; A62D
    LDA #$02                    ; A630
; data region $282632-$282635 (code): code that decoded code at $A630 (bank 141) branches, falls or calls into; not decoded by disasm.py
    JSR SetObjectAction         ; A632
    RTS                         ; A635
B141_A636:
; data region $282636-$282639 (table): bank 141: object action record at $A636 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A63F             ; A636
    .byte $10,$01
; data region $28263A-$28263D (table): bank 141: speed bytes +4-+7 (all zero) of action record $A636 (entry 1 of the action table at $A588), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $28263E-$28263E (table): bank 141: object action record at $A636: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $11
B141_A63F:
; data region $28263F-$28268D (code): bank 141: object handler code from $A63F, the handler word of the action record at $A636, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA Type4Row                ; A63F
    STA CellRow                 ; A642
    LDA Type4Column             ; A645
    STA CellColumn              ; A648
    JSR CheckFallingObjectHit   ; A64B
    LDA ObjYLo,X                ; A64E
    CMP Type4FallPixels         ; A651
    BCS B141_A666               ; A654
    LDA #$40                    ; A656
    STA ObjAccelYFrac,X         ; A658
    LDA #$00                    ; A65B
    STA ObjAccelYLo,X           ; A65D
    LDA #$00                    ; A660
    STA ObjAccelYHi,X           ; A662
    RTS                         ; A665
B141_A666:
    JSR StopObjectY             ; A666
    LDA Type4FallPixels         ; A669
    STA ObjYLo,X                ; A66C
    LDA Type4Row                ; A66F
    STA CellRow                 ; A672
    LDA Type4Column             ; A675
    STA CellColumn              ; A678
    LDA #$33                    ; A67B
    STA CellWrite               ; A67D
    JSR DrawCellBlockA84        ; A680
    LDA #$11                    ; A683
    STA SndRequest              ; A685
    LDA #$00                    ; A688
    JSR SetObjectAction         ; A68A
    RTS                         ; A68D
B141_A68E:
; data region $28268E-$282691 (table): bank 141: object action record at $A68E (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A698             ; A68E
    .byte $01,$01
; data region $282692-$282695 (table): bank 141: speed bytes +4-+7 (all zero) of action record $A68E (entry 2 of the action table at $A588), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282696-$282696 (table): bank 141: object action record at $A68E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282697-$282697 (unused): bank 141 $A697: a second $FF after the one-entry frame list of action record $A68E, before its handler at $A698; frame count 1, never read (see $A34F)
    .byte $FF
B141_A698:
; data region $282698-$28269B (code): bank 141: object handler code from $A698, the handler word of the action record at $A68E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; A698
    RTS                         ; A69B
B141_A69C:
    .addr B141_A69E             ; A69C
B141_A69E:
    .addr B141_A6A0             ; A69E
B141_A6A0:
    .addr B141_A6A6             ; A6A0
; data region $2826A2-$2826A5 (table): bank 141: object action list at $A6A0, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_A75D             ; A6A2
    .addr B141_A7F7             ; A6A4
B141_A6A6:
    .addr B141_A6AF             ; A6A6
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_A6AF:
    LDA NearCell                ; A6AF
    CMP #$04                    ; A6B2
    BNE B141_A6C5               ; A6B4
    LDA TargetColumn            ; A6B6
    STA Type5Column             ; A6B9
    LDA TargetRow               ; A6BC
    STA Type5Row                ; A6BF
    JSR PlaceObjectAtCell       ; A6C2
B141_A6C5:
    LDA PlayerStepCount         ; A6C5
    CMP #$0F                    ; A6C8
    BCC B141_A733               ; A6CA
    LDA CellTypeFound4          ; A6CC
    CMP #$04                    ; A6CF
    BNE B141_A6D9               ; A6D1
    LDA #$02                    ; A6D3
    JSR SetObjectAction         ; A6D5
    RTS                         ; A6D8
B141_A6D9:
    LDA Type5Row                ; A6D9
    STA CellRow                 ; A6DC
    LDA Type5Column             ; A6DF
    STA CellColumn              ; A6E2
    JSR CheckFallingObjectHit   ; A6E5
    JSR CountOpenCellsBelowType5; A6E8
    LDA Type5FallCells          ; A6EB
    CMP #$00                    ; A6EE
    BEQ B141_A734               ; A6F0
    LDA ObjYLo,X                ; A6F2
    CLC                         ; A6F5
    ADC Type5FallPixels         ; A6F6
    STA Type5FallPixels         ; A6F9
    LDA Type5Row                ; A6FC
    STA CellRow                 ; A6FF
    LDA Type5Column             ; A702
    STA CellColumn              ; A705
    JSR DrawCellType1           ; A708
    LDA Type5Row                ; A70B
    CLC                         ; A70E
    ADC Type5FallCells          ; A70F
    STA Type5Row                ; A712
    LDA Type5Row                ; A715
    STA CellRow                 ; A718
    LDA Type5Column             ; A71B
    STA CellColumn              ; A71E
    LDA #$04                    ; A721
    STA CellWrite               ; A723
    JSR WriteGridCell           ; A726
    LDA #$03                    ; A729
    STA ObjHitClass,X           ; A72B
    LDA #$01                    ; A72E
    JSR SetObjectAction         ; A730
B141_A733:
    RTS                         ; A733
B141_A734:
    LDA Type5Column             ; A734
    STA CellColumn              ; A737
    LDA Type5Row                ; A73A
    STA CellRow                 ; A73D
    JSR CheckCellBelowIsTypeDtoF; A740
    LDA TypeDtoFBelow           ; A743
    BEQ B141_A733               ; A746
    LDA Type5Column             ; A748
    STA CellColumn              ; A74B
    LDA Type5Row                ; A74E
    STA CellRow                 ; A751
    JSR DrawCellType1           ; A754
    LDA #$02                    ; A757
    JSR SetObjectAction         ; A759
    RTS                         ; A75C
B141_A75D:
; data region $28275D-$282760 (table): bank 141: object action record at $A75D (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A766             ; A75D
    .byte $10,$01
; data region $282761-$282764 (table): bank 141: speed bytes +4-+7 (all zero) of action record $A75D (entry 1 of the action table at $A6A0), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282765-$282765 (table): bank 141: object action record at $A75D: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24
B141_A766:
; data region $282766-$2827F6 (code): bank 141: object handler code from $A766, the handler word of the action record at $A75D, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA Type5Row                ; A766
    STA CellRow                 ; A769
    LDA Type5Column             ; A76C
    STA CellColumn              ; A76F
    JSR CheckFallingObjectHit   ; A772
    LDA ObjYLo,X                ; A775
    CMP Type5FallPixels         ; A778
    BCS B141_A78D               ; A77B
    LDA #$40                    ; A77D
    STA ObjAccelYFrac,X         ; A77F
    LDA #$00                    ; A782
    STA ObjAccelYLo,X           ; A784
    LDA #$00                    ; A787
    STA ObjAccelYHi,X           ; A789
    RTS                         ; A78C
B141_A78D:
    JSR StopObjectY             ; A78D
    LDA Type5Row                ; A790
    STA CellRow                 ; A793
    LDA Type5Column             ; A796
    STA CellColumn              ; A799
    LDA LevelIndex              ; A79C
    ASL A                       ; A79F
    TAY                         ; A7A0
    LDA B141_BF22,Y             ; A7A1
    CMP CellColumn              ; A7A4
    BNE B141_A7D2               ; A7A7
    LDA B141_BF23,Y             ; A7A9
    CMP CellRow                 ; A7AC
    BNE B141_A7D2               ; A7AF
    LDA LevelNoExitCheck        ; A7B1
    BEQ B141_A7D1               ; A7B4
    DEC LevelNoExitCheck        ; A7B6
    LDA #$11                    ; A7B9
    STA CellWrite               ; A7BB
    JSR WriteGridCell           ; A7BE
    JSR AddScore100             ; A7C1
    JSR DrawScoreCopy           ; A7C4
    LDA #$12                    ; A7C7
    STA SndRequest              ; A7C9
    LDA #$02                    ; A7CC
    JSR SetObjectAction         ; A7CE
B141_A7D1:
    RTS                         ; A7D1
B141_A7D2:
    LDA Type5FallPixels         ; A7D2
    STA ObjYLo,X                ; A7D5
    LDA Type5Row                ; A7D8
    STA CellRow                 ; A7DB
    LDA Type5Column             ; A7DE
    STA CellColumn              ; A7E1
    LDA #$04                    ; A7E4
    STA CellWrite               ; A7E6
    JSR DrawCellBlockA88        ; A7E9
    LDA #$11                    ; A7EC
    STA SndRequest              ; A7EE
    LDA #$00                    ; A7F1
    JSR SetObjectAction         ; A7F3
    RTS                         ; A7F6
B141_A7F7:
; data region $2827F7-$2827FA (table): bank 141: object action record at $A7F7 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A801             ; A7F7
    .byte $01,$01
; data region $2827FB-$2827FE (table): bank 141: speed bytes +4-+7 (all zero) of action record $A7F7 (entry 2 of the action table at $A6A0), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $2827FF-$2827FF (table): bank 141: object action record at $A7F7: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282800-$282800 (unused): bank 141 $A800: a second $FF after the one-entry frame list of action record $A7F7, before its handler at $A801; frame count 1, never read (see $A34F)
    .byte $FF
B141_A801:
; data region $282801-$282804 (code): bank 141: object handler code from $A801, the handler word of the action record at $A7F7, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; A801
    RTS                         ; A804
B141_A805:
; data region $282805-$282805 (table): first byte of a data block right after an RTS: the word at file $28200D points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B141_A807             ; A805
B141_A807:
    .addr B141_A809             ; A807
B141_A809:
    .addr B141_A80F             ; A809
; data region $28280B-$28280E (table): bank 141: object action list at $A809, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_A8C6             ; A80B
    .addr B141_A960             ; A80D
B141_A80F:
    .addr B141_A818             ; A80F
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_A818:
    LDA NearCell                ; A818
    CMP #$14                    ; A81B
    BNE B141_A82E               ; A81D
    LDA TargetColumn            ; A81F
    STA Type6Column             ; A822
    LDA TargetRow               ; A825
    STA Type6Row                ; A828
    JSR PlaceObjectAtCell       ; A82B
B141_A82E:
    LDA PlayerStepCount         ; A82E
    CMP #$0F                    ; A831
    BCC B141_A89C               ; A833
    LDA CellTypeFound4          ; A835
    CMP #$14                    ; A838
    BNE B141_A842               ; A83A
    LDA #$02                    ; A83C
    JSR SetObjectAction         ; A83E
    RTS                         ; A841
B141_A842:
    LDA Type6Row                ; A842
    STA CellRow                 ; A845
    LDA Type6Column             ; A848
    STA CellColumn              ; A84B
    JSR CheckFallingObjectHit   ; A84E
    JSR CountOpenCellsBelowType6; A851
    LDA Type6FallCells          ; A854
    CMP #$00                    ; A857
    BEQ B141_A89D               ; A859
    LDA ObjYLo,X                ; A85B
    CLC                         ; A85E
    ADC Type6FallPixels         ; A85F
    STA Type6FallPixels         ; A862
    LDA Type6Row                ; A865
    STA CellRow                 ; A868
    LDA Type6Column             ; A86B
    STA CellColumn              ; A86E
    JSR DrawCellType1           ; A871
    LDA Type6Row                ; A874
    CLC                         ; A877
    ADC Type6FallCells          ; A878
    STA Type6Row                ; A87B
    LDA Type6Row                ; A87E
    STA CellRow                 ; A881
    LDA Type6Column             ; A884
    STA CellColumn              ; A887
    LDA #$14                    ; A88A
    STA CellWrite               ; A88C
    JSR WriteGridCell           ; A88F
    LDA #$03                    ; A892
    STA ObjHitClass,X           ; A894
    LDA #$01                    ; A897
    JSR SetObjectAction         ; A899
B141_A89C:
    RTS                         ; A89C
B141_A89D:
    LDA Type6Column             ; A89D
    STA CellColumn              ; A8A0
    LDA Type6Row                ; A8A3
    STA CellRow                 ; A8A6
    JSR CheckCellBelowIsTypeDtoF; A8A9
    LDA TypeDtoFBelow           ; A8AC
    BEQ B141_A89C               ; A8AF
    LDA Type6Column             ; A8B1
    STA CellColumn              ; A8B4
    LDA Type6Row                ; A8B7
    STA CellRow                 ; A8BA
    JSR DrawCellType1           ; A8BD
    LDA #$02                    ; A8C0
    JSR SetObjectAction         ; A8C2
    RTS                         ; A8C5
B141_A8C6:
; data region $2828C6-$2828C9 (table): bank 141: object action record at $A8C6 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A8CF             ; A8C6
    .byte $10,$01
; data region $2828CA-$2828CD (table): bank 141: speed bytes +4-+7 (all zero) of action record $A8C6 (entry 1 of the action table at $A809), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $2828CE-$2828CE (table): bank 141: object action record at $A8C6: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24
B141_A8CF:
; data region $2828CF-$282904 (code): bank 141 $A8CF-$A904: handler $A8CF of action record $A8C6 (entry 1 of the action list $A809; the record's other bytes are read in the recordings), run by EVTRunFun's JMP ($0004); decodes cleanly (RTS at $A8F5, then JSR StopObjectY and the level target check against $BF22 by LevelIndex)
    LDA Type6Row                ; A8CF
    STA CellRow                 ; A8D2
    LDA Type6Column             ; A8D5
    STA CellColumn              ; A8D8
    JSR CheckFallingObjectHit   ; A8DB
    LDA ObjYLo,X                ; A8DE
    CMP Type6FallPixels         ; A8E1
    BCS B141_A8F6               ; A8E4
    LDA #$40                    ; A8E6
    STA ObjAccelYFrac,X         ; A8E8
    LDA #$00                    ; A8EB
    STA ObjAccelYLo,X           ; A8ED
    LDA #$00                    ; A8F0
    STA ObjAccelYHi,X           ; A8F2
    RTS                         ; A8F5
B141_A8F6:
    JSR StopObjectY             ; A8F6
    LDA Type6Row                ; A8F9
    STA CellRow                 ; A8FC
    LDA Type6Column             ; A8FF
    STA CellColumn              ; A902
; data region $282905-$282906 (code): bank 141 $A905-$A906: opcode and low operand byte of LDA $057C (LevelIndex) at $A905 in the handler $A8CF of action record $A8C6, between the two parts of that handler noted at $A8CF and $A907 (STA $0574 at $A902 before it, ASL A / TAY / LDA $BF22,Y after it); reached in line; the handler did not run in the recordings: $A905 is flagged only by the discarded read of the page-crossing branch at $A99C and $A906 by the one at $A9C2
    LDA LevelIndex              ; A905
    ASL A                       ; A908
    TAY                         ; A909
    LDA B141_BF22,Y             ; A90A
    CMP CellColumn              ; A90D
    BNE B141_A93B               ; A910
    LDA B141_BF23,Y             ; A912
    CMP CellRow                 ; A915
    BNE B141_A93B               ; A918
    LDA LevelNoExitCheck        ; A91A
    BEQ B141_A93A               ; A91D
    DEC LevelNoExitCheck        ; A91F
    LDA #$11                    ; A922
    STA CellWrite               ; A924
    JSR WriteGridCell           ; A927
    JSR AddScore100             ; A92A
    JSR DrawScoreCopy           ; A92D
    LDA #$12                    ; A930
    STA SndRequest              ; A932
    LDA #$02                    ; A935
    JSR SetObjectAction         ; A937
B141_A93A:
    RTS                         ; A93A
B141_A93B:
    LDA Type6FallPixels         ; A93B
    STA ObjYLo,X                ; A93E
    LDA Type6Row                ; A941
    STA CellRow                 ; A944
    LDA Type6Column             ; A947
    STA CellColumn              ; A94A
    LDA #$14                    ; A94D
    STA CellWrite               ; A94F
    JSR DrawCellBlockA88        ; A952
    LDA #$11                    ; A955
    STA SndRequest              ; A957
    LDA #$00                    ; A95A
    JSR SetObjectAction         ; A95C
    RTS                         ; A95F
B141_A960:
; data region $282960-$282963 (table): bank 141: object action record at $A960 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_A96A             ; A960
    .byte $01,$01
; data region $282964-$282967 (table): bank 141: speed bytes +4-+7 (all zero) of action record $A960 (entry 2 of the action table at $A809), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282968-$282968 (table): bank 141: object action record at $A960: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282969-$282969 (unused): bank 141 $A969: a second $FF after the one-entry frame list of action record $A960, before its handler at $A96A; frame count 1, never read (see $A34F)
    .byte $FF
B141_A96A:
; data region $28296A-$28296D (code): bank 141: object handler code from $A96A, the handler word of the action record at $A960, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; A96A
    RTS                         ; A96D
B141_A96E:
    .addr B141_A970             ; A96E
B141_A970:
    .addr B141_A972             ; A970
B141_A972:
    .addr B141_A978             ; A972
; data region $282974-$282977 (table): bank 141: object action list at $A972, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_AA2F             ; A974
    .addr B141_AAC9             ; A976
B141_A978:
    .addr B141_A981             ; A978
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_A981:
    LDA NearCell                ; A981
    CMP #$24                    ; A984
    BNE B141_A997               ; A986
    LDA TargetColumn            ; A988
    STA Type7Column             ; A98B
    LDA TargetRow               ; A98E
    STA Type7Row                ; A991
    JSR PlaceObjectAtCell       ; A994
B141_A997:
    LDA PlayerStepCount         ; A997
    CMP #$0F                    ; A99A
    BCC B141_AA05               ; A99C
    LDA CellTypeFound4          ; A99E
    CMP #$24                    ; A9A1
    BNE B141_A9AB               ; A9A3
    LDA #$02                    ; A9A5
    JSR SetObjectAction         ; A9A7
    RTS                         ; A9AA
B141_A9AB:
    LDA Type7Row                ; A9AB
    STA CellRow                 ; A9AE
    LDA Type7Column             ; A9B1
    STA CellColumn              ; A9B4
    JSR CheckFallingObjectHit   ; A9B7
    JSR CountOpenCellsBelowType7; A9BA
    LDA Type7FallCells          ; A9BD
    CMP #$00                    ; A9C0
    BEQ B141_AA06               ; A9C2
    LDA ObjYLo,X                ; A9C4
    CLC                         ; A9C7
    ADC Type7FallPixels         ; A9C8
    STA Type7FallPixels         ; A9CB
    LDA Type7Row                ; A9CE
    STA CellRow                 ; A9D1
    LDA Type7Column             ; A9D4
    STA CellColumn              ; A9D7
    JSR DrawCellType1           ; A9DA
    LDA Type7Row                ; A9DD
    CLC                         ; A9E0
    ADC Type7FallCells          ; A9E1
    STA Type7Row                ; A9E4
    LDA Type7Row                ; A9E7
    STA CellRow                 ; A9EA
    LDA Type7Column             ; A9ED
    STA CellColumn              ; A9F0
    LDA #$24                    ; A9F3
    STA CellWrite               ; A9F5
    JSR WriteGridCell           ; A9F8
    LDA #$03                    ; A9FB
    STA ObjHitClass,X           ; A9FD
; data region $282A00-$282A00 (code): bank 141 $AA00: opcode byte of LDA #$01 at $AA00, the instruction after the decoded STA $0AF2,X at $A9FD, which falls into it (the rest is noted at $AA01); not executed in the recordings: $AA00 is flagged only by the discarded read of the page-crossing branch at $AAEF
    LDA #$01                    ; AA00
    JSR SetObjectAction         ; AA02
B141_AA05:
    RTS                         ; AA05
B141_AA06:
    LDA Type7Column             ; AA06
    STA CellColumn              ; AA09
    LDA Type7Row                ; AA0C
    STA CellRow                 ; AA0F
    JSR CheckCellBelowIsTypeDtoF; AA12
    LDA TypeDtoFBelow           ; AA15
    BEQ B141_AA05               ; AA18
    LDA Type7Column             ; AA1A
    STA CellColumn              ; AA1D
    LDA Type7Row                ; AA20
    STA CellRow                 ; AA23
    JSR DrawCellType1           ; AA26
    LDA #$02                    ; AA29
    JSR SetObjectAction         ; AA2B
    RTS                         ; AA2E
B141_AA2F:
; data region $282A2F-$282A32 (table): bank 141: object action record at $AA2F (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_AA38             ; AA2F
    .byte $10,$01
; data region $282A33-$282A36 (table): bank 141: speed bytes +4-+7 (all zero) of action record $AA2F (entry 1 of the action table at $A972), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282A37-$282A37 (table): bank 141: object action record at $AA2F: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24
B141_AA38:
; data region $282A38-$282AC8 (code): bank 141: object handler code from $AA38, the handler word of the action record at $AA2F, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA Type7Row                ; AA38
    STA CellRow                 ; AA3B
    LDA Type7Column             ; AA3E
    STA CellColumn              ; AA41
    JSR CheckFallingObjectHit   ; AA44
    LDA ObjYLo,X                ; AA47
    CMP Type7FallPixels         ; AA4A
    BCS B141_AA5F               ; AA4D
    LDA #$40                    ; AA4F
    STA ObjAccelYFrac,X         ; AA51
    LDA #$00                    ; AA54
    STA ObjAccelYLo,X           ; AA56
    LDA #$00                    ; AA59
    STA ObjAccelYHi,X           ; AA5B
    RTS                         ; AA5E
B141_AA5F:
    JSR StopObjectY             ; AA5F
    LDA Type7Row                ; AA62
    STA CellRow                 ; AA65
    LDA Type7Column             ; AA68
    STA CellColumn              ; AA6B
    LDA LevelIndex              ; AA6E
    ASL A                       ; AA71
    TAY                         ; AA72
    LDA B141_BF22,Y             ; AA73
    CMP CellColumn              ; AA76
    BNE B141_AAA4               ; AA79
    LDA B141_BF23,Y             ; AA7B
    CMP CellRow                 ; AA7E
    BNE B141_AAA4               ; AA81
    LDA LevelNoExitCheck        ; AA83
    BEQ B141_AAA3               ; AA86
    DEC LevelNoExitCheck        ; AA88
    LDA #$11                    ; AA8B
    STA CellWrite               ; AA8D
    JSR WriteGridCell           ; AA90
    JSR AddScore100             ; AA93
    JSR DrawScoreCopy           ; AA96
    LDA #$12                    ; AA99
    STA SndRequest              ; AA9B
    LDA #$02                    ; AA9E
    JSR SetObjectAction         ; AAA0
B141_AAA3:
    RTS                         ; AAA3
B141_AAA4:
    LDA Type7FallPixels         ; AAA4
    STA ObjYLo,X                ; AAA7
    LDA Type7Row                ; AAAA
    STA CellRow                 ; AAAD
    LDA Type7Column             ; AAB0
    STA CellColumn              ; AAB3
    LDA #$24                    ; AAB6
    STA CellWrite               ; AAB8
    JSR DrawCellBlockA88        ; AABB
    LDA #$11                    ; AABE
    STA SndRequest              ; AAC0
    LDA #$00                    ; AAC3
    JSR SetObjectAction         ; AAC5
    RTS                         ; AAC8
B141_AAC9:
; data region $282AC9-$282ACC (table): bank 141: object action record at $AAC9 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_AAD3             ; AAC9
    .byte $01,$01
; data region $282ACD-$282AD0 (table): bank 141: speed bytes +4-+7 (all zero) of action record $AAC9 (entry 2 of the action table at $A972), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282AD1-$282AD1 (table): bank 141: object action record at $AAC9: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282AD2-$282AD2 (unused): bank 141 $AAD2: a second $FF after the one-entry frame list of action record $AAC9, before its handler at $AAD3; frame count 1, never read (see $A34F)
    .byte $FF
B141_AAD3:
; data region $282AD3-$282AD6 (code): bank 141: object handler code from $AAD3, the handler word of the action record at $AAC9, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; AAD3
    RTS                         ; AAD6
B141_AAD7:
    .addr B141_AAD9             ; AAD7
B141_AAD9:
    .addr B141_AADB             ; AAD9
B141_AADB:
    .addr B141_AAE1             ; AADB
; data region $282ADD-$282AE0 (table): bank 141: object action list at $AADB, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_AB98             ; AADD
    .addr B141_AC32             ; AADF
B141_AAE1:
    .addr B141_AAEA             ; AAE1
    .byte $10,$01,$00,$00,$00,$00,$FF
B141_AAEA:
    LDA NearCell                ; AAEA
    CMP #$34                    ; AAED
    BNE B141_AB00               ; AAEF
    LDA TargetColumn            ; AAF1
    STA Type8Column             ; AAF4
    LDA TargetRow               ; AAF7
    STA Type8Row                ; AAFA
    JSR PlaceObjectAtCell       ; AAFD
B141_AB00:
    LDA PlayerStepCount         ; AB00
    CMP #$0F                    ; AB03
    BCC B141_AB6E               ; AB05
    LDA CellTypeFound4          ; AB07
    CMP #$34                    ; AB0A
    BNE B141_AB14               ; AB0C
    LDA #$02                    ; AB0E
    JSR SetObjectAction         ; AB10
    RTS                         ; AB13
B141_AB14:
    LDA Type8Row                ; AB14
    STA CellRow                 ; AB17
    LDA Type8Column             ; AB1A
    STA CellColumn              ; AB1D
    JSR CheckFallingObjectHit   ; AB20
    JSR CountOpenCellsBelowType8; AB23
    LDA Type8FallCells          ; AB26
    CMP #$00                    ; AB29
    BEQ B141_AB6F               ; AB2B
    LDA ObjYLo,X                ; AB2D
    CLC                         ; AB30
    ADC Type8FallPixels         ; AB31
    STA Type8FallPixels         ; AB34
    LDA Type8Row                ; AB37
    STA CellRow                 ; AB3A
    LDA Type8Column             ; AB3D
    STA CellColumn              ; AB40
    JSR DrawCellType1           ; AB43
    LDA Type8Row                ; AB46
    CLC                         ; AB49
    ADC Type8FallCells          ; AB4A
    STA Type8Row                ; AB4D
    LDA Type8Row                ; AB50
    STA CellRow                 ; AB53
    LDA Type8Column             ; AB56
    STA CellColumn              ; AB59
    LDA #$34                    ; AB5C
    STA CellWrite               ; AB5E
    JSR WriteGridCell           ; AB61
    LDA #$03                    ; AB64
    STA ObjHitClass,X           ; AB66
    LDA #$01                    ; AB69
    JSR SetObjectAction         ; AB6B
B141_AB6E:
    RTS                         ; AB6E
B141_AB6F:
    LDA Type8Column             ; AB6F
    STA CellColumn              ; AB72
    LDA Type8Row                ; AB75
    STA CellRow                 ; AB78
    JSR CheckCellBelowIsTypeDtoF; AB7B
    LDA TypeDtoFBelow           ; AB7E
    BEQ B141_AB6E               ; AB81
    LDA Type8Column             ; AB83
    STA CellColumn              ; AB86
    LDA Type8Row                ; AB89
    STA CellRow                 ; AB8C
    JSR DrawCellType1           ; AB8F
    LDA #$02                    ; AB92
    JSR SetObjectAction         ; AB94
    RTS                         ; AB97
B141_AB98:
; data region $282B98-$282B9B (table): bank 141: object action record at $AB98 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_ABA1             ; AB98
    .byte $10,$01
; data region $282B9C-$282B9F (table): bank 141: speed bytes +4-+7 (all zero) of action record $AB98 (entry 1 of the action table at $AADB), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282BA0-$282BA0 (table): bank 141: object action record at $AB98: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24
B141_ABA1:
; data region $282BA1-$282C31 (code): bank 141: object handler code from $ABA1, the handler word of the action record at $AB98, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E; single stray data read at $AC08 (no reader known; a dummy read)
    LDA Type8Row                ; ABA1
    STA CellRow                 ; ABA4
    LDA Type8Column             ; ABA7
    STA CellColumn              ; ABAA
    JSR CheckFallingObjectHit   ; ABAD
    LDA ObjYLo,X                ; ABB0
    CMP Type8FallPixels         ; ABB3
    BCS B141_ABC8               ; ABB6
    LDA #$40                    ; ABB8
    STA ObjAccelYFrac,X         ; ABBA
    LDA #$00                    ; ABBD
    STA ObjAccelYLo,X           ; ABBF
    LDA #$00                    ; ABC2
    STA ObjAccelYHi,X           ; ABC4
    RTS                         ; ABC7
B141_ABC8:
    JSR StopObjectY             ; ABC8
    LDA Type8Row                ; ABCB
    STA CellRow                 ; ABCE
    LDA Type8Column             ; ABD1
    STA CellColumn              ; ABD4
    LDA LevelIndex              ; ABD7
    ASL A                       ; ABDA
    TAY                         ; ABDB
    LDA B141_BF22,Y             ; ABDC
    CMP CellColumn              ; ABDF
    BNE B141_AC0D               ; ABE2
    LDA B141_BF23,Y             ; ABE4
    CMP CellRow                 ; ABE7
    BNE B141_AC0D               ; ABEA
    LDA LevelNoExitCheck        ; ABEC
    BEQ B141_AC0C               ; ABEF
    DEC LevelNoExitCheck        ; ABF1
    LDA #$11                    ; ABF4
    STA CellWrite               ; ABF6
    JSR WriteGridCell           ; ABF9
    JSR AddScore100             ; ABFC
    JSR DrawScoreCopy           ; ABFF
    LDA #$12                    ; AC02
    STA SndRequest              ; AC04
    LDA #$02                    ; AC07
    JSR SetObjectAction         ; AC09
B141_AC0C:
    RTS                         ; AC0C
B141_AC0D:
    LDA Type8FallPixels         ; AC0D
    STA ObjYLo,X                ; AC10
    LDA Type8Row                ; AC13
    STA CellRow                 ; AC16
    LDA Type8Column             ; AC19
    STA CellColumn              ; AC1C
    LDA #$34                    ; AC1F
    STA CellWrite               ; AC21
    JSR DrawCellBlockA88        ; AC24
    LDA #$11                    ; AC27
    STA SndRequest              ; AC29
    LDA #$00                    ; AC2C
    JSR SetObjectAction         ; AC2E
    RTS                         ; AC31
B141_AC32:
; data region $282C32-$282C35 (table): bank 141: object action record at $AC32 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_AC3C             ; AC32
    .byte $01,$01
; data region $282C36-$282C39 (table): bank 141: speed bytes +4-+7 (all zero) of action record $AC32 (entry 2 of the action table at $AADB), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282C3A-$282C3A (table): bank 141: object action record at $AC32: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282C3B-$282C3B (unused): bank 141 $AC3B: a second $FF after the one-entry frame list of action record $AC32, before its handler at $AC3C; frame count 1, never read (see $A34F)
    .byte $FF
B141_AC3C:
; data region $282C3C-$282C3F (code): bank 141: object handler code from $AC3C, the handler word of the action record at $AC32, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    JSR HideObject              ; AC3C
    RTS                         ; AC3F
B141_AC40:
    .addr B141_AC42             ; AC40
B141_AC42:
    .addr B141_AC44             ; AC42
B141_AC44:
    .addr B141_AC4A             ; AC44
    .addr B141_AC69             ; AC46
    .addr B141_AC83             ; AC48
B141_AC4A:
    .addr B141_AC54             ; AC4A
    .byte $15,$02,$00,$00,$00,$00,$0E,$FF
B141_AC54:
    INC TypeBBlinkTimer         ; AC54
    LDA TypeBBlinkTimer         ; AC57
    CMP #$60                    ; AC5A
    BCC B141_AC68               ; AC5C
    LDA #$01                    ; AC5E
    JSR SetObjectAction         ; AC60
    LDA #$00                    ; AC63
    STA TypeBBlinkTimer         ; AC65
B141_AC68:
    RTS                         ; AC68
B141_AC69:
; data region $282C69-$282C69 (table): bank 141 $AC69: low byte of the handler word $AC73 at +0 of action record $AC69 (object type 9, group 0, set 0, action 1: entry 1 of action list $AC44), read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AC6A at $E9AA; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AC73 runs), so this byte is really read; it is also the discarded read after the RTS at $AC68, which is why its own flag proves nothing
    .addr B141_AC73             ; AC69
    .byte $30,$02,$00,$00,$00,$00,$0F,$FF
B141_AC73:
    INC TypeBBlinkTimer         ; AC73
    LDA TypeBBlinkTimer         ; AC76
    CMP #$60                    ; AC79
    BCC B141_AC82               ; AC7B
    LDA #$02                    ; AC7D
    JSR SetObjectAction         ; AC7F
B141_AC82:
    RTS                         ; AC82
B141_AC83:
; data region $282C83-$282C83 (table): bank 141 $AC83: low byte of the handler word $AC8C at +0 of action record $AC83 (object type 9, group 0, set 0, action 2: entry 2 of action list $AC44), read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AC84 at $E9AA; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AC8C runs), so this byte is really read; it is also the discarded read after the RTS at $AC82, which is why its own flag proves nothing
    .addr B141_AC8C             ; AC83
    .byte $20,$01,$00,$00,$00,$00,$FF
B141_AC8C:
    LDA #$01                    ; AC8C
    STA LevelRunning            ; AC8E
    RTS                         ; AC91
B141_AC92:
; data region $282C92-$282C92 (table): bank 141 $AC92: low byte of entry 0 (word $AC94, the set list) of the group list $AC92 of object type 11 (type table $A001 entry 11), read by EVTCVTFun $E972 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $AC93 at $E977, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $AC91, so its own flag proves nothing
    .addr B141_AC94             ; AC92
B141_AC94:
    .addr B141_AC96             ; AC94
B141_AC96:
    .addr B141_AC9E             ; AC96
    .addr B141_ACDE             ; AC98
; data region $282C9A-$282C9D (table): bank 141: object action list at $AC96, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_AD18             ; AC9A
    .addr B141_AD38             ; AC9C
B141_AC9E:
    .addr B141_ACA9             ; AC9E
    .byte $05,$02,$00,$00,$00,$00,$14,$15
B141_ACA8:
    RTS                         ; ACA8
B141_ACA9:
    LDA LevelRunning            ; ACA9
    BEQ B141_ACA8               ; ACAC
    LDA #$00                    ; ACAE
    STA SideClearMode           ; ACB0
    JSR CheckHitClearSideCells  ; ACB3
    LDA ObjYLo,X                ; ACB6
    CMP TypeBGridColumn         ; ACB9
    BCC B141_ACCE               ; ACBC
    LDA #$00                    ; ACBE
    STA ObjSpeedYFrac,X         ; ACC0
    LDA #$FF                    ; ACC3
    STA ObjSpeedYLo,X           ; ACC5
    LDA #$FF                    ; ACC8
    STA ObjSpeedYHi,X           ; ACCA
    RTS                         ; ACCD
B141_ACCE:
    LDA #$01                    ; ACCE
    STA ObjAction,X             ; ACD0
    LDA ObjConvert,X            ; ACD3
    AND #$8F                    ; ACD6
    ORA #$B0                    ; ACD8
    STA ObjConvert,X            ; ACDA
    RTS                         ; ACDD
B141_ACDE:
; data region $282CDE-$282CDE (table): bank 141 $ACDE: low byte of the handler word $ACE8 at +0 of action record $ACDE (object type 11, group 0, set 0, action 1: entry 1 of action list $AC96), read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $ACDF at $E9AA; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $ACE8 runs), so this byte is really read; it is also the discarded read after the RTS at $ACDD, which is why its own flag proves nothing
    .addr B141_ACE8             ; ACDE
    .byte $05,$02,$00,$00,$00,$00,$12,$13
B141_ACE8:
    LDA #$00                    ; ACE8
    STA SideClearMode           ; ACEA
    JSR CheckHitClearSideCells  ; ACED
    LDA ObjYLo,X                ; ACF0
    CMP TypeBGridRow            ; ACF3
    BCS B141_AD08               ; ACF6
    LDA #$00                    ; ACF8
    STA ObjSpeedYFrac,X         ; ACFA
    LDA #$01                    ; ACFD
    STA ObjSpeedYLo,X           ; ACFF
    LDA #$00                    ; AD02
    STA ObjSpeedYHi,X           ; AD04
    RTS                         ; AD07
B141_AD08:
    LDA #$00                    ; AD08
    STA ObjAction,X             ; AD0A
    LDA ObjConvert,X            ; AD0D
    AND #$8F                    ; AD10
    ORA #$B0                    ; AD12
    STA ObjConvert,X            ; AD14
    RTS                         ; AD17
B141_AD18:
; data region $282D18-$282D18 (table): bank 141 $AD18: first byte (low byte of the handler word $AD22) of the action-2 record $AD18 of object type 11, entry 2 of its action list $AC96, read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AD19 at $E9AA; action 2 is set on a type-11 object by CheckHitClearSideCells ($BA09: LDA #$02 / JSR SetObjectAction at $BAB1), which the type's handlers call at $ACB3 and $ACED; the rest of the record is noted at $AD19; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $AD17
    .addr B141_AD22             ; AD18
    .byte $10,$02
; data region $282D1C-$282D1F (table): bank 141: speed bytes +4-+7 (all zero) of action record $AD18 (entry 2 of the action table at $AC96), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282D20-$282D21 (table): bank 141: object action record at $AD18: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $16,$17
B141_AD22:
; data region $282D22-$282D37 (code): bank 141: object handler code from $AD22, the handler word of the action record at $AD18, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$16                    ; AD22
    STA SndRequest              ; AD24
    LDA #$00                    ; AD27
    STA HitCause                ; AD29
    JSR CheckAnimLastTick       ; AD2C
    BEQ B141_AD32               ; AD2F
    RTS                         ; AD31
B141_AD32:
    LDA #$03                    ; AD32
    JSR SetObjectAction         ; AD34
    RTS                         ; AD37
B141_AD38:
; data region $282D38-$282D3B (table): bank 141: object action record at $AD38 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_AD42             ; AD38
    .byte $01,$01
; data region $282D3C-$282D3F (table): bank 141: speed bytes +4-+7 (all zero) of action record $AD38 (entry 3 of the action table at $AC96), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282D40-$282D40 (table): bank 141: object action record at $AD38: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282D41-$282D41 (unused): bank 141 $AD41: a second $FF after the one-entry frame list of action record $AD38, before its handler at $AD42; frame count 1, never read (see $A34F)
    .byte $FF
B141_AD42:
; data region $282D42-$282D47 (code): bank 141: object handler code from $AD42, the handler word of the action record at $AD38, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$00                    ; AD42
    STA ObjHitClass,X           ; AD44
    RTS                         ; AD47
B141_AD48:
    .addr B141_AD4A             ; AD48
B141_AD4A:
    .addr B141_AD4C             ; AD4A
B141_AD4C:
    .addr B141_AD54             ; AD4C
; data region $282D4E-$282D53 (table): bank 141: object action list at $AD4C, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_AF89             ; AD4E
    .addr B141_AF69             ; AD50
    .addr B141_AF89             ; AD52
B141_AD54:
    .addr B141_AD69             ; AD54
    .byte $05,$03,$00,$00,$00,$00
B141_AD5C:
    .byte $18,$19,$1A
B141_AD5F:
    .byte $1B,$1C,$1D
B141_AD62:
; data region $282D62-$282D64 (unused): bank 141 $AD62-$AD64: frames 4-6 ($1E $1F $1E) of the 6-frame walk list $AD5F that SetTypeCMovingRight ($AEEB) puts in ObjAnimList; the frame count stays that of the action record (3 for $AD54, at most 3 for the type C actions $AD54/$AF69/$AF89) and no code writes ObjAnimFrames, so only $AD5F-$AD61 are ever read
    .byte $1E,$1F,$1E
B141_AD65:
    .byte $20,$21,$20
B141_AD68:
    RTS                         ; AD68
B141_AD69:
    LDA LevelRunning            ; AD69
    BEQ B141_AD68               ; AD6C
    LDA #$01                    ; AD6E
    STA SideClearMode           ; AD70
    JSR CheckHitClearSideCells  ; AD73
    LDA TypeCStepCount          ; AD76
    CMP #$1F                    ; AD79
    BCS B141_AD80               ; AD7B
    JMP ContinueTypeCStep       ; AD7D
B141_AD80:
    LDA TypeCRow                ; AD80
    STA TypeCSavedRow           ; AD83
    LDA TypeCColumn             ; AD86
    STA TypeCSavedColumn        ; AD89
    LDA TypeCStepDir            ; AD8C
    CMP #$01                    ; AD8F
    BNE B141_AD96               ; AD91
    JMP B141_AED0               ; AD93
B141_AD96:
    CMP #$02                    ; AD96
    BNE B141_AD9D               ; AD98
    JMP B141_AE33               ; AD9A
B141_AD9D:
    LDA TypeCStepDir            ; AD9D
    CMP #$04                    ; ADA0
    BNE B141_ADA7               ; ADA2
    JMP B141_ADED               ; ADA4
B141_ADA7:
    CMP #$08                    ; ADA7
    BNE B141_ADAE               ; ADA9
    JMP B141_ADAF               ; ADAB
B141_ADAE:
    RTS                         ; ADAE
B141_ADAF:
    DEC TypeCSavedRow           ; ADAF
    LDA TypeCSavedRow           ; ADB2
    STA CellRow                 ; ADB5
    LDA TypeCSavedColumn        ; ADB8
    STA CellColumn              ; ADBB
    JSR ReadGridCell            ; ADBE
    LDA CellValue               ; ADC1
    CMP #$01                    ; ADC4
    BNE B141_ADE6               ; ADC6
    JSR StartTypeCStepUp        ; ADC8
SetTypeCMovingUp:
; type C object: animation $AD65, StopObjectX, Y speed -1/2 ($80/$FF/$FF)
    LDA #<B141_AD65             ; ADCB
    STA ObjAnimListLo,X         ; ADCD
    LDA #>B141_AD65             ; ADD0
    STA ObjAnimListHi,X         ; ADD2
    JSR StopObjectX             ; ADD5
    LDA #$80                    ; ADD8
    STA ObjSpeedYFrac,X         ; ADDA
    LDA #$FF                    ; ADDD
    STA ObjSpeedYLo,X           ; ADDF
    STA ObjSpeedYHi,X           ; ADE2
    RTS                         ; ADE5
B141_ADE6:
    JSR StopObjectSaveTypeCCell ; ADE6
    JSR ChooseTypeCChaseDirection; ADE9
    RTS                         ; ADEC
B141_ADED:
    INC TypeCSavedRow           ; ADED
    LDA TypeCSavedRow           ; ADF0
    STA CellRow                 ; ADF3
    LDA TypeCSavedColumn        ; ADF6
    STA CellColumn              ; ADF9
    JSR ReadGridCell            ; ADFC
    LDA CellValue               ; ADFF
    CMP #$01                    ; AE02
    BNE B141_AE2C               ; AE04
    LDA TypeCRow                ; AE06
    CMP PlayerRow               ; AE09
    BEQ B141_AE2C               ; AE0C
    JSR StartTypeCStepDown      ; AE0E
SetTypeCMovingDown:
; animation $AD62, StopObjectX, Y speed +1/2
    LDA #<B141_AD62             ; AE11
    STA ObjAnimListLo,X         ; AE13
    LDA #>B141_AD62             ; AE16
    STA ObjAnimListHi,X         ; AE18
    JSR StopObjectX             ; AE1B
    LDA #$80                    ; AE1E
    STA ObjSpeedYFrac,X         ; AE20
    LDA #$00                    ; AE23
    STA ObjSpeedYLo,X           ; AE25
    STA ObjSpeedYHi,X           ; AE28
    RTS                         ; AE2B
B141_AE2C:
    JSR StopObjectSaveTypeCCell ; AE2C
    JSR ChooseTypeCChaseDirection; AE2F
    RTS                         ; AE32
B141_AE33:
    DEC TypeCSavedColumn        ; AE33
    JSR LoadSavedTypeCCell      ; AE36
    JSR ReadGridCell            ; AE39
    LDA CellValue               ; AE3C
    CMP #$01                    ; AE3F
    BNE B141_AE69               ; AE41
    LDA TypeCColumn             ; AE43
    CMP PlayerColumn            ; AE46
    BEQ B141_AE69               ; AE49
    JSR StartTypeCStepLeft      ; AE4B
SetTypeCMovingLeft:
; animation $AD5C, StopObjectY, X speed -1/2
    LDA #<B141_AD5C             ; AE4E
    STA ObjAnimListLo,X         ; AE50
    LDA #>B141_AD5C             ; AE53
    STA ObjAnimListHi,X         ; AE55
    JSR StopObjectY             ; AE58
    LDA #$80                    ; AE5B
    STA ObjSpeedXFrac,X         ; AE5D
    LDA #$FF                    ; AE60
    STA ObjSpeedXLo,X           ; AE62
    STA ObjSpeedXHi,X           ; AE65
    RTS                         ; AE68
B141_AE69:
    LDA $5010                   ; AE69
    LDA CellValue               ; AE6C
    AND #$0F                    ; AE6F
    CMP #$03                    ; AE71
    BEQ B141_AE7D               ; AE73
    CMP #$06                    ; AE75
    BEQ B141_AE7D               ; AE77
    CMP #$04                    ; AE79
    BNE B141_AEC9               ; AE7B
B141_AE7D:
    INC TypeCSavedColumn        ; AE7D
    INC TypeCSavedColumn        ; AE80
    JSR LoadSavedTypeCCell      ; AE83
    JSR ReadGridCell            ; AE86
    LDA CellValue               ; AE89
    CMP #$01                    ; AE8C
    BNE B141_AE96               ; AE8E
    JSR StopObjectSaveTypeCCell ; AE90
    JMP B141_AED0               ; AE93
B141_AE96:
    DEC TypeCSavedColumn        ; AE96
    DEC TypeCSavedRow           ; AE99
    JSR LoadSavedTypeCCell      ; AE9C
    JSR ReadGridCell            ; AE9F
    LDA CellValue               ; AEA2
    CMP #$01                    ; AEA5
    BNE B141_AEAF               ; AEA7
    JSR StopObjectSaveTypeCCell ; AEA9
    JMP B141_ADAF               ; AEAC
B141_AEAF:
    INC TypeCSavedRow           ; AEAF
    INC TypeCSavedRow           ; AEB2
    JSR LoadSavedTypeCCell      ; AEB5
    JSR ReadGridCell            ; AEB8
    LDA CellValue               ; AEBB
    CMP #$01                    ; AEBE
    BNE B141_AEC8               ; AEC0
    JSR StopObjectSaveTypeCCell ; AEC2
    JMP B141_ADED               ; AEC5
B141_AEC8:
    RTS                         ; AEC8
B141_AEC9:
    JSR StopObjectSaveTypeCCell ; AEC9
    JSR ChooseTypeCVerticalDirection; AECC
    RTS                         ; AECF
B141_AED0:
    INC TypeCSavedColumn        ; AED0
    JSR LoadSavedTypeCCell      ; AED3
    JSR ReadGridCell            ; AED6
    LDA CellValue               ; AED9
    CMP #$01                    ; AEDC
    BNE B141_AF08               ; AEDE
    LDA TypeCColumn             ; AEE0
    CMP PlayerColumn            ; AEE3
    BEQ B141_AF08               ; AEE6
    JSR StartTypeCStepRight     ; AEE8
SetTypeCMovingRight:
; animation $AD5F, StopObjectY, X speed +1/2
    LDA #<B141_AD5F             ; AEEB
    STA ObjAnimListLo,X         ; AEED
    LDA #>B141_AD5F             ; AEF0
    STA ObjAnimListHi,X         ; AEF2
    JSR StopObjectY             ; AEF5
    LDA #$80                    ; AEF8
    STA ObjSpeedXFrac,X         ; AEFA
    LDA #$00                    ; AEFD
    STA ObjSpeedXLo,X           ; AEFF
    LDA #$00                    ; AF02
    STA ObjSpeedXHi,X           ; AF04
    RTS                         ; AF07
B141_AF08:
    LDA CellValue               ; AF08
    AND #$0F                    ; AF0B
    CMP #$03                    ; AF0D
    BEQ B141_AF19               ; AF0F
    CMP #$06                    ; AF11
; data region $282F13-$282F13 (code): bank 141 $AF13: opcode byte of BEQ $AF19 at $AF13, the instruction after the decoded CMP #$06 at $AF11, which falls into it (the rest is noted at $AF14); not executed in the recordings: $AF13 is flagged only by the discarded read of the page-crossing branch at $AFEE
    BEQ B141_AF19               ; AF13
    CMP #$04                    ; AF15
    BNE B141_AF62               ; AF17
B141_AF19:
    DEC TypeCSavedColumn        ; AF19
    DEC TypeCSavedRow           ; AF1C
    JSR LoadSavedTypeCCell      ; AF1F
    JSR ReadGridCell            ; AF22
    LDA CellValue               ; AF25
    CMP #$01                    ; AF28
    BNE B141_AF32               ; AF2A
    JSR StopObjectSaveTypeCCell ; AF2C
    JMP B141_ADAF               ; AF2F
B141_AF32:
    DEC TypeCSavedColumn        ; AF32
    INC TypeCSavedRow           ; AF35
    JSR LoadSavedTypeCCell      ; AF38
    JSR ReadGridCell            ; AF3B
    LDA CellValue               ; AF3E
    CMP #$01                    ; AF41
    BNE B141_AF4B               ; AF43
    JSR StopObjectSaveTypeCCell ; AF45
    JMP B141_ADAF               ; AF48
B141_AF4B:
    INC TypeCSavedColumn        ; AF4B
    JSR LoadSavedTypeCCell      ; AF4E
    JSR ReadGridCell            ; AF51
    LDA CellValue               ; AF54
    CMP #$01                    ; AF57
    BNE B141_AF61               ; AF59
    JSR StopObjectSaveTypeCCell ; AF5B
    JMP B141_ADED               ; AF5E
B141_AF61:
    RTS                         ; AF61
B141_AF62:
; data region $282F62-$282F68 (code): code reached by the fall-through of the instruction at $AF11 (bank 141) (decoded code) at $AF13; not decoded by disasm.py; single stray data read at $AF13 (no reader known; a dummy read)
    JSR StopObjectSaveTypeCCell ; AF62
    JSR ChooseTypeCVerticalDirection; AF65
    RTS                         ; AF68
B141_AF69:
; data region $282F69-$282F6C (table): bank 141: object action record at $AF69 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_AF73             ; AF69
    .byte $10,$02
; data region $282F6D-$282F70 (table): bank 141: speed bytes +4-+7 (all zero) of action record $AF69 (entry 2 of the action table at $AD4C), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282F71-$282F72 (table): bank 141: object action record at $AF69: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
B141_AF73:
; data region $282F73-$282F88 (code): bank 141: object handler code from $AF73, the handler word of the action record at $AF69, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$16                    ; AF73
    STA SndRequest              ; AF75
    LDA #$00                    ; AF78
    STA HitCause                ; AF7A
    JSR CheckAnimLastTick       ; AF7D
    BEQ B141_AF83               ; AF80
    RTS                         ; AF82
B141_AF83:
    LDA #$03                    ; AF83
    JSR SetObjectAction         ; AF85
    RTS                         ; AF88
B141_AF89:
; data region $282F89-$282F8C (table): bank 141: object action record at $AF89 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_AF92             ; AF89
    .byte $05,$01
; data region $282F8D-$282F90 (table): bank 141: speed bytes +4-+7 (all zero) of action record $AF89 (entry 1 of the action table at $AD4C), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $282F91-$282F91 (table): bank 141: object action record at $AF89: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
B141_AF92:
; data region $282F92-$282F97 (code): bank 141: object handler code from $AF92, the handler word of the action record at $AF89, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$00                    ; AF92
    STA ObjHitClass,X           ; AF94
    RTS                         ; AF97
B141_AF98:
    .addr B141_AF9A             ; AF98
B141_AF9A:
    .addr B141_AF9C             ; AF9A
B141_AF9C:
    .addr B141_AFA4             ; AF9C
; data region $282F9E-$282FA3 (table): bank 141: object action list at $AF9C, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_B014             ; AF9E
    .addr B141_B06C             ; AFA0
    .addr B141_B09B             ; AFA2
B141_AFA4:
    .addr B141_AFAD             ; AFA4
    .byte $60,$01,$00,$00,$00,$00,$FF
B141_AFAD:
    LDA CellTypeFound6          ; AFAD
    CMP #$06                    ; AFB0
    BNE B141_AFC9               ; AFB2
    LDA TypeDRow                ; AFB4
    STA CellRow                 ; AFB7
    LDA TypeDColumn             ; AFBA
    STA CellColumn              ; AFBD
    JSR DrawCellType1           ; AFC0
    LDA #$02                    ; AFC3
    JSR SetObjectAction         ; AFC5
    RTS                         ; AFC8
B141_AFC9:
    LDA NearCell                ; AFC9
    CMP #$06                    ; AFCC
    BNE B141_AFDF               ; AFCE
    LDA TargetColumn            ; AFD0
    STA TypeDColumn             ; AFD3
    LDA TargetRow               ; AFD6
    STA TypeDRow                ; AFD9
    JSR PlaceObjectAtCell       ; AFDC
B141_AFDF:
    LDA PlayerStepCount         ; AFDF
    CMP #$0F                    ; AFE2
    BCC B141_B013               ; AFE4
    JSR CountOpenCellsBelowTypeD; AFE6
    LDA TypeDFallCells          ; AFE9
    CMP #$00                    ; AFEC
    BEQ B141_B013               ; AFEE
    LDA ObjYLo,X                ; AFF0
    CLC                         ; AFF3
    ADC TypeDFallPixels         ; AFF4
    STA TypeDFallPixels         ; AFF7
    LDA TypeDRow                ; AFFA
    STA CellRow                 ; AFFD
    LDA TypeDColumn             ; B000
    STA CellColumn              ; B003
    JSR DrawCellType1           ; B006
    LDA #$09                    ; B009
    STA ObjHitClass,X           ; B00B
    LDA #$01                    ; B00E
    JSR SetObjectAction         ; B010
B141_B013:
    RTS                         ; B013
B141_B014:
; data region $283014-$283014 (table): bank 141 $B014: first byte (low byte of the handler word $B01D) of the action-1 record $B014 of object type 13, entry 1 of its action list $AF9C, read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $B015 at $E9AA; action 1 is set on a type-13 object by LDA #$01 / JSR SetObjectAction ($BF38) at $B00E in the type's own handler code; the rest of the record is noted at $B015; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $B013
    .addr B141_B01D             ; B014
    .byte $10,$01
; data region $283018-$28301B (table): bank 141: speed bytes +4-+7 (all zero) of action record $B014 (entry 1 of the action table at $AF9C), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $28301C-$28301C (table): bank 141: object action record at $B014: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $25
B141_B01D:
; data region $28301D-$28306B (code): bank 141: object handler code from $B01D, the handler word of the action record at $B014, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E; single stray data read at $B020 (no reader known; a dummy read)
    LDA TypeDRow                ; B01D
    STA CellRow                 ; B020
    LDA TypeDColumn             ; B023
    STA CellColumn              ; B026
    JSR CheckFallingObjectHit   ; B029
    LDA ObjYLo,X                ; B02C
    CMP TypeDFallPixels         ; B02F
    BCS B141_B044               ; B032
    LDA #$30                    ; B034
    STA ObjAccelYFrac,X         ; B036
    LDA #$00                    ; B039
    STA ObjAccelYLo,X           ; B03B
    LDA #$00                    ; B03E
    STA ObjAccelYHi,X           ; B040
    RTS                         ; B043
B141_B044:
    JSR StopObjectY             ; B044
    LDA TypeDFallPixels         ; B047
    STA ObjYLo,X                ; B04A
    LDA TypeDRow                ; B04D
    CLC                         ; B050
    ADC TypeDFallCells          ; B051
    STA TypeDRow                ; B054
    LDA TypeDRow                ; B057
    STA CellRow                 ; B05A
    LDA TypeDColumn             ; B05D
    STA CellColumn              ; B060
    JSR DrawCellType1           ; B063
    LDA #$02                    ; B066
    JSR SetObjectAction         ; B068
    RTS                         ; B06B
B141_B06C:
; data region $28306C-$28306F (table): bank 141: object action record at $B06C (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_B076             ; B06C
    .byte $10,$02
; data region $283070-$283073 (table): bank 141: speed bytes +4-+7 (all zero) of action record $B06C (entry 2 of the action table at $AF9C), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $283074-$283075 (table): bank 141: object action record at $B06C: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
B141_B076:
; data region $283076-$28309A (code): bank 141: object handler code from $B076, the handler word of the action record at $B06C, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$16                    ; B076
    STA SndRequest              ; B078
    JSR CheckAnimLastTick       ; B07B
    BEQ B141_B081               ; B07E
    RTS                         ; B080
B141_B081:
    LDA #$00                    ; B081
    STA ObjHitClass,X           ; B083
    LDA TypeDRow                ; B086
    STA TargetCellRow           ; B089
    LDA TypeDColumn             ; B08C
    STA TargetCellColumn        ; B08F
    JSR ClearCellsAroundTarget  ; B092
    LDA #$03                    ; B095
    JSR SetObjectAction         ; B097
    RTS                         ; B09A
B141_B09B:
; data region $28309B-$28309E (table): bank 141: object action record at $B09B (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_B0A4             ; B09B
    .byte $10,$01
; data region $28309F-$2830A2 (table): bank 141: speed bytes +4-+7 (all zero) of action record $B09B (entry 3 of the action table at $AF9C), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $2830A3-$2830A3 (table): bank 141: object action record at $B09B: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
B141_B0A4:
; data region $2830A4-$2830A4 (code): bank 141: object handler code from $B0A4, the handler word of the action record at $B09B, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    RTS                         ; B0A4
B141_B0A5:
    .addr B141_B0A7             ; B0A5
B141_B0A7:
    .addr B141_B0A9             ; B0A7
B141_B0A9:
    .addr B141_B0B1             ; B0A9
; data region $2830AB-$2830B0 (table): bank 141: object action list at $B0A9, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_B121             ; B0AB
    .addr B141_B179             ; B0AD
    .addr B141_B1A8             ; B0AF
B141_B0B1:
    .addr B141_B0BA             ; B0B1
    .byte $60,$01,$00,$00,$00,$00,$FF
B141_B0BA:
    LDA CellTypeFound6          ; B0BA
    CMP #$16                    ; B0BD
    BNE B141_B0D6               ; B0BF
    LDA TypeERow                ; B0C1
    STA CellRow                 ; B0C4
    LDA TypeEColumn             ; B0C7
    STA CellColumn              ; B0CA
    JSR DrawCellType1           ; B0CD
    LDA #$02                    ; B0D0
    JSR SetObjectAction         ; B0D2
    RTS                         ; B0D5
B141_B0D6:
    LDA NearCell                ; B0D6
    CMP #$16                    ; B0D9
    BNE B141_B0EC               ; B0DB
    LDA TargetColumn            ; B0DD
    STA TypeEColumn             ; B0E0
    LDA TargetRow               ; B0E3
    STA TypeERow                ; B0E6
    JSR PlaceObjectAtCell       ; B0E9
B141_B0EC:
    LDA PlayerStepCount         ; B0EC
    CMP #$0F                    ; B0EF
    BCC B141_B120               ; B0F1
    JSR CountOpenCellsBelowTypeE; B0F3
    LDA TypeEFallCells          ; B0F6
    CMP #$00                    ; B0F9
    BEQ B141_B120               ; B0FB
    LDA ObjYLo,X                ; B0FD
    CLC                         ; B100
    ADC TypeEFallPixels         ; B101
    STA TypeEFallPixels         ; B104
    LDA TypeERow                ; B107
    STA CellRow                 ; B10A
    LDA TypeEColumn             ; B10D
    STA CellColumn              ; B110
    JSR DrawCellType1           ; B113
    LDA #$09                    ; B116
    STA ObjHitClass,X           ; B118
    LDA #$01                    ; B11B
    JSR SetObjectAction         ; B11D
B141_B120:
    RTS                         ; B120
B141_B121:
; data region $283121-$283121 (table): bank 141 $B121: first byte (low byte of the handler word $B12A) of the action-1 record $B121 of object type 14, entry 1 of its action list $B0A9, read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $B122 at $E9AA; action 1 is set on a type-14 object by LDA #$01 / JSR SetObjectAction ($BF38) at $B11B in the type's own handler code; the rest of the record is noted at $B122; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $B120
    .addr B141_B12A             ; B121
    .byte $10,$01
; data region $283125-$283128 (table): bank 141: speed bytes +4-+7 (all zero) of action record $B121 (entry 1 of the action table at $B0A9), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $283129-$283129 (table): bank 141: object action record at $B121: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $25
B141_B12A:
; data region $28312A-$283178 (code): bank 141: object handler code from $B12A, the handler word of the action record at $B121, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA TypeERow                ; B12A
    STA CellRow                 ; B12D
    LDA TypeEColumn             ; B130
    STA CellColumn              ; B133
    JSR CheckFallingObjectHit   ; B136
    LDA ObjYLo,X                ; B139
    CMP TypeEFallPixels         ; B13C
    BCS B141_B151               ; B13F
    LDA #$30                    ; B141
    STA ObjAccelYFrac,X         ; B143
    LDA #$00                    ; B146
    STA ObjAccelYLo,X           ; B148
    LDA #$00                    ; B14B
    STA ObjAccelYHi,X           ; B14D
    RTS                         ; B150
B141_B151:
    JSR StopObjectY             ; B151
    LDA TypeEFallPixels         ; B154
    STA ObjYLo,X                ; B157
    LDA TypeERow                ; B15A
    CLC                         ; B15D
    ADC TypeEFallCells          ; B15E
    STA TypeERow                ; B161
    LDA TypeERow                ; B164
    STA CellRow                 ; B167
    LDA TypeEColumn             ; B16A
    STA CellColumn              ; B16D
    JSR DrawCellType1           ; B170
    LDA #$02                    ; B173
    JSR SetObjectAction         ; B175
    RTS                         ; B178
B141_B179:
; data region $283179-$28317C (table): bank 141: object action record at $B179 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_B183             ; B179
    .byte $10,$02
; data region $28317D-$283180 (table): bank 141: speed bytes +4-+7 (all zero) of action record $B179 (entry 2 of the action table at $B0A9), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $283181-$283182 (table): bank 141: object action record at $B179: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
B141_B183:
; data region $283183-$2831A7 (code): bank 141: object handler code from $B183, the handler word of the action record at $B179, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$16                    ; B183
    STA SndRequest              ; B185
    JSR CheckAnimLastTick       ; B188
    BEQ B141_B18E               ; B18B
    RTS                         ; B18D
B141_B18E:
    LDA #$00                    ; B18E
    STA ObjHitClass,X           ; B190
    LDA TypeERow                ; B193
    STA TargetCellRow           ; B196
    LDA TypeEColumn             ; B199
    STA TargetCellColumn        ; B19C
    JSR ClearCellsAroundTarget  ; B19F
    LDA #$03                    ; B1A2
    JSR SetObjectAction         ; B1A4
    RTS                         ; B1A7
B141_B1A8:
; data region $2831A8-$2831AB (table): bank 141: object action record at $B1A8 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_B1B1             ; B1A8
    .byte $10,$01
; data region $2831AC-$2831AF (table): bank 141: speed bytes +4-+7 (all zero) of action record $B1A8 (entry 3 of the action table at $B0A9), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $2831B0-$2831B0 (table): bank 141: object action record at $B1A8: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
B141_B1B1:
; data region $2831B1-$2831B1 (code): bank 141: object handler code from $B1B1, the handler word of the action record at $B1A8, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    RTS                         ; B1B1
B141_B1B2:
    .addr B141_B1B4             ; B1B2
B141_B1B4:
    .addr B141_B1B6             ; B1B4
B141_B1B6:
    .addr B141_B1BE             ; B1B6
; data region $2831B8-$2831BD (table): bank 141: object action list at $B1B6, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_B22E             ; B1B8
    .addr B141_B286             ; B1BA
    .addr B141_B2B5             ; B1BC
B141_B1BE:
    .addr B141_B1C7             ; B1BE
    .byte $60,$01,$00,$00,$00,$00,$FF
B141_B1C7:
    LDA CellTypeFound6          ; B1C7
    CMP #$26                    ; B1CA
    BNE B141_B1E3               ; B1CC
    LDA TypeFRow                ; B1CE
    STA CellRow                 ; B1D1
    LDA TypeFColumn             ; B1D4
    STA CellColumn              ; B1D7
    JSR DrawCellType1           ; B1DA
    LDA #$02                    ; B1DD
    JSR SetObjectAction         ; B1DF
    RTS                         ; B1E2
B141_B1E3:
    LDA NearCell                ; B1E3
    CMP #$26                    ; B1E6
    BNE B141_B1F9               ; B1E8
    LDA TargetColumn            ; B1EA
    STA TypeFColumn             ; B1ED
    LDA TargetRow               ; B1F0
    STA TypeFRow                ; B1F3
    JSR PlaceObjectAtCell       ; B1F6
B141_B1F9:
    LDA PlayerStepCount         ; B1F9
    CMP #$0F                    ; B1FC
    BCC B141_B22D               ; B1FE
    JSR CountOpenCellsBelowTypeF; B200
    LDA TypeFFallCells          ; B203
    CMP #$00                    ; B206
    BEQ B141_B22D               ; B208
    LDA ObjYLo,X                ; B20A
    CLC                         ; B20D
    ADC TypeFFallPixels         ; B20E
    STA TypeFFallPixels         ; B211
    LDA TypeFRow                ; B214
    STA CellRow                 ; B217
    LDA TypeFColumn             ; B21A
    STA CellColumn              ; B21D
; data region $283220-$283220 (code): bank 141 $B220: opcode byte of JSR $B41D at $B220, the instruction after the decoded STA $0574 at $B21D, which falls into it (the rest is noted at $B221); not executed in the recordings: $B220 is flagged only by the discarded read of the page-crossing branch at $B2FA
    JSR DrawCellType1           ; B220
    LDA #$09                    ; B223
    STA ObjHitClass,X           ; B225
    LDA #$01                    ; B228
    JSR SetObjectAction         ; B22A
B141_B22D:
    RTS                         ; B22D
B141_B22E:
; data region $28322E-$28322E (table): bank 141 $B22E: first byte (low byte of the handler word $B237) of the action-1 record $B22E of object type 15, entry 1 of its action list $B1B6, read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $B22F at $E9AA; action 1 is set on a type-15 object by LDA #$01 / JSR SetObjectAction ($BF38) at $B228 in the type's own handler code (noted at $B221); the rest of the record is noted at $B22F; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $B22D
    .addr B141_B237             ; B22E
    .byte $10,$01
; data region $283232-$283235 (table): bank 141: speed bytes +4-+7 (all zero) of action record $B22E (entry 1 of the action table at $B1B6), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $283236-$283236 (table): bank 141: object action record at $B22E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $25
B141_B237:
; data region $283237-$283285 (code): bank 141: object handler code from $B237, the handler word of the action record at $B22E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA TypeFRow                ; B237
    STA CellRow                 ; B23A
    LDA TypeFColumn             ; B23D
    STA CellColumn              ; B240
    JSR CheckFallingObjectHit   ; B243
    LDA ObjYLo,X                ; B246
    CMP TypeFFallPixels         ; B249
    BCS B141_B25E               ; B24C
    LDA #$30                    ; B24E
    STA ObjAccelYFrac,X         ; B250
    LDA #$00                    ; B253
    STA ObjAccelYLo,X           ; B255
    LDA #$00                    ; B258
    STA ObjAccelYHi,X           ; B25A
    RTS                         ; B25D
B141_B25E:
    JSR StopObjectY             ; B25E
    LDA TypeFFallPixels         ; B261
    STA ObjYLo,X                ; B264
    LDA TypeFRow                ; B267
    CLC                         ; B26A
    ADC TypeFFallCells          ; B26B
    STA TypeFRow                ; B26E
    LDA TypeFRow                ; B271
    STA CellRow                 ; B274
    LDA TypeFColumn             ; B277
    STA CellColumn              ; B27A
    JSR DrawCellType1           ; B27D
    LDA #$02                    ; B280
    JSR SetObjectAction         ; B282
    RTS                         ; B285
B141_B286:
; data region $283286-$283289 (table): bank 141: object action record at $B286 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_B290             ; B286
    .byte $10,$02
; data region $28328A-$28328D (table): bank 141: speed bytes +4-+7 (all zero) of action record $B286 (entry 2 of the action table at $B1B6), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $28328E-$28328F (table): bank 141: object action record at $B286: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
B141_B290:
; data region $283290-$2832B4 (code): bank 141: object handler code from $B290, the handler word of the action record at $B286, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$16                    ; B290
    STA SndRequest              ; B292
    JSR CheckAnimLastTick       ; B295
    BEQ B141_B29B               ; B298
    RTS                         ; B29A
B141_B29B:
    LDA #$00                    ; B29B
    STA ObjHitClass,X           ; B29D
    LDA TypeFRow                ; B2A0
    STA TargetCellRow           ; B2A3
    LDA TypeFColumn             ; B2A6
    STA TargetCellColumn        ; B2A9
    JSR ClearCellsAroundTarget  ; B2AC
    LDA #$03                    ; B2AF
    JSR SetObjectAction         ; B2B1
    RTS                         ; B2B4
B141_B2B5:
; data region $2832B5-$2832B8 (table): bank 141: object action record at $B2B5 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_B2BE             ; B2B5
    .byte $10,$01
; data region $2832B9-$2832BC (table): bank 141: speed bytes +4-+7 (all zero) of action record $B2B5 (entry 3 of the action table at $B1B6), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $2832BD-$2832BD (table): bank 141: object action record at $B2B5: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
B141_B2BE:
; data region $2832BE-$2832BE (code): bank 141: object handler code from $B2BE, the handler word of the action record at $B2B5, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    RTS                         ; B2BE
B141_B2BF:
    .addr B141_B2C1             ; B2BF
B141_B2C1:
    .addr B141_B2C3             ; B2C1
B141_B2C3:
    .addr B141_B2C7             ; B2C3
; data region $2832C5-$2832C6 (table): bank 141: object action list at $B2C3, 2 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_B2D5             ; B2C5
B141_B2C7:
    .addr B141_B2D1             ; B2C7
    .byte $10,$02,$00,$00,$00,$00,$08,$09
B141_B2D1:
    JSR CheckPlayerTouchOpensCell; B2D1
    RTS                         ; B2D4
B141_B2D5:
; data region $2832D5-$2832D5 (table): bank 141 $B2D5: first byte (low byte of the handler word $B2DF) of the action-1 record $B2D5 of object type 16, entry 1 of its action list $B2C3, read by EVTCVTFun $E9A4 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $B2D6 at $E9AA; action 1 is set on a type-16 object by CheckPlayerTouchOpensCell ($BB88: LDA #$01 / STA ObjAction,X at $BBF0), which the type's handler calls at $B2D1; the rest of the record is noted at $B2D6; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $B2D4
    .addr B141_B2DF             ; B2D5
    .byte $01,$01
; data region $2832D9-$2832DC (table): bank 141: speed bytes +4-+7 (all zero) of action record $B2D5 (entry 1 of the action table at $B2C3), read by SetObjectSpeed from EVTCVTFun ($E9D7) only when ObjConvert bit 5 is clear (BNE at $E9C1); the game sets these actions with ORA #$B0 (keep speed and animation: $ACD8, $AD12, $BB82, $BBFA), so the recordings never read them
    .byte $00,$00,$00,$00
; data region $2832DD-$2832DD (table): bank 141: object action record at $B2D5: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $2832DE-$2832DE (unused): bank 141 $B2DE: a second $FF after the one-entry frame list of action record $B2D5, before its handler at $B2DF; frame count 1, never read (see $A34F)
    .byte $FF
B141_B2DF:
; data region $2832DF-$2832E4 (code): bank 141: object handler code from $B2DF, the handler word of the action record at $B2D5, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$00                    ; B2DF
    STA ObjHitClass,X           ; B2E1
    RTS                         ; B2E4
B141_B2E5:
    .addr B141_B2E7             ; B2E5
B141_B2E7:
    .addr B141_B2E9             ; B2E7
B141_B2E9:
    .addr B141_B2EB             ; B2E9
B141_B2EB:
    .addr B141_B2F7             ; B2EB
    .byte $30,$02,$00,$00,$00,$00
B141_B2F3:
    .byte $0B,$0C
B141_B2F5:
    .byte $FF,$FF
B141_B2F7:
    LDA LevelNoExitCheck        ; B2F7
    BNE B141_B320               ; B2FA
    LDA #<B141_B2F3             ; B2FC
    STA ObjAnimListLo,X         ; B2FE
    LDA #>B141_B2F3             ; B301
    STA ObjAnimListHi,X         ; B303
    LDA LevelIndex              ; B306
    ASL A                       ; B309
    TAY                         ; B30A
    LDA B141_BF22,Y             ; B30B
    STA CellColumn              ; B30E
    LDA B141_BF23,Y             ; B311
    STA CellRow                 ; B314
    LDA #$21                    ; B317
    STA CellWrite               ; B319
    JSR WriteGridCell           ; B31C
    RTS                         ; B31F
B141_B320:
    LDA #<B141_B2F5             ; B320
    STA ObjAnimListLo,X         ; B322
    LDA #>B141_B2F5             ; B325
    STA ObjAnimListHi,X         ; B327
    RTS                         ; B32A
B141_B32B:
; data region $28332B-$28332B (table): bank 141 $B32B: low byte of entry 0 (word $B32D, the set list) of the group list $B32B of object type 10 (type table $A001 entry 10), read by EVTCVTFun $E972 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $B32C at $E977, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $B32A, so its own flag proves nothing
    .addr B141_B32D             ; B32B
B141_B32D:
; data region $28332D-$28332E (table): bank 141: object direction list at $B32D, 1 pointers up to the next table, read by EVTCVTFun with the low nibble of the object direction byte * 2
    .addr B141_B32F             ; B32D
B141_B32F:
; data region $28332F-$283330 (table): bank 141: object action list at $B32F, 1 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .addr B141_B331             ; B32F
B141_B331:
; data region $283331-$283334 (table): bank 141: object action record at $B331 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .addr B141_B33A             ; B331
    .byte $10,$01,$00,$00,$00,$00
; data region $283339-$283339 (table): bank 141: object action record at $B331: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $10
B141_B33A:
; data region $28333A-$28335B (code): bank 141: object handler code from $B33A, the handler word of the action record at $B331, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA PauseState              ; B33A
    BNE B141_B342               ; B33C
    JSR ClearObject             ; B33E
    RTS                         ; B341
B141_B342:
    LDA #$80                    ; B342
    STA ObjMoveMask,X           ; B344
    LDA #$88                    ; B347
    STA ObjDispY,X              ; B349
    LDA #$80                    ; B34C
    STA ObjDispX,X              ; B34E
    LDA ObjFrame,X              ; B351
    CMP #$FF                    ; B354
    BEQ B141_B35C               ; B356
    LDA #$80                    ; B358
    STA PauseState              ; B35A
B141_B35C:
    RTS                         ; B35C
DrawCellBlockA84:
; 2 x 2 block at screen offset $0A84 at the screen position of grid row $0573, column $0574; WriteGridCell
    LDA CellRow                 ; B35D
    ASL A                       ; B360
    TAY                         ; B361
    LDA B141_B458,Y             ; B362
    STA $03                     ; B365
    LDA B141_B459,Y             ; B367
    STA $02                     ; B36A
    LDA CellColumn              ; B36C
    ASL A                       ; B36F
    ASL A                       ; B370
    CLC                         ; B371
    ADC $02                     ; B372
    STA $02                     ; B374
    LDA $03                     ; B376
    ADC #$00                    ; B378
    STA $03                     ; B37A
    LDA #$84                    ; B37C
    STA $04                     ; B37E
    LDA #$0A                    ; B380
    STA $05                     ; B382
    LDA #$02                    ; B384
    STA $06                     ; B386
    LDA #$02                    ; B388
    STA $07                     ; B38A
    JSR QueueScreenBlockX2      ; B38C
    JSR WriteGridCell           ; B38F
    RTS                         ; B392
DrawCellBlockA88:
; 2 x 2 block at screen offset $0A88 at the position of grid row $0573, column $0574 (table $B458); WriteGridCell with $0594
    LDA CellRow                 ; B393
    ASL A                       ; B396
    TAY                         ; B397
    LDA B141_B458,Y             ; B398
    STA $03                     ; B39B
    LDA B141_B459,Y             ; B39D
    STA $02                     ; B3A0
    LDA CellColumn              ; B3A2
    ASL A                       ; B3A5
    ASL A                       ; B3A6
    CLC                         ; B3A7
    ADC $02                     ; B3A8
    STA $02                     ; B3AA
    LDA $03                     ; B3AC
    ADC #$00                    ; B3AE
    STA $03                     ; B3B0
    LDA #$88                    ; B3B2
    STA $04                     ; B3B4
    LDA #$0A                    ; B3B6
    STA $05                     ; B3B8
    LDA #$02                    ; B3BA
    STA $06                     ; B3BC
    LDA #$02                    ; B3BE
    STA $07                     ; B3C0
    JSR QueueScreenBlockX2      ; B3C2
    JSR WriteGridCell           ; B3C5
    RTS                         ; B3C8
DrawCellBlockA8C:
; the same with screen offset $0A8C
    LDA CellRow                 ; B3C9
    ASL A                       ; B3CC
    TAY                         ; B3CD
    LDA B141_B458,Y             ; B3CE
    STA $03                     ; B3D1
    LDA B141_B459,Y             ; B3D3
    STA $02                     ; B3D6
    LDA CellColumn              ; B3D8
    ASL A                       ; B3DB
    ASL A                       ; B3DC
    CLC                         ; B3DD
    ADC $02                     ; B3DE
    STA $02                     ; B3E0
    LDA $03                     ; B3E2
    ADC #$00                    ; B3E4
    STA $03                     ; B3E6
    LDA #$8C                    ; B3E8
    STA $04                     ; B3EA
    LDA #$0A                    ; B3EC
    STA $05                     ; B3EE
    LDA #$02                    ; B3F0
    STA $06                     ; B3F2
    LDA #$02                    ; B3F4
    STA $07                     ; B3F6
    JSR QueueScreenBlockX2      ; B3F8
    JSR WriteGridCell           ; B3FB
    RTS                         ; B3FE
ClearCellOrMarkLevelSpot:
; if the cursor $0574/$0573 is the level's spot from table $BF22 ($057C * 2): grid cell = $11 (WriteGridCell, not drawn); else DrawCellType1
    LDA LevelIndex              ; B3FF
    ASL A                       ; B402
    TAY                         ; B403
    LDA B141_BF22,Y             ; B404
    CMP CellColumn              ; B407
    BNE DrawCellType1           ; B40A
    LDA B141_BF23,Y             ; B40C
    CMP CellRow                 ; B40F
    BNE DrawCellType1           ; B412
    LDA #$11                    ; B414
    STA CellWrite               ; B416
    JSR WriteGridCell           ; B419
    RTS                         ; B41C
DrawCellType1:
; 2 x 2 block at screen offset $0A80 at row $0573, column $0574; WriteGridCell with 1
    LDA CellRow                 ; B41D
    ASL A                       ; B420
    TAY                         ; B421
    LDA B141_B458,Y             ; B422
    STA $03                     ; B425
    LDA B141_B459,Y             ; B427
    STA $02                     ; B42A
    LDA CellColumn              ; B42C
    ASL A                       ; B42F
    ASL A                       ; B430
    CLC                         ; B431
    ADC $02                     ; B432
    STA $02                     ; B434
    LDA $03                     ; B436
    ADC #$00                    ; B438
    STA $03                     ; B43A
    LDA #$80                    ; B43C
    STA $04                     ; B43E
    LDA #$0A                    ; B440
    STA $05                     ; B442
    LDA #$02                    ; B444
    STA $06                     ; B446
    LDA #$02                    ; B448
    STA $07                     ; B44A
    JSR QueueScreenBlockX2      ; B44C
    LDA #$01                    ; B44F
    STA CellWrite               ; B451
    JSR WriteGridCell           ; B454
    RTS                         ; B457
B141_B458:
; data region $283458-$283458 (unused): bank 141 $B458: high byte of the row-0 word of the row-address table $B458 (word per grid row, high byte first, row * $80), read by LDA $B458,Y at $B362, $B398, $B3CE and $B422 in the cell drawers with Y = CellRow * 2; the level grid only has rows 3-13 (see the note at $B459, which marks rows 0-2 as unused for that reason), so Y is at least 6 and this byte is never read; those four LDAs are the only instructions naming $B458; its only flag in the recordings is the discarded read after the RTS at $B457
    .byte $00
B141_B459:
; data region $283459-$28345D (unused): bank 141 $B459-$B45D: grid rows 0-2 of the row-address table $B458 (word per row, high byte first, row * $80), read by DrawCellBlockA84 and the other cell drawers ($B362/$B367, $B398/$B39D, $B3CE/$B3D3, $B422/$B427) with CellRow * 2; the level grid only has rows 3-13 (DrawLevelGridSlowly walks grid offsets $30-$DE), so these are never read ($B458 is marked read only by the dummy read after the RTS at $B457)
    .byte $00,$00,$80,$01,$00,$01,$80,$02,$00,$02,$80,$03,$00
; data region $283466-$283473 (table): bank 141 $B466-$B473: grid rows 7-13 of the row-address table $B458 (see $283459), read with CellRow * 2 by the same cell drawers; the recordings only drew cells in rows 3-6 through them
    .byte $03,$80,$04,$00,$04,$80,$05,$00,$05,$80,$06,$00,$06,$80
; data region $283474-$283477 (unused): bank 141 $B474-$B477: rows 14 and 15 of the row-address table $B458, past the last grid row 13 (see $283459); never read
    .byte $07,$00,$07,$80
ReadNearCell:
; grid cell at the cursor $0571 (row) / $0572 (column) into $0586
    LDA ProbeRow                ; B478
    STA CellRow                 ; B47B
    LDA ProbeColumn             ; B47E
    STA CellColumn              ; B481
    JSR ReadGridCell            ; B484
    LDA CellValue               ; B487
    STA NearCell                ; B48A
    RTS                         ; B48D
ReadFarCellResetCursor:
; grid cell at the cursor into $0587, then the cursor back to the player cell $057A/$057B
    LDA ProbeRow                ; B48E
    STA CellRow                 ; B491
    LDA ProbeColumn             ; B494
    STA CellColumn              ; B497
    JSR ReadGridCell            ; B49A
    LDA CellValue               ; B49D
    STA FarCell                 ; B4A0
    LDA PlayerRow               ; B4A3
    STA ProbeRow                ; B4A6
    LDA PlayerColumn            ; B4A9
    STA ProbeColumn             ; B4AC
    RTS                         ; B4AF
ReadGridCell:
; $0577 = grid cell $0600 + row $0573 * 16 + column $0574
    LDA CellRow                 ; B4B0
    BEQ B141_B4CC               ; B4B3
    LDA GridOffset              ; B4B5
    CLC                         ; B4B8
    ADC #$10                    ; B4B9
    STA GridOffset              ; B4BB
    LDA GridOffset+1            ; B4BE
    ADC #$00                    ; B4C1
    STA GridOffset+1            ; B4C3
    DEC CellRow                 ; B4C6
    JMP ReadGridCell            ; B4C9
B141_B4CC:
    LDA GridOffset              ; B4CC
    CLC                         ; B4CF
    ADC CellColumn              ; B4D0
    STA GridOffset              ; B4D3
    LDA GridOffset+1            ; B4D6
    ADC #$00                    ; B4D9
    STA GridOffset+1            ; B4DB
    LDA GridOffset              ; B4DE
    CLC                         ; B4E1
    ADC #$00                    ; B4E2
    STA $00                     ; B4E4
    LDA GridOffset+1            ; B4E6
    ADC #$06                    ; B4E9
    STA $01                     ; B4EB
    LDY #$00                    ; B4ED
    LDA ($00),Y                 ; B4EF
    STA CellValue               ; B4F1
    LDA #$00                    ; B4F4
    STA GridOffset+1            ; B4F6
    STA GridOffset              ; B4F9
    RTS                         ; B4FC
ReadCellsAbovePlayer:
; Up in the player handler: cursor 2 rows up (also into $0593/$0592), ReadFarCellResetCursor; 1 row up, ReadNearCell
    DEC ProbeRow                ; B4FD
    DEC ProbeRow                ; B500
    LDA ProbeRow                ; B503
    STA TargetRow               ; B506
    LDA ProbeColumn             ; B509
    STA TargetColumn            ; B50C
    JSR ReadFarCellResetCursor  ; B50F
    DEC ProbeRow                ; B512
    JSR ReadNearCell            ; B515
    RTS                         ; B518
ReadCellsBelowPlayer:
; Down: the same 2 and 1 rows down
    INC ProbeRow                ; B519
    INC ProbeRow                ; B51C
    LDA ProbeRow                ; B51F
    STA TargetRow               ; B522
    LDA ProbeColumn             ; B525
    STA TargetColumn            ; B528
    JSR ReadFarCellResetCursor  ; B52B
    INC ProbeRow                ; B52E
    JSR ReadNearCell            ; B531
    RTS                         ; B534
ReadCellsLeftOfPlayer:
; Left: the same 2 and 1 columns left
    DEC ProbeColumn             ; B535
    DEC ProbeColumn             ; B538
    LDA ProbeRow                ; B53B
    STA TargetRow               ; B53E
    LDA ProbeColumn             ; B541
    STA TargetColumn            ; B544
    JSR ReadFarCellResetCursor  ; B547
    DEC ProbeColumn             ; B54A
    JSR ReadNearCell            ; B54D
    RTS                         ; B550
ReadCellsRightOfPlayer:
; Right: the same 2 and 1 columns right
    INC ProbeColumn             ; B551
    INC ProbeColumn             ; B554
    LDA ProbeRow                ; B557
    STA TargetRow               ; B55A
    LDA ProbeColumn             ; B55D
    STA TargetColumn            ; B560
    JSR ReadFarCellResetCursor  ; B563
    INC ProbeColumn             ; B566
    JSR ReadNearCell            ; B569
    RTS                         ; B56C
StartPlayerStepUp:
; step counter $0578 = 0, direction $0579 = 8, player row $057A - 1
    LDA #$00                    ; B56D
    STA PlayerStepCount         ; B56F
    LDA #$08                    ; B572
    STA PlayerStepDir           ; B574
    DEC PlayerRow               ; B577
    RTS                         ; B57A
StartPlayerStepDown:
; $0578 = 0, $0579 = 4, player row $057A + 1
    LDA #$00                    ; B57B
    STA PlayerStepCount         ; B57D
    LDA #$04                    ; B580
    STA PlayerStepDir           ; B582
    INC PlayerRow               ; B585
    RTS                         ; B588
StartPlayerStepLeft:
; $0578 = 0, $0579 = 2, player column $057B - 1
    LDA #$00                    ; B589
    STA PlayerStepCount         ; B58B
    LDA #$02                    ; B58E
    STA PlayerStepDir           ; B590
    DEC PlayerColumn            ; B593
    RTS                         ; B596
StartPlayerStepRight:
; $0578 = 0, $0579 = 1, player column $057B + 1
    LDA #$00                    ; B597
    STA PlayerStepCount         ; B599
    LDA #$01                    ; B59C
    STA PlayerStepDir           ; B59E
    INC PlayerColumn            ; B5A1
    RTS                         ; B5A4
StartTypeCStepUp:
; type C object: step counter $05CA = 0, direction $05CB = 8, grid row $05C7 - 1
    LDA #$00                    ; B5A5
    STA TypeCStepCount          ; B5A7
    LDA #$08                    ; B5AA
    STA TypeCStepDir            ; B5AC
    DEC TypeCRow                ; B5AF
    RTS                         ; B5B2
StartTypeCStepDown:
; $05CA = 0, $05CB = 4, row $05C7 + 1
    LDA #$00                    ; B5B3
    STA TypeCStepCount          ; B5B5
    LDA #$04                    ; B5B8
    STA TypeCStepDir            ; B5BA
    INC TypeCRow                ; B5BD
    RTS                         ; B5C0
StartTypeCStepLeft:
; $05CA = 0, $05CB = 2, column $05C6 - 1
    LDA #$00                    ; B5C1
    STA TypeCStepCount          ; B5C3
    LDA #$02                    ; B5C6
    STA TypeCStepDir            ; B5C8
    DEC TypeCColumn             ; B5CB
    RTS                         ; B5CE
StartTypeCStepRight:
; $05CA = 0, $05CB = 1, column $05C6 + 1
    LDA #$00                    ; B5CF
    STA TypeCStepCount          ; B5D1
    LDA #$01                    ; B5D4
    STA TypeCStepDir            ; B5D6
    INC TypeCColumn             ; B5D9
    RTS                         ; B5DC
StopObject:
; StopObjectY and StopObjectX
    JSR StopObjectY             ; B5DD
    JSR StopObjectX             ; B5E0
    RTS                         ; B5E3
B141_B5E4:
    LDA PlayerStepCount         ; B5E4
    CMP #$0D                    ; B5E7
    BNE B141_B65E               ; B5E9
    LDA PlayerPushing           ; B5EB
    BEQ B141_B65E               ; B5EE
    LDA PlayerRow               ; B5F0
    STA CellRow                 ; B5F3
    LDA PlayerColumn            ; B5F6
    STA CellColumn              ; B5F9
    JSR DrawCellType1           ; B5FC
    LDA TargetRow               ; B5FF
    STA CellRow                 ; B602
    LDA TargetColumn            ; B605
    STA CellColumn              ; B608
    LDA NearCell                ; B60B
    AND #$0F                    ; B60E
    CMP #$03                    ; B610
    BNE B141_B620               ; B612
    LDA NearCell                ; B614
    STA CellWrite               ; B617
    JSR DrawCellBlockA84        ; B61A
    JMP B141_B65E               ; B61D
B141_B620:
    LDA NearCell                ; B620
    AND #$0F                    ; B623
    CMP #$04                    ; B625
    BNE B141_B635               ; B627
    LDA NearCell                ; B629
    STA CellWrite               ; B62C
    JSR DrawCellBlockA88        ; B62F
    JMP B141_B65E               ; B632
B141_B635:
    LDA NearCell                ; B635
    STA CellWrite               ; B638
    JSR DrawCellBlockA8C        ; B63B
    JMP B141_B65E               ; B63E
ContinuePlayerStep:
; player handler ($A03E) while the step counter $0578 < $0F: at step 8 or $0D redraws passed cells (DrawCellType1 and the $0A84/$0A88/$0A8C blocks), then by direction $0579 step + 1 and SetPlayerMovingUp/Down/Left/Right
    LDA PlayerStepCount         ; B641
    CMP #$08                    ; B644
    BNE B141_B5E4               ; B646
    LDA NearCell                ; B648
    CMP #$02                    ; B64B
    BNE B141_B65E               ; B64D
    LDA PlayerRow               ; B64F
    STA CellRow                 ; B652
    LDA PlayerColumn            ; B655
    STA CellColumn              ; B658
    JSR DrawCellType1           ; B65B
B141_B65E:
    LDA PlayerStepDir           ; B65E
    AND #$08                    ; B661
    BEQ B141_B66B               ; B663
    INC PlayerStepCount         ; B665
    JMP SetPlayerMovingUp       ; B668
B141_B66B:
    LDA PlayerStepDir           ; B66B
    AND #$04                    ; B66E
    BEQ B141_B678               ; B670
    INC PlayerStepCount         ; B672
    JMP SetPlayerMovingDown     ; B675
B141_B678:
    LDA PlayerStepDir           ; B678
    AND #$02                    ; B67B
    BEQ B141_B685               ; B67D
    INC PlayerStepCount         ; B67F
    JMP SetPlayerMovingLeft     ; B682
B141_B685:
    LDA PlayerStepDir           ; B685
    AND #$01                    ; B688
    BEQ B141_B692               ; B68A
    INC PlayerStepCount         ; B68C
    JMP SetPlayerMovingRight    ; B68F
B141_B692:
    RTS                         ; B692
B141_B693:
    RTS                         ; B693
CheckPlayerHitObject:
; on a hit ($0B0C bit 6) by hit class 2, 3, 4, 6 or 9: $05B4 = 1 (life lost), sound $13; by class 5 (if $05CD = 0): $05A7 = 1 (level done), sound $12, ClearAllObjects
    LDA ObjHitBy,X              ; B694
    AND #$40                    ; B697
    BEQ B141_B693               ; B699
    LDA ObjHitBy,X              ; B69B
    AND #$3F                    ; B69E
    TAY                         ; B6A0
    LDA ObjHitClass,Y           ; B6A1
    AND #$0F                    ; B6A4
    CMP #$04                    ; B6A6
    BEQ B141_B6BE               ; B6A8
    CMP #$06                    ; B6AA
    BEQ B141_B6BE               ; B6AC
    CMP #$05                    ; B6AE
    BEQ B141_B6C9               ; B6B0
    CMP #$02                    ; B6B2
    BEQ B141_B6BE               ; B6B4
    CMP #$03                    ; B6B6
    BEQ B141_B6BE               ; B6B8
    CMP #$09                    ; B6BA
    BNE B141_B693               ; B6BC
B141_B6BE:
    LDA #$01                    ; B6BE
    STA LifeLost                ; B6C0
    LDA #$13                    ; B6C3
    STA SndRequest              ; B6C5
    RTS                         ; B6C8
B141_B6C9:
    LDA LevelNoExitCheck        ; B6C9
    BNE B141_B6E2               ; B6CC
    LDA #$01                    ; B6CE
    STA LevelDone               ; B6D0
    LDA #$12                    ; B6D3
    STA SndRequest              ; B6D5
    JSR ClearAllObjects         ; B6D8
    LDA LevelIndex              ; B6DB
    CMP #$0B                    ; B6DE
    BCC B141_B6E3               ; B6E0
B141_B6E2:
    RTS                         ; B6E2
B141_B6E3:
; data region $2836E3-$2836E6 (code): code that decoded code at $B6E0 (bank 141) branches, falls or calls into; not decoded by disasm.py
    JSR DrawLevelClearBlock     ; B6E3
    RTS                         ; B6E6
B141_B6E7:
    RTS                         ; B6E7
CheckPlayerHitClass6:
; on a hit by hit class 6 only: $05B4 = 1, sound $13
    LDA ObjHitBy,X              ; B6E8
    AND #$40                    ; B6EB
    BEQ B141_B6E7               ; B6ED
    LDA ObjHitBy,X              ; B6EF
    AND #$3F                    ; B6F2
    TAY                         ; B6F4
    LDA ObjHitClass,Y           ; B6F5
    AND #$0F                    ; B6F8
    CMP #$06                    ; B6FA
    BNE B141_B6E7               ; B6FC
    LDA #$01                    ; B6FE
    STA LifeLost                ; B700
    LDA #$13                    ; B703
    STA SndRequest              ; B705
    RTS                         ; B708
CountOpenCellsBelowType1:
; while the player moves ($0579) and is not right below: cells of value 1 under column $057F, row $0580 counted into $058A, 16 px each into $058B
    LDA PlayerStepDir           ; B709
    BEQ B141_B75D               ; B70C
    LDA Type1Column             ; B70E
    CMP PlayerColumn            ; B711
    BNE B141_B721               ; B714
    LDA Type1Row                ; B716
    CLC                         ; B719
    ADC #$01                    ; B71A
    CMP PlayerRow               ; B71C
    BEQ B141_B75D               ; B71F
B141_B721:
    LDA #$00                    ; B721
    STA Type1FallCells          ; B723
    STA Type1FallPixels         ; B726
    LDA Type1Column             ; B729
    STA ScanColumn              ; B72C
    LDA Type1Row                ; B72F
    STA ScanRow                 ; B732
B141_B735:
    INC ScanRow                 ; B735
    LDA ScanColumn              ; B738
    STA CellColumn              ; B73B
    LDA ScanRow                 ; B73E
    STA CellRow                 ; B741
    JSR ReadGridCell            ; B744
    LDA CellValue               ; B747
    CMP #$01                    ; B74A
    BNE B141_B75D               ; B74C
    INC Type1FallCells          ; B74E
    LDA Type1FallPixels         ; B751
    CLC                         ; B754
    ADC #$10                    ; B755
    STA Type1FallPixels         ; B757
    JMP B141_B735               ; B75A
B141_B75D:
    RTS                         ; B75D
CountOpenCellsBelowType2:
; the same for $0595/$0596 into $059B/$059C (no player-moving test)
    LDA Type2Column             ; B75E
    CMP PlayerColumn            ; B761
    BNE B141_B771               ; B764
    LDA Type2Row                ; B766
    CLC                         ; B769
    ADC #$01                    ; B76A
    CMP PlayerRow               ; B76C
    BEQ B141_B7AD               ; B76F
B141_B771:
    LDA #$00                    ; B771
    STA Type2FallCells          ; B773
    STA Type2FallPixels         ; B776
    LDA Type2Column             ; B779
    STA ScanColumn              ; B77C
    LDA Type2Row                ; B77F
    STA ScanRow                 ; B782
B141_B785:
    INC ScanRow                 ; B785
    LDA ScanColumn              ; B788
    STA CellColumn              ; B78B
    LDA ScanRow                 ; B78E
    STA CellRow                 ; B791
    JSR ReadGridCell            ; B794
    LDA CellValue               ; B797
    CMP #$01                    ; B79A
    BNE B141_B7AD               ; B79C
    INC Type2FallCells          ; B79E
    LDA Type2FallPixels         ; B7A1
    CLC                         ; B7A4
    ADC #$10                    ; B7A5
    STA Type2FallPixels         ; B7A7
    JMP B141_B785               ; B7AA
B141_B7AD:
    RTS                         ; B7AD
CountOpenCellsBelowType3:
; the same for $0597/$0598 into $059D/$059E
    LDA Type3Column             ; B7AE
    CMP PlayerColumn            ; B7B1
    BNE B141_B7C1               ; B7B4
    LDA Type3Row                ; B7B6
    CLC                         ; B7B9
    ADC #$01                    ; B7BA
    CMP PlayerRow               ; B7BC
    BEQ B141_B7FD               ; B7BF
B141_B7C1:
    LDA #$00                    ; B7C1
    STA Type3FallCells          ; B7C3
    STA Type3FallPixels         ; B7C6
    LDA Type3Column             ; B7C9
    STA ScanColumn              ; B7CC
    LDA Type3Row                ; B7CF
    STA ScanRow                 ; B7D2
B141_B7D5:
    INC ScanRow                 ; B7D5
    LDA ScanColumn              ; B7D8
    STA CellColumn              ; B7DB
    LDA ScanRow                 ; B7DE
    STA CellRow                 ; B7E1
    JSR ReadGridCell            ; B7E4
    LDA CellValue               ; B7E7
    CMP #$01                    ; B7EA
    BNE B141_B7FD               ; B7EC
    INC Type3FallCells          ; B7EE
    LDA Type3FallPixels         ; B7F1
    CLC                         ; B7F4
    ADC #$10                    ; B7F5
    STA Type3FallPixels         ; B7F7
    JMP B141_B7D5               ; B7FA
B141_B7FD:
    RTS                         ; B7FD
CountOpenCellsBelowType4:
; the same for $0599/$059A into $059F/$05A0
    LDA Type4Column             ; B7FE
    CMP PlayerColumn            ; B801
    BNE B141_B811               ; B804
    LDA Type4Row                ; B806
    CLC                         ; B809
    ADC #$01                    ; B80A
    CMP PlayerRow               ; B80C
    BEQ B141_B84D               ; B80F
B141_B811:
    LDA #$00                    ; B811
    STA Type4FallCells          ; B813
    STA Type4FallPixels         ; B816
    LDA Type4Column             ; B819
    STA ScanColumn              ; B81C
    LDA Type4Row                ; B81F
    STA ScanRow                 ; B822
B141_B825:
    INC ScanRow                 ; B825
    LDA ScanColumn              ; B828
    STA CellColumn              ; B82B
    LDA ScanRow                 ; B82E
    STA CellRow                 ; B831
    JSR ReadGridCell            ; B834
    LDA CellValue               ; B837
    CMP #$01                    ; B83A
    BNE B141_B84D               ; B83C
    INC Type4FallCells          ; B83E
    LDA Type4FallPixels         ; B841
    CLC                         ; B844
    ADC #$10                    ; B845
    STA Type4FallPixels         ; B847
    JMP B141_B825               ; B84A
B141_B84D:
    RTS                         ; B84D
WriteGridCell:
; grid cell $0600 + row $0573 * 16 + column $0574 = $0594
    LDA CellRow                 ; B84E
    BEQ B141_B86A               ; B851
    LDA GridOffset              ; B853
    CLC                         ; B856
    ADC #$10                    ; B857
    STA GridOffset              ; B859
    LDA GridOffset+1            ; B85C
    ADC #$00                    ; B85F
    STA GridOffset+1            ; B861
    DEC CellRow                 ; B864
    JMP WriteGridCell           ; B867
B141_B86A:
    LDA GridOffset              ; B86A
    CLC                         ; B86D
    ADC CellColumn              ; B86E
    STA GridOffset              ; B871
    LDA GridOffset+1            ; B874
    ADC #$00                    ; B877
    STA GridOffset+1            ; B879
    LDA GridOffset              ; B87C
    CLC                         ; B87F
    ADC #$00                    ; B880
    STA $00                     ; B882
    LDA GridOffset+1            ; B884
    ADC #$06                    ; B887
    STA $01                     ; B889
    LDY #$00                    ; B88B
    LDA CellWrite               ; B88D
    STA ($00),Y                 ; B890
    LDA #$00                    ; B892
    STA GridOffset+1            ; B894
    STA GridOffset              ; B897
    RTS                         ; B89A
CountOpenCellsBelowType5:
; while the player moves: cells of value 1 or $11 under $058C/$058D counted into $058E/$058F
    LDA PlayerStepDir           ; B89B
    BEQ B141_B8F3               ; B89E
    LDA Type5Column             ; B8A0
    CMP PlayerColumn            ; B8A3
    BNE B141_B8B3               ; B8A6
    LDA Type5Row                ; B8A8
    CLC                         ; B8AB
    ADC #$01                    ; B8AC
    CMP PlayerRow               ; B8AE
    BEQ B141_B8F4               ; B8B1
B141_B8B3:
    LDA #$00                    ; B8B3
    STA Type5FallCells          ; B8B5
    STA Type5FallPixels         ; B8B8
    LDA Type5Column             ; B8BB
    STA ScanColumn              ; B8BE
    LDA Type5Row                ; B8C1
    STA ScanRow                 ; B8C4
B141_B8C7:
    INC ScanRow                 ; B8C7
    LDA ScanColumn              ; B8CA
    STA CellColumn              ; B8CD
    LDA ScanRow                 ; B8D0
    STA CellRow                 ; B8D3
    JSR ReadGridCell            ; B8D6
    LDA CellValue               ; B8D9
    CMP #$01                    ; B8DC
    BEQ B141_B8E4               ; B8DE
    CMP #$11                    ; B8E0
    BNE B141_B8F3               ; B8E2
B141_B8E4:
    INC Type5FallCells          ; B8E4
    LDA Type5FallPixels         ; B8E7
    CLC                         ; B8EA
    ADC #$10                    ; B8EB
    STA Type5FallPixels         ; B8ED
    JMP B141_B8C7               ; B8F0
B141_B8F3:
    RTS                         ; B8F3
B141_B8F4:
    LDA #$00                    ; B8F4
    STA Type5FallCells          ; B8F6
    RTS                         ; B8F9
CountOpenCellsBelowType6:
; cells of value 1 or $11 under $05A8/$05A9 into $05AA/$05AB
    LDA Type6Column             ; B8FA
    CMP PlayerColumn            ; B8FD
    BNE B141_B90D               ; B900
    LDA Type6Row                ; B902
    CLC                         ; B905
    ADC #$01                    ; B906
    CMP PlayerRow               ; B908
    BEQ B141_B94E               ; B90B
B141_B90D:
    LDA #$00                    ; B90D
    STA Type6FallCells          ; B90F
    STA Type6FallPixels         ; B912
    LDA Type6Column             ; B915
    STA ScanColumn              ; B918
    LDA Type6Row                ; B91B
    STA ScanRow                 ; B91E
B141_B921:
    INC ScanRow                 ; B921
    LDA ScanColumn              ; B924
    STA CellColumn              ; B927
    LDA ScanRow                 ; B92A
    STA CellRow                 ; B92D
    JSR ReadGridCell            ; B930
    LDA CellValue               ; B933
    CMP #$01                    ; B936
    BEQ B141_B93E               ; B938
    CMP #$11                    ; B93A
    BNE B141_B94D               ; B93C
B141_B93E:
    INC Type6FallCells          ; B93E
    LDA Type6FallPixels         ; B941
    CLC                         ; B944
    ADC #$10                    ; B945
    STA Type6FallPixels         ; B947
    JMP B141_B921               ; B94A
B141_B94D:
    RTS                         ; B94D
B141_B94E:
    LDA #$00                    ; B94E
    STA Type6FallCells          ; B950
    RTS                         ; B953
CountOpenCellsBelowType7:
; cells of value 1 or $11 under $05AC/$05AD into $05AE/$05AF
    LDA Type7Column             ; B954
    CMP PlayerColumn            ; B957
    BNE B141_B967               ; B95A
    LDA Type7Row                ; B95C
    CLC                         ; B95F
    ADC #$01                    ; B960
    CMP PlayerRow               ; B962
    BEQ B141_B9A8               ; B965
B141_B967:
    LDA #$00                    ; B967
    STA Type7FallCells          ; B969
    STA Type7FallPixels         ; B96C
    LDA Type7Column             ; B96F
    STA ScanColumn              ; B972
    LDA Type7Row                ; B975
    STA ScanRow                 ; B978
B141_B97B:
    INC ScanRow                 ; B97B
    LDA ScanColumn              ; B97E
    STA CellColumn              ; B981
    LDA ScanRow                 ; B984
    STA CellRow                 ; B987
    JSR ReadGridCell            ; B98A
    LDA CellValue               ; B98D
    CMP #$01                    ; B990
    BEQ B141_B998               ; B992
    CMP #$11                    ; B994
    BNE B141_B9A7               ; B996
B141_B998:
    INC Type7FallCells          ; B998
    LDA Type7FallPixels         ; B99B
    CLC                         ; B99E
    ADC #$10                    ; B99F
    STA Type7FallPixels         ; B9A1
    JMP B141_B97B               ; B9A4
B141_B9A7:
    RTS                         ; B9A7
B141_B9A8:
    LDA #$00                    ; B9A8
    STA Type7FallCells          ; B9AA
    RTS                         ; B9AD
CountOpenCellsBelowType8:
; cells of value 1 or $11 under $05B0/$05B1 into $05B2/$05B3
    LDA Type8Column             ; B9AE
    CMP PlayerColumn            ; B9B1
    BNE B141_B9C1               ; B9B4
    LDA Type8Row                ; B9B6
    CLC                         ; B9B9
    ADC #$01                    ; B9BA
    CMP PlayerRow               ; B9BC
    BEQ B141_BA02               ; B9BF
B141_B9C1:
    LDA #$00                    ; B9C1
    STA Type8FallCells          ; B9C3
    STA Type8FallPixels         ; B9C6
    LDA Type8Column             ; B9C9
    STA ScanColumn              ; B9CC
    LDA Type8Row                ; B9CF
    STA ScanRow                 ; B9D2
B141_B9D5:
    INC ScanRow                 ; B9D5
    LDA ScanColumn              ; B9D8
    STA CellColumn              ; B9DB
    LDA ScanRow                 ; B9DE
    STA CellRow                 ; B9E1
    JSR ReadGridCell            ; B9E4
    LDA CellValue               ; B9E7
    CMP #$01                    ; B9EA
    BEQ B141_B9F2               ; B9EC
    CMP #$11                    ; B9EE
    BNE B141_BA01               ; B9F0
B141_B9F2:
    INC Type8FallCells          ; B9F2
    LDA Type8FallPixels         ; B9F5
    CLC                         ; B9F8
    ADC #$10                    ; B9F9
    STA Type8FallPixels         ; B9FB
    JMP B141_B9D5               ; B9FE
B141_BA01:
    RTS                         ; BA01
B141_BA02:
    LDA #$00                    ; BA02
    STA Type8FallCells          ; BA04
    RTS                         ; BA07
B141_BA08:
    RTS                         ; BA08
CheckHitClearSideCells:
; when $05D0/$05D1 say so or object X is hit by class 2, 3 or 9: its grid cell from Y/X; the cells left and right that are not 0, 1 or $11 cleared (ClearSideCell); AddScore100, DrawScoreCopy, action 2
    LDA SideClearMode           ; BA09
    BNE B141_BA16               ; BA0C
    LDA HitCause                ; BA0E
    BNE B141_BA3B               ; BA11
    JMP B141_BA1D               ; BA13
B141_BA16:
    LDA HitCause                ; BA16
    CMP #$02                    ; BA19
    BEQ B141_BA3B               ; BA1B
B141_BA1D:
    LDA ObjHitBy,X              ; BA1D
    AND #$40                    ; BA20
    BEQ B141_BA08               ; BA22
    LDA ObjHitBy,X              ; BA24
    AND #$3F                    ; BA27
    TAY                         ; BA29
    LDA ObjHitClass,Y           ; BA2A
    AND #$0F                    ; BA2D
    CMP #$02                    ; BA2F
    BEQ B141_BA3B               ; BA31
    CMP #$09                    ; BA33
    BEQ B141_BA3B               ; BA35
    CMP #$03                    ; BA37
    BNE B141_BA08               ; BA39
B141_BA3B:
    LDA ObjYLo,X                ; BA3B
    AND #$F0                    ; BA3E
    LSR A                       ; BA40
    LSR A                       ; BA41
    LSR A                       ; BA42
    LSR A                       ; BA43
    STA SideCellRow             ; BA44
    STA CellRow                 ; BA47
    LDA ObjXLo,X                ; BA4A
    AND #$F0                    ; BA4D
    LSR A                       ; BA4F
    LSR A                       ; BA50
    LSR A                       ; BA51
    LSR A                       ; BA52
    STA SideCellColumn          ; BA53
    INC SideCellColumn          ; BA56
    LDA SideCellColumn          ; BA59
    STA CellColumn              ; BA5C
    LDA SideCellRow             ; BA5F
    STA CellRow                 ; BA62
    JSR ReadGridCell            ; BA65
    LDA CellValue               ; BA68
    CMP #$11                    ; BA6B
    BEQ B141_BAAB               ; BA6D
    LDA CellValue               ; BA6F
    CMP #$00                    ; BA72
    BEQ B141_BA7F               ; BA74
    AND #$0F                    ; BA76
    CMP #$01                    ; BA78
    BEQ B141_BA7F               ; BA7A
    JSR ClearSideCell           ; BA7C
B141_BA7F:
    DEC SideCellColumn          ; BA7F
    DEC SideCellColumn          ; BA82
    LDA SideCellColumn          ; BA85
    STA CellColumn              ; BA88
    LDA SideCellRow             ; BA8B
    STA CellRow                 ; BA8E
    JSR ReadGridCell            ; BA91
    LDA CellValue               ; BA94
    CMP #$11                    ; BA97
    BEQ B141_BAAB               ; BA99
    LDA CellValue               ; BA9B
    CMP #$00                    ; BA9E
    BEQ B141_BAAB               ; BAA0
    AND #$0F                    ; BAA2
    CMP #$01                    ; BAA4
    BEQ B141_BAAB               ; BAA6
    JSR ClearSideCell           ; BAA8
B141_BAAB:
    JSR AddScore100             ; BAAB
    JSR DrawScoreCopy           ; BAAE
    LDA #$02                    ; BAB1
    JSR SetObjectAction         ; BAB3
    RTS                         ; BAB6
ClearSideCell:
; grid cell at column $05B5, row $05B6 = 1 (WriteGridCell), then DrawCellType1 there
    LDA SideCellColumn          ; BAB7
    STA CellColumn              ; BABA
    LDA SideCellRow             ; BABD
    STA CellRow                 ; BAC0
    LDA #$01                    ; BAC3
    STA CellWrite               ; BAC5
    JSR WriteGridCell           ; BAC8
    LDA SideCellColumn          ; BACB
    STA CellColumn              ; BACE
    LDA SideCellRow             ; BAD1
    STA CellRow                 ; BAD4
    JSR DrawCellType1           ; BAD7
    RTS                         ; BADA
RecordCellTypeAndClear:
; cell $0577 with low nibble 6/3/4 kept in $05CC/$05D2/$05D4; then DrawCellType1 at column $05C3, row $05C4
    LDA CellValue               ; BADB
    AND #$0F                    ; BADE
    CMP #$06                    ; BAE0
    BNE B141_BAEA               ; BAE2
    LDA CellValue               ; BAE4
    STA CellTypeFound6          ; BAE7
B141_BAEA:
    LDA CellValue               ; BAEA
    AND #$0F                    ; BAED
    CMP #$03                    ; BAEF
    BNE B141_BAF9               ; BAF1
    LDA CellValue               ; BAF3
    STA CellTypeFound3          ; BAF6
B141_BAF9:
    LDA CellValue               ; BAF9
    AND #$0F                    ; BAFC
    CMP #$04                    ; BAFE
; data region $283B00-$283B00 (code): bank 141 $BB00: opcode byte of BNE $BB08 at $BB00, the instruction after the decoded CMP #$04 at $BAFE, which falls into it (the rest is noted at $BB01); not executed in the recordings: $BB00 is flagged only by the discarded read of the page-crossing branch at $BB8D
    BNE B141_BB08               ; BB00
    LDA CellValue               ; BB02
    STA CellTypeFound4          ; BB05
B141_BB08:
    LDA TargetCellColumn        ; BB08
    STA CellColumn              ; BB0B
    LDA TargetCellRow           ; BB0E
    STA CellRow                 ; BB11
    JSR DrawCellType1           ; BB14
    RTS                         ; BB17
CheckPlayerAtTargetCell:
; $05B4 = 1 (life lost) if the cell $05C3/$05C4 is the player's cell $057B/$057A
    LDA TargetCellColumn        ; BB18
    CMP PlayerColumn            ; BB1B
    BNE B141_BB2D               ; BB1E
    LDA TargetCellRow           ; BB20
    CMP PlayerRow               ; BB23
    BNE B141_BB2D               ; BB26
    LDA #$01                    ; BB28
    STA LifeLost                ; BB2A
B141_BB2D:
    RTS                         ; BB2D
CheckFallingObjectHit:
; hit by class 4 or 6: B3FF, $05D0 = 1 or 2, action 2; hit by class 1 (the player) while it steps up or down ($0579 8/4): $05B4 = 1, action 2
    LDA ObjHitBy,X              ; BB2E
    AND #$40                    ; BB31
    BEQ B141_BB87               ; BB33
    LDA ObjHitBy,X              ; BB35
    AND #$3F                    ; BB38
    TAY                         ; BB3A
    LDA ObjHitClass,Y           ; BB3B
    AND #$0F                    ; BB3E
    CMP #$04                    ; BB40
    BEQ B141_BB56               ; BB42
    CMP #$06                    ; BB44
    BNE B141_BB64               ; BB46
    JSR ClearCellOrMarkLevelSpot; BB48
    LDA #$02                    ; BB4B
    STA HitCause                ; BB4D
    LDA #$02                    ; BB50
    JSR SetObjectAction         ; BB52
    RTS                         ; BB55
B141_BB56:
    JSR ClearCellOrMarkLevelSpot; BB56
    LDA #$01                    ; BB59
    STA HitCause                ; BB5B
    LDA #$02                    ; BB5E
    JSR SetObjectAction         ; BB60
    RTS                         ; BB63
B141_BB64:
    CMP #$01                    ; BB64
    BNE B141_BB87               ; BB66
    LDA PlayerStepDir           ; BB68
    CMP #$08                    ; BB6B
    BEQ B141_BB73               ; BB6D
    CMP #$04                    ; BB6F
    BNE B141_BB87               ; BB71
B141_BB73:
    LDA #$01                    ; BB73
    STA LifeLost                ; BB75
    LDA #$02                    ; BB78
    STA ObjAction,X             ; BB7A
    LDA ObjConvert,X            ; BB7D
    AND #$8F                    ; BB80
    ORA #$B0                    ; BB82
    STA ObjConvert,X            ; BB84
B141_BB87:
    RTS                         ; BB87
CheckPlayerTouchOpensCell:
; when hit by class 1 (the player): the level's cell from table $BC01 drawn and written as 1, the object's own cell written as 1, sound $15, action 1
    LDA ObjHitBy,X              ; BB88
    AND #$40                    ; BB8B
    BEQ B141_BC00               ; BB8D
    LDA ObjHitBy,X              ; BB8F
    AND #$3F                    ; BB92
    TAY                         ; BB94
    LDA ObjHitClass,Y           ; BB95
    AND #$0F                    ; BB98
    CMP #$01                    ; BB9A
    BNE B141_BC00               ; BB9C
    LDA LevelIndex              ; BB9E
    ASL A                       ; BBA1
    TAY                         ; BBA2
    LDA B141_BC01,Y             ; BBA3
    STA CellColumn              ; BBA6
    LDA B141_BC02,Y             ; BBA9
    STA CellRow                 ; BBAC
    JSR DrawCellType1           ; BBAF
    LDA LevelIndex              ; BBB2
    ASL A                       ; BBB5
    TAY                         ; BBB6
    LDA B141_BC01,Y             ; BBB7
    STA CellColumn              ; BBBA
    LDA B141_BC02,Y             ; BBBD
    STA CellRow                 ; BBC0
    LDA #$01                    ; BBC3
    STA CellWrite               ; BBC5
    JSR WriteGridCell           ; BBC8
    LDA ObjYLo,X                ; BBCB
    AND #$F0                    ; BBCE
    LSR A                       ; BBD0
    LSR A                       ; BBD1
    LSR A                       ; BBD2
    LSR A                       ; BBD3
    STA CellRow                 ; BBD4
    LDA ObjXLo,X                ; BBD7
    AND #$F0                    ; BBDA
    LSR A                       ; BBDC
    LSR A                       ; BBDD
    LSR A                       ; BBDE
    LSR A                       ; BBDF
    STA CellColumn              ; BBE0
    LDA #$01                    ; BBE3
    STA CellWrite               ; BBE5
    JSR WriteGridCell           ; BBE8
    LDA #$15                    ; BBEB
    STA SndRequest              ; BBED
    LDA #$01                    ; BBF0
    STA ObjAction,X             ; BBF2
    LDA ObjConvert,X            ; BBF5
    AND #$8F                    ; BBF8
    ORA #$B0                    ; BBFA
    STA ObjConvert,X            ; BBFC
    RTS                         ; BBFF
B141_BC00:
    RTS                         ; BC00
B141_BC01:
; data region $283C01-$283C01 (unused): bank 141 $BC01: column byte of the level-0 entry of the cell table $BC01 (column, row per level), read by LDA $BC01,Y at $BBA3 and $BBB7 in CheckPlayerTouchOpensCell with Y = LevelIndex * 2; LevelIndex ($057C) is set to 1 (LDA #$01 / STA $057C at $A054 in bank 143) and only increased (INC $057C at $B4B2, its only other store), so Y is at least 2 and entry 0 is never read (its row byte $BC02 is noted as unused for the same reason); its only flag in the recordings is the discarded read after the RTS at $BC00
    .byte $00
B141_BC02:
; data region $283C02-$283C02 (unused): bank 141 $BC02: the row byte of the level-0 entry of the cell table $BC01 (column, row per level), read by CheckPlayerTouchOpensCell at $BBA3/$BBA9/$BBB7/$BBBD with LevelIndex * 2; levels run 1-10 (INC $057C at $B4B2, CMP #$0B at $A107), so entry 0 is never read ($BC01 is marked read only by the dummy read after the RTS at $BC00)
    .byte $00
; data region $283C03-$283C05 (table): bank 141 $BC03-$BC05: level 1 and the column of level 2 of the cell table $BC01 (see $283C02), read by CheckPlayerTouchOpensCell with LevelIndex * 2 when the player touches the object (the path at $BB9E never ran in the recordings)
    .byte $00,$00,$00
; data region $283C06-$283C06 (table): bank 141 $BC06: row byte of the level-2 entry of the cell table $BC01 (column, row per level; the entry is $BC05/$BC06), read by LDA $BC02,Y at $BBA9 and $BBBD in CheckPlayerTouchOpensCell with Y = LevelIndex * 2 = 4; LevelIndex runs 1-10, and the rest of levels 1-10 is noted at $BC03 and $BC07; the path at $BB9E did not run in the recordings, and its only flag in the recordings is the discarded read of the page-crossing branch at $BCF5
    .byte $00
; data region $283C07-$283C16 (table): bank 141 $BC07-$BC16: levels 3-10 of the cell table $BC01 (see $283C02/$283C03); $BC06 is identified
    .byte $00,$00,$03,$0C,$08,$0B,$06,$03,$00,$00,$0E,$04,$06,$08,$00,$00
CountOpenCellsBelowTypeD:
; cells of value 1 under $05B7/$05B8 into $05B9/$05BA
    LDA TypeDColumn             ; BC17
    CMP PlayerColumn            ; BC1A
    BNE B141_BC2A               ; BC1D
    LDA TypeDRow                ; BC1F
    CLC                         ; BC22
    ADC #$01                    ; BC23
    CMP PlayerRow               ; BC25
    BEQ B141_BC66               ; BC28
B141_BC2A:
    LDA #$00                    ; BC2A
    STA TypeDFallCells          ; BC2C
    STA TypeDFallPixels         ; BC2F
    LDA TypeDColumn             ; BC32
    STA ScanColumn              ; BC35
    LDA TypeDRow                ; BC38
    STA ScanRow                 ; BC3B
B141_BC3E:
    INC ScanRow                 ; BC3E
    LDA ScanColumn              ; BC41
    STA CellColumn              ; BC44
    LDA ScanRow                 ; BC47
    STA CellRow                 ; BC4A
    JSR ReadGridCell            ; BC4D
    LDA CellValue               ; BC50
    CMP #$01                    ; BC53
    BNE B141_BC66               ; BC55
    INC TypeDFallCells          ; BC57
    LDA TypeDFallPixels         ; BC5A
    CLC                         ; BC5D
    ADC #$10                    ; BC5E
    STA TypeDFallPixels         ; BC60
    JMP B141_BC3E               ; BC63
B141_BC66:
    RTS                         ; BC66
CountOpenCellsBelowTypeE:
; cells of value 1 under $05BB/$05BC into $05BD/$05BE
    LDA TypeEColumn             ; BC67
    CMP PlayerColumn            ; BC6A
    BNE B141_BC7A               ; BC6D
    LDA TypeERow                ; BC6F
    CLC                         ; BC72
    ADC #$01                    ; BC73
    CMP PlayerRow               ; BC75
    BEQ B141_BCB6               ; BC78
B141_BC7A:
    LDA #$00                    ; BC7A
    STA TypeEFallCells          ; BC7C
    STA TypeEFallPixels         ; BC7F
    LDA TypeEColumn             ; BC82
    STA ScanColumn              ; BC85
    LDA TypeERow                ; BC88
    STA ScanRow                 ; BC8B
B141_BC8E:
    INC ScanRow                 ; BC8E
    LDA ScanColumn              ; BC91
    STA CellColumn              ; BC94
    LDA ScanRow                 ; BC97
    STA CellRow                 ; BC9A
    JSR ReadGridCell            ; BC9D
    LDA CellValue               ; BCA0
    CMP #$01                    ; BCA3
    BNE B141_BCB6               ; BCA5
    INC TypeEFallCells          ; BCA7
    LDA TypeEFallPixels         ; BCAA
    CLC                         ; BCAD
    ADC #$10                    ; BCAE
    STA TypeEFallPixels         ; BCB0
    JMP B141_BC8E               ; BCB3
B141_BCB6:
    RTS                         ; BCB6
CountOpenCellsBelowTypeF:
; cells of value 1 under $05BF/$05C0 into $05C1/$05C2
    LDA TypeFColumn             ; BCB7
    CMP PlayerColumn            ; BCBA
    BNE B141_BCCA               ; BCBD
    LDA TypeFRow                ; BCBF
    CLC                         ; BCC2
    ADC #$01                    ; BCC3
    CMP PlayerRow               ; BCC5
    BEQ B141_BD06               ; BCC8
B141_BCCA:
    LDA #$00                    ; BCCA
    STA TypeFFallCells          ; BCCC
    STA TypeFFallPixels         ; BCCF
    LDA TypeFColumn             ; BCD2
    STA ScanColumn              ; BCD5
    LDA TypeFRow                ; BCD8
    STA ScanRow                 ; BCDB
B141_BCDE:
    INC ScanRow                 ; BCDE
    LDA ScanColumn              ; BCE1
    STA CellColumn              ; BCE4
    LDA ScanRow                 ; BCE7
    STA CellRow                 ; BCEA
    JSR ReadGridCell            ; BCED
    LDA CellValue               ; BCF0
    CMP #$01                    ; BCF3
    BNE B141_BD06               ; BCF5
    INC TypeFFallCells          ; BCF7
    LDA TypeFFallPixels         ; BCFA
    CLC                         ; BCFD
    ADC #$10                    ; BCFE
    STA TypeFFallPixels         ; BD00
    JMP B141_BCDE               ; BD03
B141_BD06:
    RTS                         ; BD06
ClearCellsAroundTarget:
; for the cells right, left, below and above $05C3/$05C4: CheckPlayerAtTargetCell, and RecordCellTypeAndClear unless the cell is 0, 1 or $11
    INC TargetCellColumn        ; BD07
    LDA TargetCellColumn        ; BD0A
    STA CellColumn              ; BD0D
    LDA TargetCellRow           ; BD10
    STA CellRow                 ; BD13
    JSR CheckPlayerAtTargetCell ; BD16
    JSR ReadGridCell            ; BD19
    LDA CellValue               ; BD1C
    CMP #$11                    ; BD1F
    BEQ B141_BD33               ; BD21
    LDA CellValue               ; BD23
    CMP #$00                    ; BD26
    BEQ B141_BD33               ; BD28
    AND #$0F                    ; BD2A
    CMP #$01                    ; BD2C
    BEQ B141_BD33               ; BD2E
    JSR RecordCellTypeAndClear  ; BD30
B141_BD33:
    DEC TargetCellColumn        ; BD33
    DEC TargetCellColumn        ; BD36
    LDA TargetCellColumn        ; BD39
    STA CellColumn              ; BD3C
    LDA TargetCellRow           ; BD3F
    STA CellRow                 ; BD42
    JSR CheckPlayerAtTargetCell ; BD45
    JSR ReadGridCell            ; BD48
    LDA CellValue               ; BD4B
    CMP #$11                    ; BD4E
    BEQ B141_BD62               ; BD50
    LDA CellValue               ; BD52
    CMP #$00                    ; BD55
    BEQ B141_BD62               ; BD57
    AND #$0F                    ; BD59
    CMP #$01                    ; BD5B
    BEQ B141_BD62               ; BD5D
    JSR RecordCellTypeAndClear  ; BD5F
B141_BD62:
    INC TargetCellColumn        ; BD62
    INC TargetCellRow           ; BD65
    LDA TargetCellRow           ; BD68
    STA CellRow                 ; BD6B
    LDA TargetCellColumn        ; BD6E
    STA CellColumn              ; BD71
    JSR CheckPlayerAtTargetCell ; BD74
    JSR ReadGridCell            ; BD77
    LDA CellValue               ; BD7A
    CMP #$11                    ; BD7D
    BEQ B141_BD91               ; BD7F
    LDA CellValue               ; BD81
    CMP #$00                    ; BD84
    BEQ B141_BD91               ; BD86
    AND #$0F                    ; BD88
    CMP #$01                    ; BD8A
    BEQ B141_BD91               ; BD8C
    JSR RecordCellTypeAndClear  ; BD8E
B141_BD91:
    DEC TargetCellRow           ; BD91
    DEC TargetCellRow           ; BD94
    LDA TargetCellRow           ; BD97
    STA CellRow                 ; BD9A
    LDA TargetCellColumn        ; BD9D
    STA CellColumn              ; BDA0
    JSR CheckPlayerAtTargetCell ; BDA3
    JSR ReadGridCell            ; BDA6
    LDA CellValue               ; BDA9
    CMP #$11                    ; BDAC
    BEQ B141_BDC0               ; BDAE
    LDA CellValue               ; BDB0
    CMP #$00                    ; BDB3
    BEQ B141_BDC0               ; BDB5
    AND #$0F                    ; BDB7
    CMP #$01                    ; BDB9
    BEQ B141_BDC0               ; BDBB
    JSR RecordCellTypeAndClear  ; BDBD
B141_BDC0:
    RTS                         ; BDC0
AddScore100:
; score digit $05A4 + 1 with carry into $05A3; at 9999 all four digits $05A3-$05A6 = 9
    LDA ScoreDigits+1           ; BDC1
    CMP #$09                    ; BDC4
    BCS B141_BDCC               ; BDC6
    INC ScoreDigits+1           ; BDC8
    RTS                         ; BDCB
B141_BDCC:
    LDA ScoreDigits             ; BDCC
    CMP #$09                    ; BDCF
    BCS B141_BDDC               ; BDD1
    LDA #$00                    ; BDD3
    STA ScoreDigits+1           ; BDD5
    INC ScoreDigits             ; BDD8
    RTS                         ; BDDB
B141_BDDC:
    LDA #$09                    ; BDDC
    STA ScoreDigits             ; BDDE
    STA ScoreDigits+1           ; BDE1
    STA ScoreDigits+2           ; BDE4
    STA ScoreDigits+3           ; BDE7
    RTS                         ; BDEA
DrawScoreCopy:
; score digits $05A3-$05A6 at nametable offsets $A6/$A8/$AA/$AC with QueueDigit1x2Copy (a second copy of DrawScore in this bank)
    LDA ScoreDigits             ; BDEB
    ASL A                       ; BDEE
    TAY                         ; BDEF
    LDA #$A6                    ; BDF0
    STA $02                     ; BDF2
    LDA #$00                    ; BDF4
    STA $03                     ; BDF6
    JSR QueueDigit1x2Copy       ; BDF8
    LDA ScoreDigits+1           ; BDFB
    ASL A                       ; BDFE
    TAY                         ; BDFF
    LDA #$A8                    ; BE00
    STA $02                     ; BE02
    LDA #$00                    ; BE04
    STA $03                     ; BE06
    JSR QueueDigit1x2Copy       ; BE08
    LDA ScoreDigits+2           ; BE0B
    ASL A                       ; BE0E
    TAY                         ; BE0F
    LDA #$AA                    ; BE10
    STA $02                     ; BE12
    LDA #$00                    ; BE14
    STA $03                     ; BE16
    JSR QueueDigit1x2Copy       ; BE18
    LDA ScoreDigits+3           ; BE1B
    ASL A                       ; BE1E
    TAY                         ; BE1F
    LDA #$AC                    ; BE20
    STA $02                     ; BE22
    LDA #$00                    ; BE24
    STA $03                     ; BE26
    JSR QueueDigit1x2Copy       ; BE28
    RTS                         ; BE2B
QueueDigit1x2Copy:
; 1 x 2 block from the table $BE42 by Y, QueueScreenBlockX2 at ($02) (copy of QueueDigit1x2)
    LDA B141_BE42,Y             ; BE2C
    STA $04                     ; BE2F
    LDA B141_BE43,Y             ; BE31
    STA $05                     ; BE34
    LDA #$01                    ; BE36
    STA $06                     ; BE38
    LDA #$02                    ; BE3A
    STA $07                     ; BE3C
    JSR QueueScreenBlockX2      ; BE3E
    RTS                         ; BE41
B141_BE42:
; data region $283E42-$283E55 (table): bank 141: digit tile words at $BE42 for digits 0-9 (10 words), read by QueueDigit1x2Copy $BE2C/$BE31 with the score digit * 2 from DrawScoreCopy ($BAAE)
    .byte $00
B141_BE43:
    .byte $0A,$02,$0A,$04,$0A,$06,$0A,$08,$0A,$0A,$0A,$0C,$0A,$0E,$0A,$10
    .byte $0A,$12,$0A
HideObject:
; object X to Y 0, X 0 with hit class 0 (action 2 of object types 1 and 2)
; data region $283E56-$283E63 (code): bank 141: object handler code from $A350, the handler word of the action record at $A346, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA #$00                    ; BE56
    STA ObjYLo,X                ; BE58
    STA ObjXLo,X                ; BE5B
    LDA #$00                    ; BE5E
    STA ObjHitClass,X           ; BE60
    RTS                         ; BE63
B141_BE64:
    LDA #$00                    ; BE64
    STA TypeDtoFBelow           ; BE66
    RTS                         ; BE69
CheckCellBelowIsTypeDtoF:
; row $0573 + 1; if the cell $0577 has low nibble 6: $05C5 = 1, and cell $06/$16/$26 picks the position of object type D/E/F into $05C3/$05C4 for BD07
    INC CellRow                 ; BE6A
    LDA CellValue               ; BE6D
    AND #$0F                    ; BE70
    CMP #$06                    ; BE72
    BNE B141_BE64               ; BE74
    LDA #$01                    ; BE76
    STA TypeDtoFBelow           ; BE78
    LDA CellValue               ; BE7B
    STA CellTypeFound6          ; BE7E
    JSR ReadGridCell            ; BE81
    LDA CellValue               ; BE84
    CMP #$06                    ; BE87
    BNE B141_BE9B               ; BE89
    LDA TypeDRow                ; BE8B
    STA TargetCellRow           ; BE8E
    LDA TypeDColumn             ; BE91
    STA TargetCellColumn        ; BE94
    JSR ClearCellsAroundTarget  ; BE97
    RTS                         ; BE9A
B141_BE9B:
    CMP #$16                    ; BE9B
    BNE B141_BEAF               ; BE9D
    LDA TypeERow                ; BE9F
    STA TargetCellRow           ; BEA2
    LDA TypeEColumn             ; BEA5
    STA TargetCellColumn        ; BEA8
    JSR ClearCellsAroundTarget  ; BEAB
    RTS                         ; BEAE
B141_BEAF:
    CMP #$26                    ; BEAF
    BNE B141_BE64               ; BEB1
    LDA TypeFRow                ; BEB3
    STA TargetCellRow           ; BEB6
    LDA TypeFColumn             ; BEB9
    STA TargetCellColumn        ; BEBC
    JSR ClearCellsAroundTarget  ; BEBF
    RTS                         ; BEC2
ChooseTypeCChaseDirection:
; direction $05CB toward the player: 2 (left) or 1 (right) by column $05C6 against $057B; same column: ChooseTypeCVerticalDirection
    LDA TypeCColumn             ; BEC3
    CMP PlayerColumn            ; BEC6
    BEQ ChooseTypeCVerticalDirection; BEC9
    BCC B141_BED3               ; BECB
    LDA #$02                    ; BECD
    STA TypeCStepDir            ; BECF
    RTS                         ; BED2
B141_BED3:
    LDA #$01                    ; BED3
    STA TypeCStepDir            ; BED5
    RTS                         ; BED8
ChooseTypeCVerticalDirection:
; direction $05CB = 8 (up) if row $05C7 >= player row $057A, else 4 (down)
    LDA TypeCRow                ; BED9
    CMP PlayerRow               ; BEDC
    BCC B141_BEE7               ; BEDF
    LDA #$08                    ; BEE1
    STA TypeCStepDir            ; BEE3
    RTS                         ; BEE6
B141_BEE7:
    LDA #$04                    ; BEE7
    STA TypeCStepDir            ; BEE9
    RTS                         ; BEEC
ContinueTypeCStep:
; type C handler ($AD69) while its step counter $05CA < $1F: by direction $05CB step + 1 and SetTypeCMovingUp/Down/Left/Right
    LDA TypeCStepDir            ; BEED
    AND #$08                    ; BEF0
    BEQ B141_BEFA               ; BEF2
    INC TypeCStepCount          ; BEF4
    JMP SetTypeCMovingUp        ; BEF7
B141_BEFA:
    LDA TypeCStepDir            ; BEFA
    AND #$04                    ; BEFD
    BEQ B141_BF07               ; BEFF
    INC TypeCStepCount          ; BF01
    JMP SetTypeCMovingDown      ; BF04
B141_BF07:
    LDA TypeCStepDir            ; BF07
    AND #$02                    ; BF0A
    BEQ B141_BF14               ; BF0C
    INC TypeCStepCount          ; BF0E
    JMP SetTypeCMovingLeft      ; BF11
B141_BF14:
    LDA TypeCStepDir            ; BF14
    AND #$01                    ; BF17
    BEQ B141_BF21               ; BF19
    INC TypeCStepCount          ; BF1B
    JMP SetTypeCMovingRight     ; BF1E
B141_BF21:
    RTS                         ; BF21
B141_BF22:
; data region $283F22-$283F23 (unused): bank 141 $BF22-$BF23: the level-0 entry of the target-cell table $BF22 (column, row per level), read at $B30B/$B311, $B404/$B40C and $A90A/$A912 with LevelIndex * 2; levels run 1-10, so entry 0 is never read (levels 1-10 at $BF24-$BF37 are identified)
    .byte $00
B141_BF23:
    .byte $00
; data region $283F24-$283F37 (table): bank 141: target cell (column, row) per level at $BF22, word per level, read at $B30B/$B311 and $B404/$B40C with the level $057C * 2; levels run 1-10 (INC $057C at $B4B2, CMP #$0B), so $BF24-$BF37
    .byte $0C,$09,$0B,$0D,$0E,$08,$01,$0D,$01,$0D,$0C,$0D,$0B,$0D,$0D,$0D
    .byte $0C,$0A,$06,$0D
SetObjectAction:
; A into the action $081A,X, conversion requested (EVTConvert bit 7)
    STA ObjAction,X             ; BF38
    LDA ObjConvert,X            ; BF3B
    AND #$8F                    ; BF3E
    ORA #$80                    ; BF40
    STA ObjConvert,X            ; BF42
    RTS                         ; BF45
PlaceObjectAtCell:
; object X: X = column $0592 * 16 + 8, Y = row $0593 * 16 + 8
    LDA TargetColumn            ; BF46
    ASL A                       ; BF49
    ASL A                       ; BF4A
    ASL A                       ; BF4B
    ASL A                       ; BF4C
    CLC                         ; BF4D
    ADC #$08                    ; BF4E
    STA ObjXLo,X                ; BF50
    LDA TargetRow               ; BF53
    ASL A                       ; BF56
    ASL A                       ; BF57
    ASL A                       ; BF58
    ASL A                       ; BF59
    CLC                         ; BF5A
    ADC #$08                    ; BF5B
    STA ObjYLo,X                ; BF5D
    RTS                         ; BF60
DrawLevelClearBlock:
; 6 x 2 block from screen offset $0B00 at nametable $03DA (where DrawGameEndBlock draws the other one); after a level below $0B is done
; data region $283F61-$283F61 (code): bank 141 $BF61: opcode byte of LDA #$00 at $BF61, the first instruction of the routine $BF61 (the rest is noted at $BF62), called by JSR $BF61 at $B6E3 (code noted at $B6E3, reached by the decoded BCC at $B6E0); not executed in the recordings: $BF61 is flagged only by the discarded read after the RTS at $BF60
    LDA #$00                    ; BF61
    STA $04                     ; BF63
    LDA #$0B                    ; BF65
    STA $05                     ; BF67
    LDA #$DA                    ; BF69
    STA $02                     ; BF6B
    LDA #$03                    ; BF6D
    STA $03                     ; BF6F
    LDA #$06                    ; BF71
    STA $06                     ; BF73
    LDA #$02                    ; BF75
    STA $07                     ; BF77
    JSR QueueScreenBlockX2      ; BF79
    RTS                         ; BF7C
StopObjectSaveTypeCCell:
; StopObject, then the type C grid row/column $05C7/$05C6 saved in $05C9/$05C8
    JSR StopObject              ; BF7D
    LDA TypeCRow                ; BF80
    STA TypeCSavedRow           ; BF83
    LDA TypeCColumn             ; BF86
    STA TypeCSavedColumn        ; BF89
    RTS                         ; BF8C
LoadSavedTypeCCell:
; cell cursor row $0573 / column $0574 = the saved $05C9/$05C8
    LDA TypeCSavedRow           ; BF8D
    STA CellRow                 ; BF90
    LDA TypeCSavedColumn        ; BF93
    STA CellColumn              ; BF96
    RTS                         ; BF99
; data region $283F9A-$283F9A (unused): bank 141 $BF9A: first byte of the $00 fill $BF9A-$BFFF after the last routine of the bank (STA $0574 / RTS, the RTS at $BF99); the fill is noted at $BF9B; nothing can fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 140-147 gives $BF9A and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $BF99
    .byte $00
; data region $283F9B-$283FFF (other): bank 141 $BF9B-$BFFF: $00 fill to the end of the bank after the last routine (RTS at $BF99; the first $00, at $BF9A, has its own line)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
