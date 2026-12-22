; Free Throws -- bank $13B, file $276000-$277FFF, CPU $A000-$BFFF
; code 1782 bytes, CPU data 789, graphics 0, untouched 5761
.segment "BANK_13B"

    .byte $16
B13B_A001:
    .addr B13B_A00B             ; A001
    .addr B13B_A132             ; A003
    .addr B13B_A1BD             ; A005
    .addr B13B_A227             ; A007
; data region $276009-$27600A (table): entry 4 of the object type table $A001 (word $A2A3, the pause object's animation set table): EVTCVTFun ($E94A, LDA $A001,Y with Y = EVTType*2) reads it for the type-4 object that SpawnPauseObject ($A8D9, record $0C02 type 4) creates when HandlePause ($E8F6) sees Start; pause was not used in recorded play
    .addr B13B_A2A3             ; A009
B13B_A00B:
    .addr B13B_A00D             ; A00B
B13B_A00D:
    .addr B13B_A00F             ; A00D
B13B_A00F:
    .addr B13B_A02F             ; A00F
    .addr B13B_A05F             ; A011
    .addr B13B_A080             ; A013
    .addr B13B_A089             ; A015
    .addr B13B_A092             ; A017
    .addr B13B_A09B             ; A019
    .addr B13B_A0A4             ; A01B
    .addr B13B_A0AD             ; A01D
    .addr B13B_A0B6             ; A01F
    .addr B13B_A0DE             ; A021
    .addr B13B_A0E7             ; A023
    .addr B13B_A0F0             ; A025
    .addr B13B_A0F9             ; A027
; data region $276029-$27602E (table): entries 13-15 of the action table $A00F (words $A117, $A120, $A129), read by EVTCVTFun ($E99C, LDA ($02),Y with Y = EVTAction*2) when an object of this set takes action 13-15; the 16-word table runs from $A00F to $A02E
    .addr B13B_A117             ; A029
    .addr B13B_A120             ; A02B
    .addr B13B_A129             ; A02D
B13B_A02F:
    .addr B13B_A03C             ; A02F
    .byte $08,$05,$00,$00,$00,$00,$00,$01,$02,$03,$04
B13B_A03C:
    LDA TimeLeft                ; A03C
    CMP #$00                    ; A03F
    BNE B13B_A044               ; A041
    RTS                         ; A043
B13B_A044:
    LDA PadHeld                 ; A044
    AND #$80                    ; A046
    BEQ B13B_A05E               ; A048
    LDA #$00                    ; A04A
    STA ShotDone                ; A04C
    LDA #$08                    ; A04F
    STA EVTAction,X             ; A051
    LDA EVTConvert,X            ; A054
    AND #$8F                    ; A057
    ORA #$80                    ; A059
    STA EVTConvert,X            ; A05B
B13B_A05E:
    RTS                         ; A05E
B13B_A05F:
; data region $27605F-$27605F (table): bank 13B $A05F: the low byte of the handler address ($A068) that starts the record of object type 0, action 1 (action table word at $A011). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A060-$A062), which that code reaches only after loading byte 0 through the same pointer, so $A05F was read. Its own read flag is also the dummy read after the RTS at $A05E
    .addr B13B_A068             ; A05F
    .byte $10,$01,$00,$00,$00,$00,$09
B13B_A068:
    LDA ShotDone                ; A068
    CMP #$01                    ; A06B
    BNE B13B_A07F               ; A06D
    JSR ClearObject             ; A06F
    JSR RandomNext              ; A072
    LDA RandomSeed              ; A075
    AND #$03                    ; A077
    STA ShootingSpot            ; A079
    JSR SpawnPlayer             ; A07C
B13B_A07F:
    RTS                         ; A07F
B13B_A080:
; data region $276080-$276080 (table): bank 13B $A080: the low byte of the handler address ($A088) that starts the record of object type 0, action 2 (action table word at $A013); the next line holds the rest of the record and those of actions 3-7. EVTCVTFun reads it by LDA ($04),Y at $E9A7 with Y = 0 when an object takes that action. No recording did: the byte's only read flag is the dummy read after the RTS at $A07F
    .addr B13B_A088             ; A080
    .byte $10,$03,$00,$00,$00,$00
B13B_A088:
    .byte $60
B13B_A089:
    .addr B13B_A091             ; A089
    .byte $10,$03,$00,$00,$00,$00
B13B_A091:
    .byte $60
B13B_A092:
    .addr B13B_A09A             ; A092
    .byte $08,$03,$00,$00,$00,$FF
B13B_A09A:
    .byte $60
B13B_A09B:
    .addr B13B_A0A3             ; A09B
    .byte $08,$03,$00,$00,$00,$01
B13B_A0A3:
    .byte $60
B13B_A0A4:
    .addr B13B_A0AC             ; A0A4
    .byte $08,$03,$00,$00,$00,$01
B13B_A0AC:
    .byte $60
B13B_A0AD:
    .addr B13B_A0B5             ; A0AD
    .byte $08,$03,$00,$00,$00,$01
B13B_A0B5:
    .byte $60
B13B_A0B6:
    .addr B13B_A0C6             ; A0B6
    .byte $04,$08,$00,$FF,$00,$00,$05,$06,$06,$06,$07,$07,$08,$09
B13B_A0C6:
    JSR CheckAnimLastTick       ; A0C6
    BNE B13B_A0DD               ; A0C9
    LDA #$0C                    ; A0CB
    STA EVTAction,X             ; A0CD
    LDA EVTConvert,X            ; A0D0
    AND #$8F                    ; A0D3
    ORA #$80                    ; A0D5
    STA EVTConvert,X            ; A0D7
    JSR SpawnBall               ; A0DA
B13B_A0DD:
    RTS                         ; A0DD
B13B_A0DE:
; data region $2760DE-$2760DE (table): bank 13B $A0DE: the low byte of the handler address ($A0E6) that starts the record of object type 0, action 9 (action table word at $A021); the next line holds the rest of the record and those of actions 10-11. EVTCVTFun reads it by LDA ($04),Y at $E9A7 with Y = 0 when an object takes that action. No recording did: the byte's only read flag is the dummy read after the RTS at $A0DD
    .addr B13B_A0E6             ; A0DE
    .byte $10,$03,$00,$FB,$00,$00
B13B_A0E6:
    .byte $60
B13B_A0E7:
    .addr B13B_A0EF             ; A0E7
    .byte $10,$03,$00,$FB,$00,$00
B13B_A0EF:
    .byte $60
B13B_A0F0:
    .addr B13B_A0F8             ; A0F0
    .byte $10,$03,$00,$FB,$00,$00
B13B_A0F8:
    .byte $60
B13B_A0F9:
    .addr B13B_A102             ; A0F9
    .byte $20,$01,$00,$01,$00,$00
B13B_A101:
    .byte $09
B13B_A102:
    JSR CheckAnimLastTick       ; A102
    BNE B13B_A116               ; A105
    LDA #$01                    ; A107
    STA EVTAction,X             ; A109
    LDA EVTConvert,X            ; A10C
    AND #$8F                    ; A10F
    ORA #$80                    ; A111
    STA EVTConvert,X            ; A113
B13B_A116:
    RTS                         ; A116
B13B_A117:
; data region $276117-$276117 (table): bank 13B $A117: the low byte of the handler address ($A11F) that starts the record of object type 0, action 13 (action table word at $A029); the next line holds the rest of the record and that of action 14. EVTCVTFun reads it by LDA ($04),Y at $E9A7 with Y = 0 when an object takes that action. No recording did: the byte's only read flag is the dummy read after the RTS at $A116
    .addr B13B_A11F             ; A117
    .byte $10,$03,$40,$00,$00,$00
B13B_A11F:
    .byte $60
B13B_A120:
    .addr B13B_A128             ; A120
    .byte $10,$03,$40,$00
; data region $276126-$276126 (table): bank 13B $A126: byte 6 ($00, one of the four flag bytes at +4 to +7) of the record of object type 0, action 14 at $A120, between the bytes of the same record that the lines before and after identify; SetObjectSpeed reads bytes +4 to +7 through the record pointer when EVTCVTFun converts the object. Its only read flag is the wrong-page dummy read of the taken BNE $A226 at $A1D6
    .byte $00
