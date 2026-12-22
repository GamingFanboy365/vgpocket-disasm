; Egg Catcher -- bank $185, file $30A000-$30BFFF, CPU $A000-$BFFF
; code 2882 bytes, CPU data 335, graphics 0, untouched 5027
.segment "BANK_185"

; data region $30A000-$30A000 (unused): bank number byte $0A at the start of program bank 185 (the program banks start with $08, $0A, $01, $0E); no code reads $A000 (no operand, data word or immediate lo/hi pair for it in banks 180-187)
    .incbin "baserom.bin", $30A000, $1000   ; never accessed in recorded play
B185_B000:
    .addr B185_B012             ; B000
    .addr B185_B1BD             ; B002
    .addr B185_B26E             ; B004
    .addr B185_B32F             ; B006
    .addr B185_B396             ; B008
    .addr B185_B3C2             ; B00A
    .addr B185_B40E             ; B00C
    .addr B185_B44C             ; B00E
    .addr B185_B474             ; B010
B185_B012:
    .addr B185_B014             ; B012
B185_B014:
    .addr B185_B016             ; B014
B185_B016:
    .addr B185_B01E             ; B016
    .addr B185_B053             ; B018
    .addr B185_B0CB             ; B01A
    .addr B185_B13A             ; B01C
B185_B01E:
    .addr B185_B027             ; B01E
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B027:
    LDA PadHeld                 ; B027
    AND #$02                    ; B029
    BEQ B185_B03D               ; B02B
    LDA #$01                    ; B02D
    STA EVTAction,X             ; B02F
    LDA EVTConvert,X            ; B032
    AND #$8F                    ; B035
    ORA #$80                    ; B037
    STA EVTConvert,X            ; B039
    RTS                         ; B03C
B185_B03D:
    LDA PadHeld                 ; B03D
    AND #$01                    ; B03F
    BEQ B185_B052               ; B041
    LDA #$02                    ; B043
    STA EVTAction,X             ; B045
    LDA EVTConvert,X            ; B048
    AND #$8F                    ; B04B
    ORA #$80                    ; B04D
    STA EVTConvert,X            ; B04F
B185_B052:
    RTS                         ; B052
B185_B053:
; data region $30B053-$30B053 (table): bank 185 $B053: the low byte of the handler address ($B05C) that starts the record of object type 0, action 1 (action table word at $B018). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7BC, $E7C2, $E7C8 and $E7CE with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($B054-$B056), which that code reaches only after loading byte 0 through the same pointer, so $B053 was read. Its own read flag is also the dummy read after the RTS at $B052
    .addr B185_B05C             ; B053
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B05C:
    JSR ClampPlayerX            ; B05C
    LDA PlayerAtEdge            ; B05F
    BEQ B185_B08A               ; B062
    LDA AtLeftWall              ; B064
    BNE B185_B06E               ; B067
    LDA #$10                    ; B069
    STA SndRequest              ; B06B
B185_B06E:
    LDA PlayerAtEdge            ; B06E
    CMP #$01                    ; B071
    BNE B185_B081               ; B073
    JSR NegateObjectSpeedX      ; B075
    JSR DecObjectSpeedXHigh     ; B078
    JSR DecObjectSpeedXHigh     ; B07B
    JMP B185_B08A               ; B07E
B185_B081:
    JSR NegateObjectSpeedX      ; B081
    JSR IncObjectSpeedXHigh     ; B084
    JSR IncObjectSpeedXHigh     ; B087
B185_B08A:
    LDA EVTXPosiL,X             ; B08A
    CMP #$13                    ; B08D
    BEQ B185_B09B               ; B08F
    BCC B185_B09B               ; B091
    LDA #$00                    ; B093
    STA AtLeftWall              ; B095
    JMP B185_B0A0               ; B098
B185_B09B:
    LDA #$01                    ; B09B
    STA AtLeftWall              ; B09D
B185_B0A0:
    LDA PadHeld                 ; B0A0
    AND #$02                    ; B0A2
    BEQ B185_B0BB               ; B0A4
    LDA ObjSpeedXLo,X           ; B0A6
    CMP #$FE                    ; B0A9
    BEQ B185_B0BA               ; B0AB
    LDA #$E0                    ; B0AD
    STA ObjAccelXFrac,X         ; B0AF
    LDA #$FF                    ; B0B2
    STA ObjAccelXLo,X           ; B0B4
    STA ObjAccelXHi,X           ; B0B7
B185_B0BA:
    RTS                         ; B0BA
B185_B0BB:
    LDA #$03                    ; B0BB
    STA EVTAction,X             ; B0BD
    LDA EVTConvert,X            ; B0C0
    AND #$8F                    ; B0C3
    ORA #$A0                    ; B0C5
    STA EVTConvert,X            ; B0C7
    RTS                         ; B0CA
B185_B0CB:
; data region $30B0CB-$30B0CB (table): bank 185 $B0CB: the low byte of the handler address ($B0D4) that starts the record of object type 0, action 2 (action table word at $B01A). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7BC, $E7C2, $E7C8 and $E7CE with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($B0CC-$B0CE), which that code reaches only after loading byte 0 through the same pointer, so $B0CB was read. Its own read flag is also the dummy read after the RTS at $B0CA
    .addr B185_B0D4             ; B0CB
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B0D4:
    JSR ClampPlayerX            ; B0D4
    LDA PlayerAtEdge            ; B0D7
    BEQ B185_B102               ; B0DA
    LDA AtRightWall             ; B0DC
    BNE B185_B0E6               ; B0DF
    LDA #$10                    ; B0E1
    STA SndRequest              ; B0E3
B185_B0E6:
    LDA PlayerAtEdge            ; B0E6
    CMP #$02                    ; B0E9
    BNE B185_B0F9               ; B0EB
    JSR NegateObjectSpeedX      ; B0ED
    JSR IncObjectSpeedXHigh     ; B0F0
    JSR IncObjectSpeedXHigh     ; B0F3
    JMP B185_B102               ; B0F6
B185_B0F9:
    JSR NegateObjectSpeedX      ; B0F9
    JSR DecObjectSpeedXHigh     ; B0FC
B185_B0FF:
    JSR DecObjectSpeedXHigh     ; B0FF
B185_B102:
    LDA EVTXPosiL,X             ; B102
    CMP #$F0                    ; B105
    BCS B185_B111               ; B107
    LDA #$00                    ; B109
    STA AtRightWall             ; B10B
    JMP B185_B116               ; B10E
B185_B111:
    LDA #$01                    ; B111
    STA AtRightWall             ; B113
B185_B116:
    LDA PadHeld                 ; B116
    AND #$01                    ; B118
    BEQ B185_B12A               ; B11A
    LDA #$20                    ; B11C
    STA ObjAccelXFrac,X         ; B11E
    LDA #$00                    ; B121
    STA ObjAccelXLo,X           ; B123
    STA ObjAccelXHi,X           ; B126
    RTS                         ; B129
B185_B12A:
    LDA #$03                    ; B12A
    STA EVTAction,X             ; B12C
    LDA EVTConvert,X            ; B12F
    AND #$8F                    ; B132
    ORA #$A0                    ; B134
    STA EVTConvert,X            ; B136
    RTS                         ; B139
B185_B13A:
; data region $30B13A-$30B13A (table): bank 185 $B13A: the low byte of the handler address ($B143) that starts the record of object type 0, action 3 (action table word at $B01C). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7BC, $E7C2, $E7C8 and $E7CE with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($B13B-$B13D), which that code reaches only after loading byte 0 through the same pointer, so $B13A was read. Its own read flag is also the dummy read after the RTS at $B139
    .addr B185_B143             ; B13A
    .byte $00,$01,$00,$00,$00,$00,$12
B185_B143:
    JSR ClampPlayerX            ; B143
    LDA PlayerAtEdge            ; B146
    BEQ B185_B16C               ; B149
    LDA #$10                    ; B14B
    STA SndRequest              ; B14D
    LDA PlayerAtEdge            ; B150
    CMP #$01                    ; B153
    BNE B185_B163               ; B155
    JSR NegateObjectSpeedX      ; B157
    JSR DecObjectSpeedXHigh     ; B15A
    JSR DecObjectSpeedXHigh     ; B15D
    JMP B185_B16C               ; B160
B185_B163:
    JSR NegateObjectSpeedX      ; B163
    JSR IncObjectSpeedXHigh     ; B166
    JSR IncObjectSpeedXHigh     ; B169
