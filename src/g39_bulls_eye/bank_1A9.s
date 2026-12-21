; Bulls-eye -- bank $1A9, file $352000-$353FFF, CPU $A000-$BFFF
; code 3017 bytes, CPU data 429, graphics 0, untouched 4774
.segment "BANK_1A9"

    .byte $02
B1A9_A001:
    .addr B1A9_A013             ; A001
    .addr B1A9_A07F             ; A003
    .addr B1A9_A0F6             ; A005
    .addr B1A9_A1E5             ; A007
    .addr B1A9_A1FF             ; A009
    .addr B1A9_A250             ; A00B
    .addr B1A9_A26C             ; A00D
    .addr B1A9_A2CA             ; A00F
    .addr B1A9_A30A             ; A011
B1A9_A013:
    .addr B1A9_A015             ; A013
B1A9_A015:
    .addr B1A9_A017             ; A015
B1A9_A017:
    .addr B1A9_A01B             ; A017
    .addr B1A9_A045             ; A019
B1A9_A01B:
    .addr B1A9_A024             ; A01B
    .byte $00,$01,$00,$00,$00,$00,$00
B1A9_A024:
    LDA ArcherReady             ; A024
    BEQ B1A9_A044               ; A027
    LDA PadHeld                 ; A029
    AND #$80                    ; A02B
    BEQ B1A9_A044               ; A02D
    LDA #$00                    ; A02F
    STA ArcherReady             ; A031
    LDA #$01                    ; A034
    STA EVTAction,X             ; A036
    LDA EVTConvert,X            ; A039
    AND #$8F                    ; A03C
    ORA #$A0                    ; A03E
    STA EVTConvert,X            ; A040
    RTS                         ; A043
B1A9_A044:
    RTS                         ; A044
B1A9_A045:
; data region $352045-$352045 (table): bank 1A9 $A045: the low byte of the handler address ($A04E) that starts the record of object type 0, action 1 (action table word at $A019). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7C6, $E7CC, $E7D2 and $E7D8 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A046-$A048), which that code reaches only after loading byte 0 through the same pointer, so $A045 was read. Its own read flag is also the dummy read after the RTS at $A044
    .addr B1A9_A04E             ; A045
    .byte $00,$01,$00,$00,$00,$00,$01
B1A9_A04E:
    LDA PadHeld                 ; A04E
    AND #$80                    ; A050
    BEQ B1A9_A058               ; A052
    JSR StepAimAngle            ; A054
    RTS                         ; A057
B1A9_A058:
    LDA #$10                    ; A058
    STA SndRequest              ; A05A
    JSR ConvertAngleToOffset    ; A05D
    LDA EVTXPosiL,X             ; A060
    STA NewObjX                 ; A063
    LDA EVTYPosiL,X             ; A066
    STA NewObjY                 ; A069
    JSR SpawnArrow              ; A06C
    LDA #$00                    ; A06F
    STA EVTAction,X             ; A071
    LDA EVTConvert,X            ; A074
    AND #$8F                    ; A077
    ORA #$A0                    ; A079
    STA EVTConvert,X            ; A07B
    RTS                         ; A07E
B1A9_A07F:
; data region $35207F-$35207F (table): bank 1A9 $A07F: the low byte of the first word ($A081, animation-set group 0) of object type 1's table, which the type table word at $A003 points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A080 by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A080 only as the second byte of this word); recordings read $A080, so the load before it read $A07F. Its own read flag is also the dummy read after the RTS at $A07E
    .addr B1A9_A081             ; A07F
B1A9_A081:
    .addr B1A9_A083             ; A081
B1A9_A083:
    .addr B1A9_A085             ; A083
B1A9_A085:
    .addr B1A9_A08E             ; A085
    .byte $00,$01,$80,$00,$00,$00,$02
B1A9_A08E:
    LDA #$00                    ; A08E
    STA ObjYHi,X                ; A090
    STA TargetAtBottom          ; A093
    LDA EVTYPosiL,X             ; A096
    CMP #$B0                    ; A099
    BCS B1A9_A09E               ; A09B
    RTS                         ; A09D
B1A9_A09E:
    LDA #$13                    ; A09E
    STA SndRequest              ; A0A0
    LDA #$01                    ; A0A3
    STA TargetAtBottom          ; A0A5
    LDA #$00                    ; A0A8
    STA PointsDigits            ; A0AA
    STA PointsDigits+1          ; A0AD
    STA PointsDigits+2          ; A0B0
    JSR DrawArrowPoints         ; A0B3
    INC ArrowsShot              ; A0B6
    LDA ArrowsShot              ; A0B9
    CMP #$08                    ; A0BC
    BEQ B1A9_A0C3               ; A0BE
    JSR DrawQuiverTile          ; A0C0
B1A9_A0C3:
    LDA #$01                    ; A0C3
    STA ArcherReady             ; A0C5
    LDA #$00                    ; A0C8
    STA AngleDigits             ; A0CA
    STA AngleDigits+1           ; A0CD
    STA AngleDigits+2           ; A0D0
    STA AngleDigits+3           ; A0D3
    JSR DrawAngleDigits         ; A0D6
    LDA ArrowStuck              ; A0D9
    BEQ B1A9_A0ED               ; A0DC
    LDA #$00                    ; A0DE
    STA ArrowStuck              ; A0E0
    TXA                         ; A0E3
    PHA                         ; A0E4
    LDX StuckArrowSlot          ; A0E5
    JSR ClearObject             ; A0E8
    PLA                         ; A0EB
    TAX                         ; A0EC
B1A9_A0ED:
    LDA #$00                    ; A0ED
    STA EVTYPosiL,X             ; A0EF
    STA ObjYHi,X                ; A0F2
    RTS                         ; A0F5
B1A9_A0F6:
; data region $3520F6-$3520F6 (table): bank 1A9 $A0F6: the low byte of the first word ($A0F8, animation-set group 0) of object type 2's table, which the type table word at $A005 points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A0F7 by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A0F7 only as the second byte of this word); recordings read $A0F7, so the load before it read $A0F6. Its own read flag is also the dummy read after the RTS at $A0F5
    .addr B1A9_A0F8             ; A0F6
B1A9_A0F8:
    .addr B1A9_A0FA             ; A0F8
B1A9_A0FA:
    .addr B1A9_A0FC             ; A0FA
B1A9_A0FC:
    .addr B1A9_A111             ; A0FC
    .byte $00,$01,$00
B1A9_A101:
    .byte $00
B1A9_A102:
    .byte $80,$03,$03
B1A9_A105:
    LDA #$00                    ; A105
    STA EVTXPosiL,X             ; A107
    STA ObjXHi,X                ; A10A
    JSR ClearObject             ; A10D
B1A9_A110:
    RTS                         ; A110
B1A9_A111:
    LDA EVTXPosiL,X             ; A111
    CMP #$F8                    ; A114
    BCS B1A9_A105               ; A116
    LDA ArrowStuck              ; A118
    BNE B1A9_A110               ; A11B
    LDA $5000                   ; A11D
    LDA WindDirection           ; A120
    AND #$01                    ; A123
    BNE B1A9_A13F               ; A125
    LDA WindStrength            ; A127
    BEQ B1A9_A13F               ; A12A
    EOR #$FF                    ; A12C
    CLC                         ; A12E
    ADC #$01                    ; A12F
    STA ObjAccelYFrac,X         ; A131
    LDA #$FF                    ; A134
    STA ObjAccelYLo,X           ; A136
    STA ObjAccelYHi,X           ; A139
    JMP B1A9_A14E               ; A13C
B1A9_A13F:
    LDA WindStrength            ; A13F
    LSR A                       ; A142
    STA ObjAccelYFrac,X         ; A143
    LDA #$00                    ; A146
    STA ObjAccelYLo,X           ; A148
    STA ObjAccelYHi,X           ; A14B
B1A9_A14E:
    LDA EVTXPosiL,X             ; A14E
    CMP #$EC                    ; A151
    BCC B1A9_A110               ; A153
    CMP #$F0                    ; A155
    BCS B1A9_A110               ; A157
    LDA EVTYPosiL,X             ; A159
    SEC                         ; A15C
    SBC EVTYPosiL               ; A15D
    BPL B1A9_A165               ; A160
    CLC                         ; A162
    ADC #$14                    ; A163
B1A9_A165:
    CMP #$15                    ; A165
    BCS B1A9_A110               ; A167
    STA HitDelta                ; A169
    LDA #$11                    ; A16C
    STA SndRequest              ; A16E
    LDA EVTYPosiL,X             ; A171
    CMP EVTYPosiL               ; A174
    BMI B1A9_A182               ; A177
    LDA HitDelta                ; A179
    CLC                         ; A17C
    ADC #$14                    ; A17D
    STA HitDelta                ; A17F