; data region $276127-$276131 (table): action record 15 ($A129) of the action table $A00F (and the RTS $A131 its handler word points at): handler word, ticks $10, 3 frames, flags $40; read by EVTCVTFun ($E9A7-$E9BB) for action 15
    .byte $00
B13B_A128:
    .byte $60
B13B_A129:
    .addr B13B_A131             ; A129
    .byte $10,$03,$40,$00,$00,$00
B13B_A131:
    .byte $60
B13B_A132:
    .addr B13B_A134             ; A132
B13B_A134:
    .addr B13B_A136             ; A134
B13B_A136:
    .addr B13B_A13A             ; A136
    .addr B13B_A19A             ; A138
B13B_A13A:
    .addr B13B_A143             ; A13A
    .byte $08,$01,$00,$00,$00,$00,$0A
B13B_A143:
    LDA ObjHitBy,X              ; A143
    AND #$40                    ; A146
    BNE B13B_A14D               ; A148
    JMP B13B_A18C               ; A14A
B13B_A14D:
    LDA ObjHitBy,X              ; A14D
    AND #$3F                    ; A150
    TAY                         ; A152
    LDA ObjHitClass,Y           ; A153
    AND #$0F                    ; A156
    CMP #$03                    ; A158
    BNE B13B_A18C               ; A15A
    LDA GaugeLevel              ; A15C
    CMP #$03                    ; A15F
    BNE B13B_A177               ; A161
    LDA #$10                    ; A163
    STA SndRequest              ; A165
    LDA HitCount                ; A168
    CLC                         ; A16B
    ADC #$01                    ; A16C
    STA HitCount                ; A16E
    JSR UpdateRecord            ; A171
    JMP B13B_A17C               ; A174
B13B_A177:
    LDA #$14                    ; A177
    STA SndRequest              ; A179
B13B_A17C:
    LDA #$01                    ; A17C
    STA EVTAction,X             ; A17E
    LDA EVTConvert,X            ; A181
    AND #$8F                    ; A184
    ORA #$80                    ; A186
    STA EVTConvert,X            ; A188
    RTS                         ; A18B
B13B_A18C:
    RTS                         ; A18C
UpdateRecord:
; the record $05A1 = the hits $05A0 when they reach it
    LDA HitCount                ; A18D
    CMP RecordHits              ; A190
    BCS B13B_A196               ; A193
    RTS                         ; A195
B13B_A196:
    STA RecordHits              ; A196
    RTS                         ; A199
B13B_A19A:
; data region $27619A-$27619A (table): first byte of a data block right after an RTS: the word at file $276138 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B13B_A1A8             ; A19A
    .byte $08,$06,$00,$00,$00,$00,$0B,$0C,$0D,$0B,$0C,$0D
B13B_A1A8:
    JSR CheckAnimLastTick       ; A1A8
    BNE B13B_A1BC               ; A1AB
    LDA #$00                    ; A1AD
    STA EVTAction,X             ; A1AF
    LDA EVTConvert,X            ; A1B2
    AND #$8F                    ; A1B5
    ORA #$80                    ; A1B7
    STA EVTConvert,X            ; A1B9
B13B_A1BC:
    RTS                         ; A1BC
B13B_A1BD:
; data region $2761BD-$2761BD (table): bank 13B $A1BD: the low byte of the first word ($A1BF, animation-set group 0) of object type 2's table, which the type table word at $A005 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A1BE by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A1BE only as the second byte of this word); recordings read $A1BE, so the load before it read $A1BD. Its own read flag is also the dummy read after the RTS at $A1BC
    .addr B13B_A1BF             ; A1BD
B13B_A1BF:
    .addr B13B_A1C1             ; A1BF
B13B_A1C1:
    .addr B13B_A1C3             ; A1C1
B13B_A1C3:
    .addr B13B_A1CE             ; A1C3
    .byte $04,$03,$00,$00,$00,$00,$14,$15,$16
B13B_A1CE:
    LDA #$80                    ; A1CE
    STA EVTSpeed,X              ; A1D0
    LDA ObjAnimTick,X           ; A1D3
    BNE B13B_A226               ; A1D6
    LDA #<B13B_A4A6             ; A1D8
    STA HitCenterX              ; A1DA
    LDA #>B13B_A4A6             ; A1DC
    STA HitCenterX+1            ; A1DE
    LDA ShootingSpot            ; A1E0
    JSR IndexWordTable          ; A1E3
    LDA GaugeLevel              ; A1E6
    JSR IndexWordTable          ; A1E9
    LDA BallPathStep            ; A1EC
    CLC                         ; A1EF
    ADC #$01                    ; A1F0
    STA BallPathStep            ; A1F2
    ASL A                       ; A1F5
    TAY                         ; A1F6
    LDA (HitCenterX),Y          ; A1F7
    STA EVTDispX,X              ; A1F9
    STA EVTXPosiL,X             ; A1FC
    LDA #$00                    ; A1FF
    STA ObjXHi,X                ; A201
    INY                         ; A204
    LDA (HitCenterX),Y          ; A205
    STA EVTDispY,X              ; A207
    STA EVTYPosiL,X             ; A20A
    LDA #$00                    ; A20D
    STA ObjYHi,X                ; A20F
    LDA (HitCenterX),Y          ; A212
    CMP #$FF                    ; A214
    BNE B13B_A226               ; A216
    JSR ClearObject             ; A218
    LDA #$00                    ; A21B
    STA BallPathStep            ; A21D
    LDA #$01                    ; A220
    STA ShotDone                ; A222
    RTS                         ; A225
B13B_A226:
    RTS                         ; A226
B13B_A227:
; data region $276227-$276227 (table): bank 13B $A227: the low byte of the first word ($A229, animation-set group 0) of object type 3's table, which the type table word at $A007 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A228 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A228 only as the second byte of this word); recordings read $A228, so the load before it read $A227. Its own read flag is also the dummy read after the RTS at $A226
    .addr B13B_A229             ; A227
B13B_A229:
    .addr B13B_A22B             ; A229
B13B_A22B:
    .addr B13B_A22F             ; A22B
    .addr B13B_A24F             ; A22D
B13B_A22F:
    .addr B13B_A238             ; A22F
    .byte $08,$01,$00,$00,$00,$00,$0E
B13B_A238:
    LDA ShotDone                ; A238
    CMP #$01                    ; A23B
    BNE B13B_A24E               ; A23D
    LDA #$01                    ; A23F
    STA EVTAction,X             ; A241
    LDA EVTConvert,X            ; A244
    AND #$8F                    ; A247
    ORA #$80                    ; A249
    STA EVTConvert,X            ; A24B
B13B_A24E:
    RTS                         ; A24E
B13B_A24F:
; data region $27624F-$27624F (table): bank 13B $A24F: the low byte of the handler address ($A25C) that starts the record of object type 3, action 1 (action table word at $A22D). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9A7, $E9AD, $E9B3 and $E9B9 with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A250-$A252), which that code reaches only after loading byte 0 through the same pointer, so $A24F was read. Its own read flag is also the dummy read after the RTS at $A24E
    .addr B13B_A25C             ; A24F
    .byte $04,$05,$00,$00,$00,$00,$0F,$10,$11,$12,$13
B13B_A25C:
    LDA ShotDone                ; A25C
    CMP #$01                    ; A25F
    BEQ B13B_A278               ; A261
    LDA ObjAnimFrame,X          ; A263
    STA GaugeLevel              ; A266
    LDA #$00                    ; A269
    STA EVTAction,X             ; A26B
    LDA EVTConvert,X            ; A26E
    AND #$8F                    ; A271
    ORA #$80                    ; A273
    STA EVTConvert,X            ; A275
B13B_A278:
    RTS                         ; A278
; data region $276279-$276279 (unused): bank 13B $A279: the opcode of JSR $EA11 that begins the routine at $A279, which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 138-13F gives $A279. Its only read flag is the dummy read after the RTS at $A278
    .byte $20
; data region $27627A-$2762A2 (unused): rest of a routine at $A279 that nothing calls (its first byte is identified): JSR $EA11, $0592 minus 1; unless it wraps to $FF clear $0570, JSR $A794, $0595 = 1, JSR $A8A7, RTS; else LDA #$44, JSR $E15E, JSR $A875, RTS ($A2A2); no JSR/JMP operand, word or immediate pair in banks 138-13F gives $A279 or $A29A
    .byte $11,$EA,$AD,$92,$05,$38,$E9,$01,$8D,$92,$05,$C9,$FF,$F0,$11,$A9
    .byte $00,$8D,$70,$05,$20,$94,$A7,$A9,$01,$8D,$95,$05,$20,$A7,$A8,$60
    .byte $A9,$44,$20,$5E,$E1,$20,$75,$A8,$60