B185_B16C:
    JSR SetPlayerWalkAction     ; B16C
    JSR ClearObjectAccelX       ; B16F
    LDA ObjSpeedXHi,X           ; B172
    BNE B185_B187               ; B175
    LDA #$F0                    ; B177
    STA ObjAccelXFrac,X         ; B179
    LDA #$FF                    ; B17C
    STA ObjAccelXLo,X           ; B17E
    STA ObjAccelXHi,X           ; B181
    JMP B185_B194               ; B184
B185_B187:
    LDA #$10                    ; B187
    STA ObjAccelXFrac,X         ; B189
    LDA #$00                    ; B18C
    STA ObjAccelXLo,X           ; B18E
    STA ObjAccelXHi,X           ; B191
B185_B194:
    LDA ObjSpeedXLo,X           ; B194
    BPL B185_B19E               ; B197
    EOR #$FF                    ; B199
    CLC                         ; B19B
    ADC #$01                    ; B19C
B185_B19E:
    CMP #$02                    ; B19E
    BCS B185_B1B7               ; B1A0
    JSR ClearObjectAccelX       ; B1A2
    JSR StopObjectX             ; B1A5
    LDA #$00                    ; B1A8
    STA EVTAction,X             ; B1AA
    LDA EVTConvert,X            ; B1AD
    AND #$8F                    ; B1B0
    ORA #$80                    ; B1B2
    STA EVTConvert,X            ; B1B4
B185_B1B7:
    LDA #$00                    ; B1B7
    STA ObjXHi,X                ; B1B9
    RTS                         ; B1BC
B185_B1BD:
; data region $30B1BD-$30B1BD (table): bank 185 $B1BD: the low byte of the first word ($B1BF, animation-set group 0) of object type 1's table, which the type table word at $B002 points to. EVTCVTFun reads it by LDA ($02),Y at $E78A with Y = 0 and the high byte $B1BE by LDA ($02),Y at $E78F with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $B1BE only as the second byte of this word); recordings read $B1BE, so the load before it read $B1BD. Its own read flag is also the dummy read after the RTS at $B1BC
    .addr B185_B1BF             ; B1BD
B185_B1BF:
    .addr B185_B1C1             ; B1BF
B185_B1C1:
    .addr B185_B1C5             ; B1C1
    .addr B185_B216             ; B1C3
B185_B1C5:
    .addr B185_B1CF             ; B1C5
    .byte $0A,$02,$00,$00,$00,$02,$00,$01
B185_B1CF:
    LDA ObjXHi,X                ; B1CF
    BNE B185_B20A               ; B1D2
    LDY ObjDamage,X             ; B1D4
    LDA EVTXPosiL,X             ; B1D7
    LDA BirdLanes+2,Y           ; B1DA
    SEC                         ; B1DD
    SBC #$01                    ; B1DE
    STA BirdLanes+2,Y           ; B1E0
    LDA BirdLanes+2,Y           ; B1E3
    BNE B185_B209               ; B1E6
    LDA EVTXPosiL,X             ; B1E8
    STA DropX                   ; B1EB
    LDA EVTYPosiL,X             ; B1EE
    STA DropY                   ; B1F1
    JSR RandomNext              ; B1F4
    LDA RandomSeed              ; B1F7
    AND #$FF                    ; B1F9
    CMP EggChance               ; B1FB
    BCC B185_B206               ; B1FE
    JSR SpawnEgg                ; B200
    JMP B185_B209               ; B203
B185_B206:
    JSR SpawnBomb               ; B206
B185_B209:
    RTS                         ; B209
B185_B20A:
    LDY ObjDamage,X             ; B20A
    LDA #$00                    ; B20D
    STA BirdLanes,Y             ; B20F
    JSR ClearObject             ; B212
    RTS                         ; B215
B185_B216:
; data region $30B216-$30B216 (table): bank 185 $B216: the low byte of the handler address ($B220) that starts the record of object type 1, action 1 (action table word at $B1C3). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7BC, $E7C2, $E7C8 and $E7CE with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($B217-$B219), which that code reaches only after loading byte 0 through the same pointer, so $B216 was read. Its own read flag is also the dummy read after the RTS at $B215
    .addr B185_B220             ; B216
    .byte $0A,$02,$00,$00,$00,$FE,$02,$03
B185_B220:
    LDA #$00                    ; B220
    STA ObjXHi,X                ; B222
    LDA EVTXPosiL,X             ; B225
    CMP #$02                    ; B228
    BCC B185_B262               ; B22A
    LDY ObjDamage,X             ; B22C
    LDA EVTXPosiL,X             ; B22F
    LDA BirdLanes+2,Y           ; B232
    SEC                         ; B235
    SBC #$01                    ; B236
    STA BirdLanes+2,Y           ; B238
    LDA BirdLanes+2,Y           ; B23B
    BNE B185_B261               ; B23E
    LDA EVTXPosiL,X             ; B240
    STA DropX                   ; B243
    LDA EVTYPosiL,X             ; B246
    STA DropY                   ; B249
    JSR RandomNext              ; B24C
    LDA RandomSeed              ; B24F
    AND #$FF                    ; B251
    CMP EggChance               ; B253
    BCC B185_B25E               ; B256
    JSR SpawnEgg                ; B258
    JMP B185_B261               ; B25B
B185_B25E:
    JSR SpawnBomb               ; B25E
B185_B261:
    RTS                         ; B261
B185_B262:
    LDY ObjDamage,X             ; B262
    LDA #$00                    ; B265
    STA BirdLanes,Y             ; B267
    JSR ClearObject             ; B26A
    RTS                         ; B26D
B185_B26E:
; data region $30B26E-$30B26E (table): bank 185 $B26E: the low byte of the first word ($B270, animation-set group 0) of object type 2's table, which the type table word at $B004 points to. EVTCVTFun reads it by LDA ($02),Y at $E78A with Y = 0 and the high byte $B26F by LDA ($02),Y at $E78F with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $B26F only as the second byte of this word); recordings read $B26F, so the load before it read $B26E. Its own read flag is also the dummy read after the RTS at $B26D
    .addr B185_B270             ; B26E
B185_B270:
    .addr B185_B272             ; B270
B185_B272:
    .addr B185_B274             ; B272
B185_B274:
    .addr B185_B28A             ; B274
    .byte $10,$01,$80,$00,$00,$00,$0F
B185_B27D:
    LDA #$00                    ; B27D
    STA EVTYPosiL,X             ; B27F
    STA ObjYHi,X                ; B282
    JSR ClearObject             ; B285
    RTS                         ; B288
B185_B289:
    RTS                         ; B289
B185_B28A:
    LDA EVTYPosiL,X             ; B28A
    CMP #$B7                    ; B28D
    BCS B185_B27D               ; B28F
    LDA #$04                    ; B291
    STA ObjAccelYFrac,X         ; B293
    LDA #$00                    ; B296
    STA ObjAccelYLo,X           ; B298
    STA ObjAccelYHi,X           ; B29B
    LDA ObjHitBy,X              ; B29E
    AND #$40                    ; B2A1
    BEQ B185_B289               ; B2A3
    LDA ObjHitBy,X              ; B2A5
    AND #$3F                    ; B2A8
    TAY                         ; B2AA
    LDA ObjHitClass,Y           ; B2AB
    AND #$0F                    ; B2AE
    CMP #$01                    ; B2B0
    BNE B185_B31E               ; B2B2
    LDA #$11                    ; B2B4
    STA SndRequest              ; B2B6
    JSR ClearObject             ; B2B9
    INC EggCountOnes            ; B2BC
    LDA EggCountOnes            ; B2BF
    CMP #$0A                    ; B2C2
    BCC B185_B2D2               ; B2C4
    LDA #$00                    ; B2C6
    STA EggCountOnes            ; B2C8
    INC EggCountTens            ; B2CB
    CMP #$0A                    ; B2CE
    BCC B185_B2D2               ; B2D0
B185_B2D2:
    LDY #$00                    ; B2D2
B185_B2D4:
    LDA ScoreDigits,Y           ; B2D4
    CLC                         ; B2D7
    ADC #$01                    ; B2D8
    STA ScoreDigits,Y           ; B2DA
    LDA ScoreDigits,Y           ; B2DD
    CMP #$0A                    ; B2E0
    BCC B185_B2F1               ; B2E2
    LDA #$00                    ; B2E4
    STA ScoreDigits,Y           ; B2E6
    INY                         ; B2E9
    CPY #$04                    ; B2EA
    BEQ B185_B2F1               ; B2EC
    JMP B185_B2D4               ; B2EE
B185_B2F1:
    LDY #$00                    ; B2F1
