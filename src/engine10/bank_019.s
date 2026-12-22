; Shared engine (10 games) -- bank $019, file $032000-$033FFF, CPU $A000-$BFFF
; code 2021 bytes, CPU data 3277, graphics 0, untouched 2978
.segment "BANK_019"

Bank019 = *                  ; bank start, for the .assert lines below
; data region $032000-$032000 (unused): bank number byte $09 at the start of bank 019 (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $09
    .assert * - Bank019 = SubGameObjectTypes - $A000, error, "SubGameObjectTypes must stay at $A001: code reads it there in every bank mapped at $A000 (data/banks)"
    .addr B019_A015             ; A001
    .addr B019_A354             ; A003
    .addr B019_A376             ; A005
    .addr B019_A3B0             ; A007
    .addr B019_A3FA             ; A009
    .addr B019_A432             ; A00B
    .addr B019_A468             ; A00D
    .addr B019_A4AB             ; A00F
    .addr B019_A4F4             ; A011
    .addr B019_A534             ; A013
B019_A015:
    .addr B019_A017             ; A015
B019_A017:
    .addr B019_A019             ; A017
B019_A019:
    .addr B019_A01D             ; A019
    .addr B019_A092             ; A01B
B019_A01D:
    .addr B019_A026             ; A01D
    .byte $10,$01,$00,$00,$00,$00,$0D
B019_A026:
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
B019_A092:
; data region $032092-$032092 (table): bank 019 $A092: low byte of the handler word $A09E at +0 of the action record $A092 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A01B of the action table, through type table word $A001, anim-set list word $A015 and action-table list word $A017); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A093, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A091
    .addr B019_A09E             ; A092
    .byte $10,$04,$00,$00,$00,$00,$0D,$0E,$0F,$10
