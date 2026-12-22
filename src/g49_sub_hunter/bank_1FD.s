; Sub Hunter -- bank $1FD, file $3FA000-$3FBFFF, CPU $A000-$BFFF
; code 6261 bytes, CPU data 1234, graphics 0, untouched 731
.segment "BANK_1FD"

    .byte $0A
B1FD_A001:
    .addr B1FD_A015             ; A001
    .addr B1FD_A0D7             ; A003
    .addr B1FD_A10A             ; A005
    .addr B1FD_A13C             ; A007
    .addr B1FD_A16E             ; A009
    .addr B1FD_A2FB             ; A00B
    .addr B1FD_A0BB             ; A00D
    .addr B1FD_A1A0             ; A00F
    .addr B1FD_AD4D             ; A011
    .addr B1FD_AD7E             ; A013
B1FD_A015:
    .addr B1FD_A017             ; A015
B1FD_A017:
    .addr B1FD_A019             ; A017
B1FD_A019:
    .addr B1FD_A01D             ; A019
    .addr B1FD_A079             ; A01B
B1FD_A01D:
    .addr B1FD_A027             ; A01D
    .byte $10,$02,$00,$00,$00,$00,$19,$1A
B1FD_A027:
    JSR StopObjectX             ; A027
    JSR StopObjectY             ; A02A
    LDA BattlePhase             ; A02D
    CMP #$01                    ; A030
    BNE B1FD_A05B               ; A032
    LDA #$A0                    ; A034
    STA MoveLimitLeft           ; A036
    LDA #$F0                    ; A039
    STA MoveLimitRight          ; A03B
    LDA #$50                    ; A03E
    STA MoveLimitTop            ; A040
    LDA #$A8                    ; A043
    STA MoveLimitBottom         ; A045
    LDA EVTXPosiL,X             ; A048
    STA CursorPickX             ; A04B
    LDA EVTYPosiL,X             ; A04E
    STA CursorPickY             ; A051
    JSR StepObjectByDpad        ; A054
    JSR CheckPlayerFire         ; A057
    RTS                         ; A05A
B1FD_A05B:
    LDA #$20                    ; A05B
    STA MoveLimitLeft           ; A05D
    LDA #$F0                    ; A060
    STA MoveLimitRight          ; A062
    LDA #$50                    ; A065
    STA MoveLimitTop            ; A067
    LDA #$A8                    ; A06A
    STA MoveLimitBottom         ; A06C
    JSR StepObjectByDpad        ; A06F
    JSR CheckCursorPick         ; A072
    JSR CheckAllSubsPlaced      ; A075
    RTS                         ; A078
B1FD_A079:
; data region $3FA079-$3FA079 (table): bank 1FD $A079: the low byte of the handler address ($A083) that starts the record of object type 0, action 1 (action table word at $A01B). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A07A-$A07C), which that code reaches only after loading byte 0 through the same pointer, so $A079 was read. Its own read flag is also the dummy read after the RTS at $A078
    .addr B1FD_A083             ; A079
    .byte $10,$02,$00,$00,$00,$00,$19,$1A
B1FD_A083:
    .byte $BD,$90,$09,$09,$80,$9D,$90,$09,$A9,$6C,$9D,$90,$08,$A9,$C0,$9D
    .byte $A0,$08,$20,$E8,$ED,$D0,$01,$60,$60
CheckCursorPick:
; on A: cursor position to $0583/$0584, FindSubUnderCursor, DrawSelectedListEntry
    LDA PadPressed              ; A09C
    AND #$80                    ; A09E
    BEQ B1FD_A0BA               ; A0A0
    LDA EVTXPosiL,X             ; A0A2
    STA CursorPickX             ; A0A5
    LDA EVTYPosiL,X             ; A0A8
    STA CursorPickY             ; A0AB
    LDA #$00                    ; A0AE
    STA SelectedSub             ; A0B0
    JSR FindSubUnderCursor      ; A0B3
    JSR DrawSelectedListEntry   ; A0B6
    RTS                         ; A0B9
B1FD_A0BA:
    RTS                         ; A0BA
B1FD_A0BB:
; data region $3FA0BB-$3FA0BB (table): bank 1FD $A0BB: the low byte of the first word ($A0BD, animation-set group 0) of object type 6's table, which the type table word at $A00D points to. EVTCVTFun reads it by LDA ($02),Y at $E972 with Y = 0 and the high byte $A0BC by LDA ($02),Y at $E977 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A0BC only as the second byte of this word); recordings read $A0BC, so the load before it read $A0BB. Its own read flag is also the dummy read after the RTS at $A0BA
    .addr B1FD_A0BD             ; A0BB
B1FD_A0BD:
    .addr B1FD_A0BF             ; A0BD
B1FD_A0BF:
    .addr B1FD_A0C1             ; A0BF
B1FD_A0C1:
    .addr B1FD_A0D6             ; A0C1
    .byte $0A,$0C,$00,$00,$00,$00,$11,$11,$11,$12,$12,$13,$13,$14,$14,$15
    .byte $15,$16,$16
B1FD_A0D6:
    RTS                         ; A0D6
B1FD_A0D7:
; data region $3FA0D7-$3FA0D7 (table): bank 1FD $A0D7: the low byte of the first word ($A0D9, animation-set group 0) of object type 1's table, which the type table word at $A003 points to. EVTCVTFun reads it by LDA ($02),Y at $E972 with Y = 0 and the high byte $A0D8 by LDA ($02),Y at $E977 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A0D8 only as the second byte of this word); recordings read $A0D8, so the load before it read $A0D7. Its own read flag is also the dummy read after the RTS at $A0D6
    .addr B1FD_A0D9             ; A0D7
B1FD_A0D9:
    .addr B1FD_A0DB             ; A0D9
B1FD_A0DB:
    .addr B1FD_A0DF             ; A0DB
    .addr B1FD_A0F4             ; A0DD
B1FD_A0DF:
    .addr B1FD_A0E8             ; A0DF
    .byte $10,$01,$00,$00,$00,$00,$0B
B1FD_A0E8:
    LDA #$01                    ; A0E8
    STA SubOrientation          ; A0EA
    JSR SetMoveLimitsAcrossA    ; A0ED
    JSR RunPlacingSub           ; A0F0
    RTS                         ; A0F3
B1FD_A0F4:
; data region $3FA0F4-$3FA0F4 (table): bank 1FD $A0F4: the low byte of the handler address ($A0FD) that starts the record of object type 1, action 1 (action table word at $A0DD). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A0F5-$A0F7), which that code reaches only after loading byte 0 through the same pointer, so $A0F4 was read. Its own read flag is also the dummy read after the RTS at $A0F3
    .addr B1FD_A0FD             ; A0F4
    .byte $10,$01,$00,$00,$00,$00,$0E
B1FD_A0FD:
    LDA #$00                    ; A0FD
B1FD_A0FF:
    STA SubOrientation          ; A0FF
B1FD_A102:
    JSR SetMoveLimitsUprightA   ; A102
    JSR RunPlacingSub           ; A105
    RTS                         ; A108
; data region $3FA109-$3FA109 (unused): bank 1FD $A109: a second RTS right after the RTS at $A108 that ends the handler before it (JSR $A43A / JSR $A3A2 / RTS), followed by object type 2's table at $A10A; no operand, word or immediate pair in banks 1F8-1FF gives $A109 and no branch in bank 1FD targets it. Its only read flag is the dummy read after the RTS at $A108
    .byte $60
B1FD_A10A:
    .addr B1FD_A10C             ; A10A
B1FD_A10C:
    .addr B1FD_A10E             ; A10C
B1FD_A10E:
    .addr B1FD_A112             ; A10E
    .addr B1FD_A127             ; A110
B1FD_A112:
    .addr B1FD_A11B             ; A112
    .byte $10,$01,$00,$00,$00,$00,$0C
B1FD_A11B:
    LDA #$01                    ; A11B
    STA SubOrientation          ; A11D
    JSR SetMoveLimitsAcrossB    ; A120
    JSR RunPlacingSub           ; A123
    RTS                         ; A126
B1FD_A127:
; data region $3FA127-$3FA127 (table): bank 1FD $A127: the low byte of the handler address ($A130) that starts the record of object type 2, action 1 (action table word at $A110). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A128-$A12A), which that code reaches only after loading byte 0 through the same pointer, so $A127 was read. Its own read flag is also the dummy read after the RTS at $A126
    .addr B1FD_A130             ; A127
    .byte $10,$01,$00,$00,$00,$00,$0F
B1FD_A130:
    LDA #$00                    ; A130
    STA SubOrientation          ; A132
    JSR SetMoveLimitsUprightB   ; A135
    JSR RunPlacingSub           ; A138
    RTS                         ; A13B
B1FD_A13C:
; data region $3FA13C-$3FA13C (table): bank 1FD $A13C: the low byte of the first word ($A13E, animation-set group 0) of object type 3's table, which the type table word at $A007 points to. EVTCVTFun reads it by LDA ($02),Y at $E972 with Y = 0 and the high byte $A13D by LDA ($02),Y at $E977 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A13D only as the second byte of this word); recordings read $A13D, so the load before it read $A13C. Its own read flag is also the dummy read after the RTS at $A13B
    .addr B1FD_A13E             ; A13C
B1FD_A13E:
    .addr B1FD_A140             ; A13E
B1FD_A140:
    .addr B1FD_A144             ; A140
    .addr B1FD_A159             ; A142
B1FD_A144:
    .addr B1FD_A14D             ; A144
    .byte $10,$01,$00,$00,$00,$00,$0C
B1FD_A14D:
    LDA #$01                    ; A14D
    STA SubOrientation          ; A14F
    JSR SetMoveLimitsAcrossB    ; A152
    JSR RunPlacingSub           ; A155
    RTS                         ; A158
B1FD_A159:
; data region $3FA159-$3FA159 (table): bank 1FD $A159: the low byte of the handler address ($A162) that starts the record of object type 3, action 1 (action table word at $A142). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A15A-$A15C), which that code reaches only after loading byte 0 through the same pointer, so $A159 was read. Its own read flag is also the dummy read after the RTS at $A158
    .addr B1FD_A162             ; A159
    .byte $10,$01,$00,$00,$00,$00,$0F
B1FD_A162:
    LDA #$00                    ; A162
    STA SubOrientation          ; A164
    JSR SetMoveLimitsUprightB   ; A167
    JSR RunPlacingSub           ; A16A
    RTS                         ; A16D
B1FD_A16E:
; data region $3FA16E-$3FA16E (table): bank 1FD $A16E: the low byte of the first word ($A170, animation-set group 0) of object type 4's table, which the type table word at $A009 points to. EVTCVTFun reads it by LDA ($02),Y at $E972 with Y = 0 and the high byte $A16F by LDA ($02),Y at $E977 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A16F only as the second byte of this word); recordings read $A16F, so the load before it read $A16E. Its own read flag is also the dummy read after the RTS at $A16D
    .addr B1FD_A170             ; A16E
B1FD_A170:
    .addr B1FD_A172             ; A170
B1FD_A172:
    .addr B1FD_A176             ; A172
    .addr B1FD_A18B             ; A174
B1FD_A176:
    .addr B1FD_A17F             ; A176
    .byte $10,$01,$00,$00,$00,$00,$0D
B1FD_A17F:
    LDA #$01                    ; A17F
    STA SubOrientation          ; A181
    JSR SetMoveLimitsAcrossC    ; A184
    JSR RunPlacingSub           ; A187
    RTS                         ; A18A
B1FD_A18B:
; data region $3FA18B-$3FA18B (table): bank 1FD $A18B: the low byte of the handler address ($A194) that starts the record of object type 4, action 1 (action table word at $A174). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A18C-$A18E), which that code reaches only after loading byte 0 through the same pointer, so $A18B was read. Its own read flag is also the dummy read after the RTS at $A18A
    .addr B1FD_A194             ; A18B
    .byte $10,$01,$00,$00,$00,$00,$10
B1FD_A194:
; data region $3FA194-$3FA19F (code): bank 1FD $A194-$A19F: handler of the action record $A18B (object type 4, the fourth submarine being placed, action 1; action table word at $A174): LDA #$00 / STA $058C (SubOrientation) / JSR $A48E / JSR RunPlacingSub $A3A2 / RTS, the twin of the executed action-0 handler $A17F (LDA #$01 / JSR $A479). EVTRunFun enters it through the handler word once CheckTurnSub ($A40D: LDA $058C / STA EVTAction,X on B) has turned the fourth submarine, which no recording did. The bytes carry read flags and no execution flag; what read them was not traced
    LDA #$00                    ; A194
    STA SubOrientation          ; A196
    JSR SetMoveLimitsUprightC   ; A199
    JSR RunPlacingSub           ; A19C
    RTS                         ; A19F
B1FD_A1A0:
; data region $3FA1A0-$3FA1A0 (table): first byte of a data block right after an RTS: the word at file $3FA00F points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1FD_A1A2             ; A1A0
B1FD_A1A2:
    .addr B1FD_A1A4             ; A1A2
B1FD_A1A4:
    .addr B1FD_A1AE             ; A1A4
    .addr B1FD_A202             ; A1A6
    .addr B1FD_A261             ; A1A8
    .addr B1FD_A2A9             ; A1AA
    .addr B1FD_A2C4             ; A1AC
B1FD_A1AE:
    .addr B1FD_A1B8             ; A1AE
    .byte $10,$02,$00,$01,$00,$00,$17,$18
B1FD_A1B8:
    LDA EVTYPosiL,X             ; A1B8
    CMP ShotTargetY             ; A1BB
    BCC B1FD_A201               ; A1BE
    LDA ShotResult              ; A1C0
    CMP #$02                    ; A1C3
    BEQ B1FD_A1DE               ; A1C5
    LDA ShotResult              ; A1C7
    CMP #$03                    ; A1CA
    BEQ B1FD_A1E7               ; A1CC
    LDA ShotResult              ; A1CE
    CMP #$01                    ; A1D1
    BEQ B1FD_A1D5               ; A1D3
B1FD_A1D5:
    LDA #$13                    ; A1D5
    STA SndRequest              ; A1D7
    JSR SetShotActionFromResult ; A1DA
    RTS                         ; A1DD
B1FD_A1DE:
    LDA #$12                    ; A1DE
    STA SndRequest              ; A1E0
    JSR SetShotActionFromResult ; A1E3
    RTS                         ; A1E6
B1FD_A1E7:
; data region $3FA1E7-$3FA1E7 (code): bank 1FD $A1E7: the opcode of LDA #$14 at $A1E7 (LDA #$14 / STA $0CDF / JSR $A1F0 / RTS: sound request $14), the target of the executed BEQ $A1E7 at $A1CC (LDA $05B1 / CMP #$03 at $A1C7); the twin of the executed cases $A1D5 (sound $13) and $A1DE (sound $12). The dummy read after the RTS at $A1E6 accounts for its read flag; $A1E8-$A1EF carry a read flag and no execution flag in the log
    LDA #$14                    ; A1E7
    STA SndRequest              ; A1E9
    JSR SetShotActionFromResult ; A1EC
    RTS                         ; A1EF
SetShotActionFromResult:
; EVTAction = $05B1 and an animation change requested (EVTConvert bit 7); called by the type 7 action 0 handler at the target Y $0581 after the sound for the result
    LDA ShotResult              ; A1F0
    STA EVTAction,X             ; A1F3
    LDA EVTConvert,X            ; A1F6
    AND #$8F                    ; A1F9
    ORA #$80                    ; A1FB
    STA EVTConvert,X            ; A1FD
    RTS                         ; A200
B1FD_A201:
    RTS                         ; A201
B1FD_A202:
; data region $3FA202-$3FA202 (table): bank 1FD $A202: the low byte of the handler address ($A210) that starts the record of object type 7, action 1 (action table word at $A1A6). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A203-$A205), which that code reaches only after loading byte 0 through the same pointer, so $A202 was read. Its own read flag is also the dummy read after the RTS at $A201
    .addr B1FD_A210             ; A202
    .byte $08,$05,$00,$00,$00,$00,$05,$06,$07,$08,$09,$0A
B1FD_A210:
    JSR CheckAnimLastTick       ; A210
    BNE B1FD_A260               ; A213
    JSR ClearObject             ; A215
    TYA                         ; A218
    PHA                         ; A219
    JSR SpawnCursor             ; A21A
    PLA                         ; A21D
    TAY                         ; A21E
    TYA                         ; A21F
    PHA                         ; A220
    LDA #$04                    ; A221
    STA $04                     ; A223
    LDA #$08                    ; A225
    STA $05                     ; A227
    JSR DrawBoardMarkAtObject   ; A229
    PLA                         ; A22C
    TAY                         ; A22D
    JSR RecordHitOnComSub       ; A22E
    LDA ComSubHits              ; A231
    CMP #$04                    ; A234
    BNE B1FD_A260               ; A236
    LDA ComSubHits+1            ; A238
    CMP #$03                    ; A23B
    BNE B1FD_A260               ; A23D
    LDA ComSubHits+2            ; A23F
    CMP #$03                    ; A242
    BNE B1FD_A260               ; A244
    LDA ComSubHits+3            ; A246
    CMP #$02                    ; A249
    BCC B1FD_A260               ; A24B
    JSR ClearAllObjects         ; A24D
    LDA #$58                    ; A250
    STA DelayLo                 ; A252
    LDA #$01                    ; A255
    STA DelayHi                 ; A257
    LDA #$40                    ; A25A
    JSR SetStateMajor           ; A25C
    RTS                         ; A25F
B1FD_A260:
    RTS                         ; A260
B1FD_A261:
; data region $3FA261-$3FA261 (table): bank 1FD $A261: the low byte of the handler address ($A26F) that starts the record of object type 7, action 2 (action table word at $A1A8). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A262-$A264), which that code reaches only after loading byte 0 through the same pointer, so $A261 was read. Its own read flag is also the dummy read after the RTS at $A260
    .addr B1FD_A26F             ; A261
    .byte $08,$05,$00,$00,$00,$00,$00,$01,$01,$02,$03,$04
B1FD_A26F:
    JSR CheckAnimLastTick       ; A26F
    BNE B1FD_A2A8               ; A272
    JSR ClearObject             ; A274
    TYA                         ; A277
    PHA                         ; A278
    LDA #$00                    ; A279
    STA $04                     ; A27B
    LDA #$08                    ; A27D
    STA $05                     ; A27F
    JSR DrawBoardMarkAtObject   ; A281
    PLA                         ; A284
    TAY                         ; A285
    LDA ComTurnNext             ; A286
    CMP #$00                    ; A289
    BEQ B1FD_A299               ; A28B
    LDA #$01                    ; A28D
    STA TurnSign                ; A28F
    JSR DrawTurnSigns           ; A292
    JSR TakeComShot             ; A295
    RTS                         ; A298
B1FD_A299:
    JSR IncrementComMissCount   ; A299
    LDA #$00                    ; A29C
    STA TurnSign                ; A29E
    JSR DrawTurnSigns           ; A2A1
    JSR RespawnCursor           ; A2A4
    RTS                         ; A2A7
B1FD_A2A8:
    RTS                         ; A2A8
B1FD_A2A9:
; data region $3FA2A9-$3FA2A9 (table): bank 1FD $A2A9: the low byte of the handler address ($A2B7) that starts the record of object type 7, action 3 (action table word at $A1AA). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A4, $E9AA, $E9B0 and $E9B6 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A2AA-$A2AC), which that code reaches only after loading byte 0 through the same pointer, so $A2A9 was read. Its own read flag is also the dummy read after the RTS at $A2A8
    .addr B1FD_A2B7             ; A2A9
    .byte $08,$05,$00,$00,$00,$00,$05,$06,$07,$08,$09,$0A
B1FD_A2B7:
    JSR CheckAnimLastTick       ; A2B7
    BNE B1FD_A2C3               ; A2BA
    JSR ClearObject             ; A2BC
    JSR TakeComShot             ; A2BF
    RTS                         ; A2C2
B1FD_A2C3:
    RTS                         ; A2C3
B1FD_A2C4:
; data region $3FA2C4-$3FA2C4 (table): first byte of a data block right after an RTS: the word at file $3FA1AC points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1FD_A2D2             ; A2C4
    .byte $08,$05,$00,$00,$00,$00,$05,$06,$07,$08,$09,$0A
B1FD_A2D2:
    JSR CheckAnimLastTick       ; A2D2
    BNE B1FD_A2F1               ; A2D5
    JSR ClearObject             ; A2D7
    JSR RecordHitOnPlayerSub    ; A2DA
    LDA ComHitTotal             ; A2DD
    CLC                         ; A2E0
    ADC #$01                    ; A2E1
    STA ComHitTotal             ; A2E3
    LDA ComHitTotal             ; A2E6
    CMP #$0C                    ; A2E9
    BEQ B1FD_A2F2               ; A2EB
    JSR TakeComShot             ; A2ED
    RTS                         ; A2F0
B1FD_A2F1:
    RTS                         ; A2F1
B1FD_A2F2:
    LDA #$17                    ; A2F2
    STA SndRequest              ; A2F4
    JSR SpawnType8Object        ; A2F7
    RTS                         ; A2FA
B1FD_A2FB:
; data region $3FA2FB-$3FA2FB (table): bank 1FD $A2FB: the low byte of the first word ($A2FD, animation-set group 0) of object type 5's table, which the type table word at $A00B points to. EVTCVTFun reads it by LDA ($02),Y at $E972 with Y = 0 and the high byte $A2FC by LDA ($02),Y at $E977 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2FC only as the second byte of this word); recordings read $A2FC, so the load before it read $A2FB. Its own read flag is also the dummy read after the RTS at $A2FA
    .addr B1FD_A2FD             ; A2FB
B1FD_A2FD:
    .addr B1FD_A2FF             ; A2FD
B1FD_A2FF:
    .addr B1FD_A301             ; A2FF
B1FD_A301:
    .addr B1FD_A30A             ; A301
    .byte $80,$01,$00,$FF,$00,$00,$05
B1FD_A30A:
    .byte $BD,$40,$08,$C9,$84,$F0,$08,$BD,$40,$08,$C9,$7E,$F0,$01,$60,$A5
    .byte $3F,$D0,$04,$20,$13,$EA,$60,$BD,$B0,$08,$C9,$FF,$F0,$05,$A9,$80
    .byte $85,$3F,$60,$60
StepObjectByDpad:
; JumpTableA on the D-pad bits of PadPressed: X or Y speed +-$10 if the object is inside the limits $0586-$0589
    LDA PadPressed              ; A32E
    AND #$0F                    ; A330
    JSR JumpTableA              ; A332
    .word PressedOther          ; A335
    .word PressedRight          ; A337
    .word PressedLeft           ; A339
    .word PressedOther          ; A33B
    .word PressedDown           ; A33D
    .word PressedOther          ; A33F
    .word PressedOther          ; A341
    .word PressedOther          ; A343
    .word PressedUp             ; A345
    .word PressedOther          ; A347
    .word PressedOther          ; A349
    .word PressedOther          ; A34B
    .word PressedOther          ; A34D
    .word PressedOther          ; A34F
    .word PressedOther          ; A351
    .word PressedOther          ; A353