B13B_A2A3:
; data region $2762A3-$2762B1 (table): the pause object's (type 4) tables: animation set table $A2A3 (word $A2A5), animation table $A2A5 (word $A2A7), action table $A2A7 (word $A2A9) and action record $A2A9 (handler $A2B2, ticks $80, 1 frame, flags 0, frame $FF); read by EVTCVTFun ($E94A-$E9BB) through entry 4 of the type table $A001 once SpawnPauseObject has created the object (Start pressed; not in recorded play)
    .addr B13B_A2A5             ; A2A3
B13B_A2A5:
    .addr B13B_A2A7             ; A2A5
B13B_A2A7:
    .addr B13B_A2A9             ; A2A7
B13B_A2A9:
    .addr B13B_A2B2             ; A2A9
    .byte $80,$01,$00,$00,$00,$00,$FF
B13B_A2B2:
; data region $2762B2-$2762CD (code): the handler of the pause object's action record $A2A9 (its word at $A2A9), run by the kernel's object loop for that object: LDA PauseState $3F, BNE; JSR $EA11, RTS; else speed $80 into $0990,X, position $60/$70 into $0890,X/$08A0,X, PauseState = $80, RTS ($A2CD)
    LDA PauseState              ; A2B2
    BNE B13B_A2BA               ; A2B4
    JSR ClearObject             ; A2B6
    RTS                         ; A2B9
B13B_A2BA:
    LDA #$80                    ; A2BA
    STA EVTSpeed,X              ; A2BC
    LDA #$60                    ; A2BF
    STA EVTDispY,X              ; A2C1
    LDA #$70                    ; A2C4
    STA EVTDispX,X              ; A2C6
    LDA #$80                    ; A2C9
    STA PauseState              ; A2CB
    RTS                         ; A2CD
; data region $2762CE-$2762F9 (unused): three routines that nothing calls after the pause handler: $A2CE ($0570 plus 1, RTS), $A2D8 ($40/$00/$00 into $0B40,X/$0B50,X/$0B60,X, RTS) and $A2E8 (JSR $A2FB, $A31B, $A33F, $A363, $A387, $A3AB; its RTS at $A2FA is identified); no JSR/JMP operand, word or immediate pair in banks 138-13F gives $A2CE, $A2D8 or $A2E8
    .byte $AD,$70,$05,$18,$69,$01,$8D,$70,$05,$60,$A9,$40,$9D,$40,$0B,$A9
    .byte $00,$9D,$50,$0B,$A9,$00,$9D,$60,$0B,$60,$20,$FB,$A2,$20,$1B,$A3
    .byte $20,$3F,$A3,$20,$63,$A3,$20,$87,$A3,$20,$AB,$A3,$60,$AD,$7F,$05
    .byte $18,$6D,$8C,$05,$C9,$0A,$B0,$09,$8D,$7F,$05,$A9,$00,$8D,$8B,$05
    .byte $60,$38,$E9,$0A,$8D,$7F,$05,$A9,$01,$8D,$8B,$05,$60,$AD,$80,$05
    .byte $18,$6D,$8D,$05,$18,$6D,$8B,$05,$C9,$0A,$B0,$09,$8D,$80,$05,$A9
    .byte $00,$8D,$8B,$05,$60,$38,$E9,$0A,$8D,$80,$05,$A9,$01,$8D,$8B,$05
    .byte $60,$AD,$81,$05,$18,$6D,$8E,$05,$18,$6D,$8B,$05,$C9,$0A,$B0,$09
    .byte $8D,$81,$05,$A9,$00,$8D,$8B,$05,$60,$38,$E9,$0A,$8D,$81,$05,$A9
    .byte $01,$8D,$8B,$05,$60,$AD,$82,$05,$18,$6D,$8F,$05,$18,$6D,$8B,$05
    .byte $C9,$0A,$B0,$09,$8D,$82,$05,$A9,$00,$8D,$8B,$05,$60,$38,$E9,$0A
    .byte $8D,$82,$05,$A9,$01,$8D,$8B,$05,$60,$AD,$83,$05,$18,$6D,$90,$05
    .byte $18,$6D,$8B,$05,$C9,$0A,$B0,$09,$8D,$83,$05,$A9,$00,$8D,$8B,$05
    .byte $60,$38,$E9,$0A,$8D,$83,$05,$A9,$01,$8D,$8B,$05,$60,$AD,$84,$05
    .byte $18,$6D,$91,$05,$18,$6D,$8B,$05,$C9,$0A,$B0,$09,$8D,$84,$05,$A9
    .byte $00,$8D,$8B,$05,$60,$38,$E9,$0A,$8D,$84,$05,$A9,$01,$8D,$8B,$05
    .byte $60,$A9,$00,$8D,$8C,$05,$8D,$8D,$05,$8D,$8E,$05,$8D,$8F,$05,$8D
    .byte $90,$05,$8D,$91,$05,$60,$AD,$8A,$05,$CD,$84,$05,$90,$38,$F0,$01
    .byte $60,$AD,$89,$05,$CD,$83,$05,$90,$2D,$F0,$01,$60,$AD,$88,$05,$CD
    .byte $82,$05,$90,$22,$F0,$01,$60,$AD,$87,$05,$CD,$81,$05,$90,$17,$F0
    .byte $01,$60,$AD,$86,$05,$CD,$80,$05,$90,$0C,$F0,$01,$60,$AD,$85,$05
    .byte $CD,$7F,$05,$90,$01,$60,$AD,$83,$05,$8D,$89,$05,$AD,$82,$05,$8D
    .byte $88,$05,$AD,$81,$05,$8D,$87,$05,$AD,$80,$05,$8D,$86,$05,$AD,$7F
    .byte $05,$8D,$85,$05,$60
; data region $276443-$276467 (unused): a routine at $A443 that nothing calls (after the RTS at $A442): $0599 plus 1; when it reaches 3, sound request $11 ($0CDF), $0599 = 0 and $0592 plus 1; RTS at $A453 and $A467; no JSR/JMP operand, word or immediate pair in banks 138-13F gives $A443
    .byte $AD,$99,$05,$18,$69,$01,$8D,$99,$05,$AD,$99,$05,$C9,$03,$F0,$01
    .byte $60,$A9,$11,$8D,$DF,$0C,$A9,$00,$8D,$99,$05,$AD,$92,$05,$18,$69
    .byte $01,$8D,$92,$05,$60
; data region $276468-$2764A5 (unused): bank 13B $A468-$A4A5: two byte lists after the uncalled routine $A443, each 29 values and an end $FE,$FF: $E1 falling to $05, and $42 down to $08, up to $96 and back to $79 (one coordinate each of an arc and a bounce, not the x,y pair layout of the ball paths from $A4CC that the ball handler $A1EC reads); no instruction operand (no absolute or indexed base in $A369-$A4A5 in banks 138-13F), word or immediate pair refers to $A468-$A4A5, and no recording read them
    .byte $E1,$D9,$D0,$C9,$C1,$BA,$B2,$A6,$9A,$8C,$7D,$6B,$61,$59,$53,$4E
    .byte $47,$41,$3A,$34,$2E,$25,$1E,$1A,$16,$10,$0E,$0A,$05,$FE,$FF,$42
    .byte $3B,$34,$2E,$27,$22,$1B,$15,$0F,$0B,$08,$0A,$11,$1A,$24,$2F,$3F
    .byte $4F,$5F,$6D,$77,$84,$8A,$90,$96,$90,$8B,$83,$79,$FE,$FF
B13B_A4A6:
    .addr B13B_A4AE             ; A4A6
    .addr B13B_A4B8             ; A4A8
    .addr B13B_A4C2             ; A4AA
    .addr B13B_A4B8             ; A4AC
B13B_A4AE:
    .addr B13B_A4CC             ; A4AE
    .addr B13B_A4EE             ; A4B0
    .addr B13B_A510             ; A4B2
    .addr B13B_A530             ; A4B4
    .addr B13B_A550             ; A4B6