B1A9_A182:
    LDA HitDelta                ; A182
    STA HitPosition             ; A185
    LDA HitPosition             ; A188
    CLC                         ; A18B
    ADC #$A8                    ; A18C
    STA NewObjX                 ; A18E
    LDA #$38                    ; A191
    SEC                         ; A193
    SBC AimOffset               ; A194
    STA NewObjY                 ; A197
    JSR SpawnHitMarker          ; A19A
    JSR ScoreHitPosition        ; A19D
    JSR AddPointsToTryScore     ; A1A0
    LDA #$01                    ; A1A3
    STA ArrowStuck              ; A1A5
    TXA                         ; A1A8
    STA StuckArrowSlot          ; A1A9
    LDA #$00                    ; A1AC
    STA ObjSpeedXFrac,X         ; A1AE
    STA ObjSpeedXLo,X           ; A1B1
    STA ObjSpeedXHi,X           ; A1B4
    STA ObjAccelXFrac,X         ; A1B7
    STA ObjAccelXLo,X           ; A1BA
    STA ObjAccelXHi,X           ; A1BD
    STA ObjSpeedYFrac,X         ; A1C0
    STA ObjSpeedYLo,X           ; A1C3
    STA ObjSpeedYHi,X           ; A1C6
    STA ObjAccelYFrac,X         ; A1C9
    STA ObjAccelYLo,X           ; A1CC
    STA ObjAccelYHi,X           ; A1CF
    LDA ObjSpeedYFrac           ; A1D2
    STA ObjSpeedYFrac,X         ; A1D5
    LDA ObjSpeedYLo             ; A1D8
    STA ObjSpeedYLo,X           ; A1DB
    LDA ObjSpeedYHi             ; A1DE
    STA ObjSpeedYHi,X           ; A1E1
    RTS                         ; A1E4
B1A9_A1E5:
; data region $3521E5-$3521E5 (table): bank 1A9 $A1E5: the low byte of the first word ($A1E7, animation-set group 0) of object type 3's table, which the type table word at $A007 points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A1E6 by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A1E6 only as the second byte of this word); recordings read $A1E6, so the load before it read $A1E5. Its own read flag is also the dummy read after the RTS at $A1E4
    .addr B1A9_A1E7             ; A1E5
B1A9_A1E7:
    .addr B1A9_A1E9             ; A1E7
B1A9_A1E9:
    .addr B1A9_A1EB             ; A1E9
B1A9_A1EB:
    .addr B1A9_A1F5             ; A1EB
    .byte $20,$02,$00,$00,$00,$00,$04,$FF
B1A9_A1F5:
    LDA ArrowStuck              ; A1F5
    BEQ B1A9_A1FB               ; A1F8
    RTS                         ; A1FA
B1A9_A1FB:
    JSR ClearObject             ; A1FB
    RTS                         ; A1FE
B1A9_A1FF:
; data region $3521FF-$3521FF (table): bank 1A9 $A1FF: the low byte of the first word ($A201, animation-set group 0) of object type 4's table, which the type table word at $A009 points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A200 by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A200 only as the second byte of this word); recordings read $A200, so the load before it read $A1FF. Its own read flag is also the dummy read after the RTS at $A1FE
    .addr B1A9_A201             ; A1FF
B1A9_A201:
    .addr B1A9_A203             ; A201
B1A9_A203:
    .addr B1A9_A207             ; A203
    .addr B1A9_A224             ; A205
B1A9_A207:
    .addr B1A9_A216             ; A207
    .byte $20,$07,$00,$00,$00,$00,$07,$FF,$07,$FF,$07,$FF,$08
B1A9_A216:
    JSR CheckAnimLastTick       ; A216
    BNE B1A9_A223               ; A219
    LDA #$01                    ; A21B
    STA MessageDone             ; A21D
    JSR ClearObject             ; A220
B1A9_A223:
    RTS                         ; A223
B1A9_A224:
; data region $352224-$352224 (table): bank 1A9 $A224: the low byte of the handler address ($A22D) that starts the record of object type 4, action 1 (action table word at $A205). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7C6, $E7CC, $E7D2 and $E7D8 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A225-$A227), which that code reaches only after loading byte 0 through the same pointer, so $A224 was read. Its own read flag is also the dummy read after the RTS at $A223
    .addr B1A9_A22D             ; A224
    .byte $80,$01,$00,$00,$00,$00,$09
B1A9_A22D:
    LDA PauseState              ; A22D
    BNE B1A9_A235               ; A22F
    JSR ClearObject             ; A231
    RTS                         ; A234
B1A9_A235:
    LDA #$80                    ; A235
    STA EVTSpeed,X              ; A237
    LDA #$40                    ; A23A
    STA EVTDispY,X              ; A23C
    LDA #$78                    ; A23F
    STA EVTDispX,X              ; A241
    LDA ObjFrame,X              ; A244
    CMP #$FF                    ; A247
    BEQ B1A9_A24F               ; A249
    LDA #$80                    ; A24B
    STA PauseState              ; A24D
B1A9_A24F:
    RTS                         ; A24F
B1A9_A250:
; data region $352250-$352250 (table): bank 1A9 $A250: the low byte of the first word ($A252, animation-set group 0) of object type 5's table, which the type table word at $A00B points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A251 by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A251 only as the second byte of this word); recordings read $A251, so the load before it read $A250. Its own read flag is also the dummy read after the RTS at $A24F
    .addr B1A9_A252             ; A250
B1A9_A252:
    .addr B1A9_A254             ; A252
B1A9_A254:
    .addr B1A9_A256             ; A254
B1A9_A256:
    .addr B1A9_A260             ; A256
    .byte $20,$02,$00,$00,$00,$00,$05,$FF
B1A9_A260:
    LDA ArrowsShot              ; A260
    CMP #$08                    ; A263
    BEQ B1A9_A268               ; A265
    RTS                         ; A267
B1A9_A268:
    JSR ClearObject             ; A268
    RTS                         ; A26B
B1A9_A26C:
; data region $35226C-$35226C (table): bank 1A9 $A26C: the low byte of the first word ($A26E, animation-set group 0) of object type 6's table, which the type table word at $A00D points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A26D by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A26D only as the second byte of this word); recordings read $A26D, so the load before it read $A26C. Its own read flag is also the dummy read after the RTS at $A26B
    .addr B1A9_A26E             ; A26C
B1A9_A26E:
    .addr B1A9_A270             ; A26E
B1A9_A270:
    .addr B1A9_A276             ; A270
    .addr B1A9_A292             ; A272
    .addr B1A9_A2AE             ; A274
B1A9_A276:
    .addr B1A9_A284             ; A276
    .byte $10,$06,$00,$00,$00,$00,$0A,$0B,$0A,$0B,$0A,$0B
B1A9_A284:
    JSR CheckAnimLastTick       ; A284
    BNE B1A9_A291               ; A287
    LDA #$01                    ; A289
    STA ResultAnimDone          ; A28B
    JSR ClearObject             ; A28E
B1A9_A291:
    RTS                         ; A291
B1A9_A292:
; data region $352292-$352292 (table): bank 1A9 $A292: the low byte of the handler address ($A2A0) that starts the record of object type 6, action 1 (action table word at $A272). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7C6, $E7CC, $E7D2 and $E7D8 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A293-$A295), which that code reaches only after loading byte 0 through the same pointer, so $A292 was read. Its own read flag is also the dummy read after the RTS at $A291
    .addr B1A9_A2A0             ; A292
    .byte $10,$06,$00,$00,$00,$00,$0C,$0D,$0C,$0D,$0C,$0D
B1A9_A2A0:
    JSR CheckAnimLastTick       ; A2A0
    BNE B1A9_A2AD               ; A2A3
    LDA #$01                    ; A2A5
    STA ResultAnimDone          ; A2A7
    JSR ClearObject             ; A2AA
B1A9_A2AD:
    RTS                         ; A2AD
B1A9_A2AE:
; data region $3522AE-$3522AE (table): bank 1A9 $A2AE: the low byte of the handler address ($A2BC) that starts the record of object type 6, action 2 (action table word at $A274). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7C6, $E7CC, $E7D2 and $E7D8 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A2AF-$A2B1), which that code reaches only after loading byte 0 through the same pointer, so $A2AE was read. Its own read flag is also the dummy read after the RTS at $A2AD
    .addr B1A9_A2BC             ; A2AE
    .byte $10,$06,$00,$00,$00,$00,$0E,$0F,$0E,$0F,$0E,$0F
B1A9_A2BC:
    JSR CheckAnimLastTick       ; A2BC
    BNE B1A9_A2C9               ; A2BF
    LDA #$01                    ; A2C1
    STA ResultAnimDone          ; A2C3
    JSR ClearObject             ; A2C6
B1A9_A2C9:
    RTS                         ; A2C9
B1A9_A2CA:
; data region $3522CA-$3522CA (table): bank 1A9 $A2CA: the low byte of the first word ($A2CC, animation-set group 0) of object type 7's table, which the type table word at $A00F points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A2CB by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2CB only as the second byte of this word); recordings read $A2CB, so the load before it read $A2CA. Its own read flag is also the dummy read after the RTS at $A2C9
    .addr B1A9_A2CC             ; A2CA
B1A9_A2CC:
    .addr B1A9_A2CE             ; A2CC
B1A9_A2CE:
    .addr B1A9_A2D2             ; A2CE
    .addr B1A9_A2EE             ; A2D0
B1A9_A2D2:
    .addr B1A9_A2E0             ; A2D2
    .byte $20,$06,$00,$00,$00,$00,$10,$FF,$10,$FF,$10,$FF
B1A9_A2E0:
    JSR CheckAnimLastTick       ; A2E0
    BNE B1A9_A2ED               ; A2E3
    LDA #$01                    ; A2E5
    STA FinalResultDone         ; A2E7
    JSR ClearObject             ; A2EA
B1A9_A2ED:
    RTS                         ; A2ED