B185_B2F3:
    TYA                         ; B2F3
    PHA                         ; B2F4
    LDA ScoreDigits,Y           ; B2F5
    TAY                         ; B2F8
    LDA B185_BB8D,Y             ; B2F9
    STA $04                     ; B2FC
    PLA                         ; B2FE
    TAY                         ; B2FF
    LDA B185_B32B,Y             ; B300
    STA $02                     ; B303
    LDA #$00                    ; B305
    STA $05                     ; B307
    STA $03                     ; B309
    LDA #$01                    ; B30B
    STA $06                     ; B30D
    LDA #$02                    ; B30F
    STA $07                     ; B311
    JSR QueueScreenBlockX2      ; B313
    INY                         ; B316
    CPY #$04                    ; B317
    BEQ B185_B31E               ; B319
    JMP B185_B2F3               ; B31B
B185_B31E:
    RTS                         ; B31E
; data region $30B31F-$30B31F (unused): bank 185 $B31F: the opcode of LDA #$00 that begins the routine at $B31F, which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 180-187 gives $B31F. Its only read flag is the dummy read after the RTS at $B31E
    .byte $A9
; data region $30B320-$30B32A (unused): rest of a routine at $B31F that nothing calls (LDA #0, STA $0840,X, STA $0850,X, JSR ClearObject, RTS; its first byte is identified); no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $00,$9D,$40,$08,$9D,$50,$08,$20,$2B,$E8,$60
B185_B32B:
    .byte $1E,$1C,$1A,$18
B185_B32F:
    .addr B185_B331             ; B32F
B185_B331:
    .addr B185_B333             ; B331
B185_B333:
    .addr B185_B335             ; B333
B185_B335:
    .addr B185_B33F             ; B335
    .byte $10,$02,$80,$00,$00,$00,$10,$11
B185_B33F:
    LDA EVTYPosiL,X             ; B33F
    CMP #$B7                    ; B342
    BCS B185_B38A               ; B344
    LDA #$04                    ; B346
    STA ObjAccelYFrac,X         ; B348
    LDA #$00                    ; B34B
    STA ObjAccelYLo,X           ; B34D
    STA ObjAccelYHi,X           ; B350
    LDA ObjHitBy,X              ; B353
    AND #$40                    ; B356
    BEQ B185_B389               ; B358
    LDA ObjHitBy,X              ; B35A
    AND #$3F                    ; B35D
    TAY                         ; B35F
    LDA ObjHitClass,Y           ; B360
    AND #$0F                    ; B363
    CMP #$01                    ; B365
    BNE B185_B389               ; B367
    LDA #$12                    ; B369
    STA SndRequest              ; B36B
    LDA EVTXPosiL,Y             ; B36E
    STA DropX                   ; B371
    LDA EVTYPosiL,Y             ; B374
    STA DropY                   ; B377
    TXA                         ; B37A
    PHA                         ; B37B
    TYA                         ; B37C
    TAX                         ; B37D
    JSR ClearObject             ; B37E
    JSR SpawnExplosion          ; B381
    PLA                         ; B384
    TAX                         ; B385
    JSR ClearObject             ; B386
B185_B389:
    RTS                         ; B389
B185_B38A:
    LDA #$00                    ; B38A
    STA EVTYPosiL,X             ; B38C
    STA ObjYHi,X                ; B38F
    JSR ClearObject             ; B392
    RTS                         ; B395
B185_B396:
; data region $30B396-$30B396 (table): bank 185 $B396: the low byte of the first word ($B398, animation-set group 0) of object type 4's table, which the type table word at $B008 points to. EVTCVTFun reads it by LDA ($02),Y at $E78A with Y = 0 and the high byte $B397 by LDA ($02),Y at $E78F with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $B397 only as the second byte of this word); recordings read $B397, so the load before it read $B396. Its own read flag is also the dummy read after the RTS at $B395
    .addr B185_B398             ; B396
B185_B398:
    .addr B185_B39A             ; B398
B185_B39A:
    .addr B185_B39C             ; B39A
B185_B39C:
    .addr B185_B3AC             ; B39C
    .byte $08,$08,$00,$00,$00,$00,$13,$14,$15,$16,$17,$16,$19,$1A
B185_B3AC:
    LDA #$00                    ; B3AC
    STA ExplosionDone           ; B3AE
    JSR CheckAnimLastTick       ; B3B1
    BNE B185_B3C1               ; B3B4
    LDA #$01                    ; B3B6
    STA ExplosionDone           ; B3B8
    JSR ClearObject             ; B3BB
    JSR SpawnPlayer             ; B3BE
B185_B3C1:
    RTS                         ; B3C1
B185_B3C2:
; data region $30B3C2-$30B3C2 (table): bank 185 $B3C2: the low byte of the first word ($B3C4, animation-set group 0) of object type 5's table, which the type table word at $B00A points to. EVTCVTFun reads it by LDA ($02),Y at $E78A with Y = 0 and the high byte $B3C3 by LDA ($02),Y at $E78F with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $B3C3 only as the second byte of this word); recordings read $B3C3, so the load before it read $B3C2. Its own read flag is also the dummy read after the RTS at $B3C1
    .addr B185_B3C4             ; B3C2
B185_B3C4:
    .addr B185_B3C6             ; B3C4
B185_B3C6:
    .addr B185_B3CC             ; B3C6
    .addr B185_B3D6             ; B3C8
    .addr B185_B3F2             ; B3CA
B185_B3CC:
    .addr B185_B3D5             ; B3CC
    .byte $00,$01,$00,$00,$00,$00,$1B
B185_B3D5:
    RTS                         ; B3D5
B185_B3D6:
; data region $30B3D6-$30B3D6 (table): bank 185 $B3D6: the low byte of the handler address ($B3E4) that starts the record of object type 5, action 1 (action table word at $B3C8). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7BC, $E7C2, $E7C8 and $E7CE with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($B3D7-$B3D9), which that code reaches only after loading byte 0 through the same pointer, so $B3D6 was read. Its own read flag is also the dummy read after the RTS at $B3D5
    .addr B185_B3E4             ; B3D6
    .byte $20,$06,$00,$00,$00,$00,$1C,$FF,$1C,$FF,$1C,$FF
B185_B3E4:
    JSR CheckAnimLastTick       ; B3E4
    BNE B185_B3F1               ; B3E7
    LDA #$01                    ; B3E9
    STA RoundEndShown           ; B3EB
    JSR ClearObject             ; B3EE
B185_B3F1:
    RTS                         ; B3F1
B185_B3F2:
; data region $30B3F2-$30B3F2 (table): bank 185 $B3F2: the low byte of the handler address ($B400) that starts the record of object type 5, action 2 (action table word at $B3CA). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E7BC, $E7C2, $E7C8 and $E7CE with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($B3F3-$B3F5), which that code reaches only after loading byte 0 through the same pointer, so $B3F2 was read. Its own read flag is also the dummy read after the RTS at $B3F1
    .addr B185_B400             ; B3F2
    .byte $20,$06,$00,$00,$00,$00,$1D,$FF,$1D,$FF,$1D,$FF
B185_B400:
    JSR CheckAnimLastTick       ; B400
    BNE B185_B40D               ; B403
    LDA #$01                    ; B405
    STA ResultMessageDone       ; B407
    JSR ClearObject             ; B40A
B185_B40D:
    RTS                         ; B40D
B185_B40E:
; data region $30B40E-$30B40E (table): bank 185 $B40E: the low byte of the first word ($B410, animation-set group 0) of object type 6's table, which the type table word at $B00C points to. EVTCVTFun reads it by LDA ($02),Y at $E78A with Y = 0 and the high byte $B40F by LDA ($02),Y at $E78F with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $B40F only as the second byte of this word); recordings read $B40F, so the load before it read $B40E. Its own read flag is also the dummy read after the RTS at $B40D
    .addr B185_B410             ; B40E
B185_B410:
    .addr B185_B412             ; B410
B185_B412:
    .addr B185_B416             ; B412
; data region $30B414-$30B415 (unused): entry 1 of the action table $B412 of object type 6 (word $B433): the start message is spawned only with action 0 (SpawnStartMessage, MessageAction = 0 at $B62C) and nothing selects action 1
    .addr B185_B433             ; B414
B185_B416:
    .addr B185_B425             ; B416
    .byte $20,$07,$00,$00,$00,$00,$1E,$FF,$1E,$FF,$1E,$FF,$1F
B185_B425:
    JSR CheckAnimLastTick       ; B425
    BNE B185_B432               ; B428
    LDA #$01                    ; B42A
    STA StartMessageDone        ; B42C
    JSR ClearObject             ; B42F
B185_B432:
    RTS                         ; B432
B185_B433:
; data region $30B433-$30B433 (unused): bank 185 $B433: the low byte of the handler address ($B441) that starts the action record at $B433 (object type 6, action 1; action table word at $B414), which the next line identifies as reached only through that unused action table entry. Its only read flag is the dummy read after the RTS at $B432
    .addr B185_B441             ; B433
    .byte $30,$06,$00,$00,$00,$00,$20,$FF,$20,$FF,$20,$FF
B185_B441:
    .byte $20,$00,$EC,$D0,$05,$A9,$01,$20,$2B,$E8,$60
B185_B44C:
    .addr B185_B44E             ; B44C
B185_B44E:
    .addr B185_B450             ; B44E
B185_B450:
    .addr B185_B452             ; B450
B185_B452:
    .addr B185_B465             ; B452
    .byte $10,$0B,$00,$00,$00,$00,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D
    .byte $0E
B185_B465:
    LDA EVTConvert,X            ; B465
    ORA #$10                    ; B468
    STA EVTConvert,X            ; B46A
    LDA ObjInitByte15,X         ; B46D
    STA ObjAnimFrame,X          ; B470
    RTS                         ; B473
B185_B474:
; data region $30B474-$30B474 (table): bank 185 $B474: the low byte of the first word ($B476, animation-set group 0) of object type 8's table, which the type table word at $B010 points to. EVTCVTFun reads it by LDA ($02),Y at $E78A with Y = 0 and the high byte $B475 by LDA ($02),Y at $E78F with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $B475 only as the second byte of this word); recordings read $B475, so the load before it read $B474. Its own read flag is also the dummy read after the RTS at $B473
    .addr B185_B476             ; B474
B185_B476:
    .addr B185_B478             ; B476
B185_B478:
    .addr B185_B47A             ; B478
B185_B47A:
    .addr B185_B483             ; B47A
    .byte $80,$01,$00,$00,$00,$00,$20
B185_B483:
    LDA PauseState              ; B483
    BNE B185_B48B               ; B485
    JSR ClearObject             ; B487
    RTS                         ; B48A
B185_B48B:
    LDA #$80                    ; B48B
    STA EVTSpeed,X              ; B48D
    LDA #$60                    ; B490
    STA EVTDispY,X              ; B492
    LDA #$70                    ; B495
    STA EVTDispX,X              ; B497
    LDA ObjFrame,X              ; B49A
    CMP #$FF                    ; B49D
    BEQ B185_B4A5               ; B49F
    LDA #$80                    ; B4A1
    STA PauseState              ; B4A3
B185_B4A5:
    RTS                         ; B4A5
ClampPlayerX:
; keeps object X between X $14 and $EF; $056E = 1 at the left edge, 2 at the right edge, 0 otherwise
    LDA #$00                    ; B4A6
    STA PlayerAtEdge            ; B4A8
    LDA EVTXPosiL,X             ; B4AB
    CMP #$14                    ; B4AE
    BCC B185_B4C7               ; B4B0
    CMP #$F0                    ; B4B2
    BCS B185_B4B7               ; B4B4
    RTS                         ; B4B6
B185_B4B7:
    LDA #$02                    ; B4B7
    STA PlayerAtEdge            ; B4B9
    LDA #$EF                    ; B4BC
    STA EVTXPosiL,X             ; B4BE
    LDA #$00                    ; B4C1
    STA ObjXHi,X                ; B4C3
    RTS                         ; B4C6
B185_B4C7:
    LDA #$01                    ; B4C7
    STA PlayerAtEdge            ; B4C9
    LDA #$14                    ; B4CC
    STA EVTXPosiL,X             ; B4CE
    LDA #$00                    ; B4D1
    STA ObjXHi,X                ; B4D3
    RTS                         ; B4D6
NegateObjectSpeedX:
; two's complement of the 24-bit X speed $0940/$0950/$0960 of object X
    LDA ObjSpeedXFrac,X         ; B4D7
    EOR #$FF                    ; B4DA
    CLC                         ; B4DC
    ADC #$01                    ; B4DD
    STA ObjSpeedXFrac,X         ; B4DF
    LDA ObjSpeedXLo,X           ; B4E2
    EOR #$FF                    ; B4E5
    ADC #$00                    ; B4E7
    STA ObjSpeedXLo,X           ; B4E9
    LDA ObjSpeedXHi,X           ; B4EC
    EOR #$FF                    ; B4EF
    ADC #$00                    ; B4F1
    STA ObjSpeedXHi,X           ; B4F3
    RTS                         ; B4F6
IncObjectSpeedXHigh:
; adds 1 to the X speed byte $0950 unless it is $FF
    LDA ObjSpeedXLo,X           ; B4F7
    CMP #$FF                    ; B4FA
    BEQ B185_B501               ; B4FC
    INC ObjSpeedXLo,X           ; B4FE
B185_B501:
    RTS                         ; B501
DecObjectSpeedXHigh:
; subtracts 1 from the X speed byte $0950 unless it is 0
    LDA ObjSpeedXLo,X           ; B502
    BEQ B185_B50A               ; B505
    DEC ObjSpeedXLo,X           ; B507
B185_B50A:
    RTS                         ; B50A
SetPlayerWalkAction:
; Left held: action 1, Right held: action 2 (EVTConvert re-convert bits)
    LDA PadHeld                 ; B50B
    AND #$02                    ; B50D
    BEQ B185_B521               ; B50F
    LDA #$01                    ; B511
    STA EVTAction,X             ; B513
    LDA EVTConvert,X            ; B516
    AND #$8F                    ; B519
    ORA #$A0                    ; B51B
    STA EVTConvert,X            ; B51D
    RTS                         ; B520
B185_B521:
    LDA PadHeld                 ; B521
    AND #$01                    ; B523
    BEQ B185_B536               ; B525
    LDA #$02                    ; B527
    STA EVTAction,X             ; B529
    LDA EVTConvert,X            ; B52C
    AND #$8F                    ; B52F
    ORA #$A0                    ; B531
    STA EVTConvert,X            ; B533
B185_B536:
    RTS                         ; B536
B185_B537:
; data region $30B537-$30B537 (table): bank 185 $B537: entry 0 ($02) of the 4-entry life icon PPU address table read by LDA $B537,Y at $B546 in RemoveLifeIcon with Y = LivesLeft $0579 after the DEC at $B53C ($FF leaves at $B544), so 0 when the last life is lost; entries 1-3 were read in recordings. Its own read flag is also the dummy read after the RTS at $B536
    .byte $02,$06,$0A,$0E
B185_B53B:
    .byte $12
RemoveLifeIcon:
; decrements the lives $0579 and queues the screen block that replaces that life's icon (PPU address from a table)
    DEC LivesLeft               ; B53C
    LDY LivesLeft               ; B53F
    CPY #$FF                    ; B542
    BEQ B185_B55F               ; B544
    LDA B185_B537,Y             ; B546
    STA $02                     ; B549
    LDA B185_B53B               ; B54B
    STA $04                     ; B54E
    LDA #$00                    ; B550
    STA $05                     ; B552
    STA $03                     ; B554
    LDA #$02                    ; B556
    STA $06                     ; B558
    STA $07                     ; B55A
    JSR QueueScreenBlockX2      ; B55C
B185_B55F:
    RTS                         ; B55F
DispatchGameState:
; jump-table target of StateMajor4: JumpTableA on the low nibble of StateMajor to State40-State46
    LDA StateMajor              ; B560
    AND #$0F                    ; B562
    JSR JumpTableA              ; B564
    .word State40               ; B567
    .word State41               ; B569
    .word State42               ; B56B
    .word State43               ; B56D
    .word State44               ; B56F
    .word State45               ; B571
    .word State46               ; B573
State40:
    JSR ClearAllObjects         ; B575
    LDA #$88                    ; B578
    STA PPUCTRL_Shadow          ; B57A
    LDA PPUMASK_Shadow          ; B57C
    ORA #$1E                    ; B57E
    STA PPUMASK_Shadow          ; B580
    LDA PPUMASK_Shadow          ; B582
    AND #$F7                    ; B584
    AND #$EF                    ; B586
    STA PPUMASK_Shadow          ; B588
    STA PPUMASK                 ; B58A
    LDA #$40                    ; B58D
    STA Reg2010_Shadow          ; B58F
    LDA #$00                    ; B591
    STA CameraY                 ; B593
    STA CameraY+1               ; B595
    STA CameraX                 ; B597
    STA CameraX+1               ; B599
    LDA #$00                    ; B59B
    STA StageStartNametable     ; B59D
    LDA #$02                    ; B59F
    STA StageStartScrollY       ; B5A1
    LDA #$00                    ; B5A3
    STA StageStartScrollX       ; B5A5
    LDA #$00                    ; B5A7
    STA StageNumber             ; B5A9
    JSR LoadStage               ; B5AB
    LDA #$00                    ; B5AE
    STA RoundEndRequest         ; B5B0
    STA RoundEndShown           ; B5B3
    STA ResultMessageDone       ; B5B6
    STA StartMessageDone        ; B5B9
    STA RoundNumber             ; B5BC
    JSR InitBirdLanes           ; B5BF
    LDA #$00                    ; B5C2
    STA SndRequest              ; B5C4
    LDA #$04                    ; B5C7
    STA LivesLeft               ; B5C9
    LDA #$01                    ; B5CC
    STA TimeOnes                ; B5CE
    LDA #$06                    ; B5D1
    STA TimeTens                ; B5D3
    JSR ResetStatusDigits       ; B5D6
    LDA PPUMASK_Shadow          ; B5D9
    ORA #$1E                    ; B5DB
    STA PPUMASK_Shadow          ; B5DD
    LDA #$41                    ; B5DF
    JSR SetStateMajor           ; B5E1
    RTS                         ; B5E4
State41:
    LDA RoundNumber             ; B5E5
    CMP #$07                    ; B5E8
    BNE B185_B5FE               ; B5EA
    JSR DrawRound7Block         ; B5EC
    LDA PadHeld                 ; B5EF
    AND #$80                    ; B5F1
    BEQ B185_B5FD               ; B5F3
    LDA #$40                    ; B5F5
    JSR SetStateMajor           ; B5F7
    JMP ReturnToMenu            ; B5FA
B185_B5FD:
    RTS                         ; B5FD
B185_B5FE:
    ASL A                       ; B5FE
    CLC                         ; B5FF
    ADC RoundNumber             ; B600
    TAY                         ; B603
    LDA B185_BCA2,Y             ; B604
    STA RoundTargetOnes         ; B607
    LDA B185_BCA3,Y             ; B60A
    STA RoundTargetTens         ; B60D
    LDA B185_BCA4,Y             ; B610
    STA EggChance               ; B613
    JSR DrawLevelTableDigits    ; B616
    LDA #$4C                    ; B619
    STA TimerTick               ; B61B
    JSR UpdateTimer             ; B61E
    LDA RoundNumber             ; B621
    STA RoundBlock              ; B624
    JSR DrawRoundBlock          ; B627
    LDA #$00                    ; B62A
    STA MessageAction           ; B62C
    JSR SpawnStartMessage       ; B62F
    LDA #$42                    ; B632
    JSR SetStateMajor           ; B634
    RTS                         ; B637
State42:
    LDA StartMessageDone        ; B638
    BEQ B185_B657               ; B63B
    LDA #$00                    ; B63D
    STA StartMessageDone        ; B63F
    LDA #$07                    ; B642
    STA RoundBlock              ; B644
    JSR DrawRoundBlock          ; B647
    JSR SpawnPlayer             ; B64A
    LDA #$00                    ; B64D
    STA BirdSpawnTimer          ; B64F
    LDA #$43                    ; B652
    JSR SetStateMajor           ; B654
B185_B657:
    RTS                         ; B657
State43:
    JSR HandlePause             ; B658
    INC TimerTick               ; B65B
    JSR UpdateTimer             ; B65E
    LDA RoundEndRequest         ; B661
    BEQ B185_B66C               ; B664
    LDA #$45                    ; B666
    JSR SetStateMajor           ; B668
    RTS                         ; B66B
B185_B66C:
    LDA TimeUp                  ; B66C
    BEQ B185_B691               ; B66F
B185_B671:
    LDA #$00                    ; B671
    STA TimeUp                  ; B673
    LDA #$01                    ; B676
    STA TimeOnes                ; B678
    LDA #$06                    ; B67B
    STA TimeTens                ; B67D
    LDA #$00                    ; B680
    STA RoundEndDelay           ; B682
    LDA #$44                    ; B685
    JSR SetStateMajor           ; B687
    JSR ClearAllObjects         ; B68A
    JSR SpawnEggCountDigits     ; B68D
    RTS                         ; B690
B185_B691:
    LDA ExplosionDone           ; B691
    BNE B185_B671               ; B694
    JSR UpdateBirdSpawner       ; B696
    RTS                         ; B699
State44:
    INC RoundEndDelay           ; B69A
    LDA RoundEndDelay           ; B69D
    CMP #$48                    ; B6A0
    BEQ B185_B6A5               ; B6A2
    RTS                         ; B6A4
B185_B6A5:
    LDA ExplosionDone           ; B6A5
    BNE B185_B6EE               ; B6A8
    LDA EggCountTens            ; B6AA
    CMP RoundTargetTens         ; B6AD
    BCC B185_B6EE               ; B6B0
    BNE B185_B6BC               ; B6B2
    LDA EggCountOnes            ; B6B4
    CMP RoundTargetOnes         ; B6B7
    BCC B185_B6EE               ; B6BA
B185_B6BC:
    LDA #$00                    ; B6BC
    STA BirdLanes               ; B6BE
    STA BirdLanes+3             ; B6C1
    STA BirdLanes+6             ; B6C4
    LDA RoundEndShown           ; B6C7
    BNE B185_B6D5               ; B6CA
    LDA #$01                    ; B6CC
    STA MessageAction           ; B6CE
    JSR SpawnResultMessage      ; B6D1
    RTS                         ; B6D4
B185_B6D5:
    JSR ClearAllObjects         ; B6D5
    LDA #$00                    ; B6D8
    STA RoundEndShown           ; B6DA
    INC RoundNumber             ; B6DD
    LDA #$00                    ; B6E0
    STA EggCountOnes            ; B6E2
    STA EggCountTens            ; B6E5
    LDA #$41                    ; B6E8
    JSR SetStateMajor           ; B6EA
    RTS                         ; B6ED
B185_B6EE:
    LDA #$00                    ; B6EE
    STA BirdLanes               ; B6F0
    STA BirdLanes+3             ; B6F3
    STA BirdLanes+6             ; B6F6
    LDA ResultMessageDone       ; B6F9
    BNE B185_B707               ; B6FC
    LDA #$02                    ; B6FE
    STA MessageAction           ; B700
    JSR SpawnResultMessage      ; B703
    RTS                         ; B706
B185_B707:
    JSR ClearAllObjects         ; B707
    LDA #$00                    ; B70A
    STA ExplosionDone           ; B70C
    JSR RemoveLifeIcon          ; B70F
    LDA LivesLeft               ; B712
    CMP #$00                    ; B715
    BNE B185_B71F               ; B717
    LDA #$45                    ; B719
    JSR SetStateMajor           ; B71B
    RTS                         ; B71E
B185_B71F:
    LDA #$00                    ; B71F
    STA ResultMessageDone       ; B721
    LDA #$00                    ; B724
    STA EggCountOnes            ; B726
    STA EggCountTens            ; B729
    LDA #$41                    ; B72C
    JSR SetStateMajor           ; B72E
    RTS                         ; B731
State45:
    JSR ClearAllObjects         ; B732
    LDA #$00                    ; B735
    STA MessageAction           ; B737
    JSR SpawnResultMessage      ; B73A
    LDA #$00                    ; B73D
    STA TimerTick               ; B73F
    LDA #$46                    ; B742
    JSR SetStateMajor           ; B744
    RTS                         ; B747
State46:
    INC TimerTick               ; B748
    LDA TimerTick               ; B74B
    CMP #$FF                    ; B74E
    BNE B185_B755               ; B750
    JMP ReturnToMenu            ; B752
B185_B755:
    RTS                         ; B755
SpawnPlayer:
; object type 0 at X $80, Y $B7 into slot 0 (handlers move it with Left/Right and catch eggs)
    LDA #$00                    ; B756
    STA SpawnType               ; B758
    LDA #$2A                    ; B75B
    STA SpawnSpriteAttr         ; B75D
    LDA #$01                    ; B760
    STA SpawnHitClass           ; B762
    LDA #$00                    ; B765
    STA SpawnAction             ; B767
    LDA #$B7                    ; B76A
    STA SpawnY                  ; B76C
    LDA #$80                    ; B76F
    STA SpawnX                  ; B771
    LDA #$00                    ; B774
    STA SpawnXHi                ; B776
    STA SpawnYHi                ; B779
    LDA #$00                    ; B77C
    STA SpawnAnimSet            ; B77E
    LDA #$00                    ; B781
    STA SpawnAngle              ; B783
    LDA #$00                    ; B786
    STA SpawnFlags              ; B788
    LDA #$FF                    ; B78B
    STA SpawnHealth             ; B78D
    LDA #$00                    ; B790
    STA SpawnDamage             ; B792
    LDA #$0A                    ; B795
    STA SpawnProBank            ; B797
    LDA #$08                    ; B79A
    STA SpawnFrameBank          ; B79C
    LDA #$00                    ; B79F
    STA SpawnByte15             ; B7A1
    LDA #$02                    ; B7A4
    STA $04                     ; B7A6
    LDA #$0C                    ; B7A8
    STA $05                     ; B7AA
    JSR SpawnObjectSlot0        ; B7AC
    RTS                         ; B7AF
B185_B7B0:
    RTS                         ; B7B0
UpdateBirdSpawner:
; raises the number of bird entries $0586 (3, 6, 9) over time ($0571); takes a free 3-byte entry at $066C, gives it a random drop delay $066E and spawns a bird in its lane
    LDX #$00                    ; B7B1
    LDA BirdSpawnTimer          ; B7B3
    CMP #$FF                    ; B7B6
    BEQ B185_B7E6               ; B7B8
    INC BirdSpawnTimer          ; B7BA
    LDA BirdSpawnTimer          ; B7BD
    CMP #$10                    ; B7C0
    BEQ B185_B7CC               ; B7C2
    CMP #$30                    ; B7C4
    BEQ B185_B7D4               ; B7C6
    CMP #$50                    ; B7C8
    BEQ B185_B7DC               ; B7CA
B185_B7CC:
    LDA #$03                    ; B7CC
    STA BirdLaneCount           ; B7CE
    JMP B185_B7E6               ; B7D1
B185_B7D4:
    LDA #$06                    ; B7D4
    STA BirdLaneCount           ; B7D6
    JMP B185_B7E6               ; B7D9
B185_B7DC:
    LDA #$09                    ; B7DC
    STA BirdLaneCount           ; B7DE
    LDA #$FF                    ; B7E1
    STA BirdSpawnTimer          ; B7E3
B185_B7E6:
    LDA BirdLanes,X             ; B7E6
    BEQ B185_B7F8               ; B7E9
    TXA                         ; B7EB
    CLC                         ; B7EC
    ADC #$03                    ; B7ED
    CMP BirdLaneCount           ; B7EF
    BCS B185_B7B0               ; B7F2
    TAX                         ; B7F4
    JMP B185_B7E6               ; B7F5
B185_B7F8:
    STX SpawnDamage             ; B7F8
    LDA #$01                    ; B7FB
    STA BirdLanes,X             ; B7FD
B185_B800:
    JSR RandomNext              ; B800
    LDA RandomSeed              ; B803
    AND #$3F                    ; B805
    CLC                         ; B807
    ADC #$09                    ; B808
    CMP #$7A                    ; B80A
    BCS B185_B800               ; B80C
    STA BirdLanes+2,X           ; B80E
    LDA BirdLanes+1,X           ; B811
    STA SpawnY                  ; B814
    JSR SpawnBird               ; B817
    RTS                         ; B81A
SpawnBird:
; object type 1 at the lane's Y (A) in slots 1-11, random direction (action 0 or 1); its handler counts down the drop delay and drops an egg or a bomb
    LDA #$01                    ; B81B
    STA SpawnType               ; B81D
    LDA #$0A                    ; B820
    STA SpawnSpriteAttr         ; B822
    LDA #$00                    ; B825
    STA SpawnHitClass           ; B827
    JSR RandomNext              ; B82A
    LDA RandomSeed              ; B82D
    AND #$01                    ; B82F
    STA SpawnAction             ; B831
    BEQ B185_B83B               ; B834
    LDA #$0A                    ; B836
    STA SpawnSpriteAttr         ; B838
B185_B83B:
    LDA #$00                    ; B83B
    STA SpawnX                  ; B83D
    LDA #$00                    ; B840
    STA SpawnXHi                ; B842
    STA SpawnYHi                ; B845
    LDA #$00                    ; B848
    STA SpawnAnimSet            ; B84A
    LDA #$00                    ; B84D
    STA SpawnAngle              ; B84F
    LDA #$00                    ; B852
    STA SpawnFlags              ; B854
    LDA #$FF                    ; B857
    STA SpawnHealth             ; B859
    LDA #$0A                    ; B85C
    STA SpawnProBank            ; B85E
    LDA #$08                    ; B861
    STA SpawnFrameBank          ; B863
    LDA #$00                    ; B866
    STA SpawnByte15             ; B868
    LDA #$02                    ; B86B
    STA $04                     ; B86D
    LDA #$0C                    ; B86F
    STA $05                     ; B871
    JSR SpawnObjectSlots1to11   ; B873
    RTS                         ; B876
SpawnEgg:
; object type 2 at the bird's position $056F/$0570; its handler falls and, touching the player, adds 10 to the score and 1 to the egg count $067D
    LDA #$02                    ; B877
    STA SpawnType               ; B879
    LDA #$2A                    ; B87C
    STA SpawnSpriteAttr         ; B87E
    LDA #$02                    ; B881
    STA SpawnHitClass           ; B883
    LDA #$00                    ; B886
    STA SpawnAction             ; B888
    LDA DropY                   ; B88B
    STA SpawnY                  ; B88E
    LDA DropX                   ; B891
    STA SpawnX                  ; B894
    LDA #$00                    ; B897
    STA SpawnXHi                ; B899
    STA SpawnYHi                ; B89C
    LDA #$00                    ; B89F
    STA SpawnAnimSet            ; B8A1
    LDA #$00                    ; B8A4
    STA SpawnAngle              ; B8A6
    LDA #$00                    ; B8A9
    STA SpawnFlags              ; B8AB
    LDA #$FF                    ; B8AE
    STA SpawnHealth             ; B8B0
    LDA #$00                    ; B8B3
    STA SpawnDamage             ; B8B5
    LDA #$0A                    ; B8B8
    STA SpawnProBank            ; B8BA
    LDA #$08                    ; B8BD
    STA SpawnFrameBank          ; B8BF
    LDA #$00                    ; B8C2
    STA SpawnByte15             ; B8C4
    LDA #$02                    ; B8C7
    STA $04                     ; B8C9
    LDA #$0C                    ; B8CB
    STA $05                     ; B8CD
    JSR SpawnObjectSlots1to11   ; B8CF
    RTS                         ; B8D2
SpawnBomb:
; object type 3 at $056F/$0570; its handler falls and, touching the player, removes it and spawns the explosion
    LDA #$03                    ; B8D3
    STA SpawnType               ; B8D5
    LDA #$2A                    ; B8D8
    STA SpawnSpriteAttr         ; B8DA
    LDA #$03                    ; B8DD
    STA SpawnHitClass           ; B8DF
    LDA #$00                    ; B8E2
    STA SpawnAction             ; B8E4
    LDA DropY                   ; B8E7
    STA SpawnY                  ; B8EA
    LDA DropX                   ; B8ED
    STA SpawnX                  ; B8F0
    LDA #$00                    ; B8F3
    STA SpawnXHi                ; B8F5
    STA SpawnYHi                ; B8F8
    LDA #$00                    ; B8FB
    STA SpawnAnimSet            ; B8FD
    LDA #$00                    ; B900
    STA SpawnAngle              ; B902
    LDA #$00                    ; B905
    STA SpawnFlags              ; B907
    LDA #$FF                    ; B90A
    STA SpawnHealth             ; B90C
    LDA #$00                    ; B90F
    STA SpawnDamage             ; B911
    LDA #$0A                    ; B914
    STA SpawnProBank            ; B916
    LDA #$08                    ; B919
    STA SpawnFrameBank          ; B91B
    LDA #$00                    ; B91E
    STA SpawnByte15             ; B920
    LDA #$02                    ; B923
    STA $04                     ; B925
    LDA #$0C                    ; B927
    STA $05                     ; B929
    JSR SpawnObjectSlots1to11   ; B92B
    RTS                         ; B92E
SpawnExplosion:
; object type 4 at $056F/$0570; when its animation ends it sets $057E and respawns the player
    LDA #$04                    ; B92F
    STA SpawnType               ; B931
    LDA #$4A                    ; B934
    STA SpawnSpriteAttr         ; B936
    LDA #$00                    ; B939
    STA SpawnHitClass           ; B93B
    LDA #$00                    ; B93E
    STA SpawnAction             ; B940
    LDA DropY                   ; B943
    STA SpawnY                  ; B946
    LDA DropX                   ; B949
    STA SpawnX                  ; B94C
    LDA #$00                    ; B94F
    STA SpawnXHi                ; B951
    STA SpawnYHi                ; B954
    LDA #$00                    ; B957
    STA SpawnAnimSet            ; B959
    LDA #$00                    ; B95C
    STA SpawnAngle              ; B95E
    LDA #$00                    ; B961
    STA SpawnFlags              ; B963
    LDA #$FF                    ; B966
    STA SpawnHealth             ; B968
    LDA #$00                    ; B96B
    STA SpawnDamage             ; B96D
    LDA #$0A                    ; B970
    STA SpawnProBank            ; B972
    LDA #$08                    ; B975
    STA SpawnFrameBank          ; B977
    LDA #$00                    ; B97A
    STA SpawnByte15             ; B97C
    LDA #$02                    ; B97F
    STA $04                     ; B981
    LDA #$0C                    ; B983
    STA $05                     ; B985
    JSR SpawnObjectSlots1to11   ; B987
    RTS                         ; B98A
SpawnResultMessage:
; object type 5 at X $80, Y $60 with action $0580 (2 after a lost life, 0 at game over); its handler sets $057C at the end
    LDA #$05                    ; B98B
    STA SpawnType               ; B98D
    LDA #$6A                    ; B990
    STA SpawnSpriteAttr         ; B992
    LDA #$00                    ; B995
    STA SpawnHitClass           ; B997
    LDA MessageAction           ; B99A
    STA SpawnAction             ; B99D
    LDA #$60                    ; B9A0
    STA SpawnY                  ; B9A2
    LDA #$80                    ; B9A5
    STA SpawnX                  ; B9A7
    LDA #$00                    ; B9AA
    STA SpawnXHi                ; B9AC
    STA SpawnYHi                ; B9AF
    LDA #$00                    ; B9B2
    STA SpawnAnimSet            ; B9B4
    LDA #$00                    ; B9B7
    STA SpawnAngle              ; B9B9
    LDA #$00                    ; B9BC
    STA SpawnFlags              ; B9BE
    LDA #$FF                    ; B9C1
    STA SpawnHealth             ; B9C3
    LDA #$00                    ; B9C6
    STA SpawnDamage             ; B9C8
    LDA #$0A                    ; B9CB
    STA SpawnProBank            ; B9CD
    LDA #$08                    ; B9D0
    STA SpawnFrameBank          ; B9D2
    LDA #$00                    ; B9D5
    STA SpawnByte15             ; B9D7
    LDA #$02                    ; B9DA
    STA $04                     ; B9DC
    LDA #$0C                    ; B9DE
    STA $05                     ; B9E0
    JSR SpawnObjectSlots1to11   ; B9E2
    RTS                         ; B9E5
SpawnStartMessage:
; object type 6 at X $80, Y $60 with action $0580; its handler sets $057D when the animation ends (round start)
    LDA #$06                    ; B9E6
    STA SpawnType               ; B9E8
    LDA #$6A                    ; B9EB
    STA SpawnSpriteAttr         ; B9ED
    LDA #$00                    ; B9F0
    STA SpawnHitClass           ; B9F2
    LDA MessageAction           ; B9F5
    STA SpawnAction             ; B9F8
    LDA #$60                    ; B9FB
    STA SpawnY                  ; B9FD
    LDA #$80                    ; BA00
    STA SpawnX                  ; BA02
    LDA #$00                    ; BA05
    STA SpawnXHi                ; BA07
    STA SpawnYHi                ; BA0A
    LDA #$00                    ; BA0D
    STA SpawnAnimSet            ; BA0F
    LDA #$00                    ; BA12
    STA SpawnAngle              ; BA14
    LDA #$00                    ; BA17
    STA SpawnFlags              ; BA19
    LDA #$FF                    ; BA1C
    STA SpawnHealth             ; BA1E
    LDA #$00                    ; BA21
    STA SpawnDamage             ; BA23
    LDA #$0A                    ; BA26
    STA SpawnProBank            ; BA28
    LDA #$08                    ; BA2B
    STA SpawnFrameBank          ; BA2D
    LDA #$00                    ; BA30
    STA SpawnByte15             ; BA32
    LDA #$02                    ; BA35
    STA $04                     ; BA37
    LDA #$0C                    ; BA39
    STA $05                     ; BA3B
    JSR SpawnObjectSlots1to11   ; BA3D
    RTS                         ; BA40
SpawnEggCountDigits:
; three type 7 objects at Y $70 (X $78, $88, $90): tile $0A and the egg count digits $067E/$067D
    LDA #$0A                    ; BA41
    STA SpawnByte15             ; BA43
    LDA #$70                    ; BA46
    STA SpawnY                  ; BA48
    LDA #$78                    ; BA4B
    STA SpawnX                  ; BA4D
    JSR SpawnDigitObject        ; BA50
    LDA EggCountTens            ; BA53
    STA SpawnByte15             ; BA56
    LDA #$70                    ; BA59
    STA SpawnY                  ; BA5B
    LDA #$88                    ; BA5E
    STA SpawnX                  ; BA60
    JSR SpawnDigitObject        ; BA63
    LDA EggCountOnes            ; BA66
    STA SpawnByte15             ; BA69
    LDA #$70                    ; BA6C
    STA SpawnY                  ; BA6E
    LDA #$90                    ; BA71
    STA SpawnX                  ; BA73
    JSR SpawnDigitObject        ; BA76
    RTS                         ; BA79
SpawnDigitObject:
; object type 7 at X A (frame from $0C11) in slots 1-11
    LDA #$00                    ; BA7A
    STA SpawnAction             ; BA7C
    LDA #$07                    ; BA7F
    STA SpawnType               ; BA81
    LDA #$2A                    ; BA84
    STA SpawnSpriteAttr         ; BA86
    LDA #$00                    ; BA89
    STA SpawnHitClass           ; BA8B
    LDA #$00                    ; BA8E
    STA SpawnXHi                ; BA90
    STA SpawnYHi                ; BA93
    LDA #$00                    ; BA96
    STA SpawnAnimSet            ; BA98
    LDA #$00                    ; BA9B
    STA SpawnAngle              ; BA9D
    LDA #$00                    ; BAA0
    STA SpawnFlags              ; BAA2
    LDA #$FF                    ; BAA5
    STA SpawnHealth             ; BAA7
    LDA #$00                    ; BAAA
    STA SpawnDamage             ; BAAC
    LDA #$0A                    ; BAAF
    STA SpawnProBank            ; BAB1
    LDA #$08                    ; BAB4
    STA SpawnFrameBank          ; BAB6
    LDA #$02                    ; BAB9
    STA $04                     ; BABB
    LDA #$0C                    ; BABD
    STA $05                     ; BABF
    JSR SpawnObjectSlots1to11   ; BAC1
    RTS                         ; BAC4
SpawnPauseObject:
; called only by HandlePause (JSR $BAC5 at $E623) when $3F is 0 and PadPressed bit 4 is set; object type 8 at X $F0, Y $60, HP $FF
    LDY #$00                    ; BAC5
    LDA #$08                    ; BAC7
    STA SpawnType               ; BAC9
    LDA #$00                    ; BACC
    STA SpawnAction             ; BACE
    LDA #$00                    ; BAD1
    STA SpawnAnimSet            ; BAD3
    LDA #$00                    ; BAD6
    STA SpawnAngle              ; BAD8
    LDA #$60                    ; BADB
    STA SpawnY                  ; BADD
    LDA #$00                    ; BAE0
    STA SpawnYHi                ; BAE2
    LDA #$F0                    ; BAE5
    STA SpawnX                  ; BAE7
    LDA #$00                    ; BAEA
    STA SpawnXHi                ; BAEC
    LDA #$00                    ; BAEF
    STA SpawnHitClass           ; BAF1
    LDA #$00                    ; BAF4
    STA SpawnFlags              ; BAF6
    LDA #$FF                    ; BAF9
    STA SpawnHealth             ; BAFB
    LDA #$00                    ; BAFE
    STA SpawnDamage             ; BB00
    LDA #$0A                    ; BB03
    STA SpawnProBank            ; BB05
    LDA #$08                    ; BB08
    STA SpawnFrameBank          ; BB0A
    LDA #$6A                    ; BB0D
    STA SpawnSpriteAttr         ; BB0F
    LDA #$00                    ; BB12
    STA SpawnByte15             ; BB14
    LDA #$02                    ; BB17
    STA $04                     ; BB19
    LDA #$0C                    ; BB1B
    STA $05                     ; BB1D
    JSR EmptyRoutine            ; BB1F
    JSR SpawnObjectSlots1to11   ; BB22
    RTS                         ; BB25
B185_BB26:
; data region $30BB26-$30BB26 (table): bank 185 $BB26: entry 0 ($38) of the 2-entry PPU address table of the time digits, read by LDA $BB26,Y at $BB60 with Y = 0-1, the digit number (LDY #$00 at $BB4D; INY / CPY #$02 at $BB74 ends the loop); entry 1 was read in recordings, and the loop reads entry 0 first. Its own read flag is also the dummy read after the RTS at $BB25
    .byte $38,$36
UpdateTimer:
; every $4C frames ($0578) counts the two time digits $0679/$067A down and queues them; at 00 sets $057F
    LDA TimerTick               ; BB28
    CMP #$4C                    ; BB2B
    BNE B185_BB7C               ; BB2D
    LDA #$00                    ; BB2F
    STA TimerTick               ; BB31
    DEC TimeOnes                ; BB34
    LDA TimeOnes                ; BB37
    CMP #$FF                    ; BB3A
    BNE B185_BB4D               ; BB3C
    LDA #$09                    ; BB3E
    STA TimeOnes                ; BB40
    DEC TimeTens                ; BB43
    LDA TimeTens                ; BB46
    CMP #$FF                    ; BB49
    BEQ B185_BB7D               ; BB4B
B185_BB4D:
    LDY #$00                    ; BB4D
B185_BB4F:
    TYA                         ; BB4F
    PHA                         ; BB50
    LDA TimeOnes,Y              ; BB51
    TAY                         ; BB54
    LDA B185_BB8D,Y             ; BB55
    STA $04                     ; BB58
    LDA #$00                    ; BB5A
    STA $05                     ; BB5C
    PLA                         ; BB5E
    TAY                         ; BB5F
    LDA B185_BB26,Y             ; BB60
    STA $02                     ; BB63
    LDA #$00                    ; BB65
    STA $03                     ; BB67
    LDA #$01                    ; BB69
    STA $06                     ; BB6B
    LDA #$02                    ; BB6D
    STA $07                     ; BB6F
    JSR QueueScreenBlockX2      ; BB71
    INY                         ; BB74
    CPY #$02                    ; BB75
    BEQ B185_BB7C               ; BB77
    JMP B185_BB4F               ; BB79
B185_BB7C:
    RTS                         ; BB7C
B185_BB7D:
    LDA #$06                    ; BB7D
    STA TimeTens                ; BB7F
    LDA #$01                    ; BB82
    STA TimeOnes                ; BB84
    LDA #$01                    ; BB87
    STA TimeUp                  ; BB89
    RTS                         ; BB8C
B185_BB8D:
    .byte $18,$1A,$1C,$1E,$20,$2A,$2C,$36,$38,$3A
B185_BB97:
    .byte $3C
B185_BB98:
    .byte $2C,$2A
DrawLevelTableDigits:
; the two digits $067B/$067C (from the round table) queued as screen blocks
    LDY #$00                    ; BB9A
B185_BB9C:
    TYA                         ; BB9C
    PHA                         ; BB9D
    LDA RoundTargetOnes,Y       ; BB9E
    TAY                         ; BBA1
    LDA B185_BB8D,Y             ; BBA2
    STA $04                     ; BBA5
    PLA                         ; BBA7
    TAY                         ; BBA8
    LDA #$00                    ; BBA9
    STA $05                     ; BBAB
    LDA B185_BB98,Y             ; BBAD
    STA $02                     ; BBB0
    LDA #$00                    ; BBB2
    STA $03                     ; BBB4
    LDA #$01                    ; BBB6
    STA $06                     ; BBB8
    LDA #$02                    ; BBBA
    STA $07                     ; BBBC
    JSR QueueScreenBlockX2      ; BBBE
    INY                         ; BBC1
    CPY #$02                    ; BBC2
    BEQ B185_BBC9               ; BBC4
    JMP B185_BB9C               ; BBC6
B185_BBC9:
    RTS                         ; BBC9
DrawRoundBlock:
; QueueScreenBlockX2 (and QueueScreenBlockX2_2) of a 6x2 block picked by $0584 to PPU $02DA; entry 7 clears it
    LDA RoundBlock              ; BBCA
    ASL A                       ; BBCD
    TAY                         ; BBCE
    LDA B185_BC8E,Y             ; BBCF
    STA $04                     ; BBD2
    LDA B185_BC8F,Y             ; BBD4
    STA $05                     ; BBD7
    LDA #$DA                    ; BBD9
    STA $02                     ; BBDB
    LDA #$02                    ; BBDD
    STA $03                     ; BBDF
    LDA #$06                    ; BBE1
    STA $06                     ; BBE3
    LDA #$02                    ; BBE5
    STA $07                     ; BBE7
    JSR QueueScreenBlockX2      ; BBE9
    LDA RoundBlock              ; BBEC
    ASL A                       ; BBEF
    TAY                         ; BBF0
    LDA B185_BC8E,Y             ; BBF1
    STA $04                     ; BBF4
    LDA B185_BC8F,Y             ; BBF6
    STA $05                     ; BBF9
    LDA #$DA                    ; BBFB
    STA $02                     ; BBFD
    LDA #$02                    ; BBFF
    STA $03                     ; BC01
    LDA #$06                    ; BC03
    STA $06                     ; BC05
    LDA #$02                    ; BC07
    STA $07                     ; BC09
    JSR QueueScreenBlockX2_2    ; BC0B
    RTS                         ; BC0E
DrawRound7Block:
; in State41 when the round $0583 is 7: QueueScreenBlockX2 and QueueScreenBlockX2_2 of a 12x2 block from screen offset $0D00 (table $BC9E) to the PPU address at $BCA0
    LDA B185_BC9E               ; BC0F
    STA $04                     ; BC12
    LDA B185_BC9F               ; BC14
    STA $05                     ; BC17
    LDA B185_BCA0               ; BC19
    STA $02                     ; BC1C
    LDA B185_BCA1               ; BC1E
    STA $03                     ; BC21
    LDA #$0C                    ; BC23
    STA $06                     ; BC25
    LDA #$02                    ; BC27
    STA $07                     ; BC29
    JSR QueueScreenBlockX2      ; BC2B
    LDA B185_BC9E               ; BC2E
    STA $04                     ; BC31
    LDA B185_BC9F               ; BC33
    STA $05                     ; BC36
    LDA B185_BCA0               ; BC38
    STA $02                     ; BC3B
    LDA B185_BCA1               ; BC3D
    STA $03                     ; BC40
    LDA #$0C                    ; BC42
    STA $06                     ; BC44
    LDA #$02                    ; BC46
    STA $07                     ; BC48
    JSR QueueScreenBlockX2_2    ; BC4A
    RTS                         ; BC4D
InitBirdLanes:
; lane Y positions $066D/$0670/$0673 = $10, $30, $50
    LDA #$10                    ; BC4E
    STA BirdLanes+1             ; BC50
    LDA #$30                    ; BC53
    STA BirdLanes+4             ; BC55
    LDA #$50                    ; BC58
    STA BirdLanes+7             ; BC5A
    RTS                         ; BC5D
ResetStatusDigits:
; queues the zero digit tile at the ten status digit positions
    LDY #$00                    ; BC5E
B185_BC60:
    CPY #$09                    ; BC60
    BNE B185_BC6A               ; BC62
    LDA B185_BB97               ; BC64
    JMP B185_BC6D               ; BC67
B185_BC6A:
    LDA B185_BB8D               ; BC6A
B185_BC6D:
    STA $04                     ; BC6D
    LDA #$00                    ; BC6F
    STA $05                     ; BC71
    STA $03                     ; BC73
    LDA B185_BB8D,Y             ; BC75
    STA $02                     ; BC78
    LDA #$01                    ; BC7A
    STA $06                     ; BC7C
    LDA #$02                    ; BC7E
    STA $07                     ; BC80
    JSR QueueScreenBlockX2      ; BC82
    INY                         ; BC85
    CPY #$0A                    ; BC86
    BEQ B185_BC8D               ; BC88
    JMP B185_BC60               ; BC8A
B185_BC8D:
    RTS                         ; BC8D
B185_BC8E:
; data region $30BC8E-$30BC8E (table): bank 185 $BC8E: the low byte of entry 0 of the round block source table (words), read by LDA $BC8E,Y at $BBCF and $BBF1 in DrawRoundBlock with Y = 2 x RoundBlock $0584 (ASL A / TAY). Recordings read its high byte $BC8F, which only LDA $BC8F,Y at $BBD4/$BBF6 with Y = 0 reaches (Y is even), so the load before it read $BC8E. Its own read flag is also the dummy read after the RTS at $BC8D
    .byte $00
B185_BC8F:
    .byte $09,$80,$09,$00,$0A,$80,$0A,$00,$0B,$80,$0B,$00,$0C,$80,$0C
B185_BC9E:
    .byte $00
B185_BC9F:
    .byte $0D
B185_BCA0:
    .byte $94
B185_BCA1:
    .byte $03
B185_BCA2:
    .byte $00
B185_BCA3:
    .byte $03
B185_BCA4:
    .byte $40,$00,$03,$45,$05,$03,$50,$05,$03,$55,$00,$04,$60,$00,$04,$65
    .byte $00,$04,$75,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