B019_A09E:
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
PipelinesNextLevel:
; level $0648 below 3: + 1 and SetStateMajor $41; after the fourth level SetStateMajor $30 (end of the game); called when the level-clear object (type 4) has finished its animation
; data region $032135-$032135 (code): bank 019 $A135: opcode of LDA $0648, the first instruction of the subroutine $A135 called by JSR $A135 at $A41B (in the handler $A40C of type 4's action record $A400); the rest is the code region at $032136; its CPU-read flag alone is the discarded read after the RTS at $A134
    LDA $0648                   ; A135
    CMP #$03                    ; A138
    BCS B019_A148               ; A13A
    CLC                         ; A13C
    ADC #$01                    ; A13D
    STA $0648                   ; A13F
    LDA #$41                    ; A142
    JSR SetStateMajor           ; A144
    RTS                         ; A147
B019_A148:
    LDA #$30                    ; A148
    JSR SetStateMajor           ; A14A
    RTS                         ; A14D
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
; data region $0321B4-$0321B4 (unused): bank 019 $A1B4: opcode of LDA #$00, the first instruction of the routine $A1B4 whose remaining bytes are the unused region at $0321B5 (PipelinesSetAction with A = 0): no JSR/JMP operand, table word or lo/hi immediate pair in bank 019 or the fixed banks gives $A1B4; its CPU-read flag alone is the discarded read after the RTS at $A1B3
    .byte $A9
; data region $0321B5-$0321C3 (unused): bank 019 $A1B5-$A1C3: rest of the routine $A1B4 (LDA #$00 / STA $0408,X / LDA $04B8,X / AND #$8F / ORA #$80 / STA $04B8,X / RTS, the same as PipelinesSetAction $A164 with A = 0), which nothing calls: no operand, data word or lo/hi immediate pair in bank 019 gives $A1B4, and no recording executes it
    .byte $00,$9D,$08,$04,$BD,$B8,$04,$29,$8F,$09,$80,$9D,$B8,$04,$60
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
; data region $03223E-$03223E (unused): bank 019 $A23E: opcode of LDA $0438,X, the first instruction of the X-snap routine $A23E whose remaining bytes are the unused region at $03223F: no JSR/JMP operand, table word or lo/hi immediate pair in bank 019 or the fixed banks gives $A23E; its CPU-read flag alone is the discarded read after the RTS at $A23D
    .byte $BD
; data region $03223F-$0322C7 (unused): bank 019 $A23F-$A2C7: two routines that nothing calls, $A23E (LDA $0438,X / AND #$0F, then by the low nibble sets it to 3, $B, $B or $13 with carry into $0440,X: snaps the X position) and $A287 (the same on $0420,X with 4, $C, $C, 4: snaps the Y position), each ending in RTS; no operand, data word or lo/hi immediate pair in bank 019 gives $A23E, $A287 or their entry points, and no recording executes them
    .byte $38,$04,$29,$0F,$C9,$0F,$B0,$14,$C9,$0B,$B0,$24,$C9,$07,$B0,$2C
    .byte $BD,$38,$04,$29,$F0,$18,$69,$03,$9D,$38,$04,$60,$BD,$38,$04,$29
    .byte $F0,$18,$69,$13,$9D,$38,$04,$BD,$40,$04,$69,$00,$9D,$40,$04,$60
    .byte $BD,$38,$04,$29,$F0,$18,$69,$0B,$9D,$38,$04,$60,$BD,$38,$04,$29
    .byte $F0,$18,$69,$0B,$9D,$38,$04,$60,$BD,$20,$04,$29,$0F,$C9,$0C,$B0
    .byte $14,$C9,$08,$B0,$1C,$C9,$04,$B0,$24,$BD,$20,$04,$29,$F0,$18,$69
    .byte $04,$9D,$20,$04,$60,$BD,$20,$04,$29,$F0,$18,$69,$0C,$9D,$20,$04
    .byte $60,$BD,$20,$04,$29,$F0,$18,$69,$0C,$9D,$20,$04,$60,$BD,$20,$04
    .byte $29,$F0,$18,$69,$04,$9D,$20,$04,$60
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
B019_A354:
; data region $032354-$032354 (table): bank 019 $A354: low byte of word 0 ($A356) of the anim-set list $A354 of type 1 (type table word at $A003, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A355, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A353
    .addr B019_A356             ; A354
B019_A356:
    .addr B019_A358             ; A356
B019_A358:
    .addr B019_A35A             ; A358
B019_A35A:
    .addr B019_A363             ; A35A
    .byte $10,$01,$00,$00,$00,$00,$14
B019_A363:
    LDA ObjMoveMask,X           ; A363
    ORA #$80                    ; A366
    STA ObjMoveMask,X           ; A368
    LDA #$20                    ; A36B
    STA ObjDispY,X              ; A36D
    LDA #$18                    ; A370
    STA ObjDispX,X              ; A372
    RTS                         ; A375
B019_A376:
; data region $032376-$032376 (table): bank 019 $A376: low byte of word 0 ($A378) of the anim-set list $A376 of type 2 (type table word at $A005, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A377, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A375
    .addr B019_A378             ; A376
B019_A378:
    .addr B019_A37A             ; A378
B019_A37A:
    .addr B019_A37C             ; A37A
B019_A37C:
    .addr B019_A388             ; A37C
    .byte $20,$04,$00,$00,$00,$00,$16,$16,$16,$16
B019_A388:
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
B019_A3B0:
; data region $0323B0-$0323C1 (table): bank 019 $A3B0-$A3C1: the object data of Pipelines type 3 (type table word $A3B0 at $A007): anim-set list $A3B0 (word $A3B2), action-table list $A3B2 (word $A3B4), action table $A3B4 (word $A3B6) and the action record $A3B6-$A3C1 (handler $A3C2, $20 ticks, 4 frames, speeds 0, frames $17 x4), read by EVTCVTFun through LDA SubGameObjectTypes,Y at $E6D7 and the LDA ($02),Y / ($04),Y chain at $E702-$E73A like every other type; type 3 is spawned by PipelinesSpawnType3 $A8BA (LDA #$03 / STA ObjRecord), called at $A6C5 in PipelinesState6 (state $46, set at $A851); no recording reaches that state
    .addr B019_A3B2             ; A3B0
B019_A3B2:
    .addr B019_A3B4             ; A3B2
B019_A3B4:
    .addr B019_A3B6             ; A3B4
B019_A3B6:
    .addr B019_A3C2             ; A3B6
    .byte $20,$04,$00,$00,$00,$00,$17,$17,$17,$17
B019_A3C2:
; data region $0323C2-$0323F9 (code): bank 019 $A3C2-$A3F9: handler of Pipelines type 3 (handler word of the action record $A3B6, see $0323B0; EVTRunFun jumps to it through ObjHandlerLo/Hi): JSR $EB58 / BNE $A3E1 / TXA / PHA / JSR $EA61 / PLA / TAX / JSR $C356 / LDA $0641 / CMP #$01 / BEQ $A3F4 / DEC $0641 / LDA #$41 / JSR SetStateMajor / RTS; $A3E1 ORA #$80 into $04C8,X, $60 and $80 into $0448,X/$0450,X, RTS; $A3F4 LDA #$30 / JSR SetStateMajor / RTS; decodes cleanly from the handler word and each branch stays inside it; no recording runs it
    JSR CheckAnimLastTick       ; A3C2
    BNE B019_A3E1               ; A3C5
    TXA                         ; A3C7
    PHA                         ; A3C8
    JSR ClearAllObjects         ; A3C9
    PLA                         ; A3CC
    TAX                         ; A3CD
    JSR StopMusic               ; A3CE
    LDA $0641                   ; A3D1
    CMP #$01                    ; A3D4
    BEQ B019_A3F4               ; A3D6
    DEC $0641                   ; A3D8
    LDA #$41                    ; A3DB
    JSR SetStateMajor           ; A3DD
    RTS                         ; A3E0
B019_A3E1:
    LDA ObjMoveMask,X           ; A3E1
    ORA #$80                    ; A3E4
    STA ObjMoveMask,X           ; A3E6
    LDA #$60                    ; A3E9
    STA ObjDispY,X              ; A3EB
    LDA #$80                    ; A3EE
    STA ObjDispX,X              ; A3F0
    RTS                         ; A3F3
B019_A3F4:
    LDA #$30                    ; A3F4
    JSR SetStateMajor           ; A3F6
    RTS                         ; A3F9
B019_A3FA:
; data region $0323FA-$0323FF (table): bank 019 $A3FA-$A3FF: the pointer chain of Pipelines type 4 (type table word $A3FA at $A009): anim-set list $A3FA (word $A3FC), action-table list $A3FC (word $A3FE) and action table $A3FE (word $A400, the record whose handler is $A40C), read by EVTCVTFun through the LDA ($02),Y / ($04),Y chain at $E702-$E72E; type 4 is spawned by PipelinesSpawnType4 $A880 (LDA #$04 / STA ObjRecord), called at $A6B3 in PipelinesState5; no recording reaches that state
    .addr B019_A3FC             ; A3FA
B019_A3FC:
    .addr B019_A3FE             ; A3FC
B019_A3FE:
    .addr B019_A400             ; A3FE
B019_A400:
    .addr B019_A40C             ; A400
    .byte $20,$04,$00,$00,$00,$00,$19,$19,$19,$19
B019_A40C:
    JSR CheckAnimLastTick       ; A40C
    BNE B019_A41F               ; A40F
    TXA                         ; A411
    PHA                         ; A412
    JSR ClearAllObjects         ; A413
    PLA                         ; A416
    TAX                         ; A417
    JSR StopMusic               ; A418
    JSR PipelinesNextLevel      ; A41B
    RTS                         ; A41E
B019_A41F:
    LDA ObjMoveMask,X           ; A41F
    ORA #$80                    ; A422
    STA ObjMoveMask,X           ; A424
    LDA #$60                    ; A427
    STA ObjDispY,X              ; A429
    LDA #$80                    ; A42C
    STA ObjDispX,X              ; A42E
    RTS                         ; A431
B019_A432:
; data region $032432-$032432 (table): first byte of a data block right after an RTS: the word at file $03200B points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B019_A434             ; A432
B019_A434:
    .addr B019_A436             ; A434
B019_A436:
    .addr B019_A438             ; A436
B019_A438:
    .addr B019_A446             ; A438
    .byte $20,$06,$00,$00,$00,$00,$18,$FF,$18,$FF,$18,$FF
B019_A446:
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
; data region $032467-$032467 (unused): bank 019 $A467: a second RTS ($60) after the RTS at $A466, in front of the anim-set list $A468: no JSR/JMP operand, data word or lo/hi immediate pair in bank 019 or the fixed banks gives $A467 and code cannot run into it past the RTS at $A466
    .byte $60
B019_A468:
    .addr B019_A46A             ; A468
B019_A46A:
    .addr B019_A46C             ; A46A
B019_A46C:
    .addr B019_A46E             ; A46C
B019_A46E:
    .addr B019_A477             ; A46E
    .byte $10,$01,$00,$00,$00,$00,$11
B019_A477:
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
B019_A4AB:
; data region $0324AB-$0324AB (table): bank 019 $A4AB: low byte of word 0 ($A4AD) of the anim-set list $A4AB of type 7 (type table word at $A00F, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A4AC, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A4AA
    .addr B019_A4AD             ; A4AB
B019_A4AD:
    .addr B019_A4AF             ; A4AD
B019_A4AF:
    .addr B019_A4B1             ; A4AF
B019_A4B1:
    .addr B019_A4BA             ; A4B1
    .byte $10,$01,$00,$00,$00,$00,$12
B019_A4BA:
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
B019_A4F4:
; data region $0324F4-$0324F4 (table): first byte of a data block right after an RTS: the word at file $032011 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B019_A4F6             ; A4F4
B019_A4F6:
    .addr B019_A4F8             ; A4F6
B019_A4F8:
    .addr B019_A4FA             ; A4F8
B019_A4FA:
    .addr B019_A503             ; A4FA
    .byte $10,$01,$00,$00,$00,$00,$FF
B019_A503:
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
B019_A534:
; data region $032534-$032534 (table): bank 019 $A534: low byte of word 0 ($A536) of the anim-set list $A534 of type 9 (type table word at $A013, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A535, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A533
    .addr B019_A536             ; A534
B019_A536:
    .addr B019_A538             ; A536
B019_A538:
    .addr B019_A53A             ; A538
B019_A53A:
    .addr B019_A543             ; A53A
    .byte $80,$01,$00,$00,$00,$00,$1A
B019_A543:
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
; data region $032725-$032725 (table): bank 019 $A725: first of the $3C bytes $A725-$A760 that CopyMemory $E039 copies to $0605 (LDA #$25 / LDA #$A7 at $A709/$A70D into $04/$05, count $3C at $A719, LDA ($04),Y at $E03B with the pointer stepped): the Pipelines start values; a traced run of Pipelines reads it there
    .byte $C0,$05
    .addr B019_A755             ; A727
    .addr B019_A759             ; A729
    .byte $00,$00
    .addr B019_A75D             ; A72D
    .byte $08,$10,$08,$10,$08,$10,$08,$10,$13,$07,$F8,$F0,$07,$01,$F8,$F8
    .byte $07,$01,$F8,$00,$07,$01,$00,$F0,$08,$03,$00,$F8,$09,$03,$00,$00
    .byte $08,$03,$00,$08,$08,$03
B019_A755:
    .byte $0D,$08,$18,$17
B019_A759:
    .byte $0D,$16,$07,$20
B019_A75D:
    .byte $0D,$27,$20,$08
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
; data region $0327A3-$0327A3 (table): bank 019 $A7A3: entry 0 (tile $08, digit 0) of the Pipelines digit tile table $A7A3, read by LDA $A7A3,X at $A79F in PipelinesGetDigitTile with X = the digit in A; a traced run of Pipelines reads it there with X = 0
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
    LDA #$02                    ; A800
    STA $0646                   ; A802
; data region $032805-$032805 (code): bank 019 $A805-$A805: RTS ending LDA #$02 / STA $0646 at $A800, the target of BEQ $A800 at $A7F2 (timer $0642 at zero)
    RTS                         ; A805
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
; data region $0328F5-$0328F5 (table): bank 019 $A8F5: byte 0 of level 0 in the Pipelines player start table $A8F5 (4 bytes per level), read by LDA $A8F5,Y at $A8DD in PipelinesGetStartPos with Y = level $0648 * 4, stored to ObjRecord+4 (the other three by the LDAs at $A8E3/$A8E9/$A8EF after INY); a traced run of Pipelines reads it there with Y = 0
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
; data region $032923-$032923 (table): bank 019 $A923: byte 0 of level 0 in the type 6 spawn position table $A923 (4 bytes per level), read by LDA $A923,Y at $A90B in PipelinesGetType6Pos with Y = level $0648 * 4 (the other three at $A911/$A917/$A91D); a traced run of Pipelines reads it there with Y = 0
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
; data region $032951-$032951 (table): bank 019 $A951: byte 0 of level 0 in the type 7 spawn position table $A951 (4 bytes per level), read by LDA $A951,Y at $A939 in PipelinesGetType7Pos with Y = level $0648 * 4 (the other three at $A93F/$A945/$A94B); a traced run of Pipelines reads it there with Y = 0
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
; data region $03297F-$03297F (table): bank 019 $A97F: byte 0 of level 0 in the type 8 spawn position table $A97F (4 bytes per level), read by LDA $A97F,Y at $A967 in PipelinesGetType8Pos with Y = level $0648 * 4 (the other three at $A96D/$A973/$A979); a traced run of Pipelines reads it there with Y = 0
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
B019_A9DF:
; data region $0329DF-$0329DF (map): bank 019 $A9DF: byte 0 (MapHeight, value 4) of the Pipelines map header $A9DF, read by LDA ($00),Y with Y = 0 at $C677 in the map loader (into MapHeight; the pointer is bytes 2-3 of the map record, the word $A9DF at $C149); a traced run of Pipelines reads it there
    .byte $04,$02,$40,$00,$20,$00,$00,$04,$B6,$00
    .addr B019_B29B             ; A9E9
    .byte $AB,$BA
    .addr B019_BC86             ; A9ED
    .addr B019_AA37             ; A9EF
    .addr B019_AA3F             ; A9F1
    .byte $4F,$B2,$04,$02,$40,$00,$20,$00,$00,$04,$B6,$00,$9F,$B2,$AB,$BA
    .byte $96,$BC,$37,$AA,$43,$AA,$4F,$B2,$04,$02,$40,$00,$20,$00,$00,$04
    .byte $B6,$00,$A3,$B2,$AB,$BA,$A6,$BC,$37,$AA,$47,$AA,$4F,$B2,$04,$02
    .byte $40,$00,$20,$00,$00,$04,$B6,$00,$A7,$B2,$AB,$BA,$B6,$BC,$37,$AA
    .byte $4B,$AA,$4F,$B2
B019_AA37:
    .byte $0F
; data region $032A38-$032A38 (map): bank 019 $AA38-$AA38: entry 1 ($0F) of the screen-info table $AA37 of maps $0A-$0D (header +16), read by GetMapScreenInfo $CE86 at row * width + column for the screen in column 1 of screen row 0
    .byte $0F
; data region $032A39-$032A3E (unused): bank 019 $AA39-$AA3E: entries 2-7 ($0F) of the screen-info table $AA37 of maps $0A-$0D (header +16, 4 screens high and 2 wide), indexed by GetMapScreenInfo $CE86 at row * 2 + column: these are screen rows 1-3, which Pipelines never reaches (Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow))
    .byte $0F,$0F,$0F,$0F,$0F,$0F
B019_AA3F:
    .addr B019_AA4F             ; AA3F
    .addr B019_AB4F             ; AA41
    .addr B019_AC4F             ; AA43
    .addr B019_AD4F             ; AA45
    .addr B019_AE4F             ; AA47
    .addr B019_AF4F             ; AA49
    .addr B019_B04F             ; AA4B
; data region $032A4D-$032A4E (map): bank 019 $AA4D-$AA4E: entry 1 ($B14F) of the collision-screen table $AA4B of map $0D (header +18), read by GetMapCollision $EE56/$EE5B for points in screen column 1
    .addr B019_B14F             ; AA4D
B019_AA4F:
; data region $032A4F-$032A60 (map): bank 019 $AA4F-$AA60: cells (rows 0-1) of collision screen 0 ($AA4F, 16 rows of 16 bytes) of map $0A, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA3F (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$01,$02,$02,$02,$02,$02,$03,$02,$04,$00,$00,$00,$00,$00
    .byte $00,$00,$05,$06,$07,$07,$07,$07,$07,$08,$09,$00,$00,$01,$02,$02
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$05,$09,$00,$00,$05,$06,$07
    .byte $00,$00,$0A,$09,$00,$00,$00,$00,$00,$05,$0B,$00,$00,$05,$09,$00
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$05,$09,$00,$00,$05,$09,$00
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$05,$09,$00,$00,$05,$09,$00
    .byte $01,$02,$0C,$0D,$02,$02,$02,$02,$02,$0C,$0D,$02,$02,$0C,$0D,$03
    .byte $0E,$07,$08,$06,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$0A,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$05,$0D,$02,$02,$02,$02,$02,$02,$03,$02,$02,$02,$02,$02
    .byte $00,$00,$0E,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$0F
; data region $032B2E-$032B4E (map): bank 019 $AB2E-$AB4E: cells (rows 13-15) of collision screen 0 ($AA4F, 16 rows of 16 bytes) of map $0A, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA3F (header +18) points here
    .byte $07,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00
B019_AB4F:
; data region $032B4F-$032B6E (map): bank 019 $AB4F-$AB6E: cells (rows 0-1) of collision screen 1 ($AB4F, 16 rows of 16 bytes) of map $0A, screen column 1: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA41 (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$03,$02,$02,$02,$02,$02,$04,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $07,$07,$07,$07,$07,$07,$08,$09,$00,$00,$00,$01,$02,$03,$02,$02
    .byte $00,$00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$05,$06,$07,$07,$07
    .byte $00,$00,$00,$00,$00,$00,$05,$0B,$00,$00,$00,$05,$09,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$05,$09,$00,$00,$00
    .byte $02,$04,$00,$00,$00,$00,$05,$09,$00,$00,$00,$05,$09,$00,$00,$00
    .byte $08,$09,$00,$00,$00,$00,$05,$09,$00,$00,$00,$05,$09,$00,$00,$00
    .byte $05,$0D,$02,$02,$02,$02,$0C,$0D,$02,$03,$02,$0C,$09,$00,$00,$00
    .byte $05,$06,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$10,$00,$00,$00
    .byte $05,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $0C,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $07,$10
; data region $032C21-$032C4E (map): bank 019 $AC21-$AC4E: cells (rows 13-15) of collision screen 1 ($AB4F, 16 rows of 16 bytes) of map $0A, screen column 1: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA41 (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B019_AC4F:
; data region $032C4F-$032C60 (map): bank 019 $AC4F-$AC60: cells (rows 0-1) of collision screen 2 ($AC4F, 16 rows of 16 bytes) of map $0B, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA43 (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$01,$02,$02,$02,$02,$02,$02,$02,$04,$00,$00,$00,$00,$00
    .byte $00,$00,$05,$06,$0F,$07,$07,$07,$07,$08,$09,$00,$00,$00,$01,$02
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$05,$06
    .byte $01,$02,$0C,$0D,$03,$02,$04,$00,$00,$05,$0B,$00,$00,$00,$05,$09
    .byte $0E,$07,$07,$07,$07,$08,$09,$00,$00,$05,$09,$00,$00,$00,$05,$0B
    .byte $00,$00,$00,$00,$00,$05,$09,$00,$00,$05,$09,$00,$00,$00,$05,$09
    .byte $00,$00,$00,$00,$00,$05,$0D,$02,$02,$0C,$0D,$03,$02,$02,$0C,$0D
    .byte $00,$00,$00,$00,$00,$05,$06,$07,$07,$07,$07,$07,$07,$07,$08,$06
    .byte $00,$00,$00,$00,$00,$0A,$09,$00,$00,$00,$00,$00,$00,$00,$0A,$09
    .byte $00,$01,$02,$02,$02,$0C,$09,$00,$00,$00,$00,$00,$00,$00,$05,$09
    .byte $00,$05,$06,$07,$07,$07,$10
; data region $032D06-$032D4E (map): bank 019 $AD06-$AD4E: cells (rows 11-15) of collision screen 2 ($AC4F, 16 rows of 16 bytes) of map $0B, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA43 (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$05,$09,$00,$05,$0D,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$03,$02,$0C,$0D,$00,$0E,$0F,$07,$07,$07,$07
    .byte $07,$07,$07,$07,$07,$07,$07,$07,$07,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
B019_AD4F:
; data region $032D4F-$032E00 (map): bank 019 $AD4F-$AE00: cells (rows 0-11) of collision screen 3 ($AD4F, 16 rows of 16 bytes) of map $0B, screen column 1: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA45 (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$02,$02,$02,$03,$02,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $07,$07,$07,$07,$07,$08,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$00,$01,$02,$03,$02,$02
    .byte $00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$00,$05,$06,$07,$07,$07
    .byte $02,$02,$02,$02,$02,$0C,$0D,$02,$03,$02,$02,$0C,$09,$00,$00,$00
    .byte $07,$0F,$07,$07,$07,$08,$06,$07,$07,$07,$07,$08,$09,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$00,$05,$0B,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$05,$09,$00,$00,$00,$00,$05,$09,$00,$00,$00
    .byte $00,$00,$00
; data region $032E02-$032E4E (map): bank 019 $AE02-$AE4E: cells (rows 11-15) of collision screen 3 ($AD4F, 16 rows of 16 bytes) of map $0B, screen column 1: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA45 (header +18) points here
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$05,$09,$00,$00,$00,$02,$02,$02
    .byte $02,$02,$0C,$0D,$02,$03,$02,$02,$0C,$09,$00,$00,$00,$07,$07,$07
    .byte $07,$0F,$07,$07,$07,$07,$07,$07,$07,$10,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B019_AE4F:
; data region $032E4F-$032E60 (map): bank 019 $AE4F-$AE60: cells (rows 0-1) of collision screen 4 ($AE4F, 16 rows of 16 bytes) of map $0C, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA47 (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$01,$02,$02,$02,$02,$02,$02,$04,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$05,$06,$07,$07,$11,$07,$08,$09,$00,$00,$01,$02,$02,$02
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$05,$09,$00,$00,$05,$06,$07,$07
    .byte $00,$00,$0A,$09,$00,$00,$00,$00,$05,$0B,$00,$00,$0A,$09,$00,$00
    .byte $01,$02,$0C,$0D,$02,$02,$04,$00,$05,$09,$00,$00,$05,$09,$00,$00
    .byte $0E,$07,$08,$06,$07,$08,$09,$00,$05,$09,$00,$00,$05,$09,$00,$00
    .byte $00,$00,$05,$0B,$00,$05,$09,$00,$05,$09,$00,$00,$05,$0B,$00,$00
    .byte $00,$00,$05,$09,$00,$05,$0D,$03,$0C,$0D,$02,$02,$0C,$0D,$02,$02
    .byte $00,$00,$05,$09,$00,$0E,$07,$07,$07,$07,$07,$11,$07,$07,$07,$08
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05
    .byte $00,$00,$0A
; data region $032F02-$032F4E (map): bank 019 $AF02-$AF4E: cells (rows 11-15) of collision screen 4 ($AE4F, 16 rows of 16 bytes) of map $0C, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA47 (header +18) points here
    .byte $09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$05
    .byte $0D,$02,$02,$02,$02,$02,$02,$03,$02,$02,$02,$02,$0C,$00,$00,$0E
    .byte $07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$0F,$07,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B019_AF4F:
; data region $032F4F-$033004 (map): bank 019 $AF4F-$B004: cells (rows 0-11) of collision screen 5 ($AF4F, 16 rows of 16 bytes) of map $0C, screen column 1: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA49 (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$03,$02,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $07,$07,$08,$09,$00,$00,$00,$00,$00,$00,$00,$00,$01,$02,$02,$02
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$00,$00,$00,$05,$06,$07,$07
    .byte $00,$00,$05,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$05,$09,$00,$00
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$09,$00,$00
    .byte $00,$00,$05,$09,$00,$00,$01,$02,$02,$02,$04,$00,$05,$09,$00,$00
    .byte $04,$00,$0A,$09,$00,$00,$05,$06,$07,$08,$09,$00,$05,$09,$00,$00
    .byte $09,$00,$05,$09,$00,$00,$05,$09,$00,$05,$09,$00,$05,$09,$00,$00
    .byte $0D,$02,$0C,$0D,$02,$02,$0C,$09,$00,$05,$0B,$00,$05,$09,$00,$00
    .byte $06,$07,$07,$07,$07,$0F,$07,$10,$00,$05,$09,$00,$05,$09,$00,$00
    .byte $09,$00,$00,$00,$00,$00,$00,$00,$00,$05,$0D,$02,$0C,$09,$00,$00
    .byte $10,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$07
; data region $03302A-$03304E (map): bank 019 $B02A-$B04E: cells (rows 13-15) of collision screen 5 ($AF4F, 16 rows of 16 bytes) of map $0C, screen column 1: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA49 (header +18) points here
    .byte $07,$11,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
B019_B04F:
; data region $03304F-$033060 (map): bank 019 $B04F-$B060: cells (rows 0-1) of collision screen 6 ($B04F, 16 rows of 16 bytes) of map $0D, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA4B (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$01,$02,$02,$02,$02,$03,$02,$04,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$05,$06,$07,$07,$07,$07,$08,$09,$00,$00,$01,$02,$02,$02
    .byte $00,$00,$05,$09,$00,$00,$00,$00,$05,$09,$00,$00,$05,$06,$07,$0F
    .byte $00,$00,$12,$09,$00,$00,$00,$00,$05,$09,$00,$00,$0A,$09,$00,$00
    .byte $01,$02,$0C,$0D,$03,$02,$04,$00,$05,$09,$00,$00,$05,$09,$00,$00
    .byte $0E,$07,$08,$06,$07,$08,$09,$00,$0A,$09,$00,$00,$05,$09,$00,$00
    .byte $00,$00,$05,$09,$00,$05,$09,$00,$05,$09,$00,$00,$05,$09,$00,$00
    .byte $00,$00,$05,$09,$00,$05,$0D,$02,$0C,$0D,$02,$02,$0C,$0D,$02,$02
    .byte $00,$00,$0A,$09,$00,$0E,$07,$07,$08,$06,$0F
; data region $0330EA-$03314E (map): bank 019 $B0EA-$B14E: cells (rows 9-15) of collision screen 6 ($B04F, 16 rows of 16 bytes) of map $0D, screen column 0: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA4B (header +18) points here
    .byte $07,$07,$07,$07,$08,$00,$00,$05,$09,$00,$00,$00,$00,$05,$09,$00
    .byte $00,$00,$00,$00,$05,$00,$00,$05,$09,$00,$00,$00,$00,$05,$09,$00
    .byte $00,$00,$00,$00,$05,$00,$00,$05,$0D,$02,$02,$02,$02,$0C,$0D,$02
    .byte $02,$02,$03,$02,$0C,$00,$00,$0E,$07,$0F,$07,$07,$07,$07,$07,$07
    .byte $07,$07,$07,$07,$07,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
B019_B14F:
; data region $03314F-$0331FF (map): bank 019 $B14F-$B1FF: cells (rows 0-11) of collision screen 7 ($B14F, 16 rows of 16 bytes) of map $0D, screen column 1: GetMapCollision $EE6F reads the byte at (y AND $F0) + x / 16 of the probe point, scales it by 4 and reads the quadrant byte from the table $B24F (header +20); the collision-screen table $AA4D (header +18) points here
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$02,$02,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $07,$07,$08,$09,$00,$00,$00,$00,$00,$00,$00,$00,$01,$02,$02,$02
    .byte $00,$00,$05,$0D,$03,$02,$02,$04,$00,$00,$00,$00,$05,$06,$07,$07
    .byte $00,$00,$05,$06,$07,$07,$08,$09,$00,$00,$00,$00,$05,$09,$00,$00
    .byte $00,$00,$05,$09,$00,$00,$05,$09,$00,$00,$00,$00,$0A,$09,$00,$00
    .byte $00,$00,$05,$09,$00,$00,$05,$0D,$03,$02,$04,$00,$05,$09,$00,$00
    .byte $04,$00,$0A,$09,$00,$00,$05,$06,$07,$08,$09,$00,$05,$09,$00,$00
    .byte $09,$00,$05,$09,$00,$00,$05,$09,$00,$05,$09,$00,$05,$09,$00,$00
    .byte $0D,$02,$0C,$0D,$02,$02,$0C,$09,$00,$05,$0B,$00,$05,$09,$00,$00
    .byte $06,$07,$07,$07,$0F,$07,$07,$10,$00,$05,$09,$00,$05,$09,$00,$00
    .byte $09,$00,$00,$00,$00,$00,$00,$00,$00,$05,$0D,$02,$0C,$09,$00,$00
    .byte $10,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$07,$0F,$07,$10,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$00,$01,$01,$00,$00,$01,$01,$81,$00
    .byte $01,$01,$00,$01,$01,$00,$01,$00,$00,$00,$00,$01,$00,$00,$01,$01
    .byte $00,$00,$01,$00,$00,$01,$00,$01,$01,$00,$01,$81,$81,$01,$00,$01
    .byte $01,$00,$00,$00,$00,$01,$00,$00,$01,$00,$01,$01,$00,$81,$01,$01
    .byte $00,$01,$01,$01,$81,$00,$01,$01,$01,$81,$01,$00
B019_B29B:
    .addr B019_B2AB             ; B29B
    .addr B019_B3AB             ; B29D
    .addr B019_B4AB             ; B29F
    .addr B019_B5AB             ; B2A1
    .addr B019_B6AB             ; B2A3
    .addr B019_B7AB             ; B2A5
    .addr B019_B8AB             ; B2A7
    .addr B019_B9AB             ; B2A9
B019_B2AB:
    .byte $01,$00,$02,$00,$00,$00,$02,$02,$00,$00,$03,$00,$02,$04,$00,$00
    .byte $00,$00,$05,$06,$06,$06,$06,$06,$07,$06,$08,$00,$09,$00,$00,$03
    .byte $03,$00,$0A,$0B,$0C,$0C,$0C,$0C,$0D,$0E,$0F,$00,$00,$05,$06,$06
    .byte $10,$02,$0A,$11,$00,$03,$00,$00,$03,$12,$0F,$03,$00,$0A,$0B,$0C
    .byte $00,$03,$13,$14,$09,$00,$04,$02,$00,$15,$16,$00,$00,$0A,$11,$00
    .byte $02,$03,$0A,$11,$03,$00,$10,$00,$00,$12,$0F,$03,$00,$0A,$11,$03
    .byte $00,$00,$0A,$11,$00,$02,$03,$03,$02,$12,$0F,$00,$10,$0A,$11,$03
    .byte $06,$17,$18,$19,$06,$06,$06,$06,$06,$1A,$1B,$06,$06,$18,$1C,$1D
    .byte $0C,$1E,$1F,$20,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0D
    .byte $00,$02,$0A,$11,$00,$02,$03,$00,$02,$09,$00,$00,$03,$00,$02,$02
    .byte $02,$03,$13,$14,$02,$00,$00,$03,$01,$03,$00,$02,$00,$02,$03,$00
    .byte $02,$00,$0A,$11,$21,$09,$02,$00,$00,$00,$02,$00,$03,$02,$00,$00
    .byte $01,$00,$0A,$22,$23,$23,$23,$23,$23,$23,$24,$23,$23,$23,$25,$23
    .byte $02,$00,$26,$27,$27,$27,$27,$27,$27,$27,$27,$27,$27,$27,$28,$27
    .byte $00,$00,$03,$03,$00,$09,$00,$00,$00,$03,$00,$00,$02,$00,$00,$09
; data region $03339B-$0333AA (unused): bank 019 $B39B-$B3AA: metatile row 15 of map screen 0 ($B2AB, screen-table entry 0 at $B29B: map $0A, screen row 0, column 0): Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow); row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$03,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00
B019_B3AB:
    .byte $03,$00,$03,$03,$00,$03,$00,$00,$00,$00,$00,$03,$00,$03,$00,$00
    .byte $03,$02,$00,$10,$03,$00,$03,$00,$03,$00,$00,$00,$29,$2A,$02,$01
    .byte $06,$1D,$06,$06,$06,$06,$06,$08,$00,$00,$03,$00,$2B,$2C,$02,$03
    .byte $0C,$0D,$0C,$0C,$0C,$0C,$0E,$0F,$03,$00,$00,$05,$06,$1D,$17,$06
    .byte $00,$00,$03,$00,$00,$03,$12,$0F,$00,$01,$02,$0A,$0B,$0D,$1E,$0C
    .byte $09,$03,$03,$21,$00,$03,$2D,$16,$03,$03,$00,$0A,$11,$00,$00,$00
    .byte $00,$01,$00,$03,$10,$00,$12,$0F,$00,$03,$00,$0A,$11,$03,$00,$03
    .byte $06,$08,$03,$00,$00,$00,$12,$0F,$04,$00,$00,$0A,$11,$03,$00,$04
    .byte $0E,$0F,$00,$03,$00,$00,$12,$0F,$00,$03,$00,$0A,$11,$00,$09,$03
    .byte $12,$2E,$2F,$2F,$2F,$06,$1A,$2E,$2F,$1D,$2F,$30,$11,$00,$00,$00
    .byte $12,$31,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0D,$0C,$0C,$32,$02,$03,$00
    .byte $12,$33,$02,$00,$00,$00,$03,$00,$03,$00,$03,$00,$04,$00,$00,$00
    .byte $34,$33,$00,$03,$00,$02,$00,$02,$00,$00,$09,$00,$03,$09,$00,$02
    .byte $35,$36,$03,$00,$03,$00,$02,$01,$00,$02,$00,$03,$03,$00,$02,$00
    .byte $00,$02,$00,$03,$02,$00,$00,$02,$00,$02,$00,$09,$00,$02,$02,$00
; data region $03349B-$0334AA (unused): bank 019 $B49B-$B4AA: metatile row 15 of map screen 1 ($B3AB, screen-table entry 1 at $B29D: map $0A, screen row 0, column 1): Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow); row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B019_B4AB:
    .byte $01,$00,$02,$02,$00,$02,$00,$02,$00,$00,$02,$00,$00,$02,$00,$00
    .byte $02,$00,$05,$06,$06,$06,$06,$06,$06,$06,$08,$00,$02,$04,$00,$03
    .byte $03,$00,$0A,$0B,$37,$0C,$0C,$0C,$0C,$0E,$0F,$00,$03,$03,$05,$06
    .byte $10,$02,$0A,$11,$00,$03,$00,$01,$03,$12,$0F,$00,$00,$00,$0A,$0B
    .byte $06,$17,$38,$1C,$39,$06,$08,$02,$00,$15,$16,$02,$02,$00,$3A,$11
    .byte $0C,$1E,$0C,$0C,$0C,$0E,$0F,$00,$02,$12,$0F,$09,$00,$00,$3A,$3B
    .byte $02,$00,$21,$02,$00,$12,$0F,$02,$00,$12,$0F,$00,$03,$00,$3A,$11
    .byte $02,$03,$02,$00,$03,$12,$2E,$3C,$2F,$3D,$3E,$1D,$2F,$2F,$18,$19
    .byte $01,$00,$02,$04,$00,$12,$31,$0C,$0C,$0C,$0C,$0D,$0C,$0C,$1F,$20
    .byte $00,$02,$00,$02,$00,$3F,$0F,$03,$01,$03,$00,$02,$02,$00,$13,$14
    .byte $00,$40,$23,$23,$23,$34,$0F,$03,$03,$00,$10,$00,$03,$03,$3A,$11
    .byte $00,$12,$41,$27,$27,$27,$36,$21,$03,$00,$00,$03,$00,$00,$42,$11
    .byte $02,$12,$43,$2F,$2F,$3C,$2F,$2F,$2F,$2F,$2F,$2F,$1D,$2F,$38,$1C
    .byte $00,$44,$37,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0D,$0C,$0C,$0C
    .byte $03,$02,$00,$00,$02,$00,$03,$00,$02,$00,$03,$00,$09,$00,$02,$02
; data region $03359B-$0335AA (unused): bank 019 $B59B-$B5AA: metatile row 15 of map screen 2 ($B4AB, screen-table entry 2 at $B29F: map $0B, screen row 0, column 0): Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow); row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$00,$00,$03,$00,$00,$00,$02,$02
B019_B5AB:
; data region $0335AB-$0335FF (map): bank 019 $B5AB-$B5FF: metatile rows 0-5 of map screen 3 ($B5AB: map $0B, screen row 0, column 1, screen-table entry at $B2A1), read by GetMapMetatile $CA44 when BuildMapColumn draws the columns of this screen (rows 0-14)
    .byte $00,$02,$00,$03,$00,$02,$00,$00,$03,$00,$09,$00,$02,$00,$00,$00
    .byte $00,$03,$00,$02,$00,$03,$00,$00,$00,$00,$03,$00,$03,$00,$29,$2A
    .byte $06,$06,$06,$06,$1D,$06,$08,$02,$00,$00,$04,$02,$02,$09,$2B,$2C
    .byte $0C,$0C,$0C,$0C,$0D,$0E,$0F,$00,$10,$00,$03,$00,$00,$00,$00,$03
    .byte $00,$03,$00,$02,$03,$12,$0F,$00,$02,$02,$00,$03,$00,$03,$00,$00
    .byte $29,$2A,$09,$00,$02,$12,$0F,$00,$01,$00,$00,$05,$06,$07,$17,$2F
    .byte $2B,$2C,$03,$01,$00,$12,$0F,$02,$00,$03,$00,$0A,$0B,$0D,$1E,$0C
    .byte $2F,$2F,$2F,$2F,$3C,$3D,$3E,$2F,$1D,$2F,$2F,$45,$11,$00,$02,$00
    .byte $0C,$37,$0C,$0C,$0C,$46,$31,$0C,$47,$0C,$0C,$48,$11,$02,$00,$03
    .byte $00,$00,$02,$03,$00,$12,$0F,$03,$00,$00,$00,$3A,$3B,$00,$09,$00
    .byte $03,$02,$04,$00,$02,$12,$0F,$00,$02,$02,$00,$3A,$11,$03,$00,$01
    .byte $00,$02,$00,$02,$00,$12,$0F,$00,$02,$00,$00,$3A,$11,$04,$00,$02
    .byte $2F,$2F,$2F,$2F,$2F,$3D,$3E,$2F,$1D,$2F,$2F,$49,$11,$00,$02,$10
    .byte $0C,$0C,$0C,$0C,$37,$0C,$0C,$0C,$0D,$0C,$0C,$0C,$32,$00,$03,$00
    .byte $00,$00,$03,$00,$03,$00,$09,$00,$03,$03,$00,$00,$03,$00,$00,$00
; data region $03369B-$0336AA (unused): bank 019 $B69B-$B6AA: metatile row 15 of map screen 3 ($B5AB, screen-table entry 3 at $B2A1: map $0B, screen row 0, column 1): Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow); row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$03,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00
B019_B6AB:
    .byte $04,$00,$02,$00,$00,$00,$02,$02,$00,$00,$03,$00,$02,$01,$00,$00
    .byte $00,$00,$05,$06,$06,$06,$06,$06,$06,$08,$00,$00,$09,$00,$00,$03
    .byte $03,$00,$0A,$0B,$0C,$0C,$4A,$0C,$0E,$0F,$09,$00,$05,$06,$06,$06
    .byte $10,$02,$0A,$11,$00,$03,$00,$00,$12,$0F,$00,$03,$0A,$0B,$0C,$0C
    .byte $00,$03,$13,$14,$09,$00,$01,$02,$15,$16,$09,$00,$13,$14,$00,$00
    .byte $06,$17,$18,$19,$06,$06,$08,$00,$12,$0F,$00,$03,$0A,$11,$00,$09
    .byte $4B,$4C,$4D,$20,$0C,$0E,$0F,$03,$12,$0F,$00,$00,$0A,$11,$00,$03
    .byte $02,$00,$0A,$3B,$03,$12,$0F,$00,$12,$0F,$09,$00,$0A,$3B,$00,$00
    .byte $02,$00,$0A,$11,$00,$12,$4E,$1D,$1A,$3E,$06,$06,$18,$1C,$06,$06
    .byte $00,$02,$0A,$11,$00,$44,$0C,$0C,$0C,$0C,$0C,$4A,$0C,$0C,$0C,$0E
    .byte $02,$03,$0A,$11,$29,$2A,$00,$03,$01,$03,$00,$02,$00,$02,$03,$12
    .byte $02,$00,$13,$11,$2B,$2C,$00,$02,$00,$00,$02,$00,$03,$02,$04,$12
    .byte $01,$00,$0A,$22,$23,$23,$23,$23,$23,$23,$24,$23,$23,$23,$23,$34
    .byte $02,$00,$26,$27,$27,$27,$27,$27,$27,$27,$27,$27,$27,$27,$28,$35
    .byte $00,$02,$00,$03,$00,$02,$03,$00,$00,$03,$00,$01,$03,$00,$02,$00
; data region $03379B-$0337AA (unused): bank 019 $B79B-$B7AA: metatile row 15 of map screen 4 ($B6AB, screen-table entry 4 at $B2A3: map $0C, screen row 0, column 0): Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow); row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$03,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$02,$00
B019_B7AB:
; data region $0337AB-$0337FF (map): bank 019 $B7AB-$B7FF: metatile rows 0-5 of map screen 5 ($B7AB: map $0C, screen row 0, column 1, screen-table entry at $B2A5), read by GetMapMetatile $CA44 when BuildMapColumn draws the columns of this screen (rows 0-14)
    .byte $03,$00,$03,$03,$00,$03,$00,$00,$00,$00,$02,$03,$00,$03,$00,$00
    .byte $03,$02,$00,$10,$03,$00,$03,$00,$03,$00,$00,$00,$00,$03,$02,$10
    .byte $06,$1D,$06,$08,$00,$00,$00,$00,$00,$00,$03,$00,$04,$00,$02,$03
    .byte $0C,$0D,$0E,$0F,$00,$03,$00,$02,$03,$00,$00,$00,$05,$06,$17,$06
    .byte $03,$00,$12,$0F,$00,$09,$02,$29,$2A,$01,$02,$00,$0A,$0B,$1E,$0C
    .byte $00,$01,$15,$16,$03,$00,$02,$2B,$2C,$03,$00,$00,$3A,$11,$02,$00
    .byte $00,$02,$12,$0F,$00,$00,$02,$00,$00,$03,$00,$02,$13,$11,$09,$00
    .byte $04,$00,$12,$0F,$09,$00,$05,$06,$06,$06,$08,$00,$3A,$11,$03,$03
    .byte $08,$00,$3F,$0F,$03,$00,$0A,$0B,$0C,$0E,$0F,$00,$3A,$11,$00,$00
    .byte $0F,$00,$12,$0F,$00,$03,$0A,$11,$00,$12,$0F,$00,$3A,$11,$03,$03
    .byte $2E,$2F,$1A,$2E,$2F,$2F,$30,$11,$02,$12,$16,$00,$3A,$11,$09,$00
    .byte $31,$0C,$0C,$0C,$0C,$37,$0C,$32,$00,$12,$33,$00,$3A,$11,$00,$02
    .byte $33,$00,$03,$00,$02,$00,$00,$09,$00,$12,$4E,$06,$30,$11,$02,$00
    .byte $36,$00,$00,$03,$00,$02,$02,$00,$03,$44,$0C,$0C,$4A,$32,$00,$00
    .byte $03,$01,$00,$00,$02,$00,$00,$02,$00,$03,$03,$00,$03,$00,$03,$00
; data region $03389B-$0338AA (unused): bank 019 $B89B-$B8AA: metatile row 15 of map screen 5 ($B7AB, screen-table entry 5 at $B2A5: map $0C, screen row 0, column 1): Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow); row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$02,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00
B019_B8AB:
    .byte $00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$09,$02,$4F,$00,$00,$00
    .byte $04,$00,$05,$06,$06,$06,$06,$1D,$06,$08,$00,$09,$00,$00,$03,$03
    .byte $03,$00,$0A,$0B,$0C,$0C,$0C,$0C,$0E,$0F,$00,$04,$05,$06,$06,$06
    .byte $10,$02,$0A,$11,$00,$03,$00,$02,$12,$0F,$03,$00,$0A,$0B,$0C,$37
    .byte $00,$03,$50,$51,$09,$00,$01,$02,$12,$0F,$00,$00,$13,$14,$00,$03
    .byte $06,$17,$18,$19,$52,$06,$08,$00,$12,$0F,$03,$00,$0A,$11,$09,$00
    .byte $4B,$4C,$4D,$20,$0C,$0E,$0F,$03,$3F,$0F,$00,$10,$0A,$11,$03,$00
    .byte $02,$00,$0A,$11,$03,$12,$0F,$00,$12,$0F,$00,$00,$0A,$11,$21,$00
    .byte $02,$00,$0A,$11,$00,$12,$4E,$06,$3D,$3E,$06,$06,$18,$1C,$06,$06
    .byte $09,$02,$53,$11,$00,$44,$0C,$0C,$46,$31,$37,$0C,$0C,$0C,$0C,$0E
    .byte $02,$03,$0A,$11,$29,$2A,$00,$03,$12,$0F,$02,$00,$02,$03,$00,$12
    .byte $00,$02,$0A,$11,$2B,$2C,$02,$00,$12,$0F,$00,$03,$02,$00,$00,$12
    .byte $00,$00,$0A,$22,$25,$23,$23,$23,$54,$55,$23,$23,$23,$24,$23,$34
    .byte $56,$02,$26,$27,$28,$35,$35,$35,$35,$35,$57,$35,$35,$35,$35,$35
    .byte $00,$03,$03,$03,$00,$56,$02,$00,$03,$03,$00,$00,$02,$00,$56,$03
; data region $03399B-$0339AA (unused): bank 019 $B99B-$B9AA: metatile row 15 of map screen 6 ($B8AB, screen-table entry 6 at $B2A7: map $0D, screen row 0, column 0): Pipelines never scrolls vertically: its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A59D-$A5B5) and it only ever stores 0 in MapSpeedY ($A690, $A6F9), so the map is drawn from screen row 0, metatile rows 0-14 (the column and edge builders BuildMapColumn $C94D and $CD96 take 15 rows from CamMetaRow); row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$03,$00,$00,$02,$00,$00,$03,$00,$00,$02,$00,$03,$00
B019_B9AB:
    .byte $00,$02,$00,$02,$00,$00,$02,$00,$00,$03,$00,$00,$03,$00,$00,$00
    .byte $02,$00,$09,$00,$03,$00,$03,$00,$00,$00,$00,$00,$03,$02,$01,$00
    .byte $06,$06,$06,$08,$00,$29,$2A,$00,$04,$00,$10,$10,$00,$02,$03,$00
    .byte $0C,$0C,$0E,$0F,$00,$2B,$2C,$00,$00,$00,$00,$02,$05,$06,$17,$2F
    .byte $00,$00,$12,$58,$24,$23,$23,$59,$02,$00,$02,$00,$0A,$0B,$1E,$0C
    .byte $01,$02,$12,$5A,$27,$27,$5B,$11,$00,$09,$02,$00,$3A,$11,$02,$02
    .byte $01,$00,$12,$0F,$02,$00,$0A,$11,$00,$02,$00,$03,$13,$14,$09,$03
    .byte $00,$03,$12,$0F,$03,$00,$0A,$5C,$1D,$06,$08,$03,$3A,$11,$03,$00
    .byte $08,$00,$3F,$0F,$00,$02,$0A,$20,$0D,$0E,$0F,$00,$3A,$11,$00,$00
    .byte $0F,$00,$12,$0F,$03,$00,$0A,$11,$00,$12,$0F,$00,$3A,$11,$03,$00
    .byte $2E,$5D,$1A,$2E,$2F,$2F,$5E,$11,$02,$15,$16,$02,$3A,$11,$00,$09
    .byte $31,$0C,$0C,$0C,$37,$0C,$0C,$32,$00,$12,$33,$00,$3A,$11,$00,$00
    .byte $33,$03,$02,$00,$04,$00,$00,$09,$00,$12,$4E,$06,$30,$11,$09,$00
    .byte $36,$00,$00,$02,$00,$00,$02,$00,$00,$44,$0C,$37,$0C,$32,$00,$00
    .byte $00,$02,$02,$00,$03,$09,$00,$02,$03,$02,$00,$09,$00,$03,$03,$00
    .byte $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$02,$03,$00,$08,$01,$04
    .byte $05,$08,$05,$01,$06,$07,$09,$0A,$00,$0B,$0C,$11,$12,$03,$0D,$0D
    .byte $13,$13,$03,$0D,$0D,$14,$15,$03,$0E,$0F,$16,$17,$03,$10,$00,$00
    .byte $18,$02,$19,$1A,$19,$1A,$03,$1B,$1C,$23,$24,$03,$1D,$1D,$25,$25
    .byte $03,$1E,$1D,$25,$25,$03,$1F,$20,$26,$27,$03,$21,$22,$21,$22,$03
    .byte $00,$18,$2C,$2D,$02,$28,$29,$28,$29,$03,$2A,$2B,$2A,$2B,$03,$19
    .byte $1A,$19,$30,$03,$28,$29,$31,$29,$03,$2A,$2E,$2A,$2B,$03,$2F,$22
    .byte $21,$22,$03,$0D,$0D,$36,$37,$03,$32,$1A,$13,$38,$03,$28,$33,$39
    .byte $3A,$03,$34,$2B,$3B,$3C,$03,$21,$35,$3D,$13,$03,$28,$33,$39,$3E
    .byte $03,$0D,$0D,$14,$13,$03,$3F,$40,$25,$25,$03,$1D,$41,$43,$44,$03
    .byte $42,$1D,$28,$45,$03,$46,$47,$48,$49,$00,$4A,$4B,$4D,$4E,$03,$4C
    .byte $4C,$4F,$4F,$03,$4C,$4C,$50,$4F,$03,$4C,$4C,$4F,$51,$03,$52,$53
    .byte $56,$57,$03,$54,$54,$58,$58,$03,$54,$55,$58,$58,$03,$59,$5A,$5B
    .byte $5C,$02,$00,$00,$5D,$00,$02,$5E,$5F,$62,$63,$02,$60,$61,$64,$65
    .byte $02,$2A,$66,$2A,$2B,$03,$21,$35,$3D,$15,$03,$0D,$0D,$15,$15,$03
    .byte $67,$68,$69,$6A,$03,$6B,$1D,$6E,$6F,$03,$6C,$6D,$70,$71,$03,$72
    .byte $22,$72,$22,$03,$73,$74,$75,$76,$03,$77,$77,$58,$58,$03,$78,$79
    .byte $7A,$7B,$03,$1D,$7C,$25,$25,$03,$32,$7D,$13,$38,$03,$7E,$0D,$7F
    .byte $13,$03,$19,$7D,$19,$7D,$03,$80,$29,$28,$29,$03,$0D,$0D,$15,$13
    .byte $03,$34,$2B,$81,$3C,$03,$72,$35,$3D,$15,$03,$2A,$2B,$2A,$82,$03
    .byte $83,$84,$85,$86,$03,$87,$88,$89,$8A,$03,$19,$1A,$19,$7D,$03,$8B
    .byte $8C,$8D,$8E,$03,$8F,$90,$91,$92,$03,$32,$7D,$15,$38,$03,$1D,$93
    .byte $95,$2B,$03,$94,$1D,$25,$25,$03,$1D,$41,$43,$96,$03,$67,$97,$98
    .byte $6A,$03,$7C,$1D,$25,$25,$03,$1D,$1D,$58,$58,$03,$3F,$40,$58,$58
    .byte $03,$1D,$41,$99,$1A,$03,$9A,$8C,$8D,$9B,$03,$04,$05,$00,$05,$01
    .byte $19,$30,$19,$1A,$03,$31,$29,$28,$29,$03,$9C,$0D,$9D,$13,$03,$19
    .byte $1A,$9E,$9F,$03,$A0,$2B,$4F,$A2,$03,$72,$A1,$A3,$A4,$03,$01,$00
    .byte $00,$00,$00,$54,$77,$58,$58,$03,$A5,$A6,$A9,$4F,$03,$A7,$A8,$AA
    .byte $AB,$03,$AC,$77,$72,$AF,$03,$AD,$AE,$B0,$B1,$03,$B2,$B3,$B4,$13
    .byte $03,$0D,$0D,$3B,$13,$03
; data region $033C81-$033C85 (map): bank 019 $BC81-$BC85: metatile 94 (5 bytes: four tiles and the attribute) of the metatile table $BAAB of maps $0A-$0D (header +12), read by GetMapMetatile $CA44-$CA7E at $BAAB + 5 * number; map screen 7 ($B9AB) uses it in row 10
    .byte $B5,$68,$69,$6A,$03
B019_BC86:
    .byte $0E,$04,$14,$25,$0E,$1D,$12,$02,$0E,$32,$12,$22,$0E,$2D,$1D,$10
    .byte $0E,$04,$14,$25,$0E,$1D,$12,$02,$0E,$32,$12,$22,$0E,$13,$0C,$2C
    .byte $0E,$04,$14,$25,$0E,$1D,$12,$02,$0E,$32,$12,$22,$0E,$2D,$1D,$10
    .byte $0E,$04,$14,$25,$0E,$1D,$12,$02,$0E,$32,$12,$22,$0E,$13,$0C,$2C
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF
; data region $033CCD-$033CCD (unused): bank 019 $BCCD-$BCCD: second $FF after the empty object list $BCCC of map $0D (map record 13 at $C15F: +4/+5 = $BCCC; its +6/+7 word $BCCD, which nothing reads, points here): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read; maps $0A-$0C end their lists $BCC6/$BCC8/$BCCA the same way
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