B1A9_A2EE:
; data region $3522EE-$3522EE (table): bank 1A9 $A2EE: the low byte of the handler address ($A2FC) that starts the record of object type 7, action 1 (action table word at $A2D0). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7C6, $E7CC, $E7D2 and $E7D8 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A2EF-$A2F1), which that code reaches only after loading byte 0 through the same pointer, so $A2EE was read. Its own read flag is also the dummy read after the RTS at $A2ED
    .addr B1A9_A2FC             ; A2EE
    .byte $20,$06,$00,$00,$00,$00,$11,$FF,$11,$FF,$11,$FF
B1A9_A2FC:
    JSR CheckAnimLastTick       ; A2FC
    BNE B1A9_A309               ; A2FF
    LDA #$01                    ; A301
    STA FinalResultDone         ; A303
    JSR ClearObject             ; A306
B1A9_A309:
    RTS                         ; A309
B1A9_A30A:
; data region $35230A-$35230A (table): bank 1A9 $A30A: the low byte of the first word ($A30C, animation-set group 0) of object type 8's table, which the type table word at $A011 points to. EVTCVTFun reads it by LDA ($02),Y at $E794 with Y = 0 and the high byte $A30B by LDA ($02),Y at $E799 with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A30B only as the second byte of this word); recordings read $A30B, so the load before it read $A30A. Its own read flag is also the dummy read after the RTS at $A309
    .addr B1A9_A30C             ; A30A
B1A9_A30C:
    .addr B1A9_A30E             ; A30C
B1A9_A30E:
    .addr B1A9_A310             ; A30E
B1A9_A310:
    .addr B1A9_A319             ; A310
    .byte $00,$01,$00,$00,$00,$00,$06
B1A9_A319:
    LDA TargetAtBottom          ; A319
    BNE B1A9_A31F               ; A31C
    RTS                         ; A31E
B1A9_A31F:
    JSR ClearObject             ; A31F
    RTS                         ; A322
StepAimAngle:
; adds 0.28 to the four angle digits $066C-$066F (10.00 at most), then DrawAngleDigits; called while A is held
    LDA AngleDigits+3           ; A323
    BNE DrawAngleDigits         ; A326
    LDA AngleDigits+2           ; A328
    CMP #$09                    ; A32B
    BNE B1A9_A350               ; A32D
    LDA AngleDigits+1           ; A32F
    CMP #$08                    ; A332
    BNE B1A9_A350               ; A334
    LDA AngleDigits             ; A336
    CMP #$00                    ; A339
    BNE B1A9_A350               ; A33B
    LDA #$01                    ; A33D
    STA AngleDigits+3           ; A33F
    LDA #$00                    ; A342
    STA AngleDigits             ; A344
    STA AngleDigits+1           ; A347
    STA AngleDigits+2           ; A34A
    JMP DrawAngleDigits         ; A34D
B1A9_A350:
    LDA AngleDigits             ; A350
    CLC                         ; A353
    ADC #$08                    ; A354
    STA AngleDigits             ; A356
    LDA AngleDigits             ; A359
    CMP #$0A                    ; A35C
    BCC B1A9_A36C               ; A35E
    LDA AngleDigits             ; A360
    SEC                         ; A363
    SBC #$0A                    ; A364
    STA AngleDigits             ; A366
    INC AngleDigits+1           ; A369
B1A9_A36C:
    INC AngleDigits+1           ; A36C
    INC AngleDigits+1           ; A36F
    LDA AngleDigits+1           ; A372
    CMP #$0A                    ; A375
    BCC DrawAngleDigits         ; A377
    LDA AngleDigits+1           ; A379
    SEC                         ; A37C
    SBC #$0A                    ; A37D
    STA AngleDigits+1           ; A37F
    INC AngleDigits+2           ; A382
    LDA AngleDigits+2           ; A385
    CMP #$0A                    ; A388
    BCC DrawAngleDigits         ; A38A
    LDA #$00                    ; A38C
    STA AngleDigits+2           ; A38E
    INC AngleDigits+3           ; A391
DrawAngleDigits:
; the four angle digits $066C-$066F through QueueDigitTiles
    LDA #$06                    ; A394
    STA $01                     ; A396
    LDA #$6C                    ; A398
    STA $00                     ; A39A
    LDA #>B1A9_A511             ; A39C
    STA $05                     ; A39E
    LDA #<B1A9_A511             ; A3A0
    STA $04                     ; A3A2
    LDA #$04                    ; A3A4
    STA $06                     ; A3A6
    JSR QueueDigitTiles         ; A3A8
    RTS                         ; A3AB
ConvertAngleToOffset:
; angle digits $066F/$066E/$066D as a number, times 10, divided by 25 (Divide32by16) into $057B
    LDA AngleDigits+3           ; A3AC
    STA $00                     ; A3AF
    LDA #$64                    ; A3B1
    STA $01                     ; A3B3
    JSR Multiply8x8             ; A3B5
    LDA $02                     ; A3B8
    STA AimOffset               ; A3BA
    LDA AngleDigits+2           ; A3BD
    STA $00                     ; A3C0
    LDA #$0A                    ; A3C2
    STA $01                     ; A3C4
    JSR Multiply8x8             ; A3C6
    LDA $02                     ; A3C9
    CLC                         ; A3CB
    ADC AimOffset               ; A3CC
    STA AimOffset               ; A3CF
    LDA AimOffset               ; A3D2
    CLC                         ; A3D5
    ADC AngleDigits+1           ; A3D6
    STA AimOffset               ; A3D9
    STA $00                     ; A3DC
    LDA #$0A                    ; A3DE
    STA $01                     ; A3E0
    JSR Multiply8x8             ; A3E2
    LDA $02                     ; A3E5
    STA $00                     ; A3E7
    LDA $03                     ; A3E9
    STA $01                     ; A3EB
    LDA #$00                    ; A3ED
    STA $02                     ; A3EF
    STA $03                     ; A3F1
    LDA #$19                    ; A3F3
    STA $04                     ; A3F5
    LDA #$00                    ; A3F7
    STA $05                     ; A3F9
    JSR Divide32by16            ; A3FB
    LDA $00                     ; A3FE
    STA AimOffset               ; A400
    RTS                         ; A403
ScoreHitPosition:
; distance of the hit ($057A/$057B) from 20 on both axes, halved, the larger picks the points digits $0674-$0676 from a table; then DrawArrowPoints
    LDA HitPosition             ; A404
    SEC                         ; A407
    SBC #$14                    ; A408
    STA HitPosition             ; A40A
    LDA HitPosition             ; A40D
    BPL B1A9_A41A               ; A410
    EOR #$FF                    ; A412
    CLC                         ; A414
    ADC #$01                    ; A415
    STA HitPosition             ; A417
B1A9_A41A:
    LDA AimOffset               ; A41A
    SEC                         ; A41D
    SBC #$14                    ; A41E
    STA AimOffset               ; A420
    LDA AimOffset               ; A423
    BPL B1A9_A430               ; A426
    EOR #$FF                    ; A428
    CLC                         ; A42A
    ADC #$01                    ; A42B
    STA AimOffset               ; A42D
B1A9_A430:
    LSR HitPosition             ; A430
    LSR AimOffset               ; A433
    LDA HitPosition             ; A436
    CMP AimOffset               ; A439
    BCS B1A9_A441               ; A43C
    LDA AimOffset               ; A43E
B1A9_A441:
    STA HitDelta                ; A441
    ASL A                       ; A444
    CLC                         ; A445
    ADC HitDelta                ; A446
    TAY                         ; A449
    LDA B1A9_A4F2,Y             ; A44A
    STA PointsDigits            ; A44D
    LDA B1A9_A4F1,Y             ; A450
    STA PointsDigits+1          ; A453
    LDA B1A9_A4F0,Y             ; A456
    STA PointsDigits+2          ; A459
    TYA                         ; A45C
    BNE DrawArrowPoints         ; A45D
    LDA #$BC                    ; A45F
    STA NewObjX                 ; A461
    LDA #$80                    ; A464
    STA NewObjY                 ; A466
    JSR SpawnType8Object        ; A469
DrawArrowPoints:
; three digits $0674-$0676 through QueueDigitTiles
    LDA #$06                    ; A46C
    STA $01                     ; A46E
    LDA #$74                    ; A470
    STA $00                     ; A472
    LDA #>B1A9_A4EA             ; A474
    STA $05                     ; A476
    LDA #<B1A9_A4EA             ; A478
    STA $04                     ; A47A
    LDA #$03                    ; A47C
    STA $06                     ; A47E
    JSR QueueDigitTiles         ; A480
    RTS                         ; A483
AddPointsToTryScore:
; adds the digits $0674.. to the try score digits $067D-$0680 with decimal carry, then DrawTryScore
    LDY #$00                    ; A484
B1A9_A486:
    LDA TryScoreDigits,Y        ; A486
    CLC                         ; A489
    ADC PointsDigits,Y          ; A48A
    STA TryScoreDigits,Y        ; A48D
    CMP #$0A                    ; A490
    BCC B1A9_A4A5               ; A492
    SEC                         ; A494
    SBC #$0A                    ; A495
    STA TryScoreDigits,Y        ; A497
    INY                         ; A49A
    LDA TryScoreDigits,Y        ; A49B
    CLC                         ; A49E
    ADC #$01                    ; A49F
    STA TryScoreDigits,Y        ; A4A1
    DEY                         ; A4A4
B1A9_A4A5:
    INY                         ; A4A5
    CPY #$04                    ; A4A6
    BEQ DrawTryScore            ; A4A8
    JMP B1A9_A486               ; A4AA
