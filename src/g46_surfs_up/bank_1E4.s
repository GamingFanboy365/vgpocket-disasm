; Surfs Up -- bank $1E4, file $3C8000-$3C9FFF, CPU $A000-$BFFF
; code 2829 bytes, CPU data 431, graphics 0, untouched 5219
.segment "BANK_1E4"

; data region $3C8000-$3C8000 (unused): bank number byte $08 (twice the bank's place in the program block: $0A at $1E5:$8000, $0C at $1E6:$C000, $0E at $1E7:$E000); no code reads $A000 (no operand or word for it in banks 1E4-1E7; the object type table that the kernel reads starts at $A001)
    .byte $08
B1E4_A001:
    .addr B1E4_A019             ; A001
    .addr B1E4_A447             ; A003
    .addr B1E4_A191             ; A005
    .addr B1E4_A228             ; A007
    .addr B1E4_A2AE             ; A009
    .addr B1E4_A339             ; A00B
    .addr B1E4_A3B7             ; A00D
    .addr B1E4_A605             ; A00F
    .addr B1E4_A4EF             ; A011
    .addr B1E4_A597             ; A013
    .addr B1E4_A699             ; A015
    .addr B1E4_A6CB             ; A017
B1E4_A019:
    .addr B1E4_A01B             ; A019
B1E4_A01B:
    .addr B1E4_A01D             ; A01B
B1E4_A01D:
    .addr B1E4_A025             ; A01D
    .addr B1E4_A0EC             ; A01F
    .addr B1E4_A138             ; A021
    .addr B1E4_A15E             ; A023
B1E4_A025:
    .addr B1E4_A035             ; A025
    .byte $10,$02,$00,$00,$00,$00
B1E4_A02D:
    .byte $04,$05
B1E4_A02F:
    .byte $00,$01
B1E4_A031:
    .byte $02,$03
; data region $3C8033-$3C8034 (unused): a two-entry animation list (frames $06,$06) after the lists $A02D, $A02F and $A031 that the player handler $A035 stores into ObjAnimListLo/Hi with immediate pairs ($A05D, $A09A, $A0BF, $A0DE); no immediate pair, word or operand gives $A033 in banks 1E4-1E7 (the same frames $06,$06 are the inline list of the record $A0EC)
    .byte $06,$06
B1E4_A035:
    LDA PauseState              ; A035
    BEQ B1E4_A04F               ; A037
    LDA EVTAction,X             ; A039
    STA PausedPlayerAction      ; A03C
    LDA #$03                    ; A03F
    STA EVTAction,X             ; A041
    LDA EVTConvert,X            ; A044
    AND #$8F                    ; A047
    ORA #$90                    ; A049
    STA EVTConvert,X            ; A04B
    RTS                         ; A04E
B1E4_A04F:
    JSR HandlePlayerHit         ; A04F
    LDA PlayerHit               ; A052
    BNE B1E4_A081               ; A055
    LDA PadPressed              ; A057
    AND #$80                    ; A059
    BEQ B1E4_A094               ; A05B
    LDA #<B1E4_A02D             ; A05D
    STA ObjAnimListLo,X         ; A05F
    LDA #>B1E4_A02D             ; A062
    STA ObjAnimListHi,X         ; A064
    LDA #$FE                    ; A067
    STA ObjSpeedYLo,X           ; A069
    LDA #$FF                    ; A06C
    STA ObjSpeedYHi,X           ; A06E
    LDA #$01                    ; A071
    STA EVTAction,X             ; A073
    LDA EVTConvert,X            ; A076
    AND #$8F                    ; A079
    ORA #$A0                    ; A07B
    STA EVTConvert,X            ; A07D
    RTS                         ; A080
B1E4_A081:
    JSR StopObjectXY            ; A081
    LDA #$02                    ; A084
    STA EVTAction,X             ; A086
    LDA EVTConvert,X            ; A089
    AND #$8F                    ; A08C
    ORA #$A0                    ; A08E
    STA EVTConvert,X            ; A090
    RTS                         ; A093
B1E4_A094:
    LDA PadHeld                 ; A094
    AND #$02                    ; A096
    BEQ B1E4_A0B9               ; A098
    LDA #<B1E4_A02F             ; A09A
    STA ObjAnimListLo,X         ; A09C
    LDA #>B1E4_A02F             ; A09F
    STA ObjAnimListHi,X         ; A0A1
    LDA EVTXPosiL,X             ; A0A4
    CMP #$10                    ; A0A7
    BCC B1E4_A0DE               ; A0A9
    JSR StopObjectY             ; A0AB
    LDA #$FE                    ; A0AE
    STA ObjSpeedXLo,X           ; A0B0
    LDA #$FF                    ; A0B3
    STA ObjSpeedXHi,X           ; A0B5
    RTS                         ; A0B8
B1E4_A0B9:
    LDA PadHeld                 ; A0B9
    AND #$01                    ; A0BB
    BEQ B1E4_A0DE               ; A0BD
    LDA #<B1E4_A031             ; A0BF
    STA ObjAnimListLo,X         ; A0C1
    LDA #>B1E4_A031             ; A0C4
    STA ObjAnimListHi,X         ; A0C6
    LDA EVTXPosiL,X             ; A0C9
    CMP #$F0                    ; A0CC
    BCS B1E4_A0DE               ; A0CE
    JSR StopObjectY             ; A0D0
    LDA #$02                    ; A0D3
    STA ObjSpeedXLo,X           ; A0D5
    LDA #$00                    ; A0D8
    STA ObjSpeedXHi,X           ; A0DA
    RTS                         ; A0DD
B1E4_A0DE:
    LDA #<B1E4_A02D             ; A0DE
    STA ObjAnimListLo,X         ; A0E0
    LDA #>B1E4_A02D             ; A0E3
    STA ObjAnimListHi,X         ; A0E5
    JSR StopObjectXY            ; A0E8
    RTS                         ; A0EB
B1E4_A0EC:
; data region $3C80EC-$3C80EC (table): bank 1E4 $A0EC: the low byte of the handler address ($A0F6) that starts the record of object type 0, action 1 (action table word at $A01F). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A0ED-$A0EF), which that code reaches only after loading byte 0 through the same pointer, so $A0EC was read. Its own read flag is also the dummy read after the RTS at $A0EB
    .addr B1E4_A0F6             ; A0EC
    .byte $10,$02,$00,$00,$00,$00,$06,$06
B1E4_A0F6:
    LDA PauseState              ; A0F6
    BEQ B1E4_A110               ; A0F8
    LDA EVTAction,X             ; A0FA
    STA PausedPlayerAction      ; A0FD
B1E4_A100:
    LDA #$03                    ; A100
B1E4_A102:
    STA EVTAction,X             ; A102
    LDA EVTConvert,X            ; A105
    AND #$8F                    ; A108
    ORA #$B0                    ; A10A
    STA EVTConvert,X            ; A10C
    RTS                         ; A10F
B1E4_A110:
    LDA ObjSpeedYLo,X           ; A110
    CMP #$02                    ; A113
    BEQ B1E4_A128               ; A115
    JSR StopObjectX             ; A117
    LDA #$08                    ; A11A
    STA ObjAccelYFrac,X         ; A11C
    LDA #$00                    ; A11F
    STA ObjAccelYLo,X           ; A121
    STA ObjAccelYHi,X           ; A124
    RTS                         ; A127
B1E4_A128:
    LDA #$00                    ; A128
    STA EVTAction,X             ; A12A
    LDA EVTConvert,X            ; A12D
    AND #$8F                    ; A130
    ORA #$80                    ; A132
    STA EVTConvert,X            ; A134
    RTS                         ; A137
B1E4_A138:
; data region $3C8138-$3C8138 (table): bank 1E4 $A138: the low byte of the handler address ($A14D) that starts the record of object type 0, action 2 (action table word at $A021). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A139-$A13B), which that code reaches only after loading byte 0 through the same pointer, so $A138 was read. Its own read flag is also the dummy read after the RTS at $A137
    .addr B1E4_A14D             ; A138
    .byte $10,$0C,$00,$00,$00,$00,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$0E
    .byte $0F,$0E
; data region $3C814C-$3C814C (unused): a 13th frame byte ($0F) after the 12 frame entries $A140-$A14B of the crash action record $A138 (count $0C at +3): EVTActFun ($EAA5-$EAAC) wraps ObjAnimFrame to 0 when it reaches ObjAnimFrames, so entry 12 is never read
    .byte $0F
B1E4_A14D:
    LDA #$01                    ; A14D
    STA PlayerCrashing          ; A14F
    JSR CheckAnimLastTick       ; A152
    BEQ B1E4_A158               ; A155
    RTS                         ; A157
B1E4_A158:
    LDA #$01                    ; A158
    STA CrashDone               ; A15A
    RTS                         ; A15D
B1E4_A15E:
; data region $3C815E-$3C815E (table): bank 1E4 $A15E: the low byte of the handler address ($A174) that starts the record of object type 0, action 3 (action table word at $A023). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A15F-$A161), which that code reaches only after loading byte 0 through the same pointer, so $A15E was read. Its own read flag is also the dummy read after the RTS at $A15D
    .addr B1E4_A174             ; A15E
    .byte $10,$0C,$00,$00,$00,$00,$FF,$FF
; data region $3C8168-$3C8171 (table): frame entries 2-11 ($FF) of the pause action record $A15E (count $0C at +3, ticks $10): read by EVTActFun ($EA61 LDA ($04),Y, Y = ObjAnimFrame, 0-11) as the animation steps; recorded play did not step past entry 1
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
; data region $3C8172-$3C8173 (unused): two more $FF frame bytes after the 12 entries of the pause action record $A15E (count $0C): EVTActFun wraps ObjAnimFrame at ObjAnimFrames ($EAA7), so entries 12 and 13 are never read
    .byte $FF,$FF