PressedOther:
    RTS                         ; A355
PressedLeft:
    LDA EVTXPosiL,X             ; A356
    CMP MoveLimitLeft           ; A359
    BCC PressedOther            ; A35C
    LDA #$F0                    ; A35E
    STA ObjSpeedXLo,X           ; A360
    LDA #$FF                    ; A363
    STA ObjSpeedXHi,X           ; A365
    RTS                         ; A368
PressedRight:
    LDA EVTXPosiL,X             ; A369
    CMP MoveLimitRight          ; A36C
    BCS PressedOther            ; A36F
    LDA #$10                    ; A371
    STA ObjSpeedXLo,X           ; A373
    LDA #$00                    ; A376
    STA ObjSpeedXHi,X           ; A378
    RTS                         ; A37B
PressedUp:
    LDA EVTYPosiL,X             ; A37C
    CMP MoveLimitTop            ; A37F
    BCC PressedOther            ; A382
    LDA #$F0                    ; A384
    STA ObjSpeedYLo,X           ; A386
    LDA #$FF                    ; A389
    STA ObjSpeedYHi,X           ; A38B
    RTS                         ; A38E
PressedDown:
    LDA EVTYPosiL,X             ; A38F
    CMP MoveLimitBottom         ; A392
    BCS PressedOther            ; A395
    LDA #$10                    ; A397
    STA ObjSpeedYLo,X           ; A399
    LDA #$00                    ; A39C
    STA ObjSpeedYHi,X           ; A39E
    RTS                         ; A3A1
RunPlacingSub:
; handler of the submarines being placed (types 1-4): StopObjectX/Y, StepObjectByDpad, B turns it, A places it
    JSR StopObjectX             ; A3A2
    JSR StopObjectY             ; A3A5
    JSR StepObjectByDpad        ; A3A8
    JSR CheckTurnSub            ; A3AB
    JSR CheckPlaceSub           ; A3AE
    RTS                         ; A3B1
CheckPlaceSub:
; on A: cursor X/Y to $058E/$058F, CheckSubOnBoard, CheckSubOverlaps; if free, ClearObject, DrawPlacedSub, RecordSubPlacement, SpawnCursor
    LDA PadPressed              ; A3B2
    AND #$80                    ; A3B4
    BEQ B1FD_A406               ; A3B6
    LDA EVTXPosiL,X             ; A3B8
    STA PlaceX                  ; A3BB
    LDA EVTYPosiL,X             ; A3BE
    STA PlaceY                  ; A3C1
    JSR CheckSubOnBoard         ; A3C4
    LDA PlaceCheck              ; A3C7
    CMP #$01                    ; A3CA
    BNE B1FD_A407               ; A3CC
    JSR GetSubBoardCell         ; A3CE
    JSR CheckSubOverlaps        ; A3D1
    LDA PlaceCheck              ; A3D4
    CMP #$02                    ; A3D7
    BNE B1FD_A407               ; A3D9
    JSR ClearObject             ; A3DB
    LDA #$00                    ; A3DE
    STA PlaceCheck              ; A3E0
    JSR DrawPlacedSub           ; A3E3
    JSR RecordSubPlacement      ; A3E6
    LDA #$68                    ; A3E9
    STA SpawnY                  ; A3EB
    LDA #$00                    ; A3EE
    STA SpawnYHi                ; A3F0
    LDA #$D0                    ; A3F3
    STA SpawnX                  ; A3F5
    LDA #$00                    ; A3F8
    STA SpawnXHi                ; A3FA
    LDA #$00                    ; A3FD
    STA SpawnFlags              ; A3FF
    JSR SpawnCursor             ; A402
    RTS                         ; A405
B1FD_A406:
    RTS                         ; A406
B1FD_A407:
    LDA #$00                    ; A407
    STA PlaceCheck              ; A409
    RTS                         ; A40C
CheckTurnSub:
; on B: EVTAction = $058C (orientation) and request an animation change (EVTConvert bit 7)
    LDA PadPressed              ; A40D
    AND #$40                    ; A40F
    BEQ B1FD_A424               ; A411
    LDA SubOrientation          ; A413
    STA EVTAction,X             ; A416
    LDA EVTConvert,X            ; A419
    AND #$8F                    ; A41C
    ORA #$80                    ; A41E
    STA EVTConvert,X            ; A420
    RTS                         ; A423
B1FD_A424:
    RTS                         ; A424
SetMoveLimitsAcrossA:
; movement limits $0586-$0589 (narrow in X, wide in Y), used by a handler that sets $058C = 1
    LDA #$3A                    ; A425
    STA MoveLimitLeft           ; A427
    LDA #$58                    ; A42A
    STA MoveLimitRight          ; A42C
    LDA #$56                    ; A42F
    STA MoveLimitTop            ; A431
    LDA #$A8                    ; A434
    STA MoveLimitBottom         ; A436
    RTS                         ; A439
SetMoveLimitsUprightA:
; movement limits $0586-$0589 (wide in X, narrow in Y), used by a handler that sets $058C = 0
    LDA #$1A                    ; A43A
    STA MoveLimitLeft           ; A43C
    LDA #$68                    ; A43F
    STA MoveLimitRight          ; A441
    LDA #$76                    ; A444
    STA MoveLimitTop            ; A446
    LDA #$98                    ; A449
    STA MoveLimitBottom         ; A44B
    RTS                         ; A44E
SetMoveLimitsAcrossB:
; movement limits $0586-$0589 used by two submarine types with $058C = 1
    LDA #$2A                    ; A44F
    STA MoveLimitLeft           ; A451
    LDA #$58                    ; A454
    STA MoveLimitRight          ; A456
    LDA #$56                    ; A459
    STA MoveLimitTop            ; A45B
    LDA #$A8                    ; A45E
    STA MoveLimitBottom         ; A460
    RTS                         ; A463
SetMoveLimitsUprightB:
; movement limits $0586-$0589 used by two submarine types with $058C = 0
    LDA #$1A                    ; A464
    STA MoveLimitLeft           ; A466
    LDA #$68                    ; A469
    STA MoveLimitRight          ; A46B
    LDA #$66                    ; A46E
    STA MoveLimitTop            ; A470
    LDA #$98                    ; A473
    STA MoveLimitBottom         ; A475
    RTS                         ; A478
SetMoveLimitsAcrossC:
; movement limits $0586-$0589 = X $2A-$68, Y $56-$A8, used by the type 4 handler that sets $058C = 1
    LDA #$2A                    ; A479
    STA MoveLimitLeft           ; A47B
    LDA #$68                    ; A47E
    STA MoveLimitRight          ; A480
    LDA #$56                    ; A483
    STA MoveLimitTop            ; A485
    LDA #$A8                    ; A488
    STA MoveLimitBottom         ; A48A
    RTS                         ; A48D
SetMoveLimitsUprightC:
; movement limits $0586-$0589 = X $1A-$68, Y $66-$A8, used by the type 4 handler that sets $058C = 0
; data region $3FA48E-$3FA48E (code): bank 1FD $A48E: the opcode of LDA #$1A that begins the routine at $A48E (four immediate stores to $0586-$0589, RTS; the twin of the executed routine at $A479), called by JSR $A48E at $A199 in the handler $A194 of the action record $A18B (object type 4, action 1, action table word at $A174), whose bytes recordings read. The dummy read after the RTS at $A48D accounts for its read flag; $A48F-$A4A2 and the handler $A194-$A19F carry a read flag and no execution flag in the log
    LDA #$1A                    ; A48E
    STA MoveLimitLeft           ; A490
    LDA #$68                    ; A493
    STA MoveLimitRight          ; A495
    LDA #$66                    ; A498
    STA MoveLimitTop            ; A49A
    LDA #$A8                    ; A49D
    STA MoveLimitBottom         ; A49F
    RTS                         ; A4A2
CheckSubOnBoard:
; $0590 = 1 if the position $058E/$058F is inside the box for submarine $0585 and orientation $058C (tables $A4E6-$A4F7)
    LDA SelectedSub             ; A4A3
    ASL A                       ; A4A6
    STA SubLoop                 ; A4A7
    LDA SubOrientation          ; A4AA
    CMP #$00                    ; A4AD
    BNE B1FD_A4BA               ; A4AF
    LDA SubLoop                 ; A4B1
    CLC                         ; A4B4
    ADC #$01                    ; A4B5
    STA SubLoop                 ; A4B7
B1FD_A4BA:
    LDA SubLoop                 ; A4BA
    ASL A                       ; A4BD
    TAY                         ; A4BE
    LDA B1FD_A4E6,Y             ; A4BF
    CMP PlaceY                  ; A4C2
    BCS B1FD_A4E5               ; A4C5
    LDA B1FD_A4E7,Y             ; A4C7
    CMP PlaceX                  ; A4CA
    BCS B1FD_A4E5               ; A4CD
    LDA B1FD_A4F6,Y             ; A4CF
    CMP PlaceY                  ; A4D2
    BCC B1FD_A4E5               ; A4D5
    LDA B1FD_A4F7,Y             ; A4D7
    CMP PlaceX                  ; A4DA
    BCC B1FD_A4E5               ; A4DD
    LDA #$01                    ; A4DF
    STA PlaceCheck              ; A4E1
    RTS                         ; A4E4
B1FD_A4E5:
    RTS                         ; A4E5
B1FD_A4E6:
; data region $3FA4E6-$3FA4E6 (table): bank 1FD $A4E6: the first byte ($0C) of entry 0 of the board box table read by LDA $A4E6,Y at $A4BF in CheckSubOnBoard with Y = 4 x SelectedSub $0585, + 2 when SubOrientation $058C is 0. Recordings read the next byte $A4E7, which only LDA $A4E7,Y at $A4C7 with Y = 0 reaches (Y is even), and the load at $A4BF comes before it with the same Y, so it read $A4E6. Its own read flag is also the dummy read after the RTS at $A4E5
    .byte $0C
B1FD_A4E7:
    .byte $25,$5C,$05,$0C,$15,$4C,$05,$0C,$15,$4C,$05,$0C,$15,$4C,$05
B1FD_A4F6:
    .byte $AC
B1FD_A4F7:
    .byte $65,$9C,$75,$AC,$65,$9C,$75,$AC,$65,$9C,$75,$AC,$75,$AC,$75
DrawPlacedSub:
; turn the cursor position into a board row/column ($05A6/$0597) and draw the submarine into the background with QueueScreenBlockX2
    LDA SelectedSub             ; A506
    STA SubLoop                 ; A509
    LDA SubOrientation          ; A50C
    CMP #$00                    ; A50F
    BNE B1FD_A51C               ; A511
    LDA SubLoop                 ; A513
    CLC                         ; A516
    ADC #$04                    ; A517
    STA SubLoop                 ; A519
B1FD_A51C:
    LDA SubLoop                 ; A51C
    ASL A                       ; A51F
    TAY                         ; A520
    LDA B1FD_A5BF,Y             ; A521
    STA WorkY                   ; A524
    LDA PlaceY                  ; A527
    SEC                         ; A52A
    SBC WorkY                   ; A52B
    STA PlaceY                  ; A52E
    STA BoardRow                ; A531
    LDA #$00                    ; A534
    STA PlaceRowSearch          ; A536
B1FD_A539:
    LDA PlaceRowSearch          ; A539
    ASL A                       ; A53C
    TAY                         ; A53D
    LDA B1FD_A5D0,Y             ; A53E
    STA WorkY                   ; A541
    LDA PlaceY                  ; A544
    CMP WorkY                   ; A547
    BCC B1FD_A55A               ; A54A
    LDA PlaceRowSearch          ; A54C
    CLC                         ; A54F
    ADC #$01                    ; A550
    STA PlaceRowSearch          ; A552
    CMP #$05                    ; A555
    BNE B1FD_A539               ; A557
    RTS                         ; A559
B1FD_A55A:
    LDA PlaceRowSearch          ; A55A
    ASL A                       ; A55D
    TAY                         ; A55E
    LDA B1FD_A5D9,Y             ; A55F
    CMP PlaceY                  ; A562
    BNE B1FD_A56C               ; A565
    LDA #$80                    ; A567
    STA PlaceRowAddOffset       ; A569
B1FD_A56C:
    LDA PlaceRowSearch          ; A56C
    ASL A                       ; A56F
    TAY                         ; A570
    LDA B1FD_A5CF,Y             ; A571
    STA $03                     ; A574
    JSR DrawPlacedSubAtColumn   ; A576
    RTS                         ; A579
DrawPlacedSubAtColumn:
; second half of DrawPlacedSub: column from $058E, block size and source from tables by $058D, QueueScreenBlockX2
    LDA SubLoop                 ; A57A
    ASL A                       ; A57D
    TAY                         ; A57E
    LDA B1FD_A5C0,Y             ; A57F
    STA WorkX                   ; A582
    LDA PlaceX                  ; A585
    SEC                         ; A588
    SBC WorkX                   ; A589
    STA WorkX                   ; A58C
    STA BoardColumn             ; A58F
    LDA BoardColumn             ; A592
    LSR A                       ; A595
    LSR A                       ; A596
    CLC                         ; A597
    ADC PlaceRowAddOffset       ; A598
    STA $02                     ; A59B
    LDA #$00                    ; A59D
    STA PlaceRowAddOffset       ; A59F
    LDA SubLoop                 ; A5A2
    ASL A                       ; A5A5
    TAY                         ; A5A6
    LDA B1FD_A5E3,Y             ; A5A7
    STA $06                     ; A5AA
    LDA B1FD_A5E4,Y             ; A5AC
    STA $07                     ; A5AF
    LDA B1FD_A5F3,Y             ; A5B1
    STA $04                     ; A5B4
    LDA B1FD_A5F4,Y             ; A5B6
    STA $05                     ; A5B9
    JSR QueueScreenBlockX2      ; A5BB
    RTS                         ; A5BE
B1FD_A5BF:
; data region $3FA5BF-$3FA5BF (table): bank 1FD $A5BF: the first byte ($08, the row offset) of entry 0 of the 8 offset pairs read by LDA $A5BF,Y at $A521 in DrawPlacedSub with Y = 2 x (SelectedSub $0585, + 4 when SubOrientation $058C is 0): entry 0 is submarine 0 with a nonzero orientation. Entries 1-7 and the second byte of entry 0 ($A5C0, read at $A57F with the same index) were read in recordings. Its own read flag is also the dummy read after the RTS at $A5BE
    .byte $08
B1FD_A5C0:
    .byte $28,$08,$18,$08,$18,$08,$18,$28,$08,$18,$08,$18,$08,$18,$08
B1FD_A5CF:
    .byte $02
B1FD_A5D0:
    .byte $60,$03,$80,$04,$A0,$05,$C0,$06,$E0
B1FD_A5D9:
    .byte $50,$00,$70,$00,$90,$00,$B0