B13B_A4B8:
    .addr B13B_A576             ; A4B8
    .addr B13B_A59C             ; A4BA
    .addr B13B_A5C2             ; A4BC
    .addr B13B_A5E8             ; A4BE
    .addr B13B_A60E             ; A4C0
B13B_A4C2:
    .addr B13B_A63C             ; A4C2
    .addr B13B_A662             ; A4C4
    .addr B13B_A690             ; A4C6
    .addr B13B_A6B8             ; A4C8
    .addr B13B_A6DE             ; A4CA
B13B_A4CC:
; data region $2764CC-$2764CD (unused): point 0 ($72,$3B) of the ball path $A4CC (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so the first read is point 1 and point 0 of every path is never read
    .byte $72,$3B,$6C,$2B,$65,$1F,$5C,$11,$54,$10,$49,$1E,$45,$2F,$43,$41
    .byte $3E,$57,$39,$6E,$31,$7F,$25,$8E,$16,$82,$0C,$79,$04,$77,$FF,$FE
    .byte $FF,$FF
B13B_A4EE:
; data region $2764EE-$2764EF (unused): point 0 ($72,$3D) of the ball path $A4EE (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $72,$3D,$6C,$32,$61,$24,$58,$18,$4B,$12,$41,$19,$3C,$27,$3A,$3C
    .byte $37,$51,$32,$66,$2B,$7A,$26,$88,$1E,$90,$13,$89,$07,$80,$FF,$FE
    .byte $FF,$FF
B13B_A510:
; data region $276510-$276511 (unused): point 0 ($72,$3E) of the ball path $A510 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $72,$3E,$6A,$32,$62,$26,$58,$18,$49,$0E,$3C,$15,$34,$23,$2F,$34
    .byte $2F,$46,$3E,$3C,$4B,$2D,$57,$1E,$61,$10,$6A,$03,$FF,$FE,$FF,$FF
B13B_A530:
; data region $276530-$276531 (unused): point 0 ($70,$40) of the ball path $A530 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $70,$40,$65,$35,$5B,$2C,$50,$23,$42,$1D,$33,$1E,$29,$31,$26,$44
    .byte $23,$5B,$20,$73,$1E,$84,$19,$8E,$0E,$83,$02,$7D,$FF,$FE,$FF,$FF
B13B_A550:
; data region $276550-$276551 (unused): point 0 ($6F,$3F) of the ball path $A550 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $6F,$3F,$65,$34,$5B,$2B,$4F,$21,$42,$17,$35,$13,$2A,$1A,$23,$27
    .byte $21,$35,$22,$46,$2F,$3E,$38,$33,$40,$29,$48,$1F,$51,$14,$58,$0B
    .byte $5E,$02,$FF,$FE,$FF,$FF
B13B_A576:
; data region $276576-$276577 (unused): point 0 ($A9,$3D) of the ball path $A576 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $A9,$3D,$A1,$30,$96,$24,$8B,$19,$7C,$10,$6D,$0A,$5B,$08,$4E,$10
    .byte $46,$21,$43,$35,$41,$48,$3D,$5C,$39,$6F,$32,$80,$26,$8E,$1A,$84
    .byte $0C,$79,$FF,$FE,$FF,$FF
B13B_A59C:
; data region $27659C-$27659D (unused): point 0 ($A7,$3E) of the ball path $A59C (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $A7,$3E,$9B,$2F,$8F,$24,$83,$18,$74,$0E,$63,$07,$4E,$0C,$41,$1B
    .byte $3B,$2E,$38,$41,$35,$52,$31,$63,$2C,$72,$27,$81,$1D,$8E,$12,$86
    .byte $04,$7D,$FF,$FE,$FF,$FF
B13B_A5C2:
; data region $2765C2-$2765C3 (unused): point 0 ($A6,$3D) of the ball path $A5C2 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $A6,$3D,$9C,$33,$92,$29,$87,$20,$7B,$17,$6E,$0F,$5D,$09,$4B,$0D
    .byte $3E,$17,$35,$29,$2E,$40,$30,$47,$42,$3A,$52,$2D,$5F,$1F,$6A,$13
    .byte $74,$07,$FF,$FE,$FF,$FF
B13B_A5E8:
; data region $2765E8-$2765E9 (unused): point 0 ($A6,$3F) of the ball path $A5E8 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $A6,$3F,$99,$34,$90,$2B,$82,$1F,$73,$14,$64,$0D,$51,$09,$3F,$11
    .byte $32,$20,$2D,$2F,$28,$3F,$24,$50,$1F,$65,$1A,$79,$14,$8A,$0E,$91
    .byte $03,$85,$FF,$FE,$FF,$FF
B13B_A60E:
    .byte $A6,$3F,$9D,$35,$94,$2C,$89,$22,$7D,$19,$71,$10,$63,$09,$53,$08
    .byte $43,$0F,$38,$17,$2F,$23,$28,$2F,$24,$3A,$22,$46,$2D,$3F,$38,$36
    .byte $46,$2C,$53,$20,$61,$14,$6C,$0A,$75,$01,$FF,$FE,$FF,$FF
B13B_A63C:
; data region $27663C-$27663D (unused): point 0 of the ball path $A63C (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $DF,$41,$D3,$36,$C6,$2D,$B8,$20,$A5,$15,$96,$0D,$80,$09,$6A,$0A
    .byte $5B,$17,$51,$28,$49,$3B,$3F,$54,$36,$68,$2D,$7B,$1E,$90,$12,$85
    .byte $03,$7E,$FF,$FE,$FF,$FF
B13B_A662:
; data region $276662-$276663 (unused): point 0 of the ball path $A662 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $D2,$3E,$C5,$32,$B8,$27,$AB,$1D,$9D,$15,$8E,$0E,$80,$0A,$6E,$07
    .byte $5F,$0E,$55,$1B,$4E,$29,$45,$39,$3D,$49,$35,$59,$30,$69,$2A,$79
    .byte $24,$87,$1F,$8C,$16,$85,$0F,$7F,$03,$79,$FF,$FE,$FF,$FF
B13B_A690:
; data region $276690-$276691 (unused): point 0 of the ball path $A690 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $DB,$3E,$CD,$35,$C0,$2B,$B3,$22,$A3,$18,$94,$11,$81,$09,$6B,$06
    .byte $56,$0C,$45,$16,$3B,$23,$33,$35,$2F,$46,$44,$3C,$5A,$2D,$6F,$1D
    .byte $82,$0E,$8F,$02,$FF,$FE,$FF,$FF
B13B_A6B8:
; data region $2766B8-$2766B9 (unused): point 0 of the ball path $A6B8 (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $DB,$3B,$CE,$2F,$C0,$24,$B3,$1B,$A1,$10,$8D,$09,$7A,$06,$5F,$08
    .byte $4C,$10,$3E,$20,$32,$32,$29,$46,$23,$5B,$1D,$6F,$1A,$7D,$12,$8F
    .byte $04,$84,$FF,$FE,$FF,$FF
B13B_A6DE:
; data region $2766DE-$2766DF (unused): point 0 of the ball path $A6DE (x,y byte pairs ending $FF): the ball handler ($A1EC) adds 1 to BallPathStep before it reads the pair at 2*step, so point 0 of every path is never read
    .byte $DD,$3E,$D6,$37,$D0,$30,$C7,$28,$C0,$23,$B2,$19,$A2,$10,$8E,$09
    .byte $7D,$06,$69,$06,$52,$09,$43,$13,$39,$1D,$2F,$29,$26,$37,$22,$47
    .byte $2F,$41,$39,$3A,$47,$30,$52,$27,$5E,$1D,$6B,$13,$77,$08,$81,$00
    .byte $FF,$FE,$FF,$FF
DispatchGameState:
; called by StateMajor4: JumpTableA on the low nibble of StateMajor to State40-State44
    LDA StateMajor              ; A712
    AND #$0F                    ; A714
    JSR JumpTableA              ; A716
    .word State40               ; A719
    .word State41               ; A71B
    .word State42               ; A71D
    .word State43               ; A71F
    .word State44               ; A721
State40:
    LDA #$88                    ; A723
    STA PPUCTRL_Shadow          ; A725
    LDA PPUMASK_Shadow          ; A727
    ORA #$1E                    ; A729
    STA PPUMASK_Shadow          ; A72B
    LDA #$40                    ; A72D
    STA Reg2010_Shadow          ; A72F
    LDA #$00                    ; A731
    STA StageStartNametable     ; A733
    LDA #$00                    ; A735
    STA StageStartScrollY       ; A737
    STA StageStartScrollX       ; A739
    LDA #$00                    ; A73B
    STA StageNumber             ; A73D
    JSR LoadStage               ; A73F
    JSR PickShootingSpot        ; A742
    JSR SpawnPlayer             ; A745
    JSR SpawnBasket             ; A748
    JSR SpawnPowerGauge         ; A74B
    LDA #$41                    ; A74E
    JSR SetStateMajor           ; A750
    RTS                         ; A753
State41:
    LDA #$42                    ; A754
    JSR SetStateMajor           ; A756
    RTS                         ; A759
State42:
    JSR UpdateTimer             ; A75A
    JSR DrawTimeDigits          ; A75D
    JSR DrawHitDigits           ; A760
    JSR DrawRecordDigits        ; A763
    RTS                         ; A766
State43:
    LDA #$FE                    ; A767
    STA SndRequest              ; A769
    LDA #$40                    ; A76C
    JSR SetStateMajor           ; A76E
    RTS                         ; A771
State44:
    JSR StepRoundEndDelay       ; A772
    LDA RoundEndDelayOn         ; A775
    CMP #$00                    ; A778
    BEQ B13B_A786               ; A77A
    JSR DrawTimeDigits          ; A77C
    JSR DrawHitDigits           ; A77F
    JSR DrawRecordDigits        ; A782
    RTS                         ; A785
B13B_A786:
    JSR ClearAllObjects         ; A786
    LDA #$FE                    ; A789
    STA SndRequest              ; A78B
    LDA #$20                    ; A78E
    JSR SetStateMajor           ; A790
    RTS                         ; A793
SpawnPlayer:
; object type 0 into slot 0 at one of four positions (table by $059A); its handler throws on A and spawns the ball
    LDA #$00                    ; A794
    STA SpawnType               ; A796
    LDA #$00                    ; A799
    STA SpawnAction             ; A79B
    LDA #$00                    ; A79E
    STA SpawnAnimSet            ; A7A0
    LDA #$00                    ; A7A3
    STA SpawnAngle              ; A7A5
    LDA ShootingSpot            ; A7A8
    ASL A                       ; A7AB
    TAY                         ; A7AC
    LDA B13B_A7FA,Y             ; A7AD
    STA SpawnY                  ; A7B0
    LDA #$00                    ; A7B3
    STA SpawnYHi                ; A7B5
    LDA B13B_A7FB,Y             ; A7B8
    STA SpawnX                  ; A7BB
    LDA #$00                    ; A7BE
    STA SpawnXHi                ; A7C0
    LDA #$00                    ; A7C3
    STA SpawnHitClass           ; A7C5
    LDA #$00                    ; A7C8
    STA SpawnFlags              ; A7CA
    LDA #$FF                    ; A7CD
    STA SpawnHealth             ; A7CF
    LDA #$00                    ; A7D2
    STA SpawnDamage             ; A7D4
    LDA #$06                    ; A7D7
    STA SpawnProBank            ; A7D9
    LDA #$08                    ; A7DC
    STA SpawnFrameBank          ; A7DE
    LDA #$02                    ; A7E1
    STA SpawnSpriteAttr         ; A7E3
    LDA #$00                    ; A7E6
    STA SpawnByte15             ; A7E8
    LDA #$02                    ; A7EB
    STA $04                     ; A7ED
    LDA #$0C                    ; A7EF
    STA $05                     ; A7F1
    JSR EmptyRoutine            ; A7F3
    JSR SpawnObjectSlot0        ; A7F6
    RTS                         ; A7F9
B13B_A7FA:
; data region $2767FA-$2767FA (table): bank 13B $A7FA: the first byte ($78, the Y position) of entry 0 of the four 2-byte player positions, read by LDA $A7FA,Y at $A7AD with Y = 2 x ShootingSpot $059A (0-3; ASL A / TAY at $A7AB). Recordings read the second byte $A7FB, which only LDA $A7FB,Y at $A7B8 with Y = 0 reaches (Y is even), so the load before it read $A7FA. Its own read flag is also the dummy read after the RTS at $A7F9
    .byte $78
B13B_A7FB:
    .byte $88,$78,$B8,$78,$E8,$78,$B8
PickShootingSpot:
; random spot $059A (0-3), $059B = 1, $059C and $059E = 0
    JSR RandomNext              ; A802
    LDA RandomSeed              ; A805
    AND #$03                    ; A807
    STA ShootingSpot            ; A809
    LDA #$01                    ; A80C
    STA ShotDone                ; A80E
    LDA #$00                    ; A811
    STA BallPathStep            ; A813
    STA TimerTick               ; A816
    RTS                         ; A819
; data region $27681A-$27681A (unused): bank 13B $A81A: the opcode of LDA $0574 that begins the never-run routine in the next line (it starts on the byte after the RTS at $A819); no operand, word or immediate pair in banks 138-13F gives $A81A. Its only read flag is the dummy read after that RTS
    .byte $AD
; data region $27681B-$276874 (unused): never-run code inside a routine whose bytes before $A81B are identified: (operand of LDA $0574), BNE $A836, LDA $0573, CMP #$01, BEQ $A831, LDA $0573, BNE $A836, LDA #$00, STA $0575, RTS, LDA #$01, STA $0CDF, LDA $0573, SEC, SBC #$01, STA $0573, LDA $0574, SBC #$00, STA $0574, LDA #$01, STA $0575, RTS ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives its entry points $A831, $A84D, $A858, $A863 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $74,$05,$D0,$17,$AD,$73,$05,$C9,$01,$F0,$0B,$AD,$73,$05,$D0,$0B
    .byte $A9,$00,$8D,$75,$05,$60,$A9,$01,$8D,$DF,$0C,$AD,$73,$05,$38,$E9
    .byte $01,$8D,$73,$05,$AD,$74,$05,$E9,$00,$8D,$74,$05,$A9,$01,$8D,$75
    .byte $05,$60,$AD,$7B,$05,$C9,$00,$F0,$04,$20,$75,$A8,$60,$20,$80,$A8
    .byte $AD,$7E,$05,$C9,$00,$F0,$01,$60,$A9,$43,$20,$5E,$E1,$20,$CF,$EC
    .byte $AD,$71,$05,$18,$69,$01,$8D,$71,$05,$60
StartRoundEndDelay:
; 16-bit counter $057C/$057D = 600 frames
    LDA #$58                    ; A875
    STA RoundEndDelay           ; A877
    LDA #$02                    ; A87A
    STA RoundEndDelay+1         ; A87C
    RTS                         ; A87F
StepRoundEndDelay:
; counts $057C/$057D down; $057E = 1 while it runs, 0 at the end
    LDA RoundEndDelay           ; A880
    BNE B13B_A890               ; A883
    CMP RoundEndDelay+1         ; A885
    BNE B13B_A890               ; A888
    LDA #$00                    ; A88A
    STA RoundEndDelayOn         ; A88C
    RTS                         ; A88F
B13B_A890:
    LDA RoundEndDelay           ; A890
    SEC                         ; A893
    SBC #$01                    ; A894
    STA RoundEndDelay           ; A896
    LDA RoundEndDelay+1         ; A899
    SBC #$00                    ; A89C
    STA RoundEndDelay+1         ; A89E
    LDA #$01                    ; A8A1
    STA RoundEndDelayOn         ; A8A3
    RTS                         ; A8A6
    .byte $A9,$C0,$8D,$96,$05,$A9,$00,$8D,$97,$05,$60,$AD,$96,$05,$D0,$0B
    .byte $CD,$97,$05,$D0,$06,$A9,$00,$8D,$98,$05,$60,$AD,$96,$05,$38,$E9
    .byte $01,$8D,$96,$05,$AD,$97,$05,$E9,$00,$8D,$97,$05,$A9,$01,$8D,$98
    .byte $05,$60
SpawnPauseObject:
; called by HandlePause ($E8F6) when Start pauses: record $0C02 type 4 at object 0's position ($0840/$0850, $0870/$0880), SpawnObjectSlots1to3
; data region $2768D9-$2768DC (code): first instructions of SpawnPauseObject $A8D9 (LDY #0, LDA #4: the type of the pause object); HandlePause calls it ($E8F6, JSR $A8D9) when Start is pressed, which recorded play never did; the rest of the routine is a copy of identified code
    LDY #$00                    ; A8D9
    LDA #$04                    ; A8DB
    STA SpawnType               ; A8DD
    LDA #$00                    ; A8E0
    STA SpawnAction             ; A8E2
    LDA #$00                    ; A8E5
    STA SpawnAnimSet            ; A8E7
    LDA #$00                    ; A8EA
    STA SpawnAngle              ; A8EC
    LDA EVTYPosiL,Y             ; A8EF
    STA SpawnY                  ; A8F2
    LDA ObjYHi,Y                ; A8F5
    STA SpawnYHi                ; A8F8
    LDA EVTXPosiL,Y             ; A8FB
    STA SpawnX                  ; A8FE
    LDA ObjXHi,Y                ; A901
    STA SpawnXHi                ; A904
    LDA #$00                    ; A907
    STA SpawnHitClass           ; A909
    LDA #$00                    ; A90C
    STA SpawnFlags              ; A90E
    LDA #$FF                    ; A911
    STA SpawnHealth             ; A913
    LDA #$00                    ; A916
    STA SpawnDamage             ; A918
    LDA #$06                    ; A91B
    STA SpawnProBank            ; A91D
    LDA #$08                    ; A920
    STA SpawnFrameBank          ; A922
    LDA #$62                    ; A925
    STA SpawnSpriteAttr         ; A927
    LDA #$00                    ; A92A
    STA SpawnByte15             ; A92C
    LDA #$02                    ; A92F
    STA $04                     ; A931
    LDA #$0C                    ; A933
    STA $05                     ; A935
    JSR EmptyRoutine            ; A937
    JSR SpawnObjectSlots1to3    ; A93A
    RTS                         ; A93D
; data region $27693E-$276947 (unused): bank 13B $A93E-$A947: the bytes $01-$0A (a list 1 to 10) between the RTS that ends SpawnPauseObject ($A93D) and the uncalled routine $A948; no instruction operand (no absolute or indexed base in $A83F-$A947), word or immediate pair in banks 138-13F refers to them, and no recording read them
    .byte $01,$02,$03,$04,$05,$06,$07,$08,$09,$0A
; data region $276948-$276A29 (unused): a routine at $A948 that nothing calls: LDA $0599, JSR JumpTableA with the four words $A94E-$A955 ($A956, $A98B, $A9C0, $A9F5); each queues a 3-tile row at PPU $2089 into the VRAM queue $0300 (write pointer $2D) from the two-entry tile table $AA2A (patterns 0-0-0, 0-0-1, 0-1-1, 1-1-1: a 3-step meter for $0599 = 0-3), RTS at $AA29; no JSR/JMP operand, word or immediate pair in banks 138-13F gives $A948
    .byte $AD,$99,$05,$20,$49,$E1,$56,$A9,$8B,$A9,$C0,$A9,$F5,$A9,$A6,$2D
    .byte $A9,$20,$9D,$00,$03,$E8,$A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D,$00
    .byte $03,$E8,$A9,$00,$A8,$B9,$2A,$AA,$9D,$00,$03,$A9,$00,$A8,$E8,$B9
    .byte $2A,$AA,$9D,$00,$03,$A9,$00,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$E8
    .byte $86,$2D,$60,$A6,$2D,$A9,$20,$9D,$00,$03,$E8,$A9,$89,$9D,$00,$03
    .byte $E8,$A9,$42,$9D,$00,$03,$E8,$A9,$00,$A8,$B9,$2A,$AA,$9D,$00,$03
    .byte $A9,$00,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$2A
    .byte $AA,$9D,$00,$03,$E8,$86,$2D,$60,$A6,$2D,$A9,$20,$9D,$00,$03,$E8
    .byte $A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D,$00,$03,$E8,$A9,$00,$A8,$B9
    .byte $2A,$AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$A9
    .byte $01,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$E8,$86,$2D,$60,$A6,$2D,$A9
    .byte $20,$9D,$00,$03,$E8,$A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D,$00,$03
    .byte $E8,$A9,$01,$A8,$B9,$2A,$AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$2A
    .byte $AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$E8,$86
    .byte $2D,$60
; data region $276A2A-$276A2B (unused): the two-entry tile table of the unused meter routine $A948 ($00 and $13), read only by its LDA $AA2A,Y (Y = 0 or 1)
    .byte $00,$13
SpawnBasket:
; object type 1 at X $28, Y $50, hit class 2, slots 1-3; touched by the ball with gauge level 3 ($059D) it counts a hit ($05A0, sound $10, UpdateRecord), otherwise sound $14
    LDA #$01                    ; AA2C
    STA SpawnType               ; AA2E
    LDA #$00                    ; AA31
    STA SpawnAction             ; AA33
    LDA #$00                    ; AA36
    STA SpawnAnimSet            ; AA38
    LDA #$00                    ; AA3B
    STA SpawnAngle              ; AA3D
    LDA #$50                    ; AA40
    STA SpawnY                  ; AA42
    LDA #$00                    ; AA45
    STA SpawnYHi                ; AA47
    LDA #$28                    ; AA4A
    STA SpawnX                  ; AA4C
    LDA #$00                    ; AA4F
    STA SpawnXHi                ; AA51
    LDA #$02                    ; AA54
    STA SpawnHitClass           ; AA56
    LDA #$00                    ; AA59
    STA SpawnFlags              ; AA5B
    LDA #$FF                    ; AA5E
    STA SpawnHealth             ; AA60
    LDA #$00                    ; AA63
    STA SpawnDamage             ; AA65
    LDA #$06                    ; AA68
    STA SpawnProBank            ; AA6A
    LDA #$08                    ; AA6D
    STA SpawnFrameBank          ; AA6F
    LDA #$2A                    ; AA72
    STA SpawnSpriteAttr         ; AA74
    LDA #$00                    ; AA77
    STA SpawnByte15             ; AA79
    LDA #$02                    ; AA7C
    STA $04                     ; AA7E
    LDA #$0C                    ; AA80
    STA $05                     ; AA82
    JSR EmptyRoutine            ; AA84
    JSR SpawnObjectSlots1to3    ; AA87
    RTS                         ; AA8A
SpawnBall:
; object type 2 at X $88, Y $70, hit class 3, slot 4; its handler follows the path for spot $059A and gauge level $059D (IndexWordTable)
    LDA #$02                    ; AA8B
    STA SpawnType               ; AA8D
    LDA #$00                    ; AA90
    STA SpawnAction             ; AA92
    LDA #$00                    ; AA95
    STA SpawnAnimSet            ; AA97
    LDA #$00                    ; AA9A
    STA SpawnAngle              ; AA9C
    LDA #$70                    ; AA9F
    STA SpawnY                  ; AAA1
    LDA #$00                    ; AAA4
    STA SpawnYHi                ; AAA6
    LDA #$88                    ; AAA9
    STA SpawnX                  ; AAAB
    LDA #$00                    ; AAAE
    STA SpawnXHi                ; AAB0
    LDA #$03                    ; AAB3
    STA SpawnHitClass           ; AAB5
    LDA #$00                    ; AAB8
    STA SpawnFlags              ; AABA
    LDA #$FF                    ; AABD
    STA SpawnHealth             ; AABF
    LDA #$00                    ; AAC2
    STA SpawnDamage             ; AAC4
    LDA #$06                    ; AAC7
    STA SpawnProBank            ; AAC9
    LDA #$08                    ; AACC
    STA SpawnFrameBank          ; AACE
    LDA #$2A                    ; AAD1
    STA SpawnSpriteAttr         ; AAD3
    LDA #$00                    ; AAD6
    STA SpawnByte15             ; AAD8
    LDA #$02                    ; AADB
    STA $04                     ; AADD
    LDA #$0C                    ; AADF
    STA $05                     ; AAE1
    JSR EmptyRoutine            ; AAE3
    JSR SpawnObjectSlot4        ; AAE6
    RTS                         ; AAE9
SpawnPowerGauge:
; object type 3 at X $E0, Y $18, slots 1-3; its handler copies its frame to the gauge level $059D
    LDA #$03                    ; AAEA
    STA SpawnType               ; AAEC
    LDA #$00                    ; AAEF
    STA SpawnAction             ; AAF1
    LDA #$00                    ; AAF4
    STA SpawnAnimSet            ; AAF6
    LDA #$00                    ; AAF9
    STA SpawnAngle              ; AAFB
    LDA #$18                    ; AAFE
    STA SpawnY                  ; AB00
    LDA #$00                    ; AB03
    STA SpawnYHi                ; AB05
    LDA #$E0                    ; AB08
    STA SpawnX                  ; AB0A
    LDA #$00                    ; AB0D
    STA SpawnXHi                ; AB0F
    LDA #$00                    ; AB12
    STA SpawnHitClass           ; AB14
    LDA #$00                    ; AB17
    STA SpawnFlags              ; AB19
    LDA #$FF                    ; AB1C
    STA SpawnHealth             ; AB1E
    LDA #$00                    ; AB21
    STA SpawnDamage             ; AB23
    LDA #$06                    ; AB26
    STA SpawnProBank            ; AB28
    LDA #$08                    ; AB2B
    STA SpawnFrameBank          ; AB2D
    LDA #$2A                    ; AB30
    STA SpawnSpriteAttr         ; AB32
    LDA #$00                    ; AB35
    STA SpawnByte15             ; AB37
    LDA #$02                    ; AB3A
    STA $04                     ; AB3C
    LDA #$0C                    ; AB3E
    STA $05                     ; AB40
    JSR EmptyRoutine            ; AB42
    JSR SpawnObjectSlots1to3    ; AB45
    RTS                         ; AB48
DrawTimeDigits:
; the time $059F divided by 10 (16-bit loop): two digit sprites at X $48/$50, Y $E0
    LDA #$08                    ; AB49
    STA Addr8000Bank            ; AB4B
    JSR MapRom8000              ; AB4D
    LDA #$80                    ; AB50
    STA $00                     ; AB52
    LDA #$00                    ; AB54
    STA $01                     ; AB56
    LDA #$4A                    ; AB58
    STA SpawnSpriteAttr         ; AB5A
    JSR SetSpriteChrBanks       ; AB5D
    LDA #<B13C_9F4C             ; AB60
    STA $04                     ; AB62
    LDA #>B13C_9F4C             ; AB64
    STA $05                     ; AB66
    JSR LoadPaletteBlocks       ; AB68
    LDA #$E0                    ; AB6B
    STA SpawnY                  ; AB6D
    LDA #$48                    ; AB70
    STA SpawnX                  ; AB72
    LDA #$00                    ; AB75
    STA SpawnFlags              ; AB77
    LDA #$4A                    ; AB7A
    STA SpawnSpriteAttr         ; AB7C
    LDA TimeLeft                ; AB7F
    STA $00                     ; AB82
    LDA #$00                    ; AB84
    STA $01                     ; AB86
    LDA #$0A                    ; AB88
    STA $05                     ; AB8A
    LDA #$00                    ; AB8C
    STA $04                     ; AB8E
    LDY #$10                    ; AB90
    CLC                         ; AB92
    ROL $00                     ; AB93
    ROL $01                     ; AB95
B13B_AB97:
    ROL $04                     ; AB97
    BCS B13B_ABA1               ; AB99
    LDA $04                     ; AB9B
    CMP $05                     ; AB9D
    BCC B13B_ABA8               ; AB9F
B13B_ABA1:
    LDA $04                     ; ABA1
    SBC $05                     ; ABA3
    STA $04                     ; ABA5
    SEC                         ; ABA7
B13B_ABA8:
    ROL $00                     ; ABA8
    ROL $01                     ; ABAA
    DEY                         ; ABAC
    BNE B13B_AB97               ; ABAD
    LDY $00                     ; ABAF
    LDA B13B_AC26,Y             ; ABB1
    JSR DrawSpriteByIndex       ; ABB4
    LDA #$08                    ; ABB7
    STA Addr8000Bank            ; ABB9
    JSR MapRom8000              ; ABBB
    LDA #$80                    ; ABBE
    STA $00                     ; ABC0
    LDA #$00                    ; ABC2
    STA $01                     ; ABC4
    LDA #$4A                    ; ABC6
    STA SpawnSpriteAttr         ; ABC8
    JSR SetSpriteChrBanks       ; ABCB
    LDA #<B13C_9F4C             ; ABCE
    STA $04                     ; ABD0
    LDA #>B13C_9F4C             ; ABD2
    STA $05                     ; ABD4
    JSR LoadPaletteBlocks       ; ABD6
    LDA #$E0                    ; ABD9
    STA SpawnY                  ; ABDB
    LDA #$50                    ; ABDE
    STA SpawnX                  ; ABE0
    LDA #$00                    ; ABE3
    STA SpawnFlags              ; ABE5
    LDA #$4A                    ; ABE8
    STA SpawnSpriteAttr         ; ABEA
    LDA TimeLeft                ; ABED
    STA $00                     ; ABF0
    LDA #$00                    ; ABF2
    STA $01                     ; ABF4
    LDA #$0A                    ; ABF6
    STA $05                     ; ABF8
    LDA #$00                    ; ABFA
    STA $04                     ; ABFC
    LDY #$10                    ; ABFE
    CLC                         ; AC00
    ROL $00                     ; AC01
    ROL $01                     ; AC03
B13B_AC05:
    ROL $04                     ; AC05
    BCS B13B_AC0F               ; AC07
    LDA $04                     ; AC09
    CMP $05                     ; AC0B
    BCC B13B_AC16               ; AC0D
B13B_AC0F:
    LDA $04                     ; AC0F
    SBC $05                     ; AC11
    STA $04                     ; AC13
    SEC                         ; AC15
B13B_AC16:
    ROL $00                     ; AC16
    ROL $01                     ; AC18
    DEY                         ; AC1A
    BNE B13B_AC05               ; AC1B
    LDY $04                     ; AC1D
    LDA B13B_AC26,Y             ; AC1F
    JSR DrawSpriteByIndex       ; AC22
    RTS                         ; AC25
B13B_AC26:
; data region $276C26-$276C26 (table): bank 13B $AC26: entry 0 ($18, the sprite of digit 0) of the 10-entry digit sprite table, read by LDA $AC26,Y at $ABB1, $AC1F, $AC98, $AD06, $AD75 and $ADE3 with Y = the quotient ($00) or remainder ($04) of a division by 10 (LDA #$0A / STA $05 at $AB88, 16 shift steps), so 0-9; entries 1-9 were read in recordings. Its own read flag is also the dummy read after the RTS at $AC25
    .byte $18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21
DrawHitDigits:
; the hits $05A0 as two digit sprites at X $80/$88, Y $E0
    LDA #$08                    ; AC30
    STA Addr8000Bank            ; AC32
    JSR MapRom8000              ; AC34
    LDA #$80                    ; AC37
    STA $00                     ; AC39
    LDA #$00                    ; AC3B
    STA $01                     ; AC3D
    LDA #$4A                    ; AC3F
    STA SpawnSpriteAttr         ; AC41
    JSR SetSpriteChrBanks       ; AC44
    LDA #<B13C_9F4C             ; AC47
    STA $04                     ; AC49
    LDA #>B13C_9F4C             ; AC4B
    STA $05                     ; AC4D
    JSR LoadPaletteBlocks       ; AC4F
    LDA #$E0                    ; AC52
    STA SpawnY                  ; AC54
    LDA #$80                    ; AC57
    STA SpawnX                  ; AC59
    LDA #$00                    ; AC5C
    STA SpawnFlags              ; AC5E
    LDA #$4A                    ; AC61
    STA SpawnSpriteAttr         ; AC63
    LDA HitCount                ; AC66
    STA $00                     ; AC69
    LDA #$00                    ; AC6B
    STA $01                     ; AC6D
    LDA #$0A                    ; AC6F
    STA $05                     ; AC71
    LDA #$00                    ; AC73
    STA $04                     ; AC75
    LDY #$10                    ; AC77
    CLC                         ; AC79
    ROL $00                     ; AC7A
    ROL $01                     ; AC7C
B13B_AC7E:
    ROL $04                     ; AC7E
    BCS B13B_AC88               ; AC80
    LDA $04                     ; AC82
    CMP $05                     ; AC84
    BCC B13B_AC8F               ; AC86
B13B_AC88:
    LDA $04                     ; AC88
    SBC $05                     ; AC8A
    STA $04                     ; AC8C
    SEC                         ; AC8E
B13B_AC8F:
    ROL $00                     ; AC8F
    ROL $01                     ; AC91
    DEY                         ; AC93
    BNE B13B_AC7E               ; AC94
    LDY $00                     ; AC96
    LDA B13B_AC26,Y             ; AC98
    JSR DrawSpriteByIndex       ; AC9B
    LDA #$08                    ; AC9E
    STA Addr8000Bank            ; ACA0
    JSR MapRom8000              ; ACA2
    LDA #$80                    ; ACA5
    STA $00                     ; ACA7
    LDA #$00                    ; ACA9
    STA $01                     ; ACAB
    LDA #$4A                    ; ACAD
    STA SpawnSpriteAttr         ; ACAF
    JSR SetSpriteChrBanks       ; ACB2
    LDA #<B13C_9F4C             ; ACB5
    STA $04                     ; ACB7
    LDA #>B13C_9F4C             ; ACB9
    STA $05                     ; ACBB
    JSR LoadPaletteBlocks       ; ACBD
    LDA #$E0                    ; ACC0
    STA SpawnY                  ; ACC2
    LDA #$88                    ; ACC5
    STA SpawnX                  ; ACC7
    LDA #$00                    ; ACCA
    STA SpawnFlags              ; ACCC
    LDA #$4A                    ; ACCF
    STA SpawnSpriteAttr         ; ACD1
    LDA HitCount                ; ACD4
    STA $00                     ; ACD7
    LDA #$00                    ; ACD9
    STA $01                     ; ACDB
    LDA #$0A                    ; ACDD
    STA $05                     ; ACDF
    LDA #$00                    ; ACE1
    STA $04                     ; ACE3
    LDY #$10                    ; ACE5
    CLC                         ; ACE7
    ROL $00                     ; ACE8
    ROL $01                     ; ACEA
B13B_ACEC:
    ROL $04                     ; ACEC
    BCS B13B_ACF6               ; ACEE
    LDA $04                     ; ACF0
    CMP $05                     ; ACF2
    BCC B13B_ACFD               ; ACF4
B13B_ACF6:
    LDA $04                     ; ACF6
    SBC $05                     ; ACF8
    STA $04                     ; ACFA
    SEC                         ; ACFC
B13B_ACFD:
    ROL $00                     ; ACFD
    ROL $01                     ; ACFF
    DEY                         ; AD01
    BNE B13B_ACEC               ; AD02
    LDY $04                     ; AD04
    LDA B13B_AC26,Y             ; AD06
    JSR DrawSpriteByIndex       ; AD09
    RTS                         ; AD0C
DrawRecordDigits:
; the record $05A1 as two digit sprites at X $D0/$D8, Y $E0
    LDA #$08                    ; AD0D
    STA Addr8000Bank            ; AD0F
    JSR MapRom8000              ; AD11
    LDA #$80                    ; AD14
    STA $00                     ; AD16
    LDA #$00                    ; AD18
    STA $01                     ; AD1A
    LDA #$4A                    ; AD1C
    STA SpawnSpriteAttr         ; AD1E
    JSR SetSpriteChrBanks       ; AD21
    LDA #<B13C_9F4C             ; AD24
    STA $04                     ; AD26
    LDA #>B13C_9F4C             ; AD28
    STA $05                     ; AD2A
    JSR LoadPaletteBlocks       ; AD2C
    LDA #$E0                    ; AD2F
    STA SpawnY                  ; AD31
    LDA #$D0                    ; AD34
    STA SpawnX                  ; AD36
    LDA #$00                    ; AD39
    STA SpawnFlags              ; AD3B
    LDA #$4A                    ; AD3E
    STA SpawnSpriteAttr         ; AD40
    LDA RecordHits              ; AD43
    STA $00                     ; AD46
    LDA #$00                    ; AD48
    STA $01                     ; AD4A
    LDA #$0A                    ; AD4C
    STA $05                     ; AD4E
    LDA #$00                    ; AD50
    STA $04                     ; AD52
    LDY #$10                    ; AD54
    CLC                         ; AD56
    ROL $00                     ; AD57
    ROL $01                     ; AD59
B13B_AD5B:
    ROL $04                     ; AD5B
    BCS B13B_AD65               ; AD5D
    LDA $04                     ; AD5F
    CMP $05                     ; AD61
    BCC B13B_AD6C               ; AD63
B13B_AD65:
    LDA $04                     ; AD65
    SBC $05                     ; AD67
    STA $04                     ; AD69
    SEC                         ; AD6B
B13B_AD6C:
    ROL $00                     ; AD6C
    ROL $01                     ; AD6E
    DEY                         ; AD70
    BNE B13B_AD5B               ; AD71
    LDY $00                     ; AD73
    LDA B13B_AC26,Y             ; AD75
    JSR DrawSpriteByIndex       ; AD78
    LDA #$08                    ; AD7B
    STA Addr8000Bank            ; AD7D
    JSR MapRom8000              ; AD7F
    LDA #$80                    ; AD82
    STA $00                     ; AD84
    LDA #$00                    ; AD86
    STA $01                     ; AD88
    LDA #$4A                    ; AD8A
    STA SpawnSpriteAttr         ; AD8C
    JSR SetSpriteChrBanks       ; AD8F
    LDA #<B13C_9F4C             ; AD92
    STA $04                     ; AD94
    LDA #>B13C_9F4C             ; AD96
    STA $05                     ; AD98
    JSR LoadPaletteBlocks       ; AD9A
    LDA #$E0                    ; AD9D
    STA SpawnY                  ; AD9F
    LDA #$D8                    ; ADA2
    STA SpawnX                  ; ADA4
    LDA #$00                    ; ADA7
    STA SpawnFlags              ; ADA9
    LDA #$4A                    ; ADAC
    STA SpawnSpriteAttr         ; ADAE
    LDA RecordHits              ; ADB1
    STA $00                     ; ADB4
    LDA #$00                    ; ADB6
    STA $01                     ; ADB8
    LDA #$0A                    ; ADBA
    STA $05                     ; ADBC
    LDA #$00                    ; ADBE
    STA $04                     ; ADC0
    LDY #$10                    ; ADC2
    CLC                         ; ADC4
    ROL $00                     ; ADC5
    ROL $01                     ; ADC7
B13B_ADC9:
    ROL $04                     ; ADC9
    BCS B13B_ADD3               ; ADCB
    LDA $04                     ; ADCD
    CMP $05                     ; ADCF
    BCC B13B_ADDA               ; ADD1
B13B_ADD3:
    LDA $04                     ; ADD3
    SBC $05                     ; ADD5
    STA $04                     ; ADD7
    SEC                         ; ADD9
B13B_ADDA:
    ROL $00                     ; ADDA
    ROL $01                     ; ADDC
    DEY                         ; ADDE
    BNE B13B_ADC9               ; ADDF
    LDY $04                     ; ADE1
    LDA B13B_AC26,Y             ; ADE3
    JSR DrawSpriteByIndex       ; ADE6
    RTS                         ; ADE9
UpdateTimer:
; TickTimer
    JSR TickTimer               ; ADEA
    RTS                         ; ADED
TickTimer:
; every 60 frames ($059E) DecrementTime
    LDA TimerTick               ; ADEE
    CLC                         ; ADF1
    ADC #$01                    ; ADF2
    STA TimerTick               ; ADF4
    LDA TimerTick               ; ADF7
    CMP #$3C                    ; ADFA
    BCS B13B_ADFF               ; ADFC
    RTS                         ; ADFE
B13B_ADFF:
    LDA #$00                    ; ADFF
    STA TimerTick               ; AE01
    JSR DecrementTime           ; AE04
    RTS                         ; AE07
DecrementTime:
; time $059F - 1; at 0 goes to State44 and StartRoundEndDelay
    LDA TimeLeft                ; AE08
    CMP #$00                    ; AE0B
    BEQ B13B_AE19               ; AE0D
    LDA TimeLeft                ; AE0F
    SEC                         ; AE12
    SBC #$01                    ; AE13
    STA TimeLeft                ; AE15
    RTS                         ; AE18
B13B_AE19:
    LDA #$44                    ; AE19
    JSR SetStateMajor           ; AE1B
    JSR StartRoundEndDelay      ; AE1E
    RTS                         ; AE21
    .incbin "baserom.bin", $276E22, $11DE   ; 0% read by CPU