B1E4_A174:
    LDA EVTConvert,X            ; A174
    ORA #$10                    ; A177
    STA EVTConvert,X            ; A179
    LDA PauseState              ; A17C
    BNE B1E4_A190               ; A17E
    LDA PausedPlayerAction      ; A180
    STA EVTAction,X             ; A183
    LDA EVTConvert,X            ; A186
    AND #$8F                    ; A189
    ORA #$B0                    ; A18B
    STA EVTConvert,X            ; A18D
B1E4_A190:
    RTS                         ; A190
B1E4_A191:
; data region $3C8191-$3C8191 (table): bank 1E4 $A191: the low byte of the first word ($A193, animation-set group 0) of object type 2's table, which the type table word at $A005 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A192 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A192 only as the second byte of this word); recordings read $A192, so the load before it read $A191. Its own read flag is also the dummy read after the RTS at $A190
    .addr B1E4_A193             ; A191
B1E4_A193:
    .addr B1E4_A195             ; A193
B1E4_A195:
    .addr B1E4_A199             ; A195
; data region $3C8197-$3C8198 (table): entry 1 (word $A1E3) of the action list $A195 of object type 2: EVTCVTFun ($E99C/$E9A1, LDA ($02),Y with Y = EVTAction*2) reads it when the type-2 handler $A1A2 sets EVTAction = 1 ($A1D3), which it does only when Difficulty is not 0 (it returns at $A1A5 otherwise); recorded play used difficulty 0
    .addr B1E4_A1E3             ; A197
B1E4_A199:
    .addr B1E4_A1A2             ; A199
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A1A2:
    LDA Difficulty              ; A1A2
    BEQ B1E4_A1E2               ; A1A5
    LDA FrameCounter            ; A1A7
    AND #$0F                    ; A1A9
    BNE B1E4_A1E2               ; A1AB
    INC Type2Timer              ; A1AD
    LDA Type2Timer              ; A1B0
    CMP Type2Interval           ; A1B3
    BCC B1E4_A1E2               ; A1B6
    LDA #$00                    ; A1B8
    STA Type2Timer              ; A1BA
B1E4_A1BD:
    JSR RandomFrom20ToEF        ; A1BD
    LDA RandomSeed              ; A1C0
    CMP #$70                    ; A1C2
    BCC B1E4_A1BD               ; A1C4
    STA EVTXPosiL,X             ; A1C6
    LDA #$F0                    ; A1C9
    STA EVTYPosiL,X             ; A1CB
    LDA #$02                    ; A1CE
    STA ObjHitClass,X           ; A1D0
    LDA #$01                    ; A1D3
    STA EVTAction,X             ; A1D5
    LDA EVTConvert,X            ; A1D8
    AND #$8F                    ; A1DB
    ORA #$A0                    ; A1DD
    STA EVTConvert,X            ; A1DF
B1E4_A1E2:
    RTS                         ; A1E2
B1E4_A1E3:
; data region $3C81E3-$3C81E3 (table): bank 1E4 $A1E3: the low byte of the handler address ($A1ED) that starts the record of object type 2, action 1 (action table word at $A197); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E9A7 with Y = 0 (LDY #$00 at $E9A5) when an object of type 2 takes action 1. No recording did (record bytes 1-3, read right after it, have no read flag): the byte's read flag is the dummy read after the RTS at $A1E2
    .addr B1E4_A1ED             ; A1E3
    .byte $10,$02,$00,$00,$00,$00,$29,$2A
B1E4_A1ED:
; data region $3C81ED-$3C81FF (code): start of the type-2 action-1 handler $A1ED (word at $A1E3, called through ObjHandlerLo/Hi once EVTCVTFun has loaded that record): LDA $0840,X, CMP #$50, BCC $A210, LDA $0870,X, CMP #$10, BCC $A210, LDA #$FE, STA $0920,X (then LDA #$FF at $A200, identified); the record is selected only with difficulty above 0
    LDA EVTYPosiL,X             ; A1ED
    CMP #$50                    ; A1F0
    BCC B1E4_A210               ; A1F2
    LDA EVTXPosiL,X             ; A1F4
    CMP #$10                    ; A1F7
    BCC B1E4_A210               ; A1F9
    LDA #$FE                    ; A1FB
    STA ObjSpeedYLo,X           ; A1FD
    LDA #$FF                    ; A200
; data region $3C8202-$3C8206 (code): more of the type-2 action-1 handler $A1ED: STA $0930,X, LDA #$FE (the rest, STA $0950,X ... RTS $A20F and $A210 JSR $A751 ... RTS $A227, is identified)
    STA ObjSpeedYHi,X           ; A202
    LDA #$FE                    ; A205
    STA ObjSpeedXLo,X           ; A207
    LDA #$FF                    ; A20A
    STA ObjSpeedXHi,X           ; A20C
    RTS                         ; A20F
B1E4_A210:
    JSR StopObjectXY            ; A210
    LDA #$00                    ; A213
    STA ObjHitClass,X           ; A215
    LDA #$00                    ; A218
    STA EVTAction,X             ; A21A
    LDA EVTConvert,X            ; A21D
    AND #$8F                    ; A220
    ORA #$80                    ; A222
    STA EVTConvert,X            ; A224
    RTS                         ; A227
B1E4_A228:
    .addr B1E4_A22A             ; A228
B1E4_A22A:
    .addr B1E4_A22C             ; A22A
B1E4_A22C:
    .addr B1E4_A230             ; A22C
    .addr B1E4_A278             ; A22E
B1E4_A230:
    .addr B1E4_A239             ; A230
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A239:
    INC Type3Timer              ; A239
    LDA Type3Timer              ; A23C
    CMP Type3Interval           ; A23F
    BCC B1E4_A277               ; A242
    LDA #$00                    ; A244
    STA Type3Timer              ; A246
    LDA #$F0                    ; A249
    STA EVTYPosiL,X             ; A24B
    JSR RandomBelow6            ; A24E
    LDA RandomSeed              ; A251
    AND #$0F                    ; A253
    ASL A                       ; A255
    TAY                         ; A256
    LDA B1E4_A780,Y             ; A257
    STA EVTXPosiL,X             ; A25A
    LDA B1E4_A781,Y             ; A25D
    STA Type3Interval           ; A260
    LDA #$03                    ; A263
    STA ObjHitClass,X           ; A265
    LDA #$01                    ; A268
    STA EVTAction,X             ; A26A
    LDA EVTConvert,X            ; A26D
    AND #$8F                    ; A270
    ORA #$A0                    ; A272
    STA EVTConvert,X            ; A274
B1E4_A277:
    RTS                         ; A277
B1E4_A278:
; data region $3C8278-$3C8278 (table): bank 1E4 $A278: the low byte of the handler address ($A284) that starts the record of object type 3, action 1 (action table word at $A22E). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A279-$A27B), which that code reaches only after loading byte 0 through the same pointer, so $A278 was read. Its own read flag is also the dummy read after the RTS at $A277
    .addr B1E4_A284             ; A278
    .byte $10,$04,$00,$00,$00,$00,$2B,$2C,$2D,$2E
B1E4_A284:
    LDA EVTYPosiL,X             ; A284
    CMP #$40                    ; A287
    BCC B1E4_A296               ; A289
    LDA #$FF                    ; A28B
    STA ObjSpeedYLo,X           ; A28D
    LDA #$FF                    ; A290
    STA ObjSpeedYHi,X           ; A292
    RTS                         ; A295
B1E4_A296:
    JSR StopObjectXY            ; A296
    LDA #$00                    ; A299
    STA ObjHitClass,X           ; A29B
    LDA #$00                    ; A29E
    STA EVTAction,X             ; A2A0
    LDA EVTConvert,X            ; A2A3
    AND #$8F                    ; A2A6
    ORA #$80                    ; A2A8
    STA EVTConvert,X            ; A2AA
    RTS                         ; A2AD
B1E4_A2AE:
; data region $3C82AE-$3C82AE (table): bank 1E4 $A2AE: the low byte of the first word ($A2B0, animation-set group 0) of object type 4's table, which the type table word at $A009 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A2AF by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2AF only as the second byte of this word); recordings read $A2AF, so the load before it read $A2AE. Its own read flag is also the dummy read after the RTS at $A2AD
    .addr B1E4_A2B0             ; A2AE
B1E4_A2B0:
    .addr B1E4_A2B2             ; A2B0
B1E4_A2B2:
    .addr B1E4_A2B6             ; A2B2
    .addr B1E4_A2FE             ; A2B4
B1E4_A2B6:
    .addr B1E4_A2BF             ; A2B6
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A2BF:
    INC Type4Timer              ; A2BF
    LDA Type4Timer              ; A2C2
    CMP Type4Interval           ; A2C5
    BCC B1E4_A2FD               ; A2C8
    LDA #$00                    ; A2CA
    STA Type4Timer              ; A2CC
    LDA #$F0                    ; A2CF
    STA EVTYPosiL,X             ; A2D1
    JSR RandomBelow6            ; A2D4
    LDA RandomSeed              ; A2D7
    AND #$0F                    ; A2D9
    ASL A                       ; A2DB
    TAY                         ; A2DC
    LDA B1E4_A78C,Y             ; A2DD
    STA EVTXPosiL,X             ; A2E0
    LDA B1E4_A78D,Y             ; A2E3
    STA Type4Interval           ; A2E6
    LDA #$04                    ; A2E9
    STA ObjHitClass,X           ; A2EB
    LDA #$01                    ; A2EE
    STA EVTAction,X             ; A2F0
    LDA EVTConvert,X            ; A2F3
    AND #$8F                    ; A2F6
    ORA #$A0                    ; A2F8
    STA EVTConvert,X            ; A2FA
B1E4_A2FD:
    RTS                         ; A2FD
B1E4_A2FE:
; data region $3C82FE-$3C82FE (table): bank 1E4 $A2FE: the low byte of the handler address ($A30A) that starts the record of object type 4, action 1 (action table word at $A2B4). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A2FF-$A301), which that code reaches only after loading byte 0 through the same pointer, so $A2FE was read. Its own read flag is also the dummy read after the RTS at $A2FD
    .addr B1E4_A30A             ; A2FE
    .byte $10,$04,$00,$00,$00,$00,$19,$1A,$1B,$1C
