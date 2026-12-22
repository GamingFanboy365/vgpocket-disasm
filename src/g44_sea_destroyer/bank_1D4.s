; Sea Destroyer -- bank $1D4, file $3A8000-$3A9FFF, CPU $A000-$BFFF
; code 2886 bytes, CPU data 571, graphics 0, untouched 4742
.segment "BANK_1D4"

; data region $3A8000-$3A8000 (unused): bank number byte: $08, this bank's number in the game's Addr8000Bank/AddrA000Bank units (StateMajor4 maps it with LDA #$08 / STA AddrA000Bank at $C5B4), like $0A at $1D5:$8000, $0C at $1D6:$C000 and $0E at $1D7:$E000 (the first byte of each program bank; other games do the same); no instruction operand, word or immediate pair in banks 1D0-1D7 reads $A000
    .byte $08
B1D4_A001:
    .addr B1D4_A033             ; A001
    .addr B1D4_A0C1             ; A003
    .addr B1D4_A17C             ; A005
    .addr B1D4_A19A             ; A007
    .addr B1D4_A1B8             ; A009
    .addr B1D4_A1D6             ; A00B
    .addr B1D4_A1F4             ; A00D
    .addr B1D4_A211             ; A00F
    .addr B1D4_A22E             ; A011
    .addr B1D4_A24B             ; A013
    .addr B1D4_A268             ; A015
    .addr B1D4_A285             ; A017
    .addr B1D4_A2A2             ; A019
    .addr B1D4_A2BF             ; A01B
    .addr B1D4_A2DC             ; A01D
    .addr B1D4_A2F7             ; A01F
    .addr B1D4_A312             ; A021
    .addr B1D4_A32D             ; A023
    .addr B1D4_A348             ; A025
    .addr B1D4_A363             ; A027
    .addr B1D4_A380             ; A029
    .addr B1D4_A39E             ; A02B
    .addr B1D4_A3D0             ; A02D
    .addr B1D4_A3E0             ; A02F
    .addr B1D4_A419             ; A031
B1D4_A033:
    .addr B1D4_A035             ; A033
B1D4_A035:
    .addr B1D4_A037             ; A035
B1D4_A037:
    .addr B1D4_A039             ; A037
B1D4_A039:
    .addr B1D4_A042             ; A039
    .byte $10,$01,$00,$00,$00,$00,$00
B1D4_A042:
    LDA #$00                    ; A042
    STA ObjSpeedYFrac,X         ; A044
    STA ObjSpeedYLo,X           ; A047
    STA ObjSpeedYHi,X           ; A04A
    STA ObjSpeedXFrac,X         ; A04D
    STA ObjSpeedXLo,X           ; A050
    STA ObjSpeedXHi,X           ; A053
    LDA PadHeld                 ; A056
    AND #$01                    ; A058
    BEQ B1D4_A06D               ; A05A
    LDA ObjXLo,X                ; A05C
    CMP #$E8                    ; A05F
    BCS B1D4_A06D               ; A061
    LDA #$01                    ; A063
    STA ObjSpeedXLo,X           ; A065
    LDA #$00                    ; A068
    STA ObjSpeedXHi,X           ; A06A
B1D4_A06D:
    LDA PadHeld                 ; A06D
    AND #$02                    ; A06F
    BEQ B1D4_A084               ; A071
    LDA ObjXLo,X                ; A073
    CMP #$18                    ; A076
    BCC B1D4_A084               ; A078
    LDA #$FF                    ; A07A
    STA ObjSpeedXLo,X           ; A07C
    LDA #$FF                    ; A07F
    STA ObjSpeedXHi,X           ; A081
B1D4_A084:
    LDA PadPressed              ; A084
    AND #$80                    ; A086
    BEQ B1D4_A09E               ; A088
    JSR SpawnPlayerShot         ; A08A
    LDA PlayerShotCount         ; A08D
    CMP #$03                    ; A090
    BCS B1D4_A09D               ; A092
    LDA #$18                    ; A094
    STA SndRequest              ; A096
    INC PlayerShotCount         ; A099
    RTS                         ; A09C
B1D4_A09D:
    RTS                         ; A09D
B1D4_A09E:
    LDA ObjHitBy,X              ; A09E
    AND #$40                    ; A0A1
    BEQ B1D4_A0C0               ; A0A3
    STX HitPlayerSlot           ; A0A5
    LDA ObjHitBy,X              ; A0A8
    AND #$3F                    ; A0AB
    TAY                         ; A0AD
    LDA ObjHitClass,Y           ; A0AE
    AND #$0F                    ; A0B1
    CMP #$09                    ; A0B3
    BNE B1D4_A0C0               ; A0B5
    LDA #$16                    ; A0B7
    STA SndRequest              ; A0B9
    JSR SpawnPlayerHitEffect    ; A0BC
    RTS                         ; A0BF
B1D4_A0C0:
    RTS                         ; A0C0
B1D4_A0C1:
; data region $3A80C1-$3A80C1 (table): bank 1D4 $A0C1: the low byte of the first word ($A0C3, animation-set group 0) of object type 1's table, which the type table word at $A003 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A0C2 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A0C2 only as the second byte of this word); recordings read $A0C2, so the load before it read $A0C1. Its own read flag is also the dummy read after the RTS at $A0C0
    .addr B1D4_A0C3             ; A0C1
B1D4_A0C3:
    .addr B1D4_A0C5             ; A0C3
B1D4_A0C5:
    .addr B1D4_A0C7             ; A0C5
B1D4_A0C7:
    .addr B1D4_A0D4             ; A0C7
    .byte $04,$04,$80,$01,$00,$00,$01,$08,$01,$09
B1D4_A0D3:
    RTS                         ; A0D3
B1D4_A0D4:
    LDA ObjYLo,X                ; A0D4
    CMP #$E8                    ; A0D7
    BCC B1D4_A0E2               ; A0D9
    DEC PlayerShotCount         ; A0DB
    JSR ClearObject             ; A0DE
    RTS                         ; A0E1
B1D4_A0E2:
    LDA ObjHitBy,X              ; A0E2
    AND #$40                    ; A0E5
    BEQ B1D4_A0D3               ; A0E7
    STX HitEnemySlot            ; A0E9
    LDA ObjHitBy,X              ; A0EC
    AND #$3F                    ; A0EF
    TAY                         ; A0F1
    LDA ObjHitClass,Y           ; A0F2
    AND #$0F                    ; A0F5
    CMP #$03                    ; A0F7
    BNE B1D4_A10D               ; A0F9
    JSR ClearObject             ; A0FB
    JSR SpawnEnemyHitEffect     ; A0FE
B1D4_A101:
    LDA #$02                    ; A101
    STA ScoreAdd                ; A103
    DEC PlayerShotCount         ; A106
    JSR ScoreEnemyHit           ; A109
    RTS                         ; A10C
B1D4_A10D:
    CMP #$04                    ; A10D
    BNE B1D4_A123               ; A10F
    JSR ClearObject             ; A111
    JSR SpawnEnemyHitEffect     ; A114
    LDA #$02                    ; A117
    STA ScoreAdd                ; A119
    DEC PlayerShotCount         ; A11C
    JSR ScoreEnemyHit           ; A11F
    RTS                         ; A122
B1D4_A123:
    CMP #$05                    ; A123
    BNE B1D4_A139               ; A125
    JSR ClearObject             ; A127
    JSR SpawnEnemyHitEffect     ; A12A
    LDA #$02                    ; A12D
    STA ScoreAdd                ; A12F
    DEC PlayerShotCount         ; A132
    JSR ScoreEnemyHit           ; A135
    RTS                         ; A138
B1D4_A139:
    CMP #$06                    ; A139
    BNE B1D4_A14F               ; A13B
    JSR ClearObject             ; A13D
    JSR SpawnEnemyHitEffect     ; A140
    LDA #$01                    ; A143
    STA ScoreAdd                ; A145
    DEC PlayerShotCount         ; A148
    JSR ScoreEnemyHit           ; A14B
    RTS                         ; A14E
B1D4_A14F:
    CMP #$07                    ; A14F
    BNE B1D4_A165               ; A151
    JSR ClearObject             ; A153
    JSR SpawnEnemyHitEffect     ; A156
    LDA #$01                    ; A159
    STA ScoreAdd                ; A15B
    DEC PlayerShotCount         ; A15E
    JSR ScoreEnemyHit           ; A161
    RTS                         ; A164
B1D4_A165:
    CMP #$08                    ; A165
    BNE B1D4_A17B               ; A167
    JSR ClearObject             ; A169
    JSR SpawnEnemyHitEffect     ; A16C
    LDA #$05                    ; A16F
    STA ScoreAdd                ; A171
    DEC PlayerShotCount         ; A174
    JSR ScoreEnemyHit           ; A177
    RTS                         ; A17A
B1D4_A17B:
    RTS                         ; A17B
B1D4_A17C:
    .addr B1D4_A17E             ; A17C
B1D4_A17E:
    .addr B1D4_A180             ; A17E
B1D4_A180:
    .addr B1D4_A182             ; A180
B1D4_A182:
    .addr B1D4_A18B             ; A182
    .byte $10,$01,$00,$00,$A0,$FE,$0D
B1D4_A18B:
    LDA ObjXLo,X                ; A18B
    CMP #$02                    ; A18E
    BCS B1D4_A196               ; A190
    JSR ClearEnemyAndFreeRow    ; A192
    RTS                         ; A195
B1D4_A196:
    JSR SpawnEnemyShotType0E    ; A196
    RTS                         ; A199
B1D4_A19A:
; data region $3A819A-$3A819A (table): bank 1D4 $A19A: the low byte of the first word ($A19C, animation-set group 0) of object type 3's table, which the type table word at $A007 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A19B by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A19B only as the second byte of this word); recordings read $A19B, so the load before it read $A19A. Its own read flag is also the dummy read after the RTS at $A199
    .addr B1D4_A19C             ; A19A
B1D4_A19C:
    .addr B1D4_A19E             ; A19C
B1D4_A19E:
    .addr B1D4_A1A0             ; A19E
B1D4_A1A0:
    .addr B1D4_A1A9             ; A1A0
    .byte $10,$01,$00,$00,$60,$01,$0E
B1D4_A1A9:
    LDA ObjXLo,X                ; A1A9
    CMP #$FC                    ; A1AC
    BCC B1D4_A1B4               ; A1AE
    JSR ClearEnemyAndFreeRow    ; A1B0
    RTS                         ; A1B3
B1D4_A1B4:
    JSR SpawnEnemyShotType0E    ; A1B4
    RTS                         ; A1B7
B1D4_A1B8:
; data region $3A81B8-$3A81B8 (table): bank 1D4 $A1B8: the low byte of the first word ($A1BA, animation-set group 0) of object type 4's table, which the type table word at $A009 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A1B9 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A1B9 only as the second byte of this word); recordings read $A1B9, so the load before it read $A1B8. Its own read flag is also the dummy read after the RTS at $A1B7
    .addr B1D4_A1BA             ; A1B8
B1D4_A1BA:
    .addr B1D4_A1BC             ; A1BA
B1D4_A1BC:
    .addr B1D4_A1BE             ; A1BC
B1D4_A1BE:
    .addr B1D4_A1C7             ; A1BE
    .byte $10,$01,$00,$00,$A0,$FE,$0F
B1D4_A1C7:
    LDA ObjXLo,X                ; A1C7
    CMP #$02                    ; A1CA
    BCS B1D4_A1D2               ; A1CC
    JSR ClearEnemyAndFreeRow    ; A1CE
    RTS                         ; A1D1
B1D4_A1D2:
    JSR SpawnEnemyShotType0F    ; A1D2
    RTS                         ; A1D5
B1D4_A1D6:
; data region $3A81D6-$3A81D6 (table): bank 1D4 $A1D6: the low byte of the first word ($A1D8, animation-set group 0) of object type 5's table, which the type table word at $A00B points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A1D7 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A1D7 only as the second byte of this word); recordings read $A1D7, so the load before it read $A1D6. Its own read flag is also the dummy read after the RTS at $A1D5
    .addr B1D4_A1D8             ; A1D6
B1D4_A1D8:
    .addr B1D4_A1DA             ; A1D8
B1D4_A1DA:
    .addr B1D4_A1DC             ; A1DA
B1D4_A1DC:
    .addr B1D4_A1E5             ; A1DC
    .byte $10,$01,$00,$00,$60,$01,$10
B1D4_A1E5:
    LDA ObjXLo,X                ; A1E5
    CMP #$FC                    ; A1E8
    BCC B1D4_A1F0               ; A1EA
    JSR ClearEnemyAndFreeRow    ; A1EC
    RTS                         ; A1EF
B1D4_A1F0:
    JSR SpawnEnemyShotType0F    ; A1F0
    RTS                         ; A1F3
B1D4_A1F4:
; data region $3A81F4-$3A81F4 (table): bank 1D4 $A1F4: the low byte of the first word ($A1F6, animation-set group 0) of object type 6's table, which the type table word at $A00D points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A1F5 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A1F5 only as the second byte of this word); recordings read $A1F5, so the load before it read $A1F4. Its own read flag is also the dummy read after the RTS at $A1F3
    .addr B1D4_A1F6             ; A1F4
B1D4_A1F6:
    .addr B1D4_A1F8             ; A1F6
B1D4_A1F8:
    .addr B1D4_A1FA             ; A1F8
B1D4_A1FA:
    .addr B1D4_A203             ; A1FA
    .byte $10,$01,$00,$00,$A0,$FE,$11
B1D4_A203:
    LDA ObjXLo,X                ; A203
    CMP #$02                    ; A206
    BCS B1D4_A20D               ; A208
    JSR ClearEnemyAndFreeRow    ; A20A
B1D4_A20D:
    JSR SpawnEnemyShotType10    ; A20D
    RTS                         ; A210
B1D4_A211:
; data region $3A8211-$3A8211 (table): bank 1D4 $A211: the low byte of the first word ($A213, animation-set group 0) of object type 7's table, which the type table word at $A00F points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A212 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A212 only as the second byte of this word); recordings read $A212, so the load before it read $A211. Its own read flag is also the dummy read after the RTS at $A210
    .addr B1D4_A213             ; A211
B1D4_A213:
    .addr B1D4_A215             ; A213
B1D4_A215:
    .addr B1D4_A217             ; A215
B1D4_A217:
    .addr B1D4_A220             ; A217
    .byte $10,$01,$00,$00,$60,$01,$12
B1D4_A220:
    LDA ObjXLo,X                ; A220
    CMP #$FC                    ; A223
    BCC B1D4_A22A               ; A225
    JSR ClearEnemyAndFreeRow    ; A227
B1D4_A22A:
    JSR SpawnEnemyShotType10    ; A22A
    RTS                         ; A22D
B1D4_A22E:
; data region $3A822E-$3A822E (table): bank 1D4 $A22E: the low byte of the first word ($A230, animation-set group 0) of object type 8's table, which the type table word at $A011 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A22F by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A22F only as the second byte of this word); recordings read $A22F, so the load before it read $A22E. Its own read flag is also the dummy read after the RTS at $A22D
    .addr B1D4_A230             ; A22E
B1D4_A230:
    .addr B1D4_A232             ; A230
B1D4_A232:
    .addr B1D4_A234             ; A232
B1D4_A234:
    .addr B1D4_A23D             ; A234
    .byte $10,$01,$00,$00,$E0,$FE,$17
B1D4_A23D:
    LDA ObjXLo,X                ; A23D
    CMP #$02                    ; A240
    BCS B1D4_A247               ; A242
    JSR ClearEnemyAndFreeRow    ; A244
B1D4_A247:
    JSR SpawnEnemyShotType11    ; A247
    RTS                         ; A24A
B1D4_A24B:
; data region $3A824B-$3A824B (table): bank 1D4 $A24B: the low byte of the first word ($A24D, animation-set group 0) of object type 9's table, which the type table word at $A013 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A24C by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A24C only as the second byte of this word); recordings read $A24C, so the load before it read $A24B. Its own read flag is also the dummy read after the RTS at $A24A
    .addr B1D4_A24D             ; A24B
B1D4_A24D:
    .addr B1D4_A24F             ; A24D
B1D4_A24F:
    .addr B1D4_A251             ; A24F
B1D4_A251:
    .addr B1D4_A25A             ; A251
    .byte $10,$01,$00,$00,$20,$01,$18
B1D4_A25A:
    LDA ObjXLo,X                ; A25A
    CMP #$FC                    ; A25D
    BCC B1D4_A264               ; A25F
    JSR ClearEnemyAndFreeRow    ; A261
B1D4_A264:
    JSR SpawnEnemyShotType11    ; A264
    RTS                         ; A267
B1D4_A268:
; data region $3A8268-$3A8268 (table): bank 1D4 $A268: the low byte of the first word ($A26A, animation-set group 0) of object type 10's table, which the type table word at $A015 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A269 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A269 only as the second byte of this word); recordings read $A269, so the load before it read $A268. Its own read flag is also the dummy read after the RTS at $A267
    .addr B1D4_A26A             ; A268
B1D4_A26A:
    .addr B1D4_A26C             ; A26A
B1D4_A26C:
    .addr B1D4_A26E             ; A26C
B1D4_A26E:
    .addr B1D4_A277             ; A26E
    .byte $10,$01,$00,$00,$E0,$FE,$13
B1D4_A277:
    LDA ObjXLo,X                ; A277
    CMP #$02                    ; A27A
    BCS B1D4_A281               ; A27C
    JSR ClearEnemyAndFreeRow    ; A27E
B1D4_A281:
    JSR SpawnEnemyShotType12    ; A281
    RTS                         ; A284
B1D4_A285:
; data region $3A8285-$3A8285 (table): bank 1D4 $A285: the low byte of the first word ($A287, animation-set group 0) of object type 11's table, which the type table word at $A017 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A286 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A286 only as the second byte of this word); recordings read $A286, so the load before it read $A285. Its own read flag is also the dummy read after the RTS at $A284
    .addr B1D4_A287             ; A285
B1D4_A287:
    .addr B1D4_A289             ; A287
B1D4_A289:
    .addr B1D4_A28B             ; A289
B1D4_A28B:
    .addr B1D4_A294             ; A28B
    .byte $10,$01,$00,$00,$20,$01,$14
B1D4_A294:
    LDA ObjXLo,X                ; A294
    CMP #$FC                    ; A297
    BCC B1D4_A29E               ; A299
    JSR ClearEnemyAndFreeRow    ; A29B
B1D4_A29E:
    JSR SpawnEnemyShotType12    ; A29E
    RTS                         ; A2A1
B1D4_A2A2:
; data region $3A82A2-$3A82A2 (table): bank 1D4 $A2A2: the low byte of the first word ($A2A4, animation-set group 0) of object type 12's table, which the type table word at $A019 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A2A3 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2A3 only as the second byte of this word); recordings read $A2A3, so the load before it read $A2A2. Its own read flag is also the dummy read after the RTS at $A2A1
    .addr B1D4_A2A4             ; A2A2
B1D4_A2A4:
    .addr B1D4_A2A6             ; A2A4
B1D4_A2A6:
    .addr B1D4_A2A8             ; A2A6
B1D4_A2A8:
    .addr B1D4_A2B1             ; A2A8
    .byte $10,$01,$00,$00,$40,$FE,$15
B1D4_A2B1:
    LDA ObjXLo,X                ; A2B1
    CMP #$02                    ; A2B4
    BCS B1D4_A2BB               ; A2B6
    JSR ClearEnemyAndFreeRow    ; A2B8
B1D4_A2BB:
    JSR SpawnEnemyShotType13    ; A2BB
    RTS                         ; A2BE
B1D4_A2BF:
; data region $3A82BF-$3A82BF (table): bank 1D4 $A2BF: the low byte of the first word ($A2C1, animation-set group 0) of object type 13's table, which the type table word at $A01B points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A2C0 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2C0 only as the second byte of this word); recordings read $A2C0, so the load before it read $A2BF. Its own read flag is also the dummy read after the RTS at $A2BE
    .addr B1D4_A2C1             ; A2BF
B1D4_A2C1:
    .addr B1D4_A2C3             ; A2C1
B1D4_A2C3:
    .addr B1D4_A2C5             ; A2C3
B1D4_A2C5:
    .addr B1D4_A2CE             ; A2C5
    .byte $10,$01,$00,$00,$C0,$01,$16
B1D4_A2CE:
    LDA ObjXLo,X                ; A2CE
    CMP #$FC                    ; A2D1
    BCC B1D4_A2D8               ; A2D3
    JSR ClearEnemyAndFreeRow    ; A2D5
B1D4_A2D8:
    JSR SpawnEnemyShotType13    ; A2D8
    RTS                         ; A2DB
B1D4_A2DC:
; data region $3A82DC-$3A82DC (table): bank 1D4 $A2DC: the low byte of the first word ($A2DE, animation-set group 0) of object type 14's table, which the type table word at $A01D points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A2DD by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2DD only as the second byte of this word); recordings read $A2DD, so the load before it read $A2DC. Its own read flag is also the dummy read after the RTS at $A2DB
    .addr B1D4_A2DE             ; A2DC
B1D4_A2DE:
    .addr B1D4_A2E0             ; A2DE
B1D4_A2E0:
    .addr B1D4_A2E2             ; A2E0
B1D4_A2E2:
    .addr B1D4_A2EB             ; A2E2
    .byte $10,$01,$C0,$FE,$00,$00,$02
B1D4_A2EB:
    LDA ObjYLo,X                ; A2EB
    CMP #$28                    ; A2EE
    BCS B1D4_A2F6               ; A2F0
    JSR ClearObject             ; A2F2
    RTS                         ; A2F5
B1D4_A2F6:
    RTS                         ; A2F6
B1D4_A2F7:
; data region $3A82F7-$3A82F7 (table): bank 1D4 $A2F7: the low byte of the first word ($A2F9, animation-set group 0) of object type 15's table, which the type table word at $A01F points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A2F8 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2F8 only as the second byte of this word); recordings read $A2F8, so the load before it read $A2F7. Its own read flag is also the dummy read after the RTS at $A2F6
    .addr B1D4_A2F9             ; A2F7
B1D4_A2F9:
    .addr B1D4_A2FB             ; A2F9
B1D4_A2FB:
    .addr B1D4_A2FD             ; A2FB
B1D4_A2FD:
    .addr B1D4_A306             ; A2FD
    .byte $10,$01,$C0,$FE,$00,$00,$03
B1D4_A306:
    LDA ObjYLo,X                ; A306
    CMP #$28                    ; A309
    BCS B1D4_A311               ; A30B
    JSR ClearObject             ; A30D
    RTS                         ; A310
B1D4_A311:
    RTS                         ; A311
B1D4_A312:
; data region $3A8312-$3A8312 (table): bank 1D4 $A312: the low byte of the first word ($A314, animation-set group 0) of object type 16's table, which the type table word at $A021 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A313 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A313 only as the second byte of this word); recordings read $A313, so the load before it read $A312. Its own read flag is also the dummy read after the RTS at $A311
    .addr B1D4_A314             ; A312
B1D4_A314:
    .addr B1D4_A316             ; A314
B1D4_A316:
    .addr B1D4_A318             ; A316
B1D4_A318:
    .addr B1D4_A321             ; A318
    .byte $10,$01,$C0,$FE,$00,$00,$04
B1D4_A321:
    LDA ObjYLo,X                ; A321
    CMP #$28                    ; A324
    BCS B1D4_A32C               ; A326
    JSR ClearObject             ; A328
    RTS                         ; A32B
B1D4_A32C:
    RTS                         ; A32C
B1D4_A32D:
; data region $3A832D-$3A832D (table): bank 1D4 $A32D: the low byte of the first word ($A32F, animation-set group 0) of object type 17's table, which the type table word at $A023 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A32E by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A32E only as the second byte of this word); recordings read $A32E, so the load before it read $A32D. Its own read flag is also the dummy read after the RTS at $A32C
    .addr B1D4_A32F             ; A32D
B1D4_A32F:
    .addr B1D4_A331             ; A32F
B1D4_A331:
    .addr B1D4_A333             ; A331
B1D4_A333:
    .addr B1D4_A33C             ; A333
    .byte $10,$01,$C0,$FE,$00,$00,$05
B1D4_A33C:
    LDA ObjYLo,X                ; A33C
    CMP #$28                    ; A33F
    BCS B1D4_A347               ; A341
    JSR ClearObject             ; A343
    RTS                         ; A346
B1D4_A347:
    RTS                         ; A347
B1D4_A348:
; data region $3A8348-$3A8348 (table): bank 1D4 $A348: the low byte of the first word ($A34A, animation-set group 0) of object type 18's table, which the type table word at $A025 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A349 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A349 only as the second byte of this word); recordings read $A349, so the load before it read $A348. Its own read flag is also the dummy read after the RTS at $A347
    .addr B1D4_A34A             ; A348
B1D4_A34A:
    .addr B1D4_A34C             ; A34A
B1D4_A34C:
    .addr B1D4_A34E             ; A34C
B1D4_A34E:
    .addr B1D4_A357             ; A34E
    .byte $10,$01,$C0,$FE,$00,$00,$06
B1D4_A357:
    LDA ObjYLo,X                ; A357
    CMP #$28                    ; A35A
    BCS B1D4_A362               ; A35C
    JSR ClearObject             ; A35E
    RTS                         ; A361
B1D4_A362:
    RTS                         ; A362
B1D4_A363:
; data region $3A8363-$3A8363 (table): bank 1D4 $A363: the low byte of the first word ($A365, animation-set group 0) of object type 19's table, which the type table word at $A027 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A364 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A364 only as the second byte of this word); recordings read $A364, so the load before it read $A363. Its own read flag is also the dummy read after the RTS at $A362
    .addr B1D4_A365             ; A363
B1D4_A365:
    .addr B1D4_A367             ; A365
B1D4_A367:
    .addr B1D4_A369             ; A367
B1D4_A369:
    .addr B1D4_A375             ; A369
    .byte $08,$04,$C0,$FE,$00,$00,$07,$0A,$0B,$0C
B1D4_A375:
    LDA ObjYLo,X                ; A375
    CMP #$28                    ; A378
    BCS B1D4_A37F               ; A37A
    JSR ClearObject             ; A37C
B1D4_A37F:
    RTS                         ; A37F
B1D4_A380:
; data region $3A8380-$3A8380 (table): bank 1D4 $A380: the low byte of the first word ($A382, animation-set group 0) of object type 20's table, which the type table word at $A029 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A381 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A381 only as the second byte of this word); recordings read $A381, so the load before it read $A380. Its own read flag is also the dummy read after the RTS at $A37F
    .addr B1D4_A382             ; A380
B1D4_A382:
    .addr B1D4_A384             ; A382
B1D4_A384:
    .addr B1D4_A386             ; A384
B1D4_A386:
    .addr B1D4_A395             ; A386
    .byte $04,$07,$00,$00,$00,$00,$1A,$1B,$1C,$1D,$1E,$1F,$20
B1D4_A395:
    JSR CheckAnimationEnd       ; A395
    BNE B1D4_A39D               ; A398
    JSR ClearObject             ; A39A
B1D4_A39D:
    RTS                         ; A39D
B1D4_A39E:
; data region $3A839E-$3A839E (table): bank 1D4 $A39E: the low byte of the first word ($A3A0, animation-set group 0) of object type 21's table, which the type table word at $A02B points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A39F by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A39F only as the second byte of this word); recordings read $A39F, so the load before it read $A39E. Its own read flag is also the dummy read after the RTS at $A39D
    .addr B1D4_A3A0             ; A39E
B1D4_A3A0:
    .addr B1D4_A3A2             ; A3A0
B1D4_A3A2:
    .addr B1D4_A3A4             ; A3A2
B1D4_A3A4:
    .addr B1D4_A3B3             ; A3A4
    .byte $06,$07,$00,$00,$00,$00,$1A,$1B,$1C,$1D,$1E,$1F,$20
B1D4_A3B3:
    JSR CheckAnimationEnd       ; A3B3
    BNE B1D4_A3CF               ; A3B6
    LDA LivesLeft               ; A3B8
    SEC                         ; A3BB
    SBC #$01                    ; A3BC
    STA LivesLeft               ; A3BE
    LDA #$44                    ; A3C1
    JSR SetStateMajor           ; A3C3
    LDA #$FE                    ; A3C6
    STA SndRequest              ; A3C8
    JSR ClearObject             ; A3CB
    RTS                         ; A3CE
B1D4_A3CF:
    RTS                         ; A3CF
B1D4_A3D0:
; data region $3A83D0-$3A83D0 (unused): bank 1D4 $A3D0: the low byte of the first word ($A3D2, animation-set group 0) of object type 22's table, which entry 22 ($A02D) of the object type table at $A001 points to; the next line identifies the rest of the chain. EVTCVTFun would read it by LDA ($02),Y at $E975 with Y = 0 when an object of type 22 is set up, but no object gets type $16: every store to SpawnType $0E02 in banks 1D0-1D7 follows LDA #imm with 0, 1, $0E-$15, $17 or $18 ($A46E-$AD42) or LDA $AC06,Y / LDA $AC0C,Y (six entries each, types 3-$0D odd and 2-$0C even), or is in the map scroller (LDA #$00 at $C54C; SpawnMapObjects $D5D7), which never runs here: its body needs MapScrollRequest $87 = $80, and the only LDA #$80 / STA $87 is at $C497 in the routine $C48F, which nothing calls; LoadMap $CACD is not called either (no operand, word or immediate pair gives $CACD or $C48F as a code address), and the map table address $C48F that LoadMap and SpawnMapObjects index holds that routine's code, so the game has no map object lists; EVTType is written only by InitObject ($ED78, the spawn record's type) and ClearObject ($EA18, $FF), and no recording read entry 22 of the type table. Its only read flag is the dummy read after the RTS at $A3CF
    .byte $D2
; data region $3A83D1-$3A83DE (unused): object type 22's records, never used: entry 22 ($A02D) of the object type table at $A001 (read by EVTCVTFun $E94A) points at $A3D0, which chains type -> state $A3D2 -> animation $A3D4 -> action record $A3D6 (handler $A3DF, ticks $10, 1 frame: frame list +8 at $A3DE; +4..+7 are zero); the format is that of the other types' records, read by EVTCVTFun ($E975-$E9B9) and EVTActFun ($EA61); no object gets type $16: every store to SpawnType $0E02 in banks 1D0-1D7 follows LDA #imm with 0, 1, $0E-$15, $17 or $18 ($A46E-$AD42) or LDA $AC06,Y / LDA $AC0C,Y (six entries each, types 3-$0D odd and 2-$0C even), or is in the map scroller (LDA #$00 at $C54C; SpawnMapObjects $D5D7), which never runs here: its body needs MapScrollRequest $87 = $80, and the only LDA #$80 / STA $87 is at $C497 in the routine $C48F, which nothing calls; LoadMap $CACD is not called either (no operand, word or immediate pair gives $CACD or $C48F as a code address), and the map table address $C48F that LoadMap and SpawnMapObjects index holds that routine's code, so the game has no map object lists; EVTType is written only by InitObject ($ED78, the spawn record's type) and ClearObject ($EA18, $FF), and no recording read entry 22 of the type table
    .byte $A3,$D4,$A3,$D6,$A3,$DF,$A3,$10,$01,$00,$00,$00,$00,$08
; data region $3A83DF-$3A83DF (unused): handler of object type 22: a lone RTS at $A3DF, the handler address in its action record at $A3D6, which EVTRunFun ($EA12) would enter through JMP ($0004); it never runs because no object gets type $16 (see the line for $3A83D1); the only word giving $A3DF is that record's
    .byte $60
B1D4_A3E0:
    .addr B1D4_A3E2             ; A3E0
B1D4_A3E2:
    .addr B1D4_A3E4             ; A3E2
B1D4_A3E4:
    .addr B1D4_A3E6             ; A3E4
B1D4_A3E6:
    .addr B1D4_A3F6             ; A3E6
    .byte $10,$08,$00,$00,$00,$00,$21
; data region $3A83EF-$3A83F5 (table): frames 2-8 of the 8-entry frame list (+8, count 8 at +3) of object type 23's action record at $A3E6 (type table entry $A02F -> $A3E0 -> $A3E2 -> $A3E4 -> $A3E6), read by EVTActFun (LDA ($04),Y at $EA61, Y = ObjAnimFrame) as the object animates
    .byte $FF,$21,$FF,$21,$FF,$21,$FF
B1D4_A3F6:
    LDA PauseState              ; A3F6
    BNE B1D4_A3FE               ; A3F8
    JSR ClearObject             ; A3FA
    RTS                         ; A3FD
B1D4_A3FE:
    LDA #$80                    ; A3FE
    STA ObjMoveMask,X           ; A400
    LDA #$60                    ; A403
    STA ObjDispY,X              ; A405
    LDA #$80                    ; A408
    STA ObjDispX,X              ; A40A
    LDA ObjFrame,X              ; A40D
    CMP #$FF                    ; A410
    BEQ B1D4_A418               ; A412
    LDA #$80                    ; A414
    STA PauseState              ; A416
B1D4_A418:
    RTS                         ; A418
B1D4_A419:
; data region $3A8419-$3A8419 (table): bank 1D4 $A419: the low byte of the first word ($A41B, animation-set group 0) of object type 24's table, which the type table word at $A031 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A41A by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A41A only as the second byte of this word); recordings read $A41A, so the load before it read $A419. Its own read flag is also the dummy read after the RTS at $A418
    .addr B1D4_A41B             ; A419
B1D4_A41B:
    .addr B1D4_A41D             ; A41B
B1D4_A41D:
    .addr B1D4_A41F             ; A41D
B1D4_A41F:
    .addr B1D4_A428             ; A41F
    .byte $10,$01,$00,$00,$00,$00,$19
B1D4_A428:
    LDA PadPressed              ; A428
    AND #$80                    ; A42A
    BEQ B1D4_A43B               ; A42C
    JSR ClearObject             ; A42E
    LDA #$40                    ; A431
    JSR SetStateMajor           ; A433
    LDA #$FE                    ; A436
    STA SndRequest              ; A438
B1D4_A43B:
    RTS                         ; A43B
ClearEnemyAndFreeRow:
; ClearObject, then the row counter $0575 + (Y - $40) / 16 -= 1
    JSR ClearObject             ; A43C
    LDA ObjYLo,X                ; A43F
    SEC                         ; A442
    SBC #$40                    ; A443
    LSR A                       ; A445
    LSR A                       ; A446
    LSR A                       ; A447
    LSR A                       ; A448
    TAY                         ; A449
    LDA EnemyRowCount,Y         ; A44A
    SEC                         ; A44D
    SBC #$01                    ; A44E
    STA EnemyRowCount,Y         ; A450
    RTS                         ; A453
CheckShotTimer48:
; $0583 = timer $0570 mod $48
    LDA SpawnTimer              ; A454
    STA ModDividend             ; A457
    LDA #$48                    ; A45A
    STA ModDivisor              ; A45C
    JSR ModuloByte              ; A45F
    RTS                         ; A462
SpawnEnemyShotType0E:
; CheckShotTimer48; when 0, type $0E 8 pixels above the object, slots 13-21
    JSR CheckShotTimer48        ; A463
    LDA ModRemainder            ; A466
    CMP #$00                    ; A469
    BEQ B1D4_A46E               ; A46B
    RTS                         ; A46D
B1D4_A46E:
    LDA #$0E                    ; A46E
    STA SpawnType               ; A470
    LDA #$00                    ; A473
    STA SpawnAction             ; A475
    LDA #$00                    ; A478
    STA SpawnAnimSet            ; A47A
    LDA #$00                    ; A47D
    STA SpawnAngle              ; A47F
    LDA ObjYLo,X                ; A482
    SEC                         ; A485
    SBC #$08                    ; A486
    STA SpawnY                  ; A488
    LDA #$00                    ; A48B
    STA SpawnYHi                ; A48D
    LDA ObjXLo,X                ; A490
    STA SpawnX                  ; A493
    LDA #$00                    ; A496
    STA SpawnXHi                ; A498
    LDA #$09                    ; A49B
    STA SpawnHitClass           ; A49D
    LDA #$00                    ; A4A0
    STA SpawnFlags              ; A4A2
    LDA #$FF                    ; A4A5
    STA SpawnHealth             ; A4A7
    LDA #$00                    ; A4AA
    STA SpawnDamage             ; A4AC
    LDA #$08                    ; A4AF
    STA SpawnProBank            ; A4B1
    LDA #$0A                    ; A4B4
    STA SpawnFrameBank          ; A4B6
    LDA #$0A                    ; A4B9
    STA SpawnSpriteAttr         ; A4BB
    LDA #$00                    ; A4BE
    STA SpawnByte15             ; A4C0
    LDA #$02                    ; A4C3
    STA $04                     ; A4C5
    LDA #$0E                    ; A4C7
    STA $05                     ; A4C9
    JSR SpawnObjectSlots13to21  ; A4CB
    RTS                         ; A4CE
CheckShotTimer50:
; $0583 = timer $0570 mod $50
    LDA SpawnTimer              ; A4CF
    STA ModDividend             ; A4D2
    LDA #$50                    ; A4D5
    STA ModDivisor              ; A4D7
    JSR ModuloByte              ; A4DA
    RTS                         ; A4DD
SpawnEnemyShotType0F:
; CheckShotTimer50; when 0, type $0F 8 pixels above the object, slots 13-21
    JSR CheckShotTimer50        ; A4DE
    LDA ModRemainder            ; A4E1
    CMP #$00                    ; A4E4
    BEQ B1D4_A4E9               ; A4E6
    RTS                         ; A4E8
B1D4_A4E9:
    LDA #$0F                    ; A4E9
    STA SpawnType               ; A4EB
    LDA #$00                    ; A4EE
    STA SpawnAction             ; A4F0
    LDA #$00                    ; A4F3
    STA SpawnAnimSet            ; A4F5
    LDA #$00                    ; A4F8
    STA SpawnAngle              ; A4FA
    LDA ObjYLo,X                ; A4FD
    SEC                         ; A500
    SBC #$08                    ; A501
    STA SpawnY                  ; A503
    LDA #$00                    ; A506
    STA SpawnYHi                ; A508
    LDA ObjXLo,X                ; A50B
    STA SpawnX                  ; A50E
    LDA #$00                    ; A511
    STA SpawnXHi                ; A513
    LDA #$09                    ; A516
    STA SpawnHitClass           ; A518
    LDA #$00                    ; A51B
    STA SpawnFlags              ; A51D
    LDA #$FF                    ; A520
    STA SpawnHealth             ; A522
    LDA #$00                    ; A525
    STA SpawnDamage             ; A527
    LDA #$08                    ; A52A
    STA SpawnProBank            ; A52C
    LDA #$0A                    ; A52F
    STA SpawnFrameBank          ; A531
    LDA #$0A                    ; A534
    STA SpawnSpriteAttr         ; A536
    LDA #$00                    ; A539
    STA SpawnByte15             ; A53B
    LDA #$02                    ; A53E
    STA $04                     ; A540
    LDA #$0E                    ; A542
    STA $05                     ; A544
    JSR SpawnObjectSlots13to21  ; A546
    RTS                         ; A549
CheckShotTimer58:
; $0583 = timer $0570 mod $58
    LDA SpawnTimer              ; A54A
    STA ModDividend             ; A54D
    LDA #$58                    ; A550
    STA ModDivisor              ; A552
    JSR ModuloByte              ; A555
    RTS                         ; A558
SpawnEnemyShotType10:
; CheckShotTimer58; when 0, type $10 8 pixels above the object, slots 13-21
    JSR CheckShotTimer58        ; A559
    LDA ModRemainder            ; A55C
    CMP #$00                    ; A55F
    BEQ B1D4_A564               ; A561
    RTS                         ; A563
B1D4_A564:
    LDA #$10                    ; A564
    STA SpawnType               ; A566
    LDA #$00                    ; A569
    STA SpawnAction             ; A56B
    LDA #$00                    ; A56E
    STA SpawnAnimSet            ; A570
    LDA #$00                    ; A573
    STA SpawnAngle              ; A575
    LDA ObjYLo,X                ; A578
    SEC                         ; A57B
    SBC #$08                    ; A57C
    STA SpawnY                  ; A57E
    LDA #$00                    ; A581
    STA SpawnYHi                ; A583
    LDA ObjXLo,X                ; A586
    STA SpawnX                  ; A589
    LDA #$00                    ; A58C
    STA SpawnXHi                ; A58E
    LDA #$09                    ; A591
    STA SpawnHitClass           ; A593
    LDA #$00                    ; A596
    STA SpawnFlags              ; A598
    LDA #$FF                    ; A59B
    STA SpawnHealth             ; A59D
    LDA #$00                    ; A5A0
    STA SpawnDamage             ; A5A2
    LDA #$08                    ; A5A5
    STA SpawnProBank            ; A5A7
    LDA #$0A                    ; A5AA
    STA SpawnFrameBank          ; A5AC
    LDA #$0A                    ; A5AF
    STA SpawnSpriteAttr         ; A5B1
    LDA #$00                    ; A5B4
    STA SpawnByte15             ; A5B6
    LDA #$02                    ; A5B9
    STA $04                     ; A5BB
    LDA #$0E                    ; A5BD
    STA $05                     ; A5BF
    JSR SpawnObjectSlots13to21  ; A5C1
    RTS                         ; A5C4
CheckShotTimer60:
; $0583 = timer $0570 mod $60
    LDA SpawnTimer              ; A5C5
    STA ModDividend             ; A5C8
    LDA #$60                    ; A5CB
    STA ModDivisor              ; A5CD
    JSR ModuloByte              ; A5D0
    RTS                         ; A5D3
SpawnEnemyShotType11:
; CheckShotTimer60; when 0, type $11 8 pixels above the object, slots 13-21
    JSR CheckShotTimer60        ; A5D4
    LDA ModRemainder            ; A5D7
    CMP #$00                    ; A5DA
    BEQ B1D4_A5DF               ; A5DC
    RTS                         ; A5DE
B1D4_A5DF:
    LDA #$11                    ; A5DF
    STA SpawnType               ; A5E1
    LDA #$00                    ; A5E4
    STA SpawnAction             ; A5E6
    LDA #$00                    ; A5E9
    STA SpawnAnimSet            ; A5EB
    LDA #$00                    ; A5EE
    STA SpawnAngle              ; A5F0
    LDA ObjYLo,X                ; A5F3
    SEC                         ; A5F6
    SBC #$08                    ; A5F7
    STA SpawnY                  ; A5F9
    LDA #$00                    ; A5FC
    STA SpawnYHi                ; A5FE
    LDA ObjXLo,X                ; A601
    STA SpawnX                  ; A604
    LDA #$00                    ; A607
    STA SpawnXHi                ; A609
    LDA #$09                    ; A60C
    STA SpawnHitClass           ; A60E
    LDA #$00                    ; A611
    STA SpawnFlags              ; A613
    LDA #$FF                    ; A616
    STA SpawnHealth             ; A618
    LDA #$00                    ; A61B
    STA SpawnDamage             ; A61D
    LDA #$08                    ; A620
    STA SpawnProBank            ; A622
    LDA #$0A                    ; A625
    STA SpawnFrameBank          ; A627
    LDA #$0A                    ; A62A
    STA SpawnSpriteAttr         ; A62C
    LDA #$00                    ; A62F
    STA SpawnByte15             ; A631
    LDA #$02                    ; A634
    STA $04                     ; A636
    LDA #$0E                    ; A638
    STA $05                     ; A63A
    JSR SpawnObjectSlots13to21  ; A63C
    RTS                         ; A63F
CheckShotTimer68:
; $0583 = timer $0570 mod $68
    LDA SpawnTimer              ; A640
    STA ModDividend             ; A643
    LDA #$68                    ; A646
    STA ModDivisor              ; A648
    JSR ModuloByte              ; A64B
    RTS                         ; A64E
SpawnEnemyShotType12:
; CheckShotTimer68; when 0, type $12 8 pixels above the object, slots 13-21
    JSR CheckShotTimer68        ; A64F
    LDA ModRemainder            ; A652
    CMP #$00                    ; A655
    BEQ B1D4_A65A               ; A657
    RTS                         ; A659
B1D4_A65A:
    LDA #$12                    ; A65A
    STA SpawnType               ; A65C
    LDA #$00                    ; A65F
    STA SpawnAction             ; A661
    LDA #$00                    ; A664
    STA SpawnAnimSet            ; A666
    LDA #$00                    ; A669
    STA SpawnAngle              ; A66B
    LDA ObjYLo,X                ; A66E
    SEC                         ; A671
    SBC #$08                    ; A672
    STA SpawnY                  ; A674
    LDA #$00                    ; A677
    STA SpawnYHi                ; A679
    LDA ObjXLo,X                ; A67C
    STA SpawnX                  ; A67F
    LDA #$00                    ; A682
    STA SpawnXHi                ; A684
    LDA #$09                    ; A687
    STA SpawnHitClass           ; A689
    LDA #$00                    ; A68C
    STA SpawnFlags              ; A68E
    LDA #$FF                    ; A691
    STA SpawnHealth             ; A693
    LDA #$00                    ; A696
    STA SpawnDamage             ; A698
    LDA #$08                    ; A69B
    STA SpawnProBank            ; A69D
    LDA #$0A                    ; A6A0
    STA SpawnFrameBank          ; A6A2
    LDA #$0A                    ; A6A5
    STA SpawnSpriteAttr         ; A6A7
    LDA #$00                    ; A6AA
    STA SpawnByte15             ; A6AC
    LDA #$02                    ; A6AF
    STA $04                     ; A6B1
    LDA #$0E                    ; A6B3
    STA $05                     ; A6B5
    JSR SpawnObjectSlots13to21  ; A6B7
    RTS                         ; A6BA
CheckShotTimer20:
; $0583 = timer $0570 mod $20
    LDA SpawnTimer              ; A6BB
    STA ModDividend             ; A6BE
    LDA #$20                    ; A6C1
    STA ModDivisor              ; A6C3
    JSR ModuloByte              ; A6C6
    RTS                         ; A6C9
SpawnEnemyShotType13:
; CheckShotTimer20; when 0, type $13 8 pixels above the object, slots 13-21
    JSR CheckShotTimer20        ; A6CA
    LDA ModRemainder            ; A6CD
    CMP #$00                    ; A6D0
    BEQ B1D4_A6D5               ; A6D2
    RTS                         ; A6D4
B1D4_A6D5:
    LDA #$13                    ; A6D5
    STA SpawnType               ; A6D7
    LDA #$00                    ; A6DA
    STA SpawnAction             ; A6DC
    LDA #$00                    ; A6DF
    STA SpawnAnimSet            ; A6E1
    LDA #$00                    ; A6E4
    STA SpawnAngle              ; A6E6
    LDA ObjYLo,X                ; A6E9
    SEC                         ; A6EC
    SBC #$08                    ; A6ED
    STA SpawnY                  ; A6EF
    LDA #$00                    ; A6F2
    STA SpawnYHi                ; A6F4
    LDA ObjXLo,X                ; A6F7
    STA SpawnX                  ; A6FA
    LDA #$00                    ; A6FD
    STA SpawnXHi                ; A6FF
    LDA #$09                    ; A702
    STA SpawnHitClass           ; A704
    LDA #$00                    ; A707
    STA SpawnFlags              ; A709
    LDA #$FF                    ; A70C
    STA SpawnHealth             ; A70E
    LDA #$00                    ; A711
    STA SpawnDamage             ; A713
    LDA #$08                    ; A716
    STA SpawnProBank            ; A718
    LDA #$0A                    ; A71B
    STA SpawnFrameBank          ; A71D
    LDA #$0A                    ; A720
    STA SpawnSpriteAttr         ; A722
    LDA #$00                    ; A725
    STA SpawnByte15             ; A727
    LDA #$02                    ; A72A
    STA $04                     ; A72C
    LDA #$0E                    ; A72E
    STA $05                     ; A730
    JSR SpawnObjectSlots13to21  ; A732
    RTS                         ; A735
SpawnPlayerShot:
; on A (player handler): type 1, 8 pixels below the player object, slots 10-12
    LDA #$01                    ; A736
    STA SpawnType               ; A738
    LDA #$00                    ; A73B
    STA SpawnAction             ; A73D
    LDA #$00                    ; A740
    STA SpawnAnimSet            ; A742
    LDA #$00                    ; A745
    STA SpawnAngle              ; A747
    LDA ObjYLo,X                ; A74A
    CLC                         ; A74D
    ADC #$08                    ; A74E
    STA SpawnY                  ; A750
    LDA #$00                    ; A753
    STA SpawnYHi                ; A755
    LDA ObjXLo,X                ; A758
    STA SpawnX                  ; A75B
    LDA #$00                    ; A75E
    STA SpawnXHi                ; A760
    LDA #$02                    ; A763
    STA SpawnHitClass           ; A765
    LDA #$00                    ; A768
    STA SpawnFlags              ; A76A
    LDA #$FF                    ; A76D
    STA SpawnHealth             ; A76F
    LDA #$00                    ; A772
    STA SpawnDamage             ; A774
    LDA #$08                    ; A777
    STA SpawnProBank            ; A779
    LDA #$0A                    ; A77C
    STA SpawnFrameBank          ; A77E
    LDA #$0A                    ; A781
    STA SpawnSpriteAttr         ; A783
    LDA #$00                    ; A786
    STA SpawnByte15             ; A788
    LDA #$02                    ; A78B
    STA $04                     ; A78D
    LDA #$0E                    ; A78F
    STA $05                     ; A791
    JSR SpawnObjectSlots10to12  ; A793
    RTS                         ; A796
SpawnEnemyHitEffect:
; ClearEnemyAndFreeRow for object Y, type $14 at its position in slots 22-23
    TYA                         ; A797
    TAX                         ; A798
    JSR ClearEnemyAndFreeRow    ; A799
    LDA #$14                    ; A79C
    STA SpawnType               ; A79E
    LDA #$00                    ; A7A1
    STA SpawnAction             ; A7A3
    LDA #$00                    ; A7A6
    STA SpawnAnimSet            ; A7A8
    LDA #$00                    ; A7AB
    STA SpawnAngle              ; A7AD
    LDA ObjYLo,X                ; A7B0
    STA SpawnY                  ; A7B3
    LDA #$00                    ; A7B6
    STA SpawnYHi                ; A7B8
    LDA ObjXLo,X                ; A7BB
    STA SpawnX                  ; A7BE
    LDA #$00                    ; A7C1
    STA SpawnXHi                ; A7C3
    LDA #$00                    ; A7C6
    STA SpawnHitClass           ; A7C8
    LDA #$00                    ; A7CB
    STA SpawnFlags              ; A7CD
    LDA #$FF                    ; A7D0
    STA SpawnHealth             ; A7D2
    LDA #$00                    ; A7D5
    STA SpawnDamage             ; A7D7
    LDA #$08                    ; A7DA
    STA SpawnProBank            ; A7DC
    LDA #$0A                    ; A7DF
    STA SpawnFrameBank          ; A7E1
    LDA #$6A                    ; A7E4
    STA SpawnSpriteAttr         ; A7E6
    LDA #$00                    ; A7E9
    STA SpawnByte15             ; A7EB
    LDA #$02                    ; A7EE
    STA $04                     ; A7F0
    LDA #$0E                    ; A7F2
    STA $05                     ; A7F4
    JSR SpawnObjectSlots22to23  ; A7F6
    LDA HitEnemySlot            ; A7F9
    TAX                         ; A7FC
    RTS                         ; A7FD
ScoreEnemyHit:
; sound $16, AddScore, DrawScore
    LDA #$16                    ; A7FE
    STA SndRequest              ; A800
    JSR AddScore                ; A803
    JSR DrawScore               ; A806
    RTS                         ; A809
AddScore:
; add $058B to the decimal digits $0589 (ones) up to $0586
    LDA ScoreDigits+3           ; A80A
    CLC                         ; A80D
    ADC ScoreAdd                ; A80E
    STA ScoreDigits+3           ; A811
    CMP #$0A                    ; A814
    BCS B1D4_A819               ; A816
    RTS                         ; A818
B1D4_A819:
    LDA ScoreDigits+3           ; A819
    SEC                         ; A81C
    SBC #$0A                    ; A81D
    STA ScoreDigits+3           ; A81F
    INC ScoreDigits+2           ; A822
    LDA ScoreDigits+2           ; A825
    CMP #$0A                    ; A828
    BCS B1D4_A82D               ; A82A
    RTS                         ; A82C
B1D4_A82D:
    LDA #$00                    ; A82D
    STA ScoreDigits+2           ; A82F
    INC ScoreDigits+1           ; A832
    LDA ScoreDigits+1           ; A835
    CMP #$0A                    ; A838
    BCS B1D4_A83D               ; A83A
    RTS                         ; A83C
B1D4_A83D:
    LDA #$00                    ; A83D
    STA ScoreDigits+1           ; A83F
    INC ScoreDigits             ; A842
    LDA ScoreDigits             ; A845
    CMP #$0A                    ; A848
    BCS B1D4_A84D               ; A84A
    RTS                         ; A84C
B1D4_A84D:
    LDA #$00                    ; A84D
    STA ScoreDigits             ; A84F
    RTS                         ; A852
SpawnPlayerHitEffect:
; ClearObject for the shot, type $15 at the player's position in slots 7-9, ClearObject for the player
    TYA                         ; A853
    TAX                         ; A854
    JSR ClearObject             ; A855
    LDA #$15                    ; A858
    STA SpawnType               ; A85A
    LDA #$00                    ; A85D
    STA SpawnAction             ; A85F
    LDA #$00                    ; A862
    STA SpawnAnimSet            ; A864
    LDA #$00                    ; A867
    STA SpawnAngle              ; A869
    LDA ObjYLo,X                ; A86C
    STA SpawnY                  ; A86F
    LDA #$00                    ; A872
    STA SpawnYHi                ; A874
    LDA ObjXLo,X                ; A877
    STA SpawnX                  ; A87A
    LDA #$00                    ; A87D
    STA SpawnXHi                ; A87F
    LDA #$00                    ; A882
    STA SpawnHitClass           ; A884
    LDA #$00                    ; A887
    STA SpawnFlags              ; A889
    LDA #$FF                    ; A88C
    STA SpawnHealth             ; A88E
    LDA #$00                    ; A891
    STA SpawnDamage             ; A893
    LDA #$08                    ; A896
    STA SpawnProBank            ; A898
    LDA #$0A                    ; A89B
    STA SpawnFrameBank          ; A89D
    LDA #$6A                    ; A8A0
    STA SpawnSpriteAttr         ; A8A2
    LDA #$00                    ; A8A5
    STA SpawnByte15             ; A8A7
    LDA #$02                    ; A8AA
    STA $04                     ; A8AC
    LDA #$0E                    ; A8AE
    STA $05                     ; A8B0
    JSR SpawnObjectSlots7to9    ; A8B2
    LDA HitPlayerSlot           ; A8B5
    TAX                         ; A8B8
    JSR ClearObject             ; A8B9
    RTS                         ; A8BC
RunPlayStates:
; major state 4: JumpTableA on StateMajor & $0F (State40-State45)
    LDA StateMajor              ; A8BD
    AND #$0F                    ; A8BF
    JSR JumpTableA              ; A8C1
    .word State40               ; A8C4
    .word State41               ; A8C6
    .word State42               ; A8C8
    .word State43               ; A8CA
    .word State44               ; A8CC
    .word State45               ; A8CE
State40:
    LDA #$00                    ; A8D0
    STA ScoreDigits             ; A8D2
    STA ScoreDigits+1           ; A8D5
    STA ScoreDigits+2           ; A8D8
    STA ScoreDigits+3           ; A8DB
    LDA #$03                    ; A8DE
    STA LivesLeft               ; A8E0
    LDA #$41                    ; A8E3
    JSR SetStateMajor           ; A8E5
    RTS                         ; A8E8
State41:
    JSR ClearEnemyRowCounts     ; A8E9
    LDA #$A8                    ; A8EC
    STA PPUCTRL_Shadow          ; A8EE
    LDA PPUMASK_Shadow          ; A8F0
    ORA #$1E                    ; A8F2
    STA PPUMASK_Shadow          ; A8F4
    LDA #$40                    ; A8F6
    STA Reg2010_Shadow          ; A8F8
    LDA #$00                    ; A8FA
    STA CameraY                 ; A8FC
    STA CameraY+1               ; A8FE
    STA CameraX                 ; A900
    STA CameraX+1               ; A902
    LDA #$00                    ; A904
    STA StageStartNametable     ; A906
    LDA #$00                    ; A908
    STA StageStartScrollY       ; A90A
    STA StageStartScrollX       ; A90C
    LDA #$00                    ; A90E
    STA StageNumber             ; A910
    JSR LoadStage               ; A912
    JSR DrawStatusTiles         ; A915
    LDA #$01                    ; A918
    STA SpawnTimer              ; A91A
    LDA #$00                    ; A91D
    STA PlayerShotCount         ; A91F
    JSR DrawScore               ; A922
    JSR DrawLives               ; A925
    LDA #$42                    ; A928
    JSR SetStateMajor           ; A92A
    RTS                         ; A92D
State42:
    JSR SpawnPlayerShip         ; A92E
    LDA #$FE                    ; A931
    STA SndRequest              ; A933
    LDA #$43                    ; A936
    JSR SetStateMajor           ; A938
    RTS                         ; A93B
State43:
    LDA LivesLeft               ; A93C
    CMP #$00                    ; A93F
    BEQ B1D4_A950               ; A941
    JSR AdvanceSpawnTimer       ; A943
    JSR SetSpawnInterval        ; A946
    JSR SpawnEnemyOnTimer       ; A949
    JSR HandlePause             ; A94C
    RTS                         ; A94F
B1D4_A950:
    JSR ClearAllObjects         ; A950
    JSR SpawnGameOverObject     ; A953
    LDA #$45                    ; A956
    JSR SetStateMajor           ; A958
    RTS                         ; A95B
State44:
    JSR ClearAllObjects         ; A95C
    LDA #$41                    ; A95F
    JSR SetStateMajor           ; A961
    RTS                         ; A964
State45:
    RTS                         ; A965
SpawnPlayerShip:
; record type 0 at Y $20, X $80 in slot 0
    LDA #$00                    ; A966
    STA SpawnType               ; A968
    LDA #$00                    ; A96B
    STA SpawnAction             ; A96D
    LDA #$00                    ; A970
    STA SpawnAnimSet            ; A972
    LDA #$00                    ; A975
    STA SpawnAngle              ; A977
    LDA #$20                    ; A97A
    STA SpawnY                  ; A97C
    LDA #$00                    ; A97F
    STA SpawnYHi                ; A981
    LDA #$80                    ; A984
    STA SpawnX                  ; A986
    LDA #$00                    ; A989
    STA SpawnXHi                ; A98B
    LDA #$01                    ; A98E
    STA SpawnHitClass           ; A990
    LDA #$00                    ; A993
    STA SpawnFlags              ; A995
    LDA #$FF                    ; A998
    STA SpawnHealth             ; A99A
    LDA #$00                    ; A99D
    STA SpawnDamage             ; A99F
    LDA #$08                    ; A9A2
    STA SpawnProBank            ; A9A4
    LDA #$0A                    ; A9A7
    STA SpawnFrameBank          ; A9A9
    LDA #$0A                    ; A9AC
    STA SpawnSpriteAttr         ; A9AE
    LDA #$00                    ; A9B1
    STA SpawnByte15             ; A9B3
    LDA #$02                    ; A9B6
    STA $04                     ; A9B8
    LDA #$0E                    ; A9BA
    STA $05                     ; A9BC
    JSR SpawnObjectSlot0        ; A9BE
    RTS                         ; A9C1
; data region $3A89C2-$3A89C2 (unused): bank 1D4 $A9C2: the opcode of LDA #$17 that begins the routine at $A9C2, which the next line identifies (the same code as SpawnGameOverObject $AA1E for object type $17) and which nothing calls; no operand, word or immediate pair in banks 1D0-1D7 gives $A9C2. Its only read flag is the dummy read after the RTS at $A9C1
    .byte $A9
; data region $3A89C3-$3A89C3 (unused): routine at $A9C2 that nothing calls: LDA #$17 / STA $0E02 ... JSR $ED1D / RTS, the same code as SpawnGameOverObject ($AA1E) but for object type $17 (copies.py matches $A9C4-$AA08 to it); decodes cleanly to its RTS at $AA1D; no JSR/JMP operand, word or immediate pair for $A9C2 in banks 1D0-1D7
    .byte $17,$8D,$02,$0E,$A9,$00,$8D,$03,$0E,$A9,$00,$8D,$04,$0E,$A9,$00
    .byte $8D,$05,$0E,$A9,$80,$8D,$06,$0E,$A9,$00,$8D,$07,$0E,$A9,$80,$8D
    .byte $08,$0E,$A9,$00,$8D,$09,$0E,$A9,$00,$8D,$0A,$0E,$A9,$00,$8D,$0B
    .byte $0E,$A9,$FF,$8D,$0C,$0E,$A9,$00,$8D,$0D,$0E,$A9,$08,$8D,$0E,$0E
    .byte $A9,$0A,$8D,$0F,$0E,$A9
; data region $3A8A09-$3A8A1D (unused): the end of the uncalled routine at $A9C2 (see $A9C3): ... JSR $ED1D / RTS at $AA1D
    .byte $6A,$8D,$10,$0E,$A9,$00,$8D,$11,$0E,$A9,$02,$85,$04,$A9,$0E,$85
    .byte $05,$20,$1D,$ED,$60
SpawnGameOverObject:
; type $18 at ($80,$80) in slots 1-6, when the lives $058A reach 0
    LDA #$18                    ; AA1E
    STA SpawnType               ; AA20
    LDA #$00                    ; AA23
    STA SpawnAction             ; AA25
    LDA #$00                    ; AA28
    STA SpawnAnimSet            ; AA2A
    LDA #$00                    ; AA2D
    STA SpawnAngle              ; AA2F
    LDA #$80                    ; AA32
    STA SpawnY                  ; AA34
    LDA #$00                    ; AA37
    STA SpawnYHi                ; AA39
    LDA #$80                    ; AA3C
    STA SpawnX                  ; AA3E
    LDA #$00                    ; AA41
    STA SpawnXHi                ; AA43
    LDA #$00                    ; AA46
    STA SpawnHitClass           ; AA48
    LDA #$00                    ; AA4B
    STA SpawnFlags              ; AA4D
    LDA #$FF                    ; AA50
    STA SpawnHealth             ; AA52
    LDA #$00                    ; AA55
    STA SpawnDamage             ; AA57
    LDA #$08                    ; AA5A
    STA SpawnProBank            ; AA5C
    LDA #$0A                    ; AA5F
    STA SpawnFrameBank          ; AA61
    LDA #$4A                    ; AA64
    STA SpawnSpriteAttr         ; AA66
    LDA #$00                    ; AA69
    STA SpawnByte15             ; AA6B
    LDA #$02                    ; AA6E
    STA $04                     ; AA70
    LDA #$0E                    ; AA72
    STA $05                     ; AA74
    JSR SpawnObjectSlots1to6    ; AA76
    RTS                         ; AA79
AdvanceSpawnTimer:
; $0570 += 1, back to 1 after $C0
    LDA SpawnTimer              ; AA7A
    CMP #$C0                    ; AA7D
    BEQ B1D4_AA85               ; AA7F
    INC SpawnTimer              ; AA81
    RTS                         ; AA84
B1D4_AA85:
    LDA #$01                    ; AA85
    STA SpawnTimer              ; AA87
    RTS                         ; AA8A
CheckSpawnTimer:
; $0583 = timer $0570 mod interval $056F
    LDA SpawnTimer              ; AA8B
    STA ModDividend             ; AA8E
    LDA SpawnInterval           ; AA91
    STA ModDivisor              ; AA94
    JSR ModuloByte              ; AA97
    RTS                         ; AA9A
ModuloByte:
; Divide32by16 of $0580 by $0581: remainder -> $0583, quotient -> $0582
    LDA ModDividend             ; AA9B
    STA $00                     ; AA9E
    LDA #$00                    ; AAA0
    STA $01                     ; AAA2
    STA $02                     ; AAA4
    STA $03                     ; AAA6
    LDA ModDivisor              ; AAA8
    STA $04                     ; AAAB
    LDA #$00                    ; AAAD
    STA $05                     ; AAAF
    JSR Divide32by16            ; AAB1
    LDA $06                     ; AAB4
    STA ModRemainder            ; AAB6
    LDA $00                     ; AAB9
    STA ModQuotient             ; AABB
    RTS                         ; AABE
SpawnEnemyOnTimer:
; when CheckSpawnTimer gives 0: random entry (RandomNext mod $15) of the table at $ABAE -> $0571-$0574; if row $0573 is free, mark it and SpawnEnemy
    JSR CheckSpawnTimer         ; AABF
    LDA ModRemainder            ; AAC2
    CMP #$00                    ; AAC5
    BEQ B1D4_AACA               ; AAC7
B1D4_AAC9:
    RTS                         ; AAC9
B1D4_AACA:
    JSR RandomNext              ; AACA
    LDA RandomSeed              ; AACD
    STA ModDividend             ; AACF
    LDA #$15                    ; AAD2
    STA ModDivisor              ; AAD4
    JSR ModuloByte              ; AAD7
    LDA ModRemainder            ; AADA
    ASL A                       ; AADD
    ASL A                       ; AADE
    TAY                         ; AADF
    LDA B1D4_ABAE,Y             ; AAE0
    STA EnemySpawnY             ; AAE3
    LDA B1D4_ABAF,Y             ; AAE6
    STA EnemySpawnX             ; AAE9
    LDA B1D4_ABB0,Y             ; AAEC
    STA EnemySpawnRow           ; AAEF
    LDA B1D4_ABB1,Y             ; AAF2
    STA EnemySpawnByte3         ; AAF5
    LDA EnemySpawnRow           ; AAF8
    TAY                         ; AAFB
    LDA EnemyRowCount,Y         ; AAFC
    CMP #$01                    ; AAFF
    BCS B1D4_AAC9               ; AB01
    CLC                         ; AB03
    ADC #$01                    ; AB04
    STA EnemyRowCount,Y         ; AB06
    JSR SpawnEnemy              ; AB09
    RTS                         ; AB0C
SpawnEnemy:
; random type (by direction $0571) and its record from tables, slots 1-6
    LDA EnemySpawnX             ; AB0D
    CMP #$00                    ; AB10
    BEQ B1D4_AB17               ; AB12
    JMP B1D4_AB31               ; AB14
B1D4_AB17:
    JSR RandomNext              ; AB17
    LDA RandomSeed              ; AB1A
    STA ModDividend             ; AB1C
    LDA #$06                    ; AB1F
    STA ModDivisor              ; AB21
    JSR ModuloByte              ; AB24
    LDA ModRemainder            ; AB27
    TAY                         ; AB2A
    LDA B1D4_AC06,Y             ; AB2B
    JMP B1D4_AB48               ; AB2E
B1D4_AB31:
    JSR RandomNext              ; AB31
    LDA RandomSeed              ; AB34
    STA ModDividend             ; AB36
    LDA #$06                    ; AB39
    STA ModDivisor              ; AB3B
    JSR ModuloByte              ; AB3E
    LDA ModRemainder            ; AB41
    TAY                         ; AB44
    LDA B1D4_AC0C,Y             ; AB45
B1D4_AB48:
    STA SpawnType               ; AB48
    LDA #$00                    ; AB4B
    STA SpawnAction             ; AB4D
    LDA #$00                    ; AB50
    STA SpawnAnimSet            ; AB52
    LDA #$00                    ; AB55
    STA SpawnAngle              ; AB57
    LDA EnemySpawnY             ; AB5A
    STA SpawnY                  ; AB5D
    LDA #$00                    ; AB60
    STA SpawnYHi                ; AB62
    LDA EnemySpawnX             ; AB65
    STA SpawnX                  ; AB68
    LDA #$00                    ; AB6B
    STA SpawnXHi                ; AB6D
    LDA ModRemainder            ; AB70
    TAY                         ; AB73
    LDA B1D4_AC18,Y             ; AB74
    STA SpawnHitClass           ; AB77
    LDA #$00                    ; AB7A
    STA SpawnFlags              ; AB7C
    LDA #$FF                    ; AB7F
    STA SpawnHealth             ; AB81
    LDA #$00                    ; AB84
    STA SpawnDamage             ; AB86
    LDA #$08                    ; AB89
    STA SpawnProBank            ; AB8B
    LDA #$0A                    ; AB8E
    STA SpawnFrameBank          ; AB90
    LDA ModRemainder            ; AB93
    TAY                         ; AB96
    LDA B1D4_AC12,Y             ; AB97
    STA SpawnSpriteAttr         ; AB9A
    LDA #$00                    ; AB9D
    STA SpawnByte15             ; AB9F
    LDA #$02                    ; ABA2
    STA $04                     ; ABA4
    LDA #$0E                    ; ABA6
    STA $05                     ; ABA8
    JSR SpawnObjectSlots1to6    ; ABAA
    RTS                         ; ABAD
B1D4_ABAE:
; data region $3A8BAE-$3A8BAE (table): bank 1D4 $ABAE: byte 0 ($40, the Y position) of entry 0 of the 21 4-byte enemy spawn entries read by LDA $ABAE,Y / $ABAF,Y / $ABB0,Y / $ABB1,Y at $AAE0-$AAF2 in SpawnEnemyOnTimer with Y = 4 x (RandomSeed mod $15) (ModuloByte, ASL A twice, TAY). Recordings read byte 1 of entry 0 at $ABAF, which only LDA $ABAF,Y at $AAE6 with Y = 0 reaches (Y is a multiple of 4), so the load before it read $ABAE. Its own read flag is also the dummy read after the RTS at $ABAD
    .byte $40
B1D4_ABAF:
    .byte $00
B1D4_ABB0:
    .byte $00
B1D4_ABB1:
    .byte $00,$40,$F8,$00,$00,$50,$00,$01,$00,$50,$F8,$01,$00,$60,$00,$02
    .byte $00,$60,$F8,$02,$00,$70,$00,$03,$00,$70,$F8,$03,$00,$80,$00,$04
    .byte $00,$80,$F8,$04,$00,$90,$00,$05,$00,$90,$F8,$05,$00,$A0,$00,$06
    .byte $00,$A0,$F8,$06,$00,$B0,$00,$07,$00,$B0,$F8,$07,$00,$C0,$00,$08
    .byte $00,$C0,$F8,$08,$00,$D0,$00,$09,$00,$D0,$F8,$09,$00,$E0,$00,$0A
    .byte $00
; data region $3A8C02-$3A8C05 (unused): entry 21 of the enemy spawn position table at $ABAE (4 bytes: Y $E0, X $F8, row $0A, 0), the right-hand twin of entry 20 like every pair of the table; SpawnEnemyOnTimer ($AABF) picks the entry RandomSeed mod $15 (0-20), so entry 21 is never read
    .byte $E0,$F8,$0A,$00
B1D4_AC06:
    .byte $03,$05,$07,$09,$0B,$0D
B1D4_AC0C:
    .byte $02,$04,$06,$08,$0A,$0C
B1D4_AC12:
    .byte $2A,$2A,$2A,$4A,$4A,$4A
B1D4_AC18:
    .byte $03,$04,$05,$06,$07,$08
DrawScore:
; the four score digits $0586-$0589 as tiles by QueueScreenBlockX2
    LDA ScoreDigits             ; AC1E
    ASL A                       ; AC21
    TAY                         ; AC22
    LDA B1D4_ACCA,Y             ; AC23
    STA $04                     ; AC26
    LDA B1D4_ACCB,Y             ; AC28
    STA $05                     ; AC2B
    LDA #$94                    ; AC2D
    STA $02                     ; AC2F
    LDA #$00                    ; AC31
    STA $03                     ; AC33
    LDA #$01                    ; AC35
    STA $06                     ; AC37
    LDA #$01                    ; AC39
    STA $07                     ; AC3B
    JSR QueueScreenBlockX2      ; AC3D
    LDA ScoreDigits+1           ; AC40
    ASL A                       ; AC43
    TAY                         ; AC44
    LDA B1D4_ACCA,Y             ; AC45
    STA $04                     ; AC48
    LDA B1D4_ACCB,Y             ; AC4A
    STA $05                     ; AC4D
    LDA #$96                    ; AC4F
    STA $02                     ; AC51
    LDA #$00                    ; AC53
    STA $03                     ; AC55
    LDA #$01                    ; AC57
    STA $06                     ; AC59
    LDA #$01                    ; AC5B
    STA $07                     ; AC5D
    JSR QueueScreenBlockX2      ; AC5F
    LDA ScoreDigits+2           ; AC62
    ASL A                       ; AC65
    TAY                         ; AC66
    LDA B1D4_ACCA,Y             ; AC67
    STA $04                     ; AC6A
    LDA B1D4_ACCB,Y             ; AC6C
    STA $05                     ; AC6F
    LDA #$98                    ; AC71
    STA $02                     ; AC73
    LDA #$00                    ; AC75
    STA $03                     ; AC77
    LDA #$01                    ; AC79
    STA $06                     ; AC7B
    LDA #$01                    ; AC7D
    STA $07                     ; AC7F
    JSR QueueScreenBlockX2      ; AC81
    LDA ScoreDigits+3           ; AC84
    ASL A                       ; AC87
    TAY                         ; AC88
    LDA B1D4_ACCA,Y             ; AC89
    STA $04                     ; AC8C
    LDA B1D4_ACCB,Y             ; AC8E
    STA $05                     ; AC91
    LDA #$9A                    ; AC93
    STA $02                     ; AC95
    LDA #$00                    ; AC97
    STA $03                     ; AC99
    LDA #$01                    ; AC9B
    STA $06                     ; AC9D
    LDA #$01                    ; AC9F
    STA $07                     ; ACA1
    JSR QueueScreenBlockX2      ; ACA3
    RTS                         ; ACA6
DrawLives:
; lives $058A as a tile by QueueScreenBlockX2
    LDA LivesLeft               ; ACA7
    ASL A                       ; ACAA
    TAY                         ; ACAB
    LDA B1D4_ACCA,Y             ; ACAC
    STA $04                     ; ACAF
    LDA B1D4_ACCB,Y             ; ACB1
    STA $05                     ; ACB4
    LDA #$B6                    ; ACB6
    STA $02                     ; ACB8
    LDA #$00                    ; ACBA
    STA $03                     ; ACBC
    LDA #$01                    ; ACBE
    STA $06                     ; ACC0
    LDA #$01                    ; ACC2
    STA $07                     ; ACC4
    JSR QueueScreenBlockX2      ; ACC6
    RTS                         ; ACC9
B1D4_ACCA:
; data region $3A8CCA-$3A8CCA (table): bank 1D4 $ACCA: the low byte of entry 0 (digit 0) of the digit tile table (10 words), read by LDA $ACCA,Y at $AC23, $AC45, $AC67 and $AC89 in DrawScore and at $ACAC in DrawLives, each with Y = 2 x a score digit or the lives count (ASL A / TAY). Recordings read its high byte $ACCB, which only the LDA $ACCB,Y that follows each of those loads reaches, with Y = 0 (Y is even), so the load before it read $ACCA. Its own read flag is also the dummy read after the RTS at $ACC9
    .byte $94
B1D4_ACCB:
    .byte $00,$96,$00,$98,$00,$9A,$00,$9C,$00,$9E,$00,$B4,$00,$B6,$00,$B8
    .byte $00,$BA,$00
ClearEnemyRowCounts:
; $0575-$057F = 0
    LDA #$00                    ; ACDE
    STA EnemyRowCount           ; ACE0
    STA EnemyRowCount+1         ; ACE3
    STA EnemyRowCount+2         ; ACE6
    STA EnemyRowCount+3         ; ACE9
    STA EnemyRowCount+4         ; ACEC
    STA EnemyRowCount+5         ; ACEF
    STA EnemyRowCount+6         ; ACF2
    STA EnemyRowCount+7         ; ACF5
    STA EnemyRowCount+8         ; ACF8
    STA EnemyRowCount+9         ; ACFB
    STA EnemyRowCount+10        ; ACFE
    RTS                         ; AD01
B1D4_AD02:
    LDA #$20                    ; AD02
    STA SpawnInterval           ; AD04
    RTS                         ; AD07
SetSpawnInterval:
; $056F by the ten-thousands digit of the score: 0 $50, 2 $48, 1/3/4/5 $30, 6 and up $20 (also from 100,000)
    LDA ScoreDigits             ; AD08
    CMP #$00                    ; AD0B
    BNE B1D4_AD02               ; AD0D
    LDA ScoreDigits+1           ; AD0F
    CMP #$00                    ; AD12
    BEQ B1D4_AD2E               ; AD14
    CMP #$02                    ; AD16
    BEQ B1D4_AD34               ; AD18
    CMP #$04                    ; AD1A
    BEQ B1D4_AD3A               ; AD1C
    CMP #$06                    ; AD1E
    BCS B1D4_AD28               ; AD20
    LDA #$30                    ; AD22
    STA SpawnInterval           ; AD24
    RTS                         ; AD27
B1D4_AD28:
    LDA #$20                    ; AD28
    STA SpawnInterval           ; AD2A
    RTS                         ; AD2D
B1D4_AD2E:
    LDA #$50                    ; AD2E
    STA SpawnInterval           ; AD30
    RTS                         ; AD33
B1D4_AD34:
    LDA #$48                    ; AD34
    STA SpawnInterval           ; AD36
    RTS                         ; AD39
B1D4_AD3A:
    LDA #$30                    ; AD3A
    STA SpawnInterval           ; AD3C
    RTS                         ; AD3F
SpawnPauseSign:
; on Start (HandlePause): type $17 at object 0's position, slots 1-6
    LDY #$00                    ; AD40
    LDA #$17                    ; AD42
    STA SpawnType               ; AD44
    LDA #$00                    ; AD47
    STA SpawnAction             ; AD49
    LDA #$00                    ; AD4C
    STA SpawnAnimSet            ; AD4E
    LDA #$00                    ; AD51
    STA SpawnAngle              ; AD53
    LDA ObjYLo,Y                ; AD56
    STA SpawnY                  ; AD59
    LDA ObjYHi,Y                ; AD5C
    STA SpawnYHi                ; AD5F
    LDA ObjXLo,Y                ; AD62
    STA SpawnX                  ; AD65
    LDA ObjXHi,Y                ; AD68
    STA SpawnXHi                ; AD6B
    LDA #$00                    ; AD6E
    STA SpawnHitClass           ; AD70
    LDA #$00                    ; AD73
    STA SpawnFlags              ; AD75
    LDA #$FF                    ; AD78
    STA SpawnHealth             ; AD7A
    LDA #$00                    ; AD7D
    STA SpawnDamage             ; AD7F
    LDA #$08                    ; AD82
    STA SpawnProBank            ; AD84
    LDA #$0A                    ; AD87
    STA SpawnFrameBank          ; AD89
    LDA #$6A                    ; AD8C
    STA SpawnSpriteAttr         ; AD8E
    LDA #$00                    ; AD91
    STA SpawnByte15             ; AD93
    LDA #$02                    ; AD96
    STA $04                     ; AD98
    LDA #$0E                    ; AD9A
    STA $05                     ; AD9C
    JSR EmptyRoutine            ; AD9E
    JSR SpawnObjectSlots1to6    ; ADA1
    RTS                         ; ADA4
DrawStatusTiles:
; five DrawStatusTile calls for fixed positions
    LDA #$94                    ; ADA5
    STA StatusTileData          ; ADA7
    LDA #$9C                    ; ADAA
    STA StatusTilePos           ; ADAC
    JSR DrawStatusTile          ; ADAF
    LDA #$9E                    ; ADB2
    STA StatusTilePos           ; ADB4
    JSR DrawStatusTile          ; ADB7
    LDA #$B4                    ; ADBA
    STA StatusTilePos           ; ADBC
    JSR DrawStatusTile          ; ADBF
    LDA #$A0                    ; ADC2
    STA StatusTileData          ; ADC4
    LDA #$B8                    ; ADC7
    STA StatusTilePos           ; ADC9
    JSR DrawStatusTile          ; ADCC
    LDA #$BA                    ; ADCF
    STA StatusTilePos           ; ADD1
    JSR DrawStatusTile          ; ADD4
    RTS                         ; ADD7
DrawStatusTile:
; one tile from $058D/$94 to position $058C by QueueScreenBlockX2
    LDA StatusTileData          ; ADD8
    STA $04                     ; ADDB
    LDA #$00                    ; ADDD
    STA $05                     ; ADDF
    LDA StatusTilePos           ; ADE1
    STA $02                     ; ADE4
    LDA #$00                    ; ADE6
    STA $03                     ; ADE8
    LDA #$01                    ; ADEA
    STA $06                     ; ADEC
    LDA #$01                    ; ADEE
    STA $07                     ; ADF0
    JSR QueueScreenBlockX2      ; ADF2
    RTS                         ; ADF5
; data region $3A8DF6-$3A8DF6 (unused): bank 1D4 $ADF6: the opcode of LDA #$00 that begins the routine at $ADF6 (LDA #0 / STA $30 / JSR MapRom8000 ...), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1D0-1D7 gives $ADF6. Its only read flag is the dummy read after the RTS at $ADF5
    .byte $A9
; data region $3A8DF7-$3A8E46 (unused): routine at $ADF6 that nothing calls (LDA #0 / STA $30 / JSR MapRom8000, sets $0E06-$0E10, copies 4 bytes from $81C5 with CopyMemory $E039, JSR $F583 and $F7BA, RTS at $AE46): decodes cleanly; no JSR/JMP operand, word or immediate pair for $ADF6 in banks 1D0-1D7
    .incbin "baserom.bin", $3A8DF7, $1209   ; never accessed in recorded play