DrawTryScore:
; four digits $067D-$0680 at the row of try $0580 through QueueDigitTiles
    LDA #$06                    ; A4AD
    STA $01                     ; A4AF
    LDA #$7D                    ; A4B1
    STA $00                     ; A4B3
    LDA TryNumber               ; A4B5
    ASL A                       ; A4B8
    TAY                         ; A4B9
    LDA B1A9_A4CC,Y             ; A4BA
    STA $04                     ; A4BD
    LDA B1A9_A4CC+1,Y           ; A4BF
    STA $05                     ; A4C2
    LDA #$04                    ; A4C4
    STA $06                     ; A4C6
    JSR QueueDigitTiles         ; A4C8
    RTS                         ; A4CB
B1A9_A4CC:
; data region $3524CC-$3524CC (table): bank 1A9 $A4CC: the low byte of entry 0 of the try row table (3 words), read by LDA $A4CC,Y at $A4BA in DrawTryScore with Y = 2 x TryNumber $0580 (ASL A / TAY at $A4B8). Recordings read its high byte $A4CD, which only LDA $A4CD,Y at $A4BF with Y = 0 reaches (Y is even), so the load before it read $A4CC. Its own read flag is also the dummy read after the RTS at $A4CB
    .addr B1A9_A4D2             ; A4CC
    .addr B1A9_A4DA             ; A4CE
    .addr B1A9_A4E2             ; A4D0
B1A9_A4D2:
    .byte $74,$06,$72,$06,$70,$06,$6E,$06
B1A9_A4DA:
    .byte $B4,$06,$B2,$06,$B0,$06,$AE,$06
B1A9_A4E2:
    .byte $F4,$06,$F2,$06,$F0,$06,$EE,$06
B1A9_A4EA:
    .byte $F2,$04,$F0,$04,$EE,$04
B1A9_A4F0:
    .byte $06
B1A9_A4F1:
    .byte $00
B1A9_A4F2:
    .byte $00,$03,$05,$00,$03,$00,$00,$02,$05,$00,$02,$00,$00,$01,$05,$00
    .byte $01,$00,$00,$00,$05,$00,$00,$04,$00,$00,$03,$00,$00,$02,$00
B1A9_A511:
    .byte $E2,$00,$E0,$00,$DC,$00,$DA,$00
DispatchGameState:
; jump-table target of StateMajor4: JumpTableA on the low nibble of StateMajor to State40-State4A
    LDA StateMajor              ; A519
    AND #$0F                    ; A51B
    JSR JumpTableA              ; A51D
    .word State40               ; A520
    .word State41               ; A522
    .word State42               ; A524
    .word State43               ; A526
    .word State44               ; A528
    .word State45               ; A52A
    .word State46               ; A52C
    .word State47               ; A52E
    .word State48               ; A530
    .word State49               ; A532
    .word State4A               ; A534
State40:
    JSR ClearAllObjects         ; A536
    LDA #$88                    ; A539
    STA PPUCTRL_Shadow          ; A53B
    LDA PPUMASK_Shadow          ; A53D
    ORA #$1E                    ; A53F
    STA PPUMASK_Shadow          ; A541
    LDA #$40                    ; A543
    STA Reg2010_Shadow          ; A545
    LDA #$00                    ; A547
    STA CameraY                 ; A549
    STA CameraY+1               ; A54B
    STA CameraX                 ; A54D
    STA CameraX+1               ; A54F
    LDA #$00                    ; A551
    STA StageStartNametable     ; A553
    LDA #$00                    ; A555
    STA StageStartScrollY       ; A557
    STA StageStartScrollX       ; A559
    LDA #$00                    ; A55B
    STA StageNumber             ; A55D
    JSR LoadStage               ; A55F
    LDA #$00                    ; A562
    STA RoundNumber             ; A564
    STA RoundSetupStep          ; A567
    LDA #$03                    ; A56A
    STA WindDirection           ; A56C
    LDA #$00                    ; A56F
    STA SndRequest              ; A571
    LDA #$41                    ; A574
    JSR SetStateMajor           ; A576
    RTS                         ; A579
State41:
    INC RoundSetupStep          ; A57A
    LDA RoundSetupStep          ; A57D
    CMP #$01                    ; A580
    BEQ B1A9_A58C               ; A582
    CMP #$02                    ; A584
    BEQ B1A9_A590               ; A586
    CMP #$03                    ; A588
    BEQ B1A9_A594               ; A58A
B1A9_A58C:
    JSR ResetTryScores          ; A58C
    RTS                         ; A58F
B1A9_A590:
    JSR QueueBlockAt00CA        ; A590
    RTS                         ; A593
B1A9_A594:
    LDA #$00                    ; A594
    STA TryNumber               ; A596
    STA RoundQualified          ; A599
    LDA RoundNumber             ; A59C
    CMP #$07                    ; A59F
    BNE B1A9_A5AC               ; A5A1
    JSR DrawRound7Block         ; A5A3
    LDA #$4A                    ; A5A6
    JSR SetStateMajor           ; A5A8
    RTS                         ; A5AB
B1A9_A5AC:
    JSR DrawRoundBlock          ; A5AC
    LDA #$00                    ; A5AF
    STA MessageAnimSet          ; A5B1
    JSR SpawnMessageObject      ; A5B4
    LDA #$42                    ; A5B7
    JSR SetStateMajor           ; A5B9
    RTS                         ; A5BC
State42:
    LDA MessageDone             ; A5BD
    BEQ B1A9_A5EA               ; A5C0
    LDA #$00                    ; A5C2
    STA MessageDone             ; A5C4
    LDA RoundNumber             ; A5C7
    PHA                         ; A5CA
    LDA #$07                    ; A5CB
    STA RoundNumber             ; A5CD
    JSR DrawRoundBlock          ; A5D0
    PLA                         ; A5D3
    STA RoundNumber             ; A5D4
    JSR DrawQualifyScore        ; A5D7
    LDA #$00                    ; A5DA
    STA WindTimer               ; A5DC
    STA WindStrength            ; A5DF
    STA WindStarted             ; A5E2
    LDA #$43                    ; A5E5
    JSR SetStateMajor           ; A5E7
B1A9_A5EA:
    RTS                         ; A5EA
State43:
    INC WindTimer               ; A5EB
    LDA WindTimer               ; A5EE
    CMP #$06                    ; A5F1
    BNE B1A9_A602               ; A5F3
    LDA #$00                    ; A5F5
    STA WindTimer               ; A5F7
    LDA #$01                    ; A5FA
    STA WindStarted             ; A5FC
    JSR StepWind                ; A5FF
B1A9_A602:
    LDA WindStarted             ; A602
    BEQ B1A9_A60D               ; A605
    LDA PadHeld                 ; A607
    AND #$40                    ; A609
    BNE B1A9_A60E               ; A60B
B1A9_A60D:
    RTS                         ; A60D
B1A9_A60E:
    JSR ClearTryTables          ; A60E
    LDA #$44                    ; A611
    JSR SetStateMajor           ; A613
    RTS                         ; A616
State44:
    LDA #$00                    ; A617
    STA ArrowsShot              ; A619
    STA ResultAnimDone          ; A61C
    STA TryScoreDigits          ; A61F
    STA TryScoreDigits+1        ; A622
    STA TryScoreDigits+2        ; A625
    STA TryScoreDigits+3        ; A628
    JSR DrawQuiverTile          ; A62B
    LDA #$01                    ; A62E
    STA ArcherReady             ; A630
    LDA TryNumber               ; A633
    ASL A                       ; A636
    TAY                         ; A637
    LDA B1A9_AAF3,Y             ; A638
    STA NewObjX                 ; A63B
    LDA B1A9_AAF4,Y             ; A63E
    STA NewObjY                 ; A641
    JSR SpawnTryPointer         ; A644
    JSR SpawnArcher             ; A647
    JSR SpawnTarget             ; A64A
    LDA #$45                    ; A64D
    JSR SetStateMajor           ; A64F
    RTS                         ; A652
State45:
    JSR HandlePause             ; A653
    LDA ArrowsShot              ; A656
    CMP #$08                    ; A659
    BEQ B1A9_A65E               ; A65B
    RTS                         ; A65D
B1A9_A65E:
    JSR StoreTryScore           ; A65E
    LDA RoundQualified          ; A661
    BNE B1A9_A66C               ; A664
    LDA TryQualified            ; A666
    STA RoundQualified          ; A669
B1A9_A66C:
    JSR ClearAllObjects         ; A66C
    LDA #$00                    ; A66F
    STA MessageAnimSet          ; A671
    LDA TryQualified            ; A674
    BNE B1A9_A67E               ; A677
    LDA #$01                    ; A679
    STA MessageAnimSet          ; A67B
B1A9_A67E:
    INC TryNumber               ; A67E
    LDA TryNumber               ; A681
    CMP #$03                    ; A684
    BEQ B1A9_A694               ; A686
    JSR SpawnTryResultObject    ; A688
    JSR QueueBlockAt00CA        ; A68B
    LDA #$46                    ; A68E
    JSR SetStateMajor           ; A690
    RTS                         ; A693
B1A9_A694:
    LDA RoundQualified          ; A694
    BNE B1A9_A69E               ; A697
    LDA #$02                    ; A699
    STA MessageAnimSet          ; A69B
B1A9_A69E:
    JSR SpawnTryResultObject    ; A69E
    LDA #$47                    ; A6A1
    JSR SetStateMajor           ; A6A3
    RTS                         ; A6A6