B1E4_A30A:
    LDA EVTYPosiL,X             ; A30A
    CMP #$50                    ; A30D
    BCC B1E4_A321               ; A30F
    LDA #$80                    ; A311
    STA ObjSpeedYFrac,X         ; A313
    LDA #$FF                    ; A316
    STA ObjSpeedYLo,X           ; A318
    LDA #$FF                    ; A31B
    STA ObjSpeedYHi,X           ; A31D
    RTS                         ; A320
B1E4_A321:
    JSR StopObjectXY            ; A321
    LDA #$00                    ; A324
    STA ObjHitClass,X           ; A326
    LDA #$00                    ; A329
    STA EVTAction,X             ; A32B
    LDA EVTConvert,X            ; A32E
    AND #$8F                    ; A331
    ORA #$80                    ; A333
    STA EVTConvert,X            ; A335
    RTS                         ; A338
B1E4_A339:
; data region $3C8339-$3C8339 (table): bank 1E4 $A339: the low byte of the first word ($A33B, animation-set group 0) of object type 5's table, which the type table word at $A00B points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A33A by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A33A only as the second byte of this word); recordings read $A33A, so the load before it read $A339. Its own read flag is also the dummy read after the RTS at $A338
    .addr B1E4_A33B             ; A339
B1E4_A33B:
    .addr B1E4_A33D             ; A33B
B1E4_A33D:
    .addr B1E4_A341             ; A33D
    .addr B1E4_A37C             ; A33F
B1E4_A341:
    .addr B1E4_A34A             ; A341
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A34A:
    INC Type5Timer              ; A34A
    LDA Type5Timer              ; A34D
    CMP Type5Interval           ; A350
    BCC B1E4_A37B               ; A353
    LDA #$00                    ; A355
    STA Type5Timer              ; A357
    LDA #$F0                    ; A35A
    STA EVTXPosiL,X             ; A35C
    JSR RandomFrom50ToEF        ; A35F
    LDA RandomSeed              ; A362
    STA EVTYPosiL,X             ; A364
    LDA #$05                    ; A367
    STA ObjHitClass,X           ; A369
    LDA #$01                    ; A36C
    STA EVTAction,X             ; A36E
    LDA EVTConvert,X            ; A371
    AND #$8F                    ; A374
    ORA #$A0                    ; A376
    STA EVTConvert,X            ; A378
B1E4_A37B:
    RTS                         ; A37B
B1E4_A37C:
; data region $3C837C-$3C837C (table): bank 1E4 $A37C: the low byte of the handler address ($A388) that starts the record of object type 5, action 1 (action table word at $A33F). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A37D-$A37F), which that code reaches only after loading byte 0 through the same pointer, so $A37C was read. Its own read flag is also the dummy read after the RTS at $A37B
    .addr B1E4_A388             ; A37C
    .byte $10,$04,$00,$00,$00,$00,$1D,$1E,$1F,$20
B1E4_A388:
    LDA EVTXPosiL,X             ; A388
    CMP #$10                    ; A38B
    BCC B1E4_A39F               ; A38D
    LDA #$40                    ; A38F
    STA ObjSpeedXFrac,X         ; A391
    LDA #$FF                    ; A394
    STA ObjSpeedXLo,X           ; A396
    LDA #$FF                    ; A399
    STA ObjSpeedXHi,X           ; A39B
    RTS                         ; A39E
B1E4_A39F:
    JSR StopObjectXY            ; A39F
    LDA #$00                    ; A3A2
    STA ObjHitClass,X           ; A3A4
    LDA #$00                    ; A3A7
    STA EVTAction,X             ; A3A9
    LDA EVTConvert,X            ; A3AC
    AND #$8F                    ; A3AF
    ORA #$80                    ; A3B1
    STA EVTConvert,X            ; A3B3
    RTS                         ; A3B6
B1E4_A3B7:
; data region $3C83B7-$3C83B7 (table): bank 1E4 $A3B7: the low byte of the first word ($A3B9, animation-set group 0) of object type 6's table, which the type table word at $A00D points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A3B8 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A3B8 only as the second byte of this word); recordings read $A3B8, so the load before it read $A3B7. Its own read flag is also the dummy read after the RTS at $A3B6
    .addr B1E4_A3B9             ; A3B7
B1E4_A3B9:
    .addr B1E4_A3BB             ; A3B9
B1E4_A3BB:
    .addr B1E4_A3BF             ; A3BB
    .addr B1E4_A3FA             ; A3BD
B1E4_A3BF:
    .addr B1E4_A3C8             ; A3BF
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A3C8:
    INC Type6Timer              ; A3C8
    LDA Type6Timer              ; A3CB
    CMP Type6Interval           ; A3CE
    BCC B1E4_A3F9               ; A3D1
    LDA #$00                    ; A3D3
    STA Type6Timer              ; A3D5
    JSR RandomFrom20ToEF        ; A3D8
    LDA RandomSeed              ; A3DB
    STA EVTXPosiL,X             ; A3DD
    LDA #$30                    ; A3E0
    STA EVTYPosiL,X             ; A3E2
    LDA #$07                    ; A3E5
    STA ObjHitClass,X           ; A3E7
    LDA #$01                    ; A3EA
    STA EVTAction,X             ; A3EC
    LDA EVTConvert,X            ; A3EF
    AND #$8F                    ; A3F2
    ORA #$A0                    ; A3F4
    STA EVTConvert,X            ; A3F6
B1E4_A3F9:
    RTS                         ; A3F9
B1E4_A3FA:
; data region $3C83FA-$3C83FA (table): bank 1E4 $A3FA: the low byte of the handler address ($A406) that starts the record of object type 6, action 1 (action table word at $A3BD). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A3FB-$A3FD), which that code reaches only after loading byte 0 through the same pointer, so $A3FA was read. Its own read flag is also the dummy read after the RTS at $A3F9
    .addr B1E4_A406             ; A3FA
    .byte $10,$04,$00,$00,$00,$00,$11,$12,$13,$14
B1E4_A406:
    LDA EVTYPosiL,X             ; A406
    CMP #$F0                    ; A409
    BCS B1E4_A42F               ; A40B
    LDA EVTXPosiL,X             ; A40D
    CMP #$F0                    ; A410
    BCS B1E4_A42F               ; A412
    LDA #$D0                    ; A414
    STA ObjSpeedYFrac,X         ; A416
    LDA #$00                    ; A419
    STA ObjSpeedYLo,X           ; A41B
    STA ObjSpeedYHi,X           ; A41E
    LDA #$40                    ; A421
    STA ObjSpeedXFrac,X         ; A423
    LDA #$00                    ; A426
    STA ObjSpeedXLo,X           ; A428
    STA ObjSpeedXHi,X           ; A42B
    RTS                         ; A42E
B1E4_A42F:
    JSR StopObjectXY            ; A42F
    LDA #$00                    ; A432
    STA ObjHitClass,X           ; A434
    LDA #$00                    ; A437
    STA EVTAction,X             ; A439
    LDA EVTConvert,X            ; A43C
    AND #$8F                    ; A43F
    ORA #$80                    ; A441
    STA EVTConvert,X            ; A443
    RTS                         ; A446
B1E4_A447:
; data region $3C8447-$3C8447 (table): bank 1E4 $A447: the low byte of the first word ($A449, animation-set group 0) of object type 1's table, which the type table word at $A003 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A448 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A448 only as the second byte of this word); recordings read $A448, so the load before it read $A447. Its own read flag is also the dummy read after the RTS at $A446
    .addr B1E4_A449             ; A447
B1E4_A449:
    .addr B1E4_A44B             ; A449
B1E4_A44B:
    .addr B1E4_A44F             ; A44B
    .addr B1E4_A48E             ; A44D
B1E4_A44F:
    .addr B1E4_A458             ; A44F
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A458:
    INC Bonus200Timer           ; A458
    LDA Bonus200Timer           ; A45B
    CMP Bonus200Interval        ; A45E
    BCC B1E4_A48D               ; A461
    LDA #$00                    ; A463
    STA Bonus200Timer           ; A465
B1E4_A468:
    JSR RandomFrom20ToEF        ; A468
    LDA RandomSeed              ; A46B
    CMP #$60                    ; A46D
    BCC B1E4_A468               ; A46F
    STA EVTXPosiL,X             ; A471
    LDA #$F0                    ; A474
    STA EVTYPosiL,X             ; A476
    LDA #$06                    ; A479
    STA ObjHitClass,X           ; A47B
    LDA #$01                    ; A47E
    STA EVTAction,X             ; A480
    LDA EVTConvert,X            ; A483
    AND #$8F                    ; A486
    ORA #$A0                    ; A488
    STA EVTConvert,X            ; A48A
B1E4_A48D:
    RTS                         ; A48D
B1E4_A48E:
; data region $3C848E-$3C848E (table): bank 1E4 $A48E: the low byte of the handler address ($A497) that starts the record of object type 1, action 1 (action table word at $A44D). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A48F-$A491), which that code reaches only after loading byte 0 through the same pointer, so $A48E was read. Its own read flag is also the dummy read after the RTS at $A48D
    .addr B1E4_A497             ; A48E
    .byte $10,$01,$00,$00,$00,$00,$21
B1E4_A497:
    LDA EVTYPosiL,X             ; A497
    CMP #$50                    ; A49A
    BCC B1E4_A4D4               ; A49C
    LDA EVTXPosiL,X             ; A49E
    CMP #$10                    ; A4A1
    BCC B1E4_A4D4               ; A4A3
    LDA Bonus200Touched         ; A4A5
    BNE B1E4_A4C9               ; A4A8
    LDA #$D0                    ; A4AA
    STA ObjSpeedYFrac,X         ; A4AC
    LDA #$FF                    ; A4AF
    STA ObjSpeedYLo,X           ; A4B1
    LDA #$FF                    ; A4B4
    STA ObjSpeedYHi,X           ; A4B6
    LDA #$D0                    ; A4B9
    STA ObjSpeedXFrac,X         ; A4BB
    LDA #$FF                    ; A4BE
    STA ObjSpeedXLo,X           ; A4C0
    LDA #$FF                    ; A4C3
    STA ObjSpeedXHi,X           ; A4C5
    RTS                         ; A4C8