; data region $3FA5E0-$3FA5E2 (table): bank 1FD: word table at $A5D9 (5 words $0050-$00D0, low bytes read by LDA $A5D9,Y at $A55F with Y = 2 x row 0-4, loop CMP #$05 at $A555): high byte of entry 3 and entry 4
    .byte $00,$D0,$00
B1FD_A5E3:
    .byte $08
B1FD_A5E4:
    .byte $02,$06,$02,$06,$02,$04,$02,$02,$08,$02,$06,$02,$06
; data region $3FA5F1-$3FA5F2 (table): bank 1FD: entry 7 of the block-size pairs at $A5E3/$A5E4 (read at $A5A7/$A5AC with Y = 2 x $0587; $0587 = submarine 0-3, +4 when $058C = 0 at $A6A3-$A6B6, so 8 entries)
    .byte $02,$04
B1FD_A5F3:
    .byte $90
B1FD_A5F4:
    .byte $09,$A0,$08,$A0,$08,$90,$08,$80,$09,$AC,$08,$AC,$08
; data region $3FA601-$3FA602 (table): bank 1FD: entry 7 of the source-address pairs at $A5F3/$A5F4 (read at $A5B1/$A5B6, same index as $A5E3: 8 entries)
    .byte $80,$08
RecordSubPlacement:
; JumpTableA on submarine $0585: mark it placed ($05AB+n = 1), store its row/column and orientation code (2 or 3) in $05A2+n
    LDA SelectedSub             ; A603
    AND #$03                    ; A606
    JSR JumpTableA              ; A608
    .word RecordPlacementSub0   ; A60B
    .word RecordPlacementSub1   ; A60D
    .word RecordPlacementSub2   ; A60F
; data region $3FA611-$3FA612 (table): jump table of 4 words after JSR JumpTableA at $A608 (bank 1FD), entries 3 not taken in recorded play; their targets $A67F decoded as code
    .word RecordPlacementSub3   ; A611
RecordPlacementSub0:
; RecordSubPlacement for submarine 0: $05AB = 1, row/column $05A6/$0597 into $0599/$059E, $05A2 = 2 (orientation $058C = 1) or 3
    LDA #$01                    ; A613
    STA SubInBoard              ; A615
    LDA BoardRow                ; A618
    STA SubRow+1                ; A61B
    LDA BoardColumn             ; A61E
    STA SubColumn+1             ; A621
    LDA SubOrientation          ; A624
    CMP #$01                    ; A627
    BEQ B1FD_A631               ; A629
    LDA #$03                    ; A62B
    STA SubPlaceState           ; A62D
    RTS                         ; A630
B1FD_A631:
    LDA #$02                    ; A631
    STA SubPlaceState           ; A633
    RTS                         ; A636
RecordPlacementSub1:
; submarine 1: $05AC, $059A/$059F, $05A3
    LDA #$01                    ; A637
    STA SubInBoard+1            ; A639
    LDA BoardRow                ; A63C
    STA SubRow+2                ; A63F
    LDA BoardColumn             ; A642
    STA SubColumn+2             ; A645
    LDA SubOrientation          ; A648
    CMP #$01                    ; A64B
    BEQ B1FD_A655               ; A64D
    LDA #$03                    ; A64F
    STA SubPlaceState+1         ; A651
    RTS                         ; A654
B1FD_A655:
    LDA #$02                    ; A655
    STA SubPlaceState+1         ; A657
    RTS                         ; A65A
RecordPlacementSub2:
; submarine 2: $05AD, $059B/$05A0, $05A4
    LDA #$01                    ; A65B
    STA SubInBoard+2            ; A65D
    LDA BoardRow                ; A660
    STA SubRow+3                ; A663
    LDA BoardColumn             ; A666
    STA SubColumn+3             ; A669
    LDA SubOrientation          ; A66C
    CMP #$01                    ; A66F
    BEQ B1FD_A679               ; A671
    LDA #$03                    ; A673
    STA SubPlaceState+2         ; A675
    RTS                         ; A678
B1FD_A679:
    LDA #$02                    ; A679
    STA SubPlaceState+2         ; A67B
    RTS                         ; A67E
RecordPlacementSub3:
; submarine 3: $05AE, $059C/$05A1, $05A5
    LDA #$01                    ; A67F
    STA SubInBoard+3            ; A681
    LDA BoardRow                ; A684
    STA SubRow+4                ; A687
    LDA BoardColumn             ; A68A
    STA SubColumn+4             ; A68D
    LDA SubOrientation          ; A690
    CMP #$01                    ; A693
    BEQ B1FD_A69D               ; A695
    LDA #$03                    ; A697
    STA SubPlaceState+3         ; A699
    RTS                         ; A69C
B1FD_A69D:
    LDA #$02                    ; A69D
    STA SubPlaceState+3         ; A69F
    RTS                         ; A6A2
GetSubBoardCell:
; board row $05A6 and column $0597 of the cursor for submarine $0585 / orientation $058C
    LDA SelectedSub             ; A6A3
    STA SubLoop                 ; A6A6
    LDA SubOrientation          ; A6A9
    CMP #$00                    ; A6AC
    BNE B1FD_A6B9               ; A6AE
    LDA SubLoop                 ; A6B0
    CLC                         ; A6B3
    ADC #$04                    ; A6B4
    STA SubLoop                 ; A6B6
B1FD_A6B9:
    LDA SubLoop                 ; A6B9
    ASL A                       ; A6BC
    TAY                         ; A6BD
    LDA B1FD_A6DF,Y             ; A6BE
    STA WorkY                   ; A6C1
    LDA PlaceY                  ; A6C4
    SEC                         ; A6C7
    SBC WorkY                   ; A6C8
    STA BoardRow                ; A6CB
    LDA B1FD_A6E0,Y             ; A6CE
    STA WorkX                   ; A6D1
    LDA PlaceX                  ; A6D4
    SEC                         ; A6D7
    SBC WorkX                   ; A6D8
    STA BoardColumn             ; A6DB
    RTS                         ; A6DE
B1FD_A6DF:
; data region $3FA6DF-$3FA6DF (table): bank 1FD $A6DF: the first byte ($08, the row offset) of entry 0 of the 8 row/column offset pairs read by LDA $A6DF,Y at $A6BE and LDA $A6E0,Y at $A6CE in GetSubBoardCell with Y = 2 x (SelectedSub $0585, + 4 when SubOrientation $058C is 0). Recordings read the second byte $A6E0, which only the load at $A6CE with Y = 0 reaches (Y is even), so the load at $A6BE before it read $A6DF. Its own read flag is also the dummy read after the RTS at $A6DE
    .byte $08
B1FD_A6E0:
    .byte $28,$08,$18,$08,$18,$08,$18,$28,$08,$18,$08,$18,$08
; data region $3FA6ED-$3FA6EE (table): bank 1FD: entry 7 of the row/column offset pairs at $A6DF/$A6E0 (read at $A6BE/$A6CE with Y = 2 x (submarine 0-3, +4 when $058C = 0), 8 entries)
    .byte $18,$08
CheckSubOverlaps:
; for each placed submarine ($05A2+n >= 2) test it against the new one (CheckSubOverlap); $0590 = 2 when none overlaps
    LDA #$00                    ; A6EF
    STA SubIndex                ; A6F1
ContinueSubOverlapCheck:
; loop head of CheckSubOverlaps: from placed submarine $05AF on, CheckSubOverlap for each with $05A2+n >= 2; none left: $0590 = 2 (re-entered by CheckSubOverlap)
    LDY SubIndex                ; A6F4
    LDA SubPlaceState,Y         ; A6F7
    CMP #$02                    ; A6FA
    BCS B1FD_A719               ; A6FC
    LDA SubIndex                ; A6FE
    CLC                         ; A701
    ADC #$01                    ; A702
    STA SubIndex                ; A704
    LDA SubIndex                ; A707
    CMP #$04                    ; A70A
    BCC ContinueSubOverlapCheck ; A70C
    LDA #$00                    ; A70E
    STA SubIndex                ; A710
    LDA #$02                    ; A713
    STA PlaceCheck              ; A715
    RTS                         ; A718
B1FD_A719:
    JSR CheckSubOverlap         ; A719
    RTS                         ; A71C
CheckSubOverlap:
; one placed submarine $05AF against the new one: CheckSubCells
    LDA SelectedSub             ; A71D
    ASL A                       ; A720
    TAY                         ; A721
    LDA B1FD_A770,Y             ; A722
    STA $00                     ; A725
    LDA B1FD_A770+1,Y           ; A727
    STA $01                     ; A72A
    LDY SubIndex                ; A72C
    LDA ($00),Y                 ; A72F
    STA TurnSign                ; A731
    LDY SubIndex                ; A734
    LDA SubPlaceState,Y         ; A737
    STA SunkSubNumber           ; A73A
    JSR CheckSubCells           ; A73D
    LDA FreeCellCount           ; A740
    CMP #$01                    ; A743
    BEQ B1FD_A748               ; A745
    RTS                         ; A747
B1FD_A748:
    LDA #$00                    ; A748
    STA FreeCellCount           ; A74A
    LDA SubIndex                ; A74D
    CLC                         ; A750
    ADC #$01                    ; A751
    STA SubIndex                ; A753
    LDA SubIndex                ; A756
    CMP #$04                    ; A759
    BCS B1FD_A761               ; A75B
    JSR ContinueSubOverlapCheck ; A75D
    RTS                         ; A760
B1FD_A761:
    LDA #$00                    ; A761
    STA SubIndex                ; A763
    LDA #$02                    ; A766
    STA PlaceCheck              ; A768
    RTS                         ; A76B
; data region $3FA76C-$3FA76F (unused): bank 1FD $A76C-$A76F: four bytes $00,$01,$02,$03 (the submarine numbers 0-3) between the RTS at $A76B and the pointer table $A770; no pointer, operand or indexed base in the module reaches them (the nearest indexed bases, $A6DF/$A6E0, are read with Y = 2 x (0-7) <= 14) and no recording read them
    .byte $00,$01,$02,$03
B1FD_A770:
    .addr B1FD_A778             ; A770
    .addr B1FD_A77C             ; A772
    .addr B1FD_A780             ; A774
    .addr B1FD_A784             ; A776
B1FD_A778:
; data region $3FA778-$3FA778 (unused): bank 1FD $A778: row 0 column 0 of the 4 x 4 pair table $A778/$A77C/$A780/$A784 (CheckSubOverlap $A71D: row = SelectedSub $0585 via the pointers at $A770, column = SubIndex $05AF); the diagonal is never read: CheckSubOverlaps ($A6F4) only passes submarines with SubPlaceState >= 2, and the held submarine has SubPlaceState 0 (PickListSub0-3 spawn it only while SubInBoard is 0; PickUpPlacedSub $B478 clears it; RecordSubPlacement $A3E6 runs after the check)
    .byte $00,$00
; data region $3FA77A-$3FA77B (table): bank 1FD: row 0 columns 2-3 of the pair table at $A778 (CheckSubOverlap $A72F: ($00),Y with the row pointer of SelectedSub $0585 from $A770, Y = SubIndex $05AF); read when submarine 0 is placed after 2 or 3 (PickSubFromList $B1C2 takes the four list entries in any order)
    .byte $08,$10
B1FD_A77C:
    .byte $18
; data region $3FA77D-$3FA77D (unused): bank 1FD $A77D: row 1 column 1 (diagonal) of the pair table at $A778; never read, as for $A778: the held submarine's own SubPlaceState is 0 when CheckSubOverlaps runs
    .byte $00
; data region $3FA77E-$3FA77F (table): bank 1FD: row 1 columns 2-3 of the pair table at $A778 (CheckSubOverlap $A72F, row SelectedSub 1, column SubIndex 2-3 with SubPlaceState >= 2); the list order is free (PickSubFromList $B1C2)
    .byte $20,$28
B1FD_A780:
    .byte $30,$38
; data region $3FA782-$3FA782 (unused): bank 1FD $A782: row 2 column 2 (diagonal) of the pair table at $A778; never read, as for $A778
    .byte $00
; data region $3FA783-$3FA783 (table): bank 1FD: row 2 column 3 of the pair table at $A778 (CheckSubOverlap $A72F, submarine 2 placed after submarine 3)
    .byte $40
B1FD_A784:
    .byte $48,$50,$58
; data region $3FA787-$3FA787 (unused): bank 1FD $A787: row 3 column 3 (diagonal) of the pair table at $A778; never read, as for $A778
    .byte $00
CheckSubCellOverlap:
; loop over the cells ($058D up to $057E) comparing row/column ranges; $0580 += 1 when no cell overlaps
    LDA SubLoop                 ; A788
    ASL A                       ; A78B
    TAY                         ; A78C
    LDA B1FD_A807,Y             ; A78D
    STA WorkY                   ; A790
    LDA BoardRow                ; A793
    CLC                         ; A796
    ADC WorkY                   ; A797
    STA WorkY                   ; A79A
    LDA WorkY                   ; A79D
    CMP SubRow                  ; A7A0
    BCC B1FD_A7E7               ; A7A3
    LDA SubLoop                 ; A7A5
    ASL A                       ; A7A8
    TAY                         ; A7A9
    LDA B1FD_A806,Y             ; A7AA
    STA WorkX                   ; A7AD
    LDA BoardColumn             ; A7B0
    CLC                         ; A7B3
    ADC WorkX                   ; A7B4
    STA WorkX                   ; A7B7
    LDA WorkX                   ; A7BA
    CMP SubColumn               ; A7BD
    BCC B1FD_A7E7               ; A7C0
    LDA SubColumn               ; A7C2
    CLC                         ; A7C5
    ADC CellScreenX             ; A7C6
    STA DelayHi                 ; A7C9
    LDA SubRow                  ; A7CC
    CLC                         ; A7CF
    ADC CellScreenY             ; A7D0
    STA DelayLo                 ; A7D3
    LDA WorkY                   ; A7D6
    CMP DelayLo                 ; A7D9
    BCS B1FD_A7E7               ; A7DC
    LDA WorkX                   ; A7DE
    CMP DelayHi                 ; A7E1
    BCS B1FD_A7E7               ; A7E4
    RTS                         ; A7E6
B1FD_A7E7:
    LDA SubLoop                 ; A7E7
    CLC                         ; A7EA
    ADC #$01                    ; A7EB
    STA SubLoop                 ; A7ED
    LDA SubLoop                 ; A7F0
    CMP DelayRunning            ; A7F3
    BCC B1FD_A802               ; A7F6
    LDA FreeCellCount           ; A7F8
    CLC                         ; A7FB
    ADC #$01                    ; A7FC
    STA FreeCellCount           ; A7FE
    RTS                         ; A801
B1FD_A802:
    JMP CheckSubCellOverlap     ; A802
; data region $3FA805-$3FA805 (unused): bank 1FD $A805: RTS after JMP CheckSubCellOverlap at $A802; no branch or jump reaches it
    .byte $60
B1FD_A806:
    .byte $00
B1FD_A807:
    .byte $00,$10,$00,$20,$00,$30,$00,$00,$00,$00,$10,$00,$20,$00,$30
CheckSubCells:
; set up the row/column and cell range of placed submarine $05AA, then CheckSubCellRange
    LDY TurnSign                ; A816
    LDA B1FD_A897,Y             ; A819
    TAY                         ; A81C
    LDA SubRow,Y                ; A81D
    STA SubRow                  ; A820
    LDY TurnSign                ; A823
    LDA B1FD_A898,Y             ; A826
    TAY                         ; A829
    LDA SubColumn,Y             ; A82A
    STA SubColumn               ; A82D
    LDA SubOrientation          ; A830
    CMP #$00                    ; A833
    BNE B1FD_A849               ; A835
    LDA #$04                    ; A837
    STA SubLoop                 ; A839
    LDY TurnSign                ; A83C
    LDA B1FD_A899,Y             ; A83F
    STA DelayRunning            ; A842
    JSR CheckSubCellRange       ; A845
    RTS                         ; A848
B1FD_A849:
    LDA #$00                    ; A849
    STA SubLoop                 ; A84B
    LDY TurnSign                ; A84E
    LDA B1FD_A89A,Y             ; A851
    STA DelayRunning            ; A854
    JSR CheckSubCellRange       ; A857
    RTS                         ; A85A
CheckSubCellRange:
; picks the size offsets ($05A8/$05A9) by orientation $0579 and runs CheckSubCellOverlap
    LDA SunkSubNumber           ; A85B
    CMP #$02                    ; A85E
    BEQ B1FD_A86A               ; A860
    LDA SunkSubNumber           ; A862
    CMP #$03                    ; A865
    BEQ B1FD_A881               ; A867
    RTS                         ; A869
B1FD_A86A:
    LDA TurnSign                ; A86A
    TAY                         ; A86D
    LDA B1FD_A89B,Y             ; A86E
    STA CellScreenX             ; A871
    LDY TurnSign                ; A874
    LDA B1FD_A89C,Y             ; A877
    STA CellScreenY             ; A87A
    JSR CheckSubCellOverlap     ; A87D
    RTS                         ; A880
B1FD_A881:
    LDY TurnSign                ; A881
    LDA B1FD_A89D,Y             ; A884
    STA CellScreenX             ; A887
    LDY TurnSign                ; A88A
    LDA B1FD_A89E,Y             ; A88D
    STA CellScreenY             ; A890
    JSR CheckSubCellOverlap     ; A893
    RTS                         ; A896
B1FD_A897:
; data region $3FA897-$3FA897 (table): bank 1FD $A897: byte 0 ($02) of record 0 of the 8-byte submarine pair records read by LDA $A897,Y at $A819 in CheckSubCells with Y = TurnSign $05AA, here a record offset from the lists of $A770 ($00, $08, $10 ...; CheckSubOverlap $A72F). Recordings read byte 1 of record 0 at $A898, which only LDA $A898,Y at $A826 with Y = 0 reaches (Y is a multiple of 8), and the load at $A819 comes before it with the same Y, so it read $A897. Its own read flag is also the dummy read after the RTS at $A896
    .byte $02
B1FD_A898:
    .byte $02
B1FD_A899:
    .byte $08
B1FD_A89A:
    .byte $04
B1FD_A89B:
    .byte $30
B1FD_A89C:
    .byte $10
B1FD_A89D:
    .byte $10
B1FD_A89E:
    .byte $30,$03,$03,$08,$04,$30,$10,$10,$30,$04,$04,$08,$04,$20,$10,$10
    .byte $20,$01,$01,$07,$03,$40,$10,$10,$40,$03,$03,$07,$03,$30,$10,$10
    .byte $30,$04,$04,$07,$03,$20,$10,$10,$20,$01,$01,$07,$03,$40,$10,$10
    .byte $40,$02,$02,$07,$03,$30,$10,$10,$30,$04,$04,$07,$03,$20,$10,$10
    .byte $20,$01,$01,$06,$02,$40,$10,$10,$40,$02,$02,$06,$02,$30,$10,$10
    .byte $30,$03,$03,$06,$02,$30,$10
; data region $3FA8F5-$3FA8F6 (table): bank 1FD: bytes 6-7 of the last 8-byte record ($58, pair 3/2 of the table at $A778) at $A897: read at $A884/$A88D (B1FD_A89D/A89E + TurnSign) when the placed submarine 2 is upright (SubPlaceState 3, CheckSubCellRange $A867); orientation is the player's choice (CheckTurnSub $A40D, RecordPlacementSub2 stores 3)
    .byte $10,$30
CheckAllSubsPlaced:
; on A, when all four $05A2-$05A5 >= 2: sound $15 and start the next phase
    LDA PadPressed              ; A8F7
    AND #$80                    ; A8F9
    BEQ B1FD_A954               ; A8FB
    LDA SubPlaceState           ; A8FD
    CMP #$02                    ; A900
    BCC B1FD_A954               ; A902
    LDA SubPlaceState+1         ; A904
    CMP #$02                    ; A907
    BCC B1FD_A954               ; A909
    LDA SubPlaceState+2         ; A90B
    CMP #$02                    ; A90E
    BCC B1FD_A954               ; A910
    LDA SubPlaceState+3         ; A912
    CMP #$02                    ; A915
    BCC B1FD_A954               ; A917
    LDA #$15                    ; A919
    STA SndRequest              ; A91B
    LDA #$00                    ; A91E
    STA ListIndex               ; A920
    LDA #$01                    ; A923
    STA BattlePhase             ; A925
    JSR DrawFiveRowBlocks       ; A928
    JSR PlaceComSubsRandomly    ; A92B
    JSR MarkPlacedSubsOnBoard   ; A92E
    JSR MarkRandomComCells      ; A931
    JSR ClearObject             ; A934
    LDA #$68                    ; A937
    STA SpawnY                  ; A939
    LDA #$00                    ; A93C
    STA SpawnYHi                ; A93E
    LDA #$D0                    ; A941
    STA SpawnX                  ; A943
    LDA #$00                    ; A946
    STA SpawnXHi                ; A948
    LDA #$00                    ; A94B
    STA SpawnFlags              ; A94D
    JSR SpawnCursor             ; A950
    RTS                         ; A953
B1FD_A954:
    RTS                         ; A954
DrawFiveRowBlocks:
; after all submarines are placed: five 10 x 2 blocks from screen offset $0AE2 at PPU $0264, $02E4, $0364, $03E4, $0464, one per frame
    LDA #$00                    ; A955
    STA ListIndex               ; A957
B1FD_A95A:
    LDA #$0A                    ; A95A
    STA $05                     ; A95C
    LDA #$E2                    ; A95E
    STA $04                     ; A960
    LDA #$0A                    ; A962
    STA $06                     ; A964
    LDA #$02                    ; A966
    STA $07                     ; A968
    LDA ListIndex               ; A96A
    ASL A                       ; A96D
    TAY                         ; A96E
    LDA B1FD_A997,Y             ; A96F
    STA $02                     ; A972
    LDA B1FD_A998,Y             ; A974
    STA $03                     ; A977
    JSR QueueScreenBlockX2      ; A979
    LDA NMIFlag                 ; A97C
    AND #$7F                    ; A97E
    STA NMIFlag                 ; A980
    JSR WaitNMI                 ; A982
    LDA ListIndex               ; A985
    CLC                         ; A988
    ADC #$01                    ; A989
    STA ListIndex               ; A98B
    LDA ListIndex               ; A98E
    CMP #$05                    ; A991
    BCC B1FD_A95A               ; A993
    RTS                         ; A995
; data region $3FA996-$3FA996 (unused): bank 1FD $A996: a second RTS right after the RTS at $A995 that ends the never-run code the line before identifies, followed by the word table at $A997; no operand or pointer in banks 1F8-1FF gives $A996 (the byte pair $96 $A9 at $941C of bank 1FB lies across decoded instructions) and no branch in bank 1FD targets it. Its only read flag is the dummy read after the RTS at $A995
    .byte $60
B1FD_A997:
    .byte $64
B1FD_A998:
    .byte $02,$E4,$02,$64,$03,$E4,$03,$64,$04
DrawBoardMarkAtObject:
; 2 x 2 block from the screen offset in $04/$05 (set by the caller: $0804 after a hit on the computer, $0800 after a miss) at the PPU cell under object X (Y - 8, X - 8)
    LDA EVTYPosiL,X             ; A9A1
    SEC                         ; A9A4
    SBC #$08                    ; A9A5
    STA WorkY                   ; A9A7
    LDA WorkY                   ; A9AA
    LSR A                       ; A9AD
    LSR A                       ; A9AE
    LSR A                       ; A9AF
    LSR A                       ; A9B0
    LSR A                       ; A9B1
    STA $03                     ; A9B2
    LDA WorkY                   ; A9B4
    LSR A                       ; A9B7
    AND #$0F                    ; A9B8
    ASL A                       ; A9BA
    ASL A                       ; A9BB
    ASL A                       ; A9BC
    ASL A                       ; A9BD
    STA WorkY                   ; A9BE
    LDA EVTXPosiL,X             ; A9C1
    SEC                         ; A9C4
    SBC #$08                    ; A9C5
    STA WorkX                   ; A9C7
    LDA WorkX                   ; A9CA
    LSR A                       ; A9CD
    LSR A                       ; A9CE
    STA WorkX                   ; A9CF
    LDA WorkX                   ; A9D2
    CLC                         ; A9D5
    ADC WorkY                   ; A9D6
    STA $02                     ; A9D9
    LDA #$02                    ; A9DB
    STA $06                     ; A9DD
    LDA #$02                    ; A9DF
    STA $07                     ; A9E1
    JSR QueueScreenBlockX2      ; A9E3
    RTS                         ; A9E6
TakeComShot:
; random cell 0-48 of the player's board $0608 (RandomSeed & $3F, retried >= $31); cell 1-4: $05C7 = 0, $05B1 = 4; cell 0: $05C7 + 1, retried once it reaches $05CF, else cell = 5, $05B1 = 2, $05C3 = 0; cell 5: retried; then SpawnType7AboveCell
    JSR ClearObject             ; A9E7
    JSR RandomNext              ; A9EA
    LDA RandomSeed              ; A9ED
    AND #$3F                    ; A9EF
    STA CellIndex               ; A9F1
    LDA CellIndex               ; A9F4
    CMP #$31                    ; A9F7
    BCS TakeComShot             ; A9F9
    LDA CellIndex               ; A9FB
    ASL A                       ; A9FE
    TAY                         ; A9FF
    LDA B1FD_B82E,Y             ; AA00
    STA CellScreenX             ; AA03
    LDA B1FD_B82D,Y             ; AA06
    STA CellScreenY             ; AA09
    LDY CellIndex               ; AA0C
    LDA PlayerBoard,Y           ; AA0F
    CMP #$00                    ; AA12
    BEQ B1FD_AA47               ; AA14
    LDA PlayerBoard,Y           ; AA16
    CMP #$01                    ; AA19
    BEQ B1FD_AA36               ; AA1B
    LDA PlayerBoard,Y           ; AA1D
    CMP #$02                    ; AA20
    BEQ B1FD_AA36               ; AA22
    LDA PlayerBoard,Y           ; AA24
    CMP #$03                    ; AA27
    BEQ B1FD_AA36               ; AA29
    LDA PlayerBoard,Y           ; AA2B
    CMP #$04                    ; AA2E
    BEQ B1FD_AA36               ; AA30
    JMP TakeComShot             ; AA32
; data region $3FAA35-$3FAA35 (unused): bank 1FD $AA35: RTS after JMP TakeComShot at $AA32; no branch or jump reaches it
    .byte $60
B1FD_AA36:
    LDA #$00                    ; AA36
    STA ComMissStreak           ; AA38
    LDA #$04                    ; AA3B
    STA ShotResult              ; AA3D
    JSR ClearObject             ; AA40
    JSR SpawnType7AboveCell     ; AA43
    RTS                         ; AA46
B1FD_AA47:
    LDA ComMissStreak           ; AA47
    CLC                         ; AA4A
    ADC #$01                    ; AA4B
    STA ComMissStreak           ; AA4D
    LDA ComMissStreak           ; AA50
    CMP LevelMissLimit          ; AA53
    BCS TakeComShot             ; AA56
    LDY CellIndex               ; AA58
    LDA #$05                    ; AA5B
    STA PlayerBoard,Y           ; AA5D
    LDA #$02                    ; AA60
    STA ShotResult              ; AA62
    LDA #$00                    ; AA65
    STA ComTurnNext             ; AA67
    JSR ClearObject             ; AA6A
    JSR SpawnType7AboveCell     ; AA6D
    RTS                         ; AA70
MarkPlacedSubsOnBoard:
; for submarines 0-3: finds the board cell of row/column $0599+n/$059E+n (cell table $B82D) and writes the submarine number 1-4 into its cells at $0608 (length and step by orientation $05A2+n)
; data region $3FAA71-$3FAB32 (code): bank 1FD $AA71-$AB33: reached from the not-taken side of BCC $A917
    LDA #$00                    ; AA71
    STA SubIndex                ; AA73
B1FD_AA76:
    LDA #$00                    ; AA76
    STA SubLoop                 ; AA78
    STA DelayHi                 ; AA7B
    LDY SubIndex                ; AA7E
    LDA B1FD_AB48,Y             ; AA81
    STA SunkSubNumber           ; AA84
    LDY SubIndex                ; AA87
    LDA B1FD_AB48,Y             ; AA8A
    TAY                         ; AA8D
    LDA SubRow,Y                ; AA8E
    STA SubRow                  ; AA91
    LDY SubIndex                ; AA94
    LDA B1FD_AB48,Y             ; AA97
    TAY                         ; AA9A
    LDA SubColumn,Y             ; AA9B
    STA SubColumn               ; AA9E
B1FD_AAA1:
    LDA SubLoop                 ; AAA1
    ASL A                       ; AAA4
    TAY                         ; AAA5
    LDA B1FD_B82E,Y             ; AAA6
    CMP SubColumn               ; AAA9
    BNE B1FD_AB1F               ; AAAC
    LDA B1FD_B82D,Y             ; AAAE
    CMP SubRow                  ; AAB1
    BNE B1FD_AB1F               ; AAB4
    LDA SubIndex                ; AAB6
    ASL A                       ; AAB9
    TAY                         ; AABA
    LDA B1FD_AB41,Y             ; AABB
    STA DelayLo                 ; AABE
    LDY SubIndex                ; AAC1
    LDA SubPlaceState,Y         ; AAC4
    CMP #$02                    ; AAC7
    BEQ B1FD_AADF               ; AAC9
    LDA SubIndex                ; AACB
    ASL A                       ; AACE
    TAY                         ; AACF
    LDA B1FD_AB40,Y             ; AAD0
    STA DelayLo                 ; AAD3
    LDA DelayHi                 ; AAD6
    CLC                         ; AAD9
    ADC #$04                    ; AADA
    STA DelayHi                 ; AADC
B1FD_AADF:
    LDY DelayHi                 ; AADF
    LDA B1FD_AB38,Y             ; AAE2
    CLC                         ; AAE5
    ADC SubLoop                 ; AAE6
    STA SubLoop                 ; AAE9
    LDY SubLoop                 ; AAEC
    LDA SunkSubNumber           ; AAEF
    STA PlayerBoard,Y           ; AAF2
    LDA DelayHi                 ; AAF5
    CLC                         ; AAF8
    ADC #$01                    ; AAF9
    STA DelayHi                 ; AAFB
    LDA DelayHi                 ; AAFE
    CMP DelayLo                 ; AB01
    BNE B1FD_AADF               ; AB04
    LDA SubIndex                ; AB06
    CLC                         ; AB09
    ADC #$01                    ; AB0A
    STA SubIndex                ; AB0C
    LDA SubIndex                ; AB0F
    CMP #$04                    ; AB12
    BCC B1FD_AB34               ; AB14
    LDA #$00                    ; AB16
    STA SubIndex                ; AB18
    STA SubLoop                 ; AB1B
    RTS                         ; AB1E
B1FD_AB1F:
    LDA SubLoop                 ; AB1F
    CLC                         ; AB22
    ADC #$01                    ; AB23
    STA SubLoop                 ; AB25
    LDA SubLoop                 ; AB28
    CMP #$32                    ; AB2B
    BNE B1FD_AB30               ; AB2D
    RTS                         ; AB2F
B1FD_AB30:
    JMP B1FD_AAA1               ; AB30
; data region $3FAB33-$3FAB33 (unused): bank 1FD $AB33: RTS after JMP $AAA1 at $AB30; no branch or jump reaches it
    RTS                         ; AB33
B1FD_AB34:
; data region $3FAB34-$3FAB36 (code): bank 1FD $AB34-$AB37: reached from the not-taken side of BCC $A917
    JMP B1FD_AA76               ; AB34
; data region $3FAB37-$3FAB37 (unused): bank 1FD $AB37: RTS after JMP $AA76 at $AB34; no branch or jump reaches it
    .byte $60
B1FD_AB38:
    .byte $00,$01,$01,$01
; data region $3FAB3C-$3FAB40 (table): bank 1FD: MarkPlacedSubsOnBoard ($AA71): cell steps $AB38 entries 4-7 ($00,$07,$07,$07, read at $AAE2 with Y = DelayHi 4-7 for an upright submarine) and $AB40 (length bound 8 for upright submarine 0, read at $AAD0 with Y = 2 x SubIndex); the upright path runs when SubPlaceState = 3 (the player's orientation, RecordPlacementSub0 $A62B)
    .byte $00,$07,$07,$07
B1FD_AB40:
    .byte $08
B1FD_AB41:
    .byte $04,$07,$03,$07,$03,$06,$02
B1FD_AB48:
    .byte $01,$02,$03,$04
RecordHitOnPlayerSub:
; JumpTableA on the player's cell $0608+$05A7 & 7 (HitPlayerSub0-3); type 7 action 4 handler
    LDY CellIndex               ; AB4C
    LDA PlayerBoard,Y           ; AB4F
    AND #$07                    ; AB52
    JSR JumpTableA              ; AB54
; data region $3FAB57-$3FAB58 (table): bank 1FD: entry 0 (SkipPlayerCellHit) of the JumpTableA table after JSR at $AB54, index PlayerBoard,Y AND #$07 (cell value 0 = empty)
    .word SkipPlayerCellHit     ; AB57
    .word HitPlayerSub0         ; AB59
    .word HitPlayerSub1         ; AB5B
    .word HitPlayerSub2         ; AB5D
    .word HitPlayerSub3         ; AB5F
; data region $3FAB61-$3FAB62 (table): bank 1FD: entry 5 (SkipPlayerCellHit) of the JumpTableA table after JSR at $AB54, index PlayerBoard,Y AND #$07
    .word SkipPlayerCellHit     ; AB61
SkipPlayerCellHit:
; RTS: jump-table entries 0 and 5 of RecordHitOnPlayerSub
    RTS                         ; AB63
HitPlayerSub0:
; submarine 0 (4 cells, row/column $0599/$059E): MarkHitOnPlayerSubCell, MarkHitInSubList, hits $05C9 + 1; at 4 DrawSunkPlayerSub
    LDA #$00                    ; AB64
    STA SubLoop                 ; AB66
    LDA #$04                    ; AB69
    STA DelayLo                 ; AB6B
    LDA SubColumn+1             ; AB6E
    STA DelayHi                 ; AB71
    LDA SubRow+1                ; AB74
    STA DelayRunning            ; AB77
    JSR MarkHitOnPlayerSubCell  ; AB7A
    JSR MarkHitInSubList        ; AB7D
    LDA #$00                    ; AB80
    STA SunkSubNumber           ; AB82
    LDA PlayerSubHits           ; AB85
    CLC                         ; AB88
    ADC #$01                    ; AB89
    STA PlayerSubHits           ; AB8B
    CMP #$04                    ; AB8E
    BEQ B1FD_AB93               ; AB90
    RTS                         ; AB92
B1FD_AB93:
    JSR DrawSunkPlayerSub       ; AB93
    RTS                         ; AB96
HitPlayerSub1:
; submarine 1 (3 cells, $059A/$059F), hits $05CA; at 3 DrawSunkPlayerSub
    LDA #$01                    ; AB97
    STA SubLoop                 ; AB99
    LDA #$03                    ; AB9C
    STA DelayLo                 ; AB9E
    LDA SubColumn+2             ; ABA1
    STA DelayHi                 ; ABA4
    LDA SubRow+2                ; ABA7
    STA DelayRunning            ; ABAA
    JSR MarkHitOnPlayerSubCell  ; ABAD
    JSR MarkHitInSubList        ; ABB0
    LDA #$01                    ; ABB3
    STA SunkSubNumber           ; ABB5
    LDA PlayerSubHits+1         ; ABB8
    CLC                         ; ABBB
    ADC #$01                    ; ABBC
    STA PlayerSubHits+1         ; ABBE
    CMP #$03                    ; ABC1
    BEQ B1FD_AB93               ; ABC3
    RTS                         ; ABC5
HitPlayerSub2:
; submarine 2 (3 cells, $059B/$05A0), hits $05CB; at 3 DrawSunkPlayerSub
    LDA #$02                    ; ABC6
    STA SubLoop                 ; ABC8
    LDA #$03                    ; ABCB
    STA DelayLo                 ; ABCD
    LDA SubColumn+3             ; ABD0
    STA DelayHi                 ; ABD3
    LDA SubRow+3                ; ABD6
    STA DelayRunning            ; ABD9
    JSR MarkHitOnPlayerSubCell  ; ABDC
    JSR MarkHitInSubList        ; ABDF
    LDA #$02                    ; ABE2
    STA SunkSubNumber           ; ABE4
    LDA PlayerSubHits+2         ; ABE7
    CLC                         ; ABEA
    ADC #$01                    ; ABEB
    STA PlayerSubHits+2         ; ABED
    CMP #$03                    ; ABF0
    BEQ B1FD_AB93               ; ABF2
    RTS                         ; ABF4
HitPlayerSub3:
; submarine 3 (2 cells, $059C/$05A1), hits $05CC; at 2 DrawSunkPlayerSub
    LDA #$03                    ; ABF5
    STA SubLoop                 ; ABF7
    LDA #$02                    ; ABFA
    STA DelayLo                 ; ABFC
    LDA SubColumn+4             ; ABFF
    STA DelayHi                 ; AC02
    LDA SubRow+4                ; AC05
    STA DelayRunning            ; AC08
    JSR MarkHitOnPlayerSubCell  ; AC0B
    JSR MarkHitInSubList        ; AC0E
    LDA #$03                    ; AC11
    STA SunkSubNumber           ; AC13
    LDA PlayerSubHits+3         ; AC16
    CLC                         ; AC19
    ADC #$01                    ; AC1A
    STA PlayerSubHits+3         ; AC1C
    CMP #$02                    ; AC1F
    BEQ B1FD_AC24               ; AC21
    RTS                         ; AC23
B1FD_AC24:
    JSR DrawSunkPlayerSub       ; AC24
    RTS                         ; AC27
MarkHitOnPlayerSubCell:
; cell $0608+$05A7 = 5; steps along submarine $058D from its row/column ($057D/$057E, steps $ACD4, +4 when upright) to the hit cell $05A8/$05A9, segment in $058B, then DrawPlayerSubHitSegment
    LDA #$00                    ; AC28
    STA ListIndex               ; AC2A
    LDY CellIndex               ; AC2D
    LDA #$05                    ; AC30
    STA PlayerBoard,Y           ; AC32
    LDY SubLoop                 ; AC35
    LDA SubPlaceState,Y         ; AC38
    CMP #$02                    ; AC3B
    BEQ B1FD_AC4D               ; AC3D
    LDA DelayLo                 ; AC3F
    CLC                         ; AC42
    ADC #$04                    ; AC43
    STA DelayLo                 ; AC45
    LDA #$04                    ; AC48
    STA ListIndex               ; AC4A
B1FD_AC4D:
    LDA ListIndex               ; AC4D
    ASL A                       ; AC50
    TAY                         ; AC51
    LDA B1FD_ACD5,Y             ; AC52
    CLC                         ; AC55
    ADC DelayHi                 ; AC56
    STA DelayHi                 ; AC59
    CMP CellScreenX             ; AC5C
    BNE B1FD_AC74               ; AC5F
    LDA B1FD_ACD4,Y             ; AC61
    CLC                         ; AC64
    ADC DelayRunning            ; AC65
    STA DelayRunning            ; AC68
    CMP CellScreenY             ; AC6B
    BNE B1FD_AC74               ; AC6E
    JSR DrawPlayerSubHitSegment ; AC70
    RTS                         ; AC73
B1FD_AC74:
    LDA ListIndex               ; AC74
    CLC                         ; AC77
    ADC #$01                    ; AC78
    STA ListIndex               ; AC7A
    CMP DelayLo                 ; AC7D
    BNE B1FD_AC4D               ; AC80
    RTS                         ; AC82
DrawPlayerSubHitSegment:
; 2 x 2 block for segment $058B of submarine $058D (per-submarine tables at $ACE4) at the PPU cell of $057D/$057E
    LDA SubLoop                 ; AC83
    ASL A                       ; AC86
    TAY                         ; AC87
    LDA B1FD_ACE4,Y             ; AC88
    STA $00                     ; AC8B
    LDA B1FD_ACE4+1,Y           ; AC8D
    STA $01                     ; AC90
    LDA ListIndex               ; AC92
    ASL A                       ; AC95
    TAY                         ; AC96
    LDA ($00),Y                 ; AC97
    STA $05                     ; AC99
    INY                         ; AC9B
    LDA ($00),Y                 ; AC9C
    STA $04                     ; AC9E
    LDA #$02                    ; ACA0
    STA $06                     ; ACA2
    LDA #$02                    ; ACA4
    STA $07                     ; ACA6
    LDA DelayRunning            ; ACA8
    LSR A                       ; ACAB
    LSR A                       ; ACAC
    LSR A                       ; ACAD
    LSR A                       ; ACAE
    LSR A                       ; ACAF
    STA $03                     ; ACB0
    LDA DelayRunning            ; ACB2
    LSR A                       ; ACB5
    AND #$0F                    ; ACB6
    ASL A                       ; ACB8
    ASL A                       ; ACB9
    ASL A                       ; ACBA
    ASL A                       ; ACBB
    STA WorkY                   ; ACBC
    LDA DelayHi                 ; ACBF
    LSR A                       ; ACC2
    LSR A                       ; ACC3
    STA WorkX                   ; ACC4
    LDA WorkX                   ; ACC7
    CLC                         ; ACCA
    ADC WorkY                   ; ACCB
    STA $02                     ; ACCE
    JSR QueueScreenBlockX2      ; ACD0
    RTS                         ; ACD3
B1FD_ACD4:
; data region $3FACD4-$3FACD4 (table): bank 1FD $ACD4: the first byte ($00, the row step) of entry 0 of the 8 cell-step pairs read by LDA $ACD5,Y at $AC52 and LDA $ACD4,Y at $AC61 in MarkHitOnPlayerSubCell with Y = 2 x ListIndex $058B; ListIndex starts at 0 for a submarine lying across (LDA #$00 at $AC28; 4 when upright), and the load at $AC61 runs when the column matches at $AC5C, so entry 0 is read for a hit on the first cell of a submarine lying across. Its own read flag is also the dummy read after the RTS at $ACD3
    .byte $00
B1FD_ACD5:
    .byte $00,$00,$10,$00,$10,$00,$10
; data region $3FACDC-$3FACE3 (table): bank 1FD: entries 4-7 of the cell-step pairs at $ACD4/$ACD5 (MarkHitOnPlayerSubCell $AC52/$AC61, Y = 2 x ListIndex $058B, ListIndex from 4 when the hit submarine is upright, SubPlaceState 3 at $AC38)
    .byte $00,$00,$10,$00,$10,$00,$10,$00
B1FD_ACE4:
    .addr B1FD_ACEC             ; ACE4
    .addr B1FD_ACFC             ; ACE6
    .addr B1FD_AD0A             ; ACE8
    .addr B1FD_AD18             ; ACEA
B1FD_ACEC:
    .byte $0A,$10,$0A,$14,$0A,$18,$0A,$1C
; data region $3FACF4-$3FACFB (table): bank 1FD: upright segments 4-7 of submarine 0's block list at $ACEC (pointer $ACE4; DrawPlayerSubHitSegment $AC97/$AC9C, Y = 2 x ListIndex 4-7, length 4 + 4 from HitPlayerSub0 $AB69 and $AC43)
    .byte $09,$84,$0A,$04,$0A,$84,$0B,$04
B1FD_ACFC:
    .byte $09,$20,$09,$24,$09,$28
; data region $3FAD02-$3FAD03 (unused): bank 1FD $AD02-$AD03: segment 3 ($00,$00) of submarine 1's block list at $ACFC (pointer $ACE6), read through ($00),Y at $AC97 in DrawPlayerSubHitSegment with Y = 2 x ListIndex; submarine 1 has 3 cells (HitPlayerSub1: LDA #$03 / STA DelayLo at $AB9C), so ListIndex is 0-2 lying across and 4-6 upright (MarkHitOnPlayerSubCell $AC28-$AC80), as for the same gap of submarine 2 at $AD10; no operand or pointer reaches $AD02 (the byte pair $02 $AD at $B515 lies across decoded instructions). The read flag on $AD03 is the wrong-page dummy read of the taken BNE $AE03 at $ADF8
    .byte $00,$00
; data region $3FAD04-$3FAD09 (table): bank 1FD: upright segments 4-6 of submarine 1's block list at $ACFC (pointer $ACE6; DrawPlayerSubHitSegment $AC97, Y = 2 x ListIndex 4-6, length 3 + 4 from HitPlayerSub1 $AB9C)
    .byte $08,$B0,$09,$30,$09,$B0
B1FD_AD0A:
    .byte $09,$20,$09,$24,$09,$28
; data region $3FAD10-$3FAD11 (unused): bank 1FD $AD10-$AD11: segment 3 ($00,$00) of submarine 2's block list at $AD0A; submarine 2 has 3 cells (HitPlayerSub2 $ABCB DelayLo = 3), so ListIndex is 0-2 lying across and 4-6 upright (MarkHitOnPlayerSubCell $AC28-$AC80); no other operand or pointer reaches $AD10
    .byte $00,$00
; data region $3FAD12-$3FAD17 (table): bank 1FD: upright segments 4-6 of submarine 2's block list at $AD0A (pointer $ACE8; DrawPlayerSubHitSegment $AC97, Y = 2 x ListIndex 4-6)
    .byte $08,$B0,$09,$30,$09,$B0
B1FD_AD18:
    .byte $08,$98,$08,$9C
; data region $3FAD1C-$3FAD1F (unused): bank 1FD $AD1C-$AD1F: segments 2-3 ($00 x 4) of submarine 3's block list at $AD18; submarine 3 has 2 cells (HitPlayerSub3 $ABFA DelayLo = 2), so ListIndex is 0-1 lying across and 4-5 upright; no other operand or pointer reaches $AD1C
    .byte $00,$00,$00,$00
; data region $3FAD20-$3FAD23 (table): bank 1FD: upright segments 4-5 of submarine 3's block list at $AD18 (pointer $ACEA; DrawPlayerSubHitSegment $AC97, Y = 2 x ListIndex 4-5)
    .byte $08,$84,$09,$04
SpawnType7AboveCell:
; target Y $0581 = cell Y $05A9 + 8; record Y = $05A9 - $18, X = $05A8 + 8; SpawnType7Object
    LDA CellScreenY             ; AD24
    CLC                         ; AD27
    ADC #$08                    ; AD28
    STA ShotTargetY             ; AD2A
    LDA CellScreenY             ; AD2D
    SEC                         ; AD30
    SBC #$18                    ; AD31
    STA SpawnY                  ; AD33
    LDA #$00                    ; AD36
    STA SpawnYHi                ; AD38
    LDA CellScreenX             ; AD3B
    CLC                         ; AD3E
    ADC #$08                    ; AD3F
    STA SpawnX                  ; AD41
    LDA #$00                    ; AD44
    STA SpawnXHi                ; AD46
    JSR SpawnType7Object        ; AD49
    RTS                         ; AD4C
B1FD_AD4D:
; data region $3FAD4D-$3FAD4E (table): bank 1FD: per-type table of type 8 ($A001 table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B1FD_AD4F             ; AD4D
B1FD_AD4F:
; data region $3FAD4F-$3FAD50 (table): bank 1FD: object state table at $AD4F (reached from type 8): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B1FD_AD51             ; AD4F
B1FD_AD51:
; data region $3FAD51-$3FAD52 (table): bank 1FD: object action table at $AD51 (type 8): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1FD_AD53             ; AD51
B1FD_AD53:
; data region $3FAD53-$3FAD5C (table): bank 1FD: object action record at $AD53 (type 8): run handler word (to $0A20/$0A30), frame delay, frame count 2 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1FD_AD5D             ; AD53
    .byte $C0,$02,$00,$00,$00,$00,$1D,$1D
B1FD_AD5D:
; data region $3FAD5D-$3FAD7D (code): bank 1FD $AD5D-$AD7E: run handler $AD5D of object action record $AD53 (type 8, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    LDA EVTSpeed,X              ; AD5D
    ORA #$80                    ; AD60
    STA EVTSpeed,X              ; AD62
    LDA #$58                    ; AD65
    STA EVTDispY,X              ; AD67
    LDA #$80                    ; AD6A
    STA EVTDispX,X              ; AD6C
    JSR CheckAnimLastTick       ; AD6F
    BNE B1FD_AD7D               ; AD72
    JSR ClearAllObjects         ; AD74
    LDA #$00                    ; AD77
    JSR SetStateMajor           ; AD79
    RTS                         ; AD7C
B1FD_AD7D:
    RTS                         ; AD7D
B1FD_AD7E:
; data region $3FAD7E-$3FAD7F (table): bank 1FD: per-type table of type 9 ($A001 table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B1FD_AD80             ; AD7E
B1FD_AD80:
; data region $3FAD80-$3FAD81 (table): bank 1FD: object state table at $AD80 (reached from type 9): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B1FD_AD82             ; AD80
B1FD_AD82:
; data region $3FAD82-$3FAD87 (table): bank 1FD: object action table at $AD82 (type 9): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1FD_AD88             ; AD82
    .addr B1FD_ADB0             ; AD84
    .addr B1FD_ADDA             ; AD86
B1FD_AD88:
; data region $3FAD88-$3FAD90 (table): bank 1FD: object action record at $AD88 (type 9): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1FD_AD91             ; AD88
    .byte $C0,$01,$00,$00,$00,$00,$1E
B1FD_AD91:
; data region $3FAD91-$3FADAF (code): bank 1FD $AD91-$ADB0: run handler $AD91 of object action record $AD88 (type 9, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    LDA EVTSpeed,X              ; AD91
    ORA #$80                    ; AD94
    STA EVTSpeed,X              ; AD96
    LDA #$6C                    ; AD99
    STA EVTDispY,X              ; AD9B
    LDA #$80                    ; AD9E
    STA EVTDispX,X              ; ADA0
    JSR CheckAnimLastTick       ; ADA3
    BNE B1FD_ADAF               ; ADA6
    JSR ClearAllObjects         ; ADA8
    JSR StartNextLevel          ; ADAB
    RTS                         ; ADAE
B1FD_ADAF:
    RTS                         ; ADAF
B1FD_ADB0:
; data region $3FADB0-$3FADB8 (table): bank 1FD: object action record at $ADB0 (type 9): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1FD_ADB9             ; ADB0
    .byte $C0,$01,$00,$00,$00,$00,$1B
B1FD_ADB9:
; data region $3FADB9-$3FADD9 (code): bank 1FD $ADB9-$ADDA: run handler $ADB9 of object action record $ADB0 (type 9, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    LDA EVTSpeed,X              ; ADB9
    ORA #$80                    ; ADBC
    STA EVTSpeed,X              ; ADBE
    LDA #$58                    ; ADC1
    STA EVTDispY,X              ; ADC3
    LDA #$80                    ; ADC6
    STA EVTDispX,X              ; ADC8
    JSR CheckAnimLastTick       ; ADCB
    BNE B1FD_ADD9               ; ADCE
    JSR ClearAllObjects         ; ADD0
    LDA #$00                    ; ADD3
    JSR SetStateMajor           ; ADD5
    RTS                         ; ADD8
B1FD_ADD9:
    RTS                         ; ADD9
B1FD_ADDA:
; data region $3FADDA-$3FADE2 (table): bank 1FD: object action record at $ADDA (type 9): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1FD_ADE3             ; ADDA
    .byte $C0,$01,$00,$00,$00,$00,$1C
B1FD_ADE3:
; data region $3FADE3-$3FAE03 (code): bank 1FD $ADE3-$AE04: run handler $ADE3 of object action record $ADDA (type 9, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    LDA EVTSpeed,X              ; ADE3
    ORA #$80                    ; ADE6
    STA EVTSpeed,X              ; ADE8
    LDA #$6C                    ; ADEB
    STA EVTDispY,X              ; ADED
    LDA #$80                    ; ADF0
    STA EVTDispX,X              ; ADF2
    JSR CheckAnimLastTick       ; ADF5
    BNE B1FD_AE03               ; ADF8
    JSR ClearAllObjects         ; ADFA
    LDA #$00                    ; ADFD
    JSR SetStateMajor           ; ADFF
    RTS                         ; AE02
B1FD_AE03:
    RTS                         ; AE03
StartNextLevel:
; $05CD += 1, JumpTableA on it: level settings $05CF/$05CE, SetStateMajor $20
    LDA LevelNumber             ; AE04
    CLC                         ; AE07
    ADC #$01                    ; AE08
    STA LevelNumber             ; AE0A
    AND #$07                    ; AE0D
    JSR JumpTableA              ; AE0F
; data region $3FAE12-$3FAE1D (table): jump table of 6 words after JSR JumpTableA at $AE0F (bank 1FD), entries 0,2,3,4,5 not taken in recorded play; their targets $AE1E, $AE2F, $AE3F, $AE4F, $AE5F decoded as code
    .word SkipLevelSettings     ; AE12
    .word SetLevel1Settings     ; AE14
    .word SetLevel2Settings     ; AE16
    .word SetLevel3Settings     ; AE18
    .word SetLevel4Settings     ; AE1A
    .word SetLevel5Settings     ; AE1C
SkipLevelSettings:
; StartNextLevel entry for level 0: RTS only (the level is 1 or more after the increment)
    RTS                         ; AE1E
SetLevel1Settings:
; level 1: $05CF = 4, $05CE = 7, state $20
    LDA #$04                    ; AE1F
    STA LevelMissLimit          ; AE21
    LDA #$07                    ; AE24
    STA LevelBlockedCells       ; AE26
    LDA #$20                    ; AE29
    JSR SetStateMajor           ; AE2B
    RTS                         ; AE2E
SetLevel2Settings:
; level 2: $05CF = 3, $05CE = 5, state $20
    LDA #$03                    ; AE2F
    STA LevelMissLimit          ; AE31
    LDA #$05                    ; AE34
    STA LevelBlockedCells       ; AE36
    LDA #$20                    ; AE39
    JSR SetStateMajor           ; AE3B
    RTS                         ; AE3E
SetLevel3Settings:
; level 3: $05CF = 3, $05CE = 3, state $20
    LDA #$03                    ; AE3F
    STA LevelMissLimit          ; AE41
    LDA #$03                    ; AE44
    STA LevelBlockedCells       ; AE46
    LDA #$20                    ; AE49
    JSR SetStateMajor           ; AE4B
    RTS                         ; AE4E
SetLevel4Settings:
; level 4: $05CF = 3, $05CE = 0, state $20
    LDA #$03                    ; AE4F
    STA LevelMissLimit          ; AE51
    LDA #$00                    ; AE54
    STA LevelBlockedCells       ; AE56
    LDA #$20                    ; AE59
    JSR SetStateMajor           ; AE5B
    RTS                         ; AE5E
SetLevel5Settings:
; level 5: $05CF = 3, $05CE = 0, state $20
    LDA #$03                    ; AE5F
    STA LevelMissLimit          ; AE61
    LDA #$00                    ; AE64
    STA LevelBlockedCells       ; AE66
    LDA #$20                    ; AE69
    JSR SetStateMajor           ; AE6B
    RTS                         ; AE6E
DrawLevelNumber:
; one tile for level $05CD from a table, QueueScreenBlockX2 at $016C
    LDA LevelNumber             ; AE6F
    ASL A                       ; AE72
    TAY                         ; AE73
    LDA B1FD_AE93,Y             ; AE74
    STA $05                     ; AE77
    LDA B1FD_AE92,Y             ; AE79
    STA $04                     ; AE7C
    LDA #$01                    ; AE7E
    STA $06                     ; AE80
    LDA #$01                    ; AE82
    STA $07                     ; AE84
    LDA #$01                    ; AE86
    STA $03                     ; AE88
    LDA #$6C                    ; AE8A
    STA $02                     ; AE8C
    JSR QueueScreenBlockX2      ; AE8E
    RTS                         ; AE91
B1FD_AE92:
; data region $3FAE92-$3FAE92 (unused): bank 1FD $AE92: the low byte of entry 0 ($0000) of the level digit table $AE92, read by LDA $AE92,Y at $AE79 in DrawLevelNumber with Y = 2 x LevelNumber $05CD; the next line identifies the high byte as never read, for the same reason: LevelNumber is set to 0 only at $AF1C and StartNextLevel ($AF1F, +1 at $AE04) raises it before the one call of DrawLevelNumber at $AF5D, so Y is never 0. Its only read flag is the dummy read after the RTS at $AE91
    .byte $00
B1FD_AE93:
; data region $3FAE93-$3FAE93 (unused): bank 1FD $AE93: high byte of entry 0 ($0000) of the level digit table $AE92 (DrawLevelNumber $AE74/$AE79, Y = 2 x LevelNumber $05CD); LevelNumber is 1-5: set to 0 only at $AF1C and then raised by StartNextLevel $AF1F before DrawLevelNumber ($AF5D) runs; the low byte $AE92 is only the discarded read after the RTS at $AE91
    .byte $00,$08,$08,$0A,$08,$0C,$08,$0E,$08,$10,$08
; data region $3FAE9E-$3FAE9F (unused): bank 1FD $AE9E-$AE9F: entry 6 ($0812, the next tile after level 5's $0810) of the level digit table $AE92; LevelNumber stops at 5: StartNextLevel is called at $AF1F (after LevelNumber = 0) and by the type 9 action 0 handler $ADAB, and $B05D spawns type 9 action 0 only while LevelNumber != 5 (level 5 spawns actions 1 and 2, $B072)
    .byte $12,$08
CountDownDelay:
; 16-bit counter $057A/$057D -= 1; $057E = 0 once it reaches zero, else 1
    LDA DelayLo                 ; AEA0
    BNE B1FD_AEB0               ; AEA3
    CMP DelayHi                 ; AEA5
    BNE B1FD_AEB0               ; AEA8
    LDA #$00                    ; AEAA
    STA DelayRunning            ; AEAC
    RTS                         ; AEAF
B1FD_AEB0:
    LDA DelayLo                 ; AEB0
    SEC                         ; AEB3
    SBC #$01                    ; AEB4
    STA DelayLo                 ; AEB6
    LDA DelayHi                 ; AEB9
    SBC #$00                    ; AEBC
    STA DelayHi                 ; AEBE
    LDA #$01                    ; AEC1
    STA DelayRunning            ; AEC3
    RTS                         ; AEC6
RunStateMachine:
; stir RandomNext while Left/Right held, then JumpTableA on StateMajor >> 4 (six major states)
    LDA PadHeld                 ; AEC7
    AND #$03                    ; AEC9
    BEQ B1FD_AED0               ; AECB
    JSR RandomNext              ; AECD
B1FD_AED0:
    LDA StateMajor              ; AED0
    LSR A                       ; AED2
    LSR A                       ; AED3
    LSR A                       ; AED4
    LSR A                       ; AED5
    JSR JumpTableA              ; AED6
    .word StateMajor0           ; AED9
    .word StateMajor1           ; AEDB
    .word StateMajor2           ; AEDD
    .word StateMajor3           ; AEDF
; data region $3FAEE1-$3FAEE4 (table): jump table of 6 words after JSR JumpTableA at $AED6 (bank 1FD), entries 4,5 not taken in recorded play; their targets $B04A, $B083 decoded as code
    .word StateMajor4           ; AEE1
    .word StateMajor5           ; AEE3
StateMajor0:
    LDA #$88                    ; AEE5
    STA PPUCTRL_Shadow          ; AEE7
    LDA PPUMASK_Shadow          ; AEE9
    ORA #$1E                    ; AEEB
    STA PPUMASK_Shadow          ; AEED
    LDA #$48                    ; AEEF
    STA Reg2010_Shadow          ; AEF1
    LDA #$01                    ; AEF3
    STA Reg4106_Shadow          ; AEF5
    JSR ClearAllObjects         ; AEF7
    LDA #$10                    ; AEFA
    JSR SetStateMajor           ; AEFC
    RTS                         ; AEFF
StateMajor1:
    LDA #$00                    ; AF00
    STA StageStartNametable     ; AF02
    LDA #$00                    ; AF04
    STA StageStartScrollY       ; AF06
    STA StageStartScrollX       ; AF08
    LDA #$00                    ; AF0A
    STA StageNumber             ; AF0C
    JSR LoadStage               ; AF0E
B1FD_AF11:
    JSR BiosKeyFun              ; AF11
    LDA PadHeld                 ; AF14
    AND #$80                    ; AF16
    BEQ B1FD_AF11               ; AF18
    LDA #$00                    ; AF1A
    STA LevelNumber             ; AF1C
    JSR StartNextLevel          ; AF1F
    LDA #$20                    ; AF22
    JSR SetStateMajor           ; AF24
    RTS                         ; AF27
StateMajor2:
    LDA #$68                    ; AF28
    STA SpawnY                  ; AF2A
    LDA #$00                    ; AF2D
    STA SpawnYHi                ; AF2F
    LDA #$D0                    ; AF32
    STA SpawnX                  ; AF34
    LDA #$00                    ; AF37
    STA SpawnXHi                ; AF39
    LDA #$00                    ; AF3C
    STA SpawnFlags              ; AF3E
    JSR SpawnCursor             ; AF41
    JSR SpawnType6Object        ; AF44
    LDA #$00                    ; AF47
    STA StageStartNametable     ; AF49
    LDA #$00                    ; AF4B
    STA StageStartScrollY       ; AF4D
    STA StageStartScrollX       ; AF4F
    LDA #$01                    ; AF51
    STA StageNumber             ; AF53
    JSR LoadStage               ; AF55
    LDA #$02                    ; AF58
    STA SndRequest              ; AF5A
    JSR DrawLevelNumber         ; AF5D
    LDA #$00                    ; AF60
    STA SubRow                  ; AF62
    STA SubRow+1                ; AF65
    STA SubRow+2                ; AF68
    STA SubRow+3                ; AF6B
    STA SubRow+4                ; AF6E
    STA SubColumn               ; AF71
    STA SubColumn+1             ; AF74
    STA SubColumn+2             ; AF77
    STA SubColumn+3             ; AF7A
    STA SubColumn+4             ; AF7D
    STA ComSubOrientation       ; AF80
    STA ComSubOrientation+1     ; AF83
    STA ComSubOrientation+2     ; AF86
    STA ComSubOrientation+3     ; AF89
    STA ComSubY                 ; AF8C
    STA ComSubY+1               ; AF8F
    STA ComSubY+2               ; AF92
    STA ComSubY+3               ; AF95
    STA ComSubX                 ; AF98
    STA ComSubX+1               ; AF9B
    STA ComSubX+2               ; AF9E
    STA ComSubX+3               ; AFA1
    STA Unused05D2              ; AFA4
    LDA #$00                    ; AFA7
    STA Unused058A              ; AFA9
    STA ListIndex               ; AFAC
    STA PlaceCheck              ; AFAF
    STA SubPlaceState           ; AFB2
    STA SubPlaceState+1         ; AFB5
    STA SubPlaceState+2         ; AFB8
    STA SubPlaceState+3         ; AFBB
    STA SunkSubNumber           ; AFBE
    STA SubColumn               ; AFC1
    STA SubColumn+1             ; AFC4
    STA SubColumn+2             ; AFC7
    STA SubColumn+3             ; AFCA
    STA Unused057B              ; AFCD
    STA Unused057B+1            ; AFD0
    STA FreeCellCount           ; AFD3
    STA SubIndex                ; AFD6
    STA SubInBoard              ; AFD9
    STA SubInBoard+1            ; AFDC
    STA SubInBoard+2            ; AFDF
    STA SubInBoard+3            ; AFE2
    STA BattlePhase             ; AFE5
    STA ComSubHits              ; AFE8
    STA ComSubHits+1            ; AFEB
    STA ComSubHits+2            ; AFEE
    STA ComSubHits+3            ; AFF1
    STA ComBoard                ; AFF4
    STA ComMissOnes             ; AFF7
    STA ComMissTens             ; AFFA
    STA ComMissStreak           ; AFFD
    STA ComHitTotal             ; B000
    STA PlayerSubHits           ; B003
    STA PlayerSubHits+1         ; B006
    STA PlayerSubHits+2         ; B009
    STA PlayerSubHits+3         ; B00C
B1FD_B00F:
    LDY ComBoard                ; B00F
    LDA #$00                    ; B012
    STA ComBoard,Y              ; B014
    STA PlayerBoard,Y           ; B017
    LDA ComBoard                ; B01A
    CLC                         ; B01D
    ADC #$01                    ; B01E
    STA ComBoard                ; B020
    LDA ComBoard                ; B023
    CMP #$32                    ; B026
    BCC B1FD_B00F               ; B028
    LDA #$00                    ; B02A
    STA ComBoard                ; B02C
B1FD_B02F:
    JSR DrawSubListEntry        ; B02F
    LDA ListIndex               ; B032
    CLC                         ; B035
    ADC #$01                    ; B036
    STA ListIndex               ; B038
    LDA ListIndex               ; B03B
    CMP #$04                    ; B03E
    BNE B1FD_B02F               ; B040
    LDA #$30                    ; B042
    JSR SetStateMajor           ; B044
    RTS                         ; B047
; data region $3FB048-$3FB048 (unused): bank 1FD $B048: a second RTS right after the RTS at $B047, before the executed RTS at $B049; no operand or pointer in banks 1F8-1FF gives $B048 (the byte pair $48 $B0 at $B8EA is two halves of (y, x) pairs of the cell grid $B88F) and no branch in bank 1FD targets it. Its only read flag is the dummy read after the RTS at $B047
    .byte $60
StateMajor3:
    RTS                         ; B049
StateMajor4:
    JSR CountDownDelay          ; B04A
    LDA DelayRunning            ; B04D
    CMP #$00                    ; B050
    BEQ B1FD_B055               ; B052
    RTS                         ; B054
B1FD_B055:
    LDA #$18                    ; B055
    STA SndRequest              ; B057
    LDA LevelNumber             ; B05A
    CMP #$05                    ; B05D
    BEQ B1FD_B072               ; B05F
    LDA #$00                    ; B061
    STA SpawnAction             ; B063
    JSR SpawnType9Object        ; B066
    LDA #$01                    ; B069
    STA SpawnAction             ; B06B
    JSR SpawnType9Object        ; B06E
    RTS                         ; B071
B1FD_B072:
    LDA #$01                    ; B072
    STA SpawnAction             ; B074
    JSR SpawnType9Object        ; B077
    LDA #$02                    ; B07A
    STA SpawnAction             ; B07C
    JSR SpawnType9Object        ; B07F
    RTS                         ; B082
StateMajor5:
    RTS                         ; B083
SpawnCursor:
; object record at $0C02: type 0, position $0C06/$0C08 as set by the caller, SpawnObjectSlots0to1
    LDA #$00                    ; B084
    STA SpawnType               ; B086
    LDA #$00                    ; B089
    STA SpawnAction             ; B08B
    LDA #$00                    ; B08E
    STA SpawnAnimSet            ; B090
    LDA #$00                    ; B093
    STA SpawnAngle              ; B095
    LDA #$01                    ; B098
    STA SpawnHitClass           ; B09A
    LDA #$FF                    ; B09D
    STA SpawnHealth             ; B09F
    LDA #$00                    ; B0A2
    STA SpawnDamage             ; B0A4
    LDA #$0A                    ; B0A7
    STA SpawnProBank            ; B0A9
    LDA #$08                    ; B0AC
    STA SpawnFrameBank          ; B0AE
    LDA #$08                    ; B0B1
    STA SpawnSpriteAttr         ; B0B3
    LDA #$00                    ; B0B6
    STA SpawnByte15             ; B0B8
    LDA #$02                    ; B0BB
    STA $04                     ; B0BD
    LDA #$0C                    ; B0BF
    STA $05                     ; B0C1
    JSR EmptyRoutine            ; B0C3
    JSR SpawnObjectSlots0to1    ; B0C6
    RTS                         ; B0C9
SpawnSubType1:
; record type 1, then SpawnRecordSlots2to8
    LDA #$01                    ; B0CA
    STA SpawnType               ; B0CC
    LDA #$00                    ; B0CF
    STA SpawnAction             ; B0D1
    LDA #$00                    ; B0D4
    STA SpawnAnimSet            ; B0D6
    LDA #$00                    ; B0D9
    STA SpawnAngle              ; B0DB
    LDA #$03                    ; B0DE
    STA SpawnHitClass           ; B0E0
    JSR SpawnRecordSlots2to8    ; B0E3
    RTS                         ; B0E6
SpawnSubType2:
; record type 2, then SpawnRecordSlots2to8
    LDA #$02                    ; B0E7
    STA SpawnType               ; B0E9
    LDA #$00                    ; B0EC
    STA SpawnAction             ; B0EE
    LDA #$00                    ; B0F1
    STA SpawnAnimSet            ; B0F3
    LDA #$00                    ; B0F6
    STA SpawnAngle              ; B0F8
    LDA #$03                    ; B0FB
    STA SpawnHitClass           ; B0FD
    JSR SpawnRecordSlots2to8    ; B100
    RTS                         ; B103
SpawnSubType3:
; record type 3, then SpawnRecordSlots2to8
    LDA #$03                    ; B104
    STA SpawnType               ; B106
    LDA #$00                    ; B109
    STA SpawnAction             ; B10B
    LDA #$00                    ; B10E
    STA SpawnAnimSet            ; B110
    LDA #$00                    ; B113
    STA SpawnAngle              ; B115
    LDA #$03                    ; B118
    STA SpawnHitClass           ; B11A
    JSR SpawnRecordSlots2to8    ; B11D
    RTS                         ; B120
SpawnSubType4:
; record type 4, then SpawnRecordSlots2to8
    LDA #$04                    ; B121
    STA SpawnType               ; B123
    LDA #$00                    ; B126
    STA SpawnAction             ; B128
    LDA #$00                    ; B12B
    STA SpawnAnimSet            ; B12D
    LDA #$00                    ; B130
    STA SpawnAngle              ; B132
    LDA #$03                    ; B135
    STA SpawnHitClass           ; B137
    JSR SpawnRecordSlots2to8    ; B13A
    RTS                         ; B13D
SpawnRecordSlots2to8:
; fill the rest of the record at $0C02 and SpawnObjectSlots2to8
    LDA #$00                    ; B13E
    STA SpawnFlags              ; B140
    LDA #$FF                    ; B143
    STA SpawnHealth             ; B145
    LDA #$00                    ; B148
    STA SpawnDamage             ; B14A
    LDA #$0A                    ; B14D
    STA SpawnProBank            ; B14F
    LDA #$08                    ; B152
    STA SpawnFrameBank          ; B154
    LDA #$08                    ; B157
    STA SpawnSpriteAttr         ; B159
    LDA #$00                    ; B15C
    STA SpawnByte15             ; B15E
    LDA #$02                    ; B161
    STA $04                     ; B163
    LDA #$0C                    ; B165
    STA $05                     ; B167
    JSR EmptyRoutine            ; B169
    JSR SpawnObjectSlots2to8    ; B16C
    RTS                         ; B16F
FindSubUnderCursor:
; $0585 = 0-3: cursor $0583/$0584 inside list box n (tables $B1B2-$B1BB)? -> PickSubFromList; none -> FindPlacedSubUnderCursor
    LDA SelectedSub             ; B170
    ASL A                       ; B173
    TAY                         ; B174
    LDA B1FD_B1B2,Y             ; B175
    CMP CursorPickX             ; B178
    BCS B1FD_B19E               ; B17B
    LDA B1FD_B1B3,Y             ; B17D
    CMP CursorPickY             ; B180
    BCS B1FD_B19E               ; B183
    LDA SelectedSub             ; B185
    ASL A                       ; B188
    TAY                         ; B189
    LDA B1FD_B1BA,Y             ; B18A
    CMP CursorPickX             ; B18D
    BCC B1FD_B19E               ; B190
    LDA B1FD_B1BB,Y             ; B192
    CMP CursorPickY             ; B195
    BCC B1FD_B19E               ; B198
    JSR PickSubFromList         ; B19A
    RTS                         ; B19D
B1FD_B19E:
    LDA SelectedSub             ; B19E
    CLC                         ; B1A1
    ADC #$01                    ; B1A2
    STA SelectedSub             ; B1A4
    LDA SelectedSub             ; B1A7
    CMP #$04                    ; B1AA
    BCC FindSubUnderCursor      ; B1AC
    JSR FindPlacedSubUnderCursor; B1AE
    RTS                         ; B1B1
B1FD_B1B2:
; data region $3FB1B2-$3FB1B2 (table): bank 1FD $B1B2: the first byte ($98) of entry 0 of the list box table read by LDA $B1B2,Y at $B175 in FindSubUnderCursor with Y = 2 x SelectedSub $0585. Recordings read the next byte $B1B3, which only LDA $B1B3,Y at $B17D with Y = 0 reaches (Y is even), and the load at $B175 comes before it with the same Y, so it read $B1B2. Its own read flag is also the dummy read after the RTS at $B1B1
    .byte $98
B1FD_B1B3:
    .byte $48,$A8,$58,$A8,$68,$B8,$78
B1FD_B1BA:
    .byte $D8
B1FD_B1BB:
    .byte $58,$D8,$68,$D8,$78,$D8,$88
PickSubFromList:
; sound $11; if submarine $0585 is not placed yet: ClearObject, position ($A8,$50), SpawnSubType1-4
    LDA #$11                    ; B1C2
    STA SndRequest              ; B1C4
    LDA SelectedSub             ; B1C7
    AND #$03                    ; B1CA
    JSR JumpTableA              ; B1CC
    .word PickListSub0          ; B1CF
    .word PickListSub1          ; B1D1
    .word PickListSub2          ; B1D3
; data region $3FB1D5-$3FB1D6 (table): jump table of 4 words after JSR JumpTableA at $B1CC (bank 1FD), entries 3 not taken in recorded play; their targets $B23E decoded as code
    .word PickListSub3          ; B1D5
PickListSub0:
; PickSubFromList for submarine 0: unless placed ($05AB = 1), ClearObject and SpawnSubType1 at X $A8, Y $50
    LDA SubInBoard              ; B1D7
    CMP #$01                    ; B1DA
    BEQ B1FD_B1F9               ; B1DC
    JSR ClearObject             ; B1DE
    LDA #$A8                    ; B1E1
    STA SpawnY                  ; B1E3
    LDA #$00                    ; B1E6
    STA SpawnYHi                ; B1E8
    LDA #$50                    ; B1EB
    STA SpawnX                  ; B1ED
    LDA #$00                    ; B1F0
    STA SpawnXHi                ; B1F2
    JSR SpawnSubType1           ; B1F5
    RTS                         ; B1F8
B1FD_B1F9:
    RTS                         ; B1F9
PickListSub1:
; submarine 1 ($05AC): SpawnSubType2
    LDA SubInBoard+1            ; B1FA
    CMP #$01                    ; B1FD
    BEQ B1FD_B1F9               ; B1FF
    JSR ClearObject             ; B201
    LDA #$A8                    ; B204
    STA SpawnY                  ; B206
    LDA #$00                    ; B209
    STA SpawnYHi                ; B20B
    LDA #$50                    ; B20E
    STA SpawnX                  ; B210
    LDA #$00                    ; B213
    STA SpawnXHi                ; B215
    JSR SpawnSubType2           ; B218
    RTS                         ; B21B
PickListSub2:
; submarine 2 ($05AD): SpawnSubType3
    LDA SubInBoard+2            ; B21C
    CMP #$01                    ; B21F
    BEQ B1FD_B1F9               ; B221
    JSR ClearObject             ; B223
    LDA #$A8                    ; B226
    STA SpawnY                  ; B228
    LDA #$00                    ; B22B
    STA SpawnYHi                ; B22D
    LDA #$50                    ; B230
    STA SpawnX                  ; B232
    LDA #$00                    ; B235
    STA SpawnXHi                ; B237
    JSR SpawnSubType3           ; B23A
    RTS                         ; B23D
PickListSub3:
; submarine 3 ($05AE): SpawnSubType4
    LDA SubInBoard+3            ; B23E
    CMP #$01                    ; B241
    BEQ B1FD_B1F9               ; B243
    JSR ClearObject             ; B245
    LDA #$A8                    ; B248
    STA SpawnY                  ; B24A
    LDA #$00                    ; B24D
    STA SpawnYHi                ; B24F
    LDA #$50                    ; B252
    STA SpawnX                  ; B254
    LDA #$00                    ; B257
    STA SpawnXHi                ; B259
    JSR SpawnSubType4           ; B25C
    RTS                         ; B25F
DrawSubListEntry:
; 5x5 tiles for list entry $058B by QueueScreenBlockX2, then end the frame and WaitNMI
    LDA ListIndex               ; B260
    ASL A                       ; B263
    TAY                         ; B264
    LDA B1FD_B294,Y             ; B265
    STA $05                     ; B268
    LDA B1FD_B293,Y             ; B26A
    STA $04                     ; B26D
    LDA #$05                    ; B26F
    STA $06                     ; B271
    LDA #$05                    ; B273
    STA $07                     ; B275
    LDA ListIndex               ; B277
    ASL A                       ; B27A
    TAY                         ; B27B
    LDA B1FD_B29B,Y             ; B27C
    STA $02                     ; B27F
    LDA B1FD_B29C,Y             ; B281
    STA $03                     ; B284
    JSR QueueScreenBlockX2      ; B286
    LDA NMIFlag                 ; B289
    AND #$7F                    ; B28B
    STA NMIFlag                 ; B28D
    JSR WaitNMI                 ; B28F
    RTS                         ; B292
B1FD_B293:
; data region $3FB293-$3FB293 (table): bank 1FD $B293: the low byte of entry 0 of the list entry source table (words), read by LDA $B293,Y at $B26A in DrawSubListEntry with Y = 2 x ListIndex $058B, right after LDA $B294,Y at $B265. Recordings read $B294, which only that load with Y = 0 reaches (Y is even), so the load after it read $B293. Its own read flag is also the dummy read after the RTS at $B292
    .byte $40
B1FD_B294:
    .byte $0C,$4A,$0C,$80,$0D,$8A,$0D
B1FD_B29B:
    .byte $64
B1FD_B29C:
    .byte $02,$6E,$02,$A4,$03,$AE,$03
; data region $3FB2A3-$3FB2CC (unused): bank 1FD $B2A3-$B2CC: start of a routine that nothing calls, a twin of DrawSubListEntry ($B260): block from the tables at $B2DD (source), $B2E5 (size) and $B2F1 (PPU address) by $0585, QueueScreenBlockX2, end of frame, WaitNMI, RTS at $B2DC (its tail $B2CD-$B2DC is counted as a copy of $B286-$B292)
    .byte $AD,$85,$05,$0A,$A8,$B9,$DE,$B2,$85,$05,$B9,$DD,$B2,$85,$04,$AD
    .byte $85,$05,$0A,$A8,$B9,$E6,$B2,$85,$06,$B9,$E5,$B2,$85,$07,$AD,$85
    .byte $05,$0A,$A8,$B9,$F1,$B2,$85,$02,$B9,$F2,$B2,$85,$03,$20,$20,$C4
    .byte $A5,$3E,$29,$7F,$85,$3E,$20,$94,$E0,$60,$40,$0C,$4A,$0C,$80,$0D
    .byte $8A,$0D
; data region $3FB2E5-$3FB2F8 (unused): bank 1FD $B2E5-$B2F8: tables of the unused routine at $B2A3 (LDA $B2E6,Y/$B2E5,Y and $B2F1,Y/$B2F2,Y): block sizes 4x2, 2x4, 6x2, 2x6, 8x2, 2x8 and PPU addresses $0880-$0990
    .byte $04,$02,$02,$04,$06,$02,$02,$06,$08,$02,$02,$08,$80,$08,$90,$08
    .byte $AC,$08,$A0,$08
; data region $3FB2F9-$3FB2F9 (unused): bank 1FD $B2F9: the first byte ($80) of entry 4 ($80 $09) of the six 2-byte PPU addresses at $B2F1 that the lines before and after identify as read only by the unused routine at $B2A3 (LDA $B2F1,Y / $B2F2,Y). Its only read flag is the wrong-page dummy read of the taken BEQ $B1F9 at $B243
    .byte $80
; data region $3FB2FA-$3FB2FC (unused): bank 1FD $B2FA-$B2FC: end of the PPU address table at $B2F1 of the unused routine at $B2A3
    .byte $09,$90,$09
B1FD_B2FD:
    RTS                         ; B2FD
DrawSelectedListEntry:
; unless $05B0 = 1: tiles for entry $0585 by QueueScreenBlockX2 (size and source from tables)
    LDA BattlePhase             ; B2FE
    CMP #$01                    ; B301
    BEQ B1FD_B2FD               ; B303
    LDA SelectedSub             ; B305
    ASL A                       ; B308
    TAY                         ; B309
    LDA B1FD_B32D,Y             ; B30A
    STA $05                     ; B30D
    LDA B1FD_B32C,Y             ; B30F
    STA $04                     ; B312
    LDA B1FD_B33D,Y             ; B314
    STA $07                     ; B317
    LDA B1FD_B33C,Y             ; B319
    STA $06                     ; B31C
    LDA B1FD_B335,Y             ; B31E
    STA $03                     ; B321
    LDA B1FD_B334,Y             ; B323
    STA $02                     ; B326
    JSR QueueScreenBlockX2      ; B328
    RTS                         ; B32B
B1FD_B32C:
; data region $3FB32C-$3FB32C (table): bank 1FD $B32C: the low byte of entry 0 of the selected entry source table (words), read by LDA $B32C,Y at $B30F in DrawSelectedListEntry with Y = 2 x SelectedSub $0585, right after LDA $B32D,Y at $B30A. Recordings read $B32D, which only that load with Y = 0 reaches (Y is even), so the load after it read $B32C. Its own read flag is also the dummy read after the RTS at $B32B
    .byte $94
B1FD_B32D:
    .byte $0C,$18,$0D,$98,$0D,$1C,$0E
B1FD_B334:
    .byte $A6
B1FD_B335:
    .byte $02,$2A,$03,$AA,$03,$2E,$04
B1FD_B33C:
    .byte $08
B1FD_B33D:
    .byte $02,$06,$02,$06,$02,$04,$02
FindPlacedSubUnderCursor:
; for each placed submarine ($05A2+n = 2 or 3) test the cursor against its cells (CheckCursorOnSub)
    LDA #$00                    ; B344
    STA SubIndex                ; B346
B1FD_B349:
    LDA SubIndex                ; B349
    ASL A                       ; B34C
    TAY                         ; B34D
    LDA B1FD_B4A5,Y             ; B34E
    TAY                         ; B351
    LDA SubPlaceState,Y         ; B352
    CMP #$02                    ; B355
    BEQ B1FD_B37F               ; B357
    LDA SubIndex                ; B359
    ASL A                       ; B35C
    TAY                         ; B35D
    LDA B1FD_B4A5,Y             ; B35E
    TAY                         ; B361
    LDA SubPlaceState,Y         ; B362
    CMP #$03                    ; B365
    BEQ B1FD_B38E               ; B367
    LDA SubIndex                ; B369
    CLC                         ; B36C
    ADC #$01                    ; B36D
    STA SubIndex                ; B36F
    LDA SubIndex                ; B372
    CMP #$04                    ; B375
    BCC B1FD_B349               ; B377
    LDA #$00                    ; B379
    STA SubIndex                ; B37B
    RTS                         ; B37E
B1FD_B37F:
    LDA SubIndex                ; B37F
    ASL A                       ; B382
    TAY                         ; B383
    LDA B1FD_B4B5,Y             ; B384
    STA SubLoop                 ; B387
    JSR CheckCursorOnSub        ; B38A
    RTS                         ; B38D
B1FD_B38E:
    LDA SubIndex                ; B38E
    CLC                         ; B391
    ADC #$04                    ; B392
    STA SubLoop                 ; B394
    LDA SubLoop                 ; B397
    ASL A                       ; B39A
    TAY                         ; B39B
    LDA B1FD_B4B5,Y             ; B39C
    STA SubLoop                 ; B39F
    JSR CheckCursorOnSub        ; B3A2
    RTS                         ; B3A5
CheckCursorOnSub:
; cell offsets from tables by $058D plus the submarine's row/column, compared with the cursor $0583/$0584
    LDA SubLoop                 ; B3A6
    ASL A                       ; B3A9
    TAY                         ; B3AA
    LDA B1FD_B485,Y             ; B3AB
    STA WorkX                   ; B3AE
    LDA SubLoop                 ; B3B1
    ASL A                       ; B3B4
    TAY                         ; B3B5
    LDA B1FD_B484,Y             ; B3B6
    STA WorkY                   ; B3B9
    LDA SubLoop                 ; B3BC
    ASL A                       ; B3BF
    TAY                         ; B3C0
    LDA B1FD_B494,Y             ; B3C1
    TAY                         ; B3C4
    LDA SubColumn,Y             ; B3C5
    CLC                         ; B3C8
    ADC WorkX                   ; B3C9
    STA WorkX                   ; B3CC
    LDA SubLoop                 ; B3CF
    ASL A                       ; B3D2
    TAY                         ; B3D3
    LDA B1FD_B495,Y             ; B3D4
    TAY                         ; B3D7
    LDA SubRow,Y                ; B3D8
    CLC                         ; B3DB
    ADC WorkY                   ; B3DC
    STA WorkY                   ; B3DF
    LDA CursorPickX             ; B3E2
    CMP WorkX                   ; B3E5
    BCS B1FD_B3F6               ; B3E8
    LDA CursorPickY             ; B3EA
    CMP WorkY                   ; B3ED
    BCS B1FD_B3F6               ; B3F0
    JSR PickUpPlacedSub         ; B3F2
    RTS                         ; B3F5
B1FD_B3F6:
    LDA SubIndex                ; B3F6
    CLC                         ; B3F9
    ADC #$01                    ; B3FA
    STA SubIndex                ; B3FC
    LDA SubIndex                ; B3FF
    CMP #$04                    ; B402
    BCC B1FD_B40F               ; B404
    LDA #$00                    ; B406
    STA SubIndex                ; B408
    STA SubLoop                 ; B40B
    RTS                         ; B40E
B1FD_B40F:
    JMP B1FD_B349               ; B40F
; data region $3FB412-$3FB412 (unused): bank 1FD $B412: RTS after JMP $B349 at $B40F; no branch or jump reaches it
    .byte $60
PickUpPlacedSub:
; cursor on placed submarine $058D: EraseSubFromBoard, its row/column, placed flag and orientation code cleared, $0585 = it, PickSubFromList
; data region $3FB413-$3FB483 (code): bank 1FD $B413-$B484: reached from the not-taken side of BCS $B3E8
    LDA SubLoop                 ; B413
    ASL A                       ; B416
    TAY                         ; B417
    LDA B1FD_B495,Y             ; B418
    TAY                         ; B41B
    LDA SubColumn,Y             ; B41C
    CMP CursorPickX             ; B41F
    BCS B1FD_B3F6               ; B422
    LDA SubLoop                 ; B424
    ASL A                       ; B427
    TAY                         ; B428
    LDA B1FD_B495,Y             ; B429
    TAY                         ; B42C
    LDA SubRow,Y                ; B42D
    CMP CursorPickY             ; B430
    BCS B1FD_B3F6               ; B433
    JSR EraseSubFromBoard       ; B435
    LDA SubLoop                 ; B438
    ASL A                       ; B43B
    TAY                         ; B43C
    LDA B1FD_B4A4,Y             ; B43D
    TAY                         ; B440
    LDA #$00                    ; B441
    STA SubColumn,Y             ; B443
    LDA SubLoop                 ; B446
    ASL A                       ; B449
    TAY                         ; B44A
    LDA B1FD_B4A4,Y             ; B44B
    TAY                         ; B44E
    LDA #$00                    ; B44F
    STA SubRow,Y                ; B451
    LDA SubLoop                 ; B454
    ASL A                       ; B457
    TAY                         ; B458
    LDA B1FD_B4A5,Y             ; B459
    TAY                         ; B45C
    LDA #$00                    ; B45D
    STA SubInBoard,Y            ; B45F
    LDA SubLoop                 ; B462
    ASL A                       ; B465
    TAY                         ; B466
    LDA B1FD_B4A5,Y             ; B467
    STA SelectedSub             ; B46A
    LDA SubLoop                 ; B46D
    ASL A                       ; B470
    TAY                         ; B471
    LDA B1FD_B4A5,Y             ; B472
    TAY                         ; B475
    LDA #$00                    ; B476
    STA SubPlaceState,Y         ; B478
    LDA #$00                    ; B47B
    STA SubIndex                ; B47D
    JSR PickSubFromList         ; B480
    RTS                         ; B483
B1FD_B484:
; data region $3FB484-$3FB484 (table): first byte of a data block right after an RTS: the base of the table that the instruction at file $3FB3B6 reads; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .byte $10
B1FD_B485:
    .byte $40,$10,$30,$10,$30,$10,$20,$40,$10,$30,$10,$30,$10
; data region $3FB492-$3FB493 (table): bank 1FD: entry 7 of the cell-offset pairs at $B484/$B485 (read at $B3AB/$B3B6 with Y = 2 x $0587, submarine 0-3 + 4 by orientation, 8 entries)
    .byte $20,$10
B1FD_B494:
    .byte $01
B1FD_B495:
    .byte $01,$02,$02,$03,$03,$04,$04,$01,$01,$02,$02,$03,$03
; data region $3FB4A2-$3FB4A3 (table): bank 1FD: entry 7 of the cell-offset pairs at $B494/$B495 (read at $B3C1/$B3D4/$B418 with Y = 2 x $0587, 8 entries)
    .byte $04,$04
B1FD_B4A4:
; data region $3FB4A4-$3FB4A4 (table): bank 1FD: entry 0 (row slot 1) of the pairs at $B4A4/$B4A5 (PickUpPlacedSub $B43D/$B44B, Y = 2 x SubLoop $058D = 0, submarine 0 lying across picked up from the board)
    .byte $01
B1FD_B4A5:
    .byte $00,$02,$01,$03,$02,$04,$03
; data region $3FB4AC-$3FB4B3 (table): bank 1FD: entries 4-7 of the pairs at $B4A4/$B4A5 (PickUpPlacedSub $B43D-$B472, Y = 2 x SubLoop 4-7 from $B4B5 for an upright placed submarine, FindPlacedSubUnderCursor $B38E)
    .byte $01,$00,$02,$01,$03,$02,$04,$03
; data region $3FB4B4-$3FB4B4 (unused): bank 1FD $B4B4: byte $00 after the 8 pairs $B4A4-$B4B3; the readers ($B34E/$B35E/$B43D/$B44B/$B459/$B467/$B472) use base $B4A4/$B4A5 with Y = 2 x (0-7) <= 14, so the last byte read is $B4B3; no other operand or pointer reaches $B4B4
    .byte $00
B1FD_B4B5:
    .byte $00,$00,$01,$00,$02,$00,$03,$00,$04,$00,$05,$00,$06
; data region $3FB4C2-$3FB4C2 (unused): bank 1FD $B4C2: high byte $00 of the word list $B4B5 ($0000-$0007); only the low bytes are read ($B384/$B39C, Y = 2 x SubIndex or 2 x (SubIndex + 4)); the other high bytes are the table gaps
    .byte $00
; data region $3FB4C3-$3FB4C3 (table): bank 1FD: entry 7 (value 7) of the word list $B4B5 (FindPlacedSubUnderCursor $B39C, Y = 2 x (SubIndex 3 + 4), submarine 3 placed upright)
    .byte $07
EraseSubFromBoard:
; $05AF = the submarine's slot from $058D (orientation group of 4), then EraseSubTiles
; data region $3FB4C4-$3FB535 (code): bank 1FD $B4C4-$B536: reached from the not-taken side of BCS $B3E8
    LDA SubLoop                 ; B4C4
    CMP #$04                    ; B4C7
    BCC B1FD_B4D8               ; B4C9
    LDA SubLoop                 ; B4CB
    SEC                         ; B4CE
    SBC #$03                    ; B4CF
    STA SubIndex                ; B4D1
    JSR EraseSubTiles           ; B4D4
    RTS                         ; B4D7
B1FD_B4D8:
    LDA SubLoop                 ; B4D8
    CLC                         ; B4DB
    ADC #$01                    ; B4DC
    STA SubIndex                ; B4DE
    JSR EraseSubTiles           ; B4E1
    RTS                         ; B4E4
EraseSubTiles:
; PPU address from row/column $0598+n/$059D+n; block of the submarine's size (table $B536) from screen offset $0AA0 by QueueScreenBlockX2
    LDY SubIndex                ; B4E5
    LDA SubRow,Y                ; B4E8
    LSR A                       ; B4EB
    LSR A                       ; B4EC
    LSR A                       ; B4ED
    LSR A                       ; B4EE
    LSR A                       ; B4EF
    STA $03                     ; B4F0
    LDY SubIndex                ; B4F2
    LDA SubRow,Y                ; B4F5
    LSR A                       ; B4F8
    AND #$0F                    ; B4F9
    ASL A                       ; B4FB
    ASL A                       ; B4FC
    ASL A                       ; B4FD
    ASL A                       ; B4FE
    STA WorkY                   ; B4FF
    LDY SubIndex                ; B502
    LDA SubColumn,Y             ; B505
    LSR A                       ; B508
    LSR A                       ; B509
    STA WorkX                   ; B50A
    LDA WorkX                   ; B50D
    CLC                         ; B510
    ADC WorkY                   ; B511
    STA $02                     ; B514
    LDA SubLoop                 ; B516
    ASL A                       ; B519
    TAY                         ; B51A
    LDA B1FD_B537,Y             ; B51B
    STA $06                     ; B51E
    LDA SubLoop                 ; B520
    ASL A                       ; B523
    TAY                         ; B524
    LDA B1FD_B536,Y             ; B525
    STA $07                     ; B528
    LDA #$A0                    ; B52A
    STA $04                     ; B52C
    LDA #$0A                    ; B52E
    STA $05                     ; B530
    JSR QueueScreenBlockX2      ; B532
    RTS                         ; B535
B1FD_B536:
; data region $3FB536-$3FB545 (table): bank 1FD: EraseSubTiles $B51B/$B525: block width/height pairs per SubLoop 0-7 (Y = 2 x SubLoop from PickUpPlacedSub/EraseSubFromBoard $B4C4), read when the player picks a placed submarine up again (CheckCursorOnSub $B3F2)
    .byte $02
B1FD_B537:
    .byte $08,$02,$06,$02,$06,$02,$04,$08,$02,$06,$02,$06,$02,$04,$02
SpawnType6Object:
; record type 6 at Y $20, X $80, SpawnObjectSlots2to8
    LDA #$06                    ; B546
    STA SpawnType               ; B548
    LDA #$00                    ; B54B
    STA SpawnAction             ; B54D
    LDA #$00                    ; B550
    STA SpawnAnimSet            ; B552
    LDA #$00                    ; B555
    STA SpawnAngle              ; B557
    LDA #$04                    ; B55A
    STA SpawnHitClass           ; B55C
    LDA #$20                    ; B55F
    STA SpawnY                  ; B561
    LDA #$00                    ; B564
    STA SpawnYHi                ; B566
    LDA #$80                    ; B569
    STA SpawnX                  ; B56B
    LDA #$00                    ; B56E
    STA SpawnXHi                ; B570
    LDA #$00                    ; B573
    STA SpawnFlags              ; B575
    LDA #$FF                    ; B578
    STA SpawnHealth             ; B57A
    LDA #$00                    ; B57D
    STA SpawnDamage             ; B57F
    LDA #$0A                    ; B582
    STA SpawnProBank            ; B584
    LDA #$08                    ; B587
    STA SpawnFrameBank          ; B589
    LDA #$08                    ; B58C
    STA SpawnSpriteAttr         ; B58E
    LDA #$00                    ; B591
    STA SpawnByte15             ; B593
    LDA #$02                    ; B596
    STA $04                     ; B598
    LDA #$0C                    ; B59A
    STA $05                     ; B59C
    JSR EmptyRoutine            ; B59E
    JSR SpawnObjectSlots2to8    ; B5A1
    RTS                         ; B5A4
CheckPlayerFire:
; on A: FirePlayerShot (cursor handler, battle phase $05B0 = 1)
    LDA PadPressed              ; B5A5
    AND #$80                    ; B5A7
    BEQ B1FD_B5AF               ; B5A9
    JSR FirePlayerShot          ; B5AB
    RTS                         ; B5AE
B1FD_B5AF:
    RTS                         ; B5AF
SpawnType7Object:
; record type 7, action 0, position as set by the caller, SpawnObjectSlots2to8
    LDA #$07                    ; B5B0
    STA SpawnType               ; B5B2
    LDA #$00                    ; B5B5
    STA SpawnAction             ; B5B7
    LDA #$00                    ; B5BA
    STA SpawnAnimSet            ; B5BC
    LDA #$00                    ; B5BF
    STA SpawnAngle              ; B5C1
    LDA #$03                    ; B5C4
    STA SpawnHitClass           ; B5C6
    LDA #$00                    ; B5C9
    STA SpawnFlags              ; B5CB
    LDA #$FF                    ; B5CE
    STA SpawnHealth             ; B5D0
    LDA #$00                    ; B5D3
    STA SpawnDamage             ; B5D5
    LDA #$0A                    ; B5D8
    STA SpawnProBank            ; B5DA
    LDA #$08                    ; B5DD
    STA SpawnFrameBank          ; B5DF
    LDA #$08                    ; B5E2
    STA SpawnSpriteAttr         ; B5E4
    LDA #$00                    ; B5E7
    STA SpawnByte15             ; B5E9
    LDA #$02                    ; B5EC
    STA $04                     ; B5EE
    LDA #$0C                    ; B5F0
    STA $05                     ; B5F2
    JSR EmptyRoutine            ; B5F4
    JSR SpawnObjectSlots2to8    ; B5F7
    RTS                         ; B5FA
PlaceComSubsRandomly:
; for submarines 0-3: random cell (RandomSeed & $2F, retried while >= $31) of the second board $05D4; lying across if it fits and the cells are free, else TryPlaceComSubUpright; cells = number 1-4, RecordComSubPlacement
; data region $3FB5FB-$3FB6C2 (code): bank 1FD $B5FB-$B6C3: reached from the not-taken side of BCC $A917
    LDA #$00                    ; B5FB
    STA DelayRunning            ; B5FD
    STA SubLoop                 ; B600
B1FD_B603:
    LDA SubLoop                 ; B603
    ASL A                       ; B606
    TAY                         ; B607
    LDA B1FD_B6C4,Y             ; B608
    STA DelayHi                 ; B60B
    LDA B1FD_B6C5,Y             ; B60E
    STA ListIndex               ; B611
    LDY SubLoop                 ; B614
    LDA B1FD_B6D8,Y             ; B617
    STA ComSubCellMark          ; B61A
B1FD_B61D:
    JSR RandomNext              ; B61D
    LDA RandomSeed              ; B620
    AND #$2F                    ; B622
    STA CellIndex               ; B624
    LDA CellIndex               ; B627
    CMP #$31                    ; B62A
    BCS B1FD_B61D               ; B62C
    LDA CellIndex               ; B62E
    ASL A                       ; B631
    TAY                         ; B632
    LDA B1FD_B8F2,Y             ; B633
    STA CellScreenX             ; B636
    LDA B1FD_B8F1,Y             ; B639
    STA CellScreenY             ; B63C
    LDA CellScreenX             ; B63F
    CLC                         ; B642
    ADC DelayHi                 ; B643
    STA WorkX                   ; B646
    BCS B1FD_B6B2               ; B649
    LDA WorkX                   ; B64B
    CMP #$F8                    ; B64E
    BCS B1FD_B6B2               ; B650
B1FD_B652:
    LDY DelayRunning            ; B652
    LDA B1FD_B6CC,Y             ; B655
    CLC                         ; B658
    ADC CellIndex               ; B659
    STA DelayLo                 ; B65C
    LDY DelayLo                 ; B65F
    LDA ComBoard,Y              ; B662
    CMP #$00                    ; B665
    BNE B1FD_B6B2               ; B667
    INC DelayRunning            ; B669
    LDA DelayRunning            ; B66C
    CMP ListIndex               ; B66F
    BCC B1FD_B652               ; B672
    LDA #$00                    ; B674
    STA DelayRunning            ; B676
B1FD_B679:
    LDY DelayRunning            ; B679
    LDA B1FD_B6CC,Y             ; B67C
    CLC                         ; B67F
    ADC CellIndex               ; B680
    STA DelayLo                 ; B683
    LDY DelayLo                 ; B686
    LDA ComSubCellMark          ; B689
    STA ComBoard,Y              ; B68C
    INC DelayRunning            ; B68F
    LDA DelayRunning            ; B692
    CMP ListIndex               ; B695
    BCC B1FD_B679               ; B698
    LDA #$02                    ; B69A
    STA SubIndex                ; B69C
    JSR RecordComSubPlacement   ; B69F
    INC SubLoop                 ; B6A2
    LDA SubLoop                 ; B6A5
    CMP #$04                    ; B6A8
    BCC B1FD_B6BB               ; B6AA
    LDA #$00                    ; B6AC
    STA DelayRunning            ; B6AE
    RTS                         ; B6B1
B1FD_B6B2:
    LDA #$00                    ; B6B2
    STA DelayRunning            ; B6B4
    JSR TryPlaceComSubUpright   ; B6B7
    RTS                         ; B6BA
B1FD_B6BB:
    LDA #$00                    ; B6BB
    STA DelayRunning            ; B6BD
    JMP B1FD_B603               ; B6C0
; data region $3FB6C3-$3FB6C3 (unused): bank 1FD $B6C3: RTS after JMP $B603 at $B6C0; no branch or jump reaches it
    .byte $60
B1FD_B6C4:
    .byte $40
B1FD_B6C5:
    .byte $04,$30,$03,$30,$03,$20,$02
B1FD_B6CC:
    .byte $00,$01,$02,$03,$00,$07,$0E
; data region $3FB6D3-$3FB6D4 (table): bank 1FD: step 7 ($15 = 3 x 7) of the cell steps $B6CC and entry 0 (bound 8) of $B6D4, read by TryPlaceComSubUpright ($B715/$B723/$B74A) for computer submarine 0; it is placed upright when its random cell does not fit lying across (cells 3-6, $0A-$0D, $11-$14: X $B8-$E8 + $40 >= $F8 at $B64E, Y + $40 < $B0)
    .byte $15
B1FD_B6D4:
    .byte $08,$07,$07,$06
B1FD_B6D8:
    .byte $01,$02,$03,$04
B1FD_B6DC:
; data region $3FB6DC-$3FB6FD (code): bank 1FD $B6DC-$B6FE: reached from the not-taken side of BCC $A917
    LDA #$00                    ; B6DC
    STA DelayRunning            ; B6DE
    LDA SubLoop                 ; B6E1
    ASL A                       ; B6E4
    TAY                         ; B6E5
    LDA B1FD_B6C4,Y             ; B6E6
    STA DelayHi                 ; B6E9
    LDA B1FD_B6C5,Y             ; B6EC
    STA ListIndex               ; B6EF
    LDY SubLoop                 ; B6F2
    LDA B1FD_B6D8,Y             ; B6F5
    STA ComSubCellMark          ; B6F8
    JMP B1FD_B61D               ; B6FB
; data region $3FB6FE-$3FB6FE (unused): bank 1FD $B6FE: RTS after JMP $B61D at $B6FB; no branch or jump reaches it
    RTS                         ; B6FE
TryPlaceComSubUpright:
; the upright variant for submarine $058D (cells 7 apart); on a clash a new random cell (back into PlaceComSubsRandomly's loop)
; data region $3FB6FF-$3FB78D (code): bank 1FD $B6FF-$B78E: reached from the not-taken side of BCC $A917
    LDA CellScreenY             ; B6FF
    CLC                         ; B702
    ADC DelayHi                 ; B703
    STA WorkY                   ; B706
    BCS B1FD_B6DC               ; B709
    LDA WorkY                   ; B70B
    CMP #$B0                    ; B70E
    BCS B1FD_B6DC               ; B710
    LDY SubLoop                 ; B712
    LDA B1FD_B6D4,Y             ; B715
    STA ListIndex               ; B718
    LDA #$04                    ; B71B
    STA DelayRunning            ; B71D
B1FD_B720:
    LDY DelayRunning            ; B720
    LDA B1FD_B6CC,Y             ; B723
    CLC                         ; B726
    ADC CellIndex               ; B727
    STA DelayLo                 ; B72A
    LDY DelayLo                 ; B72D
    LDA ComBoard,Y              ; B730
    CMP #$00                    ; B733
    BNE B1FD_B6DC               ; B735
    INC DelayRunning            ; B737
    LDA DelayRunning            ; B73A
    CMP ListIndex               ; B73D
    BCC B1FD_B720               ; B740
    LDA #$04                    ; B742
    STA DelayRunning            ; B744
B1FD_B747:
    LDY DelayRunning            ; B747
    LDA B1FD_B6CC,Y             ; B74A
    CLC                         ; B74D
    ADC CellIndex               ; B74E
    STA DelayLo                 ; B751
    LDY DelayLo                 ; B754
    LDA ComSubCellMark          ; B757
    STA ComBoard,Y              ; B75A
    INC DelayRunning            ; B75D
    LDA DelayRunning            ; B760
    CMP ListIndex               ; B763
    BCC B1FD_B747               ; B766
    LDA #$01                    ; B768
    STA SubIndex                ; B76A
    JSR RecordComSubPlacement   ; B76D
    LDA SubLoop                 ; B770
    CLC                         ; B773
    ADC #$01                    ; B774
    STA SubLoop                 ; B776
    LDA SubLoop                 ; B779
    CMP #$04                    ; B77C
    BCC B1FD_B786               ; B77E
    LDA #$00                    ; B780
    STA DelayRunning            ; B782
    RTS                         ; B785
B1FD_B786:
    LDA #$00                    ; B786
    STA DelayRunning            ; B788
    JMP B1FD_B603               ; B78B
; data region $3FB78E-$3FB78E (unused): bank 1FD $B78E: RTS after JMP $B603 at $B78B; no branch or jump reaches it
    .byte $60
FirePlayerShot:
; cursor $0583/$0584 - 8 against the computer's cells ($B8F1, 50 entries); cell 0: $05B1 = 2, $05C3 = 1; 1-4: $05B1 = 1; 5 and up: $05B1 = 3, $05C3 = 1; ClearObject, LaunchShotFromObject
    LDA #$00                    ; B78F
    STA SubIndex                ; B791
    LDA CursorPickX             ; B794
    SEC                         ; B797
    SBC #$08                    ; B798
    STA DelayHi                 ; B79A
    LDA CursorPickY             ; B79D
    SEC                         ; B7A0
    SBC #$08                    ; B7A1
    STA DelayRunning            ; B7A3
B1FD_B7A6:
    LDA SubIndex                ; B7A6
    ASL A                       ; B7A9
    TAY                         ; B7AA
    LDA B1FD_B8F2,Y             ; B7AB
    CMP DelayHi                 ; B7AE
    BNE B1FD_B808               ; B7B1
    LDA B1FD_B8F1,Y             ; B7B3
    CMP DelayRunning            ; B7B6
    BNE B1FD_B808               ; B7B9
    LDY SubIndex                ; B7BB
    LDA ComBoard,Y              ; B7BE
    CMP #$00                    ; B7C1
    BEQ B1FD_B819               ; B7C3
    LDA ComBoard,Y              ; B7C5
    CMP #$01                    ; B7C8
    BEQ B1FD_B7F9               ; B7CA
    LDA ComBoard,Y              ; B7CC
    CMP #$02                    ; B7CF
    BEQ B1FD_B7F9               ; B7D1
    LDA ComBoard,Y              ; B7D3
    CMP #$03                    ; B7D6
    BEQ B1FD_B7F9               ; B7D8
    LDA ComBoard,Y              ; B7DA
    CMP #$04                    ; B7DD
    BEQ B1FD_B7F9               ; B7DF
    LDA ComBoard,Y              ; B7E1
    CMP #$05                    ; B7E4
    BCC B1FD_B7F9               ; B7E6
    JSR ClearObject             ; B7E8
    LDA #$03                    ; B7EB
    STA ShotResult              ; B7ED
    LDA #$01                    ; B7F0
    STA ComTurnNext             ; B7F2
    JSR LaunchShotFromObject    ; B7F5
    RTS                         ; B7F8
B1FD_B7F9:
    JSR ClearObject             ; B7F9
    LDA #$01                    ; B7FC
    STA ShotResult              ; B7FE
LaunchShotFromObject:
; SetShotStartAboveObject, SpawnType7Object (tail of FirePlayerShot, also called inside it)
    JSR SetShotStartAboveObject ; B801
    JSR SpawnType7Object        ; B804
    RTS                         ; B807
B1FD_B808:
    LDA SubIndex                ; B808
    CLC                         ; B80B
    ADC #$01                    ; B80C
    STA SubIndex                ; B80E
    LDA SubIndex                ; B811
    CMP #$32                    ; B814
    BCC B1FD_B7A6               ; B816
    RTS                         ; B818
B1FD_B819:
    JSR ClearObject             ; B819
    LDA #$02                    ; B81C
    STA ShotResult              ; B81E
    LDA #$01                    ; B821
    STA ComTurnNext             ; B823
    JSR SetShotStartAboveObject ; B826
    JSR SpawnType7Object        ; B829
    RTS                         ; B82C
B1FD_B82D:
; data region $3FB82D-$3FB82D (table): bank 1FD $B82D: the y byte ($40) of pair 0 of the 49 (y, x) pairs of the player's 7 x 7 cell grid, read by LDA $B82D,Y at $AA06 in TakeComShot with Y = 2 x CellIndex $05A7, a random cell 0-48 (RandomSeed AND $3F, drawn again from $31 up at $A9F7), and at $AAAE in MarkPlacedSubsOnBoard; the x byte $B82E, read just before it at $AA00, has its read flag from recordings. Its own read flag is also the dummy read after the RTS at $B82C
    .byte $40
B1FD_B82E:
    .byte $08,$40,$18,$40,$28,$40,$38,$40,$48,$40,$58,$40,$68,$50,$08,$50
    .byte $18,$50,$28,$50,$38,$50,$48,$50,$58,$50,$68,$60,$08,$60,$18,$60
    .byte $28,$60,$38,$60,$48,$60,$58,$60,$68,$70,$08,$70,$18,$70,$28,$70
    .byte $38,$70,$48,$70,$58,$70,$68,$80,$08,$80,$18,$80,$28,$80,$38,$80
    .byte $48,$80,$58,$80,$68,$90,$08,$90,$18,$90,$28,$90,$38,$90,$48,$90
    .byte $58,$90,$68,$A0,$08,$A0,$18,$A0,$28,$A0,$38,$A0,$48,$A0,$58
; data region $3FB88D-$3FB88E (table): bank 1FD $B88D-$B88E: pair 48, the last ($A0, $68), of the 49 (y, x) pairs of the player's cell grid $B82D, read by LDA $B82E,Y at $AA00 and LDA $B82D,Y at $AA06 in TakeComShot with Y = 2 x CellIndex $05A7, a random cell 0-48 (CMP #$31 / BCS at $A9F7 draws again from 49 up); no recording had the computer shoot at the last cell
    .byte $A0,$68
; data region $3FB88F-$3FB8A6 (unused): bank 1FD $B88F-$B8A6: pairs 0-11 of the 49 (y, x) pairs at $B88F whose rest the next line identifies (the grid of $B82D moved 16 pixels down and right). Certain: no operand of decoded code has a base in $B88F-$B8F0 and no pointer gives an address in it (the byte pairs with such values in banks 1FB and 1FD lie across table entries or instructions). The one reach is index 49 of the search loop in MarkPlacedSubsOnBoard (LDA $B82E,Y at $AAA6 / LDA $B82D,Y at $AAAE, Y = 2 x SubLoop, left only at CMP #$32 at $AB2B): it reads $B890, and $B88F if that equals the column, when a submarine's row/column matches none of the 49 cells. Inferred, not proven: that this never happens with placed submarines. The read flag on $B8A6 is the wrong-page dummy read of the taken BCC $B7A6 at $B816
    .byte $50,$18,$50,$28,$50,$38,$50,$48,$50,$58,$50,$68,$50,$78,$60,$18
    .byte $60,$28,$60,$38,$60,$48,$60,$58
; data region $3FB8A7-$3FB8F0 (unused): bank 1FD $B8A7-$B8F0: rest of 49 (y, x) pairs at $B88F, the 7x7 cell grid of $B82D moved 16 pixels down and right (y $50-$B0, x $18-$78); the search loop of MarkPlacedSubsOnBoard, which is left only at CMP #$32 at $AB2B, can reach its first pair ($B88F/$B890) as index 49 of $B82D (see the line for $3FB88F); no recording read any of it (the one read flag near it, on $B8A6 in the line before, is the wrong-page dummy read of the taken BCC $B7A6 at $B816); nothing else reads or points to it
    .byte $60,$68,$60,$78,$70,$18,$70,$28,$70,$38,$70,$48,$70,$58,$70,$68
    .byte $70,$78,$80,$18,$80,$28,$80,$38,$80,$48,$80,$58,$80,$68,$80,$78
    .byte $90,$18,$90,$28,$90,$38,$90,$48,$90,$58,$90,$68,$90,$78,$A0,$18
    .byte $A0,$28,$A0,$38,$A0,$48,$A0,$58,$A0,$68,$A0,$78,$B0,$18,$B0,$28
    .byte $B0,$38,$B0,$48,$B0,$58,$B0,$68,$B0,$78
B1FD_B8F1:
    .byte $40
B1FD_B8F2:
    .byte $88,$40,$98,$40,$A8,$40,$B8,$40,$C8,$40,$D8,$40,$E8,$50,$88,$50
    .byte $98,$50,$A8,$50,$B8,$50,$C8,$50,$D8,$50,$E8,$60,$88,$60,$98,$60
    .byte $A8,$60,$B8,$60,$C8,$60,$D8,$60,$E8,$70,$88,$70,$98,$70,$A8,$70
    .byte $B8,$70,$C8,$70,$D8,$70,$E8,$80,$88,$80,$98,$80,$A8,$80,$B8,$80
    .byte $C8,$80,$D8,$80,$E8,$90,$88,$90,$98,$90,$A8,$90,$B8,$90,$C8,$90
    .byte $D8,$90,$E8,$A0,$88,$A0,$98,$A0,$A8,$A0,$B8,$A0,$C8,$A0,$D8
; data region $3FB951-$3FB952 (table): bank 1FD: entry 48 of the computer board's cell table at $B8F1/$B8F2 (49 (y, x) pairs for cells 0-48, read at $B633/$B639, $B7AB/$B7B3 and $BDAA/$BDB0)
    .byte $A0,$E8
; data region $3FB953-$3FB9B4 (unused): bank 1FD $B953-$B9B4: 49 (y, x) pairs, the computer's cell grid of $B8F1 moved 16 pixels down and right (y $50-$B0, x $98-$F8); nothing reads or points to it
    .byte $50,$98,$50,$A8,$50,$B8,$50,$C8,$50,$D8,$50,$E8,$50,$F8,$60,$98
    .byte $60,$A8,$60,$B8,$60,$C8,$60,$D8,$60,$E8,$60,$F8,$70,$98,$70,$A8
    .byte $70,$B8,$70,$C8,$70,$D8,$70,$E8,$70,$F8,$80,$98,$80,$A8,$80,$B8
    .byte $80,$C8,$80,$D8,$80,$E8,$80,$F8,$90,$98,$90,$A8,$90,$B8,$90,$C8
    .byte $90,$D8,$90,$E8,$90,$F8,$A0,$98,$A0,$A8,$A0,$B8,$A0,$C8,$A0,$D8
    .byte $A0,$E8,$A0,$F8,$B0,$98,$B0,$A8,$B0,$B8,$B0,$C8,$B0,$D8,$B0,$E8
    .byte $B0,$F8
RecordComSubPlacement:
; JumpTableA on submarine $058D
; data region $3FB9B5-$3FB9BC (code): bank 1FD $B9B5-$B9BD: reached from the not-taken side of BCC $A917
    LDA SubLoop                 ; B9B5
    AND #$03                    ; B9B8
    JSR JumpTableA              ; B9BA
; data region $3FB9BD-$3FB9C4 (table): bank 1FD: JumpTableA word table after JSR at $B9BA; index $058D AND #$03 = 0-3, 4 words
    .word RecordComSub0         ; B9BD
    .word RecordComSub1         ; B9BF
    .word RecordComSub2         ; B9C1
    .word RecordComSub3         ; B9C3
RecordComSub0:
; $05B2 = 1 (upright) or 2 ($05AF = 2), screen position $05A9/$05A8 into $05B6/$05BA
; data region $3FB9C5-$3FBA3C (code): bank 1FD $B9C5-$BA3D: reached from the not-taken side of BCC $A917
    LDA #$01                    ; B9C5
    STA ComSubOrientation       ; B9C7
    LDA SubIndex                ; B9CA
    CMP #$02                    ; B9CD
    BNE B1FD_B9D6               ; B9CF
    LDA #$02                    ; B9D1
    STA ComSubOrientation       ; B9D3
B1FD_B9D6:
    LDA CellScreenY             ; B9D6
    STA ComSubY                 ; B9D9
    LDA CellScreenX             ; B9DC
    STA ComSubX                 ; B9DF
    RTS                         ; B9E2
RecordComSub1:
; the same into $05B3, $05B7/$05BB
    LDA #$01                    ; B9E3
    STA ComSubOrientation+1     ; B9E5
    LDA SubIndex                ; B9E8
    CMP #$02                    ; B9EB
    BNE B1FD_B9F4               ; B9ED
    LDA #$02                    ; B9EF
    STA ComSubOrientation+1     ; B9F1
B1FD_B9F4:
    LDA CellScreenY             ; B9F4
    STA ComSubY+1               ; B9F7
    LDA CellScreenX             ; B9FA
    STA ComSubX+1               ; B9FD
    RTS                         ; BA00
RecordComSub2:
; into $05B4, $05B8/$05BC
    LDA #$01                    ; BA01
    STA ComSubOrientation+2     ; BA03
    LDA SubIndex                ; BA06
    CMP #$02                    ; BA09
    BNE B1FD_BA12               ; BA0B
    LDA #$02                    ; BA0D
    STA ComSubOrientation+2     ; BA0F
B1FD_BA12:
    LDA CellScreenY             ; BA12
    STA ComSubY+2               ; BA15
    LDA CellScreenX             ; BA18
    STA ComSubX+2               ; BA1B
    RTS                         ; BA1E
RecordComSub3:
; into $05B5, $05B9/$05BD
    LDA #$01                    ; BA1F
    STA ComSubOrientation+3     ; BA21
    LDA SubIndex                ; BA24
    CMP #$02                    ; BA27
    BNE B1FD_BA30               ; BA29
    LDA #$02                    ; BA2B
    STA ComSubOrientation+3     ; BA2D
B1FD_BA30:
    LDA CellScreenY             ; BA30
    STA ComSubY+3               ; BA33
    LDA CellScreenX             ; BA36
    STA ComSubX+3               ; BA39
    RTS                         ; BA3C
RecordHitOnComSub:
; JumpTableA on the computer's cell $05D4+$05AF & 7 (HitComSub0-3); type 7 action 1 handler
    LDY SubIndex                ; BA3D
    LDA ComBoard,Y              ; BA40
    AND #$07                    ; BA43
    JSR JumpTableA              ; BA45
; data region $3FBA48-$3FBA49 (table): bank 1FD: entry 0 (SkipComCellHit) of the JumpTableA table after JSR at $BA45, index ComBoard,Y AND #$07
    .word SkipComCellHit        ; BA48
    .word HitComSub0            ; BA4A
    .word HitComSub1            ; BA4C
    .word HitComSub2            ; BA4E
    .word HitComSub3            ; BA50
; data region $3FBA52-$3FBA53 (table): bank 1FD: entry 5 (SkipComCellHit) of the JumpTableA table after JSR at $BA45, index ComBoard,Y AND #$07
    .word SkipComCellHit        ; BA52
SkipComCellHit:
; RTS: jump-table entries 0 and 5 of RecordHitOnComSub
    RTS                         ; BA54
HitComSub0:
; cell = 5, hits $05BF + 1, $0579 = 0; at 4: sound $16 and the whole submarine drawn at $05B6/$05BA (DrawSunkSubUpright when $05B2 = 1)
    LDY SubIndex                ; BA55
    LDA #$05                    ; BA58
    STA ComBoard,Y              ; BA5A
    LDA ComSubHits              ; BA5D
    CLC                         ; BA60
    ADC #$01                    ; BA61
    STA ComSubHits              ; BA63
    LDA #$00                    ; BA66
    STA SunkSubNumber           ; BA68
    LDA ComSubHits              ; BA6B
    CMP #$04                    ; BA6E
    BEQ B1FD_BACD               ; BA70
    RTS                         ; BA72
HitComSub1:
; the same for submarine 1: hits $05C0, sunk at 3
    LDY SubIndex                ; BA73
    LDA #$05                    ; BA76
    STA ComBoard,Y              ; BA78
    LDA ComSubHits+1            ; BA7B
    CLC                         ; BA7E
    ADC #$01                    ; BA7F
    STA ComSubHits+1            ; BA81
    LDA #$01                    ; BA84
    STA SunkSubNumber           ; BA86
    LDA ComSubHits+1            ; BA89
    CMP #$03                    ; BA8C
    BEQ B1FD_BACD               ; BA8E
    RTS                         ; BA90
HitComSub2:
; submarine 2: hits $05C1, sunk at 3
    LDY SubIndex                ; BA91
    LDA #$05                    ; BA94
    STA ComBoard,Y              ; BA96
    LDA ComSubHits+2            ; BA99
    CLC                         ; BA9C
    ADC #$01                    ; BA9D
    STA ComSubHits+2            ; BA9F
    LDA #$02                    ; BAA2
    STA SunkSubNumber           ; BAA4
    LDA ComSubHits+2            ; BAA7
    CMP #$03                    ; BAAA
    BEQ B1FD_BACD               ; BAAC
    RTS                         ; BAAE
HitComSub3:
; submarine 3: hits $05C2, sunk at 2
    LDY SubIndex                ; BAAF
    LDA #$05                    ; BAB2
    STA ComBoard,Y              ; BAB4
    LDA ComSubHits+3            ; BAB7
    CLC                         ; BABA
    ADC #$01                    ; BABB
    STA ComSubHits+3            ; BABD
    LDA #$03                    ; BAC0
    STA SunkSubNumber           ; BAC2
    LDA ComSubHits+3            ; BAC5
    CMP #$02                    ; BAC8
    BEQ B1FD_BACD               ; BACA
    RTS                         ; BACC
B1FD_BACD:
    LDA #$16                    ; BACD
    STA SndRequest              ; BACF
    LDY SunkSubNumber           ; BAD2
    LDA B1FD_BB74,Y             ; BAD5
    TAY                         ; BAD8
    LDA ComSubY,Y               ; BAD9
    STA WorkY                   ; BADC
    LDA WorkY                   ; BADF
    LSR A                       ; BAE2
    LSR A                       ; BAE3
    LSR A                       ; BAE4
    LSR A                       ; BAE5
    LSR A                       ; BAE6
    STA $03                     ; BAE7
    LDA WorkY                   ; BAE9
    LSR A                       ; BAEC
    AND #$0F                    ; BAED
    ASL A                       ; BAEF
    ASL A                       ; BAF0
    ASL A                       ; BAF1
    ASL A                       ; BAF2
    STA WorkY                   ; BAF3
    LDY SunkSubNumber           ; BAF6
    LDA B1FD_BB74,Y             ; BAF9
    TAY                         ; BAFC
    LDA ComSubX,Y               ; BAFD
    STA WorkX                   ; BB00
    LDA WorkX                   ; BB03
    LSR A                       ; BB06
    LSR A                       ; BB07
    STA WorkX                   ; BB08
    LDA WorkX                   ; BB0B
    CLC                         ; BB0E
    ADC WorkY                   ; BB0F
    STA $02                     ; BB12
    LDY SunkSubNumber           ; BB14
    LDA B1FD_BB74,Y             ; BB17
    TAY                         ; BB1A
    LDA ComSubOrientation,Y     ; BB1B
    CMP #$01                    ; BB1E
    BEQ DrawSunkSubUpright      ; BB20
    LDA SunkSubNumber           ; BB22
    ASL A                       ; BB25
    TAY                         ; BB26
    LDA B1FD_BB79,Y             ; BB27
    STA $05                     ; BB2A
    LDA B1FD_BB78,Y             ; BB2C
    STA $04                     ; BB2F
    LDA B1FD_BB89,Y             ; BB31
    STA $06                     ; BB34
    LDA B1FD_BB88,Y             ; BB36
    STA $07                     ; BB39
    JSR QueueScreenBlockX2      ; BB3B
    RTS                         ; BB3E
DrawSunkSubUpright:
; $0579 + 4, then the block of that index (source $BB78, size $BB88) by QueueScreenBlockX2 at $02/$03; for upright submarines of either side
    LDA SunkSubNumber           ; BB3F
    CLC                         ; BB42
    ADC #$04                    ; BB43
    STA SunkSubNumber           ; BB45
    LDA SunkSubNumber           ; BB48
    ASL A                       ; BB4B
    TAY                         ; BB4C
    LDA B1FD_BB79,Y             ; BB4D
    STA $05                     ; BB50
    LDA SunkSubNumber           ; BB52
    ASL A                       ; BB55
    TAY                         ; BB56
    LDA B1FD_BB78,Y             ; BB57
    STA $04                     ; BB5A
    LDA SunkSubNumber           ; BB5C
    ASL A                       ; BB5F
    TAY                         ; BB60
    LDA B1FD_BB89,Y             ; BB61
    STA $06                     ; BB64
    LDA SunkSubNumber           ; BB66
    ASL A                       ; BB69
    TAY                         ; BB6A
    LDA B1FD_BB88,Y             ; BB6B
    STA $07                     ; BB6E
    JSR QueueScreenBlockX2      ; BB70
    RTS                         ; BB73
B1FD_BB74:
; data region $3FBB74-$3FBB74 (table): bank 1FD $BB74: entry 0 ($00) of the 4-byte table $00-$03 read by LDA $BB74,Y at $BAD5, $BAF9, $BB17 and $BE74 with Y = SunkSubNumber $0579, the submarine 0-3 just sunk (HitComSub0 stores 0 at $BA66 before the code at $BACD); entries 1-3 were read in recordings. Its own read flag is also the dummy read after the RTS at $BB73
    .byte $00,$01,$02,$03
B1FD_BB78:
    .byte $10
B1FD_BB79:
    .byte $0B,$20,$0A,$20,$0A,$18,$09,$8C,$09,$B8,$08,$B8,$08,$8C,$08
B1FD_BB88:
    .byte $02
B1FD_BB89:
    .byte $08,$02,$06,$02,$06,$02,$04,$08,$02,$06,$02,$06,$02,$04,$02
SetShotStartAboveObject:
; target Y $0581 = object X's Y; record Y = Y - $20, X = X (with the high bytes $0850/$0880)
    LDA EVTYPosiL,X             ; BB98
    STA ShotTargetY             ; BB9B
    LDA EVTYPosiL,X             ; BB9E
    SBC #$20                    ; BBA1
    STA SpawnY                  ; BBA3
    LDA ObjYHi,X                ; BBA6
    STA SpawnYHi                ; BBA9
    LDA EVTXPosiL,X             ; BBAC
    STA SpawnX                  ; BBAF
    LDA ObjXHi,X                ; BBB2
    STA SpawnXHi                ; BBB5
    RTS                         ; BBB8
RespawnCursor:
; record type 0, action 0 at the position of object $057F (not written by any absolute store in the module), SpawnObjectSlots0to1; after a computer miss
    LDA #$00                    ; BBB9
    STA SpawnType               ; BBBB
    LDA #$00                    ; BBBE
    STA SpawnAction             ; BBC0
    LDA #$00                    ; BBC3
    STA SpawnAnimSet            ; BBC5
    LDA #$00                    ; BBC8
    STA SpawnAngle              ; BBCA
    LDA #$01                    ; BBCD
    STA SpawnHitClass           ; BBCF
    LDY CursorRespawnSlot       ; BBD2
    LDA EVTYPosiL,Y             ; BBD5
    STA SpawnY                  ; BBD8
    LDA ObjYHi,Y                ; BBDB
    STA SpawnYHi                ; BBDE
    LDA EVTXPosiL,Y             ; BBE1
    STA SpawnX                  ; BBE4
    LDA ObjXHi,Y                ; BBE7
    STA SpawnXHi                ; BBEA
    LDA #$00                    ; BBED
    STA SpawnFlags              ; BBEF
    LDA #$FF                    ; BBF2
    STA SpawnHealth             ; BBF4
    LDA #$00                    ; BBF7
    STA SpawnDamage             ; BBF9
    LDA #$0A                    ; BBFC
    STA SpawnProBank            ; BBFE
    LDA #$08                    ; BC01
    STA SpawnFrameBank          ; BC03
    LDA #$08                    ; BC06
    STA SpawnSpriteAttr         ; BC08
    LDA #$00                    ; BC0B
    STA SpawnByte15             ; BC0D
    LDA #$02                    ; BC10
    STA $04                     ; BC12
    LDA #$0C                    ; BC14
    STA $05                     ; BC16
    JSR EmptyRoutine            ; BC18
    JSR SpawnObjectSlots0to1    ; BC1B
    RTS                         ; BC1E
MarkHitInSubList:
; for segment $058B (mod 4) of submarine $058D: a 1 x 1 block from the per-submarine table ($BC6F) at PPU $00F4/$0136/$0176/$01B8 + 2n
    LDA SubLoop                 ; BC1F
    ASL A                       ; BC22
    TAY                         ; BC23
    LDA B1FD_BC6F,Y             ; BC24
    STA $00                     ; BC27
    LDA B1FD_BC6F+1,Y           ; BC29
    STA $01                     ; BC2C
    LDA ListIndex               ; BC2E
    CMP #$04                    ; BC31
    BCC B1FD_BC3E               ; BC33
    LDA ListIndex               ; BC35
    SEC                         ; BC38
    SBC #$04                    ; BC39
    STA ListIndex               ; BC3B
B1FD_BC3E:
    LDA ListIndex               ; BC3E
    ASL A                       ; BC41
    TAY                         ; BC42
    LDA ($00),Y                 ; BC43
    STA $05                     ; BC45
    INY                         ; BC47
    LDA ($00),Y                 ; BC48
    STA $04                     ; BC4A
    LDA ListIndex               ; BC4C
    CLC                         ; BC4F
    ADC #$04                    ; BC50
    STA ListIndex               ; BC52
    LDA ListIndex               ; BC55
    ASL A                       ; BC58
    TAY                         ; BC59
    LDA ($00),Y                 ; BC5A
    STA $03                     ; BC5C
    INY                         ; BC5E
    LDA ($00),Y                 ; BC5F
    STA $02                     ; BC61
    LDA #$01                    ; BC63
    STA $06                     ; BC65
    LDA #$01                    ; BC67
    STA $07                     ; BC69
    JSR QueueScreenBlockX2      ; BC6B
    RTS                         ; BC6E
B1FD_BC6F:
; data region $3FBC6F-$3FBC6F (table): bank 1FD $BC6F: the low byte of entry 0 ($BC77) of the four per-submarine list pointers read by LDA $BC6F,Y at $BC24 in MarkHitInSubList with Y = 2 x SubLoop $058D (submarine 0-3). Recordings read its high byte $BC70, which only LDA $BC70,Y at $BC29 with Y = 0 reaches (Y is even), so the load before it read $BC6F. Its own read flag is also the dummy read after the RTS at $BC6E
    .addr B1FD_BC77             ; BC6F
    .addr B1FD_BC87             ; BC71
    .addr B1FD_BC95             ; BC73
    .addr B1FD_BCA3             ; BC75
B1FD_BC77:
    .byte $08,$38,$08,$3A,$08,$3C,$08,$3E,$00,$F4,$00,$F6,$00,$F8,$00,$FA
B1FD_BC87:
    .byte $08,$38,$08,$3A,$08,$3E,$08,$3E,$01,$36,$01,$38,$01,$3A
B1FD_BC95:
    .byte $08,$38,$08,$3A,$08,$3E,$08,$3E,$01,$76,$01,$78,$01,$7A
B1FD_BCA3:
    .byte $08,$38,$08,$3E,$08,$3C,$08,$3E,$01,$B8,$01,$BA
DrawTurnSigns:
; two 4 x 3 blocks at PPU $05C2 and $05F6, sources swapped by $05AA (1 before the computer shoots, 0 when it is the player's turn again)
    LDA TurnSign                ; BCAF
    ASL A                       ; BCB2
    TAY                         ; BCB3
    LDA B1FD_BD62,Y             ; BCB4
    STA $05                     ; BCB7
    LDA B1FD_BD61,Y             ; BCB9
    STA $04                     ; BCBC
    LDA #$04                    ; BCBE
    STA $06                     ; BCC0
    LDA #$03                    ; BCC2
    STA $07                     ; BCC4
    LDA TurnSign                ; BCC6
    ASL A                       ; BCC9
    TAY                         ; BCCA
    LDA B1FD_BD66,Y             ; BCCB
    STA $03                     ; BCCE
    LDA B1FD_BD65,Y             ; BCD0
    STA $02                     ; BCD3
    JSR QueueScreenBlockX2      ; BCD5
    LDA TurnSign                ; BCD8
    ASL A                       ; BCDB
    TAY                         ; BCDC
    LDA B1FD_BD6A,Y             ; BCDD
    STA $05                     ; BCE0
    LDA B1FD_BD69,Y             ; BCE2
    STA $04                     ; BCE5
    LDA #$04                    ; BCE7
    STA $06                     ; BCE9
    LDA #$03                    ; BCEB
    STA $07                     ; BCED
    LDA B1FD_BD6E,Y             ; BCEF
    STA $03                     ; BCF2
    LDA B1FD_BD6D,Y             ; BCF4
    STA $02                     ; BCF7
    JSR QueueScreenBlockX2      ; BCF9
    RTS                         ; BCFC
IncrementComMissCount:
; $05C5 + 1 (at 10: 0 and $05C6 + 1), digits from the table $BD71 drawn at PPU $0622 (ones) and $061C (tens); only after a computer miss
    LDA ComMissOnes             ; BCFD
    CLC                         ; BD00
    ADC #$01                    ; BD01
    STA ComMissOnes             ; BD03
    LDA ComMissOnes             ; BD06
    ASL A                       ; BD09
    TAY                         ; BD0A
    LDA B1FD_BD72,Y             ; BD0B
    STA $05                     ; BD0E
    LDA B1FD_BD71,Y             ; BD10
    STA $04                     ; BD13
    LDA #$01                    ; BD15
    STA $06                     ; BD17
    LDA #$02                    ; BD19
    STA $07                     ; BD1B
    LDA #$06                    ; BD1D
    STA $03                     ; BD1F
    LDA #$22                    ; BD21
    STA $02                     ; BD23
    JSR QueueScreenBlockX2      ; BD25
    LDA ComMissOnes             ; BD28
    CMP #$0A                    ; BD2B
    BEQ B1FD_BD30               ; BD2D
    RTS                         ; BD2F
B1FD_BD30:
    LDA #$00                    ; BD30
    STA ComMissOnes             ; BD32
    LDA ComMissTens             ; BD35
    CLC                         ; BD38
    ADC #$01                    ; BD39
    STA ComMissTens             ; BD3B
    LDA ComMissTens             ; BD3E
    ASL A                       ; BD41
    TAY                         ; BD42
    LDA B1FD_BD72,Y             ; BD43
    STA $05                     ; BD46
    LDA B1FD_BD71,Y             ; BD48
    STA $04                     ; BD4B
    LDA #$01                    ; BD4D
    STA $06                     ; BD4F
    LDA #$02                    ; BD51
    STA $07                     ; BD53
    LDA #$06                    ; BD55
    STA $03                     ; BD57
    LDA #$1C                    ; BD59
    STA $02                     ; BD5B
    JSR QueueScreenBlockX2      ; BD5D
    RTS                         ; BD60
B1FD_BD61:
; data region $3FBD61-$3FBD61 (table): bank 1FD $BD61: the low byte of entry 0 of the turn sign source table (words), read by LDA $BD61,Y at $BCB9 in DrawTurnSigns with Y = 2 x TurnSign $05AA (0 or 1), right after LDA $BD62,Y at $BCB4. Recordings read $BD62, which only that load with Y = 0 reaches (Y is even), so the load after it read $BD61. Its own read flag is also the dummy read after the RTS at $BD60
    .byte $80
B1FD_BD62:
    .byte $0B,$88,$0B
B1FD_BD65:
    .byte $C2
B1FD_BD66:
    .byte $05,$F6,$05
B1FD_BD69:
    .byte $98
B1FD_BD6A:
    .byte $0B,$90,$0B
B1FD_BD6D:
    .byte $F6
B1FD_BD6E:
    .byte $05,$C2,$05
B1FD_BD71:
; data region $3FBD71-$3FBD72 (unused): bank 1FD $BD71-$BD72: entry 0 ($082E, the digit 0 tile, the same as entry 10 at $BD85) of the digit table $BD71/$BD72; IncrementComMissCount ($BCFD) adds 1 to ComMissOnes/ComMissTens before reading ($BD0B/$BD10/$BD43/$BD48, Y = 2 x the digit), and both are only reset to 0 ($AFF7/$AFFA/$BD32), so index 0 is never read
    .byte $2E
B1FD_BD72:
    .byte $08,$1C,$08,$1E,$08,$20,$08,$22,$08,$24,$08,$26,$08,$28,$08,$2A
    .byte $08,$2C,$08,$2E,$08
B1FD_BD87:
; data region $3FBD87-$3FBE28 (code): bank 1FD $BD87-$BE29: reached from the not-taken side of BCC $A917
    RTS                         ; BD87
MarkRandomComCells:
; $05CE times (level setting): a random free cell of board $05D4 (RandomSeed & $2F, retried while >= $31) set to 5 and a 2 x 2 block drawn there (screen offset $0A30 or $0A2C by cell parity)
    LDA LevelBlockedCells       ; BD88
    CMP #$00                    ; BD8B
    BEQ B1FD_BD87               ; BD8D
    LDA #$00                    ; BD8F
    STA SelectedSub             ; BD91
B1FD_BD94:
    JSR RandomNext              ; BD94
    LDA RandomSeed              ; BD97
    AND #$2F                    ; BD99
    STA CellIndex               ; BD9B
    LDA CellIndex               ; BD9E
    CMP #$31                    ; BDA1
    BCS B1FD_BD94               ; BDA3
    LDA CellIndex               ; BDA5
    ASL A                       ; BDA8
    TAY                         ; BDA9
    LDA B1FD_B8F2,Y             ; BDAA
    STA CellScreenX             ; BDAD
    LDA B1FD_B8F1,Y             ; BDB0
    STA CellScreenY             ; BDB3
    LDY CellIndex               ; BDB6
    LDA ComBoard,Y              ; BDB9
    CMP #$00                    ; BDBC
    BNE B1FD_BD94               ; BDBE
    LDY CellIndex               ; BDC0
    LDA #$05                    ; BDC3
    STA ComBoard,Y              ; BDC5
    LDA CellScreenY             ; BDC8
    LSR A                       ; BDCB
    LSR A                       ; BDCC
    LSR A                       ; BDCD
    LSR A                       ; BDCE
    LSR A                       ; BDCF
    STA $03                     ; BDD0
    LDA CellScreenY             ; BDD2
    LSR A                       ; BDD5
    AND #$0F                    ; BDD6
    ASL A                       ; BDD8
    ASL A                       ; BDD9
    ASL A                       ; BDDA
    ASL A                       ; BDDB
    STA WorkY                   ; BDDC
    LDA CellScreenX             ; BDDF
    LSR A                       ; BDE2
    LSR A                       ; BDE3
    STA WorkX                   ; BDE4
    LDA WorkX                   ; BDE7
    CLC                         ; BDEA
    ADC WorkY                   ; BDEB
    STA $02                     ; BDEE
    LDA #$02                    ; BDF0
    STA $06                     ; BDF2
    LDA #$02                    ; BDF4
    STA $07                     ; BDF6
    LDA #$30                    ; BDF8
    STA $04                     ; BDFA
    LDA #$0A                    ; BDFC
    STA $05                     ; BDFE
    LDA CellIndex               ; BE00
    AND #$01                    ; BE03
    STA DelayHi                 ; BE05
    CMP #$01                    ; BE08
    BNE B1FD_BE14               ; BE0A
    LDA #$2C                    ; BE0C
    STA $04                     ; BE0E
    LDA #$0A                    ; BE10
    STA $05                     ; BE12
B1FD_BE14:
    JSR QueueScreenBlockX2      ; BE14
    LDA SelectedSub             ; BE17
    CLC                         ; BE1A
    ADC #$01                    ; BE1B
    STA SelectedSub             ; BE1D
    CMP LevelBlockedCells       ; BE20
    BCC B1FD_BE26               ; BE23
    RTS                         ; BE25
B1FD_BE26:
    JMP B1FD_BD94               ; BE26
; data region $3FBE29-$3FBE29 (unused): bank 1FD $BE29: RTS after JMP $BD94 at $BE26; no branch or jump reaches it
    .byte $60
DrawSunkPlayerSub:
; sound $16; the whole submarine $0579 drawn at its row/column $0599+n/$059E+n with the blocks of the computer's (DrawSunkSubUpright when $05A2+n = 3)
    LDA #$16                    ; BE2A
    STA SndRequest              ; BE2C
    LDY SunkSubNumber           ; BE2F
    LDA B1FD_BEA0,Y             ; BE32
    TAY                         ; BE35
    LDA SubRow,Y                ; BE36
    STA WorkY                   ; BE39
    LDA WorkY                   ; BE3C
    LSR A                       ; BE3F
    LSR A                       ; BE40
    LSR A                       ; BE41
    LSR A                       ; BE42
    LSR A                       ; BE43
    STA $03                     ; BE44
    LDA WorkY                   ; BE46
    LSR A                       ; BE49
    AND #$0F                    ; BE4A
    ASL A                       ; BE4C
    ASL A                       ; BE4D
    ASL A                       ; BE4E
    ASL A                       ; BE4F
    STA WorkY                   ; BE50
    LDY SunkSubNumber           ; BE53
    LDA B1FD_BEA0,Y             ; BE56
    TAY                         ; BE59
    LDA SubColumn,Y             ; BE5A
    STA WorkX                   ; BE5D
    LDA WorkX                   ; BE60
    LSR A                       ; BE63
    LSR A                       ; BE64
    STA WorkX                   ; BE65
    LDA WorkX                   ; BE68
    CLC                         ; BE6B
    ADC WorkY                   ; BE6C
    STA $02                     ; BE6F
    LDY SunkSubNumber           ; BE71
    LDA B1FD_BB74,Y             ; BE74
    TAY                         ; BE77
    LDA SubPlaceState,Y         ; BE78
    CMP #$03                    ; BE7B
    BEQ B1FD_BE9C               ; BE7D
    LDA SunkSubNumber           ; BE7F
    ASL A                       ; BE82
    TAY                         ; BE83
    LDA B1FD_BB79,Y             ; BE84
    STA $05                     ; BE87
    LDA B1FD_BB78,Y             ; BE89
    STA $04                     ; BE8C
    LDA B1FD_BB89,Y             ; BE8E
    STA $06                     ; BE91
    LDA B1FD_BB88,Y             ; BE93
    STA $07                     ; BE96
    JSR QueueScreenBlockX2      ; BE98
    RTS                         ; BE9B
B1FD_BE9C:
    JSR DrawSunkSubUpright      ; BE9C
    RTS                         ; BE9F
B1FD_BEA0:
    .byte $01,$02,$03,$04
SpawnType8Object:
; record type 8, action 0, SpawnRecordSlots9to13; type 8 shows frame $1D, then ClearAllObjects and state 0; called when $05C8 (the computer's hits) reaches 12, after sound $17
    LDA #$08                    ; BEA4
    STA SpawnType               ; BEA6
    LDA #$00                    ; BEA9
    STA SpawnAction             ; BEAB
SpawnRecordSlots9to13:
; fill the rest of the record at $0C02 and SpawnObjectSlots9to13
    LDA #$00                    ; BEAE
    STA SpawnAnimSet            ; BEB0
    LDA #$00                    ; BEB3
    STA SpawnAngle              ; BEB5
    LDA #$00                    ; BEB8
    STA SpawnHitClass           ; BEBA
    LDA #$00                    ; BEBD
    STA SpawnFlags              ; BEBF
    LDA #$FF                    ; BEC2
    STA SpawnHealth             ; BEC4
    LDA #$00                    ; BEC7
    STA SpawnDamage             ; BEC9
    LDA #$0A                    ; BECC
    STA SpawnProBank            ; BECE
    LDA #$08                    ; BED1
    STA SpawnFrameBank          ; BED3
    LDA #$08                    ; BED6
    STA SpawnSpriteAttr         ; BED8
    LDA #$00                    ; BEDB
    STA SpawnByte15             ; BEDD
    LDA #$02                    ; BEE0
    STA $04                     ; BEE2
    LDA #$0C                    ; BEE4
    STA $05                     ; BEE6
    JSR EmptyRoutine            ; BEE8
    JSR SpawnObjectSlots9to13   ; BEEB
    RTS                         ; BEEE
SpawnType9Object:
; record type 9 (action in $0C03 from the caller), SpawnRecordSlots9to13
    LDA #$09                    ; BEEF
    STA SpawnType               ; BEF1
    JSR SpawnRecordSlots9to13   ; BEF4
    RTS                         ; BEF7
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00