State46:
    LDA ResultAnimDone          ; A6A7
    BNE B1A9_A6AD               ; A6AA
    RTS                         ; A6AC
B1A9_A6AD:
    LDA #$00                    ; A6AD
    STA ResultAnimDone          ; A6AF
    LDA #$44                    ; A6B2
    JSR SetStateMajor           ; A6B4
    RTS                         ; A6B7
State47:
    LDA ResultAnimDone          ; A6B8
    BNE B1A9_A6BE               ; A6BB
    RTS                         ; A6BD
B1A9_A6BE:
    LDA #$00                    ; A6BE
    STA ResultAnimDone          ; A6C0
    LDA #$00                    ; A6C3
    STA MessageAnimSet          ; A6C5
    LDA RoundQualified          ; A6C8
    BNE B1A9_A6D2               ; A6CB
    LDA #$01                    ; A6CD
    STA MessageAnimSet          ; A6CF
B1A9_A6D2:
    JSR FindBestTry             ; A6D2
    JSR DrawBestTryScore        ; A6D5
    JSR AddBestTryToTotal       ; A6D8
    LDA #$00                    ; A6DB
    STA FinalDelay              ; A6DD
    LDA #$48                    ; A6E0
    JSR SetStateMajor           ; A6E2
    RTS                         ; A6E5
State48:
    INC FinalDelay              ; A6E6
    LDA FinalDelay              ; A6E9
    CMP #$F0                    ; A6EC
    BEQ B1A9_A6F1               ; A6EE
    RTS                         ; A6F0
B1A9_A6F1:
    LDA RoundNumber             ; A6F1
    PHA                         ; A6F4
    LDA #$07                    ; A6F5
    STA RoundNumber             ; A6F7
    JSR DrawRoundBlock          ; A6FA
    PLA                         ; A6FD
    STA RoundNumber             ; A6FE
    JSR SpawnFinalResultObject  ; A701
    LDA #$49                    ; A704
    JSR SetStateMajor           ; A706
    RTS                         ; A709
State49:
    LDA FinalResultDone         ; A70A
    BNE B1A9_A710               ; A70D
    RTS                         ; A70F
B1A9_A710:
    LDA RoundQualified          ; A710
    BEQ B1A9_A729               ; A713
    INC RoundNumber             ; A715
    LDA #$00                    ; A718
    STA FinalResultDone         ; A71A
    STA RoundQualified          ; A71D
    STA RoundSetupStep          ; A720
    LDA #$41                    ; A723
    JSR SetStateMajor           ; A725
    RTS                         ; A728
B1A9_A729:
    JMP ReturnToMenu            ; A729
; data region $35272C-$35272C (unused): a lone RTS after JMP ReturnToMenu at $A729: no branch, call or word reaches $A72C
    .byte $60
State4A:
    LDA PadPressed              ; A72D
    AND #$10                    ; A72F
    BNE B1A9_A734               ; A731
    RTS                         ; A733
B1A9_A734:
    JMP ReturnToMenu            ; A734
SpawnArcher:
; object type 0 at X $20, Y $60 in slots 1-11; its handler steps the angle while A is held and spawns the arrow on release
    LDA #$00                    ; A737
    STA SpawnType               ; A739
    LDA #$0A                    ; A73C
    STA SpawnSpriteAttr         ; A73E
    LDA #$00                    ; A741
    STA SpawnHitClass           ; A743
    LDA #$00                    ; A746
    STA SpawnAction             ; A748
    LDA #$20                    ; A74B
    STA SpawnX                  ; A74D
    LDA #$60                    ; A750
    STA SpawnY                  ; A752
    LDA #$00                    ; A755
    STA SpawnXHi                ; A757
    STA SpawnYHi                ; A75A
    LDA #$00                    ; A75D
    STA SpawnAnimSet            ; A75F
    LDA #$00                    ; A762
    STA SpawnAngle              ; A764
    LDA #$00                    ; A767
    STA SpawnFlags              ; A769
    LDA #$FF                    ; A76C
    STA SpawnHealth             ; A76E
    LDA #$00                    ; A771
    STA SpawnDamage             ; A773
    LDA #$02                    ; A776
    STA SpawnProBank            ; A778
    LDA #$06                    ; A77B
    STA SpawnFrameBank          ; A77D
    LDA #$00                    ; A780
    STA SpawnByte15             ; A782
    LDA #$02                    ; A785
    STA $04                     ; A787
    LDA #$0C                    ; A789
    STA $05                     ; A78B
    JSR SpawnObjectSlots1to11   ; A78D
    RTS                         ; A790
SpawnTarget:
; object type 1 at X $EC into slot 0; arrows are tested against slot 0's Y when they reach X $EC-$EF
    LDA #$01                    ; A791
    STA SpawnType               ; A793
    LDA #$0A                    ; A796
    STA SpawnSpriteAttr         ; A798
    LDA #$01                    ; A79B
    STA SpawnHitClass           ; A79D
    LDA #$00                    ; A7A0
    STA SpawnAction             ; A7A2
    LDA #$EC                    ; A7A5
    STA SpawnX                  ; A7A7
    LDA #$00                    ; A7AA
    STA SpawnY                  ; A7AC
    LDA #$00                    ; A7AF
    STA SpawnXHi                ; A7B1
    STA SpawnYHi                ; A7B4
    LDA #$00                    ; A7B7
    STA SpawnAnimSet            ; A7B9
    LDA #$00                    ; A7BC
    STA SpawnAngle              ; A7BE
    LDA #$00                    ; A7C1
    STA SpawnFlags              ; A7C3
    LDA #$FF                    ; A7C6
    STA SpawnHealth             ; A7C8
    LDA #$00                    ; A7CB
    STA SpawnDamage             ; A7CD
    LDA #$02                    ; A7D0
    STA SpawnProBank            ; A7D2
    LDA #$06                    ; A7D5
    STA SpawnFrameBank          ; A7D7
    LDA #$00                    ; A7DA
    STA SpawnByte15             ; A7DC
    LDA #$02                    ; A7DF
    STA $04                     ; A7E1
    LDA #$0C                    ; A7E3
    STA $05                     ; A7E5
    JSR SpawnObjectSlot0        ; A7E7
    RTS                         ; A7EA