B1E4_A4C9:
    LDA #$02                    ; A4C9
    STA ScoreAdd                ; A4CB
    JSR AddScore                ; A4CE
    JSR DrawScore               ; A4D1
B1E4_A4D4:
    JSR StopObjectXY            ; A4D4
    LDA #$00                    ; A4D7
    STA ObjHitClass,X           ; A4D9
    STA Bonus200Touched         ; A4DC
    LDA #$00                    ; A4DF
    STA EVTAction,X             ; A4E1
    LDA EVTConvert,X            ; A4E4
    AND #$8F                    ; A4E7
    ORA #$80                    ; A4E9
    STA EVTConvert,X            ; A4EB
    RTS                         ; A4EE
B1E4_A4EF:
; data region $3C84EF-$3C84EF (table): bank 1E4 $A4EF: the low byte of the first word ($A4F1, animation-set group 0) of object type 8's table, which the type table word at $A011 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A4F0 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A4F0 only as the second byte of this word); recordings read $A4F0, so the load before it read $A4EF. Its own read flag is also the dummy read after the RTS at $A4EE
    .addr B1E4_A4F1             ; A4EF
B1E4_A4F1:
    .addr B1E4_A4F3             ; A4F1
B1E4_A4F3:
    .addr B1E4_A4F7             ; A4F3
    .addr B1E4_A536             ; A4F5
B1E4_A4F7:
    .addr B1E4_A500             ; A4F7
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A500:
    INC Bonus500Timer           ; A500
    LDA Bonus500Timer           ; A503
    CMP Bonus500Interval        ; A506
    BCC B1E4_A535               ; A509
    LDA #$00                    ; A50B
    STA Bonus500Timer           ; A50D
B1E4_A510:
    JSR RandomFrom20ToEF        ; A510
    LDA RandomSeed              ; A513
    CMP #$C0                    ; A515
    BCS B1E4_A510               ; A517
    STA EVTXPosiL,X             ; A519
    LDA #$F0                    ; A51C
    STA EVTYPosiL,X             ; A51E
    LDA #$09                    ; A521
    STA ObjHitClass,X           ; A523
    LDA #$01                    ; A526
    STA EVTAction,X             ; A528
    LDA EVTConvert,X            ; A52B
    AND #$8F                    ; A52E
    ORA #$A0                    ; A530
    STA EVTConvert,X            ; A532
B1E4_A535:
    RTS                         ; A535
B1E4_A536:
; data region $3C8536-$3C8536 (table): bank 1E4 $A536: the low byte of the handler address ($A53F) that starts the record of object type 8, action 1 (action table word at $A4F5). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A537-$A539), which that code reaches only after loading byte 0 through the same pointer, so $A536 was read. Its own read flag is also the dummy read after the RTS at $A535
    .addr B1E4_A53F             ; A536
    .byte $10,$01,$00,$00,$00,$00,$22
B1E4_A53F:
    LDA EVTYPosiL,X             ; A53F
    CMP #$58                    ; A542
    BCC B1E4_A57C               ; A544
    LDA EVTXPosiL,X             ; A546
    CMP #$F0                    ; A549
    BCS B1E4_A57C               ; A54B
    LDA Bonus500Touched         ; A54D
    BNE B1E4_A571               ; A550
    LDA #$D0                    ; A552
    STA ObjSpeedYFrac,X         ; A554
    LDA #$FF                    ; A557
    STA ObjSpeedYLo,X           ; A559
    LDA #$FF                    ; A55C
    STA ObjSpeedYHi,X           ; A55E
    LDA #$20                    ; A561
    STA ObjSpeedXFrac,X         ; A563
    LDA #$00                    ; A566
    STA ObjSpeedXLo,X           ; A568
    LDA #$00                    ; A56B
    STA ObjSpeedXHi,X           ; A56D
    RTS                         ; A570
B1E4_A571:
    LDA #$05                    ; A571
    STA ScoreAdd                ; A573
    JSR AddScore                ; A576
    JSR DrawScore               ; A579
B1E4_A57C:
    JSR StopObjectXY            ; A57C
    LDA #$00                    ; A57F
    STA ObjHitClass,X           ; A581
    STA Bonus500Touched         ; A584
    LDA #$00                    ; A587
    STA EVTAction,X             ; A589
    LDA EVTConvert,X            ; A58C
    AND #$8F                    ; A58F
    ORA #$80                    ; A591
    STA EVTConvert,X            ; A593
    RTS                         ; A596
B1E4_A597:
; data region $3C8597-$3C8597 (table): bank 1E4 $A597: the low byte of the first word ($A599, animation-set group 0) of object type 9's table, which the type table word at $A013 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A598 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A598 only as the second byte of this word); recordings read $A598, so the load before it read $A597. Its own read flag is also the dummy read after the RTS at $A596
    .addr B1E4_A599             ; A597
B1E4_A599:
    .addr B1E4_A59B             ; A599
B1E4_A59B:
    .addr B1E4_A59F             ; A59B
    .addr B1E4_A5D1             ; A59D
B1E4_A59F:
    .addr B1E4_A5A8             ; A59F
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A5A8:
    INC Type9Timer              ; A5A8
    LDA Type9Timer              ; A5AB
    CMP #$FF                    ; A5AE
    BCC B1E4_A5D0               ; A5B0
    LDA #$00                    ; A5B2
    STA Type9Timer              ; A5B4
    LDA #$F0                    ; A5B7
    STA EVTXPosiL,X             ; A5B9
    LDA #$30                    ; A5BC
    STA EVTYPosiL,X             ; A5BE
    LDA #$01                    ; A5C1
    STA EVTAction,X             ; A5C3
    LDA EVTConvert,X            ; A5C6
    AND #$8F                    ; A5C9
    ORA #$A0                    ; A5CB
    STA EVTConvert,X            ; A5CD
B1E4_A5D0:
    RTS                         ; A5D0
B1E4_A5D1:
; data region $3C85D1-$3C85D1 (table): bank 1E4 $A5D1: the low byte of the handler address ($A5DB) that starts the record of object type 9, action 1 (action table word at $A59D). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A5D2-$A5D4), which that code reaches only after loading byte 0 through the same pointer, so $A5D1 was read. Its own read flag is also the dummy read after the RTS at $A5D0
    .addr B1E4_A5DB             ; A5D1
    .byte $10,$02,$00,$00,$00,$00,$23,$24
B1E4_A5DB:
    LDA EVTXPosiL,X             ; A5DB
    CMP #$10                    ; A5DE
    BCC B1E4_A5F2               ; A5E0
    LDA #$50                    ; A5E2
    STA ObjSpeedXFrac,X         ; A5E4
    LDA #$FF                    ; A5E7
    STA ObjSpeedXLo,X           ; A5E9
    LDA #$FF                    ; A5EC
    STA ObjSpeedXHi,X           ; A5EE
    RTS                         ; A5F1
B1E4_A5F2:
    JSR StopObjectXY            ; A5F2
    LDA #$00                    ; A5F5
    STA EVTAction,X             ; A5F7
    LDA EVTConvert,X            ; A5FA
    AND #$8F                    ; A5FD
    ORA #$80                    ; A5FF
    STA EVTConvert,X            ; A601
    RTS                         ; A604
B1E4_A605:
; data region $3C8605-$3C8605 (table): bank 1E4 $A605: the low byte of the first word ($A607, animation-set group 0) of object type 7's table, which the type table word at $A00F points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A606 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A606 only as the second byte of this word); recordings read $A606, so the load before it read $A605. Its own read flag is also the dummy read after the RTS at $A604
    .addr B1E4_A607             ; A605
B1E4_A607:
    .addr B1E4_A609             ; A607
B1E4_A609:
    .addr B1E4_A60D             ; A609
    .addr B1E4_A648             ; A60B
B1E4_A60D:
    .addr B1E4_A616             ; A60D
    .byte $10,$01,$00,$00,$00,$00
; data region $3C8615-$3C8615 (table): bank 1E4 $A615: the one entry ($FF, no sprite) of the frame list at +8 of the record $A60D of object type 7, action 0 (handler $A616, ticks $10, frame count 1 at +3); EVTActFun reads the list by LDA ($04),Y at $EA61 with ($04) = the record + 8 and Y = ObjAnimFrame, which stays 0 for a 1-frame list. Recordings read the record's bytes 0-7, so an object of type 7 ran with this list. The byte's read flag is also the wrong-page dummy read of the taken BCC $A715 at $A6F0
    .byte $FF
B1E4_A616:
    INC Type7Timer              ; A616
    LDA Type7Timer              ; A619
    CMP Type7Interval           ; A61C
    BCC B1E4_A647               ; A61F
    LDA #$00                    ; A621
    STA Type7Timer              ; A623
    JSR RandomFrom20ToEF        ; A626
    LDA RandomSeed              ; A629
    STA EVTXPosiL,X             ; A62B
    LDA #$F0                    ; A62E
    STA EVTYPosiL,X             ; A630
    LDA #$08                    ; A633
    STA ObjHitClass,X           ; A635
    LDA #$01                    ; A638
    STA EVTAction,X             ; A63A
    LDA EVTConvert,X            ; A63D
    AND #$8F                    ; A640
    ORA #$A0                    ; A642
    STA EVTConvert,X            ; A644
B1E4_A647:
    RTS                         ; A647
B1E4_A648:
; data region $3C8648-$3C8648 (table): bank 1E4 $A648: the low byte of the handler address ($A654) that starts the record of object type 7, action 1 (action table word at $A60B). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A649-$A64B), which that code reaches only after loading byte 0 through the same pointer, so $A648 was read. Its own read flag is also the dummy read after the RTS at $A647
    .addr B1E4_A654             ; A648
    .byte $10,$04,$00,$00,$00,$00,$15,$16,$17,$18