SpawnArrow:
; object type 2 at $0574/$0575 (the archer's position) in slots 1-11
    LDA #$02                    ; A7EB
    STA SpawnType               ; A7ED
    LDA #$0A                    ; A7F0
    STA SpawnSpriteAttr         ; A7F2
    LDA #$02                    ; A7F5
    STA SpawnHitClass           ; A7F7
    LDA #$00                    ; A7FA
    STA SpawnAction             ; A7FC
    LDA NewObjY                 ; A7FF
    STA SpawnY                  ; A802
    LDA NewObjX                 ; A805
    STA SpawnX                  ; A808
    LDA #$00                    ; A80B
    STA SpawnXHi                ; A80D
    STA SpawnYHi                ; A810
    LDA #$00                    ; A813
    STA SpawnAnimSet            ; A815
    LDA #$00                    ; A818
    STA SpawnAngle              ; A81A
    LDA #$00                    ; A81D
    STA SpawnFlags              ; A81F
    LDA #$FF                    ; A822
    STA SpawnHealth             ; A824
    LDA #$00                    ; A827
    STA SpawnDamage             ; A829
    LDA #$02                    ; A82C
    STA SpawnProBank            ; A82E
    LDA #$06                    ; A831
    STA SpawnFrameBank          ; A833
    LDA #$00                    ; A836
    STA SpawnByte15             ; A838
    LDA #$02                    ; A83B
    STA $04                     ; A83D
    LDA #$0C                    ; A83F
    STA $05                     ; A841
    JSR SpawnObjectSlots1to11   ; A843
    RTS                         ; A846
SpawnHitMarker:
; object type 3 at $0574/$0575 (X $A8 + hit offset, Y $38 - $057B) in slots 1-11, after an arrow hits
    LDA #$03                    ; A847
    STA SpawnType               ; A849
    LDA #$0A                    ; A84C
    STA SpawnSpriteAttr         ; A84E
    LDA #$00                    ; A851
    STA SpawnHitClass           ; A853
    LDA #$00                    ; A856
    STA SpawnAction             ; A858
    LDA NewObjY                 ; A85B
    STA SpawnY                  ; A85E
    LDA NewObjX                 ; A861
    STA SpawnX                  ; A864
    LDA #$00                    ; A867
    STA SpawnXHi                ; A869
    STA SpawnYHi                ; A86C
    LDA #$00                    ; A86F
    STA SpawnAnimSet            ; A871
    LDA #$00                    ; A874
    STA SpawnAngle              ; A876
    LDA #$00                    ; A879
    STA SpawnFlags              ; A87B
    LDA #$FF                    ; A87E
    STA SpawnHealth             ; A880
    LDA #$00                    ; A883
    STA SpawnDamage             ; A885
    LDA #$02                    ; A888
    STA SpawnProBank            ; A88A
    LDA #$06                    ; A88D
    STA SpawnFrameBank          ; A88F
    LDA #$00                    ; A892
    STA SpawnByte15             ; A894
    LDA #$02                    ; A897
    STA $04                     ; A899
    LDA #$0C                    ; A89B
    STA $05                     ; A89D
    JSR SpawnObjectSlots1to11   ; A89F
    RTS                         ; A8A2
SpawnMessageObject:
; object type 4 at X $7C, Y $60 with animation set $057F (0 at round start, 1 from HandlePause)
    LDA #$04                    ; A8A3
    STA SpawnType               ; A8A5
    LDA #$2A                    ; A8A8
    STA SpawnSpriteAttr         ; A8AA
    LDA #$00                    ; A8AD
    STA SpawnHitClass           ; A8AF
    LDA MessageAnimSet          ; A8B2
    STA SpawnAction             ; A8B5
    LDA #$60                    ; A8B8
    STA SpawnY                  ; A8BA
    LDA #$7C                    ; A8BD
    STA SpawnX                  ; A8BF
    LDA #$00                    ; A8C2
    STA SpawnXHi                ; A8C4
    STA SpawnYHi                ; A8C7
    LDA #$00                    ; A8CA
    STA SpawnAnimSet            ; A8CC
    LDA #$00                    ; A8CF
    STA SpawnAngle              ; A8D1
    LDA #$00                    ; A8D4
    STA SpawnFlags              ; A8D6
    LDA #$FF                    ; A8D9
    STA SpawnHealth             ; A8DB
    LDA #$00                    ; A8DE
    STA SpawnDamage             ; A8E0
    LDA #$02                    ; A8E3
    STA SpawnProBank            ; A8E5
    LDA #$06                    ; A8E8
    STA SpawnFrameBank          ; A8EA
    LDA #$00                    ; A8ED
    STA SpawnByte15             ; A8EF
    LDA #$02                    ; A8F2
    STA $04                     ; A8F4
    LDA #$0C                    ; A8F6
    STA $05                     ; A8F8
    JSR SpawnObjectSlots1to11   ; A8FA
    RTS                         ; A8FD
SpawnType8Object:
; object type 8 at $0574/$0575 (X $80, Y $BC) in slots 1-11; spawned when the hit's points-table index is 0
    LDA #$08                    ; A8FE
    STA SpawnType               ; A900
    LDA #$0A                    ; A903
    STA SpawnSpriteAttr         ; A905
    LDA #$00                    ; A908
    STA SpawnHitClass           ; A90A
    LDA #$00                    ; A90D
    STA SpawnAction             ; A90F
    LDA NewObjY                 ; A912
    STA SpawnY                  ; A915
    LDA NewObjX                 ; A918
    STA SpawnX                  ; A91B
    LDA #$00                    ; A91E
    STA SpawnXHi                ; A920
    STA SpawnYHi                ; A923
    LDA #$00                    ; A926
    STA SpawnAnimSet            ; A928
    LDA #$00                    ; A92B
    STA SpawnAngle              ; A92D
    LDA #$00                    ; A930
    STA SpawnFlags              ; A932
    LDA #$FF                    ; A935
    STA SpawnHealth             ; A937
    LDA #$00                    ; A93A
    STA SpawnDamage             ; A93C
    LDA #$02                    ; A93F
    STA SpawnProBank            ; A941
    LDA #$06                    ; A944
    STA SpawnFrameBank          ; A946
    LDA #$00                    ; A949
    STA SpawnByte15             ; A94B
    LDA #$02                    ; A94E
    STA $04                     ; A950
    LDA #$0C                    ; A952
    STA $05                     ; A954
    JSR SpawnObjectSlots1to11   ; A956
    RTS                         ; A959
SpawnTryPointer:
; object type 5 at the position of try $0580 (X $E0, Y $CC/$D4/$DC from a table); its handler frees it after 8 arrows
    LDA #$05                    ; A95A
    STA SpawnType               ; A95C
    LDA #$0A                    ; A95F
    STA SpawnSpriteAttr         ; A961
    LDA #$00                    ; A964
    STA SpawnHitClass           ; A966
    LDA #$00                    ; A969
    STA SpawnAction             ; A96B
    LDA NewObjY                 ; A96E
    STA SpawnY                  ; A971
    LDA NewObjX                 ; A974
    STA SpawnX                  ; A977
    LDA #$00                    ; A97A
    STA SpawnXHi                ; A97C
    STA SpawnYHi                ; A97F
    LDA #$00                    ; A982
    STA SpawnAnimSet            ; A984
    LDA #$00                    ; A987
    STA SpawnAngle              ; A989
    LDA #$00                    ; A98C
    STA SpawnFlags              ; A98E
    LDA #$FF                    ; A991
    STA SpawnHealth             ; A993
    LDA #$00                    ; A996
    STA SpawnDamage             ; A998
    LDA #$02                    ; A99B
    STA SpawnProBank            ; A99D
    LDA #$06                    ; A9A0
    STA SpawnFrameBank          ; A9A2
    LDA #$00                    ; A9A5
    STA SpawnByte15             ; A9A7
    LDA #$02                    ; A9AA
    STA $04                     ; A9AC
    LDA #$0C                    ; A9AE
    STA $05                     ; A9B0
    JSR SpawnObjectSlots1to11   ; A9B2
    RTS                         ; A9B5
SpawnTryResultObject:
; object type 6 at X $30, Y $90 with animation set $057F (0 if the try reached the qualify score)
    LDA #$06                    ; A9B6
    STA SpawnType               ; A9B8
    LDA #$4A                    ; A9BB
    STA SpawnSpriteAttr         ; A9BD
    LDA #$00                    ; A9C0
    STA SpawnHitClass           ; A9C2
    LDA MessageAnimSet          ; A9C5
    STA SpawnAction             ; A9C8
    LDA #$90                    ; A9CB
    STA SpawnY                  ; A9CD
    LDA #$30                    ; A9D0
    STA SpawnX                  ; A9D2
    LDA #$00                    ; A9D5
    STA SpawnXHi                ; A9D7
    STA SpawnYHi                ; A9DA
    LDA #$00                    ; A9DD
    STA SpawnAnimSet            ; A9DF
    LDA #$00                    ; A9E2
    STA SpawnAngle              ; A9E4
    LDA #$00                    ; A9E7
    STA SpawnFlags              ; A9E9
    LDA #$FF                    ; A9EC
    STA SpawnHealth             ; A9EE
    LDA #$00                    ; A9F1
    STA SpawnDamage             ; A9F3
    LDA #$02                    ; A9F6
    STA SpawnProBank            ; A9F8
    LDA #$06                    ; A9FB
    STA SpawnFrameBank          ; A9FD
    LDA #$00                    ; AA00
    STA SpawnByte15             ; AA02
    LDA #$02                    ; AA05
    STA $04                     ; AA07
    LDA #$0C                    ; AA09
    STA $05                     ; AA0B
    JSR SpawnObjectSlots1to11   ; AA0D
    RTS                         ; AA10
SpawnFinalResultObject:
; object type 7 at X $80, Y $60 with animation set $057F, after the third try
    LDA #$07                    ; AA11
    STA SpawnType               ; AA13
    LDA #$6A                    ; AA16
    STA SpawnSpriteAttr         ; AA18
    LDA #$00                    ; AA1B
    STA SpawnHitClass           ; AA1D
    LDA MessageAnimSet          ; AA20
    STA SpawnAction             ; AA23
    LDA #$60                    ; AA26
    STA SpawnY                  ; AA28
    LDA #$80                    ; AA2B
    STA SpawnX                  ; AA2D
    LDA #$00                    ; AA30
    STA SpawnXHi                ; AA32
    STA SpawnYHi                ; AA35
    LDA #$00                    ; AA38
    STA SpawnAnimSet            ; AA3A
    LDA #$00                    ; AA3D
    STA SpawnAngle              ; AA3F
    LDA #$00                    ; AA42
    STA SpawnFlags              ; AA44
    LDA #$FF                    ; AA47
    STA SpawnHealth             ; AA49
    LDA #$00                    ; AA4C
    STA SpawnDamage             ; AA4E
    LDA #$02                    ; AA51
    STA SpawnProBank            ; AA53
    LDA #$06                    ; AA56
    STA SpawnFrameBank          ; AA58
    LDA #$00                    ; AA5B
    STA SpawnByte15             ; AA5D
    LDA #$02                    ; AA60
    STA $04                     ; AA62
    LDA #$0C                    ; AA64
    STA $05                     ; AA66
    JSR SpawnObjectSlots1to11   ; AA68
    RTS                         ; AA6B
StepWind:
; toggles the wind direction $0578, steps the strength $0579 (0-7) and queues the arrow and digit tiles
    LDA WindDirection           ; AA6C
    EOR #$01                    ; AA6F
    STA WindDirection           ; AA71
    INC WindStrength            ; AA74
    LDA WindStrength            ; AA77
    CMP #$08                    ; AA7A
    BCC B1A9_AA83               ; AA7C
    LDA #$00                    ; AA7E
    STA WindStrength            ; AA80
B1A9_AA83:
    LDA WindDirection           ; AA83
    ASL A                       ; AA86
    CLC                         ; AA87
    ADC #$40                    ; AA88
    STA $04                     ; AA8A
    LDA #$08                    ; AA8C
    STA $05                     ; AA8E
    LDA #$DC                    ; AA90
    STA $02                     ; AA92
    LDA #$04                    ; AA94
    STA $03                     ; AA96
    LDA #$01                    ; AA98
    STA $06                     ; AA9A
    STA $07                     ; AA9C
    JSR QueueScreenBlockX2      ; AA9E
    LDA WindStrength            ; AAA1
    ASL A                       ; AAA4
    STA $04                     ; AAA5
    LDA #$08                    ; AAA7
    STA $05                     ; AAA9
    LDA #$DE                    ; AAAB
    STA $02                     ; AAAD
    LDA #$04                    ; AAAF
    STA $03                     ; AAB1
    LDA #$01                    ; AAB3
    STA $06                     ; AAB5
    STA $07                     ; AAB7
    JSR QueueScreenBlockX2      ; AAB9
    RTS                         ; AABC
DrawQualifyScore:
; qualify digits $0670-$0673 from a table by round $057D (1200 for round 0), drawn through QueueDigitTiles
    LDA RoundNumber             ; AABD
    ASL A                       ; AAC0
    ASL A                       ; AAC1
    TAY                         ; AAC2
    LDA B1A9_AAF9,Y             ; AAC3
    STA QualifyDigits+3         ; AAC6
    LDA B1A9_AAFA,Y             ; AAC9
    STA QualifyDigits+2         ; AACC
    LDA B1A9_AAFB,Y             ; AACF
    STA QualifyDigits+1         ; AAD2
    LDA B1A9_AAFC,Y             ; AAD5
    STA QualifyDigits           ; AAD8
    LDA #$06                    ; AADB
    STA $01                     ; AADD
    LDA #$70                    ; AADF
    STA $00                     ; AAE1
    LDA #>B1A9_AB15             ; AAE3
    STA $05                     ; AAE5
    LDA #<B1A9_AB15             ; AAE7
    STA $04                     ; AAE9
    LDA #$04                    ; AAEB
    STA $06                     ; AAED
    JSR QueueDigitTiles         ; AAEF
    RTS                         ; AAF2
B1A9_AAF3:
; data region $352AF3-$352AF3 (table): bank 1A9 $AAF3: the first byte ($E0, the X position) of entry 0 of the three 2-byte try pointer positions, read by LDA $AAF3,Y at $A638 in State44 with Y = 2 x TryNumber $0580 (ASL A / TAY at $A636). Recordings read the second byte $AAF4, which only LDA $AAF4,Y at $A63E with Y = 0 reaches (Y is even), so the load before it read $AAF3. Its own read flag is also the dummy read after the RTS at $AAF2
    .byte $E0
B1A9_AAF4:
    .byte $CC,$E0,$D4,$E0,$DC
B1A9_AAF9:
    .byte $01
B1A9_AAFA:
    .byte $02
B1A9_AAFB:
    .byte $00
B1A9_AAFC:
    .byte $00,$01,$05,$00,$00,$01,$08,$00,$00,$02,$01,$00,$00,$02,$04,$00
    .byte $00,$02,$07,$00,$00,$03,$00,$00,$00
B1A9_AB15:
    .byte $5E,$06,$5C,$06,$5A,$06,$58,$06
DrawRoundBlock:
; QueueScreenBlockX2 of a 5x2-tile block picked by round $057D to PPU $01DA (entry 7 is used to clear it)
    LDA RoundNumber             ; AB1D
    ASL A                       ; AB20
    TAY                         ; AB21
    LDA B1A9_AB41,Y             ; AB22
    STA $04                     ; AB25
    LDA B1A9_AB40,Y             ; AB27
    STA $05                     ; AB2A
    LDA #$DA                    ; AB2C
    STA $02                     ; AB2E
    LDA #$01                    ; AB30
    STA $03                     ; AB32
    LDA #$05                    ; AB34
    STA $06                     ; AB36
    LDA #$02                    ; AB38
    STA $07                     ; AB3A
    JSR QueueScreenBlockX2      ; AB3C
    RTS                         ; AB3F
B1A9_AB40:
; data region $352B40-$352B40 (table): bank 1A9 $AB40: the first byte ($08) of entry 0 of the round block source table (2 bytes per round), read by LDA $AB40,Y at $AB27 in DrawRoundBlock with Y = 2 x RoundNumber $057D (ASL A / TAY at $AB20), right after LDA $AB41,Y at $AB22. Recordings read $AB41, which only that load with Y = 0 reaches (Y is even), so the load after it read $AB40. Its own read flag is also the dummy read after the RTS at $AB3F
    .byte $08
B1A9_AB41:
    .byte $80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80,$0C,$00
QueueDigitTiles:
; $06 digits from ($00): each digit's tile (screen offset $0800 + 2*digit, or $0E00 when $0583 is set) to the PPU address from the table at ($04)
    LDY #$00                    ; AB50
B1A9_AB52:
    LDA $05                     ; AB52
    PHA                         ; AB54
    LDA $04                     ; AB55
    PHA                         ; AB57
    LDA $06                     ; AB58
    PHA                         ; AB5A
    TYA                         ; AB5B
    PHA                         ; AB5C
    ASL A                       ; AB5D
    TAY                         ; AB5E
    LDA ($04),Y                 ; AB5F
    STA $02                     ; AB61
    INY                         ; AB63
    LDA ($04),Y                 ; AB64
    STA $03                     ; AB66
    PLA                         ; AB68
    TAY                         ; AB69
    LDA ($00),Y                 ; AB6A
    ASL A                       ; AB6C
    STA $04                     ; AB6D
    LDA #$08                    ; AB6F
    STA $05                     ; AB71
    LDA AltDigitTiles           ; AB73
    BEQ B1A9_AB7C               ; AB76
    LDA #$0E                    ; AB78
    STA $05                     ; AB7A
B1A9_AB7C:
    LDA #$01                    ; AB7C
    STA $06                     ; AB7E
    STA $07                     ; AB80
    LDA $01                     ; AB82
    PHA                         ; AB84
    LDA $00                     ; AB85
    PHA                         ; AB87
    JSR QueueScreenBlockX2      ; AB88
    PLA                         ; AB8B
    STA $00                     ; AB8C
    PLA                         ; AB8E
    STA $01                     ; AB8F
    PLA                         ; AB91
    STA $06                     ; AB92
    PLA                         ; AB94
    STA $04                     ; AB95
    PLA                         ; AB97
    STA $05                     ; AB98
    INY                         ; AB9A
    CPY $06                     ; AB9B
    BEQ B1A9_ABA2               ; AB9D
    JMP B1A9_AB52               ; AB9F
B1A9_ABA2:
    RTS                         ; ABA2
DrawQuiverTile:
; one tile ($0840 or $0842 by arrow count $0581 odd/even) at the PPU address picked by $0581/2
    LDA ArrowsShot              ; ABA3
    AND #$01                    ; ABA6
    BEQ B1A9_ABB1               ; ABA8
    LDA #$42                    ; ABAA
    STA $04                     ; ABAC
    JMP B1A9_ABB5               ; ABAE
B1A9_ABB1:
    LDA #$40                    ; ABB1
    STA $04                     ; ABB3
B1A9_ABB5:
    LDA #$08                    ; ABB5
    STA $05                     ; ABB7
    LDA ArrowsShot              ; ABB9
    LSR A                       ; ABBC
    ASL A                       ; ABBD
    TAY                         ; ABBE
    LDA B1A9_ABD3,Y             ; ABBF
    STA $03                     ; ABC2
    LDA B1A9_ABD4,Y             ; ABC4
    STA $02                     ; ABC7
    LDA #$01                    ; ABC9
    STA $06                     ; ABCB
    STA $07                     ; ABCD
    JSR QueueScreenBlockX2      ; ABCF
    RTS                         ; ABD2
B1A9_ABD3:
; data region $352BD3-$352BD3 (table): bank 1A9 $ABD3: the first byte ($00) of entry 0 of the four 2-byte PPU addresses read by LDA $ABD3,Y at $ABBF and LDA $ABD4,Y at $ABC4 with Y = ArrowsShot with bit 0 cleared (LSR A / ASL A / TAY at $ABBC). Recordings read $ABD4, which only the second load with Y = 0 reaches (Y is even), so the load before it read $ABD3. Its own read flag is also the dummy read after the RTS at $ABD2
    .byte $00
B1A9_ABD4:
    .byte $CA,$01,$0A,$01,$4A,$01,$8A
QueueBlockAt00CA:
; QueueScreenBlockX2 of a 1x4-tile block from screen offset $0C80 to PPU $00CA; in State41 and after each try
    LDA #$80                    ; ABDB
    STA $04                     ; ABDD
    LDA #$0C                    ; ABDF
    STA $05                     ; ABE1
    LDA #$CA                    ; ABE3
    STA $02                     ; ABE5
    LDA #$00                    ; ABE7
    STA $03                     ; ABE9
    LDA #$01                    ; ABEB
    STA $06                     ; ABED
    LDA #$04                    ; ABEF
    STA $07                     ; ABF1
    JSR QueueScreenBlockX2      ; ABF3
    RTS                         ; ABF6
B1A9_ABF7:
; data region $352BF7-$352BF7 (table): bank 1A9 $ABF7: the low byte of entry 0 of the try score slot table (3 words: $0681, $0685, $0689), read by LDA $ABF7,Y at $AC02 in StoreTryScore with Y = 2 x TryNumber $0580 (ASL A / TAY at $AC00). Recordings read its high byte $ABF8, which only LDA $ABF8,Y at $AC07 with Y = 0 reaches (Y is even), so the load before it read $ABF7. Its own read flag is also the dummy read after the RTS at $ABF6
    .byte $81
B1A9_ABF8:
    .byte $06,$85,$06,$89,$06
StoreTryScore:
; copies the try score $067D-$0680 to the slot of try $0580; $0570 = 1 when it reaches the qualify digits $0670-$0673
    LDA TryNumber               ; ABFD
    ASL A                       ; AC00
    TAY                         ; AC01
    LDA B1A9_ABF7,Y             ; AC02
    STA $04                     ; AC05
    LDA B1A9_ABF8,Y             ; AC07
    STA $05                     ; AC0A
    LDY #$00                    ; AC0C
B1A9_AC0E:
    LDA TryScoreDigits,Y        ; AC0E
    STA ($04),Y                 ; AC11
    INY                         ; AC13
    CPY #$04                    ; AC14
    BEQ B1A9_AC1B               ; AC16
    JMP B1A9_AC0E               ; AC18
B1A9_AC1B:
    LDY #$04                    ; AC1B
B1A9_AC1D:
    DEY                         ; AC1D
    CPY #$FF                    ; AC1E
    BEQ B1A9_AC32               ; AC20
    LDA QualifyDigits,Y         ; AC22
    CMP TryScoreDigits,Y        ; AC25
    BCC B1A9_AC32               ; AC28
    BEQ B1A9_AC1D               ; AC2A
    LDA #$00                    ; AC2C
    STA TryQualified            ; AC2E
    RTS                         ; AC31
B1A9_AC32:
    LDA #$01                    ; AC32
    STA TryQualified            ; AC34
    RTS                         ; AC37
AddBestTryToTotal:
; adds the best try $068D-$0690 to the score digits $0678.. with decimal carry, draws five digits
    LDY #$00                    ; AC38
B1A9_AC3A:
    LDA TotalDigits,Y           ; AC3A
    CLC                         ; AC3D
    ADC BestTryDigits,Y         ; AC3E
    STA TotalDigits,Y           ; AC41
    CMP #$0A                    ; AC44
    BCC B1A9_AC59               ; AC46
    SEC                         ; AC48
    SBC #$0A                    ; AC49
    STA TotalDigits,Y           ; AC4B
    INY                         ; AC4E
    LDA TotalDigits,Y           ; AC4F
    CLC                         ; AC52
    ADC #$01                    ; AC53
    STA TotalDigits,Y           ; AC55
    DEY                         ; AC58
B1A9_AC59:
    INY                         ; AC59
    CPY #$04                    ; AC5A
    BEQ B1A9_AC61               ; AC5C
    JMP B1A9_AC3A               ; AC5E
B1A9_AC61:
    LDA #$06                    ; AC61
    STA $01                     ; AC63
    LDA #$78                    ; AC65
    STA $00                     ; AC67
    LDA #<B1A9_AC79             ; AC69
    STA $04                     ; AC6B
    LDA #>B1A9_AC79             ; AC6D
    STA $05                     ; AC6F
    LDA #$05                    ; AC71
    STA $06                     ; AC73
    JSR QueueDigitTiles         ; AC75
    RTS                         ; AC78
B1A9_AC79:
; data region $352C79-$352C79 (table): bank 1A9 $AC79: the low byte of entry 0 of a 5-word PPU address list handed to QueueDigitTiles ($AB50) by the caller at $AC69 (LDA #$79 / STA $04 / LDA #$AC / STA $05 / LDA #$05 / STA $06): QueueDigitTiles reads each word by LDA ($04),Y at $AB5F and, after INY, at $AB64, with Y = 2 x the digit number from 0 (LDY #$00 at $AB50). Recordings read the high byte $AC7A, so the load before it read $AC79. Its own read flag is also the dummy read after the RTS at $AC78
    .byte $DE,$06,$DC,$06,$DA,$06,$D8,$06,$D6,$06
ResetTryScores:
; clears the points and try digits and draws the score row of all three tries
    LDA #$00                    ; AC83
    STA TryNumber               ; AC85
    STA PointsDigits            ; AC88
    STA PointsDigits+1          ; AC8B
    STA PointsDigits+2          ; AC8E
    STA TryScoreDigits          ; AC91
    STA TryScoreDigits+1        ; AC94
    STA TryScoreDigits+2        ; AC97
    STA TryScoreDigits+3        ; AC9A
B1A9_AC9D:
    JSR DrawTryScore            ; AC9D
    INC TryNumber               ; ACA0
    LDA TryNumber               ; ACA3
    CMP #$03                    ; ACA6
    BEQ B1A9_ACAD               ; ACA8
    JMP B1A9_AC9D               ; ACAA
B1A9_ACAD:
    JSR DrawArrowPoints         ; ACAD
    RTS                         ; ACB0
DrawRound7Block:
; when the round $057D is 7 (before state $4A): QueueScreenBlockX2 of a 12x2 block from screen offset $0D80 to PPU $02D4
    LDA #$80                    ; ACB1
    STA $04                     ; ACB3
    LDA #$0D                    ; ACB5
    STA $05                     ; ACB7
    LDA #$D4                    ; ACB9
    STA $02                     ; ACBB
    LDA #$02                    ; ACBD
    STA $03                     ; ACBF
    LDA #$0C                    ; ACC1
    STA $06                     ; ACC3
    LDA #$02                    ; ACC5
    STA $07                     ; ACC7
    JSR QueueScreenBlockX2      ; ACC9
    RTS                         ; ACCC
FindBestTry:
; compares the three try scores $0681/$0685/$0689 digit by digit and copies the largest to $068D
    LDY #$04                    ; ACCD
B1A9_ACCF:
    DEY                         ; ACCF
    CPY #$FF                    ; ACD0
    BEQ B1A9_ACE9               ; ACD2
    LDA TryScores,Y             ; ACD4
    CMP TryScores+4,Y           ; ACD7
    BCC B1A9_ACE9               ; ACDA
    BEQ B1A9_ACCF               ; ACDC
    LDA #$81                    ; ACDE
    STA $04                     ; ACE0
    LDA #$06                    ; ACE2
    STA $05                     ; ACE4
    JMP B1A9_ACF1               ; ACE6
B1A9_ACE9:
    LDA #$85                    ; ACE9
    STA $04                     ; ACEB
    LDA #$06                    ; ACED
    STA $05                     ; ACEF
B1A9_ACF1:
    LDY #$04                    ; ACF1
B1A9_ACF3:
    DEY                         ; ACF3
    CPY #$FF                    ; ACF4
    BEQ B1A9_AD04               ; ACF6
    LDA ($04),Y                 ; ACF8
    CMP TryScores+8,Y           ; ACFA
    BCC B1A9_AD04               ; ACFD
    BEQ B1A9_ACF3               ; ACFF
    JMP B1A9_AD0C               ; AD01
B1A9_AD04:
    LDA #$89                    ; AD04
    STA $04                     ; AD06
    LDA #$06                    ; AD08
    STA $05                     ; AD0A
B1A9_AD0C:
    LDY #$00                    ; AD0C
B1A9_AD0E:
    LDA ($04),Y                 ; AD0E
    STA BestTryDigits,Y         ; AD10
    INY                         ; AD13
    CPY #$04                    ; AD14
    BEQ B1A9_AD1B               ; AD16
    JMP B1A9_AD0E               ; AD18
B1A9_AD1B:
    RTS                         ; AD1B
DrawBestTryScore:
; queues a 5x1 block to PPU $01DA and the best try digits $068D.. with the alternate digit tiles ($0583 = 1)
    LDA #$40                    ; AD1C
    STA $04                     ; AD1E
    LDA #$0E                    ; AD20
    STA $05                     ; AD22
    LDA #$DA                    ; AD24
    STA $02                     ; AD26
    LDA #$01                    ; AD28
    STA $03                     ; AD2A
    LDA #$05                    ; AD2C
    STA $06                     ; AD2E
    LDA #$01                    ; AD30
    STA $07                     ; AD32
    JSR QueueScreenBlockX2      ; AD34
    LDA #$06                    ; AD37
    STA $01                     ; AD39
    LDA #$8D                    ; AD3B
    STA $00                     ; AD3D
    LDA #>B1A9_AD59             ; AD3F
    STA $05                     ; AD41
    LDA #<B1A9_AD59             ; AD43
    STA $04                     ; AD45
    LDA #$04                    ; AD47
    STA $06                     ; AD49
    LDA #$01                    ; AD4B
    STA AltDigitTiles           ; AD4D
    JSR QueueDigitTiles         ; AD50
    LDA #$00                    ; AD53
    STA AltDigitTiles           ; AD55
    RTS                         ; AD58
B1A9_AD59:
; data region $352D59-$352D59 (table): bank 1A9 $AD59: the low byte of entry 0 of a 4-word PPU address list handed to QueueDigitTiles ($AB50) by the caller at $AD3F (LDA #$AD / STA $05 / LDA #$59 / STA $04 / LDA #$04 / STA $06): QueueDigitTiles reads each word by LDA ($04),Y at $AB5F and, after INY, at $AB64, with Y = 2 x the digit number from 0 (LDY #$00 at $AB50). Recordings read the high byte $AD5A, so the load before it read $AD59. Its own read flag is also the dummy read after the RTS at $AD58
    .byte $22,$02,$20,$02,$1E,$02,$1C,$02
ClearTryTables:
; zeroes $0681-$0690 (the three try scores and the best one)
    LDY #$00                    ; AD61
    TYA                         ; AD63
B1A9_AD64:
    STA TryScores,Y             ; AD64
    STA TryScores+4,Y           ; AD67
    STA TryScores+8,Y           ; AD6A
    STA BestTryDigits,Y         ; AD6D
    INY                         ; AD70
    CPY #$04                    ; AD71
    BEQ B1A9_AD78               ; AD73
    JMP B1A9_AD64               ; AD75
B1A9_AD78:
    RTS                         ; AD78
    .incbin "baserom.bin", $352D79, $1287   ; 0% read by CPU