B1E4_A654:
    LDA EVTYPosiL,X             ; A654
    CMP #$50                    ; A657
    BCC B1E4_A681               ; A659
    LDA EVTXPosiL,X             ; A65B
    CMP #$05                    ; A65E
    BCC B1E4_A681               ; A660
    LDA #$80                    ; A662
    STA ObjSpeedYFrac,X         ; A664
    LDA #$FF                    ; A667
    STA ObjSpeedYLo,X           ; A669
    LDA #$FF                    ; A66C
    STA ObjSpeedYHi,X           ; A66E
    LDA #$80                    ; A671
    STA ObjSpeedXFrac,X         ; A673
    LDA #$FF                    ; A676
    STA ObjSpeedXLo,X           ; A678
    LDA #$FF                    ; A67B
    STA ObjSpeedXHi,X           ; A67D
    RTS                         ; A680
B1E4_A681:
    JSR StopObjectXY            ; A681
    LDA #$00                    ; A684
    STA ObjHitClass,X           ; A686
    LDA #$00                    ; A689
    STA EVTAction,X             ; A68B
    LDA EVTConvert,X            ; A68E
    AND #$8F                    ; A691
    ORA #$80                    ; A693
    STA EVTConvert,X            ; A695
    RTS                         ; A698
B1E4_A699:
; data region $3C8699-$3C8699 (table): bank 1E4 $A699: the low byte of the first word ($A69B, animation-set group 0) of object type 10's table, which the type table word at $A015 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A69A by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A69A only as the second byte of this word); recordings read $A69A, so the load before it read $A699. Its own read flag is also the dummy read after the RTS at $A698
    .addr B1E4_A69B             ; A699
B1E4_A69B:
    .addr B1E4_A69D             ; A69B
B1E4_A69D:
    .addr B1E4_A69F             ; A69D
B1E4_A69F:
    .addr B1E4_A6A8             ; A69F
    .byte $10,$01,$00,$00,$00,$00,$10
B1E4_A6A8:
    LDA PauseState              ; A6A8
    BNE B1E4_A6B0               ; A6AA
    JSR ClearObject             ; A6AC
    RTS                         ; A6AF
B1E4_A6B0:
    LDA #$80                    ; A6B0
    STA EVTSpeed,X              ; A6B2
    LDA #$88                    ; A6B5
    STA EVTDispY,X              ; A6B7
    LDA #$80                    ; A6BA
    STA EVTDispX,X              ; A6BC
    LDA ObjFrame,X              ; A6BF
    CMP #$FF                    ; A6C2
    BEQ B1E4_A6CA               ; A6C4
    LDA #$80                    ; A6C6
    STA PauseState              ; A6C8
B1E4_A6CA:
    RTS                         ; A6CA
B1E4_A6CB:
; data region $3C86CB-$3C86CB (table): bank 1E4 $A6CB: the low byte of the first word ($A6CD, animation-set group 0) of object type 11's table, which the type table word at $A017 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A6CC by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A6CC only as the second byte of this word); recordings read $A6CC, so the load before it read $A6CB. Its own read flag is also the dummy read after the RTS at $A6CA
    .addr B1E4_A6CD             ; A6CB
B1E4_A6CD:
    .addr B1E4_A6CF             ; A6CD
B1E4_A6CF:
    .addr B1E4_A6D3             ; A6CF
    .addr B1E4_A716             ; A6D1
B1E4_A6D3:
    .addr B1E4_A6DC             ; A6D3
    .byte $10,$01,$00,$00,$00,$00,$FF
B1E4_A6DC:
    LDA Difficulty              ; A6DC
    BEQ B1E4_A715               ; A6DF
    LDA FrameCounter            ; A6E1
    AND #$0F                    ; A6E3
    BNE B1E4_A715               ; A6E5
    INC Type11Timer             ; A6E7
    LDA Type11Timer             ; A6EA
    CMP Type11Interval          ; A6ED
    BCC B1E4_A715               ; A6F0
    LDA #$00                    ; A6F2
    STA Type11Timer             ; A6F4
    LDA #$08                    ; A6F7
    STA EVTXPosiL,X             ; A6F9
    LDA #$88                    ; A6FC
    STA EVTYPosiL,X             ; A6FE
    LDA #$05                    ; A701
    STA ObjHitClass,X           ; A703
    LDA #$01                    ; A706
    STA EVTAction,X             ; A708
    LDA EVTConvert,X            ; A70B
    AND #$8F                    ; A70E
    ORA #$A0                    ; A710
    STA EVTConvert,X            ; A712
B1E4_A715:
    RTS                         ; A715
B1E4_A716:
; data region $3C8716-$3C8716 (table): bank 1E4 $A716: the low byte of the handler address ($A722) that starts the record of object type 11, action 1 (action table word at $A6D1). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A717-$A719), which that code reaches only after loading byte 0 through the same pointer, so $A716 was read. Its own read flag is also the dummy read after the RTS at $A715
    .addr B1E4_A722             ; A716
    .byte $10,$04,$00,$00,$00,$00,$25,$26
; data region $3C8720-$3C8721 (table): frame entries 2-3 ($27,$28) of the action record $A716 (count $04 at +3, ticks $10): read by EVTActFun ($EA61, Y = ObjAnimFrame 0-3) as the animation steps; recorded play did not step past entry 1 of this record
    .byte $27,$28
B1E4_A722:
    LDA EVTXPosiL,X             ; A722
    CMP #$F0                    ; A725
    BCS B1E4_A739               ; A727
    LDA #$60                    ; A729
    STA ObjSpeedXFrac,X         ; A72B
    LDA #$00                    ; A72E
    STA ObjSpeedXLo,X           ; A730
    LDA #$00                    ; A733
    STA ObjSpeedXHi,X           ; A735
    RTS                         ; A738
B1E4_A739:
    JSR StopObjectXY            ; A739
    LDA #$00                    ; A73C
    STA ObjHitClass,X           ; A73E
    LDA #$00                    ; A741
    STA EVTAction,X             ; A743
    LDA EVTConvert,X            ; A746
    AND #$8F                    ; A749
    ORA #$80                    ; A74B
    STA EVTConvert,X            ; A74D
    RTS                         ; A750
StopObjectXY:
; StopObjectX then StopObjectY
    JSR StopObjectX             ; A751
    JSR StopObjectY             ; A754
    RTS                         ; A757
RandomFrom20ToEF:
; RandomNext until RandomSeed is in $20-$EF
    JSR RandomNext              ; A758
    LDA RandomSeed              ; A75B
    CMP #$20                    ; A75D
    BCC RandomFrom20ToEF        ; A75F
    CMP #$F0                    ; A761
    BCS RandomFrom20ToEF        ; A763
    RTS                         ; A765
RandomBelow6:
; RandomNext until the low nibble of RandomSeed is below 6
    JSR RandomNext              ; A766
    LDA RandomSeed              ; A769
    AND #$0F                    ; A76B
    CMP #$06                    ; A76D
    BCS RandomBelow6            ; A76F
    RTS                         ; A771
RandomFrom50ToEF:
; RandomNext until RandomSeed is in $50-$EF
    JSR RandomNext              ; A772
    LDA RandomSeed              ; A775
    CMP #$50                    ; A777
    BCC RandomFrom50ToEF        ; A779
    CMP #$F0                    ; A77B
    BCS RandomFrom50ToEF        ; A77D
    RTS                         ; A77F
B1E4_A780:
; data region $3C8780-$3C8780 (table): bank 1E4 $A780: the first byte ($10, the X position) of entry 0 of the 16 2-byte entries read by LDA $A780,Y at $A257 and LDA $A781,Y at $A25D with Y = 2 x (RandomSeed AND $0F) (AND #$0F / ASL A / TAY at $A253). Recordings read the second byte $A781, which only the load at $A25D with Y = 0 reaches (Y is even), so the load before it read $A780. Its own read flag is also the dummy read after the RTS at $A77F
    .byte $10
B1E4_A781:
    .byte $10,$40,$20,$70,$30,$A0,$40,$D0,$50,$D0,$50
B1E4_A78C:
    .byte $28
B1E4_A78D:
    .byte $55,$58,$60,$88,$75,$B8,$45,$E8,$F5,$28,$55
B1E4_A798:
    RTS                         ; A798
HandlePlayerHit:
; when not already hit ($0579) and touched: class 6 sets $0581, class 9 sets $0583 (both sound $12); any other loses a life ($057B, sound $14, DrawLives) and sets $0579
    LDA PlayerHit               ; A799
    BNE B1E4_A798               ; A79C
    LDA ObjHitBy,X              ; A79E
    AND #$40                    ; A7A1
    BEQ B1E4_A798               ; A7A3
    LDA ObjHitBy,X              ; A7A5
    AND #$3F                    ; A7A8
    TAY                         ; A7AA
    LDA ObjHitClass,Y           ; A7AB
    AND #$0F                    ; A7AE
    CMP #$06                    ; A7B0
    BNE B1E4_A7C4               ; A7B2
    LDA #$12                    ; A7B4
    STA SndRequest              ; A7B6
    LDA #$00                    ; A7B9
    STA PlayerHit               ; A7BB
    LDA #$01                    ; A7BE
    STA Bonus200Touched         ; A7C0
    RTS                         ; A7C3
B1E4_A7C4:
    CMP #$09                    ; A7C4
    BNE B1E4_A7D8               ; A7C6
    LDA #$12                    ; A7C8
    STA SndRequest              ; A7CA
    LDA #$00                    ; A7CD
    STA PlayerHit               ; A7CF
    LDA #$01                    ; A7D2
    STA Bonus500Touched         ; A7D4
    RTS                         ; A7D7
B1E4_A7D8:
    LDA #$14                    ; A7D8
    STA SndRequest              ; A7DA
    DEC Lives                   ; A7DD
    JSR DrawLives               ; A7E0
    LDA #$01                    ; A7E3
    STA PlayerHit               ; A7E5
    RTS                         ; A7E8
DispatchGameState:
; jump-table target of StateMajor4: JumpTableA on the low nibble of StateMajor to State40-State44
    LDA StateMajor              ; A7E9
    AND #$0F                    ; A7EB
    JSR JumpTableA              ; A7ED
    .word State40               ; A7F0
    .word State41               ; A7F2
    .word State42               ; A7F4
; data region $3C87F6-$3C87F9 (table): entries 3 and 4 (words State43 $A86A and State44 $A86B, each an RTS) of the jump table after JSR JumpTableA at $A7ED in DispatchGameState, indexed by StateMajor & $0F (0-4); states $43/$44 did not occur in recorded play
    .word State43               ; A7F6
    .word State44               ; A7F8
State40:
    LDA #$A8                    ; A7FA
    STA PPUCTRL_Shadow          ; A7FC
    LDA PPUMASK_Shadow          ; A7FE
    ORA #$1E                    ; A800
    STA PPUMASK_Shadow          ; A802
    LDA #$40                    ; A804
    STA Reg2010_Shadow          ; A806
    LDA #$00                    ; A808
    STA SndRequest              ; A80A
    LDA #$03                    ; A80D
    STA Lives                   ; A80F
    LDA #$00                    ; A812
    JSR SetScoreDigits          ; A814
    LDA #$41                    ; A817
    JSR SetStateMajor           ; A819
    RTS                         ; A81C
State41:
    LDA #$00                    ; A81D
    STA StageNumber             ; A81F
    JSR LoadStage               ; A821
    LDA #$00                    ; A824
    STA StageStartNametable     ; A826
    STA StageStartScrollY       ; A828
    STA StageStartScrollX       ; A82A
    JSR SpawnAllObjects         ; A82C
    JSR ResetRoundVars          ; A82F
    JSR DrawLives               ; A832
    JSR DrawScore               ; A835
    JSR UpdateDifficulty        ; A838
    LDA #$42                    ; A83B
    JSR SetStateMajor           ; A83D
    RTS                         ; A840
State42:
    LDA CrashDone               ; A841
    BEQ B1E4_A85B               ; A844
    JSR ClearAllObjects         ; A846
    LDA Lives                   ; A849
    BEQ B1E4_A854               ; A84C
    LDA #$41                    ; A84E
    JSR SetStateMajor           ; A850
    RTS                         ; A853
B1E4_A854:
    JSR DrawGameOverBlock       ; A854
    JSR WaitThenReturnToMenu    ; A857
    RTS                         ; A85A
B1E4_A85B:
    LDA PlayerCrashing          ; A85B
    BNE B1E4_A863               ; A85E
    JSR HandlePause             ; A860
B1E4_A863:
    JSR UpdateDifficulty        ; A863
    JSR CyclePalette            ; A866
    RTS                         ; A869
State43:
    RTS                         ; A86A
State44:
    RTS                         ; A86B
SpawnAllObjects:
; calls the eleven spawners below (types 0-9 and 11)
    JSR SpawnPlayer             ; A86C
    JSR SpawnBonus200           ; A86F
    JSR SpawnType2Object        ; A872
    JSR SpawnType3Object        ; A875
    JSR SpawnType4Object        ; A878
    JSR SpawnType5Object        ; A87B
    JSR SpawnType6Object        ; A87E
    JSR SpawnType7Object        ; A881
    JSR SpawnBonus500           ; A884
    JSR SpawnType9Object        ; A887
    JSR SpawnType11Object       ; A88A
    RTS                         ; A88D
SpawnPlayer:
; object type 0 at X $88, Y $80 into slot 0, hit class 1
    LDA #$00                    ; A88E
    STA SpawnType               ; A890
    LDA #$80                    ; A893
    STA SpawnY                  ; A895
    LDA #$00                    ; A898
    STA SpawnYHi                ; A89A
    LDA #$88                    ; A89D
    STA SpawnX                  ; A89F
    LDA #$00                    ; A8A2
    STA SpawnXHi                ; A8A4
    LDA #$02                    ; A8A7
    STA SpawnSpriteAttr         ; A8A9
    LDA #$01                    ; A8AC
    STA SpawnHitClass           ; A8AE
    JSR FillSpawnRecord         ; A8B1
    JSR SpawnObjectSlot0        ; A8B4
    RTS                         ; A8B7
SpawnType2Object:
; object type 2, hit class 2, slots 1-13
    LDA #$02                    ; A8B8
    STA SpawnType               ; A8BA
    LDA #$00                    ; A8BD
    STA SpawnY                  ; A8BF
    STA SpawnYHi                ; A8C2
    STA SpawnX                  ; A8C5
    STA SpawnXHi                ; A8C8
    LDA #$6A                    ; A8CB
    STA SpawnSpriteAttr         ; A8CD
    LDA #$02                    ; A8D0
    STA SpawnHitClass           ; A8D2
    JSR FillSpawnRecord         ; A8D5
    JSR SpawnObjectSlots1to13   ; A8D8
    RTS                         ; A8DB
SpawnType3Object:
; object type 3, hit class 3, slots 1-13
    LDA #$03                    ; A8DC
    STA SpawnType               ; A8DE
    LDA #$00                    ; A8E1
    STA SpawnY                  ; A8E3
    STA SpawnYHi                ; A8E6
    STA SpawnX                  ; A8E9
    STA SpawnXHi                ; A8EC
    LDA #$6A                    ; A8EF
    STA SpawnSpriteAttr         ; A8F1
    LDA #$03                    ; A8F4
    STA SpawnHitClass           ; A8F6
    JSR FillSpawnRecord         ; A8F9
    JSR SpawnObjectSlots1to13   ; A8FC
    RTS                         ; A8FF
SpawnType4Object:
; object type 4, hit class 4, slots 1-13
    LDA #$04                    ; A900
    STA SpawnType               ; A902
    LDA #$00                    ; A905
    STA SpawnY                  ; A907
    STA SpawnYHi                ; A90A
    STA SpawnX                  ; A90D
    STA SpawnXHi                ; A910
    LDA #$4A                    ; A913
    STA SpawnSpriteAttr         ; A915
    LDA #$04                    ; A918
    STA SpawnHitClass           ; A91A
    JSR FillSpawnRecord         ; A91D
    JSR SpawnObjectSlots1to13   ; A920
    RTS                         ; A923
SpawnType5Object:
; object type 5, hit class 5, slots 1-13
    LDA #$05                    ; A924
    STA SpawnType               ; A926
    LDA #$00                    ; A929
    STA SpawnY                  ; A92B
    STA SpawnYHi                ; A92E
    STA SpawnX                  ; A931
    STA SpawnXHi                ; A934
    LDA #$4A                    ; A937
    STA SpawnSpriteAttr         ; A939
    LDA #$05                    ; A93C
    STA SpawnHitClass           ; A93E
    JSR FillSpawnRecord         ; A941
    JSR SpawnObjectSlots1to13   ; A944
    RTS                         ; A947
SpawnBonus200:
; object type 1, hit class 6: touching it sets $0581 and its handler adds 2 to the score ($0580, AddScore)
    LDA #$01                    ; A948
    STA SpawnType               ; A94A
    LDA #$00                    ; A94D
    STA SpawnY                  ; A94F
    STA SpawnYHi                ; A952
    STA SpawnX                  ; A955
    STA SpawnXHi                ; A958
    LDA #$4A                    ; A95B
    STA SpawnSpriteAttr         ; A95D
    LDA #$06                    ; A960
    STA SpawnHitClass           ; A962
    JSR FillSpawnRecord         ; A965
    JSR SpawnObjectSlots1to13   ; A968
    RTS                         ; A96B
SpawnBonus500:
; object type 8, hit class 9: touching it sets $0583 and its handler adds 5 to the score ($0580, AddScore)
    LDA #$08                    ; A96C
    STA SpawnType               ; A96E
    LDA #$00                    ; A971
    STA SpawnY                  ; A973
    STA SpawnYHi                ; A976
    STA SpawnX                  ; A979
    STA SpawnXHi                ; A97C
    LDA #$4A                    ; A97F
    STA SpawnSpriteAttr         ; A981
    LDA #$09                    ; A984
    STA SpawnHitClass           ; A986
    JSR FillSpawnRecord         ; A989
    JSR SpawnObjectSlots1to13   ; A98C
    RTS                         ; A98F
SpawnType9Object:
; object type 9, slots 1-13; does not set the hit class $0C0A, so it keeps the previous spawn's (9 when called from SpawnAllObjects)
    LDA #$09                    ; A990
    STA SpawnType               ; A992
    LDA #$00                    ; A995
    STA SpawnY                  ; A997
    STA SpawnYHi                ; A99A
    STA SpawnX                  ; A99D
    STA SpawnXHi                ; A9A0
    LDA #$4A                    ; A9A3
    STA SpawnSpriteAttr         ; A9A5
    JSR FillSpawnRecord         ; A9A8
    JSR SpawnObjectSlots1to13   ; A9AB
    RTS                         ; A9AE
SpawnType6Object:
; object type 6, hit class 7, slots 1-13
    LDA #$06                    ; A9AF
    STA SpawnType               ; A9B1
    LDA #$00                    ; A9B4
    STA SpawnY                  ; A9B6
    STA SpawnYHi                ; A9B9
    STA SpawnX                  ; A9BC
    STA SpawnXHi                ; A9BF
    LDA #$2A                    ; A9C2
    STA SpawnSpriteAttr         ; A9C4
    LDA #$07                    ; A9C7
    STA SpawnHitClass           ; A9C9
    JSR FillSpawnRecord         ; A9CC
    JSR SpawnObjectSlots1to13   ; A9CF
    RTS                         ; A9D2
SpawnType7Object:
; object type 7, hit class 8, slots 1-13
    LDA #$07                    ; A9D3
    STA SpawnType               ; A9D5
    LDA #$00                    ; A9D8
    STA SpawnY                  ; A9DA
    STA SpawnYHi                ; A9DD
    STA SpawnX                  ; A9E0
    STA SpawnXHi                ; A9E3
    LDA #$2A                    ; A9E6
    STA SpawnSpriteAttr         ; A9E8
    LDA #$08                    ; A9EB
    STA SpawnHitClass           ; A9ED
    JSR FillSpawnRecord         ; A9F0
    JSR SpawnObjectSlots1to13   ; A9F3
    RTS                         ; A9F6
SpawnType11Object:
; object type 11, hit class 5, slots 1-13
    LDA #$0B                    ; A9F7
    STA SpawnType               ; A9F9
    LDA #$00                    ; A9FC
    STA SpawnY                  ; A9FE
    STA SpawnYHi                ; AA01
    STA SpawnX                  ; AA04
    STA SpawnXHi                ; AA07
    LDA #$4A                    ; AA0A
    STA SpawnSpriteAttr         ; AA0C
    LDA #$05                    ; AA0F
    STA SpawnHitClass           ; AA11
    JSR FillSpawnRecord         ; AA14
    JSR SpawnObjectSlots1to13   ; AA17
    RTS                         ; AA1A
FillSpawnRecord:
; the common fields of the spawn record at $0C02 (action 0, HP $FF, bank 8, $0AB0 = $0A) and $04/$05 = $0C02
    LDA #$00                    ; AA1B
    STA SpawnAction             ; AA1D
    LDA #$00                    ; AA20
    STA SpawnAnimSet            ; AA22
    LDA #$00                    ; AA25
    STA SpawnAngle              ; AA27
    LDA #$00                    ; AA2A
    STA SpawnFlags              ; AA2C
    LDA #$FF                    ; AA2F
    STA SpawnHealth             ; AA31
    LDA #$00                    ; AA34
    STA SpawnDamage             ; AA36
    LDA #$08                    ; AA39
    STA SpawnProBank            ; AA3B
    LDA #$0A                    ; AA3E
    STA SpawnFrameBank          ; AA40
    LDA #$00                    ; AA43
    STA SpawnByte15             ; AA45
    LDA #$02                    ; AA48
    STA $04                     ; AA4A
    LDA #$0C                    ; AA4C
    STA $05                     ; AA4E
    RTS                         ; AA50
ResetRoundVars:
; zeroes $056F-$0572 (spawn timers) and the flags $0579, $057A, $0581, $058E, $0593
    LDA #$00                    ; AA51
    STA ResetRoundUnused        ; AA53
    STA Type2Timer              ; AA56
    STA Type3Timer              ; AA59
    STA Type4Timer              ; AA5C
    STA PlayerHit               ; AA5F
    STA CrashDone               ; AA62
    STA PlayerCrashing          ; AA65
    STA PaletteCycleFlag        ; AA68
    STA Bonus200Touched         ; AA6B
    RTS                         ; AA6E
B1E4_AA6F:
; data region $3C8A6F-$3C8A6F (palette): bank 1E4 $AA6F: byte 0 ($02) of set 0 of the two 8-byte colour sets that CyclePalette copies to the palette buffer by LDA $AA6F,Y .. $AA76,Y at $AA94-$AABE with Y = 8 x PaletteCycleFlag $057A (ASL A three times / TAY at $AA90). Recordings read byte 1 of set 0 at $AA70, which only LDA $AA70,Y at $AA9A with Y = 0 reaches (Y is a multiple of 8), so the load before it read $AA6F. Its own read flag is also the dummy read after the RTS at $AA6E
    .byte $02
B1E4_AA70:
    .byte $21
B1E4_AA71:
    .byte $01
B1E4_AA72:
    .byte $11
B1E4_AA73:
    .byte $2C
B1E4_AA74:
    .byte $20
B1E4_AA75:
    .byte $12
B1E4_AA76:
    .byte $3C,$02,$21,$11,$01,$20,$2C,$3C,$12
CyclePalette:
; every 16 frames toggles $057A and copies one of two 8-byte sets to palette entries $0401-$0403, $0420-$0423, $0440
    LDA FrameCounter            ; AA7F
    AND #$0F                    ; AA81
    BNE B1E4_AA8D               ; AA83
    LDA PaletteCycleFlag        ; AA85
    EOR #$01                    ; AA88
    STA PaletteCycleFlag        ; AA8A
B1E4_AA8D:
    LDA PaletteCycleFlag        ; AA8D
    ASL A                       ; AA90
    ASL A                       ; AA91
    ASL A                       ; AA92
    TAY                         ; AA93
    LDA B1E4_AA6F,Y             ; AA94
    STA PaletteBytes+1          ; AA97
    LDA B1E4_AA70,Y             ; AA9A
    STA PaletteBytes+2          ; AA9D
    LDA B1E4_AA71,Y             ; AAA0
    STA PaletteBytes+3          ; AAA3
    LDA B1E4_AA72,Y             ; AAA6
    STA PaletteBytes+32         ; AAA9
    LDA B1E4_AA73,Y             ; AAAC
    STA PaletteBytes+33         ; AAAF
    LDA B1E4_AA74,Y             ; AAB2
    STA PaletteBytes+34         ; AAB5
    LDA B1E4_AA75,Y             ; AAB8
    STA PaletteBytes+35         ; AABB
    LDA B1E4_AA76,Y             ; AABE
    STA PaletteBytes+64         ; AAC1
    RTS                         ; AAC4
DrawLives:
; QueueScreenBlockX2 of a 5x1 block picked by the lives $057B to PPU $00C6, then waits a frame
    LDA Lives                   ; AAC5
    ASL A                       ; AAC8
    TAY                         ; AAC9
    LDA B1E4_AAF1,Y             ; AACA
    STA $05                     ; AACD
    LDA B1E4_AAF2,Y             ; AACF
    STA $04                     ; AAD2
    LDA #$C6                    ; AAD4
    STA $02                     ; AAD6
    LDA #$00                    ; AAD8
    STA $03                     ; AADA
    LDA #$05                    ; AADC
    STA $06                     ; AADE
    LDA #$01                    ; AAE0
    STA $07                     ; AAE2
    JSR QueueScreenBlockX2      ; AAE4
    LDA NMIFlag                 ; AAE7
    AND #$7F                    ; AAE9
    STA NMIFlag                 ; AAEB
    JSR WaitNMI                 ; AAED
    RTS                         ; AAF0
B1E4_AAF1:
; data region $3C8AF1-$3C8AF1 (table): bank 1E4 $AAF1: the first byte ($08) of entry 0 of the lives block source table (2 bytes per lives count), read by LDA $AAF1,Y at $AACA in DrawLives with Y = 2 x Lives $057B (ASL A / TAY at $AAC8). Recordings read the second byte $AAF2, which only LDA $AAF2,Y at $AACF with Y = 0 reaches (Y is even), so the load before it read $AAF1. Its own read flag is also the dummy read after the RTS at $AAF0
    .byte $08
B1E4_AAF2:
    .byte $1E,$08,$14,$08,$0A,$08,$00
SetScoreDigits:
; A to the four score digits $057C-$057F
    STA ScoreDigits             ; AAF9
    STA ScoreDigits+1           ; AAFC
    STA ScoreDigits+2           ; AAFF
    STA ScoreDigits+3           ; AB02
    RTS                         ; AB05
DrawScore:
; the four score digits $057C-$057F at PPU $00EE-$00F4 through QueueDigitTile
    LDA ScoreDigits             ; AB06
    ASL A                       ; AB09
    TAY                         ; AB0A
    LDA #$EE                    ; AB0B
    STA $02                     ; AB0D
    LDA #$00                    ; AB0F
    STA $03                     ; AB11
    JSR QueueDigitTile          ; AB13
    LDA ScoreDigits+1           ; AB16
    ASL A                       ; AB19
    TAY                         ; AB1A
    LDA #$F0                    ; AB1B
    STA $02                     ; AB1D
    LDA #$00                    ; AB1F
    STA $03                     ; AB21
    JSR QueueDigitTile          ; AB23
    LDA ScoreDigits+2           ; AB26
    ASL A                       ; AB29
    TAY                         ; AB2A
    LDA #$F2                    ; AB2B
    STA $02                     ; AB2D
    LDA #$00                    ; AB2F
    STA $03                     ; AB31
    JSR QueueDigitTile          ; AB33
    LDA ScoreDigits+3           ; AB36
    ASL A                       ; AB39
    TAY                         ; AB3A
    LDA #$F4                    ; AB3B
    STA $02                     ; AB3D
    LDA #$00                    ; AB3F
    STA $03                     ; AB41
    JSR QueueDigitTile          ; AB43
    RTS                         ; AB46
QueueDigitTile:
; QueueScreenBlockX2 of one tile (screen offset from a table by Y) to PPU ($02)
    LDA B1E4_AB5D,Y             ; AB47
    STA $04                     ; AB4A
    LDA B1E4_AB5E,Y             ; AB4C
    STA $05                     ; AB4F
    LDA #$01                    ; AB51
    STA $06                     ; AB53
    LDA #$01                    ; AB55
    STA $07                     ; AB57
    JSR QueueScreenBlockX2      ; AB59
    RTS                         ; AB5C
B1E4_AB5D:
; data region $3C8B5D-$3C8B5D (table): bank 1E4 $AB5D: the low byte of entry 0 (digit 0) of the digit tile table (10 words), read by LDA $AB5D,Y at $AB47 in QueueDigitTile with Y = 2 x a score digit (ASL A / TAY before each of the four JSR $AB47 in DrawScore). Recordings read its high byte $AB5E, which only LDA $AB5E,Y at $AB4C with Y = 0 reaches (Y is even), so the load before it read $AB5D. Its own read flag is also the dummy read after the RTS at $AB5C
    .byte $80
B1E4_AB5E:
    .byte $08
; data region $3C8B5F-$3C8B70 (table): QueueDigitTile $AB47: screen-offset words for digits 1-9 of the table at $AB5D, indexed by digit*2 (score digits $057C-$057F, 0-9 kept by AddScore $AB71 / DrawScore $AB06)
    .byte $82,$08,$84,$08,$86,$08,$88,$08,$8A,$08,$8C,$08,$8E,$08,$90,$08
    .byte $92,$08
AddScore:
; adds $0580 to the four score digits $057C-$057F one unit at a time with decimal carry, 9999 at most
    LDA ScoreAdd                ; AB71
    BEQ B1E4_ABB8               ; AB74
    LDA ScoreDigits+3           ; AB76
    CMP #$09                    ; AB79
    BNE B1E4_ABB9               ; AB7B
    LDA #$00                    ; AB7D
    STA ScoreDigits+3           ; AB7F
    LDA ScoreDigits+2           ; AB82
    CMP #$09                    ; AB85
    BNE B1E4_ABC2               ; AB87
    LDA #$00                    ; AB89
    STA ScoreDigits+2           ; AB8B
    LDA ScoreDigits+1           ; AB8E
    CMP #$09                    ; AB91
    BNE B1E4_ABCB               ; AB93
    LDA #$00                    ; AB95
    STA ScoreDigits+1           ; AB97
    LDA ScoreDigits             ; AB9A
    CMP #$09                    ; AB9D
    BEQ B1E4_ABAA               ; AB9F
    INC ScoreDigits             ; ABA1
    DEC ScoreAdd                ; ABA4
    JMP AddScore                ; ABA7
B1E4_ABAA:
    LDA #$09                    ; ABAA
    STA ScoreDigits             ; ABAC
    STA ScoreDigits+1           ; ABAF
    STA ScoreDigits+2           ; ABB2
    STA ScoreDigits+3           ; ABB5
B1E4_ABB8:
    RTS                         ; ABB8
B1E4_ABB9:
    INC ScoreDigits+3           ; ABB9
    DEC ScoreAdd                ; ABBC
    JMP AddScore                ; ABBF
B1E4_ABC2:
    INC ScoreDigits+2           ; ABC2
    DEC ScoreAdd                ; ABC5
    JMP AddScore                ; ABC8
B1E4_ABCB:
    INC ScoreDigits+1           ; ABCB
    DEC ScoreAdd                ; ABCE
    JMP AddScore                ; ABD1
UpdateDifficulty:
; picks the level $058D from the score digits, then LoadDifficulty
    LDA ScoreDigits             ; ABD4
    BEQ B1E4_ABE2               ; ABD7
    LDA #$04                    ; ABD9
    STA Difficulty              ; ABDB
    JSR LoadDifficulty          ; ABDE
    RTS                         ; ABE1
B1E4_ABE2:
    LDA ScoreDigits+1           ; ABE2
    BEQ B1E4_AC0D               ; ABE5
    CMP #$04                    ; ABE7
    BCC B1E4_ABF4               ; ABE9
    LDA #$04                    ; ABEB
    STA Difficulty              ; ABED
    JSR LoadDifficulty          ; ABF0
    RTS                         ; ABF3
B1E4_ABF4:
    LDA ScoreDigits+1           ; ABF4
    CMP #$02                    ; ABF7
    BEQ B1E4_AC04               ; ABF9
    LDA #$03                    ; ABFB
    STA Difficulty              ; ABFD
    JSR LoadDifficulty          ; AC00
    RTS                         ; AC03
B1E4_AC04:
    LDA #$02                    ; AC04
    STA Difficulty              ; AC06
    JSR LoadDifficulty          ; AC09
    RTS                         ; AC0C
B1E4_AC0D:
    LDA ScoreDigits+2           ; AC0D
    CMP #$05                    ; AC10
    BCC B1E4_AC1D               ; AC12
    LDA #$01                    ; AC14
    STA Difficulty              ; AC16
    JSR LoadDifficulty          ; AC19
    RTS                         ; AC1C
B1E4_AC1D:
    LDA #$00                    ; AC1D
    STA Difficulty              ; AC1F
    JSR LoadDifficulty          ; AC22
    RTS                         ; AC25
LoadDifficulty:
; seven bytes for level $058D from a table: spawn intervals $0585, $0588-$058C and $0590
    LDA Difficulty              ; AC26
    ASL A                       ; AC29
    ASL A                       ; AC2A
    ASL A                       ; AC2B
    TAY                         ; AC2C
    LDA B1E4_AC58,Y             ; AC2D
    STA Type2Interval           ; AC30
    LDA B1E4_AC59,Y             ; AC33
    STA Type5Interval           ; AC36
    LDA B1E4_AC5A,Y             ; AC39
    STA Type6Interval           ; AC3C
    LDA B1E4_AC5B,Y             ; AC3F
    STA Type7Interval           ; AC42
    LDA B1E4_AC5C,Y             ; AC45
    STA Bonus200Interval        ; AC48
    LDA B1E4_AC5D,Y             ; AC4B
    STA Bonus500Interval        ; AC4E
    LDA B1E4_AC5E,Y             ; AC51
    STA Type11Interval          ; AC54
    RTS                         ; AC57
B1E4_AC58:
; data region $3C8C58-$3C8C58 (table): bank 1E4 $AC58: byte 0 ($FF, the type 2 spawn interval) of entry 0 of the 8-byte difficulty entries read by LDA $AC58,Y at $AC2D in LoadDifficulty with Y = 8 x Difficulty $058D (ASL A three times / TAY at $AC29). Recordings read byte 1 of entry 0 at $AC59, which only LDA $AC59,Y at $AC33 with Y = 0 reaches (Y is a multiple of 8), so the load before it read $AC58. Its own read flag is also the dummy read after the RTS at $AC57
    .byte $FF
B1E4_AC59:
    .byte $A0
B1E4_AC5A:
    .byte $B0
B1E4_AC5B:
    .byte $D0
B1E4_AC5C:
    .byte $80
B1E4_AC5D:
    .byte $F0
B1E4_AC5E:
    .byte $98,$00
; data region $3C8C60-$3C8C66 (table): LoadDifficulty $AC26: level 1 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8; $058D is set only to the constants 0-4 by UpdateDifficulty $ABD4
    .byte $F0,$90,$A6,$C8,$90,$F0,$D0,$00
; data region $3C8C68-$3C8C6E (table): LoadDifficulty $AC26: level 2 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8 ($058D only 0-4)
    .byte $D8,$A0,$A0,$C0,$A0,$F0,$98,$00
; data region $3C8C70-$3C8C76 (table): LoadDifficulty $AC26: level 3 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8 ($058D only 0-4)
    .byte $C0,$A0,$A0,$C0,$B0,$F0,$78,$00
; data region $3C8C78-$3C8C7E (table): LoadDifficulty $AC26: level 4 entry (bytes +0..+6 of 8) of the table at $AC58 indexed by $058D*8 ($058D only 0-4)
    .byte $A0,$A0,$A0,$C0,$B0,$F0,$60
; data region $3C8C7F-$3C8C7F (unused): byte +7 ($00) of the level-4 entry of the 8-byte difficulty table $AC58: LoadDifficulty ($AC26) reads only bytes +0..+6 of an entry (the last read is LDA $AC5E,Y at $AC51); the +7 bytes of the other entries are the same $00
    .byte $00
SpawnPauseObject:
; called only by HandlePause (JSR $AC80 at $E8F6) when $3F is 0 and PadPressed bit 4 is set; object type 10 at X $80, Y $88, HP $FF
    LDY #$00                    ; AC80
    LDA #$0A                    ; AC82
    STA SpawnType               ; AC84
    LDA #$00                    ; AC87
    STA SpawnAction             ; AC89
    LDA #$00                    ; AC8C
    STA SpawnAnimSet            ; AC8E
    LDA #$00                    ; AC91
    STA SpawnAngle              ; AC93
    LDA #$88                    ; AC96
    STA SpawnY                  ; AC98
    LDA #$00                    ; AC9B
    STA SpawnYHi                ; AC9D
    LDA #$80                    ; ACA0
    STA SpawnX                  ; ACA2
    LDA #$00                    ; ACA5
    STA SpawnXHi                ; ACA7
    LDA #$00                    ; ACAA
    STA SpawnHitClass           ; ACAC
    LDA #$00                    ; ACAF
    STA SpawnFlags              ; ACB1
    LDA #$FF                    ; ACB4
    STA SpawnHealth             ; ACB6
    LDA #$00                    ; ACB9
    STA SpawnDamage             ; ACBB
    LDA #$08                    ; ACBE
    STA SpawnProBank            ; ACC0
    LDA #$0A                    ; ACC3
    STA SpawnFrameBank          ; ACC5
    LDA #$02                    ; ACC8
    STA SpawnSpriteAttr         ; ACCA
    LDA #$00                    ; ACCD
    STA SpawnByte15             ; ACCF
    LDA #$02                    ; ACD2
    STA $04                     ; ACD4
    LDA #$0C                    ; ACD6
    STA $05                     ; ACD8
    JSR EmptyRoutine            ; ACDA
    JSR SpawnObjectSlots1to13   ; ACDD
    RTS                         ; ACE0
DrawGameOverBlock:
; QueueScreenBlockX2 of a 14x2 block to PPU $03D0 (screen middle), then waits a frame; used when no lives are left
    LDA #$C0                    ; ACE1
    STA $04                     ; ACE3
    LDA #$08                    ; ACE5
    STA $05                     ; ACE7
    LDA #$D0                    ; ACE9
    STA $02                     ; ACEB
    LDA #$03                    ; ACED
    STA $03                     ; ACEF
    LDA #$0E                    ; ACF1
    STA $06                     ; ACF3
    LDA #$02                    ; ACF5
    STA $07                     ; ACF7
    JSR QueueScreenBlockX2      ; ACF9
    LDA NMIFlag                 ; ACFC
    AND #$7F                    ; ACFE
    STA NMIFlag                 ; AD00
    JSR WaitNMI                 ; AD02
    RTS                         ; AD05
WaitThenReturnToMenu:
; counts $0592 up to $40, then ReturnToMenu
    INC ReturnDelay             ; AD06
    LDA ReturnDelay             ; AD09
    CMP #$40                    ; AD0C
    BCC B1E4_AD13               ; AD0E
    JMP ReturnToMenu            ; AD10
B1E4_AD13:
    RTS                         ; AD13
    .incbin "baserom.bin", $3C8D14, $12EC   ; 0% read by CPU
